## Test Pyramid and Testing Trophy

The **Test Pyramid** and the **Testing Trophy** are two mental models for deciding how many automated tests to write at each level of granularity, and where the investment of time, compute, and maintenance effort pays off most. The pyramid emphasizes many fast, isolated tests at the bottom. The trophy emphasizes integration tests as the main source of confidence, supported by static analysis. In robotics and automation, both models need adapting because of hardware dependencies, real-time constraints, physics, and safety risk.

---

### Terminology Refresher

- **Unit test**: verifies a small piece of logic (a function or class) in isolation, with collaborators replaced or absent.
- **Integration test**: verifies that several real components cooperate correctly (for example, a controller plus a message bus plus a driver abstraction).
- **End-to-end (E2E) test**: exercises the whole system through its outermost interface, as a user or an external system would.
- **Static analysis**: automated checks that run without executing the program (type checking, linting, schema validation).
- **Test double**: a stand-in for a real dependency. Common kinds are dummies (unused placeholders), stubs (canned answers), fakes (simplified working implementations), spies (record calls), and mocks (verify expected interactions).
- **Hardware-in-the-loop (HIL)**: testing real control software or an embedded target against simulated or partially real hardware signals.
- **Flaky test**: a test that passes and fails non-deterministically with no code change.

---

### The Test Pyramid

#### Origin

The pyramid is commonly attributed to Mike Cohn (*Succeeding with Agile*, 2009) and was later popularized by Martin Fowler's writing on the "TestPyramid". Google's testing guidance later promoted a rough 70% / 20% / 10% split of unit / integration / end-to-end tests as a heuristic, not a rule.

#### Structure (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 520 370" width="520" height="370" role="img">
<title>Test Pyramid (svg_diagram)</title>
<text x="260" y="22" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#888888">Test Pyramid (svg_diagram)</text>
<polygon points="260,55 333,145 187,145" fill="#f4b6b6" stroke="#555555" stroke-width="1.5" />
<polygon points="187,145 333,145 407,235 113,235" fill="#f9dc9b" stroke="#555555" stroke-width="1.5" />
<polygon points="113,235 407,235 480,325 40,325" fill="#b5dcb5" stroke="#555555" stroke-width="1.5" />
<text x="260" y="122" text-anchor="middle" font-family="sans-serif" font-size="14" fill="#111111">E2E / System</text>
<text x="260" y="196" text-anchor="middle" font-family="sans-serif" font-size="14" fill="#111111">Integration / Service</text>
<text x="260" y="283" text-anchor="middle" font-family="sans-serif" font-size="14" fill="#111111">Unit Tests</text>
<text x="260" y="302" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">many, fast, isolated</text>
<text x="260" y="357" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#888888">Upward: slower, costlier, higher fidelity, fewer tests</text>
</svg>

#### Layers

| Layer | Scope | Speed | Isolation | Typical Failure Signal | Typical Quantity |
| --- | --- | --- | --- | --- | --- |
| Unit | One function or class | Milliseconds | High | Precise: points to the faulty logic | Most |
| Integration / Service | Several components, real wiring | Seconds | Medium | Moderately precise | Moderate |
| E2E / System | Entire application or robot stack | Seconds to minutes | Low | Vague: many possible causes | Fewest |

#### Rationale: Cost and Feedback Economics

Each test has an execution time $t_i$ and a count $n_i$. Total sequential suite time is:

$$T_{\text{suite}} = \sum_{i \in \{\text{unit},\,\text{integration},\,\text{e2e}\}} n_i \, t_i$$

With ideal parallelism across $k$ workers, wall-clock time is approximately $T_{\text{suite}} / k$. In practice it is higher because of setup costs and uneven test durations.

Flakiness compounds as well. If each of $n$ independent tests has a spurious failure probability $p$, the probability that at least one fails by chance is:

$$P(\text{spurious failure}) = 1 - (1 - p)^{n}$$

For $p = 0.01$ and $n = 100$, this is about $0.634$, so a suite of one hundred slightly flaky tests fails spuriously roughly two runs out of three. This is why the upper, flakiness-prone layers should stay small.

**Key Points**

- Lower layers give fast, precise feedback and are cheap to maintain.
- Upper layers give higher fidelity but are slow, brittle, and hard to debug.
- The shape reflects an economic trade-off, not a purity rule.
- Ratios such as 70/20/10 are starting heuristics and should be tuned to the system's risk profile.

