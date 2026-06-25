# agent-ready

### An Agent Skill that helps coding agents build software other agents can use.

Most software is built for humans to find, evaluate, and operate. Agents do it differently: they do not browse a list of options, they pick one product and act on a user's behalf. A product an agent cannot find, understand, access, operate, or pay is invisible to that decision and fails.

`agent-ready` is a build-time companion for coding agents. When an agent designs an API, an auth flow, docs, an MCP server, an interactive UI, an `llms.txt`, or a checkout, this skill makes it bake agent-readiness in from the start - so the product works the first time an agent arrives, instead of being retrofitted later.

Published by [Ora](https://ora.ai), the standard for how AI agents work with products and services. Built on the open [agentskills.io](https://agentskills.io) format, so it works across Claude Code, Cursor, GitHub Copilot, Gemini CLI, Windsurf, and the rest of the ecosystem.

## Install

```bash
npx skills add eralabs-ai/agent-ready
```

Install globally, available across all your projects:

```bash
npx skills add eralabs-ai/agent-ready -g -y
```

The [`skills` CLI](https://skills.sh) installs to the right place for whichever agent you use.

## What it covers

Agent-readiness is a sequence - the steps an agent works through when trying to use you. The six steps roll up to the **five** layers Ora scores (the Access layer covers both getting in and operating you):

| Can an agent... | Layer | What you build |
|---|---|---|
| **Find you?** | Discovery | `llms.txt`, registries, sitemap, crawler access |
| **Understand you?** | Identity | structured data, machine-readable docs and pricing, when-to-use |
| **Access you?** | Access | self-serve keys, OAuth, agent auth, low onboarding friction |
| **Use you?** | Access | OpenAPI, an MCP server, JSON errors, idempotency, pagination, accessibility tree |
| **Pay you?** | Payments | a machine-completable checkout and agent payment rails (where relevant) |
| **Hand back to you?** | Experience | MCP Apps for the confirm / select / authorize moments a human must own |

If you want the one-line mnemonic: can agents **see** you, **use** you, and **pay** you?

Each step has a reference file with concrete patterns and pitfalls in [`references/`](references/), and copy-and-fill templates (`llms.txt`, OpenAPI, an MCP server card, an MCP App tool, an A2A agent card) in [`assets/`](assets/).

## Verify what you built

Ora measures these same steps at run time. After shipping, check your score:

```bash
curl https://ora.ai/api/score/yourdomain.com
```

There is a convenience wrapper in [`scripts/verify-with-ora.sh`](scripts/verify-with-ora.sh). Agents can also verify and discover via Ora's MCP server at `https://ora.ai/api/mcp` (`scan_domain`, `get_score`, `discover_products`, `get_feedback`). The result breaks down by layer, so you see exactly where an agent would lose your product. Endpoint and tool reference: [`references/verify-with-ora.md`](references/verify-with-ora.md). Full methodology at [ora.ai](https://ora.ai).

## Layout

```
SKILL.md            the skill an agent loads: the agent journey + build guide
references/         deep detail per layer, loaded on demand (one file per Ora layer)
  discovery.md  identity.md  access.md  payments.md  experience.md
  verify-with-ora.md
assets/             templates to copy and fill in
  llms.txt.template  openapi.skeleton.json  mcp-server-card.template.json
  mcp-app-tool.example.json  agent-card.template.json
scripts/            verify-with-ora.sh
```

## About Ora

Ora is the PageRank for the agentic era - the standard for how agents choose who to work with. It scans any product an agent might transact with on a user's behalf and ranks how ready it is to be used by agents. Learn more at [ora.ai](https://ora.ai).

## Contributing and feedback

Issues and pull requests are welcome. If a recommendation here is wrong, out of date, or missing a protocol agents now expect, [open an issue](https://github.com/eralabs-ai/agent-ready/issues) - the agentic web moves fast and this skill is meant to move with it.

## License

[MIT](LICENSE)
