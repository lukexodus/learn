## Mocking Hardware Interfaces for Tests

### Overview

Mocking hardware interfaces allows ROS 2 software — controllers, drivers, and application logic — to be tested without requiring physical hardware to be present or powered on. This is achieved at several distinct layers: mock `ros2_control` hardware components that implement the standard hardware interface contract with simulated data, Python/C++ unit-test-level mocks of driver classes, and mock message publishers that simulate sensor data streams.

### Key Points

- `ros2_control` provides a **mock hardware component** (`mock_components/GenericSystem`) as a built-in, ready-to-use plugin that fabricates plausible state interface values without any real hardware, useful for testing controllers in isolation from actual actuators.
- At the unit-test level, `unittest.mock` (Python) or Google Mock/gMock (C++) substitute hardware driver classes with test doubles that return controlled, predictable values.
- Mocking sensor data streams (camera, LiDAR, IMU) typically means publishing synthetic messages on the expected topics rather than mocking a class directly, since consumers interact with sensors via ROS topics rather than direct driver API calls.
- The right mocking layer depends on what's under test: testing a controller's algorithm suggests mocking at the hardware interface level; testing a node's business logic suggests mocking at the driver-class or message level.

### Mocking Layers

```mermaid
flowchart TD
    A[What are you testing?] --> B[ros2_control Controller Logic]
    A --> C[Node Business Logic Using a Driver Class]
    A --> D[Node Consuming Sensor Topics]

    B --> B1[mock_components/GenericSystem hardware plugin]
    C --> C1[unittest.mock / gMock substituting the driver class]
    D --> D1[Publish synthetic sensor messages on expected topics]
```

### ros2_control Generic Mock Hardware Component

`mock_components/GenericSystem` implements the full `SystemInterface` contract, exposing state and command interfaces exactly as declared in the URDF, but with simulated internal behavior (typically mirroring commanded values back as state, optionally with configurable noise/delay) instead of communicating with real hardware.

```xml
<ros2_control name="MyRobotSystem" type="system">
  <hardware>
    <plugin>mock_components/GenericSystem</plugin>
    <param name="mock_sensor_commands">false</param>
    <param name="state_following_offset">0.0</param>
  </hardware>

  <joint name="joint1">
    <command_interface name="position"/>
    <state_interface name="position"/>
    <state_interface name="velocity"/>
  </joint>
</ros2_control>
```

| Parameter | Purpose |
| --- | --- |
| `mock_sensor_commands` | If true, sensor-only interfaces also mirror commanded values (useful for testing without genuinely random sensor behavior) |
| `state_following_offset` | Introduces a configurable static offset between commanded and reported state, useful for testing tolerance/error-handling logic in controllers |

This allows a `joint_trajectory_controller` (or any other controller) to be tested end-to-end — trajectory command in, resulting state interface values out — without any physical actuator, exercising the actual `ros2_control` Controller Manager, interface claiming, and controller update logic rather than a bypassed test harness.

```bash
ros2 launch my_robot_bringup mock_hardware_test.launch.py
ros2 control list_hardware_interfaces
ros2 topic pub /arm_controller/joint_trajectory ...
ros2 topic echo /joint_states
```

### Mocking Driver Classes (Python)

For nodes that wrap a hardware driver library (serial, CAN, vendor SDK), unit tests typically mock the driver class directly to avoid any actual hardware communication:

```python
from unittest.mock import MagicMock, patch
import pytest
from my_robot_pkg.motor_driver_node import MotorDriverNode


@pytest.fixture
def mock_driver():
    with patch('my_robot_pkg.motor_driver_node.VendorMotorDriver') as MockDriver:
        instance = MockDriver.return_value
        instance.read_position.return_value = 1.57
        instance.is_connected.return_value = True
        yield instance


def test_node_publishes_position_from_driver(mock_driver, rclpy_context):
    node = MotorDriverNode()
    node.poll_and_publish()

    mock_driver.read_position.assert_called_once()
    # Assert the published message reflects the mocked driver value
```

This isolates the node's logic (message construction, error handling, publishing behavior) from the actual driver implementation, allowing tests to run without the vendor SDK, hardware connection, or physical device present.

### Mocking Driver Classes (C++, Google Mock)

