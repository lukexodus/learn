## Testing Behaviors in Simulation


### Overview

A **behavior** in a robotic or automation system is a unit of decision-making and task execution. It is typically implemented as a finite state machine (FSM), a behavior tree (BT), a hierarchical task network, or a skill/task graph. Testing behaviors in simulation means executing that decision logic against a simulated world, simulated sensors, and simulated actuators, so that correctness, safety, and robustness can be checked repeatably, quickly, and without risk to hardware or people.

Simulation does not replace field testing. It moves as many defects as possible to the cheapest place to find them, and it makes failures reproducible.

**Key Points**

- Behavior testing differs from algorithm testing. The object under test is the *sequencing, arbitration, preemption, recovery, and timing* logic, not a single perception or control algorithm.
- Reproducibility is the central requirement. A failure that cannot be replayed with a seed and a scenario file is hard to diagnose.
- Test at several fidelity levels, using the cheapest level that can expose the defect class you care about.
- Every simulated test needs an explicit **oracle**: a machine-checkable definition of pass/fail.
- Simulation results are statistical evidence about behavior over a distribution of conditions, not a proof.

### Terminology Refresher

- **Behavior tree (BT):** a tree of nodes ticked at a fixed rate. Each tick returns `SUCCESS`, `FAILURE`, or `RUNNING`. Composite nodes (Sequence, Fallback/Selector, Parallel) route the tick to children.
- **Blackboard:** a shared key-value store that BT nodes use to exchange data.
- **Software-in-the-loop (SIL):** the production behavior code runs unmodified against a simulated plant and environment.
- **Hardware-in-the-loop (HIL):** real compute hardware or real controllers run against a simulated plant.
- **Oracle:** the rule or monitor that decides whether an episode passed.
- **Episode:** one complete simulated run from scenario initialization to termination.

### The Test Pyramid for Robot Behaviors

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 420" width="720" height="420" role="img" aria-label="Behavior test pyramid (svg_diagram)">
<title>Behavior Test Pyramid (svg_diagram)</title>
<rect width="720" height="420" fill="#ffffff" />
<text x="360" y="28" text-anchor="middle" font-family="sans-serif" font-size="18" font-weight="bold" fill="#222">Behavior Test Pyramid (svg_diagram)</text>
<polygon points="360,50 440,130 280,130" fill="#d9534f" stroke="#333" />
<text x="360" y="105" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#fff">Field / HIL</text>
<polygon points="280,130 440,130 500,200 220,200" fill="#f0ad4e" stroke="#333" />
<text x="360" y="170" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#222">Full-stack scenario sim</text>
<polygon points="220,200 500,200 560,270 160,270" fill="#5bc0de" stroke="#333" />
<text x="360" y="240" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#222">Integration with headless physics sim</text>
<polygon points="160,270 560,270 620,340 100,340" fill="#5cb85c" stroke="#333" />
<text x="360" y="310" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#222">Behavior unit tests with mocked interfaces</text>
<text x="660" y="105" font-family="sans-serif" font-size="11" fill="#444">few, slow, costly</text>
<text x="660" y="310" font-family="sans-serif" font-size="11" fill="#444">many, fast, cheap</text>
<text x="360" y="375" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#444">Fidelity and cost increase upward; count and speed increase downward</text>
</svg>

### Fidelity Spectrum

| Level | What is real | What is simulated | Typical defects found |
| --- | --- | --- | --- |
| Model-in-the-loop (MIL) | Behavior model (e.g., BT or statechart) | Everything else, abstractly | Logic errors, unreachable states, deadlocks |
| Mocked unit test | Behavior node code | Interfaces replaced by fakes | Wrong status propagation, bad blackboard handling |
| SIL, kinematic sim | Full behavior stack | 2D or kinematic world, ideal sensors | Sequencing errors, recovery-logic bugs |
| SIL, physics sim | Full software stack | Rigid-body physics, noisy sensors | Timing issues, contact-related failures, controller interactions |
| Processor-in-the-loop (PIL) | Target CPU or board | Plant and environment | Performance, latency, memory limits |
| HIL | Real controllers, drivers | Plant and environment | Driver and bus issues, real-time violations |

