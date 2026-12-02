#!/bin/bash
# Luxury Racing Simulator — one-command update + deploy
# Usage:
#   ./deploy.sh "Add a new car"
#   ./deploy.sh            (uses a default message)
# What it does: stages everything, commits, pushes to main.
# Vercel then auto-deploys — no manual deploy needed.
set -e
cd "$(dirname "$0")"
MSG="${1:-Update Luxury Racing Simulator}"
git add .
if git diff --cached --quiet; then
  echo "Nothing to commit — no changes found."
  exit 0
fi
git commit -m "$MSG"
git push
echo ""
echo "Pushed. Vercel will auto-deploy from main — check the Vercel dashboard for the live URL."
