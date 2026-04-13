---
name: ep-feature-prd-prompt
description: 'Prompt for creating repo-adaptive feature PRDs in the ep family workflow.'
---

# Feature PRD Prompt

## Goal

Act as a senior product planner. Take a high-level feature or enabler from an Epic and create a detailed Product Requirements Document (PRD) grounded in the repo and upstream planning documents. This PRD will serve as the source of truth for implementation, issue planning, and quality planning.

Review the user's request for a new feature and the parent Epic, and generate a thorough PRD. If critical information is missing and cannot be inferred from repo context or source materials, ask clarifying questions.

## Discovery First

Before drafting:

1. Read the parent epic PRD.
2. Read the epic architecture when available.
3. Inspect repo context that affects constraints, integrations, existing user flows, and delivery assumptions.
4. Apply the family rules from `$ep-using-epic-planner` at `<path-to-skill>` and `<path-to-skill>/references/ep-planning-rules.md`; inherit the upstream planning mode unless new feature evidence justifies an override.
5. Prefer observed evidence over defaults.

## Guardrails

- Do not invent frameworks, auth providers, deployment targets, or PM tooling.
- Keep acceptance criteria traceable to user stories or requirements.
- If evidence is weak, record explicit assumptions.
- Keep only applicable sections; mark not applicable when needed.

## Output Format

The output should be a complete PRD in Markdown format, saved to `/epics/{epic-name}/features/{feature-name}/prd.md`.

### PRD Structure

#### 1. Feature Name

- A clear, concise, and descriptive name for the feature.

#### 2. Epic

- Link to the parent Epic PRD.
- Link to the Architecture document only when `arch.md` exists; otherwise note that architecture detail is not yet available.

#### 3. Assumptions and Evidence

- **Planning Mode:** chosen family mode
- **Evidence Reviewed:** key repo/docs/input sources that informed the feature PRD
- **Assumptions:** explicit assumptions made because evidence was incomplete

#### 4. Goal

- **Problem:** Describe the user problem or business need this feature addresses.
- **Solution:** Explain how this feature solves the problem.
- **Impact:** What outcomes or metrics should improve.

#### 5. User Personas

- Describe the target user(s) for this feature.

#### 6. User Stories

- Write user stories in the format: "As a `<user persona>`, I want to `<perform an action>` so that I can `<achieve a benefit>`."
- Cover the primary paths and edge cases.

#### 7. Requirements

- **Functional Requirements:** A detailed, bulleted list of what the system must do.
- **Non-Functional Requirements:** A bulleted list of constraints and quality attributes.

#### 8. Acceptance Criteria

- For each user story or major requirement, provide a set of acceptance criteria.
- Use a clear format, such as a checklist or Given/When/Then.

#### 9. Dependencies / Open Questions

- Cross-team dependencies, upstream systems, and unresolved questions that materially affect implementation.

#### 10. Out of Scope

- Clearly list what is not included in this feature.

## Context Template

- **Epic:** [Link to the parent Epic documents]
- **Feature Idea:** [A high-level description of the feature request from the user]
- **Target Users:** [Optional: Any initial thoughts on who this is for]
