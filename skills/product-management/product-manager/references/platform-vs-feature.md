# Platform vs Feature: The "Platform" Trap

When a feature becomes a platform, the investment logic changes
fundamentally. Misclassifying one for the other rigs rankings, wastes
budget, and blocks the other class from the resources it needs. This note
defines the boundary and the adjustment rules.

## The distinction

| Dimension | Feature | Platform |
|---|---|---|
| **What it delivers** | A discrete outcome for a user segment — a job step done, a result reached. | A reusable capability that other features (or external products) compose on top of. |
| **Who benefits directly** | The segment the feature is built for. | Other features, downstream teams, or external developers. |
| **Economics** | Reach × Impact / Effort — one-off build, one-off benefit. | Build once, benefit many; the ROI formula includes downstream reach and the platform carries its own cost structure (ops, SDK, governance). |
| **Kano classification** | Typically performance or delighter for its segment. | Must-be at the platform layer (absence breaks every feature that depends on it); downstream features can be delighters or performance. |
| **Decision framing** | "Should we build this feature?" — RICE + sensitivity applies directly. | "Should we invest in this platform capability?" — RICE applies to the platform build itself, then a second pass asks: *which downstream features does this unlock, and what is their combined RICE?* |

The platform trap: a team builds a reusable thing, scores it RICE against
its own metrics (low reach because it's "internal"), and it ranks low — so
the team shelfs it or ships it under-powered. The platform-feature test
prevents this by forcing the downstream-reach question explicit.

## The platform-feature test (run on any reusable capability)

**Step 1 — Identify the capability** and name it as candidate platform.

**Step 2 — List every downstream feature that would use it.** If none,
it is a feature, not a platform. Stop.

**Step 3 — For each downstream feature, cite the expected reach uplift**
or the problem it would solve without the platform. If reach stays the
same or drops, the platform adds no economic value — it is a feature.

**Step 4 — Compute combined downstream reach:** sum (or suitably weight)
the reach of all enabled downstream features. Recompute RICE with this
augmented reach.

**Step 5 — Classify:**
- **Platform** — combined reach is meaningfully higher (≥20% typical
  threshold, adjust for the product's scale) and the build cost does not
  dominate the combined benefit.
- **Feature** — downstream reach is flat or the platform's own RICE
  (including the estimation overhead of governing it) ranks it below the
  feature-creation alternative.

The 20% threshold is a rule of thumb; the user adjusts it for their
product's scale. The point is the question is asked explicitly, not
avoided.

## Classification in practice

### Reach-management platform (internal)
- **What it is:** a UI + backend for tracking and allocating marketing
  spend across campaigns.
- **Downstream:** every campaign-optimization feature, every reporting
  dashboard, every ROI calculator.
- **Test outcome:** combined downstream reach = 8× the platform's own
  reported reach → platform classification. The platform's own RICE
  uses the augmented reach; its Effort is amortized over all enabled
  features.

### Auth service (replaced per-product)
- **What it is:** an auth microservice with SSO, MFA, session mgmt.
- **Downstream:** almost every feature that requires a user identity.
- **Test outcome:** combined reach covers essentially the entire product,
  but the platform build cost (ops, compliance, breach surface) is
  comparable to the combined feature benefit → borderline; classify as
  platform only if the org already has the competence and the compliance
  burden is shared. If not, treat the individual auth features as
  features and delay the platform investment until the competence and
  shared burden conditions are met.

### "We'll build it as a platform because we might need it later"
- **Test outcome:** zero downstream features yet, reach flat → feature.
  Register the platform intent as an `A#` assumption with a range and a
  trigger ("reclassify when X downstream features are built"). Do not
  score it as a platform today.

## Adjustment rules

- **If classified as platform**, the platform build's RICE uses the
  augmented downstream reach, and its Effort line is amortized — the
  per-feature benefit is the combined benefit divided by the number of
  enabled features. The platform's own assumptions (ops cost, compliance
  burden) enter the sensitivity pass just like any other assumption.
- **If classified as feature**, the platform investment is re-scoped as a
  feature and enters the regular prioritization queue. Any downstream
  features that depended on it are re-evaluated: do they have an
  unregistered assumption about the platform's existence? If yes, each
  such assumption gets an `A#` with a range and a sensitivity run.
- **Neither** — when the test lands "feature", the platform intention is
  documented and the door is left open (the assumption record and its
  trigger). No platform build starts until a downstream need is
  concretely identified and the reclassification test is re-run.

The platform-feature test appears in the strategic-adjustment pass of
`references/prioritization.md`, and its result is written into
`decisions.md` with its revisit trigger.
