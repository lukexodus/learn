## Testing with launch_testing, GoogleTest, and pytest


### Overview

ROS 2 systems combine compiled C++ nodes, Python nodes, launch files, and inter-process communication. No single test tool covers all of these layers. The ROS 2 ecosystem therefore uses three complementary tools:

- **GoogleTest (gtest/gmock)**: The C++ unit and component testing framework, integrated through `ament_cmake_gtest` and `ament_cmake_gmock`.
- **pytest**: The Python testing framework, integrated through `ament_cmake_pytest` (for CMake packages) and `ament_python` packages with `setup.py` / `setup.cfg`.
- **launch_testing**: A framework that starts a ROS 2 launch description inside a test, runs assertions while the processes are alive (active tests), and then verifies exit codes and output after shutdown (post-shutdown tests). It is available as a `unittest`-style API and has a pytest integration plugin (`launch_testing` / `launch_pytest`, distribution-dependent).

> Package names, CMake macro signatures, and plugin behavior vary by ROS 2 distribution and tool versions. Verify against the documentation of the distribution you target.

#### The Testing Pyramid for Robotics

```mermaid
flowchart TB
    subgraph L3[Integration / System - launch_testing]
        T3[Multiple processes, real middleware, launch files, lifecycle, parameters]
    end
    subgraph L2[Component - GoogleTest + rclcpp, pytest + rclpy]
        T2[Single node in a test process, mocked or real publishers and subscribers]
    end
    subgraph L1[Unit - GoogleTest / gmock, pytest]
        T1[Pure logic: filters, state machines, kinematics, parsers]
    end
    L1 --> L2 --> L3
```

| Layer | Typical tool | Speed | Determinism | What it catches |
| --- | --- | --- | --- | --- |
| Unit | GoogleTest, pytest | Milliseconds | High | Algorithm bugs, edge cases |
| Component | GoogleTest + `rclcpp`, pytest + `rclpy` | Tens to hundreds of ms | Medium to high | Node interface, parameter handling, callbacks |
| System | launch_testing | Seconds | Lower (timing, discovery) | Launch wiring, QoS mismatches, startup order, shutdown behavior |

**Key Points**

- Push as much logic as possible into ROS-independent libraries so it can be tested at the unit layer without middleware.
- Reserve launch_testing for behaviors that only exist when processes interact (remapping, namespaces, QoS compatibility, lifecycle transitions).
- Tests that depend on discovery or timing are inherently more fragile and must be written with timeouts, retries, and isolation (see Isolation and Flakiness).

---

### Test Discovery and the ament Workflow

Tests in ROS 2 are registered with the build system and executed by `colcon test`, which aggregates results.

```bash
colcon build --packages-select my_robot_pkg
colcon test --packages-select my_robot_pkg --event-handlers console_direct+
colcon test-result --verbose           # summarize pass/fail per test target
colcon test --packages-select my_robot_pkg --ctest-args -R my_test_name   # run a subset
colcon test --pytest-args -k "test_filter and not slow" -x                # pytest filters
```

`ament_cmake` packages register tests via `BUILD_TESTING` blocks. Each registered test becomes a CTest target, and `colcon` interprets XML result files (JUnit-style) for reporting.

#### Refresher: ament Lint Tests

The `ament_lint_auto` / `ament_lint_common` packages register linters (copyright, cppcheck, cpplint, uncrustify, flake8, pep257, xmllint) as tests. They are run alongside functional tests and often fail CI first, so keep them enabled but consider the rule exclusions below.

```cmake
if(BUILD_TESTING)
  find_package(ament_lint_auto REQUIRED)
  # Optional: skip checks you intentionally do not enforce
  set(ament_cmake_copyright_FOUND TRUE)
  set(ament_cmake_cpplint_FOUND TRUE)
  ament_lint_auto_find_test_dependencies()
endif()
```

---

### GoogleTest for C++ Nodes and Libraries

#### Package Setup

**package.xml**

```xml
<test_depend>ament_cmake_gtest</test_depend>
<test_depend>ament_cmake_gmock</test_depend>
<test_depend>ament_lint_auto</test_depend>
<test_depend>ament_lint_common</test_depend>
<test_depend>launch_testing_ament_cmake</test_depend>
<test_depend>std_msgs</test_depend>
```

**CMakeLists.txt**

```cmake
cmake_minimum_required(VERSION 3.8)
project(my_robot_pkg)

find_package(ament_cmake REQUIRED)
find_package(rclcpp REQUIRED)
find_package(std_msgs REQUIRED)

add_library(filter_lib src/low_pass_filter.cpp)
target_include_directories(filter_lib PUBLIC
  $<BUILD_INTERFACE:${CMAKE_CURRENT_SOURCE_DIR}/include>
  $<INSTALL_INTERFACE:include>)

add_library(controller_node_lib src/controller_node.cpp)
target_link_libraries(controller_node_lib PUBLIC filter_lib)
ament_target_dependencies(controller_node_lib PUBLIC rclcpp std_msgs)

if(BUILD_TESTING)
  find_package(ament_cmake_gtest REQUIRED)
  find_package(ament_cmake_gmock REQUIRED)

  # Pure unit test: no ROS runtime needed
  ament_add_gtest(test_filter test/test_filter.cpp)
  target_link_libraries(test_filter filter_lib)

  # Component test: needs rclcpp
  ament_add_gtest(test_controller_node test/test_controller_node.cpp
    TIMEOUT 60)
  target_link_libraries(test_controller_node controller_node_lib)
  ament_target_dependencies(test_controller_node rclcpp std_msgs)

  # gmock-based test
  ament_add_gmock(test_with_mocks test/test_with_mocks.cpp)
  target_link_libraries(test_with_mocks filter_lib)
endif()

ament_package()
```

