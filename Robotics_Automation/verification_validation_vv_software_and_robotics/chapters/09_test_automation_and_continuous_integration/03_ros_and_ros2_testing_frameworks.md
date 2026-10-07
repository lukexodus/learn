## ROS and ROS2 Testing Frameworks

### Overview

ROS (Robot Operating System) and ROS 2 provide dedicated testing infrastructure that extends standard language-native unit test frameworks (gtest for C++, unittest/pytest for Python) with the ability to instantiate node graphs, publish/subscribe to topics, invoke services and actions, and assert on runtime communication behavior. This addresses a gap that plain unit testing cannot close: ROS systems are fundamentally distributed, asynchronous, and message-driven, so their correctness often depends on inter-node communication timing and message content rather than isolated function logic alone. Within V&V, ROS testing frameworks sit primarily at the integration and system test levels of the test automation pyramid, verifying that nodes correctly conform to their message-passing contracts.

### ROS 1: `rostest`

`rostest` is ROS 1's extension of the standard XML-based `roslaunch` mechanism to support automated test execution.

- Built on top of `roslaunch`, meaning a `rostest` file uses the same XML launch syntax, with a designated `<test>` tag identifying the executable that performs assertions.
- Under the hood, `rostest` wraps `unittest` (Python) or `gtest` (C++), so individual test cases still use those frameworks' assertion macros/methods; `rostest` itself is responsible for bringing up the full node graph the test depends on, then tearing it down after execution.
- A `rostest` XML file resembles a normal launch file but is invoked via `rostest` rather than `roslaunch`, and the framework enforces that the designated test node's exit code determines pass/fail.

```xml
<!-- test/sensor_filter.test -->
<launch>
  <node name="sensor_publisher" pkg="my_robot" type="fake_sensor_node.py"/>
  <node name="filter_node" pkg="my_robot" type="filter_node.py"/>
  <test test-name="filter_output_test" pkg="my_robot" type="test_filter_output.py"/>
</launch>
```

```python
# test/test_filter_output.py
import unittest
import rospy
import rostest
from std_msgs.msg import Float64

class TestFilterOutput(unittest.TestCase):
    def setUp(self):
        self.received = None
        rospy.init_node('test_filter_output')
        rospy.Subscriber('/filtered_value', Float64, self._callback)

    def _callback(self, msg):
        self.received = msg.data

    def test_receives_filtered_value(self):
        rospy.sleep(2.0)  # allow time for message propagation
        self.assertIsNotNone(self.received, "No message received on /filtered_value")
        self.assertGreaterEqual(self.received, 0.0)

if __name__ == '__main__':
    rostest.rosrun('my_robot', 'filter_output_test', TestFilterOutput)
```

[Inference] Because `rostest` relies on wall-clock waits (`rospy.sleep`) to allow asynchronous message propagation, tests built this way are prone to timing-dependent flakiness on loaded CI runners; the appropriate wait duration is environment-dependent rather than a fixed constant.

### ROS 2: `launch_testing`

ROS 2 replaces `rostest` with `launch_testing`, integrated with the `launch` framework used for all ROS 2 process orchestration, and adds first-class support for pre-shutdown and post-shutdown test phases.

- **Pre-shutdown tests**: Run while the launched node graph is still active — used for asserting on topic messages, service responses, and runtime behavior.
- **Post-shutdown tests**: Run after all launched processes have exited — used for asserting on exit codes, stdout/stderr content, or crash-free termination.
- Test files typically follow the naming convention `<name>_test.py` or `test_<name>.py`, and are registered with `colcon test` via `ament_add_pytest_test` or the `launch_testing_ament_cmake` CMake macros.

```python
# test/test_filter_node.launch.py
import unittest
import launch
import launch_ros.actions
import launch_testing.actions
import rclpy
from rclpy.node import Node
from std_msgs.msg import Float64
import pytest


@pytest.mark.launch_test
def generate_test_description():
    filter_node = launch_ros.actions.Node(
        package='my_robot',
        executable='filter_node',
        name='filter_node'
    )
    return launch.LaunchDescription([
        filter_node,
        launch_testing.actions.ReadyToTest()
    ])


class TestFilterNodeActive(unittest.TestCase):
    def setUp(self):
        rclpy.init()
        self.node = rclpy.create_node('test_filter_active')
        self.received = []
        self.node.create_subscription(
            Float64, '/filtered_value', self._callback, 10
        )

    def tearDown(self):
        self.node.destroy_node()
        rclpy.shutdown()

    def _callback(self, msg):
        self.received.append(msg.data)

    def test_publishes_within_timeout(self):
        end_time = self.node.get_clock().now().nanoseconds + 3_000_000_000
        while (self.node.get_clock().now().nanoseconds < end_time
               and not self.received):
            rclpy.spin_once(self.node, timeout_sec=0.1)
        self.assertTrue(len(self.received) > 0, "No message received within timeout")


@launch_testing.post_shutdown_test()
class TestFilterNodeShutdown(unittest.TestCase):
    def test_exit_code(self, proc_info, filter_node):
        launch_testing.asserts.assertExitCodes(proc_info, process=filter_node)
```

