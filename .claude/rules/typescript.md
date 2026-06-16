name: typescript
scope: Types, props, strictness, imports, error handling, code safety
priority: high

## Principles
- Keep types strict, readable, and close to usage unless shared.
- Use inference for simple locals; add explicit types at component/function/module boundaries and exported utilities.
- Prefer clear types over complex type gymnastics.
- Do not weaken checks, disable TS/ESLint, add typing packages/libs, create backend models, or add global declarations unless requested/justified.

## Safety
- Avoid `any`, unsafe casts, non-null assertions, broad `object`/`{}`/`Function`, and ignored promises.
- Use `unknown` for uncertain/caught values and narrow before reading properties.
- Validate nullable/optional data before rendering or transforming.
- Use precise React event types and typed form values when values leave basic rendering.

## Components / Functions
- Define precise prop types for reusable components; `type` is preferred unless project convention uses interfaces.
- Optional props must be truly optional and have defaults when useful.
- Use `React.ReactNode` for renderable children.
- Type parameters; explicit return types for exported functions and reusable utilities.

## Models / Constants
- Shared shapes go in `src/types/`; local/route-specific types stay near usage.
- Use unions/discriminated unions for finite states, variants, async flows, or multi-shape state.
- Use `as const` and derived unions for fixed maps/lists when it prevents duplication.
- Keep shared constants in `src/constants/` when reused.

## Imports / Exports
- Use `import type` for type-only imports where appropriate.
- Prefer named exports unless framework/project convention requires default.
- Remove unused imports/types and avoid circular dependencies.
