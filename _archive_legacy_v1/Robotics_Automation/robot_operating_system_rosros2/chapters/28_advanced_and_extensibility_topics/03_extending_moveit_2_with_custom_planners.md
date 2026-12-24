## Extending MoveIt 2 With Custom Planners


### Overview

MoveIt 2, the ROS 2 motion planning framework for robotic manipulation, uses a plugin-based architecture (built on `pluginlib`, the same mechanism Nav2 uses) allowing motion planners, constraint samplers, inverse kinematics solvers, and trajectory processing algorithms to be swapped or extended independently of MoveIt's core. Extending MoveIt 2 with a custom planner means implementing one of its defined planner interfaces so the Planning Scene and `move_group` node can load and invoke it alongside or instead of built-in planners like OMPL, Pilz Industrial Motion, or CHOMP.

### MoveIt 2 Planning Architecture

```mermaid
flowchart TD
    A[move_group Node] --> B[Planning Pipeline]
    B --> C{Planner Plugin Manager}
    C --> D1[OMPL Planner]
    C --> D2[Pilz Industrial Planner]
    C --> D3[CHOMP Planner]
    C --> D4[Custom Planner Plugin]
    D4 --> E[Planning Scene]
    D4 --> F[Robot Model / URDF+SRDF]
    D4 --> G[Motion Plan Response]
```

The `move_group` node dispatches planning requests through a configured planning pipeline, which selects among registered planner plugins based on request parameters (planner ID, group name). Each planner plugin operates against a shared `PlanningScene` (collision environment, robot state) and `RobotModel` (kinematic structure derived from URDF/SRDF), producing a `MotionPlanResponse` containing the resulting trajectory or failure status.

### Planner Plugin Interface

Custom motion planners implement the `planning_interface::PlannerManager` interface, MoveIt's top-level planner plugin contract:

```cpp
#include "moveit/planning_interface/planning_interface.h"

namespace my_moveit_plugins
{
class CustomPlannerManager : public planning_interface::PlannerManager
{
public:
  bool initialize(
    const moveit::core::RobotModelConstPtr & model,
    const rclcpp::Node::SharedPtr & node,
    const std::string & parameter_namespace) override
  {
    robot_model_ = model;
    node_ = node;
    return true;
  }

  std::string getDescription() const override { return "CustomPlanner"; }

  void getPlanningAlgorithms(std::vector<std::string> & algs) const override
  {
    algs.push_back("CustomAlgorithm");
  }

  planning_interface::PlanningContextPtr getPlanningContext(
    const planning_scene::PlanningSceneConstPtr & planning_scene,
    const planning_interface::MotionPlanRequest & req,
    moveit_msgs::msg::MoveItErrorCodes & error_code) const override
  {
    auto context = std::make_shared<CustomPlanningContext>(
      "custom_context", req.group_name, robot_model_);
    context->setPlanningScene(planning_scene);
    context->setMotionPlanRequest(req);
    return context;
  }

  bool canServiceRequest(
    const planning_interface::MotionPlanRequest & req) const override
  {
    return true;  // or check req.group_name, constraints, etc.
  }

private:
  moveit::core::RobotModelConstPtr robot_model_;
  rclcpp::Node::SharedPtr node_;
};
}  // namespace my_moveit_plugins

#include <pluginlib/class_list_macros.hpp>
PLUGINLIB_EXPORT_CLASS(
  my_moveit_plugins::CustomPlannerManager, planning_interface::PlannerManager)
```

The actual planning logic lives in a corresponding `PlanningContext` subclass, whose `solve()` method performs the algorithm-specific work (sampling, optimization, search) and populates the `MotionPlanResponse`:

```cpp
class CustomPlanningContext : public planning_interface::PlanningContext
{
public:
  CustomPlanningContext(
    const std::string & name, const std::string & group,
    const moveit::core::RobotModelConstPtr & model)
  : planning_interface::PlanningContext(name, group), robot_model_(model) {}

  bool solve(planning_interface::MotionPlanResponse & res) override
  {
    // Implement the planning algorithm here:
    // - Sample or search the configuration space
    // - Check collisions against getPlanningScene()
    // - Populate res.trajectory_ with the resulting path
    res.error_code_.val = moveit_msgs::msg::MoveItErrorCodes::SUCCESS;
    return true;
  }

  bool solve(planning_interface::MotionPlanDetailedResponse & res) override
  {
    planning_interface::MotionPlanResponse simple_res;
    bool success = solve(simple_res);
    res.trajectory_.push_back(simple_res.trajectory_);
    res.error_code_ = simple_res.error_code_;
    return success;
  }

  bool terminate() override { return true; }
  void clear() override {}

private:
  moveit::core::RobotModelConstPtr robot_model_;
};
```

### Plugin Registration

As with any `pluginlib`-based MoveIt extension, registration requires an XML plugin description and `package.xml` export:

**`custom_planner_plugin.xml`:**

```xml
<library path="my_moveit_plugins">
  <class name="my_moveit_plugins/CustomPlannerManager"
         type="my_moveit_plugins::CustomPlannerManager"
         base_class_type="planning_interface::PlannerManager">
    <description>A custom motion planning algorithm for MoveIt 2.</description>
  </class>
</library>
```

**`package.xml`:**

