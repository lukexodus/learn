## Scenario Based Testing and Scenario Coverage


### Overview

Scenario based testing (SBT) verifies a robotic or automation system by exercising it against explicitly defined **scenarios**: structured descriptions of a situation, the actors and conditions involved, the events that unfold, and the criteria for acceptable behavior. **Scenario coverage** measures how much of the relevant situation space those scenarios exercise. Together they replace the question "did we test enough code?" with "did we test enough situations the system will actually encounter?"

**Key Points**

- A scenario is a test case at the *situation* level: world, initial state, actors, triggers, duration, and acceptance criteria, all machine-readable and executable.
- Scenarios can be executed in simulation, in replay (for open-loop components), on hardware-in-the-loop rigs, or on test tracks and test cells. The scenario description is the portable artifact.
- Coverage is always measured **relative to a defined domain** (an operational design domain, ODD). Coverage numbers without a stated domain are not meaningful.
- Scenario coverage is a proxy for risk reduction, not a proof of safety. High coverage of a poorly defined domain is weak evidence.
- Scenarios are derived from multiple sources (requirements, hazard analysis, field incidents, standards, and automated generation) and must be traced to those sources.

### Terminology

| Term | Definition |
| --- | --- |
| **Scenario** | A description of a temporal sequence of scenes, actions, and events involving the system and its environment, plus the conditions for evaluating the outcome |
| **Scene** | A snapshot of the world at one instant: entities, their states, and static environment |
| **Operational design domain (ODD)** | The explicit set of conditions under which the system is designed to operate (environment, speed range, lighting, payload, presence of humans, etc.) |
| **Parameter space** | The set of all values the scenario's variable attributes can take |
| **Logical scenario** | A scenario with parameters expressed as ranges or distributions |
| **Concrete scenario** | A logical scenario with every parameter fixed to a specific value (executable) |
| **Functional scenario** | A high-level, natural-language or semi-formal description with no numeric parameters |
| **Oracle** | The mechanism deciding pass or fail for a scenario run |
| **Criticality** | A measure of how close a scenario run came to a hazard (e.g., minimum clearance, time-to-collision) |
| **Scenario library / catalog** | The versioned, traceable collection of scenarios |

### Scenario Abstraction Levels

A widely used three-level abstraction moves from human-readable intent to executable test case:

| Level | Content | Example | Audience |
| --- | --- | --- | --- |
| **Functional** | Qualitative description, entities and relationships | "AMR traverses an aisle while a forklift crosses perpendicular" | Safety engineers, stakeholders |
| **Logical** | Parameter names with ranges or distributions | forklift speed $\in [0.5, 3.0]$ m/s, crossing time $\in [0, 30]$ s, floor friction $\in [0.3, 0.9]$ | Test engineers |
| **Concrete** | Fixed parameter values, seeds, and exact initial conditions | forklift speed = 2.0 m/s, crossing at $t = 8$ s, friction = 0.6, seed = 1234 | Test executor |

```mermaid
flowchart TD
    S[Sources: requirements, hazards, incidents, standards] --> F[Functional Scenarios]
    F --> L[Logical Scenarios: parameter ranges + distributions]
    L --> G[Sampling / Generation Strategy]
    G --> C[Concrete Scenarios]
    C --> X[Execution: simulation / replay / HIL / field]
    X --> O[Oracles + Metrics]
    O --> R[Results + Criticality]
    R --> V[Coverage Analysis against ODD]
    V -->|gaps found| F
    V -->|failures found| B[Bug fix + permanent regression scenario]
    B --> C
```

### Scenario Sources

| Source | How it produces scenarios | Strength | Weakness |
| --- | --- | --- | --- |
| Requirements | Each requirement yields at least one nominal and one boundary scenario | Traceable | Only as complete as the requirements |
| Hazard analysis (HARA, FMEA, STPA) | Each hazard or unsafe control action becomes a scenario family | Targets risk directly | Depends on analyst completeness |
| Field incidents and logs | Reconstruct incidents and near misses | Realistic, high value | Biased toward past failures |
| Naturalistic data mining | Cluster recorded runs into scenario classes and extract distributions | Reflects real frequency | Needs large, labeled datasets |
| Standards and regulations | Mandatory test cases from applicable standards | Compliance evidence | Often minimal, not exhaustive |
| Expert brainstorming / checklists | Domain experts enumerate edge cases | Captures tacit knowledge | Subjective, author bias |
| Automated generation | Combinatorial, search-based, or learned generators | Scales, finds unexpected cases | Needs realism constraints |

