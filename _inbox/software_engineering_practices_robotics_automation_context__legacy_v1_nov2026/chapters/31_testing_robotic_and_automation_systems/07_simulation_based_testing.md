## Simulation Based Testing


### Overview

Simulation based testing (SBT) validates robotic and automation software by running it against a computational model of the world: robot dynamics, sensors, actuators, environment, and other agents. Unlike replay testing, which feeds fixed recorded inputs, simulation is **closed-loop**: the system under test (SUT) emits commands, the simulator advances the world state in response, and the resulting sensor data is fed back to the SUT.

**Key Points**

- Simulation provides safe, repeatable, scalable, and parameterizable testing of behaviors that are dangerous, expensive, or rare in the real world (collisions, sensor failures, extreme weather, multi-robot interactions).
- The central tradeoff is **fidelity versus cost**. Higher fidelity increases realism and compute cost; lower fidelity increases speed and scale but widens the sim-to-real gap.
- A simulation pass is evidence about the model, not a guarantee about the physical system. Validity depends on how well the simulator is calibrated against reality.
- Reproducibility requires deterministic stepping, seeded randomness, versioned scenarios, and pinned simulator and asset versions.
- Simulation complements unit tests, replay tests, hardware-in-the-loop (HIL), and field tests. It does not replace them.

### Where Simulation Fits in the Test Pyramid

| Test level | World source | Closed loop | Speed | Fidelity to reality | Typical use |
| --- | --- | --- | --- | --- | --- |
| Unit test | None (fixtures) | No | Very fast | N/A | Math, parsers, state machines |
| Playback test | Recorded real data | No | Fast | High (real data), but open-loop | Perception/estimation regression |
| **Simulation test (SIL)** | Synthetic model | **Yes** | Fast to slow, scalable in parallel | Model-dependent | Planning, control, behavior, system integration |
| Hardware-in-the-loop | Real compute/devices + simulated world | Yes | Real time | Higher | Timing, drivers, real-time behavior |
| Field test | Real world | Yes | Real time | Highest | Final validation, calibration of the sim |

### Fidelity Levels and Simulation Taxonomy

| Term | Meaning |
| --- | --- |
| **MIL** (Model-in-the-loop) | Controller modeled (e.g., Simulink) and tested against a plant model |
| **SIL** (Software-in-the-loop) | Production software binaries run against a simulated world on a development machine or CI |
| **PIL** (Processor-in-the-loop) | Code compiled for and executed on target processor architecture, world still simulated |
| **HIL** (Hardware-in-the-loop) | Real controller hardware connected to a real-time simulator via actual I/O |
| **Digital twin** | A simulation continuously calibrated against a specific physical asset (a stricter notion than a generic sim) |

**Fidelity dimensions** (each can be tuned independently):

| Dimension | Low fidelity | High fidelity |
| --- | --- | --- |
| Dynamics | Kinematic (no forces) | Rigid-body dynamics, contacts, friction, actuator models |
| Sensors | Ground-truth pass-through | Noise, latency, dropouts, ray-traced LiDAR, rendered cameras |
| Environment | Flat 2D map | 3D assets, terrain, weather, lighting |
| Agents | Scripted | Reactive, learned, human-like behavior models |
| Timing | Ideal stepping | Jitter, scheduling, bus latency |
| Compute | Single process | Distributed, GPU-accelerated, multi-robot |

**Guideline:** Choose the lowest fidelity that can still reveal the failure class you are testing. A path-planner logic test rarely needs rendered cameras. A visual servoing test does.

### Common Simulators and Frameworks

Capabilities, APIs, and licensing change between versions; verify against current documentation.

| Simulator / framework | Typical domain | Notes |
| --- | --- | --- |
| Gazebo (Gazebo Sim, formerly Ignition) | General robotics, ROS integration | Pluggable physics engines, sensor plugins, SDF world files |
| NVIDIA Isaac Sim | GPU-accelerated robotics, synthetic data | Built on Omniverse; RTX rendering, PhysX |
| Webots | Education, mobile robots, manipulators | Open source, built-in controllers API |
| CARLA | Autonomous driving | Python API, scenario tooling, sensor suite |
| MuJoCo | Contact-rich dynamics, RL, manipulation | Fast physics; often paired with custom harnesses |
| PyBullet | Prototyping, RL | Python-first physics wrapper |
| CoppeliaSim | Industrial and educational robotics | Multiple physics engines, scripting |
| AirSim / similar | Aerial and ground vehicles | Check project maintenance status before adoption |
| Simulink / Modelica | Control and plant modeling | MIL-level modeling; code generation targets |
| Custom simulators | Domain-specific automation (conveyors, PLC cells) | Often discrete-event models |

