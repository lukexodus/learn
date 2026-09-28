## Migration Strategies From ROS1 to ROS2


### Overview

Migrating a robotic software system from ROS 1 to ROS 2 involves more than a syntactic API port — it requires navigating architectural differences in discovery, build systems, communication QoS, and launch infrastructure, while keeping a (often production) system operational throughout the transition. This item covers the major migration strategies, planning considerations, and practical sequencing used to move a ROS 1 codebase to ROS 2 with manageable risk.

### Why Migration Is Non-Trivial

- **No 1:1 architectural mapping**: ROS 1's centralized master/roscore model, ROS 2's decentralized DDS discovery; ROS 1's `catkin` build system, ROS 2's `ament_cmake`/`colcon`; ROS 1's `actionlib`-composed actions, ROS 2's native action primitive — each of these requires conceptual translation, not just find-and-replace.
- **End-of-life pressure**: ROS 1's final long-term-support distribution (Noetic Ninjemys) has a defined end-of-life, making migration a forcing function for any team maintaining a long-lived ROS 1 codebase rather than an optional modernization. [Unverified: exact end-of-life and community support timelines should be confirmed against current ROS 1 Noetic documentation, since support windows and community activity levels can shift.]
- **Operational continuity**: Many ROS 1 systems are running in production (deployed robots, active research platforms) and cannot simply be taken offline for a big-bang rewrite.
- **Ecosystem package availability**: Third-party ROS 1 packages may not have a maintained ROS 2 equivalent, requiring either porting the package itself, finding an alternative, or maintaining a bridged ROS 1 component indefinitely.

### Migration Strategy Options

```mermaid
flowchart TD
    A[Migration Strategy Decision] --> B[Big Bang Rewrite]
    A --> C[Incremental Node-by-Node Migration]
    A --> D[Parallel Systems with Bridge]
    B --> E[Highest risk, fastest if successful]
    C --> F[Lower risk, longer timeline,<br/>uses ros1_bridge during transition]
    D --> G[Lowest short-term risk,<br/>highest long-term maintenance cost]
```

- **Big bang rewrite**: The entire system is ported to ROS 2 in one coordinated effort, then cut over at once. Lowest long-term maintenance burden (no bridge, no dual-stack complexity) but highest short-term risk — a large-scope rewrite increases the chance of subtle regressions surfacing only after cutover, and offers no fallback path if the rewrite runs into unexpected blockers.
- **Incremental node-by-node migration**: Individual nodes are ported to ROS 2 one at a time, with `ros1_bridge` maintaining interoperability between already-ported ROS 2 nodes and not-yet-ported ROS 1 nodes throughout the transition. Lower per-step risk and allows continuous validation, at the cost of a longer overall timeline and the operational overhead of running both ROS versions and the bridge simultaneously during the transition period.
- **Parallel systems**: The ROS 2 system is built and validated independently alongside the still-operational ROS 1 system (e.g., in simulation or on a secondary robot), with a defined cutover point once the ROS 2 system reaches feature parity. Useful when a full rewrite is warranted (e.g., significant architectural changes are desired anyway) but the ROS 1 system must remain the production system until ROS 2 is proven.

Most substantial production migrations favor incremental node-by-node migration, given the operational continuity requirement and the availability of `ros1_bridge` as a supporting tool.

### Migration Planning Steps

```mermaid
flowchart LR
    A[1. Inventory & Dependency Mapping] --> B[2. Prioritize Migration Order]
    B --> C[3. Port Messages/Interfaces First]
    C --> D[4. Port Nodes Incrementally]
    D --> E[5. Validate with Bridge in Place]
    E --> F[6. Retire Bridge, Complete Cutover]
```

1. **Inventory and dependency mapping**: Catalog all ROS 1 packages, their inter-dependencies, and whether each has a maintained ROS 2 equivalent, a community port, or requires an original port.
2. **Prioritize migration order**: Nodes with fewer dependencies, or nodes that are leaf nodes in the dependency graph, are typically ported first, minimizing the number of bridge-mediated connections needed at any given time.
3. **Port message/interface definitions first**: Since `ros1_bridge` requires both ROS 1 and ROS 2 versions of custom message types to exist for bridging, porting `.msg`/`.srv`/`.action` definitions early unblocks bridging for the nodes that depend on them.
4. **Port nodes incrementally**: Each ported node is validated against its ROS 1 counterparts across the bridge before proceeding to the next.
5. **Validate continuously**: Automated testing (ideally via CI, covering both bridged and native ROS 2 configurations) at each incremental step catches regressions early rather than accumulating undetected issues toward a risky final cutover.
6. **Retire the bridge**: Once all nodes are ported, `ros1_bridge` and the parallel ROS 1 installation are removed, completing the migration.