`ament_add_gtest` supplies a default `main` through `gtest_main` unless you pass `SKIP_TEST`, `SKIP_LINKING_MAIN_LIBRARIES`, or provide your own `main`. Custom `main` functions are required when you need to call `rclcpp::init` once for the whole process.

#### Unit Test: Pure Logic

**Example**: Testing a first-order low-pass filter implementing

$$y_k = \alpha\, x_k + (1-\alpha)\, y_{k-1}, \qquad 0 < \alpha \le 1$$

```cpp
// include/my_robot_pkg/low_pass_filter.hpp
#pragma once
#include <stdexcept>

namespace my_robot_pkg {

class LowPassFilter {
public:
  explicit LowPassFilter(double alpha) : alpha_(alpha) {
    if (alpha <= 0.0 || alpha > 1.0) {
      throw std::invalid_argument("alpha must be in (0, 1]");
    }
  }
  double update(double x) {
    y_ = initialized_ ? alpha_ * x + (1.0 - alpha_) * y_ : x;
    initialized_ = true;
    return y_;
  }
  void reset() { initialized_ = false; }

private:
  double alpha_;
  double y_{0.0};
  bool initialized_{false};
};

}  // namespace my_robot_pkg
```

```cpp
// test/test_filter.cpp
#include <gtest/gtest.h>
#include <cmath>
#include "my_robot_pkg/low_pass_filter.hpp"

using my_robot_pkg::LowPassFilter;

TEST(LowPassFilterTest, FirstSampleIsPassedThrough) {
  LowPassFilter f(0.2);
  EXPECT_DOUBLE_EQ(f.update(5.0), 5.0);
}

TEST(LowPassFilterTest, ConvergesToConstantInput) {
  LowPassFilter f(0.5);
  f.update(0.0);
  double y = 0.0;
  for (int i = 0; i < 50; ++i) {
    y = f.update(10.0);
  }
  EXPECT_NEAR(y, 10.0, 1e-6);
}

TEST(LowPassFilterTest, RejectsInvalidAlpha) {
  EXPECT_THROW(LowPassFilter(0.0), std::invalid_argument);
  EXPECT_THROW(LowPassFilter(1.5), std::invalid_argument);
  EXPECT_NO_THROW(LowPassFilter(1.0));
}

// Parameterized test across several alphas
class FilterStepResponse : public ::testing::TestWithParam<double> {};

TEST_P(FilterStepResponse, MonotonicallyApproachesTarget) {
  LowPassFilter f(GetParam());
  f.update(0.0);
  double prev = 0.0;
  for (int i = 0; i < 20; ++i) {
    const double y = f.update(1.0);
    EXPECT_GE(y, prev);
    EXPECT_LE(y, 1.0 + 1e-12);
    prev = y;
  }
}

INSTANTIATE_TEST_SUITE_P(Alphas, FilterStepResponse,
                         ::testing::Values(0.05, 0.25, 0.5, 1.0));
```

**Key Points**

- Use `EXPECT_*` (non-fatal) by default and `ASSERT_*` (fatal) when later lines would dereference or index invalid state.
- Use `EXPECT_NEAR` or `EXPECT_DOUBLE_EQ` for floating-point comparisons, never `EXPECT_EQ`.
- Parameterized tests (`TEST_P`) reduce duplication for numeric sweeps.

#### Component Test: Node with Publisher and Subscriber

A component test creates the node under test and a lightweight "probe" node inside the same process, then spins an executor until an expected message arrives or a timeout elapses.

