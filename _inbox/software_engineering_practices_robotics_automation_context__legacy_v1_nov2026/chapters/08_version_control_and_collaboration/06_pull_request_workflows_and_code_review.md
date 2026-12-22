## Pull Request Workflows and Code Review


### Overview

A **pull request (PR)**, called a **merge request (MR)** on GitLab, is a hosted proposal to merge one branch into another. It bundles a set of commits with a discussion thread, automated check results, and an approval state. **Code review** is the human (and increasingly automated) examination of a proposed change before it is integrated. Together they form the main quality gate in most collaborative software teams.

In robotics and automation, the review stage carries extra weight. A defective change can move a physical actuator, disable an interlock, mis-scale a sensor calibration, or brick a fleet of devices during an over-the-air update. Reviews therefore serve several purposes at once: catching defects, spreading knowledge, enforcing safety and coding standards, and producing traceable evidence of who approved what.

**Key Points**

- A PR is a **unit of change, discussion, verification, and audit record**, not just a merge mechanism.
- Effective review depends on **small changes, fast turnaround, clear ownership, and automated checks that handle the mechanical work**, so humans can focus on design, correctness, and safety.
- Review does not replace testing. Its strongest contributions are design feedback, knowledge sharing, and catching issues tests cannot see (naming, architecture, missing requirements, unsafe assumptions).
- Platform features, limits, and defaults differ across GitHub, GitLab, Bitbucket, and Gerrit, and change over time, so verify current behavior **[Unverified: platform-specific feature availability]**.

---

### Foundational Concepts

#### Refresher: Branching Strategy

A **branching strategy** is a team agreement on how branches are created, integrated, and released. PR workflows typically sit on top of short-lived topic branches merged into a protected mainline (as in GitHub Flow or trunk-based development with short-lived branches).

#### Refresher: Continuous Integration (CI)

**Continuous Integration** is the practice of automatically building and testing every proposed change. In a PR workflow, CI results appear on the PR as **status checks** that can be required before merging.

#### Terminology

| Term | Meaning |
| --- | --- |
| **Author** | Person who opens the PR |
| **Reviewer** | Person asked to evaluate the change |
| **Approver** | Reviewer whose approval counts toward merge requirements |
| **Draft PR** | PR marked not ready for formal review, used for early feedback |
| **Status check** | Automated result (build, test, lint) attached to the PR |
| **Branch protection** | Repository rules that restrict how a branch can be changed |
| **CODEOWNERS** | File mapping paths to required reviewers |
| **Merge queue** | Service that serializes merges and re-tests them against the latest target branch |
| **Stacked PRs** | A chain of dependent PRs, each small and reviewable on its own |
| **Nit** | Minor, non-blocking style comment |
| **LGTM** | "Looks good to me", shorthand for approval |
| **Reviewer fatigue** | Declining review quality caused by excessive or oversized review load |

---

### The Pull Request Lifecycle

```mermaid
flowchart TD
    A[Create topic branch] --> B[Commit small, focused changes]
    B --> C[Self-review the diff]
    C --> D[Open PR, draft or ready]
    D --> E[Automated checks run<br/>build, tests, lint, security]
    E -->|Fail| B
    E -->|Pass| F[Reviewers assigned<br/>manually or via CODEOWNERS]
    F --> G[Review and discussion]
    G -->|Changes requested| B
    G -->|Approved| H{Merge requirements met?}
    H -->|No| G
    H -->|Yes| I[Merge<br/>directly or via merge queue]
    I --> J[Post-merge CI and deploy]
    J --> K[Delete branch, close linked tickets]
```

#### Stage-by-Stage

| Stage | Author's responsibility | Reviewer's responsibility |
| --- | --- | --- |
| **Prepare** | Keep the change small, single-purpose, and rebased or merged with the target | None yet |
| **Self-review** | Read your own diff as a reviewer would, and remove debug code | None yet |
| **Open** | Write a clear description, link tickets, attach test evidence | Acknowledge assignment promptly |
| **Verify** | Fix failing checks before requesting review | Avoid reviewing while checks are red, unless the failure is the topic |
| **Review** | Respond to every comment, and explain or change | Give specific, actionable, respectful feedback |
| **Approve** | Resolve threads, re-request review after major changes | Approve only what you understand and accept responsibility for |
| **Merge** | Confirm requirements are met, choose the merge method | Stay available for post-merge questions |
| **Follow up** | Monitor deployment, and revert quickly if needed | Report issues found after merge |

