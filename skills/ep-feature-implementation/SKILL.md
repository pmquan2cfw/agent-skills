---
name: ep-feature-implementation
description: |
  Create or refine repo-adaptive feature implementation plans in the ep planning workflow. Use when Codex has a feature PRD and needs implementation-plan.md under /epics/.../features/. This skill depends on ep-feature-prd and feeds ep-feature-issue-plan and ep-feature-test-plan.
---

# EP Feature Implementation

## Contract

- Inputs:
  - `/epics/<epic-name>/features/<feature-slug>/prd.md`
  - relevant repo context discoverable from the current workspace
- Output: `/epics/<epic-name>/features/<feature-slug>/implementation-plan.md`
- Depends on: `$ep-feature-prd`
- Next skills: `$ep-feature-issue-plan`, then `$ep-feature-test-plan`

## Resources

- Family router and rules: `$ep-using-epic-planner` at `<path-to-skill>`
- Prompt source: `references/feature-implementation-prompt.md`
- Template: `assets/feature-implementation-plan.template.md`

## Workflow

1. Read `/epics/<epic-name>/features/<feature-slug>/prd.md`.
2. Inspect repo context that affects systems, interfaces, rollout, testing, and operations.
3. Apply the family rules from `$ep-using-epic-planner` at `<path-to-skill>` and `<path-to-skill>/references/ep-planning-rules.md`; inherit the feature planning mode unless new implementation risk evidence justifies an override.
4. Follow `references/feature-implementation-prompt.md` closely.
5. Fill `assets/feature-implementation-plan.template.md`.
6. Write the result to `/epics/<epic-name>/features/<feature-slug>/implementation-plan.md`.

## Rules

- Use the feature PRD as the main source of truth.
- Prefer observed repo structure, interfaces, and tooling over defaults.
- Record assumptions explicitly when evidence is weak or absent.
- Do not force frontend, backend, API, schema, or deployment sections when they are not relevant.
- Inherit the upstream planning mode by default; record any override explicitly with its evidence.
- Ask clarifying questions only when missing information blocks a credible implementation plan.
- Keep output deterministic and ready for downstream planning skills.