```cpp
// test/test_controller_node.cpp
#include <gtest/gtest.h>

#include <chrono>
#include <memory>
#include <optional>

#include "rclcpp/rclcpp.hpp"
#include "std_msgs/msg/float64.hpp"
#include "my_robot_pkg/controller_node.hpp"

using namespace std::chrono_literals;

class ControllerNodeTest : public ::testing::Test {
protected:
  static void SetUpTestSuite() {
    if (!rclcpp::ok()) {
      rclcpp::init(0, nullptr);
    }
  }
  static void TearDownTestSuite() { rclcpp::shutdown(); }

  void SetUp() override {
    node_ = std::make_shared<my_robot_pkg::ControllerNode>(
      rclcpp::NodeOptions().append_parameter_override("gain", 2.0));
    probe_ = std::make_shared<rclcpp::Node>("probe");

    pub_ = probe_->create_publisher<std_msgs::msg::Float64>("input", 10);
    sub_ = probe_->create_subscription<std_msgs::msg::Float64>(
      "output", 10,
      [this](std_msgs::msg::Float64::SharedPtr msg) { last_ = msg->data; });

    executor_.add_node(node_);
    executor_.add_node(probe_);
  }

  void TearDown() override {
    executor_.remove_node(node_);
    executor_.remove_node(probe_);
  }

  // Spin until predicate is true or timeout expires
  template <typename Pred>
  bool spin_until(Pred pred, std::chrono::milliseconds timeout) {
    const auto deadline = std::chrono::steady_clock::now() + timeout;
    while (std::chrono::steady_clock::now() < deadline) {
      executor_.spin_some(10ms);
      if (pred()) {
        return true;
      }
    }
    return pred();
  }

  std::shared_ptr<my_robot_pkg::ControllerNode> node_;
  std::shared_ptr<rclcpp::Node> probe_;
  rclcpp::Publisher<std_msgs::msg::Float64>::SharedPtr pub_;
  rclcpp::Subscription<std_msgs::msg::Float64>::SharedPtr sub_;
  rclcpp::executors::SingleThreadedExecutor executor_;
  std::optional<double> last_;
};

TEST_F(ControllerNodeTest, AppliesGainToInput) {
  // Wait for the endpoints to match before publishing
  ASSERT_TRUE(spin_until(
    [&] { return pub_->get_subscription_count() > 0 && sub_->get_publisher_count() > 0; },
    5s));

  std_msgs::msg::Float64 msg;
  msg.data = 3.0;
  pub_->publish(msg);

  ASSERT_TRUE(spin_until([&] { return last_.has_value(); }, 5s));
  EXPECT_NEAR(*last_, 6.0, 1e-9);
}
```

**Key Points**

- **Wait for matching** (`get_subscription_count`, `get_publisher_count`) before publishing; otherwise a message may be sent before discovery completes and is lost under volatile QoS.
- Use a bounded `spin_until` helper instead of `sleep`. Fixed sleeps create slow and flaky tests.
- Initialize `rclcpp` once per test suite. Calling `rclcpp::init` repeatedly in the same process is not supported across all versions.
- Using `std::shared_ptr` from `SetUp` and releasing it in `TearDown` avoids node name collisions between tests.

#### Mocking with GoogleMock

Dependency injection through an interface makes hardware interaction mockable.

```cpp
// include/my_robot_pkg/motor_driver.hpp
#pragma once
class MotorDriver {
public:
  virtual ~MotorDriver() = default;
  virtual bool set_velocity(double rad_s) = 0;
  virtual double read_encoder() = 0;
};

// include/my_robot_pkg/safety_supervisor.hpp
#pragma once
#include <memory>
#include "my_robot_pkg/motor_driver.hpp"

class SafetySupervisor {
public:
  SafetySupervisor(std::shared_ptr<MotorDriver> drv, double max_rad_s)
  : drv_(std::move(drv)), max_(max_rad_s) {}

  bool command(double rad_s) {
    const double clamped = rad_s > max_ ? max_ : (rad_s < -max_ ? -max_ : rad_s);
    return drv_->set_velocity(clamped);
  }

private:
  std::shared_ptr<MotorDriver> drv_;
  double max_;
};
```

```cpp
// test/test_with_mocks.cpp
#include <gmock/gmock.h>
#include <gtest/gtest.h>
#include "my_robot_pkg/safety_supervisor.hpp"

using ::testing::Return;
using ::testing::DoubleEq;
using ::testing::InSequence;

class MockMotorDriver : public MotorDriver {
public:
  MOCK_METHOD(bool, set_velocity, (double), (override));
  MOCK_METHOD(double, read_encoder, (), (override));
};

TEST(SafetySupervisorTest, ClampsToLimitBeforeCallingDriver) {
  auto drv = std::make_shared<MockMotorDriver>();
  SafetySupervisor sup(drv, 5.0);

  EXPECT_CALL(*drv, set_velocity(DoubleEq(5.0))).WillOnce(Return(true));
  EXPECT_TRUE(sup.command(100.0));
}

TEST(SafetySupervisorTest, PropagatesDriverFailure) {
  auto drv = std::make_shared<MockMotorDriver>();
  SafetySupervisor sup(drv, 5.0);

  EXPECT_CALL(*drv, set_velocity(::testing::_)).WillOnce(Return(false));
  EXPECT_FALSE(sup.command(1.0));
}

TEST(SafetySupervisorTest, CallsAreOrdered) {
  auto drv = std::make_shared<MockMotorDriver>();
  SafetySupervisor sup(drv, 5.0);

  InSequence seq;
  EXPECT_CALL(*drv, set_velocity(DoubleEq(1.0))).WillOnce(Return(true));
  EXPECT_CALL(*drv, set_velocity(DoubleEq(-1.0))).WillOnce(Return(true));
  sup.command(1.0);
  sup.command(-1.0);
}
```

**Key Points**

- Mock at the boundary (hardware driver, network client, clock) and keep the logic under test real.
- `EXPECT_CALL` sets expectations before the action under test. Uninteresting calls only warn by default and fail under `StrictMock`.
- Use `::testing::NiceMock` when you want to silence uninteresting-call warnings.

#### Time-Dependent Logic

