## Static Versus Dynamic Transforms

### Overview

`tf2` divides all transforms into two categories governed by fundamentally different publishing patterns and QoS semantics: **static** transforms, which never change and are published once with persistence, and **dynamic** transforms, which change continuously and are published repeatedly over time. This distinction is not merely an optimization — it directly determines which topic a transform is published on (`/tf_static` vs. `/tf`), what QoS durability applies, and how a subscriber correctly consumes each kind.

### Defining the Distinction

A transform is a candidate for **static** treatment when the relationship between parent and child frame is fixed for the entire runtime of the system — a sensor rigidly bolted to a chassis, the offset from a robot's base to a wheel that never itself moves relative to the chassis (as distinct from the wheel's *rotation*, which is dynamic). A transform must be **dynamic** when the relationship genuinely changes during operation — a moving joint, the robot's pose within the world, any frame whose offset from its parent is a function of live sensor data or time.

```mermaid
flowchart TD
    A[Is the parent-child offset fixed for the entire runtime?] -->|Yes| B["Static: publish once via /tf_static"]
    A -->|No| C["Dynamic: publish repeatedly via /tf"]
    B --> D["TRANSIENT_LOCAL durability - late subscribers still receive it"]
    C --> E["VOLATILE-style continuous republishing, timestamped per message"]
```

### Publishing Static Transforms

```python
from tf2_ros import StaticTransformBroadcaster
from geometry_msgs.msg import TransformStamped

class StaticFramePublisher(Node):
    def __init__(self):
        super().__init__('static_broadcaster')
        self.tf_static_broadcaster = StaticTransformBroadcaster(self)
        self.make_transform()

    def make_transform(self):
        t = TransformStamped()
        t.header.stamp = self.get_clock().now().to_msg()
        t.header.frame_id = 'base_link'
        t.child_frame_id = 'lidar_link'
        t.transform.translation.x = 0.15
        t.transform.translation.y = 0.0
        t.transform.translation.z = 0.10
        t.transform.rotation.w = 1.0
        self.tf_static_broadcaster.sendTransform(t)
```

`StaticTransformBroadcaster.sendTransform()` is called **once**, typically in a node's constructor — there is no repeated publishing loop, since the underlying `/tf_static` topic uses `TRANSIENT_LOCAL` durability, meaning the DDS middleware itself retains the last published message and delivers it automatically to any subscriber that connects later, even long after the original publish call. This is precisely why a single call suffices: the persistence guarantee is provided by QoS durability, not by the application repeatedly republishing.

### Publishing Dynamic Transforms

```python
from tf2_ros import TransformBroadcaster

class DynamicFramePublisher(Node):
    def __init__(self):
        super().__init__('dynamic_broadcaster')
        self.tf_broadcaster = TransformBroadcaster(self)
        self.timer = self.create_timer(0.05, self.broadcast_transform)

    def broadcast_transform(self):
        t = TransformStamped()
        t.header.stamp = self.get_clock().now().to_msg()
        t.header.frame_id = 'odom'
        t.child_frame_id = 'base_link'
        t.transform.translation.x = self.current_x
        t.transform.translation.y = self.current_y
        t.transform.rotation.z = self.current_yaw_quat_z
        t.transform.rotation.w = self.current_yaw_quat_w
        self.tf_broadcaster.sendTransform(t)
```

`TransformBroadcaster.sendTransform()` is called repeatedly, typically on a timer, since the transform value itself changes with the robot's actual motion. Each published message carries its own `header.stamp`, and `tf2`'s buffer retains a rolling window of recent dynamic transforms, enabling `lookup_transform` calls to query the transform's value at a specific past timestamp, not merely the most recent one.

### QoS and Topic Differences

| Aspect | `/tf_static` | `/tf` |
| --- | --- | --- |
| Durability | `TRANSIENT_LOCAL` | `VOLATILE` |
| Publish frequency | Once (or rarely, e.g., on reconfiguration) | Continuously, per timer or event |
| Late subscriber behavior | Receives last published value automatically | Receives nothing published before it connected |
| Typical source | `robot_state_publisher` (fixed URDF joints), sensor mount calibration nodes | `robot_state_publisher` (moving joints), odometry, localization |

A late-joining subscriber to `/tf` (e.g., a visualization tool started well after the system has been running) will have no transforms for any frame until the next dynamic publish arrives — this is expected and correct behavior for genuinely time-varying data, in contrast to `/tf_static`'s deliberate persistence.

### Deciding Static vs. Dynamic for a Given Frame

