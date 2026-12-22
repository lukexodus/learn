## Testing Frameworks and Package Quality


### Scope and Motivation

A ROS 2 system is a distributed graph of nodes communicating over **topics**, **services**, and **actions** on top of a middleware layer (RMW, the ROS Middleware interface, commonly backed by DDS, the Data Distribution Service). Production quality requires evidence that every layer behaves correctly: pure logic, individual nodes, multi-node integration, timing, resource use, and the build and release process itself.

Testing robotic software is harder than testing ordinary services for several reasons:

- Behavior depends on **time** (timers, deadlines, clock sources, simulation time).
- Behavior depends on **asynchrony** (discovery latency, executor scheduling, callback ordering).
- Inputs come from **physical sensors** that are noisy and non-repeatable.
- Failures can have **physical consequences**, so regressions must be caught before deployment.
- The graph spans **languages** (C++ and Python), **build systems** (ament, CMake, setuptools), and **processes**.

**Key Points**

- Use the **test pyramid**: many fast unit tests, fewer node-level tests, a small number of integration and system tests, and targeted simulation or hardware-in-the-loop (HIL) tests.
- Keep tests **deterministic**: control time, seed randomness, isolate the DDS domain, and replace discovery waits with explicit synchronization.
- Treat **quality gates** (linters, static analysis, coverage, sanitizers, documentation) as part of the package, enforced in CI.
- Package quality is also a **process** property: declared dependencies, versioning, changelogs, and release automation matter as much as test count.
- Tool names, flags, and default behaviors vary across ROS 2 distributions and tool versions. Validate commands against the target distribution.

### Testing Landscape

#### Test Pyramid for ROS 2

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 400" width="100%" role="img" font-family="sans-serif">
<title>ROS 2 Test Pyramid (svg_diagram)</title>
<rect x="0" y="0" width="900" height="400" fill="#ffffff" stroke="#999999" />
<text x="450" y="28" text-anchor="middle" font-size="17" font-weight="bold" fill="#111111">ROS 2 Test Pyramid (svg_diagram)</text>
<polygon points="450,55 540,125 360,125" fill="#fde8e8" stroke="#b03a3a" stroke-width="2" />
<text x="450" y="105" text-anchor="middle" font-size="12" fill="#111111">HIL / field</text>
<polygon points="360,125 540,125 595,190 305,190" fill="#fff4e0" stroke="#c27c0e" stroke-width="2" />
<text x="450" y="162" text-anchor="middle" font-size="12" fill="#111111">Simulation / system tests</text>
<polygon points="305,190 595,190 650,255 250,255" fill="#e6f6e9" stroke="#2e8b57" stroke-width="2" />
<text x="450" y="228" text-anchor="middle" font-size="12" fill="#111111">Integration (launch_testing, multi-node)</text>
<polygon points="250,255 650,255 705,320 195,320" fill="#e8f1ff" stroke="#3b6fb6" stroke-width="2" />
<text x="450" y="292" text-anchor="middle" font-size="12" fill="#111111">Node-level tests (single node + test harness)</text>
<polygon points="195,320 705,320 760,385 140,385" fill="#e8e8f8" stroke="#5a5aa6" stroke-width="2" />
<text x="450" y="358" text-anchor="middle" font-size="12" fill="#111111">Unit tests (gtest / pytest) + lint + static analysis</text>
<text x="800" y="120" font-size="11" fill="#111111">Slow, costly, few</text>
<text x="800" y="360" font-size="11" fill="#111111">Fast, cheap, many</text>
</svg>

#### Frameworks and Tools at a Glance

| Layer | Tool | Language | Purpose |
| --- | --- | --- | --- |
| Unit | **GoogleTest / GoogleMock** (`ament_cmake_gtest`, `ament_add_gmock`) | C++ | Fixtures, assertions, mocks |
| Unit | **pytest** (`ament_cmake_pytest`, `ament_python`) | Python | Fixtures, parametrization, plugins |
| Integration | **`launch_testing`**, **`launch_testing_ros`**, **`launch_pytest`** | Python | Launch real processes, assert on output, exit codes, and messages |
| Lint | **`ament_lint_auto`**, **`ament_lint_common`** | Both | Run style and static checks as tests |
| Static analysis | `ament_cppcheck`, `ament_clang_tidy` | C++ | Defect detection |
| Style | `ament_uncrustify` or `ament_clang_format`, `ament_cpplint` | C++ | Formatting |
| Style | `ament_flake8`, `ament_pep257`, `ament_mypy` | Python | Style, docstrings, types |
| Metadata | `ament_xmllint`, `ament_copyright`, `ament_lint_cmake` | Both | `package.xml` schema, license headers, CMake style |
| Runner | **`colcon test`**, `colcon test-result` | Both | Execute tests across the workspace and aggregate results |
| Coverage | `lcov`/`gcov`, `llvm-cov`, `coverage.py` | Both | Coverage measurement |
| Dynamic analysis | AddressSanitizer, UndefinedBehaviorSanitizer, ThreadSanitizer, `valgrind` | C++ | Memory, UB, and race detection |
| Performance | `performance_test`, `ros2_tracing`, `ros2 topic hz/delay/bw` | Both | Latency and throughput measurement |
| Simulation | Gazebo, `ros_gz`, Isaac Sim, Webots | Both | Closed-loop and physics-based testing |
| Replay | `rosbag2` with MCAP storage | Both | Deterministic input replay and regression data |

### Package Anatomy for Testability

A well-structured package separates **pure logic** (no ROS dependency) from **ROS glue** (node, publishers, parameters). Pure logic is tested with ordinary unit tests in microseconds, and the thin glue is covered by node-level and integration tests.

```plaintext
my_robot_pkg/
├── package.xml
├── CMakeLists.txt
├── include/my_robot_pkg/
│   ├── pid_controller.hpp          # pure logic, no rclcpp
│   └── velocity_limiter_node.hpp   # ROS glue
├── src/
│   ├── pid_controller.cpp
│   └── velocity_limiter_node.cpp
├── test/
│   ├── test_pid_controller.cpp     # unit (gtest)
│   ├── test_velocity_limiter_node.cpp   # node-level (gtest + rclcpp)
│   └── test_integration.py         # launch_testing
├── launch/
│   └── limiter.launch.py
├── config/
│   └── limiter.yaml
└── CHANGELOG.rst
```

The `package.xml` declares test dependencies separately from runtime dependencies:

```xml
<?xml version="1.0"?>
<package format="3">
  <name>my_robot_pkg</name>
  <version>1.2.0</version>
  <description>Velocity limiting for mobile bases</description>
  <maintainer email="dev@example.com">Dev Team</maintainer>
  <license>Apache-2.0</license>

  <buildtool_depend>ament_cmake</buildtool_depend>

  <depend>rclcpp</depend>
  <depend>geometry_msgs</depend>

  <test_depend>ament_cmake_gtest</test_depend>
  <test_depend>ament_lint_auto</test_depend>
  <test_depend>ament_lint_common</test_depend>
  <test_depend>launch_testing_ament_cmake</test_depend>
  <test_depend>launch_testing_ros</test_depend>

  <export>
    <build_type>ament_cmake</build_type>
  </export>
</package>
```

