# How `git revert` works

`git revert <sha>` undoes one commit by adding a **new commit** that applies the opposite of its changes. The commit you revert stays in history, and every commit after it stays too.

Use it to undo a commit that is already pushed. Nobody else's history changes, so everyone can keep pulling as normal.

## The idea in one picture

Commit `B` broke something. Commits after it are fine.

```mermaid
gitGraph
    commit id: "A: add greeting"
    commit id: "B: break greeting" type: REVERSE
    commit id: "C: add footer"
```

After `git revert B`, history gets one more commit, `B'`, that does the opposite of `B`:

```mermaid
gitGraph
    commit id: "A: add greeting"
    commit id: "B: break greeting" type: REVERSE
    commit id: "C: add footer"
    commit id: "B': Revert B" type: HIGHLIGHT
```

What each commit leaves in the files:

| After commit | `greeting.txt` | `footer.txt` |
|---|---|---|
| A: add greeting | `Hello, I am asha` | (none) |
| B: break greeting | `Hello, I am BROKEN!!!` | (none) |
| C: add footer | `Hello, I am BROKEN!!!` | `Bye` |
| **B': Revert B** | `Hello, I am asha` | `Bye` |

B's change is gone. C's change is kept.

## Example 1: a clean revert

```bash
$ git log --oneline
517333b Add footer
85bd98b Break greeting      # the bad commit
5148ba4 Add greeting

$ git revert 85bd98b
[master 4b31a42] Revert "Break greeting"
 1 file changed, 1 insertion(+), 1 deletion(-)

$ git log --oneline
4b31a42 Revert "Break greeting"   # new commit, the opposite of 85bd98b
517333b Add footer                # later work is untouched
85bd98b Break greeting            # still in history
5148ba4 Add greeting

$ git log -1 --format=%B
Revert "Break greeting"

This reverts commit 85bd98b50959a8bbc949a282aec61d72d5f7ea55.
```

Git opens your editor for the commit message. Keep the default. The line `This reverts commit <sha>` records what was undone, and the Task 3 CI checks for it.

## Example 2: a revert with a conflict (Task 3)

A revert conflicts when a later commit changed the **same lines** as the commit you are undoing. Git cannot tell which text you want, so it stops and asks you.

This is the setup in your Task 3 file:

| Commit | `exercises/revert/<you>.txt` |
|---|---|
| 1 good | `Hello, I am asha` |
| 2 **bad** | `Hello, I am BROKEN!!!` |
| 3 later edit | `Hello, I am BROKEN!!! (edited)` |

Undoing commit 2 means "go from `BROKEN!!!` back to `asha`". But the line now says `BROKEN!!! (edited)`, which commit 2 never wrote, so Git stops:

```bash
$ git revert f83c055
Auto-merging exercises/revert/asha.txt
CONFLICT (content): Merge conflict in exercises/revert/asha.txt
error: could not revert f83c055... [revert-task] @asha break greeting

$ git status --short
UU exercises/revert/asha.txt      # UU = conflict, not resolved yet
```

Open the file. Git wrote both versions into it:

```
<<<<<<< HEAD
Hello, I am BROKEN!!! (edited)
=======
Hello, I am asha
>>>>>>> parent of f83c055 ([revert-task] @asha break greeting)
```

How to read it:

| Part | Meaning |
|---|---|
| Between `<<<<<<< HEAD` and `=======` | What the file says now, with commit 3's `(edited)` |
| Between `=======` and `>>>>>>>` | What the line was before the bad commit |

You want both good parts: the name from before the bad commit, and the `(edited)` from commit 3. Delete the three marker lines and leave one line:

```
Hello, I am asha (edited)
```

Then finish the revert:

```bash
$ git add exercises/revert/asha.txt   # mark the conflict as resolved
$ git revert --continue               # keep the default message
[master f9a96b6] Revert "[revert-task] @asha break greeting"

$ git log --oneline
f9a96b6 Revert "[revert-task] @asha break greeting"
1cc46ac Append (edited) for @asha
f83c055 [revert-task] @asha break greeting
80c0277 Add greeting for @asha
```

The whole flow:

```mermaid
flowchart LR
    A[git revert &lt;sha&gt;] --> B{Conflict?}
    B -->|No| D[Done: new revert commit]
    B -->|Yes| C[Edit file:<br/>remove markers,<br/>keep the right line]
    C --> E[git add &lt;file&gt;]
    E --> F[git revert --continue]
    F --> D
    B -->|Lost?| G[git revert --abort<br/>back to the start]
```

If you get lost halfway, `git revert --abort` puts everything back to how it was before you ran `git revert`.

## Revert or reset?

Both undo work, but in different ways:

| | `git revert <sha>` | `git reset --hard <sha>` |
|---|---|---|
| What it does | Adds a commit that undoes one commit | Moves the branch back, dropping every commit after `<sha>` |
| Later commits | Kept | Thrown away |
| History | Grows by one commit | Rewritten |
| Safe after pushing? | Yes | No, others who pulled will have trouble |

`reset` only changes your local branch, so publishing it needs a force push, which breaks the copies everyone else already pulled. On a shared branch, use `revert`.

## Cheat sheet

```bash
git log --oneline                  # find the SHA of the bad commit
git revert <sha>                   # undo it with a new commit
git status                         # during a conflict: which files need fixing
git add <file>                     # after fixing a conflict
git revert --continue              # finish the revert
git revert --abort                 # cancel and go back to the start
```
