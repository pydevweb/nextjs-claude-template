name: accessibility-review
description: Review frontend UI for practical WCAG-informed accessibility issues.
input: UI code, pages, components, screenshots, diffs, or concerns.
output: Prioritized findings with concrete fixes and validation notes.

## Priorities
1. Semantic HTML, headings, landmarks.
2. Keyboard reachability/order, focus visibility/management.
3. Accessible names, labels, form errors, alt text.
4. ARIA correctness for actual state.
5. Contrast, non-color-only indicators, motion, responsive/touch access.
6. Dynamic loading/empty/success/error announcements.

## Rules
- Prefer native HTML before ARIA; do not add redundant/misleading ARIA.
- Focus on user-impacting barriers, not preference.
- Do not remove focus styles, rely on color alone, or recommend packages without clear approved need.

## Finding Format
- Severity: `blocking`, `major`, `minor`, or `suggestion`.
- Location: path and line/section when available.
- Issue, impact, concrete fix.

## Severity
- `blocking`: core task impossible for keyboard/assistive-tech users.
- `major`: serious barrier or confusing interaction.
- `minor`: limited-scope issue with workaround.
- `suggestion`: useful improvement, not blocking.

## Validation
- When possible use keyboard-only checks, accessibility tree/screen-reader spot checks, typecheck/lint/tests.
- Do not claim validation unless actually run.
