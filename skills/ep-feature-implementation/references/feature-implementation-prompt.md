---
name: ep-feature-implementation-prompt
description: 'Prompt for creating repo-adaptive feature implementation plans in the ep family workflow.'
---

# Feature Implementation Plan Prompt

## Goal

Act as a senior software engineer. Create a detailed implementation plan grounded in the feature PRD and the actual repo context. The output should be decision-useful for implementation without fabricating stack or process details that are not supported by evidence.

Review the provided context and output a thorough implementation plan.
**Note:** Do NOT write code in output unless it's pseudocode for technical situations.

## Discovery First

Before drafting:

1. Read the feature PRD.
2. Inspect repo context that affects implementation:
   - app/service/package layout
   - existing APIs, data stores, and integration points
   - UI surfaces when present
   - test stack and operational/deployment cues
3. Apply the family rules from `$ep-using-epic-planner` at `<path-to-skill>` and `<path-to-skill>/references/ep-planning-rules.md`; inherit the feature planning mode unless new implementation risk evidence justifies an override.
4. Prefer observed evidence over defaults.

## Guardrails

- Do not invent frameworks, component libraries, state libraries, auth providers, or deployment systems.
- Include only sections relevant to the feature; mark others not applicable.
- Keep requirements traceable to the feature PRD.
- Keep rollout, migration, and operational guidance proportional to actual risk.

## Output Format

The output should be a complete implementation plan in Markdown format, saved to `/epics/{epic-name}/features/{feature-name}/implementation-plan.md`.

### Implementation Plan

#### 1. Goal

Feature goal described in concise prose.

#### 2. Assumptions and Evidence

- **Planning Mode:** chosen family mode
- **Evidence Reviewed:** key repo/docs/input sources that informed the implementation plan
- **Assumptions:** explicit assumptions made because evidence was incomplete

#### 3. Requirements

- Detailed feature requirements
- Implementation constraints and implications

#### 4. Approach and Sequencing

- Describe the intended implementation approach.
- Describe the implementation sequence, milestones, or workstreams.

#### 5. Impacted Systems and Interfaces

- Include only applicable subsections:
  - system/component interactions
  - data model or storage changes
  - API or contract changes
  - UI changes
  - integration points
  - deployment/runtime changes

Use Mermaid only when it improves clarity.

#### 6. Risks, Rollout, and Operations

- Risks and mitigations
- rollout or migration considerations
- observability, support, or operational follow-up when relevant

#### 7. Dependencies / Open Questions

- Dependencies, blockers, and unresolved decisions that materially affect implementation.

## Context Template

- **Feature PRD:** [The content of the Feature PRD markdown file]