Applicable standards vary by domain and region (for example, functional safety, safety of the intended functionality, machine safety, and mobile robot safety standards). Verify the current edition and applicability for the specific product and market.

### Defining the Operational Design Domain

The ODD is the denominator of every coverage statement. A structured ODD defines each dimension and its permitted values.

| ODD dimension | Example values (warehouse AMR) |
| --- | --- |
| Environment | Indoor, flat floors, aisles 1.5 m to 4 m wide |
| Lighting | 50 lux to 1000 lux, no direct sunlight |
| Speed | 0 to 1.5 m/s |
| Payload | 0 to 50 kg |
| Dynamic actors | Humans on foot, forklifts, other AMRs |
| Floor condition | Dry, occasionally wet |
| Connectivity | Wi-Fi with intermittent loss |
| Sensors | 2D LiDAR, depth camera, wheel odometry, IMU |

**Example**

```yaml
# odd/warehouse_amr_v2.yaml
odd_id: warehouse_amr_v2
dimensions:
  aisle_width_m:     {type: continuous, range: [1.5, 4.0]}
  max_speed_mps:     {type: continuous, range: [0.0, 1.5]}
  payload_kg:        {type: continuous, range: [0, 50]}
  lighting_lux:      {type: continuous, range: [50, 1000]}
  floor:             {type: categorical, values: [dry, wet, dusty]}
  human_presence:    {type: categorical, values: [none, sparse, dense]}
  forklift_present:  {type: boolean}
  network:           {type: categorical, values: [stable, intermittent, lost]}
out_of_odd_behavior: safe_stop_and_request_assistance
```

**Out-of-ODD behavior** (detecting departure from the ODD and degrading or stopping safely) is itself a scenario family that needs explicit tests.

### Scenario Description Formats

| Format type | Purpose | Notes |
| --- | --- | --- |
| Project-specific YAML/JSON | Lightweight, versionable, schema-validated | Common in robotics teams |
| Standardized scenario languages (OpenSCENARIO-style, SDF-based worlds with behavior scripts) | Portability across simulators | Tool support and feature coverage vary; verify against current spec versions |
| Domain-specific languages (e.g., probabilistic scenario languages) | Compact expression of distributions and constraints | Learning curve; tooling varies |
| Behavior trees / state machines for actors | Reactive actor behavior | Needs deterministic seeding |
| Temporal-logic specifications | Formal pass/fail criteria | Requires well-defined signals |

**Schema validation.** Validate every scenario file against a JSON Schema before execution so malformed files fail fast and consistently.

```python
# tools/validate_scenario.py
import json
import sys
from pathlib import Path

import yaml
from jsonschema import Draft202012Validator

SCHEMA = {
    "type": "object",
    "required": ["id", "odd_id", "world", "seed", "duration_s", "criteria", "trace"],
    "properties": {
        "id": {"type": "string", "pattern": "^[a-z0-9_]+$"},
        "odd_id": {"type": "string"},
        "world": {"type": "string"},
        "seed": {"type": "integer"},
        "duration_s": {"type": "number", "exclusiveMinimum": 0},
        "parameters": {"type": "object"},
        "criteria": {"type": "array", "minItems": 1},
        "trace": {
            "type": "object",
            "required": ["requirements"],
            "properties": {
                "requirements": {"type": "array", "items": {"type": "string"}, "minItems": 1},
                "hazards": {"type": "array", "items": {"type": "string"}},
                "source": {"type": "string"},
            },
        },
    },
}


def main(root: str) -> int:
    validator = Draft202012Validator(SCHEMA)
    errors = 0
    for path in sorted(Path(root).glob("**/*.yaml")):
        doc = yaml.safe_load(path.read_text())
        for err in validator.iter_errors(doc):
            errors += 1
            print(f"{path}: {'/'.join(map(str, err.path))}: {err.message}")
    return 1 if errors else 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1]))
```

