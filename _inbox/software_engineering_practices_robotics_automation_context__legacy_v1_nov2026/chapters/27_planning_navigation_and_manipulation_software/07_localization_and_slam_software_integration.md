## Localization and SLAM Software Integration


Localization answers "where is the robot in a known map?", and SLAM (Simultaneous Localization and Mapping) answers "where is the robot, and what does the world look like, when neither is known in advance?". In a deployed robot these are not stand-alone algorithms but software components that must be wired into a larger system: sensor drivers feed estimators, estimators publish transforms and maps, planners and controllers consume them, and supervisors watch their health. This reference covers the estimation foundations that integration depends on, sensor and data-flow design, coordinate frame and transform conventions, the major open-source SLAM and localization packages and their interfaces, map formats and lifecycle, multi-sensor fusion, time synchronization and calibration, runtime health monitoring, configuration and deployment patterns, testing and evaluation, and common failure modes.

**Key Points**

- Integration quality, not algorithm choice alone, determines field performance. Frames, clocks, calibration, message conventions and failure handling cause most "SLAM problems".
- The standard ROS split is: a **continuous, drifting** estimate (`odom` to `base_link`, from odometry and fusion) and a **globally consistent, occasionally jumping** correction (`map` to `odom`, from localization or SLAM). Local control uses the first, global planning uses both.
- There are three operating modes that a stack should support explicitly: **mapping** (SLAM builds a map), **localization** (pose against a fixed map) and **lifelong or continuous mapping** (localize while updating the map). Switching modes is an integration concern, with its own state, services and risks.
- Sensor choice (2D LiDAR, 3D LiDAR, camera, depth camera, IMU, wheel encoders, GNSS) determines which packages are viable, and every sensor needs a time-synchronized, calibrated, correctly framed data stream.
- Estimator output must carry **uncertainty**, and consumers should react to it. A pose without a covariance or health signal cannot be supervised.
- Package names, topic names, parameter keys and defaults change between releases and distributions. Verify against the version you pin.

---

### Problem Formulation

#### State Estimation

Let $x_t$ be the robot pose (and possibly velocity and sensor biases), $u_t$ the motion input (odometry or IMU), $z_t$ the exteroceptive measurement (scan, image, point cloud) and $m$ the map.

**Localization** estimates the pose given a known map:

$$bel(x_t) = p(x_t \mid z_{1:t}, u_{1:t}, m)$$

**Full SLAM** estimates the whole trajectory and the map together:

$$p(x_{0:t}, m \mid z_{1:t}, u_{1:t})$$

**Online SLAM** marginalizes past poses and estimates only the current pose and the map:

$$p(x_t, m \mid z_{1:t}, u_{1:t}) = \int \cdots \int p(x_{0:t}, m \mid z_{1:t}, u_{1:t})\, dx_0 \cdots dx_{t-1}$$

#### Graph-Based Formulation

Most modern SLAM back-ends express the problem as a **pose graph** (or factor graph). Nodes are poses (and optionally landmarks), and edges are relative-pose constraints from odometry, scan matching and loop closures. The maximum a posteriori solution minimizes the sum of squared Mahalanobis errors:

$$X^* = \arg\min_{X} \sum_{(i,j)\in\mathcal{E}} e_{ij}(x_i, x_j)^\top\ \Omega_{ij}\ e_{ij}(x_i, x_j)$$

where the error of a relative measurement $z_{ij}$ is

$$e_{ij}(x_i, x_j) = \log\bigl(z_{ij}^{-1}\ x_i^{-1} x_j\bigr)^{\vee}$$

and $\Omega_{ij}$ is the information matrix (inverse covariance) of the constraint. In practice, the optimization is solved with Gauss-Newton or Levenberg-Marquardt, using sparse linear algebra, by libraries such as Ceres, g2o and GTSAM.

#### Why Drift Requires Loop Closure

Odometry error accumulates without bound. For a trajectory of length $L$ with per-step heading noise, position uncertainty grows at least with $O(L)$ and in practice faster, because heading error rotates all subsequent translation errors. A **loop closure** adds a constraint between a current pose and a previously visited one, which allows the optimizer to distribute the accumulated error back along the loop and reduce uncertainty globally. The correctness of a loop closure is critical, because a single false positive can corrupt the whole map.

#### Scan Matching

Given a source scan and a reference (map or previous scan), scan matching finds the rigid transform $T \in SE(2)$ or $SE(3)$ minimizing a cost. For point-to-point ICP:

$$T^* = \arg\min_{T}\ \sum_{i} \bigl\lVert T\,p_i - q_{c(i)} \bigr\rVert^2$$

where $c(i)$ is the correspondence for source point $p_i$ in the reference. Variants include point-to-plane ICP (better on structured surfaces), NDT (normal distributions transform, which matches against a grid of Gaussians and is smoother and less sensitive to correspondences) and correlative scan matching (a brute-force search over a pose window, robust but costlier). Scan matching is a **local** method and needs an initial guess within the basin of convergence, which is why odometry or IMU prediction is essential.

---