### Architecture of a Simulation Test Harness

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 960 360" width="960" height="360" font-family="monospace" font-size="12">
<title>Simulation Test Harness Architecture (svg_diagram)</title>
<text x="480" y="22" text-anchor="middle" font-weight="bold">Simulation Test Harness Architecture (svg_diagram)</text>
<rect x="20" y="50" width="150" height="70" fill="#f3e8fd" stroke="#333" />
<text x="95" y="78" text-anchor="middle">Scenario Spec</text>
<text x="95" y="96" text-anchor="middle">(YAML / DSL / code)</text>
<rect x="220" y="50" width="150" height="70" fill="#fff4e5" stroke="#333" />
<text x="295" y="78" text-anchor="middle">Test Orchestrator</text>
<text x="295" y="96" text-anchor="middle">(seed, clock, lifecycle)</text>
<rect x="420" y="30" width="170" height="110" fill="#e8f0fe" stroke="#333" />
<text x="505" y="58" text-anchor="middle">Simulator</text>
<text x="505" y="76" text-anchor="middle">Physics + Sensors +</text>
<text x="505" y="94" text-anchor="middle">Environment + Actors</text>
<text x="505" y="118" text-anchor="middle">(steps world state)</text>
<rect x="640" y="50" width="150" height="70" fill="#e6f4ea" stroke="#333" />
<text x="715" y="78" text-anchor="middle">System Under Test</text>
<text x="715" y="96" text-anchor="middle">(production stack)</text>
<rect x="640" y="200" width="150" height="70" fill="#fce8e6" stroke="#333" />
<text x="715" y="228" text-anchor="middle">Monitors / Oracles</text>
<text x="715" y="246" text-anchor="middle">(metrics, invariants)</text>
<rect x="820" y="200" width="120" height="70" fill="#f3e8fd" stroke="#333" />
<text x="880" y="228" text-anchor="middle">Report</text>
<text x="880" y="246" text-anchor="middle">(pass/fail, logs)</text>
<line x1="170" y1="85" x2="220" y2="85" stroke="#333" marker-end="url(#a2)" />
<line x1="370" y1="85" x2="420" y2="85" stroke="#333" marker-end="url(#a2)" />
<line x1="590" y1="70" x2="640" y2="70" stroke="#333" marker-end="url(#a2)" />
<line x1="640" y1="100" x2="590" y2="100" stroke="#333" marker-end="url(#a2)" />
<text x="615" y="62" text-anchor="middle" font-size="10">sensors</text>
<text x="615" y="115" text-anchor="middle" font-size="10">cmds</text>
<line x1="505" y1="140" x2="680" y2="200" stroke="#333" marker-end="url(#a2)" />
<line x1="715" y1="120" x2="715" y2="200" stroke="#333" marker-end="url(#a2)" />
<line x1="790" y1="235" x2="820" y2="235" stroke="#333" marker-end="url(#a2)" />
<rect x="220" y="200" width="150" height="70" fill="#e8f0fe" stroke="#333" />
<text x="295" y="228" text-anchor="middle">Artifact Store</text>
<text x="295" y="246" text-anchor="middle">(logs, bags, video)</text>
<line x1="295" y1="120" x2="295" y2="200" stroke="#333" marker-end="url(#a2)" />
</svg>

**Component responsibilities**

| Component | Responsibility |
| --- | --- |
| Scenario spec | Declarative description of world, initial conditions, actors, events, and pass criteria |
| Orchestrator | Launches simulator and SUT, seeds RNGs, controls the clock, enforces timeouts, tears down |
| Simulator | Advances physics and sensor models; exposes the world to the SUT through the same interfaces as real hardware |
| SUT | The production software stack, unmodified where possible |
| Monitors | Evaluate metrics and invariants online (during the run) and offline (post-run) |
| Artifact store | Persists logs, recordings, and videos for triage and for conversion into replay tests |

**Interface fidelity principle:** The SUT should connect to the simulator through the same middleware topics, services, drivers, or APIs it uses with real hardware. Any code path replaced by simulation-only shims is untested code.

### Time Management and Determinism

Simulation separates **simulation time** from **wall-clock time**. The ratio is the real-time factor (RTF):

