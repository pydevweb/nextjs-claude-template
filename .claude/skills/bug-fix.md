name: bug-fix
description: Fix frontend bugs with minimal, type-safe changes.
input: Bug report, files, repro steps, errors, screenshots, observed behavior.
output: Focused code changes, root cause summary, validation notes.

## Flow
1. Reproduce or understand the failing behavior.
2. Inspect relevant files and conventions.
3. Identify the smallest root cause and fix it, not just the symptom.
4. Preserve unrelated behavior; avoid broad refactors.
5. Add/adjust loading, empty, error, disabled, fallback states when relevant.
6. Validate with existing commands/manual repro when possible.

## Guardrails
- No backend logic, API routes, new packages, weakened TS safety, removed accessibility, or broad restructuring unless required/requested.
- Check common causes: Server/Client boundary, missing/unnecessary `"use client"`, non-serializable props, browser APIs on server, dynamic params, nullable data, hydration mismatch, Tailwind conflicts, form submission, duplicate/stale async work, focus/keyboard behavior.

## Response
- Start with what was fixed; mention root cause, changed files, and validation performed/not performed.
