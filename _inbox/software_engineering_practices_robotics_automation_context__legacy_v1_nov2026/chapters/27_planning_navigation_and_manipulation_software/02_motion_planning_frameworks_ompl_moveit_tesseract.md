## Motion Planning Frameworks (OMPL, MoveIt, Tesseract)


Motion planning frameworks turn a robot model, an environment and a goal into a collision-free, executable trajectory. **OMPL** is a pure sampling-based planning library, **MoveIt** is a ROS-centric manipulation platform that wraps planners with scene management, kinematics and execution, and **Tesseract** is a ROS-agnostic planning stack from the ROS-Industrial community with an emphasis on industrial process planning and optimization-based refinement. This reference covers their architecture, configuration, code usage, selection criteria and engineering practices.

**Key Points**

- OMPL has no robot model and no collision checker. You supply a state space and a validity function.
- MoveIt integrates OMPL (and others) behind a plugin interface, with a planning scene, kinematics plugins, request/response adapters and trajectory execution.
- Tesseract builds around an `Environment`, a command language (waypoints and instructions) and a task composer (a DAG of planning, post-processing and time-parameterization tasks).
- Sampling-based planners find feasible paths robustly. Optimization-based planners (TrajOpt, CHOMP, STOMP) refine paths. Production pipelines often chain both.
- Treat planner behavior as version-dependent. API names, YAML keys and defaults change between releases, so verify against the release you pin.

---

### Problem Formulation

A robot with $n$ degrees of freedom has a configuration $q \in \mathcal{C} \subseteq \mathbb{R}^n$ (possibly with wrapped joints). The collision-free subset is

$$\mathcal{C}_{free} = \mathcal{C} \setminus \mathcal{C}_{obs}$$

A planning query is a start $q_{start}$, a goal set $\mathcal{Q}_{goal}$ (a single configuration, or a region defined by Cartesian poses mapped through inverse kinematics) and a cost functional. A common cost is path length:

$$c(\sigma) = \int_0^1 \left\lVert \dot{\sigma}(s) \right\rVert \, ds$$

The planner outputs a **path** $\sigma:[0,1]\to\mathcal{C}_{free}$, which is geometric only. A **trajectory** adds time $q(t)$ with velocity, acceleration and optionally jerk limits. This split matters for software design: planners produce paths, and time parameterization is a separate stage.

Two theoretical properties recur in the sections below:

- **Probabilistic completeness:** the probability of finding a solution, if one exists, approaches 1 as samples go to infinity.
- **Asymptotic optimality:** the cost of the best solution converges to the optimum as samples go to infinity.

For RRT*, the rewiring radius at iteration $n$ in a $d$-dimensional space is commonly given as

$$r_n = \min\left\{ \gamma_{RRT^*} \left(\frac{\log n}{n}\right)^{1/d},\ \eta \right\}$$

where $\eta$ is the steering step size and $\gamma_{RRT^*}$ is a constant that depends on the free-space volume and dimension.

---

