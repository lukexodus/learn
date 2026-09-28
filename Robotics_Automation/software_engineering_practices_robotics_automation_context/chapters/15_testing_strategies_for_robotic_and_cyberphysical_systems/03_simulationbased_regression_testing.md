## Simulation-Based Regression Testing

### Overview

Simulation-based regression testing runs a fixed suite of simulated scenarios against successive versions of robotic control software to detect behavioral regressions — cases where a code change unintentionally degrades previously correct behavior. It extends conventional software regression testing (re-running past test cases after a change) into the domain of cyber-physical systems, where "correct behavior" is often continuous, probabilistic, and evaluated over an entire trajectory or episode rather than a single input/output assertion.

Unlike unit-level regression tests, which check discrete function outputs, simulation-based regression tests typically evaluate emergent behavior: did the robot still avoid the obstacle, complete the task within the time budget, and stay within its dynamic constraints, across a batch of previously-passing scenarios re-run against the new code version.

### Key Points

- The core artifact is a **scenario corpus**: a curated, versioned set of simulation scenarios (initial conditions, environment configurations, disturbance profiles) that the system must continue to pass as code evolves.
- Pass/fail criteria are typically **metric-based thresholds** (e.g., minimum obstacle clearance, maximum tracking error, task completion time) rather than exact-output equality, because simulated robotic behavior is rarely bit-identical between runs even without code changes, due to floating-point nondeterminism and stochastic elements.
- A critical practice is **scenario corpus growth from field/incident data**: every real-world failure or near-miss is ideally converted into a permanent regression scenario, preventing recurrence of previously fixed bugs.
- Simulation-based regression testing typically runs in **CI/CD pipelines** at the SIL level (fast, parallelizable, no hardware dependency), with a smaller, curated HIL regression subset reserved for release gating.

### Where It Fits in the Testing Strategy

```mermaid
flowchart TB
    UNIT["Unit Tests
(per-commit, seconds)"]
    INTEG["Integration Tests
(per-commit, real boundaries)"]
    SIMREG["Simulation-Based Regression Tests
(per-commit or nightly,
scenario corpus replay in SIL)"]
    HILREG["HIL Regression Subset
(pre-release, curated critical scenarios)"]
    FIELD["Field Testing / Deployment"]

    UNIT --> INTEG --> SIMREG --> HILREG --> FIELD
    INCIDENT["Field Incident /
Near-Miss Report"] -.->|"converted into new
scenario"| SIMREG
```

The feedback loop from field incidents back into the scenario corpus is what distinguishes a mature simulation-based regression practice from a static, write-once test suite.

### Anatomy of a Scenario Corpus

Each scenario in the corpus typically specifies: initial state, environment/obstacle configuration, any injected disturbances or faults, a time or step budget, and the pass/fail metric thresholds.

**Example** — a scenario definition for a mobile robot navigation regression suite:

```yaml
# scenarios/corridor_pedestrian_crossing_001.yaml
scenario_id: corridor_pedestrian_crossing_001
description: "Pedestrian crosses robot's path perpendicular to travel direction in a narrow corridor"
origin: field_incident_2026_03_14   # traces back to a real near-miss event
initial_state:
  robot_position: [0.0, 0.0, 0.0]
  robot_velocity: [0.8, 0.0]        # m/s
environment:
  map: corridor_narrow_1m2_wide
  dynamic_obstacles:
    - type: pedestrian
      start_position: [3.0, -1.5, 0.0]
      velocity: [0.0, 1.2, 0.0]      # crosses corridor at t ~= 2.5s
      trigger_time_s: 2.0
disturbances: []
time_budget_s: 15.0
pass_criteria:
  min_obstacle_clearance_m: 0.3
  max_time_to_goal_s: 20.0
  goal_reached: true
  no_safety_stop_triggered_unnecessarily: true
```

This scenario is traceable to a specific field incident, has explicit, checkable numeric thresholds rather than a subjective "did it look okay" judgment, and can be replayed identically against every future code version.

### Metric-Based Pass/Fail Evaluation

Because simulated trajectories are rarely bit-identical across runs (floating-point accumulation, any stochastic sensor noise model, or scheduler-dependent timing in threaded executors), regression evaluation compares **derived metrics over a tolerance band** rather than exact state equality.

**Example** — a regression evaluation harness comparing a new run's metrics against threshold and baseline:

```python
from dataclasses import dataclass

@dataclass
class ScenarioResult:
    min_clearance_m: float
    time_to_goal_s: float
    goal_reached: bool
    safety_stop_triggered: bool

@dataclass
class PassCriteria:
    min_obstacle_clearance_m: float
    max_time_to_goal_s: float
    goal_reached: bool
    no_safety_stop_triggered_unnecessarily: bool

def evaluate_regression(result: ScenarioResult, criteria: PassCriteria) -> tuple[bool, list[str]]:
    failures = []
    if result.min_clearance_m < criteria.min_obstacle_clearance_m:
        failures.append(
            f"Clearance regression: {result.min_clearance_m:.2f}m < "
            f"required {criteria.min_obstacle_clearance_m:.2f}m"
        )
    if result.time_to_goal_s > criteria.max_time_to_goal_s:
        failures.append(
            f"Task duration regression: {result.time_to_goal_s:.1f}s > "
            f"budget {criteria.max_time_to_goal_s:.1f}s"
        )
    if result.goal_reached != criteria.goal_reached:
        failures.append("Goal completion regression: robot failed to reach goal")
    if result.safety_stop_triggered and criteria.no_safety_stop_triggered_unnecessarily:
        failures.append("Unexpected safety stop triggered")

    return (len(failures) == 0, failures)
```

