## Grasping and Pick and Place Workflows

### Overview

Pick-and-place is the canonical manipulation task combining perception, grasp planning, motion planning, and execution into a coordinated multi-stage pipeline. In ROS 2, this typically involves MoveIt 2 for motion planning and scene management, combined with perception nodes for object detection/pose estimation and either a grasp-generation library or hand-authored grasp poses.

### Key Points

- A full pick-and-place workflow is a **state machine of sub-tasks**: perceive, approach, grasp, lift, transport, place, retreat — each with its own failure modes requiring handling.
- The **MoveIt Task Constructor (MTC)** is the standard framework for declaratively composing these stages with automatic backtracking across alternative grasp poses.
- Gripper actuation (open/close) is typically decoupled from arm motion planning, controlled via a separate `GripperCommand` action interface.
- Objects must be represented as **attached collision objects** during transport to ensure correct collision checking against the grasped payload.

### Pipeline Structure

```mermaid
flowchart TD
    A[Perception: Object Detection + Pose Estimation] --> B[Grasp Pose Generation]
    B --> C[Add Object to Planning Scene]
    C --> D[Plan Approach Motion]
    D --> E[Open Gripper]
    E --> F[Plan Cartesian Approach to Grasp Pose]
    F --> G[Close Gripper / Attach Object]
    G --> H[Plan Lift/Retreat Motion]
    H --> I[Plan Transport to Place Location]
    I --> J[Plan Place Approach]
    J --> K[Open Gripper / Detach Object]
    K --> L[Plan Retreat]
```

### Perception Stage

Object pose is typically obtained via:

| Method | Notes |
| --- | --- |
| **Fiducial markers** (AprilTag, ArUco) | Fast, reliable for controlled environments; provides precise 6-DoF pose |
| **Point cloud segmentation + fitting** | Plane removal + Euclidean clustering, fitting primitive shapes for simple objects |
| **Deep learning pose estimation** | Networks like DOPE, PVN3D, or 6-DoF grasp networks (e.g. GPD, Contact-GraspNet) for arbitrary/novel objects |

The result is published as a `geometry_msgs/PoseStamped` and used to populate a `CollisionObject` in the planning scene at the detected pose.

### Grasp Pose Generation

A grasp pose defines the target end-effector pose (and gripper width) relative to the object. Approaches range from simple to sophisticated:

- **Predefined/hand-authored grasps**: fixed offset poses relative to known object geometry — simplest, works well for known objects in structured environments.
- **Geometric heuristics**: computing antipodal grasp points from object dimensions/point cloud analysis (e.g. top-down grasp for a box, side grasp for a cylinder).
- **Learned grasp generation**: networks trained to propose grasp candidates directly from raw sensor data, ranked by predicted grasp quality — necessary for unstructured bins of unknown objects.

Each candidate grasp typically includes a **pre-grasp pose** (offset above/before the object, collision-free approach point) and the **grasp pose** itself (final gripper position), connected by a short Cartesian approach motion.

### MoveIt Task Constructor (MTC)

MTC structures pick-and-place as a sequence of composable **Stages**, allowing multiple grasp candidates to be evaluated with automatic backtracking if a later stage fails.

```cpp
#include <moveit/task_constructor/task.h>
#include <moveit/task_constructor/stages.h>

using namespace moveit::task_constructor;

Task t;
t.setName("pick_place");

// Current state stage
t.add(std::make_unique<stages::CurrentState>("current state"));

// Move to pre-grasp
auto connect = std::make_unique<stages::Connect>(
    "connect", stages::Connect::GroupPlannerVector{ { "panda_arm", pipeline } });
t.add(std::move(connect));

// Generate grasp pose candidates
auto grasp_generator = std::make_unique<stages::GenerateGraspPose>("generate grasp pose");
grasp_generator->setMonitoredStage(t.stages()->findChild("current state"));

auto grasp = std::make_unique<stages::SimpleGrasp>(std::move(grasp_generator));
grasp->setIKFrame(hand_frame);

// Pick stage combining approach, grasp, and lift
auto pick = std::make_unique<stages::Pick>(std::move(grasp));
pick->setProperty("eef", "hand");
pick->setProperty("object", object_name);

geometry_msgs::msg::TwistStamped approach;
approach.header.frame_id = hand_frame;
approach.twist.linear.z = 1.0;
pick->setApproachMotion(approach, 0.05, 0.1);

geometry_msgs::msg::TwistStamped lift;
lift.header.frame_id = "world";
lift.twist.linear.z = 1.0;
pick->setLiftMotion(lift, 0.05, 0.1);

t.add(std::move(pick));

if (t.plan()) {
    t.execute(*t.solutions().front());
}
```

