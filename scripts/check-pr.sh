#!/usr/bin/env bash
# Checks one student PR. Each student has 2 issues, one PR each:
#   Part 1 = Task 1 name + Task 2 bug + Task 3 revert   (3 files)
#   Part 2 = Task 4 cherry-pick + Task 5 class page     (2 files, needs Part 1 merged)
# Every changed file is checked by its own task, then the set of tasks must be exactly one part.
# usage: scripts/check-pr.sh <base-sha> <head-sha> <pr-author-login>
# Run from a checkout of <head-sha>. CI runs the copy of this script from main, not the PR's.
set -euo pipefail
base=$1 head=$2 user=${3,,}
fail() { echo "❌ $*"; exit 1; }
ok() { echo "✅ $*"; }

mapfile -t files < <(git diff --name-only "$base...$head")
[ "${#files[@]}" -gt 0 ] || fail "This PR changes no files"
msgs=$(git log --format=%B "$base..$head")
tmp_base=$(mktemp)
tasks=()

for f in "${files[@]}"; do
  [ -f "$f" ] || fail "$f was deleted. Edit it, do not delete it."
  case "$f" in
    students/"$user".md)
      grep -Eq '^Name: *[^ ]' "$f" || fail "$f needs a line like: Name: Asha Verma"
      grep -Eq '^Roll No: *[^ ]' "$f" || fail "$f needs a line like: Roll No: 23CS001"
      ok "Task 1 (add your name) passed"; tasks+=(name) ;;

    src/js/"$user".js)
      node --test "tests/js/$user.test.js" || fail "Task 2: the test for $f fails"
      ok "Task 2 (fix your bug) passed"; tasks+=(bug) ;;
    src/html/"$user".html)
      node --test "tests/html/$user.test.js" || fail "Task 2: the test for $f fails"
      ok "Task 2 (fix your bug) passed"; tasks+=(bug) ;;
    src/cpp/"$user".cpp)
      bin=$(mktemp)
      { g++ -std=c++17 -Wall -o "$bin" "tests/cpp/$user.test.cpp" && "$bin"; } || fail "Task 2: the test for $f fails"
      ok "Task 2 (fix your bug) passed"; tasks+=(bug) ;;

    exercises/revert/"$user".txt)
      bad=$(awk -F, -v u="$user" '$1 == u { print $2 }' answers/revert.csv)
      [ -n "$bad" ] || fail "No revert exercise was seeded for $user"
      grep -q "This reverts commit $bad" <<<"$msgs" || fail "No commit says 'This reverts commit $bad'. Use: git revert $bad"
      expected="Hello, I am $user (edited)"
      [ "$(cat "$f")" = "$expected" ] || fail "$f must contain exactly: $expected  (got: $(head -c 200 "$f"))"
      ok "Task 3 (revert) passed"; tasks+=(revert) ;;

    exercises/cherry/"$user".js)
      IFS=, read -r _ a b c < <(grep "^$user," answers/cherry.csv) || fail "No cherry-pick exercise was seeded for $user"
      grep -q "cherry picked from commit $a" <<<"$msgs" || fail "Commit A ($a) was not cherry-picked with -x"
      grep -q "cherry picked from commit $c" <<<"$msgs" || fail "Commit C ($c) was not cherry-picked with -x"
      ! grep -q "cherry picked from commit $b" <<<"$msgs" || fail "Commit B ($b) must NOT be picked"
      ! grep -q DEBUG "$f" || fail "$f still has debug code from commit B"
      grep -q 'function shout' "$f" && grep -q '"Hello, "' "$f" || fail "$f is missing the changes from A or C"
      ok "Task 4 (cherry-pick) passed"; tasks+=(cherry) ;;

    site/index.html)
      git show "$base:$f" > "$tmp_base" 2>/dev/null || fail "$f does not exist on main yet"
      mine="<li id=\"$user\">"
      old=$(grep -F "$mine" "$tmp_base") || fail "$f has no line for you. Look for: $mine"
      [ "$(grep -cF "$mine" "$f")" -eq 1 ] || fail "$f must keep exactly one line starting with $mine"
      diff -q <(grep -vF "$mine" "$tmp_base") <(grep -vF "$mine" "$f") >/dev/null \
        || fail "Only change YOUR line ($mine). Other lines in $f must stay exactly as on main."
      roll=$(git show "$base:students/$user.md" 2>/dev/null | sed -n 's/^Roll No: *//p' | tr -d '\r' | sed 's/ *$//') \
        || fail "Part 1 must be merged first: students/$user.md is not on main yet"
      [[ $roll =~ ^[A-Za-z0-9/_-]+$ ]] || fail "Roll No in students/$user.md must be letters, digits, / _ or - (got: '$roll')"
      expected=${old%</li>}", $roll</li>"
      got=$(grep -F "$mine" "$f")
      [ "$got" = "$expected" ] || fail "Your line must be exactly: $expected  (got: $got)"
      ok "Task 5 (class page) passed"; tasks+=(site) ;;

    *) fail "$f is not one of your files. Your files are named after your GitHub username: $user" ;;
  esac
done

done_tasks=$(printf '%s\n' "${tasks[@]}" | sort | tr '\n' ' ')
case "$done_tasks" in
  "bug name revert ") ok "Part 1 complete (Tasks 1, 2, 3)" ;;
  "cherry site ")     ok "Part 2 complete (Tasks 4, 5)" ;;
  *) fail "A PR must finish all tasks of ONE issue. Part 1 = Tasks 1, 2, 3 (name, bug, revert). Part 2 = Tasks 4, 5 (cherry-pick, class page). This PR does: ${done_tasks:-nothing}" ;;
esac
