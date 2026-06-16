name: component-creation
description: Create clean, typed, reusable React components for a frontend-only Next.js project.
input: Requirements, usage, props, UI states, placement context.
output: Complete component code plus brief placement/assumption notes.

## Flow
1. Inspect existing components/conventions.
2. Choose Server Component by default; use Client Component only for state/effects/handlers/browser APIs/client-only libs.
3. Define clear typed props and one focused responsibility.
4. Use semantic markup, Tailwind, responsive layout, keyboard access, labels/alt/focus as relevant.
5. Place shared UI in `src/components/ui/`, layout in `src/components/layout/`, feature UI in `src/components/features/`, route-only code near route, hooks in `src/hooks/`, shared types in `src/types/`.

## Guardrails
- No premature generic abstraction, non-serializable Server-to-Client props, backend assumptions, or new packages without approval.
- Handle loading, empty, error, disabled, and success states only when relevant.
- Keep imports clean and explanation brief; provide complete file content when requested.