**Key Points**

- Most behavior bugs (wrong transition conditions, missing timeouts, unhandled failures) appear at the mocked and kinematic levels, which run orders of magnitude faster than full physics.
- Reserve high-fidelity physics for behaviors whose success depends on contact, dynamics, or sensor realism, such as grasping, docking, or legged locomotion transitions.
- Known simulation limits (the "sim-to-real gap") mean physics-sim results should not be assumed to transfer to hardware without validation. How much they transfer varies by system.

### Architecture for Testable Behaviors

Behaviors are testable in simulation only if the architecture isolates them from the concrete world. The standard approach is **ports and adapters**: the behavior layer depends on abstract interfaces, and adapters bind them to ROS 2, a simulator, or real hardware.

```mermaid
flowchart LR
    S["Scenario file<br/>(world, goals, faults, seed)"] --> H["Test harness"]
    H --> SIM["Simulator<br/>(physics + sensors)"]
    SIM <--> AD["Adapters<br/>(ROS 2 / SDK bridges)"]
    AD <--> B["Behavior layer<br/>(BT / FSM / task graph)"]
    B --> REC["Recorder<br/>(rosbag / MCAP / logs)"]
    SIM --> REC
    REC --> OR["Oracles and monitors"]
    OR --> REP["Report and CI verdict"]
```

Design rules that make this work:

1. **Inject the clock.** Behaviors must never call wall-clock APIs directly. Use an injectable time source (in ROS 2, the node clock with `use_sim_time:=true`).
2. **Inject randomness.** Every random source (noise, sampling, tie-breaking) takes an explicit seed.
3. **Abstract actuation and perception.** Define interfaces such as `NavigationPort`, `ManipulationPort`, and `BatteryPort`. Provide a real adapter and a fake adapter.
4. **Expose state for observation.** The blackboard or state-machine state must be readable by the test harness and logged.
5. **Make timeouts configurable.** Timeouts should be expressed in simulated time and parameterized so tests can shorten them.

### Determinism and Time

Nondeterminism is the main source of flaky simulation tests. Common sources:

- Wall-clock timeouts and sleeps inside tests.
- Multithreaded physics or sensor-update ordering. [Inference: whether a given engine is bit-for-bit deterministic across runs depends on the engine, version, thread count, and platform.]
- Middleware discovery and startup ordering (nodes not yet ready when the scenario begins).
- Unseeded random number generators in noise models, planners, or domain randomization.
- Simulation running faster or slower than real time while parts of the stack still use wall time.

Mitigations:

- Gate scenario start on explicit readiness (all required nodes, topics, and action servers available) rather than fixed sleeps.
- Express all test timeouts in simulated time.
- Record the seed, simulator version, container image digest, and scenario hash with every episode.
- Prefer lockstep or step-driven simulation, where the harness advances the simulator by fixed steps, when the simulator supports it. Behavior may differ in free-running mode.

### Test Types

#### Behavior Unit Tests (Mocked Interfaces)

Each node or state is tested with fake ports. The tests check status transitions, blackboard side effects, and cleanup on preemption.

**Example**