### Framework Landscape

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 440" width="760" height="440" font-family="Helvetica, Arial, sans-serif" font-size="13">
<title>Motion Planning Stack (svg_diagram)</title>
<text x="380" y="22" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">Motion Planning Stack (svg_diagram)</text>
<rect x="20" y="40" width="720" height="62" rx="8" fill="#e8f0fe" stroke="#3b6fd4" />
<text x="380" y="62" text-anchor="middle" font-weight="bold" fill="#111111">Application / Task Layer</text>
<text x="380" y="84" text-anchor="middle" fill="#111111">Pick and place, welding, dispensing, servoing | MoveIt Task Constructor | Task Composer pipelines</text>
<rect x="20" y="116" width="350" height="92" rx="8" fill="#e6f4ea" stroke="#2e8b57" />
<text x="195" y="138" text-anchor="middle" font-weight="bold" fill="#111111">MoveIt 2</text>
<text x="195" y="160" text-anchor="middle" fill="#111111">move_group | Planning Scene Monitor</text>
<text x="195" y="180" text-anchor="middle" fill="#111111">Planning pipelines + adapters | Execution</text>
<rect x="390" y="116" width="350" height="92" rx="8" fill="#fff4e0" stroke="#d98a00" />
<text x="565" y="138" text-anchor="middle" font-weight="bold" fill="#111111">Tesseract</text>
<text x="565" y="160" text-anchor="middle" fill="#111111">Environment | Command Language</text>
<text x="565" y="180" text-anchor="middle" fill="#111111">Motion Planners | Task Composer</text>
<rect x="20" y="222" width="720" height="62" rx="8" fill="#f3e8fd" stroke="#8a4fd0" />
<text x="380" y="244" text-anchor="middle" font-weight="bold" fill="#111111">Planner Backends</text>
<text x="380" y="266" text-anchor="middle" fill="#111111">OMPL | Pilz Industrial Motion Planner | CHOMP | STOMP | TrajOpt | Descartes</text>
<rect x="20" y="298" width="720" height="62" rx="8" fill="#fde8e8" stroke="#c94a4a" />
<text x="380" y="320" text-anchor="middle" font-weight="bold" fill="#111111">Shared Services</text>
<text x="380" y="342" text-anchor="middle" fill="#111111">Kinematics (KDL, IKFast, OPW) | Collision (FCL, Bullet) | Time parameterization (TOTG, Ruckig)</text>
<rect x="20" y="374" width="720" height="50" rx="8" fill="#eeeeee" stroke="#777777" />
<text x="380" y="395" text-anchor="middle" font-weight="bold" fill="#111111">Robot Model</text>
<text x="380" y="414" text-anchor="middle" fill="#111111">URDF (geometry, joints, limits) | SRDF (groups, named states, collision matrix)</text>
</svg>

| Aspect | OMPL | MoveIt 2 | Tesseract |
| --- | --- | --- | --- |
| Scope | Planner library | Manipulation platform | Planning stack and toolkit |
| Language | C++ (Python bindings) | C++ / Python (`moveit_py`) | C++ (Python bindings available) |
| ROS dependency | None | ROS 2 | Core is ROS-agnostic, ROS 2 integration is separate |
| Robot model | None (you define state space) | URDF + SRDF | URDF + SRDF + plugin YAML |
| Collision checking | You provide it | FCL / Bullet / hybrid | Bullet / FCL via contact managers |
| Planners | Sampling-based (geometric, control) | OMPL, Pilz, CHOMP, STOMP, others | OMPL, TrajOpt, Descartes, simple interpolation |
| Pipeline orchestration | Manual | Adapters, MoveIt Task Constructor | Task Composer (Taskflow DAGs) |
| Typical strength | Research, custom state spaces | General manipulation, large community | Industrial Cartesian processes, optimization-refined paths |

---

### OMPL

The Open Motion Planning Library was developed at Rice University's Kavraki Lab. It implements many sampling-based planners behind a uniform interface and deliberately does not define robots, collision geometry or visualization.

#### Core Abstractions

| Class | Role |
| --- | --- |
| `ompl::base::StateSpace` | Defines the configuration manifold: `RealVectorStateSpace`, `SO2`, `SO3`, `SE2`, `SE3`, `CompoundStateSpace` |
| `ompl::base::SpaceInformation` | Bundles the state space with validity checking and motion validation |
| `ompl::base::StateValidityChecker` | User callback: is this state collision-free and feasible? |
| `ompl::base::MotionValidator` | Checks the motion between two states, usually by discretization |
| `ompl::base::ProblemDefinition` | Start states, goal, optimization objective |
| `ompl::base::OptimizationObjective` | Cost model (path length, clearance, mechanical work, custom) |
| `ompl::base::Planner` | Base class for all planners |
| `ompl::geometric::SimpleSetup` | Convenience wrapper that assembles the above |
| `ompl::control::*` | Kinodynamic planning with control sampling and propagation |

#### Planner Families

| Goal | Planners | Notes |
| --- | --- | --- |
| Fast feasibility | `RRTConnect`, `RRT`, `LazyRRT` | `RRTConnect` is the default in many manipulation setups |
| High-dimensional, projection-based | `KPIECE1`, `BKPIECE1`, `LBKPIECE1`, `EST`, `SBL` | Need a projection evaluator, which is a low-dimensional projection of the state |
| Asymptotically optimal | `RRT*`, `Informed RRT*`, `BIT*`, `ABIT*`, `AIT*`, `FMT*`, `PRM*` | Cost improves with more planning time |
| Multi-query roadmaps | `PRM`, `LazyPRM`, `SPARS`, `SPARS2` | Pay construction cost once, reuse across queries |
| Kinodynamic (control-based) | `control::RRT`, `control::KPIECE1`, `SST`, `PDST` | Require a state propagator |

