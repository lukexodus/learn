## Regression testing for simulation and control software

### Conceptual Foundations

Regression testing for simulation and control software is the practice of systematically re-executing a curated set of test cases after any code, model, or configuration change to confirm that previously correct behavior has not been broken — "regressed" — by that change. Where the test case design discipline covered elsewhere in this domain is concerned with *what* scenarios to test, regression testing is concerned with a narrower but operationally critical question: **has this specific change introduced a new defect into behavior that was already verified and validated to work correctly?**

Regression testing takes on distinct technical challenges in simulation and control software contexts compared to conventional software engineering, for three interlocking reasons. First, simulation and control software is frequently **stochastic and closed-loop**, meaning a naive byte-for-byte output comparison between an old and new version is often inappropriate — legitimate nondeterminism (solver iteration order, randomized initial conditions, floating-point summation order across parallel threads) can cause outputs to differ trivially even when behavior is functionally unchanged. Second, changes to physics engines, control gains, or learned policy weights can produce **behaviorally significant but numerically small** differences, or conversely **numerically large but behaviorally insignificant** differences, so regression criteria must be defined at the level of meaningful system behavior rather than raw numerical equality. Third, the compute cost of running full physics simulations means the classic regression-testing tension between **suite comprehensiveness and execution speed/feedback latency** is especially acute, making tiered suite design a practical necessity rather than an optional refinement.

### Why Regression Testing Is Distinct from Initial Verification and Validation

Initial verification and validation activities (covered separately in this chapter) establish that a model or control system is correct and credible at a point in time. Regression testing exists because that credibility is not automatically preserved across subsequent changes — a change made to fix one defect, add a feature, update a dependency, retrain a learned component, or refactor code can silently break previously verified behavior elsewhere in the system. Regression testing is therefore best understood as the mechanism that **preserves accumulated V&V investment** over a system's development lifecycle: without it, every change would require re-establishing confidence from scratch, which is both economically infeasible and operationally unsafe for systems where safety-relevant behavior (e.g., collision-avoidance margins, protective-stop thresholds) must remain provably intact across the full history of code changes.

### Sources of Change Requiring Regression Testing

- **Control algorithm changes** — modifications to planners, controllers, state estimators, or their tuned parameters (PID gains, cost-function weights, filter coefficients).
- **Physics/simulation engine updates** — upgrades to the underlying physics solver, contact model, or numerical integration scheme, which can shift baseline behavior even without any intentional behavioral change to the robot software itself.
- **Sensor and perception model changes** — updates to simulated sensor noise models, perception pipelines, or object-detection components.
- **Learned model/policy updates** — retraining or fine-tuning a learned control policy or perception model, where even small weight changes can produce materially different closed-loop behavior in ways that are difficult to predict from the training metrics alone.
- **Environment/scenario asset changes** — updates to simulated world geometry, textures, or scenario scripting that can inadvertently alter physical interactions (collision geometry, friction surfaces) alongside their intended visual or scripting purpose.
- **Dependency and platform updates** — changes to underlying libraries, middleware (e.g., ROS/ROS 2 versions), operating system, or hardware-abstraction layers that can alter timing, numerical precision, or message-passing behavior.
- **Refactoring with no intended behavioral change** — code restructuring that should, by definition, leave behavior identical; regression testing is the primary evidence that this intention was actually achieved.

### Regression Test Suite Architecture

```mermaid
flowchart TD
    A[Code / Model / Configuration Change Proposed] --> B{Change Category}
    B -->|Small, frequent| C[Fast Smoke/Regression Subset]
    B -->|Pre-merge / pre-release| D[Full Regression Suite]
    B -->|Safety-relevant component touched| E[Safety-Critical Regression Subset]
    C --> F[Execute in Simulation - CI Pipeline]
    D --> F
    E --> F
    F --> G[Compare Against Baseline / Golden Reference]
    G --> H{Behaviorally Equivalent Within Tolerance?}
    H -->|Yes| I[Pass - Update Baseline if Intended Change]
    H -->|No| J[Flag Regression]
    J --> K{Genuine Defect or Expected Behavioral Shift?}
    K -->|Defect| L[Block Merge / Fix Required]
    K -->|Expected shift| M[Update Baseline with Justification and Review]
    L --> A
    M --> I
```

