#!/usr/bin/env bash
# Creates the GitHub repo, pushes this folder and turns on GitHub Pages.
# Usage: bash setup-github.sh [repo-name]
set -e
cd "$(dirname "$0")"
REPO=${1:-perfect-pitch-trainer}
[ -d .git ] || git init -q -b main
git add -A
git commit -q -m "Perfect Pitch Trainer" || true
if command -v gh >/dev/null 2>&1 && gh auth status >/dev/null 2>&1; then
  gh repo create "$REPO" --public --source=. --remote=origin --push
  OWNER=$(gh api user -q .login)
  gh api -X POST "repos/$OWNER/$REPO/pages" -f "source[branch]=main" -f "source[path]=/" >/dev/null || true
  echo "Done. It will be live in a minute at https://$OWNER.github.io/$REPO/"
else
  echo "GitHub CLI (gh) not found or not logged in."
  echo "Create an EMPTY repo on github.com, then run:"
  echo "  git remote add origin https://github.com/YOUR_USER/$REPO.git"
  echo "  git push -u origin main"
  echo "and enable Settings > Pages > Deploy from a branch > main / (root)."
fi
