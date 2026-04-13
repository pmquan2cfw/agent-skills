---
name: ep-feature-test-plan-prompt
description: 'Repo-adaptive test planning and QA prompt for test-strategy.md, test-issues-checklist.md, and qa-plan.md in the ep family workflow.'
---

# Test Planning & Quality Assurance Prompt

## Contents

- Goal
- Discovery First
- Guardrails
- Input Requirements
- Output Format

## Goal

Act as a senior quality planner. Generate test planning and QA documentation grounded in the actual feature requirements, implementation plan, repo tooling, and delivery risk.

The first pass must still be useful before issue planning is finalized. When `project-plan.md` exists, use it to refine dependencies, sequencing, and tracking details rather than treating it as a prerequisite.

## Discovery First

Before drafting:

1. Read the feature PRD and implementation plan.
2. Read `project-plan.md` when available.
3. Apply the family rules from `$ep-using-epic-planner` at `<path-to-skill>` and `<path-to-skill>/references/ep-planning-rules.md`; inherit the planning mode unless new quality-risk evidence justifies an override.
4. Inspect repo context for:
   - current test frameworks and tooling
   - CI/release cues
   - quality or compliance requirements
   - environment and data-management expectations
5. Scale quality rigor to the actual risk and delivery context.

## Guardrails

- Do not require formal QA standards, coverage thresholds, gates, or ceremony unless evidenced or explicitly requested.
- Keep quality activities traceable to feature requirements, implementation risks, and project-plan details when present.
- Include only the test levels, environments, and metadata that are relevant to this feature.
- If `project-plan.md` is absent, mark deferred coordination sections with `To sync after project-plan.md`.
- Mark non-applicable sections as not applicable instead of filling them with boilerplate.

## Input Requirements

Required:

1. **Feature PRD**: `/epics/{epic-name}/features/{feature-name}/prd.md`
2. **Implementation Plan**: `/epics/{epic-name}/features/{feature-name}/implementation-plan.md`

Optional refinement input:

3. **Project Plan**: `/epics/{epic-name}/features/{feature-name}/project-plan.md`

## Output Format

Create three deliverables:

1. **Test Strategy**: `/epics/{epic-name}/features/{feature-name}/test-strategy.md`
2. **Test Issues Checklist**: `/epics/{epic-name}/features/{feature-name}/test-issues-checklist.md`
3. **Quality Assurance Plan**: `/epics/{epic-name}/features/{feature-name}/qa-plan.md`

### Test Strategy Structure

#### 1. Test Strategy Overview

- **Testing Scope**: features and components to validate
- **Quality Objectives**: practical outcomes for this feature
- **Primary Risks**: highest-risk failures to cover first

#### 2. Assumptions and Evidence

- **Planning Mode:** chosen family mode
- **Evidence Reviewed:** key repo/docs/input sources that informed the quality plan
- **Assumptions:** explicit assumptions made because evidence was incomplete

#### 3. Risk-Based Scope and Coverage

- Map important risks and requirements to the coverage needed.
- Keep regression and non-functional coverage proportional to actual risk.

#### 4. Applicable Test Levels

- Include only the levels that fit the repo and feature, such as unit, integration, end-to-end, exploratory, performance, security, accessibility, regression, or manual verification.

#### 5. Environment, Data, and Release Fit

- Document environment needs, test-data expectations, tooling already in use, and how validation fits the repo's delivery flow.

#### 6. Dependencies / Open Questions

- Capture implementation, environment, or coordination dependencies that affect test execution.
- If `project-plan.md` is absent, add `To sync after project-plan.md` where later coordination detail is needed.

### Test Issues Checklist Structure

- Confirm assumptions and evidence are recorded.
- Confirm applicable validation work is identified at the right level of detail.
- Confirm regression and non-functional coverage are evaluated when relevant.
- Confirm environment, data, and tool dependencies are captured.
- Confirm deferred coordination items are marked with `To sync after project-plan.md` when needed.

### Quality Assurance Plan Structure

#### 1. Validation Approach

- Summarize how the team should validate the feature before release.

#### 2. Release-Readiness Signals

- Record the practical checks, evidence, or review signals that indicate readiness for the repo's process.

#### 3. Alignment and Sync Notes

- Capture coordination with implementation and project planning.
- Mark deferred coordination with `To sync after project-plan.md` when needed.

#### 4. Optional Repo-Specific Ceremony

- Include formal gates, approvals, escalation steps, or audit notes only when the repo or request clearly calls for them.
