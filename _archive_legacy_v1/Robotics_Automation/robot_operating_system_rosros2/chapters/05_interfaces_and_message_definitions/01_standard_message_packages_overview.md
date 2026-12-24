## Standard Message Packages Overview


### Overview

ROS2 ships a set of standardized message packages providing common data types — geometry, sensor data, diagnostics, action primitives — so that independently-developed packages can interoperate without each defining redundant, incompatible representations of the same concepts (a pose, a point cloud, a battery state). Using these standard types where applicable, rather than defining custom equivalents, is a strong convention throughout the ROS2 ecosystem, since tools like RViz2, `tf2`, and Nav2 are built around them. This section surveys the most commonly used standard message packages: `std_msgs`, `geometry_msgs`, `sensor_msgs`, `nav_msgs`, and `diagnostic_msgs`.

### `std_msgs`: Primitive Wrappers

`std_msgs` provides thin wrappers around primitive types, plus the near-universal `Header`.

**Example — key `std_msgs` types**

```plaintext
std_msgs/Bool        # bool data
std_msgs/Int32       # int32 data
std_msgs/Float64     # float64 data
std_msgs/String      # string data
std_msgs/Header      # builtin_interfaces/Time stamp; string frame_id
std_msgs/Empty       # no fields — a pure signal/trigger message
```

**Key Points**

- `std_msgs/Header` is the most consequential type in this package — nearly every sensor-related or spatially-meaningful message from other packages embeds a `Header` field, since the timestamp and `frame_id` it carries are what `tf2` and time-synchronization tooling rely on to interpret data correctly.
- [Inference] Bare primitive wrappers (`std_msgs/Int32`, `std_msgs/Float64`) are comparatively rarely used directly in well-designed systems, since a lone unlabeled integer or float on a topic carries no self-describing context (what does this number represent? what are its units?) — most production message design favors a custom, named-field message over a bare `std_msgs` primitive, reserving these mainly for simple signaling, examples, or genuinely context-free values.

### `geometry_msgs`: Spatial Types

`geometry_msgs` defines points, vectors, poses, transforms, and their variants — the vocabulary of spatial description used throughout navigation, manipulation, and `tf2`.

**Example — core `geometry_msgs` types**

```plaintext
geometry_msgs/Point       # float64 x, y, z
geometry_msgs/Quaternion  # float64 x, y, z, w — orientation representation
geometry_msgs/Pose        # Point position; Quaternion orientation
geometry_msgs/PoseStamped # Header header; Pose pose
geometry_msgs/Twist       # Vector3 linear; Vector3 angular — velocity
geometry_msgs/Transform   # Vector3 translation; Quaternion rotation
geometry_msgs/TransformStamped  # Header header; string child_frame_id; Transform transform
```

**Key Points**

- Orientation is represented as a **quaternion** (`x, y, z, w`), not Euler angles, throughout `geometry_msgs` and the broader ecosystem — quaternions avoid gimbal lock and compose predictably under multiplication, whereas Euler angles have well-documented ambiguity and singularity issues; conversion utilities (`tf2::Quaternion`, `tf_transformations` in Python) are the standard way to convert to/from Euler angles when human-readable representation is genuinely needed.
- The `Stamped` variants (`PoseStamped`, `TransformStamped`, `PointStamped`) — which add a `Header` to the bare type — are used wherever a spatial quantity must be interpreted with respect to a specific coordinate frame and instant in time, which is the overwhelming majority of practical robotics use; bare, unstamped types (`Pose` alone) are more common only in contexts like a nested field within a larger already-stamped message.
- `Twist` (linear and angular velocity) is the standard type for velocity commands (`/cmd_vel` conventionally uses `geometry_msgs/Twist` or the newer `geometry_msgs/TwistStamped`), forming the near-universal interface between a navigation/planning stack and a robot's base controller, regardless of the underlying drive mechanism (differential, holonomic, ackermann).

### `sensor_msgs`: Sensor Data

`sensor_msgs` defines the standard representations for camera images, point clouds, laser scans, IMU data, and joint states.

**Example — commonly used `sensor_msgs` types**

```plaintext
sensor_msgs/Image        # Header; height/width; encoding; raw byte data
sensor_msgs/CameraInfo   # intrinsic/distortion calibration parameters
sensor_msgs/LaserScan    # Header; angle range/increment; ranges[]; intensities[]
sensor_msgs/PointCloud2  # Header; height/width; fields[]; raw byte data (flexible layout)
sensor_msgs/Imu          # Header; orientation; angular_velocity; linear_acceleration (+ covariances)
sensor_msgs/JointState   # Header; name[]; position[]; velocity[]; effort[]
sensor_msgs/BatteryState # voltage; current; percentage; power_supply_status; etc.
```

**Key Points**

