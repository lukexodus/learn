## Fundamental Coordinate Frames and Reference Systems


### The Role of Coordinate Frames in Mobile Robotics

Every quantity a mobile robot reasons about — its own position, a sensor reading, a goal location — is only meaningful relative to a defined **coordinate frame** (also called a reference frame): an origin plus an orientation from which positions and orientations are measured. Because a robot integrates data from multiple sensors mounted at different physical locations, and must relate its own motion to a fixed environment, mobile robotics defines a standard hierarchy of frames and the transformations between them.

### Standard Frame Hierarchy

**World / Map Frame**

- A fixed, global reference frame, typically with origin at some arbitrary but persistent point (e.g., the robot's start location, or a surveyed global reference in outdoor GPS-based systems).
- Assumed static and non-drifting; serves as the frame in which the final, corrected map and long-term robot pose are expressed.
- In ROS conventions, this is the `map` frame.

**Odometry Frame**

- A frame anchored at the robot's start position, whose estimate of robot pose accumulates by integrating proprioceptive sensors (wheel encoders, IMU) over time.
- Locally accurate and continuous (no sudden jumps) but subject to **drift**: small per-step errors compound over distance/time, so long-term odometry-only position estimates diverge from ground truth.
- In ROS conventions, this is the `odom` frame; the transform from `map` to `odom` is periodically corrected by localization algorithms (e.g., AMCL, SLAM) to compensate for drift, while `odom` to `base_link` remains smooth and continuous for real-time control.

**Robot Base Frame (Body Frame)**

- Rigidly attached to the robot chassis, moving with the robot. Conventionally origin at the robot's center of rotation or geometric center.
- In ROS conventions, this is `base_link`; in aerospace/vehicle dynamics literature, often called the **body frame**.

**Sensor Frames**

- Each sensor (LIDAR, camera, IMU) has its own local frame, rigidly offset from `base_link` by a fixed **extrinsic transform** (translation + rotation) determined by physical mounting.
- Sensor data arrives expressed in the sensor's own frame and must be transformed into `base_link` or `map` before fusion with other data.

```mermaid
flowchart TD
    A[map frame - global, drift-free] -->|corrected periodically by localization| B[odom frame - locally continuous, drifts over time]
    B -->|continuous, high-rate| C[base_link frame - robot body]
    C --> D[lidar_frame]
    C --> E[camera_frame]
    C --> F[imu_frame]
```

**Key Points**

- The `map` → `odom` → `base_link` chain is deliberately split into two transforms with different update characteristics: `odom` → `base_link` is smooth/continuous (safe for low-level control loops), while `map` → `odom` can jump discretely when localization corrects accumulated drift, isolating that discontinuity away from real-time control.
- Maintaining this chain as a **transform tree** (a directed tree with exactly one path between any two frames) is the standard architectural pattern; ROS's `tf2` library is the canonical implementation, though the underlying transform-tree concept is framework-agnostic.

### Convention: Right-Handed Coordinate Systems and Axis Assignment

Mobile robotics (following ROS's REP 103 convention, itself derived from common robotics/aerospace practice) standardizes:

- **Right-handed coordinate frames**: x, y, z axes satisfy $\hat{x} \times \hat{y} = \hat{z}$.
- **Body frame convention**: x points forward, y points left, z points up (for ground vehicles/robots). This differs from the aerospace **North-East-Down (NED)** convention (x-North, y-East, z-Down), which is common in aircraft and marine vehicle literature — a frequent source of sign-convention bugs when integrating aerospace-derived IMU/navigation libraries into ground-robot stacks.
- **Rotation convention**: positive rotation about an axis follows the right-hand rule (counterclockwise when viewed from the positive axis looking toward the origin).

[Unverified] While REP 103's convention (x-forward, y-left, z-up) is the dominant standard in ROS-based ground robotics, some non-ROS platforms and some sensor manufacturers ship default axis conventions that differ (e.g., x-forward, y-right, z-down); this must be verified against a specific platform's datasheet rather than assumed.

### Representing Orientation

**Euler Angles**

- Roll ($\phi$), pitch ($\theta$), yaw ($\psi$) — sequential rotations about x, y, z axes respectively.
- Intuitive and human-readable but suffer from **gimbal lock**: when the pitch angle approaches $\pm 90°$, one rotational degree of freedom is lost because two of the three rotation axes become aligned, making certain orientation changes impossible to represent as a continuous, well-conditioned rotation update.

**Rotation Matrices**

- A $3 \times 3$ orthonormal matrix $R \in SO(3)$ satisfying $R^T R = I$ and $\det(R) = 1$.
- Free of gimbal lock and directly composable via matrix multiplication, but redundant (9 parameters for 3 degrees of freedom) and requires explicit re-orthonormalization after repeated numerical composition to prevent drift away from a valid rotation matrix.

**Quaternions**

- A four-parameter representation $q = w + xi + yj + zk$, constrained to unit norm ($\|q\| = 1$) to represent a valid rotation.
- The standard representation in modern robotics middleware (ROS uses quaternions internally for all orientation messages) because they avoid gimbal lock, are more numerically compact than rotation matrices, and compose efficiently via quaternion multiplication.
- Interpolation between two orientations (e.g., for smooth trajectory generation) is well-defined via **SLERP** (Spherical Linear Interpolation), which is not straightforwardly available for Euler angles.

$$q = \cos\left(\frac{\theta}{2}\right) + \left(u_x i + u_y j + u_z k\right)\sin\left(\frac{\theta}{2}\right)$$

This is the axis-angle-to-quaternion formula: a rotation by angle $\theta$ about a unit axis $\vec{u} = (u_x, u_y, u_z)$.

**Example**

A LIDAR scan arrives with points expressed in `lidar_frame`. To use this scan for obstacle detection in the robot's planning frame, the transform tree is queried for `base_link` → `lidar_frame` (a fixed extrinsic calibration) composed with the current `map` → `base_link` transform (from localization), and each scan point is transformed by this composed rigid-body transformation before being inserted into the global occupancy grid.

### Homogeneous Transformations

To compose rotation and translation into a single matrix operation, robotics represents rigid-body transforms as $4 \times 4$ **homogeneous transformation matrices**:

$$T = \begin{bmatrix} R & \vec{t} \\ 0 & 1 \end{bmatrix}$$

where $R$ is the $3 \times 3$ rotation matrix and $\vec{t}$ is the $3 \times 1$ translation vector. A point $\vec{p}$ in one frame is transformed to another frame via $\vec{p}' = T\vec{p}$ (using the homogeneous coordinate $[\vec{p}, 1]^T$), and chained transforms compose by matrix multiplication: $T_{A \to C} = T_{A \to B} \cdot T_{B \to C}$.

**Key Points**

- Homogeneous transforms allow an entire chain of frame relationships (e.g., `map` → `odom` → `base_link` → `lidar_frame`) to be computed as a single matrix product, which is the operational basis of transform-tree libraries like `tf2`.
- Because matrix multiplication is not commutative, the order of composition matters and must match the physical order of the frame chain exactly.

### Global Reference Systems for Outdoor Robots

Outdoor AMRs (agricultural, delivery, mining) additionally interface with **geodetic reference systems**:

- **WGS84 (World Geodetic System 1984)**: the standard ellipsoidal Earth model underlying GPS, expressing position as latitude/longitude/altitude.
- **UTM (Universal Transverse Mercator)** or local planar projections: GPS latitude/longitude is typically converted to a local planar (x, y) coordinate system for compatibility with Euclidean robotics algorithms (path planning, SLAM), since most robotics math assumes a locally flat Euclidean frame rather than an ellipsoidal Earth model.
- [Inference] This conversion introduces small distortion errors that grow with distance from the projection's reference meridian/zone, though this is generally negligible for the spatial extents typical of single-site outdoor robot deployments.

**Conclusion**

A rigorous grasp of coordinate frame conventions — the map/odom/base_link hierarchy, right-handed axis assignment, and the trade-offs between Euler angle, rotation matrix, and quaternion orientation representations — is a prerequisite for correctly implementing or debugging any localization, sensor fusion, or motion planning module, since the majority of subtle bugs in mobile robotics software stem from frame mismatches or convention errors rather than algorithmic mistakes.

**Related Topics**

- Extrinsic sensor calibration procedures
- `tf2` transform tree architecture and time-synchronized lookups
- Quaternion algebra: composition, inversion, SLERP
- Dead reckoning and odometry drift characterization
- WGS84-to-local-planar coordinate conversion for GPS-integrated AMRs