## Git Fundamentals and Internals


### Overview

Git is a distributed version control system (DVCS) built on a content-addressable object database. Every clone contains the complete history of the repository. In robotics and automation projects, Git manages firmware, ROS packages, PLC logic exports, calibration files, simulation assets, and CI/CD pipeline definitions. Understanding its internals makes it easier to reason about branching, recovery from mistakes, and repository performance with large binary assets.

**Key Points**

- Git is fundamentally a **content-addressable filesystem** with a version control interface layered on top.
- History is a **directed acyclic graph (DAG)** of immutable commit objects.
- Branches and tags are lightweight **references** (pointers) to commits.
- Nearly all operations are local, so they are fast and work offline (useful on air-gapped factory-floor networks).
- Every object is identified by a cryptographic hash of its content.

---

### The Three Areas

Git manages content across three logical areas:

| Area | Location | Purpose |
| --- | --- | --- |
| **Working tree** | Project directory | Files as you edit them |
| **Index (staging area)** | `.git/index` | Snapshot being prepared for the next commit |
| **Repository (object database)** | `.git/objects` | Permanent history of committed snapshots |

```mermaid
flowchart LR
    WT[Working Tree] -->|git add| IDX[Index / Staging Area]
    IDX -->|git commit| REPO[Local Repository]
    REPO -->|git checkout / switch / restore| WT
    REPO -->|git push| REMOTE[(Remote Repository)]
    REMOTE -->|git fetch| REPO
    REMOTE -->|git pull = fetch + merge/rebase| WT
```

---

### Initial Setup and Core Workflow

**Example**

```bash
# One-time identity configuration
git config --global user.name "Robot Dev"
git config --global user.email "dev@example.com"
git config --global init.defaultBranch main

# Create a repository
git init arm-controller
cd arm-controller

# Create and stage a file
echo "max_joint_velocity: 1.5" > config.yaml
git add config.yaml

# Inspect state
git status
git diff --staged

# Commit
git commit -m "Add initial joint velocity configuration"

# View history
git log --oneline --graph --decorate --all
```

**Output**

```text
* 3f2a1c9 (HEAD -> main) Add initial joint velocity configuration
```

### Common Commands Reference

| Command | Purpose |
| --- | --- |
| `git init` | Create a new repository |
| `git clone <url>` | Copy a remote repository locally |
| `git status` | Show working tree and index state |
| `git add <path>` | Stage changes |
| `git add -p` | Interactively stage hunks |
| `git commit` | Record the staged snapshot |
| `git diff` | Compare working tree to index |
| `git diff --staged` | Compare index to HEAD |
| `git log` | Show commit history |
| `git switch <branch>` | Change branches |
| `git restore <path>` | Discard working tree changes |
| `git branch` | List, create, or delete branches |
| `git merge <branch>` | Integrate another branch |
| `git rebase <branch>` | Replay commits on a new base |
| `git fetch` / `git pull` / `git push` | Synchronize with remotes |
| `git stash` | Temporarily shelve changes |
| `git tag` | Mark specific commits (e.g., firmware releases) |

---

### Git Internals

#### The `.git` Directory

```text
.git/
├── HEAD              # Pointer to the current branch or commit
├── config            # Repository-level configuration
├── description       # Used by GitWeb
├── hooks/            # Client/server-side hook scripts
├── index             # Binary staging area file
├── info/exclude      # Local, non-shared ignore patterns
├── objects/          # Object database (loose objects and packfiles)
│   ├── 3f/2a1c9...   # Loose object (first 2 hex chars = directory)
│   ├── info/
│   └── pack/         # Packfiles (*.pack) and indexes (*.idx)
└── refs/
    ├── heads/        # Local branches
    ├── tags/         # Tags
    └── remotes/      # Remote-tracking branches
```

#### The Four Object Types

Git stores everything as one of four object types:

| Object | Description | Contains |
| --- | --- | --- |
| **Blob** | File contents | Raw bytes only (no filename, no metadata) |
| **Tree** | Directory listing | Entries of mode, type, hash, and name |
| **Commit** | Snapshot with metadata | Tree hash, parent hash(es), author, committer, message |
| **Tag (annotated)** | Named, signed pointer | Target object hash, tagger, message |

```mermaid
graph TD
    C3[Commit C3] --> T3[Tree: root]
    C3 --> C2[Commit C2]
    C2 --> T2[Tree: root]
    C2 --> C1[Commit C1]
    C1 --> T1[Tree: root]
    T3 --> B1[Blob: config.yaml v2]
    T3 --> SUB[Tree: src/]
    SUB --> B2[Blob: main.cpp]
    T2 --> B0[Blob: config.yaml v1]
    T2 --> SUB
    T1 --> B0
```

Note how unchanged content (`src/`, `main.cpp`) is **shared** between snapshots by referencing the same object hash. Git stores snapshots, not diffs, at the logical level.

#### Content Addressing and Hashing

Each object is stored under the hash of a header plus its content. For a blob:

$$\text{id} = H\big(\text{"blob "} \, \| \, \text{len(content)} \, \| \, \text{"\textbackslash 0"} \, \| \, \text{content}\big)$$

where $H$ is SHA-1 by default (40 hex characters) or SHA-256 in repositories initialized with `--object-format=sha256` (64 hex characters). SHA-1 remains the default in most deployments; SHA-256 support exists but interoperability with hosting platforms varies **[Unverified: current platform support status]**.

Consequences of content addressing:

- Identical files produce identical hashes and are stored once (deduplication).
- Any change to content, history, or ancestry changes the hash (tamper evidence).
- A commit hash transitively commits to the entire history and tree beneath it (a Merkle DAG).

**Example**: Reproducing a blob hash manually

```bash
echo -n "hello" | git hash-object --stdin
# b6fc4c620b67d95f953a5c1c1230aaab5db5a1b0

# Equivalent manual computation
printf "blob 5\0hello" | sha1sum
# b6fc4c620b67d95f953a5c1c1230aaab5db5a1b0
```

#### Exploring Objects with Plumbing Commands

Git distinguishes **porcelain** (user-facing) commands from **plumbing** (low-level) commands.

**Example**

```bash
# Identify an object's type and content
git cat-file -t HEAD           # commit
git cat-file -p HEAD           # pretty-print commit

# Inspect the tree of HEAD
git cat-file -p HEAD^{tree}

# List tree contents recursively
git ls-tree -r HEAD

# Create a blob manually
echo "gain: 0.8" | git hash-object -w --stdin

# Inspect the staging area
git ls-files --stage
```

**Output** (representative)

```text
tree 9c1e7d2a4b5f6a8d0e3c1b2a4f5d6e7c8b9a0f1e
author Robot Dev <dev@example.com> 1727600000 +0800
committer Robot Dev <dev@example.com> 1727600000 +0800

Add initial joint velocity configuration
```

#### Building a Commit by Hand

This sequence reveals what `git add` and `git commit` do internally:

```bash
# 1. Write a blob into the object database
BLOB=$(echo "pid_p: 2.0" | git hash-object -w --stdin)

# 2. Add it to the index under a filename
git update-index --add --cacheinfo 100644,$BLOB,pid.yaml

# 3. Write the index as a tree object
TREE=$(git write-tree)

# 4. Create a commit object pointing to the tree
COMMIT=$(echo "Manual commit" | git commit-tree $TREE)

# 5. Move the branch reference to the new commit
git update-ref refs/heads/main $COMMIT
```

#### References, HEAD, and Branches

A **reference** is a file containing a commit hash (or another reference).

```bash
cat .git/refs/heads/main     # 3f2a1c9e...
cat .git/HEAD                # ref: refs/heads/main
```

