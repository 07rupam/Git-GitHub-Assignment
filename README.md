# PR Assignment

Practice real GitHub contribution: claim an issue, fork, branch, fix, open a PR, pass CI, get merged.

You have **5 issues**, created just for you. Find them with this search on the Issues tab:

```
is:issue mentions:<your-github-username>
```

| # | Task | Git skill |
|---|---|---|
| 1 | Add your name | fork → branch → PR |
| 2 | Fix your bug | edit, test, PR |
| 3 | Revert a bad commit | `git revert` + resolve a conflict |
| 4 | Cherry-pick | `git cherry-pick -x` |
| 5 | Add your roll number to the class page | find your line in a shared file, change only it |

**Start with [CONTRIBUTING.md](CONTRIBUTING.md).**

## Rules

- Only work on issues that mention you. `/claim` refuses anyone else's.
- One PR per issue. Each PR changes **exactly one file**: your own. Task 5 is the exception: everyone shares `site/index.html`, and you change only your own line.
- Do not squash or rebase away commit messages. CI reads them for tasks 3 and 4.
- Do not edit tests, answers or scripts. CI fails any PR that does.
