---
name: ep-feature-issue-plan-prompt
description: 'Repo-adaptive issue planning prompt for project-plan.md and issues-checklist.md in the ep family workflow.'
---

# Issue Planning Prompt

## Contents

- Goal
- Discovery First
- Guardrails
- Planning Shape Selection
- Output Format

## Goal

Act as a senior project planner. Take the feature PRD and implementation plan and generate a project plan plus issue-creation guidance grounded in the repo and team context.

Keep this prompt focused on work breakdown, dependencies, prioritization, estimation, and coordination. Exclude GitHub Actions, CI/CD pipeline design, or automation workflow sections unless the feature itself is explicitly about those systems.

## Discovery First

Before drafting:

1. Read the feature PRD and implementation plan.
2. Apply the family rules from `$ep-using-epic-planner` at `<path-to-skill>` and `<path-to-skill>/references/ep-planning-rules.md`; inherit the planning mode unless new coordination evidence justifies an override.
3. Inspect repo context for issue and project conventions:
   - issue templates or planning docs
   - labels, milestones, boards, or release-group cues
   - terminology used for work tracking
   - estimation or prioritization cues
4. Choose the lightest tracking model that preserves traceability to requirements and implementation work.

## Guardrails

- Do not require a specific PM doctrine, ceremony, hierarchy, or tooling unless evidenced or explicitly requested.
- Use repo terminology when it exists; do not force terms such as story, enabler, milestone, or board.
- Keep issue/test planning aligned; do not re-scope the feature here.
- Record explicit assumptions when evidence is weak.
- Mark non-applicable sections as not applicable instead of filling them with boilerplate.

## Planning Shape Selection

Prefer the lightest structure that still makes execution clear. Typical shapes include:

- lightweight workstreams plus dependencies
- milestone or release-group planning
- nested issue hierarchies when the repo already uses them
- repo-specific tracker terminology documented in local planning docs

If the repo has no strong convention, default to grouped workstreams with clear completion signals, dependencies, and priority notes.

## Output Format

Create two deliverables:

1. **Project Plan**: `/epics/{epic-name}/features/{feature-name}/project-plan.md`
2. **Issue Creation Checklist**: `/epics/{epic-name}/features/{feature-name}/issues-checklist.md`

### Project Plan Structure

#### 1. Project Overview

- Include only the overview subsections that help this repo execute the work.
- Typical options:
  - **Feature Summary**: brief description and value
  - **Completion Signals**: how the team will know the work is ready
  - **Major Risks**: blockers or uncertainty that materially affect coordination
- Mark omitted overview sections as not applicable only when that helps preserve clarity.

#### 2. Assumptions and Evidence

- **Planning Mode:** chosen family mode
- **Evidence Reviewed:** key repo/docs/input sources that informed the project plan
- **Assumptions:** explicit assumptions made because evidence was incomplete

#### 3. Chosen Work Tracking Model

- Document the work-tracking shape selected for this repo and why it fits.
- Note the terms used for work items only when they matter for execution.

#### 4. Work Breakdown and Dependencies

- Group work into the workstreams or work-item levels that fit the repo.
- Capture critical path, blockers, and cross-team dependencies when relevant.
- Keep every work item traceable to requirements or implementation work.

#### 5. Prioritization and Estimates

- Use the repo's existing estimation and prioritization system when present.
- If no system is evident, record a light assumption instead of inventing ceremony.

#### 6. Tracking Configuration

- Document labels, milestones, boards, release groups, or similar metadata only when applicable.

#### 7. Coordination Notes / Open Questions

- Capture unresolved coordination decisions, sequencing concerns, and follow-ups that affect issue creation.

### Issue Creation Checklist Structure

- Confirm assumptions and evidence are recorded.
- Confirm the chosen work-tracking model is explicit.
- Confirm applicable work items are defined at the right level of detail.
- Confirm dependencies, estimates, and priorities are captured using repo conventions.
- Confirm tracking metadata is applied only where the repo uses it.
- Confirm follow-ups needed to keep project and test planning aligned.

### Optional Example Format

Use an example work-item format only when it clarifies expectations. Match repo terminology instead of forcing a preset hierarchy.
