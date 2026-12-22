## Managing Forks and Upstream Contributions


A **fork** is a server-side copy of a repository that lives under a different account or organization, keeping a link to the original (the **upstream**). Forking lets contributors propose changes without write access to the upstream project, and lets organizations maintain their own divergent copy (a vendor fork) of a third-party dependency. **Upstream contribution** is the practice of sending changes back to the original project through pull requests (or patches), and **upstream synchronization** is the practice of keeping the fork current with the original. In robotics and automation software, forks are pervasive: teams fork ROS packages, motion-planning libraries, drivers, simulators, and firmware SDKs to patch hardware-specific bugs, then need a disciplined way to contribute fixes back and to absorb upstream releases without losing local modifications.

### 1. Core Concepts

#### 1.1 Terminology

| Term | Meaning |
| --- | --- |
| Upstream | The original repository from which a fork was created |
| Fork | A server-side copy owned by another account, linked to the upstream on the hosting platform |
| Origin | Conventional name of the remote pointing at *your* fork (or the repository you cloned) |
| `upstream` remote | Conventional name of the remote pointing at the original repository |
| Clone | A local copy of a repository on a developer machine |
| Topic (feature) branch | A short-lived branch dedicated to one change |
| Pull request (PR) / Merge request (MR) | A request to merge a branch (possibly from a fork) into a target branch |
| Vendor fork | A long-lived fork maintained by an organization with its own patches |
| Downstream | Any project that consumes or derives from your project |

**Key Points**

- A fork is a **hosting-platform concept**, not a core Git concept. Git itself only knows about remotes and branches; the fork relationship (visibility of parent, "compare across forks", PR creation) is provided by GitHub, GitLab, Bitbucket, and similar services.
- A fork does **not** update automatically. Without synchronization it drifts behind the upstream.
- Cloning and forking are different: a clone is local, a fork is a hosted copy. Contributors usually do both: fork on the server, then clone the fork locally.

#### 1.2 Fork vs. Branch vs. Clone

| Aspect | Branch (same repo) | Fork | Mirror / plain copy |
| --- | --- | --- | --- |
| Requires write access to upstream | Yes | No | No |
| Link to original kept by platform | n/a | Yes | No |
| Typical use | Internal team collaboration | External or cross-team contribution, vendor patches | Backup, migration |
| Permissions managed independently | No | Yes | Yes |
| CI secrets shared with upstream | Yes (by default) | No (restricted for security) | n/a |

### 2. Remote Topology

The standard fork workflow uses two remotes: `origin` (your fork, read/write) and `upstream` (the original, typically read-only for you).

```mermaid
flowchart LR
    U[(Upstream repo: org/project)]
    F[(Your fork: you/project)]
    L[Local clone]
    U -- fork on server --> F
    F -- git clone --> L
    U -- git fetch upstream --> L
    L -- git push origin --> F
    F -- pull request --> U
```

**Example: initial setup**

```bash
# 1. Fork org/project on the hosting platform (UI or CLI), then clone your fork
git clone git@github.com:you/project.git
cd project

# 2. Add the original repository as the 'upstream' remote
git remote add upstream https://github.com/org/project.git

# 3. Prevent accidental pushes to upstream (optional safety)
git remote set-url --push upstream DISABLED

# 4. Verify
git remote -v
```

**Output**

```text
origin    git@github.com:you/project.git (fetch)
origin    git@github.com:you/project.git (push)
upstream  https://github.com/org/project.git (fetch)
upstream  DISABLED (push)
```

The GitHub CLI can perform fork, clone, and remote setup in one command:

```bash
gh repo fork org/project --clone --remote
```

The `--remote` option adds the parent as a remote (named `upstream` by default in current versions; confirm with `git remote -v`).

### 3. Synchronizing a Fork with Upstream

#### 3.1 Fetch and Integrate

```bash
# Download upstream objects and refs without touching your working tree
git fetch upstream

# See how your local main compares with upstream main
git log --oneline --left-right --graph main...upstream/main

# Option A: fast-forward only (keeps main identical to upstream)
git switch main
git merge --ff-only upstream/main

# Push the updated main to your fork
git push origin main
```

**Key Points**