### Defining Regression Comparison Criteria

Because exact output reproducibility is often neither achievable nor meaningful in stochastic, physics-based systems, regression test comparison logic typically operates at one of several levels rather than requiring bitwise equality:

- **Behavioral/functional equivalence** — comparing high-level task outcomes (success/failure, goal reached, collision-free) rather than raw trajectories, appropriate when the specific path taken is not itself safety- or performance-relevant.
- **Statistical distributional comparison** — comparing distributions of key metrics (e.g., trajectory error, completion time) across repeated randomized-seed runs between baseline and candidate versions, using statistical tests to determine whether an observed difference exceeds expected run-to-run variance, rather than comparing single-run point values.
- **Tolerance-banded numerical comparison** — for deterministic or near-deterministic components (e.g., a kinematics calculation, a fixed-seed physics replay), comparing outputs against a baseline within an explicitly justified numerical tolerance rather than exact equality, accounting for legitimate floating-point or solver-order variation.
- **Golden/reference trajectory comparison** — maintaining a curated set of previously validated reference trajectories or outputs (a "golden" baseline) and flagging any candidate-version deviation beyond a defined threshold for human review, particularly useful for safety-relevant behaviors where any unexplained deviation warrants investigation regardless of whether it appears to be an improvement or a regression.
- **Invariant/property violation checks** — regardless of comparison against a prior baseline, independently checking that hard safety invariants (minimum separation distance, maximum joint torque, no collision) still hold for the candidate version, since a property violation is a regression against the *requirement*, not merely against a prior version's specific numeric output.

### Suite Tiering and CI Integration

A practical regression testing strategy for simulation and control software typically organizes test execution into tiers balancing feedback speed against coverage depth:

| Tier | Trigger | Typical Scope | Execution Time Budget |
| --- | --- | --- | --- |
| Smoke/fast regression | Every commit or pull request | Small curated subset covering core nominal and known-fragile behaviors | Seconds to a few minutes |
| Safety-critical regression | Any change touching safety-relevant components (planners, safety monitors, protective-stop logic) | All test cases tied to hard safety invariants, regardless of suite size | Minutes to tens of minutes, prioritized over general coverage |
| Full regression | Pre-merge or nightly/scheduled | Comprehensive suite across boundary, combinatorial, and fault-injection cases | Potentially hours; run asynchronously from developer feedback loop |
| Extended/stress regression | Pre-release or periodic | Long-duration runs, large-scale randomized seed sweeps, rare-event stress tests | Hours to days; typically scheduled rather than blocking |

Tying test-suite tier selection to the specific component a change touches — rather than always running either the fastest or the most exhaustive suite uniformly — allows safety-relevant changes to receive disproportionate scrutiny without imposing that same cost on every unrelated change, directly mirroring the risk-informed rigor-scaling principle used in model credibility assessment frameworks.

### Practical Example — Structuring a Regression Comparison Harness

```python
from dataclasses import dataclass
from typing import Callable
import statistics

@dataclass
class RegressionResult:
    test_name: str
    baseline_metric_values: list[float]
    candidate_metric_values: list[float]
    metric_name: str
    tolerance_pct: float

def statistically_equivalent(result: RegressionResult) -> bool:
    """
    Compare candidate vs baseline metric distributions using mean
    difference relative to baseline standard deviation, flagging a
    regression only if the shift exceeds run-to-run noise by a
    meaningful margin -- avoids false regression flags from expected
    stochastic variance in physics-based simulation runs.
    """
    baseline_mean = statistics.mean(result.baseline_metric_values)
    baseline_stdev = statistics.pstdev(result.baseline_metric_values) or 1e-6
    candidate_mean = statistics.mean(result.candidate_metric_values)

    relative_shift = abs(candidate_mean - baseline_mean) / abs(baseline_mean or 1e-6)
    noise_normalized_shift = abs(candidate_mean - baseline_mean) / baseline_stdev

    within_declared_tolerance = relative_shift <= result.tolerance_pct
    within_noise_band = noise_normalized_shift <= 2.0  # ~2 std devs

    return within_declared_tolerance or within_noise_band

def check_safety_invariants(run_log: dict) -> list[str]:
    """Hard invariant checks independent of any baseline comparison."""
    violations = []
    if run_log.get("min_separation_distance_m", float("inf")) < 0.15:
        violations.append("protective_stop_distance_violated")
    if run_log.get("max_joint_torque_nm", 0) > run_log.get("rated_max_torque_nm", float("inf")):
        violations.append("joint_torque_limit_exceeded")
    return violations

def evaluate_regression_case(result: RegressionResult, run_log: dict) -> dict:
    invariant_violations = check_safety_invariants(run_log)
    behavioral_pass = statistically_equivalent(result) and not invariant_violations
    return {
        "test_name": result.test_name,
        "passed": behavioral_pass,
        "invariant_violations": invariant_violations,
        "requires_human_review": bool(invariant_violations) or not behavioral_pass,
    }
```

