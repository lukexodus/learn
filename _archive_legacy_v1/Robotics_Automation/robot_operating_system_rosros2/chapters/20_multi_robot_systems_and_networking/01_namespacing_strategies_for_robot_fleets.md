## Namespacing Strategies for Robot Fleets

### Overview

Namespacing is the primary mechanism in ROS 2 for isolating and organizing topics, services, actions, and nodes when multiple robots (or multiple instances of the same software stack) share a network. A well-designed namespacing strategy prevents topic/service collisions between fleet members, enables per-robot addressing, and keeps shared/global resources cleanly separated from robot-specific ones.

### Key Points

- ROS 2 namespaces prefix a node's topics, services, and actions with a hierarchical path (e.g. `/robot1/cmd_vel`), applied either via launch-time remapping or node-level namespace parameters.
- The standard fleet pattern assigns each robot a **unique top-level namespace** (typically its robot ID or hostname), under which its entire software stack's topics/services are automatically scoped.
- Namespacing alone does not solve **DDS discovery scaling** issues in large fleets — that requires complementary strategies like **DDS Domain IDs** or **discovery server** configurations.
- Global/shared resources (fleet management, shared maps, coordination topics) are deliberately kept *outside* per-robot namespaces to remain fleet-wide.

### Basic Namespacing Mechanics

A node's namespace can be set at launch time without modifying source code:

```python
from launch import LaunchDescription
from launch_ros.actions import Node

def generate_launch_description():
    return LaunchDescription([
        Node(
            package='my_robot_bringup',
            executable='robot_driver',
            namespace='robot1',
            name='driver',
        ),
    ])
```

This causes all of the node's topics (e.g. `/cmd_vel`, `/odom`) to be automatically prefixed: `/robot1/cmd_vel`, `/robot1/odom`.

### Per-Robot Namespace Pattern

The standard fleet architecture launches an identical software stack per robot, parameterized only by namespace and robot-specific config:

```mermaid
flowchart TD
    A[Fleet] --> B["/robot1 namespace"]
    A --> C["/robot2 namespace"]
    A --> D["/robot3 namespace"]

    B --> B1[/robot1/cmd_vel]
    B --> B2[/robot1/odom]
    B --> B3[/robot1/scan]
    B --> B4[/robot1/tf, /robot1/tf_static]

    C --> C1[/robot2/cmd_vel]
    C --> C2[/robot2/odom]
    C --> C3[/robot2/scan]

    A --> E["Global / Shared - no namespace"]
    E --> E1[/fleet/status]
    E --> E2[/shared_map]
```

Launch file parameterized for reuse across robots:

```python
def generate_launch_description():
    robot_name = LaunchConfiguration('robot_name')

    return LaunchDescription([
        DeclareLaunchArgument('robot_name', default_value='robot1'),

        Node(
            package='nav2_bringup',
            executable='bringup_launch.py',
            namespace=robot_name,
            parameters=[{'use_namespace': True}],
        ),
    ])
```

```bash
ros2 launch my_fleet_bringup robot_bringup.launch.py robot_name:=robot1
ros2 launch my_fleet_bringup robot_bringup.launch.py robot_name:=robot2
```

### TF Namespacing Considerations

TF is a notable special case: transforms are typically published on `/tf` and `/tf_static`, and if multiple robots publish to the same global TF tree without namespacing, frame ID collisions occur (e.g. two robots both publishing a `base_link` frame).

Two established approaches:

| Approach | Mechanism | Trade-off |
| --- | --- | --- |
| **Namespaced TF topics** | Each robot publishes to `/robot1/tf`, maintaining fully separate TF trees per robot | Simple, avoids collisions entirely, but robots cannot directly look up each other's frames without additional bridging |
| **Prefixed frame IDs, shared `/tf`** | All robots publish to the same global `/tf`, but frame IDs are prefixed (`robot1/base_link`, `robot2/base_link`) | Enables cross-robot frame lookups (e.g. relative robot positions) within a single TF tree, at the cost of requiring consistent prefix conventions throughout the stack |

```xml
<!-- Frame prefix approach in a URDF/xacro-based launch -->
<link name="$(arg robot_name)/base_link"/>
```

[Inference] Fully independent per-robot TF namespacing (`/robot1/tf`) is generally simpler to reason about for single-robot-stack reuse, while shared-tree frame-prefixing is typically favored specifically when cross-robot spatial reasoning (e.g. relative formation control, multi-robot mapping alignment) is a requirement.