---

### Preparing a Good Pull Request

#### Size and Scope

Smaller changes are reviewed faster and more accurately. Industry guidance commonly suggests keeping PRs to a few hundred changed lines or fewer, but the right size depends on context **[Inference]**. A useful mental model is that review quality degrades as change size grows, so reviewers skim large diffs rather than inspect them.

| PR type | Guideline |
| --- | --- |
| Feature | Split into vertical slices, each independently reviewable and mergeable |
| Refactor | Separate mechanical refactors (renames, moves) from behavior changes |
| Bug fix | Include a regression test in the same PR |
| Dependency bump | Keep separate, with a changelog summary |
| Generated code | Isolate in its own commit or PR, and describe the generator command |
| Formatting-only | Never mix with logic changes |

#### Commit Hygiene

```text
feat(gripper): add force-limited close command

Limit closing force to a configurable threshold to avoid damaging
fragile parts. Threshold defaults to 40 N and is read from gripper.yaml.

Refs: ROBO-214
```

- Use an imperative subject line of about 50 characters, a blank line, then a body explaining **why**.
- Make commits atomic, so each one builds and passes tests where practical. This helps `git bisect` and per-commit review.
- Use interactive rebase to tidy a private branch before requesting review.

```bash
git fetch origin
git rebase -i origin/main       # squash fixups, reword messages (private branches only)
git push --force-with-lease     # safely update your own branch
```

#### Writing the Description

A description should let a reviewer understand the change without reading code first.

**Example**: PR template (`.github/pull_request_template.md`)

```markdown
## Summary
<!-- What changed and why. Link the ticket. -->

## Approach
<!-- Key design decisions and alternatives considered. -->

## How it was tested
- [ ] Unit tests added or updated
- [ ] Simulation run (link or log)
- [ ] Hardware-in-the-loop run, if hardware behavior is affected (link)

## Risk and rollback
<!-- Blast radius, feature flag, how to revert. -->

## Safety impact
- [ ] No change to safety-relevant limits, interlocks, or watchdogs
- [ ] Safety-relevant change: @org/safety-reviewers requested

## Screenshots, plots, or logs
<!-- Before/after evidence for behavior, UI, or performance changes. -->

Refs: ROBO-000
```

Templates make expectations explicit and produce consistent evidence. Keep them short, or authors will ignore them.

#### Draft PRs and Early Feedback

Open a **draft PR** as soon as there is something worth discussing. Ask specific questions ("Is this interface the right abstraction?") rather than requesting a general review. Early design feedback is cheaper than late rework.

---

### Automating the Mechanical Work

Automation should catch everything a machine can, so human attention goes to judgment calls.

| Check | Purpose | Example tools |
| --- | --- | --- |
| **Formatting** | Remove style debates | `clang-format`, `black`, `ruff format`, `rustfmt`, `prettier` |
| **Linting and static analysis** | Catch bug patterns | `clang-tidy`, `cppcheck`, `ruff`, `pylint`, `clippy`, `ament_lint` for ROS 2 |
| **Unit tests** | Verify local behavior | `gtest`, `pytest`, `cargo test`, `colcon test` |
| **Simulation and integration tests** | Verify system behavior | Gazebo, Isaac Sim, `launch_testing` **[Unverified: tool fit per project]** |
| **Hardware-in-the-loop (HIL)** | Verify on real hardware | Self-hosted runners on lab rigs |
| **Coverage and mutation checks** | Reveal untested code | `gcov`, `lcov`, `coverage.py` |
| **Security scanning** | Find vulnerable dependencies and secrets | Dependabot, `gitleaks`, `trivy`, CodeQL |
| **License compliance** | Prevent incompatible licenses | `scancode`, `licensee`, `reuse` |
| **Commit message and PR title lint** | Enforce conventions | `commitlint` |
| **Binary and size guards** | Prevent large-file accidents | Custom CI check |

**Example**: tiered CI for PRs