Control logic that relies on timers is hard to test under wall-clock time. Approaches:

- Inject a clock interface (`rclcpp::Clock`) and use a controllable `rclcpp::Time` source in unit tests.
- Set `use_sim_time` to `true` and publish a controlled `/clock`, so timers advance deterministically.
- Test the underlying step function directly (`controller.step(dt)`) and keep the timer callback thin.

#### Sanitizers and Memory Checking

```bash
colcon build --cmake-args -DCMAKE_BUILD_TYPE=Debug \
  -DCMAKE_CXX_FLAGS="-fsanitize=address,undefined -fno-omit-frame-pointer"
colcon test --packages-select my_robot_pkg
```

AddressSanitizer and UndefinedBehaviorSanitizer catch leaks, use-after-free, and undefined behavior. Thread sanitizer (`-fsanitize=thread`) is typically run in a separate build, because it cannot be combined with ASan. Third-party middleware libraries can produce false positives or leak reports [behavior varies by RMW and library version].

---

### pytest for Python Nodes and Libraries

#### Package Setup (ament_python)

**package.xml**

```xml
<test_depend>python3-pytest</test_depend>
<test_depend>ament_copyright</test_depend>
<test_depend>ament_flake8</test_depend>
<test_depend>ament_pep257</test_depend>
```

**setup.py** (relevant lines)

```python
from setuptools import find_packages, setup

package_name = "my_robot_py"

setup(
    name=package_name,
    version="0.1.0",
    packages=find_packages(exclude=["test"]),
    data_files=[
        ("share/ament_index/resource_index/packages", ["resource/" + package_name]),
        ("share/" + package_name, ["package.xml"]),
    ],
    install_requires=["setuptools"],
    zip_safe=True,
    tests_require=["pytest"],
)
```

The conventional layout puts tests under `test/`. `colcon test` runs `pytest` for `ament_python` packages automatically.

#### Pure Python Unit Tests

```python
# my_robot_py/kinematics.py
import math


def diff_drive_wheel_speeds(v: float, omega: float, track: float, radius: float):
    """Return (left, right) wheel angular speeds in rad/s."""
    if track <= 0 or radius <= 0:
        raise ValueError("track and radius must be positive")
    left = (v - omega * track / 2.0) / radius
    right = (v + omega * track / 2.0) / radius
    return left, right
```

The kinematic relations tested are

$$\omega_L = \frac{v - \omega\,b/2}{r}, \qquad \omega_R = \frac{v + \omega\,b/2}{r}$$

where $b$ is the track width and $r$ the wheel radius.

```python
# test/test_kinematics.py
import math

import pytest

from my_robot_py.kinematics import diff_drive_wheel_speeds


def test_straight_line_equal_speeds():
    left, right = diff_drive_wheel_speeds(v=1.0, omega=0.0, track=0.4, radius=0.1)
    assert left == pytest.approx(right)
    assert left == pytest.approx(10.0)


def test_rotate_in_place_opposite_speeds():
    left, right = diff_drive_wheel_speeds(v=0.0, omega=math.pi, track=0.4, radius=0.1)
    assert left == pytest.approx(-right)


@pytest.mark.parametrize(
    "track, radius",
    [(0.0, 0.1), (-0.4, 0.1), (0.4, 0.0), (0.4, -0.1)],
)
def test_invalid_geometry_raises(track, radius):
    with pytest.raises(ValueError):
        diff_drive_wheel_speeds(1.0, 0.0, track, radius)
```

#### Component Tests with rclpy and Fixtures

Fixtures manage the `rclpy` context lifecycle so each test gets a clean context.

```python
# test/conftest.py
import pytest
import rclpy
from rclpy.context import Context
from rclpy.executors import SingleThreadedExecutor


@pytest.fixture
def ros_context():
    ctx = Context()
    rclpy.init(context=ctx)
    yield ctx
    rclpy.shutdown(context=ctx)


@pytest.fixture
def executor(ros_context):
    ex = SingleThreadedExecutor(context=ros_context)
    yield ex
    ex.shutdown()


def spin_until(executor, predicate, timeout_sec=5.0, step=0.05):
    import time

    deadline = time.monotonic() + timeout_sec
    while time.monotonic() < deadline:
        executor.spin_once(timeout_sec=step)
        if predicate():
            return True
    return predicate()
```

```python
# test/test_gain_node.py
import pytest
from rclpy.node import Node
from std_msgs.msg import Float64

from my_robot_py.gain_node import GainNode
from conftest import spin_until


def test_gain_node_scales_input(ros_context, executor):
    node = GainNode(context=ros_context, parameter_overrides_gain=2.0)
    probe = Node("probe", context=ros_context)

    received = []
    probe.create_subscription(Float64, "output", lambda m: received.append(m.data), 10)
    pub = probe.create_publisher(Float64, "input", 10)

    executor.add_node(node)
    executor.add_node(probe)

    assert spin_until(
        executor,
        lambda: pub.get_subscription_count() > 0,
        timeout_sec=5.0,
    ), "node under test never subscribed to /input"

    pub.publish(Float64(data=3.0))
    assert spin_until(executor, lambda: len(received) > 0)
    assert received[0] == pytest.approx(6.0)

    node.destroy_node()
    probe.destroy_node()
```

