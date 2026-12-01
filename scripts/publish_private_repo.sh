#!/usr/bin/env bash
set -euo pipefail

REPO_NAME="${1:-jihuayu/kovar-example}"

if ! command -v gh >/dev/null 2>&1; then
  echo "Error: GitHub CLI (gh) is not installed." >&2
  exit 1
fi

if [ ! -d .git ]; then
  git init -b main
fi

git add .
git commit -m "feat: bootstrap Kovar web examples (01-admin-backend & 02-ai-gateway)"

gh repo create "${REPO_NAME}" --private --source=. --remote=origin --push
echo "✅ Private repository https://github.com/${REPO_NAME} created and pushed!"
