name: page-implementation
description: Implement focused, accessible, responsive Next.js App Router pages.
input: Page requirements, route path, layout context, data assumptions, UI states.
output: Complete page implementation plus brief placement/assumption/validation notes.

## Flow
1. Inspect existing route/component/layout patterns.
2. Confirm route responsibility; use `src/app/` App Router conventions.
3. Make `page.tsx` a Server Component by default; move interactivity into small Client Components.
4. Reuse existing layout/UI/feature components; extract only for real reuse/complexity.
5. Add metadata when relevant.
6. Build semantic, responsive, accessible structure with clear primary heading.
7. Handle relevant loading, empty, error, disabled, and success states.

## Rules
- Use `layout.tsx`, `loading.tsx`, `error.tsx`, `not-found.tsx`/`notFound()` only when appropriate.
- No backend services, API routes, DB/auth/session/business logic, invented contracts, or packages unless requested/approved.
- Use `next/link` for internal navigation; buttons for actions; `next/navigation` hooks only in Client Components.
- Use Tailwind matching existing patterns; prevent overflow; keep imports/TS clean.
- Use `next/image` when practical with dimensions/layout constraints and correct alt text.

## Data / State
- Reuse existing data utilities; keep assumptions explicit and frontend-only.
- Mock/static data only when appropriate and clearly isolated.
- Keep client state local/minimal.

## Response / Validation
- Provide complete requested files; mention suggested path and assumptions if helpful.
- Mention typecheck/lint/build/tests/manual route review only if actually run.
