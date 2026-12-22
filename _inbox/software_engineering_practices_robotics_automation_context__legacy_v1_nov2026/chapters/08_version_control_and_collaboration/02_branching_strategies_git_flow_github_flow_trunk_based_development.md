## Branching Strategies (Git Flow, GitHub Flow, Trunk Based Development)


### Overview

A **branching strategy** is a team agreement on how branches are created, named, integrated, released, and retired in a version control system. Git makes branches cheap, since a branch is only a small mutable reference to a commit, so the real design question is a coordination problem: how long should work live in isolation, how should it be reviewed, and how does code reach production?

In robotics and automation projects, the choice is shaped by constraints that pure web software rarely faces: firmware that ships on versioned hardware revisions, ROS packages consumed by downstream teams, hardware-in-the-loop (HIL) test rigs that are scarce and slow, safety-relevant code requiring traceable review, and field-deployed robots that cannot always be updated instantly.

**Key Points**

- No strategy is universally best. The right one depends on release cadence, team size, test automation maturity, and deployment model.
- Strategies sit on a spectrum from **long-lived, isolated branches** (Git Flow) to **short-lived branches merged continuously** (GitHub Flow) to **near-continuous integration into one shared branch** (Trunk Based Development).
- The main cost variable is **integration delay**: the longer a branch diverges, the more expensive and risky its merge.
- Branching strategy and CI/CD maturity are tightly coupled. Lightweight strategies assume strong automated testing.

---

### Foundational Concepts

#### Refresher: Branches, Merges, and Integration

A Git **branch** is a named pointer to a commit in a directed acyclic graph (DAG) of commits. A **merge** combines two lines of history, either by fast-forwarding a pointer or by creating a merge commit with two parents. **Rebase** replays commits onto a new base and produces new commit hashes.

#### Continuous Integration Versus Feature Branching

**Continuous Integration (CI)** is the practice of integrating every developer's work into a shared mainline frequently (at least daily) and verifying each integration with an automated build and tests. A long-lived feature branch delays integration, so it is technically at odds with CI even when a CI server runs against it.

#### Cost of Divergence

Conflict risk grows with both the time a branch lives and the amount of code changed. A rough conceptual model, not an empirical law **[Inference]**:

$$R_{\text{conflict}} \propto T_{\text{branch}} \times N_{\text{files}} \times N_{\text{concurrent authors}}$$

where $T_{\text{branch}}$ is branch lifetime, $N_{\text{files}}$ is the number of files touched, and $N_{\text{concurrent authors}}$ is the number of other people modifying overlapping code. Reducing any factor lowers merge risk, and most modern strategies focus on reducing $T_{\text{branch}}$.

#### Terminology Used Below

| Term | Meaning |
| --- | --- |
| **Mainline / trunk** | The primary shared branch (`main` or `master`) |
| **Long-lived branch** | A branch that persists across many releases (e.g., `develop`) |
| **Short-lived branch** | A branch that exists for hours to a few days |
| **Release branch** | A branch used to stabilize a specific version |
| **Hotfix** | An urgent fix to released code |
| **Pull request (PR)** | A hosted request to merge a branch, combined with review and CI checks |
| **Feature flag** | A runtime switch that enables or disables code paths without redeploying |

---

### Strategy Comparison at a Glance

| Dimension | Git Flow | GitHub Flow | Trunk Based Development |
| --- | --- | --- | --- |
| **Long-lived branches** | `main` and `develop` | `main` only | `main` (trunk) only |
| **Typical feature branch life** | Days to weeks | Hours to days | Hours (or none) |
| **Release mechanism** | Release branches, tags | Deploy from `main` | Deploy from trunk or short release branches |
| **Hotfix path** | Dedicated `hotfix/*` branches | Same as any change | Fix forward on trunk, cherry-pick to release |
| **Supports multiple supported versions** | Yes, natural fit | Poorly | With release branches |
| **CI/CD maturity required** | Low to moderate | Moderate to high | High |
| **Merge conflict exposure** | High | Low to moderate | Lowest |
| **Process overhead** | High | Low | Low (but requires discipline) |
| **Feature flags needed** | Rarely | Sometimes | Usually |

