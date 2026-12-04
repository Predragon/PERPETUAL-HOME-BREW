#!/usr/bin/env bash
# Deploy the committed HEAD to Cloudflare Pages by hand, the same way
# .github/workflows/deploy.yml does. Uses CLOUDFLARE_API_TOKEN and
# CLOUDFLARE_ACCOUNT_ID from the environment, or from ~/.secrets if present.
set -euo pipefail
[ -z "${CLOUDFLARE_API_TOKEN:-}" ] && [ -f ~/.secrets ] && source ~/.secrets
cd "$(git -C "$(dirname "$0")" rev-parse --show-toplevel)"
D=$(mktemp -d)
trap 'rm -rf "$D"' EXIT
git archive HEAD index.html sw.js manifest.webmanifest fonts icons | tar -x -C "$D"
sed -i "s/const VERSION = \".*\";/const VERSION = \"wpt-$(git rev-parse --short=7 HEAD)\";/" "$D/sw.js"
grep "const VERSION" "$D/sw.js"
npx wrangler pages deploy "$D" --project-name perpetual-home-brew --branch main --commit-dirty=true
