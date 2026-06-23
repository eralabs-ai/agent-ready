# Auth and access

Can an agent authenticate and act without a human in the loop? Most agent failures happen here: the product is discoverable and understood, but the agent cannot get past the front door.

## Self-serve credentials

The single most important property: an agent (or the developer it works for) can obtain credentials with no human gate.

- A developer portal, console, or dashboard that issues an API key on sign-up.
- No "contact sales for an API key", no manual approval queue, no human-only email link required before the key works for read access.
- A free tier or trial so an agent can evaluate before committing.

## OAuth and scopes (delegated access)

When an agent acts on behalf of a user:

- Publish `/.well-known/openid-configuration` (and, for resource servers, `/.well-known/oauth-authorization-server`, RFC 8414).
- Support PKCE with the `S256` code challenge method.
- Define scoped permissions so an agent requests only what it needs. Declare them in OpenAPI `securitySchemes` and document them.

## Machine-to-machine

For server-side or autonomous agents, support the OAuth `client_credentials` grant, and document it clearly alongside API-key auth. State which flow to use when.

## Agent-auth conventions (emerging)

A growing set of conventions lets an agent bootstrap auth with no prior knowledge. Adopt the ones that fit:

- **`/auth.md`**: a markdown walkthrough (Discover, Pick a method, Register, Claim, Use, Errors, Revocation) describing how an agent registers and authenticates. Served as `text/markdown`, 200+ chars, starting with a heading.
- **`/.well-known/oauth-protected-resource`** (RFC 9728): a `resource` field plus `authorization_servers`, `scopes_supported`, `bearer_methods_supported`.
- **`WWW-Authenticate: Bearer resource_metadata=...`**: API paths returning 401 with this header point an agent at the protected-resource metadata, so it can discover how to authenticate from a bare unauthorized response.
- **`/.well-known/api-catalog`** (RFC 9727) to advertise your API surfaces.

These are optional and evolving; pick what matches your stack rather than implementing all of them.

## Minimise onboarding friction

Audit the path from "agent arrives" to "agent makes its first successful call". Reduce every step:

- Free tier or generous trial.
- A sandbox / test mode with test credentials, so an agent can exercise the API without real side effects.
- Some zero-auth read access (a public read endpoint, a discovery endpoint) so an agent can evaluate before authenticating.
- Clear, machine-readable error messages when auth fails, telling the agent what to do next.

## Never do this

- A captcha on the machine path. Captchas are designed to stop automation - they stop your agent users too.
- Human-only email verification required before any API access works.
- Auth docs that exist only as screenshots or video. An agent reads text.

## Payments (only where agents transact)

If your product sells something, an agent needs a machine-completable path to pay you - this is the "pay you" pillar, covered in full in `payments.md` (machine-completable checkout, agent payment protocols, idempotent charges). It is a distinct surface from auth; do not conflate getting credentials with settling a payment. If your product has no commerce surface, skip it entirely.
