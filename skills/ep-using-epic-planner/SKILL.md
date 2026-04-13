---
name: ep-using-epic-planner
description: |
  Route repo-adaptive EP planning work across the `ep-*` skill family. Use when starting EP planning, deciding which `ep-*` skill should run next, coordinating cross-artifact EP behavior, or applying family-wide planning rules such as planning mode inheritance, override handling, artifact consistency, and provisional-output guidance.
---

# EP Using Epic Planner

## Overview

Use this skill as the EP family entrypoint. It decides which concrete `ep-*` skill should run next and supplies the family-wide planning rules that all EP artifacts must follow.

## Resources

- Shared rules: `references/ep-planning-rules.md`
- Concrete artifact skills:
  - `$ep-epic-prd`
  - `$ep-epic-arch`
  - `$ep-feature-prd`
  - `$ep-feature-implementation`
  - `$ep-feature-issue-plan`
  - `$ep-feature-test-plan`

## Workflow

1. Inspect `/epics/` to determine which artifacts already exist for the epic or feature in question.
2. Read `references/ep-planning-rules.md` before routing or refining EP work.
3. Choose the next concrete `ep-*` skill based on the current artifact state.
4. Tell the selected skill to inherit the current planning mode unless new evidence justifies an override.
5. Keep downstream artifacts aligned on scope, terminology, risks, and assumptions.

## Routing Guide

- No `epic.md` yet: use `$ep-epic-prd`.
- `epic.md` exists and high-level architecture is needed: use `$ep-epic-arch`.
- Epic docs exist and a feature PRD is needed: use `$ep-feature-prd`.
- Feature PRD exists and implementation detail is needed: use `$ep-feature-implementation`.
- Implementation plan exists and project coordination or issue breakdown is needed: use `$ep-feature-issue-plan`.
- Feature PRD plus implementation plan exist and quality planning is needed: use `$ep-feature-test-plan`.
- If `project-plan.md` does not exist yet, `$ep-feature-test-plan` may still run for an early QA pass and later refine against project planning details.

## Rules

- Treat this skill as the family-wide router and instruction layer, not the artifact generator.
- Keep the six `ep-*` skills as the concrete document-producing skills.
- Apply the family rules from `references/ep-planning-rules.md` consistently across all EP artifacts.
- Prefer the lightest planning structure that stays traceable and decision-useful for the repo.
- Record explicit assumptions and any planning-mode override that departs from upstream artifacts.
