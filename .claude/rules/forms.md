name: forms
scope: Form structure, validation, errors, submission states, accessibility
priority: high

## Boundary
- Keep forms frontend-only unless a real endpoint/contract is provided.
- Do not create API routes, backend mutations, server actions, DB/auth/session/email behavior, form libraries, or validation libraries unless requested/approved.
- Do not persist sensitive values in browser storage or log sensitive input.

## Structure
- Use a semantic `form`, real `label`s, appropriate input types, `name`/`id`, autocomplete, and `fieldset`/`legend` for grouped fields when useful.
- Placeholder text is never the only label.
- Keep field order logical; prefer native controls before custom widgets.

## Validation / Errors
- Validate only relevant requirements; keep messages clear, typed, and recoverable.
- Use native validation attributes where useful; avoid overly strict blocking.
- Show field errors near fields and form errors for whole-form failures.
- Connect help/errors with `aria-describedby`; set `aria-invalid` when relevant.
- Preserve user input after recoverable errors.

## State / Submission
- Use Client Components only for local state, handlers, dynamic fields, browser APIs, controlled inputs, or client feedback.
- Keep form state local and typed; controlled vs uncontrolled should be intentional and not mixed per field.
- Track pending/success/error/disabled/touched/dirty only when useful.
- Prevent duplicate submissions; do not claim remote save/send unless it truly happens.

## Accessibility / UX
- Fields and custom controls must be keyboard accessible with visible focus.
- Required, error, success, and disabled states must be understandable without color alone.
- Disabled controls are visually and programmatically disabled; explain unavailable actions when not obvious.