### Unit Testing in C++ with GoogleTest

#### System Under Test

A pure-logic controller with no ROS includes:

```cpp
// include/my_robot_pkg/pid_controller.hpp
#pragma once
#include <algorithm>
#include <cmath>
#include <stdexcept>

namespace my_robot_pkg
{

class PidController
{
public:
  PidController(double kp, double ki, double kd, double out_min, double out_max)
  : kp_(kp), ki_(ki), kd_(kd), out_min_(out_min), out_max_(out_max)
  {
    if (out_min > out_max) {
      throw std::invalid_argument("out_min must be <= out_max");
    }
  }

  // dt in seconds. Returns saturated output with anti-windup by clamping the integral.
  double update(double error, double dt)
  {
    if (!(dt > 0.0) || !std::isfinite(error)) {
      throw std::invalid_argument("dt must be positive and error finite");
    }
    integral_ += error * dt;
    const double derivative = has_prev_ ? (error - prev_error_) / dt : 0.0;
    prev_error_ = error;
    has_prev_ = true;

    double out = kp_ * error + ki_ * integral_ + kd_ * derivative;
    if (out > out_max_) {
      out = out_max_;
      integral_ -= error * dt;      // simple conditional anti-windup
    } else if (out < out_min_) {
      out = out_min_;
      integral_ -= error * dt;
    }
    return out;
  }

  void reset() { integral_ = 0.0; prev_error_ = 0.0; has_prev_ = false; }

private:
  double kp_, ki_, kd_, out_min_, out_max_;
  double integral_{0.0}, prev_error_{0.0};
  bool has_prev_{false};
};

}  // namespace my_robot_pkg
```

The discrete control law being tested is:

$$u_k = K_p\, e_k + K_i \sum_{j=0}^{k} e_j\,\Delta t + K_d\,\frac{e_k - e_{k-1}}{\Delta t}$$

#### Tests

```cpp
// test/test_pid_controller.cpp
#include <gtest/gtest.h>
#include "my_robot_pkg/pid_controller.hpp"

using my_robot_pkg::PidController;

TEST(PidController, ProportionalOnly)
{
  PidController pid(2.0, 0.0, 0.0, -10.0, 10.0);
  EXPECT_DOUBLE_EQ(pid.update(1.5, 0.1), 3.0);
}

TEST(PidController, OutputIsSaturated)
{
  PidController pid(100.0, 0.0, 0.0, -1.0, 1.0);
  EXPECT_DOUBLE_EQ(pid.update(5.0, 0.1), 1.0);
  EXPECT_DOUBLE_EQ(pid.update(-5.0, 0.1), -1.0);
}

TEST(PidController, IntegralAccumulates)
{
  PidController pid(0.0, 1.0, 0.0, -10.0, 10.0);
  pid.update(1.0, 0.5);                                   // integral = 0.5
  EXPECT_NEAR(pid.update(1.0, 0.5), 1.0, 1e-12);          // integral = 1.0
}

TEST(PidController, ResetClearsState)
{
  PidController pid(0.0, 1.0, 0.0, -10.0, 10.0);
  pid.update(1.0, 1.0);
  pid.reset();
  EXPECT_NEAR(pid.update(1.0, 1.0), 1.0, 1e-12);
}

TEST(PidController, RejectsInvalidInput)
{
  PidController pid(1.0, 0.0, 0.0, -1.0, 1.0);
  EXPECT_THROW(pid.update(1.0, 0.0), std::invalid_argument);
  EXPECT_THROW(pid.update(std::nan(""), 0.1), std::invalid_argument);
  EXPECT_THROW(PidController(1, 0, 0, 1.0, -1.0), std::invalid_argument);
}

// Parameterized: output never leaves the configured limits for any finite error.
class PidBounds : public ::testing::TestWithParam<double> {};

TEST_P(PidBounds, StaysWithinLimits)
{
  PidController pid(5.0, 1.0, 0.5, -2.0, 2.0);
  for (int i = 0; i < 100; ++i) {
    const double u = pid.update(GetParam(), 0.01);
    ASSERT_GE(u, -2.0);
    ASSERT_LE(u, 2.0);
  }
}

INSTANTIATE_TEST_SUITE_P(Errors, PidBounds,
  ::testing::Values(-1e6, -1.0, 0.0, 1.0, 1e6));
```

#### CMake Registration

```cmake
cmake_minimum_required(VERSION 3.8)
project(my_robot_pkg)

find_package(ament_cmake REQUIRED)
find_package(rclcpp REQUIRED)
find_package(geometry_msgs REQUIRED)

add_library(pid_controller src/pid_controller.cpp)
target_include_directories(pid_controller PUBLIC
  $<BUILD_INTERFACE:${CMAKE_CURRENT_SOURCE_DIR}/include>
  $<INSTALL_INTERFACE:include>)

add_executable(velocity_limiter_node src/velocity_limiter_node.cpp)
target_link_libraries(velocity_limiter_node pid_controller)
ament_target_dependencies(velocity_limiter_node rclcpp geometry_msgs)

install(TARGETS velocity_limiter_node DESTINATION lib/${PROJECT_NAME})
install(DIRECTORY launch config DESTINATION share/${PROJECT_NAME})

if(BUILD_TESTING)
  find_package(ament_lint_auto REQUIRED)
  find_package(ament_cmake_gtest REQUIRED)
  find_package(launch_testing_ament_cmake REQUIRED)

  # Optional: skip checks the project does not want (for example, copyright headers).
  # set(ament_cmake_copyright_FOUND TRUE)
  ament_lint_auto_find_test_dependencies()

  ament_add_gtest(test_pid_controller test/test_pid_controller.cpp)
  target_link_libraries(test_pid_controller pid_controller)

  ament_add_gtest(test_velocity_limiter_node
    test/test_velocity_limiter_node.cpp TIMEOUT 60)
  target_link_libraries(test_velocity_limiter_node pid_controller)
  ament_target_dependencies(test_velocity_limiter_node rclcpp geometry_msgs)

  add_launch_test(test/test_integration.py TIMEOUT 90)
endif()

ament_package()
```

Use `ament_target_dependencies` or modern `target_link_libraries(... PUBLIC pkg::pkg)`, depending on the distribution's conventions. Newer distributions deprecate some older helper macros [Unverified: check the target distribution's migration notes].

### Unit Testing in Python with pytest