### Scenario Anatomy

**Example**

```yaml
# scenarios/logical/aisle_crossing.yaml  (logical scenario)
id: aisle_crossing
odd_id: warehouse_amr_v2
description: AMR traverses an aisle while a forklift crosses perpendicular
world: worlds/warehouse_v3.sdf
duration_s: 90
trace:
  requirements: [REQ-NAV-012, REQ-SAF-004]
  hazards: [HAZ-017-collision-with-vehicle]
  source: hazard_analysis
parameters:
  aisle_width_m:     {dist: uniform, range: [1.5, 4.0]}
  amr_speed_mps:     {dist: uniform, range: [0.3, 1.5]}
  forklift_speed_mps:{dist: uniform, range: [0.5, 3.0]}
  forklift_start_s:  {dist: uniform, range: [0.0, 30.0]}
  floor:             {dist: categorical, values: [dry, wet], weights: [0.8, 0.2]}
  lidar_dropout_s:   {dist: choice, values: [0.0, 0.5, 2.0], weights: [0.7, 0.2, 0.1]}
criteria:
  - {type: invariant, name: no_collision}
  - {type: invariant, name: min_clearance_m, value: 0.3}
  - {type: task, name: goal_reached, within_s: 60}
  - {type: metric, name: max_decel_mps2, value: 3.0}
```

A **sampler** draws parameter values (with a recorded seed) to produce concrete scenarios; each concrete scenario is saved with its resolved parameters so it can be re-run exactly.

### Scenario Generation Strategies

| Strategy | Description | Typical use |
| --- | --- | --- |
| Hand-authored | Engineers write scenarios from requirements and hazards | Core regression and compliance set |
| Full grid | All combinations of discretized values | Small parameter spaces |
| Random / Monte Carlo | Sample from parameter distributions | Broad exploration, statistical estimates |
| Latin hypercube / low-discrepancy (Sobol, Halton) | Space-filling sampling with better uniformity than pure random | Continuous spaces with limited budget |
| Combinatorial (pairwise, $t$-way) | Cover all $t$-tuples of parameter values with few cases | Interaction bugs among discrete parameters |
| Boundary-value / equivalence classes | Pick values at and around boundaries of each class | Edge-of-range behavior |
| Search-based / falsification | Optimize parameters to minimize a safety margin | Finding near-failures efficiently |
| Importance sampling | Over-sample risky regions, reweight to keep estimates unbiased | Rare-event probability estimation |
| Log-derived | Extract scenarios from recorded data and perturb them | Realistic, field-grounded variations |
| Learned generative models | Train models on real scenarios to generate new plausible ones | Large-scale diversification; validity needs checking |

**Grid growth.** With $d$ parameters each at $n$ levels, a full grid has $N = n^d$ cases. For $d = 8$ and $n = 5$, $N = 390{,}625$, which motivates combinatorial and sampling methods.

**Pairwise (2-way) combinatorial coverage.** Many defects are triggered by the interaction of only a small number of parameters. [Inference] Empirical studies in software testing report that most failures involve few interacting factors, but this does not guarantee that robotic scenarios follow the same distribution; treat pairwise as a cost-effective baseline, not a guarantee.

**Example**

```python
# tools/gen_pairwise.py -- requires the `allpairspy` package
from allpairspy import AllPairs

params = [
    ["dry", "wet"],                 # floor
    [0.3, 0.9, 1.5],                # amr speed (m/s)
    [0.5, 1.5, 3.0],                # forklift speed (m/s)
    [0.0, 0.5, 2.0],                # lidar dropout (s)
    ["none", "sparse", "dense"],    # human presence
]
cases = list(AllPairs(params))
print(f"{len(cases)} pairwise cases (vs {2*3*3*3*3} full grid)")
for i, c in enumerate(cases[:5]):
    print(i, c)
```

**Output**

```text
17 pairwise cases (vs 162 full grid)
0 ['dry', 0.3, 0.5, 0.0, 'none']
1 ['wet', 0.9, 1.5, 0.5, 'none']
2 ['wet', 0.3, 3.0, 2.0, 'sparse']
3 ['dry', 1.5, 3.0, 0.5, 'dense']
4 ['wet', 1.5, 0.5, 0.0, 'sparse']
```