**Key Points**

- `generate_test_description()` is the required entry point: it returns a `LaunchDescription` including the `ReadyToTest()` action, which signals to the framework that active-phase test classes may begin running.
- Active-phase test classes are plain `unittest.TestCase` subclasses; ROS 2's `rclpy` context is initialized/torn down explicitly per test rather than implicitly by the framework, giving finer-grained control than `rostest` offered.
- Post-shutdown test classes are decorated with `@launch_testing.post_shutdown_test()` and receive `proc_info` (process exit metadata) as a fixture-like argument, enabling assertions like `assertExitCodes` without needing the process still running.

### Comparison: `rostest` vs. `launch_testing`

| Aspect | ROS 1 `rostest` | ROS 2 `launch_testing` |
| --- | --- | --- |
| Launch description format | XML (`roslaunch` syntax) | Python (`launch` API), also supports XML/YAML |
| Post-shutdown assertions | Not natively supported | First-class (`post_shutdown_test`) |
| Underlying unit framework | `unittest` / `gtest` | `unittest` / `gtest`, integrated via `ament` |
| Build/test integration | `catkin` test targets | `colcon test` / `ament_add_pytest_test` |
| Async message waiting | Manual `rospy.sleep` polling | Manual `rclpy.spin_once` polling (same underlying pattern) |

### C++ Testing with `gtest` in ROS 2

For nodes implemented in C++, ROS 2 integrates standard Google Test (`gtest`) via `ament_cmake_gtest`, typically for unit-level tests of node logic isolated from the communication layer (e.g., testing a pure computation class that a node wraps, rather than the node's ROS interface directly). This keeps the fast/isolated unit test layer of the automation pyramid separate from the slower `launch_testing`-based integration layer.

```cpp
// test/test_filter_logic.cpp
#include <gtest/gtest.h>
#include "my_robot/filter_logic.hpp"

TEST(FilterLogicTest, ClampsNegativeInputToZero) {
    FilterLogic filter;
    EXPECT_DOUBLE_EQ(filter.process(-5.0), 0.0);
}

TEST(FilterLogicTest, PassesThroughValidRange) {
    FilterLogic filter;
    EXPECT_DOUBLE_EQ(filter.process(3.2), 3.2);
}
```

```cmake
# CMakeLists.txt excerpt
find_package(ament_cmake_gtest REQUIRED)
ament_add_gtest(test_filter_logic test/test_filter_logic.cpp)
target_link_libraries(test_filter_logic filter_logic_lib)
```

### Simulation-Backed System Testing (Gazebo Integration)

Beyond node-graph-level integration tests, ROS 2 system-level V&V commonly executes `launch_testing` scenarios against a Gazebo-simulated robot rather than fake publisher nodes, verifying closed-loop behavior (e.g., does a navigation node correctly avoid a simulated obstacle) that pure message-mocking cannot validate.

```mermaid
graph TD
    A[launch_testing description] --> B[Launch Gazebo headless]
    B --> C[Spawn robot model]
    C --> D[Launch node(s) under test]
    D --> E[Publish simulated sensor/scenario data]
    E --> F[Subscribe to control output topics]
    F --> G{Assertions on behavior}
    G -->|Pass| H[Post-shutdown exit code check]
    G -->|Fail| I[Report failure with topic trace]
```

[Inference] Gazebo-backed test stages are typically reserved for nightly or merge-gate CI runs rather than per-commit execution, since simulator startup and physics-step time add substantial duration compared to pure `launch_testing` node-graph tests; the exact threshold depends on available CI compute and simulation fidelity requirements.

### Testing Actions and Services

ROS 2 actions (long-running, preemptible goals) and services (synchronous request/response) require distinct testing patterns from topic pub/sub:

- **Service testing**: A test node creates a client, calls the service synchronously (`call_async` + `spin_until_future_complete`), and asserts on the response object's fields.
- **Action testing**: A test node creates an action client, sends a goal, and asserts on the sequence of feedback messages and the terminal result/status code (`GoalStatus.STATUS_SUCCEEDED`, etc.) — verification here often needs to cover cancellation and preemption paths explicitly, since these are common sources of unhandled-state defects in action servers.

### Common Pitfalls

- Relying on fixed-duration sleeps instead of polling/timeout loops for asynchronous message assertions, producing flaky tests under variable CI load
- Testing node logic exclusively through the ROS communication layer (`launch_testing`) rather than extracting pure logic into plain classes testable via fast `gtest`/`unittest`, inflating the test pyramid's expensive upper layers
- Omitting post-shutdown exit code assertions, allowing nodes that crash after producing correct output to pass undetected
- Neglecting to test action server cancellation/preemption paths, leaving a common class of robotics defects unverified

### Related Topics

- Test Automation Frameworks and Strategy
- Continuous Integration and Continuous Testing Pipelines
- Hardware-in-the-Loop (HIL) Testing for Robotics
- Gazebo Simulation for System-Level Verification
- ROS 2 Action and Service Design Patterns
- Flaky Test Detection and Quarantine Strategies