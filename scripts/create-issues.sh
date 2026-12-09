#!/usr/bin/env bash
# Open pool: creates 2 issues per slot (s001, s002, ...) and records them in answers/issues.csv.
#   part1 = Task 1 name + Task 2 bug + Task 3 revert, part2 = Task 4 cherry-pick + Task 5 class page.
# Any student claims a free Part 1 issue with /claim (see .github/workflows/claim.yml); each issue is solved with ONE PR.
# Part 2 is created first so the Part 1 issue can link to it. Safe to re-run: skips what exists.
# Run after generate-bugs.sh, seed-revert.sh, seed-cherry.sh, seed-site.sh are pushed.
# usage: scripts/create-issues.sh [slots.csv]
set -euo pipefail
cd "$(dirname "$0")/.."
slots=${1:-slots.csv}
repo=$(gh repo view --json nameWithOwner -q .nameWithOwner)
out=answers/issues.csv
[ -f "$out" ] || echo "slot,part,issue" > "$out"

gh label create part1 --color 0e8a16 --description "Tasks 1-3, claim this one" --force >/dev/null
gh label create part2 --color 1d76db --description "Tasks 4-5, for the holder of the matching Part 1" --force >/dev/null

declare -A part_tasks=([part1]="name bug revert" [part2]="cherry site")
declare -A part_titles=([part1]="Part 1: add your name, fix a bug, revert a commit" [part2]="Part 2: cherry-pick, add yourself to the class page")
declare -A titles=([name]="Task 1: add your name" [bug]="Task 2: fix a bug" [revert]="Task 3: revert a bad commit" [cherry]="Task 4: cherry-pick two commits" [site]="Task 5: add yourself to the class page")

task_body() { local slot=$1 task=$2
  echo "### ${titles[$task]}"
  echo; echo "Commands: [CONTRIBUTING.md](https://github.com/$repo/blob/main/CONTRIBUTING.md#task-$task)"
  echo
  case $task in
    name)
      echo "Create \`students/<your-github-username>.md\` (username in lowercase):"
      printf '\n```\nName: your-github-username\nRoll No: 042\n```\n'
      echo; echo "Name is your GitHub username (not your real name). Roll No is only the **last 3 digits** of your roll number (001 to 181)." ;;
    bug)
      local f test; f=$(ls src/*/"$slot".* 2>/dev/null) || { echo "no bug file for $slot" >&2; return 1; }
      test=$(ls tests/*/"$slot".test.*)
      echo "\`$f\` has a bug. Fix it so its test passes."
      echo; echo "Test file (do not edit it): \`$test\`"
      echo; echo "Run it locally:"; echo
      case $f in
        *.cpp) printf '```\ng++ -std=c++17 -o test %s && ./test\n```\n' "$test" ;;
        *) printf '```\nnode --test %s\n```\n' "$test" ;;
      esac ;;
    revert)
      local bad; bad=$(awk -F, -v u="$slot" '$1 == u { print $2 }' answers/revert.csv)
      [ -n "$bad" ] || { echo "no revert seed for $slot" >&2; return 1; }
      echo "Commit \`$bad\` broke \`exercises/revert/$slot.txt\`. Undo it with \`git revert $bad\`."
      echo; echo "A later commit also edited that line, so you **will get a conflict**. Resolve it so the file is exactly:"
      printf '\n```\nHello, I am %s (edited)\n```\n' "$slot" ;;
    cherry)
      local a b c; IFS=, read -r _ a b c < <(grep "^$slot," answers/cherry.csv) || { echo "no cherry seed for $slot" >&2; return 1; }
      echo "Branch \`cherry/$slot\` has three commits on \`exercises/cherry/$slot.js\`:"
      echo; echo "| Commit | What | Pick? |"; echo "|---|---|---|"
      echo "| \`$a\` | A: add shout() helper | ✅ yes |"
      echo "| \`$b\` | B: WIP debug logs | ❌ no |"
      echo "| \`$c\` | C: fix greeting typo | ✅ yes |"
      echo; echo "Bring A and C (not B) onto a branch from \`main\` with \`git cherry-pick -x\`." ;;
    site)
      echo "\`site/index.html\` is the live class page. Find the line for your 3-digit Roll No (for 042, search for \`id=\"r042\"\`) and write your GitHub username after the number:"
      printf '\n```html\n<li id="r042">042</li>               <!-- before -->\n<li id="r042">042 asha-verma</li>    <!-- after -->\n```\n'
      echo; echo "Use exactly the Name (your GitHub username) from your \`students/<your-github-username>.md\` (Part 1 must be merged first). Change only your line. When your PR is merged, the page goes live within a few minutes." ;;
  esac
  echo
}

body() { local slot=$1 part=$2 pair=${3:-}
  if [ "$part" = part1 ]; then
    echo "<!-- slot: $slot part: 1 pair: $pair -->"
    echo "**Free for anyone.** Comment \`/claim\` to take slot \`$slot\`. One slot per student: if the bot says it is taken, pick another free Part 1 issue."
    echo; echo "Your Part 2 is #$pair. Do it after this part is merged."
  else
    echo "<!-- slot: $slot part: 2 -->"
    echo "**Only for the student who claimed Part 1 of slot \`$slot\`.** Comment \`/claim\` when you start it."
  fi
  echo
  echo "Do **all** the tasks below on one branch and send them as **one PR**. CI passes only when every task is done."
  echo
  for task in ${part_tasks[$part]}; do task_body "$slot" "$task" || return 1; done
  echo "Your PR description must contain \`Closes #<this issue number>\`."
}

issue_of() { awk -F, -v s="$1" -v p="$2" '$1 == s && $2 == p { print $3 }' "$out"; }

tail -n +2 "$slots" | while IFS=, read -r _ _ slot; do
  slot=${slot,,}; slot=${slot%$'\r'}
  for part in part2 part1; do
    [ -n "$(issue_of "$slot" "$part")" ] && { echo "skip $slot $part"; continue; }
    text=$(body "$slot" "$part" "$(issue_of "$slot" part2)") || { echo "skip $slot $part: missing seed data" >&2; continue 2; }
    url=$(gh issue create -R "$repo" --title "${part_titles[$part]} ($slot)" --label "$part" --body "$text")
    echo "$slot,$part,${url##*/}" >> "$out"
    echo "$slot $part -> $url"
    sleep "${SLEEP:-5}" # stay under GitHub's content-creation rate limit
  done
done
