# Plan: student PR assignment repo

Repo: https://github.com/xDarkPhoneix/PR-ASSIGNMENT (public)
Flow charts: [docs/WORKFLOW.md](docs/WORKFLOW.md)

## 1. Goal

About 180 students practise real GitHub contribution: claim an issue, fork, branch, fix, open a PR, pass CI, get merged.
Each student gets **2 issues of their own** (5 tasks between them), randomly assigned, with no merge conflicts between students.

## 2. Decisions already made

| Topic | Decision |
|---|---|
| Languages | Mixed: JavaScript, C++, HTML |
| Bugs | One isolated bug per student (own file) |
| Names | Each student creates `students/<github-username>.md` |
| Assignment | Random, done by script; student confirms by commenting `/claim` |
| Identity | GitHub username from the roster links student ↔ issues ↔ PRs |
| Revert task | **Hard variant**: revert causes a conflict the student must resolve |
| Cherry-pick task | Pick 2 of 3 commits with `git cherry-pick -x` |
| Issues | 2 per student, 360 in total. Part 1 = Tasks 1, 2, 3; Part 2 = Tasks 4, 5. One PR per issue, and CI passes only when the PR finishes every task of one part |
| Class page task | One shared `site/index.html`, one line per student; served live from a VM that pulls `main` every minute |
| GitHub setup | Done by script with `gh` (confirm before each push) |

## 3. Status

| Item | State |
|---|---|
| Repo re-created (old one deleted) | ✅ Done |
| `/claim` workflow | ✅ Done |
| All four tasks: scripts, CI, docs (sections 4 and 5) | ✅ Built, tested locally end to end |
| Revert keeps `This reverts commit <sha>` after conflict | ✅ Verified |
| Cherry-pick A + C without B applies cleanly | ✅ Verified |
| Pilot: owner seeded for all 4 tasks, **1 issue created (Task 2)** | ⏳ Owner to claim and solve |
| Remaining pilot issues | `TASKS="name revert cherry" scripts/create-issues.sh` |
| Task 5: seed script, CI check, docs | ✅ Built, tested locally (see section 4) |
| VM for the live page | ⏳ Not set up yet |
| Bug templates | 6 of the planned 30 (add `t_*` functions in `generate-bugs.sh`) |

## 4. The five tasks

Every part follows the same loop: `/claim` → fork → branch → do all the part's tasks → PR with `Closes #N` → CI passes → reviewer merges → issue closes. Part 2 starts after Part 1 is merged, because Task 5 reads the roll number from the Task 1 file.

### Task 1: add your name
- **Student does:** creates `students/<username>.md` with name and roll number.
- **CI checks:** the filename matches the PR author's username.

### Task 2: fix your bug
- **Setup:** about 30 bug templates × 6 variants = 180 files, split across `src/js`, `src/cpp`, `src/html`. Each student gets one file.
- **Student does:** fixes the bug, runs that file's test locally.
- **CI checks:** runs only the test for the file the PR changed.
  - JS: Node's built-in test runner (no installs).
  - C++: `g++` + `assert()`.
  - HTML: small Node script with text checks.

### Task 3: revert a bad commit (with conflict)
- **Setup:** per student, three commits on `main`, all on `exercises/revert/<username>.txt`:

  | Commit | File content |
  |---|---|
  | 1 good | `Hello, I am <username>` |
  | 2 **bad** | `Hello, I am BROKEN!!!` |
  | 3 later edit | `Hello, I am BROKEN!!! (edited)` |

- **Student does:** `git revert <sha of commit 2>`, hits a conflict, resolves it, runs `git revert --continue`.
- **Expected result:** `Hello, I am <username> (edited)`. The bad change is gone and the later edit stays.
- **CI checks:**
  1. A commit in the PR contains `This reverts commit <sha>`.
  2. The file is exactly the expected line.
  3. No conflict markers (`<<<<<<<`) remain.
- The issue states the bad SHA and the expected final line, so grading is unambiguous.

### Task 4: cherry-pick
- **Setup:** per student, a branch `cherry/<username>` with three commits on `exercises/cherry/<username>.js`:
  - **A** add helper: pick
  - **B** WIP debug logs: do not pick
  - **C** fix greeting text: pick
- **Student does:** fetches the branch from `upstream`, then `git cherry-pick -x A C` onto a branch from `main`.
- **CI checks:** commit messages contain `cherry picked from commit A` and `...C`, not `...B`, and no debug code is in the file.