$$\text{RTF} = \frac{\Delta t_{sim}}{\Delta t_{wall}}$$

$\text{RTF} = 1$ is real time, $\text{RTF} > 1$ is faster than real time, and $\text{RTF} < 1$ means the simulator cannot keep up.

**Stepping modes**

| Mode | Description | Determinism | Use |
| --- | --- | --- | --- |
| Free-running (real-time paced) | Sim advances with wall clock | Low | Interactive debugging, HIL |
| Free-running (as fast as possible) | Sim advances as fast as compute allows | Medium | Throughput |
| **Lockstep / synchronous** | Sim advances only when the SUT acknowledges the previous step | High | Reproducible regression tests |

**Fixed-step integration.** A physics step of size $h$ advances the state $x$ by a numerical integrator. For semi-implicit (symplectic) Euler:

$$v_{k+1} = v_k + a_k\,h, \qquad x_{k+1} = x_k + v_{k+1}\,h$$

Smaller $h$ improves accuracy and stability but increases cost. Stiff contacts and high-gain controllers can require small $h$ to avoid numerical instability.

**Determinism checklist**

- Fixed physics step size and fixed solver iteration counts.
- Seeded pseudo-random number generators for sensor noise, actor behavior, and domain randomization.
- Pinned simulator, physics engine, asset, and SUT versions (container image digests).
- Single-threaded or order-stable execution where feasible. Multi-threaded physics and GPU reductions can produce run-to-run floating-point differences. [Inference] Bit-exact reproducibility across different hardware is generally unrealistic, so compare with tolerances.
- SUT reads time exclusively from the simulation clock (e.g., ROS `use_sim_time`), never from wall-clock APIs.
- Lockstep stepping for any test whose pass/fail result is asserted.

**Flakiness.** If a nondeterministic failure appears with probability $p$ per run, repeated runs expose it with probability

$$P_{detect} = 1 - (1 - p)^N$$

For $p = 0.02$ and $N = 50$, $P_{detect} \approx 0.64$. Rare-event failures need many seeds, which makes parallel simulation infrastructure valuable.

### Scenario Design

A **scenario** is a complete, executable test case: world, initial state, actors, triggers, duration, and acceptance criteria.

**Scenario specification layers**

| Layer | Contents | Example |
| --- | --- | --- |
| Static world | Map, obstacles, terrain, lighting | Warehouse with 3 aisles, reflective floor |
| Dynamic actors | Other robots, humans, vehicles, and their behaviors | Forklift crossing aisle at $t = 8$ s |
| Robot configuration | Model, sensors, payload, parameters | 2D LiDAR 25 Hz, payload 12 kg |
| Initial conditions | Poses, velocities, battery, mode | Start at dock, localized |
| Events/triggers | Time- or condition-based injections | Drop LiDAR messages for 2 s at $t = 20$ s |
| Acceptance criteria | Metrics, invariants, timeouts | No collision, goal reached within 60 s |
| Seed | RNG seed(s) | `seed: 1234` |

**Example**

```yaml
# scenarios/warehouse_crossing_forklift.yaml
id: warehouse_crossing_forklift
description: AMR traverses aisle while a forklift crosses perpendicular at speed
world: worlds/warehouse_v3.sdf
duration_s: 90
seed: 1234
robot:
  model: amr_v2
  initial_pose: {x: 2.0, y: 1.0, yaw: 0.0}
  sensors:
    lidar: {rate_hz: 25, noise_std_m: 0.01}
actors:
  - id: forklift_1
    type: scripted_vehicle
    path: [[10, -4], [10, 6]]
    speed_mps: 2.0
    start_time_s: 8.0
goal:
  pose: {x: 18.0, y: 1.0}
  tolerance_m: 0.3
events:
  - at_s: 20.0
    action: drop_topic
    topic: /scan
    duration_s: 2.0
criteria:
  - {type: no_collision}
  - {type: goal_reached, within_s: 60}
  - {type: min_clearance_m, value: 0.5}
  - {type: max_decel_mps2, value: 3.0}
```

**Scenario generation approaches**

