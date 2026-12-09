#!/usr/bin/env bash
# Checks one student PR. Each student claims one slot (s001..s190) = 2 issues, one PR each:
#   Part 1 = Task 1 name + Task 2 bug + Task 3 revert   (3 files)
#   Part 2 = Task 4 cherry-pick + Task 5 class page     (2 files, needs Part 1 merged)
# Exercise files are named after the slot; students/<username>.md is named after the PR author.
# Every changed file is checked by its own task, then the set of tasks must be exactly one part.
# usage: scripts/check-pr.sh <base-sha> <head-sha> <pr-author-login> <slot>
# Run from a checkout of <head-sha>. CI runs the copy of this script from main, not the PR's.
set -euo pipefail
base=$1 head=$2 user=${3,,} slot=${4:-}
fail() { echo "❌ $*"; exit 1; }
ok() { echo "✅ $*"; }

[[ $slot =~ ^s[0-9]{3}$ ]] || fail "You have no slot yet. Comment /claim on a free Part 1 issue first (Issues tab, label part1, no assignee)."
echo "Checking @$user, slot $slot"

mapfile -t files < <(git diff --name-only "$base...$head")
[ "${#files[@]}" -gt 0 ] || fail "This PR changes no files"
msgs=$(git log --format=%B "$base..$head")
tmp_base=$(mktemp)
tasks=()

# Name and Roll No from a students file, trimmed
field() { sed -n "s/^$1: *//p" | tr -d '\r' | sed 's/ *$//' | head -1; }
# Roll No is the last 3 digits of the class roll number: 001 to 181; 182-191 are teacher test rolls
valid_roll() { [[ $1 =~ ^[0-9]{3}$ ]] && (( 10#$1 >= 1 && 10#$1 <= 191 )); }

for f in "${files[@]}"; do
  [ -f "$f" ] || fail "$f was deleted. Edit it, do not delete it."
  case "$f" in
    students/"$user".md)
      name=$(field Name < "$f")
      [ "${name,,}" = "$user" ] || fail "$f needs a line like: Name: $user (your GitHub username, not your real name; got: '$name')"
      roll=$(field "Roll No" < "$f")
      valid_roll "$roll" || fail "$f needs a line like: Roll No: 042 (only the last 3 digits of your roll number, 001 to 181; got: '$roll')"
      ok "Task 1 (add your name) passed"; tasks+=(name) ;;

    src/js/"$slot".js)
      node --test "tests/js/$slot.test.js" || fail "Task 2: the test for $f fails"
      ok "Task 2 (fix your bug) passed"; tasks+=(bug) ;;
    src/html/"$slot".html)
      node --test "tests/html/$slot.test.js" || fail "Task 2: the test for $f fails"
      ok "Task 2 (fix your bug) passed"; tasks+=(bug) ;;
    src/cpp/"$slot".cpp)
      bin=$(mktemp)
      { g++ -std=c++17 -Wall -o "$bin" "tests/cpp/$slot.test.cpp" && "$bin"; } || fail "Task 2: the test for $f fails"
      ok "Task 2 (fix your bug) passed"; tasks+=(bug) ;;

    exercises/revert/"$slot".txt)
      bad=$(awk -F, -v u="$slot" '$1 == u { print $2 }' answers/revert.csv)
      [ -n "$bad" ] || fail "No revert exercise was seeded for $slot"
      grep -q "This reverts commit $bad" <<<"$msgs" || fail "No commit says 'This reverts commit $bad'. Use: git revert $bad"
      expected="Hello, I am $slot (edited)"
      [ "$(cat "$f")" = "$expected" ] || fail "$f must contain exactly: $expected  (got: $(head -c 200 "$f"))"
      ok "Task 3 (revert) passed"; tasks+=(revert) ;;

    exercises/cherry/"$slot".js)
      IFS=, read -r _ a b c < <(grep "^$slot," answers/cherry.csv) || fail "No cherry-pick exercise was seeded for $slot"
      grep -q "cherry picked from commit $a" <<<"$msgs" || fail "Commit A ($a) was not cherry-picked with -x"
      grep -q "cherry picked from commit $c" <<<"$msgs" || fail "Commit C ($c) was not cherry-picked with -x"
      ! grep -q "cherry picked from commit $b" <<<"$msgs" || fail "Commit B ($b) must NOT be picked"
      ! grep -q DEBUG "$f" || fail "$f still has debug code from commit B"
      grep -q 'function shout' "$f" && grep -q '"Hello, "' "$f" || fail "$f is missing the changes from A or C"
      ok "Task 4 (cherry-pick) passed"; tasks+=(cherry) ;;

    site/index.html)
      git show "$base:$f" > "$tmp_base" 2>/dev/null || fail "$f does not exist on main yet"
      sfile=$(git show "$base:students/$user.md" 2>/dev/null) || fail "Part 1 must be merged first: students/$user.md is not on main yet"
      name=$(field Name <<<"$sfile"); roll=$(field "Roll No" <<<"$sfile")
      valid_roll "$roll" || fail "Roll No in students/$user.md must be 3 digits, 001 to 181 (got: '$roll')"
      n=$roll
      mine="<li id=\"r$n\">"
      grep -qxF "$mine$n</li>" "$tmp_base" || fail "The line for roll $n in $f is already filled on main. Ask your teacher."
      [ "$(grep -cF "$mine" "$f")" -eq 1 ] || fail "$f must keep exactly one line starting with $mine"
      diff -q <(grep -vF "$mine" "$tmp_base") <(grep -vF "$mine" "$f") >/dev/null \
        || fail "Only change YOUR line ($mine). Other lines in $f must stay exactly as on main."
      # This goes onto a public page: no HTML allowed
      safe='^[^<>&"]{1,80}$'
      [[ $name =~ $safe ]] || fail "Name in students/$user.md must be 1-80 characters without < > & \" (got: '$name')"
      expected="$mine$n $name</li>"
      got=$(grep -F "$mine" "$f")
      [ "$got" = "$expected" ] || fail "Your line must be exactly: $expected  (got: $got)"
      ok "Task 5 (class page) passed"; tasks+=(site) ;;

    *) fail "$f is not one of your files. Yours are students/$user.md and the files named $slot (your slot)." ;;
  esac
done

done_tasks=$(printf '%s\n' "${tasks[@]}" | sort | tr '\n' ' ')
case "$done_tasks" in
  "bug name revert ") ok "Part 1 complete (Tasks 1, 2, 3)" ;;
  "cherry site ")     ok "Part 2 complete (Tasks 4, 5)" ;;
  *) fail "A PR must finish all tasks of ONE issue. Part 1 = Tasks 1, 2, 3 (name, bug, revert). Part 2 = Tasks 4, 5 (cherry-pick, class page). This PR does: ${done_tasks:-nothing}" ;;
esac