The case count and ordering depend on the library version and algorithm; the output above is illustrative.

### Sampling from Parameter Distributions

**Example**

```python
# tools/sample_scenarios.py
import copy
import random
from pathlib import Path

import yaml


def draw(spec: dict, rng: random.Random):
    d = spec["dist"]
    if d == "uniform":
        lo, hi = spec["range"]
        return rng.uniform(lo, hi)
    if d == "categorical":
        return rng.choices(spec["values"], weights=spec.get("weights"))[0]
    if d == "choice":
        return rng.choices(spec["values"], weights=spec.get("weights"))[0]
    raise ValueError(f"unknown dist: {d}")


def concretize(logical: dict, master_seed: int, n: int, out_dir: Path):
    out_dir.mkdir(parents=True, exist_ok=True)
    rng = random.Random(master_seed)
    for i in range(n):
        concrete = copy.deepcopy(logical)
        concrete["id"] = f'{logical["id"]}__{master_seed}_{i:04d}'
        concrete["seed"] = rng.randrange(2**31)        # per-run simulator seed
        concrete["parameters"] = {k: draw(v, rng) for k, v in logical["parameters"].items()}
        (out_dir / f'{concrete["id"]}.yaml').write_text(yaml.safe_dump(concrete))


if __name__ == "__main__":
    logical = yaml.safe_load(Path("scenarios/logical/aisle_crossing.yaml").read_text())
    concretize(logical, master_seed=7, n=200, out_dir=Path("out/concrete"))
```

Storing the **master seed**, the **sampler version**, and the **resolved parameters** makes every concrete scenario reproducible and auditable.

### Oracles and Criticality Metrics

| Oracle class | Examples |
| --- | --- |
| Hard safety invariants | No collision; speed below zone limit; stop within distance $d_{stop}$ |
| Task success | Goal reached; item delivered; cycle time within bound |
| Quality metrics | Jerk, path length, energy, tracking error |
| Temporal properties | "Whenever a human is within 1.0 m, speed $< 0.3$ m/s within 200 ms" |
| Differential | Candidate build compared to a baseline build on identical concrete scenarios |
| Statistical | Success rate over $N$ concrete scenarios exceeds a bound |

**Criticality metrics**

- Minimum clearance: $d_{min} = \min_{t}\, d\big(\text{robot}(t), \text{obstacle}(t)\big)$
- Time-to-collision under constant relative velocity: $\text{TTC} = \dfrac{d}{v_{rel}}$ for closing speed $v_{rel} > 0$
- Required deceleration to stop before an obstacle at distance $d$ with closing speed $v$: $a_{req} = \dfrac{v^2}{2d}$
- Robustness of a "stay above $d_{safe}$" property: $\rho = \min_{t \in [0,T]}\big(d(t) - d_{safe}\big)$, positive when satisfied, negative when violated

Recording continuous criticality values (not just pass/fail) supports near-miss analysis, trend tracking across builds, and search-based generation.

**Example**

```python
# tools/oracles.py
import math
from dataclasses import dataclass


@dataclass
class Sample:
    t: float
    clearance_m: float
    speed_mps: float
    human_dist_m: float


def robustness_clearance(trace: list[Sample], d_safe: float) -> float:
    return min(s.clearance_m for s in trace) - d_safe


def required_decel(speed: float, dist: float) -> float:
    return math.inf if dist <= 0 else speed**2 / (2.0 * dist)


def check_human_speed_rule(trace, dist_thresh=1.0, speed_max=0.3, response_s=0.2):
    """If a human enters dist_thresh, speed must drop below speed_max within response_s."""
    violations = []
    entered_at = None
    for s in trace:
        if s.human_dist_m < dist_thresh:
            if entered_at is None:
                entered_at = s.t
            if s.t - entered_at > response_s and s.speed_mps > speed_max:
                violations.append(s.t)
        else:
            entered_at = None
    return violations
```

### Scenario Coverage

Coverage answers: *of the situations the ODD allows, which have the test suite exercised, and how well?* No single metric is sufficient; use several complementary measures.