- Keep your fork's default branch a **clean mirror** of the upstream default branch. Do all work on topic branches, never directly on `main`. Then `--ff-only` merges always succeed and history stays simple.
- If `git merge --ff-only` fails, local `main` has commits that upstream lacks. Investigate before proceeding (accidental commits on `main` are the usual cause).
- To discard accidental local commits on `main` and match upstream exactly (destructive, verify first):

```bash
git switch main
git branch backup/main-$(date +%Y%m%d)      # safety net
git reset --hard upstream/main
git push --force-with-lease origin main
```

#### 3.2 Platform-Assisted Sync

Hosting platforms typically offer a **Sync fork** control (web UI) and CLI equivalents:

```bash
gh repo sync you/project --branch main
```

Behavior on conflict, on diverged branches, and available flags may vary by platform and CLI version.

#### 3.3 Updating a Topic Branch

A topic branch created before upstream moved on can be brought current in two ways:

| Strategy | Command | Result | Trade-off |
| --- | --- | --- | --- |
| Rebase | `git rebase upstream/main` | Linear history; commits rewritten | Requires force-push if the branch was already pushed |
| Merge | `git merge upstream/main` | Preserves original commits; adds a merge commit | Noisier history; many projects ask contributors to avoid it |

```bash
git fetch upstream
git switch feature/gripper-timeout
git rebase upstream/main

# Branch was previously pushed to your fork: update it safely
git push --force-with-lease origin feature/gripper-timeout
```

**Note:** `--force-with-lease` refuses to overwrite remote work you have not seen, making it safer than plain `--force`. Follow the target project's contribution guidelines, which state whether they prefer rebase, merge, or squash.

#### 3.4 Sync Flow

```mermaid
flowchart TD
    A[git fetch upstream] --> B{Local main behind upstream only?}
    B -- Yes --> C[git merge --ff-only upstream/main]
    B -- No, diverged --> D[Inspect local commits on main]
    D --> E[Move real work to a topic branch]
    E --> F[Reset main to upstream/main]
    C --> G[git push origin main]
    F --> G
    G --> H[Rebase or merge topic branches onto updated main]
```

### 4. The Contribution Workflow

#### 4.1 End-to-End Sequence

```mermaid
sequenceDiagram
    participant Dev as Contributor
    participant Fork as Fork (origin)
    participant Up as Upstream
    participant Maint as Maintainers
    Dev->>Up: Read CONTRIBUTING, open or find an issue
    Dev->>Fork: Sync main, create topic branch
    Dev->>Dev: Implement change, add tests, sign off commits
    Dev->>Fork: git push origin topic-branch
    Dev->>Up: Open pull request (fork:topic -> upstream:main)
    Up->>Up: CI runs, bots check DCO / CLA / lint
    Maint->>Dev: Review comments
    Dev->>Fork: Push fixup commits or amended history
    Maint->>Up: Approve and merge (squash / rebase / merge)
    Dev->>Fork: Sync main from upstream, delete topic branch
```

#### 4.2 Step by Step

**Step 1 – Read the project's rules.** Look for `CONTRIBUTING.md`, `CODE_OF_CONDUCT.md`, `GOVERNANCE.md`, issue and PR templates, `CODEOWNERS`, and the license. Check for a **CLA** (Contributor License Agreement) or **DCO** (Developer Certificate of Origin) requirement.

**Step 2 – Discuss before large changes.** Open an issue or discussion to confirm the change is wanted and to agree on the approach. This avoids rejected work.

**Step 3 – Create a topic branch from an up-to-date base.**

```bash
git fetch upstream
git switch -c fix/trajectory-endpoint upstream/main
```

**Step 4 – Make focused commits.** One logical change per commit; follow the project's commit message convention (for example Conventional Commits).

```bash
git add src/planner/trajectory.py tests/test_trajectory.py
git commit -s -m "fix(planner): include final waypoint in interpolation"
```

The `-s` flag appends a `Signed-off-by:` trailer, which satisfies a DCO check.

**Step 4b – Run the project's checks locally** (tests, linters, pre-commit hooks, simulation smoke tests) before pushing.

**Step 5 – Push to your fork and open the PR.**

