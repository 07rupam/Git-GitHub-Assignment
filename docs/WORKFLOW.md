# Git and GitHub Assignment workflow

Issues are an open pool of numbered **slots** (`s001` to `s190`). Any student claims one free slot, which is 2 issues with one PR each. Part 1 holds Tasks 1 to 3, Part 2 holds Tasks 4 and 5, and Part 2 starts after Part 1 is merged:

| Part | # | Task | Git skill practised |
|---|---|---|---|
| 1 | 1 | Add your name | Basic fork → branch → PR |
| 1 | 2 | Fix your bug (JS / C++ / HTML) | Edit, test, PR |
| 1 | 3 | Revert a bad commit | `git revert` |
| 2 | 4 | Cherry-pick commits | `git cherry-pick -x` |
| 2 | 5 | Add yourself to the class page | Find your line in a shared file, change only it |


## 1. Big picture

```mermaid
flowchart TD
    A[Instructor: seed 190 slots<br/>bug files, revert & cherry commits, page lines] --> B[create-issues.sh<br/>Part 1 + Part 2 issue per slot]
    B --> C[Student opens the free Part 1 issues]
    C --> D[Comments /claim → gets slot sNNN]
    D --> E[Fork → clone → branch part-1]
    E --> P1[Tasks 1-3: name, bug, revert]
    P1 --> G1[One PR: Closes Part 1 issue]
    G1 --> H1{CI passes?}
    H1 -->|No| P1
    H1 -->|Yes| J1[Reviewer merges]
    J1 --> F[/claim Part 2 → branch part-2/]
    F --> P2[Tasks 4-5: cherry-pick, class page]
    P2 --> G2[One PR: Closes Part 2 issue]
    G2 --> H2{CI passes?}
    H2 -->|No| P2
    H2 -->|Yes| J2[Reviewer merges → page goes live]
    J2 --> L[progress.sh → CSV for grading]
```

## 2. Claiming a slot (`/claim`)

```mermaid
flowchart TD
    A[Student comments on an issue] --> B{Comment is /claim?<br/>spaces & case ignored}
    B -->|No| Z[Ignored]
    B -->|Yes| C{Issue has a slot marker?}
    C -->|No| R1[❌ Cannot be claimed]
    C -->|Yes| D{Already assigned?}
    D -->|To this student| R2[ℹ️ Already yours]
    D -->|To someone else| R3[❌ Taken, pick another]
    D -->|No| E{Part 1 or Part 2?}
    E -->|Part 2| F{Student holds Part 1<br/>of this slot?}
    F -->|No| R4[❌ Claim a Part 1 first]
    F -->|Yes| R5[✅ Part 2 assigned]
    E -->|Part 1| G{Student already<br/>has a slot?}
    G -->|Yes| R6[❌ One slot per student]
    G -->|No| H[Assign] --> I{Someone else assigned<br/>at the same moment?}
    I -->|Yes| R7[❌ Back off, pick another]
    I -->|No| R8[✅ Slot is yours + link to Part 2]
```

## 3. Task 1: add your name

```mermaid
flowchart LR
    A[Fork & clone] --> B[git switch -c part-1]
    B --> C[Create students/&lt;username&gt;.md<br/>GitHub username + 3-digit roll no]
    C --> D[commit & push]
    D --> E[PR: Closes #N]
    E --> F{CI: filename ==<br/>PR author?}
    F -->|Yes| G[✅ Merge]
    F -->|No| H[❌ Rename file]
```

## 4. Task 2: fix your bug

```mermaid
flowchart LR
    A[Read issue:<br/>which file, expected behaviour] --> B[git switch -c part-1]
    B --> C[Fix src/js · src/cpp · src/html file]
    C --> D[Run the test locally]
    D --> E{Passes?}
    E -->|No| C
    E -->|Yes| F[commit, push, PR]
    F --> G{CI runs ONLY<br/>that file's test}
    G -->|Pass| H[✅ Merge]
    G -->|Fail| C
```

## 5. Task 3: revert a bad commit

The bad commit is followed by a later edit to the **same line**, so `git revert` always conflicts:

| Commit | `exercises/revert/<slot>.txt` |
|---|---|
| 1 good | `Hello, I am <slot>` |
| 2 **bad** (revert this) | `Hello, I am BROKEN!!!` |
| 3 later edit | `Hello, I am BROKEN!!! (edited)` |
| ✅ expected after resolving | `Hello, I am <slot> (edited)` |

The student must undo the bad change **but keep** the later `(edited)` change.

```mermaid
gitGraph
    commit id: "1: add greeting"
    commit id: "2: [revert-task] break greeting" type: REVERSE
    commit id: "3: append (edited)"
    branch part-1
    checkout part-1
    commit id: "Revert commit 2 (conflict resolved)" type: HIGHLIGHT
    checkout main
    merge part-1 id: "PR merged"
```

```mermaid
flowchart LR
    A[git log --oneline<br/>--grep=@slot] --> B[Copy SHA of bad commit 2]
    B --> C[git switch -c part-1]
    C --> D[git revert &lt;sha&gt;]
    D --> E[⚠️ CONFLICT]
    E --> F[Edit file: remove markers,<br/>keep name + '(edited)']
    F --> G[git add &lt;file&gt;<br/>git revert --continue]
    G --> H[push & PR]
    H --> I{CI: 'This reverts commit &lt;sha&gt;'<br/>+ exact expected line<br/>+ no conflict markers?}
    I -->|Yes| J[✅ Merge]
    I -->|No| K[❌ Fix resolution]
```

## 6. Task 4: cherry-pick

```mermaid
gitGraph
    commit id: "main"
    branch cherry/student
    checkout cherry/student
    commit id: "A: add helper" type: HIGHLIGHT
    commit id: "B: WIP debug logs" type: REVERSE
    commit id: "C: fix typo" type: HIGHLIGHT
    checkout main
    branch part-2
    checkout part-2
    cherry-pick id: "A: add helper"
    cherry-pick id: "C: fix typo"
```

```mermaid
flowchart LR
    A[git fetch upstream<br/>cherry/&lt;slot&gt;] --> B[git switch -c part-2<br/>upstream/main]
    B --> C[git log upstream/cherry/&lt;slot&gt;]
    C --> D[git cherry-pick -x A C]
    D --> E[push & PR]
    E --> F{CI: 'cherry picked from' A and C,<br/>nothing from B?}
    F -->|Yes| G[✅ Merge]
    F -->|No| H[❌ Fix picks]
```

> Forks copy only `main` by default, so students must fetch `cherry/<slot>` from **upstream**.


## 7. Instructor tracking

```mermaid
flowchart LR
    A[scripts/progress.sh] --> B[gh: issues, assignees, PRs]
    B --> C[progress.csv]
    C --> D[slot · username · roll_no · name ·<br/>part1 · part2]
```

Status per part: `NOT_CLAIMED` → `CLAIMED` → `PR_OPEN` → `CI_PASS` → `MERGED`
