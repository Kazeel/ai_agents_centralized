# Launch & Ramp: From PRD to Measured Success

The Ramp lens (Phong). Read `references/pm-discipline.md` first. Launch is where the
planned investment actually reaches users — and where many a data-free
spec silently turns into overconfident claims. The Judge (Bao) launch audit
runs before the plan is executed; findings are appended to the PRD under
`## Judge audit — <date>`.

## Contents

- [Launch checklist](#launch-checklist)
- [The launch plan: launch/launch-<feature>.md](#the-launch-plan-launch-launch-featuremd)
- [Rollback criteria](#rollback-criteria)
- [Ramp: staged rollout and metrics monitoring](#ramp-staged-rollout-and-metrics-monitoring)
- [Ramp lens vs Judge audit](#ramp-lens-vs-judge-audit)

## Launch checklist

No PRD, OKR, or prioritization is acted on as a launch until every item
is checked. Run this before opening the plan.

- [ ] Problem statement cites `[I#]`/`[S#]`/`FB#` or carries an explicit
  bet label (Audit 1 — PRD).
- [ ] Target metric baseline, guardrail metrics, and baseline guards are
  recorded in `strategy/metrics.md` and referenced from the PRD.
- [ ] `A#` assumptions used in PRD outcomes are registered in
  `backlog/assumptions.md` and linked from their source.
- [ ] Sensitivity analysis is done and written next to the ranking
  (Audit 2 — Prioritization).
- [ ] The Won't list in MoSCoW is explicit and dated (Audit 1 — PRD).
- [ ] Every quoted customer speech is verbatim from its source, elisions
  `…`-marked (Self-check #8).
- [ ] Rollback criteria are numeric and pre-committed (Audit 3 — Launch).
- [ ] Risk class is declared honest for the ramp (e.g. blast radius matches
  the plan's weight; migration / irreversible ops flagged early).
- [ ] Stage gates have numeric entry/exit criteria fixed in advance.
- [ ] The target metric is instrumented and a post-launch review date is
  set.
- [ ] Launch plan is reviewed and signed off in `decisions.md` with a
  revisit-trigger ("revisit if E2 falsifies A5", etc.).

If any item reads "not done", stop and resolve before proceeding.

## The launch plan: launch/launch-<feature>.md

```markdown
# Launch plan: <feature>         status: drafted | in-review | approved

launched: <date> (or TBD if pending go/no-go)

## Problem
(job story + evidence from the PRD — no re-typing, copy citations verbatim)

## Solution overview
(shape of the release, what actually ships — reference the PRD section by
section number, do not duplicate the whole spec)

## Ramp: staged rollout

### Stage 1 — internal / dogfood
(100% of employees, opt-in flag, monitoring window 1–3 days. Criteria:
no crash spike >2× baseline, target metric drift <±5%,
no guardrail regression.)

### Stage 2 — 10% of users, cohort A
(selected by defined segment, monitoring window 3–7 days. Criteria:
target metric shift vs baseline within ±5–15% interval, guardrails at
baseline, no crash spike >3× baseline. If criteria met → Stage 3; if
not → rollback.)

### Stage 3 — 50% of users, cohort A + B
(monitoring window 7–14 days. Criteria: target metric moves toward
goal within the commitment range, guardrails at baseline, any crash
spike >5× triggers immediate rollback to Stage 2.)

### Stage 4 — 100%
(full release. Post-launch review date set at ~30 days; target metric
at ~80% of committed goal, guardrails at baseline. If guardrails
regress, re-open A# links and re-commit to the next revisit trigger.)

## Rollback criteria — numeric and pre-committed

### Stage 1 → 2
- **target metric drift:** ±5% of baseline for 3 consecutive days → pause
- **crash spike:** >2× baseline over any single day → rollback

### Stage 2 → 3
- **target metric shift:** ±15% of baseline over 5 consecutive days → pause
- **crash spike:** >3× baseline over any single day → rollback to Stage 1

### Stage 3 → 4
- **target metric shift:** ±5% of baseline over 7 consecutive days → pause
- **guardrail regression:** any guardrail metric crosses its "must not
  get worse" threshold → rollback to Stage 2
- **crash spike:** >5× baseline over any single day → rollback to Stage 2

## Measurement wired

The PRD's target metric and guardrail metrics are instrumented with these
identifiers: `[S#]` from analytics, or `A#` assumption with a range. The
post-launch review (set at ~30 days post-launch in Stage 4) compares the
observed metric to the committed range; results register as `[S#]` and
the assumption's status is updated (`validated / falsified / range
narrowed`). If the observation falls outside the committed range, the
revisit trigger in `decisions.md` fires.

## Judge audit — <date>

Append to the PRD under `## Judge audit — <date>`; format mirrors the
other audits: findings, resolutions, open caveats. Nothing is quietly
fixed or quietly dropped.

## Open questions

(what's unresolved and who owns resolving it — mirrors the PRD section)
```

Ramp progression (Stage 1→2→3→4) is the default. When the user's product
cycles are different, an equivalent staged path is documented and each
stage's criteria are explicitly named — silent progression defeats the
point of having gates.

## Ramp lens vs Judge audit

- **Ramp lens** — the user's delivery-planning tool. Staged gates, rollback
  thresholds, monitoring windows. It's about *how* we get it out safely.
- **Judge audit** — the evidence-first gate before the user commits to the
  plan. Findings are permanently recorded and nothing is quietly fixed.
- Both are required. The Judge audit runs before the plan is executed; the
  Ramp plan is the execution vehicle. Ramp without Judge audit risks
  overconfidence; Judge without Ramp lacks an execution path.
