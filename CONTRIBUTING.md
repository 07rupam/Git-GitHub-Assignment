# How to do your tasks

Replace `<you>` with your GitHub username in **lowercase** everywhere below.

## Setup (once)

1. Open one of your issues and comment exactly `/claim`. A bot assigns it to you.
2. Click **Fork** on this repo, then:

```bash
git clone git@github.com:<you>/PR-ASSIGNMENT.git
cd PR-ASSIGNMENT
git remote add upstream https://github.com/xDarkPhoneix/PR-ASSIGNMENT.git
```

## Every task ends the same way

```bash
git push -u origin <branch>
```

Then open a PR from your fork to `xDarkPhoneix/PR-ASSIGNMENT` `main`, fill in the template and write `Closes #<issue number>`.
CI checks it. If it fails, open the **Details** link, fix, commit, push again. The PR updates by itself.

Before each new task, start from the latest `main`:

```bash
git switch main && git pull upstream main
```

<a id="task-name"></a>
## Task 1: add your name

```bash
git switch -c add-name
```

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
git switch -c fix-bug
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
git switch -c revert-task
git revert <bad-sha>              # this WILL stop with a conflict
```

Open `exercises/revert/<you>.txt`. Delete the `<<<<<<<`, `=======`, `>>>>>>>` lines and leave exactly the line the issue asks for.

```bash
git add exercises/revert/<you>.txt
git revert --continue             # keep the default message: CI looks for "This reverts commit ..."
```

<a id="task-cherry"></a>
## Task 4: cherry-pick

Forks only copy `main`, so fetch your branch from upstream:

```bash
git fetch upstream cherry/<you>
git log --oneline upstream/cherry/<you>     # see commits A, B, C
git switch -c cherry-task upstream/main
git cherry-pick -x <sha-A> <sha-C>          # NOT B. The -x is required.
```

<a id="task-site"></a>
## Task 5: add your roll number to the class page

`site/index.html` is the live class page. Every student has one line in it, and you change only yours. Task 1 must be merged first: the check reads your roll number from `students/<you>.md`.

```bash
git switch -c site-task
grep -n 'id="<you>"' site/index.html          # find your line number
```

Add a comma, a space and your roll number after your name:

```html
<li id="<you>">Asha Verma</li>              <!-- before -->
<li id="<you>">Asha Verma, 23CS001</li>     <!-- after -->
```

```bash
git commit -am "Add roll number for <you>"
```

When your PR is merged, the page updates within a minute. Open it and find yourself by adding `#<you>` to the page URL.

## If you are the repo owner

You cannot fork your own repo. Skip the fork and use this repo as both `origin` and `upstream`, so every command above works:

```bash
git remote add upstream https://github.com/xDarkPhoneix/PR-ASSIGNMENT.git
```