### System Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 480" width="820" height="480" font-family="Helvetica, Arial, sans-serif" font-size="13">
<title>Localization and SLAM Integration Architecture (svg_diagram)</title>
<text x="410" y="22" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">Localization and SLAM Integration Architecture (svg_diagram)</text>
<rect x="20" y="45" width="780" height="70" rx="8" fill="#eeeeee" stroke="#777777" />
<text x="410" y="68" text-anchor="middle" font-weight="bold" fill="#111111">Sensors and Drivers</text>
<text x="410" y="92" text-anchor="middle" fill="#111111">Wheel encoders | IMU | 2D/3D LiDAR | Cameras / depth | GNSS | Fiducials</text>
<rect x="20" y="135" width="780" height="60" rx="8" fill="#e8f0fe" stroke="#3b6fd4" />
<text x="410" y="158" text-anchor="middle" font-weight="bold" fill="#111111">Preprocessing</text>
<text x="410" y="180" text-anchor="middle" fill="#111111">Time stamping | Deskewing | Filtering and downsampling | Range clipping | Self-filtering</text>
<rect x="20" y="215" width="250" height="100" rx="8" fill="#e6f4ea" stroke="#2e8b57" />
<text x="145" y="240" text-anchor="middle" font-weight="bold" fill="#111111">Odometry and Fusion</text>
<text x="145" y="264" text-anchor="middle" fill="#111111">EKF / UKF / factor graph</text>
<text x="145" y="284" text-anchor="middle" fill="#111111">odom to base_link</text>
<rect x="285" y="215" width="250" height="100" rx="8" fill="#fff4e0" stroke="#d98a00" />
<text x="410" y="240" text-anchor="middle" font-weight="bold" fill="#111111">Localization / SLAM</text>
<text x="410" y="264" text-anchor="middle" fill="#111111">Front end + back end</text>
<text x="410" y="284" text-anchor="middle" fill="#111111">map to odom, map</text>
<rect x="550" y="215" width="250" height="100" rx="8" fill="#f3e8fd" stroke="#8a4fd0" />
<text x="675" y="240" text-anchor="middle" font-weight="bold" fill="#111111">Map Management</text>
<text x="675" y="264" text-anchor="middle" fill="#111111">Save | load | merge | switch</text>
<text x="675" y="284" text-anchor="middle" fill="#111111">Map server, serialization</text>
<rect x="20" y="335" width="380" height="60" rx="8" fill="#fde8e8" stroke="#c94a4a" />
<text x="210" y="358" text-anchor="middle" font-weight="bold" fill="#111111">Health and Supervision</text>
<text x="210" y="380" text-anchor="middle" fill="#111111">Covariance | match score | jump detection | watchdog</text>
<rect x="420" y="335" width="380" height="60" rx="8" fill="#fde8e8" stroke="#c94a4a" />
<text x="610" y="358" text-anchor="middle" font-weight="bold" fill="#111111">Transform Tree (TF)</text>
<text x="610" y="380" text-anchor="middle" fill="#111111">map to odom to base_link to sensor frames</text>
<rect x="20" y="415" width="780" height="50" rx="8" fill="#e8f0fe" stroke="#3b6fd4" />
<text x="410" y="437" text-anchor="middle" font-weight="bold" fill="#111111">Consumers</text>
<text x="410" y="456" text-anchor="middle" fill="#111111">Global planner | Local controller | Costmaps | Mission layer | Visualization | Logging</text>
<line x1="410" y1="115" x2="410" y2="133" stroke="#444444" stroke-width="2" marker-end="url(#arr)" />
<line x1="410" y1="195" x2="410" y2="213" stroke="#444444" stroke-width="2" marker-end="url(#arr)" />
<line x1="270" y1="265" x2="283" y2="265" stroke="#444444" stroke-width="2" marker-end="url(#arr)" />
<line x1="535" y1="265" x2="548" y2="265" stroke="#444444" stroke-width="2" marker-end="url(#arr)" />
<line x1="410" y1="315" x2="410" y2="333" stroke="#444444" stroke-width="2" marker-end="url(#arr)" />
</svg>

#### Data Flow

```mermaid
flowchart LR
    ENC[Wheel encoders] --> EKF[Odometry fusion]
    IMU[IMU] --> EKF
    EKF -->|odom to base_link| TF[(TF tree)]
    EKF -->|odometry msg + covariance| SLAM
    LID[LiDAR / camera] --> PRE[Preprocessing]
    PRE --> SLAM[Localization or SLAM node]
    SLAM -->|map to odom| TF
    SLAM -->|map| MAP[Map topic / server]
    SLAM -->|pose + covariance| HLT[Health monitor]
    TF --> NAV[Navigation stack]
    MAP --> NAV
    HLT -->|degraded flag| NAV
    HLT -->|alert| OPS[Operator / fleet]
    GNSS[GNSS / fiducials] -.->|optional absolute fixes| EKF
    GNSS -.->|optional absolute fixes| SLAM
```

#### Integration Contracts

| Boundary | Contract |
| --- | --- |
| Driver to preprocessing | Messages carry acquisition time stamps, a correct `frame_id`, and documented units and ordering |
| Odometry to SLAM | Odometry is continuous (no jumps), published at a steady rate, with covariance |
| SLAM to TF | Exactly one publisher of `map` to `odom`, extrapolated forward to the current time |
| SLAM to map consumers | Map messages have a defined frame, resolution, origin and unknown-cell convention |
| Estimator to supervisor | Pose covariance, match quality and a discrete health state, at a known rate |
| Operator to estimator | Services for initial pose, mode change, map save and load, with defined success or failure results |

---

### Coordinate Frames and Transforms

The conventional ROS frame set (REP-105) applies to both localization and SLAM:

| Frame | Role | Producer |
| --- | --- | --- |
| `map` | World-fixed, globally consistent | Localization or SLAM |
| `odom` | World-fixed, locally smooth, drifts | Odometry or fusion |
| `base_link` | Robot body | Robot description and odometry |
| `base_footprint` | Optional 2D projection of the body on the ground | Robot description |
| Sensor frames | Fixed to each sensor | Robot description (static transforms) |

The estimator's role in the transform tree is to publish the correction so that:

$$T_{map \to base}(t) = T_{map \to odom}(t)\ \cdot\ T_{odom \to base}(t)$$

where, if $\hat T_{map \to base}$ is the estimator's latest global pose and $T_{odom \to base}$ is the odometry transform at the same time,

$$T_{map \to odom} = \hat T_{map \to base}\ \cdot\ \bigl(T_{odom \to base}\bigr)^{-1}$$

Integration rules that prevent the most common transform bugs:

| Rule | Reason |
| --- | --- |
| Only one node publishes each transform edge | Two publishers cause flicker and an inconsistent tree |
| Estimators that output a pose must not publish `odom` to `base_link` if a fusion node already does | Duplicate parents for `base_link` corrupt the tree |
| Publish `map` to `odom` at a steady rate, stamped slightly in the future or extrapolated | Consumers looking up the latest transform otherwise fail with extrapolation errors |
| Use the sensor's acquisition time to look up the transform for deskewing and matching | Using "now" introduces errors proportional to motion during latency |
| Keep static transforms in one place (the robot description) | Duplicated extrinsics drift apart |
| Never hand-edit a sensor extrinsic to "fix" a drifting map without recalibrating | Hides the true error and breaks other consumers |
| Use one time source (wall time or simulation time) on all nodes | Mixed clocks produce rejected or extrapolated data |

**Example**

A small diagnostic node that reports the jump size of `map` to `odom`, which is a direct indicator of localization corrections and a useful health signal:

```python
import math
import rclpy
from rclpy.node import Node
from rclpy.duration import Duration
from tf2_ros import Buffer, TransformListener, TransformException


class MapOdomJumpMonitor(Node):
    def __init__(self):
        super().__init__("map_odom_jump_monitor")
        self.buf = Buffer()
        self.listener = TransformListener(self.buf, self)
        self.prev = None
        self.declare_parameter("jump_warn_m", 0.5)
        self.declare_parameter("jump_warn_rad", 0.35)
        self.timer = self.create_timer(0.2, self.tick)

    def tick(self):
        try:
            tf = self.buf.lookup_transform(
                "map", "odom", rclpy.time.Time(), timeout=Duration(seconds=0.1))
        except TransformException as e:
            self.get_logger().warn(f"map->odom unavailable: {e}")
            return

        t, q = tf.transform.translation, tf.transform.rotation
        yaw = math.atan2(2.0 * (q.w * q.z + q.x * q.y), 1.0 - 2.0 * (q.y * q.y + q.z * q.z))
        cur = (t.x, t.y, yaw)

        if self.prev is not None:
            d_xy = math.hypot(cur[0] - self.prev[0], cur[1] - self.prev[1])
            d_yaw = abs((cur[2] - self.prev[2] + math.pi) % (2 * math.pi) - math.pi)
            if d_xy > self.get_parameter("jump_warn_m").value or \
               d_yaw > self.get_parameter("jump_warn_rad").value:
                self.get_logger().warn(
                    f"large map->odom jump: {d_xy:.2f} m, {d_yaw:.2f} rad")
        self.prev = cur


def main():
    rclpy.init()
    rclpy.spin(MapOdomJumpMonitor())


if __name__ == "__main__":
    main()
```

**Output**

```text
[WARN] [map_odom_jump_monitor]: large map->odom jump: 0.74 m, 0.05 rad
```

A single jump after a loop closure or relocalization can be normal. Repeated jumps during straight-line driving indicate unstable localization, a bad initial pose or a map mismatch.

---

### Sensor Modalities and Their Integration Requirements

| Sensor | Provides | Integration requirements | Typical issues |
| --- | --- | --- | --- |
| Wheel encoders | Relative planar motion | Calibrated wheel radius and track width, correct covariance model | Slip, uneven surfaces, rotation drift |
| IMU | Angular rate, linear acceleration, sometimes orientation | Correct axes and units, gravity handling, bias estimation, time sync | Bias drift, magnetometer disturbance, wrong frame |
| 2D LiDAR | Planar range scan | Mounting height and orientation, range limits, self-filter | Featureless corridors, glass and mirrors, dynamic obstacles |
| 3D LiDAR | Point cloud (rotating or solid-state) | Per-point time stamps for deskewing, extrinsics to IMU, downsampling | Motion distortion, high compute, rain and dust |
| Monocular camera | Images | Calibration, no metric scale from one camera | Scale ambiguity, lighting, motion blur |
| Stereo or RGB-D camera | Images plus depth | Calibration, depth validity range, synchronization | Range limits, sunlight interference, textureless surfaces |
| GNSS (with RTK) | Absolute position | Datum and frame conversion (ENU or UTM), covariance, fix-quality gating | Multipath, outages indoors, jumps on fix changes |
| Fiducials (AprilTag, reflectors) | Absolute landmark poses | Surveyed tag map, camera calibration | Occlusion, viewing angle limits |
| UWB, wireless beacons | Range to anchors | Anchor survey, outlier handling | Non-line-of-sight bias |

#### Motion Distortion and Deskewing

A rotating LiDAR spends tens of milliseconds acquiring a sweep, during which the robot moves. Treating the sweep as instantaneous distorts the geometry. Deskewing transforms each point $p_i$ measured at time $t_i$ into the frame at a reference time $t_{ref}$ using the motion estimate $T(t)$:

$$p_i' = T(t_{ref})^{-1}\ T(t_i)\ p_i$$

This needs per-point time offsets from the driver and a high-rate motion estimate (IMU or odometry). Without it, 3D LiDAR odometry degrades noticeably during turns.

#### Time Synchronization and Latency

Fusion and scan-to-map matching assume that the data used together describes the same instant. The error from a timing offset $\delta t$ between a sensor and the motion model grows with speed:

$$\epsilon_{pos} \approx v\ \delta t, \qquad \epsilon_{yaw} \approx \omega\ \delta t$$

At $v = 1.5$ m/s, a 100 ms offset gives about 0.15 m of position error, which is comparable to a typical map resolution, and at higher angular rates the heading error is larger still. Practices:

- Stamp messages at acquisition time inside the driver or with hardware timestamps, not at publication time.
- Use a common clock (PTP or NTP, hardware trigger or PPS where required) across computers and sensors.
- Measure and, where possible, estimate the sensor-to-IMU time offset.
- Monitor message age (now minus stamp) as a diagnostic.

---

### Multi-Sensor Fusion

#### Local Fusion (Continuous Odometry)

A fusion filter combines relative-motion sensors into a smooth, high-rate estimate in `odom`. The `robot_localization` package provides EKF and UKF nodes, configured by choosing, per sensor, which state variables to fuse. State vector components commonly include position, orientation, linear and angular velocity and linear acceleration.

**Example**

