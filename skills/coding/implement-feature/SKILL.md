---
name: implement-feature
description: >
  Implement new features, endpoints, modules, or structured refactors cleanly.
  Use when the user asks to build, add, integrate, or refactor code in a repository.
  Do NOT use for quick fixes, one-line changes, bug fixes (use debug-root-cause),
  code reviews (use ponytail-review), or when the task is already understood and
  just needs a fix applied.
metadata:
  version: "1.1.0"
  license: MIT
  source: https://github.com/Kazeel/ai_agents_centralized/commit/eda8654d2
---
# Implement Feature Workflow

> **When to use:** You want to implement a new feature, endpoint, module, or structured refactor.
> **Delegation:** For "simplest possible solution" / YAGNI → ask to switch to `ponytail`.
> **Avoid:** Quick fixes / one-liners → `debug-root-cause`. Code reviews → `ponytail-review`.

## 1. Understand & Explore

- [ ] Restate the acceptance criteria in 2–4 concise bullets. If ambiguous, ask the user before starting.
- [ ] Inspect the relevant modules, types, tests, and dependency versions in the repository.
- [ ] Identify existing conventions (error handling, validation, logging, state management, folder layout).
- [ ] List every file your change must touch: callers, tests, fixtures, config, exports.

## 2. Design Before Editing

> **Only if** changes touch more than 2 files or introduce new abstractions.

- [ ] Outline the files to modify/create and the data flow.
- [ ] Keep public interfaces clean and minimal; check backwards compatibility (API contracts, DB schemas, CLI flags).
- [ ] Decide on naming: follow existing conventions; avoid clever abbreviations.

## 3. Implement Incrementally

> **Keep it small.** The goal is a working, merged diff — not a perfect architecture on day one.

- [ ] Write clean, well-typed code consistent with surrounding style.
- [ ] Avoid hidden side effects and implicit global state.
- [ ] Add concise comments explaining *why* for non-obvious invariants or tradeoffs (not *what* the code literally does).
- [ ] Add or update unit/integration tests alongside the implementation.
- [ ] If you find yourself writing 10+ lines for a routine task, ask: *"Can ponytail handle this with its smallest-change principle?"*

## 4. Verify

- [ ] Run typechecker / compiler, linter, and relevant test suites.
- [ ] Inspect `git diff` (or modified files) to ensure no stray debug logs, unused imports, or unintended edits remain.
- [ ] Confirm every changed file still builds/passes its tests.
- [ ] If the change touches production behavior, run a smoke test or health check endpoint.

## 5. Report

Provide a concise summary containing:

- **What changed:** File paths and brief purpose of each edit.
- **Verification:** Exact commands run and observed results (or state clearly if checks could not be run).
- **Assumptions / Follow-ups:** Any edge cases or deferred items.

---

## Delegation Quick-Reference

| Trigger | Use skill |
|---------|-----------|
| "Make it simple / minimal / YAGNI" | `ponytail` (switch level: `/ponytail lite|full|ultra`) |
| Bug report / test failure / stack trace | `debug-root-cause` |
| Code review / "look at this change" | `ponytail-review` |
| "Just one line, I don't need all this" | `ponytail` (lite level) |
| New feature request from scratch | `implement-feature` |

---

## Example Use Case

> **User:** "Add a `/health` endpoint that returns `{ status: "ok" }` and a basic liveness probe."
>
> **You (implement-feature):**
> 1. Understand: Check existing routes, response formats, and any health-check middleware.
> 2. Design: Decide whether to add a new file or extend an existing module; keep the route registration pattern consistent.
> 3. Implement: Add the endpoint handler, register the route, add a unit test.
> 4. Verify: Run `npm test` and confirm the new route returns `200 { status: "ok" }`.
> 5. Report: List the 3 files changed and the test command output.
>
> **If user says "just make it the smallest thing that works":** Switch to `ponytail` level `lite` and apply its rules (skip abstraction, one-line solution, etc.).
