---
name: ep-feature-test-plan
description: |
  Create or refine repo-adaptive feature test planning documents in the ep planning workflow. Use when Codex has a feature PRD and implementation plan and needs test-strategy.md, test-issues-checklist.md, and qa-plan.md under /epics/.../features/. Incorporate project-plan.md when it exists to refine dependencies and coordination details. This skill depends on ep-feature-prd and ep-feature-implementation, and can refine against ep-feature-issue-plan output.
---

# EP Feature Test Plan

## Contract

- Inputs:
  - `/epics/<epic-name>/features/<feature-slug>/prd.md`
  - `/epics/<epic-name>/features/<feature-slug>/implementation-plan.md`
  - `/epics/<epic-name>/features/<feature-slug>/project-plan.md` when available
- Outputs:
  - `/epics/<epic-name>/features/<feature-slug>/test-strategy.md`
  - `/epics/<epic-name>/features/<feature-slug>/test-issues-checklist.md`
  - `/epics/<epic-name>/features/<feature-slug>/qa-plan.md`
- Depends on: `$ep-feature-prd`, `$ep-feature-implementation`
- Next skills: none in this family

## Resources

- Family router and rules: `$ep-using-epic-planner` at `<path-to-skill>`
- Prompt source: `references/test-plan-prompt.md`
- Templates:
  - `assets/test-strategy.template.md`
  - `assets/test-issues-checklist.template.md`
  - `assets/qa-plan.template.md`

## Workflow

1. Read the feature PRD and implementation plan.
2. Read `project-plan.md` when it exists; treat it as a refinement input, not a prerequisite.
3. Inspect repo context that affects test strategy, tooling, environments, release risk, and delivery fit.
4. Apply the family rules from `$ep-using-epic-planner` at `<path-to-skill>` and `<path-to-skill>/references/ep-planning-rules.md`; inherit the feature planning mode unless new risk evidence justifies an override.
5. Follow `references/test-plan-prompt.md` closely.
6. Fill the three templates.
7. Write all three outputs into the feature directory.

## Rules

- Prefer observed test stack, risk profile, and release process over defaults.
- Record assumptions explicitly when evidence is weak or absent.
- Do not require specific standards, tools, or coverage targets unless evidenced or explicitly requested.
- If `project-plan.md` is absent, produce provisional outputs with explicit `To sync after project-plan.md` notes where coordination detail is deferred.
- Inherit the upstream planning mode by default; record any override explicitly with its evidence.
- Ask clarifying questions only when gaps block a credible quality plan.
- Keep the three outputs internally consistent.