- **Branch**: a mutable pointer in `refs/heads/`. Creating a branch writes a ~41-byte file, which is why branching is cheap.
- **HEAD**: a symbolic reference to the current branch, or a raw commit hash in **detached HEAD** state.
- **Tag**: a reference in `refs/tags/`. *Lightweight* tags point directly at a commit; *annotated* tags are full objects.
- **Remote-tracking branch**: a local read-only cache of remote state (e.g., `refs/remotes/origin/main`), updated by `git fetch`.

**Ancestry notation**

| Syntax | Meaning |
| --- | --- |
| `HEAD~1` | First parent of HEAD |
| `HEAD^2` | Second parent (for merge commits) |
| `main@{yesterday}` | Value of `main` per the reflog |
| `A..B` | Commits reachable from B but not A |
| `A...B` | Symmetric difference of A and B |

#### The Index

The index (`.git/index`) is a binary file recording, for each tracked path: file mode, blob hash, stage number (0 normally; 1–3 during conflicts), and cached stat data (mtime, size) used to speed up `git status`.

During a merge conflict, the index holds up to three versions of the file:

| Stage | Meaning |
| --- | --- |
| 1 | Common ancestor |
| 2 | "Ours" (current branch) |
| 3 | "Theirs" (incoming branch) |

```bash
git ls-files --unmerged
git show :1:path   # ancestor
git show :2:path   # ours
git show :3:path   # theirs
```

#### Packfiles and Storage Efficiency

New objects are stored as individual zlib-compressed **loose objects**. Periodically (via `git gc`, or on push/fetch), Git consolidates them into **packfiles**, where similar objects are stored as **deltas** against a base object. Deltas are a physical storage optimization and are separate from the logical snapshot model.

```bash
git count-objects -vH
git gc
git verify-pack -v .git/objects/pack/pack-*.idx | head
```

**Key Points**

- Delta compression makes text-heavy repositories compact.
- Already-compressed binaries (compiled firmware, `.bag` files, images, CAD exports) delta poorly. Every revision can add nearly its full size to the repository.
- Large binary assets are best handled with Git LFS, `git-annex`, or an external artifact store.

#### Reflog: The Safety Net

The reflog records local movements of `HEAD` and branch tips. It is local-only and expires (defaults are commonly 90 days for reachable and 30 days for unreachable entries, configurable via `gc.reflogExpire` and `gc.reflogExpireUnreachable`).

```bash
git reflog
git reset --hard HEAD@{2}     # restore a prior state
git branch rescue <hash>      # recover an "orphaned" commit
```

Unreachable objects are only removed by garbage collection after their expiry, so accidentally lost commits are usually recoverable in the interim.

---

### Branching and Merging

#### Branch Operations

```bash
git switch -c feature/lidar-driver      # create and switch
git switch main
git branch -d feature/lidar-driver      # delete (merged only)
git branch -D feature/lidar-driver      # force delete
```

#### Merge Strategies

**Fast-forward merge**: when the target branch has not diverged, Git only moves the pointer.

```mermaid
gitGraph
    commit id: "A"
    commit id: "B"
    branch feature
    checkout feature
    commit id: "C"
    commit id: "D"
    checkout main
    merge feature id: "main fast-forwards to D"
```

**Three-way merge**: when histories diverge, Git finds the **merge base** (best common ancestor) and creates a merge commit with two parents.

$$\text{result} = \text{merge}(\text{base},\, \text{ours},\, \text{theirs})$$

For each hunk: if only one side changed relative to base, take that change. If both changed identically, take it once. If both changed differently, a conflict is raised.

```bash
git merge feature/lidar-driver          # fast-forward if possible
git merge --no-ff feature/lidar-driver  # always create a merge commit
git merge --squash feature/lidar-driver # stage combined changes, no merge commit
```

#### Rebase

Rebase replays commits onto a new base, producing **new commits** with new hashes.

```bash
git rebase main
git rebase -i HEAD~5      # interactive: reorder, squash, edit, drop
git rebase --onto newbase oldbase branch
```

