#!/usr/bin/env bash
# Writes progress.csv: one row per student, status per task.
# Status: NOT_CLAIMED -> CLAIMED -> PR_OPEN -> CI_PASS -> MERGED
# usage: scripts/progress.sh [roster.csv]
set -euo pipefail
cd "$(dirname "$0")/.."
roster=${1:-roster.csv}
tmp=$(mktemp -d)
gh issue list --state all --limit 5000 --json number,assignees > "$tmp/issues.json"
gh pr list --state all --limit 5000 --json body,state,statusCheckRollup > "$tmp/prs.json"

status() { local n=$1
  local pr; pr=$(jq -r --arg n "$n" '
    [.[] | select(.body // "" | test("(?i)(close[sd]?|fix(e[sd])?|resolve[sd]?) #" + $n + "\\b"))
     | if .state == "MERGED" then 4
       elif .state == "OPEN" and (.statusCheckRollup | length > 0) and all(.statusCheckRollup[]; .conclusion == "SUCCESS") then 3
       elif .state == "OPEN" then 2 else 0 end] | max // 0' "$tmp/prs.json")
  case $pr in 4) echo MERGED; return;; 3) echo CI_PASS; return;; 2) echo PR_OPEN; return;; esac
  jq -e --argjson n "$n" '.[] | select(.number == $n) | .assignees | length > 0' "$tmp/issues.json" >/dev/null && echo CLAIMED || echo NOT_CLAIMED
}

echo "roll_no,name,username,name_task,bug,revert,cherry,site" > progress.csv
tail -n +2 "$roster" | while IFS=, read -r roll name user; do
  user=${user,,}; row="$roll,$name,$user"
  for task in name bug revert cherry site; do
    n=$(awk -F, -v u="$user" -v t="$task" '$1 == u && $2 == t { print $3 }' answers/issues.csv)
    row+=",$([ -n "$n" ] && status "$n" || echo NO_ISSUE)"
  done
  echo "$row" >> progress.csv
done
rm -rf "$tmp"
cat progress.csv
