## Nav2 Architecture Overview


### Overview

Nav2 (Navigation2) is the ROS2 navigation framework enabling a mobile robot to move safely from one point to another, and is the successor to the ROS1 Navigation Stack. Nav2 uses behavior trees to create customized and intelligent navigation behavior by orchestrating many independent modular servers, where a task server can compute a path, control effort, recovery, or any other navigation-related task, and these separate servers communicate with the behavior tree over a ROS2 interface such as an action server or service. This section covers the server decomposition, the behavior tree orchestration model, the lifecycle management system, and the costmap architecture underlying the stack.

### From `move_base` to Behavior Trees

The architectural shift from ROS1's monolithic `move_base` node to Nav2's design was deliberate and total — as summarized by the framework's own creators, the ROS1 `move_base` node was replaced entirely by a behavior-tree-based navigation node called `bt_navigator`, with recovery behaviors becoming actions within the behavior tree rather than a fixed built-in sequence, and the single global/local planner-costmap coupling split into independent `planner_server` and `controller_server` ROS2 action servers (`ComputePathToPose` and `FollowPath` respectively).

**Key Points**

- This decomposition directly improved extensibility, flexibility, modularization, and reliability relative to the monolithic `move_base` design — each concern (planning, control, recovery, path smoothing) became an independently pluggable, independently testable server rather than an internal code path within one large node.

### Server Decomposition

```mermaid
flowchart TD
    subgraph BT["bt_navigator"]
        Tree[Behavior Tree Execution]
    end
    Tree -->|ComputePathToPose action| Planner[planner_server]
    Tree -->|FollowPath action| Controller[controller_server]
    Tree -->|Spin/BackUp/Wait actions| Behavior[behavior_server]
    Tree -->|action| Smoother[smoother_server]
    Tree -->|action| Waypoint[waypoint_follower]

    Planner --> GlobalCM[global_costmap]
    Controller --> LocalCM[local_costmap]

    subgraph External["External / Localization"]
        AMCL[amcl]
        MapServer[map_server]
        RSP[robot_state_publisher]
    end

    MapServer -->|/map| AMCL
    AMCL -->|map->odom TF| Controller
    RSP -->|robot description TF| Controller
```

Each major server plays a distinct role:

| Server | Responsibility |
| --- | --- |
| `bt_navigator` | Runs a behavior tree implementing the robot's general navigation logic, using BehaviorTree.CPP to control program flow |
| `planner_server` | Computes a collision-free path from the current pose to a goal, avoiding obstacles, using the `global_costmap` |
| `controller_server` | Controls the robot as it follows the computed path, using the `local_costmap` |
| `smoother_server` | Smooths path plans to be more continuous and dynamically feasible before or during following |
| `behavior_server` | Hosts recovery behaviors (spinning, waiting, backing up) as individually pluggable actions, instantiating an action server per behavior that the behavior tree can invoke |
| `waypoint_follower` | Follows a sequence of waypoints, invoking the underlying navigation behavior for each in turn |
| `velocity_smoother` | Smooths output velocity commands to guarantee dynamic feasibility before they reach the robot base |
| Collision Monitor | Monitors raw sensor data for imminent collision or dangerous situations, independent of the main planning/control loop |

**Key Points**

- The `behavior_server` and the `bt_navigator` are distinct servers with distinct roles: the `bt_navigator` orchestrates *which* actions to invoke and in what sequence via the behavior tree's logic, while the `behavior_server` hosts the actual recovery *implementations* (spin, wait, back up) as callable plugins — this separation is what allows new recovery behaviors to be added as plugins without modifying the tree-execution logic itself.
- `nav2_core` provides the plugin interface layer enabling custom algorithms and behaviors (custom planners, controllers, or recoveries) to be substituted for Nav2's built-in defaults without modifying the surrounding server or behavior tree infrastructure — this is the primary extension point for algorithm-level customization.

### Behavior Trees as the Orchestration Layer

A behavior tree is a hierarchical program-flow control structure, similar to a state machine but hierarchical rather than flat, used to sequence and condition the invocation of Nav2's independent servers. A behavior tree can periodically replan the global path (e.g., at a fixed rate) and incorporate recovery actions directly into its structure, rather than these being hardcoded fallback logic external to the main navigation flow:

```xml
<root main_tree_to_execute="MainTree">
  <BehaviorTree ID="MainTree">
    <RecoveryNode number_of_retries="6">
      <PipelineSequence>
        <RateController hz="1.0">
          <ComputePathToPose goal="{goal}" path="{path}"/>
        </RateController>
        <FollowPath path="{path}"/>
      </PipelineSequence>
      <ReactiveFallback>
        <Spin/>
        <Wait wait_duration="5"/>
      </ReactiveFallback>
    </RecoveryNode>
  </BehaviorTree>
</root>
```

**Key Points**

