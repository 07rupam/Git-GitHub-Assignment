#!/usr/bin/env bash
# Builds site/index.html: one <li id="rNNN">NNN</li> per roll number (NNN = its last 3 digits); in Task 5 the
# student writes their name after the number. A blank line between entries
# (Git conflicts when two PRs edit directly adjacent lines; one unchanged line between them merges cleanly).
# Safe to re-run: keeps lines students already filled, adds missing roll numbers.
# Push afterwards with: git push origin main
# usage: scripts/seed-site.sh
set -euo pipefail
cd "$(dirname "$0")/.."
first=1 last=191  # roll numbers 20260101001 to 20260101181, plus 182-191 for teacher testing
page=site/index.html
mkdir -p site
tmp=$(mktemp)

[ -f "$page" ] && grep '^<li id="r' "$page" > "$tmp" || true
for n in $(seq -w "$first" "$last"); do
  grep -q "^<li id=\"r$n\">" "$tmp" || echo "<li id=\"r$n\">$n</li>" >> "$tmp"
done

{
  cat <<'HTML'
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Git and GitHub Assignment</title>
<style>
  :root {
    --bg: #0e1116; --panel: #161b22; --line: #2a313c; --text: #e6edf3; --muted: #8b949e;
    --green: #3fb950; --amber: #f0b429;
    --mono: ui-monospace, "SF Mono", "JetBrains Mono", Menlo, Consolas, monospace;
  }
  * { box-sizing: border-box; }
  body {
    margin: 0; background: var(--bg); color: var(--text);
    font: 16px/1.5 system-ui, -apple-system, "Segoe UI", sans-serif;
    background-image: radial-gradient(var(--line) 1px, transparent 1px);
    background-size: 24px 24px;
  }
  main { max-width: 68rem; margin: 0 auto; padding: 4rem 1.25rem 3rem; }

  /* hero */
  .eyebrow { font-family: var(--mono); color: var(--green); font-size: .85rem; margin: 0 0 1rem; }
  .eyebrow span { color: var(--muted); }
  h1 { font-size: clamp(2.5rem, 7vw, 4.75rem); line-height: 1; letter-spacing: -.03em; margin: 0 0 1.25rem; }
  h1 em { font-style: normal; color: var(--green); }
  .lead { color: var(--muted); font-size: 1.15rem; max-width: 36rem; margin: 0 0 2.5rem; }

  .stats { display: flex; flex-wrap: wrap; gap: 1rem; align-items: center; margin-bottom: 1rem; }
  .count { font-family: var(--mono); font-size: 2.25rem; font-weight: 700; }
  .count small { font-size: 1rem; color: var(--muted); font-weight: 400; }
  .bar { height: 6px; background: var(--line); border-radius: 3px; overflow: hidden; margin-bottom: 3rem; }
  .bar i { display: block; height: 100%; width: 0; background: var(--green); transition: width .8s ease; }

  /* toolbar */
  .toolbar { display: flex; gap: 1rem; justify-content: space-between; align-items: center; flex-wrap: wrap; margin-bottom: 1.25rem; }
  .toolbar h2 { margin: 0; font-size: 1.1rem; }
  input[type=search] {
    font: inherit; color: var(--text); background: var(--panel); border: 1px solid var(--line);
    border-radius: 8px; padding: .55rem .8rem; width: min(100%, 18rem);
  }
  input[type=search]:focus { outline: 2px solid var(--green); outline-offset: 1px; }

  /* the class list: one card per roll number; the script marks unfilled ones .open */
  #class { list-style: none; margin: 0; padding: 0; display: grid; gap: .6rem; grid-template-columns: repeat(auto-fill, minmax(13rem, 1fr)); }
  #class > li {
    position: relative; background: var(--panel); border: 1px solid var(--line); border-radius: 10px;
    padding: 1.5rem .9rem .75rem; font-weight: 500; min-height: 4.2rem;
    transition: border-color .15s, transform .15s;
  }
  #class .num { position: absolute; top: .45rem; left: .9rem; font: .72rem var(--mono); color: var(--muted); }
  #class > li::after { content: "merged"; position: absolute; top: .45rem; right: .8rem; font: .7rem var(--mono); color: var(--green); }
  #class > li:hover { border-color: var(--green); transform: translateY(-2px); }
  #class > li.open { background: transparent; border-style: dashed; color: var(--muted); font-weight: 400; }
  #class > li.open::after { content: "open"; color: var(--muted); }
  #class > li.open:hover { border-color: var(--line); transform: none; }
  #class > li:target { border-color: var(--amber); box-shadow: 0 0 0 1px var(--amber); }
  #class > li:target::after { content: "you"; color: var(--amber); }
  #class > li[hidden] { display: none; }

  /* how to join */
  .join { margin-top: 4rem; background: var(--panel); border: 1px solid var(--line); border-radius: 12px; padding: 1.5rem; }
  .join h2 { margin: 0 0 .75rem; font-size: 1.1rem; }
  .join ol { margin: 0; padding-left: 1.25rem; color: var(--muted); }
  .join code { font-family: var(--mono); color: var(--text); background: var(--bg); padding: .1rem .35rem; border-radius: 4px; }
  footer { color: var(--muted); font-size: .85rem; text-align: center; padding: 2rem 0 0; }

  @media (prefers-reduced-motion: reduce) { * { transition: none !important; } }
