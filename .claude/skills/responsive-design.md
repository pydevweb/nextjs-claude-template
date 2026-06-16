name: responsive-design
description: Build/review responsive UI for mobile, tablet, and desktop.
input: Page/component/layout requirements, breakpoints, screenshots, responsive issues.
output: Responsive implementation or focused layout recommendations with validation notes.

## Flow
1. Inspect existing layout/Tailwind conventions.
2. Design mobile-first; add breakpoints only when content needs them.
3. Preserve semantic DOM, reading order, and focus order.
4. Use flexible layout, wrapping, and constraints; prevent horizontal overflow.
5. Keep touch, keyboard, zoom, and responsive navigation usable.
6. Validate common viewport sizes when possible.

## Rules
- Use Tailwind; match existing spacing, typography, colors, and patterns.
- Prefer `flex`, `grid`, `w-full`, `min-w-0`, `max-w-*`, wrapping, and responsive spacing over fixed dimensions.
- Avoid arbitrary breakpoints/widths, absolute positioning for core layout, duplicate mobile/desktop markup, resize listeners, or new styling packages unless necessary.
- Do not hide essential content on small screens without an accessible equivalent.

## Guidance
- Small screens: stack dense content/forms; keep labels close; use full-width controls when helpful.
- Larger screens: add columns only with enough space; keep line lengths readable.
- Long text in flex/grid children usually needs `min-w-0`.
- Tables/cards/buttons need intentional overflow/wrapping.
- Media needs responsive sizing and dimensions/layout constraints; use `next/image` when practical.
- Avoid hover-only interactions; keep touch targets reasonable and focus visible.

## Validation
- Check small/large mobile, tablet, desktop, keyboard navigation, wrapping/overflow, forms, and nav when possible.
- Mention validation only if actually run.
