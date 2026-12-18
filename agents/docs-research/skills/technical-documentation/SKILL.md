---
name: technical-documentation
description: Write and maintain READMEs, guides, API docs, runbooks, and architecture docs. Use when creating or improving documentation for developers, operators, or stakeholders. Do NOT use for code implementation (use implement-feature), research synthesis (use deep-research-synthesis), or ADR writing (use adr-writer).
triggers:
  - "documentation"
  - "README"
  - "guide"
  - "API docs"
  - "runbook"
  - "architecture docs"
  - "technical writing"
  - "onboarding docs"
  - "reference docs"
  - "changelog"
  - "docs"
  - "write docs"
  - "improve docs"
  - "document this"
---
# Technical Documentation Workflow

## 1. Define Scope & Audience
- Identify the reader (new contributor, on-call engineer, API consumer, stakeholder).
- State the goal: onboarding, reference, troubleshooting, decision-making.
- Determine the format: README, guide, API reference, runbook, ADR.

## 2. Structure for Scannability
- **Title + one-line summary** — What this covers and why it matters.
- **Prerequisites / Assumptions** — What the reader needs before starting.
- **Quick Start / TL;DR** — Minimal steps to get value immediately.
- **Detailed Sections** — Logical flow with descriptive headings.
- **Reference / Appendix** — Tables, config schemas, error codes, links.

## 3. Content Standards
- **Code-adjacent:** Link to source files (`src/auth/login.ts:42`), not abstract descriptions.
- **Runnable examples:** Copy-pasteable commands, requests, and expected outputs.
- **Versioned:** Note the version/date the doc applies to; flag deprecated content.
- **Single source of truth:** Don't duplicate info that lives in code (schemas, types, flags).

## 4. Maintenance
- Add `last-reviewed` date and owner to each doc.
- Link related docs (cross-references, "See also").
- Delete or archive obsolete content—don't let it rot.