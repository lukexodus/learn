## Unit Testing for Robotic Software Modules

### Overview

Unit testing for robotic software applies standard software unit testing principles — isolating a single function, class, or node's logic and verifying it against known inputs and outputs — to the specific challenges robotics introduces: hardware dependencies, real-time constraints, message-passing middleware (such as ROS/ROS 2), sensor noise, and stateful control algorithms. The central engineering problem is isolating pure logic from hardware and middleware so that it can be tested deterministically, quickly, and without a robot present.

### Key Points

- The primary technique is **dependency isolation**: separating algorithmic logic (control law, path planning math, state estimation) from hardware I/O and middleware transport (topics, services, drivers) so the logic can be tested independently.
- Robotic unit tests typically rely on **mocking or stubbing** of sensor inputs, actuator interfaces, and message-passing infrastructure (e.g., ROS 2 publishers/subscribers) rather than exercising real hardware or a full simulator.
- **Determinism** is a first-class concern: tests must produce the same result on every run, which is complicated by robotics-specific sources of nondeterminism such as floating-point sensor noise models, timing-dependent callbacks, and threaded executors.
- Unit tests sit at the base of the testing pyramid beneath SIL, HIL, and integration/system tests; they are the fastest and cheapest to run and should cover the largest share of test cases.

### Testing Pyramid Context

```mermaid
flowchart TB
    UNIT["Unit Tests
(pure logic, mocked I/O,
milliseconds per test, run on every commit)"]
    INTEGRATION["Integration Tests
(multiple nodes/modules together,
real message passing, seconds per test)"]
    SIL["Software-in-the-Loop
(controller + simulated plant)"]
    HIL["Hardware-in-the-Loop
(real controller + real-time simulator)"]
    FIELD["Field Testing
(real robot, real environment)"]

    UNIT --> INTEGRATION --> SIL --> HIL --> FIELD
```

Unit tests occupy the base of this pyramid: cheapest to write, fastest to execute, and intended to catch the majority of logic errors before code reaches slower, more expensive validation stages.

### Isolating Logic from Hardware and Middleware

The standard pattern is to separate a robotic module into a **pure algorithm layer** and a **thin I/O adapter layer**, so the algorithm layer has no dependency on ROS, drivers, or hardware and can be unit tested with plain function calls.

```mermaid
flowchart LR
    subgraph Node["ROS 2 Node (thin adapter)"]
        SUB["Subscriber callback
(sensor_msgs/LaserScan)"]
        PUB["Publisher
(geometry_msgs/Twist)"]
    end
    subgraph Core["Pure Logic Layer (unit-testable)"]
        ALGO["Obstacle Avoidance Algorithm
(plain function, no ROS types)"]
    end
    SUB -- "converts msg to
plain data structure" --> ALGO
    ALGO -- "returns plain
velocity command" --> PUB
```

**Example** — separating a ROS 2 obstacle-avoidance node into a testable core and a thin adapter:

```python
# core_logic.py — pure logic, no ROS dependency, fully unit-testable
from dataclasses import dataclass

@dataclass
class VelocityCommand:
    linear_x: float
    angular_z: float

def compute_avoidance_command(ranges: list[float], min_safe_distance: float = 0.5) -> VelocityCommand:
    """Pure function: given raw range readings, returns a velocity command.
    No ROS types, no I/O, no side effects — trivially unit-testable."""
    closest = min(ranges) if ranges else float("inf")
    if closest < min_safe_distance:
        return VelocityCommand(linear_x=0.0, angular_z=0.5)  # turn in place
    return VelocityCommand(linear_x=0.3, angular_z=0.0)       # proceed forward


# node.py — thin ROS 2 adapter, deliberately kept free of logic
import rclpy
from rclpy.node import Node
from sensor_msgs.msg import LaserScan
from geometry_msgs.msg import Twist
from core_logic import compute_avoidance_command

class AvoidanceNode(Node):
    def __init__(self):
        super().__init__("avoidance_node")
        self.publisher = self.create_publisher(Twist, "cmd_vel", 10)
        self.create_subscription(LaserScan, "scan", self._on_scan, 10)

    def _on_scan(self, msg: LaserScan):
        cmd = compute_avoidance_command(list(msg.ranges))
        twist = Twist()
        twist.linear.x = cmd.linear_x
        twist.angular.z = cmd.angular_z
        self.publisher.publish(twist)
```

```python
# test_core_logic.py — unit test, no ROS runtime, no robot, milliseconds to run
import pytest
from core_logic import compute_avoidance_command

def test_stops_and_turns_when_obstacle_close():
    cmd = compute_avoidance_command(ranges=[0.2, 0.3, 5.0], min_safe_distance=0.5)
    assert cmd.linear_x == 0.0
    assert cmd.angular_z != 0.0

def test_proceeds_forward_when_clear():
    cmd = compute_avoidance_command(ranges=[5.0, 6.0, 4.5], min_safe_distance=0.5)
    assert cmd.linear_x > 0.0
    assert cmd.angular_z == 0.0

def test_handles_empty_scan_gracefully():
    cmd = compute_avoidance_command(ranges=[], min_safe_distance=0.5)
    assert cmd.linear_x == 0.0  # empty scan treated as unknown/unsafe
```

This separation means `compute_avoidance_command` can be exhaustively tested — including edge cases like empty scans, NaN readings, and boundary distances — without ever instantiating a ROS node, opening a serial port, or running a simulator.

### Mocking Hardware and Middleware Dependencies

