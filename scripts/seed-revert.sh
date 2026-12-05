#!/usr/bin/env bash
# Adds 3 commits per student on the current branch (main) and records the bad SHA.
# Run BEFORE branch protection is on; push afterwards with: git push origin main
# usage: scripts/seed-revert.sh [roster.csv]
set -euo pipefail
cd "$(dirname "$0")/.."
roster=${1:-roster.csv}
out=answers/revert.csv
[ -f "$out" ] || echo "username,bad_sha" > "$out"

tail -n +2 "$roster" | while IFS=, read -r _ _ user; do
  user=${user,,}; f=exercises/revert/$user.txt
  grep -q "^$user," "$out" && { echo "skip $user (already seeded)"; continue; }
  echo "Hello, I am $user" > "$f"
  git add "$f" && git commit -qm "[revert-task] @$user add greeting"
  echo "Hello, I am BROKEN!!!" > "$f"
  git add "$f" && git commit -qm "[revert-task] @$user break greeting (revert this one)"
  bad=$(git rev-parse HEAD)
  echo "Hello, I am BROKEN!!! (edited)" > "$f"
  git add "$f" && git commit -qm "[revert-task] @$user append (edited)"
  echo "$user,$bad" >> "$out"
  echo "$user bad=$bad"
done
git add "$out" && git commit -qm "Record revert-task answers" || true
