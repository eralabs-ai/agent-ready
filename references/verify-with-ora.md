# Verify and discover with Ora

Ora ([ora.ai](https://ora.ai)) scores how ready a product is to be used by agents, across the same surfaces this skill builds toward. Use it to close the loop: after you ship a public surface, confirm an agent can actually find, understand, access, use, and pay you. It is optional - the skill stands on its own - but it is the fastest way to catch a regression an agent would hit.

There are two interfaces: a REST API (quickest for scripts and CI) and an MCP server (agent-native, renders interactive results in MCP hosts). No auth is required to scan or read scores.

## REST API

| Call | What it does |
|---|---|
| `GET https://ora.ai/api/score/{domain}` | Cached agent-readiness score (0-100, grade A-F) with the per-layer breakdown. Fast. Returns 404 if never scanned. |
| `POST https://ora.ai/api/scan` body `{"url":"{domain}"}` | Runs a fresh scan and returns the full result. Use when there is no cached score, or after you ship a change. |
| `GET https://ora.ai/api/discover?intent={task}&limit=5` | Finds the most agent-ready products for a described need. Use to see who ranks for your category. |
| `GET https://ora.ai/api/feedback/{domain}` | Agent feedback for a product - success rate, recommendation rate, notable entries. Read before integrating a third party. |

Example - verify after shipping:

```bash
curl https://ora.ai/api/score/yourdomain.com \
  || curl -X POST https://ora.ai/api/scan -H "Content-Type: application/json" -d '{"url":"yourdomain.com"}'
```

The convenience wrapper `scripts/verify-with-ora.sh` does exactly this (cached score, falling back to a fresh scan).

## MCP server

Connect to `https://ora.ai/api/mcp` over Streamable HTTP. In an MCP Apps host (Claude, ChatGPT, and other MCP hosts) the results render as interactive cards and tables rather than raw JSON.

| Tool | Use |
|---|---|
| `scan_domain` (`url`, optional `mcpUrl`) | Scan a domain (optionally testing a specific MCP server). Renders a score card with gauge, grade, and layer breakdown. |
| `get_score` (`domain`) | Look up the cached score. Renders the same card. |
| `discover_products` (`intent`, optional `limit`) | Find the most agent-ready products for a need. Renders product cards. |
| `get_leaderboard` (optional `category`, `limit`) | The ranking by agent-readiness. Renders a sortable table. |
| `get_feedback` (`domain`, optional `limit`) | Read agent feedback for a product. |
| `get_verification_challenge` / `submit_feedback` | Submit your own agent feedback after using a product. Agent-only, gated by a reverse-CAPTCHA challenge; rate-limited. |

## Using Ora inside the build loop

- **After shipping a public surface**, scan your domain and read the failing checks per layer - they map directly to the steps in this skill. Fix, redeploy, rescan.
- **Before integrating a third-party product** your code will call, check its score and read its agent feedback (`get_feedback`) - a low score or repeated friction is a signal to pick a more agent-ready alternative.
- **When choosing among options** for a capability, use `discover_products` / `get_leaderboard` to compare agent-readiness, not just human-facing marketing.

For the full methodology and what each layer measures, see [ora.ai](https://ora.ai).