| Coverage type | Definition | Strength | Limitation |
| --- | --- | --- | --- |
| **Requirement coverage** | Each requirement traces to at least one passing scenario | Auditable | Only as good as the requirements |
| **Hazard coverage** | Each identified hazard or unsafe control action has scenarios | Risk-focused | Limited by hazard analysis completeness |
| **ODD category coverage** | Each categorical ODD value appears in at least one scenario | Simple to compute | Ignores interactions |
| **Parameter-space coverage** | Fraction of discretized cells of the parameter space visited | Quantifies spread | Exponential cell count |
| **$t$-way combinatorial coverage** | Fraction of all $t$-tuples of parameter values covered | Scalable interaction measure | Needs discretization |
| **Behavioral / state coverage** | States and transitions of the system's state machine exercised | Exposes untested modes | Requires an explicit behavioral model |
| **Criticality coverage** | Distribution of scenarios across criticality levels (including near-miss range) | Ensures hard cases are present | Needs agreed criticality metric |
| **Code coverage (supporting)** | Statement/branch coverage of the SUT during scenario runs | Finds dead or unreached code | Does not measure situation diversity |
| **Failure-mode coverage** | Injected faults across sensors, actuators, comms, compute | Tests degraded operation | Depends on fault taxonomy |

**Parameter-space coverage.** Partition each of $d$ parameters into bins; the number of cells is $\prod_{i=1}^{d} n_i$. Coverage is

$$C_{space} = \frac{|\text{cells visited by at least one scenario}|}{\prod_{i=1}^{d} n_i}$$

**$t$-way coverage.** For discrete parameters with value counts $v_1, \dots, v_d$, the total number of $t$-tuples is $\sum_{S \subset \{1..d\},\, |S|=t} \prod_{i \in S} v_i$. Coverage is

$$C_{t} = \frac{|\text{distinct } t\text{-tuples covered}|}{\text{total possible } t\text{-tuples}}$$

**Requirement and hazard coverage.**

$$C_{req} = \frac{|\text{requirements with at least one passing scenario}|}{|\text{requirements}|}, \qquad C_{haz} = \frac{|\text{hazards with at least one scenario}|}{|\text{hazards}|}$$

A requirement is "covered" only if its linked scenarios pass **and** their oracles actually check that requirement. Scenarios that run but do not assert anything inflate the metric.

**Example**

```python
# tools/coverage.py
import itertools
from collections import defaultdict


def bin_index(value, lo, hi, n_bins):
    if value <= lo:
        return 0
    if value >= hi:
        return n_bins - 1
    return int((value - lo) / (hi - lo) * n_bins)


def space_coverage(scenarios, dims):
    """dims: {name: (lo, hi, n_bins)} for continuous; {name: [values]} for categorical."""
    total = 1
    for spec in dims.values():
        total *= spec[2] if isinstance(spec, tuple) else len(spec)

    visited = set()
    for sc in scenarios:
        cell = []
        for name, spec in dims.items():
            v = sc[name]
            if isinstance(spec, tuple):
                lo, hi, nb = spec
                cell.append(bin_index(v, lo, hi, nb))
            else:
                cell.append(spec.index(v))
        visited.add(tuple(cell))
    return len(visited) / total, visited


def t_way_coverage(scenarios, discrete_dims, t=2):
    """discrete_dims: {name: [values...]} ; scenarios use those exact values."""
    names = list(discrete_dims)
    total = 0
    possible = {}
    for combo in itertools.combinations(names, t):
        count = 1
        for n in combo:
            count *= len(discrete_dims[n])
        total += count
        possible[combo] = count

    covered = defaultdict(set)
    for sc in scenarios:
        for combo in itertools.combinations(names, t):
            covered[combo].add(tuple(sc[n] for n in combo))
    hit = sum(len(v) for v in covered.values())
    return hit / total


def requirement_coverage(requirements, results):
    """results: list of dicts {scenario_id, requirements: [...], passed: bool, asserts: [...]}."""
    covered = set()
    for r in results:
        if r["passed"]:
            for req in r["requirements"]:
                if req in r["asserts"]:        # oracle actually checks this requirement
                    covered.add(req)
    return len(covered) / len(requirements), sorted(set(requirements) - covered)
```

**Output**

