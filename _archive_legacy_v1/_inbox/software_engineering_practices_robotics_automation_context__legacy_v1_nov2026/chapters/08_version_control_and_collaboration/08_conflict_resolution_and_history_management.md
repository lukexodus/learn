## Conflict Resolution and History Management


### Overview

A **merge conflict** occurs when Git cannot automatically reconcile two sets of changes to the same region of a file, or when one side modifies a file the other deletes or renames. **History management** is the deliberate shaping of the commit graph (through rebasing, squashing, amending, reverting, and cleaning) so that history remains readable, bisectable, and trustworthy.

In robotics and automation, both topics carry elevated stakes. Conflicts frequently arise in files where a silent mis-merge is dangerous: YAML parameter files containing velocity and force limits, ROS message definitions, launch files, calibration data, URDF models, and lockfiles. A resolution that "compiles" can still send a wrong number to an actuator. Similarly, history is used as audit evidence, as the input to `git bisect` on hardware regressions, and as the source for changelogs and release traceability.

**Key Points**

- Conflicts are a normal consequence of parallel work. The goal is to make them **small, rare, and well understood**, not to eliminate them.
- Most conflicts are prevented by process: short-lived branches, small changes, clear ownership, and frequent integration.
- A conflict resolution is a **code change that needs verification**. Rebuilding, retesting, and (for safety-relevant files) review are part of resolving it.
- History rewriting is safe on private branches and dangerous on shared ones. Rewriting produces **new commit hashes**.
- The reflog and backup branches make most mistakes recoverable, provided they are used before garbage collection expires unreachable objects.
- Command options and default behaviors vary across Git versions, so verify against current documentation **[Unverified: version-specific option behavior]**.

---

### Foundational Concepts

#### Refresher: Three-Way Merge

A **three-way merge** compares two branch tips against their **merge base** (the best common ancestor). For each region: if only one side changed relative to the base, that change is taken; if both sides made the identical change, it is taken once; if both changed the region differently, a conflict is reported.

$$\text{result}(r) =
\begin{cases}
\text{ours}(r) & \text{if } \text{theirs}(r) = \text{base}(r) \\
\text{theirs}(r) & \text{if } \text{ours}(r) = \text{base}(r) \\
\text{ours}(r) & \text{if } \text{ours}(r) = \text{theirs}(r) \\
\text{conflict} & \text{otherwise}
\end{cases}$$

#### Refresher: The Index and Conflict Stages

The **index** (staging area) normally stores one entry per path at stage 0. During a conflict, it stores up to three entries for the conflicted path:

| Stage | Contents |
| --- | --- |
| 1 | Common ancestor (base) |
| 2 | "Ours" (the branch being merged into, or the upstream during a rebase) |
| 3 | "Theirs" (the branch being merged in, or the commit being replayed during a rebase) |

#### Refresher: Reflog

The **reflog** is a local log of where `HEAD` and branch tips have pointed. It is the primary recovery tool after a mistaken reset, rebase, or amend.

#### Terminology

| Term | Meaning |
| --- | --- |
| **Conflict marker** | Lines (`\<\<<<<<<`, `=======`, `\>\>>>>>>`) Git inserts into a file to show competing content |
| **Merge base** | Common ancestor used for a three-way merge |
| **Textual conflict** | Overlapping edits to the same lines |
| **Semantic conflict** | Merges cleanly but breaks behavior (for example, two branches each add a caller of a renamed function) |
| **Content conflict** | Both sides edited the same content |
| **Modify/delete conflict** | One side edited a file the other deleted |
| **Rename conflict** | Both sides renamed the same file differently, or one renamed while the other edited |
| **Rebase** | Replaying commits onto a new base, creating new commits |
| **Squash** | Combining several commits into one |
| **Fixup** | A commit intended to be folded into an earlier commit |
| **Force push** | Overwriting a remote branch with a non-fast-forward update |
| **Rerere** | "Reuse recorded resolution", a feature that remembers how you resolved a conflict |
| **Detached HEAD** | `HEAD` points to a commit rather than a branch |

---

### Why Conflicts Happen

```mermaid
flowchart TD
    A[Two lines of development diverge] --> B{Same region changed<br/>differently?}
    B -->|Yes| C[Textual conflict]
    B -->|No| D{Same file renamed<br/>or deleted on one side?}
    D -->|Yes| E[Rename or modify/delete conflict]
    D -->|No| F[Clean merge]
    F --> G{Do the changes still<br/>work together?}
    G -->|No| H[Semantic conflict<br/>found only by build and tests]
    G -->|Yes| I[Correct integration]
```

#### Common Sources in Robotics Projects