```python
# my_py_pkg/my_py_pkg/geometry_utils.py
import math


def normalize_angle(theta: float) -> float:
    """Wrap an angle in radians to (-pi, pi]."""
    if not math.isfinite(theta):
        raise ValueError("angle must be finite")
    wrapped = math.fmod(theta + math.pi, 2.0 * math.pi)
    if wrapped <= 0.0:
        wrapped += 2.0 * math.pi
    return wrapped - math.pi
```

```python
# my_py_pkg/test/test_geometry_utils.py
import math

import pytest

from my_py_pkg.geometry_utils import normalize_angle


@pytest.mark.parametrize(
    "theta, expected",
    [
        (0.0, 0.0),
        (math.pi, math.pi),
        (-math.pi, math.pi),            # lower boundary maps to +pi
        (3 * math.pi, math.pi),
        (math.pi / 2, math.pi / 2),
        (-3 * math.pi / 2, math.pi / 2),
    ],
)
def test_normalize_angle(theta, expected):
    assert normalize_angle(theta) == pytest.approx(expected, abs=1e-12)


@pytest.mark.parametrize("bad", [math.nan, math.inf, -math.inf])
def test_rejects_non_finite(bad):
    with pytest.raises(ValueError):
        normalize_angle(bad)
```

A pure-Python package (`ament_python`) registers its tests in `setup.py` and `package.xml`:

```python
# setup.py (excerpt)
setup(
    name="my_py_pkg",
    packages=["my_py_pkg"],
    install_requires=["setuptools"],
    tests_require=["pytest"],
    # ...
)
```

```xml
<test_depend>ament_copyright</test_depend>
<test_depend>ament_flake8</test_depend>
<test_depend>ament_pep257</test_depend>
<test_depend>python3-pytest</test_depend>
```

For `ament_cmake` packages that contain Python tests, use `ament_add_pytest_test(name test/test_x.py)` from `ament_cmake_pytest`.

### Node-Level Testing

A node-level test instantiates the node inside the test process, drives it through its public ROS interface, and spins an executor until a condition holds or a timeout expires.

#### System Under Test

```cpp
// include/my_robot_pkg/velocity_limiter_node.hpp
#pragma once
#include <algorithm>
#include <memory>

#include "geometry_msgs/msg/twist.hpp"
#include "rclcpp/rclcpp.hpp"

namespace my_robot_pkg
{

class VelocityLimiterNode : public rclcpp::Node
{
public:
  explicit VelocityLimiterNode(const rclcpp::NodeOptions & options = rclcpp::NodeOptions())
  : Node("velocity_limiter", options)
  {
    max_linear_ = declare_parameter<double>("max_linear", 1.0);      // m/s
    max_angular_ = declare_parameter<double>("max_angular", 1.5);    // rad/s

    pub_ = create_publisher<geometry_msgs::msg::Twist>("cmd_vel_limited", 10);
    sub_ = create_subscription<geometry_msgs::msg::Twist>(
      "cmd_vel_raw", 10,
      [this](geometry_msgs::msg::Twist::ConstSharedPtr msg) {
        geometry_msgs::msg::Twist out = *msg;
        out.linear.x = std::clamp(out.linear.x, -max_linear_, max_linear_);
        out.angular.z = std::clamp(out.angular.z, -max_angular_, max_angular_);
        pub_->publish(out);
      });
  }

private:
  double max_linear_, max_angular_;
  rclcpp::Publisher<geometry_msgs::msg::Twist>::SharedPtr pub_;
  rclcpp::Subscription<geometry_msgs::msg::Twist>::SharedPtr sub_;
};

}  // namespace my_robot_pkg
```

#### Test with a Fixture

```cpp
// test/test_velocity_limiter_node.cpp
#include <chrono>
#include <memory>

#include <gtest/gtest.h>

#include "geometry_msgs/msg/twist.hpp"
#include "my_robot_pkg/velocity_limiter_node.hpp"
#include "rclcpp/rclcpp.hpp"

using namespace std::chrono_literals;
using geometry_msgs::msg::Twist;

class VelocityLimiterTest : public ::testing::Test
{
protected:
  static void SetUpTestSuite() { rclcpp::init(0, nullptr); }
  static void TearDownTestSuite() { rclcpp::shutdown(); }

  void SetUp() override
  {
    rclcpp::NodeOptions opts;
    opts.parameter_overrides({{"max_linear", 0.5}, {"max_angular", 1.0}});
    sut_ = std::make_shared<my_robot_pkg::VelocityLimiterNode>(opts);

    helper_ = std::make_shared<rclcpp::Node>("test_helper");
    pub_ = helper_->create_publisher<Twist>("cmd_vel_raw", 10);
    sub_ = helper_->create_subscription<Twist>(
      "cmd_vel_limited", 10, [this](Twist::ConstSharedPtr m) { received_ = *m; got_ = true; });

    exec_.add_node(sut_);
    exec_.add_node(helper_);
  }

  void TearDown() override { exec_.remove_node(sut_); exec_.remove_node(helper_); }

  // Wait for a pub/sub match instead of sleeping for an arbitrary time.
  bool wait_for_connections(std::chrono::seconds timeout)
  {
    const auto deadline = std::chrono::steady_clock::now() + timeout;
    while (std::chrono::steady_clock::now() < deadline) {
      if (pub_->get_subscription_count() > 0 && sub_->get_publisher_count() > 0) {return true;}
      exec_.spin_some(10ms);
      std::this_thread::sleep_for(10ms);
    }
    return false;
  }

  bool spin_until_received(std::chrono::seconds timeout)
  {
    const auto deadline = std::chrono::steady_clock::now() + timeout;
    while (!got_ && std::chrono::steady_clock::now() < deadline) {
      exec_.spin_some(10ms);
    }
    return got_;
  }

  std::shared_ptr<my_robot_pkg::VelocityLimiterNode> sut_;
  std::shared_ptr<rclcpp::Node> helper_;
  rclcpp::Publisher<Twist>::SharedPtr pub_;
  rclcpp::Subscription<Twist>::SharedPtr sub_;
  rclcpp::executors::SingleThreadedExecutor exec_;
  Twist received_;
  bool got_{false};
};

TEST_F(VelocityLimiterTest, ClampsLinearVelocity)
{
  ASSERT_TRUE(wait_for_connections(5s));
  Twist cmd;
  cmd.linear.x = 3.0;
  pub_->publish(cmd);
  ASSERT_TRUE(spin_until_received(5s));
  EXPECT_DOUBLE_EQ(received_.linear.x, 0.5);
}

TEST_F(VelocityLimiterTest, PassesThroughValuesWithinLimits)
{
  ASSERT_TRUE(wait_for_connections(5s));
  Twist cmd;
  cmd.linear.x = 0.2;
  cmd.angular.z = -0.4;
  pub_->publish(cmd);
  ASSERT_TRUE(spin_until_received(5s));
  EXPECT_DOUBLE_EQ(received_.linear.x, 0.2);
  EXPECT_DOUBLE_EQ(received_.angular.z, -0.4);
}
```