```text
space coverage:        0.31  (1,240 / 4,000 cells)
2-way coverage:        0.97
requirement coverage:  0.92  uncovered: ['REQ-SAF-009', 'REQ-NAV-021']
hazard coverage:       0.88  uncovered: ['HAZ-023-sensor-miscalibration']
```

### Coverage Gap Analysis and Closure

```mermaid
flowchart LR
    A[Define ODD + parameter bins] --> B[Run scenario suite]
    B --> C[Compute coverage metrics]
    C --> D{Meets targets?}
    D -->|yes| E[Release evidence package]
    D -->|no| F[Identify uncovered cells / tuples / hazards]
    F --> G[Generate targeted scenarios]
    G --> H[Check feasibility inside ODD]
    H --> B
```

**Gap closure procedure**

1. Compute coverage per metric and list uncovered cells, tuples, requirements, and hazards.
2. For each gap, decide whether it is **reachable** within the ODD. Unreachable combinations (physically impossible or excluded by constraints) are documented and removed from the denominator with a written rationale.
3. Generate targeted scenarios for reachable gaps (constraint solving, directed sampling, or manual authoring).
4. Re-run and recompute coverage.
5. Record residual gaps with a risk justification instead of silently ignoring them.

**Constraint handling.** Real parameter spaces contain invalid regions (for example, a forklift path that intersects a wall, or an AMR speed above the limit for a narrow aisle). Encode constraints explicitly and reject invalid samples so coverage is measured against the **feasible** space.

### Statistical View of Coverage and Failure Rates

Coverage numbers describe breadth; statistical estimates describe frequency.

If $k$ failures occur in $N$ independent concrete scenarios drawn from a stated distribution, then $\hat{p} = k/N$. For zero failures, a conservative upper bound at about 95% confidence is

$$p_{upper} \approx \frac{3}{N}$$

The Wilson interval gives a more reliable interval for small $N$ (with $z = 1.96$):

$$\frac{\hat{p} + \frac{z^2}{2N} \pm z\sqrt{\frac{\hat{p}(1-\hat{p})}{N} + \frac{z^2}{4N^2}}}{1 + \frac{z^2}{N}}$$

**Importance sampling for rare events.** If scenarios are sampled from a proposal distribution $q(\theta)$ instead of the target distribution $p(\theta)$, the unbiased failure-probability estimate is

$$\hat{P}_{fail} = \frac{1}{N}\sum_{i=1}^{N} \mathbb{1}[\text{fail}(\theta_i)]\,\frac{p(\theta_i)}{q(\theta_i)}, \qquad \theta_i \sim q$$

Choosing $q$ to emphasize risky regions reduces variance for rare failures. The weights $p/q$ can have heavy tails, so report effective sample size and confidence intervals.

**Critical caveat.** These bounds describe the **simulated or tested scenario distribution**. They transfer to real-world failure rates only if the scenario distribution reflects real exposure and the execution environment has been validated against reality. [Inference] A scenario distribution that omits real-world situations can yield a low estimated failure rate that is meaningless for deployment.

### Coverage Targets and Release Criteria

| Criterion type | Example target |
| --- | --- |
| Requirement coverage | 100% of safety requirements have passing, asserting scenarios |
| Hazard coverage | 100% of identified hazards with at least one scenario family |
| ODD category coverage | Every categorical value present in at least one scenario |
| Pairwise coverage | At least 95% of 2-way tuples (feasible tuples only) |
| Criticality coverage | A defined minimum number of near-miss scenarios per hazard |
| Statistical | Success rate lower bound above a threshold at stated confidence over $N$ seeds |
| Regression | No scenario that passed on the previous release now fails |

The thresholds above are illustrative. Targets should be set from the system's risk level, applicable standards, and organizational policy, and recorded with their justification.

### Scenario Library Management

**Metadata per scenario**

```yaml
# scenarios/concrete/aisle_crossing__7_0042.yaml (header)
id: aisle_crossing__7_0042
logical_parent: aisle_crossing
odd_id: warehouse_amr_v2
seed: 1738291
sampler: {name: sample_scenarios, version: 0.4.1, master_seed: 7}
trace:
  requirements: [REQ-NAV-012, REQ-SAF-004]
  hazards: [HAZ-017-collision-with-vehicle]
  source: generated
status: active          # active | quarantined | retired
owner: nav-team
created: 2026-10-05
last_reviewed: 2026-10-05
```

