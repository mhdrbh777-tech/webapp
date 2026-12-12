#!/usr/bin/env bash
set -e
echo "JAWAHIR - one-command publish"
echo
if ! command -v node >/dev/null 2>&1; then
  echo "Node.js is not installed. Get it from https://nodejs.org (LTS), then run this again."
  exit 1
fi
echo "Node found: $(node -v)"
echo
echo "Opening Vercel login in your browser. Approve it, then come back here."
npx --yes vercel@latest login
echo
echo "Deploying to production..."
npx --yes vercel@latest deploy --prod --yes
echo
echo "Done. The https link above is your live site."
