## Planning Benchmarks and Regression Suites


A planning benchmark measures how well a planner performs on a defined set of problems under controlled conditions. A regression suite checks that a change to the planner, its dependencies, or its configuration has not made behavior worse. Both rest on the same machinery: versioned scenarios, an isolated runner, independent validation, metrics, statistics, and a decision rule. Planners are stochastic, timing-sensitive, and dependent on world models, so naive pass/fail tests are either flaky or blind. The engineering work is to make measurements reproducible, tests statistically sound, and failures actionable.

**Key Points**

- A benchmark answers "how good is it, and how does it compare?" A regression suite answers "did this change break or degrade anything?" They share infrastructure but differ in scope, cost, and decision rules.
- Scenarios are immutable, versioned artifacts. Changing a world, start, goal, or robot model creates a new scenario ID, so historical results stay comparable.
- Never trust a planner's own success flag. An independent validator must check start/goal match, joint limits, state validity, and motion validity, ideally with a different collision checker or finer resolution than the planner uses.
- Timeouts make time-to-solution data right-censored. Report success-within-time curves, PAR-k scores, and quantiles, not means over solved runs only.
- Stochastic planners need many seeded runs per scenario. Compare baseline and candidate with confidence intervals and hypothesis tests, and correct for multiple comparisons.
- Calibrate the gate with A/A runs (baseline against itself) to measure the false-positive rate on your hardware before trusting any threshold.
- Use fixed seeds for the pull-request gate so failures reproduce, and fresh seeds in nightly runs so the suite does not overfit to a lucky seed set.
- Tier the suite (unit/property, smoke, nightly, weekly) so feedback speed matches cost.
- Metamorphic and invariant tests (rotation invariance, obstacle monotonicity, anytime-cost monotonicity) catch correctness bugs without needing ground-truth answers.
- Promote every field failure into a permanent scenario.

---

### Purpose and Scope

| Aspect | Benchmark | Regression suite |
| --- | --- | --- |
| Question | Which planner or configuration is better, and by how much? | Did this change make anything worse? |
| Comparison target | Other planners, parameter sets, published results | The same planner at an earlier commit |
| Scenario set | Broad, representative, includes hard cases | Curated: smoke subset plus past failures |
| Output | Distributions, performance profiles, rankings | Verdict (pass, warn, fail) with evidence |
| Cost | Hours to days | Minutes (pull request) to hours (nightly) |
| Failure handling | Report and analyze | Block merge, open an issue, bisect |

Planning problems span several families, and each needs its own metrics and harness:

| Family | Typical problem | Primary concerns |
| --- | --- | --- |
| Manipulation motion planning | Collision-free joint trajectories for arms | Success rate, planning time, path quality, tail latency |
| Mobile robot navigation | Global path plus local control through maps | Success, path efficiency, collisions, time to goal |
| Kinodynamic / nonholonomic planning | Dynamically feasible paths for cars, aerial vehicles | Feasibility, optimality gap, replanning latency |
| Multi-agent path finding | Conflict-free paths for many agents | Success versus agent count, makespan, sum of costs |
| Task and symbolic planning | Action sequences in PDDL-like domains | Coverage (problems solved), plan quality, time |
| Whole-pipeline (perception to execution) | Pick and place, door opening | End-to-end success, cycle time, recovery behavior |

---

### Benchmark Design Principles

1. **Representativeness.** Scenarios should reflect deployment: robot models, clutter statistics, map types, sensor noise. Public datasets are a starting point. Production logs are the real source of hard cases.
2. **Difficulty spread.** Include easy scenarios (sanity), medium scenarios (sensitive to regressions), and hard scenarios (frontier). If baseline success is saturated at 0% or 100% and variance is near zero, the scenario cannot reveal a success regression.
3. **Controlled variables.** Fix robot description, collision geometry, resolution, timeouts, seeds, compiler flags, and hardware. Record everything that cannot be fixed.
4. **Fair comparison.** Compare planners at equal time budgets with comparably tuned parameters. Report the tuning effort, because default parameters can handicap a planner unfairly.
5. **Independent validation.** The component being measured must not be the only judge of its own output.
6. **Reproducibility.** Every reported number traces to a commit, container image, configuration hash, scenario version, seed, and hardware fingerprint.
7. **Held-out data.** Keep some scenarios out of the tuning loop. A planner tuned on the benchmark overfits it ("benchmark rot").
8. **Statistical validity.** Use enough runs, proper intervals, and correction for multiple comparisons.

---

### Reference Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 920 360" width="920" height="360" role="img" aria-label="Planning Benchmark and Regression Pipeline (svg_diagram)">
<title>Planning Benchmark and Regression Pipeline (svg_diagram)</title>
<rect x="0" y="0" width="920" height="360" fill="#ffffff" />
<text x="460" y="30" text-anchor="middle" font-family="Arial, sans-serif" font-size="17" font-weight="bold" fill="#212121">Planning Benchmark and Regression Pipeline (svg_diagram)</text>
<rect x="30" y="60" width="250" height="90" rx="8" fill="#e3f2fd" stroke="#1565c0" stroke-width="1.5" />
<text x="155" y="88" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#0d47a1">1. Scenario Registry</text>
<text x="155" y="110" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#263238">versioned worlds, starts, goals</text>
<text x="155" y="128" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#263238">tags, budgets, seed lists</text>
<rect x="335" y="60" width="250" height="90" rx="8" fill="#e8f5e9" stroke="#2e7d32" stroke-width="1.5" />
<text x="460" y="88" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#1b5e20">2. Benchmark Runner</text>
<text x="460" y="110" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#263238">process isolation, hard timeouts</text>
<text x="460" y="128" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#263238">pinned hardware, interleaved runs</text>
<rect x="640" y="60" width="250" height="90" rx="8" fill="#fff3e0" stroke="#ef6c00" stroke-width="1.5" />
<text x="765" y="88" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#e65100">3. Planner Adapters</text>
<text x="765" y="110" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#263238">common plan(seed, timeout) API</text>
<text x="765" y="128" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#263238">OMPL, MoveIt, Nav2, custom</text>
<rect x="640" y="230" width="250" height="90" rx="8" fill="#f3e5f5" stroke="#6a1b9a" stroke-width="1.5" />
<text x="765" y="258" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#4a148c">4. Validator and Metrics</text>
<text x="765" y="280" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#263238">independent path validity check</text>
<text x="765" y="298" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#263238">success, time, cost, clearance</text>
<rect x="335" y="230" width="250" height="90" rx="8" fill="#e0f7fa" stroke="#00838f" stroke-width="1.5" />
<text x="460" y="258" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#006064">5. Analyzer</text>
<text x="460" y="280" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#263238">stratified stats, bootstrap CIs</text>
<text x="460" y="298" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#263238">baseline store, trend history</text>
<rect x="30" y="230" width="250" height="90" rx="8" fill="#fce4ec" stroke="#ad1457" stroke-width="1.5" />
<text x="155" y="258" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#880e4f">6. Regression Gate</text>
<text x="155" y="280" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#263238">PASS / WARN / FAIL verdicts</text>
<text x="155" y="298" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#263238">CI status, report, bisect hint</text>
<line x1="280" y1="105" x2="335" y2="105" stroke="#37474f" stroke-width="2" marker-end="url(#pbArr)" />
<line x1="585" y1="105" x2="640" y2="105" stroke="#37474f" stroke-width="2" marker-end="url(#pbArr)" />
<line x1="765" y1="150" x2="765" y2="230" stroke="#37474f" stroke-width="2" marker-end="url(#pbArr)" />
<line x1="640" y1="275" x2="585" y2="275" stroke="#37474f" stroke-width="2" marker-end="url(#pbArr)" />
<line x1="335" y1="275" x2="280" y2="275" stroke="#37474f" stroke-width="2" marker-end="url(#pbArr)" />
<line x1="155" y1="230" x2="155" y2="150" stroke="#c62828" stroke-width="2" stroke-dasharray="7,5" marker-end="url(#pbArr)" />
<text x="170" y="195" font-family="Arial, sans-serif" font-size="12" fill="#c62828">failures promoted to scenarios</text>
</svg>