**Key Points**

- The pattern is **wait for graph connection, then act, then spin until a condition or timeout**. Fixed `sleep` calls make tests slow on fast machines and flaky on slow ones.
- Initialize `rclcpp` once per suite, not once per test, because repeated init and shutdown cycles are a frequent source of instability.
- Use unique topic names or namespaces for each test when tests share a process, so state does not leak between cases.

#### Testing Services, Actions, and Parameters

- **Services**: create a client in the helper node, call `wait_for_service(timeout)`, send the request asynchronously, and spin until the future is ready (`rclcpp::spin_until_future_complete` in a bounded form).
- **Actions**: use `rclcpp_action::create_client`, send a goal, and assert on accepted/rejected status, feedback sequence, final result code, and cancellation behavior.
- **Parameters**: use `rclcpp::SyncParametersClient` or `AsyncParametersClient` to set and read values. Assert that invalid values are rejected through the node's `add_on_set_parameters_callback`.
- **Lifecycle nodes**: drive transitions (`configure`, `activate`, `deactivate`, `cleanup`, `shutdown`) through the lifecycle service interfaces and assert on the resulting state, including **error transitions** and recovery.

#### Mocking and Test Doubles

| Technique | Use |
| --- | --- |
| Dependency injection through interfaces | Replace hardware or ROS-facing dependencies with fakes in unit tests |
| `gmock` mocks | Verify call counts and arguments for abstract interfaces |
| Fake publisher in the test | Drive a node with scripted input sequences |
| Fake hardware component | A `ros2_control` mock hardware interface (`mock_components`) lets controller stacks run with no device |
| Recorded bag replay | Feed realistic sensor data into perception pipelines deterministically |

```cpp
class MotorDriver
{
public:
  virtual ~MotorDriver() = default;
  virtual bool set_velocity(double rad_s) = 0;
  virtual double read_velocity() const = 0;
};
```

```cpp
#include <gmock/gmock.h>

class MockMotorDriver : public MotorDriver
{
public:
  MOCK_METHOD(bool, set_velocity, (double), (override));
  MOCK_METHOD(double, read_velocity, (), (const, override));
};

TEST(Controller, CommandsDriverOncePerCycle)
{
  testing::StrictMock<MockMotorDriver> driver;
  EXPECT_CALL(driver, set_velocity(testing::DoubleNear(1.0, 1e-9)))
    .Times(1).WillOnce(testing::Return(true));
  // Controller under test receives `driver` by reference and runs one cycle here.
}
```

### Integration Testing with launch_testing

`launch_testing` starts real processes through the ROS 2 launch system and runs assertions in two phases: **active tests** run while the processes are alive, and **post-shutdown tests** run after they exit (for example, to check exit codes).

#### Example: Verifying a Launched Node

```python
# test/test_integration.py
import os
import time
import unittest

import launch
import launch_ros.actions
import launch_testing
import launch_testing.actions
import launch_testing.asserts
import pytest
import rclpy
from geometry_msgs.msg import Twist
from launch_testing_ros import WaitForTopics
from rclpy.node import Node


@pytest.mark.launch_test
def generate_test_description():
    limiter = launch_ros.actions.Node(
        package="my_robot_pkg",
        executable="velocity_limiter_node",
        name="velocity_limiter",
        parameters=[{"max_linear": 0.5, "max_angular": 1.0}],
        output="screen",
    )
    return (
        launch.LaunchDescription([
            limiter,
            launch_testing.actions.ReadyToTest(),   # signals that the active tests may begin
        ]),
        {"limiter": limiter},                        # exposed to tests by name
    )


class TestLimiterRuns(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        rclpy.init()

    @classmethod
    def tearDownClass(cls):
        rclpy.shutdown()

    def setUp(self):
        self.node = Node("integration_probe")

    def tearDown(self):
        self.node.destroy_node()

    def test_clamps_through_real_process(self):
        received = []
        self.node.create_subscription(Twist, "cmd_vel_limited", received.append, 10)
        pub = self.node.create_publisher(Twist, "cmd_vel_raw", 10)

        # Wait for the real node to match both endpoints (bounded).
        deadline = time.monotonic() + 10.0
        while time.monotonic() < deadline and (
            pub.get_subscription_count() == 0 or
            self.node.count_publishers("cmd_vel_limited") == 0
        ):
            rclpy.spin_once(self.node, timeout_sec=0.05)
        self.assertGreater(pub.get_subscription_count(), 0, "limiter never subscribed")

        msg = Twist()
        msg.linear.x = 5.0
        end = time.monotonic() + 5.0
        while not received and time.monotonic() < end:
            pub.publish(msg)                         # republish until delivered
            rclpy.spin_once(self.node, timeout_sec=0.1)

        self.assertTrue(received, "no output received")
        self.assertAlmostEqual(received[0].linear.x, 0.5, places=6)


@launch_testing.post_shutdown_test()
class TestProcessExit(unittest.TestCase):
    def test_exit_codes(self, proc_info):
        # A clean shutdown by SIGINT yields exit code 0 (or the signal exit code, per platform).
        launch_testing.asserts.assertExitCodes(proc_info)
```

**Key Points**

- `ReadyToTest()` marks the point at which tests start. Place it after the actions that must be running.
- `launch_testing.asserts.assertInStdout`, `assertSequentialStdout`, and `assertExitCodes` support output and exit-code checks, which are useful for tools that print results rather than publish them.
- `WaitForTopics` from `launch_testing_ros` collects messages from topics until all are received or a timeout expires. It reduces hand-rolled spin loops.
- Always **bound waits**. A test that can hang forever blocks the whole CI pipeline, so also set a `TIMEOUT` in CMake.

#### Example: Collecting Messages with WaitForTopics

```python
def test_limiter_publishes_state(self):
    topics = [("cmd_vel_limited", Twist)]
    with WaitForTopics(topics, timeout=10.0) as wait:
        # Publisher side is exercised elsewhere (for example a launched source node).
        self.assertTrue(wait.wait(), "topic never published")
        self.assertIn("cmd_vel_limited", wait.topics_received())
```

#### Alternative: launch_pytest

`launch_pytest` expresses the same ideas with pytest fixtures and avoids the `unittest` class structure:

```python
import launch
import launch.actions
import launch_pytest
import pytest


@launch_pytest.fixture
def launch_description():
    return launch.LaunchDescription([
        # ... actions ...
        launch_pytest.actions.ReadyToTest(),
    ])


@pytest.mark.launch(fixture=launch_description)
def test_something(launch_context):
    ...
```

Availability and fixture names vary by distribution [Unverified: confirm against the installed version].

#### Isolating Parallel Tests

