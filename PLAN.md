# Plan: student Git and GitHub Assignment repo

Repo: https://github.com/xDarkPhoneix/Git-GitHub-Assignment (public)
Flow charts: [docs/WORKFLOW.md](docs/WORKFLOW.md)

## 1. Goal

About 180 students practise real GitHub contribution: claim an issue, fork, branch, fix, open a PR, pass CI, get merged.
Issues are an **open pool of 190 slots** (180 students + 10 spare). Any student claims one free slot, which is 2 issues (5 tasks between them), with no merge conflicts between students and no roster needed.

## 2. Decisions already made

| Topic | Decision |
|---|---|
| Languages | Mixed: JavaScript, C++, HTML |
| Bugs | One isolated bug per slot (own file) |
| Names | Each student creates `students/<github-username>.md` |
| Assignment | Open pool, first come first served: `/claim` on any free Part 1 issue. One slot per student |
| Identity | The slot's Part 1 issue assignee links student ↔ slot. CI looks it up from the PR author. No roster |
| Slots | `s001` to `s190`, each with its own bug file, revert exercise, cherry branch and class page line |
| Issues | 2 per slot, 380 in total. Part 1 = Tasks 1, 2, 3; Part 2 = Tasks 4, 5. One PR per issue, and CI passes only when the PR finishes every task of one part |
| Revert task | **Hard variant**: revert causes a conflict the student must resolve |
| Cherry-pick task | Pick 2 of 3 commits with `git cherry-pick -x` |
| Class page task | One shared `site/index.html`, one line per 3-digit Roll No (`001`–`181`); deployed to GitHub Pages on every push to `main` |
| GitHub setup | Done by script with `gh` (confirm before each push) |

## 3. Status