```yaml
name: pr-checks

on:
  pull_request:
    branches: [main]

concurrency:
  group: pr-${{ github.event.pull_request.number }}
  cancel-in-progress: true

jobs:
  fast:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - name: Format check
        run: ./scripts/check_format.sh
      - name: Lint
        run: ./scripts/lint.sh
      - name: Unit tests
        run: ./scripts/unit_tests.sh

  simulation:
    needs: fast
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - name: Simulation integration tests
        run: ./scripts/sim_integration.sh

  hil:
    # Scarce hardware: run only when labeled, or after approval
    if: contains(github.event.pull_request.labels.*.name, 'run-hil')
    needs: simulation
    runs-on: [self-hosted, hil-rig]
    steps:
      - uses: actions/checkout@v4
      - name: HIL smoke test
        run: ./scripts/hil_smoke.sh
```

Action versions and runner labels are illustrative, so verify them against current documentation. Self-hosted runners that execute untrusted PR code are a security risk. Restrict them to trusted contributors or ephemeral, isolated environments.

**Example**: `pre-commit` configuration for local checks

```yaml
repos:
  - repo: https://github.com/pre-commit/pre-commit-hooks
    rev: v4.6.0
    hooks:
      - id: check-added-large-files
        args: ["--maxkb=5000"]
      - id: check-yaml
      - id: end-of-file-fixer
      - id: trailing-whitespace
  - repo: https://github.com/astral-sh/ruff-pre-commit
    rev: v0.6.0
    hooks:
      - id: ruff
      - id: ruff-format
```

Hook revisions shown are illustrative. Pin to current releases.

---

### Repository Protections and Ownership

#### Branch Protection Rules

| Rule | Effect |
| --- | --- |
| Require pull requests before merging | No direct pushes to the protected branch |
| Require N approving reviews | Minimum human sign-off |
| Dismiss stale approvals on new commits | Forces re-review after significant changes |
| Require review from code owners | Domain experts must approve their areas |
| Require status checks to pass | CI gates the merge |
| Require branches to be up to date | Prevents merging a change tested against an outdated base |
| Require linear history | Enforces squash or rebase merges |
| Require signed commits | Establishes commit provenance |
| Restrict force pushes and deletions | Protects history |
| Apply rules to administrators | Avoids silent bypass |
| Require conversation resolution | All threads closed before merge |

#### CODEOWNERS

**Example**

```text
# Default owners
*                                @org/core-maintainers

# Safety-critical motion limits and interlocks
/src/safety/                     @org/safety-reviewers
/config/limits/                  @org/safety-reviewers

# Message and interface definitions affect every team
/interfaces/                     @org/architecture-board

# Firmware
/firmware/                       @org/firmware-team

# CI and release infrastructure
/.github/workflows/              @org/platform-team
```

`CODEOWNERS` routes reviews automatically and can require approval from the responsible group. Later, more specific patterns generally override earlier ones. Keep it current, because stale ownership creates bottlenecks or false assurance.

#### Merge Queues

A **merge queue** tests each PR against the latest target branch plus PRs ahead of it in the queue, then merges only on success. It prevents the "green individually, red together" problem when many PRs land concurrently.

```mermaid
sequenceDiagram
    participant A as PR A (approved)
    participant B as PR B (approved)
    participant Q as Merge queue
    participant M as main
    A->>Q: enqueue
    B->>Q: enqueue
    Q->>Q: test A on top of main
    Q->>M: merge A
    Q->>Q: test B on top of main + A
    Q->>M: merge B
    Note over Q: If B fails, it is removed and later PRs are re-tested
```

---

### Merge Methods

| Method | Result on history | Advantages | Disadvantages |
| --- | --- | --- | --- |
| **Merge commit** | Preserves branch commits plus a merge commit | Faithful history, easy to revert as a unit | Noisier graph |
| **Squash and merge** | One commit per PR | Clean linear history, one revert target | Loses granular commits, and blame points to the squash |
| **Rebase and merge** | Commits replayed linearly | Linear history with granular commits | New hashes, intermediate commits may not build or pass tests individually |

Choose one default per repository and document the reason. Squash merges suit teams with messy work-in-progress commits, and rebase merges suit teams with disciplined atomic commits.

---

### Conducting Code Review

#### What to Look For

Review at several levels, from most to least important.

