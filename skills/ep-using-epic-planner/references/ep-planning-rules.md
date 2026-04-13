# EP Planning Rules

## Contents

- Planning mode selection
- Evidence and assumptions
- Artifact consistency
- Provisional outputs

## Planning mode selection

Use one family-wide planning mode for each epic or feature line unless new evidence justifies an override.

### Mode definitions

- `lean`: small scope, low coordination overhead, low delivery or compliance risk
- `standard`: default for moderate scope, mixed evidence, or moderate delivery risk
- `regulated`: compliance-heavy, enterprise, safety-critical, or otherwise high-risk delivery

### Inheritance rules

- `ep-epic-prd`: choose the initial planning mode from raw inputs, repo context, and direct user context.
- `ep-epic-arch`: inherit the mode from `epic.md` by default.
- `ep-feature-prd`: inherit the mode from `epic.md` or `arch.md` by default.
- `ep-feature-implementation`: inherit the mode from the feature PRD by default.
- `ep-feature-issue-plan`: inherit the mode from the feature PRD or implementation plan by default.
- `ep-feature-test-plan`: inherit the mode from the feature PRD or implementation plan by default; use `project-plan.md` only to refine coordination and dependency details when it exists.

### Override rules

- Override the inherited mode only when new evidence materially changes delivery risk, coordination needs, or compliance expectations.
- When overriding, record:
  - prior mode
  - new mode
  - evidence that justified the change
  - downstream artifacts that must be synchronized

## Evidence and assumptions

- Prefer observed repo reality, source docs, and direct user inputs over generic defaults.
- Record the key evidence sources that shaped the output.
- Keep assumptions explicit, bounded, and easy to revisit.
- Ask clarifying questions only when missing information blocks a credible artifact.

## Artifact consistency

- Keep terminology aligned across epic, feature, implementation, issue, and test artifacts.
- Keep requirements, constraints, risks, and out-of-scope statements traceable to upstream artifacts.
- Do not re-scope the work in downstream artifacts; refine execution detail instead.
- Keep downstream planning proportional to the inherited planning mode unless an override is explicitly recorded.
- Mark irrelevant sections as not applicable instead of filling them with boilerplate.

## Provisional outputs

- If an optional upstream artifact is missing, produce the strongest useful output from the available evidence.
- Mark sections that need later reconciliation with a visible `To sync after <artifact>` note.
- For `ep-feature-test-plan`, use `To sync after project-plan.md` when project planning details are not yet available.
