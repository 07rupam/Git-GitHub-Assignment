#!/usr/bin/env bash
# Checks one student PR. Picks the task from the single file the PR changes.
# usage: scripts/check-pr.sh <base-sha> <head-sha> <pr-author-login>
# Run from a checkout of <head-sha>. CI runs the copy of this script from main, not the PR's.
set -euo pipefail
base=$1 head=$2 user=${3,,}
fail() { echo "❌ $*"; exit 1; }
ok() { echo "✅ $*"; }

mapfile -t files < <(git diff --name-only "$base...$head")
[ "${#files[@]}" -eq 1 ] || fail "A PR must change exactly ONE file. This PR changes ${#files[@]}: ${files[*]:-none}"
f=${files[0]}
[ -f "$f" ] || fail "$f was deleted. Edit it, do not delete it."
msgs=$(git log --format=%B "$base..$head")

case "$f" in
  students/"$user".md)
    grep -Eq '^Name: *[^ ]' "$f" || fail "$f needs a line like: Name: Asha Verma"
    grep -Eq '^Roll No: *[^ ]' "$f" || fail "$f needs a line like: Roll No: 23CS001"
    ok "Task 1 (add your name) passed" ;;

  src/js/"$user".js)
    node --test "tests/js/$user.test.js" && ok "Task 2 (fix your bug) passed" ;;
  src/html/"$user".html)
    node --test "tests/html/$user.test.js" && ok "Task 2 (fix your bug) passed" ;;
  src/cpp/"$user".cpp)
    bin=$(mktemp)
    g++ -std=c++17 -Wall -o "$bin" "tests/cpp/$user.test.cpp" && "$bin" && ok "Task 2 (fix your bug) passed" ;;

  exercises/revert/"$user".txt)
    bad=$(awk -F, -v u="$user" '$1 == u { print $2 }' answers/revert.csv)
    [ -n "$bad" ] || fail "No revert exercise was seeded for $user"
    grep -q "This reverts commit $bad" <<<"$msgs" || fail "No commit says 'This reverts commit $bad'. Use: git revert $bad"
    expected="Hello, I am $user (edited)"
    [ "$(cat "$f")" = "$expected" ] || fail "$f must contain exactly: $expected  (got: $(head -c 200 "$f"))"
    ok "Task 3 (revert) passed" ;;

  exercises/cherry/"$user".js)
    IFS=, read -r _ a b c < <(grep "^$user," answers/cherry.csv) || fail "No cherry-pick exercise was seeded for $user"
    grep -q "cherry picked from commit $a" <<<"$msgs" || fail "Commit A ($a) was not cherry-picked with -x"
    grep -q "cherry picked from commit $c" <<<"$msgs" || fail "Commit C ($c) was not cherry-picked with -x"
    ! grep -q "cherry picked from commit $b" <<<"$msgs" || fail "Commit B ($b) must NOT be picked"
    ! grep -q DEBUG "$f" || fail "$f still has debug code from commit B"
    grep -q 'function shout' "$f" && grep -q '"Hello, "' "$f" || fail "$f is missing the changes from A or C"
    ok "Task 4 (cherry-pick) passed" ;;

  *) fail "$f is not one of your files. Your files are named after your GitHub username: $user" ;;
esac