```xml
<export>
  <moveit_core plugin="${prefix}/custom_planner_plugin.xml" />
</export>
```

**CMakeLists.txt:**

```cmake
add_library(my_moveit_plugins SHARED src/custom_planner_manager.cpp)
ament_target_dependencies(my_moveit_plugins moveit_core pluginlib rclcpp)
pluginlib_export_plugin_description_file(moveit_core custom_planner_plugin.xml)
```

### Configuring move_group to Use the Custom Planner

The planning pipeline configuration (typically in a `moveit_planners.yaml` or equivalent MoveIt configuration file generated via the MoveIt Setup Assistant) references the plugin by its registered class name:

```yaml
planning_plugins:
  - my_moveit_plugins/CustomPlannerManager

planner_configs:
  CustomAlgorithm:
    type: geometric
    custom_param: 0.5

capabilities: ""
```

Multiple planning pipelines can be configured simultaneously (e.g., OMPL for general motion, a custom planner for a specialized task), with the specific pipeline and algorithm selected per motion planning request via the `pipeline_id` and `planner_id` fields.

### Custom Inverse Kinematics Plugins

A related, narrower extension point is the IK solver plugin, implementing `kinematics::KinematicsBase` rather than a full motion planner — used when the default numerical IK solver (KDL) is insufficient (e.g., needing an analytical closed-form solver for a specific robot arm, or a learned/data-driven IK approach):

```cpp
class CustomIKSolver : public kinematics::KinematicsBase
{
public:
  bool getPositionIK(
    const geometry_msgs::msg::Pose & ik_pose,
    const std::vector<double> & ik_seed_state,
    std::vector<double> & solution,
    moveit_msgs::msg::MoveItErrorCodes & error_code,
    const kinematics::KinematicsQueryOptions & options) const override
  {
    // Closed-form or numerical IK implementation
    return true;
  }
  // ... additional required overrides (searchPositionIK, getPositionFK, etc.)
};
```

```xml
<library path="my_moveit_plugins">
  <class name="my_moveit_plugins/CustomIKSolver"
         type="my_moveit_plugins::CustomIKSolver"
         base_class_type="kinematics::KinematicsBase">
    <description>Custom analytical IK solver.</description>
  </class>
</library>
```

Configured per planning group in the kinematics YAML file:

```yaml
panda_arm:
  kinematics_solver: my_moveit_plugins/CustomIKSolver
  kinematics_solver_search_resolution: 0.005
  kinematics_solver_timeout: 0.05
```

### Custom Trajectory Processing (Time Parameterization) Plugins

MoveIt's trajectory post-processing step (applying velocity/acceleration constraints to a geometric path) is also extensible via plugins implementing time-parameterization interfaces (e.g., extending or replacing the default Time-Optimal Trajectory Generation algorithm), useful when a robot's dynamics require a custom smoothing or timing algorithm not covered by MoveIt's built-in options.

### Plugin Development and Validation Workflow

```mermaid
flowchart LR
    A[Choose Extension Point:<br/>Planner/IK/Trajectory] --> B[Implement Interface]
    B --> C[Register via pluginlib XML]
    C --> D[Configure in MoveIt YAML]
    D --> E[Test with RViz MotionPlanning Plugin]
    E --> F[Validate in Simulation]
    F --> G[Benchmark Against Existing Planners]
```

### Testing Custom Planners

- **RViz MoveIt plugin**: Interactive testing via RViz's MotionPlanning display, manually setting start/goal states and requesting plans through the custom planner to visually inspect output trajectories.
- **`moveit_ros_benchmarks`**: MoveIt's benchmarking package allows systematic comparison of a custom planner's success rate, planning time, and path quality against built-in planners (OMPL, CHOMP) across a defined set of test scenarios.
- **Collision and constraint validation**: Since a custom planner is responsible for querying the `PlanningScene` for collision checking, thorough testing must confirm collision avoidance behaves correctly under the custom algorithm — a bug here has direct physical safety implications for hardware deployment.

### Common Pitfalls

- Implementing `solve()` without properly querying the `PlanningScene`'s collision checking interface, producing trajectories that pass planning but collide with the environment or the robot itself.
- Missing or incorrect `pluginlib_export_plugin_description_file` registration, causing the plugin to build successfully but not be discoverable by `move_group` at runtime — the same class of failure seen across all `pluginlib`-based MoveIt/Nav2 extensions.
- Ignoring joint limits, velocity limits, or self-collision constraints already encoded in the `RobotModel`, rather than correctly incorporating them into the custom planning algorithm's search/sampling logic.
- Not validating custom IK solver plugins across the full reachable workspace of the manipulator, potentially missing edge cases (singularities, joint limit boundaries) that a general-purpose numerical solver handles more robustly by default.
- Skipping benchmark comparison against existing planners, making it difficult to justify or tune the custom planner's actual performance characteristics relative to established alternatives.

**Related Topics**

- MoveIt 2 Planning Scene and Collision Checking
- `pluginlib` and Dynamic Class Loading
- Inverse Kinematics Solvers in MoveIt 2
- OMPL and Sampling-Based Motion Planning
- MoveIt Setup Assistant and Configuration
- Trajectory Time Parameterization
- Extending Nav2 With Custom Plugins