#### Suite Tiers

```mermaid
flowchart TD
    A["Commit or pull request"] --> B["T0: unit and property tests"]
    B -->|fail| X["Block merge"]
    B -->|pass| C["T1: smoke benchmark with fixed seeds"]
    C -->|invalid paths or gross regression| X
    C -->|pass| D["Merge to main"]
    D --> E["T2: nightly full suite with fresh seeds"]
    E --> F{"Statistical comparison against baseline"}
    F -->|regression| G["Open issue and bisect"]
    F -->|ok| H["Update trend dashboard"]
    E --> I["T3: weekly scalability, simulation, hardware-in-the-loop"]
```

| Tier | Trigger | Content | Wall time (illustrative) | Gate |
| --- | --- | --- | --- | --- |
| T0 | Every commit | Unit tests, metamorphic and invariant tests, validator self-tests | Seconds to a few minutes | Hard pass/fail |
| T1 | Every pull request | 20 to 50 curated scenarios, few fixed seeds, validity checks, coarse thresholds | About 5 to 15 minutes | Fail on invalid paths, large success drops, large slowdowns |
| T2 | Nightly | Full suite, many fresh seeds, statistical comparison | Hours | Issue creation, bisect |
| T3 | Weekly or release | Scalability sweeps, simulation integration, hardware-in-the-loop | Hours to days | Release readiness review |

---

### Scenario Specification and Datasets

#### Scenario Schema

Scenarios are data files, not code. A schema with hashes makes silent changes detectable.

```yaml
schema_version: 1
suite: arm_tabletop_v1
scenarios:
  - id: tabletop_clutter_017          # immutable; changes create a new id
    tags: [clutter, narrow_passage, medium]
    robot:
      description_sha256: "<hash of URDF/SRDF bundle>"
      group: arm
      dof: 7
    world:
      file: worlds/tabletop_clutter_017.json
      sha256: "<hash>"
    start: {joints: [0.0, -0.7, 0.0, -2.1, 0.0, 1.4, 0.8]}
    goal:  {type: joint, joints: [0.9, -0.2, 0.3, -1.6, 0.1, 1.2, 0.5], tolerance: 0.01}
    budget: {timeout_s: 5.0}
    seeds: {fixed: [1, 2, 3, 4, 5], nightly_runs: 50}
    reference: {best_known_cost: 2.31, source: "offline 10-minute optimization"}
```

Rules for scenario management:

- **Immutability:** edit by creating a new ID and retiring the old one.
- **Tags:** difficulty, feature (narrow passage, clutter, dynamic obstacle), and origin (synthetic, field failure). Tags drive slicing in reports.
- **Reference values:** best-known cost and, for grids, the optimal length. Document how they were produced.
- **Origin tracking:** keep a link from a field-failure scenario to its incident record.

#### Public Resources

Availability, licenses, and maintenance change. Verify before adoption [Unverified for specific releases].

| Domain | Resource | What it provides |
| --- | --- | --- |
| Sampling-based planning | OMPL `Benchmark` class and Planner Arena | Harness that runs planners across repeated trials, a log-to-SQLite conversion script, web visualization |
| Manipulation | MotionBenchMaker | Parameterized generation of scene and query datasets for several robots, usable with MoveIt-style tooling |
| Manipulation | MoveIt benchmarking tools | Batch execution of planning queries from scene databases with configurable planners; MoveIt 2 support has varied by release |
| Wheeled robot planning | Bench-MR | Benchmark of motion planners for wheeled mobile robots |
| Grid pathfinding | MovingAI pathfinding benchmarks | Map files and scenario files with start, goal, and optimal path length |
| Multi-agent path finding | MovingAI MAPF benchmark | Maps and agent scenario sets with varying agent counts |
| Task planning | International Planning Competition domains | PDDL domains and problem sets; validators such as VAL check plan correctness |
| Navigation | In-house worlds from deployment logs, plus public map sets | Highest relevance to your environment |

---

### Metrics

#### Per-Run Metrics

| Metric | Definition | Notes |
| --- | --- | --- |
| Success | Valid path found within the timeout | Valid means passed the independent validator |
| Time to first solution | Time until the first valid path | Right-censored at the timeout |
| Planning time | Total planning duration | Report quantiles |
| Path length | Sum of segment lengths in the configuration or workspace metric | Compare to a reference |
| Cost | Planner objective (length, energy, time, risk) | Must be the same objective across compared planners |
| Smoothness | Turning angle sum for paths, or $\int \lVert \dddot q\rVert^2 dt$ for timed trajectories | Timed trajectories only for the jerk form |
| Clearance | $d_{min}=\min_t d(q(t),\mathcal{O})$ | Distance to obstacles along the path |
| Memory | Peak resident set size | Per-run process isolation makes this measurable |
| Anytime curve | List of (time, cost) as the planner improves | Needed for anytime planners |

#### Aggregate and Comparative Metrics

**Penalized average runtime** with penalty factor $k$ (commonly 10) and timeout $T$ over $n$ runs:

$$\mathrm{PAR}k=\frac{1}{n}\sum_{i=1}^{n}\begin{cases}t_i & \text{if solved}\\ k\,T & \text{otherwise}\end{cases}$$

PAR-k folds success and speed into one score, but hides which factor changed. Report it alongside success rate.

**Optimality gap** relative to a reference cost $C_{ref}$:

$$\mathrm{gap}=\frac{C-C_{ref}}{C_{ref}}$$

**Success weighted by path length (SPL)**, common in navigation, with shortest-path length $\ell_i^*$ and achieved length $\ell_i$:

$$\mathrm{SPL}=\frac{1}{N}\sum_{i=1}^{N} S_i\,\frac{\ell_i^{*}}{\max(\ell_i,\ell_i^{*})}$$

**Anytime quality area:** with normalized cost $\tilde C(t)=\min\!\big(C(t)/C_{ref},\,c_{max}\big)$ (capped, and equal to $c_{max}$ before the first solution):

