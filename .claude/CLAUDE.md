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

## Design System
- Treat the root `DESIGN.md` file as the source of truth for the site's visual design.
- Before creating or modifying UI, review `DESIGN.md` and apply its design tokens, including colors, typography, spacing, border radius, and component definitions.
- Preserve the design language described in `DESIGN.md`: loud, playful, gaming-native, deep-indigo canvas, Blurple accents, electric green, vibrant magenta, generous rounded shapes, and Vazirmatn typography.
- Prefer mapping `DESIGN.md` tokens into Tailwind classes or local design constants instead of hardcoding unrelated visual values.
- New pages, components, layouts, and states should feel consistent with the `DESIGN.md` system unless the user explicitly asks for a different direction.
- If an existing component conflicts with `DESIGN.md`, adjust it toward the design system while keeping accessibility, responsiveness, and code quality intact.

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