**Key Points**

- Creating a separate `Context` per test isolates nodes, graph state, and shutdown behavior (support for `Context` arguments on node constructors is standard in `rclpy`, but your node class must forward it).
- Always destroy nodes and shut down contexts so file descriptors and shared memory segments are not leaked across tests.
- Keep `spin_until` helpers in a shared module and keep every wait bounded.
- Use `pytest.approx` for numeric comparison.

#### Useful pytest Features in ROS 2 Projects

| Feature | Purpose | Example |
| --- | --- | --- |
| `@pytest.mark.parametrize` | Sweep parameters | QoS settings, gains, message sizes |
| `@pytest.fixture(scope=...)` | Share expensive setup | Start a simulator once per module |
| `pytest.mark.timeout` (pytest-timeout plugin) | Fail hung tests | `@pytest.mark.timeout(30)` |
| `tmp_path` | Temporary files | Generated parameter YAML files |
| `monkeypatch` | Patch environment | `monkeypatch.setenv("ROS_DOMAIN_ID", "77")` |
| `caplog` | Assert on logs | Check warning on invalid parameter |
| `-k`, `-m` selection | Run subsets | `-m "not slow"` |
| `--junitxml` | Machine-readable output | CI result upload |

Register custom markers to avoid warnings:

```ini
# setup.cfg or pytest.ini
[tool:pytest]
markers =
    slow: tests that take more than a few seconds
    hardware: tests that require physical devices
```

---

### launch_testing for System-Level Tests

#### Refresher: Launch Descriptions

A **launch description** is a Python (or XML/YAML) specification of processes (`Node`, `ExecuteProcess`), actions, event handlers, and substitutions that the ROS 2 launch system executes. launch_testing reuses this machinery: the test file provides a launch description for the system under test (SUT) plus test classes that run while it is active.

#### Test Anatomy

A launch test file defines:

1. `generate_test_description()`: returns a `LaunchDescription` (must include `launch_testing.actions.ReadyToTest()`), optionally with a dictionary of objects shared with tests.
2. **Active tests**: `unittest.TestCase` subclasses that run while processes are alive.
3. **Post-shutdown tests**: classes decorated with `@launch_testing.post_shutdown_test()` that run after all processes exit.

```mermaid
sequenceDiagram
    participant R as launch_test runner
    participant L as LaunchService
    participant P as Processes under test
    participant A as Active TestCase
    participant S as Post-shutdown TestCase
    R->>L: generate_test_description()
    L->>P: start processes
    P-->>L: ReadyToTest signal
    L->>A: run active tests (processes alive)
    A->>P: observe topics, output, services
    A-->>L: tests finish
    L->>P: shutdown (SIGINT, escalation to SIGTERM, SIGKILL)
    P-->>L: exit codes collected
    L->>S: run post-shutdown tests
    S-->>R: results (exit codes, final output)
```

#### CMake Registration

```cmake
if(BUILD_TESTING)
  find_package(launch_testing_ament_cmake REQUIRED)

  add_launch_test(test/test_system.launch.py
    TIMEOUT 120)

  # Pass arguments through to the launch test
  add_launch_test(test/test_system.launch.py
    TARGET test_system_fast
    ARGS "scenario:=fast"
    TIMEOUT 60)
endif()
```

For `ament_python` packages, a launch test file named `test_*.py` is also collectable by pytest when the `launch_testing` pytest integration is installed; the behavior depends on the ROS 2 distribution and plugin version.

#### Complete Example: Talker/Listener System Test

```python
# test/test_talker_listener.launch.py
import os
import unittest

import launch
import launch_ros.actions
import launch_testing
import launch_testing.actions
import launch_testing.asserts
import launch_testing.markers
import pytest
import rclpy
from std_msgs.msg import String


@pytest.mark.launch_test
@launch_testing.markers.keep_alive
def generate_test_description():
    talker = launch_ros.actions.Node(
        package="demo_nodes_cpp",
        executable="talker",
        name="talker",
        output="screen",
    )
    return (
        launch.LaunchDescription([
            talker,
            launch_testing.actions.ReadyToTest(),
        ]),
        {"talker": talker},
    )


class TestTalkerOutput(unittest.TestCase):
    """Active tests: processes are running."""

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

    def test_talker_publishes_messages(self):
        received = []
        self.node.create_subscription(
            String, "chatter", lambda m: received.append(m.data), 10
        )

        end_time = self.node.get_clock().now().nanoseconds + 10 * 10**9
        while (
            len(received) < 3
            and self.node.get_clock().now().nanoseconds < end_time
        ):
            rclpy.spin_once(self.node, timeout_sec=0.1)

        self.assertGreaterEqual(len(received), 3)
        self.assertTrue(all(m.startswith("Hello World") for m in received))

    def test_stdout_contains_publishing(self, proc_output, talker):
        proc_output.assertWaitFor(
            "Publishing: 'Hello World",
            process=talker,
            timeout=10,
        )


@launch_testing.post_shutdown_test()
class TestProcessExit(unittest.TestCase):
    """Post-shutdown tests: processes have exited."""

    def test_exit_codes(self, proc_info):
        launch_testing.asserts.assertExitCodes(proc_info)
```