```bash
git push -u origin fix/trajectory-endpoint
gh pr create --repo org/project --base main \
  --title "fix(planner): include final waypoint in interpolation" \
  --body-file .github/pr_body.md
```

**Step 6 – Respond to review.** Address feedback with new commits or history edits according to project preference.

```bash
# Create a fixup commit targeting an earlier commit
git commit --fixup <sha>

# Before final merge, fold fixups into their targets
git rebase -i --autosquash upstream/main
git push --force-with-lease origin fix/trajectory-endpoint
```

**Step 7 – After merge, clean up.**

```bash
git switch main
git fetch upstream
git merge --ff-only upstream/main
git push origin main
git branch -d fix/trajectory-endpoint
git push origin --delete fix/trajectory-endpoint
```

#### 4.3 Anatomy of a Good Upstream Pull Request

| Element | Guidance |
| --- | --- |
| Title | Concise, following project conventions |
| Description | What changed, why, how it was tested, linked issue (`Fixes #123`) |
| Scope | One concern per PR; avoid unrelated reformatting |
| Tests | Regression test for a bug fix; unit tests for new behavior |
| Documentation | Update docs, changelog fragments, and examples if the project requires |
| Compatibility | Note breaking changes and migration steps |
| Environment | For robotics: state the ROS distribution, OS, hardware, and simulator or robot used for verification |
| Size | Small PRs are reviewed faster; split large work into a series |

**Example PR description template**

```markdown
### Summary
Include the final waypoint when interpolating trajectories shorter than one control period.

### Motivation
Fixes #482. The robot stopped one waypoint early on short paths.

### Changes
- Fix off-by-one in `interpolate()`
- Add regression test `test_short_path_reaches_goal`

### Testing
- `pytest tests/` passes
- Verified in Gazebo (ROS 2 Humble, Ubuntu 22.04); not yet verified on hardware

### Breaking Changes
None
```

### 5. Contribution Prerequisites: Licensing and Provenance

| Mechanism | Description | Action for contributor |
| --- | --- | --- |
| DCO | Contributor certifies the right to submit the work, via `Signed-off-by` trailer | Use `git commit -s` |
| CLA | Legal agreement, often signed once via a bot | Sign when the bot prompts you |
| License compatibility | Contributed code must be compatible with the upstream license | Do not copy code with incompatible licenses |
| Employer rights | Employment agreements may claim ownership of work | Obtain permission before contributing work-related code |

```bash
# Add missing sign-off to the latest commit
git commit --amend -s --no-edit

# Add sign-off to every commit in a branch
git rebase --signoff upstream/main
```

Licensing obligations vary by project and jurisdiction. This material does not constitute legal advice; consult your organization's legal or open-source program office for company code.

### 6. Vendor Forks and Local Patches

Organizations often maintain a long-lived fork that carries patches not (yet) accepted upstream, for example a hardware-specific driver fix or a proprietary integration.

#### 6.1 Branch Strategy

| Branch | Purpose |
| --- | --- |
| `main` (or `upstream-main`) | Pristine mirror of upstream; never receives local patches |
| `vendor/main` (or `company/main`) | Upstream plus organization patches; what the organization builds and deploys |
| `patch/<topic>` | Individual patch branches, each based on the mirror so it can be upstreamed cleanly |
| `release/x.y` | Stabilization branches for internal releases |

```mermaid
gitGraph
    commit id: "upstream v2.3.0" tag: "v2.3.0"
    branch patch/driver-fix
    checkout patch/driver-fix
    commit id: "fix: driver timeout"
    checkout main
    commit id: "upstream: new feature"
    branch vendor/main
    checkout vendor/main
    merge patch/driver-fix
    commit id: "vendor: internal config"
    checkout main
    commit id: "upstream v2.4.0" tag: "v2.4.0"
    checkout vendor/main
    merge main id: "sync v2.4.0"
```

**Key Points**

- Keep each local change on its **own patch branch**, cut from the pristine mirror. A patch that mixes internal-only and upstreamable changes cannot be contributed cleanly.
- Separate **upstreamable** patches (bug fixes, generic features) from **proprietary** patches (internal configuration, closed-source integrations).
- Track the reason and status of each patch (upstream PR link, whether accepted) in a `PATCHES.md` or an issue tracker so the fork's divergence stays visible.
- The goal is usually to **minimize divergence**: every accepted upstream contribution is one fewer patch to carry forward.