| Item | State |
|---|---|
| Repo re-created (old one deleted) | ✅ Done |
| Open-pool `/claim` workflow | ✅ Built, logic tested with a mocked GitHub API |
| All five tasks: scripts, CI, docs | ✅ Built, tested locally end to end with 3 slots |
| Revert keeps `This reverts commit <sha>` after conflict | ✅ Verified |
| Cherry-pick A + C without B applies cleanly | ✅ Verified |
| Pilot issues from the per-student design (#1, #3, #4, #5) | ⏳ Close them; they use the old format |
| Seeding 190 slots + creating 380 issues | ⏳ Not run yet |
| VM for the live page | ⏳ Not set up yet |
| Bug templates | 189 different bugs, one per slot (64 JS, 64 C++, 61 HTML), listed as a table at the bottom of `generate-bugs.sh`. s190 is left out because it is already fixed |

## 4. The five tasks

A student claims a free Part 1 issue, which gives them slot `sNNN`. Every part follows the same loop: fork → branch → do all the part's tasks → PR with `Closes #N` → CI passes → reviewer merges → issue closes. Part 2 starts after Part 1 is merged, because Task 5 reads the username and roll number from the Task 1 file.

### Task 1: add your name
- **Student does:** creates `students/<username>.md` with their GitHub username as `Name` and the last 3 digits of their roll number as `Roll No`. No real names or full roll numbers go in the public repo.
- **CI checks:** the filename matches the PR author's username, and both lines are present.

### Task 2: fix a bug
- **Setup:** one bug file per slot, split across `src/js`, `src/cpp`, `src/html`, named `<slot>.*`.
- **Student does:** fixes the bug, runs that file's test locally.
- **CI checks:** runs only the test for the slot's file.
  - JS: Node's built-in test runner (no installs).
  - C++: `g++` + `assert()`.
  - HTML: small Node script with text checks.

### Task 3: revert a bad commit (with conflict)
- **Setup:** per slot, three commits on `main`, all on `exercises/revert/<slot>.txt`:

  | Commit | File content |
  |---|---|
  | 1 good | `Hello, I am <slot>` |
  | 2 **bad** | `Hello, I am BROKEN!!!` |
  | 3 later edit | `Hello, I am BROKEN!!! (edited)` |

- **Student does:** `git revert <sha of commit 2>`, hits a conflict, resolves it, runs `git revert --continue`.
- **Expected result:** `Hello, I am <slot> (edited)`. The bad change is gone and the later edit stays.
- **CI checks:**
  1. A commit in the PR contains `This reverts commit <sha>`.
  2. The file is exactly the expected line.
- The issue states the bad SHA and the expected final line, so grading is unambiguous.

### Task 4: cherry-pick
- **Setup:** per slot, a branch `cherry/<slot>` with three commits on `exercises/cherry/<slot>.js`:
  - **A** add helper: pick
  - **B** WIP debug logs: do not pick
  - **C** fix greeting text: pick
- **Student does:** fetches the branch from `upstream`, then `git cherry-pick -x A C` onto their `part-2` branch.
- **CI checks:** commit messages contain `cherry picked from commit A` and `...C`, not `...B`, and no debug code is in the file.

### Task 5: add yourself to the class page
- **Setup:** `seed-site.sh` builds `site/index.html` with one `<li id="rNNN">NNN</li>` per roll number (last 3 digits), with a blank line between entries. Git reports a conflict when two PRs edit directly adjacent lines; one unchanged line between them lets every PR merge cleanly (tested). Empty lines are hidden on the page.
- **Student does:** finds the line for their 3-digit Roll No and changes it to `<li id="r042">042 username</li>`.
- **CI checks:**
  1. Every line except the student's own is the same as on `main`.
  2. Their Roll No is 001–181, its line is still unfilled on `main`, and it has exactly the Name from their merged `students/<username>.md` (so Part 1 must be merged first).
  3. The name has no `<`, `>`, `&` or `"`, so no HTML can reach the live page.
- **Going live:** `.github/workflows/pages.yml` publishes only `site/` to GitHub Pages on every push to `main` that touches it.

## 5. Files

```
README.md                          what the repo is, rules
CONTRIBUTING.md                    how to claim a slot + exact commands for all 5 tasks
.github/PULL_REQUEST_TEMPLATE.md   Closes #N, username, 3-digit roll no, what changed
.github/workflows/claim.yml        open-pool /claim: one slot per student, Part 2 only for the Part 1 holder
.github/workflows/ci.yml           finds the author's slot, then runs check-pr.sh from main
scripts/check-pr.sh                one check per task, then "is this exactly Part 1 or Part 2?"
scripts/generate-bugs.sh           templates → one bug file + test per slot
scripts/seed-revert.sh             3 commits per slot → answers/revert.csv
scripts/seed-cherry.sh             cherry/<slot> branches → answers/cherry.csv
scripts/seed-site.sh               site/index.html, one line per slot
scripts/create-issues.sh           Part 2 + Part 1 issue per slot → answers/issues.csv
scripts/progress.sh                progress.csv for grading
slots.csv                          s001 to s190, the input to every seed script
students/README.md                 name file format
src/{js,cpp,html}/  tests/{js,cpp,html}/
exercises/revert/   exercises/cherry/
site/index.html                    the live class page
```

## 6. Order of work

1. **Clean up the pilot**: close the old per-student issues (#1, #3, #4, #5).
2. **Merge this branch into `main`**, so CI and `/claim` use the slot design.
3. **Seed 190 slots** in this order, on `main`, then push (issues need the SHAs from the seed scripts):
   1. `generate-bugs.sh`, then commit `src/` and `tests/`
   2. `seed-revert.sh`
   3. `seed-cherry.sh`
   4. `seed-site.sh`
   5. `git push origin main 'refs/heads/cherry/*'`
4. **Create the issues**: `create-issues.sh` (380 issues, about 32 minutes because of rate limits). Commit `answers/issues.csv` afterwards.
5. **GitHub settings**
   - Branch protection on `main`: PR required, CI must pass, 1 approval, no force push.
   - Actions: fork PRs need approval only for accounts new to GitHub.
6. **VM**: follow [docs/VM-SETUP.md](docs/VM-SETUP.md). Do this before onboarding.
7. **Onboard students**: share the repo link and `CONTRIBUTING.md`.
8. **Track**: run `progress.sh` whenever a grading snapshot is needed.

## 7. Tracking

`progress.sh` writes one row per slot:

```
slot,username,roll_no,name,part1,part2
s042,asha-v,042,asha-v,MERGED,PR_OPEN
s043,,,"",NOT_CLAIMED,NOT_CLAIMED
```

Status per part: `NOT_CLAIMED` → `CLAIMED` → `PR_OPEN` → `CI_PASS` → `MERGED`.

## 8. Open questions

1. **Who reviews about 360 PRs?** TAs added as collaborators, or CI passing + spot checks?
2. **Revert task:** hard variant only (assumed), or a simple revert task as well?
3. **Deadlines:** one deadline for all tasks, or one per task?

## 9. Known risks

- **Anyone with a GitHub account can claim a slot**, including people outside the class. Only the slots matter for grading, and `progress.sh` shows each holder's username and 3-digit roll number; match them against `roster.csv` (kept local) to spot outsiders. 10 spare slots cover a few of them.
- **Two students with the same bug** (about 5 per bug) can copy each other's fix. The revert and cherry-pick exercises are unique per slot.
- **Students rebasing or squashing** can remove the revert / cherry-pick message lines CI looks for; `CONTRIBUTING.md` says not to squash.
- **HTML checks are text checks**, not a real validator; review is the real check there.
- **History clutter:** 570 seed commits on `main` and 190 `cherry/*` branches. Harmless, but permanent.
- **The live page and `students/` are public.** They hold only GitHub usernames and the last 3 digits of roll numbers, never real names or full roll numbers.
- **The VM must serve only `site/`.** Serving the repo root would expose `.git` and `answers/`.
- **Seeding pushes directly to `main`**, so it must happen before branch protection is switched on.