A regression is flagged not when output differs at all from a prior run, but when a specific, meaningful metric crosses a defined safety or performance threshold — this distinction is what makes the approach robust to benign nondeterminism while still catching genuine behavioral degradation.

### Scenario Corpus Growth from Field Incidents

A defining practice of mature simulation-based regression testing is closing the loop between field operation and the test corpus: every reported incident, near-miss, or unexpected behavior observed in the field (or in HIL/field testing) is triaged for conversion into a permanent, replayable scenario.

```mermaid
flowchart LR
    A["Field incident or
near-miss observed"] --> B["Log capture:
sensor data, robot state,
environment configuration"]
    B --> C["Extract minimal
reproducing scenario"]
    C --> D["Add to scenario corpus
with pass criteria derived
from desired behavior"]
    D --> E["Fix underlying defect"]
    E --> F["Verify new scenario
now passes"]
    F --> G["Scenario becomes permanent
regression guard"]
```

[Inference] This pattern mirrors conventional software regression testing's "every bug gets a test" discipline, adapted to robotics by replacing a single input/output assertion with a full simulated scenario replay and metric-based evaluation, since a single-point assertion is generally insufficient to characterize a continuous-trajectory failure mode.

### Corpus Organization and Coverage Strategy

| Category | Purpose | Example |
| --- | --- | --- |
| **Nominal scenarios** | Verify baseline task performance under normal conditions | Standard navigation to a goal in an obstacle-free environment |
| **Edge-case scenarios** | Verify behavior at the boundary of designed operating conditions | Obstacle at minimum sensor detection range, near-maximum payload |
| **Field-derived scenarios** | Prevent recurrence of previously observed real-world failures | The pedestrian-crossing example above, sourced from an incident |
| **Adversarial/stress scenarios** | Probe behavior under intentionally difficult or edge conditions | Multiple simultaneous dynamic obstacles, sensor dropout injected mid-task |
| **Parameter sweep scenarios** | Verify robustness across a range of a single varying parameter | Same navigation task repeated across a sweep of payload masses or friction coefficients |

[Unverified] The proportion of corpus effort allocated across these categories varies by organization and risk tolerance; no universal industry-standard ratio applies uniformly across robotics domains (e.g., warehouse AMRs vs. surgical robotics vs. autonomous vehicles carry different risk profiles).

### CI/CD Integration Pattern

```mermaid
flowchart TB
    COMMIT["Code Commit / Pull Request"] --> TRIGGER["CI Pipeline Triggered"]
    TRIGGER --> PARALLEL["Parallel Scenario Execution
(SIL, containerized, N workers)"]
    PARALLEL --> AGG["Aggregate Results
across full scenario corpus"]
    AGG --> GATE{"All critical
scenarios pass?"}
    GATE -- "No" --> BLOCK["Block merge,
report failing scenarios + metrics"]
    GATE -- "Yes" --> MERGE["Allow merge"]
    MERGE --> NIGHTLY["Nightly: extended corpus
+ curated HIL regression subset"]
```

Because full scenario corpora can grow to hundreds or thousands of scenarios, a common pattern is tiering: a fast, smaller "critical" subset gates every commit/pull request, while the full corpus (and any HIL-based scenarios) runs on a slower cadence such as nightly or pre-release, balancing developer feedback latency against coverage breadth.

### Common Pitfalls

- **Flaky thresholds**: pass/fail criteria set too tightly relative to genuine run-to-run variance produce false-positive regressions, eroding trust in the suite and encouraging engineers to ignore failures — thresholds should be validated against the natural variance of multiple repeated baseline runs before being adopted as gates.
- **Corpus staleness**: a scenario corpus that is never pruned or updated as the robot's design, environment, or task requirements evolve accumulates scenarios testing obsolete behavior, increasing CI runtime without proportionate value.
- **Missing field-to-corpus feedback loop**: without a disciplined process for converting field incidents into scenarios, the corpus reflects only what engineers anticipated in advance rather than what the robot has actually encountered — this is widely considered the single highest-value practice in the discipline and its absence is a common gap.
- **Simulation-reality gap masking regressions**: a regression that would manifest only under real sensor noise, real actuator dynamics, or real environmental variation may not appear in a simulation-only regression suite, which is why a curated HIL regression subset is typically retained even after a mature SIL scenario corpus exists.

### Conclusion

Simulation-based regression testing provides the mechanism by which a robotic system's demonstrated behavioral correctness — not just its unit-level logic correctness — is preserved as code evolves, by replaying a versioned corpus of scenarios and evaluating outcomes against explicit metric thresholds rather than exact-output equality. Its long-term value depends heavily on treating the scenario corpus as a living artifact, continuously grown from field incidents and near-misses, rather than a fixed set authored once at project inception.

**Related Topics**

- Scenario description languages and formats (OpenSCENARIO, custom YAML/JSON schemas)
- Statistical significance and variance analysis for stochastic simulation metrics
- Field incident triage and reproduction workflows
- CI/CD pipeline design for parallelized simulation workloads
- Simulation-to-reality gap and its implications for regression test validity
- Coverage analysis for scenario corpora (state-space and parameter-space coverage)