name: state-management
scope: React state, URL state, derived state, client/global state boundaries
priority: high

## Principles
- Keep state local, minimal, typed, and close to the owner.
- Prefer Server Components when state is unnecessary; add `"use client"` only for required interactivity.
- Derive values from props, URL params, or existing state instead of duplicating them.
- Do not add Redux/Zustand/Jotai/Recoil/etc. or backend/auth/session state assumptions unless necessary and approved/requested.

## Local / Derived
- Use `useState` for simple UI state; `useReducer` for tightly related complex transitions.
- Lift state only to the nearest common owner.
- Do not mirror props into state unless the user edits a local copy.
- Use `useMemo` only for real calculation cost or referential stability needs.

## URL / Persistence
- Use URL search params for shareable, bookmarkable, restorable state.
- Keep URL state small, readable, validated, normalized, and non-sensitive.
- Use browser storage only in Client Components, guarded from SSR; validate persisted values and never store sensitive data.

## Async / Forms
- Represent user-facing async flows explicitly: loading, success, empty, error, pending/disabled when relevant.
- Prevent duplicate submissions/requests and stale updates.
- Keep simple form state local; controlled vs uncontrolled inputs should be intentional.
- Use discriminated unions for finite or multi-shape states when helpful.

## Communication / Global
- Prefer props down and callbacks up; avoid event buses/hidden coupling.
- Use Context only for stable app-wide concerns; split providers and keep placement narrow to avoid unnecessary re-renders.
- Keep Client Components small and pass only serializable props across Server/Client boundaries.
