name: performance
scope: Rendering, bundle size, images, caching, loading, frontend optimization
priority: high

## Principles
- Prefer simple, user-visible performance wins over speculative optimization.
- Minimize client JavaScript: Server Components by default, small Client Components only for interactivity.
- Do not add heavy dependencies, analytics/perf SDKs, caching infrastructure, polling/realtime, or backend endpoints unless requested/approved.

## Rendering / Bundle
- Avoid `"use client"` on route-level/static UI; pass only serializable props.
- Prefer static rendering; use dynamic rendering only when required.
- Remove unused imports/dead code; avoid whole-library imports when smaller imports exist.
- Use dynamic imports only when they meaningfully reduce initial load.
- Avoid unnecessary `useMemo`, `useCallback`, and `React.memo`; use them only for real cost/stability issues.

## Data / State
- Fetch only needed data; avoid duplicate requests and broad effect dependencies.
- Keep state local/minimal; derive values instead of storing them.
- Avoid broad contexts and frequently changing global state.
- Handle loading, empty, and error states clearly without excessive skeletons/animations.

## UI / Media
- Use `next/image` when practical; provide dimensions/layout constraints, appropriate sizes, and lazy-load non-critical media.
- Avoid large unoptimized initial-viewport media and disruptive autoplay.
- Render large lists with pagination/filtering/lazy rendering when usability/perf requires it.
- Keep Tailwind classes statically detectable; avoid large global CSS and runtime class generation.
- Prevent layout shifts; preserve focus and reduced-motion preferences.

## Validation
- Use existing lint/typecheck/build/tests or configured bundle/Lighthouse tools when relevant.
- Explain practical reason for optimizations; distinguish measured issues from likely risks.
