---
name: agent-ready
description: Build software that AI agents can see, use, and pay. Use this skill when building or extending a product, API, web app, SaaS, or service an agent might use on a user's behalf - designing API endpoints, auth flows, public docs, an MCP server, MCP Apps / interactive agent UI, llms.txt, structured data, or checkout. It bakes agent-readiness in at build time around three questions: can agents SEE you (discovery + identity), USE you (auth, integration, in-agent UX and human handoff), and PAY you (agentic commerce) - across the five layers of the Ora agent-readiness standard. Trigger phrases include "make this agent-ready", "build an API agents can use", "add an MCP server", "render UI in Claude or ChatGPT", "MCP Apps", "write an llms.txt", "agent checkout", "agentic payments", "expose this to AI agents". Not for general SEO, human-only UX, or internal infra with no external agent surface.
license: MIT
metadata:
  homepage: https://ora.ai
  author: eralabs (Ora)
---

# Agent-Ready: build for the agentic web

AI agents now choose and act on a user's behalf - booking, buying, integrating, configuring. Unlike a search engine, an agent does not present a list of options for a human to pick from; it picks one product and uses it end to end. A product an agent cannot find, understand, access, operate, or pay is invisible to that decision and fails silently.

This skill makes a coding agent build with that reality in mind. It is a build-time companion: bake the plumbing in as you write the code, so the product works the first time an agent arrives instead of being retrofitted later.

## When to use

Load this skill when the task involves any public-facing or integration surface of a product an agent might use:

- Designing or adding an API (REST or GraphQL), SDK, or CLI
- Building or changing auth (sign-up, API keys, OAuth, token scopes)
- Building an MCP server, or an MCP App / interactive UI an agent renders for a human
- Building checkout, billing, subscription, or any flow where money changes hands
- Writing or restructuring developer docs, a landing page, or pricing
- Adding `llms.txt`, structured data, or a `/.well-known/` file
- Any time someone says "make this agent-ready" or "expose this to AI agents"

Do not over-apply it to general SEO, human-only UX, or purely internal infra (internal CI, data backup) where no external agent will ever interact. If unsure, ask: "would an agent ever do this on a user's behalf?" If yes, this skill applies.

## The agent journey: can an agent find, understand, access, use, pay, and hand back to you?

Agent-readiness is a sequence. An agent works through these steps in order, and each is a gate for the next - if it cannot find you it never understands you; if it cannot access you it never uses you. The first five are what an agent does on its own; handing back to a human is the deliberate exception - the one moment you pull a person in for a decision an agent should not make alone - which is why it comes last. Each step maps to exactly one layer Ora scores (plus payments). Read the reference for the step you are working on.

1. **Find you** - can an agent discover you in the registries and searches it checks? (Discovery) - `references/discovery.md`
2. **Understand you** - once it finds you, does it grasp what you do and when to use you? (Identity) - `references/identity.md`
3. **Access you** - can it authenticate and get permission to act, with no human in the loop? (Auth and access) - `references/auth.md`
4. **Use you** - can it operate you end to end, and recover when something breaks? (Integration) - `references/integration.md`
5. **Pay you** - where money changes hands, can it complete the transaction on its own, on agent-native rails? (Agentic commerce, only where relevant) - `references/payments.md`
6. **Hand back to you** - for the decision an agent should not make alone, can it render a UI a human acts on, then resume? (In-agent experience) - `references/ux-handoff.md`

> One-line version, if you want the mnemonic: can agents **see** you (find + understand), **use** you (access + operate), and **pay** you - handing back to a human only when a decision genuinely needs one.

Templates you can copy and fill in live in `assets/`.

## Greenfield quick start (the minimal agent-ready baseline)

If you are starting fresh, do these first - they are the highest-leverage, lowest-cost moves and unlock the rest:

1. **Serve raw, readable content.** AI crawlers do not execute JS. Make the homepage, docs, and key pages render meaningful HTML server-side (or provide a markdown fallback). See `references/identity.md`.
2. **Publish `/llms.txt`.** A lean navigation index of what you are and where the important pages are. Copy `assets/llms.txt.template`. Keep it a link index, not prose.
3. **Add `SoftwareApplication` / `Organization` JSON-LD** to the homepage with `name`, `description`, `url`, `offers`, and `sameAs`. See `references/identity.md`.
4. **Publish an OpenAPI spec** at `/openapi.json` if you have any API. Copy `assets/openapi.skeleton.json`. This single file unlocks most of the integration step.
5. **Document machine auth.** A self-serve path to an API key or an OAuth client-credentials flow, written so an agent can complete it with no human. See `references/auth.md`.
6. **Ship an MCP server** if agents will take actions (not just read). Expose it at a discoverable path and add `assets/mcp-server-card.template.json`. See `references/integration.md`.
7. **Return JSON errors, not HTML,** from every API path - including unknown paths and auth failures.
8. **If you sell something, expose an agent-payable path.** A machine-completable checkout and at least one agent payment protocol an agent can complete on its own. See `references/payments.md`.
9. **When a decision genuinely needs a human, render a UI, not a wall of text.** Use an MCP App for that confirm / select / authorize moment. See `references/ux-handoff.md`.

