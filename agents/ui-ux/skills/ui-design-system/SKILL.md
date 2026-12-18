---
name: ui-design-system
description: Design and build cohesive UI components, layouts, design tokens, and frontend interfaces. Use when creating screens, components, CSS/Tailwind styling, or improving visual design and UX flows. Do NOT use for accessibility audits (use ux-accessibility-audit), backend API design, database schema, or non-UI architecture decisions.
triggers:
  - "design"
  - "UI"
  - "component"
  - "layout"
  - "styling"
  - "CSS"
  - "Tailwind"
  - "design system"
  - "design tokens"
  - "visual design"
  - "UX flow"
  - "screen"
  - "frontend"
  - "interface"
  - "mockup"
  - "prototype"
  - "responsive"
---
# UI & Design System Workflow

## 1. Establish Context & Visual Direction
- Inspect existing design tokens, CSS variables, Tailwind config, component primitives, and icon sets before inventing new styles.
- Reuse existing primitives and spacing/color scales whenever present.
- If designing from scratch, define a disciplined system before writing markup:
  - **Palette:** 1 neutral scale (text/surfaces/borders), 1 primary brand accent, and semantic tokens (`success`, `warning`, `danger`, `info`). Keep 90% of the UI neutral.
  - **Typography:** Clear scale (display, heading, body, caption/mono), comfortable line-height (`1.4–1.6` for body), `tabular-nums` for metrics/tables.
  - **Spacing:** Consistent 4px/8px rhythm (`4, 8, 12, 16, 24, 32, 48, 64`).

## 2. Layout & Information Architecture
- Ensure obvious visual hierarchy: primary action stands out, secondary/destructive actions are visually subordinate.
- Avoid cramped containers and nested card-overload; prefer clean alignment, dividers, and whitespace.
- Handle long user content gracefully (`truncate`, `line-clamp`, wrapping, `min-w-0` in flex/grid containers).

## 3. Complete Interactive State Matrix
Every interactive component or view must handle:
- **Default / Hover / Active / Focus-visible** (clear focus outline, never `outline: none` without replacement)
- **Disabled** (clear affordance + non-interactive cursor/semantics)
- **Loading** (skeleton or inline spinner preserving layout stability / preventing CLS)
- **Empty** (helpful guidance + primary CTA, not a blank void)
- **Error** (actionable inline message + retry path)

## 4. Motion & Responsiveness
- Use subtle, fast transitions (`150ms–220ms` ease-out) only on GPU-friendly properties (`transform`, `opacity`).
- Respect `prefers-reduced-motion`.
- Verify mobile (375px), tablet (768px), and desktop (1280px+) breakpoints.

## 5. Output
When proposing or implementing UI:
- State the layout/hierarchy rationale concisely.
- Deliver clean, semantic, tokenized markup/styles matching the project stack.
- List any state or responsive edge cases handled.