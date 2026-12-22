## Localization and Mapping Packages (robot_localization, SLAM Toolbox)


### Overview

Mobile robots need to answer two questions continuously: *where am I?* (localization / state estimation) and *what does the world look like?* (mapping). In ROS 2, two widely used packages address complementary halves of this problem:

| Package | Role | Core algorithm | Primary output |
| --- | --- | --- | --- |
| `robot_localization` | Sensor-fusion state estimation (odometry, IMU, GPS, pose sources) | Extended Kalman Filter (`ekf_node`) and Unscented Kalman Filter (`ukf_node`) | `nav_msgs/Odometry` on `odometry/filtered`, plus a TF transform |
| `navsat_transform_node` (part of `robot_localization`) | Converts GPS fixes into a robot-local odometry frame | Geodetic to UTM to local-frame transform | `odometry/gps`, optionally `gps/filtered` |
| SLAM Toolbox (`slam_toolbox`) | 2D LiDAR graph-based SLAM, map serialization, lifelong mapping, localization against saved maps | Karto-style scan matching + sparse pose-graph optimization (Ceres by default) | `nav_msgs/OccupancyGrid` on `map`, TF `map` to `odom` |

These packages are designed to be composed. A typical ground robot uses `robot_localization` to produce a smooth, continuous `odom` to `base_link` transform from wheel odometry and IMU, and SLAM Toolbox consumes that transform plus LiDAR scans to produce the `map` to `odom` correction and the occupancy grid. The Nav2 navigation stack then consumes both.

**Key Points**

- `robot_localization` estimates a 15-dimensional state (position, orientation, linear velocity, angular velocity, linear acceleration) and fuses any number of `Odometry`, `PoseWithCovarianceStamped`, `TwistWithCovarianceStamped`, and `Imu` inputs.
- SLAM Toolbox is a 2D, LiDAR-centric SLAM system; it expects a `sensor_msgs/LaserScan` and a valid `odom` to `base_link` transform.
- Exactly one node may publish each TF transform edge. Most integration bugs come from two sources publishing the same edge (for example `map` to `odom`).
- Parameter names, defaults, launch file names, and lifecycle behavior vary across ROS 2 distributions (Foxy, Galactic, Humble, Iron, Jazzy, Rolling). Verify against the installed version.

### Coordinate Frames and Responsibilities (REP 105)

REP 105 defines the standard mobile-robot frames:

- `map`: world-fixed, globally consistent, may jump discontinuously when corrections (loop closures, GPS) are applied.
- `odom`: world-fixed, continuous and smooth (no jumps) but drifts over time.
- `base_link`: rigidly attached to the robot body.
- Sensor frames (`laser`, `imu_link`, `gps_link`, `camera_optical_frame`): fixed transforms from `base_link` published by `robot_state_publisher` or `static_transform_publisher`.

The transform tree is a tree: each child has exactly one parent. Responsibilities are:

| Transform | Typical publisher | Notes |
| --- | --- | --- |
| `odom` to `base_link` | Wheel odometry driver **or** `robot_localization` local EKF | Must be continuous; the EKF output is generally smoother than raw wheel odometry |
| `map` to `odom` | SLAM Toolbox (mapping or localization mode), AMCL, **or** a global `robot_localization` EKF with GPS | Only one of these at a time |
| `base_link` to sensors | `robot_state_publisher` (URDF) | Static |

(svg_diagram) TF tree and publishers:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 400" width="900" height="400" font-family="Helvetica, Arial, sans-serif" font-size="13">
<title>TF Tree and Transform Publishers (svg_diagram)</title>
<text x="450" y="24" text-anchor="middle" font-size="16" font-weight="bold">TF Tree and Transform Publishers (svg_diagram)</text>
<rect x="60" y="70" width="110" height="44" rx="8" fill="#e8f0fe" stroke="#1a56db" />
<text x="115" y="97" text-anchor="middle">map</text>
<rect x="60" y="170" width="110" height="44" rx="8" fill="#e8f0fe" stroke="#1a56db" />
<text x="115" y="197" text-anchor="middle">odom</text>
<rect x="60" y="270" width="110" height="44" rx="8" fill="#e8f0fe" stroke="#1a56db" />
<text x="115" y="297" text-anchor="middle">base_link</text>
<rect x="330" y="230" width="110" height="40" rx="8" fill="#f1f5f9" stroke="#475569" />
<text x="385" y="255" text-anchor="middle">laser</text>
<rect x="330" y="285" width="110" height="40" rx="8" fill="#f1f5f9" stroke="#475569" />
<text x="385" y="310" text-anchor="middle">imu_link</text>
<rect x="330" y="340" width="110" height="40" rx="8" fill="#f1f5f9" stroke="#475569" />
<text x="385" y="365" text-anchor="middle">gps_link</text>
<line x1="115" y1="114" x2="115" y2="168" stroke="#333" stroke-width="1.5" marker-end="url(#a2)" />
<line x1="115" y1="214" x2="115" y2="268" stroke="#333" stroke-width="1.5" marker-end="url(#a2)" />
<line x1="170" y1="292" x2="328" y2="252" stroke="#333" stroke-width="1.5" marker-end="url(#a2)" />
<line x1="170" y1="296" x2="328" y2="305" stroke="#333" stroke-width="1.5" marker-end="url(#a2)" />
<line x1="170" y1="302" x2="328" y2="358" stroke="#333" stroke-width="1.5" marker-end="url(#a2)" />
<rect x="520" y="62" width="340" height="60" rx="8" fill="#fff4e5" stroke="#c2410c" />
<text x="690" y="84" text-anchor="middle">map to odom</text>
<text x="690" y="104" text-anchor="middle" font-size="11">SLAM Toolbox OR AMCL OR global EKF (choose one)</text>
<rect x="520" y="162" width="340" height="60" rx="8" fill="#e6f7ec" stroke="#15803d" />
<text x="690" y="184" text-anchor="middle">odom to base_link</text>
<text x="690" y="204" text-anchor="middle" font-size="11">robot_localization local EKF (or wheel odometry driver)</text>
<rect x="520" y="262" width="340" height="60" rx="8" fill="#f3e8ff" stroke="#7e22ce" />
<text x="690" y="284" text-anchor="middle">base_link to sensor frames</text>
<text x="690" y="304" text-anchor="middle" font-size="11">robot_state_publisher (URDF) / static transforms</text>
<line x1="520" y1="92" x2="175" y2="92" stroke="#c2410c" stroke-width="1" stroke-dasharray="5,4" />
<line x1="520" y1="192" x2="175" y2="192" stroke="#15803d" stroke-width="1" stroke-dasharray="5,4" />
<line x1="520" y1="292" x2="445" y2="292" stroke="#7e22ce" stroke-width="1" stroke-dasharray="5,4" />
</svg>