Several tests running at once on the same host can see each other's nodes through DDS discovery and produce cross-talk. Mitigations:

- `colcon` assigns a unique `ROS_DOMAIN_ID` per test when running with `--parallel-workers` in many configurations. `ament_cmake_test` and `launch_testing` include domain-coordination helpers [Unverified: exact behavior depends on versions and settings].
- Restrict discovery to the local machine for test jobs:

```bash
export ROS_AUTOMATIC_DISCOVERY_RANGE=LOCALHOST      # recent distributions
# Older distributions: export ROS_LOCALHOST_ONLY=1
```

- Give each test unique namespaces and topic names, and avoid fixed names such as `/cmd_vel` for shared test infrastructure.
- Use `launch_testing`'s `get_free_domain_id`-style utilities where available, or assign IDs explicitly in CI.

### Time, Determinism, and Flakiness

#### Controlling Time

Tests that rely on wall-clock sleeps are slow and nondeterministic. Prefer:

- **`use_sim_time`** with a controlled `/clock` publisher (a fake clock node or the `rosbag2` player with `--clock`). Timers in the node under test then advance only when the test advances the clock.
- **Injectable clocks** in non-ROS logic: pass a `std::function<double()>` or `rclcpp::Clock` into classes so tests supply deterministic time.
- **Monotonic time** for timeouts in the test itself (`std::chrono::steady_clock`, `time.monotonic()`), never wall-clock time, which can jump.

```cpp
// Drive a node under simulated time from a test.
rclcpp::NodeOptions opts;
opts.parameter_overrides({{"use_sim_time", true}});
auto clock_pub = helper->create_publisher<rosgraph_msgs::msg::Clock>("/clock", 10);

rosgraph_msgs::msg::Clock c;
c.clock = rclcpp::Time(1, 0, RCL_ROS_TIME);        // t = 1.0 s
clock_pub->publish(c);
```

#### Flakiness Taxonomy

| Cause | Symptom | Remedy |
| --- | --- | --- |
| Fixed sleeps | Pass locally, fail on loaded CI | Wait on conditions with bounded timeouts |
| Discovery latency | First message lost | Wait for endpoint matching; or use `TRANSIENT_LOCAL` for state under test |
| QoS mismatch | Subscriber receives nothing | Align QoS; inspect with `ros2 topic info --verbose` |
| Cross-test interference | Failures only in parallel runs | Unique domain IDs, namespaces, `LOCALHOST` discovery |
| Shared global state | Order-dependent results | Reset in fixtures; avoid singletons |
| Resource starvation | Timeouts on busy runners | Generous but finite timeouts; limit parallelism |
| Unseeded randomness | Non-reproducible failures | Fix seeds and log them |
| Floating-point comparison | Spurious equality failures | `EXPECT_NEAR`, `pytest.approx` |

A **retry** wrapper can mask flakiness but should not replace root-cause analysis. Track flaky tests, quarantine them with a tracking issue, and fix them on a deadline.

A statistical view helps decide how many repetitions are needed to gain confidence. If a test fails independently with probability $p$ on each run, the probability of observing at least one failure in $n$ runs is:

$$P(\text{detect}) = 1 - (1 - p)^n$$

To detect a 1% flake with 95% confidence requires $n \ge \dfrac{\ln(0.05)}{\ln(0.99)} \approx 299$ repetitions. Repeating a suspect test in a loop (for example `colcon test --retest-until-fail 300`) follows from this calculation.

### Linting, Static Analysis, and Style

`ament_lint_auto` discovers every `ament_lint_*` package listed as a `<test_depend>` and registers it as a test, so style problems fail the same way a unit test does.

```bash
colcon test --packages-select my_robot_pkg
colcon test-result --verbose
```

| Checker | What It Catches |
| --- | --- |
| `ament_cppcheck` | Null dereferences, leaks, uninitialized variables |
| `ament_clang_tidy` | Modernization, bug-prone patterns, core guideline violations (requires a compile database) |
| `ament_cpplint` | Google-style rule violations |
| `ament_uncrustify` / `ament_clang_format` | Formatting differences |
| `ament_flake8` | PEP 8 and basic Python errors |
| `ament_pep257` | Docstring conventions |
| `ament_mypy` | Static type errors |
| `ament_copyright` | Missing or inconsistent license headers |
| `ament_xmllint` | `package.xml` schema violations |
| `ament_lint_cmake` | CMake style problems |

Configuration examples:

```ini
# setup.cfg or .flake8
[flake8]
max-line-length = 99
import-order-style = google
```

```yaml
# .clang-tidy
Checks: >
  bugprone-*,
  cppcoreguidelines-*,
  modernize-*,
  performance-*,
  readability-*,
  -modernize-use-trailing-return-type
WarningsAsErrors: 'bugprone-*'
```

Keep a documented, reviewed **suppression policy**: suppressions need an inline reason and are revisited periodically. Blanket disabling of checks erodes the value of the gate.

### Coverage Analysis

#### C++ with gcov/lcov

```bash
colcon build --packages-select my_robot_pkg \
  --cmake-args -DCMAKE_BUILD_TYPE=Debug \
               -DCMAKE_CXX_FLAGS="--coverage -O0" \
               -DCMAKE_C_FLAGS="--coverage -O0"
colcon test --packages-select my_robot_pkg
lcov --capture --directory build/my_robot_pkg --output-file coverage.info
lcov --remove coverage.info '/usr/*' '*/test/*' '/opt/ros/*' --output-file coverage.filtered.info
genhtml coverage.filtered.info --output-directory coverage_html
```

The `colcon-lcov-result` extension can automate collection and aggregation across workspace packages [Unverified: install and usage details vary by version].

#### Python

```bash
python3 -m pytest --cov=my_py_pkg --cov-branch --cov-report=term-missing --cov-report=xml
```

#### Interpreting Coverage

Common coverage metrics, from weakest to strongest:

| Metric | Meaning |
| --- | --- |
| Line | Fraction of lines executed |
| Branch | Fraction of conditional outcomes taken |
| MC/DC | Each condition independently affects the decision outcome (relevant to safety certification) |

$$\text{Coverage}_{\text{branch}} = \frac{\text{branches taken}}{\text{total branches}} \times 100\%$$

Coverage measures what was *executed*, not what was *verified*. A test with no assertions can reach 100% line coverage. Set a floor (for example, a minimum on changed lines in a pull request) rather than chasing a global number, and complement coverage with mutation testing where practical (for example `mutmut` for Python, `mull` for C++ [Unverified: tool maturity varies]).

Safety-related standards such as ISO 26262, IEC 61508, and ISO 13849 define their own coverage and verification expectations by integrity level. Applying them requires qualified tooling and process evidence beyond what a standard ROS 2 CI pipeline provides.

### Dynamic Analysis

#### Sanitizers

