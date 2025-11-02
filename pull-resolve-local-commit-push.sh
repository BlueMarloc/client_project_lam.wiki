#!/usr/bin/env bash
# Usage: ./sync_local_over_remote.sh [branch]
# Pull latest from origin and auto-resolve conflicts by keeping local changes, then add+commit+push.

set -euo pipefail

# Determine branch (arg takes precedence, else current)
BRANCH="${1:-$(git rev-parse --abbrev-ref HEAD)}"

# Ensure repository and branch exist
git rev-parse --git-dir >/dev/null
git fetch origin --prune

# Optionally stage any local changes before merging
if ! git diff --quiet || ! git diff --cached --quiet; then
  git add -A
  git commit -m "WIP: local changes before sync"
fi

# Merge remote with local-precedence on conflicts
git merge -X ours --no-edit "origin/${BRANCH}" || true

# Stage everything (including resolved merges)
git add -A

# Commit if there is anything new to commit
if ! git diff --cached --quiet; then
  git commit -m "Sync ${BRANCH}: keep local changes over origin/${BRANCH}"
fi

# Push to origin
git push origin "${BRANCH}"
