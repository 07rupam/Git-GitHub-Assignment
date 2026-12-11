# What to Do When PR CI Checks Fail

If your PR fails CI checks, **do not close the PR or open a new one**. Fix the mistake on the **same branch** (`part-1` or `part-2`), commit, and push—your PR updates and re-runs CI automatically (see [CONTRIBUTING.md](CONTRIBUTING.md)).

## How to Fix a Failed Check

1. **Read the exact failure message**
   - On your PR page on GitHub, click **Details** next to the failed **Check PR** check ([.github/workflows/ci.yml](.github/workflows/ci.yml)).
   - Look for the line starting with `❌` in the logs—it tells you exactly which step or task failed.

2. **Switch to your PR branch locally**
   ```bash
   git switch part-1   # or part-2
   ```

3. **Fix the mistake, commit, and push**
   ```bash
   # edit / fix the file(s)
   git add <fixed-file>
   git commit -m "Fix <what you fixed>"
   git push
   ```
   > **Important:** Do **not** squash or rebase your commits. As stated in [CONTRIBUTING.md](CONTRIBUTING.md) and [scripts/check-pr.sh](scripts/check-pr.sh), CI checks your commit messages for `This reverts commit ...` (Task 3) and `cherry picked from commit ...` (Task 4).

## Common Mistakes and How to Fix Them

- **PR description missing issue link** (`The PR description must contain 'Closes #<your issue number>'`):
  - No git command needed—click **Edit** on your PR description on GitHub and add `Closes #123` (your actual issue number). Saving the edit automatically re-runs CI.

- **No slot claimed yet**:
  - Comment `/claim` on an unassigned `part1` issue first, then push a commit or edit the PR description to re-trigger CI.

- **Only some tasks of Part 1 or Part 2 are in the PR**:
  - Part 1 PR must complete **all 3 tasks** (`students/<you>.md`, bug fix, and revert) in one PR. Part 2 PR must complete **both** Task 4 and Task 5. Finish the missing task(s) on the same branch, commit, and push.

- **Edited a file that isn't yours** (`* is not one of your files`):
  - Restore the extra file from `upstream/main`, commit, and push:
    ```bash
    git fetch upstream main
    git checkout upstream/main -- path/to/extra-file
    git commit -m "Restore unintended file"
    git push
    ```

- **Task 1 (`students/<you>.md`) failed**:
  - Filename must be your **lowercase GitHub username** (not your slot).
  - `Name:` must be your GitHub username (not your real name), and `Roll No:` must be the last **3 digits** (`001`–`181`).

- **Task 2 (bug fix) test failed**:
  - Run the test command for your language locally (`node --test ...` or `g++ -std=c++17 ...`) until it passes, commit, and push.

- **Task 3 (revert) failed**:
  - Ensure `exercises/revert/<slot>.txt` has no `<<<<<<<` / `=======` / `>>>>>>>` conflict markers and contains only `Hello, I am <slot> (edited)`.
  - If you did not use `git revert <bad-sha>` (or changed the default `This reverts commit <bad-sha>` commit message), run `git revert <bad-sha>`, resolve the conflict, and finish with `git revert --continue` keeping the default commit message.

- **Task 4 (cherry-pick) failed**:
  - Make sure you picked commits **A and C** with `-x` (`git cherry-pick -x <sha-A> <sha-C>`), and did **not** pick commit B (or leave `DEBUG` in `exercises/cherry/<slot>.js`).

- **Task 5 (`site/index.html`) failed**:
  - Make sure your Part 1 PR is already **merged** into `main` first.
  - Only modify your single `<li id="rNNN">` line to `<li id="rNNN">NNN <you></li>` (using the exact `Name` from `students/<you>.md`), and leave every other line untouched.
