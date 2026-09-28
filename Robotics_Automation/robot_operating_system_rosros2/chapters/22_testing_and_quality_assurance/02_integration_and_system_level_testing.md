## Integration and System Level Testing

### Overview

Integration and system-level testing in ROS 2 validates behavior that emerges from multiple nodes, processes, or hardware/simulation interfaces working together — behavior that unit tests, by design, cannot exercise in isolation. The primary framework for this is `launch_testing`, which extends the standard ROS 2 launch system to start a multi-node system, inject test assertions during its execution, and tear it down deterministically as part of an automated test run.

### Key Points

- `launch_testing` builds on `launch` to combine **system startup** (launching real nodes, potentially including simulation) with **pytest-based assertions**, run either during execution (active tests) or after shutdown (post-shutdown tests).
- Tests are structured into two phases: an **active phase**, where the launched system runs and test logic interacts with it, and a **post-shutdown phase**, where process exit codes and captured output are validated.
- Integration tests commonly combine real ROS 2 nodes with a simulator (Gazebo) or hardware-in-the-loop setup to validate behavior closer to production conditions than unit tests allow.
- System-level tests validate end-to-end behavior across an entire pipeline (e.g. perception → planning → control) rather than any single component's internal correctness.

### Test Pyramid Context

```mermaid
flowchart TD
    A[System Tests: Full robot behavior, simulation/HIL] --> B[Integration Tests: Multi-node interaction, launch_testing]
    B --> C[Unit Tests: Single function/class, pytest]

    style A fill:none
    style B fill:none
    style C fill:none
```

Fewer, broader-scope tests sit at the top (slower, more expensive, closer to real behavior); many narrow-scope unit tests form the base (fast, isolated, cheap to run frequently).

### launch_testing Structure

A `launch_testing` test file combines a standard launch description generator with pytest test classes/functions:

```python
import unittest
import launch
import launch_ros.actions
import launch_testing
import launch_testing.actions
import pytest


@pytest.mark.launch_test
def generate_test_description():
    talker_node = launch_ros.actions.Node(
        package='demo_nodes_cpp',
        executable='talker',
        name='talker',
    )

    return launch.LaunchDescription([
        talker_node,
        launch_testing.actions.ReadyToTest(),
    ])


class TestTalkerOutput(unittest.TestCase):
    def test_talker_publishes(self, proc_output):
        proc_output.assertWaitFor(
            'Publishing: "Hello World: 1"',
            timeout=10,
        )


@launch_testing.post_shutdown_test()
class TestProcessExitCode(unittest.TestCase):
    def test_exit_code(self, proc_info):
        launch_testing.asserts.assertExitCodes(proc_info)
```

| Component | Purpose |
| --- | --- |
| `generate_test_description()` | Standard launch description, marked with `@pytest.mark.launch_test`; must include `launch_testing.actions.ReadyToTest()` to signal when active tests may begin |
| Active test classes | Regular `unittest.TestCase` classes run while the launched system is alive; receive fixtures like `proc_output` for captured stdout/stderr |
| `@launch_testing.post_shutdown_test()` | Marks a test class to run only after all launched processes have terminated, typically validating exit codes |

### Running launch_testing Tests

```bash
launch_test test/test_talker_integration.py
```

Or registered into the CMake build for `colcon test` integration:

```cmake
find_package(launch_testing_ament_cmake REQUIRED)
add_launch_test(test/test_talker_integration.py)
```

### Testing Node-to-Node Interaction

A more involved integration test verifies that a system of interacting nodes produces the expected combined behavior — e.g. a publisher and subscriber correctly exchanging data:

```python
import launch_testing.markers
import rclpy
from std_msgs.msg import String


@pytest.mark.launch_test
def generate_test_description():
    return launch.LaunchDescription([
        launch_ros.actions.Node(package='my_pkg', executable='publisher_node'),
        launch_ros.actions.Node(package='my_pkg', executable='subscriber_node'),
        launch_testing.actions.ReadyToTest(),
    ])


class TestPubSubIntegration(unittest.TestCase):
    def setUp(self):
        rclpy.init()
        self.node = rclpy.create_node('test_observer')

    def tearDown(self):
        self.node.destroy_node()
        rclpy.shutdown()

    def test_message_received(self, proc_output):
        received = []
        sub = self.node.create_subscription(
            String, 'processed_output',
            lambda msg: received.append(msg.data), 10)

        end_time = time.time() + 5.0
        while time.time() < end_time and not received:
            rclpy.spin_once(self.node, timeout_sec=0.1)

        self.assertGreater(len(received), 0)
```