**Library practices**

- Store scenarios in version control next to the code; store large assets (maps, meshes, recordings) via LFS, DVC, or an object store referenced by content hash.
- Tag scenarios by ODD dimensions, hazard, source, criticality, and execution cost so subsets can be selected for smoke, regression, and nightly runs.
- Maintain two sets: a **development set** used freely for debugging, and a **held-out set** that is not tuned against, to detect overfitting.
- Deduplicate near-identical scenarios to control cost. Use a distance metric over normalized parameters or trajectories.
- Review failed-then-fixed scenarios into the permanent regression set with their original seeds.
- Retire scenarios only with a recorded reason (requirement removed, ODD changed), never because they fail.
- Re-validate the library when the simulator, world assets, or system interfaces change.

### Execution Backends

| Backend | Scenario fidelity | Closed loop | Cost | Best for |
| --- | --- | --- | --- | --- |
| Pure software model (kinematic) | Low | Yes | Very low | Logic and planning, large sweeps |
| Physics simulator (SIL) | Medium to high | Yes | Low to medium | Behavior, control, integration |
| Replay with recorded data | Real sensors, fixed world | No (open loop) | Low | Perception and estimation regression |
| Hardware-in-the-loop | Real compute, simulated world | Yes | Medium to high | Timing, drivers, real-time behavior |
| Test track / test cell | Real hardware and world | Yes | High | Validation and simulator calibration |

**Scenario promotion.** Run the broad set cheaply, then promote a risk-selected subset to costlier backends. A scenario description should be executable on multiple backends by changing only the **adapter**, not the scenario itself.

```python
# tools/backend.py
from typing import Protocol


class ScenarioBackend(Protocol):
    def load(self, concrete_scenario: dict) -> None: ...
    def run(self) -> dict: ...          # returns trace + metrics
    def teardown(self) -> None: ...


def execute(backend: ScenarioBackend, scenario: dict) -> dict:
    backend.load(scenario)
    try:
        return backend.run()
    finally:
        backend.teardown()
```

### Reproducibility and Determinism

- Record for every run: scenario ID, resolved parameters, seeds (scenario, simulator, actor behavior), simulator version, SUT git SHA, container image digest, and ODD ID.
- Use deterministic lockstep stepping and the simulation clock for assertion-bearing tests.
- Seed all random sources and log the seeds.
- Compare floating-point results with tolerances; [Inference] bit-exact reproducibility across different hardware and GPU configurations is generally unrealistic.
- Repeat borderline scenarios across multiple seeds to separate genuine defects from nondeterminism.

If a flaky failure occurs with probability $p$ per run, repeating $N$ times exposes it with probability $1 - (1-p)^N$. For $p = 0.02$ and $N = 50$, this is about $0.64$.

### CI Integration

```yaml
# .github/workflows/scenario-tests.yml (illustrative)
name: scenario-tests
on:
  pull_request:
  schedule:
    - cron: "0 3 * * *"
jobs:
  validate:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - run: python tools/validate_scenario.py scenarios/
      - run: python tools/check_traceability.py scenarios/ requirements.yaml hazards.yaml

  smoke:
    needs: validate
    runs-on: ubuntu-latest
    container: ghcr.io/example/sim-stack@sha256:<pinned-digest>
    steps:
      - uses: actions/checkout@v4
      - run: pytest tests/scenarios -m smoke --junitxml=out/smoke.xml
      - uses: actions/upload-artifact@v4
        if: always()
        with: {name: smoke-artifacts, path: out/}

  nightly-coverage:
    if: github.event_name == 'schedule'
    runs-on: [self-hosted, gpu]
    steps:
      - uses: actions/checkout@v4
      - run: python tools/sample_scenarios.py --n 2000 --master-seed ${{ github.run_number }}
      - run: python tools/run_suite.py out/concrete --workers 16 --out out/results.json
      - run: python tools/coverage.py out/results.json --odd odd/warehouse_amr_v2.yaml --report out/coverage.json
      - run: python tools/gate.py out/coverage.json --min-req 1.0 --min-hazard 1.0 --min-2way 0.95
      - uses: actions/upload-artifact@v4
        if: always()
        with: {name: coverage-report, path: out/}
```