| Approach | Description | Strengths | Weaknesses |
| --- | --- | --- | --- |
| Hand-authored | Engineers write scenarios from requirements | Targeted, readable | Limited coverage, author bias |
| Parameter sweep (grid) | Enumerate combinations of parameters | Systematic | Exponential growth (curse of dimensionality) |
| Random sampling / Monte Carlo | Sample parameters from distributions | Scales, finds unexpected cases | Rare events are undersampled |
| Combinatorial (pairwise/t-way) | Cover all parameter pairs/tuples with few cases | Efficient for interaction bugs | Requires discrete parameters |
| Search-based / adversarial | Optimize parameters to minimize a safety metric | Finds near-failures efficiently | Needs a good fitness function; may find unrealistic cases |
| Importance sampling | Bias sampling toward rare, risky regions and reweight | Efficient rare-event estimation | Statistical complexity |
| Log-derived | Reconstruct field incidents in simulation | Realistic, high-value | Requires conversion tooling |
| Scenario languages (e.g., OpenSCENARIO-style) | Standardized scenario description | Portability | Tool support varies |

**Grid growth.** With $d$ parameters each discretized into $n$ levels, a full grid has

$$N = n^d$$

scenarios. For $d = 8$ and $n = 5$, $N = 390{,}625$. Combinatorial, random, or search-based generation is required at this scale.

### Randomization and Statistical Testing

Because simulation is cheap and parameterized, tests can be statistical rather than single-shot.

**Domain randomization** varies parameters (friction, mass, lighting, sensor noise, latency, actor timing) across runs to expose brittleness and to reduce overfitting to one world configuration.

**Estimating failure rate.** If $k$ failures occur in $N$ independent runs, the point estimate is $\hat{p} = k/N$. A conservative upper confidence bound when $k = 0$ follows the "rule of three": at roughly 95% confidence,

$$p_{upper} \approx \frac{3}{N}$$

To claim $p < 10^{-3}$ at about 95% confidence from zero observed failures requires about $N = 3000$ independent, representative runs.

**Caveat:** This bound applies to the simulated scenario distribution only. It says nothing about real-world failure rates unless the scenario distribution and simulator are validated against reality. [Inference] Treating simulated failure-rate bounds as real-world safety evidence without that validation is unsound.

**Wilson interval** (more reliable than the normal approximation for small $N$ or extreme $\hat{p}$), with $z = 1.96$ for 95%:

$$\frac{\hat{p} + \frac{z^2}{2N} \pm z\sqrt{\frac{\hat{p}(1-\hat{p})}{N} + \frac{z^2}{4N^2}}}{1 + \frac{z^2}{N}}$$

### Oracles: Defining Pass and Fail

| Oracle type | Examples | Notes |
| --- | --- | --- |
| Hard invariants (safety) | No collision; speed below limit in zone; e-stop latency below bound | Must always hold; failure is immediate |
| Task success | Goal reached, object grasped, cycle completed | Time-bounded |
| Quality metrics | Path length, time-to-goal, tracking error, jerk, energy | Thresholds from requirements or baselines |
| Temporal properties | "Whenever obstacle within 1 m, speed < 0.3 m/s within 200 ms" | Expressible in temporal logic (e.g., signal temporal logic) |
| Differential | Compare candidate build to baseline build on the same scenarios | Detects regressions without absolute thresholds |
| Statistical | Success rate over $N$ seeds above a bound | Needs confidence intervals |

**Common metrics**

- **Minimum clearance:** $d_{min} = \min_t \, d\big(\text{robot}(t), \text{obstacles}(t)\big)$
- **Time-to-collision (constant velocity):** $\text{TTC} = \dfrac{d}{v_{rel}}$ for closing speed $v_{rel} > 0$
- **Tracking error (RMSE):** $\sqrt{\frac{1}{N}\sum_{i=1}^{N} e_i^2}$
- **Jerk:** $j = \dfrac{da}{dt}$ (ride quality, mechanical wear)
- **Control effort:** $\int \lVert u(t) \rVert^2 \, dt$

**Robustness semantics for temporal properties.** For a property such as "distance stays above $d_{safe}$" over a time horizon, a robustness value

$$\rho = \min_{t \in [0,T]} \big(d(t) - d_{safe}\big)$$

is positive when satisfied and negative when violated, and its magnitude indicates the margin. This continuous signal supports search-based test generation (minimizing $\rho$ to find near-failures) and trend tracking beyond binary pass/fail.

### Example: Pytest Harness with a Simulator Interface

The following example shows a simulator-agnostic harness. `SimClient` is an abstract adapter that each simulator backend implements. The SUT is launched separately and interacts with the simulator through its normal interfaces.

**Example**