#### 6.2 Absorbing New Upstream Releases

Two common strategies for keeping `vendor/main` current:

| Strategy | Command pattern | Pros | Cons |
| --- | --- | --- | --- |
| Merge upstream into vendor branch | `git merge upstream/main` | Preserves history; conflicts resolved once | Vendor history interleaves with upstream |
| Rebase vendor patches onto new upstream | `git rebase --onto upstream/v2.4.0 upstream/v2.3.0 vendor/main` | Patch stack stays on top; clean diff versus upstream | Rewrites history; downstream consumers of the vendor branch must reset |

```bash
# Merge strategy
git fetch upstream --tags
git switch vendor/main
git merge upstream/main
# resolve conflicts, run tests
git push origin vendor/main

# Rebase strategy: replay local patches on top of a new upstream tag
git fetch upstream --tags
git switch -c vendor/rebase-v2.4.0 vendor/main
git rebase --onto v2.4.0 v2.3.0
# run tests, then replace the published vendor branch deliberately
git push --force-with-lease origin vendor/rebase-v2.4.0:vendor/main
```

A rebase-based patch stack is common where the organization wants each patch to remain individually reviewable and upstreamable (patch-queue style). Tools such as `git rebase --onto`, `git range-diff`, and `git format-patch` support this workflow.

```bash
# Compare patch series before and after a rebase to confirm nothing changed unintentionally
git range-diff v2.3.0..vendor/main v2.4.0..vendor/rebase-v2.4.0
```

#### 6.3 Reducing Merge Pain with `rerere`

`git rerere` (reuse recorded resolution) remembers how you resolved a conflict and reapplies it if the same conflict recurs, which is helpful when repeatedly rebasing a long-lived patch stack.

```bash
git config --global rerere.enabled true
```

### 7. Contributing Without the Fork Button: Patch-Based Flows

Some projects (notably mailing-list-driven ones such as the Linux kernel and Git itself) do not use pull requests.

```bash
# Generate patch files from commits not in upstream
git format-patch -o outgoing/ upstream/main

# Send via email (requires git-send-email configuration)
git send-email --to=maintainers@example.org outgoing/*.patch

# Apply someone else's patch series
git am incoming/*.patch
```

`git format-patch` preserves authorship and commit messages; `git am` applies them. Projects using this model typically document required formatting (subject prefixes, cover letters, `Signed-off-by`) in their contribution guide.

### 8. Fork Hygiene and Automation

#### 8.1 Scheduled Fork Synchronization

A scheduled workflow can keep a fork's mirror branch current. The following GitHub Actions example uses the GitHub CLI (verify the command and permissions against current platform documentation):

```yaml
name: sync-fork

on:
  schedule:
    - cron: "0 5 * * *"
  workflow_dispatch:

permissions:
  contents: write

jobs:
  sync:
    runs-on: ubuntu-latest
    steps:
      - name: Sync main with upstream
        env:
          GH_TOKEN: ${{ github.token }}
        run: gh repo sync ${{ github.repository }} --branch main
```

If the mirror branch has diverged, the sync fails rather than overwriting local commits, which is the desired behavior; a human then inspects the divergence.

#### 8.2 Housekeeping Checklist

- Delete merged topic branches from the fork.
- Periodically run `git fetch upstream --prune` to drop stale remote-tracking references.
- Keep the fork's default branch identical to upstream's.
- Enable Dependabot or Renovate for the vendor fork's own dependencies where appropriate.
- Review whether each local patch can be dropped or upstreamed after each upstream release.
- Archive or delete forks that are no longer needed.

```bash
# List local commits on the vendor branch that are not in upstream
git log --oneline upstream/main..vendor/main

# List branches already merged into upstream/main (safe to delete)
git branch --merged upstream/main
```

### 9. Security Considerations

