# PR Assignment

Practice real GitHub contribution: claim an issue, fork, branch, fix, open a PR, pass CI, get merged.

You have **2 issues**, created just for you. Each issue holds several tasks and is done with **one PR**. Find them with this search on the Issues tab:

```
is:issue mentions:<your-github-username>
```

| Issue | # | Task | Git skill |
|---|---|---|---|
| Part 1 | 1 | Add your name | fork → branch → PR |
| Part 1 | 2 | Fix your bug | edit, test, PR |
| Part 1 | 3 | Revert a bad commit | `git revert` + resolve a conflict |
| Part 2 | 4 | Cherry-pick | `git cherry-pick -x` |
| Part 2 | 5 | Add your roll number to the class page | find your line in a shared file, change only it |

**Start with [CONTRIBUTING.md](CONTRIBUTING.md).**

## Rules

- Only work on issues that mention you. `/claim` refuses anyone else's.
- One PR per issue, covering **all** of that issue's tasks. Do Part 2 after Part 1 is merged.
- Change only your own files. In the shared `site/index.html`, change only your own line.
- Do not squash or rebase away commit messages. CI reads them for tasks 3 and 4.
- Do not edit tests, answers or scripts. CI fails any PR that does.
