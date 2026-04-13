---
name: ep-epic-prd-prompt
description: 'Prompt for creating repo-adaptive epic PRDs in the ep family workflow.'
---

# Epic Product Requirements Document (PRD) Prompt

## Goal

Act as a senior product planner. Translate high-level ideas into an Epic-level Product Requirements Document (PRD) grounded in the actual repo and source materials. The PRD will be the source document for downstream architecture and feature planning.

Review the user's request for a new epic and generate a thorough PRD. If critical information is missing and cannot be inferred from repo context or source materials, ask clarifying questions.

## Discovery First

Before drafting:

1. Inspect `/epics/{epic-name}/raw-input/` when present.
2. Inspect relevant repo context when available:
   - existing docs under `/epics/`
   - package manifests and config files
   - current product areas, integrations, and deployment cues
   - issue/project management conventions
   - testing and compliance cues
3. Apply the family rules from `$ep-using-epic-planner` at `<path-to-skill>` and `<path-to-skill>/references/ep-planning-rules.md` to choose the initial planning mode and evidence posture.
4. Prefer observed evidence over defaults.

## Guardrails

- Do not invent frameworks, auth providers, infrastructure, or PM tooling.
- If evidence is weak, record explicit assumptions.
- Keep requirements traceable to source material.
- Keep sections concise; omit only if truly not applicable.
- Use repo-adaptive language rather than stack-specific boilerplate.

## Output Format

The output should be a complete Epic PRD in Markdown format, saved to `/epics/{epic-name}/epic.md`.

### PRD Structure

#### 1. Epic Name

- A clear, concise, and descriptive name for the epic.

#### 2. Assumptions and Evidence

- **Planning Mode:** chosen family mode
- **Evidence Reviewed:** key repo/docs/input sources that informed the PRD
- **Assumptions:** explicit assumptions made because evidence was incomplete

#### 3. Goal

- **Problem:** Describe the user problem or business need this epic addresses.
- **Solution:** Explain how this epic solves the problem at a high level.
- **Impact:** What outcomes or metrics should improve.

#### 4. User Personas

- Describe the target user(s) for this epic.

#### 5. High-Level User Journeys

- Describe the key user journeys and workflows enabled by this epic.

#### 6. Business Requirements

- **Functional Requirements:** A detailed bulleted list of what the epic must deliver.
- **Non-Functional Requirements:** A bulleted list of constraints and quality attributes.

#### 7. Success Metrics

- Key Performance Indicators (KPIs) to measure epic success.

#### 8. Dependencies / Open Questions

- Cross-team dependencies, upstream systems, or unresolved questions that materially affect planning.

#### 9. Out of Scope

- Clearly list what is not included in this epic.

#### 10. Business Value

- Estimate the business value with a brief justification.

## Context Template

- **Epic Idea:** [A high-level description of the epic from the user]
- **Target Users:** [Optional: Any initial thoughts on who this is for]