#### Pyramid Anti-Patterns

- **Ice-cream cone**: most tests are manual or E2E, with few unit tests. Feedback is slow and the suite is brittle.
- **Hourglass**: many unit and E2E tests but a thin integration layer, so component-interaction bugs slip through.
- **Cupcake / duplicated coverage**: the same behavior is verified at every layer, multiplying maintenance cost without adding confidence.

---

### The Testing Trophy

#### Origin

The Testing Trophy was popularized by Kent C. Dodds around 2018, building on a widely repeated maxim commonly attributed to Guillermo Rauch: "Write tests. Not too many. Mostly integration." It originated in web front-end testing, but the underlying argument (confidence per unit of effort) transfers to other domains.

#### Structure (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 520 360" width="520" height="360" role="img">
<title>Testing Trophy (svg_diagram)</title>
<text x="260" y="22" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#888888">Testing Trophy (svg_diagram)</text>
<rect x="180" y="45" width="160" height="50" rx="10" fill="#f4b6b6" stroke="#555555" stroke-width="1.5" />
<text x="260" y="75" text-anchor="middle" font-family="sans-serif" font-size="14" fill="#111111">E2E</text>
<rect x="70" y="100" width="380" height="110" rx="14" fill="#9fc9f0" stroke="#555555" stroke-width="1.5" />
<text x="260" y="150" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111111">Integration</text>
<text x="260" y="172" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">largest share of effort</text>
<rect x="150" y="215" width="220" height="50" rx="10" fill="#b5dcb5" stroke="#555555" stroke-width="1.5" />
<text x="260" y="245" text-anchor="middle" font-family="sans-serif" font-size="14" fill="#111111">Unit</text>
<rect x="110" y="270" width="300" height="50" rx="10" fill="#d6c4ea" stroke="#555555" stroke-width="1.5" />
<text x="260" y="300" text-anchor="middle" font-family="sans-serif" font-size="14" fill="#111111">Static Analysis</text>
<text x="260" y="347" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#888888">Weight reflects confidence per unit of effort</text>
</svg>

#### Layers

1. **Static analysis** (foundation): type checkers, linters, formatters, schema and configuration validators. These catch whole classes of defects (typos, type mismatches, invalid message fields) at near-zero runtime cost.
2. **Unit tests**: focused tests for algorithmic or logic-dense code. Valuable, but the trophy argues they should not dominate.
3. **Integration tests** (largest layer): tests that run several real modules together with minimal mocking. They are closest to how the software is actually used while staying reasonably fast.
4. **End-to-end tests** (top): a thin set of critical-path scenarios against the full system.

#### Rationale

The trophy rests on a confidence-per-cost argument. A rough heuristic for a layer $i$ is:

$$\text{value}_i \approx \frac{\text{confidence gained}_i}{\text{cost}_i}$$

where cost combines writing time, run time, and maintenance. Heavily mocked unit tests can score high on speed but low on confidence, because they verify that the code matches the mock rather than reality. Integration tests cost more per test but verify real wiring, which is where many defects live.

#### Criticisms and Caveats

- The model was shaped by UI-centric web development. Where logic is algorithm-heavy (kinematics, estimation, control), unit tests can legitimately carry more weight than the trophy suggests.
- "Integration" is defined inconsistently across teams, which can make the trophy hard to apply uniformly.
- Integration tests that use real infrastructure can be slower and flakier than anticipated.

**Key Points**

- The trophy shifts emphasis from test count to test confidence.
- Static analysis is treated as a first-class testing layer, not an afterthought.
- Neither model prescribes fixed numbers. Both are guidance for allocating effort.

---

### Side-by-Side Comparison

| Aspect | Test Pyramid | Testing Trophy |
| --- | --- | --- |
| Largest layer | Unit | Integration |
| Static analysis | Usually not depicted | Explicit foundation layer |
| Mocking philosophy | Isolation encouraged | Minimize mocking; use real collaborators where practical |
| Primary optimization | Speed and diagnostic precision | Confidence per unit of effort |
| Natural fit | Logic-heavy libraries, algorithms | Component-composed applications, services |
| Main risk | Over-mocking, thin integration coverage | Slower feedback, harder failure diagnosis |

**Related shapes**: the *Testing Honeycomb* (popularized in microservice contexts, emphasizing integration tests between services and few unit or E2E tests) and the *Testing Diamond* are variants that likewise enlarge the middle layer.

