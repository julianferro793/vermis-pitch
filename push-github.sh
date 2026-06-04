#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
export PATH="/opt/homebrew/bin:/usr/local/bin:$PATH"

rm -rf .git
git init
git add -A
git commit -m "Add THE WAYFARER Vermis pitch static site"
git branch -M main

if command -v gh >/dev/null 2>&1; then
  gh repo create vermis-pitch --public --source=. --remote=origin --push
  echo "Done: https://github.com/$(gh api user -q .login)/vermis-pitch"
else
  echo "Install GitHub CLI: brew install gh && gh auth login"
  echo "Or create https://github.com/new named vermis-pitch, then:"
  echo "  git remote add origin https://github.com/YOUR_USER/vermis-pitch.git"
  echo "  git push -u origin main"
fi