```python
# tests/sim/harness.py
from __future__ import annotations
import math
from dataclasses import dataclass, field
from typing import Protocol


class SimClient(Protocol):
    def load_world(self, path: str, seed: int) -> None: ...
    def spawn_robot(self, model: str, pose: tuple[float, float, float]) -> None: ...
    def schedule_event(self, at_s: float, action: str, **kwargs) -> None: ...
    def step(self, dt_s: float) -> None: ...            # lockstep advance
    def sim_time_s(self) -> float: ...
    def robot_pose(self) -> tuple[float, float, float]: ...
    def min_obstacle_distance_m(self) -> float: ...
    def in_collision(self) -> bool: ...
    def shutdown(self) -> None: ...


@dataclass
class RunResult:
    reached_goal: bool = False
    collided: bool = False
    min_clearance_m: float = math.inf
    time_to_goal_s: float | None = None
    trace: list[tuple[float, float, float, float]] = field(default_factory=list)  # t,x,y,yaw


def run_scenario(sim: SimClient, scenario: dict, dt_s: float = 0.02) -> RunResult:
    sim.load_world(scenario["world"], seed=scenario["seed"])
    sim.spawn_robot(scenario["robot"]["model"],
                    tuple(scenario["robot"]["initial_pose"].values()))
    for ev in scenario.get("events", []):
        sim.schedule_event(ev["at_s"], ev["action"],
                           **{k: v for k, v in ev.items() if k not in ("at_s", "action")})

    goal = scenario["goal"]["pose"]
    tol = scenario["goal"]["tolerance_m"]
    res = RunResult()
    try:
        while sim.sim_time_s() < scenario["duration_s"]:
            sim.step(dt_s)                       # SUT reacts via middleware between steps
            x, y, yaw = sim.robot_pose()
            res.trace.append((sim.sim_time_s(), x, y, yaw))
            res.min_clearance_m = min(res.min_clearance_m, sim.min_obstacle_distance_m())
            if sim.in_collision():
                res.collided = True
                break
            if math.hypot(x - goal["x"], y - goal["y"]) <= tol:
                res.reached_goal = True
                res.time_to_goal_s = sim.sim_time_s()
                break
    finally:
        sim.shutdown()
    return res
```

```python
# tests/sim/test_warehouse.py
import pathlib
import pytest
import yaml

from harness import run_scenario
from backends import make_sim_client   # project-specific factory

SCENARIOS = sorted(pathlib.Path("scenarios").glob("*.yaml"))


@pytest.mark.parametrize("path", SCENARIOS, ids=lambda p: p.stem)
def test_scenario(path):
    scenario = yaml.safe_load(path.read_text())
    res = run_scenario(make_sim_client(), scenario)

    assert not res.collided, "collision occurred"
    assert res.reached_goal, "goal not reached within duration"
    limits = {c["type"]: c for c in scenario["criteria"]}
    assert res.time_to_goal_s <= limits["goal_reached"]["within_s"]
    assert res.min_clearance_m >= limits["min_clearance_m"]["value"]
```

**Output**

```text
tests/sim/test_warehouse.py::test_scenario[warehouse_crossing_forklift] PASSED
tests/sim/test_warehouse.py::test_scenario[warehouse_blocked_aisle] PASSED
tests/sim/test_warehouse.py::test_scenario[warehouse_lidar_dropout] FAILED
  AssertionError: collision occurred
=========== 2 passed, 1 failed in 212.47s ===========
```

### Example: Seed Sweep with Statistical Reporting

**Example**

```python
# tools/seed_sweep.py
import math
from concurrent.futures import ProcessPoolExecutor

import yaml
from harness import run_scenario
from backends import make_sim_client


def run_seed(args):
    scenario_path, seed = args
    scenario = yaml.safe_load(open(scenario_path))
    scenario["seed"] = seed
    res = run_scenario(make_sim_client(), scenario)
    return seed, (res.reached_goal and not res.collided)


def wilson(k, n, z=1.96):
    if n == 0:
        return (0.0, 1.0)
    p = k / n
    denom = 1 + z * z / n
    centre = (p + z * z / (2 * n)) / denom
    half = z * math.sqrt(p * (1 - p) / n + z * z / (4 * n * n)) / denom
    return (centre - half, centre + half)


if __name__ == "__main__":
    path, n_seeds = "scenarios/warehouse_crossing_forklift.yaml", 200
    with ProcessPoolExecutor(max_workers=8) as pool:
        results = list(pool.map(run_seed, [(path, s) for s in range(n_seeds)]))
    successes = sum(ok for _, ok in results)
    lo, hi = wilson(successes, n_seeds)
    failing = [s for s, ok in results if not ok]
    print(f"success={successes}/{n_seeds}  95% Wilson CI=({lo:.3f}, {hi:.3f})")
    print(f"failing seeds (replay these): {failing}")
```