### Code-Level Porting Considerations

| ROS 1 Element | ROS 2 Equivalent | Migration Note |
| --- | --- | --- |
| `rospy.init_node()` / `ros::init()` | `rclpy.init()` + Node class / `rclcpp::init()` + Node class | ROS 2 uses an explicit Node object rather than implicit global node state |
| `rospy.Publisher`/`Subscriber` | `Node.create_publisher()`/`create_subscription()` | Requires explicit QoS profile decision, absent in ROS 1 |
| `rospy.Service` | `Node.create_service()` | Similar pattern; async calling conventions differ on the client side |
| `actionlib.SimpleActionServer` | `rclpy.action.ActionServer` / `rclcpp_action::Server` | Structural rewrite; ROS 2 actions are a native primitive, not topic-composed |
| `catkin` (`CMakeLists.txt`, `package.xml` format 1/2) | `ament_cmake` (`CMakeLists.txt`, `package.xml` format 3) | Build macros and manifest format both change |
| `roslaunch` XML | `launch` (Python/XML/YAML) | ROS 2 favors Python launch files; XML remains supported for closer syntactic migration |
| Parameter Server (global, centralized) | Per-node parameters | Requires redesigning any cross-node shared-configuration pattern |

### Handling Third-Party Package Dependencies

- **Check for an official ROS 2 port first**: Many widely-used ROS 1 packages (navigation stack, MoveIt, perception libraries) have actively maintained ROS 2 equivalents (Navigation2, MoveIt2) rather than being direct code ports — these are often architecturally improved rewrites rather than mechanical translations, meaning migration involves adopting new APIs and configuration patterns rather than porting old ones.
- **Community ports**: Some packages have community-maintained ROS 2 branches or forks; these should be evaluated for maintenance activity and compatibility with the target ROS 2 distribution before adoption.
- **No available port**: Requires either porting the package internally, finding a functionally equivalent alternative already available for ROS 2, or maintaining the package as a bridged ROS 1 component for longer than the rest of the system — a decision that should factor into overall migration timeline planning.

### Launch File Migration

ROS 1's XML-based `roslaunch` files require translation to ROS 2's `launch` system, most commonly written in Python for its greater flexibility (conditional logic, event handlers) though XML/YAML launch formats are also supported for a more direct syntactic migration path:

```xml
<!-- ROS 1 roslaunch -->
<launch>
    <node pkg="my_package" type="my_node" name="my_node_instance">
        <param name="rate" value="10"/>
    </node>
</launch>
```

```python
# ROS 2 launch (Python)
from launch import LaunchDescription
from launch_ros.actions import Node

def generate_launch_description():
    return LaunchDescription([
        Node(
            package='my_package',
            executable='my_node',
            name='my_node_instance',
            parameters=[{'rate': 10}]
        )
    ])
```

### Testing Strategy During Migration

- **Bridge-mediated integration tests**: Validating that a newly-ported ROS 2 node correctly interoperates (via `ros1_bridge`) with still-ROS-1 nodes it depends on, before and after each incremental porting step.
- **Behavioral regression tests**: Comparing system-level behavior (e.g., navigation outcomes, sensor processing results) between the pre-migration ROS 1 baseline and the in-progress ROS 2 system, to catch subtle behavioral differences introduced by QoS changes, timing differences, or API semantic differences.
- **Dual-stack CI**: Running CI pipelines that build and test both the remaining ROS 1 components and the growing ROS 2 components throughout the transition period, rather than switching CI infrastructure abruptly at the end.

### Common Pitfalls

- Underestimating the scope of QoS decisions required when porting topics — ROS 1 had no equivalent design surface, so every ported publisher/subscriber pair requires an explicit (and correct) QoS profile choice rather than inheriting sensible defaults automatically.
- Treating third-party package migration (e.g., adopting Navigation2 instead of porting the ROS 1 navigation stack directly) as a mechanical translation rather than an architectural adoption requiring its own learning curve and configuration rework.
- Running `ros1_bridge` far longer than planned due to underestimated porting effort for a small number of stubborn legacy nodes, prolonging dual-stack maintenance overhead.
- Insufficient behavioral regression testing, allowing subtle timing or QoS-related behavioral differences to reach production undetected until a field issue surfaces.
- Migrating build/launch infrastructure last rather than early, causing avoidable friction throughout the incremental node-porting process when it could have been resolved once, upfront.

**Related Topics**

- ROS1 Architecture and roscore
- ros1_bridge for Interoperability
- ROS1 catkin Build System
- ROS1 Communication Patterns
- QoS Policies in ROS 2
- Navigation2 and MoveIt2 as ROS 2 Successors
- CI/CD Pipelines for Robotics Software