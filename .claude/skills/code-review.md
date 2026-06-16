name: code-review
description: Review frontend code for correctness, maintainability, accessibility, performance, and type safety.
input: Files, diffs, PR content, feature context, or review focus.
output: Prioritized findings with concrete fixes; brief approval note if no issues.

## Priorities
1. Correctness/user behavior regressions.
2. TypeScript safety.
3. Accessibility.
4. Server/Client Component boundaries.
5. State/data-fetching correctness.
6. Performance/bundle impact.
7. Maintainability, styling, responsive consistency.

## Rules
- Focus on meaningful risks, not preference.
- Respect existing conventions; avoid backend/API/auth/package/broad-refactor recommendations unless clearly in scope.
- Distinguish required fixes from optional improvements.

## Finding Format
- Severity: `blocking`, `major`, `minor`, or `suggestion`.
- Location: path and line/section when available.
- Issue, practical impact, concrete fix.

## Severity
- `blocking`: build/runtime failure, data loss, severe a11y failure, or boundary violation.
- `major`: likely bug, broken UX, unsafe types, hydration issue, or major maintainability risk.
- `minor`: localized correctness/consistency/a11y/readability issue.
- `suggestion`: optional low-risk improvement.

## Checklist
- Behavior matches request; no unintended breakage.
- App Router, Server/Client, typed props/data, async/form states, a11y, `next/link`, Tailwind, deps, imports, and frontend-only boundaries are sound.
- State validation limits; never claim tests/builds passed unless run.