```bash
colcon build --packages-select my_robot_pkg \
  --cmake-args -DCMAKE_BUILD_TYPE=RelWithDebInfo \
               -DCMAKE_CXX_FLAGS="-fsanitize=address,undefined -fno-omit-frame-pointer" \
               -DCMAKE_EXE_LINKER_FLAGS="-fsanitize=address,undefined" \
               -DCMAKE_SHARED_LINKER_FLAGS="-fsanitize=address,undefined"
export ASAN_OPTIONS=detect_leaks=1:abort_on_error=1
colcon test --packages-select my_robot_pkg --event-handlers console_direct+
```

| Sanitizer | Detects | Notes |
| --- | --- | --- |
| **AddressSanitizer** | Use-after-free, buffer overflows, leaks | Roughly 2x slowdown; cannot combine with ThreadSanitizer |
| **UndefinedBehaviorSanitizer** | Signed overflow, misaligned access, invalid shifts | Low overhead |
| **ThreadSanitizer** | Data races between executor threads and callback groups | Run in a separate build; roughly 5-15x slowdown [Inference] |
| **MemorySanitizer** | Reads of uninitialized memory | Requires all dependencies instrumented; hard to apply to ROS stacks |

Middleware libraries sometimes trigger leak or race reports unrelated to your code. Maintain a suppression file for known third-party reports and review it regularly. Some distributions publish guidance or helper tooling for sanitizer builds of the core stack, so check current documentation.

#### Concurrency Testing

`MultiThreadedExecutor` with **reentrant** callback groups can run the same callback concurrently. Test shared-state access explicitly:

- Run node tests with `MultiThreadedExecutor` and several threads.
- Run under ThreadSanitizer.
- Stress with high publish rates and repeated runs to widen race windows.

### Performance and Real-Time Testing

#### What to Measure

| Quantity | Tooling | Notes |
| --- | --- | --- |
| Message rate | `ros2 topic hz` | Rate stability and jitter |
| Bandwidth | `ros2 topic bw` | Serialized size and rate |
| Latency | `ros2 topic delay` (needs `header.stamp`), `ros2_tracing` | Compare against the latency budget |
| Callback duration | `ros2_tracing` (LTTng based) | Executor and callback analysis |
| CPU and memory | `pidstat`, `top`, `/proc`, `valgrind --tool=massif` | Detect leaks and growth |
| Transport comparison | `performance_test` (Apex.AI) | Throughput and latency by RMW and QoS |

Latency should be evaluated with percentiles rather than means, since tail behavior drives real-time failures:

$$L_{p99} = \inf\{\, x : F(x) \ge 0.99 \,\}$$

where $F$ is the empirical cumulative distribution of measured latencies.

#### Regression Benchmarks

Benchmark tests run the same workload on each commit and compare against a baseline with a tolerance band. Isolate benchmark hardware (fixed CPU governor, pinned cores, no competing jobs) because shared CI runners produce noisy results. Fail the gate only on statistically meaningful regressions, for example by comparing medians across repeated runs.

```python
# Sketch: fail when the median latency regresses more than 20% against a stored baseline.
import json
import statistics


def check_regression(samples_ms, baseline_path, tolerance=0.20):
    with open(baseline_path) as f:
        baseline = json.load(f)["median_ms"]
    median = statistics.median(samples_ms)
    assert median <= baseline * (1.0 + tolerance), (
        f"median {median:.3f} ms exceeds baseline {baseline:.3f} ms by more than {tolerance:.0%}"
    )
```

#### Real-Time Checks

For nodes with real-time constraints, verify that the hot path performs no heap allocation, no blocking I/O, and no unbounded locks. Techniques include allocator hooks that fail a test if `malloc` is called inside the control loop, the `osrf_testing_tools_cpp` memory tools, and tracing of scheduling latency. Real-time behavior depends on kernel configuration (`PREEMPT_RT`), CPU isolation, and scheduling policy, so results from a general-purpose CI host do not transfer to the target [Inference].

### Simulation-Based and System Testing

Integration tests with mocked inputs verify wiring. **Simulation tests** verify closed-loop behavior: a navigation stack reaches a goal, a manipulator completes a pick, a safety monitor stops a vehicle.

#### Structure of a Simulation Test

1. Launch the simulator headless with a **fixed world**, **fixed seed**, and **fixed physics step**.
2. Launch the robot stack under test with `use_sim_time:=true`.
3. Send a scenario goal (for example a Nav2 `NavigateToPose` action goal).
4. Assert on **outcomes** (goal reached within tolerance, no collisions, time within a bound), not on exact trajectories.
5. Tear down all processes and verify clean exit.

$$\text{pass} \iff \lVert \mathbf{p}_{\text{final}} - \mathbf{p}_{\text{goal}} \rVert_2 \le \varepsilon_{\text{pos}} \;\wedge\; t_{\text{elapsed}} \le t_{\max} \;\wedge\; n_{\text{collisions}} = 0$$

Simulation is deterministic only if the simulator, physics engine, and seeds are pinned, and even then, multi-threaded physics and rendering may introduce small run-to-run variation [Unverified: depends on simulator and configuration]. Use tolerance-based assertions and repeat scenarios.

#### Scenario Matrix

| Dimension | Variations |
| --- | --- |
| Environment | Empty, cluttered, dynamic obstacles, narrow passages |
| Sensor condition | Nominal, noisy, dropout, delayed |
| Actuation | Nominal, saturated, degraded |
| Faults | Node crash, lifecycle failure, network loss, stale transforms |
| Initial state | Varied poses and mission states |

Property-based and scenario-generation approaches (for example, random obstacle placement with fixed seeds, logged for replay) expand coverage beyond hand-written cases.

### Replay and Regression with rosbag2

Recorded data supports **deterministic regression**: the same inputs should yield equal or acceptably similar outputs after a code change.

```bash
# Record
ros2 bag record -s mcap -o regression_scan_001 /scan /tf /tf_static /clock

# Replay deterministically with simulated time
ros2 bag play regression_scan_001 --clock --rate 1.0
```

A replay-based test typically:

1. Starts the node under test with `use_sim_time:=true`.
2. Plays the bag, publishing `/clock`.
3. Records the node's outputs to a second bag.
4. Compares outputs against a stored **golden** result with tolerances (for example, map occupancy differences, pose drift bounds).

Keep bag files small, anonymized if they contain people or locations, and stored in artifact storage or version-controlled with Git LFS rather than in ordinary Git history. Include metadata describing the software version, sensor calibration, and scenario.

### Hardware-in-the-Loop and Field Testing

| Stage | Purpose | Notes |
| --- | --- | --- |
| Software-in-the-loop (SIL) | Run production binaries against simulated devices | No hardware risk; catches integration bugs |
| Processor-in-the-loop (PIL) | Run on target compute hardware with simulated I/O | Catches performance, architecture, and driver issues |
| Hardware-in-the-loop (HIL) | Real controllers and actuators with a simulated plant or environment | Needs safe test rigs |
| Bench and field testing | Real robot in a controlled area | Needs a documented safety procedure |