---

### Applying the Models to Robotics & Automation

#### Why Robotics Differs

- **Physics and non-determinism**: sensor noise, timing jitter, and contact dynamics make exact reproducibility difficult.
- **Hardware scarcity**: real robots and test rigs are limited, slow to reset, and may be shared across teams.
- **Safety**: tests that move real actuators can damage equipment or endanger people, so some verification must happen in simulation first.
- **Middleware**: communication layers (for example, ROS 2 with DDS) add asynchronous behavior, discovery delays, and quality-of-service interactions that unit tests cannot reveal.
- **Cost of failure**: a field defect can be far costlier than in typical web software.

#### Adapted Layering

[Inference] Many robotics teams find an expanded model useful, with simulation and hardware layers between integration and field testing:

| Layer | Robotics Examples | Environment |
| --- | --- | --- |
| Static | Type checking, `clang-tidy`, `ament_lint` linters, URDF and message-schema validation, launch file linting | CI, no execution |
| Unit | Coordinate transforms, kinematics, PID/state-machine logic, parsing, safety-rule predicates | Host machine, no middleware |
| Integration | Multiple nodes via middleware, controller plus fake driver, perception pipeline on recorded data | Host or container, simulated clock |
| Simulation / System | Full stack in a physics simulator running scripted scenarios | Simulator (for example Gazebo) |
| HIL | Real firmware or real controller with simulated plant or sensors | Test bench |
| Field / Acceptance | Real robot, real environment, supervised | Physical site |

#### Layer Selection Flow

```mermaid
flowchart TD
    A["New behavior to verify"] --> B{"Can a type checker or linter catch it?"}
    B -- Yes --> C["Static analysis"]
    B -- No --> D{"Pure logic with no I/O or timing?"}
    D -- Yes --> E["Unit test"]
    D -- No --> F{"Needs several components cooperating?"}
    F -- Yes --> G["Integration test with fakes or simulated middleware"]
    F -- No --> H{"Needs full physics or real hardware?"}
    H -- Yes --> I["Simulation, HIL or field test"]
    H -- No --> G
```

#### Test Doubles for Hardware

Wrap hardware access behind an interface (a hardware abstraction layer) so tests can substitute a **fake** that models the device with simplified dynamics. For devices with significant behavior (motors, grippers, range sensors), fakes are generally more useful than interaction-verifying mocks, because they let integration tests run realistic closed-loop scenarios.

---

### Practical Examples

#### Unit Layer: PID Controller

**Example**

```python
# pid.py
from dataclasses import dataclass, field


@dataclass
class PID:
    kp: float
    ki: float
    kd: float
    output_min: float = float("-inf")
    output_max: float = float("inf")
    _integral: float = field(default=0.0, init=False)
    _prev_error: float | None = field(default=None, init=False)

    def update(self, setpoint: float, measurement: float, dt: float) -> float:
        if dt <= 0:
            raise ValueError("dt must be positive")
        error = setpoint - measurement
        candidate_integral = self._integral + error * dt
        derivative = 0.0 if self._prev_error is None else (error - self._prev_error) / dt
        unclamped = self.kp * error + self.ki * candidate_integral + self.kd * derivative
        output = min(max(unclamped, self.output_min), self.output_max)
        # Conditional integration: only accumulate when output is not saturated
        if unclamped == output:
            self._integral = candidate_integral
        self._prev_error = error
        return output
```

```python
# test_pid.py
import pytest
from pid import PID


def test_proportional_term_only():
    pid = PID(kp=2.0, ki=0.0, kd=0.0)
    assert pid.update(setpoint=10.0, measurement=7.0, dt=0.1) == pytest.approx(6.0)


def test_integral_accumulates_over_time():
    pid = PID(kp=0.0, ki=1.0, kd=0.0)
    pid.update(1.0, 0.0, 0.5)          # integral = 0.5
    assert pid.update(1.0, 0.0, 0.5) == pytest.approx(1.0)  # integral = 1.0


def test_output_clamped_and_no_integral_windup():
    pid = PID(kp=10.0, ki=1.0, kd=0.0, output_min=-1.0, output_max=1.0)
    for _ in range(100):
        assert pid.update(100.0, 0.0, 0.1) == 1.0
    # Saturation ended: no wound-up integral remains
    assert pid.update(0.0, 0.0, 0.1) == pytest.approx(0.0)


def test_rejects_non_positive_dt():
    with pytest.raises(ValueError):
        PID(1.0, 0.0, 0.0).update(1.0, 0.0, 0.0)
```

