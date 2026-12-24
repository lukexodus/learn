## Version Control with Git


### Overview

Version control is the practice of recording changes to files over time so that earlier states can be recovered, compared, and merged. Git is a distributed version control system (DVCS): every clone contains the complete history, and most operations run locally without a network connection. In Cyber-Physical Systems (CPS) and Industry 4.0, Git tracks firmware, PLC and gateway code, infrastructure and device configuration, machine-learning models' code, documentation, and test benches. It also provides the audit trail that regulated and safety-relevant environments require: who changed what, when, and why.

**Key Points**

- Git stores snapshots of the project as a graph of immutable objects, not a list of file diffs. Diffs are computed on demand.
- Because history is local, commits, branching, diffing, and log inspection work on an isolated plant network or an offline laptop, and synchronization happens later.
- Commands, defaults, and output vary by Git version and configuration. Examples assume Git 2.30 or later on Linux, and some features (for example `git switch`, `git restore`, `git sparse-checkout`) are absent from older releases.

### Git in the CPS Workflow

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 330" width="760" height="330" font-family="sans-serif" font-size="13">
<text x="380" y="24" text-anchor="middle" font-size="16" font-weight="bold">Git Across the CPS Delivery Pipeline (svg_diagram)</text>
<rect x="30" y="50" width="150" height="90" fill="#fff4e6" stroke="#e8590c" rx="6" />
<text x="105" y="78" text-anchor="middle" font-weight="bold">Developer</text>
<text x="105" y="100" text-anchor="middle">Local repository</text>
<text x="105" y="120" text-anchor="middle">Firmware, scripts</text>
<rect x="220" y="50" width="150" height="90" fill="#e6fcf5" stroke="#0ca678" rx="6" />
<text x="295" y="78" text-anchor="middle" font-weight="bold">Remote Server</text>
<text x="295" y="100" text-anchor="middle">Shared repository</text>
<text x="295" y="120" text-anchor="middle">Pull / merge requests</text>
<rect x="410" y="50" width="150" height="90" fill="#e8f0fe" stroke="#3b5bdb" rx="6" />
<text x="485" y="78" text-anchor="middle" font-weight="bold">CI Pipeline</text>
<text x="485" y="100" text-anchor="middle">Build, static analysis</text>
<text x="485" y="120" text-anchor="middle">HIL / simulation tests</text>
<rect x="600" y="50" width="130" height="90" fill="#f3f0ff" stroke="#7048e8" rx="6" />
<text x="665" y="78" text-anchor="middle" font-weight="bold">Deployment</text>
<text x="665" y="100" text-anchor="middle">Signed release</text>
<text x="665" y="120" text-anchor="middle">Edge fleet, OTA</text>
<line x1="180" y1="95" x2="220" y2="95" stroke="#333" stroke-width="2" />
<line x1="370" y1="95" x2="410" y2="95" stroke="#333" stroke-width="2" />
<line x1="560" y1="95" x2="600" y2="95" stroke="#333" stroke-width="2" />
<text x="200" y="88" text-anchor="middle" font-size="10">push</text>
<text x="390" y="88" text-anchor="middle" font-size="10">trigger</text>
<text x="580" y="88" text-anchor="middle" font-size="10">tag</text>
<rect x="30" y="190" width="700" height="100" fill="#f8f9fa" stroke="#495057" rx="6" />
<text x="380" y="220" text-anchor="middle" font-weight="bold">Why it matters in CPS</text>
<text x="380" y="245" text-anchor="middle">Traceability | Reproducible builds | Review before deployment | Rollback</text>
<text x="380" y="265" text-anchor="middle">Every deployed artifact should map to an exact commit</text>
</svg>

### Core Concepts

#### The Object Model

Git is a content-addressable store. Every object is identified by a cryptographic hash of its content. Git historically used SHA-1 and supports SHA-256 repositories as an option, with ecosystem support still varying [Unverified for specific hosting platforms].

| Object | Contents |
| --- | --- |
| Blob | File contents (no name, no metadata) |
| Tree | A directory: names, modes, and pointers to blobs and subtrees |
| Commit | Pointer to a tree, parent commit(s), author, committer, timestamp, message |
| Tag (annotated) | Named pointer to an object, with tagger, date, message, optional signature |