```mermaid
flowchart LR
    A[Git Flow<br/>Long-lived, structured,<br/>release-driven] --> B[GitHub Flow<br/>Short-lived branches,<br/>PR-driven deploys] --> C[Trunk Based Development<br/>Continuous integration,<br/>feature flags]
    A -. more isolation, more ceremony .-> A
    C -. less isolation, more automation .-> C
```

---

### Git Flow

#### Concept

Git Flow is a branching model introduced by Vincent Driessen in 2010. It defines a strict set of branch types with specific roles. It was designed for software with **explicit, versioned releases** and scheduled release cycles.

#### Branch Types

| Branch | Lifetime | Branches from | Merges into | Purpose |
| --- | --- | --- | --- | --- |
| `main` | Permanent | None | None | Always reflects production-released code; each commit is tagged with a version |
| `develop` | Permanent | `main` | `release/*` | Integration branch for the next release |
| `feature/*` | Temporary | `develop` | `develop` | Development of one feature |
| `release/*` | Temporary | `develop` | `main` and `develop` | Stabilization, versioning, and last-minute fixes before release |
| `hotfix/*` | Temporary | `main` | `main` and `develop` | Urgent production fixes |

#### Workflow Diagram

```mermaid
gitGraph
    commit id: "v1.0" tag: "v1.0"
    branch develop
    checkout develop
    commit id: "dev-1"
    branch feature/lidar-driver
    checkout feature/lidar-driver
    commit id: "lidar-1"
    commit id: "lidar-2"
    checkout develop
    merge feature/lidar-driver
    branch release/1.1
    checkout release/1.1
    commit id: "bump-version"
    commit id: "stabilize"
    checkout main
    merge release/1.1 tag: "v1.1"
    checkout develop
    merge release/1.1
    checkout main
    branch hotfix/1.1.1
    checkout hotfix/1.1.1
    commit id: "safety-patch"
    checkout main
    merge hotfix/1.1.1 tag: "v1.1.1"
    checkout develop
    merge hotfix/1.1.1
```

#### Command Walkthrough

**Example**

```bash
# Initial setup: create develop from main
git switch main
git switch -c develop
git push -u origin develop

# Start a feature
git switch develop
git switch -c feature/lidar-driver
# ...commit work...
git push -u origin feature/lidar-driver

# Finish the feature (merge with --no-ff to preserve the branch topology)
git switch develop
git merge --no-ff feature/lidar-driver
git branch -d feature/lidar-driver
git push origin develop

# Start a release
git switch -c release/1.1 develop
# bump version files, update changelog, fix release-blocking bugs only

# Finish the release
git switch main
git merge --no-ff release/1.1
git tag -a v1.1 -m "Release 1.1"
git switch develop
git merge --no-ff release/1.1
git branch -d release/1.1
git push origin main develop --tags

# Hotfix
git switch -c hotfix/1.1.1 main
# ...fix, bump patch version...
git switch main
git merge --no-ff hotfix/1.1.1
git tag -a v1.1.1 -m "Hotfix 1.1.1"
git switch develop
git merge --no-ff hotfix/1.1.1
git branch -d hotfix/1.1.1
git push origin main develop --tags
```

The `git-flow` extension (and the maintained `git-flow-avh` fork) wraps these steps in commands like `git flow feature start <name>`. Availability and maintenance status of the tooling varies **[Unverified: current maintenance status of specific git-flow tool forks]**.

#### Strengths

- Clear, well-documented roles for every branch, which reduces ambiguity in large teams.
- Natural support for **maintaining multiple released versions** in parallel (for example, firmware v1.x for legacy hardware and v2.x for the new revision).
- Release branches isolate stabilization from new feature work, which suits formal QA, certification, and hardware validation windows.
- `main` history maps cleanly onto release tags, giving strong traceability, which supports audit needs.

#### Weaknesses

