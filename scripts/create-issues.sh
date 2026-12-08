#!/usr/bin/env bash
# Creates 2 issues per student and records them in answers/issues.csv:
#   part1 = Task 1 name + Task 2 bug + Task 3 revert, part2 = Task 4 cherry-pick + Task 5 class page.
# Each issue is solved with ONE PR (scripts/check-pr.sh enforces that).
# Run after generate-bugs.sh, seed-revert.sh, seed-cherry.sh, seed-site.sh are pushed.
# usage: PARTS="part1 part2" scripts/create-issues.sh [roster.csv]
set -euo pipefail
cd "$(dirname "$0")/.."
roster=${1:-roster.csv}
parts=${PARTS:-part1 part2}
declare -A part_tasks=([part1]="name bug revert" [part2]="cherry site")
repo=$(gh repo view --json nameWithOwner -q .nameWithOwner)
out=answers/issues.csv
[ -f "$out" ] || echo "username,part,issue" > "$out"

for p in part1 part2; do gh label create "$p" --force >/dev/null; done

task_body() { local user=$1 task=$2
  echo "### ${titles[$task]}"
  echo; echo "Commands: [CONTRIBUTING.md](https://github.com/$repo/blob/main/CONTRIBUTING.md#task-$task)"
  echo
  case $task in
    name) echo "Create \`students/$user.md\`:"; echo; printf '```\nName: Your Full Name\nRoll No: Your Roll Number\n```\n' ;;
    bug)
      local f; f=$(ls src/*/"$user".* 2>/dev/null) || { echo "no bug file for $user" >&2; exit 1; }
      local test; test=$(ls tests/*/"$user".test.*)
      echo "\`$f\` has a bug. Fix it so its test passes."
      echo; echo "Test file (do not edit it): \`$test\`"
      echo; echo "Run it locally:"; echo
      case $f in
        *.cpp) printf '```\ng++ -std=c++17 -o test %s && ./test\n```\n' "$test" ;;
        *) printf '```\nnode --test %s\n```\n' "$test" ;;
      esac ;;
    revert)
      local bad; bad=$(awk -F, -v u="$user" '$1 == u { print $2 }' answers/revert.csv)
      echo "Commit \`$bad\` broke \`exercises/revert/$user.txt\`. Undo it with \`git revert $bad\`."
      echo; echo "A later commit also edited that line, so you **will get a conflict**. Resolve it so the file is exactly:"
      printf '\n```\nHello, I am %s (edited)\n```\n' "$user" ;;
    cherry)
      local a b c; IFS=, read -r _ a b c < <(grep "^$user," answers/cherry.csv)
      echo "Branch \`cherry/$user\` has three commits on \`exercises/cherry/$user.js\`:"
      echo; echo "| Commit | What | Pick? |"; echo "|---|---|---|"
      echo "| \`$a\` | A: add shout() helper | ✅ yes |"
      echo "| \`$b\` | B: WIP debug logs | ❌ no |"
      echo "| \`$c\` | C: fix greeting typo | ✅ yes |"
      echo; echo "Bring A and C (not B) onto a branch from \`main\` with \`git cherry-pick -x\`." ;;
    site)
      echo "\`site/index.html\` is the live class page. Find **your** line (search for \`id=\"$user\"\`) and add your roll number after your name, like this:"
      printf '\n```html\n<li id="%s">Your Name, YOUR_ROLL_NO</li>\n```\n' "$user"
      echo; echo "Use the same roll number as in \`students/$user.md\` (Part 1 must be merged first). Change only your line. When your PR is merged, the page goes live within a minute." ;;
  esac
  echo
}

body() { local user=$1 part=$2
  echo "<!-- student: $user -->"
  echo "@$user this issue is yours. Comment \`/claim\` to get it assigned."
  echo
  echo "Do **all** the tasks below on one branch and send them as **one PR**. CI passes only when every task is done."
  echo
  for task in ${part_tasks[$part]}; do task_body "$user" "$task"; done
  echo "Your PR description must contain \`Closes #<this issue number>\`."
}

declare -A part_titles=([part1]="Part 1: add your name, fix your bug, revert a commit" [part2]="Part 2: cherry-pick, add your roll number to the class page")
declare -A titles=([name]="Task 1: add your name" [bug]="Task 2: fix your bug" [revert]="Task 3: revert a bad commit" [cherry]="Task 4: cherry-pick two commits" [site]="Task 5: add your roll number to the class page")

tail -n +2 "$roster" | shuf | while IFS=, read -r _ _ user; do
  user=${user,,}
  for part in $parts; do
    grep -q "^$user,$part," "$out" && { echo "skip $user $part"; continue; }
    text=$(body "$user" "$part") || { echo "skip $user $part: missing seed data" >&2; continue; }
    url=$(gh issue create -R "$repo" --title "${part_titles[$part]} (@$user)" --label "$part" --body "$text")
    echo "$user,$part,${url##*/}" >> "$out"
    echo "$user $part -> $url"
    sleep "${SLEEP:-5}" # stay under GitHub's content-creation rate limit
  done
done