```python
import py_trees
from py_trees.common import Status, Access


class FakeNav:
    """Scripted stand-in for a navigation action client."""

    def __init__(self, script):
        self.script = list(script)   # e.g. ["RUNNING", "RUNNING", "SUCCEEDED"]
        self.goals = []
        self.cancelled = False

    def send_goal(self, goal):
        self.goals.append(goal)
        self.cancelled = False

    def status(self):
        return self.script.pop(0) if self.script else "SUCCEEDED"

    def cancel(self):
        self.cancelled = True


class NavigateTo(py_trees.behaviour.Behaviour):
    def __init__(self, name, nav):
        super().__init__(name)
        self.nav = nav
        self.bb = self.attach_blackboard_client(name=name)
        self.bb.register_key(key="goal", access=Access.READ)

    def initialise(self):
        self.nav.send_goal(self.bb.goal)

    def update(self):
        s = self.nav.status()
        if s == "SUCCEEDED":
            return Status.SUCCESS
        if s == "FAILED":
            return Status.FAILURE
        return Status.RUNNING

    def terminate(self, new_status):
        # INVALID indicates the node was interrupted while running
        if new_status == Status.INVALID:
            self.nav.cancel()


def make_tree(nav):
    root = py_trees.composites.Sequence(
        name="Mission", memory=True, children=[NavigateTo("Go", nav)]
    )
    return py_trees.trees.BehaviourTree(root)


def setup_function():
    py_trees.blackboard.Blackboard.clear()
    py_trees.blackboard.Blackboard.set("goal", (2.0, 1.0))


def test_navigation_succeeds_after_running_ticks():
    nav = FakeNav(["RUNNING", "RUNNING", "SUCCEEDED"])
    tree = make_tree(nav)
    statuses = []
    for _ in range(3):
        tree.tick()
        statuses.append(tree.root.status)
    assert statuses == [Status.RUNNING, Status.RUNNING, Status.SUCCESS]
    assert nav.goals == [(2.0, 1.0)]


def test_failure_propagates_to_root():
    nav = FakeNav(["FAILED"])
    tree = make_tree(nav)
    tree.tick()
    assert tree.root.status == Status.FAILURE
```

**Output**

```plaintext
tests/test_navigate.py ..                                       [100%]
2 passed
```

Constructor signatures and blackboard APIs vary between `py_trees` versions. Verify them against the installed version.

#### Integration Tests with a Headless Simulator

These run the real behavior stack against a physics simulator without a GUI. In ROS 2, `launch_testing` starts the system, waits for readiness, and runs assertions against live topics or actions.

```python
import unittest
import launch
import launch_testing
import launch_testing.actions
import launch_ros.actions
import pytest


@pytest.mark.launch_test
def generate_test_description():
    mission = launch_ros.actions.Node(
        package="my_behaviors",
        executable="mission_runner",
        parameters=[{"use_sim_time": True, "mission_timeout_s": 120.0}],
    )
    return (
        launch.LaunchDescription([mission, launch_testing.actions.ReadyToTest()]),
        {"mission": mission},
    )


class TestMission(unittest.TestCase):
    def test_mission_completes(self, proc_output):
        # Wait on simulated-time-based output, not wall-clock sleeps.
        proc_output.assertWaitFor("MISSION_COMPLETE", timeout=60.0)


@launch_testing.post_shutdown_test()
class TestExit(unittest.TestCase):
    def test_exit_code(self, proc_info):
        launch_testing.asserts.assertExitCodes(proc_info)
```

The `timeout` in `assertWaitFor` is wall-clock seconds. Keep wall-clock budgets generous and enforce the strict timing oracle in simulated time.

Headless launch flags differ between simulators and versions. For Gazebo, server-only mode (`gz sim -s -r world.sdf`) is common, but check the documentation for your release.

#### Scenario-Based Tests

A **scenario** declares initial conditions, goals, injected events, and success criteria as data rather than code. This allows large suites to be generated and swept.

```yaml
# scenarios/dock_with_dropout.yaml
name: dock_with_dropout
world: warehouse_small.sdf
seed: 1234
robot:
  start_pose: {x: 0.0, y: 0.0, yaw: 0.0}
  battery_percent: 18
mission:
  goals: [{type: navigate, target: dock_A}, {type: dock}]
faults:
  - {at_sim_time_s: 12.0, type: lidar_dropout, duration_s: 3.0}
  - {at_sim_time_s: 20.0, type: obstacle_spawn, pose: {x: 4.0, y: 1.5}}
oracle:
  must_reach: dock_A
  deadline_sim_s: 90
  invariants:
    - min_obstacle_distance_m >= 0.30
    - max_speed_mps <= 1.0
```

A scenario runner interface that keeps simulators swappable:

```python
from dataclasses import dataclass
from typing import Protocol


@dataclass
class EpisodeResult:
    success: bool
    sim_duration_s: float
    min_clearance_m: float
    violations: list[str]
    bag_path: str


class SimRunner(Protocol):
    def run(self, scenario_path: str, seed: int) -> EpisodeResult: ...
```