**CI practices**

- Validate schemas and traceability links as a fast first stage.
- Tier suites: smoke on every pull request, regression on merge, large sampled sweeps nightly or weekly.
- Vary the master seed across nightly runs to explore new regions, while keeping a fixed seed set for regression comparison.
- Publish a coverage report per build and track coverage trends. Fail the gate when coverage drops below target or when a previously covered requirement loses coverage.
- Retain failing artifacts (logs, recorded traces, optional video) and convert each distinct failure into a named regression scenario.

### Common Pitfalls

| Pitfall | Symptom | Mitigation |
| --- | --- | --- |
| Coverage without an ODD | Impressive percentages, unclear meaning | Define and version the ODD first |
| Counting non-asserting scenarios | High requirement coverage, real defects slip through | Require oracles that verify the linked requirement |
| Unreachable cells in the denominator | Coverage target never reachable | Encode constraints, document excluded regions |
| Overfitting to the fixed suite | Passes the suite, fails new situations | Held-out scenarios, rotating seeds |
| Only nominal scenarios | No failures found, fragile in the field | Add boundary, fault, and adversarial scenarios |
| Unrealistic generated scenarios | Failures that cannot occur in reality | Feasibility constraints, expert review, classify failures |
| Treating simulation results as real-world rates | Overconfident safety claims | Validate the environment, state the validated envelope |
| Discretization hides defects | Defect lies between bin centers | Refine bins near boundaries, add continuous sampling |
| Scenario explosion | Suite too slow to run | Pairwise generation, criticality-based selection, deduplication |
| Orphan scenarios | Scenarios linked to no requirement or hazard | Enforce traceability checks in CI |
| Stale library | Scenarios no longer match system interfaces or ODD | Review cadence, re-validation on interface changes |
| Single pass/fail metric | Near-misses ignored until they fail | Record continuous criticality values |

### Troubleshooting

| Symptom | Likely cause | Check |
| --- | --- | --- |
| Coverage plateaus below target | Remaining cells infeasible or poorly reachable by sampler | Inspect constraints, use directed generation for remaining cells |
| Coverage drops after a refactor | Scenario IDs or parameter names changed | Check traceability mapping and parameter schema versions |
| Same concrete scenario yields different results | Unseeded randomness, wall-clock use, nondeterministic backend | Audit seeds, enable lockstep, compare with tolerances |
| Many failures cluster in one region | Genuine defect or simulator artifact | Triage as SUT defect, environment artifact, or unrealistic scenario |
| Generated scenarios rejected as invalid | Constraints missing from sampler | Add constraint checks before execution |
| Suite runtime grows unmanageably | Redundant scenarios, long durations | Deduplicate, shorten with warm-up trimming, shard in parallel |
| Requirement shows covered but bug escaped | Oracle does not assert the requirement | Audit assertions linked to each requirement |

**Conclusion**

Scenario based testing makes verification of robotic and automation systems situation-driven, traceable, and automatable, while scenario coverage provides a structured way to argue about how much of the intended operating domain has been exercised. The approach depends on a clearly defined ODD, layered scenario abstraction (functional, logical, concrete), diverse sources and generation strategies, machine-checkable oracles with continuous criticality metrics, multiple complementary coverage measures, and disciplined library management. Coverage and statistical results are evidence about the tested scenario distribution and execution environment, so their credibility rests on realistic scenario selection and validation against real-world behavior.

**Related Topics**

- Operational design domain specification and monitoring at runtime
- Hazard analysis methods (HARA, FMEA, STPA) and scenario derivation
- Temporal logic specifications and falsification of cyber-physical systems
- Combinatorial testing theory and covering arrays
- Importance sampling and rare-event simulation
- Naturalistic data mining and scenario clustering
- Scenario description standards and interoperability
- Safety cases and evidence argumentation from scenario results
- Simulator validation and sim-to-real correlation
- Test selection, prioritization, and deduplication for large scenario libraries
- Flaky test analysis and quarantine in robotics CI