| Concern | Guidance |
| --- | --- |
| CI on pull requests from forks | Workflows triggered by fork PRs run with reduced privileges and no repository secrets by default on most platforms. Do not weaken this, for example by using `pull_request_target` with a checkout of untrusted code, because it can expose secrets to malicious contributions. |
| Secrets in fork history | A fork retains the full upstream history and your pushed commits. Never push credentials; if leaked, rotate them, because deleting the fork does not reliably remove copies. |
| Supply-chain risk of vendor forks | A long-lived fork may miss upstream security fixes. Track upstream security advisories and rebase or merge promptly. |
| Dependency pinning | Consume forks via tags or commit SHAs rather than a moving branch. |
| Identity | Use signed commits and MFA on the accounts that own the fork. |
| Visibility | Forks of private repositories may inherit access rules or have platform-specific visibility constraints; forking a public repository into a private one may not be permitted on all platforms. Check platform policy before assuming a private fork is possible. |
| Maintainer review | Treat inbound fork PRs as untrusted input; review CI workflow changes and build scripts with extra care. |

### 10. Consuming Forks as Dependencies

When a project depends on a forked library, point the dependency manager at the fork and pin it.

```toml
# Cargo.toml (Rust)
[dependencies]
motion-core = { git = "https://github.com/company/motion-core", tag = "v2.4.0-company.1" }
```

```text
# requirements.txt (Python)
motion-core @ git+https://github.com/company/motion-core@v2.4.0-company.1
```

```xml
<!-- ROS 2 .repos file for vcstool -->
repositories:
  motion_core:
    type: git
    url: https://github.com/company/motion-core.git
    version: v2.4.0-company.1
```

A common convention for vendor releases is to append a suffix identifying the fork's patch level to the upstream version (`2.4.0-company.1`). This is a team convention, not a SemVer requirement; under SemVer the suffix parses as a pre-release identifier and therefore sorts *below* `2.4.0`, so confirm that your tooling resolves the intended version. Build metadata (`2.4.0+company.1`) does not affect precedence and may be a better fit for some workflows, subject to tooling support.

In ROS workspaces, `vcstool` with a `.repos` file is a common way to pin multiple forked repositories to exact refs for reproducible checkouts.

### 11. Common Problems and Solutions

| Problem | Cause | Resolution |
| --- | --- | --- |
| PR shows unrelated commits | Topic branch was cut from a stale or wrong base | Rebase onto `upstream/main`: `git rebase --onto upstream/main <old-base> <branch>` |
| `git merge --ff-only` fails on `main` | Local commits exist on the mirror branch | Move them to a topic branch, then reset `main` to `upstream/main` |
| Merge conflicts on every sync | Divergent long-lived patches | Enable `rerere`, shrink the patch set by upstreaming, rebase regularly |
| PR blocked by DCO check | Missing `Signed-off-by` | `git rebase --signoff upstream/main` then `git push --force-with-lease` |
| CI cannot access secrets on fork PR | Intentional security restriction | Maintainers run privileged checks after review, or use a safe two-stage workflow |
| Force push rejected | Remote has commits you have not fetched | `git fetch origin`, inspect, rebase or merge, then retry with `--force-with-lease` |
| Review requests a squash | Project prefers one commit per PR | `git rebase -i upstream/main`, squash, force-push with lease |
| Fork is far behind upstream | Long neglect | Fetch and merge or rebase in stages (for example one upstream release tag at a time) |
| Cannot find which upstream commit introduced a regression in the fork | Mixed local and upstream changes | Use `git bisect` between upstream tags, then between vendor tags |
| Accidentally pushed to `upstream` | Push URL not disabled | Contact maintainers; prevent recurrence with `git remote set-url --push upstream DISABLED` |

### 12. Etiquette and Community Practices

**Key Points**

- Be patient; maintainers are often volunteers with limited time. Follow up politely, not repeatedly.
- Keep discussions technical and respectful; follow the project's code of conduct.
- Do not open large, unsolicited refactors; start with an issue.
- Accept that a PR may be declined, redesigned, or reimplemented by maintainers; the fork remains available for your own use.
- Credit others, give reproducible bug reports, and provide minimal examples.
- For company contributions, coordinate messaging and licensing through the appropriate internal owners.
- After acceptance, watch for follow-up regressions attributed to your change and help resolve them.

### 13. Worked Example: Fixing a Bug in a Forked ROS Driver