**Output**

```text
success=196/200  95% Wilson CI=(0.949, 0.992)
failing seeds (replay these): [17, 63, 114, 151]
```

Failing seeds are retained as named regression scenarios so each failure is exactly reproducible after a fix.

### Fault Injection in Simulation

Simulation allows injecting faults that would be unsafe or impractical on hardware.

| Fault class | Injection method | Failure mode targeted |
| --- | --- | --- |
| Sensor dropout | Drop messages or hold last value | Stale-data handling, watchdogs |
| Sensor noise/bias | Increase variance, add drift | Filter robustness |
| Sensor miscalibration | Perturb extrinsics/intrinsics | Fusion consistency checks |
| Latency/jitter | Delay messages by $\delta$ | Control stability margins |
| Actuator saturation/failure | Clamp or zero commands, add backlash | Fault-tolerant control |
| Communication loss | Partition nodes, drop packets | Failsafe transitions |
| Localization loss | Kidnap robot, corrupt map | Relocalization behavior |
| Environment change | Block path, move obstacle, change lighting | Replanning, perception robustness |
| Compute overload | Throttle CPU, add scheduling delay | Deadline misses, degraded modes |
| Adversarial actor | Aggressive agent trajectories | Safety envelope |

Delay in a feedback loop reduces phase margin. For a loop with crossover frequency $\omega_c$ and added delay $\tau$, the phase margin decreases by approximately

$$\Delta\phi \approx \omega_c \, \tau \ \text{(radians)}$$

Latency injection tests therefore reveal how much delay the controller tolerates before instability.

### Search-Based and Adversarial Test Generation

Instead of sampling scenarios blindly, optimization methods seek parameters $\theta$ that minimize a safety margin:

$$\theta^* = \arg\min_{\theta \in \Theta} \; \rho\big(\text{Sim}(\theta)\big)$$

where $\rho$ is the robustness value of the safety property. If $\rho(\theta^*) < 0$, a counterexample scenario has been found.

| Method | Notes |
| --- | --- |
| Random search | Baseline; embarrassingly parallel |
| Bayesian optimization | Sample-efficient for expensive simulations, limited to modest dimensionality |
| Genetic / evolutionary algorithms | Handle mixed discrete-continuous parameters |
| Reinforcement-learning adversaries | Train an agent to cause failures; needs careful realism constraints |
| Falsification tools for cyber-physical systems | Temporal-logic-guided search; tool specifics vary |

**Realism constraint.** Optimization may exploit simulator artifacts (physics glitches, impossible actor behavior). Add feasibility constraints (actor acceleration limits, valid map positions) and manually review discovered failures before treating them as genuine defects. Each found failure should be classified as: SUT defect, simulator artifact, or unrealistic scenario.

### The Sim-to-Real Gap

The sim-to-real gap is the difference between behavior in simulation and on the physical system.

| Gap source | Examples | Mitigation |
| --- | --- | --- |
| Dynamics mismatch | Unmodeled friction, compliance, backlash, motor dynamics | System identification, parameter randomization, higher-fidelity models |
| Sensor mismatch | Idealized noise, missing multipath/reflection effects, rendering vs real images | Sensor noise models fitted to real data, domain randomization, real-data augmentation |
| Environment mismatch | Simplified geometry, missing clutter, lighting differences | Scanned/photogrammetry assets, varied environments |
| Timing mismatch | Perfect scheduling vs real jitter | Inject latency and jitter, HIL testing |
| Actor behavior mismatch | Scripted agents vs real humans | Behavior models learned from field data |
| Contact mismatch | Rigid-body approximations, solver tolerances | Contact parameter tuning, compare against physical experiments |

**Sim validation process**

1. Define the **intended use** of the simulator (which behaviors it must predict).
2. Collect real-world data for matching scenarios.
3. Run the same scenario in simulation and reality.
4. Compare using quantitative metrics (trajectory error, sensor statistics, event timing) with predefined acceptance thresholds.
5. Calibrate parameters; repeat.
6. Document the **validated envelope** (conditions under which the simulator is considered credible) and treat results outside the envelope as lower-confidence evidence.

