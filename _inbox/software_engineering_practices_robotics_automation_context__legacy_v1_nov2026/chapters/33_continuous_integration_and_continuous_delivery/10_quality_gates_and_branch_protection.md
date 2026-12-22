## Quality Gates and Branch Protection


### Overview

A **quality gate** is an automated, pass/fail policy evaluated at a defined point in a delivery pipeline. It decides whether a change may advance (merge, promote, deploy) based on measurable evidence: test results, static-analysis findings, coverage, security scans, performance budgets, review approvals, or hardware-in-the-loop outcomes. **Branch protection** is the repository-level enforcement mechanism that makes those gates binding. It prevents direct pushes, force-pushes, and merges that have not satisfied the required checks and reviews.

Quality gates answer *"is this change good enough to proceed?"* Branch protection answers *"who or what is allowed to bypass that answer?"* Without enforcement, gates are advisory. Without gates, protection rules only check that someone clicked "approve."

In robotics and automation, gates carry extra weight because:

- Defects may produce **physical consequences** (collisions, actuator damage, unsafe motion), and are expensive to reproduce in the field.
- Verification is **multi-tier** (unit, static analysis, simulation, hardware-in-the-loop, staged robot), and the expensive tiers must be scheduled intelligently, not run on every push.
- Many products fall under **safety standards** (ISO 10218, ISO 13849, IEC 61508, ISO 26262) that expect documented, repeatable verification evidence and controlled change management.
- Releases reach **fleets** that are hard to recall, so merge-time and promotion-time controls are the last cheap place to stop a bad change.

**Note:** Feature names, setting labels, API fields, and plan availability vary by platform and change over time. Verify against current documentation before production use. Items tagged [Inference], [Speculation], or [Unverified] are less certain.

---

### Core Concepts Refresher

- **Required status check:** a named CI result that must report success before a protected branch accepts a merge.
- **Protected branch:** a branch (for example `main`, `release/*`) with enforced rules governing pushes, merges, and history rewriting.
- **Pull request (PR) / merge request (MR):** the review-and-verify unit of change that proposes merging one branch into another.
- **Code owners (`CODEOWNERS`):** a file mapping paths to the people or teams whose approval is required for changes to those paths.
- **Merge queue / merge train:** a service that serializes merges and validates each queued change against the *projected* future state of the target branch, not just its own tip.
- **Aggregate (gate) job:** a single CI job that depends on all other jobs and reports one stable status, which branch protection requires.
- **Ruleset:** a newer, layered policy construct on some platforms that can apply rules across many branches, tags, or repositories, with configurable bypass lists.
- **Bypass actor:** a user, team, or app permitted to override a rule, ideally empty or tightly limited.
- **Baseline / new-code gating:** evaluating thresholds only on code changed in the PR, so legacy debt does not block every merge.
- **Ratchet:** a threshold that may only move in the improving direction over time.
- **Signed commits / tags:** cryptographic attestation of authorship, verified by the platform.
- **Environment protection:** deployment-time rules (required reviewers, wait timers, branch restrictions) that gate access to a deployment target or to hardware rigs.

---

### Gate Placement Across the Delivery Lifecycle

```mermaid
flowchart LR
    A[Local: pre-commit hooks] --> B[PR: required checks]
    B --> C[Review: approvals and code owners]
    C --> D[Merge queue: validate on projected main]
    D --> E[Main: extended checks]
    E --> F[Nightly: full SIL and HIL]
    F --> G[Release candidate gate]
    G --> H[Promotion gate: staging to production]
    H --> I[Fleet rollout gates: canary to stable]
    B -. fail .-> X[Blocked]
    C -. fail .-> X
    D -. fail .-> X
    G -. fail .-> X
    H -. fail .-> X
```

| Gate point | Typical evidence | Purpose | Cost tolerance |
| --- | --- | --- | --- |
| **Local (pre-commit)** | Formatters, fast linters, secret scan | Prevent trivial failures from reaching CI | Seconds |
| **PR gate** | Build, unit tests, lint, static analysis (changed code), SIL smoke, security scan | Fast, high-signal verification on every proposed change | Minutes (aim for under about 10 [Inference: common team target]) |
| **Review gate** | Human approval, code-owner approval, conversation resolution | Judgment, design review, domain and safety review | Hours |
| **Merge-queue gate** | Re-run required checks on the combined candidate state | Prevent "green PR, broken main" caused by semantic conflicts | Minutes to tens of minutes |
| **Post-merge / main** | Wider matrices, deeper analysis, extended SIL | Catch what was too slow for the PR gate | Tens of minutes |
| **Nightly / scheduled** | Full scenario sweeps, HIL soak, performance benchmarks, fuzzing | Broad and long-running verification | Hours |
| **Release-candidate gate** | Full evidence set, SBOM, provenance, signing, traceability report | Establish release readiness | Hours |
| **Promotion gate** | Same-digest promotion with approvals and evidence checks | Control exposure between environments | Variable |
| **Rollout gate** | Canary health metrics, error budgets, rollback triggers | Limit fleet blast radius | Hours to days |

**Design principle:** place each check at the **cheapest point where it is still informative**, and gate on **new problems** rather than legacy ones.

---

### Anatomy of a Quality Gate

A well-formed gate has:

