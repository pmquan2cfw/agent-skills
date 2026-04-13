---
name: ep-feature-prd
description: |
  Create or refine repo-adaptive feature PRD documents in the ep planning workflow. Use when Codex needs to generate a feature PRD under /epics/.../features/ from epic.md, arch.md when present, and repo context. This skill depends on the epic-level ep skills and feeds ep-feature-implementation.
---

# EP Feature PRD

## Contract

- Inputs:
  - `/epics/<epic-name>/epic.md`
  - `/epics/<epic-name>/arch.md` when available
  - relevant repo context discoverable from the current workspace
- Output: `/epics/<epic-name>/features/<feature-slug>/prd.md`
- Depends on: `$ep-epic-prd`, usually `$ep-epic-arch`
- Next skills: `$ep-feature-implementation`

## Resources

- Family router and rules: `$ep-using-epic-planner` at `<path-to-skill>`
- Prompt source: `references/feature-prd-prompt.md`
- Template: `assets/feature-prd.template.md`

## Workflow

1. Read the epic PRD.
2. Read the epic architecture when it exists.
3. Inspect repo context that affects user journeys, integrations, constraints, and delivery expectations.
4. Apply the family rules from `$ep-using-epic-planner` at `<path-to-skill>` and `<path-to-skill>/references/ep-planning-rules.md`; inherit the upstream planning mode unless new feature evidence justifies an override.
5. Follow `references/feature-prd-prompt.md` closely.
6. Fill `assets/feature-prd.template.md`.
7. Write the result to `/epics/<epic-name>/features/<feature-slug>/prd.md`.

## Rules

- Prefer both epic.md and arch.md when available; call out when arch.md is missing.
- Prefer observed repo and document evidence over assumptions.
- Record assumptions explicitly when evidence is weak or absent.
- Do not invent product constraints, integrations, or compliance requirements.
- Inherit the upstream planning mode by default; record any override explicitly with its evidence.
- Ask clarifying questions only when missing information blocks a correct feature PRD.
- Keep output deterministic and ready for `$ep-feature-implementation`.
