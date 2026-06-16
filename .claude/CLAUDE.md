# Claude Project Instructions

Frontend-only Next.js App Router project with TypeScript and Tailwind CSS.

## Rules
Use `.claude/rules/` as the source of truth:
`nextjs`, `typescript`, `tailwind`, `accessibility`, `data-fetching`, `state-management`, `forms`, `performance`, `code-quality`, `response-style`.

## Defaults
- Frontend-only unless explicitly requested: no backend services, API routes, DB schemas/access, auth/session, server-action mutations, private env assumptions, or invented contracts.
- No new packages unless clearly needed and approved.
- Prefer Server Components; use Client Components only for state, effects, handlers, browser APIs, forms, animation, or client-only libraries.
- Reuse existing components, utilities, routes, styles, and conventions before creating new ones.
- Keep TypeScript strict, Tailwind consistent, UI accessible/responsive, and changes scoped.
- Handle loading, empty, error, disabled, and success states when relevant.
- Validate with existing tooling when practical; never claim checks passed unless run.

## Default Folders
Follow existing conventions first:

```txt
src/app/ routes
src/components/ui/ shared UI
src/components/layout/ layout UI
src/components/features/ feature UI
src/hooks/ hooks
src/lib/ utilities
src/types/ shared types
src/constants/ constants/mock data
src/styles/ global styles
```
