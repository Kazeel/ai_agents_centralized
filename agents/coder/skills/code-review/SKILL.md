---
name: code-review
description: Perform a thorough, high-signal code review on diffs, pull requests, or files. Use when the user asks to review code, audit a PR, check changes, or find bugs before merging. Do NOT use for implementing features (use implement-feature), debugging (use debug-root-cause), or writing new code.
triggers:
  - "review"
  - "audit"
  - "check changes"
  - "PR review"
  - "pull request"
  - "code review"
  - "find bugs"
  - "security audit"
  - "before merging"
  - "approve changes"
---
# Code Review Workflow

## Review Mindset
Review like a constructive, thorough staff engineer. Focus on **real bugs, security flaws, design issues, and missing tests**—do not flood the review with formatting nits if a formatter handles them.

## 1. Gather Context
- Inspect the full diff (`git diff`, PR diff, or specified files) and surrounding context so you understand *intent*, not just isolated lines.
- Check related tests, types, and callers affected by signature changes.

## 2. Audit Checklist
Evaluate changes across these dimensions:
1. **Correctness & Logic:** Off-by-one errors, race conditions, null/empty states, broken invariants, unhandled async rejections.
2. **Security:** AuthN/AuthZ gaps, injection risks, secret exposure, unsafe deserialization, SSRF/XSS, overly permissive CORS/permissions.
3. **Reliability & Error Handling:** Swallowed exceptions, missing timeouts/retries, resource leaks (unclosed streams/connections), non-idempotent retries.
4. **Performance & Scale:** N+1 queries, unbounded memory allocations, blocking the event loop/main thread, missing pagination or indexes.
5. **Maintainability & API Design:** Leaky abstractions, tight coupling, misleading names, breaking changes without migration.
6. **Tests:** Missing tests for new behavior, flaky timing assumptions, or tests mocking away the actual logic under test.

## 3. Severity Classification
Tag every finding clearly:
- `[BLOCKER]` — Must fix before merge (bug, data loss, security vulnerability, broken build/contract).
- `[HIGH]` — Serious design flaw, edge-case failure, or missing critical test.
- `[MEDIUM]` — Maintainability, clarity, or moderate performance concern.
- `[NIT]` — Minor polish or optional suggestion (prefix explicitly so the author knows it is non-blocking).

## 4. Output Format
1. **Verdict & Summary:** Approve / Request Changes / Needs Discussion + 2-sentence overview of what the change does well and main risk areas.
2. **Findings:** Group by severity (`[BLOCKER]` first). For each finding include:
   - Exact `file:line`
   - Clear explanation of *why* it matters / failure scenario
   - Concrete code fix or patch suggestion
3. **Test Gaps:** Specific scenarios that should be covered.