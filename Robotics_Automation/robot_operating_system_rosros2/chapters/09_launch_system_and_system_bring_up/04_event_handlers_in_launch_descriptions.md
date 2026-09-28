## Event Handlers in Launch Descriptions

### Overview

Event handlers allow a ROS2 launch description to react to lifecycle events occurring during launch execution — a process starting, exiting, an I/O stream producing output, or a custom application-defined event — rather than only expressing a static, up-front set of actions. `RegisterEventHandler` is the action that attaches a handler to the launch system's event bus; the handler itself is one of several `OnXxx` classes (`OnProcessStart`, `OnProcessExit`, `OnProcessIO`, `OnShutdown`, etc.) paired with a callback or set of follow-up actions.

### Why Event Handlers Matter

Without event handlers, a launch description is essentially "start everything listed, more or less concurrently." Many real bring-up sequences require **ordering** — a controller node must not start until a hardware driver has finished initializing; a cleanup action must run only after a specific process exits; a system should shut down entirely if one critical node crashes. Event handlers express these dependencies declaratively rather than relying on ad hoc `sleep`-based delays, which are inherently fragile.

### OnProcessStart

```python
from launch.actions import RegisterEventHandler, LogInfo
from launch.event_handlers import OnProcessStart
from launch_ros.actions import Node

driver_node = Node(package='my_package', executable='hardware_driver')

on_start_handler = RegisterEventHandler(
    OnProcessStart(
        target_action=driver_node,
        on_start=[LogInfo(msg='Hardware driver has started.')]
    )
)
```

`target_action` identifies which specific action's start event this handler listens for — critical when a launch description contains multiple `Node` actions, since the handler must be scoped to the correct one rather than firing on any process start.

### OnProcessExit: Sequencing Dependent Actions

```python
from launch.actions import RegisterEventHandler
from launch.event_handlers import OnProcessExit
from launch_ros.actions import Node

calibration_node = Node(package='my_package', executable='calibration_routine')
controller_node = Node(package='my_package', executable='main_controller')

sequence_handler = RegisterEventHandler(
    OnProcessExit(
        target_action=calibration_node,
        on_exit=[controller_node]
    )
)

launch_description = LaunchDescription([
    calibration_node,
    sequence_handler
])
```

Here, `controller_node` is **not** included directly in the top-level `LaunchDescription` list — it is only launched as a consequence of `calibration_node` exiting, via the `on_exit` action list. This is the standard pattern for "run a one-shot setup process to completion, then start the main system" sequencing, avoiding a fixed-duration `sleep` that either finishes too early (calibration still running) or wastes time (calibration finished sooner than the fixed delay assumed).

### OnShutdown: Cleanup Logic

```python
from launch.event_handlers import OnShutdown
from launch.actions import RegisterEventHandler, LogInfo

shutdown_handler = RegisterEventHandler(
    OnShutdown(
        on_shutdown=[LogInfo(msg='Launch system is shutting down, running cleanup...')]
    )
)
```

`OnShutdown` fires when the overall launch process is being torn down — whether due to Ctrl+C, an explicit shutdown request, or all managed processes having exited — making it the appropriate place for cleanup actions that should run regardless of *why* shutdown was triggered.

### OnProcessIO: Reacting to Process Output

```python
from launch.event_handlers import OnProcessIO
from launch.actions import RegisterEventHandler

def handle_output(event):
    if b'ERROR' in event.text:
        print("Detected error output from process!")

io_handler = RegisterEventHandler(
    OnProcessIO(
        target_action=driver_node,
        on_stdout=handle_output,
        on_stderr=handle_output
    )
)
```

`OnProcessIO` lets a launch file inspect a monitored process's stdout/stderr byte stream as it is produced, invoking a Python callback per chunk of output — usable for basic health-check patterns (e.g., waiting for a specific "ready" log line before triggering a dependent action), though this pattern is comparatively fragile since it depends on matching literal output text rather than a structured readiness signal.

### Combining Event Handlers With Conditions

Event handler actions can themselves be conditional, or trigger conditional follow-up logic, though composing several layers of conditions and event handlers can quickly reduce launch file readability — a common tradeoff to weigh against splitting the logic into a dedicated `OpaqueFunction` instead.

### Emit and Match Custom Events