| Source | Why it conflicts | Prevention |
| --- | --- | --- |
| **Parameter YAML files** | Many engineers tune values in one shared file | Split per robot or per subsystem, use layered configs |
| **Message and interface definitions** | Concurrent field additions to the same message | Small, frequent interface PRs, ownership via `CODEOWNERS` |
| **Launch files** | Central files that wire every node together | Modular launch files per subsystem |
| **`package.xml`, `CMakeLists.txt`** | Adjacent dependency and target lines | Keep entries alphabetized and one per line |
| **Lockfiles and generated files** | Regenerated wholesale by tools | Regenerate, never hand-merge |
| **URDF, SDF, world files** | Large XML files edited by several people | Use `xacro` includes and modular files |
| **Calibration files** | Site-specific data edited concurrently | Store per robot or per site, avoid shared mutable files |
| **Binary assets** (meshes, maps, models) | Cannot be merged textually | Locking, ownership conventions, Git LFS, or DVC |
| **Whitespace and formatting** | Different editors or line endings | Autoformatters, `.editorconfig`, `.gitattributes` |
| **Long-lived branches** | Divergence grows with time | Short-lived branches, frequent integration |

#### Cost of Divergence

Conflict risk grows with branch lifetime, change size, and the number of concurrent authors touching overlapping code. A rough conceptual model, not an empirical law **[Inference]**:

$$R_{\text{conflict}} \propto T_{\text{branch}} \times N_{\text{files}} \times N_{\text{authors}}$$

Reducing any factor lowers risk, and the most effective lever is usually branch lifetime.

---

### Anatomy of a Conflict

#### Conflict Markers

```text
\<\<<<<<< HEAD
max_joint_velocity: 1.5
max_joint_accel: 3.0
||||||| merged common ancestors
max_joint_velocity: 1.2
max_joint_accel: 3.0
=======
max_joint_velocity: 2.0
max_joint_accel: 2.5
\>\>>>>>> feature/faster-arm
```

| Section | Meaning |
| --- | --- |
| Between `\<\<<<<<<` and `=======` | Your side ("ours") |
| Between `=======` and `\>\>>>>>>` | The incoming side ("theirs") |
| Between ` |  |

**Enable the base section.** Seeing the original text makes it clear *what each side actually changed*.

```bash
git config --global merge.conflictStyle zdiff3     # or diff3 on older Git
```

In the example above, the base shows that "ours" changed only velocity (1.2 to 1.5), "theirs" changed both velocity (1.2 to 2.0) and acceleration (3.0 to 2.5). Without the base, the acceleration line looks like a trivial disagreement, and with it the intent of each side is clear.

#### Ours and Theirs Depend on the Operation

The meaning of "ours" and "theirs" **swaps during a rebase**, which is a frequent source of accidental data loss.

| Operation | "Ours" (stage 2) | "Theirs" (stage 3) |
| --- | --- | --- |
| `git merge feature` (on `main`) | `main` (the branch you are on) | `feature` |
| `git rebase main` (on `feature`) | `main` (the new base being built upon) | `feature` (the commit being replayed) |
| `git cherry-pick <commit>` | Current branch | The commit being picked |
| `git stash pop` | Current working tree | The stashed changes |

```bash
# Take one whole side for a file (use carefully, and know which side is which)
git checkout --ours   -- config/limits.yaml
git checkout --theirs -- config/limits.yaml
```

---

### Resolving Conflicts

#### Workflow

```mermaid
flowchart TD
    A[Conflict reported] --> B[git status: list conflicted files]
    B --> C[Understand both changes<br/>read base, ours, theirs, and the commit messages]
    C --> D{Can it be decided<br/>without the other author?}
    D -->|No| E[Ask the other author<br/>or code owner]
    D -->|Yes| F[Edit the file to the intended result]
    E --> F
    F --> G[Remove ALL conflict markers]
    G --> H[Rebuild and run tests<br/>including semantic checks]
    H -->|Fail| F
    H -->|Pass| I[git add resolved files]
    I --> J[Continue: git commit or<br/>git rebase --continue]
    J --> K[Push and let CI re-verify]
```

#### Core Commands

**Example**

```bash
# See what is conflicted
git status
git diff --name-only --diff-filter=U

# Inspect the three versions
git show :1:config/limits.yaml    # base
git show :2:config/limits.yaml    # ours
git show :3:config/limits.yaml    # theirs

# Compare the two sides against the base
git diff --base   config/limits.yaml
git diff --ours   config/limits.yaml
git diff --theirs config/limits.yaml

# See commits that touched the region on each side
git log --merge -p -- config/limits.yaml

