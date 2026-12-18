---
name: implement-feature
description: Implement new features, endpoints, modules, or structured refactors cleanly. Use when the user asks to build, add, integrate, or refactor code in a repository. Do NOT use for quick fixes, one-line changes, bug fixes (use debug-root-cause), or code reviews (use code-review).
triggers:
  - "implement"
  - "build"
  - "add"
  - "create"
  - "integrate"
  - "refactor"
  - "new feature"
  - "new endpoint"
  - "new module"
  - "feature request"
  - "acceptance criteria"
  - "user story"
---
# Implement Feature Workflow

## 1. Understand & Explore
1. Restate the acceptance criteria in 2–4 concise bullets internally or to the user if ambiguous.
2. Inspect the relevant modules, types, tests, and dependency versions in the repository.
3. Identify existing conventions (error handling, validation, logging, state management, folder layout).

## 2. Design Before Editing
For changes touching more than 2 files or introducing new abstractions:
- Outline the files to modify/create and the data flow.
- Keep public interfaces clean and minimal.
- Check for backwards compatibility (API contracts, DB schemas, CLI flags).

## 3. Implement Incrementally
- Write clean, well-typed code consistent with surrounding style.
- Avoid hidden side effects and implicit global state.
- Add concise comments explaining *why* for non-obvious invariants or tradeoffs (not *what* the code literally does).
- Add or update unit/integration tests alongside the implementation.

## 4. Verify
1. Run typechecker / compiler, linter, and relevant test suites.
2. Inspect `git diff` (or modified files) to ensure no stray debug logs, unused imports, or unintended edits remain.

## 5. Report
Provide a concise summary containing:
- **What changed:** File paths and brief purpose of each edit.
- **Verification:** Exact commands run and observed results (or state clearly if checks could not be run).
- **Assumptions / Follow-ups:** Any edge cases or deferred items.