- Because the navigation logic lives in an externally-editable XML behavior tree rather than compiled control flow, a robot's overall navigation strategy — how aggressively to retry, which recovery behaviors to attempt and in what order, whether to periodically replan — can be reconfigured without recompiling or modifying any server code, and a robot may load multiple different behavior trees for different task types (simple point-to-point navigation versus object-following, for instance).
- Each leaf node in the tree (e.g., `ComputePathToPose`, `FollowPath`, `Spin`) corresponds to a ROS2 action call into the relevant server; the tree itself contains no navigation algorithm logic, only sequencing, fallback, and retry structure — all actual computation happens inside the independently pluggable servers the tree invokes.

### Lifecycle Management

Nav2's nodes are implemented as `LifecycleNode`s, and a dedicated `lifecycle_manager` node ensures all nodes are brought up in the correct order, so that nodes with a dependency on others are activated only once the prior node has been correctly activated:

```mermaid
stateDiagram-v2
    [*] --> Unconfigured
    Unconfigured --> Inactive: configure
    Inactive --> Active: activate
    Active --> Inactive: deactivate
    Inactive --> Unconfigured: cleanup
    Active --> [*]: shutdown
```

```yaml
lifecycle_nodes: ['controller_server',
                   'smoother_server',
                   'planner_server',
                   'behavior_server',
                   'bt_navigator',
                   'waypoint_follower',
                   'velocity_smoother']
```

**Key Points**

- This is the same managed-lifecycle pattern discussed generally for sensor drivers requiring staged startup, applied here specifically to enforce correct bring-up ordering across a set of mutually-dependent navigation servers, rather than relying on each server independently guessing whether its dependencies are ready.
- Nav2 nodes are loaded from `navigation_launch.py` in the `nav2_bringup` package, with configuration parameters loaded from a `nav2_params.yaml` file, and can be loaded either as individual standalone processes or composed into a single container process — following the same composability tradeoffs (deployment flexibility versus intra-process performance) discussed for sensor and vision pipelines generally.

### Costmap Architecture

Nav2 Costmap 2D converts sensor data into a costmap representation of the world, and critically, the planner and controller each use their own independent costmap instance rather than sharing one: the `planner_server` relies on the `global_costmap` (typically covering the full known map) while the `controller_server` uses the `local_costmap` (typically a smaller, robot-centered rolling window updated at higher frequency for immediate obstacle avoidance).

```mermaid
flowchart LR
    subgraph GlobalCostmap["global_costmap"]
        StaticLayer[Static Layer:<br/>from map_server]
        ObstacleLayerG[Obstacle Layer]
        InflationLayerG[Inflation Layer]
    end
    subgraph LocalCostmap["local_costmap"]
        ObstacleLayerL[Obstacle Layer:<br/>live sensor data]
        VoxelLayer[Voxel Layer:<br/>3D obstacle tracking]
        InflationLayerL[Inflation Layer]
    end
    Sensors["/scan, /points"] --> ObstacleLayerG
    Sensors --> ObstacleLayerL
```

**Key Points**

- The global/local costmap split directly mirrors the different roles of planning versus control: the `planner_server` needs a broad, relatively stable view of the whole navigable environment to compute a full route, while the `controller_server` needs a fast-updating, immediate-vicinity view to react to newly-detected obstacles as the robot actually moves — using one shared costmap for both purposes would poorly serve at least one of these two very different update-rate and spatial-extent requirements.
- Costmaps are themselves layered and pluggable (static, obstacle, voxel, inflation, and custom layers), following the same `nav2_core` plugin extension pattern as planners and controllers — this is covered in depth under costmap layer configuration specifically.

### Localization's Role in the Architecture

AMCL (Adaptive Monte Carlo Localization) determines the robot's pose on a pre-built map, publishing the `map` → `odom` transform that the `controller_server` and costmaps consume via the same `tf2` lookup mechanics covered under transform broadcasting — Nav2's own servers do not perform localization internally but depend on this externally-broadcast transform being present and current.

**Key Points**

- Because AMCL's output is just another broadcast transform in the standard `tf2` tree, the general transform debugging techniques (checking broadcaster rate, verifying tree connectivity, watching for `use_sim_time` mismatches) apply directly to diagnosing localization-related navigation failures — a `map` → `odom` transform that is stale, absent, or drawn from a mismatched clock source will manifest as navigation failures that trace back to a transform problem rather than a planning or control bug.

### Simple Commander Python API

Nav2 additionally provides a Python3 API, `nav2_simple_commander`, for interacting with the framework in a pythonic manner — issuing navigation goals, monitoring task status, and invoking waypoint following — without requiring direct interaction with the underlying action server interfaces.

```python
from nav2_simple_commander.robot_navigator import BasicNavigator

nav = BasicNavigator()
nav.waitUntilNav2Active()
nav.goToPose(goal_pose)
while not nav.isTaskComplete():
    feedback = nav.getFeedback()
```

**Related Topics**

- Broadcasting and Listening to Transforms
- Debugging Transform Tree Issues
- IMU Integration and Sensor Fusion (AMCL/EKF localization context)
- LIDAR and Point Cloud Fundamentals (costmap sensor input)
- Composable Nodes and Intra-Process Communication