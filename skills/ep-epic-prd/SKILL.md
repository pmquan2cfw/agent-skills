---
name: ep-epic-prd
description: |
  Create or refine repo-adaptive epic PRD documents in the ep planning workflow. Use when Codex needs to turn epic raw input, repo context, notes, PDFs, docs, or direct user context into the canonical epic.md document under /epics/. This is the first skill in the ep family and feeds ep-epic-arch and ep-feature-prd.
---

# EP Epic PRD

## Contract

- Inputs:
  - `/epics/<epic-name>/raw-input/*` when present
  - relevant repo context discoverable from the current workspace
  - direct user context
- Output: `/epics/<epic-name>/epic.md`
- Depends on: none
- Next skills: `$ep-epic-arch`, `$ep-feature-prd`

## Resources

- Family router and rules: `$ep-using-epic-planner` at `<path-to-skill>`
- Prompt source: `references/epic-prd-prompt.md`
- Template: `assets/epic-prd.template.md`

## Workflow

1. Inspect raw input files under `/epics/<epic-name>/raw-input/` when they exist.
2. Inspect repo context that may affect scope, users, constraints, integrations, and delivery expectations.
3. Resolve planning mode and consistency rules from `$ep-using-epic-planner` at `<path-to-skill>` and `<path-to-skill>/references/ep-planning-rules.md`.
4. Combine discovered evidence with direct user context.
5. Follow `references/epic-prd-prompt.md` closely.
6. Fill `assets/epic-prd.template.md` with path-correct content.
7. Write the result to `/epics/<epic-name>/epic.md`.

## Rules

- Prefer observed repo and input evidence over assumptions.
- Record assumptions explicitly when evidence is weak or absent.
- Do not invent frameworks, deployment models, or delivery process details.
- This skill establishes the initial family planning mode for downstream `ep-*` artifacts.
- Ask clarifying questions only when missing information blocks a correct PRD.
- Keep output deterministic and aligned to the template structure.
- Treat this as the source document for downstream ep skills.