$$\mathrm{AUC}=\frac{1}{T}\int_0^T \tilde C(t)\,dt$$

Lower is better. It rewards both finding a solution early and improving it.

**Performance profile (Dolan-Moré style).** For problem $p$ and solver $s$ with time $t_{p,s}$ (infinite if unsolved), define $r_{p,s}=t_{p,s}/\min_{s'}t_{p,s'}$. Then

$$\rho_s(\tau)=\frac{1}{|P|}\,\big|\{p\in P : r_{p,s}\le\tau\}\big|$$

$\rho_s(1)$ is the fraction of problems on which solver $s$ is fastest, and $\rho_s(\infty)$ is its overall success fraction.

#### Navigation Metrics

| Metric | Meaning |
| --- | --- |
| Success rate | Goal reached within tolerance and time |
| Time to goal | Elapsed simulated or wall time |
| Path efficiency | Executed path length over shortest-path length (or SPL) |
| Collision count | Contacts, bumper events, or footprint-in-lethal-cost events |
| Minimum clearance | Closest approach to obstacles |
| Oscillation / path irregularity | Heading reversals, stop-start counts |
| Recovery activations | Number and type of recovery behaviors triggered |
| Replan frequency | Replans per distance or per minute |

---

### Statistical Methodology

#### Why Statistics

A single run of a randomized planner says almost nothing. Timing also varies with scheduling, caches, and thermal state. Without intervals and tests, teams either chase noise (false alarms) or miss real regressions.

#### Success Rate Intervals

For $k$ successes in $n$ runs, the Wilson score interval at $z=1.96$ is

$$\frac{\hat p+\frac{z^2}{2n}\ \pm\ z\sqrt{\frac{\hat p(1-\hat p)}{n}+\frac{z^2}{4n^2}}}{1+\frac{z^2}{n}}$$

#### Sample Size for Detecting a Success Drop

For a one-sided test with significance $\alpha$ and power $1-\beta$, detecting a drop from $p_1$ to $p_2$ needs about this many runs per group:

$$n \approx \frac{\Big(z_{1-\alpha}\sqrt{2\bar p(1-\bar p)}+z_{1-\beta}\sqrt{p_1(1-p_1)+p_2(1-p_2)}\Big)^2}{(p_1-p_2)^2},\qquad \bar p=\tfrac{p_1+p_2}{2}$$

For $p_1=0.95$, $p_2=0.85$, $\alpha=0.05$, power 0.8, this gives roughly 110 runs per group. Detecting small drops on a single scenario is expensive, so pool across scenarios in a stratified way and reserve per-scenario tests for large effects [Inference: runs from one scenario are not independent of scenario difficulty, so pooled intervals should be stratified].

#### Time and Cost Comparisons

- **Censoring.** A run that hits the timeout has an unknown true solve time. Medians over solved runs only are biased, and the bias changes when success changes. Use the success-within-time curve (the empirical CDF with failures counted as never) as the primary view.
- **Quantiles, not means.** Time distributions are heavy-tailed. Report p50, p90, p95, and p99.
- **Ratio of medians with a bootstrap interval** is a robust summary of "how much slower".
- **Effect size.** With large $n$, tiny differences become "significant". Report Cliff's delta, $\delta=\frac{\#(x>y)-\#(x<y)}{n_x n_y}$, or the ratio of medians, and gate on a tolerance, not on $p$ alone.
- **Multiple comparisons.** Testing hundreds of scenarios at $\alpha=0.05$ yields several false positives by chance. Use the Holm step-down procedure (or control the false discovery rate) for per-scenario success tests.

#### A/A Calibration

Run the baseline against itself (different seeds, same code) on your actual runner, repeat many times, and count how often the gate fires. That false-positive rate, and the observed spread of the ratio of medians, determine realistic thresholds. If the A/A false-positive rate is above a few percent, the thresholds are too tight or the environment is too noisy.

#### Paired and Interleaved Execution

Machine state drifts over minutes to hours (thermal throttling, background jobs). Interleave baseline and candidate runs scenario by scenario (A, B, A, B, ...) so drift affects both equally, rather than running all of A and then all of B.

---

### Implementation: Planner-Agnostic Runner

#### Adapter Interface and Result Type

```python
import json
import multiprocessing as mp
import resource
import time
import traceback
from dataclasses import dataclass, field
from typing import Protocol

import numpy as np


@dataclass
class PlanResult:
    success: bool
    path: "np.ndarray | None" = None            # (T, dof) waypoints in the scenario's metric
    first_solution_s: "float | None" = None
    cost_trace: list = field(default_factory=list)   # [(t_s, cost), ...] for anytime planners
    stats: dict = field(default_factory=dict)


class PlannerAdapter(Protocol):
    name: str
    def setup(self, scenario: dict, config: dict) -> None: ...      # model loading; not timed
    def plan(self, seed: int, timeout_s: float) -> PlanResult: ...  # timed
```

Every planner under test (OMPL, MoveIt, a custom lattice planner, a Nav2 plugin wrapper) implements this interface. The runner never imports planner internals.

#### Isolated Run with Hard Timeout

Each run executes in a fresh process (`spawn`), so a crash, hang, or memory leak affects one run only, and peak memory is measurable per run. The adapter factory must be picklable (a top-level class or function).

```python
def _child(conn, factory, scenario, config, seed, timeout_s):
    try:
        planner = factory()
        planner.setup(scenario, config)                 # untimed
        t0 = time.perf_counter()
        res = planner.plan(seed, timeout_s)
        plan_s = time.perf_counter() - t0
        conn.send({"kind": "result", "res": res, "plan_s": plan_s,
                   "rss_kb": resource.getrusage(resource.RUSAGE_SELF).ru_maxrss})  # KB on Linux
    except BaseException:
        conn.send({"kind": "error", "tb": traceback.format_exc()})
    finally:
        conn.close()


def run_once(factory, scenario, config, seed, timeout_s, grace_s=1.0, setup_budget_s=30.0):
    ctx = mp.get_context("spawn")
    rx, tx = ctx.Pipe(duplex=False)
    proc = ctx.Process(target=_child, args=(tx, factory, scenario, config, seed, timeout_s))
    proc.start()
    tx.close()                                          # parent keeps only the read end
    status, msg = "timeout", None
    try:
        if rx.poll(setup_budget_s + timeout_s + grace_s):
            msg, status = rx.recv(), "ok"
    except EOFError:
        status = "crash"                                # child died without reporting
    if proc.is_alive():
        proc.terminate(); proc.join(2.0)
        if proc.is_alive():
            proc.kill(); proc.join()
    else:
        proc.join()

    rec = {"scenario_id": scenario["id"], "seed": seed, "status": status,
           "plan_time_s": None, "path": None}
    if status == "ok" and msg["kind"] == "error":
        rec.update(status="error", error=msg["tb"][-2000:])
    elif status == "ok":
        res, rec["plan_time_s"], rec["max_rss_kb"] = msg["res"], msg["plan_s"], msg["rss_kb"]
        if rec["plan_time_s"] > timeout_s * 1.05:       # a late answer fails a firm deadline
            rec["status"] = "timeout"
        elif res.success:
            rec.update(status="success", path=res.path, first_solution_s=res.first_solution_s,
                       cost_trace=res.cost_trace)
        else:
            rec["status"] = "no_solution"
    return rec
```

