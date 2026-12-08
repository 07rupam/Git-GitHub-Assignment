#!/usr/bin/env bash
# Writes progress.csv: one row per slot with the student who claimed it and the status of both parts.
# Status: NOT_CLAIMED -> CLAIMED -> PR_OPEN -> CI_PASS -> MERGED
# Name and roll no come from students/<username>.md, so run `git pull` on main first.
# usage: scripts/progress.sh [slots.csv]
set -euo pipefail
cd "$(dirname "$0")/.."
slots=${1:-slots.csv}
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

issue_of() { awk -F, -v s="$1" -v p="$2" '$1 == s && $2 == p { print $3 }' answers/issues.csv; }
field() { sed -n "s/^$1: *//p" "$2" 2>/dev/null | tr -d '\r"' | head -1; }

echo "slot,username,roll_no,name,part1,part2" > progress.csv
tail -n +2 "$slots" | while IFS=, read -r _ _ slot; do
  slot=${slot%$'\r'}
  n1=$(issue_of "$slot" part1); n2=$(issue_of "$slot" part2)
  user=$([ -n "$n1" ] && jq -r --argjson n "$n1" '.[] | select(.number == $n) | .assignees[0].login // ""' "$tmp/issues.json" | tr 'A-Z' 'a-z')
  roll=$(field "Roll No" "students/$user.md"); name=$(field Name "students/$user.md")
  row="$slot,$user,$roll,\"$name\""
  for n in "$n1" "$n2"; do row+=",$([ -n "$n" ] && status "$n" || echo NO_ISSUE)"; done
  echo "$row" >> progress.csv
done
rm -rf "$tmp"
cat progress.csv
