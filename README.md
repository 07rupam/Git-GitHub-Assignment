# Git and GitHub Assignment

Practice real GitHub contribution: claim an issue, fork, branch, fix, open a PR, pass CI, get merged.

Pick any [free Part 1 issue](https://github.com/xDarkPhoneix/Git-GitHub-Assignment/issues?q=is%3Aopen+is%3Aissue+label%3Apart1+no%3Aassignee) and comment `/claim`. That gives you a **slot** (like `s042`): a Part 1 issue and its matching Part 2 issue. Each issue holds several tasks and is done with **one PR**. Issues with the `claimed` label are already taken.

| Issue | # | Task | Git skill |
|---|---|---|---|
| Part 1 | 1 | Add your name | fork → branch → PR |
| Part 1 | 2 | Fix a bug | edit, test, PR |
| Part 1 | 3 | Revert a bad commit | `git revert` + resolve a conflict |
| Part 2 | 4 | Cherry-pick | `git cherry-pick -x` |
| Part 2 | 5 | Add yourself to the class page | find your line in a shared file, change only it |

**Start with [CONTRIBUTING.md](CONTRIBUTING.md).**

**CI check failed on your PR?** See [check-failed.md](check-failed.md).

**Live class page:** [xdarkphoneix.github.io/Git-GitHub-Assignment](https://xdarkphoneix.github.io/Git-GitHub-Assignment/). Your name shows up here when your Task 5 PR is merged.

## Rules

- One slot per student. `/claim` refuses a second one, and refuses a slot someone else already holds.
- One PR per issue, covering **all** of that issue's tasks. Do Part 2 after Part 1 is merged.
- Change only your own files: `students/<your-username>.md` and the files named after your slot. In the shared `site/index.html`, change only your own line.
- Do not squash or rebase away commit messages. CI reads them for tasks 3 and 4.
- Do not edit tests, answers or scripts. CI fails any PR that does.