When a module cannot be fully separated from its I/O (e.g., testing the adapter layer itself, or testing driver interaction logic), mocking is used to substitute hardware and middleware with controllable test doubles.

**Common mock targets in robotics:**

| Dependency | Mock Strategy |
| --- | --- |
| Sensor driver (IMU, LIDAR, camera) | Inject a fake driver object returning scripted readings, including edge cases (NaN, out-of-range, stale timestamps) |
| Actuator interface (motor controller, gripper) | Mock object recording commanded values for assertion, without commanding real hardware |
| ROS 2 publisher/subscriber | Use `rclpy` test utilities or dependency-injected callback functions rather than a live node graph |
| Serial/CAN/I2C bus | Mock the bus transport layer, returning byte sequences that simulate specific device responses |
| System clock / time source | Inject a controllable clock (e.g., ROS 2's simulated time) to test timing-dependent logic deterministically |

**Example** — mocking an actuator interface to test a controller's fault-handling logic:

```python
from unittest.mock import MagicMock
import pytest

class MotorFault(Exception):
    pass

class GripperController:
    def __init__(self, actuator_interface):
        self.actuator = actuator_interface

    def close_gripper(self, force_limit=10.0):
        current_force = self.actuator.read_force()
        if current_force > force_limit:
            raise MotorFault(f"Force {current_force}N exceeds limit {force_limit}N")
        self.actuator.set_position(0.0)

def test_gripper_raises_fault_on_excessive_force():
    mock_actuator = MagicMock()
    mock_actuator.read_force.return_value = 15.0  # simulate overload condition

    controller = GripperController(mock_actuator)

    with pytest.raises(MotorFault):
        controller.close_gripper(force_limit=10.0)

    mock_actuator.set_position.assert_not_called()  # verify no motion commanded on fault
```

This pattern verifies fault-handling logic — including conditions that would be dangerous or difficult to reproduce with real hardware, such as an overloaded gripper — without touching an actual actuator.

### Handling Robotics-Specific Nondeterminism

- **Timing and callbacks**: Where logic depends on elapsed time (timeouts, rate limiting, debouncing), inject a controllable time source rather than relying on `time.sleep()` or wall-clock time, so tests run instantly and deterministically.
- **Floating-point and sensor noise**: Where algorithms process noisy sensor data, seed random number generators explicitly and test against fixed, reproducible input sequences rather than live or randomly generated noise.
- **Threaded/asynchronous execution**: Where a module uses ROS 2 executors, callback groups, or threads, isolate the logic under test from the concurrency model so assertions run against synchronous function calls rather than racing against a live executor.
- **State machines**: For stateful modules (behavior trees, finite state machines governing robot modes), test each state transition explicitly, including invalid or unexpected transition attempts, rather than only testing the "happy path" sequence.

### Coverage Priorities for Robotic Modules

Robotic systems have failure modes with safety consequences, which shifts unit test coverage priorities relative to typical business-logic software:

- **Boundary and edge-case conditions**: sensor readings at physical limits, division-by-zero in kinematic calculations, empty or malformed sensor arrays, and numerical overflow in accumulator-based estimators (e.g., odometry integration).
- **Fault and safety paths**: e-stop handling, out-of-range actuator commands, communication timeout handling, and watchdog logic — these paths are executed rarely in normal operation but are disproportionately important to verify.
- **Coordinate frame and unit correctness**: transformations between reference frames (e.g., base_link to map, camera frame to robot frame) and unit consistency (radians vs. degrees, meters vs. millimeters) are a common source of subtle robotics bugs well suited to targeted unit tests.
- **Numerical stability**: control law behavior near singularities (e.g., gimbal lock in orientation representations, Jacobian singularities in inverse kinematics) should be explicitly tested rather than assumed to degrade gracefully.

### Framework and Tooling Landscape

| Language/Ecosystem | Common Unit Test Frameworks | Robotics-Specific Notes |
| --- | --- | --- |
| Python (ROS 2) | `pytest`, `unittest` | `launch_testing` for ROS 2 integration-level tests; keep pure logic separate for true unit-level speed |
| C++ (ROS 2) | Google Test (`gtest`), `ament_cmake_gtest` | ROS 2's build system has first-class `gtest`/`gmock` integration via `ament_cmake` |
| MATLAB/Simulink | MATLAB Unit Test Framework | Common for control law validation prior to code generation |
| Embedded C/C++ (bare-metal or RTOS) | Unity, CppUTest, Ceedling | Often paired with hardware abstraction layers to enable host-based (non-target) unit testing |

[Unverified] Specific framework version compatibility with a given ROS 2 distribution (e.g., Humble, Jazzy, Kilted) should be checked against current documentation, as supported testing tool versions change across distribution releases.

### Conclusion

Effective unit testing for robotic software modules hinges on disciplined separation of pure algorithmic logic from hardware drivers and middleware transport, enabling fast, deterministic tests that require no physical robot, no simulator, and no live message-passing infrastructure. Mocking hardware and time sources, explicitly testing fault and boundary conditions, and treating coordinate frame/unit correctness as first-class test targets addresses the failure modes most distinctive to cyber-physical systems, forming the foundation the SIL, HIL, and field-testing stages build upon.

**Related Topics**

- Dependency injection patterns for testable ROS 2 node design
- Mocking strategies for sensor and actuator interfaces
- `launch_testing` and integration testing for multi-node ROS 2 systems
- Property-based testing for kinematic and control algorithms
- Coordinate frame (TF2) correctness verification
- Code coverage measurement and its limitations for safety-critical robotic code