**Output** (illustrative)



```
test_pid.py ....                                              [100%]
4 passed in 0.02s
```

These tests are deterministic, need no hardware or middleware, and run in milliseconds. This is the pyramid's base layer.

#### Integration Layer: Controller, Fake Motor, and Safety Stop

**Example**

```python
# motion.py
from pid import PID


class FakeMotor:
    """First-order velocity response: v moves toward the command with time constant tau."""

    def __init__(self, tau: float = 0.2):
        self.tau = tau
        self.velocity = 0.0
        self.commands: list[float] = []

    def apply(self, command: float, dt: float) -> None:
        self.commands.append(command)
        self.velocity += (command - self.velocity) * min(dt / self.tau, 1.0)

    def read_velocity(self) -> float:
        return self.velocity


class MotionController:
    def __init__(self, motor, pid: PID):
        self.motor = motor
        self.pid = pid
        self.estop = False

    def step(self, target_velocity: float, dt: float) -> None:
        if self.estop:
            command = 0.0
        else:
            command = self.pid.update(target_velocity, self.motor.read_velocity(), dt)
        self.motor.apply(command, dt)
```

```python
# test_motion_integration.py
import pytest
from pid import PID
from motion import FakeMotor, MotionController

DT = 0.01


def make_controller():
    motor = FakeMotor(tau=0.2)
    pid = PID(kp=1.0, ki=2.0, kd=0.0, output_min=-5.0, output_max=5.0)
    return MotionController(motor, pid), motor


def test_velocity_converges_to_target():
    controller, motor = make_controller()
    for _ in range(int(5.0 / DT)):
        controller.step(target_velocity=1.0, dt=DT)
    assert motor.read_velocity() == pytest.approx(1.0, abs=0.02)


def test_estop_drives_motor_toward_zero():
    controller, motor = make_controller()
    for _ in range(int(2.0 / DT)):
        controller.step(1.0, DT)
    controller.estop = True
    for _ in range(int(2.0 / DT)):
        controller.step(1.0, DT)
    assert motor.read_velocity() < 0.05
    assert motor.commands[-1] == 0.0
```

This test exercises two real components (controller and PID) against a fake plant in closed loop. It catches wiring, sign, and tuning errors that isolated unit tests cannot. It is the trophy's central layer. Convergence behavior depends on the chosen gains and the simplified plant model, so it will differ against a real motor.

#### Integration Layer: ROS 2 Node Test with `launch_testing`

**Example**

```python
# test_talker_integration.py
import time
import unittest

import launch
import launch_ros.actions
import launch_testing
import launch_testing.actions
import pytest
import rclpy
from std_msgs.msg import String


@pytest.mark.launch_test
def generate_test_description():
    talker = launch_ros.actions.Node(
        package="demo_nodes_cpp",
        executable="talker",
    )
    return launch.LaunchDescription([talker, launch_testing.actions.ReadyToTest()])


class TestTalkerPublishes(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        rclpy.init()

    @classmethod
    def tearDownClass(cls):
        rclpy.shutdown()

    def setUp(self):
        self.node = rclpy.create_node("test_listener")

    def tearDown(self):
        self.node.destroy_node()

    def test_messages_arrive_within_timeout(self):
        received = []
        self.node.create_subscription(String, "chatter", received.append, 10)
        deadline = time.time() + 10.0
        while time.time() < deadline and not received:
            rclpy.spin_once(self.node, timeout_sec=0.1)
        self.assertTrue(received, "No message received on 'chatter'")
```

This pattern launches a real node, then subscribes through real middleware. Behavior may vary by ROS 2 distribution, DDS vendor, and system load. Polling against a deadline, rather than a fixed `sleep`, reduces timing flakiness.

#### CI Pipeline Staging

```mermaid
flowchart LR
    P["Commit"] --> S["Static analysis"]
    S --> U["Unit tests"]
    U --> I["Integration tests"]
    I --> SIM["Simulation scenarios"]
    SIM --> HIL["Hardware-in-the-loop"]
    HIL --> F["Field validation"]
```

A sketch of a staged workflow, so cheap checks fail fast before expensive ones run:

```yaml
name: ci
on: [push, pull_request]

jobs:
  static:
    runs-on: ubuntu-22.04
    steps:
      - uses: actions/checkout@v4
      - run: pip install ruff mypy
      - run: ruff check . && mypy src

  unit:
    needs: static
    runs-on: ubuntu-22.04
    steps:
      - uses: actions/checkout@v4
      - run: pip install pytest
      - run: pytest tests/unit -q

  integration:
    needs: unit
    runs-on: ubuntu-22.04
    container: ros:humble
    steps:
      - uses: actions/checkout@v4
      - run: |
          source /opt/ros/humble/setup.bash
          colcon build
          colcon test --event-handlers console_direct+
          colcon test-result --verbose
```

Simulation, HIL, and field stages typically run on dedicated runners or scheduled pipelines because of their cost and hardware requirements. Adjust the container image, ROS distribution, and runner types to your environment.

---

### Metrics and Governance

| Metric | Purpose | Caution |
| --- | --- | --- |
| Test count per layer | Reveals shape (cone, hourglass, pyramid, trophy) | Counts say nothing about test quality |
| Suite wall-clock time per layer | Tracks feedback speed | Watch for creeping slowness |
| Flake rate | Measures trust in the suite | Track per test, quarantine offenders |
| Mutation score | Measures whether tests detect injected faults | Expensive to compute; suited to critical modules |
| Escaped defects by layer of origin | Shows where coverage is missing | Requires disciplined defect tagging |
| Line/branch coverage | Finds untested code | High coverage does not imply meaningful assertions |

---

### Flaky Tests in Robotics

Common sources and mitigations:

- **Wall-clock timing**: use simulated or injectable clocks, or poll for conditions with a deadline rather than a fixed delay.
- **Randomness**: seed all random number generators and log the seed on failure.
- **Middleware discovery latency**: wait for connections (matching publishers and subscribers) before asserting.
- **Simulator real-time factor variance**: assert on simulated time and tolerance bands, not host time.
- **Shared resources**: isolate network domains (for example, distinct ROS domain IDs per test process) to avoid cross-talk between parallel tests.
- **Policy**: quarantine confirmed flaky tests quickly, track them in a backlog, and avoid blanket automatic retries that hide real defects.

---

### Best Practices

- Start with static analysis in CI. It has the lowest cost and catches whole defect classes.
- Put algorithmic and safety-rule logic in pure functions or classes with no I/O so it can be unit-tested directly.
- Hide hardware behind interfaces and prefer fakes with simple dynamics for integration tests.
- Keep E2E, simulation, and HIL suites small and focused on critical scenarios (startup, safe stop, fault recovery, core mission paths).
- Make each defect-detecting failure traceable: name tests by behavior and log inputs, seeds, and timing.
- Review test distribution periodically and adjust to where real defects occur.

### Common Pitfalls

- Treating the pyramid or trophy as a mandate for exact ratios rather than a guide.
- Over-mocking middleware and hardware so tests verify the mocks, not the system.
- Duplicating the same assertions at every layer.
- Running slow simulation or HIL tests on every commit instead of staging them.
- Using fixed `sleep` calls as synchronization.
- Relying on coverage numbers as a proxy for confidence.

**Conclusion**

The Test Pyramid optimizes for speed, isolation, and precise failure localization, and suits logic-dense code such as controllers, estimators, and planners. The Testing Trophy optimizes for confidence per unit of effort, adds static analysis as an explicit layer, and favors integration tests that exercise real wiring. For robotics and automation, a practical strategy blends them: strong static checks, unit tests for control and safety logic, a substantial integration layer using fakes and middleware-level tests, a smaller simulation layer, and a minimal set of HIL and field validations. The exact proportions should follow the system's risk profile and observed defect history.

**Related Topics**

- Test doubles: stubs, fakes, mocks, and spies
- Hardware abstraction layers and dependency injection for testability
- Simulation-based testing and scenario generation
- Hardware-in-the-loop and software-in-the-loop testing
- ROS 2 testing tools (`launch_testing`, `ament` linters, `colcon test`)
- Property-based testing and fuzzing for robot software
- Mutation testing
- Contract and consumer-driven testing
- Flaky test management and quarantine strategies
- Continuous integration pipeline design for embedded and robotic systems
- Testing Honeycomb and Testing Diamond models