This pattern instantiates a separate "observer" node within the test itself to independently verify the system's actual runtime behavior via its real ROS 2 interfaces, rather than relying solely on log output assertions.

### Integration with Simulation

System-level tests frequently launch a simulator alongside the software stack under test, validating behavior against a controlled, repeatable virtual environment rather than requiring physical hardware for every test run:

```mermaid
flowchart TD
    A[generate_test_description] --> B[Launch Gazebo with test world]
    A --> C[Launch Robot Software Stack]
    A --> D[ReadyToTest marker]
    D --> E[Active Test Phase]
    E --> F[Spawn observer node]
    F --> G[Send navigation goal]
    G --> H[Assert robot reaches target pose within tolerance]
    H --> I[Post-Shutdown: assert clean exit codes]
```

```python
@pytest.mark.launch_test
def generate_test_description():
    gazebo = launch.actions.IncludeLaunchDescription(
        launch.launch_description_sources.PythonLaunchDescriptionSource(
            [gazebo_launch_path]
        ),
        launch_arguments={'world': test_world_path}.items(),
    )
    nav_stack = launch.actions.IncludeLaunchDescription(
        launch.launch_description_sources.PythonLaunchDescriptionSource(
            [nav2_bringup_launch_path]
        ),
    )
    return launch.LaunchDescription([
        gazebo,
        nav_stack,
        launch_testing.actions.ReadyToTest(),
    ])
```

[Inference] Simulation-based system tests trade fidelity to real-world physics/sensor noise against repeatability and CI-friendliness (no physical hardware dependency, deterministic or seeded randomness); many teams run simulation-based system tests routinely in CI while reserving hardware-in-the-loop testing for periodic or pre-release validation given its typically higher cost and lower parallelizability.

### Output and Exit Code Assertions

```python
@launch_testing.post_shutdown_test()
class TestPostShutdown(unittest.TestCase):
    def test_no_error_output(self, proc_output):
        proc_output.assertNotWaitFor('ERROR', timeout=0)

    def test_exit_codes(self, proc_info):
        launch_testing.asserts.assertExitCodes(
            proc_info,
            allowable_exit_codes=[0],
        )
```

`proc_info` and `proc_output` fixtures provide access to captured process metadata (exit codes, signals) and stdout/stderr content respectively, both during the active phase and post-shutdown, forming the basis for most launch_testing assertions.

### Test Fixtures and Timeouts

Integration tests inherently deal with asynchronous, timing-dependent system startup and behavior, requiring explicit timeout handling rather than assuming immediate readiness:

```python
def test_service_becomes_available(self):
    client = self.node.create_client(SetParameters, '/target_node/set_parameters')
    ready = client.wait_for_service(timeout_sec=15.0)
    self.assertTrue(ready, "Service did not become available within timeout")
```

Generous but bounded timeouts are standard practice, balancing tolerance for legitimate system startup latency against preventing indefinitely hung CI test runs when something is genuinely broken.

### Common Issues

- **Test hangs indefinitely rather than failing**: missing or overly generous timeouts on waits/spins; every blocking wait in an integration test should have an explicit, bounded timeout with a corresponding failure assertion.
- **Flaky tests due to startup timing races**: launched nodes/services not yet ready when active-phase test logic begins executing; use explicit readiness waits (`wait_for_service`, topic/message-based readiness checks) rather than fixed `sleep()` delays.
- **Resource leaks across test runs**: forgetting to call `rclpy.shutdown()` or `destroy_node()` in `tearDown`, causing state leakage or port/resource conflicts between sequential test executions.
- **Simulation-based tests fail only in CI, not locally**: often resource contention (CPU/GPU availability) differences between local development machines and CI runners affecting simulation real-time factor and timing-sensitive assertions; consider using simulated time (`use_sim_time`) consistently and avoiding wall-clock-dependent assertions.
- **Post-shutdown assertions never run**: forgetting to decorate the test class with `@launch_testing.post_shutdown_test()`, causing it to be treated (and potentially skipped or mis-ordered) as an active-phase test instead.

**Related Topics**

- Unit Testing with ament and pytest as the complementary narrow-scope testing layer
- Continuous Integration pipeline design for ROS 2 multi-node systems
- Gazebo/Ignition simulation integration for system-level test environments
- Hardware-in-the-loop testing strategies and their relationship to simulation-based CI
- `use_sim_time` configuration for deterministic time handling in simulated tests