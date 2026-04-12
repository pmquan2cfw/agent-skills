# Release Flow Reference

## Source of truth

Use workflow YAML as the source of truth when it differs from docs.

Authoritative workflow files:
- `.github/workflows/push-sit_build-deploy-cloudrun.yaml`
- `.github/workflows/push-release_auto-create-tag.yaml`
- `.github/workflows/uat-build-image-when-tag-created.yaml`
- `.github/workflows/manual_deploy-cloudrun.yaml`
- `.github/workflows/manual_deploy-develop-cloudrun.yaml`

The deployment runbook is still useful for environment intent and verification steps:
- `docs/deployment.md`

## Environment behavior

### SIT

- Branch: `sit`
- Behavior: push auto-builds and auto-deploys Cloud Run
- Workflow: `(sit) Deploy Cloud Run`
- Image shape: `sit:${github.sha}`

### Release branch

- Branch pattern: `release/**`
- Behavior: push triggers automatic tag creation and a downstream release-image build call
- Workflow: `(release) Automate create tag when merge to release branch`

This is the branch used for both cases:
- start a new release from `sit`
- continue an existing release with more commits

### UAT

- Tag-based image build
- Workflow: `(release) Build UAT Image from Tag`
- Tag pattern accepted by workflow: `v[0-9]+.[0-9]+`
- Built image shape: `uat:<tag>`

Important:
- The tag build workflow publishes the UAT image.
- It does not deploy UAT Cloud Run by itself.
- UAT Cloud Run deploy is manual.

### PROD

- Manual deploy only
- Workflow: `(uat, prod) Manual Deploy Cloud Run`
- Manual deploy promotes the same tag to prod
- The workflow tags the UAT image into the prod project and creates a tracking tag: `prod-<tag>`

## Release cases

### Case 1: start a new release from `sit`

Recommended sequence:
1. Verify working tree is clean enough for release branch work.
2. Start from `sit`.
3. Create a new `release/**` branch.
4. Push the branch.
5. Wait for release tag/build workflows to complete.
6. Identify the release tag produced for this branch state.
7. Manually deploy that tag to UAT.
8. Verify UAT.
9. Manually deploy the same tag to PROD.

### Case 2: continue an existing `release/**`

Recommended sequence:
1. Verify the target `release/**` branch.
2. Add or merge the required fix commits.
3. Push the branch.
4. Wait for a new release tag/build workflow result.
5. Deploy the new tag to UAT.
6. Re-verify UAT.
7. Promote the same tag to PROD when approved.

## Manual workflow usage

### UAT manual deploy

Workflow:
- `(uat, prod) Manual Deploy Cloud Run`

Operator steps:
1. Open GitHub Actions.
2. Choose `(uat, prod) Manual Deploy Cloud Run`.
3. In "Use workflow from", select the release tag to deploy.
4. Set `Environment` to `uat`.
5. Run workflow.

The workflow uses:
- `IMAGE_NAME: uat`
- `IMAGE_TAG: ${{ github.ref_name }}`

### PROD manual deploy

Workflow:
- `(uat, prod) Manual Deploy Cloud Run`

Operator steps:
1. Open GitHub Actions.
2. Choose `(uat, prod) Manual Deploy Cloud Run`.
3. In "Use workflow from", select the same verified release tag.
4. Set `Environment` to `prod`.
5. Run workflow.

The workflow will:
1. tag the UAT image into the prod project
2. create tracking tag `prod-<tag>` if missing
3. deploy `prod:<tag>` to Cloud Run

## Runbook mismatch

Current docs mismatch:
- `docs/deployment.md` says tag push triggers the UAT workflow for UAT.
- Actual workflow behavior is more specific:
  - tag push triggers UAT image build/publish
  - UAT Cloud Run deployment still requires the manual deploy workflow

For release guidance, prefer the workflow behavior above.

## Verification checklist

After UAT or PROD deploy:
1. Check `GET /health`
2. Verify the BFF can reach the API through a few real API calls
3. Review Cloud Logging for startup/runtime errors
4. Check SonarCloud quality gate status if relevant to the release review

For incidents or rollback context:
- rollback still happens by selecting previous working images in Cloud Run
- BFF and API are coupled; verify both during release validation

## Recommended blocked states

Stop and report exactly what is missing when:
- tree is dirty and the next step expects a clean release/tag state
- no authenticated `gh` session is available
- no `release/**` branch is selected and multiple candidates exist
- no release tag exists for a UAT/PROD request
- latest release image build for the target tag failed or is still pending
- PROD is requested without explicit UAT verification for the same tag
