#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
export PATH="/opt/homebrew/bin:/usr/local/bin:$PATH"

echo "→ Deploying Vermis pitch to Vercel (production)..."
npx --yes vercel@latest deploy --yes --prod

echo ""
echo "Copy the Production URL printed above (https://....vercel.app)"