#### Example: 2D Planning with RRT*

**Example**

```cpp
#include <ompl/base/spaces/RealVectorStateSpace.h>
#include <ompl/base/objectives/PathLengthOptimizationObjective.h>
#include <ompl/geometric/SimpleSetup.h>
#include <ompl/geometric/planners/rrt/RRTstar.h>
#include <cmath>
#include <iostream>

namespace ob = ompl::base;
namespace og = ompl::geometric;

bool isStateValid(const ob::State *state)
{
    const auto *s = state->as<ob::RealVectorStateSpace::StateType>();
    const double x = s->values[0];
    const double y = s->values[1];
    // A single circular obstacle centered at (0.5, 0.5), radius 0.2
    return std::hypot(x - 0.5, y - 0.5) > 0.2;
}

int main()
{
    auto space = std::make_shared<ob::RealVectorStateSpace>(2);
    ob::RealVectorBounds bounds(2);
    bounds.setLow(0.0);
    bounds.setHigh(1.0);
    space->setBounds(bounds);

    og::SimpleSetup ss(space);
    ss.setStateValidityChecker([](const ob::State *s) { return isStateValid(s); });
    // Resolution is a fraction of the space's maximum extent
    ss.getSpaceInformation()->setStateValidityCheckingResolution(0.01);

    ob::ScopedState<> start(space), goal(space);
    start[0] = 0.05; start[1] = 0.05;
    goal[0]  = 0.95; goal[1]  = 0.95;
    ss.setStartAndGoalStates(start, goal);

    ss.setOptimizationObjective(
        std::make_shared<ob::PathLengthOptimizationObjective>(ss.getSpaceInformation()));
    ss.setPlanner(std::make_shared<og::RRTstar>(ss.getSpaceInformation()));

    ob::PlannerStatus status = ss.solve(2.0);   // seconds
    if (status)
    {
        ss.simplifySolution();
        ss.getSolutionPath().print(std::cout);
    }
    return 0;
}
```

**Output**

The exact numbers vary run to run because sampling is stochastic:

```text
Geometric path with 6 states
RealVectorState [0.05 0.05]
RealVectorState [0.21 0.42]
...
RealVectorState [0.95 0.95]
```

The same problem in Python:

```python
from ompl import base as ob
from ompl import geometric as og
import math

space = ob.RealVectorStateSpace(2)
bounds = ob.RealVectorBounds(2)
bounds.setLow(0.0); bounds.setHigh(1.0)
space.setBounds(bounds)

ss = og.SimpleSetup(space)
ss.setStateValidityChecker(
    ob.StateValidityCheckerFn(lambda s: math.hypot(s[0] - 0.5, s[1] - 0.5) > 0.2))

start = ob.State(space); start[0], start[1] = 0.05, 0.05
goal  = ob.State(space); goal[0],  goal[1]  = 0.95, 0.95
ss.setStartAndGoalStates(start, goal)

ss.setPlanner(og.RRTConnect(ss.getSpaceInformation()))
if ss.solve(1.0):
    ss.simplifySolution()
    print(ss.getSolutionPath())
```

The Python bindings' exact calling conventions (for example how `ob.State` indexing is exposed) vary by OMPL version.

#### Practical Tuning

- **Validity checking resolution** is the most common source of both missed collisions (too coarse) and slow planning (too fine).
- **Range** (maximum extension step) trades exploration speed against connection success. A value of 0 usually means OMPL auto-selects a value from the space extent.
- **Goal bias** (typically around 0.05) controls how often the tree samples the goal.
- **Path simplification** (shortcutting, B-spline smoothing) is cheap and usually worth running after any non-optimal planner.
- **Reproducibility:** call `ompl::RNG::setSeed(<value>)` before any planner or sampler is created, otherwise the seed does not take effect for existing generators.
- **Benchmarking:** `ompl::tools::Benchmark` runs multiple planners across repeated trials and exports results for statistical comparison. Planner rankings depend heavily on the scenario and tuning.

---

### MoveIt

