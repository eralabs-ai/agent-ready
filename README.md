# agent-ready

An Agent Skill that helps coding agents build software other AI agents can actually use - discoverable, understandable, authenticatable, integrable, and able to hand back to a human when needed.

Published by [Ora](https://ora.ai), the standard for how AI agents choose who to work with. It works across every [agentskills.io](https://agentskills.io) client (Claude Code, Cursor, Copilot, Gemini CLI, Windsurf, and more).

## Install

```bash
npx skills add eralabs-ai/agent-ready
```

Install globally (available across all your projects):

```bash
npx skills add eralabs-ai/agent-ready -g -y
```

## What it does

Agents do not present a list of options the way a search engine does - they choose one product and act on a user's behalf. A product an agent cannot find, understand, authenticate to, or operate is invisible to that decision and fails silently.

`agent-ready` is a build-time companion. When a coding agent designs an API, auth flow, docs, an MCP server, `llms.txt`, or any public surface, this skill makes it bake agent-readiness in across five layers:

1. **Discovery** - can an agent find you in the registries and searches it checks?
2. **Identity** - does an agent understand what you do and when to use you?
3. **Auth and access** - can an agent authenticate and act without a human in the loop?
4. **Integration** - can an agent operate the product end to end?
5. **UX handoff** - when a decision needs a human, can the agent hand back to a UI a human acts on?

Each layer has a reference file with concrete patterns and pitfalls (`references/`), and copy-and-fill templates for `llms.txt`, OpenAPI, an MCP server card, and an A2A agent card live in `assets/`.

## Verify what you built

Ora measures the same five layers at run time. After shipping, verify:

```bash
curl https://ora.ai/api/score/yourdomain.com
```

A convenience wrapper is in `scripts/verify-with-ora.sh`. See [ora.ai](https://ora.ai) for the full methodology.

## Layout

```
SKILL.md           the skill an agent loads: when-to-use + 5-layer build guide
references/         deep detail per layer, loaded on demand
assets/             templates: llms.txt, OpenAPI, MCP server card, agent card
scripts/            verify-with-ora.sh
```

## License

[MIT](LICENSE)
