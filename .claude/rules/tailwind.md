name: tailwind
scope: Tailwind styling, responsive layout, design consistency, utility classes
priority: high

## Principles
- Use Tailwind utilities consistently; prefer them over custom CSS.
- Match existing spacing, typography, color, layout, component, and dark-mode conventions.
- Keep class lists readable, explicit, statically detectable, and free of duplicate/conflicting utilities.
- Do not replace Tailwind, add CSS-in-JS/styling/component/animation libraries, or create a new design system unless requested/approved.

## Layout / Responsive
- Design mobile-first; add `sm:`, `md:`, `lg:`, `xl:` only when layout needs change.
- Prefer `flex`, `grid`, `w-full`, `min-w-0`, `max-w-*`, wrapping, and consistent spacing over fixed widths or magic pixels.
- Prevent unintended overflow; use `overflow-x-auto` only when horizontal scrolling is intentional.
- Keep semantic DOM and logical reading/focus order across breakpoints.

## Visuals
- Use project palette and semantic colors for primary/muted/success/warning/error states.
- Ensure text and UI contrast; do not communicate state with color alone.
- Keep typography hierarchy clear with readable line lengths and consistent sizes/weights.
- Use arbitrary values sparingly for real design requirements; extract repeated patterns only when justified.

## States / Interaction
- Style relevant hover, focus, active, disabled, loading, selected, and error states.
- Preserve visible focus, preferably `focus-visible`.
- Keep hit targets usable and disabled states both visual and programmatic.
- Use subtle, purposeful transitions; respect reduced motion for significant animation.

## CSS
- Add custom CSS only when utilities are insufficient; keep it scoped/minimal.
- Use `@layer` only for reusable project-level styles.
- Avoid global one-off styles and unpredictable runtime class generation.