A configuration fusing wheel odometry and an IMU in a planar robot (keys reflect `robot_localization`'s documented structure, and details vary by release):

```yaml
ekf_filter_node:
  ros__parameters:
    frequency: 50.0
    two_d_mode: true
    publish_tf: true
    map_frame: map
    odom_frame: odom
    base_link_frame: base_link
    world_frame: odom

    odom0: /wheel/odometry
    odom0_config: [false, false, false,
                   false, false, false,
                   true,  true,  false,
                   false, false, true,
                   false, false, false]
    odom0_differential: false

    imu0: /imu/data
    imu0_config: [false, false, false,
                  false, false, false,
                  false, false, false,
                  false, false, true,
                  true,  false, false]
    imu0_differential: false
    imu0_remove_gravitational_acceleration: true
```

Each 15-element boolean mask selects, in order: $x, y, z$; roll, pitch, yaw; $v_x, v_y, v_z$; $\omega_x, \omega_y, \omega_z$; $a_x, a_y, a_z$. In this example, wheel odometry contributes planar velocity and yaw rate, and the IMU contributes yaw rate and forward acceleration.

Fusion design rules:

| Rule | Reason |
| --- | --- |
| Fuse **velocities** from odometry, not absolute pose, in the local filter | Absolute pose from drifting sources causes the filter to chase drift |
| Provide realistic covariances | The filter weights sources by their stated uncertainty, and wrong covariances give wrong weights |
| Do not fuse the same information twice | Double-counting (for example IMU orientation and gyro integrated by another node) makes the filter overconfident |
| Reject outliers with a Mahalanobis gate | Protects against spikes and bad fixes |
| Use planar mode (`two_d_mode`) for ground robots on flat floors | Prevents spurious roll, pitch and z drift |

A measurement is accepted by the gate when its normalized innovation squared satisfies

$$d^2 = \nu^\top S^{-1} \nu \le \chi^2_{k,\alpha}$$

where $\nu = z - h(\hat x)$ is the innovation, $S = HPH^\top + R$ its covariance, $k$ the measurement dimension and $\alpha$ the chosen confidence level.

#### Global Fusion

A second estimator (or the SLAM back end itself) combines the local odometry with **absolute** sources: map-based localization, GNSS, fiducials. In `robot_localization`, this is a second filter with `world_frame: map` that also fuses the odometry filter's output together with GNSS-derived pose. In graph-based systems, absolute fixes enter the graph as prior or unary factors.

#### Tightly vs Loosely Coupled Fusion

| Approach | Description | Strengths | Limits |
| --- | --- | --- | --- |
| **Loosely coupled** | Each sensor module produces its own pose or twist, a filter fuses the outputs | Modular, easy to debug, swap components | Throws away cross-correlations, can be suboptimal or inconsistent |
| **Tightly coupled** | Raw or feature-level measurements enter one estimator (for example LiDAR-inertial or visual-inertial odometry with IMU preintegration) | Better accuracy and robustness in aggressive motion | More complex, harder to replace parts, needs precise time sync and extrinsics |

IMU preintegration, used in tightly coupled factor-graph systems, summarizes the IMU measurements between two keyframes into a single relative-motion factor, so the optimizer does not reintegrate when the linearization point changes.

---

### SLAM and Localization Packages

The table lists commonly used open-source options. Capabilities and maintenance status change over time, so verify against each project's current documentation [Unverified for any specific release].

| Package | Modality | Method (summary) | Typical use |
| --- | --- | --- | --- |
| **SLAM Toolbox** | 2D LiDAR | Pose-graph SLAM with scan matching, loop closure, serialization, lifelong mode | General 2D indoor mapping and localization in ROS 2 |
| **Cartographer** | 2D and 3D LiDAR (plus IMU) | Submap-based SLAM with branch-and-bound loop closure | Mapping with good loop closure, in ROS and standalone |
| **GMapping** | 2D LiDAR | Rao-Blackwellized particle filter | Legacy 2D mapping |
| **Hector SLAM** | 2D LiDAR | Scan matching without odometry | Platforms without wheel odometry |
| **AMCL** | 2D LiDAR (known map) | Adaptive Monte Carlo localization (particle filter) | Localization on a saved 2D map |
| **Nav2 Map Server** | N/A | Serves and saves occupancy grid maps | Map storage and distribution |
| **RTAB-Map** | RGB-D, stereo, LiDAR | Appearance-based loop closure with graph optimization, memory management | Visual and multi-sensor mapping, long-term operation |
| **ORB-SLAM family** | Monocular, stereo, RGB-D (and inertial) | Feature-based visual SLAM with relocalization | Camera-centric SLAM |
| **LIO-SAM** | 3D LiDAR + IMU (optionally GNSS) | Tightly coupled factor-graph LiDAR-inertial odometry | 3D mapping with IMU |
| **FAST-LIO / FAST-LIO2** | 3D LiDAR + IMU | Iterated EKF with direct point-to-map registration | Fast LiDAR-inertial odometry |
| **KISS-ICP** | 3D LiDAR | Simple point-to-point ICP odometry with adaptive thresholding | LiDAR odometry with minimal tuning |
| **LeGO-LOAM / LOAM family** | 3D LiDAR | Edge and planar feature matching | Ground vehicles, 3D mapping |
| **NDT-based localization** (for example in Autoware) | 3D LiDAR (known 3D map) | NDT scan matching against a point cloud map | Vehicle localization on prebuilt maps |
| **VINS-Fusion, OpenVINS** | Camera + IMU | Visual-inertial odometry | Lightweight platforms, aerial robots |
| **GTSAM, g2o, Ceres** | N/A (libraries) | Graph and nonlinear least-squares optimization | Building custom back ends |

#### Selection Guidance

| Situation | Reasonable choice |
| --- | --- |
| Indoor wheeled robot with a 2D LiDAR | SLAM Toolbox to map, then AMCL or SLAM Toolbox localization mode |
| Large indoor environment needing strong loop closure | Cartographer or SLAM Toolbox with tuned loop closure |
| Camera-only or low-cost platform | A visual or visual-inertial method, with attention to scale and lighting |
| RGB-D robot in textured indoor spaces | RTAB-Map |
| 3D LiDAR on a vehicle or legged robot | A LiDAR-inertial odometry method plus a map-based localization layer |
| Outdoor with open sky | GNSS (with RTK) fused with LiDAR or visual odometry |
| Fixed workcell or warehouse with infrastructure | Fiducial or reflector-based localization, possibly fused with LiDAR |
| Featureless corridors | Add IMU, fiducials, or other landmarks, since scan matching alone is degenerate there |

The choice should be validated on recordings from the actual platform and environment, since published comparisons depend heavily on sensors, scenes and tuning.

---

### Operating Modes and Map Lifecycle

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> Mapping: start mapping
    Mapping --> Mapping: explore, loop closures
    Mapping --> MapSaved: save map
    MapSaved --> Localization: load map + initial pose
    Localization --> Localization: pose tracking
    Localization --> Lost: confidence below threshold
    Lost --> Relocalizing: global localization
    Relocalizing --> Localization: converged
    Relocalizing --> OperatorAssist: failed
    OperatorAssist --> Localization: new initial pose
    Localization --> LifelongMapping: enable map updates
    LifelongMapping --> Localization: freeze map
    Localization --> Idle: shutdown
```

#### Mode Characteristics

| Mode | Map | Compute | Risk |
| --- | --- | --- | --- |
| **Mapping** | Grows and is corrected by loop closure | Highest | Poor coverage or false loop closures corrupt the map |
| **Localization (static map)** | Fixed | Lowest | Environment changes degrade matching over time |
| **Lifelong mapping** | Updated while localizing | Moderate to high | Drift and map contamination by moved objects |
| **Pure odometry** | None | Minimal | Unbounded drift, not suitable for absolute goals |

#### Map Formats

| Format | Content | Typical consumers |
| --- | --- | --- |
| 2D occupancy grid (`.pgm` + `.yaml`) | Image plus resolution, origin and occupancy thresholds | Nav2 map server, AMCL, costmaps |
| Serialized pose graph | Nodes, edges and scan data (for example SLAM Toolbox serialization) | Continuing or localizing against a SLAM map |
| Submap stream or state file | Cartographer's `.pbstream` | Cartographer localization |
| 3D point cloud map (`.pcd`, `.ply`) | Global or tiled cloud | NDT or ICP-based 3D localization |
| Voxel or OctoMap | Probabilistic 3D occupancy | 3D planning |
| Feature or keyframe database | Visual descriptors and keyframes | Visual relocalization |
| ESDF or TSDF | Signed distance field | Planning in 3D, mesh extraction |

**Example**

A standard 2D map description file:

```yaml
image: warehouse_floor1.pgm
mode: trinary
resolution: 0.05
origin: [-12.5, -8.0, 0.0]
negate: 0
occupied_thresh: 0.65
free_thresh: 0.25
```

The `origin` is the pose of the lower-left pixel in the map frame, and the `resolution` is meters per pixel. A wrong origin or resolution shifts or scales the entire map relative to the world.

Map lifecycle practices:

- **Version maps** together with the robot description, sensor configuration and environment revision.
- **Store metadata**: creation date, sensor setup, SLAM version and parameters, site and floor.
- **Validate before deploying**: inspect for double walls, drift, warped geometry and holes, and compare against floor plans or survey measurements where available.
- **Separate the SLAM map from the navigation map**: the raw SLAM result is often cleaned (artifacts removed, keepout zones added, unknown space filled) before use as a static layer.
- **Support multi-floor and multi-site** operation with explicit map identifiers and a switching procedure that resets the estimator and the initial pose.

---

### Localization on a Known Map

#### Initial Pose

Local scan matching cannot recover from an arbitrary starting pose, so a pose initialization procedure is part of the integration:

| Method | Description | Trade-off |
| --- | --- | --- |
| Operator-provided pose | Click in a visualization tool or call a service | Reliable, needs a human |
| Known dock or start position | Start every run from a surveyed location | Simple, restricts operation |
| Global localization | Spread particles over the free space (AMCL) or search across the map | Automatic, may converge to the wrong place in symmetric environments |
| Fiducial or landmark initialization | Observe a known tag to set the pose | Accurate where tags exist |
| Last saved pose | Resume from the pose at shutdown | Fast, wrong if the robot was moved while off |

**Example**

Publishing an initial pose estimate for AMCL from Python:

```python
import rclpy
from rclpy.node import Node
from geometry_msgs.msg import PoseWithCovarianceStamped


class InitialPosePublisher(Node):
    def __init__(self, x, y, yaw_quat_z, yaw_quat_w):
        super().__init__("initial_pose_publisher")
        self.pub = self.create_publisher(PoseWithCovarianceStamped, "/initialpose", 1)
        msg = PoseWithCovarianceStamped()
        msg.header.frame_id = "map"
        msg.header.stamp = self.get_clock().now().to_msg()
        msg.pose.pose.position.x = x
        msg.pose.pose.position.y = y
        msg.pose.pose.orientation.z = yaw_quat_z
        msg.pose.pose.orientation.w = yaw_quat_w
        cov = [0.0] * 36
        cov[0] = cov[7] = 0.25      # x, y variance (m^2)
        cov[35] = 0.07              # yaw variance (rad^2)
        msg.pose.covariance = cov
        self.pub.publish(msg)


def main():
    rclpy.init()
    node = InitialPosePublisher(1.0, 2.0, 0.0, 1.0)
    rclpy.spin_once(node, timeout_sec=1.0)
    node.destroy_node()
    rclpy.shutdown()


if __name__ == "__main__":
    main()
```

The covariance tells the filter how much to trust the initial estimate, and a covariance that is too small makes recovery from a wrong guess slow.

#### AMCL Configuration

**Example**

AMCL parameters illustrating the main integration decisions (keys vary by release):

```yaml
amcl:
  ros__parameters:
    use_sim_time: false
    base_frame_id: "base_link"
    odom_frame_id: "odom"
    global_frame_id: "map"
    scan_topic: scan
    robot_model_type: "nav2_amcl::DifferentialMotionModel"
    laser_model_type: "likelihood_field"
    min_particles: 500
    max_particles: 2000
    pf_err: 0.05
    pf_z: 0.99
    alpha1: 0.2
    alpha2: 0.2
    alpha3: 0.2
    alpha4: 0.2
    laser_max_range: 20.0
    update_min_d: 0.25
    update_min_a: 0.2
    resample_interval: 1
    tf_broadcast: true
    transform_tolerance: 1.0
    set_initial_pose: false
    always_reset_initial_pose: false
```

The `alpha` parameters are motion-model noise terms for rotation and translation. Their values encode how much the odometry is trusted, and mismatching them to the real platform is a frequent cause of particle spread problems. `update_min_d` and `update_min_a` throttle updates by distance and angle moved, which saves compute but delays correction.

#### Relocalization and the Kidnapped-Robot Problem

A robot that is picked up and moved, or whose estimate has diverged, must detect that and recover:

- **Detection**: persistent low match score, high covariance, large disagreement with odometry, or no scan-to-map consistency.
- **Recovery**: inflate the filter uncertainty (particle injection, as in augmented MCL), trigger global localization, or request a new initial pose.
- **Constraint**: while lost, navigation should stop or slow, because a goal in `map` has no meaning without a trustworthy `map` frame.

---

### SLAM Front End and Back End

| Component | Function | Examples |
| --- | --- | --- |
| **Front end** | Turns raw sensor data into constraints | Scan matching, feature tracking, place recognition |
| **Back end** | Optimizes the graph of constraints | Ceres, g2o, GTSAM, SPA |
| **Loop-closure detection** | Finds revisits and proposes constraints | Scan-context descriptors, bag-of-words (visual), branch-and-bound scan matching |
| **Outlier handling** | Rejects bad constraints | Robust kernels, switchable constraints, consistency checks (for example pairwise consistency) |
| **Map builder** | Produces a map product from optimized poses | Occupancy grid rendering, point cloud accumulation, mesh generation |

Robust cost functions reduce the influence of outlier constraints. A Huber kernel, for example, replaces the quadratic cost with a linear one beyond a threshold $\delta$:

$$\rho(r) = \begin{cases} \tfrac{1}{2} r^2 & |r| \le \delta \\ \delta\bigl(|r| - \tfrac{1}{2}\delta\bigr) & |r| > \delta \end{cases}$$

#### SLAM Toolbox Configuration

**Example**

An `online_async` mapping configuration (keys follow SLAM Toolbox's documented parameters and vary by release):

```yaml
slam_toolbox:
  ros__parameters:
    odom_frame: odom
    map_frame: map
    base_frame: base_link
    scan_topic: /scan
    mode: mapping          # or "localization"

    resolution: 0.05
    max_laser_range: 20.0
    minimum_time_interval: 0.5
    transform_timeout: 0.2
    tf_buffer_duration: 30.0
    map_update_interval: 5.0

    do_loop_closing: true
    loop_search_maximum_distance: 3.0
    loop_match_minimum_chain_size: 10
    loop_match_minimum_response_coarse: 0.35
    loop_match_minimum_response_fine: 0.45

    minimum_travel_distance: 0.2
    minimum_travel_heading: 0.2
    scan_buffer_size: 10
    link_match_minimum_response_fine: 0.1
```

The loop-closure response thresholds trade recall against false positives. Lower values find more closures and risk accepting wrong ones, and in repetitive environments (identical corridors or shelving rows) a wrong closure can fold the map.

#### Saving and Loading Maps

```bash
# Save an occupancy grid with the Nav2 map saver
ros2 run nav2_map_server map_saver_cli -f ~/maps/warehouse_floor1

# SLAM Toolbox exposes services for serialized pose-graph maps
ros2 service call /slam_toolbox/serialize_map \
  slam_toolbox/srv/SerializePoseGraph "{filename: '/home/robot/maps/warehouse_floor1'}"
```

Command names, service names and message types vary by version, so confirm them with `ros2 service list` and `ros2 interface show` on your system.

---

### Calibration

Localization quality is bounded by calibration quality.

| Calibration | What it determines | Consequence of error |
| --- | --- | --- |
| Wheel odometry (radius, track width) | Scale and rotation of dead reckoning | Systematic drift, mismatched map scale |
| IMU intrinsics (bias, scale, axes) | Rate and acceleration accuracy | Heading drift, gravity leakage |
| Sensor-to-body extrinsics | Where each sensor sits on the robot | Misaligned scans, ghost obstacles, drift |
| LiDAR-IMU extrinsics and time offset | Tightly coupled fusion accuracy | Smeared maps during rotation |
| Camera intrinsics and distortion | Image geometry | Scale and pose errors in visual methods |
| Camera-IMU extrinsics and time offset | Visual-inertial consistency | Divergence in aggressive motion |
| Multi-LiDAR extrinsics | Consistent merged cloud | Doubled structures |

A practical check for planar LiDAR extrinsics is to drive a pure rotation in place in a known corridor and verify that walls in the accumulated map do not smear or double. For odometry, drive a closed loop of known size and measure the end-point error and the heading error. Treat calibration as a versioned artifact, stored with the robot description, and re-verify after any mechanical change.

---

### Health Monitoring and Degraded Operation

Estimators fail quietly. A navigation system that trusts every pose will act on bad ones, so integration should extract health signals and use them.

| Signal | Source | Interpretation |
| --- | --- | --- |
| Pose covariance | Estimator output | Growing uncertainty, especially in a direction (corridor) |
| Particle spread or effective sample size | Particle filter | A spread cloud indicates ambiguity or loss |
| Scan-match score or fitness | Scan matcher | Low scores indicate mismatch with the map |
| Fraction of matched points | Registration | A drop signals environment change or occlusion |
| `map` to `odom` jump size and rate | TF | Frequent large jumps indicate instability |
| Odometry versus localization disagreement | Comparison | Slip, kidnapping, or localization error |
| Message rates and age | Topic statistics | Sensor dropouts, latency |
| Compute time per update | Node diagnostics | Overload causing dropped data |
| Degeneracy indicators | Eigenvalues of the registration Hessian | Directions that are unconstrained (corridors, open fields) |

The last indicator is valuable. In scan matching, the Hessian of the cost with respect to the pose, $H = J^\top J$, has eigenvalues that measure how well each pose direction is constrained:

$$\lambda_{min}(H) < \tau \ \Rightarrow \ \text{the direction of the corresponding eigenvector is degenerate}$$

In a long straight corridor, the along-corridor translation is degenerate, so the estimate drifts in that direction while remaining confident across it. A system that detects this can down-weight the matcher in that direction, rely more on odometry or the IMU, or use other sensing.

#### Health State Machine

```mermaid
stateDiagram-v2
    [*] --> Initializing
    Initializing --> Nominal: converged
    Nominal --> Degraded: covariance or score threshold crossed
    Degraded --> Nominal: recovered for hold time
    Degraded --> Lost: persistent failure or large jump
    Lost --> Recovering: relocalization started
    Recovering --> Nominal: converged
    Recovering --> Failed: timeout
    Failed --> Initializing: operator reset
    Nominal --> Failed: estimator node died
```

| State | Navigation behavior |
| --- | --- |
| Nominal | Normal operation |
| Degraded | Reduce speed, widen margins, avoid precision tasks, alert |
| Lost | Stop (or hold), do not accept new goals in `map`, start recovery |
| Recovering | Controlled motion only if safe, or wait for operator |
| Failed | Remain stopped, alert operator |

**Example**

A health aggregator combining several signals into a discrete state with hysteresis, so it does not flap:

```python
from dataclasses import dataclass
from enum import Enum
import time

class Health(Enum):
    NOMINAL = 0
    DEGRADED = 1
    LOST = 2

@dataclass
class Thresholds:
    cov_xy_degraded: float = 0.15      # m^2
    cov_xy_lost: float = 0.80
    score_degraded: float = 0.45
    score_lost: float = 0.20
    recover_hold_s: float = 3.0

class LocalizationHealth:
    def __init__(self, th: Thresholds = Thresholds()):
        self.th = th
        self.state = Health.NOMINAL
        self._good_since = None

    def update(self, cov_xy: float, match_score: float, now: float | None = None) -> Health:
        now = time.monotonic() if now is None else now
        if cov_xy > self.th.cov_xy_lost or match_score < self.th.score_lost:
            candidate = Health.LOST
        elif cov_xy > self.th.cov_xy_degraded or match_score < self.th.score_degraded:
            candidate = Health.DEGRADED
        else:
            candidate = Health.NOMINAL

        if candidate.value > self.state.value:          # worsening: apply immediately
            self.state, self._good_since = candidate, None
        elif candidate.value < self.state.value:        # improving: require a hold time
            if self._good_since is None:
                self._good_since = now
            elif now - self._good_since >= self.th.recover_hold_s:
                self.state, self._good_since = candidate, None
        else:
            self._good_since = None
        return self.state
```

The thresholds above are illustrative. Real values should come from logged data of the actual robot in its environment.

---

### Deployment Patterns

| Pattern | Description | Notes |
| --- | --- | --- |
| **Single computer** | All nodes on the robot | Simplest, compute-limited |
| **Robot plus edge server** | Heavy SLAM or loop closure offloaded | Network latency and loss must not break safety-relevant localization |
| **Offline mapping, online localization** | Build maps from recordings on a workstation, deploy a static map to the robot | Common in production, repeatable and reviewable maps |
| **Fleet-shared map** | Central map service distributes versioned maps | Needs map version negotiation and rollback |
| **Multi-session mapping** | Merge maps from several runs | Needs a robust data association and optional global optimization |
| **Containerized deployment** | Estimator and drivers in containers | Needs device and real-time scheduling configuration |

#### Compute and Process Layout

- Run drivers and the odometry fusion with predictable scheduling, since their latency feeds everything downstream.
- Use intra-process communication or composable nodes for high-bandwidth data (point clouds), to avoid serialization and copies.
- Set message QoS deliberately: best-effort with small depth for high-rate sensor streams, reliable for maps and low-rate configuration.
- Keep the heavy mapping back end off the control-critical thread, and make sure that a slow optimization step cannot delay the publication of the `map` to `odom` transform.

**Example**

A launch file wiring fusion, localization and map serving for a robot in localization mode (package and executable names vary by distribution):

```python
from launch import LaunchDescription
from launch_ros.actions import Node, LifecycleNode
from launch.actions import EmitEvent, RegisterEventHandler
from launch.events import matches_action
from launch_ros.events.lifecycle import ChangeState
from launch_ros.event_handlers import OnStateTransition
from lifecycle_msgs.msg import Transition


def generate_launch_description():
    ekf = Node(
        package="robot_localization", executable="ekf_node", name="ekf_filter_node",
        parameters=["config/ekf.yaml"], output="screen")

    map_server = LifecycleNode(
        package="nav2_map_server", executable="map_server", name="map_server",
        namespace="", parameters=[{"yaml_filename": "maps/warehouse_floor1.yaml"}],
        output="screen")

    amcl = LifecycleNode(
        package="nav2_amcl", executable="amcl", name="amcl",
        namespace="", parameters=["config/amcl.yaml"], output="screen")

    lifecycle_mgr = Node(
        package="nav2_lifecycle_manager", executable="lifecycle_manager",
        name="lifecycle_manager_localization", output="screen",
        parameters=[{"autostart": True, "node_names": ["map_server", "amcl"]}])

    return LaunchDescription([ekf, map_server, amcl, lifecycle_mgr])
```

Bringing the fusion node up first ensures the `odom` to `base_link` transform exists before the localizer starts requesting it.

---

### Testing and Evaluation

#### Metrics

For a trajectory estimate $\hat x_i$ and ground truth $x_i$ at matched times, the common accuracy metrics are:

**Absolute trajectory error (ATE)**, after rigid alignment $S$ of the estimate to the ground truth:

$$ATE_{RMSE} = \sqrt{\frac{1}{N}\sum_{i=1}^{N} \bigl\lVert \operatorname{trans}\bigl(x_i^{-1}\,S\,\hat x_i\bigr) \bigr\rVert^2}$$

**Relative pose error (RPE)** over a fixed interval $\Delta$, which measures local drift:

$$RPE_{RMSE} = \sqrt{\frac{1}{M}\sum_{i=1}^{M} \bigl\lVert \operatorname{trans}\bigl((x_i^{-1} x_{i+\Delta})^{-1}(\hat x_i^{-1} \hat x_{i+\Delta})\bigr) \bigr\rVert^2}$$

ATE reflects global consistency, and RPE reflects local accuracy. Both depend on the ground truth quality, which for indoor robots may come from motion capture, a total station, surveyed fiducials or a high-accuracy reference system.

Additional metrics for integrated systems:

| Metric | Why it matters |
| --- | --- |
| Time to converge after initialization | Startup behavior |
| Relocalization success rate and time | Robustness to kidnapping |
| Map consistency (wall thickness, loop closure error, comparison with survey) | Map quality |
| Compute load and per-update latency | Real-time margin |
| Frequency of `map` to `odom` jumps | Stability perceived by navigation |
| Covariance consistency (NEES) | Whether stated uncertainty matches actual error |
| Failure rate per kilometer or per hour | Reliability in operation |

Normalized estimation error squared checks whether the reported covariance is honest:

$$NEES_k = (x_k - \hat x_k)^\top P_k^{-1} (x_k - \hat x_k)$$

Averaged over time, $NEES$ should be close to the state dimension for a consistent estimator. Values far above that mean the filter is overconfident, which is dangerous for supervision that relies on covariance.

#### Test Strategy

| Level | Technique |
| --- | --- |
| Unit | Scan matcher on synthetic scans, transform math, health-state logic |
| Component | Estimator replayed from recorded data with a known trajectory |
| Integration | Full stack in simulation with scripted missions, assertions on pose error |
| Dataset replay | Public datasets and project-specific recordings, run in CI with metric thresholds |
| Fault injection | Drop sensor messages, add time offsets, corrupt covariance, kidnap the robot in simulation, kill nodes |
| Long-duration runs | Memory growth, map growth, timing degradation, drift |
| Environment variation | Moved furniture, people, lighting, seasonal change |
| Hardware validation | Staged runs at low speed with safety supervision, compared against reference |

**Example**

Evaluating a recorded trajectory against ground truth with a small ATE implementation (assumes time-matched, N-by-3 position arrays, and uses a closed-form rigid alignment):

```python
import numpy as np

def umeyama_align(est: np.ndarray, gt: np.ndarray):
    """Rigid (rotation + translation) alignment of est onto gt, no scale."""
    mu_e, mu_g = est.mean(axis=0), gt.mean(axis=0)
    E, G = est - mu_e, gt - mu_g
    U, _, Vt = np.linalg.svd(E.T @ G)
    D = np.diag([1.0] * (est.shape[1] - 1) + [np.sign(np.linalg.det(Vt.T @ U.T))])
    R = Vt.T @ D @ U.T
    t = mu_g - R @ mu_e
    return R, t

def ate_rmse(est: np.ndarray, gt: np.ndarray) -> float:
    R, t = umeyama_align(est, gt)
    aligned = (R @ est.T).T + t
    err = np.linalg.norm(aligned - gt, axis=1)
    return float(np.sqrt(np.mean(err ** 2)))

gt = np.array([[0, 0, 0], [1, 0, 0], [2, 0, 0], [3, 0, 0]], dtype=float)
est = gt + np.array([[0, 0, 0], [0.02, 0.01, 0], [0.03, -0.02, 0], [0.05, 0.02, 0]])
print(f"ATE RMSE: {ate_rmse(est, gt):.4f} m")
```

**Output**

```text
ATE RMSE: 0.0182 m
```

The exact value depends on the data. Remember that ATE after alignment hides a constant global offset, so if absolute map-frame accuracy matters (for example for docking in a surveyed location), evaluate without alignment against surveyed ground truth.

---

### Common Failure Modes

| Symptom | Likely cause |
| --- | --- |
| Map shows doubled walls | Drift without loop closure, poor odometry, wrong extrinsics, or a time offset between scan and odometry |
| Map is smeared during turns | Time sync error, missing deskewing, or inaccurate rotation estimate |
| Loop closure folds the map | False positive in a repetitive environment, thresholds too permissive |
| Localization diverges in a corridor | Degenerate geometry, scan matcher dominating odometry along the corridor axis |
| Pose jumps repeatedly | Map does not match the environment, particle count too low, motion-model noise too small, or competing publishers of a transform |
| `map` to `odom` not found | Localization not active, not initialized, or lifecycle transition not completed |
| "Extrapolation into the future" errors | Estimator publishes with a stale stamp, clock mismatch, or transform tolerance too small |
| Robot drifts when stationary | IMU bias, wheel odometry integrating noise, or fusion fusing absolute pose from a drifting source |
| AMCL converges to a mirrored location | Symmetric environment, global localization without disambiguating information |
| Good in simulation, poor on hardware | Unmodeled latency, sensor noise, reflective surfaces, dynamic obstacles |
| Slow degradation over hours | Map growth in lifelong mode, memory leaks, accumulated drift, environment change |
| SLAM node falls behind | Insufficient compute, too-high scan rate or resolution, blocking back-end optimization |
| Localization fine but navigation fails | Costmap, footprint or controller issues, not an estimation problem |
| Estimator works until a restart, then fails | Initial pose not restored, map version mismatch, or mode flag reset |
| GNSS fusion pulls the pose off the map | Datum or frame mismatch, fix-quality not gated, covariance too optimistic |
| Wrong results after a hardware change | Calibration not updated after moving a sensor or replacing a wheel |

---

### Safety and Reliability Considerations

- **A pose estimate is a belief, not a fact.** Planning and control that act on it should consume uncertainty and health signals, and should degrade conservatively when confidence drops.
- **Localization failure is a safety-relevant event.** A robot that believes it is somewhere it is not may drive into restricted areas. Geofencing, keepout zones and local obstacle avoidance that do not depend on the global pose provide independent protection.
- **Independent safety functions remain required.** Software localization does not replace certified emergency stops, safety-rated sensors or speed-and-separation monitoring when people or equipment are at risk.
- **Treat maps as controlled artifacts.** A corrupted or outdated map can mislead localization and planning, so maps should be versioned, checked and rolled back like software.
- **Plan for restart.** After a power cycle the robot may be anywhere, so the system needs a defined initialization path and should not assume the last pose.
- **Do not silently degrade.** Every fallback (odometry-only, reduced sensor set) should be visible in diagnostics and, for operations that need accuracy, should block those operations.

---

### Engineering Practices

- **Pin versions** of the ROS 2 distribution, SLAM and localization packages, and optimization libraries together, and record them with each map.
- **Record data** (sensor topics, TF, estimator outputs, diagnostics) for every field run, since replaying recordings is the main debugging tool for estimation problems.
- **Wrap estimators behind an interface** in application code, so that the mission layer depends on "pose with covariance and health" and not on a specific package.
- **Keep configuration under version control**, one parameter file per robot variant, with sensor extrinsics generated from the robot description and not copied by hand.
- **Automate map QA**: run checks for map size, resolution, origin, unknown-cell ratio and comparison against a reference before deploying.
- **Separate commissioning from production configuration**: extra logging and conservative thresholds during bring-up, the validated configuration in operation.
- **Budget the latency chain** from sensor acquisition to published transform, and verify it with timestamps on the target hardware.
- **Test the failure paths** (kidnapping, sensor loss, estimator crash) as deliberately as the nominal path.

---

**Conclusion**

Localization and SLAM integration is the work of making an estimator trustworthy inside a larger system. The algorithms (particle filters, scan matching, pose-graph optimization, tightly coupled inertial fusion) supply accuracy, and the integration supplies correctness: consistent frames and a single owner for each transform, synchronized and calibrated sensors, realistic covariances, a defined map lifecycle, explicit operating modes, and health monitoring that lets navigation react when the estimate degrades. Choosing a package matters less than validating it on the real platform and environment, measuring it with ATE, RPE and consistency metrics, and testing its failure behavior. Systems built this way keep estimation honest about its own uncertainty, keep navigation conservative when that uncertainty grows, and keep certified safety functions underneath the software stack.

**Related Topics**

- Pose-graph and factor-graph optimization with GTSAM, g2o and Ceres
- IMU preintegration and visual-inertial or LiDAR-inertial odometry
- Loop-closure detection: scan-context descriptors, bag-of-words, and robust outlier rejection
- Particle filter variants: KLD sampling, augmented MCL and kidnapped-robot recovery
- Degeneracy detection and constrained scan matching in feature-poor environments
- `robot_localization` EKF and UKF tuning and two-stage (local and global) fusion
- GNSS and RTK integration, datum handling and UTM or ENU frame conversion
- Multi-session and multi-robot SLAM, map merging and map version management
- Semantic and dynamic-object-aware SLAM
- 3D map representations: NDT maps, voxel maps, ESDF and TSDF
- Sensor calibration toolchains: camera, LiDAR-IMU and multi-sensor extrinsics
- Time synchronization: PTP, hardware triggering and offset estimation
- SLAM benchmarking: datasets, ATE and RPE evaluation tools, and NEES consistency checks
- Learned place recognition and learned feature matching for relocalization