Design decisions embedded here:

- Late results are failures: a plan delivered after the deadline is useless to a real-time consumer. Adjust if your use case is soft real-time.
- Setup time has its own budget, so model loading does not consume the planning timeout.
- Crashes and exceptions are recorded as distinct statuses, since "crashed" and "found no path" are different bugs.
- Process-per-run adds startup overhead, so exclude it from timing (as above) and use a worker pool for throughput if needed.

#### Suite Loop with Validation and Provenance

```python
def run_suite(factory, scenarios, config, out_path, validator, provenance, nightly=False):
    with open(out_path, "a") as f:
        for sc in scenarios:
            seeds = (range(sc["seeds"]["nightly_runs"]) if nightly else sc["seeds"]["fixed"])
            for seed in seeds:
                rec = run_once(factory, sc, config, seed, sc["budget"]["timeout_s"])
                if rec["status"] == "success":
                    errs = validator(sc, rec["path"])
                    if errs:
                        rec.update(status="invalid", validation_errors=errs[:5])
                    else:
                        rec["path_len"] = path_length(rec["path"])
                        rec["cost"] = rec["path_len"]            # replace with the planner's objective
                        rec["min_clearance"] = min_clearance(sc, rec["path"])
                rec.pop("path", None)                            # archive failing paths separately for repro
                rec.update(provenance)                           # git sha, config hash, container digest, hardware
                f.write(json.dumps(rec, default=float) + "\n")
```

#### Result Record

```json
{"scenario_id": "tabletop_clutter_017", "planner": "rrt_connect", "seed": 3,
 "status": "success", "plan_time_s": 0.083, "first_solution_s": 0.083,
 "path_len": 2.74, "cost": 2.74, "min_clearance": 0.012, "max_rss_kb": 184320,
 "git_sha": "<sha>", "config_hash": "<hash>", "container_digest": "<digest>",
 "hw": {"cpu": "<model>", "governor": "performance", "pinned_cores": [4, 5]},
 "timestamp": "2026-10-05T02:14:09Z"}
```

Statuses: `success`, `no_solution`, `timeout`, `invalid`, `crash`, `error`. Keep raw per-run records (JSONL or Parquet) and derive aggregates, so analyses can be redone later with different statistics.

---

### Implementation: Independent Validator and Metrics

The validator is the oracle for correctness. Its value comes from independence: a planner with a collision-checking bug will happily report collision-free paths that its own checker approves.

```python
import numpy as np


def path_length(path: np.ndarray) -> float:
    return float(np.sum(np.linalg.norm(np.diff(path, axis=0), axis=1)))


def mean_turning_angle(path: np.ndarray) -> float:
    d = np.diff(path, axis=0)
    d = d[np.linalg.norm(d, axis=1) > 1e-12]
    if len(d) < 2:
        return 0.0
    u = d / np.linalg.norm(d, axis=1, keepdims=True)
    cosang = np.clip(np.sum(u[:-1] * u[1:], axis=1), -1.0, 1.0)
    return float(np.mean(np.arccos(cosang)))


def validate_path(path, start, goal, *, is_state_valid, joint_lo, joint_hi,
                  goal_tol=1e-2, step=0.01):
    """Returns a list of error strings (empty means valid). The checker callables should come
    from an implementation independent of the planner under test, at finer resolution."""
    errs = []
    if path is None or len(path) < 1:
        return ["empty path"]
    if not np.all(np.isfinite(path)):
        return ["non-finite waypoint"]
    if np.linalg.norm(path[0] - start) > 1e-6:
        errs.append("start mismatch")
    if np.linalg.norm(path[-1] - goal) > goal_tol:
        errs.append("goal mismatch")
    if np.any(path < joint_lo - 1e-9) or np.any(path > joint_hi + 1e-9):
        errs.append("joint limit violation")
    for i, q in enumerate(path):
        if not is_state_valid(q):
            errs.append(f"waypoint {i} in collision")
            break
    for i in range(len(path) - 1):                      # dense interpolation along each segment
        seg = np.linalg.norm(path[i + 1] - path[i])
        n = max(2, int(np.ceil(seg / step)) + 1)
        for a in np.linspace(0.0, 1.0, n):
            if not is_state_valid((1 - a) * path[i] + a * path[i + 1]):
                errs.append(f"segment {i} in collision at fraction {a:.2f}")
                break
        else:
            continue
        break
    return errs
```

Validator guidance:

- Interpolation checks can miss thin obstacles between samples. Use a finer step than the planner's resolution, or continuous collision checking where available.
- Check dynamic constraints too when relevant: velocity, acceleration, and jerk limits on timed trajectories, and curvature bounds for nonholonomic paths.
- Test the validator itself: feed it deliberately invalid paths (start offset, a waypoint inside an obstacle, a segment crossing a thin wall) and assert that each is rejected.
- Validate against the scenario's recorded world version, not the live planning scene.

---

### Implementation: Comparison and Regression Gate

#### Statistical Helpers

```python
import numpy as np
import pandas as pd
from scipy import stats


def wilson(k, n, z=1.96):
    if n == 0:
        return (0.0, 1.0)
    p, d = k / n, 1 + z * z / n
    c = (p + z * z / (2 * n)) / d
    h = z * np.sqrt(p * (1 - p) / n + z * z / (4 * n * n)) / d
    return (c - h, c + h)


def boot_ratio_ci(base, cand, n_boot=4000, alpha=0.05, seed=0):
    """Ratio of medians (candidate / baseline) with a one-sided (1 - alpha) lower and upper bound."""
    rng = np.random.default_rng(seed)
    base, cand = np.asarray(base, float), np.asarray(cand, float)
    rb = np.median(rng.choice(base, (n_boot, base.size)), axis=1)
    rc = np.median(rng.choice(cand, (n_boot, cand.size)), axis=1)
    r = rc / rb
    return float(np.median(cand) / np.median(base)), float(np.quantile(r, alpha)), float(np.quantile(r, 1 - alpha))


def cliffs_delta(a, b):
    a, b = np.asarray(a), np.asarray(b)
    gt, lt = (a[:, None] > b[None, :]).sum(), (a[:, None] < b[None, :]).sum()
    return float((gt - lt) / (a.size * b.size))


def holm(pvals, alpha=0.05):
    """Holm step-down: returns a boolean array of rejected hypotheses."""
    p = np.asarray(pvals, float)
    order, m = np.argsort(p), len(p)
    reject = np.zeros(m, bool)
    for rank, i in enumerate(order):
        if p[i] <= alpha / (m - rank):
            reject[i] = True
        else:
            break
    return reject


def success_curve(times, solved, grid):
    """Empirical success-within-time curve; unsolved runs never count (handles censoring)."""
    times, solved = np.asarray(times, float), np.asarray(solved, bool)
    return np.array([np.mean(solved & (times <= t)) for t in grid])
```

