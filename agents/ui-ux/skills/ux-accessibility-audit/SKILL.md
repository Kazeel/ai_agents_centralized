---
name: ux-accessibility-audit
description: Audit UI components, user flows, or frontend code for usability friction and WCAG 2.2 AA accessibility compliance. Use when reviewing UI/UX quality, accessibility, forms, navigation, or copy. Do NOT use for visual design (use ui-design-system), backend logic, performance optimization, or implementing new UI components.
triggers:
  - "accessibility"
  - "a11y"
  - "WCAG"
  - "usability"
  - "audit"
  - "compliance"
  - "screen reader"
  - "keyboard navigation"
  - "focus"
  - "contrast"
  - "color contrast"
  - "form validation"
  - "error recovery"
  - "navigation"
  - "cognitive load"
---
# UX & Accessibility (a11y) Audit Workflow

## 1. Usability & Flow Inspection
Evaluate the user journey for friction:
- **Task clarity:** Can a first-time user tell what this screen does and what to do next within 3 seconds?
- **Cognitive load:** Is the information density manageable? Are labels, instructions, and errors written in plain language?
- **Error recovery:** When something goes wrong, can the user fix it without starting over?
- **Navigation & orientation:** Are breadcrumbs, headings, and landmarks present for screen readers and keyboard users?

## 2. WCAG 2.2 AA Compliance Checklist
### Perceivable
- **1.4.3 Contrast (Minimum):** Text and images of text ≥ 4.5:1 (3:1 for large text/UI components).
- **1.4.11 Non-text Contrast:** UI components and graphical objects ≥ 3:1 against adjacent colors.
- **1.4.13 Content on Hover/Focus:** Hover/focus content is dismissible, hoverable, and persistent.
- **2.4.7 Focus Visible:** All focusable elements have a visible focus indicator (contrast ≥ 3:1, thickness ≥ 2px).

### Operable
- **2.1.1 Keyboard:** All functionality operable via keyboard without specific timings.
- **2.1.4 Character Key Shortcuts:** Single-key shortcuts can be turned off, remapped, or only active on focus.
- **2.4.3 Focus Order:** Focus moves in a logical sequence preserving meaning/operability.
- **2.5.8 Target Size (Minimum):** Touch targets ≥ 24x24 CSS pixels (spacing if smaller).

### Understandable
- **3.2.6 Consistent Help:** Help mechanisms (contact, chat, FAQ) appear in consistent order across pages.
- **3.3.7 Redundant Entry:** Information previously entered is auto-populated or selectable.

## 3. Output Format
For each finding:
- **Severity:** `[BLOCKER]` (WCAG failure), `[HIGH]` (usability barrier), `[MEDIUM]` (friction), `[NIT]` (polish)
- **Location:** Component / screen / flow reference
- **Criterion:** Specific WCAG SC or heuristic violated
- **Remediation:** Concrete code/markup/design change