- `sensor_msgs/PointCloud2` uses a flexible, self-describing binary layout (a `fields` array describing offsets, datatypes, and names within each point's raw byte data) rather than a fixed set of named fields, allowing it to represent point clouds with varying attributes (XYZ only, XYZ+RGB, XYZ+intensity+ring for spinning LiDAR, etc.) under one message type — this flexibility is also why working with `PointCloud2` directly (rather than through a library like PCL's conversion utilities) requires understanding its `fields`/`point_step`/`row_step` layout rather than simple field access.
- `sensor_msgs/Image` similarly stores raw pixel data as a byte array with an `encoding` string field (`"bgr8"`, `"rgb8"`, `"mono16"`, `"32FC1"`, etc.) specifying how to interpret those bytes — `cv_bridge` (covered in prior Python material) is the standard tool translating between this representation and OpenCV's typed array format.
- `sensor_msgs/CameraInfo` is conventionally published alongside `sensor_msgs/Image` on a paired topic (e.g., `/camera/image_raw` and `/camera/camera_info`), carrying the intrinsic calibration matrix and distortion coefficients that downstream consumers (rectification nodes, visual odometry) need to correctly interpret pixel coordinates as physical angles/rays.

### `nav_msgs`: Navigation-Specific Types

`nav_msgs` builds on `geometry_msgs` to represent paths, occupancy grids, and odometry.

**Example — core `nav_msgs` types**

```plaintext
nav_msgs/Odometry     # Header; child_frame_id; PoseWithCovariance pose; TwistWithCovariance twist
nav_msgs/Path         # Header; PoseStamped[] poses — an ordered sequence of waypoints
nav_msgs/OccupancyGrid  # Header; MapMetaData info; int8[] data — a 2D grid map
```

**Key Points**

- `nav_msgs/Odometry` bundles both a `PoseWithCovariance` (position/orientation with uncertainty) and a `TwistWithCovariance` (velocity with uncertainty) into one message, since odometry sources (wheel encoders, visual odometry, IMU fusion) typically estimate both position and velocity together, and downstream consumers (localization filters, control loops) commonly need both simultaneously.
- `nav_msgs/OccupancyGrid`'s `data` field is a flattened row-major array of `int8` values, conventionally: `0` (free), `100` (occupied), and `-1` (unknown) — this specific convention, while widespread, is a de facto standard from the message's design and documented usage rather than something enforced by the message type's schema itself, so occasional variance in exact value semantics across producers is worth verifying when integrating an unfamiliar map source.

### `diagnostic_msgs`: System Health Reporting

`diagnostic_msgs` standardizes how nodes report health/status information for aggregation and monitoring tooling.

**Example — core types**

```plaintext
diagnostic_msgs/DiagnosticStatus  # byte level (OK/WARN/ERROR/STALE); string name, message; KeyValue[] values
diagnostic_msgs/DiagnosticArray   # Header; DiagnosticStatus[] status
```

**Key Points**

- The convention is for any node reporting health status to publish `DiagnosticArray` messages to the shared `/diagnostics` topic, which the `diagnostic_aggregator` package (and tools like `rqt_robot_monitor`) consume to build a consolidated, hierarchical view of system-wide health — this decouples the *reporting* of a status from *how it is aggregated and displayed*, letting individual nodes remain simple publishers unaware of the broader monitoring architecture.

### Package Relationships

```mermaid
flowchart TD
    A[std_msgs] -->|Header used by| B[sensor_msgs]
    A -->|Header used by| C[geometry_msgs Stamped types]
    C -->|Pose, Twist used by| D[nav_msgs]
    B -->|Image, PointCloud2| E[Perception pipelines]
    D -->|Odometry, Path, OccupancyGrid| F[Navigation stack]
    G[diagnostic_msgs] -->|DiagnosticArray| H[diagnostic_aggregator]
```

### When to Use Standard vs Custom Messages

| Scenario | Recommendation |
| --- | --- |
| Representing a pose, velocity, or transform | Use `geometry_msgs` types — near-universal ecosystem compatibility |
| Publishing camera/LiDAR/IMU data | Use the corresponding `sensor_msgs` type — required for compatibility with RViz2, perception libraries, calibration tools |
| A domain-specific structured result (e.g., detected objects with labels and confidences) | Define a custom `.msg`, since no standard type captures this application-specific structure |
| A simple internal signal between two tightly-coupled nodes you control | Either is defensible; a custom message with a descriptive name is often clearer than an unlabeled `std_msgs` primitive |

**Related Topics**

- **Writing Custom `.msg`/`.srv`/`.action` Interfaces**
- **TF2: Coordinate Frame Transforms Using `geometry_msgs/TransformStamped`**
- **`cv_bridge` and Image Message Conversion**
- **PointCloud2 Field Layout and PCL Integration**
- **`diagnostic_aggregator` and System Health Monitoring Architecture**