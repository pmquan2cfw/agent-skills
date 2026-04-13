---
name: ep-feature-issue-plan
description: |
  Create or refine repo-adaptive feature project planning documents in the ep planning workflow. Use when Codex has a feature PRD and implementation plan and needs project-plan.md plus issues-checklist.md under /epics/.../features/. This skill depends on ep-feature-prd and ep-feature-implementation. Exclude automation workflow sections unless the feature itself is explicitly about those systems.
---

# EP Feature Issue Plan

## Contract

- Inputs:
  - `/epics/<epic-name>/features/<feature-slug>/prd.md`
  - `/epics/<epic-name>/features/<feature-slug>/implementation-plan.md`
- Outputs:
  - `/epics/<epic-name>/features/<feature-slug>/project-plan.md`
  - `/epics/<epic-name>/features/<feature-slug>/issues-checklist.md`
- Depends on: `$ep-feature-prd`, `$ep-feature-implementation`
- Next skills: `$ep-feature-test-plan`

## Resources

- Family router and rules: `$ep-using-epic-planner` at `<path-to-skill>`
- Prompt source: `references/issue-plan-prompt.md`
- Templates:
  - `assets/project-plan.template.md`
  - `assets/issues-checklist.template.md`

## Workflow

1. Read the feature PRD and implementation plan.
2. Inspect repo context that affects issue hierarchy, planning conventions, boards, milestones, and coordination patterns.
3. Apply the family rules from `$ep-using-epic-planner` at `<path-to-skill>` and `<path-to-skill>/references/ep-planning-rules.md`; inherit the feature planning mode unless new coordination evidence justifies an override.
4. Follow `references/issue-plan-prompt.md` closely.
5. Fill both templates.
6. Write the results to the feature directory.

## Rules

- Keep issue planning focused on hierarchy, dependencies, prioritization, estimation, and coordination.
- Exclude GitHub Actions or automation workflow sections unless the feature itself is explicitly about those systems.
- Prefer observed team/repo planning conventions over defaults.
- Record assumptions explicitly when evidence is weak or absent.
- Do not require boards, milestones, or PM tooling when the repo/team does not use them.
- Inherit the upstream planning mode by default; record any override explicitly with its evidence.
- Ask clarifying questions only when missing information blocks a credible project plan.
