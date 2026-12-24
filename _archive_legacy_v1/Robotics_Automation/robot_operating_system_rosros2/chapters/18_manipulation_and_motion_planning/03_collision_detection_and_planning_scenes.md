## Collision Detection and Planning Scenes

### Overview

Collision detection and the Planning Scene together form MoveIt 2's world-awareness layer — the mechanism by which planners, kinematics solvers, and execution monitors know what the robot looks like, what surrounds it, and whether a given configuration is physically valid. The Planning Scene is the unified data structure; collision detection is the query operation performed against it.

### Key Points

- The **Planning Scene** (`planning_scene::PlanningScene`) combines the robot's current kinematic state, a world model of collision objects, and an Allowed Collision Matrix (ACM) into a single consistent snapshot used by all planning operations.
- Collision checking is **pluginlib-based**, with **FCL** (Flexible Collision Library) as the default backend; alternative backends (e.g. Bullet-based checkers) can be substituted.
- Two collision categories are checked: **self-collision** (robot against itself) and **world/environment collision** (robot against external objects, including attached objects).
- The **Planning Scene Monitor** keeps a live-updated copy synchronized with sensor data, TF, and octomap input for use during interactive planning and execution monitoring.

### Planning Scene Composition

```mermaid
flowchart TD
    A[Planning Scene] --> B[Robot State]
    A --> C[World]
    A --> D[Allowed Collision Matrix - ACM]

    B --> B1[Joint Values]
    B --> B2[Attached Collision Objects]

    C --> C1[Collision Objects: primitives, meshes]
    C --> C2[Octomap: sensor-derived voxel occupancy]

    D --> D1[Link-link exclusions e.g. adjacent arm links]
    D --> D2[Object-link exclusions e.g. grasped object vs gripper]
```

### Robot State

Represents the robot's current configuration: joint positions/velocities and any objects rigidly attached to a link (e.g. a grasped object moving with the end effector). Forward kinematics is computed from this state to determine link poses for collision checking.

### World Geometry

Collision objects can be added via the **Planning Scene Interface**, supporting:

| Object Type | Description |
| --- | --- |
| **Primitive shapes** | Box, sphere, cylinder, cone — defined via `shape_msgs/SolidPrimitive` |
| **Meshes** | Arbitrary triangle meshes via `shape_msgs/Mesh` |
| **Planes** | Infinite half-space constraints |
| **Octomap** | Voxelized occupancy grid built from depth sensor / point cloud data, updated continuously |

Example: adding a box obstacle in Python.

```python
from moveit_msgs.msg import CollisionObject
from shape_msgs.msg import SolidPrimitive
from geometry_msgs.msg import Pose

collision_object = CollisionObject()
collision_object.header.frame_id = "base_link"
collision_object.id = "table"

box = SolidPrimitive()
box.type = SolidPrimitive.BOX
box.dimensions = [0.5, 0.5, 0.02]

box_pose = Pose()
box_pose.position.x = 0.5
box_pose.position.z = 0.4

collision_object.primitives = [box]
collision_object.primitive_poses = [box_pose]
collision_object.operation = CollisionObject.ADD

planning_scene_interface.apply_collision_object(collision_object)
```

### Attaching and Detaching Objects

When a manipulator grasps an object, it should be reclassified from a world object to an **attached collision object** so it moves rigidly with the end-effector link during subsequent planning, and its collisions against the gripper fingers are excluded via the ACM.

```python
from moveit_msgs.msg import AttachedCollisionObject

attached_object = AttachedCollisionObject()
attached_object.link_name = "panda_hand"
attached_object.object = collision_object
attached_object.touch_links = ["panda_leftfinger", "panda_rightfinger"]

planning_scene_interface.apply_attached_collision_object(attached_object)
```

Detaching reverses this, returning the object to the world at its current computed pose.

### Allowed Collision Matrix (ACM)

The ACM is a symmetric matrix specifying pairs of links/objects that are permitted to be in contact without triggering a collision failure. It is essential because many adjacent robot links are always in near-contact by design (e.g. consecutive arm links at certain joint configurations) and would otherwise generate false-positive collisions.

- Auto-generated during MoveIt Setup Assistant's **self-collision matrix** computation, which samples many random configurations and disables pairs found to always/never collide.
- Dynamically extended at runtime for attached objects via `touch_links`.
- Can be manually queried/modified via the `/get_planning_scene` and `/apply_planning_scene` services.

### Collision Checking Mechanics

Two distinct check modes exist:

| Mode | Purpose |
| --- | --- |
| **Binary collision checking** | Fast yes/no query — is this state in collision? Used heavily during sampling-based planning (OMPL) |
| **Distance/penetration-depth checking** | Returns proximity or penetration information — used by optimization-based planners (CHOMP, TrajOpt) that need gradient information to steer away from obstacles |

FCL performs **broad-phase** collision culling (bounding volume hierarchies to quickly eliminate non-colliding pairs) followed by **narrow-phase** exact geometric checks (GJK/EPA algorithms) for candidate pairs that survive the broad phase.

### Planning Scene Monitor

The `PlanningSceneMonitor` maintains a live, thread-safe copy of the planning scene by subscribing to:

- `/joint_states` — updates robot state
- TF — updates link transforms
- `/collision_object` — world geometry updates
- `/octomap` or point cloud topics — sensor-derived occupancy (via `OccupancyMapMonitor`)

```mermaid
flowchart LR
    A[/joint_states/] --> D[PlanningSceneMonitor]
    B[TF] --> D
    C[Depth Sensor / PointCloud] --> E[OccupancyMapMonitor]
    E -->|Octomap| D
    D -->|locked, read-only snapshot| F[Planner / Collision Checker]
```

Locking (`LockedPlanningSceneRO` / `LockedPlanningSceneRW`) ensures planners and monitors don't race when reading/writing scene state concurrently.

### Octomap Integration

For unstructured or dynamic environments, raw depth data is converted into an **Octomap** — a probabilistic 3D voxel occupancy representation — which is checked for collisions directly rather than requiring explicit object segmentation.

```yaml
octomap_resolution: 0.025
octomap_frame: "camera_link"
max_range: 5.0
```

[Inference] Octomap resolution is typically tuned as a trade-off between collision-checking fidelity and computational cost; finer resolutions increase planning latency, particularly for sampling-based planners performing many per-sample collision queries.

### Common Issues

- **False-positive self-collisions blocking valid plans**: incomplete or stale Allowed Collision Matrix; regenerate via Setup Assistant or manually extend the ACM for the affected link pair.
- **Grasped object colliding with gripper immediately after attach**: missing `touch_links` entries in the `AttachedCollisionObject` message.
- **Stale obstacles after removal**: collision object removal requires an explicit `REMOVE` operation via the Planning Scene Interface; objects do not expire automatically.
- **Slow planning in cluttered scenes**: excessive mesh complexity or overly fine octomap resolution increasing narrow-phase collision check cost; consider simplifying meshes or using primitive approximations.
- **Planning Scene Monitor desynchronization**: verify `/joint_states` publish rate and TF tree completeness; gaps cause the monitor to use stale robot state during collision queries.

**Related Topics**

- MoveIt 2 Architecture and the `move_group` node's use of the Planning Scene
- Motion Planning Pipelines and how collision checking integrates with OMPL sampling
- Octomap generation from depth cameras and point cloud filtering
- Perception integration for automatic collision object detection
- Grasping pipelines and attached object management in pick-and-place tasks