1. **A defined subject:** the exact commit, build, or artifact digest being judged.
2. **Measurable criteria:** thresholds with units and scope (for example "no new critical findings", "line coverage on changed code at least 80%").
3. **An automated evaluator:** a CI job, a platform feature, or an external service.
4. **A deterministic outcome:** pass, fail, or explicitly "not applicable" (never silently skipped).
5. **A visible result:** a status on the PR, with a link to details.
6. **An owner and exception process:** someone who maintains it, and a documented, audited way to override.
7. **Evidence retention:** results stored for traceability.

#### Gate categories and typical criteria

| Category | Example criteria | Typical tools |
| --- | --- | --- |
| **Build integrity** | Compiles on all matrix entries with warnings as errors; reproducible lockfile | CMake, colcon, Bazel, CI matrix |
| **Functional tests** | All unit and integration tests pass; no tests silently skipped | pytest, GoogleTest, `colcon test` |
| **Coverage** | Changed-line coverage at or above threshold; total coverage not decreasing | gcov/lcov, coverage.py, Codecov, SonarQube |
| **Static analysis** | No new findings at or above a severity; no new MISRA/CERT violations without recorded deviation | clang-tidy, cppcheck, CodeQL, Polyspace |
| **Security** | No new secrets; no new critical/high vulnerabilities in dependencies; SAST clean | gitleaks, Trivy, OSV-Scanner, Semgrep |
| **Licensing / supply chain** | Allowed licenses only; dependencies from approved sources; SBOM produced | SPDX/CycloneDX tooling, policy engines |
| **Simulation** | Scenario pass rate (with statistical bound) above threshold; invariants hold | Gazebo, Isaac Sim, `launch_testing` |
| **Hardware-in-the-loop** | Smoke, control, and fault suites pass on at least one rig | pytest, labgrid, self-hosted runners |
| **Performance / resource** | Control-loop jitter, latency, CPU, memory, binary size within budget | Benchmarks, trace tools, size checks |
| **Compatibility** | Message/interface changes backward-compatible or version-bumped | Schema diff scripts, API checkers |
| **Documentation / traceability** | Requirement IDs linked; changelog entry present | Custom scripts, danger-style bots |
| **Review** | Required approvals including code owners; conversations resolved | Platform branch protection |

---

### Branch Protection: Controls and Their Purpose

| Control | What it enforces | Why it matters |
| --- | --- | --- |
| **Require pull request before merging** | No direct commits to the branch | Every change passes through review and CI |
| **Require approvals (N reviewers)** | A minimum number of approving reviews | Independent review |
| **Dismiss stale approvals on new commits** | Approvals reset when code changes | Prevents "approve then sneak in a change" |
| **Require review from code owners** | Owners of touched paths must approve | Domain expertise (safety, controls, drivers) |
| **Require approval of the most recent push by someone other than the pusher** | Pusher cannot self-approve final changes | Separation of duties |
| **Require status checks to pass** | Named checks must succeed | Makes gates binding |
| **Require branches to be up to date before merging** | PR branch must include the latest target tip (strict mode) | Avoids merging a stale-green change; costly without a merge queue |
| **Require conversation resolution** | All review threads resolved | Review feedback is not ignored |
| **Require signed commits** | Commits carry verified signatures | Authorship integrity |
| **Require linear history** | Only squash or rebase merges | Simpler bisecting and reverts |
| **Require merge queue** | Merges flow through a validating queue | Correctness under concurrency |
| **Restrict who can push** | Only named actors may push or merge | Limits blast radius |
| **Block force pushes** | History cannot be rewritten | Preserves audit trail and release tags |
| **Block branch deletion** | Protected branch cannot be removed | Prevents accidents |
| **Include administrators / no bypass** | Rules apply to admins too | Admin accounts are high-value targets, and "just this once" overrides erode policy |
| **Deployment-environment requirements** | Successful deployment to an environment before merge | Gate on staging evidence |
| **Tag protection / rulesets for tags** | Release tags cannot be moved or deleted | Release immutability |

---

### Required Status Checks and the Aggregate Gate Pattern

Requiring each individual CI job by name is brittle. Renaming a job, adding a matrix axis, or changing a matrix value changes the check names, which can leave a protected branch waiting on a check that will never report (a stuck PR) or, worse, silently stop requiring a check that was renamed.

**The stable pattern:** require **one aggregate job** that depends on every job that matters.

```yaml
name: ci
on:
  pull_request:
  merge_group:            # required so checks also run in the merge queue
  push:
    branches: [main]

permissions:
  contents: read

jobs:
  build-test:
    runs-on: ubuntu-24.04
    strategy:
      fail-fast: false
      matrix:
        arch: [amd64, arm64]
    steps:
      - uses: actions/checkout@v4      # pin to a full commit SHA in production
        with:
          persist-credentials: false
      - run: ./ci/build_and_test.sh "${{ matrix.arch }}"

  static-analysis:
    runs-on: ubuntu-24.04
    steps:
      - uses: actions/checkout@v4
        with:
          persist-credentials: false
      - run: ./ci/static_analysis.sh

  sim-smoke:
    runs-on: [self-hosted, linux, sim]
    steps:
      - uses: actions/checkout@v4
        with:
          persist-credentials: false
      - run: ./ci/sim_smoke.sh

  ci-gate:
    name: ci-gate
    if: always()
    needs: [build-test, static-analysis, sim-smoke]
    runs-on: ubuntu-24.04
    steps:
      - name: Evaluate results
        run: |
          echo '${{ toJSON(needs) }}' | jq -e 'all(.[]; .result == "success")' \
|| { echo "One or more required jobs did not succeed"; exit 1; }
```

