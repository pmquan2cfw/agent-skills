---
name: release
description: Manage the full release flow for this repo. Use when asked to "make a release", "start release", "continue release", "deploy release", "release to uat", "release to prod", or when working with release branches, release tags, or release deploy workflows. Inspect repo and workflow state first, act as an active operator, and require explicit user confirmation before any important mutating release step.
argument-hint: '[start|continue|uat|prod|tag|optional context]'
---

# Release

Manage this repo's release flow from `sit` to `release/**`, UAT, and PROD.
Default mode: active operator with explicit confirmations before important mutations.

## Workflow

1. Start with:
   ```bash
   .agents/skills/release/scripts/inspect_release_state.sh
   ```
   Use it to gather current branch, dirty-tree state, release branches, release tags, `gh` auth, workflow presence, and recent workflow runs.

2. Read `references/release-flow.md` before taking action. Treat workflow YAML as the source of truth when it disagrees with the runbook.

3. Classify the request into one of these paths:
   - New release from `sit`
   - Continue an existing `release/**` branch
   - UAT deploy for an existing release tag
   - PROD deploy for a verified UAT tag

4. Report the current release state first:
   - current branch
   - dirty or clean tree
   - candidate `release/**` branches
   - candidate release tags
   - latest relevant workflow runs
   - blocked prerequisites, if any

5. Recommend exactly one next step. Include the exact command or GitHub Actions workflow to use.

6. Stop and ask for confirmation before any important mutation:
   - create or reuse a release branch
   - push a release branch
   - create or push a release tag
   - proceed with UAT deploy
   - proceed with PROD deploy

## Path rules

### New release from `sit`

- Verify the repo is on `sit` or can branch from `sit` safely.
- Verify whether there are existing active `release/**` branches before creating a new one.
- Use the repo release branch naming convention already in use; if no clear convention exists, propose `release/YYYY.MM`.
- Explain that pushing `release/**` triggers automatic tag creation and release image flow.
- After the push, inspect tag and workflow state again before recommending UAT deploy.

### Continue existing `release/**`

- Prefer the current `release/**` branch if already on one.
- If multiple release branches exist, present the candidates and ask which one to continue.
- Re-check tag/build workflow state after new commits are pushed.

### UAT

- Require a concrete release tag.
- Validate that `(release) Build UAT Image from Tag` succeeded for that tag before recommending deploy.
- Use the exact workflow name `(uat, prod) Manual Deploy Cloud Run`.
- Tell the user to choose the release tag via GitHub Actions "Use workflow from" and `uat` as the environment.
- After deploy, run or recommend the verification checklist from `references/release-flow.md`.

### PROD

- Require explicit confirmation that UAT is verified for the same tag.
- Explain that the manual deploy workflow re-tags the UAT image to `prod` and creates `prod-<tag>` for tracking.
- Use the exact workflow name `(uat, prod) Manual Deploy Cloud Run`.
- Tell the user to choose the same release tag via GitHub Actions "Use workflow from" and `prod` as the environment.
- After deploy, run or recommend the verification checklist from `references/release-flow.md`.

## Blockers

Report blockers explicitly and stop short of mutating when any of these apply:
- dirty working tree when the requested step expects a clean branch/tag state
- not on `sit` or a `release/**` branch for branch-oriented release work
- `gh` not installed or not authenticated
- no release tag found for UAT/PROD steps
- failed or missing release-image workflow run for the target tag
- ambiguous multiple release branches with no clear current target
- missing UAT verification before PROD

## Output

Keep release outputs stable and operator-friendly:
- `Current state`
- `Recommended next step`
- `Exact command` or `Exact workflow`
- `Confirmation needed`
- `Blocked` if applicable
- `Verification` after deploy

## Resources

- Read `references/release-flow.md` for the repo-specific release sequence, workflow names, and deployment mismatch notes.
- Use `scripts/inspect_release_state.sh` before release actions and after each important release transition.
