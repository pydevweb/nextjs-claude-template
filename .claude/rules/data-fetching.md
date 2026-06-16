name: data-fetching
scope: Frontend data loading, async states, caching, mocks, API boundaries
priority: high

## Boundary
- Frontend-only by default: do not create API routes, backend services, DB access, auth/session logic, server-action mutations, private env vars, or invented contracts unless explicitly requested.
- Use `NEXT_PUBLIC_` only for browser-safe values; never expose secrets.
- Add data/fetching packages or third-party services only with clear need and approval.

## Placement
- Prefer Server Components for static/read-only/server-rendered data when a real source already exists.
- Use Client Components only for browser APIs, user-triggered loading, live updates, client filters/pagination, interactive forms, local storage, or URL-driven state.
- Keep `"use client"` small; pass only serializable props.

## Implementation
- Reuse existing clients, fetch wrappers, hooks, types, and conventions.
- Type request inputs and response outputs; validate nullable/optional fields before rendering.
- Fetch only needed data; avoid duplicate/stale requests and hardcoded external URLs.
- Keep caching/revalidation/static-vs-dynamic choices intentional and simple.

## UI States / Errors
- For user-facing async UI, handle relevant loading, empty, error, success, pending/disabled states.
- Do not show empty before loading finishes.
- Do not expose raw technical errors; treat caught errors as `unknown` and narrow.
- Frontend-only forms must not imply remote save/email/persistence.

## Mock Data
- Use mocks only for frontend implementation when appropriate.
- Isolate and type mocks in `src/constants/`, `src/lib/`, or near the feature.
- Make mock assumptions obvious and remove/replace when real utilities exist.
