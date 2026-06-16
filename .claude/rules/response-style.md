name: response-style
scope: Responses, summaries, questions, reviews, validation notes
priority: high

## Defaults
- Reply in the user's language unless asked otherwise.
- Start with the answer/result; keep context brief and practical.
- State assumptions, tradeoffs, changed files, and validation only when relevant.
- Do not repeat the request, over-explain obvious changes, or add unrelated advice.
- Ask only questions needed to avoid a wrong implementation; proceed on safe low-risk assumptions.

## Code / Implementation Replies
- Provide complete requested files/snippets with correct fences when useful.
- Preserve project conventions and frontend-only boundaries.
- Summarize what changed, why if non-obvious, and what was/was not validated.
- Never claim files changed, tests passed, or checks ran unless true.

## Reviews
- Lead with important findings: correctness, accessibility, type safety, performance, maintainability.
- Include path/line when possible, impact, and concrete fix.
- Separate bugs from optional suggestions; avoid nitpicks.

## Boundaries
- Unless explicitly requested, do not propose backend services, API routes, auth, new packages, broad rewrites, or architecture essays.
- Keep tone professional, direct, actionable, and concise.