MoveIt 2 is the ROS 2 manipulation framework. It wraps planning behind a `move_group` node and standard ROS interfaces, and adds a world model, kinematics, collision checking, trajectory processing and execution.

#### Architecture

```mermaid
flowchart TD
    A[Client: MoveGroupInterface / moveit_py / MTC] -->|MotionPlanRequest| B[move_group node]
    B --> C[Planning Scene Monitor]
    B --> D[Planning Pipeline]
    D --> E[Request Adapters]
    E --> F[Planner Plugin: OMPL / Pilz / CHOMP / STOMP]
    F --> G[Response Adapters]
    G --> H[Time Parameterization: TOTG / Ruckig]
    H -->|MotionPlanResponse| B
    B --> I[Trajectory Execution Manager]
    I --> J[ros2_control Controllers]
    C -->|collision world, robot state| F
    K[Kinematics Plugin: KDL / IKFast / pick_ik] --> F
    L[Collision Checker: FCL / Bullet] --> C
```

| Component | Responsibility |
| --- | --- |
| `move_group` | Central node exposing planning, execution and scene services/actions |
| Planning Scene Monitor | Maintains the robot state and the collision world (static objects, attached objects, octomap) |
| Planning pipeline | Request adapters, a planner plugin, then response adapters |
| Kinematics plugin | IK and FK per planning group (KDL, IKFast, TRAC-IK, BioIK, pick_ik) |
| Collision detection | FCL by default, Bullet and hybrid options |
| Trajectory execution manager | Sends trajectories to controllers and monitors execution |
| MoveIt Task Constructor (MTC) | Composes multi-stage manipulation tasks (approach, grasp, lift, place) |
| MoveIt Servo | Real-time Cartesian or joint jogging with collision awareness |

#### Configuration Files

A MoveIt configuration package, generated by the Setup Assistant, typically contains:

| File | Purpose |
| --- | --- |
| `*.srdf` | Planning groups, end effectors, named states, disabled collision pairs |
| `kinematics.yaml` | Kinematics solver per group |
| `joint_limits.yaml` | Velocity/acceleration (and optionally jerk) limits used for time parameterization |
| `ompl_planning.yaml` | OMPL planner configurations per group |
| `moveit_controllers.yaml` | Mapping from MoveIt to ros2_control controllers |
| `sensors_3d.yaml` | Point cloud / depth image occupancy updaters |

**Example**

```yaml
# kinematics.yaml
panda_arm:
  kinematics_solver: kdl_kinematics_plugin/KDLKinematicsPlugin
  kinematics_solver_search_resolution: 0.005
  kinematics_solver_timeout: 0.005
```

```yaml
# ompl_planning.yaml (structure used by recent MoveIt 2 releases)
planning_plugins:
  - ompl_interface/OMPLPlanner
request_adapters:
  - default_planning_request_adapters/ResolveConstraintFrames
  - default_planning_request_adapters/ValidateWorkspaceBounds
  - default_planning_request_adapters/CheckStartStateBounds
  - default_planning_request_adapters/CheckStartStateCollision
response_adapters:
  - default_planning_response_adapters/AddTimeOptimalParameterization
  - default_planning_response_adapters/ValidateSolution
  - default_planning_response_adapters/DisplayMotionPath

planner_configs:
  RRTConnectkConfigDefault:
    type: geometric::RRTConnect
    range: 0.0
  RRTstarkConfigDefault:
    type: geometric::RRTstar
    range: 0.0
    goal_bias: 0.05
    delay_collision_checking: 1

panda_arm:
  default_planner_config: RRTConnectkConfigDefault
  planner_configs:
    - RRTConnectkConfigDefault
    - RRTstarkConfigDefault
  projection_evaluator: joints(panda_joint1,panda_joint2)
  longest_valid_segment_fraction: 0.005
```

The adapter plugin names and the `planning_plugins` key differ between MoveIt 2 releases. Older releases used a single `planning_plugin` key and a different adapter namespace, so copy the structure from the configuration generated for your pinned distribution.

#### How MoveIt Uses OMPL

- Planning is done in the joint space of the planning group (a model-based state space built from the robot model).
- A Cartesian pose goal is converted into joint-space goal samples through the kinematics plugin. IK quality and timeouts therefore directly affect planning success.
- Path constraints (orientation or position constraints along the path) are supported through constrained state spaces, with extra configuration and typically lower success rates than unconstrained planning.
- The planner output is a path. The response adapters then add time parameterization.

