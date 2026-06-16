name: ui-refactor
description: Refactor UI for clarity, reuse, consistency, accessibility, and maintainability without behavior changes.
input: Existing UI code, refactor goal, affected files, constraints, behavior to preserve.
output: Focused UI refactor with summary, assumptions, validation notes.

## Flow
1. Inspect current components/pages/styling patterns.
2. Choose the smallest refactor that addresses the goal.
3. Preserve user-facing behavior and visual design unless change is requested/required.
4. Reuse existing components/utilities/Tailwind conventions.
5. Extract reusable UI only for real duplication or complexity.
6. Keep Server/Client boundaries, TypeScript, accessibility, and responsive behavior intact.
7. Validate with existing commands/manual comparison when possible.

## Targets
- Split oversized components when readability improves.
- Simplify conditional rendering and Tailwind class usage.
- Remove duplicate/conflicting classes and unused imports/props/state/helpers/types.
- Improve names, reduce avoidable `"use client"` scope, replace duplicated state with derived values.
- Move reusable UI to appropriate `src/components/` folders.

## Guardrails
- No broad rewrites, route/data/API changes, backend logic, API routes, packages, weakened TS, removed labels/focus/keyboard behavior, or new architecture unless requested.
- Preserve spacing, colors, typography, layout patterns, and responsive behavior unless asked to change them.
- Pass only serializable props across Server/Client boundaries.

## Response
- Briefly summarize refactor, behavior preservation, changed files, and validation only if run.
