# How to do your tasks

Replace `<you>` with your GitHub username in **lowercase** everywhere below.

You have **2 issues**, and each one is done with **one PR**:

| Issue | Tasks | Branch |
|---|---|---|
| Part 1 | 1 add your name, 2 fix your bug, 3 revert a bad commit | `part-1` |
| Part 2 | 4 cherry-pick, 5 add your roll number to the class page | `part-2` |

Start Part 2 only after your Part 1 PR is merged. Task 5 reads your roll number from the file you add in Task 1.

## Setup (once)

1. Open each of your two issues and comment exactly `/claim`. A bot assigns it to you.
2. Click **Fork** on this repo, then:

```bash
git clone git@github.com:<you>/PR-ASSIGNMENT.git
cd PR-ASSIGNMENT
git remote add upstream https://github.com/xDarkPhoneix/PR-ASSIGNMENT.git
```

## Every part goes the same way

```bash
git switch main && git pull upstream main     # start from the latest main
git switch -c part-1                          # part-2 for Part 2
# do every task of the part below, committing as you go
git push -u origin part-1
```

Then open a PR from your fork to `xDarkPhoneix/PR-ASSIGNMENT` `main`, fill in the template and write `Closes #<issue number>`.
CI checks every task in the part, and passes only when all of them are done. If it fails, open the **Details** link, fix, commit, push again. The PR updates by itself.

Do not squash or rebase your commits: CI reads the revert and cherry-pick messages.

# Part 1

<a id="task-name"></a>
## Task 1: add your name

Create `students/<you>.md`:

```
Name: Asha Verma
Roll No: 23CS001
```

```bash
git add students/<you>.md
git commit -m "Add <you> to students"
```

<a id="task-bug"></a>
## Task 2: fix your bug

Your issue names your file (`src/js/<you>.js`, `src/cpp/<you>.cpp` or `src/html/<you>.html`) and its test.

```bash
# edit ONLY your src file, then run the test from the issue until it passes:
node --test tests/js/<you>.test.js                                  # JS
node --test tests/html/<you>.test.js                                # HTML
g++ -std=c++17 -o test tests/cpp/<you>.test.cpp && ./test           # C++
git commit -am "Fix bug in <file>"
```

<a id="task-revert"></a>
## Task 3: revert a bad commit

New to revert? Read [docs/GIT-REVERT.md](docs/GIT-REVERT.md) first.

Your issue gives the bad commit's SHA. You can also find it with `git log --oneline --grep=@<you>`.

```bash
git revert <bad-sha>              # this WILL stop with a conflict
```

Open `exercises/revert/<you>.txt`. Delete the `<<<<<<<`, `=======`, `>>>>>>>` lines and leave exactly the line the issue asks for.

```bash
git add exercises/revert/<you>.txt
git revert --continue             # keep the default message: CI looks for "This reverts commit ..."
```

Part 1 is done: push `part-1` and open the PR.

# Part 2

Wait until your Part 1 PR is merged, then create `part-2` from the latest `main` (see [Every part goes the same way](#every-part-goes-the-same-way)).

<a id="task-cherry"></a>
## Task 4: cherry-pick

Forks only copy `main`, so fetch your branch from upstream:

```bash
git fetch upstream cherry/<you>
git log --oneline upstream/cherry/<you>     # see commits A, B, C
git cherry-pick -x <sha-A> <sha-C>          # NOT B. The -x is required.
```

<a id="task-site"></a>
## Task 5: add your roll number to the class page

`site/index.html` is the live class page. Every student has one line in it, and you change only yours.

```bash
grep -n 'id="<you>"' site/index.html          # find your line number
```

Add a comma, a space and your roll number after your name. Use the same roll number as in `students/<you>.md`:

```html
<li id="<you>">Asha Verma</li>              <!-- before -->
<li id="<you>">Asha Verma, 23CS001</li>     <!-- after -->
```

```bash
git commit -am "Add roll number for <you>"
```

Part 2 is done: push `part-2` and open the PR. When it is merged, the class page updates within a minute. Add `#<you>` to the page URL to jump to your line.

## If you are the repo owner

You cannot fork your own repo. Skip the fork and use this repo as both `origin` and `upstream`, so every command above works:

```bash
git remote add upstream https://github.com/xDarkPhoneix/PR-ASSIGNMENT.git
```