**Correlation check:** For a set of scenarios, plot a metric measured in simulation against the same metric measured in the field. High rank correlation supports using the simulator for relative comparisons (build A vs B) even if absolute values differ. [Inference] A simulator can be adequate for regression comparison while still unsuitable for absolute safety claims.

### Combining Simulation with Replay and HIL

```mermaid
flowchart LR
    F[Field Incident / Run] --> R[Recorded Log]
    R --> P[Playback Test: perception/estimation regression]
    R --> E[Extract Scenario Parameters]
    E --> S[Simulation Scenario: closed-loop reproduction]
    S --> V[Variations: seeds, faults, randomization]
    V --> G[Regression Suite in CI]
    P --> G
    G --> H[HIL: timing and drivers]
    H --> T[Field Validation]
    T --> F
```

| Technique | Purpose in combined workflow |
| --- | --- |
| Log-to-scenario conversion | Turn a field recording into a parameterized simulation scenario (actor trajectories, map, initial state) |
| Hybrid replay | Replay recorded sensor data for some modalities while simulating others [Inference] Consistency across sources is hard to maintain |
| Neural/reconstruction-based re-simulation | Render novel views or reactive variants from recorded data; fidelity and artifacts vary by method |
| Simulation then HIL promotion | Scenarios passing in SIL are re-run on HIL to check timing and driver integration |

### CI/CD Integration

```yaml
# .github/workflows/sim-tests.yml (illustrative)
name: sim-tests
on:
  pull_request:
  schedule:
    - cron: "0 2 * * *"   # nightly extended sweeps
jobs:
  smoke:
    runs-on: ubuntu-latest
    container: ghcr.io/example/sim-stack@sha256:<pinned-digest>   # pinned image
    steps:
      - uses: actions/checkout@v4
      - name: Build SUT
        run: colcon build --packages-up-to my_robot_stack
      - name: Smoke scenarios (headless, lockstep)
        run: |
          source install/setup.bash
          pytest tests/sim -m smoke --junitxml=out/smoke.xml
      - uses: actions/upload-artifact@v4
        if: always()
        with:
          name: sim-smoke-artifacts
          path: out/

  nightly-sweep:
    if: github.event_name == 'schedule'
    runs-on: [self-hosted, gpu]
    steps:
      - uses: actions/checkout@v4
      - name: Seed sweep
        run: python tools/seed_sweep.py --scenarios scenarios/ --seeds 500 --out out/sweep.json
      - name: Gate on thresholds
        run: python tools/gate.py out/sweep.json --min-success 0.98
      - uses: actions/upload-artifact@v4
        if: always()
        with:
          name: sweep-results
          path: out/
```

**CI practices**

- Tier tests: a small **smoke set** (minutes) on every pull request, a **broader regression set** on merge, and **extended sweeps** nightly or weekly.
- Run headless (no GUI rendering) unless rendering is part of what is tested; use GPU runners only for camera or GPU-physics scenarios.
- Containerize the simulator and SUT with pinned digests to reduce environment drift.
- Shard scenarios across workers. Each scenario must be independent (no shared mutable state, separate ports and namespaces).
- Persist per-run artifacts (SUT logs, simulator logs, recorded bag, metrics JSON, optional video) and retain failing artifacts longer.
- Track metric trends across builds. Gate on both absolute thresholds and statistically significant regression versus baseline.
- Convert newly found failures into permanent named scenarios with a fixed seed.

### Coverage in Simulation

| Coverage notion | Definition | Limitation |
| --- | --- | --- |
| Code coverage | Fraction of SUT code executed | Does not measure scenario diversity |
| Requirement coverage | Each requirement traced to at least one scenario | Depends on requirement quality |
| Parameter-space coverage | Fraction of discretized parameter cells visited | Dimensionality explosion |
| Scenario-class coverage | Coverage of an operational design domain (ODD) taxonomy | Taxonomy must be maintained |
| Behavioral coverage | State machine states/transitions exercised | Requires an explicit model |
| Failure-mode coverage | Each identified hazard has a test | Depends on hazard analysis completeness |

Define the **operational design domain** (ODD): the explicit set of conditions under which the system is intended to operate (environments, speeds, lighting, payloads, human presence). Scenario coverage is then measured relative to the ODD, and out-of-ODD behavior (graceful degradation or refusal to operate) is tested separately.

### Best Practices

