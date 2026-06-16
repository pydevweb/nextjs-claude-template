name: loading-empty-error
description: Design accessible loading, empty, error, success, and disabled UI states.
input: Component/page/async flow, data assumptions, required states.
output: State UI implementation or focused state-handling guidance.

## Flow
1. Identify relevant states only.
2. Separate loading from empty and error; never show empty before loading finishes.
3. Keep messages short, clear, actionable, and consistent with existing UI.
4. Reuse components/patterns; keep layout stable and responsive.
5. Make dynamic states accessible and typed.

## State Rules
- Loading: show when delay is visible; use route `loading.tsx` or local pending; disable duplicate actions when useful.
- Empty: no data after load; explain what is missing and next action if any.
- Error: recoverable failure; friendly message plus retry/recovery when possible; no stack/raw codes/backend details.
- Success: specific feedback; do not overclaim save/send/persistence.
- Disabled: visually and programmatically disabled; readable text; explain non-obvious reasons.

## Accessibility / TS
- Do not rely on color alone; preserve focus.
- Use semantic messages, `role="status"`/`role="alert"` sparingly, `aria-describedby`/`aria-invalid` for form errors.
- Model complex async flows with finite/discriminated union states; caught errors are `unknown` and narrowed.

## Response
- Provide complete relevant code when requested; state frontend-only assumptions and validation only if run.
