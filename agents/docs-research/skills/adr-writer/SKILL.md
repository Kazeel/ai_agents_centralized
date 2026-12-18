---
name: adr-writer
description: Write Architecture Decision Records (ADRs) to capture significant architectural decisions, their context, and consequences. Use when documenting decisions that are hard to reverse, have significant impact, affect multiple teams, or require preserving rationale. Do NOT use for general documentation (use technical-documentation), research (use deep-research-synthesis), or implementation planning.
triggers:
  - "ADR"
  - "architecture decision"
  - "architectural decision record"
  - "document decision"
  - "decision record"
  - "rationale"
  - "why we chose"
  - "hard to reverse"
  - "significant decision"
  - "technology choice"
---
# Architecture Decision Record (ADR) Workflow

## 1. When to Write an ADR
Create an ADR for decisions that are:
- Hard to reverse (technology choice, schema change, service boundary)
- Have significant cost, risk, or impact
- Affect multiple teams or systems
- Require documenting the "why" for future maintainers

## 2. ADR Structure (per record)
- **Title** — Concise, decision-focused (e.g., "Use PostgreSQL for transactional state")
- **Status** — Proposed / Accepted / Deprecated / Superseded
- **Date** — ISO-8601 date
- **Deciders** — Who made the decision
- **Context** — Problem being solved, constraints, alternatives considered
- **Decision** — What was decided, in one or two sentences
- **Consequences** — Positive, negative, and neutral outcomes
- **References** — Links to specs, tickets, PRs, source code

## 3. Storage & Maintenance
- Store ADRs in a version-controlled directory (e.g., `docs/adr/`)
- Naming: `YYYYMMDD-short-title.md`
- Link ADRs from related code, PRs, and AGENTS.md
- Mark superseded ADRs clearly; do not delete historical records