- Test the production binaries and configuration through the real interfaces, not simulation-only shims.
- Choose the minimum fidelity needed for each test class and keep a small number of high-fidelity tests for sensor-dependent behaviors.
- Use lockstep stepping, a fixed step size, seeded randomness, and pinned versions for any assertion-bearing test.
- Express acceptance criteria as machine-checkable oracles, preferring invariants and robustness margins over visual inspection.
- Test statistically: run many seeds and report confidence intervals instead of single runs.
- Validate the simulator against real data for its intended use and document the validated envelope.
- Keep scenarios declarative, versioned, reviewed, and small. Store them next to the code.
- Log everything needed to reproduce a run: scenario ID, seed, simulator version, SUT git SHA, parameters.
- Triage every failure into SUT defect, simulator artifact, or unrealistic scenario, and record the classification.
- Treat simulator code and assets as software with their own tests and version control.

### Common Pitfalls

| Pitfall | Symptom | Mitigation |
| --- | --- | --- |
| Overtrusting the sim | Passes in sim, fails on hardware | Validate sim, keep HIL and field tests, report the validated envelope |
| Free-running timing in assertions | Flaky results, load-dependent failures | Lockstep stepping, sim clock only |
| Wall-clock use in SUT | Behavior depends on host speed | Inject clock abstraction; lint for wall-clock APIs |
| Unseeded randomness | Failures cannot be reproduced | Seed every RNG, log seeds |
| Physics instability | Objects explode or jitter, spurious collisions | Reduce step size, tune solver, check mass/inertia ratios |
| Exploiting sim artifacts (by SUT or search) | "Success" via unphysical behavior | Add physical plausibility monitors; review discovered failures |
| Scenario overfitting | SUT tuned to the fixed test suite | Randomize held-out scenario sets, rotate seeds |
| Slow suites | Developers skip tests | Tiering, parallelism, headless mode, lower-fidelity variants |
| Port/namespace collisions in parallel runs | Intermittent connection errors | Per-run network namespaces/ports, containerization |
| Asset/version drift | Same scenario behaves differently over time | Pin and checksum assets, version worlds |
| Single-metric gating | Regressions slip through | Combine safety invariants, task metrics, and trend checks |
| Ignoring rare events | No failures found, but field failures occur | Adversarial/importance sampling, log-derived scenarios |

### Troubleshooting

| Symptom | Likely cause | Check |
| --- | --- | --- |
| Real-time factor far below 1 | Heavy rendering, small step size, CPU/GPU contention | Headless mode, larger step (if stable), profile physics and sensor plugins |
| Results differ between runs with the same seed | Wall-clock reads, multi-threaded ordering, GPU nondeterminism, unseeded subsystem | Lockstep mode, single-thread, audit RNG usage, compare with tolerances |
| SUT receives no sensor data | Topic remap, QoS mismatch, bridge not running | Inspect topic lists and QoS, verify simulator-to-middleware bridge |
| TF or time-related errors | SUT not using sim time, multiple clock sources | Enable sim-time on all nodes, ensure a single clock publisher |
| Robot tunnels through obstacles | Step too large for speed, thin collision geometry | Smaller step, continuous collision detection, thicker colliders |
| Sporadic failures only in CI | Resource limits, port conflicts, startup race | Pin resources, add readiness gates before starting the scenario clock |
| Simulation passes, hardware oscillates | Latency or actuator dynamics unmodeled | Inject latency and actuator models, run HIL |
| Metric changes after simulator upgrade | Physics engine or default parameter changes | Pin versions, re-baseline deliberately, compare differential results |

**Conclusion**

Simulation based testing provides closed-loop, scalable, repeatable evaluation of robotic and automation software, enabling systematic coverage of scenarios that are impractical or unsafe to produce physically. Its reliability rests on deterministic lockstep execution, declarative versioned scenarios, machine-checkable oracles, statistical treatment of results, and explicit validation of the simulator against real-world data within a documented envelope. Used alongside playback, hardware-in-the-loop, and field testing, it forms a core layer of a defensible verification strategy.

**Related Topics**

- Hardware-in-the-loop and processor-in-the-loop testing
- Operational design domain definition and scenario taxonomies
- Temporal logic specifications and falsification of cyber-physical systems
- System identification and simulator calibration
- Domain randomization and sim-to-real transfer
- Scenario description languages and standards (OpenSCENARIO-style formats)
- Importance sampling and rare-event estimation
- Digital twins and continuous model validation
- Property-based testing and fuzzing for robotic interfaces
- Test flakiness analysis and quarantine in CI for robotics
- Safety cases and evidence argumentation using simulation results