The determining question is not "does this joint move" in an absolute sense, but "does *this specific parent-child relationship* change." A `fixed` URDF joint is unambiguously static. A `revolute`/`prismatic`/`continuous` URDF joint is unambiguously dynamic, since its transform depends on the joint's current position value. Ambiguity arises mainly in custom/non-URDF-derived transforms — for example, a manually calibrated sensor extrinsic offset, determined once via a calibration procedure and not expected to change during operation, is appropriately published as static even though it was derived from a dynamic-feeling calibration process, because the resulting relationship itself is fixed thereafter.

### robot_state_publisher's Dual Role

```mermaid
flowchart LR
    A[URDF: fixed joints] --> B[robot_state_publisher]
    C[URDF: revolute/prismatic/continuous joints + /joint_states] --> B
    B --> D["/tf_static (fixed joint transforms)"]
    B --> E["/tf (dynamic joint transforms, updated per /joint_states message)"]
```

`robot_state_publisher` is the canonical example of a single node correctly splitting its output across both topics based on each joint's type — it inspects the URDF at startup, classifies each joint, and routes each computed transform to the appropriate topic automatically, without the application author needing to manually distinguish the two categories themselves.

### Static/Dynamic Transform Diagram (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 280">
\<style\>
.box{fill:#1e293b;stroke:#38bdf8;stroke-width:1.5;}
.txt{fill:#e2e8f0;font-family:monospace;font-size:12px;}
.title{fill:#38bdf8;font-family:monospace;font-size:14px;font-weight:bold;}
\</style\>
<text x="10" y="20" class="title">Static vs Dynamic Publishing (svg_diagram)</text>
<rect x="20" y="45" width="280" height="70" class="box" />
<text x="30" y="65" class="txt">StaticTransformBroadcaster</text>
<text x="30" y="80" class="txt">sendTransform() called ONCE</text>
<text x="30" y="93" class="txt">-&gt; /tf_static, TRANSIENT_LOCAL</text>
<text x="30" y="106" class="txt">Late subscriber still gets it</text>
<rect x="340" y="45" width="280" height="70" class="box" />
<text x="350" y="65" class="txt">TransformBroadcaster</text>
<text x="350" y="80" class="txt">sendTransform() called on TIMER</text>
<text x="350" y="93" class="txt">-&gt; /tf, VOLATILE, per-message stamp</text>
<text x="350" y="106" class="txt">Late subscriber gets nothing until next publish</text>
<rect x="20" y="140" width="600" height="35" class="box" />
<text x="30" y="163" class="txt">robot_state_publisher: classifies URDF joints, routes to correct topic automatically</text>
<rect x="20" y="185" width="600" height="35" class="box" />
<text x="30" y="208" class="txt">Decision test: does THIS parent-child relationship change during runtime?</text>
</svg>

### Common Pitfalls

- Continuously republishing a genuinely static transform on a timer (unnecessary overhead) instead of relying on `StaticTransformBroadcaster`'s single-call-plus-durability mechanism
- Publishing a genuinely dynamic transform via `StaticTransformBroadcaster`, causing subscribers to receive only the first-ever published value permanently, since the `TRANSIENT_LOCAL`/single-publish pattern has no mechanism for the value to subsequently update
- Assuming a late-joining subscriber to `/tf` will retroactively receive transforms published before it connected — this is correct-and-expected behavior for `/tf`, unlike `/tf_static`, but is sometimes mistaken for a bug when a visualization tool started late shows a frame as briefly "missing" until the next dynamic publish
- Treating a one-time calibration result as needing dynamic republishing "to be safe," when the underlying relationship is genuinely fixed post-calibration and static publishing is both correct and more efficient
- Two nodes both attempting to statically broadcast the same frame's transform, which — like the dynamic-transform single-parent violation — produces an ambiguous or conflicting tree, since `/tf_static`'s persistence does not resolve which of two competing static publishers "wins"

[Inference] The precise interaction between `/tf_static`'s `TRANSIENT_LOCAL` durability and buffer behavior when a static transform is republished with an updated value (e.g., after a recalibration event) may have subtleties depending on the specific `tf2_ros` implementation version, so a system requiring runtime-updatable "static" transforms should verify this behavior explicitly rather than assume a straightforward overwrite-and-redeliver semantics.

**Related Topics**

- TF2 Concepts and Transform Trees
- QoS Durability Policies (`TRANSIENT_LOCAL` vs. `VOLATILE`) in Depth
- Robot State and Joint State Publishing
- Sensor Extrinsic Calibration and Static Transform Publishing Patterns
- Diagnosing Missing or Conflicting Transforms with `tf2_tools`