**Scenario:** A team uses `org/gripper_driver` (an open-source ROS 2 package) and finds that the driver ignores the configured timeout. They want to fix it, deploy the fix immediately through their own fork, and contribute it upstream.

**Step 1 – Fork, clone, and configure remotes.**

```bash
gh repo fork org/gripper_driver --clone --remote
cd gripper_driver
git remote -v
```

**Output**

```text
origin    https://github.com/company/gripper_driver.git (fetch)
origin    https://github.com/company/gripper_driver.git (push)
upstream  https://github.com/org/gripper_driver.git (fetch)
upstream  https://github.com/org/gripper_driver.git (push)
```

**Step 2 – Create an upstreamable patch branch from the pristine base.**

```bash
git fetch upstream
git switch -c fix/honor-timeout-param upstream/main
```

**Step 3 – Implement, test, and commit with sign-off.**

```bash
# edit src/gripper_node.cpp and add test/test_timeout.cpp
colcon test --packages-select gripper_driver
git add -A
git commit -s -m "fix(driver): honor timeout_s parameter"
```

**Step 4 – Open the upstream PR.**

```bash
git push -u origin fix/honor-timeout-param
gh pr create --repo org/gripper_driver --base main \
  --title "fix(driver): honor timeout_s parameter" \
  --body "Fixes #91. Adds regression test. Verified in simulation on ROS 2 Humble."
```

**Step 5 – Deploy the fix internally without waiting for the PR.**

```bash
git switch vendor/main 2>/dev/null || git switch -c vendor/main upstream/main
git merge --no-ff fix/honor-timeout-param -m "vendor: include timeout fix (upstream PR pending)"
git tag -a v1.8.2-company.1 -m "Vendor release: upstream 1.8.2 plus timeout fix"
git push origin vendor/main v1.8.2-company.1
```

The internal `.repos` file now pins `version: v1.8.2-company.1`, and the patch is recorded in `PATCHES.md` with its upstream PR link.

**Step 6 – Handle review feedback.** Maintainers ask for a smaller test and a changelog entry. The contributor amends the topic branch and updates the PR.

```bash
git commit -s --amend
git push --force-with-lease origin fix/honor-timeout-param
```

**Step 7 – After upstream merges and releases (for example `1.8.3`), drop the local patch.**

```bash
git fetch upstream --tags
git switch main && git merge --ff-only upstream/main && git push origin main
git switch vendor/main
git merge upstream/main          # merge conflict-free if the patch content matches
git log --oneline upstream/main..vendor/main   # confirm the divergence shrank
git tag -a v1.8.3-company.1 -m "Vendor release: upstream 1.8.3, no local patches"
git push origin vendor/main v1.8.3-company.1
```

Update the `.repos` pin to the new tag (or to the upstream release directly if no patches remain) and remove the entry from `PATCHES.md`. Merge behavior when an upstream squash-merge differs textually from the local patch may produce conflicts; resolve by taking the upstream version.

**Conclusion**

Forks provide a permission-safe way to modify software you do not own, and the upstream remote provides the link that keeps that modification current. A disciplined workflow keeps the fork's default branch a pristine mirror, isolates each change on its own topic branch, follows the target project's contribution and licensing rules, and treats vendor patches as a debt to be minimized through upstream contributions. In robotics and automation, where forked drivers, planners, and simulators frequently carry hardware-specific fixes, this discipline keeps deployments reproducible, reduces the cost of absorbing upstream security and bug fixes, and returns improvements to the community that maintains the shared foundation.

**Related Topics**

- Pull request review practices and review checklists
- Branching strategies: trunk-based development, Git Flow, release branches
- Rebase, merge, and squash strategies and their trade-offs
- Developer Certificate of Origin (DCO) and Contributor License Agreements (CLA)
- Open-source licensing and license compatibility
- Semantic Versioning and release tagging for vendor forks
- Dependency pinning and workspace tooling (`vcstool`, `west`, Git submodules, subtrees)
- Patch-queue tools (`git format-patch`, `git am`, `git range-diff`, quilt, StGit)
- Software supply-chain security for third-party and forked dependencies
- Open-source governance, maintainership, and community health files