```python
import pytest

SEEDS = range(20)
SCENARIOS = ["dock_with_dropout", "blocked_corridor", "low_battery_reroute"]


@pytest.mark.parametrize("scenario", SCENARIOS)
@pytest.mark.parametrize("seed", SEEDS)
def test_scenario(sim_runner, scenario, seed):
    r = sim_runner.run(f"scenarios/{scenario}.yaml", seed)
    assert not r.violations, f"{scenario} seed={seed}: {r.violations} bag={r.bag_path}"
```

Embedding the seed and bag path in every assertion message makes a CI failure directly replayable.

#### Fault Injection

Behaviors are most often wrong in their failure handling. Inject faults into the simulated environment, or into the adapters between the simulator and the behavior layer.

| Fault class | Examples | Behavior property tested |
| --- | --- | --- |
| Sensor | Dropout, frozen value, bias, noise spike, delayed stamp | Degradation and fallback logic |
| Actuator | Saturation, stuck joint, reduced torque | Retry limits, abort conditions |
| Communication | Message loss, added latency, reordering | Timeouts, stale-data handling |
| Environment | Moving obstacle, blocked path, slippery floor | Replanning and recovery behaviors |
| Resource | Battery drain, CPU starvation, memory pressure | Preemption and safe-state entry |
| Software | Node crash and restart, lifecycle transitions | Supervision and re-initialization |

#### Regression and Replay Tests

When a failure is found, capture the scenario, seed, and initial state as a permanent regression test. Replay recorded inputs (sensor logs) through the behavior layer to confirm a fix. Replay validates the logic but cannot validate closed-loop effects, since a changed output would have changed future inputs.

#### Property-Based and Randomized Testing

Instead of enumerating cases, state invariants and let a generator search for violations:

- Mission never leaves the robot in an unsafe state at termination.
- No two behavior branches command the same actuator simultaneously.
- Every `RUNNING` node eventually terminates (liveness within a deadline).
- A cancel request always results in a stopped robot within $T_{stop}$ seconds.

```python
from hypothesis import given, settings, strategies as st


@settings(max_examples=200, deadline=None)
@given(
    start_x=st.floats(-5, 5),
    start_y=st.floats(-5, 5),
    obstacle_t=st.floats(0, 60),
    dropout_s=st.floats(0, 8),
)
def test_never_collides(sim_runner, start_x, start_y, obstacle_t, dropout_s):
    r = sim_runner.run_params(start_x, start_y, obstacle_t, dropout_s, seed=0)
    assert r.min_clearance_m >= 0.30
```

### Oracles and Metrics

An episode needs both **hard** oracles (safety invariants, binary) and **soft** metrics (performance, tracked over time).

| Category | Metric | Notes |
| --- | --- | --- |
| Task | Success rate, time-to-complete | Measured in simulated time |
| Safety | Minimum clearance, force limits, speed limits | Hard pass/fail thresholds |
| Behavior | Transition count, retry count, recovery-trigger count | Detects oscillation and thrashing |
| Liveness | Time without progress, stuck detection | Catches deadlocks and livelocks |
| Efficiency | Path length, energy | Regression tracking |
| Timing | Tick period jitter, decision latency | Meaningful only when compute is representative |

#### Temporal-Logic Monitors

Safety and liveness properties can be written in temporal logic and monitored online or offline. For signal temporal logic (STL), robustness gives a signed margin:

$$\rho(\mu, x, t) = f(x(t)), \quad \mu \equiv f(x) > 0$$



$$\rho(\square_{[a,b]}\varphi, x, t) = \min_{t' \in [t+a,\, t+b]} \rho(\varphi, x, t')$$



$$\rho(\lozenge_{[a,b]}\varphi, x, t) = \max_{t' \in [t+a,\, t+b]} \rho(\varphi, x, t')$$

A positive $\rho$ means the property holds with margin, and negative means violated. Using the margin lets you rank near-misses, which a binary pass/fail hides.

**Example**

Property: "clearance stays above 0.3 m for the entire episode" is $\square_{[0,T]}(d_{obs}(t) - 0.3 > 0)$. A minimal offline monitor:

```python
def robustness_always_clearance(clearance_series, threshold=0.30):
    """Return min margin over the trace; negative means violation."""
    return min(c - threshold for c in clearance_series)
```