</style>
</head>
<body>
<main>
<p class="eyebrow">$ git log --merges <span>-- site/index.html</span></p>
<h1>Git and <em>GitHub</em><br>Assignment</h1>
<p class="lead">Every name on this page got here through a pull request: fork, branch, commit, push, review, merge. It updates within a minute of each merge.</p>
<div class="stats"><div class="count" id="count">0 <small>/ 0 merged</small></div></div>
<div class="bar" role="progressbar" aria-label="Students added" id="bar"><i></i></div>
<div class="toolbar">
<h2>The class</h2>
<input type="search" id="q" placeholder="Search names or roll numbers" aria-label="Search names or roll numbers">
</div>
<ul id="class">
HTML
  sort "$tmp" | sed '$!G'  # sed G: blank line after every entry but the last
  cat <<'HTML'
</ul>
<section class="join">
<h2>Add yourself</h2>
<ol>
<li>Get your Part 1 PR merged so <code>students/&lt;you&gt;.md</code> is on main.</li>
<li>Find the line for the last 3 digits of your roll number, e.g. 20260101042: <code>grep -n 'id="r042"' site/index.html</code></li>
<li>Write your name after the number, <code>&lt;li id="r042"&gt;042 Asha Verma&lt;/li&gt;</code>, change nothing else, and open a PR.</li>
</ol>
</section>
<footer>Built one pull request at a time.</footer>
</main>
<script>
  const items = [...document.querySelectorAll('#class > li')];
  // each line is "NNN Name"; split it into a small number tag and the name (textContent, so no HTML gets in)
  items.forEach(li => {
    const [, num, name] = li.textContent.trim().match(/^(\d{3})\s*(.*)$/) || [, '', li.textContent.trim()];
    const tag = document.createElement('span'); tag.className = 'num'; tag.textContent = '#' + num;
    li.textContent = name || 'waiting for a PR';
    li.prepend(tag);
    li.classList.toggle('open', !name);
  });
  const filled = items.filter(li => !li.classList.contains('open'));
  document.getElementById('count').innerHTML = filled.length + ' <small>/ ' + items.length + ' merged</small>';
  const bar = document.getElementById('bar');
  bar.setAttribute('aria-valuenow', filled.length);
  bar.setAttribute('aria-valuemax', items.length);
  requestAnimationFrame(() => bar.firstElementChild.style.width = (100 * filled.length / items.length) + '%');
  document.getElementById('q').addEventListener('input', e => {
    const q = e.target.value.trim().toLowerCase();
    items.forEach(li => li.hidden = q && !li.textContent.toLowerCase().includes(q));
  });
</script>
</body>
</html>
HTML
} > "$page"
rm -f "$tmp"
git add "$page"
git diff --cached --quiet -- "$page" && echo "page unchanged" || git commit -qm "[site-task] seed class page"
