# UX handoff

When a decision genuinely needs a human - a payment, a final confirmation, a visual choice text cannot capture - can the agent hand control back to a UI a human can act on, then resume? This is the least understood layer and often the one that breaks an otherwise-ready product.

## Identify genuine handoff moments

Not everything needs a human. Hand back only at moments where a human must, or clearly should, decide:

- **Irreversible or high-stakes actions**: confirming a purchase, deleting data, signing a contract.
- **Payments**: entering or authorising payment details.
- **Legal or consent gates**: accepting terms, granting permissions.
- **Visual or spatial choices**: selecting seats in a theater, picking a plan tier from a comparison, configuring something with many interacting options. A UI prevents typos and wrong selections and is faster and clearer than text.

Everything else the agent should be able to do on its own. Over-inserting human gates defeats the purpose of agent automation.

## Render an interactive view (MCP Apps)

At a handoff moment, return an interactive UI rather than a wall of text. With MCP Apps / interactive MCP responses, an MCP tool can render a real view in the host (Claude, ChatGPT, and other MCP hosts):

- A confirmation card with the exact action and a confirm/cancel control.
- A selection widget (plan tiers, seat map, date picker) the human operates directly.
- A payment view handled by the host's secure surface.

The agent presents the view, the human acts, and the flow resumes with the human's decision - integrity preserved, no error-prone free-text round-trip.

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