### Statistical Treatment of Results

Because scenarios sample from a distribution (seeds, randomized poses, noise), the success rate is an estimate. Report it with a confidence interval rather than a bare percentage.

For $k$ successes out of $n$ episodes, the Wilson score interval with $\hat p = k/n$ and critical value $z$ (about 1.96 for 95%) is:

$$\frac{\hat p + \frac{z^2}{2n} \pm z\sqrt{\frac{\hat p(1-\hat p)}{n} + \frac{z^2}{4n^2}}}{1 + \frac{z^2}{n}}$$

```python
import math


def wilson_interval(k, n, z=1.96):
    if n == 0:
        return (0.0, 1.0)
    p = k / n
    denom = 1 + z**2 / n
    center = (p + z**2 / (2 * n)) / denom
    half = z * math.sqrt(p * (1 - p) / n + z**2 / (4 * n**2)) / denom
    return (max(0.0, center - half), min(1.0, center + half))
```

**How many episodes are needed?** If $n$ independent episodes produce zero failures, an upper confidence bound on the true failure rate $p$ at confidence $1-\alpha$ satisfies $(1-p)^n = \alpha$, giving:

$$n \ge \frac{\ln \alpha}{\ln(1-p)} \approx \frac{3}{p} \quad (\alpha = 0.05,\ \text{small } p)$$

To support a claim of failure rate below $10^{-3}$ at 95% confidence, roughly 3,000 failure-free independent episodes are needed.

**Key Points**

- The independence assumption matters. Episodes sharing the same map, the same seed family, or correlated noise are not independent, and the interval will be optimistic.
- A passing suite over a narrow scenario distribution says little about conditions outside that distribution.
- Track the distribution of scenarios as an artifact, and report coverage of it alongside pass rates.

### Coverage Criteria

Code coverage alone is a weak signal for behaviors. Add behavior-specific coverage:

- **Node coverage:** every BT node or FSM state was executed at least once.
- **Transition coverage:** every edge in the state machine was traversed.
- **Status coverage:** each node returned each status it can produce (`SUCCESS`, `FAILURE`, `RUNNING`).
- **Recovery coverage:** each recovery or fallback branch was triggered by an injected fault.
- **Scenario-space coverage:** parameters (obstacle density, lighting, friction, latency) were sampled across their ranges, for example using a grid, Latin hypercube, or low-discrepancy sequence.

### Domain Randomization and the Sim-to-Real Gap

Randomizing simulation parameters (friction, mass, sensor noise, latency, lighting, object poses) exposes behaviors that only work under nominal conditions. Typical practice:

1. Identify parameters with real-world uncertainty.
2. Define plausible ranges from measurements, datasheets, or system identification.
3. Sample per episode, and log the sampled values.
4. Investigate failures at the edges of the ranges; widen or narrow ranges as hardware data arrives.

Simulation-specific false confidence to watch for:

- Perfect state estimation or ground-truth localization left enabled in tests.
- Zero-latency, zero-loss communication between components.
- Idealized contact models for grasping and docking.
- Sensors that never fail or never see reflective or transparent surfaces. [Inference: the degree to which a given simulator models these effects depends on the sensor plugin and configuration.]

### Continuous Integration

A practical pipeline layers tests by cost:

| Stage | Contents | Trigger | Typical budget |
| --- | --- | --- | --- |
| 1 | Unit tests with fakes, static checks | Every commit | Seconds to minutes |
| 2 | Headless integration, smoke scenarios | Every pull request | Minutes |
| 3 | Scenario sweep with multiple seeds | Merge to main, nightly | Tens of minutes to hours |
| 4 | Long-run, large randomized campaigns | Nightly or weekly | Hours |
| 5 | HIL and field validation | Release candidates | Manual or scheduled |

```yaml
# .github/workflows/sim-tests.yml (illustrative)
name: sim-tests
on: [pull_request]
jobs:
  scenarios:
    runs-on: ubuntu-latest
    container: ghcr.io/example/robot-sim:pinned-digest
    steps:
      - uses: actions/checkout@v4
      - name: Build
        run: colcon build --symlink-install
      - name: Run smoke scenarios
        run: |
          source install/setup.bash
          pytest tests/scenarios -m smoke --seeds 5 --junitxml=results.xml
      - uses: actions/upload-artifact@v4
        if: always()
        with:
          name: sim-artifacts
          path: |
            results.xml
            artifacts/bags/
```