**Key Points**

- `ReadyToTest()` marks the point where the SUT is considered started. Active tests begin after it fires. Use `OpaqueFunction` or event handlers to delay `ReadyToTest` until dependent processes are up.
- The dictionary returned as the second tuple element is injected into test methods by parameter name (`talker` above). The fixtures `proc_info` and `proc_output` are also injected by name.
- `proc_output.assertWaitFor(...)` blocks until the expected text appears in a process's output or the timeout expires.
- `assertExitCodes(proc_info)` verifies that every process exited with an acceptable code (default: `0`, with signal-related exits allowed by default configuration in many versions).
- `@launch_testing.markers.keep_alive` (or an equivalent pattern) keeps the launch alive until active tests finish, whereas without it the launch can end when all processes exit. Verify the semantics on your distribution.

#### Output Assertions

```python
class TestOutput(unittest.TestCase):
    def test_log_line_appears(self, proc_output, my_node):
        proc_output.assertWaitFor("Initialized controller", process=my_node, timeout=5)

    def test_regex_in_output(self, proc_output, my_node):
        import re
        proc_output.assertWaitFor(re.compile(r"state=ACTIVE"), process=my_node, timeout=5)


@launch_testing.post_shutdown_test()
class TestPostOutput(unittest.TestCase):
    def test_no_errors_logged(self, proc_output):
        with launch_testing.asserts.assertSequentialStdout(
            proc_output, process=None
        ) as cm:
            pass  # sequence assertions go here
        # Alternative: check for forbidden text
        launch_testing.asserts.assertNoStdout  # exists in some versions; check yours
```

The exact helpers (`assertInStdout`, `assertNotInStdout`, `assertSequentialStdout`) differ by version. Consult the installed `launch_testing.asserts` module for the supported set.

#### Testing Launch Files Themselves

Include the real production launch file via `IncludeLaunchDescription` to verify wiring (remappings, namespaces, parameters).

```python
import os
import unittest

from ament_index_python.packages import get_package_share_directory
import launch
from launch.actions import IncludeLaunchDescription
from launch.launch_description_sources import PythonLaunchDescriptionSource
import launch_testing
import launch_testing.actions
import pytest
import rclpy


@pytest.mark.launch_test
def generate_test_description():
    pkg_share = get_package_share_directory("my_robot_pkg")
    bringup = IncludeLaunchDescription(
        PythonLaunchDescriptionSource(
            os.path.join(pkg_share, "launch", "bringup.launch.py")
        ),
        launch_arguments={"use_sim_time": "true"}.items(),
    )
    return launch.LaunchDescription([bringup, launch_testing.actions.ReadyToTest()])


class TestBringup(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        rclpy.init()
        cls.node = rclpy.create_node("bringup_probe")

    @classmethod
    def tearDownClass(cls):
        cls.node.destroy_node()
        rclpy.shutdown()

    def test_expected_nodes_come_up(self):
        expected = {"controller", "state_estimator", "safety_supervisor"}
        import time
        deadline = time.monotonic() + 15.0
        found = set()
        while time.monotonic() < deadline and not expected.issubset(found):
            rclpy.spin_once(self.node, timeout_sec=0.2)
            found = {n for n, _ns in self.node.get_node_names_and_namespaces()}
        self.assertTrue(expected.issubset(found), f"missing: {expected - found}")

    def test_expected_topics_exist(self):
        topics = dict(self.node.get_topic_names_and_types())
        self.assertIn("/cmd_vel", topics)
```

#### Lifecycle Node Testing

For `rclcpp_lifecycle` nodes, drive transitions through the `change_state` service and assert the resulting state.

```python
from lifecycle_msgs.msg import Transition
from lifecycle_msgs.srv import ChangeState, GetState


def call_service(node, client, request, timeout=5.0):
    assert client.wait_for_service(timeout_sec=timeout), "service unavailable"
    future = client.call_async(request)
    rclpy.spin_until_future_complete(node, future, timeout_sec=timeout)
    assert future.done(), "service call timed out"
    return future.result()


class TestLifecycle(unittest.TestCase):
    # setUpClass / tearDownClass omitted for brevity

    def test_configure_then_activate(self):
        change = self.node.create_client(ChangeState, "/my_lifecycle_node/change_state")
        get = self.node.create_client(GetState, "/my_lifecycle_node/get_state")

        req = ChangeState.Request()
        req.transition.id = Transition.TRANSITION_CONFIGURE
        self.assertTrue(call_service(self.node, change, req).success)

        req.transition.id = Transition.TRANSITION_ACTIVATE
        self.assertTrue(call_service(self.node, change, req).success)

        state = call_service(self.node, get, GetState.Request()).current_state
        self.assertEqual(state.label, "active")
```

#### Pytest-Style Launch Tests (launch_pytest)

A pytest-native alternative defines fixtures instead of `unittest` classes. Availability depends on the distribution (the `launch_pytest` package), so confirm it is installed.