# After editing the file to its intended contents
git add config/limits.yaml
git commit                    # for a merge (or git rebase --continue during rebase)
```

`git log --merge` limits the log to commits from both sides that touch conflicted files, which quickly explains *why* each side changed.

#### Aborting Safely

```bash
git merge --abort
git rebase --abort
git cherry-pick --abort
git stash show -p             # inspect before popping if unsure
```

Aborting returns the repository to its pre-operation state (for uncommitted local changes present before the merge, behavior can vary, so commit or stash first).

#### Choosing a Merge Strategy and Options

| Command | Effect |
| --- | --- |
| `git merge -X ours <branch>` | On textual conflicts, prefer "ours" for conflicting hunks, while still merging non-conflicting changes |
| `git merge -X theirs <branch>` | Same, preferring "theirs" |
| `git merge -s ours <branch>` | Records a merge but **discards all** of the other branch's changes |
| `git merge -X ignore-space-change <branch>` | Ignore whitespace differences during merge |
| `git merge -X patience <branch>` | Use the patience diff algorithm, which can align code blocks better |
| `git merge -X find-renames=60% <branch>` | Tune rename detection threshold |

`-X ours` and `-X theirs` **silently discard one side's conflicting changes**. In parameter files and safety code, this can remove a deliberate limit change. Prefer explicit, reviewed resolution.

#### Tooling

```bash
git mergetool                          # launch the configured graphical merge tool
git config --global merge.tool vimdiff # or meld, kdiff3, vscode, and others
git config --global mergetool.keepBackup false
```

| Tool type | Notes |
| --- | --- |
| **Three-pane merge tools** (Meld, KDiff3, VS Code merge editor, IDE tools) | Show base, ours, theirs, and result together |
| **Semantic merge tools** | Some IDEs and commercial tools understand language structure **[Unverified: tool availability and language coverage]** |
| **Structured-data mergers** | Format-aware merging for JSON, YAML, or XML can reduce false conflicts **[Unverified: tool maturity]** |

#### Resolving Special Conflict Types

**Modify/delete**

```bash
# One side deleted a file, the other edited it
git status                       # shows "deleted by us" or "deleted by them"
git rm  path/to/file             # accept the deletion
git add path/to/file             # or keep the modified file
```

Decide whether the edited behavior should move elsewhere before accepting the deletion.

**Rename conflicts**

```bash
git status                       # shows "both renamed" or "renamed by us/them"
git mv path/a.yaml path/b.yaml   # settle on a single name
git add path/b.yaml
```

Git detects renames by similarity, so it works best when a rename is committed **separately** from large edits.

**Generated files and lockfiles**

Never hand-merge these. Resolve the source inputs, then regenerate.

```bash
git checkout --theirs -- poetry.lock     # take either side as a starting point
poetry lock                              # regenerate deterministically
git add poetry.lock
```

Use the command your tool documents, for example `colcon`, `npm install`, `cargo update`, or `pip-compile`.

**Binary files**

```bash
git checkout --ours   -- maps/warehouse.pcd    # or --theirs
git add maps/warehouse.pcd
```

Binary content cannot be merged. Choose one version deliberately, coordinate with the other author, or use locking (for example Git LFS locks) to prevent the situation.

**Submodule pointer conflicts**

```bash
git submodule status
git -C third_party/driver log --oneline --graph <sha-ours> <sha-theirs>
git -C third_party/driver checkout <chosen-sha>
git add third_party/driver
```

Pick the commit that contains the needed changes from both sides, which is often the newer one, but verify.

#### Resolving Semantic Conflicts

A clean textual merge can still be wrong. Two branches may each be correct alone and incorrect together.

**Example**

```text
Branch A: renames publish_cmd(vel) to publish_velocity(vel) and updates all callers.
Branch B: adds a NEW caller of publish_cmd(vel).
Textual merge: clean.
Result: build failure, or worse, a call into a stale overload.
```

Defenses:

| Defense | Purpose |
| --- | --- |
| Build and test the **merge result**, not only each branch | Detects incompatibilities |
| Require branches to be up to date before merge | Forces re-testing against latest target |
| **Merge queues** | Test each PR on top of the queue before merging |
| Compiler and type-checker strictness | Turns silent breaks into errors |
| Deprecation and compatibility shims | Allows staged renames |
| Integration and simulation tests | Detect behavioral mismatches |

#### Verification Checklist After Resolving

- Are all markers removed? (`git grep -nE '^(\<\<<<<<<|=======|\>\>>>>>>)'`)
- Does the project build, and do unit tests pass?
- For parameter files: are units, ranges, and limits still consistent and safe?
- For interfaces: are producers and consumers still compatible?
- For safety-relevant files: has a code owner reviewed the resolution?
- Is the resolution explained in the merge commit message or PR comment?

```bash
# Guard against committing conflict markers
git grep -nE '^(\<\<<<<<<|=======|\>\>>>>>>)( |$)' -- . ':!*.md' && echo "Markers found" && exit 1
```

Add this as a `pre-commit` or CI check. Legitimate `=======` lines in some documentation formats can cause false positives, so tune the exclusions.

#### Reusing Resolutions with rerere

**Rerere** ("reuse recorded resolution") records how you resolved a conflict and replays it if the same conflict appears again, for example during repeated rebases.

```bash
git config --global rerere.enabled true