- **Integration delay**: features may sit on branches for weeks, then merge with large, conflict-prone changes.
- **Ceremony overhead**: many merge steps, and the double-merge for releases and hotfixes is easy to get wrong.
- Poor fit for **continuous delivery**, because releases are treated as events rather than a continuous flow.
- `develop` can become a permanently unstable integration branch if feature quality is not gated.
- The original author has since noted that the model is not appropriate for web applications with continuous delivery, and suggested simpler workflows for that case **[Unverified: exact wording and date of the author's later note]**.

#### Robotics and Automation Fit

Git Flow can be reasonable when:

- Firmware is shipped as discrete versioned images to devices in the field.
- Multiple hardware revisions require long-term maintenance branches.
- A formal validation phase (safety review, HIL regression, regulatory documentation) gates each release.

It fits poorly for cloud services, internal tooling, or simulation code that deploys continuously.

---

### GitHub Flow

#### Concept

GitHub Flow is a lightweight, pull-request-centered workflow built around a single long-lived branch, `main`, which is expected to be **always deployable**. All work happens on short-lived topic branches that merge back via reviewed pull requests.

#### The Six Steps

1. **Branch**: create a descriptively named branch from `main`.
2. **Commit**: make small, focused commits.
3. **Open a pull request**: start review early, even as a draft.
4. **Review and discuss**: teammates comment, request changes, and approve.
5. **Verify**: CI checks must pass. Optionally deploy the branch to a staging environment first.
6. **Merge and deploy**: merge to `main`, then deploy (often automatically) and delete the branch.

```mermaid
flowchart LR
    M1[main] --> B[Create branch<br/>feature/gripper-limit]
    B --> C[Commit changes]
    C --> PR[Open Pull Request]
    PR --> R{Review + CI<br/>pass?}
    R -- No --> C
    R -- Yes --> S[Optional: deploy to staging<br/>or run HIL tests]
    S --> MG[Merge to main]
    MG --> D[Deploy from main]
    D --> DEL[Delete branch]
```

#### Command Walkthrough

**Example**

```bash
# 1. Branch from an up-to-date main
git switch main
git pull --ff-only origin main
git switch -c fix/gripper-force-limit

# 2. Commit
git add -p
git commit -m "fix(gripper): clamp closing force to configured limit"

# 3. Push and open a PR
git push -u origin fix/gripper-force-limit
gh pr create --fill --draft       # GitHub CLI; optional

# 4-5. Review, CI, iterate with additional commits
git commit -am "test(gripper): add limit boundary cases"
git push

# 6. Merge (via UI, or CLI), then clean up
gh pr merge --squash --delete-branch
git switch main
git pull --ff-only origin main
```

#### Merge Method Options

| Method | Result | Trade-off |
| --- | --- | --- |
| **Merge commit** | Preserves all branch commits plus a merge commit | Accurate history, noisier graph |
| **Squash and merge** | One commit per PR on `main` | Clean history, loses granular commits |
| **Rebase and merge** | Replays commits linearly onto `main` | Linear history, rewrites commit hashes |

#### Branch Naming Conventions

```text
feature/<short-description>     feature/ros2-nav-costmap
fix/<short-description>         fix/serial-timeout-handling
chore/<short-description>       chore/update-ci-image
docs/<short-description>        docs/calibration-guide
<ticket>-<short-description>    ROBO-214-force-limited-close
```

#### Repository Protections

GitHub Flow depends on automated safeguards. Typical branch protection rules on `main`:

- Require pull requests before merging.
- Require a minimum number of approving reviews.
- Require status checks (build, unit tests, linters) to pass.
- Require branches to be up to date before merging.
- Restrict force pushes and deletions.
- Optionally require signed commits and code-owner review for safety-critical paths (via a `CODEOWNERS` file).

**Example**: `CODEOWNERS`

```text
# Safety-critical motion limits require review from the safety team
/src/safety/        @org/safety-reviewers
/config/limits/     @org/safety-reviewers
*.launch.py         @org/integration-team
```

#### Strengths

- Minimal concepts to learn: one permanent branch, everything else temporary.
- Fits continuous delivery. Each merged PR can be a release candidate.
- The PR is a natural unit of review, discussion, and CI validation.
- Short branch lifetimes keep merge conflicts modest.

#### Weaknesses

- Assumes `main` can be deployed at any time. That requires reliable automated tests.
- No built-in model for **maintaining multiple released versions** or long-term support branches. Teams typically improvise release branches when needed.
- Large or long-running features still need a plan, such as feature flags or incremental PRs.
- Review latency becomes the bottleneck if PRs wait days for approval.

#### Robotics and Automation Fit

GitHub Flow suits:

- ROS packages, simulation environments, tooling, and dashboards deployed continuously.
- Teams with dependable CI, including simulation-based integration tests.
- Fleets that support over-the-air (OTA) updates with staged rollout.

When physical testing is scarce, teams often run a subset of automated checks on every PR and schedule slower HIL suites on merge or nightly **[Inference]**.

---

### Trunk Based Development

#### Concept

**Trunk Based Development (TBD)** is a practice in which developers integrate small, frequent changes into a single shared branch, the **trunk**, typically many times per day. Branches, when used, live for a very short time. Long-lived feature branches are avoided entirely. TBD is closely associated with high-performing continuous integration and delivery practices, and it is documented at trunkbaseddevelopment.com.

#### Two Common Variants

| Variant | Description | Best for |
| --- | --- | --- |
| **Direct-to-trunk** | Developers commit directly to trunk (often pair or mob programming, with strong pre-commit checks) | Small, highly collaborative teams |
| **Short-lived feature branches** | Branches live under roughly one to two days and merge via lightweight PR review | Larger teams, or where review is required |

The exact duration threshold for "short-lived" varies by source and team, so treat the numbers as guidance rather than a rule **[Unverified: precise canonical threshold]**.

#### Core Practices

1. **Small batch changes**: commits are small enough to review in minutes.
2. **Keep trunk green**: broken builds are fixed or reverted immediately, before other work.
3. **Feature flags**: incomplete work is merged but hidden behind a flag.
4. **Branch by abstraction**: large refactors are performed incrementally behind an abstraction layer.
5. **Comprehensive automated testing**: fast unit tests on every commit, broader suites in the pipeline.
6. **Pre-integration checks**: local build and tests, plus CI gating, before merge.
7. **Release from trunk**: releases are cut from trunk or from short-lived release branches.

```mermaid
gitGraph
    commit id: "t1"
    commit id: "t2"
    branch short-lived-1
    checkout short-lived-1
    commit id: "small change"
    checkout main
    merge short-lived-1
    commit id: "t3"
    branch short-lived-2
    checkout short-lived-2
    commit id: "small change"
    checkout main
    merge short-lived-2
    commit id: "t4"
    branch release/2.3
    checkout release/2.3
    commit id: "cherry-pick fix"
    checkout main
    commit id: "t5"
```

#### Feature Flags

A feature flag lets incomplete or risky code be merged into trunk while remaining inactive.

**Example**: a runtime flag in a robot control stack (Python)

```python
import os
from dataclasses import dataclass


@dataclass(frozen=True)
class FeatureFlags:
    new_trajectory_planner: bool = False
    adaptive_grasp_force: bool = False

    @classmethod
    def from_env(cls) -> "FeatureFlags":
        def flag(name: str) -> bool:
            return os.getenv(name, "false").lower() in {"1", "true", "yes"}

        return cls(
            new_trajectory_planner=flag("FF_NEW_TRAJECTORY_PLANNER"),
            adaptive_grasp_force=flag("FF_ADAPTIVE_GRASP_FORCE"),
        )


def plan_motion(start, goal, flags: FeatureFlags):
    if flags.new_trajectory_planner:
        return plan_with_new_planner(start, goal)   # in development, merged but dark
    return plan_with_legacy_planner(start, goal)    # stable path
```

**Key Points**

- Flags decouple **deployment** (code reaches the robot) from **release** (behavior is enabled).
- Flags carry a maintenance cost, so remove them once the feature is fully rolled out.
- For safety-critical behavior, define who may toggle flags in production, and test both flag states. Untested flag combinations grow exponentially with the number of flags: $2^{n}$ combinations for $n$ independent boolean flags.

#### Branch by Abstraction

For a large replacement (for example, swapping a motion-planning library):

```mermaid
flowchart TD
    A[1. Introduce abstraction interface<br/>over existing implementation] --> B[2. Route all callers<br/>through the interface]
    B --> C[3. Build new implementation<br/>behind the interface, disabled]
    C --> D[4. Enable new implementation<br/>via flag for a subset of runs]
    D --> E[5. Make new implementation default]
    E --> F[6. Delete old implementation<br/>and the flag]
```

Every step is a small, mergeable change that leaves trunk releasable.

#### Release Handling in TBD

Two common approaches:

**1. Release from trunk.** Deploy the trunk at a chosen commit and tag it.

```bash
git tag -a v2.3.0 -m "Release 2.3.0" <trunk-commit>
git push origin v2.3.0
```

**2. Short-lived release branches.** Cut a branch from trunk at release time. Fixes land on trunk first and are **cherry-picked** to the release branch ("fix forward, then backport"), so fixes are never lost from trunk.

```bash
git switch -c release/2.3 <trunk-commit>
git push -u origin release/2.3

# Fix lands on trunk first...
git switch main
git commit -m "fix: correct encoder overflow"
# ...then is backported
git switch release/2.3
git cherry-pick -x <fix-commit-hash>
git tag -a v2.3.1 -m "Release 2.3.1"
```

The `-x` flag records the original commit hash in the message, which preserves traceability.

#### Strengths

- Minimal integration delay, so conflicts are small and resolved while context is fresh.
- Encourages small changes, which are easier to review, test, and revert.
- Strong alignment with CI/CD and frequent-release practices.
- Simple branch topology.

#### Weaknesses

- Demands **strong automated testing** and a fast build pipeline. Without them, a broken trunk blocks everyone.
- Requires cultural discipline: fixing a red build takes priority over new work.
- Feature-flag management adds complexity.
- Physical-system testing (HIL) is often slower than the pace of integration, so teams need tiered testing **[Inference]**.

#### Robotics and Automation Fit

TBD can work well when:

- Simulation and software-in-the-loop (SIL) tests cover most behavior and run quickly.
- A monorepo hosts multiple packages that must remain compatible with each other.
- Teams want to avoid integration surprises between perception, planning, and control components.

For hardware-bound firmware, teams commonly combine TBD on the trunk with **release branches** for stabilizing versions sent to hardware validation.

---

### Choosing a Strategy

#### Decision Factors

| Question | Leans toward |
| --- | --- |
| Do you support several released versions simultaneously? | Git Flow or TBD with release branches |
| Do you deploy continuously to a single production environment? | GitHub Flow or TBD |
| Is automated test coverage strong and fast? | TBD or GitHub Flow |
| Is automated testing weak or manual QA is a large gate? | Git Flow (with a plan to improve testing) |
| Is a formal, documented release and validation phase required? | Git Flow or release-branch variants |
| Is the team small and co-located? | TBD (direct-to-trunk possible) |
| Are contributors external or untrusted? | GitHub Flow with forks and PRs |
| Are feature flags feasible in your architecture? | TBD |

```mermaid
flowchart TD
    Q1{Multiple released versions<br/>maintained long-term?}
    Q1 -- Yes --> GF[Git Flow or<br/>TBD + release branches]
    Q1 -- No --> Q2{Strong, fast automated<br/>testing and CI?}
    Q2 -- No --> GF2[GitHub Flow<br/>while improving test automation]
    Q2 -- Yes --> Q3{Team comfortable with<br/>feature flags and small commits?}
    Q3 -- Yes --> TBD[Trunk Based Development]
    Q3 -- No --> GHF[GitHub Flow]
```

#### Hybrid Approaches

Real teams often blend models:

| Hybrid | Description |
| --- | --- |
| **GitHub Flow plus release branches** | PR-driven development on `main`, with `release/x.y` branches for supported versions |
| **TBD plus release branches** | Trunk for development, short-lived release branches for hardware validation |
| **GitLab Flow** | Environment branches (`staging`, `production`) or release branches layered on a mainline model |
| **Release Flow** | Trunk plus short-lived release branches with cherry-picked fixes, used at large scale in some organizations **[Unverified: specific adoption details]** |

---

### Implementation Practices Shared by All Strategies

#### Semantic Versioning and Tagging

Use **semantic versioning** (`MAJOR.MINOR.PATCH`) to communicate change impact:

| Increment | When |
| --- | --- |
| MAJOR | Incompatible API or interface changes (e.g., message definitions, wire protocols) |
| MINOR | Backward-compatible functionality |
| PATCH | Backward-compatible bug fixes |

```bash
git tag -a v1.4.2 -m "Release 1.4.2"
git push origin v1.4.2
```

#### CI Pipeline Aligned to Branch Events

**Example**: GitHub Actions workflow with tiered testing

```yaml
name: ci

on:
  pull_request:
    branches: [main]
  push:
    branches: [main]
    tags: ["v*"]

jobs:
  fast-checks:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - name: Lint
        run: ./scripts/lint.sh
      - name: Unit tests
        run: ./scripts/unit_tests.sh

  simulation-tests:
    needs: fast-checks
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - name: Simulation integration tests
        run: ./scripts/sim_integration.sh

  hil-tests:
    # Scarce hardware rig: run only after merge to main or on release tags
    if: github.event_name == 'push'
    needs: simulation-tests
    runs-on: [self-hosted, hil-rig]
    steps:
      - uses: actions/checkout@v4
      - name: Hardware-in-the-loop smoke test
        run: ./scripts/hil_smoke.sh
```

Action versions and runner labels shown here are illustrative, so verify them against current documentation before use.

#### Pull Request Hygiene

| Practice | Rationale |
| --- | --- |
| Keep PRs small (a common guideline is a few hundred changed lines or fewer) | Faster, more accurate review |
| Use draft PRs for early feedback | Surfaces design problems sooner |
| Use a PR template with a test-evidence checklist | Consistent quality and traceability |
| Set review SLAs (for example, first response within one business day) | Prevents review latency from becoming the bottleneck |
| Link changes to tickets or requirements | Traceability, valuable for safety and compliance |

**Example**: PR template

```markdown
## Summary
<!-- What changed and why -->

## Testing
- [ ] Unit tests added or updated
- [ ] Simulation test run (link)
- [ ] HIL test run, if hardware behavior is affected (link)

## Safety Impact
- [ ] No change to safety-relevant limits or interlocks
- [ ] Safety-relevant change: reviewed by @org/safety-reviewers

## Related
Refs: ROBO-000
```

#### Handling Long-Running Work Without Long-Lived Branches

| Technique | Use when |
| --- | --- |
| Feature flags | Incomplete behavior must be merged but hidden |
| Branch by abstraction | Replacing a subsystem incrementally |
| Stacked PRs | A large feature is split into a chain of small, reviewable PRs |
| Keystone interface | The user-facing switch is added last, after the supporting code has landed |

#### Keeping a Branch Current

```bash
# Rebase your own private topic branch onto the latest main
git fetch origin
git rebase origin/main

# Or merge main into the branch if others share it
git fetch origin
git merge origin/main

# Safely update a rebased remote branch
git push --force-with-lease
```

Rebasing rewrites commit hashes, so limit it to branches that only you use.

#### Recovering from a Bad Merge on Trunk

```bash
# Revert a normal commit
git revert <commit>

# Revert a merge commit (choose the mainline parent, usually 1)
git revert -m 1 <merge-commit>
```

Reverting a merge commit tells Git that the merge's changes are undone. Re-merging that same branch later requires "reverting the revert" first, otherwise Git may skip those changes. Prefer a fast revert to restore a green trunk, then fix forward.

---

### Metrics for Evaluating a Strategy

The DORA research program identified four delivery metrics widely used to assess software delivery performance:

| Metric | Meaning |
| --- | --- |
| **Deployment frequency** | How often changes reach production |
| **Lead time for changes** | Time from commit to running in production |
| **Change failure rate** | Fraction of deployments causing incidents or rollbacks |
| **Time to restore service** | How quickly failures are recovered |

Branch-related indicators worth tracking:

| Indicator | Warning sign |
| --- | --- |
| Median branch lifetime | Growing steadily |
| PR size (lines changed) | Consistently very large |
| Time from PR open to merge | Review latency dominates lead time |
| Merge conflict frequency | Rising over time |
| Time trunk spends red | Frequent or prolonged breakage |

Observed correlations between short-lived branches and better delivery performance are reported in industry research, but causation depends on the surrounding practices such as test automation and team culture **[Inference]**.

---

### Common Pitfalls

| Pitfall | Cause | Mitigation |
| --- | --- | --- |
| **Long-lived feature branches** | Fear of merging incomplete work | Feature flags, smaller slices, branch by abstraction |
| **`develop` becomes unstable** | Weak gating on feature merges | Require CI on merges into `develop`, or move to a lighter strategy |
| **Forgotten back-merge of hotfix** | Manual double-merge in Git Flow | Automate back-merges or add a CI check for divergence |
| **Red trunk ignored** | Cultural tolerance for failing builds | Auto-revert policy and a "stop the line" norm |
| **Flag sprawl** | Flags never removed | Track owner and expiry date per flag; clean up regularly |
| **Review bottleneck** | Too few reviewers, oversized PRs | Small PRs, CODEOWNERS, review SLAs |
| **Strategy mismatch** | Copying a strategy from a different context | Re-evaluate against release model and test maturity |
| **Untested flag combinations** | Many independent flags | Limit concurrent flags; test critical combinations |
| **Bypassing protections** | Admin overrides on `main` | Apply rules to administrators; audit exceptions |

---

### Migration Guidance

#### From Git Flow to Simpler Flows

```mermaid
flowchart LR
    S1[1. Improve automated tests<br/>and CI reliability] --> S2[2. Shorten feature branches;<br/>merge to develop at least daily]
    S2 --> S3[3. Introduce feature flags<br/>for incomplete work]
    S3 --> S4[4. Retire develop;<br/>merge PRs directly into main]
    S4 --> S5[5. Keep release branches<br/>only where versions are supported]
```

Migrating incrementally lowers risk. Investing in test automation first is the key enabler, since removing the `develop` buffer without adequate testing exposes production to instability.

#### Team Agreement Checklist

- Define the permanent branches and their protection rules.
- Define maximum branch lifetime and PR size guidelines.
- Define the merge method (merge, squash, or rebase) and the reason for it.
- Define the release and hotfix procedures, including who approves them.
- Define tagging and versioning conventions.
- Define the policy for broken builds on the main branch.
- Document the strategy in `CONTRIBUTING.md` so it is discoverable.

---

### Conclusion

Git Flow, GitHub Flow, and Trunk Based Development represent different points on a trade-off between **isolation** and **integration speed**. Git Flow provides structure for versioned, multi-release products at the cost of process overhead and delayed integration. GitHub Flow offers a simple, pull-request-driven model suited to continuous deployment. Trunk Based Development pushes integration frequency to its limit and relies on feature flags and strong automation to keep a single mainline releasable. In robotics and automation, the physical constraints of hardware validation and field deployment often lead to hybrids, such as trunk-based development combined with release branches. The most reliable guide for choosing is the team's release model, test automation maturity, and tolerance for integration risk, and the strategy should be revisited as those factors change.

**Related Topics**

- Pull request and code review practices
- Feature flag design and lifecycle management
- Continuous integration pipeline design
- Continuous delivery and deployment strategies (canary, blue-green, staged OTA rollout)
- Semantic versioning and release management
- Monorepo versus multi-repo strategies
- Merge conflict resolution and `rerere`
- Hardware-in-the-loop and simulation-based test strategies
- Branch protection, CODEOWNERS, and signed commits
- DORA metrics and delivery performance measurement