```python
# test/test_example_launch_pytest.py
import pytest
import launch
import launch_pytest
from launch_pytest.tools import process as process_tools
from launch.actions import ExecuteProcess


@launch_pytest.fixture
def launch_description():
    return launch.LaunchDescription([
        ExecuteProcess(cmd=["echo", "hello_world"], shell=False, name="echoer"),
        launch_pytest.actions.ReadyToTest(),
    ])


@pytest.mark.launch(fixture=launch_description)
def test_echo_runs(launch_context):
    pass  # use process_tools.assert_output_sync / assert_exit_code_sync with a process handle
```

**Key Points**

- The `launch_pytest` API differs from the `unittest`-based `launch_testing` API, and combining both styles in one file is discouraged.
- Prefer one style per package for consistency. The `unittest`-style is the more widely documented path for ROS 2 core packages.

---

### Isolation and Flakiness

System tests run real middleware, so cross-talk and timing issues are the dominant failure mode.

#### Isolating the Graph

| Technique | How | Notes |
| --- | --- | --- |
| Unique `ROS_DOMAIN_ID` per test process | `ament_cmake_ros` `run_test_isolated` | Reduces cross-talk between parallel tests; the isolated runner can assign domain IDs automatically |
| Localhost-only discovery | `ROS_AUTOMATIC_DISCOVERY_RANGE=LOCALHOST` | Prevents tests from finding other machines on the LAN |
| Unique namespaces | Randomized namespace in the launch description | Useful when domain isolation is not possible |
| Separate `RMW_IMPLEMENTATION` runs | CI matrix | Catches RMW-specific bugs |

```cmake
find_package(ament_cmake_ros REQUIRED)

add_launch_test(test/test_system.launch.py
  TIMEOUT 120)
# Alternatively, for non-launch tests under ament_cmake_ros:
# add_ros_test(test/test_system.launch.py ...)  # uses isolated domain IDs where supported
```

[Inference] When running `colcon test` with parallel executors, tests that share a domain ID are the most common source of intermittent failures. Isolated domain assignment typically resolves them. Verify the isolation mechanism for your distribution.

#### Avoiding Timing-Based Flakiness

- **Never** `sleep(N)` and assume the system is ready. Wait for a condition: endpoint match, service availability, a log line, or a lifecycle state.
- Use generous timeouts for CI (slower machines), but still bounded.
- Publish repeatedly from a timer until the subscriber confirms receipt when QoS is volatile and a single message could be lost.
- Use transient local durability for test-input latched data when appropriate.
- Check `ros2 topic info -v` output when a message never arrives: QoS incompatibility is a frequent cause.

**Example**: Retry-publish helper.

```python
import time

import rclpy


def publish_until(node, pub, msg, received_flag, timeout=10.0, period=0.1):
    """Publish repeatedly until received_flag() is true or the timeout expires."""
    deadline = time.monotonic() + timeout
    while time.monotonic() < deadline:
        pub.publish(msg)
        rclpy.spin_once(node, timeout_sec=period)
        if received_flag():
            return True
    return received_flag()
```

#### Retries and Quarantine

- Use `pytest-rerunfailures` (`--reruns 2`) or CTest's `--repeat until-pass:N` for known-flaky system tests as a mitigation, not a fix. Track reruns in CI so flakiness is visible.
- Tag unstable tests with a marker (`@pytest.mark.flaky_known`) and run them in a separate non-blocking job.

---

### Simulation- and Hardware-in-the-Loop Tests

| Level | What runs | Typical use |
| --- | --- | --- |
| Software-in-the-loop (SIL) | Real nodes plus a simulator (Gazebo, Isaac Sim, custom physics) | Navigation, manipulation scenarios |
| Hardware-in-the-loop (HIL) | Real controller hardware, simulated plant | Latency, driver correctness |
| On-robot smoke | Full stack on real robot | Pre-deployment sanity |

```python
# Marker-based gating for hardware tests
import os
import pytest

requires_hardware = pytest.mark.skipif(
    os.environ.get("ROBOT_HW") != "1",
    reason="hardware not attached (set ROBOT_HW=1)",
)


@requires_hardware
def test_motor_driver_roundtrip():
    ...
```

**Key Points**

- Gate slow or hardware-dependent tests behind markers or environment variables so default `colcon test` stays fast and portable.
- Make simulators headless in CI (`--headless`, `xvfb-run`) and pin versions.
- Define scenario assertions numerically (for example, "reach goal within tolerance $\epsilon$ in time $T_{max}$") rather than visually.

**Example**: A goal-reaching assertion with tolerance $\epsilon$:

$$\lVert \mathbf{p}_{\text{final}} - \mathbf{p}_{\text{goal}} \rVert_2 \le \epsilon \quad \text{and} \quad t_{\text{reach}} \le T_{\max}$$



---

### Coverage, Static Analysis, and CI

#### Coverage

```bash
# C++ (gcov / lcov)
colcon build --cmake-args -DCMAKE_BUILD_TYPE=Debug \
  -DCMAKE_CXX_FLAGS="--coverage" -DCMAKE_C_FLAGS="--coverage"
colcon test
lcov --capture --directory build --output-file coverage.info
lcov --remove coverage.info '/usr/*' '/opt/ros/*' '*/test/*' --output-file coverage.filtered.info
genhtml coverage.filtered.info --output-directory coverage_html

# Python
colcon test --pytest-args --cov=my_robot_py --cov-report=xml --cov-report=term-missing
```