git rerere status
git rerere diff
git rerere forget path/to/file     # discard a recorded resolution that was wrong
```

Rerere is useful for long-running branches and repeated test merges. Because it silently applies an old resolution, **verify** the results, and forget resolutions that turn out to be wrong.

---

### Merge Versus Rebase for Integration

| Aspect | Merge | Rebase |
| --- | --- | --- |
| **Effect on history** | Preserves true topology with a merge commit | Creates a linear history of new commits |
| **Commit identity** | Original commits unchanged | Replayed commits get new hashes |
| **Conflict handling** | Resolved once, in one merge commit | May need resolution at each replayed commit |
| **Safe on shared branches** | Yes | No, unless everyone coordinates |
| **`git bisect` behavior** | Works, with merge commits in the path | Works well, as long as intermediate commits build |
| **Traceability of "what integrated when"** | Explicit merge commit | Implicit |

```mermaid
gitGraph
    commit id: "A"
    commit id: "B"
    branch feature
    checkout feature
    commit id: "F1"
    commit id: "F2"
    checkout main
    commit id: "C"
    merge feature id: "M (merge commit)"
```

After a rebase of `feature` onto `main`, the graph becomes linear with `F1'` and `F2'` replacing `F1` and `F2`.

**Guideline**: rebase private topic branches to keep them current, and merge (or squash-merge) when integrating into shared branches, following your team's agreed policy.

#### Keeping a Branch Current

```bash
# Private branch: rebase onto the latest target
git fetch origin
git rebase origin/main
git push --force-with-lease

# Shared branch: merge instead
git fetch origin
git merge origin/main
```

`--force-with-lease` refuses to overwrite remote commits you have not seen, which makes it much safer than `--force`. It can still be defeated if a background process (such as an IDE auto-fetch) updates your remote-tracking reference without you reviewing the changes, so use `--force-with-lease=<ref>:<expected-sha>` when precision matters.

---

### Rebase in Depth

#### Interactive Rebase

```bash
git rebase -i origin/main       # rewrite commits since diverging from main
git rebase -i HEAD~5            # rewrite the last five commits
```

**Example**: the todo list

```text
pick   a1b2c3d feat(gripper): add adaptive force
fixup  d4e5f6a fix typo in limit name
reword 9c8d7e6 add tests
squash 1f2e3d4 add docs
drop   5a6b7c8 wip: debug prints
```

| Command | Effect |
| --- | --- |
| `pick` | Keep the commit as is |
| `reword` | Keep the change, edit the message |
| `edit` | Pause to amend the commit or split it |
| `squash` | Meld into the previous commit, combining messages |
| `fixup` | Meld into the previous commit, discarding this message |
| `drop` | Remove the commit |
| `exec` | Run a shell command (for example, tests) after the commit |
| `break` | Pause the rebase at that point |

**Example**: verifying every commit still builds during a rebase

```bash
git rebase -i origin/main --exec "./scripts/build.sh && ./scripts/unit_tests.sh"
```

This keeps each commit bisectable, which matters when a regression must be found with `git bisect` against hardware tests.

#### Autosquash Workflow

```bash
git commit --fixup=<target-sha>          # mark a commit as a fixup for an earlier one
git rebase -i --autosquash origin/main   # automatically arrange and fold fixups
git config --global rebase.autoSquash true
```

This lets reviewers see incremental changes during review, and then a clean history is produced before merge.

#### Splitting a Commit

```bash
git rebase -i <sha>^            # mark the commit as "edit"
git reset HEAD^                 # unstage the commit's changes, keep them in the working tree
git add -p                      # stage the first logical part
git commit -m "refactor(planner): extract cost function"
git add -p
git commit -m "feat(planner): add clearance term"
git rebase --continue
```

#### Rebasing onto a Different Base

```bash
git rebase --onto <newbase> <oldbase> <branch>
```

**Example**: move `feature-b`, which was branched from `feature-a`, onto `main` after `feature-a` merged.

```bash
git rebase --onto main feature-a feature-b
```

#### Preserving Merges

```bash
git rebase --rebase-merges origin/main
```

Use this when a branch contains intentional merge commits that should be recreated. Its behavior is subtle, so test on a copy of the branch first **[Unverified: edge-case behavior across versions]**.

#### The Golden Rule

Do not rewrite commits that others have already based work on. Rewriting shared history forces every collaborator to reconcile divergent copies of the same logical changes, which produces duplicate commits and painful conflicts.

---

### Managing History

#### Amending

```bash
git commit --amend                # edit the last commit's message and/or contents
git commit --amend --no-edit      # add staged changes, keep the message
git commit --amend --author="Name <email>"
git commit --amend --reset-author
```

Amending replaces the last commit with a new one. Only amend commits that have not been shared.

#### Reset Modes

| Command | Branch pointer | Index | Working tree | Use |
| --- | --- | --- | --- | --- |
| `git reset --soft <commit>` | Moves | Unchanged | Unchanged | Redo the commit, keeping everything staged |
| `git reset --mixed <commit>` (default) | Moves | Reset | Unchanged | Unstage, keep edits |
| `git reset --hard <commit>` | Moves | Reset | Reset | **Discard** changes (destructive) |

#### Revert Versus Reset

| Situation | Use | Reason |
| --- | --- | --- |
| Undo a commit that is **already pushed to a shared branch** | `git revert` | Adds an inverse commit, and does not rewrite history |
| Undo local, unpushed commits | `git reset` | Cleans private history |
| Undo a merge commit | `git revert -m 1 <merge>` | Selects the mainline parent |

```bash
git revert <commit>
git revert -m 1 <merge-commit>          # -m 1 keeps parent 1 (usually the target branch)
git revert --no-commit <a>..<b>         # revert a range as one commit
```

**Reverting a merge caveat**: reverting a merge tells Git that the merge's *changes* are undone, but Git still considers the *commits* merged. Re-merging the same branch later brings in nothing until you **revert the revert**.

```bash
git revert <revert-commit-sha>          # restores the branch's changes, then merge again if needed
```

#### Cherry-Pick

```bash
git cherry-pick <sha>
git cherry-pick -x <sha>                # append "(cherry picked from commit ...)" for traceability
git cherry-pick <a>^..<b>               # a range, inclusive
git cherry-pick -m 1 <merge-sha>        # cherry-pick a merge commit
```

Cherry-picks create duplicate commits with different hashes. This is normal for backporting fixes to release branches, and the `-x` trailer preserves the link.

#### Stash

```bash
git stash push -m "wip: tuning PID"
git stash push -p                       # stash selected hunks
git stash list
git stash show -p stash@{0}
git stash apply stash@{0}               # keep the stash
git stash pop                           # apply and drop
git stash branch rescue-work stash@{0}  # create a branch from a stash
```

When `stash pop` conflicts, the stash is **kept**, so nothing is lost until you drop it.

#### Finding Where a Change Came From

```bash
git blame -w -C -C -M path/to/file      # ignore whitespace, detect moved or copied lines
git log -S "max_torque" --oneline       # commits that added or removed a string
git log -G "max_(torque|force)" -p      # commits whose diff matches a regex
git log -L :compute_limit:src/limits.cpp   # history of a function
git log --follow -- path/to/renamed_file
```

**Ignore mass-formatting commits in blame:**

```bash
# .git-blame-ignore-revs contains SHAs of formatting-only commits
git config blame.ignoreRevsFile .git-blame-ignore-revs
```

Hosting platforms may honor this file in their web blame views too, depending on the platform.

#### Bisect

Binary search finds the commit that introduced a regression in $O(\log_2 n)$ steps. For 1,024 commits, at most 10 tests are needed.

```bash
git bisect start
git bisect bad                          # current commit is broken
git bisect good v1.4.0                  # last known good release
git bisect run ./scripts/run_sim_regression.sh
git bisect reset
```

Bisect quality depends on **every commit building and being testable**. Skipping untestable commits is possible with `git bisect skip`, and exit code `125` from a script tells `bisect run` to skip.

---

### Recovery

#### The Reflog

```bash
git reflog                              # history of HEAD movements
git reflog show feature/lidar           # history of a specific branch
git reset --hard HEAD@{2}               # return to an earlier state
git branch rescue <sha>                 # make an orphaned commit reachable again
git switch -c rescue-2 HEAD@{yesterday}
```

Reflog entries expire (commonly 90 days for reachable entries and 30 days for unreachable ones, configurable via `gc.reflogExpire` and `gc.reflogExpireUnreachable`). The reflog is **local only**, and it does not exist in fresh clones.

```mermaid
flowchart TD
    A[Something went wrong] --> B{Committed?}
    B -->|No, uncommitted work lost| C[Check editor backups,<br/>git stash list,<br/>git fsck --lost-found]
    B -->|Yes| D[git reflog]
    D --> E[Find the last good SHA]
    E --> F[git branch rescue SHA<br/>or git reset --hard SHA]
    F --> G{Pushed a bad rewrite?}
    G -->|Yes| H[Coordinate: restore remote branch<br/>from a known-good ref,<br/>notify collaborators]
    G -->|No| I[Done]