Automate HIL runs from CI through a dedicated runner with a **hardware lock** (only one job at a time) and a **safe-state default** (e-stop engaged, power limited) so that a failed or aborted test cannot leave actuators energized. Physical tests must use independent safety hardware, and software assertions must never be the only protection.

### Security and Robustness Testing

- **Fuzzing**: feed malformed messages to node inputs, parsers, and deserializers (libFuzzer, AFL++, Atheris for Python). Targets include custom message decoders, file parsers (URDF, YAML, maps), and protocol adapters.
- **Fault injection**: drop, delay, duplicate, and reorder messages. Kill and restart nodes. Corrupt parameters. Verify that watchdogs and fallbacks engage.
- **Authentication and authorization**: with **SROS 2** (DDS Security applied to ROS 2), test that nodes without valid permissions cannot publish or subscribe, and that the enforcement strategy rejects unauthenticated participants.
- **Dependency scanning**: scan Python and system dependencies for known vulnerabilities, and pin versions.

```bash
# Enforce SROS 2 in a test environment
export ROS_SECURITY_KEYSTORE=$PWD/test_keystore
export ROS_SECURITY_ENABLE=true
export ROS_SECURITY_STRATEGY=Enforce
```

### Continuous Integration

#### Pipeline Stages

```mermaid
flowchart LR
    A["Commit / PR"] --> B["Dependency install (rosdep)"]
    B --> C["colcon build (warnings as errors)"]
    C --> D["Lint and static analysis"]
    D --> E["Unit and node tests"]
    E --> F["Integration tests (launch_testing)"]
    F --> G["Sanitizer and coverage builds"]
    G --> H["Simulation scenarios"]
    H --> I{"Gates passed?"}
    I -->|"Yes"| J["Merge / release candidate"]
    I -->|"No"| K["Report and block"]
    J --> L["Nightly: HIL, benchmarks, long soak"]
```

#### Example GitHub Actions Workflow

```yaml
name: ci
on:
  pull_request:
  push:
    branches: [main]

jobs:
  build-test:
    runs-on: ubuntu-24.04
    container:
      image: ros:jazzy-ros-base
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
        shell: bash
        run: |
          source /opt/ros/jazzy/setup.bash
          colcon build --event-handlers console_cohesion+ \
            --cmake-args -DCMAKE_BUILD_TYPE=RelWithDebInfo -DCMAKE_EXPORT_COMPILE_COMMANDS=ON

      - name: Test
        shell: bash
        env:
          ROS_AUTOMATIC_DISCOVERY_RANGE: LOCALHOST
        run: |
          source /opt/ros/jazzy/setup.bash
          source install/setup.bash
          colcon test --event-handlers console_direct+ --return-code-on-test-failure
          colcon test-result --verbose

      - name: Upload results
        if: always()
        uses: actions/upload-artifact@v4
        with:
          name: test-results
          path: |
            build/**/test_results/**/*.xml
            log/
```

The distribution name, container image tag, runner OS, and action versions above are illustrative and should be matched to the supported platform and current releases.

**Practices that keep CI reliable:**

- **Matrix builds** across supported ROS 2 distributions and compilers, so API drift is caught early.
- **Caching** of `ccache`, `colcon` build directories, and `rosdep` downloads for speed, with cache keys tied to dependency manifests.
- **Warnings as errors** in the build (`-Wall -Wextra -Wpedantic -Werror` for owned code), applied selectively to avoid failing on third-party headers.
- **Reproducible environments**: pinned container images and `vcs` repository files (`.repos`) with exact commits.
- **Test result publishing**: `colcon` writes JUnit-compatible XML that CI systems can render as trends, failures, and durations.
- **Nightly jobs** for slow suites: long soak tests, full simulation matrix, HIL runs, and benchmarks.

#### ROS Build Farm and Release Quality

For packages released to the ROS ecosystem, the ROS build farm (`ros_buildfarm`) builds source and binary packages per distribution and architecture, runs tests, and publishes status. Release tooling includes:

- **`bloom`** to generate release metadata and Debian/RPM packaging.
- **`catkin_generate_changelog`** and **`catkin_prepare_release`** (shared with the ROS 1 toolchain) to maintain `CHANGELOG.rst` and bump versions consistently.
- **`rosdep`** keys for every dependency, so `rosdep install` resolves all of them on a clean machine.

### Package Quality Practices

#### Quality Declarations

The ROS 2 **REP-2004** (Package Quality Categories) defines quality levels from 1 (highest) to 5, and a package documents its claims in a **Quality Declaration** file, `QUALITY_DECLARATION.md`. The declaration covers areas such as:

- Versioning policy (semantic versioning, stable public API).
- Change control and review process.
- Documentation (API docs, feature docs, license).
- Testing (unit and system tests, coverage, performance tests, linters).
- Dependencies (declared, and their own quality levels).
- Platform support.
- Security (vulnerability disclosure process).

A package can only claim a quality level if its declared dependencies meet at least that level [Unverified: confirm current REP wording and category criteria]. Even when a formal level is not pursued, the declaration works as a checklist of production-readiness evidence.

#### Versioning and API Stability

Semantic versioning, $\text{MAJOR.MINOR.PATCH}$, applies to the public interface of the package, including:

- Public C++ headers and Python modules.
- Message, service, and action definitions.
- Parameter names, types, and defaults.
- Topic, service, and action names and their QoS.
- Launch arguments and configuration file schemas.

Within a released distribution, ROS 2 packages in the core generally keep ABI and API stable, with only bug fixes and compatible changes, which is why many projects follow the same rule [Unverified: policy details vary by repository].

**Interface evolution rules for messages:**

| Change | Compatible? |
| --- | --- |
| Add a new field | Breaking at the wire level for DDS-based typesupport unless handled by type-compatibility mechanisms; treat as breaking unless verified |
| Rename a field | Breaking for generated code and tools |
| Change a field type | Breaking |
| Add a new message type | Compatible |
| Add a new optional parameter with a default | Compatible |

Recent ROS 2 distributions introduced type hashes (the REP-2011 evolution mechanism), so mismatched definitions can be detected at discovery time [Unverified: scope and exact behavior vary by distribution]. Test compatibility explicitly by building and running nodes against older and newer interface versions.

#### Documentation as a Quality Gate

- **API documentation** generated by Doxygen (C++) and Sphinx (Python), with `rosdoc2` as the ROS-oriented front end [Unverified: configuration varies by version].
- A **README** covering purpose, build, usage, parameters, topics, and limits.
- **Changelog** entries for each user-visible change.
- Example launch files and configuration that are themselves exercised by tests, so examples cannot silently rot.

#### Dependency Hygiene