#### Example: Planning with `MoveGroupInterface` (C++)

**Example**

```cpp
#include <rclcpp/rclcpp.hpp>
#include <moveit/move_group_interface/move_group_interface.h>
#include <moveit/planning_scene_interface/planning_scene_interface.h>
#include <moveit_msgs/msg/collision_object.hpp>
#include <shape_msgs/msg/solid_primitive.hpp>
#include <thread>

int main(int argc, char **argv)
{
  rclcpp::init(argc, argv);
  auto node = std::make_shared<rclcpp::Node>(
      "plan_demo",
      rclcpp::NodeOptions().automatically_declare_parameters_from_overrides(true));

  rclcpp::executors::SingleThreadedExecutor executor;
  executor.add_node(node);
  std::thread spinner([&executor]() { executor.spin(); });

  moveit::planning_interface::MoveGroupInterface group(node, "panda_arm");
  group.setPlanningPipelineId("ompl");
  group.setPlannerId("RRTConnectkConfigDefault");
  group.setPlanningTime(5.0);
  group.setNumPlanningAttempts(10);
  group.setMaxVelocityScalingFactor(0.5);
  group.setMaxAccelerationScalingFactor(0.5);

  // Add a box obstacle to the planning scene
  moveit_msgs::msg::CollisionObject box;
  box.header.frame_id = group.getPlanningFrame();
  box.id = "table_box";
  shape_msgs::msg::SolidPrimitive prim;
  prim.type = prim.BOX;
  prim.dimensions = {0.1, 0.4, 0.4};
  geometry_msgs::msg::Pose box_pose;
  box_pose.orientation.w = 1.0;
  box_pose.position.x = 0.5;
  box_pose.position.z = 0.4;
  box.primitives.push_back(prim);
  box.primitive_poses.push_back(box_pose);
  box.operation = box.ADD;

  moveit::planning_interface::PlanningSceneInterface scene;
  scene.applyCollisionObject(box);

  // Cartesian goal for the end-effector link
  geometry_msgs::msg::PoseStamped target;
  target.header.frame_id = "panda_link0";
  target.pose.orientation.w = 1.0;
  target.pose.position.x = 0.3;
  target.pose.position.y = 0.3;
  target.pose.position.z = 0.5;
  group.setPoseTarget(target, "panda_link8");

  moveit::planning_interface::MoveGroupInterface::Plan plan;
  const bool ok =
      (group.plan(plan) == moveit::core::MoveItErrorCode::SUCCESS);
  RCLCPP_INFO(node->get_logger(), "Planning %s", ok ? "succeeded" : "failed");
  if (ok) { group.execute(plan); }

  rclcpp::shutdown();
  spinner.join();
  return 0;
}
```

**Output**

```text
[INFO] [plan_demo]: Planning succeeded
```

The same flow in Python with `moveit_py` (the API surface is version-dependent):

```python
import rclpy
from moveit.planning import MoveItPy

rclpy.init()
moveit = MoveItPy(node_name="moveit_py_demo")
arm = moveit.get_planning_component("panda_arm")

arm.set_start_state_to_current_state()
arm.set_goal_state(configuration_name="ready")   # named state from the SRDF

result = arm.plan()
if result:
    moveit.execute(result.trajectory, controllers=[])
```

#### Alternative Planners in MoveIt

| Planner | Type | Typical use |
| --- | --- | --- |
| OMPL | Sampling-based | General collision-free joint-space planning |
| Pilz Industrial Motion Planner | Deterministic (`PTP`, `LIN`, `CIRC`, `SEQUENCE`) | Predictable industrial-style motions, no randomness |
| CHOMP | Gradient-based optimization | Smoothing a path using an obstacle distance field |
| STOMP | Stochastic optimization | Derivative-free refinement and cost-term flexibility |
| Hybrid Planning | Global + local planner | Reacting to scene changes during execution |

#### Time Parameterization

Planners return geometric paths, so a time-parameterization step enforces velocity and acceleration limits. Common choices are time-optimal trajectory generation (TOTG), iterative parabolic or spline methods, and Ruckig for jerk-limited profiles. Which algorithms are available depends on the MoveIt release.

#### Common Pitfalls