| Level | Questions |
| --- | --- |
| **Design** | Does this solve the right problem? Does it fit the architecture? Is there a simpler approach? |
| **Correctness** | Does the logic do what the description claims? Are edge cases, error paths, and concurrency handled? |
| **Safety and robustness** | What happens on sensor dropout, timeout, invalid input, or partial failure? Are limits, watchdogs, and fail-safe states preserved? |
| **Tests** | Do tests cover the behavior and failure modes? Would they fail if the code were broken? |
| **Readability and maintainability** | Are names clear? Is complexity justified? Are comments explaining *why*? |
| **Performance** | Any hot-path allocations, blocking calls in real-time loops, or unbounded growth? |
| **Security** | Input validation, secrets handling, authentication, unsafe deserialization, injection risks |
| **Compatibility** | Message or API changes: backward compatible? Migration path? Versioning? |
| **Documentation and operations** | Updated docs, changelog, configuration, monitoring, rollback plan |
| **Style** | Handled by automation where possible |

#### Robotics-Specific Review Checklist

- **Units and frames**: Are units explicit (meters versus millimeters, radians versus degrees)? Are coordinate frames and transforms named and documented?
- **Timing**: Are timestamps, clocks (simulation versus wall time), and rates handled correctly? Is anything blocking inside a real-time or control loop?
- **Numerical safety**: Division by zero, NaN and infinity propagation, integer overflow, angle wraparound, floating-point comparison.
- **Limits and saturation**: Are velocity, force, torque, and workspace limits enforced at the lowest appropriate layer, and not only by the caller?
- **Failure behavior**: What does the system do on communication loss, stale data, or a node crash? Is the safe state defined and tested?
- **Concurrency**: Shared state between callbacks and threads, callback group configuration in ROS 2, lock ordering.
- **Resource use**: Memory allocation in real-time paths, queue depths, QoS settings in ROS 2 topics.
- **Interface changes**: Message, service, and parameter definitions are contracts. Renaming a field breaks consumers, including recorded data.
- **Configuration**: Are default parameter values safe? Can misconfiguration exceed hardware limits?
- **Testability**: Can the change be verified in simulation before it touches hardware?

For safety-relevant code, apply the review rigor required by your applicable standards and internal process. Some domains require independent review or documented verification evidence **[Unverified: specific obligations per standard and safety integrity level]**.

#### How to Give Feedback

| Practice | Example |
| --- | --- |
| **Comment on the code, not the person** | "This loop can block the control thread" instead of "You blocked the control thread" |
| **Ask questions to understand intent** | "What happens if `read_encoder()` times out here?" |
| **Explain the reason** | "Prefer `std::chrono` durations here, since raw integers hide the unit" |
| **Label severity** | `blocking:`, `suggestion:`, `nit:`, `question:`, `praise:` |
| **Offer alternatives** | Provide a concrete snippet where helpful |
| **Acknowledge good work** | Point out clever or clean solutions |
| **Batch feedback** | Submit a single review with all comments, and avoid drip-feeding rounds |

**Example**: review comments

```text
blocking: This publishes the velocity command before the limit check, so an
out-of-range value can reach the motor driver on the first cycle. Please clamp
before publish, and add a test for the boundary case.

suggestion: Consider a small `Limits` struct instead of three loose floats,
which would make the units and ownership explicit.

nit: Typo in the log message ("recieved").

question: Is the 50 ms timeout derived from the driver spec, or empirical?
A comment linking the source would help future readers.

praise: Nice use of a state enum here, since it made the transitions easy to follow.
```

**Example**: GitHub suggested change block

```markdown
```suggestion
double clamped = std::clamp(cmd, -max_velocity_, max_velocity_);
```
```

Suggested changes let authors apply a fix with one click, which lowers the cost of small corrections.

#### Receiving Feedback

- Assume good intent, and treat comments as information about how the code reads.
- Respond to every comment, either with a change or a reasoned reply.
- Resolve threads only when the concern is addressed, or agreed to be deferred with a tracking ticket.
- If a discussion exceeds a few exchanges, move it to a call or chat, then summarize the decision in the PR.
- Re-request review after significant changes, since approvals on earlier versions may no longer apply.

#### Resolving Disagreements

```mermaid
flowchart TD
    A[Disagreement in review] --> B{Objective criterion exists?<br/>standard, spec, benchmark, test}
    B -->|Yes| C[Apply the criterion]
    B -->|No| D{Style or preference?}
    D -->|Yes| E[Follow existing project convention<br/>or automate the rule]
    D -->|No| F[Synchronous discussion,<br/>record outcome in the PR]
    F --> G{Still unresolved?}
    G -->|Yes| H[Escalate to designated maintainer<br/>or architecture owner]
    G -->|No| I[Proceed]
    C --> I
    E --> I
    H --> I
```

