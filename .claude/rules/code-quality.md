name: code-quality
scope: Maintainability, structure, naming, reuse, consistency
priority: high

## Principles
- Make focused, minimal, reviewable changes that solve the request.
- Follow existing project structure, conventions, components, utilities, and styling.
- Prefer simple readable code over clever abstractions; extract only for real reuse or complexity.
- Keep frontend-only boundaries: no backend services, API routes, auth, DB/session assumptions, new packages, or broad restructuring unless requested/approved.

## Organization
- Route files compose; reusable UI goes in `src/components/`, feature UI in `src/components/features/`, layout UI in `src/components/layout/`.
- Shared code belongs in established `src/lib/`, `src/types/`, `src/constants/`, `src/hooks/`, or component folders.
- Keep files cohesive; avoid circular deps, unused code/imports, unrelated formatting, generated-file edits, and accidental public API changes.

## Readability
- Use descriptive names, early returns when clearer, shallow control flow, and readable conditional rendering.
- Keep components/functions purpose-driven.
- Comment only non-obvious decisions or constraints.

## Safety
- Preserve TypeScript strictness; avoid `any`, unsafe casts, ignored errors, and unused types.
- Keep state local; avoid duplicated derived state and unjustified global state.
- Reuse data utilities; do not invent backend contracts.
- Handle loading, empty, error, disabled, and success states when relevant.
- Use semantic HTML, labels, alt text, keyboard access, visible focus, and non-color-only state cues.

## Styling
- Use Tailwind consistently; match existing spacing, typography, colors, and component patterns.
- Remove duplicate/conflicting classes; avoid unnecessary custom CSS and arbitrary values.
- Keep responsive behavior intentional.

## Validation
- Use existing typecheck/lint/build/test tooling when possible.
- Mention validation limits plainly; never imply unchecked success.
