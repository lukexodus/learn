## Sensor Description and Extrinsics in Robot Models

### Overview

Sensor description and extrinsics in robot models concerns how a robot's kinematic and geometric structure — including the precise pose of every mounted sensor relative to the robot's body and to each other — is formally represented in software. This representation, typically embodied in a kinematic tree or graph (such as ROS's URDF/Xacro and the runtime transform tree it produces), is what allows every sensor measurement to be correctly related to a common reference frame and to every other sensor's frame, without which multi-sensor fusion, motion planning, and control would have no consistent geometric basis to operate on.

A sensor's "extrinsics" — its position and orientation relative to a reference frame, distinct from a camera's internal/intrinsic parameters — must be both correctly specified once and correctly maintained as the robot's structure evolves (mounting changes, recalibration, articulated joints moving).

### Key Points

- **Kinematic tree as the geometric source of truth**: A robot description format (e.g., URDF) defines a tree of rigid links connected by joints, with each sensor typically attached as a fixed (or moving, if joint-mounted) frame relative to some parent link — this tree is the canonical representation from which all frame relationships are derived.
- **Static vs. dynamic extrinsics**: A sensor rigidly bolted to the chassis has a static, unchanging extrinsic transform; a sensor mounted on a moving joint (e.g., a camera on a pan-tilt unit, a LiDAR on an articulated arm) has a dynamic extrinsic transform that changes with joint state and must be continuously recomputed via forward kinematics.
- **Transform tree/graph at runtime**: Software frameworks (e.g., ROS's `tf2`) maintain a runtime graph of frame relationships, allowing any node to query the transform between any two frames at any (recent) point in time, abstracting away whether that relationship is static or the product of multiple chained dynamic joint transforms.
- **Calibration vs. design intent**: The extrinsic transform specified in a robot's design model (CAD-derived, nominal) frequently differs from the sensor's true as-built or as-mounted pose due to manufacturing tolerance, mounting play, or thermal/mechanical deformation — this is precisely the gap that extrinsic calibration procedures (as distinct from the design-time URDF specification) are meant to close.
- **Frame naming and convention consistency**: A sensor's frame must follow a consistent, documented convention (e.g., ROS's REP-103 for axis orientation, REP-105 for standard frame names) so that its data is correctly interpreted by any consumer without frame-specific special-case code.

### URDF: Kinematic and Sensor Frame Description

The Unified Robot Description Format (URDF) is an XML-based format (most commonly authored via Xacro macros for maintainability) describing a robot as a tree of **links** (rigid bodies) connected by **joints** (fixed or moving degrees of freedom).

```xml
<!-- Simplified URDF/Xacro snippet: a camera rigidly mounted on the robot's chassis -->
<link name="base_link"/>

<link name="camera_link">
  <visual>
    <geometry><box size="0.05 0.1 0.05"/></geometry>
  </visual>
</link>

<joint name="camera_mount_joint" type="fixed">
  <parent link="base_link"/>
  <child link="camera_link"/>
  <!-- Extrinsic transform: 0.3m forward, 0.1m up, no rotation -->
  <origin xyz="0.30 0.0 0.10" rpy="0 0 0"/>
</joint>

<!-- Optical frame convention: many camera drivers expect a distinct
     "optical frame" following the camera-image convention (Z forward,
     X right, Y down) rather than the robotics convention (X forward,
     Y left, Z up) -->
<link name="camera_optical_frame"/>
<joint name="camera_optical_joint" type="fixed">
  <parent link="camera_link"/>
  <child link="camera_optical_frame"/>
  <origin xyz="0 0 0" rpy="-1.5708 0 -1.5708"/>
</joint>
```

**Output**: This description produces two fixed transforms — `base_link → camera_link` (the physical mounting offset) and `camera_link → camera_optical_frame` (a pure rotation reconciling robotics and optical-camera axis conventions) — both of which a runtime transform system chains together automatically whenever any consumer requests the relationship between `base_link` and `camera_optical_frame`.

### Fixed vs. Moving (Joint-Dependent) Extrinsics

```mermaid
flowchart TD
    BASE["base_link"] -->|"Fixed joint<br/>(static extrinsic)"| IMU_LINK["imu_link"]
    BASE -->|"Revolute joint<br/>(pan angle, dynamic)"| PAN_LINK["pan_link"]
    PAN_LINK -->|"Revolute joint<br/>(tilt angle, dynamic)"| TILT_LINK["tilt_link"]
    TILT_LINK -->|"Fixed joint<br/>(static extrinsic)"| CAM_LINK["camera_link"]

    IMU_LINK -.->|"Constant transform,<br/>computed once"| STATIC["Static Transform"]
    CAM_LINK -.->|"Transform depends on<br/>current pan+tilt joint angles"| DYNAMIC["Dynamic Transform<br/>(forward kinematics)"]
```

For the pan-tilt-mounted camera, the transform from `base_link` to `camera_link` is not a single fixed value but a function of the current pan and tilt joint angles, computed via forward kinematics each time it is needed:

$$T_{base}^{camera}(\theta_{pan}, \theta_{tilt}) = T_{base}^{pan}(\theta_{pan}) \cdot T_{pan}^{tilt}(\theta_{tilt}) \cdot T_{tilt}^{camera}$$

This is why any consumer of that camera's data needs not just the camera's image but also the joint state (or the resolved transform) *at the time the image was captured* — using a stale or mistimed joint angle produces an incorrect extrinsic transform even though the URDF-defined kinematic structure itself is entirely correct.

### Runtime Transform Trees (ROS `tf2` as Reference Example)

A transform tree/library (such as ROS's `tf2`) maintains a time-buffered graph of frame relationships, populated by:

- **Static transform publishers**: For fixed joints, publishing the constant transform once (or at a low "keep-alive" rate), since it never changes.
- **Dynamic transform publishers**: For moving joints, continuously publishing the current transform as joint state updates (commonly via a robot_state_publisher node that combines the URDF's kinematic structure with live joint angle measurements).

```python
# Example: querying a transform tree for the relationship between two frames
# at a specific past time (illustrating the general tf2-style API pattern)

import tf2_ros
import rospy

tf_buffer = tf2_ros.Buffer()
tf_listener = tf2_ros.TransformListener(tf_buffer)

def get_camera_pose_at_capture_time(image_msg):
    try:
        # Query the transform as it was AT THE IMAGE'S TIMESTAMP,
        # not at query time — critical for a joint-mounted, moving sensor
        transform = tf_buffer.lookup_transform(
            "base_link",
            "camera_optical_frame",
            image_msg.header.stamp,
            timeout=rospy.Duration(0.1)
        )
        return transform
    except tf2_ros.ExtrapolationException:
        # Requested time is outside the buffer's known history —
        # common if the query is too far in the past or too far ahead
        rospy.logwarn("Transform not available for requested timestamp")
        return None
```

**Output**: `lookup_transform` returns the geometric transform between `base_link` and `camera_optical_frame` as it existed at the image's own capture timestamp — correctly resolving a moving joint's transform to the instant relevant to that specific sensor reading, rather than an arbitrary "current" value that may differ if the joint has since moved. This time-aware query is precisely what makes joint-mounted sensors usable in fusion pipelines despite their continuously-changing extrinsics.

### Design-Time (Nominal) vs. Calibrated (As-Built) Extrinsics

A critical distinction exists between the extrinsic transform specified in a robot's design description (URDF, CAD-derived) and the sensor's true physical pose:

| Source | Basis | Typical Accuracy |
| --- | --- | --- |
| **URDF nominal value** | CAD design intent, mechanical drawings | Accurate to design/manufacturing tolerance; assumes perfect assembly |
| **Extrinsic calibration result** | Empirical measurement (e.g., checkerboard-based LiDAR-camera calibration, hand-eye calibration) | Reflects actual as-mounted pose, including assembly tolerance, mounting play, and any post-manufacture adjustment |

A robotic system's software architecture should generally treat the calibrated value as authoritative for precision-sensitive tasks (fusion, mapping) while the URDF nominal value may remain useful for visualization, collision checking, or as a calibration initial guess — conflating the two, or allowing them to silently diverge without a defined process for updating the URDF (or overriding it at runtime) after calibration, is a common source of subtle systematic error that can persist for a long time without an obvious symptom.

```mermaid
flowchart LR
    CAD["CAD / Design Intent"] --> URDF["URDF Nominal Extrinsic"]
    REAL["Physical As-Mounted Sensor"] --> CAL["Extrinsic Calibration Procedure"]
    CAL --> CALIBRATED["Calibrated Extrinsic Value"]
    URDF -.->|"Initial guess / fallback"| CALIBRATED
    CALIBRATED -->|"Should override nominal for<br/>precision-sensitive fusion/mapping"| RUNTIME["Runtime Transform Tree"]
    URDF -.->|"If never updated post-calibration:<br/>silent, persistent systematic error"| RUNTIME
```

### Frame Naming and Axis Convention Standards

Consistent frame-naming and axis-orientation conventions prevent a class of integration errors distinct from extrinsic-value errors (a correct-magnitude transform applied under an inconsistent axis convention still produces wrong results):

- **REP-105 (ROS)**: Standardizes common frame names (`map`, `odom`, `base_link`) and their relationships, so that any REP-105-compliant tool or algorithm can be integrated without frame-name reconciliation.
- **REP-103 (ROS)**: Standardizes axis conventions — right-handed coordinate frames, X-forward/Y-left/Z-up for robot body frames, and the distinct optical-frame convention (Z-forward/X-right/Y-down) specifically for camera sensors, reflecting the camera-image-processing community's differing historical convention.
- **Camera optical frame vs. body frame distinction**: This is a frequent source of confusion precisely because two valid, well-defined conventions coexist for the same physical camera — the mounting/body frame following robotics convention, and the optical frame (used for actual image/projection math) following the camera convention — and a URDF describing only one without the explicit rotational joint linking them produces silently incorrect projections.

### Common Failure Modes

| Symptom | Likely Cause |
| --- | --- |
| Fused sensor data has a consistent, small but non-zero geometric error | URDF's nominal (design-intent) extrinsic never updated with actual calibrated extrinsic values |
| Camera projection/reprojection results are systematically wrong despite correct-looking transform values | Missing or incorrect optical-frame rotation, conflating body-frame and optical-frame conventions |
| Joint-mounted sensor data misaligned specifically during motion | Transform requested at query time rather than at the sensor data's own timestamp, using a stale or since-changed joint angle |
| `lookup_transform`-style calls intermittently fail or throw extrapolation errors | Transform buffer history too short for the requested timestamp range, or a publisher (static or dynamic) not running/registered when expected |
| Two robots or two units of the "same" robot behave differently despite identical software | Per-unit mounting variation not captured because both rely on a shared nominal URDF rather than per-unit calibrated extrinsics |

**Related Topics**

- URDF/Xacro Authoring Practices and Macro-Based Robot Description
- Forward Kinematics Computation for Joint-Mounted Sensor Frames
- `tf2` Buffer Management and Time-Traveling Transform Queries
- REP-103 and REP-105: ROS Coordinate Frame and Naming Conventions
- LiDAR-Camera and Multi-Sensor Extrinsic Calibration Workflows
- Calibration Result Integration: Overriding Nominal URDF Values at Runtime