| Aspect | Merge | Rebase |
| --- | --- | --- |
| History shape | Preserves true topology | Linear |
| Commit identity | Preserved | Rewritten (new hashes) |
| Safe on shared branches | Yes | No (unless coordinated) |
| Conflict resolution | Once | Potentially per replayed commit |

**Golden rule**: do not rewrite history that others have already based work on.

#### Resolving Conflicts

```text
\<\<<<<<< HEAD
max_joint_velocity: 1.5
=======
max_joint_velocity: 2.0
\>\>>>>>> feature/faster-arm
```

```bash
# Edit the file, then:
git add config.yaml
git commit              # (or git rebase --continue)

# Abort options
git merge --abort
git rebase --abort
```

Enable `rerere` to reuse recorded conflict resolutions:

```bash
git config --global rerere.enabled true
```

---

### Undoing Changes

| Goal | Command | Notes |
| --- | --- | --- |
| Discard unstaged edits | `git restore <file>` | Destructive for those edits |
| Unstage a file | `git restore --staged <file>` | Keeps working tree edits |
| Amend last commit | `git commit --amend` | Rewrites the last commit |
| Undo commit, keep changes staged | `git reset --soft HEAD~1` | Moves branch only |
| Undo commit, keep changes unstaged | `git reset --mixed HEAD~1` | Default mode |
| Undo commit, discard changes | `git reset --hard HEAD~1` | Destructive |
| Revert a pushed commit safely | `git revert <hash>` | Adds an inverse commit |

```mermaid
flowchart LR
    subgraph reset modes
    S[--soft: moves HEAD/branch only]
    M[--mixed: also resets index]
    H[--hard: also resets working tree]
    end
    S --> M --> H
```

---

### Remotes and Collaboration

```bash
git remote add origin git@example.com:robotics/arm-controller.git
git remote -v
git fetch origin
git push -u origin main
git pull --rebase origin main
git push --force-with-lease     # safer than --force
```

- `git fetch` updates remote-tracking refs without touching your working tree.
- `git pull` is `fetch` followed by `merge` (or `rebase` with `--rebase`).
- `--force-with-lease` refuses to overwrite remote work you have not seen.

#### Common Collaboration Workflows

| Workflow | Description | Fit |
| --- | --- | --- |
| **Centralized** | Everyone commits to `main` | Very small teams |
| **Feature branch** | Short-lived branches merged via pull request | General default |
| **Gitflow** | `develop`, `release/*`, `hotfix/*` branches | Versioned firmware releases |
| **Trunk-based** | Small, frequent merges behind feature flags | CI/CD-heavy teams |
| **Forking** | Contributors work in personal forks | Open-source (e.g., ROS packages) |

---

### Advanced Tools

#### Bisect: Finding the Commit That Broke Something

Binary search over history finds a regression in $O(\log_2 n)$ steps. For 1,024 commits, at most 10 tests are needed.

```bash
git bisect start
git bisect bad                 # current commit is broken
git bisect good v1.4.0         # last known good release
# Automated:
git bisect run ./scripts/run_hil_smoke_test.sh
git bisect reset
```

#### Stash

```bash
git stash push -m "wip: tuning PID"
git stash list
git stash pop
git stash apply stash@{1}
```

#### Cherry-pick and Worktrees

```bash
git cherry-pick <hash>                        # apply a single commit elsewhere
git worktree add ../arm-hotfix hotfix/1.4.x   # second working dir, shared object store
```

Worktrees are useful when concurrently building firmware for multiple hardware revisions.

#### Submodules and Subtrees

```bash
git submodule add https://example.com/vendor/driver.git third_party/driver
git submodule update --init --recursive
```

A submodule is recorded in the parent as a special tree entry (mode `160000`) pointing to an exact commit in another repository. This pins vendor dependencies precisely, but contributors must remember to update and initialize them.

#### Hooks

