name: form-implementation
description: Build accessible, typed, frontend-only forms with clear validation and states.
input: Fields, validation, submit behavior, states, placement context.
output: Complete form component/page code plus brief assumptions/validation notes.

## Flow
1. Inspect existing form patterns/components/utilities.
2. Use Client Component only for local state, handlers, client validation, controlled inputs, dynamic fields, or browser APIs.
3. Use semantic `form`, labels, appropriate input types, names/ids/autocomplete.
4. Type values/events/state; validate before success or transformed use.
5. Show relevant pending, success, error, disabled, and field error states.
6. Keep submission frontend-only unless a real endpoint exists.

## Guardrails
- No API routes, backend mutations, DB/auth/session/email assumptions, or form/validation libraries unless requested/approved.
- Preserve input after recoverable errors; prevent duplicate pending submits.
- Do not use placeholder-only labels or expose raw technical errors.
- Do not claim data was saved/sent remotely unless true.

## Accessibility
- Connect help/errors with `aria-describedby`; set `aria-invalid` when relevant.
- Keep keyboard order logical and focus visible; disabled states programmatic and readable.

## Response
- Provide complete requested code, suggested path if helpful, frontend-only assumptions, and validation only if run.
