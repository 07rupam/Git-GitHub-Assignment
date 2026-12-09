# How to do your tasks

Below, replace:
- `<you>` with your GitHub username in **lowercase**
- `<slot>` with your slot, for example `s042`. You get it when you claim an issue.

## Claim a slot

Every slot is a pair of issues, done with **one PR each**:

| Issue | Tasks | Branch |
|---|---|---|
| Part 1 | 1 add your name, 2 fix a bug, 3 revert a bad commit | `part-1` |
| Part 2 | 4 cherry-pick, 5 add yourself to the class page | `part-2` |

1. Open the [free Part 1 issues](https://github.com/xDarkPhoneix/Git-GitHub-Assignment/issues?q=is%3Aopen+is%3Aissue+label%3Apart1+no%3Aassignee) and pick any one.
2. Comment exactly `/claim`. The bot replies with your slot and the number of your Part 2 issue.
   - If it says the slot is taken, pick another one.
   - You can hold only one slot.
3. When you start Part 2, comment `/claim` on your Part 2 issue too.

Start Part 2 only after your Part 1 PR is merged. Task 5 reads your username and roll number from the file you add in Task 1.

## Setup (once)

Click **Fork** on this repo, then:

```bash
git clone git@github.com:<you>/Git-GitHub-Assignment.git
cd Git-GitHub-Assignment
git remote add upstream https://github.com/xDarkPhoneix/Git-GitHub-Assignment.git
```

## Every part goes the same way

```bash
git switch main && git pull upstream main     # start from the latest main
git switch -c part-1                          # part-2 for Part 2
# do every task of the part below, committing as you go
git push -u origin part-1
```

Then open a PR from your fork to `xDarkPhoneix/Git-GitHub-Assignment` `main`, fill in the template and write `Closes #<issue number>`.
CI checks every task in the part and passes only when all of them are done. If it fails, open the **Details** link, fix, commit, push again. The PR updates by itself.

Do not squash or rebase your commits: CI reads the revert and cherry-pick messages.

# Part 1

<a id="task-name"></a>
## Task 1: add your name

Create `students/<you>.md` (your username, not your slot):

```
Name: <you>
Roll No: 042
```

`Name` is your GitHub username, not your real name. `Roll No` is only the last 3 digits of your roll number (001 to 181). This repo is public, so nothing else about you goes in it.

```bash
git add students/<you>.md
git commit -m "Add <you> to students"
```

<a id="task-bug"></a>
## Task 2: fix a bug

Your issue names your file (`src/js/<slot>.js`, `src/cpp/<slot>.cpp` or `src/html/<slot>.html`) and its test.

```bash
# edit ONLY your src file, then run the test from the issue until it passes:
node --test tests/js/<slot>.test.js                                 # JS
node --test tests/html/<slot>.test.js                               # HTML
g++ -std=c++17 -o test tests/cpp/<slot>.test.cpp && ./test          # C++
git commit -am "Fix bug in <file>"
```

<a id="task-revert"></a>
## Task 3: revert a bad commit

New to revert? Read [docs/GIT-REVERT.md](docs/GIT-REVERT.md) first.

Your issue gives the bad commit's SHA. You can also find it with `git log --oneline --grep=@<slot>`.

```bash
git revert <bad-sha>              # this WILL stop with a conflict
```

Open `exercises/revert/<slot>.txt`. Delete the `<<<<<<<`, `=======`, `>>>>>>>` lines and leave exactly the line the issue asks for.

```bash
git add exercises/revert/<slot>.txt
git revert --continue             # keep the default message: CI looks for "This reverts commit ..."
```

Part 1 is done: push `part-1` and open the PR.

# Part 2

Wait until your Part 1 PR is merged, then create `part-2` from the latest `main` (see [Every part goes the same way](#every-part-goes-the-same-way)).

<a id="task-cherry"></a>
## Task 4: cherry-pick

Forks only copy `main`, so fetch your branch from upstream:

```bash
git fetch upstream cherry/<slot>
git log --oneline upstream/cherry/<slot>    # see commits A, B, C
git cherry-pick -x <sha-A> <sha-C>          # NOT B. The -x is required.
```

<a id="task-site"></a>
## Task 5: add yourself to the class page

`site/index.html` is the [live class page](https://xdarkphoneix.github.io/Git-GitHub-Assignment/). It has one line per 3-digit Roll No, and you change only yours. For Roll No 042 that is line `r042`:

```bash
grep -n 'id="r042"' site/index.html           # find your line number
```

Write your GitHub username after the number, exactly as the `Name` in `students/<you>.md`, with one space between them:

```html
<li id="r042">042</li>                        <!-- before -->
<li id="r042">042 asha-verma</li>             <!-- after -->
```

```bash
git commit -am "Add <you> to the class page"
```

Part 2 is done: push `part-2` and open the PR. When it is merged, the [class page](https://xdarkphoneix.github.io/Git-GitHub-Assignment/) updates within a few minutes. Open [https://xdarkphoneix.github.io/Git-GitHub-Assignment/#r042](https://xdarkphoneix.github.io/Git-GitHub-Assignment/#r042) (with your 3 digits) to jump to your line.

## If you are the repo owner

You cannot fork your own repo. Skip the fork and use this repo as both `origin` and `upstream`, so every command above works:

```bash
git remote add upstream https://github.com/xDarkPhoneix/Git-GitHub-Assignment.git
```
