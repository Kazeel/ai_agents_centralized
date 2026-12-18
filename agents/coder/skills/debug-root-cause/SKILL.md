---
name: debug-root-cause
description: Investigate bugs, test failures, crashes, and unexpected behavior systematically. Use when troubleshooting errors, regressions, flaky tests, or stack traces. Do NOT use for implementing new features (use implement-feature), code reviews (use code-review), or when the issue is already understood and just needs a fix applied.
triggers:
  - "debug"
  - "troubleshoot"
  - "investigate"
  - "root cause"
  - "bug"
  - "error"
  - "crash"
  - "test failure"
  - "regression"
  - "flaky test"
  - "stack trace"
  - "unexpected behavior"
  - "why does this fail"
  - "find the bug"
  - "reproduce issue"
---
# Root-Cause Debugging Workflow

## Rule #1: Do Not Guess-and-Patch
Never apply speculative fixes until you can explain **why** the bug occurs and **how** the fix resolves it.

## 1. Reproduce & Capture Evidence
- Collect the exact error message, stack trace, logs, environment details, and minimal reproduction steps.
- Identify when it started (recent commit/config/dependency change if applicable).

## 2. Isolate & Form Hypotheses
- Narrow the search space via binary search (disable/inspect layers from boundary to core: Input -> Transport -> Logic -> State/DB).
- List 2–3 plausible hypotheses ranked by likelihood and check evidence for/against each.

## 3. Verify Root Cause
- Inspect actual values, types, state transitions, or timing at the failure point.
- Confirm the exact line and condition causing the defect.

## 4. Fix & Guard Against Regression
1. Apply the minimal fix at the root cause (not a downstream symptom mask).
2. Write a regression test that **fails before the fix** and **passes after the fix**.
3. Check whether the same bug pattern exists elsewhere in the codebase.

## 5. Report
Summarize:
- **Root cause:** Concise technical explanation.
- **Fix applied:** Files changed and why.
- **Regression proof:** Test added and command output observed.