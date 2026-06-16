name: performance-review
description: Review frontend performance for rendering, bundle, images, state, and loading.
input: Pages, components, diffs, build output, Lighthouse/bundle notes, concerns.
output: Prioritized performance findings with concrete fixes and validation notes.

## Priorities
1. Server/Client Component boundaries and unnecessary `"use client"`.
2. Client bundle size, heavy deps/imports, dynamic import value.
3. Re-renders, broad context, duplicated derived state, unjustified memoization.
4. Duplicate/client-side data loading and stale requests.
5. Images/media size, dimensions, lazy loading, layout shift.
6. Loading UX, list rendering, Tailwind runtime class generation.

## Rules
- Prefer practical user-visible improvements; avoid speculative optimization.
- Preserve accessibility and project conventions.
- Do not add perf packages, analytics, backend services, API routes, caching infra, polling/realtime, or deps unless requested/approved.

## Finding Format
- Severity: `blocking`, `major`, `minor`, or `suggestion`.
- Location: path and line/section when available.
- Issue, measured/likely impact, concrete fix.

## Severity
- `blocking`: build/runtime failure or unusable core performance.
- `major`: significant bundle/render/loading/layout-stability issue.
- `minor`: localized inefficiency.
- `suggestion`: optional low-risk improvement.

## Validation
- Use existing typecheck/lint/build/tests, configured bundle analysis/Lighthouse, or manual loading checks when possible.
- Distinguish measured issues from likely risks; never claim checks unless run.