A **commit** is a snapshot plus a link to its parent(s). History is a directed acyclic graph (DAG) of commits. A **branch** is only a movable pointer (a 41-byte file) to a commit, and `HEAD` is a pointer to the current branch (or directly to a commit in "detached HEAD" state).

```mermaid
flowchart RL
    C3["C3 (main, HEAD)"] --> C2[C2]
    C2 --> C1[C1]
    F2["F2 (feature/pid)"] --> F1[F1]
    F1 --> C2
```

Because identical content produces the same hash, Git deduplicates storage automatically. Renaming a file does not change its blob, and Git detects renames heuristically from similarity rather than recording them.

```bash
git cat-file -t HEAD            # commit
git cat-file -p HEAD            # commit contents: tree, parent, author, message
git cat-file -p HEAD^{tree}     # the root tree
git rev-parse HEAD              # full commit hash
```

#### The Three Areas

Files move among three areas, and understanding them explains most Git behavior.

| Area | Also called | Meaning |
| --- | --- | --- |
| Working tree | Working directory | Files as they exist on disk |
| Index | Staging area, cache | Proposed contents of the next commit |
| Repository | `.git` directory, history | Committed snapshots |

```mermaid
flowchart LR
    W[Working tree] -->|git add| I[Index / staging]
    I -->|git commit| R[Local repository]
    R -->|git push| O[Remote repository]
    O -->|git fetch| R
    R -->|git checkout / switch / restore| W
    O -->|git pull = fetch + merge or rebase| W
```

The index lets you build a commit deliberately, staging only some files or even some hunks of a file, so each commit remains a logical unit.

### Getting Started

#### Configuration

```bash
git config --global user.name  "Ada Engineer"
git config --global user.email "ada@plant.example"
git config --global init.defaultBranch main
git config --global core.editor "vim"
git config --global pull.rebase false        # explicit merge behavior on pull
git config --global core.autocrlf input      # normalize line endings (Linux/macOS)
git config --list --show-origin              # where each setting comes from
```

Configuration is layered: system (`/etc/gitconfig`), global (`~/.gitconfig`), and repository (`.git/config`), with the most local layer winning.

#### Creating and Cloning Repositories

```bash
git init gateway-firmware
cd gateway-firmware

git clone https://git.plant.example/edge/gateway.git
git clone --depth 1 https://git.plant.example/edge/gateway.git   # shallow: latest snapshot only
```

The repository URL above is a placeholder.

#### The Basic Cycle

```bash
echo "# Gateway firmware" > README.md
git status                       # what changed?
git add README.md                # stage
git commit -m "Add README"       # record
git log --oneline --graph --decorate
```

**Output** (approximate)

```text
* 3f2a9c1 (HEAD -> main) Add README
```

Abbreviated hashes vary from repository to repository.

Useful inspection commands:

```bash
git diff                         # working tree vs index
git diff --staged                # index vs last commit
git diff main..feature/pid       # between two branches
git show HEAD                    # last commit and its patch
git log -p -- src/pid.c          # history of a single file, with patches
git blame -L 10,30 src/pid.c     # who last changed each line
git shortlog -sn                 # commits per author
```

### Staging with Precision

```bash
git add -p                       # interactively stage individual hunks
git restore --staged src/pid.c   # unstage (keep working tree changes)
git restore src/pid.c            # discard working tree changes (irreversible for uncommitted work)
git rm --cached secrets.env      # stop tracking a file, keep it on disk
git mv old_name.c new_name.c     # rename with tracking
```

`git restore` on modified files permanently discards uncommitted edits, because those changes were never recorded in any commit.

### Ignoring Files

A `.gitignore` file lists patterns Git should not track.

```gitignore
# Build outputs
build/
*.o
*.elf
*.bin

# Python
__pycache__/
*.pyc
.venv/

# Local secrets and environment
.env
*.pem
credentials.json

# Editor and OS
.vscode/
.DS_Store
```

`.gitignore` affects only untracked files. A file already committed remains tracked until removed with `git rm --cached`. Committed secrets stay in history even after deletion, so see the security section for remediation.

