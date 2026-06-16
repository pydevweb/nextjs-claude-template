name: accessibility
scope: Semantic HTML, ARIA, keyboard, focus, contrast, accessible states
priority: high

## Principles
- Build accessible UI by default; use semantic HTML before ARIA.
- Preserve keyboard, mouse, touch, and assistive-tech usability.
- Do not rely on color, icon, motion, or position alone for meaning.

## Structure
- Use correct elements: `button` for actions, links for navigation, real form controls/labels, lists for related groups.
- Maintain one clear page `h1`, logical headings, and landmarks (`header`, `nav`, `main`, `section`, `aside`, `footer`) where useful.
- Do not use headings only for visual styling.

## Interaction
- All controls must be keyboard reachable in logical order; avoid traps and unexpected focus jumps.
- Preserve visible `focus-visible` styles; manage/restore focus for dialogs, menus, and overlays.
- Prefer native controls; custom widgets must implement expected roles, names, states, and keyboard behavior.

## ARIA / Forms
- Add ARIA only when native semantics are insufficient; keep it accurate, not redundant.
- Use relevant state attributes such as `aria-expanded`, `aria-current`, `aria-selected`, `aria-invalid`, `aria-describedby`.
- Every form control needs a real accessible label; placeholders are not labels.
- Show helpful errors near fields, connected with `aria-describedby`; set `aria-invalid` when relevant.

## Content / States
- Informative images need meaningful `alt`; decorative images use `alt=""`.
- Text and important UI need sufficient contrast; disabled text stays readable.
- Respect reduced motion for significant animation; avoid flashing/autoplay disruption.
- Loading, empty, success, error, and dynamic updates must be understandable; use live regions sparingly.
- Responsive layouts must preserve reading/focus order, touch targets, and essential content.
