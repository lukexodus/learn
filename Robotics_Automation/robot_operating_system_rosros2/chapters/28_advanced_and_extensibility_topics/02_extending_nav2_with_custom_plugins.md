## Extending Nav2 With Custom Plugins


### Overview

Nav2 (the ROS 2 Navigation Stack) is built on a plugin-based architecture using `pluginlib`, allowing core navigation behaviors — costmap layers, planners, controllers, behavior tree nodes, recovery behaviors — to be swapped or extended without modifying Nav2's core codebase. Extending Nav2 with custom plugins means implementing one of its defined plugin interfaces and registering it so Nav2's runtime configuration can load and use it alongside or instead of the stock implementations.

### The pluginlib Foundation

Nav2's extensibility rests on `pluginlib`, a ROS 2 package providing dynamic class loading via shared libraries, driven by an XML plugin description file and `package.xml` export declarations. This allows Nav2's core servers (planner server, controller server, costmap nodes, behavior tree engine) to load implementation classes by name at runtime, specified through YAML configuration, without being compiled against those specific implementations.

```mermaid
flowchart TD
    A[Nav2 Core Server<br/>e.g. planner_server] --> B[pluginlib ClassLoader]
    B --> C[YAML Config: plugin name]
    C --> D[Shared Library Lookup]
    D --> E[Custom Plugin Class<br/>Implements Nav2 Interface]
    E --> F[Loaded and Used at Runtime]
```

### Nav2 Plugin Categories

| Plugin Type | Interface Base Class | Purpose |
| --- | --- | --- |
| Global planner | `nav2_core::GlobalPlanner` | Computes a path from start to goal across the global costmap |
| Local controller | `nav2_core::Controller` | Generates velocity commands to follow the planned path |
| Costmap layer | `nav2_costmap_2d::Layer` | Contributes data (obstacles, inflation, static map) to the costmap |
| Behavior/recovery | `nav2_core::Behavior` | Implements recovery actions (spin, back up, wait) |
| Behavior tree node | `BT::ActionNodeBase` / `BT::ConditionNode` | Custom logic nodes usable in the navigation behavior tree |
| Goal checker | `nav2_core::GoalChecker` | Determines when a goal is considered reached |
| Progress checker | `nav2_core::ProgressChecker` | Detects when the robot is failing to make progress toards a goal |
| Smoother | `nav2_core::Smoother` | Post-processes a planned path for smoothness |

### Implementing a Custom Global Planner Plugin

A minimal custom planner implements the `nav2_core::GlobalPlanner` interface:

```cpp
#include "nav2_core/global_planner.hpp"

namespace my_nav2_plugins
{
class StraightLinePlanner : public nav2_core::GlobalPlanner
{
public:
  void configure(
    const rclcpp_lifecycle::LifecycleNode::WeakPtr & parent,
    std::string name,
    std::shared_ptr<tf2_ros::Buffer> tf,
    std::shared_ptr<nav2_costmap_2d::Costmap2DROS> costmap_ros) override
  {
    node_ = parent.lock();
    name_ = name;
    costmap_ = costmap_ros->getCostmap();
  }

  void cleanup() override {}
  void activate() override {}
  void deactivate() override {}

  nav_msgs::msg::Path createPlan(
    const geometry_msgs::msg::PoseStamped & start,
    const geometry_msgs::msg::PoseStamped & goal) override
  {
    nav_msgs::msg::Path path;
    path.header.frame_id = "map";
    // Interpolate a straight-line path from start to goal
    int steps = 20;
    for (int i = 0; i <= steps; ++i) {
      geometry_msgs::msg::PoseStamped pose;
      double ratio = static_cast<double>(i) / steps;
      pose.pose.position.x = start.pose.position.x +
        ratio * (goal.pose.position.x - start.pose.position.x);
      pose.pose.position.y = start.pose.position.y +
        ratio * (goal.pose.position.y - start.pose.position.y);
      pose.header.frame_id = "map";
      path.poses.push_back(pose);
    }
    return path;
  }

private:
  rclcpp_lifecycle::LifecycleNode::SharedPtr node_;
  std::string name_;
  nav2_costmap_2d::Costmap2D * costmap_;
};
}  // namespace my_nav2_plugins

#include "pluginlib/class_list_macros.hpp"
PLUGINLIB_EXPORT_CLASS(my_nav2_plugins::StraightLinePlanner, nav2_core::GlobalPlanner)
```

Every Nav2 plugin implements a lifecycle pattern (`configure`, `cleanup`, `activate`, `deactivate`) matching Nav2's use of ROS 2 lifecycle nodes, in addition to its interface-specific functional method (`createPlan` for a global planner).

### Plugin Registration

Registration has two required parts: a `pluginlib` XML description file, and a `package.xml` export declaration referencing it.

**`plugins.xml`:**

```xml
<library path="my_nav2_plugins">
  <class name="my_nav2_plugins/StraightLinePlanner"
         type="my_nav2_plugins::StraightLinePlanner"
         base_class_type="nav2_core::GlobalPlanner">
    <description>A simple straight-line global planner.</description>
  </class>
</library>
```

**`package.xml`:**

```xml
<export>
  <nav2_core plugin="${prefix}/plugins.xml" />
</export>
```

