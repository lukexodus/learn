## Unit Testing for Robotics Software


### Overview

A **unit test** verifies the behavior of a small, isolated piece of code (a function, class, or node's core logic) with fast, deterministic, automated checks. In Autonomous Mobile Robot (AMR) software, unit tests form the base of the testing pyramid: they run in milliseconds, need no hardware or simulator, and catch logic errors before they reach integration tests, simulation, or the field.

Robotics software poses specific challenges for unit testing:

- **Hardware coupling:** code talks to sensors, motors, and buses that are unavailable in CI.
- **Time dependence:** controllers, filters, and state machines depend on clocks and timing.
- **Nondeterminism:** noisy sensors, asynchronous middleware, and multi-threading produce flaky tests if not controlled.
- **Numerical computation:** floating-point geometry, transforms, and estimation require tolerance-aware assertions.
- **Middleware entanglement:** business logic is often buried inside ROS 2 callbacks and executors.
- **Safety relevance:** faults in logic such as velocity limiting or stop conditions have physical consequences.

Goals of unit testing in this domain:

- **Fast feedback:** run the full unit suite in seconds to minutes on every commit.
- **Regression protection:** lock in behavior of planners, filters, and state machines.
- **Design pressure:** testability drives separation of pure logic from I/O.
- **Documentation:** tests serve as executable specifications of edge-case behavior.
- **Safety evidence:** systematic tests of limit, fault, and boundary logic support safety arguments.

### Testing Pyramid for Robotics

| Level | Scope | Speed | Hardware/Sim | Typical Tools |
| --- | --- | --- | --- | --- |
| Unit | Function or class in isolation | Milliseconds | None | GoogleTest, pytest, Catch2 |
| Component / node | One node with mocked neighbors | Seconds | None or lightweight harness | launch_testing, rclcpp test fixtures |
| Integration | Several nodes together | Seconds to minutes | Middleware only | launch_testing, pytest |
| Simulation | Full stack in a simulator | Minutes | Gazebo, Isaac Sim, Webots | Scenario runners |
| Hardware-in-the-loop / field | Real robot | Minutes to hours | Real | Field test procedures |

A healthy suite has many unit tests, fewer integration tests, and a small number of simulation and field tests. Each level catches a different class of defects, and they complement one another.

```mermaid
flowchart TD
    A[Field and HIL tests: few, slow, high realism] --> B[Simulation scenarios: some]
    B --> C[Integration tests: several]
    C --> D[Component tests: many]
    D --> E[Unit tests: most, fastest, deterministic]
```

### Designing Software for Testability

The single most effective practice is **separating pure logic from middleware and hardware**.

#### Layered Architecture

| Layer | Content | Test Strategy |
| --- | --- | --- |
| Core library | Algorithms, math, state machines with no ROS or I/O dependencies | Plain unit tests |
| Adapter layer | Converts messages and parameters to core types | Small unit tests with fake messages |
| Node layer | Subscriptions, publishers, timers, lifecycle | Component tests with launch_testing |
| Hardware abstraction | Interfaces to drivers | Mocks and fakes in unit tests |

```mermaid
flowchart LR
    NODE[ROS 2 Node: subscriptions, timers] --> ADP[Adapter: msg to domain types]
    ADP --> CORE[Core Logic: pure functions and classes]
    CORE --> HAL[Hardware Interface: abstract]
    HAL -. mock in tests .-> MOCK[Fake / Mock]
    HAL --> DRV[Real Driver]
```

#### Testability Techniques

- **Dependency injection:** pass collaborators (clock, publisher, hardware interface) into constructors instead of creating them internally.
- **Interfaces at boundaries:** define an abstract `MotorDriver` or `RangeSensor` so that tests substitute a fake.
- **Inject the clock:** never call the system clock directly in logic; accept a time source so tests control time.
- **Inject randomness:** accept a seeded random number generator.
- **Pure functions where possible:** functions of inputs to outputs are the easiest to test.
- **Small callbacks:** keep ROS callbacks thin and delegate to testable core functions.
- **Avoid global state and singletons,** which leak state between tests.

### What to Unit Test in an AMR Stack

| Area | Example Test Targets |
| --- | --- |
| Geometry and transforms | Pose composition, angle normalization, quaternion conversion, frame transforms |
| Kinematics | Differential-drive forward and inverse kinematics, wheel-velocity limits |
| Odometry | Integration of wheel encoder ticks, wraparound handling |
| Filtering and estimation | Kalman filter predict/update, complementary filter, outlier rejection |
| Motion control | PID output, anti-windup, velocity/acceleration clamping, stop-on-timeout |
| Local planning | Trajectory scoring, collision checks against costmap cells |
| Global planning | Path search on small grids, unreachable goals, start equals goal |
| Costmap logic | Inflation radius, obstacle marking/clearing, boundary conditions |
| State machines / behavior trees | Transition rules, guard conditions, recovery sequencing |
| Docking logic | Alignment tolerance decisions, retry counting |
| Battery and energy logic | SoC thresholds, hysteresis, charge-request decisions |
| Safety logic | Speed limiting by zone, protective-stop decisions, watchdog expiry |
| Parsing and serialization | Message decoding, CAN frame parsing, checksum validation |
| Fleet-facing logic | Task state transitions, idempotency handling |

Leave to other test levels: real sensor behavior, wireless latency, physical dynamics, and cross-node timing, which unit tests cannot faithfully represent.

### Anatomy of a Good Unit Test

#### Arrange-Act-Assert

1. **Arrange:** construct the object and inputs.
2. **Act:** call the behavior under test.
3. **Assert:** verify outputs and observable side effects.

#### Properties of Good Tests (F.I.R.S.T.)

- **Fast:** milliseconds each.
- **Independent:** no ordering dependence and no shared mutable state.
- **Repeatable:** same result every run, on any machine.
- **Self-validating:** pass or fail without manual inspection.
- **Timely:** written alongside the code.

#### Naming and Structure

Name tests for the behavior and condition: `test_velocity_clamped_when_command_exceeds_limit`, not `test1`. One logical behavior per test keeps failures diagnosable.

### Floating-Point and Numerical Assertions

Exact equality on floating-point results is fragile. Use tolerances.

Absolute and relative tolerance check for computed value $a$ and expected value $b$:

$$|a - b| \le \epsilon_{abs} + \epsilon_{rel}\,|b|$$

Guidelines:

- Choose tolerances from the physical or numerical meaning: sub-millimeter for positions in meters, a small fraction of a degree for angles.
- Compare **angles modulo $2\pi$**. The difference between $\theta_1$ and $\theta_2$ should be wrapped:

$$\Delta\theta = \text{atan2}\big(\sin(\theta_1-\theta_2),\, \cos(\theta_1-\theta_2)\big)$$

- Compare **quaternions** up to sign, since $q$ and $-q$ represent the same rotation, or compare via the rotation angle between them.
- Compare **matrices** element-wise with tolerance, or check properties such as orthonormality ($R^T R = I$, $\det R = 1$).
- Compare **covariances** for symmetry and positive semi-definiteness rather than exact values.

Tools: `pytest.approx`, `numpy.testing.assert_allclose`, GoogleTest `EXPECT_NEAR`, `EXPECT_THAT(..., DoubleNear(...))`, and Eigen's `isApprox`.

### Test Doubles

| Double | Purpose | Example |
| --- | --- | --- |
| Dummy | Fills a parameter, never used | Placeholder logger |
| Stub | Returns canned answers | Range sensor that always returns 1.5 m |
| Fake | Lightweight working implementation | In-memory occupancy grid, simulated motor with first-order response |
| Mock | Verifies interactions | Asserts `stop()` was called exactly once |
| Spy | Records calls for later inspection | Captures published velocity commands |

Prefer **fakes and stubs** for state-based assertions (check outputs) over heavily interaction-based mocks, which couple tests to implementation details.

### Practical Examples

#### Example 1: Pure Geometry Function (Python, pytest)

```python
# core/geometry.py
import math


def normalize_angle(theta: float) -> float:
    """Wrap angle to the interval (-pi, pi]."""
    return math.atan2(math.sin(theta), math.cos(theta))


def diff_drive_twist(v_left: float, v_right: float, track_width: float):
    """Forward kinematics: wheel linear speeds to (v, omega)."""
    if track_width <= 0.0:
        raise ValueError("track_width must be positive")
    v = 0.5 * (v_right + v_left)
    omega = (v_right - v_left) / track_width
    return v, omega
```

```python
# tests/test_geometry.py
import math
import pytest
from core.geometry import normalize_angle, diff_drive_twist


@pytest.mark.parametrize(
    "theta, expected",
    [
        (0.0, 0.0),
        (math.pi / 2, math.pi / 2),
        (3 * math.pi / 2, -math.pi / 2),
        (-3 * math.pi / 2, math.pi / 2),
        (2 * math.pi, 0.0),
    ],
)
def test_normalize_angle_wraps_into_range(theta, expected):
    assert normalize_angle(theta) == pytest.approx(expected, abs=1e-9)


def test_normalize_angle_boundary_is_consistent():
    # +pi and -pi represent the same heading; the result must lie in [-pi, pi]
    result = normalize_angle(math.pi)
    assert abs(result) == pytest.approx(math.pi, abs=1e-9)


def test_diff_drive_straight_line_has_zero_rotation():
    v, omega = diff_drive_twist(0.5, 0.5, track_width=0.4)
    assert v == pytest.approx(0.5)
    assert omega == pytest.approx(0.0)


def test_diff_drive_spin_in_place():
    v, omega = diff_drive_twist(-0.2, 0.2, track_width=0.4)
    assert v == pytest.approx(0.0)
    assert omega == pytest.approx(1.0)


def test_diff_drive_rejects_invalid_track_width():
    with pytest.raises(ValueError):
        diff_drive_twist(0.1, 0.1, track_width=0.0)
```

#### Example 2: PID Controller with Injected Time (Python)

```python
# core/pid.py
class PID:
    def __init__(self, kp, ki, kd, out_min, out_max):
        self.kp, self.ki, self.kd = kp, ki, kd
        self.out_min, self.out_max = out_min, out_max
        self._integral = 0.0
        self._prev_error = None

    def update(self, error: float, dt: float) -> float:
        if dt <= 0.0:
            raise ValueError("dt must be positive")
        derivative = 0.0 if self._prev_error is None else (error - self._prev_error) / dt
        self._prev_error = error

        candidate = self._integral + error * dt
        output = self.kp * error + self.ki * candidate + self.kd * derivative

        # Anti-windup: only accept the integral if the output is not saturated
        if self.out_min <= output <= self.out_max:
            self._integral = candidate
        return max(self.out_min, min(self.out_max, output))
```

```python
# tests/test_pid.py
import pytest
from core.pid import PID


def test_proportional_only_response():
    pid = PID(kp=2.0, ki=0.0, kd=0.0, out_min=-10, out_max=10)
    assert pid.update(error=1.5, dt=0.1) == pytest.approx(3.0)


def test_output_is_clamped_to_limits():
    pid = PID(kp=100.0, ki=0.0, kd=0.0, out_min=-1.0, out_max=1.0)
    assert pid.update(error=5.0, dt=0.1) == 1.0
    assert pid.update(error=-5.0, dt=0.1) == -1.0


def test_integral_does_not_wind_up_during_saturation():
    pid = PID(kp=10.0, ki=1.0, kd=0.0, out_min=-1.0, out_max=1.0)
    for _ in range(1000):
        pid.update(error=5.0, dt=0.1)   # saturated the whole time
    # After the error reverses, the output should leave saturation promptly
    out = pid.update(error=-0.5, dt=0.1)
    assert out < 1.0


def test_rejects_non_positive_dt():
    pid = PID(1.0, 0.0, 0.0, -1, 1)
    with pytest.raises(ValueError):
        pid.update(0.1, dt=0.0)
```

Passing `dt` explicitly, rather than reading the clock inside the controller, makes the tests deterministic.

#### Example 3: Velocity Safety Limiter with a Fake Clock and Timeout (Python)

```python
# core/cmd_limiter.py
from dataclasses import dataclass


@dataclass
class Limits:
    max_v: float
    max_omega: float
    max_accel: float
    cmd_timeout_s: float


class CmdLimiter:
    def __init__(self, limits: Limits, clock):
        self.limits = limits
        self.clock = clock                # callable returning seconds
        self._last_cmd_time = None
        self._v_out = 0.0
        self._omega_out = 0.0
        self._last_update = None

    def set_command(self, v: float, omega: float):
        self._v_cmd, self._omega_cmd = v, omega
        self._last_cmd_time = self.clock()

    def step(self):
        now = self.clock()
        dt = 0.0 if self._last_update is None else now - self._last_update
        self._last_update = now

        stale = (
            self._last_cmd_time is None
            or (now - self._last_cmd_time) > self.limits.cmd_timeout_s
        )
        v_t = 0.0 if stale else max(-self.limits.max_v, min(self.limits.max_v, self._v_cmd))
        w_t = 0.0 if stale else max(-self.limits.max_omega, min(self.limits.max_omega, self._omega_cmd))

        dv = self.limits.max_accel * dt
        self._v_out += max(-dv, min(dv, v_t - self._v_out))
        self._omega_out += max(-dv, min(dv, w_t - self._omega_out))
        return self._v_out, self._omega_out
```

```python
# tests/test_cmd_limiter.py
import pytest
from core.cmd_limiter import CmdLimiter, Limits


class FakeClock:
    def __init__(self):
        self.t = 0.0
    def __call__(self):
        return self.t
    def advance(self, dt):
        self.t += dt


@pytest.fixture
def setup():
    clock = FakeClock()
    lim = CmdLimiter(Limits(max_v=1.0, max_omega=1.5, max_accel=2.0, cmd_timeout_s=0.5), clock)
    return clock, lim


def test_speed_is_clamped_to_maximum(setup):
    clock, lim = setup
    lim.set_command(5.0, 0.0)
    lim.step()                       # initialize timing
    for _ in range(100):
        clock.advance(0.1)
        lim.set_command(5.0, 0.0)    # keep the command fresh
        v, _ = lim.step()
    assert v == pytest.approx(1.0)


def test_acceleration_is_rate_limited(setup):
    clock, lim = setup
    lim.set_command(1.0, 0.0)
    lim.step()
    clock.advance(0.1)
    lim.set_command(1.0, 0.0)
    v, _ = lim.step()
    assert v == pytest.approx(0.2)   # max_accel * dt


def test_stale_command_decays_to_zero(setup):
    clock, lim = setup
    lim.set_command(1.0, 0.0)
    lim.step()
    for _ in range(20):
        clock.advance(0.1)
        lim.set_command(1.0, 0.0)
        lim.step()
    # Stop sending commands and let the timeout expire
    for _ in range(30):
        clock.advance(0.1)
        v, _ = lim.step()
    assert v == pytest.approx(0.0, abs=1e-9)
```

The fake clock removes real waiting, so a timeout scenario that lasts seconds of simulated time runs in microseconds.

#### Example 4: C++ Unit Test with GoogleTest (Plain Core Class)

```cpp
// include/core/odometry.hpp
#pragma once
#include <cmath>

struct Pose2D { double x{0.0}, y{0.0}, theta{0.0}; };

class DiffDriveOdometry {
 public:
  DiffDriveOdometry(double wheel_radius, double track_width, int ticks_per_rev)
      : r_(wheel_radius), b_(track_width), tpr_(ticks_per_rev) {}

  void update(long left_ticks, long right_ticks) {
    const double k = 2.0 * M_PI * r_ / tpr_;
    const double dl = (left_ticks - prev_l_) * k;
    const double dr = (right_ticks - prev_r_) * k;
    prev_l_ = left_ticks;
    prev_r_ = right_ticks;

    const double ds = 0.5 * (dl + dr);
    const double dth = (dr - dl) / b_;
    pose_.x += ds * std::cos(pose_.theta + 0.5 * dth);
    pose_.y += ds * std::sin(pose_.theta + 0.5 * dth);
    pose_.theta += dth;
  }

  const Pose2D& pose() const { return pose_; }

 private:
  double r_, b_;
  int tpr_;
  long prev_l_{0}, prev_r_{0};
  Pose2D pose_;
};
```

```cpp
// test/test_odometry.cpp
#include <gtest/gtest.h>
#include "core/odometry.hpp"

TEST(DiffDriveOdometry, StraightMotionAdvancesAlongX) {
  DiffDriveOdometry odom(0.1, 0.4, 1000);
  odom.update(1000, 1000);  // one full wheel revolution each
  const double expected = 2.0 * M_PI * 0.1;
  EXPECT_NEAR(odom.pose().x, expected, 1e-9);
  EXPECT_NEAR(odom.pose().y, 0.0, 1e-9);
  EXPECT_NEAR(odom.pose().theta, 0.0, 1e-9);
}

TEST(DiffDriveOdometry, SpinInPlaceChangesHeadingOnly) {
  DiffDriveOdometry odom(0.1, 0.4, 1000);
  odom.update(-500, 500);
  EXPECT_NEAR(odom.pose().x, 0.0, 1e-9);
  EXPECT_NEAR(odom.pose().y, 0.0, 1e-9);
  const double expected_theta = (2.0 * M_PI * 0.1 * 0.5 * 2.0) / 0.4;
  EXPECT_NEAR(odom.pose().theta, expected_theta, 1e-9);
}

TEST(DiffDriveOdometry, NoTickChangeMeansNoMotion) {
  DiffDriveOdometry odom(0.1, 0.4, 1000);
  odom.update(0, 0);
  EXPECT_DOUBLE_EQ(odom.pose().x, 0.0);
  EXPECT_DOUBLE_EQ(odom.pose().y, 0.0);
}
```

#### Example 5: State Machine Transitions (Python)

```python
# core/dock_fsm.py
from enum import Enum, auto


class S(Enum):
    IDLE = auto()
    APPROACH = auto()
    CHARGING = auto()
    RECOVERY = auto()
    FAULT = auto()


class DockFSM:
    def __init__(self, max_retries=2):
        self.state = S.IDLE
        self.retries = 0
        self.max_retries = max_retries

    def on_event(self, event: str):
        if self.state is S.IDLE and event == "charge_requested":
            self.state = S.APPROACH
        elif self.state is S.APPROACH and event == "contact_ok":
            self.state = S.CHARGING
            self.retries = 0
        elif self.state is S.APPROACH and event == "dock_failed":
            self.state = S.RECOVERY
        elif self.state is S.RECOVERY:
            self.retries += 1
            self.state = S.APPROACH if self.retries <= self.max_retries else S.FAULT
        elif self.state is S.CHARGING and event == "charge_done":
            self.state = S.IDLE
```

```python
# tests/test_dock_fsm.py
from core.dock_fsm import DockFSM, S


def test_successful_docking_path():
    fsm = DockFSM()
    fsm.on_event("charge_requested")
    fsm.on_event("contact_ok")
    assert fsm.state is S.CHARGING


def test_retry_then_success():
    fsm = DockFSM(max_retries=2)
    fsm.on_event("charge_requested")
    fsm.on_event("dock_failed")
    fsm.on_event("tick")             # recovery step, retry 1
    assert fsm.state is S.APPROACH
    fsm.on_event("contact_ok")
    assert fsm.state is S.CHARGING


def test_retries_exhausted_leads_to_fault():
    fsm = DockFSM(max_retries=1)
    fsm.on_event("charge_requested")
    for _ in range(3):
        fsm.on_event("dock_failed")
        fsm.on_event("tick")
    assert fsm.state is S.FAULT


def test_unknown_event_is_ignored_in_idle():
    fsm = DockFSM()
    fsm.on_event("garbage")
    assert fsm.state is S.IDLE
```

### Testing ROS 2 Code

#### Separate Concerns First

Unit-test the core library directly. Where a node's own behavior is under test, use one of these approaches.

| Approach | Use For | Notes |
| --- | --- | --- |
| Plain unit tests on core classes | Most logic | No ROS runtime needed |
| `rclcpp` / `rclpy` test with a real node and spinning | Parameter handling, subscription-to-publication wiring | Slower; uses the middleware; isolate with unique `ROS_DOMAIN_ID` |
| `launch_testing` (`launch_testing_ament_cmake`, `launch_testing_ros`) | Multi-process node tests, startup/shutdown, output checks | Component-level rather than pure unit tests |
| Mock publisher/subscriber via injected interfaces | Node logic without DDS | Requires an abstraction layer |

Exact APIs, macros, and package names vary between ROS 2 distributions, so consult the documentation for the installed distribution.

#### Package Layout and Build Integration (ament)

```plaintext
my_robot_core/
├── include/my_robot_core/        # Pure C++ logic
├── src/
├── test/
│   ├── test_odometry.cpp         # GoogleTest
│   └── test_geometry.py          # pytest
├── CMakeLists.txt
└── package.xml
```

```cmake
# CMakeLists.txt (excerpt)
if(BUILD_TESTING)
  find_package(ament_cmake_gtest REQUIRED)
  find_package(ament_lint_auto REQUIRED)
  ament_lint_auto_find_test_dependencies()

  ament_add_gtest(test_odometry test/test_odometry.cpp)
  target_link_libraries(test_odometry ${PROJECT_NAME}_core)
endif()
```

```bash
# Build and run tests
colcon build --packages-select my_robot_core
colcon test --packages-select my_robot_core
colcon test-result --verbose
```

Include `ament_cmake_gtest` and `ament_lint_auto` as `<test_depend>` entries in `package.xml`.

#### Example: Testing a Node's Wiring with a Spinning Executor (Python, rclpy)

```python
import time
import pytest
import rclpy
from geometry_msgs.msg import Twist
from my_robot_core.cmd_limiter_node import CmdLimiterNode


@pytest.fixture(scope="module")
def ros_context():
    rclpy.init()
    yield
    rclpy.shutdown()


def spin_until(executor, predicate, timeout=2.0):
    end = time.monotonic() + timeout
    while time.monotonic() < end:
        executor.spin_once(timeout_sec=0.05)
        if predicate():
            return True
    return False


def test_node_publishes_clamped_velocity(ros_context):
    node = CmdLimiterNode()
    probe = rclpy.create_node("probe")
    received = []
    probe.create_subscription(Twist, "cmd_vel_safe", received.append, 10)
    pub = probe.create_publisher(Twist, "cmd_vel_raw", 10)

    executor = rclpy.executors.SingleThreadedExecutor()
    executor.add_node(node)
    executor.add_node(probe)

    msg = Twist()
    msg.linear.x = 10.0                 # far above the limit
    pub.publish(msg)

    assert spin_until(executor, lambda: len(received) > 0)
    assert received[-1].linear.x <= node.max_v + 1e-6

    node.destroy_node()
    probe.destroy_node()
```

Use bounded waits with timeouts instead of fixed `sleep` calls, and clean up nodes to avoid cross-test contamination. Tests that require discovery over DDS can be timing sensitive, so keep them few and separate from the fast unit suite.

### Testing Time-Dependent Code

- **Inject a clock interface.** In ROS 2, use the node's clock and, where relevant, `use_sim_time` so tests drive time through `/clock`.
- **Advance time manually** in tests rather than sleeping.
- **Test timer-driven logic** by calling the tick function directly with controlled time.
- **Watchdog and timeout tests:** verify behavior just before, at, and just after the threshold (boundary testing).

### Testing Stochastic and Estimation Code

- **Seed the RNG** so runs repeat exactly.
- **Test statistical properties with generous tolerances,** for example that a filter's mean error over many synthetic samples stays below a bound. Statistical tests can still flake at tight bounds, so choose thresholds with margin.
- **Use known-answer tests:** for a Kalman filter, a noise-free linear system with known dynamics should track exactly.
- **Check invariants:** covariance stays symmetric positive semi-definite, particle weights sum to one, probabilities lie in $[0,1]$.
- **Consistency check:** the normalized estimation error squared (NEES) should average near the state dimension for a consistent filter:

$$\text{NEES}_k = (x_k - \hat{x}_k)^T P_k^{-1} (x_k - \hat{x}_k)$$

Run this over many seeded synthetic trials as a statistical regression test.

### Property-Based and Parametrized Testing

**Parametrized tests** run one test body over a table of inputs (`pytest.mark.parametrize`, GoogleTest `TEST_P`).

**Property-based testing** generates many random inputs and checks invariants. Example tool: `hypothesis` for Python.

```python
from hypothesis import given, strategies as st
import math
from core.geometry import normalize_angle


@given(st.floats(min_value=-1e6, max_value=1e6, allow_nan=False, allow_infinity=False))
def test_normalize_angle_output_in_range(theta):
    out = normalize_angle(theta)
    assert -math.pi - 1e-9 <= out <= math.pi + 1e-9


@given(st.floats(min_value=-100, max_value=100, allow_nan=False, allow_infinity=False))
def test_normalize_angle_preserves_sin_cos(theta):
    out = normalize_angle(theta)
    assert math.isclose(math.sin(out), math.sin(theta), abs_tol=1e-9)
    assert math.isclose(math.cos(out), math.cos(theta), abs_tol=1e-9)
```

Useful properties in robotics:

- Transform composed with its inverse gives the identity.
- Path length is non-negative and at least the straight-line distance between endpoints.
- A planner's returned path never passes through occupied cells.
- Velocity limiter output magnitude never exceeds its configured maximum.
- Serialization followed by deserialization returns the original message.

Hypothesis and similar tools also shrink failing inputs to minimal counterexamples, which speeds debugging.

### Edge Cases and Fault Inputs

Systematically test the inputs that field conditions produce.

| Category | Cases |
| --- | --- |
| Numeric | Zero, negative, very large, NaN, infinity, denormals |
| Sensor data | Empty scan, all-max-range scan, single-point scan, out-of-order timestamps, duplicate messages |
| Geometry | Coincident points, collinear points, zero-length segments, start equals goal |
| Timing | Zero or negative `dt`, very large `dt` after a stall, timestamp regression |
| State | Repeated events, events in the wrong state, reentrancy |
| Configuration | Missing parameters, out-of-range values, inconsistent combinations |
| Communication | Truncated frames, bad checksums, oversized payloads, unexpected message IDs |
| Resource | Empty containers, maximum queue sizes |

Robust code either handles these cases explicitly or rejects them with a clear, tested error. For safety-relevant functions, a NaN input should fail toward the safe state (for example, zero velocity), and a unit test should assert that behavior.

### Test Data and Fixtures

- **Small hand-built fixtures:** tiny grids (for example 5x5 occupancy maps) make expected paths easy to reason about.
- **Recorded data for regression:** short excerpts of rosbag or MCAP recordings, checked in (with size limits) or stored in artifact storage. These bridge unit and integration testing.
- **Golden files:** store expected outputs and compare, with tolerance for numeric fields. Update deliberately and review diffs.
- **Synthetic generators:** produce scans, images, or trajectories with known ground truth.
- **Shared fixtures:** use `pytest` fixtures or GoogleTest fixtures for common setup, and avoid hidden coupling between tests.

Keep test data deterministic and version-controlled. Avoid large binary blobs in the main repository, and use LFS or artifact storage where needed.

### Coverage and Quality Metrics

| Metric | Meaning | Notes |
| --- | --- | --- |
| Line / statement coverage | Fraction of lines executed | Easy to measure; weak on its own |
| Branch coverage | Fraction of decision outcomes exercised | Better indicator for logic-heavy code |
| MC/DC | Each condition independently affects the decision outcome | Used in some safety-critical domains; check whether your safety standard requires it |
| Mutation score | Fraction of injected code changes ("mutants") caught by tests | Measures test strength rather than execution |

Tools: `gcov`/`lcov` and `gcovr` for C++, `coverage.py` and `pytest-cov` for Python, and `mutmut` (Python) or `mull` (C++) for mutation testing.

Coverage percentage is a diagnostic, not a goal. High coverage with weak assertions gives false confidence. Focus coverage effort on safety-relevant and high-complexity code, and use mutation testing periodically to check assertion quality. [Inference] Teams commonly set project-level thresholds (for example 70-90% line coverage for core libraries), but the appropriate level depends on risk and code type.

### Sanitizers and Static Analysis Alongside Unit Tests

Run the unit suite under additional tooling to catch defects that assertions miss:

- **AddressSanitizer (ASan):** memory errors such as use-after-free and buffer overflow.
- **UndefinedBehaviorSanitizer (UBSan):** signed overflow, invalid casts, and similar undefined behavior.
- **ThreadSanitizer (TSan):** data races in multi-threaded code.
- **Valgrind:** memory and leak checking (slower).
- **Static analysis:** `clang-tidy`, `cppcheck`, `ruff`/`flake8`, `mypy` for type checking.
- **ROS 2 lint tests:** `ament_lint_auto` with `ament_cpplint`, `ament_uncrustify`, `ament_flake8`, and copyright checks.

Sanitizer builds are typically run as a separate CI job because of the performance cost.

### Continuous Integration

```mermaid
flowchart LR
    C[Commit / Pull Request] --> L[Lint and static analysis]
    L --> B[Build in clean container]
    B --> U[Unit tests: fast, deterministic]
    U --> S[Sanitizer builds: ASan, UBSan, TSan]
    S --> K[Coverage and quality gates]
    K --> I[Component and integration tests]
    I --> R[Report and merge decision]
```

Practices:

- **Run unit tests on every push** and block merges on failure.
- **Use pinned container images** with fixed ROS 2 distribution and dependency versions for reproducibility.
- **Cache builds** (`ccache`, colcon caches) to keep feedback fast.
- **Test on the target architecture** (x86-64 and aarch64), using emulation or native runners, because floating-point behavior and performance can differ.
- **Track flaky tests:** quarantine, fix, and never normalize retry-until-green for unit tests.
- **Time budget:** keep the unit suite within a few minutes so developers run it locally.
- **Publish results** in a standard format (JUnit XML) for dashboards.

Example GitHub Actions job (illustrative):

```yaml
name: unit-tests
on: [push, pull_request]
jobs:
  test:
    runs-on: ubuntu-24.04
    container: ros:jazzy
    steps:
      - uses: actions/checkout@v4
      - name: Install dependencies
        run: |
          apt-get update
          rosdep update
          rosdep install --from-paths . --ignore-src -y
      - name: Build
        run: |
          . /opt/ros/jazzy/setup.sh
          colcon build --cmake-args -DCMAKE_BUILD_TYPE=Debug
      - name: Test
        run: |
          . /opt/ros/jazzy/setup.sh
          colcon test --return-code-on-test-failure
          colcon test-result --verbose
```

Image tags, distribution names, and action versions change over time, so verify current values.

### Unit Testing and Functional Safety

Unit tests contribute evidence for safety arguments but do not by themselves establish compliance.

- Standards for safety-related software and control systems (for example, ISO 13849, IEC 61508, ISO 3691-4 for driverless industrial trucks) prescribe verification activities. Confirm which apply to the product and market.
- **Requirements traceability:** link each safety requirement to the unit tests that verify it, with identifiers in test names or metadata.
- **Boundary and fault-injection tests** for limiters, watchdogs, and stop logic are especially valuable.
- **Independence:** for higher integrity levels, standards may require independent verification. Check the applicable requirements.
- **Tool qualification:** in regulated contexts, test and coverage tools may need qualification or justification.
- **Determinism of the tests themselves:** flaky safety tests undermine their evidential value.

Unit tests complement, but do not replace, hazard analysis, integration testing, simulation, and physical validation.

### Common Pitfalls

| Pitfall | Consequence | Prevention |
| --- | --- | --- |
| Business logic embedded in ROS callbacks | Hard to test without middleware | Extract logic into core classes |
| Reading the wall clock inside logic | Nondeterministic, slow tests | Inject a clock |
| Exact floating-point equality | Spurious failures across platforms | Use tolerances and angle-aware comparison |
| `sleep`-based synchronization | Slow and flaky tests | Bounded waits on conditions, or direct calls |
| Shared global state | Order-dependent failures | Fresh fixtures per test, no singletons |
| Over-mocking | Tests pass while real behavior breaks; brittle to refactoring | Prefer fakes and state-based assertions |
| Testing implementation details | Tests break on harmless refactors | Assert observable behavior |
| Ignoring the failure paths | Untested fault handling | Add boundary, NaN, and timeout cases |
| Chasing coverage numbers | Weak assertions, false confidence | Review assertion quality, use mutation testing |
| Unseeded randomness | Irreproducible failures | Seed RNGs and log the seed |
| DDS discovery in unit tests | Slow, flaky | Keep middleware tests separate and few, isolate domain IDs |
| Large recorded datasets in the unit tier | Slow suite | Move to integration tier; use small excerpts |

### Diagram: Unit Test Scope in the Robotics Stack

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 660 360" width="660" height="360" font-family="sans-serif" font-size="12">
<title>Unit test scope in the robotics stack (svg_diagram)</title>
<rect x="0" y="0" width="660" height="360" fill="#ffffff" stroke="#cccccc" />
<text x="330" y="24" text-anchor="middle" font-weight="bold">Unit Test Scope in the Robotics Stack (svg_diagram)</text>
<rect x="40" y="50" width="580" height="50" fill="#f5f5f5" stroke="#666666" />
<text x="330" y="72" text-anchor="middle" font-weight="bold">Real Hardware and Environment</text>
<text x="330" y="90" text-anchor="middle">Sensors | Motors | Network | Floor and obstacles (not in unit scope)</text>
<rect x="40" y="115" width="580" height="50" fill="#fff4e5" stroke="#ff7f0e" />
<text x="330" y="137" text-anchor="middle" font-weight="bold">Drivers and Hardware Interface</text>
<text x="330" y="155" text-anchor="middle">Replaced by fakes and stubs in unit tests</text>
<rect x="40" y="180" width="580" height="50" fill="#f3e8fa" stroke="#9467bd" />
<text x="330" y="202" text-anchor="middle" font-weight="bold">ROS 2 Node Layer</text>
<text x="330" y="220" text-anchor="middle">Thin callbacks; covered by component tests</text>
<rect x="40" y="245" width="580" height="100" fill="#eaf6ea" stroke="#2ca02c" stroke-width="2" />
<text x="330" y="267" text-anchor="middle" font-weight="bold">Core Logic: PRIMARY UNIT TEST TARGET</text>
<text x="330" y="290" text-anchor="middle">Geometry | Kinematics | Filters | Controllers | Planners</text>
<text x="330" y="310" text-anchor="middle">State machines | Limiters | Parsers | Battery logic</text>
<text x="330" y="330" text-anchor="middle">Injected clock, seeded RNG, no I/O</text>
</svg>

### Key Points

- Design for testability: isolate pure logic from ROS and hardware, and inject clocks, randomness, and hardware interfaces.
- Test behavior with tolerance-aware assertions, including angle wrapping and quaternion sign equivalence.
- Cover boundaries, fault inputs, timeouts, and NaN handling, especially in safety-relevant code such as velocity limiters and watchdogs.
- Use fakes and stubs for state-based assertions, and reserve mocks for verifying critical interactions.
- Combine parametrized, property-based, and known-answer tests for numerical and estimation code.
- Run tests in CI on every change, with sanitizers, static analysis, and pinned environments, and treat flaky tests as defects.
- Use coverage as a diagnostic and mutation testing to assess assertion strength.
- Unit tests provide evidence for safety arguments but must be complemented by integration, simulation, and physical validation. Tool versions, APIs, and behavior vary by ROS 2 distribution and platform, so verify against the installed environment.

### Conclusion

Unit testing gives robotics teams fast, deterministic protection against logic regressions. Its effectiveness rests on architecture: when geometry, control, planning, and state-machine logic live in middleware-free core libraries with injected time and hardware interfaces, they can be tested exhaustively in milliseconds. Numerical care (tolerances, angle and rotation equivalence), systematic edge-case and fault-input coverage, property-based testing, and sanitizer-backed CI runs raise confidence further. Unit tests do not replace higher-level validation of sensor behavior, timing across nodes, or physical dynamics, and they should be positioned as the base of a layered strategy that includes component, integration, simulation, and field testing.

### Related Topics

- Component and integration testing with `launch_testing`
- Simulation-based scenario testing (Gazebo, Isaac Sim, Webots)
- Hardware-in-the-loop testing for motor control and safety I/O
- Property-based testing with Hypothesis for robotics invariants
- Mutation testing for controllers and planners
- Rosbag and MCAP replay for regression testing
- Sanitizers, static analysis, and CI pipeline hardening
- Functional-safety verification and requirements traceability
- Test-driven development for state machines and behavior trees
- Statistical validation of state estimators (NEES/NIS consistency tests)