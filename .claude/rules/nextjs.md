name: nextjs
scope: App Router, routes, pages, layouts, metadata, Server/Client Components
priority: high

## Boundary
- Use App Router in `src/app/`; keep work focused on requested frontend behavior.
- Do not introduce backend services, API routes, DB schemas/access, auth/session logic, server-action mutations, new global state libraries, packages, or route-system rewrites unless requested/approved.

## Files
- Use `page.tsx` for route pages, `layout.tsx` for shared route structure, `loading.tsx` for route loading UI, `error.tsx` for recoverable segment errors, and `not-found.tsx`/`notFound()` for unavailable route resources.
- Keep route segments clear; avoid deep nesting unless UI/navigation needs it.
- `page.tsx` should compose; move reusable UI to `src/components/`, feature UI to `src/components/features/`, layout UI to `src/components/layout/`.

## Server / Client
- Server Components are default for static, read-only, and compositional UI.
- Add `"use client"` only for state, effects, refs, event handlers, browser APIs, form interactivity, client animations, or client-only libraries.
- Keep Client Components small; move static markup out; pass only serializable props.
- Do not use browser APIs/hooks/event handlers in Server Components.

## Data / State
- Reuse existing data utilities; do not invent endpoints/contracts.
- Prefer static rendering when possible; use dynamic rendering, caching, revalidation, Suspense, or streaming only with clear need.
- Handle relevant loading, empty, error, disabled, and success states.
- Validate typed dynamic route params before dependent rendering.

## Metadata / Navigation / Images
- Use static `metadata` when known; `generateMetadata` only for params/fetched data. Do not manually mutate `<head>` unless required.
- Use `next/link` for internal navigation; `next/navigation` hooks only in Client Components; links navigate, buttons act.
- Use `next/image` when practical, meaningful `alt` for informative images, `alt=""` for decorative images, and dimensions/layout constraints to prevent shift.

## Quality
- Use semantic, responsive Tailwind UI matching project patterns.
- Keep imports organized, official Next utilities from official modules, and no circular/unused code.
- New env vars only when needed; `NEXT_PUBLIC_` only for safe browser exposure.