Key details:

- `if: always()` ensures the gate **runs even when upstream jobs fail or are cancelled**, and then reports failure. Without it, a skipped gate job can be treated as "not run," and platforms handle skipped required checks differently, so some treat skipped as passing [verify behavior on your platform].
- The gate must treat `skipped` carefully. If a job is *intentionally* skipped by a path filter, the evaluation should allow `skipped` for that job explicitly instead of globally. The example above is strict (everything must be `success`). A variant that tolerates intentional skips:

```bash
echo '${{ toJSON(needs) }}' | jq -e '
  all(.[]; .result == "success" or .result == "skipped")
  and (map(select(.result == "failure" or .result == "cancelled")) | length == 0)'
```

- **Path-filtered workflows** can leave a required check in "pending" forever when the workflow never triggers. Either run the gate on all PRs and decide inside it (using a changed-files step), or use a lightweight always-run workflow that reports the required name.
- Make the **required check name unique** across workflows. Two workflows reporting the same name can produce ambiguous or spoofable results [Unverified: precise behavior is platform-specific], and a status can come from any integration with write access to statuses unless restricted to a specific app.
- The workflow must also trigger on `merge_group` (or the platform equivalent) when a merge queue is enabled, or the queue will wait forever for checks that never start.

---

### Merge Queues and Merge Trains

**The problem.** Two PRs, A and B, each pass CI against `main` in isolation. Both are merged. The combination breaks, because A changed an interface that B uses. "Require branches to be up to date" prevents this but forces each author to rebase and re-run CI after every merge ahead of them, which scales poorly (throughput collapses as the PR rate rises).

**The solution.** A merge queue creates a **temporary candidate branch** containing the target tip plus the queued changes in order, runs the required checks on that candidate, and merges only if it passes.

```mermaid
sequenceDiagram
    participant Dev as Developer
    participant PR as Pull Request
    participant Q as Merge Queue
    participant CI as CI
    participant M as main
    Dev->>PR: Approvals and PR checks pass
    PR->>Q: Add to merge queue
    Q->>Q: Build candidate = main + PR A
    Q->>CI: Run required checks on candidate A
    Q->>Q: Build candidate = main + A + PR B
    Q->>CI: Run required checks on candidate A+B (in parallel)
    CI-->>Q: A passes
    Q->>M: Merge A
    CI-->>Q: A+B passes
    Q->>M: Merge B
    CI-->>Q: If a candidate fails, remove it and rebuild the ones behind it
```

Practical considerations:

