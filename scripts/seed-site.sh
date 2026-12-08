#!/usr/bin/env bash
# Builds site/index.html: one <li> per slot (empty until the student fills it in Task 5), sorted by username, a blank line between entries
# (Git conflicts when two PRs edit directly adjacent lines; one unchanged line between them merges cleanly).
# Safe to re-run: keeps existing entries (and the roll numbers students added), adds missing students.
# Push afterwards with: git push origin main
# usage: scripts/seed-site.sh [slots.csv]
set -euo pipefail
cd "$(dirname "$0")/.."
roster=${1:-slots.csv}
page=site/index.html
mkdir -p site
tmp=$(mktemp)

[ -f "$page" ] && grep '^<li id="' "$page" > "$tmp" || true
tail -n +2 "$roster" | while IFS=, read -r _ name user; do
  user=${user,,}; user=${user%$'\r'}
  grep -q "^<li id=\"$user\">" "$tmp" && continue
  name=$(sed 's/&/\&amp;/g; s/</\&lt;/g; s/>/\&gt;/g' <<<"$name")
  echo "<li id=\"$user\">$name</li>" >> "$tmp"
  echo "added $user"
done

{
  cat <<'HTML'
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Class of PR Assignment</title>
<style>
  body { font-family: system-ui, sans-serif; max-width: 40rem; margin: 2rem auto; padding: 0 1rem; line-height: 1.5; }
  li { padding: 0.15rem 0; }
  li:target { background: #fff3b0; }
  li:empty { display: none; } /* slots nobody has filled in yet */
</style>
</head>
<body>
<h1>Class of PR Assignment</h1>
<p>Every name here was added by a student's pull request (Task 5).</p>
<ul>
HTML
  sort -t'"' -k2,2 "$tmp" | sed '$!G'  # sed G: blank line after every entry but the last
  cat <<'HTML'
</ul>
</body>
</html>
HTML
} > "$page"
rm -f "$tmp"
git add "$page"
git diff --cached --quiet -- "$page" && echo "page unchanged" || git commit -qm "[site-task] seed class page"