#### Per-Scenario Comparison

```python
def compare(base: pd.DataFrame, cand: pd.DataFrame, *, alpha=0.05, succ_tol=0.05,
            time_tol=0.25, min_solved=10) -> pd.DataFrame:
    """Frames need: scenario_id, status, plan_time_s. Returns one row per shared scenario."""
    rows = []
    for sid in sorted(set(base.scenario_id) & set(cand.scenario_id)):
        b, c = base[base.scenario_id == sid], cand[cand.scenario_id == sid]
        kb, nb = int((b.status == "success").sum()), len(b)
        kc, nc = int((c.status == "success").sum()), len(c)
        # one-sided: is the candidate's odds of success lower than the baseline's?
        _, p = stats.fisher_exact([[kc, nc - kc], [kb, nb - kb]], alternative="less")
        row = {"scenario": sid, "succ_base": kb / nb, "succ_cand": kc / nc, "p_succ": p,
               "n_invalid": int((c.status == "invalid").sum())}
        tb = b.loc[b.status == "success", "plan_time_s"].to_numpy()
        tc = c.loc[c.status == "success", "plan_time_s"].to_numpy()
        if len(tb) >= min_solved and len(tc) >= min_solved:
            row["time_ratio"], row["time_lo"], row["time_hi"] = boot_ratio_ci(tb, tc, alpha=alpha)
        rows.append(row)

    reject = holm([r["p_succ"] for r in rows], alpha) if rows else []
    for r, rj in zip(rows, reject):
        drop = r["succ_base"] - r["succ_cand"]
        if r["n_invalid"] > 0:
            r["verdict"] = "FAIL_INVALID"                        # correctness: zero tolerance
        elif rj and drop > succ_tol:
            r["verdict"] = "FAIL_SUCCESS"                        # significant and material
        elif r.get("time_lo", 0.0) > 1 + time_tol:
            r["verdict"] = "FAIL_TIME"                           # confident slowdown beyond tolerance
        elif drop > succ_tol or r.get("time_ratio", 0.0) > 1 + time_tol:
            r["verdict"] = "WARN"                                # suspicious; schedule a rerun
        else:
            r["verdict"] = "PASS"
    return pd.DataFrame(rows)
```

The decision logic:

```mermaid
flowchart TD
    A["Per-scenario results: baseline vs candidate"] --> B{"Any invalid paths?"}
    B -->|Yes| F1["FAIL: correctness"]
    B -->|No| C{"Enough runs for the effect size?"}
    C -->|No| W1["INCONCLUSIVE: add runs"]
    C -->|Yes| D{"Success drop significant after Holm and above tolerance?"}
    D -->|Yes| F2["FAIL: success regression"]
    D -->|No| E{"Time ratio lower bound above tolerance?"}
    E -->|Yes| F3["FAIL: performance regression"]
    E -->|No| G{"Point estimate worse than tolerance?"}
    G -->|Yes| W2["WARN: rerun with more seeds"]
    G -->|No| P["PASS"]
```

Notes on this gate:

- **Three levels (pass, warn, fail)** avoid binary flakiness. A warning triggers an automatic rerun with more seeds. Only persistent warnings escalate.
- **Tolerances are product decisions:** how much slowdown or success loss is acceptable for a given change? Set them from A/A calibration plus requirements, not from intuition.
- **Aggregate checks complement per-scenario checks.** Also compare suite-wide success rate, PAR-k, and median cost ratio. A small, consistent degradation across all scenarios is invisible per scenario but obvious in aggregate.
- **The time comparison is not multiplicity-corrected here.** With many scenarios, require the same scenario to fail on two consecutive runs, or use aggregate time ratios as the primary time gate.

---

### Regression Suite Design

#### Invariants (Every Run)

- Every reported path passes the independent validator.
- Reported cost equals recomputed cost within tolerance.
- Anytime cost traces are non-increasing in time.
- The planner respects its timeout (within a stated tolerance) and returns a status, never hangs.
- No NaNs or infinities in outputs.
- Memory stays under the limit.

#### Metamorphic Tests

Metamorphic tests check relationships between outputs under transformed inputs, so no ground-truth answer is needed. For an optimal grid planner:

- **Rotation and reflection invariance:** rotating or flipping the map, start, and goal leaves optimal cost unchanged.
- **Obstacle monotonicity:** adding an obstacle cannot decrease optimal cost, and removing one cannot increase it.
- **Translation invariance** for continuous planners in a world with no absolute anchoring, in distribution for randomized planners.
- **Budget monotonicity:** with the same seed, success within a longer timeout is at least success within a shorter one.
- **Weighted-search bound:** weighted A* with inflation $\epsilon\ge 1$ and an admissible, consistent heuristic returns cost $\le \epsilon\,C^*$.

```python
import heapq
import math

import numpy as np
import pytest


def grid_cost(grid, s, g):
    """Reference 4-connected A*; replace with the optimal planner under test."""
    h, w = grid.shape
    if grid[s] or grid[g]:
        return math.inf
    dist = {s: 0}
    pq = [(abs(s[0] - g[0]) + abs(s[1] - g[1]), 0, s)]
    while pq:
        _, d, u = heapq.heappop(pq)
        if u == g:
            return d
        if d > dist.get(u, math.inf):
            continue
        for dr, dc in ((1, 0), (-1, 0), (0, 1), (0, -1)):
            v = (u[0] + dr, u[1] + dc)
            if 0 <= v[0] < h and 0 <= v[1] < w and not grid[v] and d + 1 < dist.get(v, math.inf):
                dist[v] = d + 1
                heapq.heappush(pq, (d + 1 + abs(v[0] - g[0]) + abs(v[1] - g[1]), d + 1, v))
    return math.inf


def random_grid(seed, h=24, w=31, density=0.25):
    g = np.random.default_rng(seed).random((h, w)) < density
    g[0, 0] = g[-1, -1] = False
    return g


def rot_point(p, w):            # np.rot90: cell (r, c) of an HxW grid maps to (W-1-c, r)
    return (w - 1 - p[1], p[0])


def flip_point(p, w):           # np.fliplr: (r, c) -> (r, W-1-c)
    return (p[0], w - 1 - p[1])


@pytest.mark.parametrize("seed", range(25))
def test_rotation_invariance(seed):
    g = random_grid(seed)
    h, w = g.shape
    s, t = (0, 0), (h - 1, w - 1)
    assert grid_cost(np.rot90(g), rot_point(s, w), rot_point(t, w)) == grid_cost(g, s, t)


@pytest.mark.parametrize("seed", range(25))
def test_reflection_invariance(seed):
    g = random_grid(seed)
    h, w = g.shape
    s, t = (0, 0), (h - 1, w - 1)
    assert grid_cost(np.fliplr(g), flip_point(s, w), flip_point(t, w)) == grid_cost(g, s, t)


@pytest.mark.parametrize("seed", range(25))
def test_adding_obstacle_never_decreases_cost(seed):
    g = random_grid(seed)
    h, w = g.shape
    s, t = (0, 0), (h - 1, w - 1)
    free = [tuple(x) for x in np.argwhere(~g) if tuple(x) not in (s, t)]
    cell = free[np.random.default_rng(seed + 1000).integers(len(free))]
    g2 = g.copy()
    g2[cell] = True
    assert grid_cost(g2, s, t) >= grid_cost(g, s, t)
```