This pattern — statistical rather than exact comparison against baseline for continuous metrics, combined with independent hard-invariant checks that can fail a test case regardless of baseline comparison outcome — reflects how regression evaluation for simulation and control software must separate "did behavior shift beyond expected noise" from "was a non-negotiable safety property violated," since the two questions require different evidence and different response urgency.

### Baseline Management

A distinct operational challenge in regression testing for evolving simulation and control systems is **baseline maintenance**: when should the "golden" reference behavior itself be updated to reflect an intentional, reviewed change, versus preserved so that unintentional drift continues to be caught?

- **Intentional behavioral changes** (e.g., a deliberately retuned controller producing smoother but numerically different trajectories) require an explicit, reviewed baseline update, ideally with documented justification traceable back to the change that motivated it — silently updating baselines to make failing tests pass defeats the purpose of regression testing entirely.
- **Baseline versioning** alongside code versioning ensures that a given commit's regression results are always compared against the baseline that was current *at that point in development history*, not an arbitrarily later or earlier reference.
- **Baseline re-validation** — because a regression baseline is only as trustworthy as the validation evidence behind it, baselines themselves periodically warrant re-validation against real-world reference data, particularly after significant simulation engine or sensor model updates, to guard against a baseline drifting away from real-world fidelity over many incremental, individually-small changes.

### Common Pitfalls

- **Treating stochastic variance as regression** — flagging every run-to-run difference in a stochastic system as a failure produces alert fatigue and erodes trust in the regression suite, motivating the statistical rather than exact comparison approaches described above.
- **Baseline rot** — allowing golden baselines to silently accumulate un-reviewed updates (e.g., automatically re-baselining on any failure) eliminates the suite's ability to catch genuine regressions, since the baseline no longer represents an independently validated reference point.
- **Coverage gaps in safety-relevant regression subsets** — if the fast/frequent regression tier does not include safety-invariant checks, safety-relevant regressions may only surface at the much slower full-suite cadence, delaying detection of the most consequential defect category.
- **Ignoring non-functional regression** — regression testing focused solely on task success/failure can miss meaningful regressions in non-functional properties such as computational performance (simulation or control-loop execution time), memory usage, or energy consumption, which matter directly for real-time control software deployed on resource-constrained robot hardware.
- **Insufficient seed/repetition coverage** — running each regression case only once, rather than across enough randomized seeds to characterize its statistical behavior, undermines the validity of any statistical-equivalence comparison and can both mask genuine regressions and produce false-positive flags from ordinary variance.

[Inference] The emphasis on statistical rather than exact-match comparison, and on separating hard-invariant checks from general behavioral comparison, follows from the same closed-loop, physics-driven characteristics that shape test case design more broadly for simulated robotic systems — regression testing does not introduce new fundamental challenges so much as it applies the general test-design considerations repeatedly and comparatively across a system's change history.

[Unverified] Specific tolerance thresholds, tiering time budgets, and seed-count requirements shown above are illustrative; appropriate values depend on the specific system's risk profile, consistent with the risk-informed rigor scaling described under model credibility assessment frameworks, and should be established through explicit organizational or project-level policy rather than adopted as universal defaults.

**Related Topics:**

- Continuous integration (CI) pipeline design for physics-based simulation testing
- Statistical hypothesis testing methods for behavioral equivalence comparison
- Golden/reference trajectory curation and review processes
- Flaky test identification and triage in stochastic simulation contexts
- Non-functional regression testing (performance, memory, real-time deadlines)
- Baseline versioning strategies tied to source control history