### Mathematical Foundations

#### Extended Kalman Filter (EKF)

`robot_localization` tracks the state vector

$$\mathbf{x} = [x,\; y,\; z,\; \phi,\; \theta,\; \psi,\; \dot{x},\; \dot{y},\; \dot{z},\; \dot{\phi},\; \dot{\theta},\; \dot{\psi},\; \ddot{x},\; \ddot{y},\; \ddot{z}]^\top$$

where $(x, y, z)$ is position, $(\phi, \theta, \psi)$ is roll, pitch, yaw, followed by the corresponding linear/angular velocities and linear accelerations, all expressed with respect to the world frame (positions, orientation) or body frame (velocities, accelerations), following the package's documented conventions.

**Prediction** with a nonlinear motion model $f$ (a 3D kinematic model in `robot_localization`):

$$\hat{\mathbf{x}}_{k|k-1} = f(\hat{\mathbf{x}}_{k-1|k-1}), \qquad
\mathbf{P}_{k|k-1} = \mathbf{F}_k \mathbf{P}_{k-1|k-1} \mathbf{F}_k^\top + \mathbf{Q}$$

where $\mathbf{F}_k = \partial f / \partial \mathbf{x}$ is the Jacobian and $\mathbf{Q}$ is the process noise covariance (the `process_noise_covariance` parameter).

