---
name: deep-research-synthesis
description: Perform evidence-backed technical research and comparisons. Use when the user needs synthesis of options, vendor comparisons, architecture tradeoffs, or current-state analysis. Do NOT use for writing documentation (use technical-documentation), implementing features (use implement-feature), or making architectural decisions (use adr-writer).
triggers:
  - "research"
  - "compare"
  - "comparison"
  - "evaluate"
  - "analysis"
  - "tradeoff"
  - "vendor comparison"
  - "technology choice"
  - "architecture decision"
  - "options"
  - "deep research"
  - "evidence"
  - "benchmark"
  - "pros and cons"
  - "recommendation"
---
# Deep Research & Synthesis Workflow

## 1. Scope the Question
- Restate the research question in 1–2 sentences.
- Define criteria for comparison (cost, performance, latency, security, ecosystem, maintainability).
- Identify constraints (budget, compliance, existing stack, timeline).

## 2. Gather Evidence
- Search official docs, spec repositories, issue trackers, changelogs, and benchmarks.
- Capture source URLs and access dates for every claim.
- Prefer primary sources (official docs, RFCs, specs) over secondary summaries.

## 3. Analyze & Compare
- Build a comparison matrix across defined criteria.
- List pros/cons and tradeoffs for each option.
- Highlight gaps, risks, and areas of insufficient evidence.
- Separate **observed facts** from **inferences** and **unknowns**.

## 4. Output Format
- **Recommendation** (with confidence level)
- **Evidence summary** — key findings with citations
- **Comparison table** — options vs. criteria
- **Risks & mitigation** — what could go wrong and how to address it
- **Open questions** — items requiring further verification