```

#### Recovering After a Bad Rebase

```bash
# Before risky history edits, create a backup pointer
git branch backup/feature-before-rebase

# If the rebase went wrong
git rebase --abort                                   # if still in progress
git reset --hard ORIG_HEAD                           # right after a completed rebase, merge, or reset
git reset --hard backup/feature-before-rebase        # from the backup branch
```

`ORIG_HEAD` is overwritten by later operations, so use it immediately or fall back to the reflog.

#### Recovering Unreachable Objects

```bash
git fsck --lost-found                   # find dangling commits and blobs
git show <dangling-sha>
git branch recovered <dangling-sha>
```

Unreachable objects are removed by garbage collection after their expiry, so recover promptly.

#### Recovering a Force-Overwritten Remote Branch

- Ask collaborators whether anyone still has the old tip locally (`git reflog` or `git branch -r` output).
- Check the hosting platform for branch restore features, activity logs, or PR history, since availability varies **[Unverified: platform-specific restore features]**.
- Restore from a backup or mirror if the organization keeps one.

```bash
git push origin <recovered-sha>:refs/heads/feature/lidar --force-with-lease
```

Prevent the situation by protecting shared branches against force pushes.

---

### Cleaning Up History

#### Shaping Before Merge

| Goal | Technique |
| --- | --- |
| Combine work-in-progress commits | `git rebase -i` with `fixup` or `squash`, or squash-merge on the platform |
| Make commits atomic | Split with `edit` and `git add -p` |
| Improve messages | `reword` |
| Keep only meaningful history | Drop debug commits |
| Ensure every commit builds | `--exec` with build and test scripts |

#### Removing Sensitive or Oversized Content

```bash
# Install git-filter-repo separately, then:
git filter-repo --path data/old_recording.bag --invert-paths
git filter-repo --replace-text expressions.txt
```

**Example**: `expressions.txt`

```text
literal:AKIAEXAMPLEKEY123==>REMOVED_SECRET
regex:password\s*=\s*\S+==>password=REMOVED
```

`git filter-repo` is the recommended tool over the older `git filter-branch`. It rewrites all affected hashes, so the whole team must re-clone or carefully reset.

**Key Points**

- **Rotate any exposed credential immediately.** Removing it from history does not un-leak it, because clones, forks, caches, and CI logs may still hold it.
- Rewriting invalidates signed tags and commits, and references to old hashes in tickets and documents.
- Ask the hosting platform to purge cached views and unreferenced objects where possible **[Unverified: platform purge procedures]**.

#### Garbage Collection and Repository Health

```bash
git count-objects -vH
git gc                                  # repack and prune (respects expiry)
git gc --prune=now                      # aggressive pruning (removes unreachable objects immediately)
git fsck --full                         # verify object integrity
git maintenance start                   # scheduled background maintenance
```

Avoid `--prune=now` unless you are certain nothing needs recovery.

---

### Team Policies for History

#### Protected Branch Settings

| Setting | Purpose |
| --- | --- |
| Block force pushes and deletions on `main` and release branches | Prevents history loss |
| Require pull requests and status checks | Ensures verification before integration |
| Require linear history (optional) | Enforces squash or rebase merges |
| Require signed commits (optional) | Establishes provenance |
| Dismiss stale approvals on new commits | Forces re-review after conflict-resolving pushes |
| Protect tags | Prevents moving release tags |

#### Recommended Policy Statements

| Topic | Example policy |
| --- | --- |
| Private branches | Rebase and force-push with `--force-with-lease` are allowed |
| Shared branches | No history rewriting unless announced and coordinated |
| Mainline | Never rewritten. Undo with `git revert` |
| Merge method | One default (for example, squash-merge), and documented reasons |
| Conflict resolution ownership | The **author of the branch being integrated** resolves conflicts, consulting the other author where semantics are unclear |
| Safety-relevant files | Conflict resolutions require review by designated owners |
| Release tags | Annotated, signed, protected, never moved |

#### Conflict-Prevention Practices

| Practice | Effect |
| --- | --- |
| Integrate from the mainline **at least daily** | Keeps divergence small |
| Keep PRs small and focused | Fewer overlapping edits |
| Separate refactoring, formatting, and renames from behavior changes | Better rename detection and easier resolution |
| Use autoformatters and shared linters | Removes whitespace and style conflicts |
| Modularize files (per-subsystem config, launch, and URDF includes) | Reduces contention on central files |
| One item per line, sorted lists | Reduces adjacent-line conflicts |
| Assign clear ownership with `CODEOWNERS` | Routes changes and questions |
| Announce large moves and renames | Lets others integrate first |
| Use feature flags | Allows merging incomplete work rather than long-lived branches |
| Lock unmergeable binaries | Prevents binary conflicts |
| Merge queue | Detects semantic conflicts before landing |

---

### Robotics and Automation Considerations

#### Parameter and Configuration Files

**Example**: a dangerous "clean" merge

```yaml
# main
arm:
  max_velocity: 1.5      # m/s, reduced after collision incident
  max_force: 40.0        # N