**CMakeLists.txt** must build the plugin as a shared library and call `pluginlib_export_plugin_description_file`:

```cmake
add_library(my_nav2_plugins SHARED src/straight_line_planner.cpp)
ament_target_dependencies(my_nav2_plugins rclcpp nav2_core pluginlib)
pluginlib_export_plugin_description_file(nav2_core plugins.xml)
```

### Configuring Nav2 to Use the Custom Plugin

Once built and registered, the plugin is selected via the standard Nav2 YAML parameter configuration, by referencing its registered plugin name:

```yaml
planner_server:
  ros__parameters:
    planner_plugins: ["GridBased"]
    GridBased:
      plugin: "my_nav2_plugins/StraightLinePlanner"
```

Nav2's `planner_server` node loads the named plugin class via `pluginlib` at startup based on this configuration, with no source-level dependency between Nav2's core and the custom plugin package beyond the interface header.

### Custom Costmap Layer Plugin

Costmap layers follow a similar pattern but implement `nav2_costmap_2d::Layer`, contributing to the costmap's cost computation:

```cpp
class CustomLayer : public nav2_costmap_2d::Layer
{
public:
  void onInitialize() override { /* declare parameters, etc. */ }

  void updateBounds(
    double robot_x, double robot_y, double robot_yaw,
    double * min_x, double * min_y,
    double * max_x, double * max_y) override
  {
    // Expand bounds based on this layer's contribution
  }

  void updateCosts(
    nav2_costmap_2d::Costmap2D & master_grid,
    int min_i, int min_j, int max_i, int max_j) override
  {
    // Write cost values into master_grid within the given bounds
  }

  void reset() override {}
  bool isClearable() override { return false; }
};
```

```yaml
local_costmap:
  ros__parameters:
    plugins: ["obstacle_layer", "inflation_layer", "custom_layer"]
    custom_layer:
      plugin: "my_nav2_plugins/CustomLayer"
```

### Custom Behavior Tree Nodes

Nav2's navigation logic is orchestrated by a behavior tree (via the `BehaviorTree.CPP` library), and custom BT nodes (actions, conditions, decorators) can be registered to extend or customize navigation logic without modifying Nav2's default tree structure:

```cpp
class CheckBatteryCondition : public BT::ConditionNode
{
public:
  CheckBatteryCondition(const std::string & name, const BT::NodeConfiguration & config)
  : BT::ConditionNode(name, config) {}

  static BT::PortsList providedPorts()
  {
    return { BT::InputPort<double>("min_battery") };
  }

  BT::NodeStatus tick() override
  {
    double min_battery;
    getInput("min_battery", min_battery);
    return (getCurrentBatteryLevel() > min_battery) 
      ? BT::NodeStatus::SUCCESS : BT::NodeStatus::FAILURE;
  }
};
```

Custom BT nodes are registered with the behavior tree engine's plugin loader and referenced by name within the navigation behavior tree's XML definition, following the same general `pluginlib`-driven registration pattern used elsewhere in Nav2.

### Plugin Development Workflow

```mermaid
flowchart LR
    A[Identify Plugin Type Needed] --> B[Implement Interface Class]
    B --> C[Write plugins.xml Description]
    C --> D[Export in package.xml]
    D --> E[Build as Shared Library]
    E --> F[Reference in Nav2 YAML Config]
    F --> G[Test in Simulation]
    G --> H[Validate on Hardware]
```

### Testing Custom Plugins

- **Unit testing**: Testing plugin logic in isolation (e.g., verifying a custom planner's `createPlan` output for known start/goal pairs) without requiring a full Nav2 stack running.
- **Simulation testing**: Running the custom plugin within a full Nav2 stack in Gazebo simulation, validating integration behavior (does the robot actually navigate correctly using this planner/controller/layer) before hardware deployment.
- **Nav2 system tests**: Nav2's own test infrastructure provides patterns for bringing up a full navigation stack with a specified plugin configuration for automated regression testing, which custom plugin development can adopt for CI integration.

### Common Pitfalls

- Missing the `pluginlib_export_plugin_description_file` CMake call, resulting in a plugin that builds successfully but is not discoverable by `pluginlib`'s class loader at runtime.
- Interface base class name mismatches between the `plugins.xml` `base_class_type` attribute and the actual interface header, causing silent load failures or confusing runtime errors.
- Forgetting to implement the lifecycle methods (`configure`, `activate`, `deactivate`, `cleanup`) correctly, particularly initializing state in `configure()` that the functional methods depend on, given Nav2 servers manage plugin lifecycle transitions explicitly.
- Assuming a custom costmap layer's `updateBounds` correctly expands bounds for all cells it will modify in `updateCosts`; an incorrect bounds calculation can cause costmap updates to be silently clipped.
- Not testing custom plugins under the same lifecycle transition patterns Nav2 uses in production (configure/activate/deactivate/cleanup cycles during navigation server restarts), leading to state-management bugs that don't surface in a simple single-run test.

**Related Topics**

- Nav2 Costmap Architecture
- Behavior Trees in Nav2
- `pluginlib` and Dynamic Class Loading
- Nav2 Controller and Planner Server Configuration
- Lifecycle Nodes in ROS 2
- Simulation-Based Validation with Gazebo
- Nav2 Recovery Behaviors