That baseline moves a product from invisible to usable. The sections below add depth.

## Find you - Discovery

Goal: an agent searching for a capability, or following a registry, lands on you.

- `/llms.txt` (or `/.well-known/llms.txt`): a markdown nav index, 100+ chars of real content, starting with a heading and linking to docs, API, pricing, MCP. Not a placeholder, not your marketing homepage. Template: `assets/llms.txt.template`.
- `sitemap.xml` and a `robots.txt` with an explicit AI-crawler policy.
- Register where agents look: MCP registries (Smithery, mcp.so, the official registry, GitHub, npm), package registries (npm/PyPI) for any SDK or CLI, and `skills.sh` if you publish an agent skill.
- Do not let your WAF or bot detection 403 the major AI crawler user agents (ChatGPT-User, ClaudeBot, Google-Extended, GPTBot). A block here is invisibility.
- Brand and developer-resource discoverability: searching your product name should surface your own docs and API first.

Detail and registry list: `references/discovery.md`.

## Understand you - Identity

Goal: an agent reads a few files and knows exactly what you do, when to use you, and how.

- A consistent, machine-readable description across `<title>`, meta description, Open Graph tags, and JSON-LD.
- `SoftwareApplication` / `Product` JSON-LD with rich fields; `Organization` schema with `contactPoint`; `sameAs` links to Wikipedia, Wikidata, LinkedIn, GitHub.
- Documentation with depth: quickstart, auth walkthrough, API reference, code examples, SDK install - linked from the homepage and reachable without JS.
- Machine-readable pricing: a `/pricing` page and ideally `/pricing.md` with plan tiers and costs.
- Explicit when-to-use guidance for agents (in `llms.txt` or an agent file) - the most underused identity signal.
- Trust anchors: real About, Contact, and Privacy pages.

Detail, JSON-LD shapes, and the well-known file set: `references/identity.md`.

## Access you - Auth and access

Goal: an agent can get credentials and act, with zero human steps where possible.

- A self-serve developer path to credentials (a portal or console that issues an API key on sign-up - no sales call, no manual approval queue).
- For delegated access, OAuth 2.0 with `/.well-known/openid-configuration`, scoped permissions, and PKCE. For machine-to-machine, a `client_credentials` grant.
- Document agent and M2M auth explicitly. Consider emerging conventions: `/auth.md`, `/.well-known/oauth-protected-resource` (RFC 9728), `WWW-Authenticate: Bearer resource_metadata=...` 401 hints.
- Minimise onboarding friction: free tier, sandbox / test mode, test credentials, and ideally some zero-auth read access.
- Never gate the machine path behind a captcha or a human-only email-verification wall.

Detail and the agent-auth bootstrap chain: `references/auth.md`.

## Use you - Integration

Goal: an agent can operate the product end to end, recover from errors, and not break on your next release.

- A public API with reachable endpoints and a published OpenAPI spec (`/openapi.json`). Template: `assets/openapi.skeleton.json`.
- An MCP server when agents take actions: full handshake over Streamable HTTP, named tools with clear descriptions and typed input schemas, `readOnlyHint` / `destructiveHint` annotations on mutating tools, structured JSON-RPC errors, and a discoverable `/.well-known/mcp/server-card.json`. Template: `assets/mcp-server-card.template.json`.
- Robust API ergonomics: JSON (never HTML) error bodies, a typed error model (`application/problem+json`), documented rate limits plus `RateLimit-*` headers, `Idempotency-Key` on mutations, cursor pagination, an async-job pattern (202 + status poll), and a versioning / deprecation policy.
- SDKs in the major languages, a CLI, and webhooks with signature verification, where they fit.

Detail, MCP tool-design rules, and the REST-vs-GraphQL matrix: `references/integration.md`.

## Pay you - Agentic commerce

Goal: where money changes hands, an agent can complete the transaction - a purchase, a subscription, a settlement - on its own, without a human stepping in for the payment itself. Paying is part of what an agent does autonomously on a user's behalf, so build it to be completed end to end.

This step applies only to products that sell. If yours has no commerce surface, skip it; it does not make you less agent-ready.