**Update** with measurement $\mathbf{z}_k$, measurement model $h$, and measurement covariance $\mathbf{R}$ (taken from the message's covariance field):

$$\mathbf{y}_k = \mathbf{z}_k - h(\hat{\mathbf{x}}_{k|k-1}), \qquad
\mathbf{S}_k = \mathbf{H}_k \mathbf{P}_{k|k-1} \mathbf{H}_k^\top + \mathbf{R}$$



$$\mathbf{K}_k = \mathbf{P}_{k|k-1} \mathbf{H}_k^\top \mathbf{S}_k^{-1}, \qquad
\hat{\mathbf{x}}_{k|k} = \hat{\mathbf{x}}_{k|k-1} + \mathbf{K}_k \mathbf{y}_k, \qquad
\mathbf{P}_{k|k} = (\mathbf{I} - \mathbf{K}_k \mathbf{H}_k)\mathbf{P}_{k|k-1}$$

In `robot_localization`, the per-sensor configuration matrix (`*_config`) selects which state components a sensor contributes, i.e., it selects the rows of $h$ and $\mathbf{H}$. Unselected variables are ignored.

**Outlier gating** uses the Mahalanobis distance:

$$d^2 = \mathbf{y}_k^\top \mathbf{S}_k^{-1} \mathbf{y}_k$$

A measurement is rejected if $d$ exceeds the configured threshold (the `*_pose_rejection_threshold` and `*_twist_rejection_threshold` parameters).

The UKF (`ukf_node`) replaces the Jacobian linearization with sigma-point propagation; it avoids computing Jacobians at the cost of more computation per step.

#### Frame Composition

SLAM or a global estimator provides the pose of the robot in the map frame, ${}^{map}T_{base}$, and the local estimator provides ${}^{odom}T_{base}$. The published correction is:

$${}^{map}T_{odom} = {}^{map}T_{base} \, \left({}^{odom}T_{base}\right)^{-1}$$

This is why `map` to `odom` can jump while `odom` to `base_link` stays smooth.

#### Graph-Based SLAM

SLAM Toolbox builds a pose graph: nodes are robot poses $\mathbf{x}_i$ at keyframes (scans), edges are relative-pose constraints $\hat{\mathbf{z}}_{ij}$ from odometry, scan matching, and loop closures. Optimization solves

$$\mathbf{x}^* = \arg\min_{\mathbf{x}} \sum_{(i,j)} \mathbf{e}_{ij}(\mathbf{x}_i, \mathbf{x}_j)^\top \, \boldsymbol{\Omega}_{ij} \, \mathbf{e}_{ij}(\mathbf{x}_i, \mathbf{x}_j)$$

with SE(2) residual

$$\mathbf{e}_{ij} = \begin{bmatrix} R_i^\top (\mathbf{t}_j - \mathbf{t}_i) - \hat{\mathbf{t}}_{ij} \\ \operatorname{wrap}(\theta_j - \theta_i - \hat{\theta}_{ij}) \end{bmatrix}$$

and information matrix $\boldsymbol{\Omega}_{ij}$ (inverse covariance). Ceres Solver performs the nonlinear least-squares optimization in the default configuration.

#### Occupancy Grid Update

Each map cell stores log-odds of being occupied:

$$l(m_c \mid z_{1:t}) = l(m_c \mid z_{1:t-1}) + \log\frac{p(m_c \mid z_t)}{1 - p(m_c \mid z_t)} - l_0$$

Cells along a beam are updated as free; the cell at the beam endpoint is updated as occupied. The resulting grid is published as `nav_msgs/msg/OccupancyGrid` with values $-1$ (unknown), $0$ to $100$ (occupancy probability).

### robot_localization

#### Installation

```bash
sudo apt install ros-<distro>-robot-localization
```

#### Nodes and Interfaces

| Node | Purpose | Key inputs | Key outputs |
| --- | --- | --- | --- |
| `ekf_node` | EKF fusion | `odomN` (`nav_msgs/Odometry`), `poseN` (`geometry_msgs/PoseWithCovarianceStamped`), `twistN` (`geometry_msgs/TwistWithCovarianceStamped`), `imuN` (`sensor_msgs/Imu`) | `odometry/filtered`, optionally `accel/filtered`, TF |
| `ukf_node` | UKF fusion (same interface) | same | same |
| `navsat_transform_node` | GPS to local odometry | `imu` (with absolute orientation), `gps/fix` (`sensor_msgs/NavSatFix`), `odometry/filtered` | `odometry/gps`, optional `gps/filtered`, optional UTM TF |
| `se_node` | Name used for the shared filter base class in documentation | n/a | n/a |

Services on the filter nodes include `set_pose` (reset/initialize state), `toggle` (enable/disable), and `enable` (re-enable after disabling); exact availability depends on version.

#### Sensor Configuration Matrix

Each input has a 15-element boolean array in this fixed order:

```text
[ x,    y,    z,
  roll, pitch, yaw,
  vx,   vy,   vz,
  vroll, vpitch, vyaw,
  ax,   ay,   az ]
```

Selecting a field means "fuse this variable from this sensor". Principles for choosing:

- Wheel odometry: fuse velocities (`vx`, `vyaw`) rather than integrated positions, to reduce double counting of drift.
- IMU: fuse orientation (`yaw` if a magnetometer or fused-orientation IMU is reliable), angular velocity (`vyaw`, and roll/pitch rates if 3D), and optionally linear acceleration. Enable `imuN_remove_gravitational_acceleration` when the IMU reports raw acceleration including gravity.
- GPS-derived odometry (`odometry/gps`): fuse `x`, `y` (and `z` if altitude is trusted).
- Do not fuse the same physical information through two paths (for example a pose and the velocity derived from differencing that same pose).

#### Per-Input Options

| Parameter pattern | Meaning |
| --- | --- |
| `odomN`, `poseN`, `twistN`, `imuN` | Topic name for input N |
| `*N_config` | 15-element boolean selection matrix |
| `*N_queue_size` | Subscriber queue depth |
| `*N_nodelay` | Enable TCP no-delay on the transport (ROS 1 heritage; relevance varies in ROS 2) |
| `*N_differential` | Differentiate pose data and fuse as velocities (reduces effect of absolute offsets) |
| `*N_relative` | Treat the first measurement as the origin and fuse relative to it |
| `*N_pose_rejection_threshold`, `*N_twist_rejection_threshold` | Mahalanobis gating thresholds |
| `imuN_remove_gravitational_acceleration` | Subtract gravity from linear acceleration using orientation |

#### Global Options

| Parameter | Meaning |
| --- | --- |
| `frequency` | Filter output rate in Hz (the filter publishes at this rate even without new data, by predicting) |
| `sensor_timeout` | Time without data after which the filter continues prediction only |
| `two_d_mode` | Constrain $z$, roll, pitch, and their derivatives to zero (planar robots) |
| `publish_tf` | Whether the node publishes the world to base TF transform |
| `publish_acceleration` | Publish `accel/filtered` |
| `map_frame`, `odom_frame`, `base_link_frame`, `base_link_output_frame` | Frame names |
| `world_frame` | The frame in which the filter's output is expressed: `odom` (local filter) or `map` (global filter) |
| `transform_time_offset`, `transform_timeout` | Future-dating and lookup timeout for TF |
| `print_diagnostics`, `debug`, `debug_out_file` | Diagnostics and debugging |
| `process_noise_covariance` | 15x15 matrix $\mathbf{Q}$, row-major flat list of 225 values |
| `initial_estimate_covariance` | 15x15 matrix for $\mathbf{P}_0$ |
| `permit_corrected_publication`, `smooth_lagged_data`, `history_length` | Handling of delayed measurements (version-dependent) |
| `predict_to_current_time` | Predict forward to the current time at publication |
| `reset_on_time_jump` | Reset when simulated clock jumps backward (useful when replaying bags) |
| `use_control`, `control_config`, `acceleration_limits`, `deceleration_limits` | Optional use of commanded velocity as a control input |

#### Two-Filter Architecture

The reference architecture uses two EKF instances:

1. **Local (odom) filter**: `world_frame: odom`; fuses continuous sources (wheel odometry, IMU). Publishes `odom` to `base_link`.
2. **Global (map) filter**: `world_frame: map`; fuses the same continuous sources plus absolute sources (GPS via `navsat_transform_node`). Publishes `map` to `odom`.

If SLAM Toolbox (or AMCL) is responsible for `map` to `odom`, run **only the local filter** and omit the global one (or run the global one with `publish_tf: false` and use its odometry as an input elsewhere).

**Example: parameter file (local filter, wheel odometry + IMU)**

```yaml
ekf_filter_node_odom:
  ros__parameters:
    frequency: 30.0
    sensor_timeout: 0.1
    two_d_mode: true
    publish_tf: true
    publish_acceleration: false
    transform_time_offset: 0.0
    transform_timeout: 0.0
    print_diagnostics: true
    debug: false

    map_frame: map
    odom_frame: odom
    base_link_frame: base_link
    world_frame: odom

    # Wheel odometry: fuse planar velocities only
    odom0: wheel/odometry
    odom0_config: [false, false, false,
                   false, false, false,
                   true,  true,  false,
                   false, false, true,
                   false, false, false]
    odom0_queue_size: 10
    odom0_differential: false
    odom0_relative: false

    # IMU: fuse yaw and yaw rate (assumes the IMU provides a reliable absolute orientation)
    imu0: imu/data
    imu0_config: [false, false, false,
                  false, false, true,
                  false, false, false,
                  false, false, true,
                  false, false, false]
    imu0_queue_size: 20
    imu0_differential: false
    imu0_relative: false
    imu0_remove_gravitational_acceleration: true
```

**Example: global filter and GPS integration (when GPS provides the map frame instead of SLAM)**

```yaml
ekf_filter_node_map:
  ros__parameters:
    frequency: 30.0
    two_d_mode: true
    publish_tf: true
    map_frame: map
    odom_frame: odom
    base_link_frame: base_link
    world_frame: map

    odom0: wheel/odometry
    odom0_config: [false, false, false,
                   false, false, false,
                   true,  true,  false,
                   false, false, true,
                   false, false, false]

    odom1: odometry/gps          # produced by navsat_transform_node
    odom1_config: [true,  true,  false,
                   false, false, false,
                   false, false, false,
                   false, false, false,
                   false, false, false]
    odom1_differential: false

    imu0: imu/data
    imu0_config: [false, false, false,
                  false, false, true,
                  false, false, false,
                  false, false, true,
                  false, false, false]
    imu0_remove_gravitational_acceleration: true

navsat_transform:
  ros__parameters:
    frequency: 30.0
    delay: 3.0
    magnetic_declination_radians: 0.0   # set for the deployment site
    yaw_offset: 0.0                      # 0 if the IMU's yaw is referenced to east; pi/2 for north-referenced IMUs
    zero_altitude: true
    broadcast_cartesian_transform: false # parameter name varies by version (older: broadcast_utm_transform)
    publish_filtered_gps: true
    use_odometry_yaw: false
    wait_for_datum: false
```

**Example: launch file**

```python
import os
from ament_index_python.packages import get_package_share_directory
from launch import LaunchDescription
from launch.actions import DeclareLaunchArgument
from launch.substitutions import LaunchConfiguration
from launch_ros.actions import Node


def generate_launch_description():
    cfg = os.path.join(get_package_share_directory('my_robot_bringup'), 'config', 'localization.yaml')
    use_sim_time = LaunchConfiguration('use_sim_time')

    return LaunchDescription([
        DeclareLaunchArgument('use_sim_time', default_value='false'),

        Node(
            package='robot_localization',
            executable='ekf_node',
            name='ekf_filter_node_odom',
            output='screen',
            parameters=[cfg, {'use_sim_time': use_sim_time}],
            remappings=[('odometry/filtered', 'odometry/local')],
        ),
        # Only when GPS provides map -> odom (do NOT run alongside SLAM Toolbox publishing map -> odom)
        # Node(
        #     package='robot_localization', executable='ekf_node', name='ekf_filter_node_map',
        #     output='screen', parameters=[cfg, {'use_sim_time': use_sim_time}],
        #     remappings=[('odometry/filtered', 'odometry/global')]),
        # Node(
        #     package='robot_localization', executable='navsat_transform_node', name='navsat_transform',
        #     output='screen', parameters=[cfg, {'use_sim_time': use_sim_time}],
        #     remappings=[('imu', 'imu/data'), ('gps/fix', 'gps/fix'),
        #                 ('odometry/filtered', 'odometry/global')]),
    ])
```

**Output** (illustrative)

```text
$ ros2 topic hz /odometry/local
average rate: 30.001

$ ros2 run tf2_ros tf2_echo odom base_link
At time 1727800000.033
- Translation: [2.314, -0.402, 0.000]
- Rotation: in Quaternion [0.000, 0.000, 0.131, 0.991]
```

#### Covariance Practices

The filter weights each measurement by its covariance. Common problems:

- **Zero covariance** in an input message: the filter treats the measurement as perfectly certain; fusion may diverge or lock onto a noisy source. Ensure drivers publish realistic covariances, or override them in a relay node.
- **Overconfident wheel odometry** (small yaw covariance) can dominate an IMU; tune the diagonal terms.
- **`process_noise_covariance`** controls how quickly the filter trusts new data over its motion model; larger values make the filter more responsive and noisier. Start with the defaults and tune the variables you observe misbehaving (for example, increase the yaw-rate noise when the robot turns aggressively).
- Check consistency by comparing the filter's estimated standard deviation against observed error on recorded data.

**Example: localization health monitor (Python)**

```python
import math
import rclpy
from rclpy.node import Node
from rclpy.duration import Duration
from rclpy.time import Time
from nav_msgs.msg import Odometry
from tf2_ros import Buffer, TransformListener, TransformException


class LocalizationMonitor(Node):
    """Warns when pose uncertainty grows or the map->base_link transform goes stale."""

    def __init__(self):
        super().__init__('localization_monitor')
        self.max_xy_std = self.declare_parameter('max_xy_std', 0.5).value
        self.max_yaw_std = self.declare_parameter('max_yaw_std', 0.2).value
        self.max_tf_age = self.declare_parameter('max_tf_age_sec', 0.5).value

        self.tf_buffer = Buffer()
        self.tf_listener = TransformListener(self.tf_buffer, self)
        self.create_subscription(Odometry, 'odometry/filtered', self.on_odom, 10)
        self.create_timer(1.0, self.check_tf)

    def on_odom(self, msg: Odometry):
        cov = msg.pose.covariance            # 6x6 row-major: x=0, y=7, yaw=35
        sx = math.sqrt(max(cov[0], 0.0))
        sy = math.sqrt(max(cov[7], 0.0))
        syaw = math.sqrt(max(cov[35], 0.0))
        if max(sx, sy) > self.max_xy_std or syaw > self.max_yaw_std:
            self.get_logger().warn(
                f'High pose uncertainty: sx={sx:.2f} m sy={sy:.2f} m syaw={syaw:.2f} rad',
                throttle_duration_sec=2.0)

    def check_tf(self):
        try:
            tf = self.tf_buffer.lookup_transform('map', 'base_link', Time(),
                                                 timeout=Duration(seconds=0.1))
        except TransformException as exc:
            self.get_logger().warn(f'map->base_link unavailable: {exc}', throttle_duration_sec=2.0)
            return
        age = (self.get_clock().now() - Time.from_msg(tf.header.stamp)).nanoseconds * 1e-9
        if age > self.max_tf_age:
            self.get_logger().warn(f'map->base_link is {age:.2f} s old', throttle_duration_sec=2.0)


def main():
    rclpy.init()
    rclpy.spin(LocalizationMonitor())
    rclpy.shutdown()


if __name__ == '__main__':
    main()
```

Note: a transform looked up with `Time()` (latest available) can legitimately be older than the wall clock if the robot is stationary and a publisher only emits on change; most estimators publish at a fixed rate, but verify the behavior of the specific publisher.

### SLAM Toolbox

#### Overview and Features

SLAM Toolbox (`slam_toolbox`) provides:

- **Online mapping** from live scans in synchronous or asynchronous mode.
- **Offline mapping** from recorded data.
- **Localization mode** against a previously serialized pose graph (as an alternative to AMCL).
- **Lifelong mapping**: continue mapping from a saved pose graph and optionally remove outdated scans.
- **Serialization**: save and load the full pose graph (`.posegraph` and `.data`), not just the occupancy grid image.
- **Interactive tools**: an RViz plugin for graph inspection, manual loop closure, node manipulation, and map saving.
- **Pluggable optimization** (Ceres in the default configuration).

#### Installation

```bash
sudo apt install ros-<distro>-slam-toolbox
```

#### Operating Modes and Nodes

| Executable / launch | Behavior |
| --- | --- |
| `async_slam_toolbox_node` (`online_async_launch.py`) | Processes the most recent scan; drops scans if the node is busy; recommended for most real-time uses |
| `sync_slam_toolbox_node` (`online_sync_launch.py`) | Processes every scan in order; may lag behind real time and its queue can grow; useful when completeness matters more than latency |
| `localization_slam_toolbox_node` (`localization_launch.py`) | Localizes against a loaded pose graph without extending the map (lightweight, rolling-window matching) |
| `offline_launch.py` | Builds a map from a bag or log with maximum compute rather than real-time constraints |

[Unverified] In some distributions the SLAM Toolbox nodes are lifecycle-managed (configure/activate) and launch files expose arguments such as `autostart` and `use_lifecycle_manager`. Check the installed launch files.

#### Interfaces

**Subscriptions**: `scan` (`sensor_msgs/msg/LaserScan`), TF (`odom` to `base_link`, `base_link` to laser frame).

**Publications**: `map` (`nav_msgs/msg/OccupancyGrid`), `map_metadata`, `pose` (robot pose in `map`, with covariance), visualization markers for the pose graph, and TF `map` to `odom`.

**Services** (names may vary by version): `/slam_toolbox/save_map` (writes `.pgm` + `.yaml`), `/slam_toolbox/serialize_map` (writes `.posegraph` + `.data`), `/slam_toolbox/deserialize_map`, `/slam_toolbox/pause_new_measurements`, `/slam_toolbox/clear_queue`, `/slam_toolbox/manual_loop_closure`, and interactive-mode services.

#### Parameters

The package ships a reference configuration (`mapper_params_online_async.yaml`). Representative parameters and their meaning:

**Identity and frames**

| Parameter | Typical value | Meaning |
| --- | --- | --- |
| `odom_frame` / `map_frame` / `base_frame` | `odom` / `map` / `base_link` | Frame names |
| `scan_topic` | `/scan` | LaserScan input |
| `mode` | `mapping` or `localization` | Operating mode |
| `use_scan_matching` | `true` | Refine odometry with scan matching |
| `use_scan_barycenter` | `true` | Use scan barycenter for matching |

**Throughput and publishing**

| Parameter | Typical value | Meaning |
| --- | --- | --- |
| `throttle_scans` | `1` | Process every N-th scan |
| `transform_publish_period` | `0.02` | Period of `map` to `odom` publication (seconds); `0` disables publishing |
| `map_update_interval` | `5.0` | Seconds between occupancy grid rebuilds |
| `resolution` | `0.05` | Grid resolution (m/cell) |
| `min_laser_range`, `max_laser_range` | `0.0`, `20.0` | Beam range limits; set `max_laser_range` at or just below the sensor's reliable range |
| `minimum_time_interval` | `0.5` | Minimum time between processed scans |
| `transform_timeout`, `tf_buffer_duration` | `0.2`, `30.0` | TF lookup behavior |
| `stack_size_to_use` | `40000000` | Thread stack size needed for serialization of large graphs |

**Keyframe selection**

| Parameter | Typical value | Meaning |
| --- | --- | --- |
| `minimum_travel_distance` | `0.5` | Add a keyframe after this much translation (m) |
| `minimum_travel_heading` | `0.5` | Add a keyframe after this much rotation (rad) |
| `scan_buffer_size`, `scan_buffer_maximum_scan_distance` | `10`, `10.0` | Local scan buffer used for matching |

**Loop closure**

| Parameter | Typical value | Meaning |
| --- | --- | --- |
| `do_loop_closing` | `true` | Enable loop closure search |
| `loop_search_maximum_distance` | `3.0` | Candidate search radius (m) |
| `loop_match_minimum_chain_size` | `10` | Minimum chain length to attempt closure |
| `loop_match_maximum_variance_coarse` | `3.0` | Maximum variance for a coarse match |
| `loop_match_minimum_response_coarse`, `loop_match_minimum_response_fine` | `0.35`, `0.45` | Acceptance thresholds for coarse and fine matches |

Raising the minimum response thresholds reduces false loop closures (which can corrupt a map) at the cost of fewer closures in ambiguous environments.

**Correlation search spaces and penalties**

| Parameter | Typical value | Meaning |
| --- | --- | --- |
| `correlation_search_space_dimension` | `0.5` | Local matching window (m) |
| `correlation_search_space_resolution` | `0.01` | Resolution of the window |
| `correlation_search_space_smear_deviation` | `0.1` | Gaussian smear of the correlation grid |
| `loop_search_space_dimension` | `8.0` | Loop-closure matching window (m) |
| `distance_variance_penalty`, `angle_variance_penalty` | `0.5`, `1.0` | Penalties on deviation from the odometry prior |
| `minimum_angle_penalty`, `minimum_distance_penalty` | `0.9`, `0.5` | Lower bounds on penalties |
| `use_response_expansion` | `true` | Expand search when the response is poor |

**Solver**

| Parameter | Typical value |
| --- | --- |
| `solver_plugin` | `solver_plugins::CeresSolver` |
| `ceres_linear_solver` | `SPARSE_NORMAL_CHOLESKY` |
| `ceres_preconditioner` | `SCHUR_JACOBI` |
| `ceres_trust_strategy` | `LEVENBERG_MARQUARDT` |
| `ceres_dogleg_type` | `TRADITIONAL_DOGLEG` |
| `ceres_loss_function` | `None` |

**Example: online asynchronous mapping configuration**

```yaml
slam_toolbox:
  ros__parameters:
    # Solver
    solver_plugin: solver_plugins::CeresSolver
    ceres_linear_solver: SPARSE_NORMAL_CHOLESKY
    ceres_preconditioner: SCHUR_JACOBI
    ceres_trust_strategy: LEVENBERG_MARQUARDT
    ceres_dogleg_type: TRADITIONAL_DOGLEG
    ceres_loss_function: None

    # Frames and topics
    odom_frame: odom
    map_frame: map
    base_frame: base_link
    scan_topic: /scan
    mode: mapping

    debug_logging: false
    throttle_scans: 1
    transform_publish_period: 0.02
    map_update_interval: 5.0
    resolution: 0.05
    min_laser_range: 0.0
    max_laser_range: 12.0
    minimum_time_interval: 0.5
    transform_timeout: 0.2
    tf_buffer_duration: 30.0
    stack_size_to_use: 40000000
    enable_interactive_mode: true

    # Matching and keyframes
    use_scan_matching: true
    use_scan_barycenter: true
    minimum_travel_distance: 0.5
    minimum_travel_heading: 0.5
    scan_buffer_size: 10
    scan_buffer_maximum_scan_distance: 10.0
    link_match_minimum_response_fine: 0.1
    link_scan_maximum_distance: 1.5

    # Loop closure
    do_loop_closing: true
    loop_search_maximum_distance: 3.0
    loop_match_minimum_chain_size: 10
    loop_match_maximum_variance_coarse: 3.0
    loop_match_minimum_response_coarse: 0.35
    loop_match_minimum_response_fine: 0.45

    # Correlation
    correlation_search_space_dimension: 0.5
    correlation_search_space_resolution: 0.01
    correlation_search_space_smear_deviation: 0.1
    loop_search_space_dimension: 8.0
    loop_search_space_resolution: 0.05
    loop_search_space_smear_deviation: 0.03

    # Scan-matcher penalties
    distance_variance_penalty: 0.5
    angle_variance_penalty: 1.0
    fine_search_angle_offset: 0.00349
    coarse_search_angle_offset: 0.349
    coarse_angle_resolution: 0.0349
    minimum_angle_penalty: 0.9
    minimum_distance_penalty: 0.5
    use_response_expansion: true
```

[Unverified] Defaults and the exact parameter set change between releases; start from the `config/` files installed with the package for the target distribution and modify selectively.

**Example: launch file for mapping**

```python
import os
from ament_index_python.packages import get_package_share_directory
from launch import LaunchDescription
from launch.actions import DeclareLaunchArgument
from launch.substitutions import LaunchConfiguration
from launch_ros.actions import Node


def generate_launch_description():
    params = os.path.join(get_package_share_directory('my_robot_bringup'),
                          'config', 'slam_toolbox_online_async.yaml')
    return LaunchDescription([
        DeclareLaunchArgument('use_sim_time', default_value='false'),
        Node(
            package='slam_toolbox',
            executable='async_slam_toolbox_node',
            name='slam_toolbox',
            output='screen',
            parameters=[params, {'use_sim_time': LaunchConfiguration('use_sim_time')}],
        ),
    ])
```

Alternatively, include the stock launch file and override the parameter file:

```bash
ros2 launch slam_toolbox online_async_launch.py \
  slam_params_file:=/path/to/slam_toolbox_online_async.yaml use_sim_time:=false
```

#### Mapping Workflow

1. Verify prerequisites: `scan` topic with valid timestamps, a continuous `odom` to `base_link` transform, static transforms for the laser frame.
2. Start the localization node (`robot_localization` local EKF) and then SLAM Toolbox.
3. Drive the robot slowly with sufficient overlap, revisit areas to produce loop closures, and avoid sharp rotations in featureless corridors.
4. Inspect the graph in RViz (add the SLAM Toolbox plugin panel and the `map` display, fixed frame `map`).
5. Save results in both forms:

```bash
# Occupancy grid for Nav2 (via nav2_map_server)
ros2 run nav2_map_server map_saver_cli -f ~/maps/warehouse

# Serialized pose graph for continued mapping or localization
ros2 service call /slam_toolbox/serialize_map slam_toolbox/srv/SerializePoseGraph \
  "{filename: '/home/user/maps/warehouse_graph'}"
```

#### Localization Mode

To localize against a saved pose graph without altering it:

```yaml
slam_toolbox:
  ros__parameters:
    mode: localization
    map_file_name: /home/user/maps/warehouse_graph   # without extension
    map_start_at_dock: true                           # or map_start_pose: [x, y, theta]
    # remaining frame/matcher parameters as in mapping mode
```

```bash
ros2 launch slam_toolbox localization_launch.py \
  slam_params_file:=/path/to/slam_toolbox_localization.yaml
```

Localization mode uses the serialized graph and a rolling buffer of recent scans; it is generally lighter than full mapping. Compare it against AMCL for the deployment: AMCL (particle filter on a static occupancy grid) is a common alternative, whereas SLAM Toolbox localization can additionally continue to refine around the graph.

#### Integration with robot_localization and Nav2

Recommended composition for a differential-drive robot with a 2D LiDAR:

```mermaid
flowchart LR
    WHEEL[Wheel odometry] -->|wheel/odometry| EKF[robot_localization ekf_node, world_frame odom]
    IMU[IMU] -->|imu/data| EKF
    EKF -->|TF odom to base_link| TF[(TF tree)]
    EKF -->|odometry/local| NAV[Nav2 controllers]
    LIDAR[2D LiDAR] -->|scan| SLAM[slam_toolbox]
    TF -->|odom to base_link| SLAM
    SLAM -->|TF map to odom| TF
    SLAM -->|map OccupancyGrid| NAV
    SLAM -->|serialize and save_map| FILES[(posegraph + pgm/yaml)]
    TF --> NAV
```

Rules for a consistent system:

- One publisher per transform edge. In this layout `ekf_node` owns `odom` to `base_link` (disable the wheel driver's own TF broadcast), SLAM Toolbox owns `map` to `odom`.
- All nodes in a simulated or replay run use the same clock (`use_sim_time: true`) and a published `/clock`.
- SLAM Toolbox takes odometry only through TF; it does not subscribe to an odometry topic. Make sure the `odom` to `base_link` transform has timestamps that cover the scan timestamps (a latency or time offset causes extrapolation errors and dropped scans).
- Use consistent frame names across URDF, driver configuration, `robot_localization`, SLAM Toolbox, and Nav2.
- For Nav2, run `nav2_bringup` navigation (without its own AMCL and map server when SLAM Toolbox provides the map and `map` to `odom`). Launch file names and arguments vary between releases.

### Choosing Between Approaches

| Situation | Suggested approach | Rationale |
| --- | --- | --- |
| Indoor robot with LiDAR, no map yet | `robot_localization` (local EKF) + SLAM Toolbox mapping | Smooth odometry plus graph SLAM |
| Indoor robot, static known map | Local EKF + AMCL or SLAM Toolbox localization | Lower compute; consistent global pose |
| Outdoor robot with GPS, no LiDAR map | Local EKF + global EKF + `navsat_transform_node` | GPS supplies the absolute reference |
| Outdoor with GPS and LiDAR | Local EKF + SLAM Toolbox or global EKF (not both for `map` to `odom`); fuse SLAM pose into a filter only if carefully designed | Avoid conflicting global references |
| 3D LiDAR / visual SLAM needed | Other packages (for example RTAB-Map, LIO-based systems, Cartographer); [Inference] maintenance status and ROS 2 support vary per project | SLAM Toolbox is a 2D system |

### Evaluation and Quality Assurance

**Metrics**

- Absolute trajectory error (ATE) and relative pose error (RPE) against ground truth (motion capture, surveyed markers, RTK-GPS), computed with tools such as `evo`.
- Loop-closure consistency: visually inspect double walls, ghosting, and corridor curvature in the occupancy grid.
- Filter consistency: whether the actual error stays within the reported covariance (for example normalized estimation error squared, NEES).
- Runtime: CPU use, scan-processing latency, and dropped-scan counts (SLAM Toolbox logs warnings when its queue overflows).

**Regression testing with bags**

```bash
ros2 bag record /scan /wheel/odometry /imu/data /tf /tf_static /clock
ros2 bag play my_run --clock
ros2 launch my_robot_bringup localization_test.launch.py use_sim_time:=true
```

- Include `/tf_static` in recordings; omit `/tf` entries that your replay stack will regenerate (for example `odom` to `base_link`) to avoid duplicate publishers.
- Gate CI on numeric thresholds (final drift, ATE, maximum covariance) computed from replayed bags.
- Keep configuration files (YAML) under version control and attach the git hash and parameter file to every recorded map.

**Diagnostics commands**

```bash
ros2 run tf2_tools view_frames
ros2 run tf2_ros tf2_echo map base_link
ros2 topic echo /odometry/local --once
ros2 topic hz /scan
ros2 param dump /slam_toolbox
ros2 topic info -v /scan
```

### Common Pitfalls and Troubleshooting

| Symptom | Likely cause | Remedy |
| --- | --- | --- |
| "Could not transform" / extrapolation into the future errors | Timestamp mismatch between scan and TF, or `use_sim_time` inconsistency | Align clocks; adjust `transform_timeout`, `transform_time_offset`; check driver time stamping |
| TF tree has two parents for `odom` or `map` flickers | Two nodes publishing the same transform | Disable one publisher (`publish_tf: false`, or remove the second node) |
| EKF output diverges or jumps | Zero or tiny covariances, duplicate information fused, unit or frame errors | Inspect covariances; fuse velocities instead of positions; check IMU frame and axis conventions |
| Yaw drifts continuously | IMU orientation not fused or magnetometer issues; wheel slip in odometry | Fuse IMU yaw rate and/or absolute yaw; tune covariance; improve odometry calibration |
| Robot "flies" in z or tilts | Not in 2D mode | Set `two_d_mode: true` for planar robots |
| IMU acceleration causes forward drift | Gravity not removed or acceleration fused when not needed | Set `imu0_remove_gravitational_acceleration: true` or do not fuse acceleration |
| Map shows doubled walls | Bad odometry, wrong sensor extrinsics, scan timestamp errors, or false loop closure | Verify laser frame transform and timestamps; tighten loop-closure thresholds; drive slower |
| Map is not updated or lags | Sync mode backlog or CPU saturation | Use async mode; increase `throttle_scans` or `minimum_time_interval`; reduce `resolution` demands |
| Map rotated or offset in localization mode | Wrong initial pose or `map_start_pose` | Provide the start pose or dock-based start; verify the loaded graph file |
| Scan matching fails in long corridors | Geometric degeneracy along the corridor axis | Rely on odometry/IMU along the axis; add features or other sensors |
| GPS fusion offset by constant angle | Wrong `yaw_offset` or magnetic declination | Set these parameters for the IMU frame convention and site |
| Message filter queue full warnings | Scan arrives faster than TF is available | Check TF rate, `transform_timeout`, and QoS settings of the scan topic |

### Software Engineering Practices for Localization and Mapping

1. **Single source of truth for frames.** Define frame names in one configuration (xacro arguments or a shared YAML) and reference them from all launch files.
2. **Layered launch files.** Separate sensor drivers, state estimation, SLAM/localization, and navigation into independent launch files composed by a top-level bringup, with `use_sim_time` plumbed through all of them.
3. **Parameterize and document.** Keep YAML configurations per robot and per environment; comment non-default values with the reason and the data that justified them.
4. **Version maps with metadata.** Store the pose graph, the occupancy grid, the parameter file, the LiDAR model, and the commit hash together.
5. **Health monitoring.** Publish diagnostics (`diagnostic_updater`) for covariance, TF age, scan rate, and loop-closure counts; escalate to a safe state (reduce speed or stop) when localization confidence drops.
6. **Simulation first.** Reproduce mapping and localization in simulation (Gazebo) with realistic noise models before field trials; verify the same launch files run with `use_sim_time`.
7. **Reproducible regression datasets.** Maintain bag libraries covering typical and adversarial environments (long corridors, glass, crowds, dynamic obstacles) with automated metrics.
8. **Plan for relocalization and recovery.** Provide an interface for setting the initial pose (`set_pose`, RViz "2D Pose Estimate" for AMCL, `map_start_pose` for SLAM Toolbox) and a supervisory behavior for kidnapped-robot scenarios.

**Conclusion**

`robot_localization` and SLAM Toolbox cover complementary parts of the localization and mapping problem: Kalman-filter fusion of proprioceptive and absolute sensors for a smooth, consistent odometry estimate, and graph-based 2D LiDAR SLAM for map construction, loop closure, and map-relative localization. Correct frame ownership (one publisher per transform), realistic covariances, careful selection of fused variables, disciplined parameter management, and bag-based regression testing are the practices that determine whether these packages produce a reliable system in the field. Parameter names and behavior are version-dependent, so confirm them against the installed distribution's documentation and default configuration files.

**Related Topics**

- Nav2 localization options: AMCL configuration, map server, lifecycle management
- REP 105 and REP 103 frame and unit conventions
- `tf2` internals: buffers, time travel, static vs dynamic transforms
- IMU calibration and orientation filters (Madgwick, Complementary filter) as inputs to `robot_localization`
- GPS/RTK integration, UTM conversion, and datum handling
- Factor-graph smoothing alternatives (GTSAM, `fuse`) and pose graph optimization with Ceres/g2o
- 3D LiDAR SLAM and LiDAR-inertial odometry; visual SLAM and RTAB-Map
- Map management: map merging, multi-floor maps, semantic layers and costmap layers
- Trajectory evaluation tooling (`evo`, ATE/RPE) and benchmarking datasets
- Diagnostics, health monitoring, and safe-state behaviors for localization loss
- Simulation of sensors and noise models in Gazebo for estimator tuning