---

### Review Process Design

#### Roles and Review Depth

Not every change needs the same rigor. A risk-based policy keeps low-risk changes fast and high-risk changes careful.

| Risk tier | Examples | Suggested review |
| --- | --- | --- |
| **Low** | Docs, comments, test-only changes, formatting | One reviewer, automated checks |
| **Standard** | Feature work, non-critical bug fixes | One or two reviewers, one from the owning team |
| **High** | Interfaces, shared libraries, build and CI, dependency upgrades | Code owner plus a second reviewer, and integration evidence |
| **Safety-critical** | Motion limits, interlocks, watchdogs, safety firmware, OTA update logic | Designated safety reviewers, documented test evidence, and possibly independent verification |

Define tiers in `CONTRIBUTING.md`, and encode them in `CODEOWNERS` and branch protection where possible.

#### Review Turnaround

Slow review is one of the largest sources of delay and context-switching cost. Teams commonly set a **first-response expectation** (for example, within one business day) and track it **[Inference]**.

| Practice | Benefit |
| --- | --- |
| Review-time targets or SLAs | Predictable flow |
| Rotating reviewer duty | Spreads load and avoids one bottleneck |
| Small PRs | Faster, higher-quality review |
| Auto-assignment | Removes "who should review this?" delay |
| Time zone-aware handoffs | Keeps distributed teams moving |
| Draft-to-ready discipline | Reviewers spend time only on ready work |

#### Pair Programming and Mob Review as Alternatives

Pair or mob programming performs continuous, synchronous review. Teams using it often keep PRs as the integration and audit mechanism while relying on shorter formal review. It does not eliminate the need for records where compliance requires them.

---

### Advanced Workflows

#### Stacked Pull Requests

A large feature is split into a chain of small PRs, each targeting the previous branch.

```mermaid
gitGraph
    commit id: "main"
    branch pr1-interfaces
    checkout pr1-interfaces
    commit id: "add message defs"
    branch pr2-driver
    checkout pr2-driver
    commit id: "driver uses new msgs"
    branch pr3-planner
    checkout pr3-planner
    commit id: "planner consumes driver"
```

```bash
git switch -c pr1-interfaces main
# ...commit, push, open PR against main...
git switch -c pr2-driver pr1-interfaces
# ...commit, push, open PR against pr1-interfaces...

# After pr1 merges, retarget pr2 and rebase
git rebase --onto main pr1-interfaces pr2-driver
git push --force-with-lease
```

Stacks keep each review small but require care when lower PRs change. Some teams use dedicated tools for managing stacks **[Unverified: current tooling landscape]**.

#### Cross-Repository Changes

When a change spans several repositories (for example, an interface repository and its consumers), coordinate through linked PRs and staged, backward-compatible releases.

| Step | Action |
| --- | --- |
| 1 | Merge a **backward-compatible** interface addition and release it |
| 2 | Open consumer PRs that bump the dependency and adopt the new interface, linked to the interface PR |
| 3 | Run an integration pipeline against the combined versions |
| 4 | After all consumers migrate, remove the deprecated interface in a later change |

#### Hotfix Reviews

Urgent fixes still need review, but with a compressed path.

- Keep the change minimal, and avoid unrelated cleanups.
- Require at least one reviewer, ideally the code owner, even if it is a synchronous walkthrough.
- Run the most relevant tests, including a targeted regression test.
- Follow up with a full post-merge review and root-cause analysis.

#### Reviewing Generated and AI-Assisted Code

Code produced by generators, large refactoring tools, or AI assistants deserves the same scrutiny as handwritten code.

- Review the **generator input and command**, and not only the generated output.
- Confirm tests exercise the behavior, since plausible-looking code can be subtly wrong.
- Verify referenced APIs, parameters, and libraries actually exist in the versions you use.
- Check licensing and provenance policies that apply to your organization.
- The human author remains accountable for understanding and defending every line.

#### Automated Review Assistance

Bots and analysis tools can comment on PRs with lint results, coverage changes, dependency risks, or suggested improvements. Treat them as advisory input, tune them to keep noise low, and avoid letting them replace human judgment on design and safety **[Inference]**.

---

### Metrics and Continuous Improvement

