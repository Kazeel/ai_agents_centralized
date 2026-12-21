# Pricing & Packaging

Read `references/pm-discipline.md` first — pricing is an assumption-dense
decision where fabricated willingness-to-pay numbers are the default
failure mode. Kano and OKRs (`references/pm-discipline.md`,
`references/prioritization.md`, `references/metrics-okrs.md`) feed into
this.

## Contents

- [The willingness-to-pay register](#the-willingness-to-pay-register)
- [Packaging: tiers and fences](#packaging-tiers-and-fences)
- [Tier attribution: revenue margin at the tier level](#tier-attribution-revenue-margin-at-the-tier-level)
- [Packaging vs tiering](#packaging-vs-tiering)
- [Inputs & caveats](#inputs--caveats)

## The willingness-to-pay register

Same discipline as `backlog/assumptions.md` — WTP is an assumption until
someone pays real money:

| ID | Segment | Probe | Stated WTP | Real-payment evidence? | Method | Status |
|----|---------|-------|------------|------------------------|--------|--------|
| W1 | SMB trial converters | landing page + $29/mo pre-order | $29–$49 | no — stated intent | paint-to-purchase (exp-) | open |
| W2 | enterprise field teams | pilot renewal conversation | $12k–$18k/yr | yes — pilot renewal signed | payment | validated |

Rules:

- **Stated intent ≠ willingness to pay.** Stated WTP from interviews or
  surveys is weak evidence — label it so. Real payment (pre-order, pilot
  renewal, upgrade conversion) is evidence; both register, but they sit at
  different confidence levels (100% / 80% / 50% confidence scale).
- **Segment matters.** A $29/mo WTP from a solo user is a different
  input than the same number from a procurement-approving team.
- **Method column names the instrument** (pre-order, landing page,
  pricing-page A/B, pilot conversation, upgrade conversion). The
  experiment playbook (`references/experiments.md`) designs the instrument;
  this file records the output.
- **Status ladder:** open · validated · falsified · superseded
  (price changed). A price change invalidates every register entry tied
  to the old price — walk the Used-by equivalents.

## Packaging: tiers and fences

Tier structure follows Kano: **must-bes go in every tier**; delighters and
performance features fence the upper tiers. Kano drift review — categories
older than ~a year are stale — runs each packaging cycle.

```markdown
# Packaging — Q4 2026

## Tiers
Free | Growth | Enterprise

## Must-bes (every tier)
- workspace admin, export, SSO (enterprise-tier contract), support SLA
- *rationale:* absence blocks renewal in every segment

## Tier fences
Growth: shared workspaces, advanced analytics, priority support
Enterprise: audit log, RBAC, custom contracts, dedicated CSM

## Price
Growth: $29/seat/mo [W1 — stated intent, to be validated before GA]
Enterprise: $18k–$24k/yr [W2 — pilot signed]
```

The fence rule: a user should not be able to reach the must-be without
passing through the appropriate tier gate; conversely, nothing that is a
must-be for renewal may live behind a paywall in a way that makes lower
tiers unusable — that is friction masquerading as packaging.

## Tier attribution: revenue margin at the tier level

Kiln (Nhat) owns tier attribution in `attribution.csv` and this skill
reads it rather than inventing numbers:

| Tier | Revenue | Cost | Margin | New logos (last 90d) | Churn |
|------|---------|------|--------|---------------------|-------|
| Free | — | $12k | — | 440 | — |
| Growth | $34k | $4k | 88% | 28 | 3 |
| Enterprise | $140k | $22k | 84% | 6 | 1 |

Usage rules:

- **Never fabricate tier numbers.** If the file does not exist yet, the
  honest state is "no tier attribution data" — the first packaging play
  is commissioning it (an `A#`-level measurement task, not a guessed
  table).
- **Margin feeds packaging decisions** — a tier priced below its direct
  cost is a loss leader; say so if that is the intent, otherwise fix the
  price or the tier definition before launch.
- **When Kiln is not installed**, mark cells as `(unattributed — Kiln not
  installed)` rather than estimating them.

## Packaging vs tiering

- **Tiering** = defining tiers (Free / Growth / Enterprise) and what is
  in each — a packaging artifact, driven by must-be/fence logic and WTP.
- **Pricing** = assigning numbers to tiers — driven by WTP register,
  competitor benchmarks (if supplied), margin targets, and the north-star
  metric (a higher-price tier that shrinks activation fights the north
  star — flag it).
- Both change together; document each change in the packaging file with a
  date and the assumption behind it.

## Inputs & caveats

- WTP register is assumption-level until real payment exists — treat
  pricing recommendations as experiments unless a `validated` entry backs
  them.
- Competitor benchmarking (pricing pages, packaging) is acceptable input
  — cite it like any `[S#]`, noting it says what competitors charge, not
  what your customers will pay.
- Do not recommend discounting tiers to fix low activation — that treats
  a product problem as a price problem; the assumption register already
  knows that class of error.
