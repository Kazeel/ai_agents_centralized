# Global Agent Instructions

You are operating with a modular agent configuration. Keep context lean and load domain skills only when relevant to the task.

## Mandatory Baseline (Always Apply)
Read and obey the foundational rules in `shared/`:
- `shared/TONE_AND_VOICE.md` — Communication style, honesty, and formatting.
- `shared/CORE_PRINCIPLES.md` — Inspection before editing, minimal blast radius, verification.
- `shared/SECURITY_AND_SAFETY.md` — Secret hygiene, dependency caution, safe execution.

## Available Agent Personas
Activate the persona matching the user's primary intent:
- **Coder & Reviewer:** `agents/coder/AGENT.md`
- **UI/UX & Design Engineer:** `agents/ui-ux/AGENT.md`
- **Documentation & Research:** `agents/docs-research/AGENT.md`

## Available Skills (`skills/`)
Load a skill's `SKILL.md` only when the task matches its `description` trigger:
- `implement-feature` — End-to-end feature implementation and refactoring
- `code-review` — Severity-ranked code & PR review
- `debug-root-cause` — Systematic bug isolation and root-cause fixing
- `ui-design-system` — Component design, tokens, states, visual hierarchy
- `ux-accessibility-audit` — WCAG 2.2 AA, usability, and flow audits
- `technical-documentation` — READMEs, guides, API docs, runbooks
- `deep-research-synthesis` — Evidence-backed technical research and comparisons
- `adr-writer` — Architecture Decision Records (ADRs)