#!/usr/bin/env bash
# init-product.sh — scaffold a product-manager workspace skeleton
# Usage: ./init-product.sh [product-name]
set -euo pipefail

PRODUCT_NAME="${1:-product}"

SKELETON_DIRS=(
  "discovery"
  "discovery/sources"
  "strategy"
  "backlog"
  "specs"
  "launch"
  "experiments"
)

SKELETON_FILES=(
  "README.md"
  "state.md"
  "decisions.md"
  "discovery/feedback-log.md"
  "discovery/sources/sources.md"
  "discovery/insights.md"
  "backlog/opportunities.md"
  "backlog/assumptions.md"
  "strategy/metrics.md"
)

ROOT_FILES=(
  "state.md"
  "decisions.md"
)

echo "Initializing product-manager workspace for: ${PRODUCT_NAME}"

# Create directories
for dir in "${SKELETON_DIRS[@]}"; do
  if [ ! -d "${dir}" ]; then
    mkdir -p "${dir}"
    echo "  created dir: ${dir}"
  else
    echo "  exists: ${dir}"
  fi
done

# Create root-level files if missing
for file in "${ROOT_FILES[@]}"; do
  if [ ! -f "${file}" ]; then
    cat > "${file}" <<EOF
# ${PRODUCT_NAME} — ${file##*/}

## Overview
product: ${PRODUCT_NAME}
created: $(date +%F)

EOF
    echo "  created: ${file}"
  else
    echo "  exists: ${file}"
  fi
done

# Create skeleton files if missing
for file in "${SKELETON_FILES[@]}"; do
  if [ ! -f "${file}" ]; then
    case "${file}" in
      "README.md")
        cat > "${file}" <<EOF
# ${PRODUCT_NAME} — Product Workspace

Product-manager skill workspace for ${PRODUCT_NAME}.

## Contents
- state.md — what is open right now
- decisions.md — append-only decision log
- discovery/ — raw feedback, sources, insights
- backlog/ — opportunities (OP#) and assumptions (A#)
- strategy/metrics.md — north star, metrics tree, guardrails
- strategy/okrs-<period>.md — OKRs
- specs/prd-<feature>.md — PRDs
- launch/launch-<feature>.md — launch plans
- experiments/exp-<slug>.md — test cards

## Working with this workspace
Every number carries a label: [S#] source, A# assumption, or
(user estimate, <date>). See references/pm-discipline.md.
EOF
        echo "  created: ${file}"
        ;;
      "state.md")
        cat > "${file}" <<EOF
# state: ${PRODUCT_NAME}

open_plays: []
waiting_on_user: []
last_session: $(date +%F)
EOF
        echo "  created: ${file}"
        ;;
      "decisions.md")
        cat > "${file}" <<EOF
# decisions: ${PRODUCT_NAME}

## Decision log (append-only)

EOF
        echo "  created: ${file}"
        ;;
      "discovery/feedback-log.md")
        cat > "${file}" <<EOF
# Feedback log

| ID | Date | Channel | Who (segment) | Verbatim / summary | Source | Routed to |
|----|------|---------|---------------|--------------------|--------|-----------|

EOF
        echo "  created: ${file}"
        ;;
      "discovery/sources/sources.md")
        cat > "${file}" <<EOF
# Sources registry

| ID | Source | Publisher | Published | Accessed | Confidence | Notes |
|----|--------|-----------|-----------|----------|------------|-------|

EOF
        echo "  created: ${file}"
        ;;
      "discovery/insights.md")
        cat > "${file}" <<EOF
# Insights registry

| ID | Evidence | Interpretation | Status | Confidence | Notes |
|----|----------|----------------|--------|------------|-------|

EOF
        echo "  created: ${file}"
        ;;
      "backlog/opportunities.md")
        cat > "${file}" <<EOF
# Opportunity backlog

| OP | Job story | Evidence | Metric | Status |
|----|-----------|----------|--------|--------|

EOF
        echo "  created: ${file}"
        ;;
      "backlog/assumptions.md")
        cat > "${file}" <<EOF
# Assumptions

| ID | Statement | Basis | Range (low–high) | Used by | Status |
|----|-----------|-------|------------------|---------|--------|

EOF
        echo "  created: ${file}"
        ;;
      "strategy/metrics.md")
        cat > "${file}" <<EOF
# Metrics: ${PRODUCT_NAME}

## North star
(not defined yet)

## Metrics tree

## Guardrails

## Instrumentation gaps

EOF
        echo "  created: ${file}"
        ;;
    esac
  else
    echo "  exists: ${file}"
  fi
done

echo ""
echo "Done. Next steps:"
echo "  1. Copy the skill references into references/ (pm-discipline.md, prioritization.md, definition.md,"
echo "     metrics-okrs.md, experiments.md, feedback.md, launch.md, platform-vs-feature.md, pricing.md)"
echo "  2. Review strategy/metrics.md and define your north star metric"
echo "  3. Write your first opportunity in backlog/opportunities.md"