Practices that keep the pipeline trustworthy:

- Pin the simulator, middleware, and image versions; behavior can change between versions.
- Always upload the recorded bag, logs, and scenario file for failed runs.
- Treat flaky tests as defects to diagnose. Retries may be used for triage, but a retry-until-green policy masks real race conditions.
- Track simulation real-time factor; if CI hosts are overloaded, wall-clock-dependent code paths can fail spuriously.

### Debugging Failures

```mermaid
sequenceDiagram
    participant CI as CI run
    participant H as Harness
    participant S as Simulator
    participant B as Behavior stack
    participant O as Oracle
    CI->>H: run scenario with seed
    H->>S: load world and apply faults
    H->>B: start mission
    loop each sim step
        S->>B: sensor data
        B->>S: commands
        S->>O: state sample
    end
    O->>H: violation at t = 41.7 s
    H->>CI: fail with seed, scenario, and bag path
    CI->>H: developer replays the same seed locally
```

Debugging workflow:

1. Reproduce locally with the same seed, scenario file, and container image.
2. Replay the bag and inspect the BT or FSM state trace around the violation time.
3. Check the transition history for oscillation (rapid switching between branches) and for missing preemption.
4. Minimize the scenario (remove faults and objects) until the smallest failing case remains.
5. Add the minimized case as a regression test before fixing.

### Common Pitfalls

- **Wall-clock sleeps in tests:** these cause flakiness and slow suites. Use simulated-time waits and event-driven readiness.
- **Asserting on exact trajectories:** physics and noise vary; assert on invariants and tolerances instead.
- **Testing only the happy path:** most field failures originate in timeouts, partial failures, and interrupted actions.
- **Hidden global state:** blackboards, singletons, and parameter servers carry state between tests; reset explicitly.
- **Over-trusting simulator ground truth:** use the same estimation pipeline as deployment.
- **Unlogged randomness:** if a seed or sampled parameter is not recorded, the failure cannot be replayed.
- **Tick-rate mismatch:** a BT ticked at a different rate in simulation than on hardware can change timing-dependent behavior, such as debounce, timeouts, and retry intervals.

### Simulator Selection Notes

| Simulator | Strengths (general) | Common use for behavior testing |
| --- | --- | --- |
| Gazebo | Tight ROS 2 integration, SDF worlds, sensor plugins | Mobile robots, manipulators, integration tests |
| NVIDIA Isaac Sim | GPU-based rendering and physics, synthetic data | Perception-heavy and large-scale randomized tests |
| Webots | Self-contained, many robot models | Education, mobile and humanoid prototypes |
| MuJoCo | Fast contact dynamics | Manipulation and locomotion research loops |
| PyBullet | Lightweight Python API | Rapid prototyping and RL-style test loops |
| CARLA | Urban driving, scenario tooling | Autonomous vehicle behavior scenarios |

Capabilities, licensing, and determinism characteristics change across releases. Confirm them against current documentation before committing to a toolchain.

### Conclusion

Effective behavior testing in simulation combines architecture, process, and statistics. The architecture isolates behaviors behind ports so that clocks, randomness, and world interfaces can be controlled. The test process layers fast mocked tests, headless integration tests, and scenario sweeps with fault injection. The statistics report results as estimates with confidence intervals over an explicit scenario distribution. Reproducibility, which comes from seeds, pinned environments, and recorded artifacts, is what turns a simulated failure into a fixable defect.

**Related Topics**

- Behavior tree design patterns and tick semantics
- Finite state machines and hierarchical statecharts
- Hardware-in-the-loop and processor-in-the-loop test rigs
- Scenario description languages (e.g., OpenSCENARIO-style formats)
- Runtime verification and signal temporal logic monitoring
- Domain randomization and system identification
- Fault injection and chaos engineering for robotics
- Rosbag/MCAP recording, replay, and log analysis
- Safety cases and verification and validation (V&V) standards for autonomous systems