#### Differential Testing

- **Across versions:** run candidate and baseline on identical scenarios and flag disagreements (one finds a path, the other proves none exists).
- **Across planners:** an optimal planner and a heuristic planner must satisfy cost ordering ($C_{heuristic}\ge C_{optimal}$ on the same problem).
- **Across implementations:** a C++ planner and its reference Python implementation should agree within tolerance on deterministic problems.
- **Against a validator oracle on infeasible problems:** when a scenario is known to be unsolvable (a sealed goal), a returned path is always a bug.

#### Curated Scenario Sources

- **Field failures:** every incident where the planner failed, oscillated, or collided becomes a scenario with a link to the incident.
- **Boundary cases:** start in near-collision, goal on a joint limit, narrow passages near the robot's clearance, goal behind a thin wall, zero-length paths, identical start and goal.
- **Degenerate inputs:** empty maps, fully blocked maps, maps with unknown cells, malformed requests.
- **Previously fixed bugs:** each fix ships with a scenario that failed before the fix.

---

### Domain-Specific Harnesses

#### OMPL Benchmark Class

OMPL provides a benchmarking harness that runs planners repeatedly on one problem and logs per-run properties. The API below follows the commonly documented structure. Check the headers of your installed version [version-dependent].

```cpp
#include <ompl/geometric/SimpleSetup.h>
#include <ompl/geometric/planners/rrt/RRTConnect.h>
#include <ompl/geometric/planners/rrt/RRTstar.h>
#include <ompl/geometric/planners/prm/PRM.h>
#include <ompl/tools/benchmark/Benchmark.h>

namespace og = ompl::geometric;
namespace ot = ompl::tools;

void runBenchmark(og::SimpleSetup &ss, const std::string &name)
{
  ot::Benchmark b(ss, name);
  const auto si = ss.getSpaceInformation();

  b.addPlanner(std::make_shared<og::RRTConnect>(si));
  auto rrtstar = std::make_shared<og::RRTstar>(si);
  rrtstar->setRange(0.3);
  b.addPlanner(rrtstar);
  b.addPlanner(std::make_shared<og::PRM>(si));

  // time limit (s), memory limit (MB), runs per planner
  ot::Benchmark::Request req(5.0, 2048.0, 50);
  req.simplify = false;            // measure raw planner output; run simplification as a separate study
  b.benchmark(req);
  b.saveResultsToFile();           // writes a .log file for the statistics script
}
```

Convert logs to a database and plot with the bundled script (`ompl_benchmark_statistics.py`), and optionally upload the database to Planner Arena for interactive comparison. Complement it with the independent validator, because OMPL's own metrics trust OMPL's own state validity checker.

#### MoveIt-Style Manipulation Benchmarks

A manipulation benchmark pairs a planning scene, a start state, and a goal constraint with a set of planner configurations, then runs each query repeatedly. Practical points:

- Store scenes and queries as files in the scenario registry (not only in a database), so versions are reviewable and hashable.
- Pin the robot description, collision padding, and planner configuration file. These silently change results.
- Time planning requests through the same interface production uses, including request serialization, so latency reflects what applications see.
- Run simplification and time parameterization as separate measured stages, since they dominate latency in some configurations.
- Datasets generated by tools such as MotionBenchMaker give repeatable parameterized scenes across several robots. Verify the generator version and seeds for reproducibility [Unverified for specific releases].

#### Navigation Stack Benchmarks (Nav2 Example)

A navigation benchmark drives a simulated robot through scenarios and measures outcomes, using the same launch configuration as deployment. The sketch uses `nav2_simple_commander`. Check method names in your release [version-dependent].

```python
import math
import time

import rclpy
from geometry_msgs.msg import PoseStamped
from nav2_simple_commander.robot_navigator import BasicNavigator, TaskResult


def make_pose(nav, x, y, yaw):
    p = PoseStamped()
    p.header.frame_id = "map"
    p.header.stamp = nav.get_clock().now().to_msg()
    p.pose.position.x, p.pose.position.y = x, y
    p.pose.orientation.z, p.pose.orientation.w = math.sin(yaw / 2), math.cos(yaw / 2)
    return p


def run_nav_scenario(nav, init, goal, timeout_s):
    nav.setInitialPose(init)
    t0 = nav.get_clock().now()                      # sim time when use_sim_time is true
    nav.goToPose(goal)
    while not nav.isTaskComplete():
        if (nav.get_clock().now() - t0).nanoseconds * 1e-9 > timeout_s:
            nav.cancelTask()
            break
    result = nav.getResult()
    elapsed = (nav.get_clock().now() - t0).nanoseconds * 1e-9
    return {"status": {TaskResult.SUCCEEDED: "success", TaskResult.CANCELED: "timeout",
                       TaskResult.FAILED: "no_solution"}.get(result, "error"),
            "time_to_goal_s": elapsed}
    # Executed path length, minimum clearance, collision events, and recovery counts come from
    # subscribers (odometry, scan or costmap, contact sensor, behavior tree logs) running in the harness.


def main():
    rclpy.init()
    nav = BasicNavigator()
    nav.waitUntilNav2Active()                       # once, not per scenario
    # for each scenario: reset the simulation world and robot pose, then call run_nav_scenario
```

Navigation harness rules:

- **Reset between runs:** restore the robot pose, clear costmaps, clear recovery state, and reset the simulator. State leakage between runs makes results order-dependent.
- **Simulation determinism is limited.** Physics, sensor noise, and scheduling differ across runs, so repeat each scenario and treat results statistically. Log the real-time factor, because a slow simulator changes timing-dependent behavior.
- **Separate planner quality from controller and localization quality.** Evaluate the global planner with a perfect-tracking stub, and evaluate the full stack separately, so a failure points at the right layer.
- **Record rosbags** of failing runs for replay.
- **Dynamic obstacles** should follow scripted, seeded trajectories, not random ones.

#### Grid, MAPF, and Task-Planning Benchmarks

- **Grid pathfinding:** scenario files list start, goal, and optimal length. Assert exact cost equality for optimal planners and bounded suboptimality for weighted ones. Report expanded nodes as a hardware-independent effort metric that is far less noisy than wall time.
- **Multi-agent path finding:** sweep agent count. Report success rate, sum of costs, and makespan as functions of agent count, and the largest agent count solved within the timeout. Validate conflict-freedom (vertex and edge conflicts) independently.
- **Task planning:** report coverage (problems solved), plan length or cost versus best known, and time. Validate each plan with an independent plan validator against the domain model.