```cpp
#include <gmock/gmock.h>

class MockMotorDriver : public MotorDriverInterface
{
public:
  MOCK_METHOD(double, read_position, (), (override));
  MOCK_METHOD(bool, is_connected, (), (override));
  MOCK_METHOD(void, write_command, (double value), (override));
};

TEST(MotorDriverNodeTest, PublishesPositionFromDriver)
{
  auto mock_driver = std::make_shared<MockMotorDriver>();
  EXPECT_CALL(*mock_driver, read_position())
      .WillOnce(testing::Return(1.57));

  MotorDriverNode node(mock_driver);
  node.poll_and_publish();

  // Assert expected publish behavior
}
```

Dependency injection (passing the driver interface into the node's constructor rather than instantiating it internally) is what makes this substitution possible — a design consideration that should inform how hardware-interacting nodes are structured from the outset if testability is a goal.

### Simulating Sensor Data Streams

Rather than mocking a class, sensor input is typically simulated by publishing synthetic messages matching the real sensor's expected message type and rate:

```python
import rclpy
from sensor_msgs.msg import LaserScan

def publish_synthetic_scan(node, publisher):
    msg = LaserScan()
    msg.header.stamp = node.get_clock().now().to_msg()
    msg.header.frame_id = 'laser_frame'
    msg.angle_min = -1.57
    msg.angle_max = 1.57
    msg.angle_increment = 0.01
    msg.ranges = [2.0] * 314  # uniform obstacle-free readings

    publisher.publish(msg)
```

This approach is commonly wrapped into a dedicated **mock sensor node**, launched alongside the system under test in an integration test, standing in for the real sensor driver entirely at the topic level:

```mermaid
flowchart LR
    A[Mock Sensor Node] -->|/scan - synthetic LaserScan| B[Node Under Test]
    B -->|processed output| C[Test Assertions]
```

### Fault Injection

Mocked hardware/driver layers are also the natural place to inject fault conditions that would be difficult, dangerous, or impossible to reproduce with real hardware — sensor dropout, communication timeout, out-of-range readings, or driver exceptions — to validate error-handling logic:

```python
def test_node_handles_driver_disconnection_gracefully(mock_driver):
    mock_driver.is_connected.return_value = False
    mock_driver.read_position.side_effect = ConnectionError("Device disconnected")

    node = MotorDriverNode()
    # Node should catch the error and enter a defined fault state,
    # not crash or publish stale/garbage data
    node.poll_and_publish()

    assert node.get_fault_state() == FaultState.DISCONNECTED
```

[Inference] Deliberately exercising failure and edge-case paths through mocking is often more valuable for safety-relevant robotics code than testing only the nominal success path, since hardware faults (disconnections, out-of-range sensor readings, communication timeouts) are realistic operational occurrences that error-handling logic must be verified to handle correctly before deployment.

### Choosing Mock Fidelity

| Fidelity Level | Use Case | Trade-off |
| --- | --- | --- |
| **Simple return-value mocks** | Testing basic logic branches, message construction | Fast, simple, but doesn't validate realistic timing/sequencing |
| **Stateful mock with simulated dynamics** | Testing control loops where response to commands matters (e.g. `mock_components/GenericSystem` with `state_following_offset`) | More realistic control behavior, still no physical dynamics |
| **Physics-based simulation (Gazebo)** | Testing behavior that depends on realistic dynamics, collisions, sensor noise | Highest fidelity, but slower and more complex than lightweight mocking (see Integration and System Level Testing) |

### Common Issues

- **Mock doesn't match real driver's actual interface, causing tests to pass while production code fails**: keep mock/interface definitions synchronized with the real driver class, ideally by mocking against a shared abstract interface both the real driver and mock implement, rather than mocking an untyped/loosely-defined API.
- **Node cannot be tested because driver instantiation is hardcoded internally**: retrofit dependency injection (constructor parameter or factory pattern) so tests can substitute a mock without modifying the node's internal instantiation logic.
- **`mock_components/GenericSystem` masks a real hardware-specific bug**: since it fabricates plausible values rather than modeling actual hardware quirks/failure modes, some hardware-interface bugs (specific to real driver behavior) will only surface in hardware-in-the-loop or physical testing.
- **Fault injection tests pass but production error handling still crashes**: verify the mock's `side_effect`/exception types actually match what the real driver library raises under equivalent fault conditions.

**Related Topics**

- Hardware Interfaces and Components and the `SystemInterface` contract mocks must satisfy
- Unit Testing with ament and pytest for the broader testing framework context
- Integration and System Level Testing for higher-fidelity simulation-based validation
- Dependency injection patterns for testable ROS 2 node design
- Fault injection and failure-mode testing strategies for safety-relevant robotics code