- A machine-completable checkout: a path an agent can drive (API or MCP), not a human-only web funnel with a captcha at the end.
- At least one agent payment protocol - these are complementary, so supporting any one is meaningful: **x402** (HTTP 402 + `PAYMENT-REQUIRED`), **ACP** (Agentic Commerce Protocol - `/checkout_sessions`, delegated payment), **UCP** (`/.well-known/ucp` profile via the `UCP-Agent` header), **AP2** (signed SD-JWT mandates), **MPP** (`x-payment-info` OpenAPI extension + 402).
- Machine-readable pricing (`/pricing.md`) so an agent knows the cost before it commits.
- Structured receipts and errors, paired with `Idempotency-Key` so a retried payment never double-charges.

Detail and per-protocol build notes: `references/payments.md`.

## Hand back to you - In-agent experience

Goal: for the decision an agent should not make alone (a payment a user must explicitly authorize, a final confirmation, a visual choice text cannot capture), the agent renders a UI the human acts on inside the agent surface, then resumes - instead of dumping a wall of text or dead-ending.

This comes last because it is the exception, not the rule: an agent does everything above on its own and only hands back when a human genuinely must decide. It is also where Ora has the most direct authority - the team helped establish MCP Apps, the open standard for interactive UI in MCP.

- **Identify the genuine handoff moments.** Irreversible or high-stakes actions, a payment a user must explicitly authorize, legal consent, and choices that are faster and safer made visually (seat maps, plan tiers, complex configuration). Everything else the agent should do on its own - over-inserting human gates defeats the automation.
- **Render an interactive view with MCP Apps.** An MCP tool can carry an associated UI resource (a `ui://` URI registered as an MCP resource - typically an HTML/component template) that the host (Claude, ChatGPT, and other MCP hosts) renders in a sandbox. The user interacts with a real control, and the result flows back to the agent, which resumes. A confirmation card, a plan-tier picker, a seat map, a payment-authorization view - integrity preserved, no error-prone free-text round-trip. Template: `assets/mcp-app-tool.example.json`.
- **For web GUIs an agent drives directly,** keep the accessibility tree operable: native controls (`<button>`, `<a href>`, `<input>`), an accessible name on every control, labeled form fields, and landmark/heading structure. Div-soup with `onclick` is invisible to an agent operating by role and name. Building for screen readers builds for agents.
- **Make the flow resumable:** clear machine-readable state on what the human chose, no captcha at the decision point, and a return path (callback/poll/event) so the agent knows the human is done.

Detail, the MCP Apps build steps, and the accessibility-tree checklist: `references/ux-handoff.md`.

## Verify and discover with Ora (optional)

Ora scans these same surfaces at run time, so you can close the loop on what you built and see exactly where an agent would lose your product. Two ways to use it:

**REST (quickest):**

```bash
# Cached score (fast)
curl https://ora.ai/api/score/yourdomain.com

# Or run a fresh scan
curl -X POST https://ora.ai/api/scan -H "Content-Type: application/json" \
  -d '{"url":"yourdomain.com"}'
```

`scripts/verify-with-ora.sh` wraps this; the score breaks down by layer.

**MCP (agent-native):** connect to Ora's MCP server at `https://ora.ai/api/mcp` (Streamable HTTP) and call its tools - `scan_domain` and `get_score` to verify what you built, `discover_products` to see who ranks for your category, `get_feedback` to read what other agents experienced with a product. In an MCP Apps host these render as interactive score cards and tables.

Full endpoint and tool reference, plus how to use Ora inside the build loop: `references/verify-with-ora.md`.

## Anti-patterns to avoid

- **Client-only rendering with no fallback.** If the meaningful content only exists after JS runs, AI crawlers see an empty shell.
- **HTML error pages from API routes.** An agent expecting JSON gets an unparseable page and gives up.
- **Human-only onboarding.** Sales-call-to-get-a-key, captcha walls, and manual approval all stop an agent cold.
- **A captcha at the checkout or confirm step.** It blocks the one moment an agent most needs to complete.
- **A text-only handoff for a visual decision.** Asking an agent to relay seat numbers or plan tiers as free text invites errors a simple UI would prevent.
- **A marketing homepage masquerading as `llms.txt`.** The file must be a real, lean nav index.
- **An MCP server with vague, undescribed tools.** Thin descriptions and schemas mean an agent cannot tell what a tool does or how to call it.
- **Naming a backend vendor in agent-facing copy.** Describe the capability, not the implementation - it goes stale and leaks decisions.
- **Treating agent-readiness as a one-time checkbox.** Protocols evolve; re-verify when you ship public-surface changes.

## How to apply this skill in a build task

1. Identify which step of the journey the task touches (an API change is "use you" / integration; a confirm screen is "hand back to you"; a checkout is "pay you").
2. Read that step's reference file before writing code.
3. Implement the change with the step's patterns and copy any relevant template from `assets/`.
4. Cross-check against the anti-patterns above.
5. If the surface is public, suggest verifying with the ora scan once deployed.
