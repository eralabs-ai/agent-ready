# Integration

Can an agent operate the product end to end - call it, recover from errors, and not break on your next release? This is the plumbing.

## A public, documented API

- Reachable endpoints (REST at `/api`, `/v1`; or GraphQL at `/graphql` with introspection).
- A published OpenAPI spec at `/openapi.json` (or `/swagger.json`), valid against a known schema version. This one file unlocks most of this layer - it lets an agent understand every operation, type, and auth scheme without guessing. Template: `assets/openapi.skeleton.json`.
- An API behind a key still counts as public as long as the spec is published or the endpoint returns a clean 401. The point is discoverability, not anonymity.

## MCP server (when agents take actions)

If agents will do more than read, ship an MCP server. It is the cleanest action surface for agents.

- **Transport**: Streamable HTTP (modern), not legacy SSE only.
- **Handshake**: a proper `initialize` exchange advertising server `name`, `version`, and `instructions` (use `instructions` for when-to-use guidance).
- **Tools**: clear, descriptive names (snake_case or camelCase, 4+ chars, not generic like `run`). Each tool needs a description (20+ chars) and a typed input schema with `required[]` fields.
- **Annotations**: `readOnlyHint` on read tools, `destructiveHint` on mutating ones. Critical for safe agent use - it tells the agent which calls have side effects.
- **Errors**: structured JSON-RPC errors with `code` and `message` for invalid or malformed calls.
- **Resources**: if you advertise the `resources` capability, `resources/list` must return real, readable resources.
- **Discovery**: a `/.well-known/mcp/server-card.json` for pre-connection discovery (name, description, version, serverUrl, tools[]). Keep the advertised tool count in sync with the live server - drift downgrades trust. Template: `assets/mcp-server-card.template.json`.

A docs MCP (read-only content search) and a product MCP (authenticated actions) are different shapes. Docs MCPs should be public and focused (1-3 tools); product MCPs should require auth and can be broader. Shipping both is the strong pattern for products with a public docs surface and an authenticated business API.

## API ergonomics agents depend on

These are the difference between an agent succeeding and silently failing:

- **JSON errors, never HTML.** Probe an invalid path and an auth failure - both must return JSON, not an HTML error page. An agent expecting JSON cannot parse a 404 page.
- **Typed error model.** Use `application/problem+json` (or, in GraphQL, typed `Error` types / Relay-style `userErrors` / `extensions.code`).
- **Rate limits.** Document them, and return `RateLimit-*` / `X-RateLimit-*` / `Retry-After` response headers so an agent can back off correctly instead of hammering.
- **Idempotency.** Support an `Idempotency-Key` header on mutation endpoints (or `clientMutationId` in GraphQL) so a retried call after a timeout does not double-charge or double-create.
- **Pagination.** Cursor-based (preferred) or offset-based, with a clear shape. In GraphQL, Relay-style `Connection` + `PageInfo`.
- **Async jobs.** For long-running work, return `202 Accepted` with a status-polling endpoint, so an agent does not block on a request that will time out.
- **Versioning and deprecation.** URL or header versioning, with `Sunset` / `Deprecation` headers and a documented policy, so an agent built on you today does not break when you ship v2.

## SDKs, CLI, webhooks

- SDK packages in the major languages (npm, PyPI, Go, RubyGems), well-named so they are discoverable.
- A CLI (npm / PyPI / Homebrew) where it fits.
- Webhooks with signature verification (HMAC-SHA256, `X-Signature` or similar) so an agent can trust and react to events.
- `function calling` compatibility: an OpenAPI spec that maps cleanly to tool/function schemas across model providers.

## REST vs GraphQL

The same concerns apply to both; the implementation differs:

| Concern | REST | GraphQL |
|---|---|---|
| Schema | OpenAPI at `/openapi.json` | Introspectable schema with descriptions |
| Errors | `application/problem+json` | Typed `Error` / `userErrors` / `extensions.code` |
| Pagination | cursor or offset fields | Relay `Connection` + `PageInfo` |
| Rate limits | `RateLimit-*` headers + 429 | `@cost` / `@rateLimit` directives, cost headers |
| Idempotency | `Idempotency-Key` header | `clientMutationId` / idempotency arg |
| Versioning | URL/header version, `Sunset` | `@deprecated` on fields |