### Branching and Merging

#### Branch Operations

```bash
git branch                       # list local branches
git switch -c feature/pid        # create and switch (older: git checkout -b)
git switch main
git branch -d feature/pid        # delete if fully merged
git branch -D feature/pid        # force delete
git branch -vv                   # include upstream tracking info
```

Branches are cheap because they are only pointers, so short-lived topic branches per task are practical.

#### Merge

A merge combines the histories of two branches.

```bash
git switch main
git merge feature/pid
```

| Merge type | When | Result |
| --- | --- | --- |
| Fast-forward | `main` has no new commits since the branch point | Pointer moves forward, no merge commit |
| Three-way merge | Both branches have diverged | New merge commit with two parents |

```mermaid
gitGraph
    commit id: "C1"
    commit id: "C2"
    branch feature/pid
    checkout feature/pid
    commit id: "F1"
    commit id: "F2"
    checkout main
    commit id: "C3"
    merge feature/pid id: "M1"
    commit id: "C4"
```

`git merge --no-ff feature/pid` forces a merge commit even when a fast-forward is possible, preserving the fact that a topic branch existed.

#### Resolving Conflicts

A conflict occurs when both sides changed the same lines. Git marks the file:

```text
\<\<<<<<< HEAD
#define PID_KP 2.0f
=======
#define PID_KP 2.5f
\>\>>>>>> feature/pid
```

Resolution steps:

1. Edit the file to the intended final content and remove all marker lines.
2. `git add <file>` to mark it resolved.
3. `git commit` (or `git merge --continue`) to finish.

```bash
git status                       # lists "both modified" files
git diff --name-only --diff-filter=U    # list unresolved files
git merge --abort                # abandon the merge, return to pre-merge state
git checkout --ours   -- file    # take our version wholesale
git checkout --theirs -- file    # take their version wholesale
```

Conflicts are textual. Git cannot tell whether a clean merge is semantically correct. Two independent changes that each compile can still combine into a defect, so run the build and tests after every merge, and treat calibration constants, register maps, and safety limits with extra review.

`git rerere` (reuse recorded resolution) remembers how you resolved a conflict and reapplies it when the same conflict recurs, which helps in long-lived branches: `git config --global rerere.enabled true`.

### Rebase and History Editing

#### Rebase

Rebase replays commits onto a different base, producing a linear history.

```bash
git switch feature/pid
git rebase main
```

```mermaid
flowchart LR
    subgraph Before
        A1[C1] --> A2[C2] --> A3[C3 main]
        A2 --> A4[F1] --> A5[F2 feature]
    end
    subgraph After
        B1[C1] --> B2[C2] --> B3[C3 main] --> B4["F1' "] --> B5["F2' feature"]
    end
```

The rewritten commits (`F1'`, `F2'`) have new hashes because their parent changed. **Never rebase commits that others have already pulled**, because their copies will diverge from the rewritten history. The "golden rule" is to rewrite only unpublished history, or history on a branch that only you use.

| Merge | Rebase |
| --- | --- |
| Preserves true history and branch structure | Produces linear, easier-to-read history |
| Non-destructive | Rewrites commits |
| Merge commits can clutter history | Conflicts may need resolving per replayed commit |

Which one a team prefers is a policy decision, and either can be sound.

#### Interactive Rebase

```bash
git rebase -i HEAD~4
```

The editor lists the last four commits with commands: `pick`, `reword`, `edit`, `squash`, `fixup`, `drop`. This lets you clean up a local series (squash "fix typo" commits, reword messages) before publishing.

```bash
git commit --fixup=<hash>                  # mark a commit as a fix to an earlier one
git rebase -i --autosquash main            # apply fixups automatically
git commit --amend                         # modify the last commit (unpublished only)
```

#### Cherry-Pick

`git cherry-pick <hash>` applies one commit's change onto the current branch as a new commit. It is common for backporting a bug fix from `main` to a maintenance branch that supports fielded devices.

```bash
git switch release/1.4
git cherry-pick -x 9d1e7ab          # -x records the original hash in the message
```

### Undoing Things Safely