### Nav2 Multi-Robot Namespacing

Nav2's bringup explicitly supports namespaced multi-robot deployment via the `use_namespace` and `namespace` launch arguments, which correctly scope not just topics but also the internal lifecycle node names and TF frame prefixes used by the navigation stack:

```bash
ros2 launch nav2_bringup bringup_launch.py \
  namespace:=robot1 \
  use_namespace:=True \
  map:=/path/to/map.yaml
```

Each robot instance then runs its own independent `controller_server`, `planner_server`, `bt_navigator`, etc., fully isolated under its namespace.

### DDS Domain ID Separation

Beyond ROS-level namespacing, the **DDS Domain ID** controls network-level discovery isolation — nodes on different domain IDs cannot discover or communicate with each other at all, independent of namespace configuration:

```bash
export ROS_DOMAIN_ID=1   # Robot 1's entire stack
export ROS_DOMAIN_ID=2   # Robot 2's entire stack
```

| Strategy | Use Case |
| --- | --- |
| **Single domain, per-robot namespaces** | Robots need to observe/interact with each other's topics (fleet coordination, shared perception) |
| **Separate domain IDs per robot** | Robots operate fully independently with no cross-robot ROS communication required; isolates DDS discovery traffic entirely |

Mixing both — shared domain for fleet-wide coordination combined with namespacing for topic isolation — is the common choice for cooperative multi-robot systems.

### Discovery Scaling in Large Fleets

Default DDS discovery (Simple Discovery Protocol) creates O(n²) discovery traffic as fleet size grows, since every participant announces itself to every other participant. Mitigations for larger fleets:

| Approach | Mechanism |
| --- | --- |
| **Discovery Server** (`fastdds discovery`) | Centralizes discovery through a designated server, reducing peer-to-peer discovery traffic from O(n²) |
| **`ROS_AUTOMATIC_DISCOVERY_RANGE`** | Restricts discovery scope (e.g. `LOCALHOST`, `SUBNET`) to limit unnecessary cross-network discovery attempts |
| **Static peer lists** | Manually specifying known participants rather than relying on multicast discovery |

```bash
export ROS_DISCOVERY_SERVER="192.168.1.10:11811"
export ROS_AUTOMATIC_DISCOVERY_RANGE=SUBNET
```

[Inference] Discovery scaling strategy selection generally depends on fleet size and network topology — small fleets (under roughly a dozen robots) on a reliable local network often function adequately with default discovery, while larger or bandwidth-constrained deployments typically benefit from a discovery server architecture.

### Shared vs. Robot-Scoped Resources

A deliberate architectural decision in fleet systems is which resources live inside vs. outside robot namespaces:

| Resource Type | Typical Placement |
| --- | --- |
| Robot-specific sensors, actuators, local planning | Inside `/robotN/` namespace |
| Fleet management/dispatch node | Global (unnamespaced), communicates with each robot's namespaced action/service interfaces |
| Shared map server (if robots share a common environment map) | Global, referenced by each robot's namespaced Nav2 stack via remapping |
| Inter-robot coordination topics (e.g. traffic/collision avoidance broadcasts) | Global or a dedicated shared namespace (e.g. `/fleet/`) |

```python
Node(
    package='nav2_map_server',
    executable='map_server',
    namespace='',  # explicitly global, not under any robot namespace
),
```

### Common Issues

- **TF lookup failures between namespaced robots**: expected behavior under the fully-namespaced-TF-tree approach — cross-robot frame lookups require bridging (e.g. a static transform publisher relating each robot's tree to a shared world frame) rather than direct TF queries.
- **Topic collisions despite namespacing**: often caused by a node explicitly hardcoding an absolute topic name (leading `/`) in source code, which bypasses namespace prefixing entirely regardless of launch-time namespace configuration.
- **Excessive discovery traffic / slow node startup in large fleets**: default DDS discovery scaling; consider a Discovery Server or `ROS_AUTOMATIC_DISCOVERY_RANGE` restriction.
- **Nav2 lifecycle nodes fail to transition under namespace**: verify `use_namespace:=True` was passed consistently — some Nav2 launch files require this flag explicitly alongside `namespace` for internal service names to resolve correctly.

**Related Topics**

- DDS Discovery Server configuration for large-scale fleet deployments
- Multi-Robot Nav2 Bringup and per-robot lifecycle management
- TF frame prefixing conventions for cross-robot spatial reasoning
- ROS 2 domain bridging and cross-domain communication patterns
- Fleet management architectures and task dispatch systems