```bash
# Check that every declared dependency resolves
rosdep check --from-paths src --ignore-src

# Detect undeclared or unused dependencies (tool availability varies)
colcon build --packages-select my_robot_pkg --event-handlers console_cohesion+
```

- Declare every dependency in `package.xml` using the correct tag: `<depend>`, `<build_depend>`, `<exec_depend>`, `<test_depend>`, `<buildtool_depend>`.
- Prefer **minimal public headers** and explicit exports so downstream packages do not inherit unnecessary transitive requirements.
- Pin third-party library versions for reproducibility and track security advisories.

#### Pull Request Checklist

| Item | Evidence |
| --- | --- |
| Tests added or updated for the change | Test diff |
| All tests, linters, and static analysis pass | CI status |
| Public API change reviewed and documented | Changelog, docs |
| No new compiler warnings | Build log |
| Parameter and interface changes backward compatible, or flagged breaking | Review notes |
| Performance impact measured for hot paths | Benchmark output |
| Safety-relevant change traced to hazard analysis | Linked record |

### Testing Specific Patterns

#### Lifecycle Nodes

```cpp
// Assert the lifecycle state machine behaves correctly, including failure.
TEST_F(LifecycleTest, ConfigureFailureReturnsToUnconfigured)
{
  auto node = std::make_shared<MyLifecycleNode>(bad_parameters_options());
  auto state = node->configure();
  EXPECT_EQ(state.id(), lifecycle_msgs::msg::State::PRIMARY_STATE_UNCONFIGURED);
}

TEST_F(LifecycleTest, ActivatesAndPublishes)
{
  node_->configure();
  node_->activate();
  EXPECT_EQ(node_->get_current_state().id(),
            lifecycle_msgs::msg::State::PRIMARY_STATE_ACTIVE);
  // Lifecycle publishers deliver messages only while the node is active.
}
```

#### Transforms (tf2)

- Publish known transforms from a `StaticTransformBroadcaster` in the test, then query with a `tf2_ros::Buffer`.
- Test **stale transform**, **extrapolation**, and **missing frame** behavior, since they are common production failures.
- Compare orientations using quaternion distance rather than component equality, because $q$ and $-q$ represent the same rotation:

$$d(q_1, q_2) = 1 - \lvert q_1 \cdot q_2 \rvert^2$$

#### Components and Composition

- Test components both **standalone** and **loaded into a container** (`component_container`, `component_container_mt`), because composition changes threading and intra-process behavior.
- With intra-process communication enabled, verify that message ownership semantics (unique pointers) behave as expected and that no consumer mutates shared data.

#### Parameters and Configuration

- Validate each YAML configuration file shipped with the package by loading it in a test, ensuring that every key maps to a declared parameter and that values pass validation.
- Test the `ParameterDescriptor` ranges and the on-set callback rejection behavior.
- Consider the `generate_parameter_library` approach to generate typed, validated parameter code from a declarative schema [Unverified: package maturity and API vary].

### Common Pitfalls

1. **Sleeping instead of synchronizing**, which creates both slow and flaky tests.
2. **Unbounded waits** that hang CI. Use timeouts at every level: wait loops, test targets, and the pipeline job.
3. **Re-initializing `rclcpp` repeatedly** in one process, which can destabilize tests. Initialize once per suite.
4. **QoS mismatches in test helpers**: a default reliable subscriber will not receive from a best-effort sensor publisher. Match QoS to the publisher under test.
5. **Ignoring discovery time**: the first publish after node creation may reach no subscribers.
6. **Cross-test interference** from shared DDS domains or fixed topic names.
7. **Testing only the happy path**: omit failure modes (timeouts, invalid parameters, lost inputs) and they surface in production.
8. **Asserting exact floating-point equality** or exact trajectories in simulation.
9. **Treating coverage as a goal** rather than a signal.
10. **Disabling linters globally** to make a build pass, instead of fixing or locally suppressing with a reason.
11. **Mixing wall time and ROS time** in assertions.
12. **No teardown discipline**: leaked processes, nodes, or shared memory segments from one test break the next.
13. **Letting tests depend on host state** (installed packages, environment variables, files outside the workspace).
14. **Skipping tests on the target platform**: results on a developer laptop do not guarantee behavior on embedded hardware or a real-time kernel [Inference].

### Quality Gate Summary

| Gate | Tooling | Blocks Merge |
| --- | --- | --- |
| Build with warnings as errors | `colcon build` | Yes |
| Lint and style | `ament_lint_auto` | Yes |
| Static analysis | `clang-tidy`, `cppcheck` | Yes for high-severity checks |
| Unit and node tests | `gtest`, `pytest` | Yes |
| Integration tests | `launch_testing` | Yes |
| Sanitizer run | ASan/UBSan (TSan separately) | Yes on a scheduled or per-PR basis |
| Coverage floor on changed lines | `lcov`, `coverage.py` | Yes (policy-dependent) |
| Documentation build | Doxygen, Sphinx | Yes |
| Performance regression | Benchmarks | Warn on PR, block on nightly |
| Simulation scenarios | Gazebo and others | Nightly, with a smoke subset per PR |
| HIL | Dedicated rig | Release gate |

**Conclusion**

Reliable ROS 2 packages come from layering complementary evidence: fast unit tests for logic, node-level tests for interfaces and parameters, launch-based integration tests for real processes, simulation and replay for closed-loop behavior, and hardware tests for the physical truth. Determinism comes from controlled time, isolated DDS domains, explicit synchronization, and bounded waits. Package quality extends beyond tests to linting, static and dynamic analysis, documented interfaces, declared dependencies, semantic versioning, and a repeatable CI and release pipeline. Together, these practices make regressions visible early, make failures reproducible, and give maintainers measurable grounds for trusting a release.

**Next Steps**

- Author a Quality Declaration for an existing package and identify which REP-2004 criteria it does not yet meet
- Add a ThreadSanitizer CI job for packages that use `MultiThreadedExecutor` or reentrant callback groups
- Build a rosbag2-based golden-output regression suite for a perception or localization node
- Set up headless Gazebo scenarios with seeded randomization for navigation regression testing
- Explore `ros2_tracing` for callback-latency analysis and executor profiling
- Introduce fuzzing harnesses for message deserializers and configuration parsers
- Study mutation testing to evaluate whether existing assertions detect real defects
- Design a HIL rig with hardware locking and safe-state defaults for nightly runs

**Related Topics**

- ament build system and CMake packaging conventions
- `ros2_control` mock hardware and controller testing
- Nav2 behavior tree and plugin testing
- SROS 2 policy testing and keystore management in CI
- ROS 2 release engineering with `bloom` and the build farm
- Safety standards (ISO 26262, IEC 61508, ISO 13849) and verification evidence
- Real-time Linux tuning and latency validation
- Interface evolution, type hashes, and wire compatibility