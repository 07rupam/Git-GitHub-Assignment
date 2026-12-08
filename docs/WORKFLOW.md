# PR assignment workflow

Each student gets **2 issues**, one PR each. Part 1 holds Tasks 1 to 3, Part 2 holds Tasks 4 and 5, and Part 2 starts after Part 1 is merged:

| Part | # | Task | Git skill practised |
|---|---|---|---|
| 1 | 1 | Add your name | Basic fork → branch → PR |
| 1 | 2 | Fix your bug (JS / C++ / HTML) | Edit, test, PR |
| 1 | 3 | Revert a bad commit | `git revert` |
| 2 | 4 | Cherry-pick commits | `git cherry-pick -x` |
| 2 | 5 | Add your roll number to the class page | Find your line in a shared file, change only it |


## 1. Big picture

```mermaid
flowchart TD
    A[Instructor: roster CSV<br/>roll_no, name, github_username] --> B[Script shuffles roster<br/>& creates 2 issues per student]
    B --> C[Each issue @mentions the student<br/>→ GitHub notification]
    C --> D[Student comments /claim]
    D --> E[Fork → clone → branch]
    E --> F{Which task?}
    F -->|1 Name| T1[Add students/&lt;username&gt;.md]
    F -->|2 Bug| T2[Fix bug in own src file]
    F -->|3 Revert| T3[git revert own bad commit]
    F -->|4 Cherry-pick| T4[cherry-pick A and C, skip B]
    T1 --> G[Push & open PR<br/>'Closes #N']
    T2 --> G
    T3 --> G
    T4 --> G
    G --> H{CI passes?}
    H -->|No| I[Student fixes & pushes again] --> H
    H -->|Yes| J[Reviewer approves & merges]
    J --> K[Issue auto-closes]
    K --> L[progress.sh → CSV for grading]
```


## 2. Claiming an issue (`/claim`)

```mermaid
flowchart TD
    A[Student comments on an issue] --> B{Comment is /claim?<br/>spaces & case ignored}
    B -->|No| Z[Ignored]
    B -->|Yes| C{Issue has hidden marker<br/>&lt;!-- student: username --&gt;?}
    C -->|No| R1[❌ Not assigned to any student]
    C -->|Yes| D{Marker == commenter?}
    D -->|No| R2[❌ Belongs to another student]
    D -->|Yes| E{Already assigned?}
    E -->|Yes| R3[ℹ️ Already claimed]
    E -->|No| F[Assign student]
    F --> R4[✅ Assigned to @student. Good luck!]
```


## 3. Task 1: add your name

```mermaid
flowchart LR
    A[Fork & clone] --> B[git switch -c part-1]
    B --> C[Create students/&lt;username&gt;.md<br/>name + roll no]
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

| Commit | `exercises/revert/<username>.txt` |
|---|---|
| 1 good | `Hello, I am <username>` |
| 2 **bad** (revert this) | `Hello, I am BROKEN!!!` |
| 3 later edit | `Hello, I am BROKEN!!! (edited)` |
| ✅ expected after resolving | `Hello, I am <username> (edited)` |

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
    A[git log --oneline<br/>--grep=@username] --> B[Copy SHA of bad commit 2]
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
    A[git fetch upstream<br/>cherry/&lt;username&gt;] --> B[git switch -c part-2<br/>upstream/main]
    B --> C[git log upstream/cherry/&lt;username&gt;]
    C --> D[git cherry-pick -x A C]
    D --> E[push & PR]
    E --> F{CI: 'cherry picked from' A and C,<br/>nothing from B?}
    F -->|Yes| G[✅ Merge]
    F -->|No| H[❌ Fix picks]
```

> Forks copy only `main` by default, so students must fetch `cherry/<username>` from **upstream**.


## 7. Instructor tracking

```mermaid
flowchart LR
    A[scripts/progress.sh] --> B[gh: issues, assignees, PRs]
    B --> C[progress.csv]
    C --> D[roll_no · name · username ·<br/>name · bug · revert · cherry]
```

Status per part: `NOT_CLAIMED` → `CLAIMED` → `PR_OPEN` → `CI_PASS` → `MERGED`