| Metric | What it indicates | Caution |
| --- | --- | --- |
| **Time to first review** | Responsiveness | Do not turn it into a target that encourages rubber-stamping |
| **PR cycle time** (open to merge) | Flow efficiency | Compare trends, not individuals |
| **PR size distribution** | Change granularity | Large PRs correlate with slower, shallower review |
| **Review rounds per PR** | Clarity of requirements or quality of first submission | High counts may signal unclear expectations |
| **Comment density** | Engagement | Not a quality measure by itself |
| **Change failure rate and escaped defects** | Effectiveness of review and testing | Attribute causes carefully |
| **Reviewer load distribution** | Bottlenecks and fatigue | Balance, do not maximize |

Metrics should be used to improve the process, not to rank people. Goodhart's law applies: a measure that becomes a target stops being a good measure.

Hold periodic retrospectives on the review process. Recurring feedback themes are candidates for automation (a linter rule), documentation (a style guide entry), or training.

---

### Documentation and Culture

**Example**: excerpt from `CONTRIBUTING.md`

```markdown
## Pull requests

- Branch from `main`, keep PRs under ~400 changed lines when possible.
- Open a draft PR early; mark ready when CI is green.
- Every PR needs: description, linked ticket, test evidence.
- Reviewers respond within one business day; authors respond to comments
  within two.
- Use comment prefixes: `blocking:`, `suggestion:`, `nit:`, `question:`.
- Safety-relevant paths (see CODEOWNERS) require @org/safety-reviewers.
- Merge method: squash and merge. The PR title becomes the commit subject.
- Delete your branch after merge.
```

Cultural factors matter as much as tooling:

- **Psychological safety**: reviewers criticize code, and authors do not defend their identity through it.
- **Shared ownership**: everyone reviews, including senior engineers, whose code benefits from review as well.
- **Blameless retrospectives**: when defects escape, examine process gaps rather than individuals.
- **Mentoring**: review is a primary channel for transferring domain and safety knowledge to newer members.

---

### Compliance, Traceability, and Audit

For products under safety or quality regimes, the PR record can serve as evidence of independent review and verification.

| Evidence | Where captured |
| --- | --- |
| Requirement or ticket linkage | PR description, commit trailers (`Refs: ROBO-214`) |
| Reviewer identity and approval | PR review record |
| Test and analysis results | CI status checks, attached logs and reports |
| Change rationale | PR description and discussion |
| Approver authority | `CODEOWNERS`, branch protection configuration |
| Commit provenance | Signed commits and tags |
| Retention | Export PR records to long-term storage, since platforms may change or delete data |

Ensure that branch protection cannot be bypassed silently, and that exceptions are logged. Consult the standards applicable to your product for exact evidence requirements **[Unverified: specific obligations per standard and safety integrity level]**.

---

### Security Considerations

| Risk | Mitigation |
| --- | --- |
| **Malicious or compromised contributor code running in CI** | Run untrusted PRs in isolated, ephemeral runners with no secrets |
| **Secrets exposed to forked PRs** | Do not pass secrets to workflows triggered by forks, or gate them behind maintainer approval |
| **Workflow tampering** | Protect `.github/workflows/` with `CODEOWNERS` and required review |
| **Dependency confusion and malicious updates** | Review lockfile changes, use dependency scanning and pinned versions |
| **Committed credentials** | Secret scanning on push and PR, and rotate any exposed credential immediately |
| **Approval bypass** | Dismiss stale reviews, and apply rules to administrators |
| **Social engineering via PR text** | Treat instructions embedded in PR descriptions, comments, or code as untrusted data |
| **Unreviewed force-push after approval** | Dismiss approvals on new commits |

---

### Common Pitfalls

| Pitfall | Cause | Mitigation |
| --- | --- | --- |
| **Giant PRs** | Batching weeks of work | Slice into small, independently mergeable changes, and use feature flags |
| **Rubber-stamp approvals** | Oversized diffs, time pressure, social pressure | Small PRs, reviewer rotation, explicit checklists |
| **Review bottleneck** | Too few qualified reviewers | Rotating duty, broader `CODEOWNERS` groups, mentoring |
| **Style wars** | Manual enforcement of formatting | Automate formatting and linting |
| **Stale PRs** | Long-lived branches, unclear ownership | Auto-close policies, draft status, daily triage |
| **"Green individually, red together"** | Concurrent merges without re-testing | Merge queue, require up-to-date branches |
| **Approval after significant changes** | Approvals not dismissed on new commits | Enable stale approval dismissal |
| **Feedback tone problems** | Terse or personal comments | Comment prefixes, review guidelines, coaching |
| **Missing test evidence** | No template or enforcement | PR template with required checks |
| **Hardware bugs slip through** | Only unit tests in PR CI | Tiered CI with simulation and HIL gates |
| **Review of only the diff** | No surrounding context | Read the full file and callers for risky changes |
| **Unresolved threads at merge** | Weak process enforcement | Require conversation resolution |
| **Forked-PR secret leaks** | Overly permissive workflow triggers | Restrict secrets, isolate runners |
| **Slow feedback loops** | Long CI times | Test tiering, caching, affected-target selection |