---

### Reproducibility and Environment Control

| Control | Practice |
| --- | --- |
| Software | Pinned container image, recorded digest; lockfiles; compiler and flags recorded; planner library versions recorded |
| Randomness | Explicit seed per run, passed through every RNG (planner, sampler, scenario generators). Check that same seed gives the same result; thread scheduling and floating-point library differences may break determinism [version-dependent] |
| Hardware | Dedicated runner; CPU governor set to a fixed performance mode; pinned cores; hyperthreading policy fixed; no co-tenant jobs; record CPU model, microcode, kernel |
| Timing | Monotonic clock; separate CPU time and wall time; discard warm-up runs; planner threads count fixed |
| Order | Interleave baseline and candidate; randomize scenario order with a recorded seed |
| Data | Scenario hashes verified at load; results append-only |
| Provenance | Git SHA, config hash, container digest, hardware fingerprint in every record |

Additional practices:

- **Measure the noise floor.** Run the same binary repeatedly on the idle runner and record the spread of the median time. Gates tighter than that spread produce false alarms.
- **Prefer hardware-independent effort metrics** (nodes expanded, collision checks, iterations) as secondary signals. They separate algorithmic changes from machine noise.
- **Thermal state:** long suites drift. Interleaving and periodic baseline re-runs within the same job detect it.

---

### Continuous Integration

An illustrative pipeline definition (syntax varies by CI provider):

```yaml
name: planning-regression
on:
  pull_request:
    paths: ["planners/**", "scenarios/**", "bench/**"]
  schedule:
    - cron: "0 2 * * *"            # nightly full suite

jobs:
  smoke:
    if: github.event_name == 'pull_request'
    runs-on: [self-hosted, bench-runner]          # dedicated, pinned hardware
    container: registry.example.com/planning-bench:pinned
    steps:
      - uses: actions/checkout@v4
      - run: colcon build --packages-select planners bench
      - run: python -m bench.run --suite smoke --fixed-seeds --out results/pr.jsonl
      - run: python -m bench.fetch_baseline --branch main --out results/base.jsonl
      - run: python -m bench.gate --base results/base.jsonl --cand results/pr.jsonl --report report.md
      - uses: actions/upload-artifact@v4
        if: always()
        with: {name: bench-report, path: "report.md\nresults/"}

  nightly:
    if: github.event_name == 'schedule'
    runs-on: [self-hosted, bench-runner]
    steps:
      - uses: actions/checkout@v4
      - run: python -m bench.run --suite full --nightly --out results/nightly.jsonl
      - run: python -m bench.gate --base-rolling 14 --cand results/nightly.jsonl --open-issue-on-fail
```

Operational guidance:

- **Run benchmarks on dedicated, quiet runners.** Shared cloud runners have noisy neighbors that corrupt timing. If a shared runner is unavoidable, gate on hardware-independent metrics (success, validity, expansions) and use time only for trends.
- **Shard by scenario** to fit time budgets, but keep each scenario's baseline and candidate runs on the same machine.
- **Post a compact report on the pull request:** verdict table, worst offenders, links to artifacts (failing paths, rosbags, visualizations).
- **Bisect automatically** when the nightly run fails: rerun the failing scenarios across the commit range.
- **Cost control:** use a small curated subset for pull requests, the full suite nightly, and expensive sweeps weekly.

---

### Trend Monitoring and Baseline Management

#### Baselines

- **Pinned baseline per release branch** gives a stable reference for release decisions.
- **Rolling baseline** (last $N$ green runs on main) tracks current behavior and absorbs noise.
- **Compare to both.** Comparing each commit only to its predecessor lets slow degradation ratchet through (each step "within tolerance"). A long-horizon pinned baseline catches cumulative drift.
- **Baseline updates require approval.** Intentional trade-offs (slower but higher quality) should be explicit decisions with a recorded rationale.

#### Change-Point Detection

For a nightly metric $x_t$ where higher is worse, with in-control mean $\mu_0$, allowance $k$ (typically half the shift you want to detect), and threshold $h$, the CUSUM statistic is

$$S_t=\max\!\big(0,\ S_{t-1}+x_t-\mu_0-k\big),\qquad \text{alarm if } S_t>h$$

```python
def cusum(xs, mu0, k, h):
    s, alarms = 0.0, []
    for i, x in enumerate(xs):
        s = max(0.0, s + (x - mu0 - k))
        if s > h:
            alarms.append(i)
            s = 0.0
    return alarms
```

CUSUM detects small persistent shifts that a single-night test would call noise. Estimate $\mu_0$ and the noise scale from A/A history.

#### Flaky Test Management

- Track per-scenario flake rate (verdict flips with no code change).
- Quarantine flaky scenarios from gating, keep running them, and assign an owner to fix or retire them.
- Fix root causes: unseeded randomness, unreset state, timing-sensitive checks, shared resources.
- A scenario whose baseline success sits near 50% is a noise generator. Make it easier, harder, or turn it into a statistical-only metric.

#### Dashboards

| Panel | Content |
| --- | --- |
| Suite health | Success rate and PAR-k over time, with change-point markers |
| Latency | p50, p95, p99 planning time per tag, deadline-miss rate |
| Quality | Median optimality gap, SPL, clearance |
| Slicing | By tag (clutter, narrow passage), robot, planner config |
| Scenario table | Worst regressions, flakiest scenarios, newest additions |

---

### Scalability, Stress, and Real-Time Evaluation

#### Parameter Sweeps

Generate scenario families with one controlled parameter and measure the response:

| Sweep parameter | Observed behavior |
| --- | --- |
| Degrees of freedom | Success and time versus DoF (planners often degrade sharply at a threshold) |
| Obstacle count or density | Time and success versus clutter |
| Narrow-passage width | Success versus clearance relative to robot size |
| Map size / resolution | Time and memory versus cells |
| Agent count (MAPF) | Largest solvable count in the timeout |
| Timeout | Success-within-time curve; quality versus time |

Plot the curves and look for cliffs, not just means. A regression often appears as the cliff moving left. Fit simple scaling models (for example, log-time versus parameter) only as descriptive summaries [Inference: scaling fits extrapolate poorly].

#### Real-Time and Tail Behavior

- Report p95, p99, and max planning time, and the **deadline-miss rate** against the application's cycle budget. Mean time is nearly irrelevant for real-time safety.
- Measure under realistic load: concurrent perception, controllers, and logging running on the same machine, because contention changes tails.
- Test replanning loops, not only single queries: a replanning benchmark runs a scripted scenario with injected obstacle changes and measures time from change to a validated new plan.

#### Fault and Perturbation Injection

- Perturb start states and goals by small noise and verify success rate degrades smoothly.
- Inject map noise (spurious obstacles, missing cells) and sensor dropouts.
- Delay or drop messages in middleware-integrated planners.
- Kill and restart the planner process mid-run and verify recovery behavior.
- For learned planners, test distribution shift: new map styles, unseen obstacle shapes. Pair them with a classical validator and fallback.