The `ament_cmake_coverage` package (and `colcon lcov-result` through `colcon-lcov-result`, if installed) integrate coverage collection, and the exact commands depend on installed extensions.

#### Example CI Workflow (GitHub Actions)

```yaml
name: ros2-ci
on: [push, pull_request]

jobs:
  test:
    runs-on: ubuntu-22.04
    container:
      image: ros:humble-ros-base   # use the distribution you target
    strategy:
      matrix:
        rmw: [rmw_fastrtps_cpp, rmw_cyclonedds_cpp]
    steps:
      - uses: actions/checkout@v4
        with:
          path: src/my_robot_pkg
      - name: Install dependencies
        run: |
          apt-get update
          rosdep update
          rosdep install --from-paths src --ignore-src -y
      - name: Build
        run: |
          . /opt/ros/humble/setup.sh
          colcon build --event-handlers console_cohesion+
      - name: Test
        env:
          RMW_IMPLEMENTATION: ${{ matrix.rmw }}
          ROS_AUTOMATIC_DISCOVERY_RANGE: LOCALHOST
        run: |
          . /opt/ros/humble/setup.sh
          . install/setup.sh
          colcon test --event-handlers console_direct+ --retest-until-pass 2
          colcon test-result --verbose
```

`--retest-until-pass` is available in recent `colcon` versions and should be used sparingly.

---

### Common Pitfalls

| Pitfall | Consequence | Remedy |
| --- | --- | --- |
| Publishing before endpoint matching | Message lost, test hangs or fails intermittently | Wait on `get_subscription_count()` / `count_subscribers`, or retry-publish |
| Reusing node names across tests | Warnings, duplicate-name confusion | Unique names or fresh `Context` per test |
| Not calling `rclcpp::shutdown()` / `rclpy.shutdown()` | Leaked resources, hung processes | Fixture teardown or `TearDownTestSuite` |
| Shared global state in gtest binaries | Order-dependent failures | Reset in `SetUp`; use `--gtest_shuffle` regularly |
| Tests depending on wall-clock sleeps | Slow and flaky | Condition-based waits; simulated time |
| Missing `ReadyToTest` | Active tests start before SUT is up (or never start) | Gate readiness on a real signal |
| Parallel tests on one domain | Cross-talk, phantom messages | Isolated domain IDs |
| Ignoring non-zero shutdown exit codes | Hidden crashes | Post-shutdown `assertExitCodes` |
| Heavy tests in the default suite | Slow feedback | Markers and tiered CI jobs |
| Mocking too much | Tests pass while the real integration fails | Keep a layer of launch_testing integration tests |

**Useful flags**

```bash
./build/my_robot_pkg/test_filter --gtest_filter='LowPassFilterTest.*' --gtest_repeat=100 --gtest_shuffle
launch_test src/my_robot_pkg/test/test_system.launch.py          # run a launch test directly
launch_test src/my_robot_pkg/test/test_system.launch.py scenario:=fast
pytest -x -vv --durations=10 test/                                # fail fast, show slowest tests
```

---

### Strategy Summary

| Goal | Preferred tool |
| --- | --- |
| Verify an algorithm or math routine | GoogleTest (C++), pytest (Python) |
| Verify hardware-abstraction logic with fakes | GoogleMock, `unittest.mock` / `pytest-mock` |
| Verify a single node's pub/sub/parameter behavior | GoogleTest + executor, pytest + `rclpy` |
| Verify multi-node bringup, remaps, QoS, lifecycle | launch_testing |
| Verify process exit codes and shutdown behavior | launch_testing post-shutdown tests |
| Verify end-to-end behavior in simulation | launch_testing plus simulator, with numeric assertions |
| Detect memory and thread errors | ASan/UBSan/TSan builds under `colcon test` |
| Track test completeness | gcov/lcov, `pytest-cov` |

**Conclusion**

Reliable robotics software depends on layered tests: fast deterministic unit tests (GoogleTest, pytest) for logic, component tests that exercise a node's ROS interface, and launch_testing system tests for multi-process behavior, startup, QoS, and shutdown. The central engineering concerns are isolation (domain IDs, contexts, namespaces), condition-based waiting instead of sleeps, bounded timeouts, and tiered CI so that slow or hardware-dependent tests do not block quick feedback. Because API details change between ROS 2 distributions, confirm macros, plugin availability, and assertion helpers against the target distribution.

**Related Topics**

- Property-based testing with Hypothesis for numeric and state-machine code
- Mutation testing and test-quality metrics
- Fault injection and chaos testing for communication failures
- Gazebo / Isaac Sim integration testing and scenario-based validation
- Record and replay testing with `rosbag2`
- Real-time performance testing (latency, jitter, executor behavior)
- `ros2_control` hardware-interface testing with mock components
- Continuous integration pipelines with `industrial_ci` and `ros-tooling/action-ros-ci`
- Static analysis (clang-tidy, cppcheck) and linting policies in ament