| Topic | Guidance |
| --- | --- |
| **What runs in the queue** | The required checks, at minimum. Keep the queue-time check set faster than the full nightly suite. |
| **Concurrency** | Queues can validate several candidates in parallel. Concurrency multiplies runner demand, and a failure at the head invalidates the speculative candidates behind it. |
| **Expensive stages** | Do not put long HIL suites in the queue path unless rig capacity supports it. Run them on `main` after merge or nightly, with an automatic revert or "stop the line" policy on failure. |
| **Merge method** | Squash, merge-commit, or rebase per queue configuration. Choose one policy for consistent history. |
| **Failure handling** | A failing PR is ejected, and later entries are re-validated without it. |
| **Trigger wiring** | Workflows need the platform's queue trigger (for example `merge_group` on GitHub), or required checks will never report. |
| **GitLab equivalent** | Merge trains with pipelines for merged results [verify availability by tier]. |
| **Other tools** | Third-party and self-hosted queue tools (for example Mergify, Bors-style bots, Zuul's gating pipelines) offer batching and priority controls. |

[Inference] A queue is worth the added complexity once the team's merge rate makes "rebase and re-run" a significant daily cost, or once a broken `main` is expensive (for example, when `main` feeds a shared rig farm or release train).

---

### Configuring Protection as Code

Manual UI configuration drifts and cannot be reviewed. Treat protection settings as **versioned, reviewable infrastructure**.

#### GitHub REST API (classic branch protection)

```bash
gh api -X PUT repos/<ORG>/<REPO>/branches/main/protection \
  -H "Accept: application/vnd.github+json" \
  --input - <<'JSON'
{
  "required_status_checks": {
    "strict": true,
    "contexts": ["ci-gate", "codeql / analyze (c-cpp)"]
  },
  "enforce_admins": true,
  "required_pull_request_reviews": {
    "dismiss_stale_reviews": true,
    "require_code_owner_reviews": true,
    "required_approving_review_count": 2,
    "require_last_push_approval": true
  },
  "restrictions": null,
  "required_linear_history": true,
  "allow_force_pushes": false,
  "allow_deletions": false,
  "required_conversation_resolution": true
}
JSON
```

Field names, accepted shapes, and the preferred mechanism (classic protection vs. rulesets) change over time, so confirm against the current API reference. `strict: true` corresponds to "require branches to be up to date," and should be reconsidered if a merge queue is in use.

#### Rulesets (declarative, layered)

Rulesets can target branch and tag name patterns, apply at repository or organization level, and carry explicit bypass lists. A representative structure (abbreviated and illustrative):

```json
{
  "name": "protect-main-and-release",
  "target": "branch",
  "enforcement": "active",
  "conditions": {
    "ref_name": {
      "include": ["refs/heads/main", "refs/heads/release/*"],
      "exclude": []
    }
  },
  "rules": [
    { "type": "deletion" },
    { "type": "non_fast_forward" },
    { "type": "required_linear_history" },
    { "type": "required_signatures" },
    {
      "type": "pull_request",
      "parameters": {
        "required_approving_review_count": 2,
        "dismiss_stale_reviews_on_push": true,
        "require_code_owner_review": true,
        "require_last_push_approval": true,
        "required_review_thread_resolution": true
      }
    },
    {
      "type": "required_status_checks",
      "parameters": {
        "strict_required_status_checks_policy": false,
        "required_status_checks": [ { "context": "ci-gate" } ]
      }
    }
  ],
  "bypass_actors": []
}
```

Advantages: organization-wide consistency, tag rules (protect `v*` tags), "evaluate" (dry-run) mode on some platforms for staged rollout of new rules, and visible bypass lists.

#### Infrastructure-as-code (Terraform example)

```hcl
resource "github_repository_ruleset" "main" {
  name        = "protect-main"
  repository  = github_repository.robot.name
  target      = "branch"
  enforcement = "active"

  conditions {
    ref_name {
      include = ["~DEFAULT_BRANCH"]
      exclude = []
    }
  }

  rules {
    deletion         = true
    non_fast_forward = true
    required_linear_history = true

    pull_request {
      required_approving_review_count   = 2
      dismiss_stale_reviews_on_push     = true
      require_code_owner_review         = true
      require_last_push_approval        = true
    }

    required_status_checks {
      required_check {
        context = "ci-gate"
      }
      strict_required_status_checks_policy = false
    }
  }
}
```

Provider attribute names change across versions, so check the current provider documentation. Review changes to this file with the same rigor as production code, and require code-owner approval on the file itself so weakening protection requires a second pair of eyes.

#### GitLab equivalents

| Concept | GitLab feature |
| --- | --- |
| Protected branches | Protected branches with "Allowed to push/merge" roles |
| Required approvals | Merge request approval rules, code owner approvals |
| Required pipeline success | "Pipelines must succeed" project setting |
| Merge queue | Merge trains |
| Up-to-date requirement | Fast-forward merge or "merge results" pipelines |
| Push rules | Commit message patterns, file restrictions, signed commit requirement (tier-dependent) |
| Environments | Protected environments with approvers |

---

### CODEOWNERS for Safety-Relevant Paths

```text
# .github/CODEOWNERS
# Last matching pattern wins.

*                                  @acme/robotics-maintainers

# Safety-rated code requires a safety engineer
/src/safety/                       @acme/safety-engineers @acme/controls-leads
/firmware/bootloader/              @acme/firmware-leads @acme/security
/config/limits/*.yaml              @acme/safety-engineers

# Interface definitions: changes affect the whole fleet
/msgs/                             @acme/architecture
/srv/                              @acme/architecture

# CI, protection, and release definitions
/.github/                          @acme/platform-team
/infra/branch-protection/          @acme/platform-team @acme/security

# Signing and release tooling
/release/                          @acme/release-managers @acme/security
```

Principles:

- **Route by risk, not by org chart.** Motion limits, safety monitors, bootloaders, and signing code deserve specialist approval.
- **Protect CODEOWNERS and CI definitions themselves**, otherwise a contributor can weaken a gate by editing the workflow in the same PR. Because a workflow file in a PR may run with the PR's version, ensure sensitive jobs use trusted definitions (for example required workflows or reusable workflows pinned to a protected ref, and avoid running untrusted PR code with privileged credentials).
- **Use teams, not individuals**, and ensure each team has at least two members, so reviews are not blocked by one person's absence.
- **Beware over-broad ownership.** If every PR needs a scarce owner, reviews bottleneck, and teams pressure admins to bypass.

---

### Quality Gate Criteria: Design and Calibration

#### Gate on new code, not on legacy debt

Applying a threshold to the whole repository on day one usually fails immediately and gets disabled. Prefer **new-code gating**:

- Coverage: require changed lines to meet a threshold, and require total coverage not to fall by more than a small tolerance.
- Static analysis: fail on **new** findings relative to the merge base.
- Complexity: fail when a modified function exceeds the threshold, not when any function in the repo does.

#### Thresholds and the ratchet

Define a ratchet so quality can only improve:

```bash
#!/usr/bin/env bash
# ci/ratchet.sh: fail if the metric worsens relative to the stored baseline
set -euo pipefail
metric="$1"            # e.g., total_line_coverage
current="$2"
baseline_file=".quality/baselines/${metric}"
baseline=$(cat "$baseline_file")

# Allow a small tolerance for noise
awk -v c="$current" -v b="$baseline" 'BEGIN { exit !(c + 0.1 >= b) }' \
|| { echo "REGRESSION: ${metric} fell from ${baseline} to ${current}"; exit 1; }
```

Baseline updates should be **explicit, reviewed changes** (a commit that raises the stored value), not automatic overwrites.

#### Statistical thresholds for noisy metrics

Simulation pass rates, performance benchmarks, and timing measurements vary run to run. A single-run threshold produces flaky gates. Options:

- Run $n$ randomized repetitions and gate on a **confidence bound**. With $k$ successes in $n$ runs, the Wilson score lower bound at confidence $z$ is:

$$p_{\text{lower}} = \frac{\hat{p} + \frac{z^2}{2n} - z\sqrt{\frac{\hat{p}(1-\hat{p})}{n} + \frac{z^2}{4n^2}}}{1 + \frac{z^2}{n}}, \qquad \hat{p} = \frac{k}{n}$$

Gate on $p_{\text{lower}} \ge p_{\text{required}}$, choosing $p_{\text{required}}$ from the consequence of failure.

- For performance, compare **distributions** against a baseline (for example median and a high percentile over many runs) with a tolerance derived from observed variance, not from a guess:

$$\text{fail if } \; x_{\text{current}} > x_{\text{baseline}}\,(1 + \delta), \qquad \delta \ge \frac{k\,\sigma}{\mu}$$

where $\mu$ and $\sigma$ are the baseline mean and standard deviation over repeated runs and $k$ is a chosen number of standard deviations. [Inference] Setting $\delta$ from measured variance reduces false alarms, but a heavy-tailed distribution may need percentile-based criteria instead.

#### Handling flaky tests without weakening the gate

| Practice | Effect |
| --- | --- |
| **Quarantine list** with owner and expiry date | Known-flaky tests run but do not block, and each has a deadline |
| **Visible retry** (record and report retries) | Retries do not hide flakiness |
| **Flake budget** | Track the fraction of runs needing retries, with a ceiling |
| **Fix-or-delete SLA** | Quarantine is temporary, not a permanent bypass |
| **Per-test statistics** | Distinguish test defects from product nondeterminism |

Do not allow quarantine to become a silent route around safety-relevant tests. Tests tagged as safety or requirement-linked should be **non-quarantinable** without a safety-owner decision.

---

### Gate Evaluation Scripts and Policy-as-Code

For criteria that span several tools, evaluate them in one script that consumes machine-readable results and emits a decision plus a human-readable report.

```python
#!/usr/bin/env python3
"""ci/evaluate_gate.py: aggregate evidence and decide pass/fail."""
import json
import sys
import xml.etree.ElementTree as ET
from pathlib import Path


def junit_failures(path: Path) -> int:
    root = ET.parse(path).getroot()
    suites = [root] if root.tag == "testsuite" else root.findall("testsuite")
    return sum(int(s.get("failures", 0)) + int(s.get("errors", 0)) for s in suites)


def junit_skipped(path: Path) -> int:
    root = ET.parse(path).getroot()
    suites = [root] if root.tag == "testsuite" else root.findall("testsuite")
    return sum(int(s.get("skipped", 0)) for s in suites)


def new_findings(sarif_path: Path, baseline_path: Path, min_level="warning") -> list:
    levels = {"note": 0, "warning": 1, "error": 2}
    sarif = json.loads(sarif_path.read_text())
    baseline = set(json.loads(baseline_path.read_text())) if baseline_path.exists() else set()
    out = []
    for run in sarif.get("runs", []):
        for r in run.get("results", []):
            loc = r["locations"][0]["physicalLocation"]
            key = f'{r["ruleId"]}:{loc["artifactLocation"]["uri"]}:{loc["region"]["startLine"]}'
            if key not in baseline and levels.get(r.get("level", "warning"), 1) >= levels[min_level]:
                out.append(key)
    return out


def main() -> int:
    problems = []

    failures = junit_failures(Path("results/unit.xml"))
    if failures:
        problems.append(f"{failures} unit test failure(s)")

    skipped = junit_skipped(Path("results/unit.xml"))
    if skipped > 5:                      # skipped tests must not grow unnoticed
        problems.append(f"{skipped} skipped tests exceeds limit of 5")

    nf = new_findings(Path("results/clang-tidy.sarif"), Path(".quality/clang-tidy-baseline.json"))
    if nf:
        problems.append(f"{len(nf)} new static-analysis finding(s), first: {nf[0]}")

    cov = json.loads(Path("results/coverage-summary.json").read_text())
    if cov["changed_lines_pct"] < 80.0:
        problems.append(f'changed-line coverage {cov["changed_lines_pct"]:.1f}% < 80%')

    Path("results/gate-report.md").write_text(
        "## Quality gate\n" + ("\n".join(f"- FAIL: {p}" for p in problems) if problems else "- PASS")
    )
    for p in problems:
        print(f"::error::{p}")
    return 1 if problems else 0


if __name__ == "__main__":
    sys.exit(main())
```

For richer policy, **policy engines** (for example Open Policy Agent with Rego, or Conftest) evaluate JSON inputs against declarative rules, which makes policies testable and reviewable:

```rego
package ci.gate

default allow = false

allow {
  input.tests.failures == 0
  count(input.analysis.new_critical) == 0
  input.coverage.changed_lines_pct >= 80
  input.sbom.present
  input.signature.verified
}

deny[msg] {
  input.analysis.new_critical[_]
  msg := "new critical static-analysis findings"
}
```

Reporting tips: post the report as a PR comment or job summary (`$GITHUB_STEP_SUMMARY`), annotate the diff using SARIF or workflow commands, and link to artifacts. A gate that fails without explaining why teaches people to bypass it.

---

### Gating Simulation and Hardware-in-the-Loop Stages

Expensive, scarce stages need explicit policy.

| Question | Typical policy |
| --- | --- |
| Does every PR need HIL? | Usually no. Run SIL on every PR, and HIL on `main`, nightly, on labeled PRs, or when paths touching firmware, drivers, or control change |
| How are fork PRs handled? | No automatic hardware access. A maintainer applies a label or approves an environment after reviewing the code |
| What if rigs are busy or offline? | Required HIL gates should **fail or wait visibly**, never pass silently. Use timeouts and queue metrics |
| What if a rig is faulty? | Classify infrastructure vs. product failures, quarantine the rig, retry on another, and alert |
| Can a failing HIL block `main` retroactively? | Define a "stop the line" policy: new merges pause or an automatic revert is proposed when main-branch HIL fails |

Path-aware requirement of HIL:

```yaml
jobs:
  detect:
    runs-on: ubuntu-24.04
    outputs:
      needs_hil: ${{ steps.f.outputs.needs_hil }}
    steps:
      - uses: actions/checkout@v4
        with:
          fetch-depth: 0
          persist-credentials: false
      - id: f
        run: |
          BASE="${{ github.event.pull_request.base.sha || github.event.merge_group.base_sha }}"
          if git diff --name-only "$BASE"...HEAD | grep -E '^(firmware|drivers|src/control|src/safety)/' >/dev/null; then
            echo "needs_hil=true" >> "$GITHUB_OUTPUT"
          else
            echo "needs_hil=false" >> "$GITHUB_OUTPUT"
          fi

  hil:
    needs: detect
    if: needs.detect.outputs.needs_hil == 'true'
    runs-on: [self-hosted, linux, hil]
    environment: hil-rig        # required reviewers before hardware access
    steps:
      - run: ./ci/hil.sh

  ci-gate:
    if: always()
    needs: [detect, hil]
    runs-on: ubuntu-24.04
    steps:
      - run: |
          echo '${{ toJSON(needs) }}' | jq -e '
            (.detect.result == "success") and
            (.hil.result == "success" or (.hil.result == "skipped" and .detect.outputs.needs_hil == "false"))'
```

This ties "skipped is acceptable" to an **explicit, computed reason**, not to a blanket tolerance. [Inference] Path-based selection has false-negative risk, since a change outside the listed directories can still affect hardware behavior (for example a shared library or a parameter file). Back it with a nightly full run and with a conservative path list that includes shared dependencies.

---

### Release and Promotion Gates

Gates apply to artifacts as well as source branches.

```mermaid
stateDiagram-v2
    [*] --> Built
    Built --> Candidate: PR and main gates passed
    Candidate --> Verified: SIL, HIL, soak, fault suites passed
    Verified --> Approved: release manager and safety sign-off
    Approved --> Released: signed, SBOM and provenance attached
    Released --> Canary: small fleet wave
    Canary --> Stable: health metrics within thresholds
    Canary --> RolledBack: error budget exceeded
    Stable --> [*]
    RolledBack --> [*]
```

Promotion-gate checklist (adapt to the product and standard):

| Item | Evidence |
| --- | --- |
| Artifact identity | Digest of the exact artifact that passed testing |
| Test evidence | Reports linked to that digest and to the commit |
| Static analysis and deviation record | No unreviewed violations, deviations approved and logged |
| Security | Vulnerability scan within policy, SBOM present, secrets scan clean |
| Provenance and signing | Signature verifies, attestation present, built from a protected branch or tag |
| Compatibility | Interface, parameter-schema, and firmware/hardware-revision compatibility confirmed |
| Safety review | Required sign-off recorded for safety-relevant changes |
| Rollback plan | Previous version retained and verified restorable |
| Change record | Release notes and traceability to requirements |

**Environment protection** adds human and policy controls at deployment time: required reviewers, wait timers, branch/tag restrictions on which refs may deploy, and environment-scoped secrets. Protect release **tags** (`v*`) so they cannot be moved or deleted, and trigger release workflows only from protected refs.

**Rollout gates** use runtime health signals rather than static checks:

$$\text{promote wave } w+1 \iff \; e_w \le e_{\max} \;\wedge\; L_{w}^{p95} \le L_{\max} \;\wedge\; \text{no safety-event reports}$$

where $e_w$ is the error or fault rate observed in wave $w$, $L_w^{p95}$ is a high-percentile latency or control-timing metric, and the thresholds come from the product's requirements. Define automatic rollback triggers in advance, and verify that the rollback path works on real hardware.

---

### Safety and Compliance Context

Where functional-safety standards apply (ISO 10218 for industrial robots, ISO 13849 and IEC 61508 for safety-related control, ISO 26262 for road vehicles, IEC 62304 for medical software), quality gates and branch protection support **change control and verification evidence**, typically expecting:

- Documented, reviewed changes with traceability from requirement to design to test.
- Independent review for safety-related modifications.
- Records of verification results tied to specific versions.
- Controlled configuration management (who changed what, when, with what approval).
- Qualification or validation of tools whose output is relied on as evidence.

How branch protection and gates map:

| Expectation | Mechanism |
| --- | --- |
| Independent review | Required approvals, code owners, "last pusher cannot approve" |
| Change authorization | PR required, no direct pushes, restricted merge rights |
| Configuration management | Protected branches and tags, signed commits, linear history |
| Verification records | Retained CI artifacts, run manifests, immutable release tags |
| Traceability | Requirement IDs in PR templates, linked issues, build metadata |
| Tool qualification | Pinned tool versions, documented tool-use rationale |

A passing gate is **evidence**, not **certification**. Compliance claims require a safety plan, a risk assessment, and review by a qualified safety assessor. These mechanisms support the argument and do not replace it.

---

### Governance of Bypass and Exceptions

Every gate will eventually be overridden under pressure. Design the exception path deliberately.

- **Minimize bypass actors.** Keep the list empty if possible, and prefer a documented "break-glass" procedure to standing bypass rights.
- **Break-glass process:** requires a named approver, a reason, a ticket, and a time limit. It generates an **audit event** and an automatic follow-up task to retroactively verify the change.
- **Emergency hotfix lane:** a separate, faster-but-still-gated path (reduced suite, mandatory post-merge full run, senior approval) is better than disabling protection.
- **Review the audit log** regularly (bypass events, protection setting changes, force-push attempts), and alert on rule modifications.
- **Separate duties:** the people who can change protection rules should not be the only ones who benefit from relaxing them. Require approval for changes to protection-as-code files.
- **Time-box temporary relaxations** (for example while migrating CI) with an expiry and an owner.

---

### Metrics, Calibration, and Gate Health

A gate is a product with users. Measure it.

| Metric | Meaning | Healthy signal |
| --- | --- | --- |
| **PR check duration (p50, p95)** | Time to feedback | Stable and within the team's budget |
| **Gate pass rate on first attempt** | Fraction of PRs passing on the first CI run | Neither near 100% (gate too weak) nor very low (gate too noisy or authors lack local tooling) |
| **Flake rate** | Fraction of runs that change outcome on retry | Low and trending down |
| **False-positive rate per rule** | Findings dismissed as non-issues | Falling; rules with high rates are tuned or removed |
| **Escape rate** | Defects reaching main or the field that a gate was meant to catch | Falling |
| **Bypass count** | Overrides and break-glass uses | Rare, each reviewed |
| **Queue wait time** | Time in the merge queue or waiting for rigs | Within budget, and capacity planned |
| **Time to merge** | PR open to merge | Not dominated by CI or reviewer waits |
| **Main-branch breakage time** | Duration `main` is red | Short; indicates queue and gate effectiveness |

Escape rate over a period for a defect class that the gates target:

$$\text{escape rate} = \frac{D_{\text{after merge}}}{D_{\text{caught by gates}} + D_{\text{after merge}}}$$

[Inference] This ratio depends on consistent defect classification and on how thoroughly post-merge defects are detected, so treat trends as more reliable than single values.

Calibrate periodically: tighten thresholds that are consistently exceeded with margin, loosen or fix ones that block good changes, and retire gates that no longer find anything. Review whether the gates match the **current risk profile** of the product.

---

### Anti-Patterns

| Anti-pattern | Consequence | Better approach |
| --- | --- | --- |
| Requiring individual matrix job names | Stuck PRs or silently dropped checks after renames | Single aggregate gate job |
| Gate job without `if: always()` | Failure upstream leaves the required check skipped or pending | Always run the gate and evaluate `needs` explicitly |
| Treating `skipped` as success globally | Required work silently not done | Allow skips only with an explicit computed reason |
| Whole-repo thresholds from day one | Gate disabled within a week | New-code gating, baselines, ratchets |
| Admins exempt from rules | Rules erode, compromised admin account bypasses everything | Enforce for administrators, tightly controlled break-glass |
| Strict up-to-date requirement with no queue | Rebase-and-rerun treadmill, low throughput | Merge queue |
| Required check anyone can fake via status API | Spoofed green status | Restrict required checks to a specific app or workflow source where supported |
| Gates and protection editable in the same PR they judge | Contributor weakens the gate in-line | CODEOWNERS on CI and protection files, trusted/required workflows |
| Running untrusted PR code with secrets or rig access | Credential theft, hardware compromise | Environment approvals, labels, no secrets for fork PRs, `pull_request` instead of `pull_request_target` for untrusted code |
| Unlimited retries | Real failures masked, flakiness grows | Visible retries, flake budget, quarantine with expiry |
| Quarantine as permanent bypass | Safety tests effectively disabled | Expiry dates, owners, non-quarantinable safety tests |
| Approving without reading (rubber-stamp reviews) | Review gate is theatre | Small PRs, review checklists, code-owner specialization, time allocated for review |
| Overly slow PR gate | Developers batch changes or bypass | Tiered gates, changed-files analysis, parallelism, caching |
| One mega-gate with opaque failure | Nobody knows how to fix it | Clear per-criterion reports and links |
| Mutable release tags or branches | Released artifact cannot be tied to source | Tag protection, immutable releases, deploy by digest |
| No monitoring of the gates | Gradual decay unnoticed | Metrics and periodic calibration |

---

### Troubleshooting

| Symptom | Likely cause | Check / fix |
| --- | --- | --- |
| PR stuck on "Expected: waiting for status to be reported" | Required check name never reports (workflow path-filtered, renamed, or not triggered for this event) | Run the gate on all PRs, confirm the exact check name, add the `merge_group` trigger for queues |
| Merge queue never starts or hangs | Workflows lack the queue trigger event | Add `merge_group` (or the platform's equivalent) to required workflows |
| Check passes on the PR but fails in the queue | Candidate state differs from the PR head (semantic conflict, newer `main`) | This is the queue working as designed. Fix the conflict and re-queue |
| Gate shows green but a job failed | Gate job lacks `if: always()`, or skipped is treated as success | Add `if: always()` and evaluate `needs.*.result` explicitly |
| Cannot merge: "Review required from code owners" with no available owner | Owner team too small, or CODEOWNERS references a nonexistent team | Validate CODEOWNERS syntax and team membership, add backups |
| Approvals disappear after a small push | "Dismiss stale approvals" is enabled | Expected behavior. Use "require last push approval" and keep post-approval pushes minimal |
| Admins can still push to `main` | "Include administrators" disabled or bypass list non-empty | Enforce for admins, audit bypass actors |
| Required check satisfied by an unexpected source | Multiple integrations report the same context name | Use unique names, restrict the check to a specific app where supported |
| Forked PR cannot access secrets or runners | Platform restrictions for untrusted contexts | Intended. Use maintainer-triggered or label-triggered workflows with care |
| Coverage gate flaky | Non-deterministic tests or differing coverage tool versions between CI and local | Pin tools, stabilize tests, compute on changed lines against the merge base |
| Static-analysis gate fails on untouched files | Gating on whole-repo findings | Switch to new-findings-only with a baseline |
| Gate takes too long | Everything runs in the PR path | Tier the checks, shard, cache, run heavy suites post-merge or nightly |
| Release workflow runs from an unexpected branch | Tag or branch rules not enforced for release refs | Protect release branches and `v*` tags, restrict deployment environments to protected refs |
| Protection settings changed without review | Settings managed manually in the UI | Protection as code, alerts on rule modification, audit log review |
| HIL gate blocks all merges when rigs are down | Required hardware stage with no fallback | Capacity planning, spare rigs, explicit "rig outage" policy with visible, approved waivers |
| Linear history rejects merge commits | Linear-history rule conflicts with the selected merge method | Align merge method (squash or rebase) with the rule |
| Signed-commit requirement blocks web-UI or bot commits | Missing or unverified signing for that path | Configure platform-signed web commits, set up bot signing keys, or scope the rule appropriately |

---

**Key Points**

- A **quality gate** is an automated pass/fail policy on defined evidence, and **branch protection** is the enforcement layer that makes gates binding. Both are needed.
- Place gates across the lifecycle: local hooks, PR checks, review, merge queue, main, nightly, release-candidate, promotion, and fleet rollout. Put each check at the cheapest point where it remains informative.
- Require **one stable aggregate gate job** with `if: always()` and explicit evaluation of upstream results, rather than many individually named checks. Treat `skipped` carefully, and allow it only with a computed reason.
- Use **merge queues or merge trains** to validate changes against the projected state of the target branch, and wire required workflows to the queue trigger.
- Combine protection controls deliberately: required PRs, approvals, stale-approval dismissal, code-owner review, last-pusher approval, conversation resolution, signed commits, linear history, blocked force-push and deletion, tag protection, and enforcement for administrators.
- Define protection and gates **as code**, review changes to them, and protect CODEOWNERS, CI definitions, and release tooling with specialist ownership.
- Gate on **new code and new findings** with baselines and ratchets. Use statistical bounds or variance-aware tolerances for noisy metrics such as simulation pass rates and timing.
- Control flakiness visibly (quarantine with owners and expiry, visible retries, flake budgets), and keep safety-linked tests non-quarantinable without safety-owner approval.
- Gate scarce stages such as simulation and HIL with path-aware selection, labels, environment approvals, failure classification, and a clear policy for rig outages and main-branch failures.
- Apply gates to **artifacts and promotion** as well as source: same-digest promotion, signed and attested releases, environment protection, protected tags, and metrics-driven rollout with predefined rollback.
- Design the **exception path** deliberately (minimal bypass actors, break-glass with audit and follow-up, hotfix lane), and measure gate health through duration, flake rate, false positives, bypass count, and escape rate.
- Gates and protection provide evidence and change control, but they do not by themselves confer safety compliance.

**Conclusion**

Quality gates and branch protection convert a team's quality expectations into enforced, auditable policy. The strongest implementations are layered by cost, expressed as code, resilient to pipeline changes through aggregate checks and merge queues, and calibrated using measured data so they stay fast, trusted, and hard to bypass casually. In robotics, where defects can be physical and field recovery is costly, combining these controls with simulation and hardware-in-the-loop evidence, signed and traceable promotion, and cautious staged rollout gives teams defense in depth from the first commit to the last robot in the fleet.

**Related Topics**

- Merge queues and merge trains: configuration, batching, and throughput modeling
- CODEOWNERS design and review-load balancing
- Policy-as-code with Open Policy Agent and Conftest
- Rulesets, organization-wide policy, and protection as code with Terraform
- Test flakiness detection, quarantine policies, and failure analytics
- Coverage and mutation testing as gate inputs
- Supply-chain gates: SBOM, SLSA provenance, and artifact signing verification
- Environment protection, deployment approvals, and release management
- Canary releases, staged rollouts, and automatic rollback for robot fleets
- Functional safety evidence, change control, and tool qualification (ISO 13849, IEC 61508, ISO 26262)
- Secure CI for untrusted contributions: fork PR handling and runner isolation
- Engineering metrics for delivery performance and gate health