# feature branch (based on an older version)
arm:
  max_velocity: 1.2      # m/s
  max_force: 60.0        # N, raised for heavy payload
```

If the branches touch different lines, Git can merge cleanly into a combination nobody validated: velocity from one branch and force from the other. Treat parameter files as **coupled sets of values**, not independent lines.

Defenses:

- Validate configuration against a **schema with ranges and cross-field rules** in CI.
- Require `CODEOWNERS` review for limit files.
- Keep safety limits in a dedicated, separately owned file.
- Add tests that load the merged config and assert invariants.

**Example**: invariant test

```python
import yaml

def test_limits_are_consistent():
    cfg = yaml.safe_load(open("config/limits.yaml"))["arm"]
    assert 0 < cfg["max_velocity"] <= 2.0           # hardware ceiling
    assert 0 < cfg["max_force"] <= 50.0             # fragile-part threshold
    assert cfg["max_force"] * cfg["max_velocity"] <= 60.0   # power envelope
```

Numbers here are illustrative, and real limits come from your hazard analysis and hardware specifications.

#### Interface Definitions

Concurrent edits to `.msg`, `.srv`, `.action`, or IDL files can produce field-order changes that merge cleanly yet break wire compatibility. Keep interface changes small, review them by an architecture owner, and run compatibility checks (for example, comparing generated type hashes or using schema-diff tools) in CI **[Unverified: tool availability per middleware]**.

#### Calibration and Site-Specific Data

Avoid a shared mutable file for per-robot values. Store them per robot serial or per site, and version them with explicit provenance (date, method, operator, hardware revision).

#### Traceability

History is evidence. For products under safety or quality regimes:

| Practice | Reason |
| --- | --- |
| Never rewrite mainline or release history | Preserves audit trail |
| Record why a conflict resolution chose a value | Supports later investigation |
| Sign release tags | Provides provenance |
| Retain PR records and CI logs externally | Platforms may change or delete data |
| Reference tickets in commit trailers | Links changes to requirements |

Consult the standards applicable to your product for exact evidence requirements **[Unverified: specific obligations per standard and safety integrity level]**.

**Example**: documenting a resolution in the merge commit

```text
Merge branch 'feature/faster-arm' into main