---

### Worked Example: A Safety-Relevant Change

**Scenario**

An engineer changes the gripper closing-force limit logic and adds an adaptive force feature. The change touches `/src/safety/` and `/config/limits/`.

**Step 1: Branch and commit**

```bash
git switch -c feat/adaptive-grasp-force main
git add -p
git commit -m "feat(gripper): add adaptive grasp force with hard cap

Adaptive force adjusts within [min_force, max_force]. The hard cap is
enforced in the driver layer regardless of caller input.

Refs: ROBO-301"
git push -u origin feat/adaptive-grasp-force
```

**Step 2: Open the PR with evidence**

```bash
gh pr create --draft --title "feat(gripper): adaptive grasp force with hard cap" \
  --body-file .github/pr_body_ROBO-301.md
```

The description links the ticket, explains that the cap is enforced in the driver, attaches simulation plots showing bounded force under sensor noise, and requests the `run-hil` label.

**Step 3: Automation runs**

Format, lint, and unit tests pass. Simulation tests pass. The `run-hil` label triggers the HIL smoke suite on the lab rig. Results are attached to the PR.

**Step 4: Review**

`CODEOWNERS` automatically requests `@org/safety-reviewers` and `@org/firmware-team`.

```text
blocking (safety): If the force sensor returns NaN, `clamp` propagates NaN in
some implementations. Please reject non-finite readings and fall back to the
minimum safe force. Add a test for NaN and infinity inputs.

question: Is the 30 ms control period guaranteed under load? The adaptive step
assumes a fixed dt. A note or an assertion would help.

suggestion: Move `max_force` into the limits config, and remove the second
hard-coded copy in the driver.
```

**Step 5: Author responds**

The author adds finite-value checks and tests, consolidates the limit into configuration, re-runs simulation and HIL, and pushes new commits. Stale approvals are dismissed, so the reviewers re-approve after checking the changes.

**Step 6: Merge**

All required checks pass, code owners approve, and conversations are resolved. The PR enters the merge queue, is re-tested against the latest `main`, and is merged with squash. The PR title becomes the commit subject, and the ticket link is preserved.

**Step 7: Post-merge**

The nightly integration pipeline runs the full system tests. The team monitors the staged rollout to a subset of the fleet before wider deployment.

**Rationale**

The workflow combines a small, well-described change with automated evidence, risk-based reviewer routing, enforced protections, and staged deployment. The reviewers' NaN finding illustrates why human review complements tests: it identified a failure mode the original tests did not cover. This is one reasonable process and not the only one **[Inference]**.

---

### Conclusion

Pull request workflows turn version control into a collaborative quality process. A PR packages a change with its rationale, verification evidence, discussion, and approval record. Effective practice rests on a few durable ideas: keep changes small and well described, automate everything a machine can check, route reviews to the right owners, protect the mainline with enforced rules, and give feedback that is specific, respectful, and prioritized. In robotics and automation, additional care is warranted because software defects can cause physical consequences. Review checklists should cover units, frames, timing, limits, and failure behavior. Tiered CI should extend from unit tests through simulation to hardware-in-the-loop, and safety-relevant paths should require designated reviewers with documented evidence. Treat the process itself as something to measure, discuss, and improve, and invest as much in review culture as in review tooling.

**Related Topics**

- Branching strategies (Git Flow, GitHub Flow, trunk-based development)
- Continuous integration pipeline design
- Merge queues and trunk health management
- CODEOWNERS, branch protection, and repository governance
- Static analysis and automated code quality gates
- Hardware-in-the-loop and simulation-based testing
- Safety standards and verification evidence for software
- Semantic versioning and release management
- Feature flags and staged rollout strategies
- Software supply chain security and secret scanning
- Engineering metrics (DORA) and developer productivity