- **Start state in collision or outside limits:** planning fails immediately. Fix the start state or enable the corresponding request adapters.
- **Over-tight IK timeouts:** Cartesian goals fail even when feasible.
- **Incomplete collision matrix:** the SRDF's disabled collision pairs must cover adjacent links, or planning will fail spuriously.
- **Stale planning scene:** if the monitor does not receive joint states, plans start from the wrong configuration.
- **Random variation:** two identical requests can yield different paths. Use retries, bounded planning time, and path smoothing, and do not assume determinism unless you use a deterministic planner such as Pilz.

---

### Tesseract

Tesseract is a C++ motion-planning and collision-checking stack from the ROS-Industrial community. Its core libraries do not depend on ROS, which makes them embeddable in standalone controllers, services or simulation tools. Its design targets industrial workflows: Cartesian process paths, multi-robot cells with positioners, and optimization-based refinement of paths.

#### Package Overview

| Package | Responsibility |
| --- | --- |
| `tesseract_common` | Utilities, resource locators, plugin infrastructure |
| `tesseract_geometry` | Primitive and mesh geometry |
| `tesseract_scene_graph` | Links, joints, scene graph |
| `tesseract_urdf`, `tesseract_srdf` | Parsers for URDF and SRDF |
| `tesseract_collision` | Discrete and continuous collision checking (Bullet, FCL) |
| `tesseract_kinematics` | FK/IK: KDL, OPW, UR, REP and others via plugins |
| `tesseract_state_solver` | Joint state to link transform computation |
| `tesseract_environment` | The central `Environment` object: scene, state, commands |
| `tesseract_command_language` | Waypoints, instructions, composite programs, profiles |
| `tesseract_motion_planners` | OMPL, TrajOpt, Descartes and simple planners |
| `tesseract_time_parameterization` | Time-optimal and iterative methods, Ruckig |
| `tesseract_task_composer` | Taskflow-based DAGs that compose planners and post-processing |

Package names and boundaries have been reorganized across releases (for example, the older `tesseract_process_managers` was succeeded by the task composer), so check the repository layout for your version.

#### The Environment

The `Environment` holds the scene graph, current state, kinematic groups and collision managers. Key characteristics:

- Initialized from URDF and SRDF, with plugin configuration (kinematics and contact managers) referenced from the SRDF.
- Modified through **commands** (add or remove links and joints, move links, change collision margins, change the allowed collision matrix), which are recorded so the environment can be cloned or replayed.
- Provides **thread-safe** access with clone or snapshot semantics, so planners can work on a consistent copy while the live environment updates.
- Offers discrete and continuous contact managers, and the continuous managers matter for swept-volume checks between waypoints.

#### Command Language

Programs are expressed as a hierarchy of instructions rather than as raw requests.

| Concept | Meaning |
| --- | --- |
| `ManipulatorInfo` | Planning group, working frame and TCP frame |
| Waypoints | `JointWaypoint`, `CartesianWaypoint`, `StateWaypoint` |
| `MoveInstruction` | A move with a type such as `START`, `FREESPACE`, `LINEAR`, `CIRCULAR`, a waypoint, and a profile name |
| `CompositeInstruction` | An ordered (or unordered) container of instructions, which may be nested |
| Profiles | Named planner and composite settings looked up from a `ProfileDictionary` |

Because profiles are looked up by name, a program can say "move freespace using profile `DEFAULT`" and the planner configuration can be swapped without changing the program. In some releases the older `PlanInstruction` type has been replaced by `MoveInstruction`.

#### Motion Planners

| Planner | Description |
| --- | --- |
| Simple planner | Joint or Cartesian interpolation, often used to generate a seed trajectory |
| OMPL planner | Wraps OMPL planners with configurable planner lists, planning time and simplification |
| TrajOpt | Sequential convex optimization over a trajectory with collision costs/constraints |
| TrajOpt IFOPT | Variant built on the IFOPT nonlinear programming interface |
| Descartes | Graph search over discretized Cartesian samples (for example, tool rotation about a symmetric axis), well suited to process paths |

TrajOpt solves problems of the form

$$\min_{x}\ f(x) \quad \text{s.t.} \quad g_i(x) \le 0,\ \ h_j(x) = 0$$

where $x$ stacks the waypoints of the trajectory. Collision avoidance is expressed through signed distance $sd(x)$ as a hinge penalty or constraint:

$$g(x) = d_{safe} - sd(x) \le 0$$

Each iteration convexifies the problem around the current trajectory and solves it within a trust region. TrajOpt is a local optimizer, so it needs a reasonable initial trajectory, which is the main reason pipelines seed it with a sampling-based or interpolated result.

#### Task Composer

The task composer builds graphs of tasks executed by a Taskflow-based executor. A typical freespace pipeline is:

```mermaid
flowchart LR
    A[Input Program] --> B[Validate Input]
    B --> C[Simple Planner: seed]
    C --> D[OMPL: global feasible path]
    D --> E[TrajOpt: smooth and refine]
    E --> F[Discrete Contact Check]
    F --> G[Time Parameterization]
    G --> H[Output Program]
    D -.->|failure| I[Fallback / Error Task]
    E -.->|failure| I
```

Common pipeline patterns:

| Pipeline | Stages | Use case |
| --- | --- | --- |
| Freespace | Simple seed, OMPL, TrajOpt, time parameterization | Collision-free transit moves |
| Cartesian | Descartes, TrajOpt, time parameterization | Fixed tool-path segments |
| Raster | Cartesian segments for process passes, freespace for transitions | Painting, welding, grinding, dispensing |

Pipelines and executors are defined in YAML configuration and created through a plugin factory, so the planning graph can be changed without recompiling application code.

#### Example: Structure of a Tesseract Freespace Plan

The code below illustrates the structure of a Tesseract workflow. Class names, header paths and constructor signatures change between Tesseract releases, so treat it as a template and verify it against the release you build [Unverified against any specific release].

**Example**

```cpp
// 1. Load the environment
auto locator = std::make_shared<tesseract_common::GeneralResourceLocator>();
auto env = std::make_shared<tesseract_environment::Environment>();
env->init(urdf_path, srdf_path, locator);

// 2. Describe the program
tesseract_common::ManipulatorInfo mi("manipulator", "base_link", "tool0");

tesseract_planning::CompositeInstruction program(
    "DEFAULT", tesseract_planning::CompositeInstructionOrder::ORDERED, mi);

// Start from a joint waypoint, move to a Cartesian goal
program.appendMoveInstruction(tesseract_planning::MoveInstruction(
    tesseract_planning::JointWaypointPoly{start_joint_waypoint},
    tesseract_planning::MoveInstructionType::START, "DEFAULT"));

program.appendMoveInstruction(tesseract_planning::MoveInstruction(
    tesseract_planning::CartesianWaypointPoly{goal_cartesian_waypoint},
    tesseract_planning::MoveInstructionType::FREESPACE, "DEFAULT"));

// 3. Create the task composer pipeline from YAML configuration
YAML::Node config = YAML::LoadFile(task_composer_config_path);
tesseract_planning::TaskComposerPluginFactory factory(config, *locator);
auto executor = factory.createTaskComposerExecutor("TaskflowExecutor");
auto task     = factory.createTaskComposerNode("FreespacePipeline");

// 4. Provide inputs (program, environment, profiles) and run
auto input = std::make_unique<tesseract_planning::TaskComposerDataStorage>();
input->setData("input_program", program);
input->setData("environment", env);
input->setData("profiles", profile_dictionary);

auto future = executor->run(*task, std::move(input));
future.wait();

// 5. Retrieve the planned, time-parameterized program from the results
```

The Python bindings (`tesseract_robotics`) expose a subset of this API for scripting and prototyping, with their own installation requirements and version pairing.

#### Profiles

Profiles carry the tunable settings, so planning code stays declarative:

- **OMPL profile:** list of planner configurators (for example `RRTConnect`), planning time, number of solutions, whether to simplify or optimize.
- **TrajOpt plan profile:** per-waypoint cost and constraint coefficients.
- **TrajOpt composite profile:** collision cost and constraint settings (safety margin, coefficient), smoothing terms for velocity, acceleration and jerk.
- **Descartes profile:** sampler, edge evaluator, and vertex evaluators.
- **Time parameterization profile:** limit scaling factors.

#### Tesseract Strengths and Limits