Conflicts in config/limits.yaml:
- max_velocity: kept 1.5 (main), which was lowered after incident ROBO-288.
- max_force: kept 40.0 (main). The feature branch's 60.0 was based on an
  outdated baseline and has not passed the fragile-part validation.
- max_joint_accel: took 2.5 from feature branch, which was validated in HIL.

Reviewed-by: safety-reviewers
Refs: ROBO-288, ROBO-301
```

---

### Advanced Topics

#### Custom Merge Drivers

Git can delegate merging of specific file types to custom logic.

```bash
# .gitattributes
CHANGELOG.md merge=union
package-lock.json merge=ours-and-regenerate
*.lock -merge
```

```bash
git config merge.ours-and-regenerate.name "keep ours, regenerate later"
git config merge.ours-and-regenerate.driver "true"
```

The built-in `union` driver keeps lines from both sides, which suits append-only files, but it can produce duplicates or wrong ordering. A driver that simply reports success (`true`) keeps "ours", so always follow with a regeneration step. Custom drivers must be configured on each developer machine and CI runner because the driver definition lives in local config, not in the repository **[Inference]**.

#### Merge Base Inspection

```bash
git merge-base main feature             # best common ancestor
git merge-base --all main feature       # multiple bases in criss-cross histories
git range-diff main~3..main feature~3..feature    # compare two versions of a series
git diff main...feature                 # changes on feature since the merge base
```

`git range-diff` is valuable after a rebase, because it shows what changed between the old and new versions of a commit series.

#### Criss-Cross Merges

When two branches merge each other repeatedly, several merge bases can exist. The default `ort` strategy handles this by building a virtual merge base, and older `recursive` behaved similarly. Rare pathological cases can still yield surprising conflicts, so inspect results carefully **[Unverified: strategy defaults per Git version]**.

#### Worktrees for Safer Resolution

```bash
git worktree add ../resolve-tmp feature/faster-arm
cd ../resolve-tmp
git merge origin/main                   # resolve in an isolated directory
```

A separate worktree lets you resolve conflicts without disturbing your main working directory and build tree.

#### Trial Merges

```bash
git merge --no-commit --no-ff origin/main   # try the merge, then inspect
git merge --abort                            # discard the attempt
git merge-tree --write-tree main feature     # compute a merge result without touching the working tree (newer Git)
```

Trial merges reveal conflicts early, before a PR is opened. Availability of `merge-tree --write-tree` depends on the Git version **[Unverified: minimum Git version]**.

---

### Common Pitfalls

| Pitfall | Cause | Mitigation |
| --- | --- | --- |
| **Committed conflict markers** | Resolved by staging without checking | Marker check in pre-commit and CI |
| **Wrong side chosen** | Confusing ours and theirs during rebase | Read the table above, use `diff3` style, inspect with `git show :2:` and `:3:` |
| **Silent loss with `-X ours/theirs`** | Bulk resolution strategy | Use only for generated files, and review the diff afterward |
| **Clean merge, broken behavior** | Semantic conflict | Build and test the merge result, merge queue, up-to-date requirement |
| **Coupled parameters mixed** | Line-level merge of related values | Schema validation and invariant tests |
| **Rebasing shared branches** | Ignoring the golden rule | Branch protection, team policy, `--force-with-lease` |
| **Lost work after `reset --hard`** | Destructive command without a backup | Backup branch, reflog recovery |
| **Force push overwrote teammate's commits** | `--force` instead of `--force-with-lease` | Use lease, protect branches |
| **Duplicated commits after rebase** | Others based work on the old commits | Coordinate, use `git rebase --onto` to move dependents |
| **Reverted merge cannot be re-merged** | Revert marks changes as undone | Revert the revert before re-merging |
| **Bisect fails on broken intermediate commits** | Commits that do not build | `--exec` verification while rebasing, `bisect skip` |
| **Secrets remain accessible after history rewrite** | Copies exist elsewhere | Rotate credentials immediately |
| **Stale `rerere` resolution reused** | Recorded resolution no longer correct | `git rerere forget`, re-verify |
| **Hand-merged lockfiles** | Treating generated files as source | Regenerate with the tool |
| **Whitespace and line-ending noise** | Mixed editors and OSes | `.editorconfig`, `.gitattributes` (`* text=auto`), autoformat |
| **Huge conflict after long-lived branch** | Late integration | Daily integration, feature flags |
| **Resolving without understanding intent** | Time pressure | Read `git log --merge`, ask the other author |

---

### Worked Example: Resolving a Rebase Conflict on a Safety-Relevant File

**Scenario**

Alice's branch `feat/adaptive-grasp-force` is rebased onto `main`. Meanwhile, Bob merged a change lowering the force limit after an incident. Both edited `config/limits.yaml`.

**Step 1: Prepare a backup and rebase**

```bash
git config --global merge.conflictStyle zdiff3
git config --global rerere.enabled true

