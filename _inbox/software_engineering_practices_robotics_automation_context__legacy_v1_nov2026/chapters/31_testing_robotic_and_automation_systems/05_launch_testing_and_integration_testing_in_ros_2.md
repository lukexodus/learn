## Launch Testing and Integration Testing in ROS 2


### Overview

**Integration testing** checks that independently developed software modules work correctly once they are connected. In ROS 2 the modules are nodes. Autoware's testing guidelines call the special case of testing a single node a *component test*. [autoware](https://docs.autoware.org/main/contributing/testing-guidelines/integration-testing/)

**Launch testing** is the ROS 2 mechanism for this. Both the nodes under test and the tests are started from a Python launch file that resembles an ordinary ROS 2 Python launch file, and the framework builds on Python's standard `unittest` module. A test therefore starts real processes, lets them talk over the real middleware, and asserts on what a test node observes and on how the processes behave and exit. [ros](https://docs.ros.org/en/rolling/Tutorials/Intermediate/Testing/Integration.html)

**Key Points**

- Unit tests validate one narrow piece of functionality, while integration tests validate interactions between pieces. In ROS 2 this usually means launching a system of one or several nodes, for example a simulator plus a navigation stack. [ros](https://docs.ros.org/en/rolling/Tutorials/Intermediate/Testing/Integration.html)
- Integration tests find defects that unit tests cannot reach:
  - non-matching topics, different message types, and incompatible QoS settings; [autoware](https://docs.autoware.org/main/contributing/testing-guidelines/integration-testing/)
  - timing issues, network delays, I/O failures, and problems under high CPU or memory load. [autoware](https://docs.autoware.org/main/contributing/testing-guidelines/integration-testing/)
- The lifecycle has two phases: **active tests** run while the nodes are alive, and **post-shutdown tests** run after the nodes have stopped.
- Isolation is part of the design. Nodes belonging to different tests should not talk to each other even when the tests run in parallel, which the ROS test runner achieves by picking unique ROS domain IDs. [ros](https://docs.ros.org/en/rolling/Tutorials/Intermediate/Testing/Integration.html)
- Launch tests are slow and coarse compared with unit tests. Keep decision logic in unit and component tests, and use launch tests for wiring, configuration, lifecycle, QoS, and process-level behavior.
- Fixed delays make launch tests fragile. Prefer waiting on observable conditions with bounded timeouts.
- Several details below are version-dependent. The **Verification Status** section at the end separates what was checked against sources from what comes from background knowledge.

### Terminology

| Term | Definition |
| --- | --- |
| **Node** | A ROS 2 process (or component) that publishes, subscribes, serves, or calls |
| **Launch file** | A script that starts and configures processes and nodes |
| **Launch test** | A test file that combines a launch description with `unittest` test cases |
| **Test description** | The function `generate_test_description()` that returns the launch description for the test |
| **ReadyToTest** | A launch action that signals the framework to start the active tests |
| **Active test** | A test case that runs concurrently with the launched processes |
| **Post-shutdown test** | A test case that runs after the launched processes have terminated |
| **`proc_info` / `proc_output`** | Objects injected into tests that expose process exit information and captured output |
| **Component test** | An integration test of a single node |
| **Smoke test** | A minimal test that the node starts and stops cleanly |
| **Domain ID** | The ROS 2 network partition identifier. Nodes in different domains do not communicate |
| **QoS** | Quality of Service profile (reliability, durability, history, and so on) |
| **System under test (SUT)** | The nodes and configuration being verified |

### Where Launch Testing Fits

```mermaid
flowchart LR
    A[Unit tests<br/>pure logic, no ROS graph] --> B[Component tests, in-process<br/>node class + fake collaborators]
    B --> C[Launch tests<br/>real processes, real middleware]
    C --> D[Simulation or HIL<br/>plant model or real hardware]
    D --> E[Field]
    style C fill:#e8f5e9,stroke:#2e7d32
```

| Concern | Best Level |
| --- | --- |
| Control law, state machine, parsing | Unit test (no middleware) |
| Node callback wiring using in-process doubles | In-process component test |
| Node starts, loads parameters, exits cleanly | Launch test (smoke) |
| Topic names, message types, QoS compatibility between nodes | Launch test |
| Multi-node data flow, service and action contracts | Launch test |
| Startup order, restart, shutdown behavior | Launch test |
| Real-time latency and jitter | Measurement on the target (launch tests give indicative numbers only) |
| Physical dynamics | Simulation, HIL, or rig |

### How launch_testing Works

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 960 130" role="img" aria-label="launch_testing lifecycle">
<title>launch_testing Lifecycle (svg_diagram)</title>
<text x="480" y="20" text-anchor="middle" font-size="16" font-family="sans-serif" font-weight="bold" fill="currentColor">launch_testing Lifecycle (svg_diagram)</text>
<rect x="10" y="45" width="140" height="60" rx="6" fill="#dbeafe" stroke="#2563eb" stroke-width="2" />
<text x="80" y="72" text-anchor="middle" font-size="12" font-family="sans-serif" fill="#222">Test description</text>
<text x="80" y="90" text-anchor="middle" font-size="11" font-family="sans-serif" fill="#222">(what to launch)</text>
<rect x="170" y="45" width="140" height="60" rx="6" fill="#dbeafe" stroke="#2563eb" stroke-width="2" />
<text x="240" y="80" text-anchor="middle" font-size="12" font-family="sans-serif" fill="#222">Processes start</text>
<rect x="330" y="45" width="140" height="60" rx="6" fill="#fef3c7" stroke="#b45309" stroke-width="2" />
<text x="400" y="80" text-anchor="middle" font-size="12" font-family="sans-serif" fill="#222">ReadyToTest</text>
<rect x="490" y="45" width="140" height="60" rx="6" fill="#dcfce7" stroke="#15803d" stroke-width="2" />
<text x="560" y="72" text-anchor="middle" font-size="12" font-family="sans-serif" fill="#222">Active tests</text>
<text x="560" y="90" text-anchor="middle" font-size="11" font-family="sans-serif" fill="#222">(concurrent)</text>
<rect x="650" y="45" width="140" height="60" rx="6" fill="#fee2e2" stroke="#b91c1c" stroke-width="2" />
<text x="720" y="80" text-anchor="middle" font-size="12" font-family="sans-serif" fill="#222">Shutdown</text>
<rect x="810" y="45" width="140" height="60" rx="6" fill="#dcfce7" stroke="#15803d" stroke-width="2" />
<text x="880" y="72" text-anchor="middle" font-size="12" font-family="sans-serif" fill="#222">Post-shutdown</text>
<text x="880" y="90" text-anchor="middle" font-size="11" font-family="sans-serif" fill="#222">tests</text>
<line x1="150" y1="75" x2="168" y2="75" stroke="#555" stroke-width="2" marker-end="url(#arr)" />
<line x1="310" y1="75" x2="328" y2="75" stroke="#555" stroke-width="2" marker-end="url(#arr)" />
<line x1="470" y1="75" x2="488" y2="75" stroke="#555" stroke-width="2" marker-end="url(#arr)" />
<line x1="630" y1="75" x2="648" y2="75" stroke="#555" stroke-width="2" marker-end="url(#arr)" />
<line x1="790" y1="75" x2="808" y2="75" stroke="#555" stroke-width="2" marker-end="url(#arr)" />
</svg>

The documented flow is: `launch_test` launches the nodes from `generate_test_description`, runs the active test class, shuts the nodes down, and then runs the post-shutdown test class. Related documented capabilities: [ros](https://docs.ros.org/en/iron/p/launch_testing/)

- Exit codes, stdout and stderr, and the launch command lines of all processes are available to tests. [ros](https://docs.ros.org/en/iron/p/launch_testing/)
- Tests can fail when a process dies unexpectedly, and some tests run concurrently with the launch and can interact with the running processes. [ros](https://docs.ros.org/en/iron/p/launch_testing/)
- The launch description must include a `ReadyToTest` action, which tells the framework it is safe to start the active tests. [ros](https://docs.ros.org/en/humble/p/launch_testing/)
- The dictionary returned alongside the launch description can pass objects to the test cases. [autoware](https://docs.autoware.org/main/contributing/testing-guidelines/integration-testing/)

```mermaid
sequenceDiagram
    participant R as Test runner
    participant L as Launch system
    participant S as Nodes under test
    participant T as Active test (test node)
    R->>L: load generate_test_description()
    L->>S: start processes
    L->>R: ReadyToTest reached
    R->>T: run active tests
    T->>T: wait for readiness (graph connected)
    T->>S: stimulus (publish / service call)
    S-->>T: response (message / reply)
    T->>T: assert, with bounded timeout
    R->>L: active tests finished, shut down
    L->>S: terminate processes
    S-->>R: exit codes and output
    R->>R: run post-shutdown tests
```

### Project Setup

#### Dependencies

Autoware's example declares `ros_testing` as a test dependency and registers the test with `add_ros_test`, giving a timeout in seconds. The ROS 2 tutorial uses the `launch_testing_ament_cmake` package, which provides `add_launch_test`, and notes that `launch_testing_ros` provides helpers such as `WaitForTopics`. [autoware](https://docs.autoware.org/main/contributing/testing-guidelines/integration-testing/)[ros](https://docs.ros.org/en/rolling/Tutorials/Intermediate/Testing/Integration.html)

```xml
<!-- package.xml (illustrative; check the exact set against your distro's tutorial) -->
<test_depend>launch</test_depend>
<test_depend>launch_ros</test_depend>
<test_depend>launch_testing</test_depend>
<test_depend>launch_testing_ament_cmake</test_depend>
<test_depend>launch_testing_ros</test_depend>
<test_depend>ros_testing</test_depend>
<test_depend>rclpy</test_depend>
```

```cmake
# CMakeLists.txt
if(BUILD_TESTING)
  find_package(ros_testing REQUIRED)       # [Unverified: exact find_package line]
  add_ros_test(
    test/safety_gate_nominal.test.py
    TIMEOUT 60
  )
  # Install any data files the test needs (same pattern as the Autoware example)
  install(DIRECTORY test/data/ DESTINATION share/${PROJECT_NAME}/test/data/)
endif()
```

- `add_ros_test` vs. `add_launch_test`: `add_ros_test` runs the test in a unique `ROS_DOMAIN_ID`, which avoids interference between tests running in parallel. Prefer it for any test that uses the ROS graph. `add_launch_test` is the lower-level macro. Check whether it provides the same domain isolation in your distro before relying on it [Unverified]. [autoware](https://docs.autoware.org/main/contributing/testing-guidelines/integration-testing/)
- File naming: Autoware's example uses a `*.test.py` file name and marks the description function with `@pytest.mark.launch_test`. [autoware](https://docs.autoware.org/main/contributing/testing-guidelines/integration-testing/)
- For pure-Python (`ament_python`) packages, tests are normally collected through pytest using the same marker. The packaging details (`setup.py`, test entry points) differ from the CMake flow, so follow your distro's documentation [Unverified].

#### Running

A single test can be run with `ros2 test <file>`, and the whole package with `colcon test --packages-select <pkg>`. Results are checked with `colcon test-result --all --verbose`, which reports per-file XUnit results. The standalone `launch_test <file>` command also exists. Each test should emit an XUnit file, which common CI tooling can parse. [integration testing +2](https://docs.autoware.org/main/contributing/testing-guidelines/integration-testing/)

```bash
colcon build --packages-up-to robot_gateway
source install/setup.bash

ros2 test src/robot_gateway/test/safety_gate_nominal.test.py   # one file, quick loop
colcon test --packages-select robot_gateway                    # whole package
colcon test-result --all --verbose                             # summarize XUnit results
```

### Anatomy of a Launch Test

#### 1. The Test Description

`generate_test_description` plays the role that `generate_launch_description` plays in an ordinary launch file. It returns the launch description and, optionally, a dictionary of objects for the tests. [ros](https://docs.ros.org/en/rolling/Tutorials/Intermediate/Testing/Integration.html)

```python
@pytest.mark.launch_test
def generate_test_description():
    node_under_test = launch_ros.actions.Node(
        package='robot_gateway', executable='safety_gate', name='safety_gate',
        parameters=[{'stop_distance_m': 0.30, 'scan_timeout_s': 0.5}],
        output='screen',   # [Unverified: whether output must be 'screen' for proc_output assertions]
    )
    return (
        launch.LaunchDescription([
            node_under_test,
            launch_testing.actions.ReadyToTest(),
        ]),
        {'node_under_test': node_under_test},
    )
```

#### 2. Choosing When Tests Start

| Technique | Mechanism | Trade-off |
| --- | --- | --- |
| **Immediate `ReadyToTest`** | Put it directly in the launch description and let the active tests wait on conditions | Most robust. Readiness logic lives in the tests, where it can be bounded and reported |
| **Timer-delayed `ReadyToTest`** | The ROS tutorial wraps `ReadyToTest` in a `TimerAction` that starts the tests 0.5 s later. Autoware uses 1 s to let a map loader finish initializing. | Simple, but a fixed delay is a guess. It is too short on a loaded CI runner and wastes time on a fast one [Inference] |
| **Event-driven readiness** | Register launch event handlers (process start, process output) that trigger `ReadyToTest` | Ties readiness to a real event. Exact handler APIs vary by version [Unverified] [ros](https://docs.ros.org/en/rolling/Tutorials/Intermediate/Testing/Integration.html)[autoware](https://docs.autoware.org/main/contributing/testing-guidelines/integration-testing/) |

Recommended pattern [Inference]: signal `ReadyToTest` early, then have each active test explicitly wait for the graph (subscriber and publisher counts, first message, service availability) with a timeout.

#### 3. Active Tests

An active test is a `unittest.TestCase` subclass in the launch test file, and it runs while the nodes are alive. It usually creates its own node and subscription to observe outputs. Every launched process, plus the test node, shares the same domain. [autoware](https://docs.autoware.org/main/contributing/testing-guidelines/integration-testing/)

#### 4. Post-Shutdown Tests

A post-shutdown test is a class decorated with `@launch_testing.post_shutdown_test()`. The standard check is `launch_testing.asserts.assertExitCodes(proc_info)`, which verifies the node launched without error and exited cleanly. [autoware](https://docs.autoware.org/main/contributing/testing-guidelines/integration-testing/)

```python
@launch_testing.post_shutdown_test()
class TestShutdown(unittest.TestCase):
    def test_exit_codes(self, proc_info):
        launch_testing.asserts.assertExitCodes(proc_info)
```

`assertExitCodes` accepts an `allowable_exit_codes` argument (default is the OK exit code) and can be scoped to a process. If your node legitimately exits with a different code when stopped by a signal, list it explicitly instead of weakening the check. [ros](https://docs.ros.org/en/humble/p/launch_testing/)

#### 5. Process Output and Exit Assertions

The framework provides `assertInStdout`, `assertSequentialStdout`, and `assertExitCodes`, and the `proc_output` and `proc_info` objects expose waiting variants. [ros](https://docs.ros.org/en/humble/p/launch_testing/)

| Facility | Purpose |
| --- | --- |
| `proc_output.assertWaitFor(msg, process=None, cmd_args=None, *, strict_proc_matching=True, timeout=10)` | Block until the process prints a message, or fail after the timeout |
| `launch_testing.asserts.assertInStdout(...)` | Assert that text appears in captured output |
| `launch_testing.asserts.assertSequentialStdout(...)` | Assert that output lines appear in a given order |
| `proc_info.assertWaitForShutdown(process, cmd_args=None, *, timeout=10)` | Block until a process exits |
| `launch_testing.asserts.assertExitCodes(...)` | Check exit codes (typically in a post-shutdown test) [ros](https://docs.ros.org/en/humble/p/launch_testing/__README.html)[ros](https://docs.ros.org/en/humble/p/launch_testing/__README.html) |

The `@launch_testing.markers.keep_alive` decorator keeps the launch alive long enough for tests to run, which matters when the launched process exits on its own, as in the README's hello-world example. For long-running nodes it is normally unnecessary [Inference]. [ros](https://docs.ros.org/en/humble/p/launch_testing/__README.html)

Asserting on log text couples a test to message wording. Prefer assertions on topics, services, and parameters, and keep log assertions for checks such as "the node reported its configuration."

#### 6. Test Arguments

Launch arguments declared in the test description can be reached from the test through an injected `test_args` dictionary, and in the launch description through `LaunchConfiguration`. This allows one test file to be parametrized by command line [Unverified: exact command-line syntax for passing test arguments]. [ros](https://docs.ros.org/en/humble/p/launch_testing/__README.html)

### Talking to the ROS Graph From a Test

#### Observing Topics With WaitForTopics

`WaitForTopics` waits until messages have been received on each listed topic, and offers a `with` form or explicit `wait()` / `shutdown()` calls. Version differences matter here: [ros](https://docs.ros.org/en/iron/p/launch_testing_ros/launch_testing_ros.wait_for_topics.html)

- The Iron documentation lists the constructor as `WaitForTopics(topic_tuples, timeout=5.0, messages_received_buffer_length=10)`. [ros](https://docs.ros.org/en/iron/p/launch_testing_ros/launch_testing_ros.wait_for_topics.html)
- The Jazzy documentation adds `trigger`, `node_namespace`, and `qos_profile` parameters, where the trigger function runs before the wait and receives the helper's node. [ros](https://docs.ros.org/en/jazzy/p/launch_testing_ros/launch_testing_ros.wait_for_topics.html)
- The documentation example calls `messages_received(...)` while the method listing names `received_messages(...)`. Confirm the method name against the installed version [Unverified].

```python
from launch_testing_ros.wait_for_topics import WaitForTopics
from std_msgs.msg import String

def test_status_topic_is_alive(self):
    topics = [('/safety/status', String)]
    with WaitForTopics(topics, timeout=10.0):
        pass   # reaching here means each topic delivered at least one message
```

#### A Reusable Spin-and-Wait Helper

A test node must be spun for callbacks to run. Wrap this in a bounded helper using a monotonic clock, so tests never hang and never sleep blindly:

```python
# test/test_helpers.py
import time
import rclpy

def spin_until(node, predicate, timeout=5.0, step=0.02):
    """Spin `node` until predicate() is truthy or the timeout expires."""
    deadline = time.monotonic() + timeout
    while time.monotonic() < deadline:
        rclpy.spin_once(node, timeout_sec=step)
        if predicate():
            return True
    return False
```

Autoware's example uses the same idea: a polling loop of `spin_once` calls with a deadline, then an assertion. [autoware](https://docs.autoware.org/main/contributing/testing-guidelines/integration-testing/)

#### Readiness Checks

Discovery between processes is not instantaneous, so a message sent right after the test starts can be lost [Inference]. Check the graph first:

```python
def wait_for_graph(node, pub, out_topic, timeout=10.0):
    return spin_until(
        node,
        lambda: pub.get_subscription_count() > 0 and node.count_publishers(out_topic) > 0,
        timeout,
    )   # [Unverified: confirm both counting methods exist in your rclpy version]
```

For services and actions, use the client's wait-for-server method with an explicit timeout before the first call, and always pass a timeout to the call future.

#### Rate Checks Without Exact Counts

For a publisher at $f$ Hz observed for $T$ seconds, expect roughly $N \approx f \cdot T$ messages. Assert a lower bound with margin, for example $N \ge \lfloor 0.8\, f\, T \rfloor$, not equality. Start-up and scheduling make exact counts unreliable.

### Isolation and Parallel Execution

- **Domain isolation:** the `add_ros_test` runner assigns a unique `ROS_DOMAIN_ID` per test. The number of domain IDs is finite, so very high test parallelism can run out of them [Inference]. [autoware](https://docs.autoware.org/main/contributing/testing-guidelines/integration-testing/)
- **Shared host resources are not isolated by domain IDs:** fixed network ports, files, serial devices, GPUs, and simulator instances. Use ephemeral ports, temporary directories, and locks or leases for hardware.
- **Discovery configuration in CI:** Autoware's documentation contains a page on enabling multicast on the loopback interface, which suggests that discovery can depend on host network configuration in some environments [Inference]. Check your distro's guidance on discovery range and localhost-only settings before debugging "no messages" failures [Unverified].
- **One system per launch file:** the nodes start once per file and all active tests run against that same running system [Inference, from the documented lifecycle]. Tests in the same file can therefore leak state into each other. Write each active test to re-establish its own baseline (see the worked example), and split scenarios that need different launch configurations into separate files.

### Worked Example: Testing a Safety Gate Node

**Setting.** The code below is illustrative and was not executed. `safety_gate` is a hypothetical node in package `robot_gateway` that sits between a velocity source and a mobile base.

**Specification (hypothetical).**

- Inputs: `/scan` (`sensor_msgs/LaserScan`) and `/cmd_vel_in` (`geometry_msgs/Twist`).
- Outputs, at a fixed rate: `/cmd_vel_out` (`Twist`) and `/safety/status` (`std_msgs/String`).
- If the minimum scan range is below `stop_distance_m` (0.30 m), output zero velocity and report `OBSTACLE`.
- If no scan has arrived within `scan_timeout_s` (0.5 s), output zero velocity and report `STALE_SCAN`.
- Otherwise forward the command unchanged and report `CLEAR`. Normal operation resumes when valid scans return.

**Design choice.** The test node plays the sensor and the command source, so the test fully controls the scenario and no extra fake-sensor process is needed.

```python
# test/safety_gate_nominal.test.py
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
from sensor_msgs.msg import LaserScan
from std_msgs.msg import String

from test_helpers import spin_until   # assumes test/ is importable [Unverified: path setup]


@pytest.mark.launch_test
def generate_test_description():
    safety_gate = launch_ros.actions.Node(
        package='robot_gateway',
        executable='safety_gate',
        name='safety_gate',
        parameters=[{'stop_distance_m': 0.30, 'scan_timeout_s': 0.5}],
        output='screen',
    )
    return launch.LaunchDescription([
        safety_gate,
        launch_testing.actions.ReadyToTest(),   # readiness handled inside the tests
    ])


class TestSafetyGate(unittest.TestCase):

    @classmethod
    def setUpClass(cls):
        rclpy.init()

    @classmethod
    def tearDownClass(cls):
        rclpy.shutdown()

    def setUp(self):
        self.node = rclpy.create_node('safety_gate_test_node')
        self.status = None
        self.last_cmd = None
        self.cmd_log = []
        self.scan_pub = self.node.create_publisher(LaserScan, '/scan', 10)
        self.cmd_pub = self.node.create_publisher(Twist, '/cmd_vel_in', 10)
        self.node.create_subscription(String, '/safety/status', self._on_status, 10)
        self.node.create_subscription(Twist, '/cmd_vel_out', self._on_cmd, 10)
        self.assertTrue(
            spin_until(self.node,
                       lambda: self.cmd_pub.get_subscription_count() > 0
                       and self.scan_pub.get_subscription_count() > 0
                       and self.node.count_publishers('/cmd_vel_out') > 0,
                       timeout=10.0),
            'graph did not connect in time')

    def tearDown(self):
        self.node.destroy_node()

    # ---- callbacks and message builders --------------------------------
    def _on_status(self, msg):
        self.status = msg.data

    def _on_cmd(self, msg):
        self.last_cmd = msg
        self.cmd_log.append(msg)

    def _scan(self, range_m):
        s = LaserScan()
        s.header.stamp = self.node.get_clock().now().to_msg()
        s.header.frame_id = 'laser'
        s.angle_min, s.angle_max, s.angle_increment = -0.5, 0.5, 0.1
        s.range_min, s.range_max = 0.05, 10.0
        s.ranges = [float(range_m)] * 11
        return s

    @staticmethod
    def _twist(x):
        t = Twist()
        t.linear.x = float(x)
        return t

    def _drive(self, range_m, linear_x, until, timeout=5.0):
        """Publish scan (if range_m is not None) and command at 10 Hz while spinning."""
        deadline = time.monotonic() + timeout
        next_pub = 0.0
        while time.monotonic() < deadline:
            now = time.monotonic()
            if now >= next_pub:
                if range_m is not None:
                    self.scan_pub.publish(self._scan(range_m))
                self.cmd_pub.publish(self._twist(linear_x))
                next_pub = now + 0.1
            rclpy.spin_once(self.node, timeout_sec=0.02)
            if until():
                return True
        return False

    def _establish_clear(self):
        """Baseline: every test starts from a known CLEAR state."""
        self.assertTrue(
            self._drive(5.0, 0.0, until=lambda: self.status == 'CLEAR'),
            f'never reached CLEAR (status={self.status!r})')

    # ---- tests ----------------------------------------------------------
    def test_forwards_command_when_path_is_clear(self):
        ok = self._drive(
            5.0, 0.4,
            until=lambda: self.status == 'CLEAR'
            and self.last_cmd is not None
            and abs(self.last_cmd.linear.x - 0.4) < 1e-6)
        self.assertTrue(ok, f'status={self.status!r}, last_cmd={self.last_cmd}')

    def test_obstacle_forces_zero_output(self):
        self._establish_clear()
        # Cross-topic ordering is not guaranteed, so wait until BOTH indicators agree.
        ok = self._drive(
            0.20, 0.4,
            until=lambda: self.status == 'OBSTACLE'
            and self.last_cmd is not None and abs(self.last_cmd.linear.x) < 1e-9)
        self.assertTrue(ok, f'status={self.status!r}')
        # Invariant: from now on, no non-zero command may leave the gate.
        self.cmd_log.clear()
        self.assertTrue(self._drive(0.20, 0.4, until=lambda: len(self.cmd_log) >= 10))
        self.assertTrue(all(abs(m.linear.x) < 1e-9 for m in self.cmd_log))

    def test_scan_loss_trips_watchdog_and_recovers(self):
        self._establish_clear()
        t_loss = time.monotonic()
        # Stop publishing scans but keep commanding motion.
        tripped = self._drive(None, 0.4, until=lambda: self.status == 'STALE_SCAN', timeout=3.0)
        self.assertTrue(tripped, f'watchdog never tripped (status={self.status!r})')
        # Loose bound: spec is 0.5 s; margin covers non-real-time scheduling on CI.
        self.assertLessEqual(time.monotonic() - t_loss, 0.5 + 1.5)
        # Recovery once valid scans return.
        self.assertTrue(self._drive(5.0, 0.4, until=lambda: self.status == 'CLEAR'))


@launch_testing.post_shutdown_test()
class TestShutdown(unittest.TestCase):
    def test_exit_codes(self, proc_info):
        launch_testing.asserts.assertExitCodes(proc_info)
```

**Output** (illustrative; formatting varies by tooling)



```
$ colcon test --packages-select robot_gateway
$ colcon test-result --all --verbose
build/robot_gateway/test_results/robot_gateway/safety_gate_nominal.test.py.xunit.xml: 4 tests, 0 errors, 0 failures, 0 skipped
```

**Why it is built this way**

- **No fixed sleeps.** Every wait is a bounded condition: graph connection, expected status, expected output.
- **Each test sets its own baseline** (`setUp` waits for the graph, `_establish_clear` reaches a known state), so test order does not matter even though all tests share one running node.
- **Cross-topic ordering is not assumed.** The obstacle test waits for status and command to agree before checking the invariant "no non-zero output after the stop."
- **The timing assertion is loose and labeled.** It checks that the watchdog reacts at the right order of magnitude. The authoritative reaction-time measurement for a safety function belongs on the target with a real-time configuration.

**What this does not verify.** Real latency under real-time scheduling, behavior with physical sensors, and the safety integrity of the function. If the stop is safety-relevant, the applicable safety standards and independent verification apply, and a launch test alone is not sufficient evidence [Inference].

### Fault and Scenario Coverage in Launch Tests

| Scenario | How to Produce It | What to Verify |
| --- | --- | --- |
| **Input loss / stale data** | Test node stops publishing | Watchdog, safe output, recovery |
| **Late or bursty data** | Test node publishes with delays or bursts | Staleness handling, queue behavior |
| **Out-of-range or NaN inputs** | Publish invalid values | Rejection or clamping, no crash, finite output |
| **Wrong QoS on the consumer side** | Create the test subscription with the QoS profile the real consumer uses | The topic actually connects |
| **Missing parameters / bad parameter files** | Launch with absent or invalid parameters | Defined failure or defaults, clear error |
| **Start-order independence** | Launch the same nodes in different orders (separate launch files or delayed actions) | Same eventual behavior |
| **Node crash and restart** | Terminate the node process from a launch action or the test, then relaunch | Peers recover, no stuck state |
| **Slow or overloaded host** | Run under CPU load | Timeouts still met, no message loss beyond policy |
| **Shutdown under load** | Signal while messages flow | Clean exit, expected exit code |

Autoware suggests tools such as `stress` and `udpreplay` to examine node behavior under high CPU or memory load and with real recorded data. Recorded sensor data can also be replayed into the system under test by launching a bag-playback process next to the nodes [Unverified: exact command-line options for your bag tooling]. Because launch tests are not real-time, treat latency numbers from them as indicative. [autoware](https://docs.autoware.org/main/contributing/testing-guidelines/integration-testing/)

**Scenarios that need a separate launch file:** anything that changes the process set, startup order, parameters, or remappings. Scenarios that only change the data a test node publishes can share one file.

### The Smoke Test Pattern

A smoke test is the cheapest useful launch test: start the node and confirm it stops cleanly. Autoware's smoke-test helper checks that a node can be launched with a default parameter file and terminated with a standard `SIGTERM`. That helper is not suitable when the node needs a specific file path, such as a map, or other preparation before launch, and in those cases Autoware recommends writing the manual component test. That helper is Autoware-specific. Other projects can reproduce the same pattern with a minimal launch test (a `Node` action, `ReadyToTest`, and a post-shutdown `assertExitCodes`). [autoware](https://docs.autoware.org/main/contributing/testing-guidelines/integration-testing/)[autoware](https://docs.autoware.org/main/contributing/testing-guidelines/integration-testing/)

```python
@pytest.mark.launch_test
def generate_test_description():
    return launch.LaunchDescription([
        launch_ros.actions.Node(package='robot_gateway', executable='safety_gate'),
        launch_testing.actions.ReadyToTest(),
    ])

@launch_testing.post_shutdown_test()
class TestSmokeShutdown(unittest.TestCase):
    def test_clean_exit(self, proc_info):
        launch_testing.asserts.assertExitCodes(proc_info)
```

### C++ Nodes and Other Test Styles

- **The launch test is still Python.** launch_testing relies on Python's `unittest`, so C++ nodes are launched and checked from Python, and the C++ code needs no change to be launch-tested. [ros](https://docs.ros.org/en/rolling/Tutorials/Intermediate/Testing/Integration.html)
- **In-process C++ integration tests** are an alternative: instantiate several node classes in one process, attach them to an executor, and drive them from a GoogleTest test. They are faster and easier to debug, and they cannot detect process-level issues such as parameter-file loading, launch wiring, or exit codes [Inference].
- **Running a GoogleTest executable from a launch test** (so it runs beside real nodes) is supported through a dedicated launch action [Unverified: confirm the action name and usage in your distro's `launch_testing` documentation].

### CI Practices

1. **Run the same commands as developers:** `colcon build`, `colcon test`, then `colcon test-result --all --verbose`. Archive the XUnit files for reporting.
2. **Set per-test timeouts** (`TIMEOUT` in `add_ros_test`) so a missing message becomes a failure, not a hung job. Choose them from the sum of waits:

   $$T_{timeout} \ge T_{startup} + \sum_i T_{wait,i} + T_{shutdown} + \text{margin}$$
3. **Pin the environment:** distro, RMW (middleware) implementation, container image, and network settings. Behavior such as discovery timing and QoS defaults can differ across implementations and versions [Inference].
4. **Measure flake rates.** Run the launch tests repeatedly on a fixed commit. If a test fails with probability $p$ per run, the runs needed to see a failure with confidence $c$ are $N \ge \ln(1-c)/\ln(1-p)$ (about 298 runs for $p = 0.01$ at $c = 0.95$).

```bash
   # Run the package's tests 50 times and keep the logs of failing runs
   for i in $(seq 1 50); do
     colcon test --packages-select robot_gateway || cp -r log "failed_run_$i"
   done
```

5. **Stress the runner** (CPU load, fewer cores) in a scheduled job to expose timing assumptions.
6. **Separate infrastructure failures** (middleware did not start, discovery blocked) from software failures in reports.
7. **Keep the launch-test suite small and focused.** Each test starts real processes, so cost grows with file count.

### Troubleshooting

| Symptom | Likely Cause | Check |
| --- | --- | --- |
| Active tests never start | `ReadyToTest` missing from the launch description (the framework needs it to start active tests) | Confirm the action is in the returned launch description |
| Test passes alone, fails in parallel | Domain or resource collision | Run through `add_ros_test` / `ros2 test`; look for fixed ports, files, or shared devices |
| "No messages received" | Publisher/subscriber not yet connected, QoS mismatch, or different domain | Add a graph-readiness wait; compare QoS profiles; print domain ID |
| First message always lost | Publishing before discovery completed | Wait for subscriber count before publishing |
| Fails only on slow CI | Fixed delays or short timeouts | Replace delays with condition waits; lengthen timeouts (they only matter on failure) |
| Post-shutdown exit code non-zero | Node exits non-zero on signal, or crashed | Inspect captured output; list allowable codes explicitly if the code is legitimate |
| Cannot find parameter or data file | File not installed to the share directory | Install test data in CMake (Autoware installs its test data with the `install` command) |
| Test hangs | Blocking call without timeout | Bound every wait; use the CMake `TIMEOUT` as a backstop |
| State leaks between tests | All tests share one running system | Re-establish a baseline in each test, or split files [ros](https://docs.ros.org/en/humble/p/launch_testing/)[autoware](https://docs.autoware.org/main/contributing/testing-guidelines/integration-testing/) |

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Fixed delay before `ReadyToTest` as the only readiness mechanism | Flaky on loaded machines | Condition-based waits in each test |
| Asserting cross-topic ordering | Spurious failures | Assert per-topic order only, or wait until multiple indicators agree |
| Exact message counts | Fails on timing jitter | Lower bounds with margin |
| Asserting on log wording | Brittle tests | Assert on topics, services, parameters; use log checks sparingly |
| Not calling `rclpy.shutdown()` / destroying nodes | Leaked state between tests | `tearDownClass` / `tearDown` cleanup |
| Many scenarios in one launch file | Order-dependent tests | Per-test baseline; separate files for different launch configurations |
| Treating launch-test timing as proof of real-time behavior | Missed deadline defects | Measure latency and jitter on the target |
| No timeouts | Hung CI | Timeouts on every wait and on the test |
| Using the launch test for pure logic | Slow, hard-to-diagnose suite | Push logic into unit and component tests |
| Ignoring version differences in helper APIs | Tests break on upgrade | Pin distro, read that distro's docs, run CI on target distros |

### Verification Status

**Checked against sources in this session**

- The Autoware integration-testing page was read in full. It covers the three-part framework, `ros_testing` / `add_ros_test` with `TIMEOUT` in seconds, unique `ROS_DOMAIN_ID`, `*.test.py` naming, `@pytest.mark.launch_test`, `ReadyToTest` inside `TimerAction`, the context dictionary, `post_shutdown_test` with `assertExitCodes`, the run commands, and the XUnit result path.
- The ROS 2 tutorial pages (Jazzy, Kilted, Lyrical, Rolling), the `launch_testing` README pages (Humble, Iron, Jazzy), and the `launch_testing_ros` `WaitForTopics` pages (Iron, Jazzy) were read only as **search-result excerpts**. A direct fetch of the docs.ros.org tutorial returned an access-denied page, and GitHub fetches were blocked, so complete page text was not read.

**Not verified; written from background knowledge**

- Exact `package.xml` / CMake boilerplate beyond the verified lines, `ament_python` packaging, and whether `add_launch_test` isolates domain IDs like `add_ros_test`.
- Whether `output='screen'` is required for `proc_output` assertions, how process names map to `Node` actions for the `process` argument, and the command-line syntax for test arguments.
- Specific rclpy methods used in the sample (`get_subscription_count`, `count_publishers`) and how objects in the returned context dictionary are injected into tests.
- Event-handler-based readiness, the GTest launch action, bag playback options, and discovery-range settings.
- All code samples are illustrative, were not executed, and use a hypothetical `safety_gate` node.

**Note:** Timeouts, margins, rates, and thresholds above are starting points. Tool names, helper signatures, and defaults vary across ROS 2 distributions, so confirm them against the documentation for the distribution you use.

**Conclusion**

Launch testing verifies a ROS 2 system as a set of running processes: the launch description starts the nodes, active tests drive and observe them through the real middleware, and post-shutdown tests check how they exited. It is the right level for interface, configuration, QoS, lifecycle, and process-behavior defects that unit tests cannot see. Its main hazards are synchronization and isolation. Replace fixed delays with bounded, condition-based waits, use the ROS test runner's per-test domain IDs, let each test establish its own baseline, and keep real-time claims for measurements on the target. Keep logic in unit and component tests, keep the launch-test layer small and focused, and treat the version-dependent API details listed above as items to confirm for your distribution.

**References** (consult for current, version-specific behavior)

- ROS 2 tutorial, Writing Basic Integration Tests with launch_testing: https://docs.ros.org/en/jazzy/Tutorials/Intermediate/Testing/Integration.html (also published for Kilted, Lyrical, and Rolling)
- launch_testing package documentation: https://docs.ros.org/en/jazzy/p/launch_testing/
- launch_testing_ros `WaitForTopics`: https://docs.ros.org/en/jazzy/p/launch_testing_ros/launch_testing_ros.wait_for_topics.html
- Autoware integration-testing guidelines: https://docs.autoware.org/main/contributing/testing-guidelines/integration-testing/

**Related Topics**

- ROS 2 unit testing with GoogleTest and pytest (`ament_cmake_gtest`, `ament_cmake_pytest`)
- Component testing with mocked hardware
- Testing asynchronous and message-driven code
- QoS profile design and compatibility verification
- Lifecycle node testing and managed state transitions
- Simulation-in-the-loop testing with Gazebo and Nav2
- Hardware-in-the-loop test architecture for ROS 2 systems
- Record-and-replay testing with rosbag2
- Flaky test diagnosis and management
- CI/CD pipelines and containerized test environments for ROS 2