Beyond the built-in process lifecycle events, the launch system supports emitting and matching arbitrary custom events via `EmitEvent` and a matcher, enabling application-specific coordination patterns beyond process start/exit — for example, coordinating with **lifecycle nodes** (ROS2's managed-node state machine), where `ChangeState` events drive a node through `configure` → `activate` transitions as part of the launch sequence itself, rather than nodes self-activating on process start.

### Event Handler Sequencing Diagram

```mermaid
flowchart TD
    A[LaunchDescription starts] --> B[calibration_node process starts]
    B --> C{calibration_node exits}
    C --> D["OnProcessExit handler fires"]
    D --> E[controller_node launched via on_exit]
    E --> F["OnProcessStart handler for controller_node fires"]
    F --> G[LogInfo: controller started]
    H[Ctrl+C or shutdown trigger] --> I["OnShutdown handler fires"]
    I --> J[Cleanup actions run]
```

### Event Handler Types Reference

| Handler | Triggers On | Common Use |
| --- | --- | --- |
| `OnProcessStart` | A monitored process begins running | Logging, kicking off a dependent parallel action |
| `OnProcessExit` | A monitored process terminates | Sequencing a follow-up action, restart logic |
| `OnProcessIO` | stdout/stderr output produced | Basic text-pattern-based readiness detection |
| `OnShutdown` | Launch system shutdown begins | Cleanup, final logging, resource release |
| `OnExecutionComplete` | A non-process action completes | Sequencing after non-process launch actions |

### Event Flow Diagram (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 280">
\<style\>
.box{fill:#1e293b;stroke:#38bdf8;stroke-width:1.5;}
.txt{fill:#e2e8f0;font-family:monospace;font-size:12px;}
.title{fill:#38bdf8;font-family:monospace;font-size:14px;font-weight:bold;}
\</style\>
<text x="10" y="20" class="title">Event Handler Chain (svg_diagram)</text>
<rect x="20" y="45" width="180" height="40" class="box" />
<text x="30" y="65" class="txt">calibration_node</text>
<text x="30" y="78" class="txt">(runs to completion)</text>
<rect x="240" y="45" width="180" height="40" class="box" />
<text x="250" y="65" class="txt">OnProcessExit</text>
<text x="250" y="78" class="txt">target_action=calibration</text>
<rect x="460" y="45" width="160" height="40" class="box" />
<text x="470" y="65" class="txt">controller_node</text>
<text x="470" y="78" class="txt">(on_exit trigger)</text>
<line x1="200" y1="65" x2="240" y2="65" stroke="#38bdf8" />
<line x1="420" y1="65" x2="460" y2="65" stroke="#38bdf8" />
<rect x="20" y="120" width="600" height="35" class="box" />
<text x="30" y="143" class="txt">OnProcessIO: monitors stdout/stderr, callback on chunk received</text>
<rect x="20" y="165" width="600" height="35" class="box" />
<text x="30" y="188" class="txt">OnShutdown: fires on Ctrl+C or full teardown, runs cleanup actions</text>
<rect x="20" y="210" width="600" height="35" class="box" />
<text x="30" y="233" class="txt">EmitEvent/ChangeState: drives lifecycle node state transitions</text>
</svg>

### Common Pitfalls

- Omitting `target_action` (or using it incorrectly) on `OnProcessStart`/`OnProcessExit`, causing the handler to either fail to attach correctly or fire for the wrong process in a launch file with multiple nodes
- Relying on `OnProcessIO` text-matching for readiness detection when the monitored node's log format changes, silently breaking the sequencing without an obvious launch-time error
- Building deeply nested chains of `RegisterEventHandler` for what is fundamentally a fixed, always-true startup order — often better expressed with `TimerAction` for genuinely fixed delays or restructured via `OpaqueFunction` for clarity
- Assuming an action referenced only inside another handler's `on_exit`/`on_start` list will appear in `ros2 launch`'s upfront process listing — it will not be started until its triggering event actually fires, which can be confusing when debugging why a node seems "missing" at launch time
- Not handling the case where the triggering process exits with a **non-zero** (error) code the same way as a clean exit — `OnProcessExit` fires regardless of exit code by default, so success/failure branching requires explicitly inspecting the exit code within the handler logic

[Inference] The exact set of built-in event handler classes and their constructor signatures (e.g., additional predicates for filtering by exit code) has been extended across ROS2 releases, so a launch file relying on a specific handler's advanced filtering options should confirm that option's availability in the target ROS2 distribution's `launch` package version.

**Related Topics**

- Lifecycle Nodes and Managed State Transitions (`ChangeState`, `EmitEvent`)
- `TimerAction` for Fixed-Delay Sequencing
- `OpaqueFunction` vs. Event-Handler-Based Imperative Logic
- Process Exit Code Handling and Restart Policies
- Health-Check Patterns for Robust System Bring-Up