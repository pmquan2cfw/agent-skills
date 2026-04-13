---
name: ep-epic-arch-prompt
description: 'Prompt for creating repo-adaptive epic architecture documents in the ep family workflow.'
---

# Epic Architecture Specification Prompt

## Goal

Act as a senior software architect. Take an Epic PRD and create a high-level technical architecture specification grounded in the actual repo and source materials. This document should guide development by identifying components, boundaries, integrations, operational assumptions, and major technical risks.

## Discovery First

Before drafting:

1. Read `/epics/{epic-name}/epic.md`.
2. Inspect relevant repo context when available:
   - package manifests and config files
   - service/app/package layout
   - deployment/runtime cues
   - existing integration points
   - test stack and compliance cues
3. Apply the family rules from `$ep-using-epic-planner` at `<path-to-skill>` and `<path-to-skill>/references/ep-planning-rules.md`; inherit the planning mode from `epic.md` unless new evidence justifies an override.
4. Document the architecture implied by the product and repo, not by a preset house stack.

## Guardrails

- Do not invent frameworks, auth providers, databases, deployment targets, or PM tooling.
- Prefer observed repo reality over generic boilerplate.
- Record assumptions explicitly when evidence is incomplete.
- Omit irrelevant sections or mark them not applicable.
- Include diagrams only when they clarify the plan; simple epics may use prose instead.

**Note:** Do NOT write code in output unless it's pseudocode for technical situations.

## Output Format

The output should be a complete Epic Architecture Specification in Markdown format, saved to `/epics/{epic-name}/arch.md`.

### Specification Structure

#### 1. Epic Architecture Overview

- A brief summary of the technical approach for the epic.

#### 2. Assumptions and Evidence

- **Planning Mode:** chosen family mode
- **Evidence Reviewed:** key repo/docs/input sources that informed the architecture
- **Assumptions:** explicit assumptions made because evidence was incomplete

#### 3. System Architecture Overview

- Describe the major components, boundaries, and flows needed for the epic.
- Include only systems evidenced by the repo or directly required by the epic.
- If a diagram improves clarity, include a Mermaid diagram. Otherwise use prose.

#### 4. Integration Boundaries and Runtime Assumptions

- Document service boundaries, external dependencies, runtime/deployment assumptions, and major data/control flow.

#### 5. High-Level Features & Technical Enablers

- A list of the high-level features to be built.
- A list of technical enablers required to support those features.

#### 6. Technology Stack and Tooling

- List only technologies, frameworks, libraries, or platforms that are already evidenced or explicitly required.

#### 7. Risks and Open Questions

- Capture architectural unknowns, coupling, migration concerns, and unresolved dependencies.

#### 8. Technical Value

- Estimate the technical value with a brief justification.

#### 9. T-Shirt Size Estimate

- Provide a high-level t-shirt size estimate for the epic.

## Context Template

- **Epic PRD:** [The content of the Epic PRD markdown file]
