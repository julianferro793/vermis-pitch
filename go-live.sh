#!/bin/bash
# One script: GitHub + Vercel production. Run in Terminal: bash go-live.sh
set -euo pipefail
cd "$(dirname "$0")"
export PATH="/opt/homebrew/bin:/usr/local/bin:$PATH"

echo "=== Vermis pitch — going live ==="

rm -rf .git
git init
git add -A
git commit -m "Add THE WAYFARER Vermis pitch static site"
git branch -M main

if command -v gh >/dev/null 2>&1 && gh auth status >/dev/null 2>&1; then
  if ! git remote get-url origin &>/dev/null; then
    gh repo create vermis-pitch --public --source=. --remote=origin --push || \
      gh repo create vermis-pitch --public && git remote add origin "https://github.com/$(gh api user -q .login)/vermis-pitch.git" && git push -u origin main
  else
    git push -u origin main
  fi
  echo "GitHub: https://github.com/$(gh api user -q .login)/vermis-pitch"
else
  echo "Skip GitHub push (install: brew install gh && gh auth login)"
fi

echo ""
echo "=== Deploying to Vercel ==="
npx --yes vercel@latest deploy --yes --prod

echo ""
echo "=== DONE — use the Production URL printed above ==="