---

### Simulation, Hardware, and the Reality Gap

- **Simulation benchmarks isolate planning logic** and enable thousands of repetitions. They cannot capture unmodeled friction, latency, calibration error, or perception noise.
- **Hardware-in-the-loop (HIL) and on-robot runs** validate end-to-end behavior with a small, fixed protocol: fixed object set or route, fixed start conditions, logged outcomes. Start with conservative speeds and limits.
- **Correlate sim and real metrics.** Track whether simulation success predicts real success per scenario family. If not, improve simulation fidelity or weight real data more heavily.
- **Safety:** benchmarks that run on physical robots need the same safeguards as any operation (speed limits, safety stops, supervision). Collaborative or public-space testing needs a formal risk assessment. Software tests do not replace it.
- **Keep sim regressions separate from planner regressions.** A simulator upgrade can change results with no planner change. Pin simulator versions and re-baseline deliberately when upgrading.

---

### Common Failure Modes

| Symptom | Likely cause | Mitigation |
| --- | --- | --- |
| Gate flaps between pass and fail on identical code | Too few runs, noisy runner, tolerances tighter than noise floor | A/A calibration, more seeds, interleaving, dedicated hardware |
| Real regressions slip through | Success saturated at 100% in all scenarios, or pooled stats hide per-scenario drops | Add medium-difficulty scenarios, stratified and aggregate checks, CUSUM trends |
| "Success" with colliding paths | Planner's own checker is the only oracle | Independent validator, finer resolution, different collision library |
| Mean time improves while users see more stalls | Mean over solved runs, censored timeouts ignored | Success-within-time curves, PAR-k, tail percentiles |
| Results differ between machines | Hardware or thread-count differences, CPU governor | Fixed runner class, record hardware, compare only like with like |
| Same seed gives different results | Nondeterministic threading, uninitialized memory, floating-point library differences | Single-thread tests, sanitizers, record observed reproducibility rate |
| Slow degradation never alarms | Comparing only to the previous commit | Pinned long-horizon baseline, change-point detection |
| Planner tuned to the benchmark | Same scenarios used for tuning and evaluation | Held-out scenarios, rotating nightly seeds, new scenarios from field data |
| Cross-run contamination | Costmaps, caches, or simulator state not reset | Process-per-run, explicit reset steps, order randomization tests |
| Benchmark passes but field fails | Scenario set unrepresentative | Promote every field failure to a scenario, weight by deployment frequency |
| Huge false-positive counts across hundreds of scenarios | No multiplicity correction | Holm or false-discovery-rate control, aggregate gates, two-strike rule |
| Late-arriving plans counted as successes | Timeout enforced only inside the planner | Hard process-level timeout, late-result-is-failure policy |
| Scenario edits silently change history | Mutable scenario files | Hashes, immutable IDs, schema checks at load |
| Navigation results depend on simulator speed | Real-time factor below 1, timing-sensitive controllers | Log and gate on real-time factor, use simulated clock consistently |

---

**Example**

A team maintains a 7-DoF arm planning stack and a grid-based global navigation planner.

1. Scenarios live in a repository as versioned YAML plus world files, with 40 smoke scenarios (3 fixed seeds each) and 400 full-suite scenarios (50 fresh seeds each nightly).
2. A pull request modifies the roadmap edge-validation order in the manipulation planner. The T0 job runs the metamorphic and invariant tests (all pass). The T1 job runs the smoke suite on a dedicated runner with interleaved baseline and candidate runs.
3. The gate reports no invalid paths, but one narrow-passage scenario shows a success drop from 0.93 to 0.67. After Holm correction the drop is significant and exceeds the 5-point tolerance, so the verdict is `FAIL_SUCCESS`. A second scenario shows a time ratio of 1.31 with a lower bound of 1.12, which is only a `WARN` (below the 1.25 tolerance at the lower bound).
4. The failing paths and a scenario visualization are attached to the report. The developer finds that the new ordering skips a re-check after a roadmap update, fixes it, and adds a narrower variant of the scenario to the suite.
5. Nightly runs on main continue to feed the trend dashboard. A CUSUM alarm two weeks later flags a gradual p95 latency increase caused by a dependency upgrade, which the pinned long-horizon baseline confirms.

**Output**

The report below is illustrative, not measured.



```
Planning regression report — PR #482 vs main@a1b2c3d   runner=bench-03 (pinned, performance governor)
A/A false-positive rate at these tolerances: 1.8% (200 trials)

Invalid paths: 0                      Crashes: 0                  Hardware-independent: edge checks -3.1%
Suite success: base 0.912 -> cand 0.894 (95% CI of diff: -0.041 .. +0.005)   PAR10: 1.31 s -> 1.37 s

scenario                     succ_base  succ_cand  p_succ(Holm)  time_ratio [lo, hi]   verdict
tabletop_clutter_017         0.93       0.93       1.000         1.04 [0.97, 1.12]     PASS
narrow_passage_shelf_004     0.93       0.67       0.003         1.08 [0.94, 1.25]     FAIL_SUCCESS
cluttered_bin_022            0.97       0.97       1.000         1.31 [1.12, 1.52]     WARN
corridor_dynamic_011         1.00       1.00       1.000         0.98 [0.91, 1.05]     PASS

Summary: 1 FAIL, 1 WARN, 38 PASS. Failing paths and scene renders: artifacts/narrow_passage_shelf_004/
Rerun suggestion: cluttered_bin_022 with 100 seeds.
```

---

**Conclusion**

Planning benchmarks and regression suites turn planner quality into something measurable and defensible. A trustworthy system combines immutable, versioned scenarios; an isolated, planner-agnostic runner with hard timeouts; an independent validator that does not trust the planner; and metrics that handle censoring and heavy tails. Decisions rest on statistics (confidence intervals, effect sizes, multiplicity correction) calibrated with A/A runs on the actual hardware. A tiered suite gives fast feedback on pull requests and deeper analysis nightly and weekly. Metamorphic and differential tests catch correctness bugs without ground truth. Trend monitoring and long-horizon baselines catch slow drift, and promoting field failures into scenarios keeps the suite honest. Exact tool APIs, parameter names, determinism behavior, and simulator characteristics vary across planner libraries, ROS 2 distributions, and hardware, so confirm them against the installed versions.

**Related Topics**

- Statistical process control and change-point detection for performance trends
- Property-based and metamorphic testing for geometric algorithms
- Benchmark dataset generation and procedural scenario synthesis
- Continuous collision checking and validator design
- Simulation fidelity, determinism, and sim-to-real correlation studies
- Hardware-in-the-loop test protocols and safety cases for robot testing
- Anytime planner evaluation and performance profiles
- Multi-agent path finding evaluation methodology
- Learned planner evaluation under distribution shift
- Real-time latency profiling and tail-latency analysis
- Experiment tracking, provenance, and reproducible research infrastructure
- Failure-case mining from field logs and rosbags