| Goal | Command | Rewrites history? |
| --- | --- | --- |
| Undo a published commit | `git revert <hash>` | No (adds an inverse commit) |
| Unstage a file | `git restore --staged <file>` | No |
| Discard local edits | `git restore <file>` | No (but loses uncommitted work) |
| Move branch pointer, keep changes staged | `git reset --soft <hash>` | Local only |
| Move branch pointer, keep changes unstaged | `git reset --mixed <hash>` (default) | Local only |
| Move branch pointer, discard changes | `git reset --hard <hash>` | Local only, destructive |

```bash
git revert HEAD                    # safe on shared branches
git reset --hard HEAD~1            # discards last commit AND working changes (local)
```

#### The Reflog

The reflog records where `HEAD` and branch tips have pointed locally, typically for 90 days for reachable entries and 30 days for unreachable ones by default (configurable). It often rescues "lost" commits after a bad reset or rebase.

```bash
git reflog
git reset --hard HEAD@{2}          # return to an earlier state
git switch -c rescue 3f2a9c1       # recover a commit into a new branch
```

The reflog is local and is not pushed, and unreachable objects are eventually removed by garbage collection.

#### Stash

```bash
git stash push -m "wip tuning"     # shelve tracked changes
git stash push -u                  # include untracked files
git stash list
git stash pop                      # reapply and drop
git stash apply stash@{1}          # reapply, keep the stash
```

### Working with Remotes

```bash
git remote -v
git remote add origin https://git.plant.example/edge/gateway.git
git fetch origin                   # download objects and update remote-tracking refs
git pull                           # fetch + integrate (merge or rebase)
git push -u origin feature/pid     # publish and set upstream
git push origin --delete feature/pid
git branch -r                      # remote-tracking branches
```

`git fetch` never changes your working files, so it is safe to run at any time. `git pull` combines fetch with a merge (or a rebase with `--rebase`), which is why some teams prefer running the two steps explicitly.

**Force pushing.** After rewriting published history, a normal push is rejected. Prefer the safer form:

```bash
git push --force-with-lease origin feature/pid
```

`--force-with-lease` refuses to overwrite remote commits you have not seen, unlike plain `--force`. Protect shared branches (`main`, release branches) on the hosting platform against force pushes and direct commits.

### Tags and Releases

Tags mark specific commits, typically releases. In CPS, a tag should let you reproduce exactly the firmware that runs on a device.

```bash
git tag -a v1.4.2 -m "Release 1.4.2: fix ADC scaling"     # annotated (preferred for releases)
git tag v1.4.2-rc1                                         # lightweight
git push origin v1.4.2
git tag -l "v1.*"
git describe --tags --always --dirty        # e.g. v1.4.2-7-g3f2a9c1-dirty
```

`git describe` output is useful for embedding a build identifier into firmware so a device can report exactly which commit it was built from. Semantic Versioning ($\text{MAJOR.MINOR.PATCH}$) is a common convention: increment MAJOR for incompatible changes, MINOR for backward-compatible features, PATCH for backward-compatible fixes.

```bash
# Embed version at build time (Makefile fragment)
# VERSION := $(shell git describe --tags --always --dirty)
# CFLAGS  += -DFW_VERSION=\"$(VERSION)\"
```

```c
#include <stdio.h>

#ifndef FW_VERSION
#define FW_VERSION "unknown"
#endif

int main(void) {
    printf("firmware %s\n", FW_VERSION);
    return 0;
}
```

The `-dirty` suffix warns when a binary was built from uncommitted changes, which should never be deployed to production equipment.

### Branching Strategies

| Strategy | Description | Fit |
| --- | --- | --- |
| Trunk-based development | Short-lived branches merge to `main` frequently, guarded by CI and feature flags | Fast-moving software, strong automated tests |
| GitHub Flow | Topic branch, pull request, review, merge to `main`, deploy | Continuously deployed services |
| Git Flow | `main`, `develop`, `feature/*`, `release/*`, `hotfix/*` | Versioned releases with multiple supported versions |
| Release branches | Long-lived `release/x.y` receiving cherry-picked fixes | Fielded firmware with long support windows |

