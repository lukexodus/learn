## Debugging Transform Tree Issues

### Overview

Transform tree errors are among the most common runtime failures in ROS2 robotics stacks, typically surfacing as `LookupException`, `ConnectivityException`, or `ExtrapolationException` at the moment a node calls `lookup_transform()`. Because `tf2` is a distributed publish-subscribe system rather than a single authoritative service, tree issues often originate far from where the error is reported — a missing broadcaster, a duplicate parent assignment, or a clock mismatch on a completely different node. This section covers diagnostic tooling and systematic debugging approaches.

### Diagnostic Tools

**`tf2_tools view_frames`**

Generates a PDF visualization of the entire currently active transform tree by passively listening to `/tf` and `/tf_static` for a fixed window (default 5 seconds):

```bash
ros2 run tf2_tools view_frames
```

This produces `frames.pdf` in the working directory, showing each frame as a node with:

- The publishing rate (Hz) and average delay on each edge
- The most recent transform timestamp
- The broadcaster node name (when available)

**Key Points**

- A frame that appears as a disconnected/isolated node indicates its broadcaster is either not running or not publishing to the expected parent.
- An edge showing `0.000 Hz` or a large "Recent" delay value indicates the broadcaster has stopped publishing, distinct from never having published at all.

**`tf2_echo`**

Performs a live, continuous lookup between two named frames, printing translation and rotation (as quaternion, RPY, and matrix) at each update:

```bash
ros2 run tf2_ros tf2_echo map base_link
```

If the frames are not connected, this immediately surfaces the specific exception (e.g., `"base_link" passed to lookupTransform argument target_frame does not exist`), which is often more actionable than the same exception raised deep inside application code.

**`ros2 topic echo /tf` and `/tf_static`**

Raw inspection of the underlying message stream is useful for verifying:

- Whether a specific broadcaster is publishing at all
- Whether `frame_id` / `child_frame_id` are set to the intended values (a frequent bug is accidentally swapping parent and child)
- Whether timestamps are advancing (a frozen `stamp` field indicates a clock or timer bug in the broadcaster)

```bash
ros2 topic echo /tf --once
```

**RViz2 TF Display**

Adding the `TF` display in RViz2 renders all broadcast frames as colored axes in 3D space, with an adjustable tree-depth and per-frame enable/disable toggle in the display panel. This is the fastest way to visually confirm whether a frame's pose is sane (e.g., a sensor frame appearing far outside the robot's physical footprint indicates an incorrect static transform).

### Common Failure Modes

| Symptom | Likely Cause | Diagnostic Step |
| --- | --- | --- |
| `LookupException: frame does not exist` | Broadcaster node not running, or frame name typo | `ros2 topic echo /tf_static`, check for the exact frame string |
| `ConnectivityException` | Two disjoint trees (e.g., `map` tree and `odom` tree never linked) | `view_frames`, look for multiple tree roots |
| `ExtrapolationException: Lookup would require extrapolation into the future` | Listener requesting a timestamp newer than the broadcaster has published | Compare listener's query time against broadcaster's `header.stamp` |
| `ExtrapolationException: ... into the past` | Requested time older than the buffer cache window (default 10s) | Increase `Buffer` cache duration, or query with `rclpy.time.Time()` for latest |
| Two broadcasters for one child frame | Conflicting ownership of a frame (e.g., two localization nodes both publishing `map`→`odom`) | `view_frames` shows fluctuating/erratic Hz on the shared edge; grep launch files for duplicate broadcaster nodes |
| Transform appears frozen | Broadcaster crashed but node process still alive, or a stuck timer callback | Check `stamp` field advancement via `ros2 topic echo /tf` |
| Everything fails only in simulation | `use_sim_time` mismatch between broadcaster and listener nodes | Confirm `use_sim_time:=true` is set identically across **all** relevant nodes and check `/clock` topic is publishing |

### Diagnosing Multi-Root Trees

A `tf2` tree must have exactly one root (a frame with no parent). When `view_frames` shows two or more disconnected trees, `lookup_transform()` between frames on different trees always raises `ConnectivityException`, since no path exists.

```mermaid
graph TD
    subgraph Tree_A["Tree A (connected)"]
        map --> odom
        odom --> base_link
        base_link --> laser_frame
    end
    subgraph Tree_B["Tree B (disconnected - BUG)"]
        world --> camera_link
    end
```

This pattern commonly arises when a perception subsystem publishes its own root frame (e.g., `world`) instead of attaching to the robot's existing `base_link`, often due to a misconfigured launch argument or a third-party driver package with hardcoded frame names that don't match the rest of the stack.

### Debugging Workflow

```mermaid
flowchart TD
    A[Lookup fails at runtime] --> B{Which exception?}
    B -->|LookupException| C[Check frame exists: echo /tf_static]
    B -->|ConnectivityException| D[Run view_frames: look for multiple roots]
    B -->|ExtrapolationException| E{Future or past?}
    E -->|Future| F[Check listener query timestamp vs broadcaster rate]
    E -->|Past| G[Check buffer cache duration / query with latest time]
    C --> H[Confirm broadcaster node is running]
    D --> I[Trace missing link between trees]
    F --> J[Reduce lookup delay or use waitForTransform/timeout]
    G --> J
    H --> K[Fix launch file / node startup order]
    I --> K
    J --> K
```

### Programmatic Diagnostics

For issues that only manifest transiently (e.g., intermittent extrapolation errors under load), wrapping lookups with explicit exception logging is more informative than letting the exception propagate unhandled:

```python
from tf2_ros import LookupException, ConnectivityException, ExtrapolationException

try:
    t = self.buffer.lookup_transform('map', 'base_link', rclpy.time.Time())
except LookupException as e:
    self.get_logger().error(f'Frame missing: {e}')
except ConnectivityException as e:
    self.get_logger().error(f'Tree disconnected: {e}')
except ExtrapolationException as e:
    self.get_logger().warn(f'Timing issue: {e}')
```

Logging the specific exception subtype (rather than a generic `TransformException` catch-all) narrows the root cause immediately: a `ConnectivityException` points to a launch/architecture problem, while `ExtrapolationException` points to a timing/rate problem — these require entirely different fixes.

### Clock Synchronization Checks

When `use_sim_time` is involved, a quick sanity check is confirming that `/clock` is actively publishing and that affected nodes have the parameter set:

```bash
ros2 topic hz /clock
ros2 param get /my_node use_sim_time
```

`[Inference]` A mismatched `use_sim_time` setting is a frequent root cause of extrapolation errors that only appear when launching via a simulation launch file but not when running nodes standalone, since real-world wall-clock timestamps and simulated `/clock` timestamps diverge arbitrarily.

**Key Points**

- Always start diagnosis with `view_frames` for a static snapshot of tree topology before investigating timing-specific issues.
- `tf2_echo` is preferable to application-level debugging for isolating whether an issue is in the transform infrastructure versus the consuming node's logic.
- Exception type determines the debugging path: existence problems, connectivity problems, and timing problems each have distinct root causes and should not be conflated.

**Related Topics**

- Broadcasting and Listening to Transforms
- tf2 Buffer Cache Duration and Time Travel Queries
- `robot_state_publisher` and URDF-Driven Static Transforms
- Multi-Robot TF Namespacing Strategies
- ROS2 `/clock` Topic and Simulated Time Configuration