### Task 5: add your roll number to the class page
- **Setup:** `seed-site.sh` builds `site/index.html` from the roster: one `<li id="<username>">Name</li>` per student, sorted by username, with a blank line between entries. Git reports a conflict when two PRs edit directly adjacent lines; one unchanged line between them lets every PR merge cleanly (tested).
- **Student does:** finds their line among about 180 and changes it to `<li id="<username>">Name, ROLL_NO</li>`.
- **CI checks:**
  1. Every line except the student's own is the same as on `main`.
  2. Their line is exactly the seeded line plus `, <roll no>`, where the roll number comes from their merged `students/<username>.md` (so Task 1 must be merged first).
  3. The roll number is only letters, digits, `/`, `_` or `-`, so nothing else can reach the live page.
- **Going live:** the VM keeps a clone of the repo and runs `git pull --ff-only` from cron every minute. nginx serves only the `site/` folder.

## 5. Files to build

```
README.md                          what the repo is, rules
CONTRIBUTING.md                    exact commands for all 4 tasks + how to /claim
.github/PULL_REQUEST_TEMPLATE.md   Closes #N, name, roll no, what changed
.github/workflows/claim.yml        ✅ exists
.github/workflows/ci.yml           picks the check based on changed files
scripts/check-pr.sh                one check per task, then "is this exactly Part 1 or Part 2?"
scripts/generate-bugs.sh           30 templates → 180 bug files + tests
scripts/seed-revert.sh             3 commits per student → answers.csv
scripts/seed-cherry.sh             cherry/<username> branches → answers.csv
scripts/seed-site.sh               site/index.html, one line per student
scripts/create-issues.sh           shuffle roster, create 2 issues per student
scripts/progress.sh                progress.csv for grading
students/README.md                 name file format
src/{js,cpp,html}/  tests/{js,cpp,html}/
exercises/revert/   exercises/cherry/
site/index.html                    the live class page
```

## 6. Order of work

1. **Finish the `/claim` test**: Chirag re-comments on #3; Kritika comments `/claim` on #1 to test the rejection.
2. **Build the pilot for the 3 test users**: all four tasks, CI, and the seed scripts, with a 3-row roster.
3. **Run the pilot**: each test user completes all 4 tasks; fix whatever breaks.
4. **Collect the real roster** with a Google Form: roll no, name, GitHub **profile URL** (fewer typos than a typed username). Export to `roster.csv`.
5. **Clean up the pilot**: close the test issues, remove test files.
6. **Scale to 180**: run in this order (issues need the SHAs from the seed scripts):
   1. `generate-bugs.sh`
   2. `seed-revert.sh`
   3. `seed-cherry.sh`
   4. `seed-site.sh`
   5. `create-issues.sh` (360 issues, about 30 minutes because of rate limits)
7. **GitHub settings**
   - Branch protection on `main`: PR required, CI must pass, 1 approval, no force push.
   - Actions: fork PRs need approval only for accounts new to GitHub.
8. **VM**: follow [docs/VM-SETUP.md](docs/VM-SETUP.md). Do this before onboarding.
9. **Onboard students**: share the repo link and `CONTRIBUTING.md`.
10. **Track**: run `progress.sh` whenever a grading snapshot is needed.

## 7. Tracking

`progress.sh` writes one row per student:

```
roll_no,name,username,part1,part2
23CS001,Asha,asha-v,MERGED,PR_OPEN
```

Status per part: `NOT_CLAIMED` → `CLAIMED` → `PR_OPEN` → `CI_PASS` → `MERGED`.

## 8. Open questions

1. **Who reviews about 360 PRs?** TAs added as collaborators, or CI passing + spot checks?
2. **Roster:** when will the CSV be ready? The pilot does not need it.
3. **Revert task:** hard variant only (assumed), or a simple revert task as well?
4. **Deadlines:** one deadline for all tasks, or one per task?

## 9. Known risks

- **Revert check not yet proven.** A scratch test confirmed the conflict happens, but did not confirm that the commit message still contains `This reverts commit <sha>` after resolving. Must be verified in the pilot before the CI check relies on it.
- **Cherry-pick C without B** must apply cleanly; verify in the pilot.
- **Username typos in the roster** break `/claim` and all CI checks for that student.
- **Students rebasing or squashing** can remove the revert / cherry-pick message lines CI looks for; `CONTRIBUTING.md` must say not to squash.
- **HTML checks are text checks**, not a real validator; review is the real check there.
- **History clutter:** 540 seed commits on `main` and 180 `cherry/*` branches. Harmless, but permanent.
- **The live page shows every student's name and roll number publicly.** Check that students are fine with that, or put the VM behind a login.
- **The VM must serve only `site/`.** Serving the repo root would expose `.git` and `answers/`.
- **Seeding pushes directly to `main`**, so it must happen before branch protection is switched on.