- **Strengths:** ROS-agnostic core, explicit separation of environment, program and configuration, built-in optimization-based refinement, strong fit for Cartesian process planning.
- **Limits:** smaller community and fewer end-to-end tutorials than MoveIt, less out-of-the-box tooling for perception and grasping, and API evolution between releases.

---

### Selecting a Framework

| Situation | Reasonable choice |
| --- | --- |
| Custom state space (mobile base, car-like, non-robot problem) | OMPL directly |
| Standard ROS 2 arm with perception, grasping and GUI tooling | MoveIt 2 |
| Predictable industrial point-to-point and linear moves | MoveIt with Pilz, or Tesseract simple planner |
| Welding, painting, grinding, dispensing along a surface | Tesseract with Descartes + TrajOpt |
| Embedded planning service without ROS | Tesseract core or OMPL |
| Smooth, low-cost trajectories from a feasible path | Add TrajOpt (Tesseract), or CHOMP/STOMP (MoveIt) |

Selection should be validated with a benchmark on representative scenes. Published rankings between planners are scenario-dependent.

---

### Engineering Practices

#### Isolate the Planner Behind an Interface

Avoid binding application logic directly to one framework. A thin port makes it possible to swap planners, mock them in tests and compare them in benchmarks.

**Example**

```python
from dataclasses import dataclass
from typing import Protocol, Sequence

@dataclass(frozen=True)
class PlanRequest:
    group: str
    start_joints: Sequence[float]
    goal_pose: Sequence[float]         # x, y, z, qx, qy, qz, qw
    planning_time_s: float = 5.0
    velocity_scale: float = 0.5

@dataclass(frozen=True)
class PlanResult:
    success: bool
    waypoints: Sequence[Sequence[float]] = ()
    times_s: Sequence[float] = ()
    error: str = ""

class MotionPlanner(Protocol):
    def plan(self, request: PlanRequest) -> PlanResult: ...

class MoveItPlanner:
    def plan(self, request: PlanRequest) -> PlanResult: ...   # wraps MoveGroupInterface / moveit_py

class TesseractPlanner:
    def plan(self, request: PlanRequest) -> PlanResult: ...   # wraps the task composer
```

#### Testing and Operations

- **Record and replay requests:** persist `MotionPlanRequest` messages or Tesseract programs, then replay them in CI against a headless scene.
- **Seed randomness in tests**, but accept that results may still vary across versions, platforms and thread scheduling.
- **Define failure taxonomy:** start in collision, goal unreachable (IK failure), timeout, no solution, execution failure. Each should have its own retry or escalation policy.
- **Validate independently:** re-check the final trajectory against the collision world and limits before execution, since the pipeline's own validation may use different margins.
- **Separate planning from execution** so a failed plan never moves hardware, and a controller fault does not corrupt planner state.
- **Pin versions** of the framework, robot description and plugin configuration together, because planner behavior and defaults change with releases.
- **Safety:** these frameworks do not replace certified safety functions. Collision checking against a model is only as accurate as the model, and padding or margins do not guarantee safety on real hardware.

---

**Conclusion**

OMPL supplies the planning algorithms, MoveIt packages them into a ROS 2 manipulation platform with scene management and execution, and Tesseract offers a ROS-agnostic environment, command language and task composer oriented toward industrial processes and optimization-based refinement. In practice the choice depends on how much infrastructure is needed (OMPL alone, a full MoveIt deployment, or an embeddable Tesseract pipeline) and whether the dominant requirement is feasibility, trajectory quality or Cartesian process fidelity. Whichever is chosen, isolating the planner behind an interface and benchmarking on representative scenes keeps the system maintainable.

**Related Topics**

- Sampling-based planning theory: PRM, RRT, RRT*, BIT*, probabilistic completeness proofs
- Constrained motion planning (projection, atlas, and tangent bundle state spaces)
- Trajectory optimization: CHOMP, STOMP, TrajOpt, and signed distance fields
- Time-optimal and jerk-limited time parameterization (TOTG, Ruckig)
- Inverse kinematics solvers: KDL, IKFast, TRAC-IK, OPW, pick_ik
- Collision checking: FCL, Bullet, swept-volume and continuous collision detection
- MoveIt Task Constructor and behavior-tree-based task orchestration
- MoveIt Servo and reactive control
- Cartesian process planning with Descartes
- Planner benchmarking methodology and reproducible evaluation
- GPU-accelerated and vectorized motion planning approaches