git switch feat/adaptive-grasp-force
git branch backup/adaptive-force-pre-rebase
git fetch origin
git rebase origin/main
```

**Output** (representative)

```text
Auto-merging config/limits.yaml
CONFLICT (content): Merge conflict in config/limits.yaml
error: could not apply 3f2a1c9... feat(gripper): add adaptive grasp force
hint: Resolve all conflicts manually, mark them as resolved with
hint: "git add/rm <conflicted_files>", then run "git rebase --continue".
```

**Step 2: Understand both sides**

```bash
git status
git log --merge -p -- config/limits.yaml
git show :1:config/limits.yaml     # base
git show :2:config/limits.yaml     # upstream main (Bob's change; "ours" in a rebase)
git show :3:config/limits.yaml     # Alice's commit ("theirs" in a rebase)
```

**Step 3: Inspect the conflict**

```text
arm:
\<\<<<<<< HEAD
  max_force: 40.0        # lowered after incident ROBO-288
||||||| parent of 3f2a1c9
  max_force: 60.0
=======
  max_force: 60.0
  adaptive_force:
    min: 10.0
    max: 60.0
\>\>>>>>> 3f2a1c9 (feat(gripper): add adaptive grasp force)
```

The base shows `max_force: 60.0`. Bob lowered it to 40.0. Alice kept 60.0 and added an adaptive block whose `max` reuses the old ceiling.

**Step 4: Resolve deliberately**

The adaptive maximum must respect the new hard cap. After consulting Bob and the safety reviewers:

```text
arm:
  max_force: 40.0        # lowered after incident ROBO-288
  adaptive_force:
    min: 10.0
    max: 40.0            # must not exceed max_force
```

**Step 5: Verify and continue**

```bash
git grep -nE '^(\<\<<<<<<|=======|\>\>>>>>>)' -- config/ || echo "No markers"
pytest tests/test_limits.py          # invariant tests, including adaptive_force.max <= max_force
./scripts/unit_tests.sh

git add config/limits.yaml
git rebase --continue
```

**Step 6: Review the rewritten series and push**

```bash
git range-diff origin/main backup/adaptive-force-pre-rebase HEAD
git push --force-with-lease origin feat/adaptive-grasp-force
```

`range-diff` confirms the only intended change between the old and new series. Pushing new commits dismisses stale approvals, and the safety reviewers re-approve after seeing the resolution.

**Step 7: Document**

The PR comment records that `adaptive_force.max` was reduced from 60.0 to 40.0 to respect the post-incident limit, with references to ROBO-288 and ROBO-301. An invariant test now guards the relationship permanently.

**Rationale**

The textual conflict was a signal of a *semantic* problem: Alice's feature assumed an outdated limit. Reading the base version, consulting the owner, and adding an invariant test converted a one-time resolution into a lasting safeguard. The backup branch and `range-diff` provided an escape hatch and a verification step. This is one reasonable process and not the only one **[Inference]**.

---

### Conclusion

Conflicts are an expected outcome of parallel development, and the quality of a team's response to them shapes both code correctness and repository trustworthiness. Effective practice starts with prevention through small, frequent integration, modular files, autoformatting, and clear ownership. When conflicts occur, resolve them by understanding the intent of both sides using the base version, treating "ours" and "theirs" carefully (they swap during rebase), verifying the merged result with builds and tests, and never assuming a clean textual merge is semantically correct. History management complements this: rebase and amend on private branches, merge or revert on shared ones, use `--force-with-lease` and protected branches to prevent accidents, and rely on the reflog and backup branches for recovery. In robotics and automation, coupled parameters, interface definitions, and safety limits make silent mis-merges especially dangerous, so schema validation, invariant tests, code-owner review, and preserved, signed history are essential parts of the resolution process rather than optional extras.

**Related Topics**

- Git internals (objects, index, references, reflog)
- Branching strategies and integration cadence
- Pull request workflows and code review
- Merge queues and trunk health management
- Commit conventions and changelog automation
- Git LFS, DVC, and binary asset locking
- Configuration schema validation and invariant testing
- Interface compatibility checking for ROS messages
- `git filter-repo` and sensitive data remediation
- Bisecting regressions with simulation and hardware-in-the-loop tests