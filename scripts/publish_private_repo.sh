#!/usr/bin/env bash
# Bootstrap and push this workspace to a private GitHub repository via gh CLI.
set -euo pipefail

REPO_NAME="${1:-jihuayu/kovar-example}"

if ! command -v gh >/dev/null 2>&1; then
  echo "error: GitHub CLI (gh) is required." >&2
  exit 1
fi

if [ ! -d .git ]; then
  git init -b main
fi

git add .
git commit -m "feat: bootstrap idiomatic Kovar workspace examples"

gh repo create "${REPO_NAME}" --private --source=. --remote=origin --push
echo "Repository https://github.com/${REPO_NAME} created and pushed."