```mermaid
gitGraph
    commit id: "1.0 dev"
    branch release/1.0
    checkout main
    commit id: "feature A"
    checkout release/1.0
    commit id: "fix ADC" tag: "v1.0.1"
    checkout main
    commit id: "feature B"
    merge release/1.0 id: "merge fix"
    commit id: "1.1 dev"
```

Firmware in the field often forces release branches, since devices cannot always be updated to the newest version. Regulated environments may also require documented review and approval before merging, which is enforced with branch protection and required reviews on the hosting platform.

### Commit Practices

#### Message Conventions

A widely used format is a short subject (about 50 characters or fewer, imperative mood), a blank line, and a body explaining what and why.

```text
Fix overflow in ADC averaging filter

The 16-bit accumulator overflowed when the window exceeded 64
samples at full-scale input, producing wrapped values. Use a
32-bit accumulator and add a unit test at the boundary.

Refs: PLANT-1234
```

The **Conventional Commits** convention (`feat:`, `fix:`, `docs:`, `refactor:`, `test:`, `chore:`) makes history machine-readable for changelogs and automatic version bumps, if the team adopts it.

Good commits are atomic (one logical change), buildable (the tree compiles at each commit), and explained. Atomic, buildable commits make `git bisect` and `git revert` reliable.

#### Bisect: Finding the Commit That Broke Something

Binary search over history locates a regression in $O(\log_2 n)$ steps for $n$ commits.

```bash
git bisect start
git bisect bad                       # current commit is broken
git bisect good v1.4.0               # last known good
# Git checks out a midpoint; build and test, then mark:
git bisect good      # or: git bisect bad
# ...repeat until Git names the first bad commit
git bisect reset
```

Automation runs a script that exits `0` for good, nonzero for bad (`125` means "skip this commit"):

```bash
git bisect start HEAD v1.4.0
git bisect run ./scripts/test_adc.sh
```

For 1000 commits, at most about 10 steps are needed, since $\lceil \log_2 1000 \rceil = 10$. This works best when the history is linear enough to test and each commit builds.

### Hooks and Automation

Hooks are scripts in `.git/hooks/` that run at points such as `pre-commit`, `commit-msg`, and `pre-push`. Hooks in `.git/hooks` are not versioned or cloned. Teams share them via a tracked directory and `core.hooksPath`, or via frameworks such as `pre-commit`.

```bash
git config core.hooksPath .githooks
```

```bash
#!/usr/bin/env bash
# .githooks/pre-commit - block obvious problems before they enter history
set -euo pipefail

# Reject accidental private keys
if git diff --cached -U0 | grep -E -- '-----BEGIN (RSA |EC |OPENSSH )?PRIVATE KEY-----' >/dev/null; then
    echo "pre-commit: private key detected in staged changes" >&2
    exit 1
fi

# Format check on staged C files
files=$(git diff --cached --name-only --diff-filter=ACM | grep -E '\.(c|h)$' || true)
if [[ -n $files ]]; then
    # shellcheck disable=SC2086
    clang-format --dry-run --Werror $files
fi
```

Client-side hooks can be skipped with `--no-verify`, so they are a convenience rather than enforcement. Real enforcement belongs in server-side checks and CI, which contributors cannot bypass.

```yaml
# Illustrative CI job (syntax varies by platform)
build-and-test:
  script:
    - make -j4 CFLAGS="-Wall -Wextra -Werror"
    - ctest --output-on-failure
    - cppcheck --error-exitcode=1 src/
```

### Collaboration Workflow

```mermaid
sequenceDiagram
    participant Dev as Developer
    participant Rem as Remote (hosting platform)
    participant CI as CI pipeline
    participant Rev as Reviewer
    Dev->>Dev: git switch -c feature/pid
    Dev->>Dev: commit changes
    Dev->>Rem: git push -u origin feature/pid
    Dev->>Rem: Open pull / merge request
    Rem->>CI: Trigger build and tests
    CI-->>Rem: Status: pass or fail
    Rev->>Rem: Review and comment
    Dev->>Rem: Push fixes
    Rev->>Rem: Approve
    Rem->>Rem: Merge into main
```

Effective code review checklist for CPS changes:

- Do timing-critical paths, interrupt handlers, and shared state remain correct?
- Are units, scaling factors, and safety limits unchanged or intentionally updated?
- Are tests updated, including simulation or hardware-in-the-loop coverage where applicable?
- Does the change affect the wire protocol or stored data format (compatibility with fielded devices)?
- Is the change traceable to a requirement or ticket?

### Large Repositories and Binary Assets

Git handles text well and large binaries poorly, since each version of a binary is stored in full (delta compression helps for some formats, not all). Firmware images, CAD files, datasets, and trained models can bloat a repository.

| Technique | Purpose |
| --- | --- |
| Git LFS (Large File Storage) | Stores large files on a separate server, keeping pointers in the repository |
| Build artifact repositories | Store release binaries outside Git, reference by version and checksum |
| Shallow clone (`--depth`) | Fetch limited history |
| Partial clone (`--filter=blob:none`) | Fetch blobs on demand |
| Sparse checkout | Materialize only some directories |
| Submodules / subtrees | Include external repositories inside another |

```bash
git lfs install
git lfs track "*.bin" "*.step"
git add .gitattributes
git clone --filter=blob:none --sparse https://git.plant.example/edge/monorepo.git
git sparse-checkout set gateway/ common/
```

**Submodules** pin another repository at a specific commit, which is useful for vendor SDKs and shared libraries.

```bash
git submodule add https://git.plant.example/libs/modbus.git third_party/modbus
git submodule update --init --recursive
```

Submodules record an exact commit, giving reproducibility, but they add workflow friction (forgetting to update or push the submodule commit breaks other clones). Evaluate whether a package manager or a monorepo fits better.

Prefer storing **source** and **build instructions** in Git and treating compiled outputs as reproducible artifacts. Reproducible builds let you verify that a deployed binary corresponds to a tagged commit.

### Security and Integrity

#### Secrets in History

Removing a secret in a later commit does not remove it from history. If a credential is committed:

1. **Revoke and rotate the credential immediately.** Assume it is compromised, because clones and forks may already hold it.
2. Optionally rewrite history with a purpose-built tool (`git filter-repo`, or BFG Repo-Cleaner) and force-push, then have all collaborators re-clone.
3. Add the file pattern to `.gitignore` and add secret-scanning to hooks and CI.

Prevention is far more reliable than cleanup. Keep credentials in a secrets manager or environment-injected files outside the repository.

#### Signing Commits and Tags

Git author metadata is self-declared, so anyone can set any name and email. Cryptographic signing proves that the holder of a key created the commit or tag.

```bash
git config --global gpg.format ssh
git config --global user.signingkey ~/.ssh/id_ed25519.pub
git config --global commit.gpgsign true
git commit -S -m "Signed change"
git tag -s v1.4.2 -m "Signed release"
git verify-commit HEAD
git verify-tag v1.4.2
```

SSH-key signing requires Git 2.34 or later. GPG signing remains widely supported. Verification is meaningful only if you have a trusted list of signer keys (for example an `allowed_signers` file or hosting-platform key registration).

#### Supply Chain Considerations for Industrial Software

- Pin dependencies (lock files, submodule commits, checksums) so builds are reproducible.
- Require reviews and signed commits or tags for protected branches, and restrict who can push release tags.
- Keep an audit trail: Git history combined with CI logs links each deployed artifact to its source, reviewer, and test results, which supports standards such as IEC 62443 secure development practices and functional-safety documentation. Mapping to a specific standard clause requires assessment against that standard's text.
- Use transport security (HTTPS or SSH) and verify host keys rather than disabling checks.

### Repository Internals and Maintenance

```bash
git count-objects -vH               # repository size
git gc                              # garbage collect, repack
git fsck                            # verify object integrity
git maintenance start               # scheduled background upkeep (recent Git)
du -sh .git
git rev-list --objects --all | git cat-file --batch-check='%(objecttype) %(objectname) %(objectsize) %(rest)' | sort -k3 -n | tail -5
```

The last command lists the largest objects, which helps diagnose bloated repositories. Git stores objects loosely at first and later packs them with delta compression into pack files, reducing size significantly for text histories.

**Worktrees** let you check out multiple branches at once without cloning again, useful for building a release branch while continuing development:

```bash
git worktree add ../gateway-release release/1.4
git worktree list
git worktree remove ../gateway-release
```

### Scripting Git from Python

Git's plumbing commands are stable and script-friendly. The example below reports the current commit and whether the tree is clean, which can be embedded in build metadata or telemetry.

```python
import subprocess

def git(*args: str) -> str:
    return subprocess.run(
        ["git", *args], check=True, capture_output=True, text=True
    ).stdout.strip()

def build_info() -> dict:
    return {
        "commit": git("rev-parse", "--short", "HEAD"),
        "branch": git("rev-parse", "--abbrev-ref", "HEAD"),
        "dirty": bool(git("status", "--porcelain")),
        "describe": git("describe", "--tags", "--always", "--dirty"),
    }

if __name__ == "__main__":
    print(build_info())
```

**Output** (example)

```text
{'commit': '3f2a9c1', 'branch': 'main', 'dirty': False, 'describe': 'v1.4.2-7-g3f2a9c1'}
```

The values shown are illustrative. `git status --porcelain` produces stable, machine-readable output intended for scripts, unlike the human-oriented default format.

### Troubleshooting Guide

| Symptom | Likely cause | Response |
| --- | --- | --- |
| "detached HEAD" | Checked out a commit or tag directly | `git switch -c new-branch` to keep work, or `git switch main` to leave |
| Push rejected (non-fast-forward) | Remote has commits you lack | `git fetch`, then merge or rebase, then push |
| "Your local changes would be overwritten" | Uncommitted edits conflict with checkout or pull | Commit, or `git stash`, then retry |
| Committed to wrong branch | Branch mix-up | `git branch new-branch`, then `git reset --hard origin/main` on the wrong branch (only if unpublished) |
| Lost commits after reset or rebase | Pointer moved | `git reflog`, then restore with `git reset` or a new branch |
| Huge repository, slow clone | Committed binaries | Use LFS or partial clone, rewrite history if necessary |
| Line-ending noise in diffs | Mixed CRLF and LF | Use `.gitattributes` (`* text=auto`) and `core.autocrlf` |
| File still tracked after `.gitignore` | Already committed | `git rm --cached <file>` |
| Merge conflict in generated files | Generated artifacts are tracked | Untrack them and regenerate in the build |

```gitattributes
* text=auto
*.sh  text eol=lf
*.bat text eol=crlf
*.bin binary
```

### Best Practices Summary

- Make small, atomic, buildable commits with messages that explain why, and link changes to tickets or requirements.
- Use short-lived topic branches, pull or merge requests, required reviews, and CI checks on protected branches.
- Choose a branching strategy that matches the release model, with release branches for long-supported fielded firmware.
- Rewrite only unpublished history, use `--force-with-lease` if you must force push, and prefer `git revert` on shared branches.
- Tag every release with an annotated (ideally signed) tag, and embed `git describe` output in build artifacts.
- Keep secrets, generated files, and large binaries out of regular history. Use `.gitignore`, LFS, or artifact repositories.
- Enforce policy on the server side, since client hooks can be bypassed.
- Rehearse recovery techniques (`reflog`, `bisect`, `revert`) before an incident requires them.
- Back up central repositories, and restrict write access to release branches and tags.

**Conclusion**

Git provides a fast, distributed, and auditable record of every change to the software and configuration that drive cyber-physical systems. Understanding its object model, the three areas, and the difference between merging and rewriting history allows engineers to collaborate safely, recover from mistakes, and trace any deployed artifact back to its exact source. Combined with review workflows, CI, signing, and disciplined release tagging, Git becomes the foundation for reproducible, traceable, and secure delivery in Industry 4.0 environments.

**Related Topics**

- Continuous integration and continuous delivery (CI/CD) for firmware and edge software
- Code review practices and pull request workflows
- Git LFS, monorepo tooling, and artifact repositories
- Semantic versioning and release management
- Infrastructure as Code and GitOps for edge fleets
- Software supply chain security, SBOMs, and reproducible builds
- Over-the-air (OTA) update frameworks
- Configuration management for PLC and industrial control projects
- Hooks frameworks and static analysis integration
- Advanced history tools: `git filter-repo`, `git notes`, and `git range-diff`