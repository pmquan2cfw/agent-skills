#!/bin/bash

set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/../../../.." && pwd)"
cd "$ROOT_DIR"

WORKFLOWS=(
  ".github/workflows/push-release_auto-create-tag.yaml"
  ".github/workflows/uat-build-image-when-tag-created.yaml"
  ".github/workflows/manual_deploy-cloudrun.yaml"
)

current_branch() {
  git branch --show-current 2>/dev/null || true
}

repo_slug() {
  local remote_url
  remote_url="$(git remote get-url origin 2>/dev/null || true)"

  case "$remote_url" in
    git@github.com:*)
      remote_url="${remote_url#git@github.com:}"
      remote_url="${remote_url%.git}"
      printf '%s\n' "$remote_url"
      ;;
    ssh://git@github.com/*)
      remote_url="${remote_url#ssh://git@github.com/}"
      remote_url="${remote_url%.git}"
      printf '%s\n' "$remote_url"
      ;;
    https://github.com/*)
      remote_url="${remote_url#https://github.com/}"
      remote_url="${remote_url%.git}"
      printf '%s\n' "$remote_url"
      ;;
    *)
      printf '%s\n' "unknown"
      ;;
  esac
}

dirty_state() {
  if [ -n "$(git status --porcelain --untracked-files=all)" ]; then
    echo "dirty"
  else
    echo "clean"
  fi
}

print_section() {
  local title="$1"
  echo
  echo "[$title]"
}

print_release_branches() {
  local current
  current="$(current_branch)"

  local local_branches
  local remote_branches

  local_branches="$(git for-each-ref --format='%(refname:short)' refs/heads/release 2>/dev/null || true)"
  remote_branches="$(git for-each-ref --format='%(refname:short)' refs/remotes/origin/release 2>/dev/null || true)"

  print_section "release-branches"

  if [ -z "$local_branches" ] && [ -z "$remote_branches" ]; then
    echo "none"
    return
  fi

  if [ -n "$local_branches" ]; then
    echo "local:"
    while IFS= read -r branch; do
      [ -z "$branch" ] && continue
      if [ "$branch" = "$current" ]; then
        echo " - $branch (current)"
      else
        echo " - $branch"
      fi
    done <<EOF
$local_branches
EOF
  fi

  if [ -n "$remote_branches" ]; then
    echo "remote:"
    while IFS= read -r branch; do
      [ -z "$branch" ] && continue
      echo " - $branch"
    done <<EOF
$remote_branches
EOF
  fi
}

print_release_tags() {
  local release_tags
  local prod_tags

  release_tags="$(git tag --list 'v*.*' --sort=-version:refname | head -n 10 || true)"
  prod_tags="$(git tag --list 'prod-v*.*' --sort=-version:refname | head -n 10 || true)"

  print_section "release-tags"
  if [ -z "$release_tags" ]; then
    echo "none"
  else
    echo "release:"
    while IFS= read -r tag; do
      [ -z "$tag" ] && continue
      echo " - $tag"
    done <<EOF
$release_tags
EOF
  fi

  if [ -n "$prod_tags" ]; then
    echo "prod-tracking:"
    while IFS= read -r tag; do
      [ -z "$tag" ] && continue
      echo " - $tag"
    done <<EOF
$prod_tags
EOF
  fi
}

print_gh_state() {
  print_section "gh"

  if ! command -v gh >/dev/null 2>&1; then
    echo "installed: no"
    echo "auth: unavailable"
    return
  fi

  echo "installed: yes"

  if gh auth status >/dev/null 2>&1; then
    echo "auth: yes"
  else
    echo "auth: no"
  fi
}

print_workflow_presence() {
  print_section "workflow-presence"

  for workflow in "${WORKFLOWS[@]}"; do
    if [ -f "$workflow" ]; then
      echo " - $workflow: present"
    else
      echo " - $workflow: missing"
    fi
  done
}

print_workflow_runs() {
  local slug="$1"

  print_section "workflow-runs"

  if ! command -v gh >/dev/null 2>&1; then
    echo "gh unavailable"
    return
  fi

  if ! gh auth status >/dev/null 2>&1; then
    echo "gh not authenticated"
    return
  fi

  if [ "$slug" = "unknown" ]; then
    echo "repo slug unavailable"
    return
  fi

  for workflow in "${WORKFLOWS[@]}"; do
    echo "$workflow:"
    if ! gh run list \
      --repo "$slug" \
      --workflow "$workflow" \
      --limit 5 \
      --json databaseId,displayTitle,headBranch,event,status,conclusion,url \
      --jq '.[] | " - run=\(.databaseId) status=\(.status) conclusion=\(.conclusion // "n/a") event=\(.event) branch=\(.headBranch // "n/a") title=\(.displayTitle) url=\(.url)"' 2>/dev/null
    then
      echo " - unable to query runs"
      continue
    fi

    if [ "$(gh run list --repo "$slug" --workflow "$workflow" --limit 1 --json databaseId --jq 'length' 2>/dev/null || echo 0)" = "0" ]; then
      echo " - none"
    fi
  done
}

echo "[repo]"
echo "path: $ROOT_DIR"
echo "slug: $(repo_slug)"
echo "branch: $(current_branch)"
echo "tree: $(dirty_state)"

print_release_branches
print_release_tags
print_gh_state
print_workflow_presence
print_workflow_runs "$(repo_slug)"