If a generated grasp fails collision checking or IK, MTC automatically backtracks to try the next candidate rather than failing the entire task — a key advantage over hand-coded sequential planning calls.

### Gripper Control

Grippers are actuated independently of the arm's `FollowJointTrajectory` interface, typically via `control_msgs/action/GripperCommand`:

```python
from control_msgs.action import GripperCommand

goal = GripperCommand.Goal()
goal.command.position = 0.0   # closed
goal.command.max_effort = 20.0

gripper_client.send_goal_async(goal)
```

For simple two-finger grippers integrated into MoveIt as a planning group, gripper motion can alternatively be planned as a named target (e.g. `"open"`, `"close"`) defined in the SRDF.

### Attaching the Object During Transport

Once grasped, the object must be reclassified as an attached collision object so subsequent motion planning correctly accounts for its geometry moving with the end-effector:

```python
attached_object = AttachedCollisionObject()
attached_object.link_name = "panda_hand"
attached_object.object.id = "target_object"
attached_object.object.operation = CollisionObject.ADD
attached_object.touch_links = ["panda_leftfinger", "panda_rightfinger"]

planning_scene_interface.apply_attached_collision_object(attached_object)
```

Failing to do this causes the planner to treat the object as a static world obstacle, resulting in immediate self/environment collision failures once grasped.

### Cartesian Path Planning for Approach/Retreat

The final approach into a grasp pose and the initial lift/retreat are typically planned as straight-line **Cartesian paths** rather than free-space joint-space plans, since precise, predictable linear motion near the object reduces collision risk with nearby surfaces:

```python
waypoints = [approach_pose, grasp_pose]
(plan, fraction) = move_group.compute_cartesian_path(
    waypoints, eef_step=0.01
)

if fraction < 1.0:
    # Partial path only — handle failure or retry
    pass
```

### Failure Handling Considerations

| Failure Mode | Typical Mitigation |
| --- | --- |
| Grasp pose unreachable (IK failure) | Fall back to next-ranked grasp candidate |
| Collision during approach | Adjust pre-grasp offset distance or re-plan around detected obstacles |
| Object slips during lift | Increase gripper effort/force feedback monitoring, verify grasp force closure |
| Partial Cartesian path (`fraction < 1.0`) | Retry with relaxed `eef_step`, or fall back to joint-space planning for that segment |

[Inference] Robust production pick-and-place systems generally combine multiple grasp candidates, retry logic, and force/tactile feedback rather than relying on a single planned grasp attempt succeeding open-loop, since perception and calibration error accumulate across the pipeline.

### Common Issues

- **Object detaches unexpectedly mid-transport**: attached object not properly registered, or gripper force insufficient relative to payload mass — verify both planning scene state and physical grip force.
- **Planner treats grasped object as an obstacle**: object was never converted from a world `CollisionObject` to an `AttachedCollisionObject` after grasping.
- **Grasp succeeds in simulation but fails on hardware**: perception pose estimation error and gripper calibration offsets are common culprits; validate camera-to-robot extrinsic calibration.
- **MTC task planning is slow**: excessive grasp candidate generation without early filtering; apply feasibility pre-filtering (e.g. reachability heuristics) before full IK/collision evaluation of each candidate.

**Related Topics**

- Collision Detection and Planning Scenes for attached object handling
- MoveIt 2 Architecture and the role of `move_group` in task execution
- Perception pipelines for object pose estimation (AprilTag, point cloud fitting)
- Learned grasp generation networks (GPD, Contact-GraspNet)
- Cartesian motion planning and `compute_cartesian_path` usage patterns