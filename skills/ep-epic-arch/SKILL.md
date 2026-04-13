---
name: ep-epic-arch
description: |
  Create or refine repo-adaptive epic architecture documents in the ep planning workflow. Use when Codex has an epic.md document and needs the high-level arch.md for the same epic under /epics/. This skill depends on ep-epic-prd output and feeds ep-feature-prd.
---

# EP Epic Arch

## Contract

- Inputs:
  - `/epics/<epic-name>/epic.md`
  - relevant repo context discoverable from the current workspace
- Output: `/epics/<epic-name>/arch.md`
- Depends on: `$ep-epic-prd`
- Next skills: `$ep-feature-prd`

## Resources

- Family router and rules: `$ep-using-epic-planner` at `<path-to-skill>`
- Prompt source: `references/epic-arch-prompt.md`
- Template: `assets/epic-arch.template.md`

## Workflow

1. Read `/epics/<epic-name>/epic.md`.
2. Inspect repo context that affects architecture, integrations, deployment, runtime, and tooling.
3. Apply the family rules from `$ep-using-epic-planner` at `<path-to-skill>` and `<path-to-skill>/references/ep-planning-rules.md`; inherit the planning mode from `epic.md` unless new evidence justifies an override.
4. Follow `references/epic-arch-prompt.md` closely.
5. Fill `assets/epic-arch.template.md`.
6. Write the result to `/epics/<epic-name>/arch.md`.

## Rules

- Use the epic PRD as the primary source of truth.
- Prefer observed architecture and tooling over defaults.
- Record assumptions explicitly when evidence is weak or absent.
- Do not impose a specific stack, deployment model, or auth pattern without evidence.
- Inherit the upstream planning mode by default; record any override explicitly with its evidence.
- Ask clarifying questions only when the architecture would otherwise be speculative in a way that blocks correctness.
- Keep output deterministic and ready for `$ep-feature-prd`.