Scripts in `.git/hooks/` run at lifecycle events. They are **not** versioned or cloned by default. Share them via `core.hooksPath` or a framework such as `pre-commit`.

```bash
#!/bin/sh
# .git/hooks/pre-commit
if ! ./scripts/lint.sh; then
  echo "Lint failed; commit aborted." >&2
  exit 1
fi
```

| Hook | Trigger |
| --- | --- |
| `pre-commit` | Before a commit is created |
| `commit-msg` | Validate the commit message |
| `pre-push` | Before pushing |
| `post-merge` | After a successful merge |
| `pre-receive` / `update` | Server-side enforcement |

---

### Repository Hygiene for Robotics Projects

#### `.gitignore`

```gitignore
# Build artifacts
build/
install/
log/
*.o
*.elf

# Editor and OS files
.vscode/
.DS_Store

# Secrets
.env
*.pem
```

Note that `.gitignore` only affects untracked files. To stop tracking an already-committed file, use `git rm --cached <file>`.

#### Git LFS for Large Assets

```bash
git lfs install
git lfs track "*.bag" "*.stl" "*.bin"
git add .gitattributes
```

LFS replaces large files in the repository with small text **pointer files** and stores the actual content on a separate LFS server.

#### Commit Message Conventions

```text
feat(gripper): add force-limited close command

Limit closing force to 40 N to avoid damaging fragile parts.
Adds a configurable threshold in gripper.yaml.

Refs: ROBO-214
```

A common structure is a concise imperative subject line (about 50 characters), a blank line, then a body explaining *why* the change was made.

#### Security Considerations

- Never commit credentials. Once pushed, treat them as compromised and rotate them, because removing them from history (`git filter-repo`) does not un-leak them.
- Use signed commits and tags (`git commit -S`, `git tag -s`) to establish provenance for release artifacts.
- Enforce branch protection and required reviews on the remote host for safety-relevant code.

---

### Performance and Maintenance

```bash
git gc --aggressive          # repack (can be slow on large repos)
git clone --depth 1 <url>    # shallow clone (CI)
git clone --filter=blob:none <url>   # partial clone
git sparse-checkout set src/perception
git maintenance start        # scheduled background maintenance
```

**Key Points**

- Shallow and partial clones reduce CI time, but some history-dependent operations (`bisect`, `blame` across old history) may need additional fetching.
- Actual performance depends on repository size, file counts, and filesystem behavior, so measure before tuning **[Inference]**.

---

### Common Pitfalls

| Pitfall | Cause | Mitigation |
| --- | --- | --- |
| Lost commits after `reset --hard` | Branch pointer moved | Use `git reflog` to recover |
| Detached HEAD commits vanish | No branch references them | `git switch -c rescue` before leaving |
| Rewritten shared history | Rebase/force push on shared branch | Use `--force-with-lease`; agree on team policy |
| Bloated repository | Committed binaries or build output | LFS, `.gitignore`, `git filter-repo` |
| Line-ending noise | Mixed CRLF/LF across OSes | Configure `.gitattributes` (`* text=auto`) |
| Submodule drift | Pointer not updated or not initialized | `git submodule update --init --recursive` in CI |

---

### Conclusion

Git's power comes from a small set of ideas: immutable, content-addressed objects (blobs, trees, commits, tags); mutable references that name points in a history DAG; and an index that mediates between the working tree and the repository. Once these are understood, operations such as merge, rebase, reset, and bisect follow directly from graph manipulation. That foundation supports safe collaboration and recovery in robotics and automation projects, where firmware, configuration, and large binary assets must be tracked reliably.

**Related Topics**

- Branching strategies (Gitflow, trunk-based development)
- Pull request and code review practices
- Git LFS and large-asset management
- CI/CD integration with Git events
- Monorepo versus multi-repo strategies
- Git hooks and pre-commit frameworks
- Signed commits and supply chain security
- History rewriting with `git filter-repo`
- Semantic versioning and release tagging