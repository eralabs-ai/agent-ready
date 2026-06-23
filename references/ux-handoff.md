# Hand back to you - In-agent experience (UX handoff)

When a decision genuinely needs a human - a payment, a final confirmation, a visual choice text cannot capture - can the agent hand control back to a UI a human can act on, then resume? This is the least understood layer and often the one that breaks an otherwise-ready product. It is also where Ora has the most direct authority: the team helped establish MCP Apps, the open standard for interactive UI in MCP.

## Identify genuine handoff moments

Not everything needs a human. Hand back only at moments where a human must, or clearly should, decide:

- **Irreversible or high-stakes actions**: confirming a purchase, deleting data, signing a contract.
- **Payments**: entering or authorising payment details.
- **Legal or consent gates**: accepting terms, granting permissions.
- **Visual or spatial choices**: selecting seats in a theater, picking a plan tier from a comparison, configuring something with many interacting options. A UI prevents typos and wrong selections and is faster and clearer than text.

Everything else the agent should be able to do on its own. Over-inserting human gates defeats the purpose of agent automation.

## Render an interactive view with MCP Apps

At a handoff moment, return an interactive UI rather than a wall of text. MCP Apps is the interactive-UI extension to MCP: an MCP tool carries an associated UI resource that the host (Claude, ChatGPT, and other MCP hosts) renders as a real, sandboxed view the human can operate. Typical views:

- A confirmation card with the exact action and a confirm/cancel control.
- A selection widget (plan tiers, seat map, date picker) the human operates directly.
- A payment view handled by the host's secure surface.

The agent presents the view, the human acts, and the result flows back to the agent, which resumes - integrity preserved, no error-prone free-text round-trip.

### How it works

1. **Register a UI resource.** The server exposes a UI template addressed by a `ui://` URI (an MCP resource - usually a self-contained HTML/component document the host can render in a sandbox).
2. **Associate it with a tool.** The tool that needs a human decision references that `ui://` resource, so when the agent calls the tool the host knows to render the view instead of (or alongside) returning text. See `assets/mcp-app-tool.example.json` for the shape.
3. **Pass the data the view needs.** The tool returns structured data (the plan tiers, the seat map, the order summary) that the UI renders. Keep the rendering data and the machine-readable result separate.
4. **Receive the human's choice back.** The user's interaction produces a structured result that returns to the agent, which continues the task with the decision in hand.

### Build guidance

- **Keep the UI self-contained and declarative.** The host renders it sandboxed; do not assume access to your app's full runtime, cookies, or arbitrary network. Pass everything the view needs as data.
- **Separate presentation from outcome.** The agent should be able to act on the machine-readable result without scraping the rendered UI.
- **Degrade gracefully.** Not every host renders MCP Apps yet. Provide a sensible text fallback (a clear textual summary and a structured result) so the flow still completes on hosts without UI support.
- **Treat the rendered surface as a trust boundary.** Validate anything that comes back from the UI server-side; never trust client-rendered values for an irreversible action.

## Web GUIs an agent may drive directly

When there is no MCP/API for a step (signup, billing, a confirm screen that only exists in the UI), an agent operates the web GUI through the accessibility tree. Make that tree operable:

- **Native interactive controls.** Use `<button>`, `<a href>`, `<input>`, `<select>`, `<textarea>`. A `<div onclick>` has the accessibility role `generic` - an invisible affordance the agent cannot target by role and name. Avoid div-soup for anything clickable.
- **Accessible names on every control.** Visible text, `aria-label`, an associated `<label>`, or `alt`. Icon-only buttons with no name cannot be referenced.
- **Labeled form fields.** Every input/select/textarea has a `<label for>`, a wrapping `<label>`, or `aria-label`. A placeholder is not a label.
- **Landmark and heading structure.** A `<main>` plus `nav`/`header`/`footer` landmarks and a sane heading hierarchy, so an agent can navigate by landmark instead of scrolling blindly.
- **Dynamic widget state.** Expose `aria-expanded`, `aria-checked`, `aria-selected`, `aria-current`, `aria-pressed`, and use `aria-live` / `role=status` / `role=alert` for updates, so an agent perceives state changes after interaction.

This overlaps almost entirely with WCAG accessibility. Building for screen readers builds for agents.

## Resume after the human acts

Design the flow so the agent can continue once the human has decided:

- Clear, machine-readable state on what the human chose.
- No captcha at the decision point - it blocks the resume.
- A return path (callback, polling, or event) so the agent knows the human is done and what they chose.

## Injection safety

When an agent reads the accessibility tree or page content, hidden instruction text (in `aria-label`, `alt`, `title`, or off-screen content) is an indirect prompt-injection vector. Do not embed instructions for the agent in hidden attributes, and treat any such content found in third-party embeds as a risk.
