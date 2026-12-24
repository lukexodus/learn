## Gazebo and ROS 2 Integration


### Overview

Gazebo is the physics and sensor simulator most commonly paired with ROS 2. It allows robot software to run against simulated hardware: the same nodes, launch files, and message interfaces used on a real robot are exercised against simulated sensors, actuators, and worlds. This enables development without hardware, repeatable regression tests, and safe testing of failure scenarios.

Two generations exist:

| Generation | Command / package prefix | Status |
| --- | --- | --- |
| Gazebo Classic (`gazebo`, `gazebo_ros_pkgs`) | `gazebo`, `gazebo_ros_*` | Previous-generation simulator; it has reached end of life, so new projects should not start on it |
| Gazebo (formerly Ignition; `gz-sim` and related `gz-*` libraries) | `gz sim`, `ros_gz_*` | Current simulator; the subject of this document |

In the current Gazebo, simulation runs in its own process tree and communicates over its own transport layer (`gz-transport`, Protobuf messages). ROS 2 communicates over DDS. The two do not share topics automatically; the `ros_gz` packages provide the bridge and helper tools that connect them.

**Key Points**

- Gazebo and ROS 2 are loosely coupled: simulation entities, plugins (systems), and sensors publish Gazebo Transport topics, and `ros_gz_bridge` maps selected topics to ROS 2 topics and services with explicit type pairs.
- Gazebo and ROS 2 releases are paired; use the combination supported by the `ros_gz` release for the installed ROS 2 distribution rather than mixing versions arbitrarily.
- Everything in the ROS 2 graph that talks to the simulator must use simulated time (`use_sim_time: true`) driven by the bridged `/clock`.
- The simulated robot should expose the same ROS interfaces as the real robot; hardware differences are isolated behind `ros2_control` hardware plugins, launch arguments, and per-environment parameter files.
- Package names, plugin names (`ignition-*` vs `gz-*`), launch files, and defaults differ between releases; verify against the installed versions.

### Version Pairing and Packages

Each ROS 2 release is associated with a specific Gazebo release. Findings from the `ros_gz` and Gazebo documentation:

- ROS 2 Humble pairs with Gazebo Fortress by default, Jazzy with Harmonic, Kilted with Ionic, and Lyrical and Rolling with Jetty, with the newer ones delivered as ROS vendor packages. [gazebosim](https://gazebosim.org/docs/latest/ros_installation/)
- The `ros_gz` repository's compatibility table lists Humble with Garden or Harmonic, Jazzy with Harmonic from packages.ros.org, Kilted with Ionic, and Lyrical with Jetty from packages.ros.org, while other combinations such as Lyrical with Harmonic or Ionic are source-only. [github](https://github.com/gazebosim/ros_gz)
- Vendor packages ship Gazebo libraries as ROS packages; non-default pairings can be built by pulling in the desired Gazebo collection and compiling from source when an exact version match is not found. [gazebosim](https://gazebosim.org/docs/latest/ros2_gz_vendor_pkgs/)

The `ros_gz` repository provides several packages:

- `ros_gz` (metapackage), `ros_gz_image` (one-way image bridge using `image_transport`), `ros_gz_bridge` (bidirectional transport bridge), `ros_gz_sim` (launch files and executables for Gazebo Sim), `ros_gz_sim_demos`, and `ros_gz_point_cloud` (point cloud plugins). [github](https://github.com/gazebosim/ros_gz)
- `ros_gz_interfaces` provides ROS message and service definitions that mirror Gazebo-specific types (for example entity spawning and world control); the set varies by release.
- `gz_ros2_control` connects `ros2_control` to Gazebo. Its release branches track the same pairing: Jazzy with Harmonic, Kilted with Ionic, Lyrical and Rolling with Jetty. [github](https://github.com/ros-controls/gz_ros2_control)

For the older Fortress-era releases, the executable and plugin names use the `ign`/`ignition` prefix (`ign gazebo`, `ignition-gazebo-physics-system`, `IGN_GAZEBO_RESOURCE_PATH`), while Harmonic and later use `gz` (`gz sim`, `gz-sim-physics-system`, `GZ_SIM_RESOURCE_PATH`). The examples below use the `gz` naming.

### Architecture

(svg_diagram) Gazebo and ROS 2 integration architecture:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 940 470" width="940" height="470" font-family="Helvetica, Arial, sans-serif" font-size="13">
<title>Gazebo and ROS 2 Integration Architecture (svg_diagram)</title>
<text x="470" y="24" text-anchor="middle" font-size="16" font-weight="bold">Gazebo and ROS 2 Integration Architecture (svg_diagram)</text>
<rect x="15" y="45" width="280" height="395" rx="10" fill="#f0fdf4" stroke="#15803d" />
<text x="155" y="68" text-anchor="middle" font-weight="bold" fill="#15803d">ROS 2 graph (DDS)</text>
<rect x="35" y="85" width="240" height="50" rx="8" fill="#ffffff" stroke="#15803d" />
<text x="155" y="107" text-anchor="middle">Nav2 / MoveIt / app nodes</text>
<text x="155" y="124" text-anchor="middle" font-size="11">use_sim_time = true</text>
<rect x="35" y="150" width="240" height="50" rx="8" fill="#ffffff" stroke="#15803d" />
<text x="155" y="172" text-anchor="middle">robot_state_publisher</text>
<text x="155" y="189" text-anchor="middle" font-size="11">URDF to /tf, /tf_static</text>
<rect x="35" y="215" width="240" height="50" rx="8" fill="#ffffff" stroke="#15803d" />
<text x="155" y="237" text-anchor="middle">ros2_control manager</text>
<text x="155" y="254" text-anchor="middle" font-size="11">controllers (in-sim hardware)</text>
<rect x="35" y="280" width="240" height="50" rx="8" fill="#ffffff" stroke="#15803d" />
<text x="155" y="302" text-anchor="middle">/cmd_vel /odom /scan /imu</text>
<text x="155" y="319" text-anchor="middle" font-size="11">/camera/image_raw /clock /tf</text>
<rect x="35" y="350" width="240" height="70" rx="8" fill="#fff4e5" stroke="#c2410c" />
<text x="155" y="374" text-anchor="middle">ros_gz_sim</text>
<text x="155" y="392" text-anchor="middle" font-size="11">gz_sim.launch.py, create (spawn)</text>
<text x="155" y="408" text-anchor="middle" font-size="11">remove, entity services</text>
<rect x="340" y="120" width="260" height="200" rx="10" fill="#fff4e5" stroke="#c2410c" />
<text x="470" y="146" text-anchor="middle" font-weight="bold" fill="#c2410c">ros_gz_bridge</text>
<text x="470" y="170" text-anchor="middle" font-size="12">parameter_bridge + YAML config</text>
<text x="470" y="192" text-anchor="middle" font-size="12">topic@ROS_type@GZ_type</text>
<text x="470" y="212" text-anchor="middle" font-size="12">[ GZ to ROS ] ROS to GZ @ both</text>
<text x="470" y="240" text-anchor="middle" font-size="12">ros_gz_image: image_bridge</text>
<text x="470" y="262" text-anchor="middle" font-size="12">service bridging (ros_gz_interfaces)</text>
<text x="470" y="290" text-anchor="middle" font-size="11">each topic needs an explicit type pair</text>
<rect x="645" y="45" width="280" height="395" rx="10" fill="#eff6ff" stroke="#1a56db" />
<text x="785" y="68" text-anchor="middle" font-weight="bold" fill="#1a56db">Gazebo (gz-transport)</text>
<rect x="665" y="85" width="240" height="60" rx="8" fill="#ffffff" stroke="#1a56db" />
<text x="785" y="107" text-anchor="middle">gz sim server</text>
<text x="785" y="125" text-anchor="middle" font-size="11">ECS: entities, components, systems</text>
<rect x="665" y="160" width="240" height="60" rx="8" fill="#ffffff" stroke="#1a56db" />
<text x="785" y="182" text-anchor="middle">Systems (plugins)</text>
<text x="785" y="200" text-anchor="middle" font-size="11">Physics, Sensors, DiffDrive, ros2_control</text>
<rect x="665" y="235" width="240" height="60" rx="8" fill="#ffffff" stroke="#1a56db" />
<text x="785" y="257" text-anchor="middle">Sensors</text>
<text x="785" y="275" text-anchor="middle" font-size="11">camera, gpu_lidar, imu, depth, navsat</text>
<rect x="665" y="310" width="240" height="50" rx="8" fill="#ffffff" stroke="#1a56db" />
<text x="785" y="332" text-anchor="middle">gz sim GUI (optional)</text>
<text x="785" y="349" text-anchor="middle" font-size="11">scene, plots, entity tree</text>
<rect x="665" y="375" width="240" height="50" rx="8" fill="#ffffff" stroke="#1a56db" />
<text x="785" y="397" text-anchor="middle">SDF world + models</text>
<text x="785" y="414" text-anchor="middle" font-size="11">local files or Gazebo Fuel</text>
<line x1="275" y1="305" x2="338" y2="240" stroke="#333" stroke-width="1.5" marker-end="url(#a4)" />
<line x1="338" y1="215" x2="277" y2="290" stroke="#333" stroke-width="1.5" marker-end="url(#a4)" />
<line x1="600" y1="215" x2="663" y2="190" stroke="#333" stroke-width="1.5" marker-end="url(#a4)" />
<line x1="663" y1="170" x2="602" y2="200" stroke="#333" stroke-width="1.5" marker-end="url(#a4)" />
<line x1="275" y1="385" x2="663" y2="115" stroke="#c2410c" stroke-width="1.2" stroke-dasharray="6,4" marker-end="url(#a4)" />
<text x="430" y="400" text-anchor="middle" font-size="11" fill="#c2410c">spawn / launch (gz CLI, services)</text>
</svg>

### Mathematical Foundations

#### Rigid-Body Dynamics and Time Stepping

Gazebo's physics engines (for example DART, the default in recent releases, or Bullet-based plugins) integrate the equations of motion for articulated rigid bodies with contact:

$$M(q)\,\ddot{q} + C(q, \dot{q})\,\dot{q} + g(q) = \tau + J_c(q)^\top \lambda$$

where $M$ is the mass matrix, $C$ the Coriolis/centrifugal terms, $g$ gravity, $\tau$ actuator torques, and $\lambda$ the contact/constraint forces mapped through the contact Jacobian $J_c$. A fixed step $\Delta t$ (the world's `max_step_size`) advances the state with a semi-implicit scheme:

$$\dot{q}_{k+1} = \dot{q}_k + \Delta t \, \ddot{q}_k, \qquad q_{k+1} = q_k + \Delta t \, \dot{q}_{k+1}$$

Smaller $\Delta t$ improves stability and contact accuracy at higher compute cost.

#### Real-Time Factor

$$\text{RTF} = \frac{\Delta t_{sim}}{\Delta t_{wall}}$$

An RTF of 1.0 means simulation time advances as fast as wall time. An RTF below 1.0 means the simulator cannot keep up; since all ROS 2 nodes follow simulated time, timing-sensitive behavior remains consistent, but runs take longer. The simulator also supports unconstrained RTF (running faster than real time) when the hardware allows.

#### Differential Drive Model

For wheel angular velocities $\omega_L, \omega_R$, wheel radius $r$, and wheel separation $L$:

$$v = \frac{r(\omega_R + \omega_L)}{2}, \qquad \omega = \frac{r(\omega_R - \omega_L)}{L}$$

and the pose integrates as

$$x_{k+1} = x_k + v \cos\theta_k \, \Delta t, \quad y_{k+1} = y_k + v \sin\theta_k \, \Delta t, \quad \theta_{k+1} = \theta_k + \omega \, \Delta t$$

The simulator's `DiffDrive` system and ROS's `diff_drive_controller` both apply this kinematic relation to convert `cmd_vel` into wheel velocities and wheel measurements into odometry.

#### Camera Intrinsics from Simulated Field of View

For image width $W$ pixels and horizontal field of view $\mathrm{hfov}$ (radians), a pinhole camera sensor has

$$f_x = \frac{W / 2}{\tan(\mathrm{hfov} / 2)}, \qquad c_x = \frac{W}{2}$$

with analogous vertical values (square pixels give $f_y = f_x$). The simulator publishes `CameraInfo` consistent with these values, so downstream rectification and projection code can be tested without calibration.

#### Sensor Noise and Friction

A Gaussian noise model perturbs a true measurement $z$:

$$\tilde{z} = z + \mathcal{N}(\mu, \sigma^2)$$

Contact friction follows the Coulomb model, where the tangential force is bounded by the normal force:

$$\lVert f_t \rVert \le \mu \, \lVert f_n \rVert$$

Wheel traction and slip in simulation therefore depend directly on the friction coefficients $\mu$ configured for wheel and ground surfaces.

### Gazebo Concepts Needed for Integration

#### SDF, Worlds, and Models

The Simulation Description Format (SDF) describes worlds (physics settings, lighting, models, plugins) and models (links, joints, sensors, plugins). Gazebo can also load URDF, converting it internally to SDF, which is why robots from ROS packages can be spawned directly. URDF has no native syntax for Gazebo-specific elements, so `<gazebo>` extension tags carry sensors, plugins, and material or friction settings.

Models and worlds may be fetched from Gazebo Fuel (an online asset library) by URI or loaded from local directories listed in `GZ_SIM_RESOURCE_PATH`.

#### Entity-Component-System and Systems

Gazebo Sim stores simulation state as entities with components and runs **systems** (plugins) over them each iteration. World-level systems such as `Physics`, `UserCommands`, `SceneBroadcaster`, `Sensors`, and `Imu` must be enabled in the world SDF; without the `Sensors` system, camera and lidar sensors never produce data, and without `Imu`, IMU sensors stay silent. Model-level systems such as `DiffDrive`, `JointStatePublisher`, and the `ros2_control` plugin attach to a specific model.

#### Gazebo Transport

`gz-transport` provides topics (publish/subscribe) and services (request/reply) between simulator processes and tools, using Protobuf messages (`gz.msgs.*`). Discovery uses network multicast by default. Related environment variables include `GZ_PARTITION` (isolates independent simulation instances) and `GZ_IP` (selects the network interface).

#### Command-Line Tools

```bash
gz sim -r -v 3 world.sdf                 # run (-r) with verbosity 3
gz sim -s -r --headless-rendering w.sdf  # server only, headless rendering for sensors
gz topic -l                              # list Gazebo topics
gz topic -e -t /scan -n 1                # echo one message
gz topic -i -t /cmd_vel                  # topic info (types, publishers)
gz service -l                            # list services
gz sim --versions                        # show installed version(s)
```

### Installation

```bash
# Default pairing from the ROS repository (installs the matching Gazebo and ros_gz)
sudo apt install ros-<distro>-ros-gz

# Related packages used below
sudo apt install ros-<distro>-ros-gz-sim ros-<distro>-ros-gz-bridge \
                 ros-<distro>-ros-gz-image ros-<distro>-gz-ros2-control \
                 ros-<distro>-ros2-control ros-<distro>-ros2-controllers
```

A non-default pairing (for example Gazebo Harmonic with ROS 2 Humble) uses packages from the OSRF Gazebo repository or a source build with `GZ_VERSION` set to the target Gazebo release; consult the installation guide for the exact steps and expect packages for `ros_gz` to be built from the branch matching the pairing.

### World Definition

**Example: `warehouse.sdf` (physics, systems, ground, obstacle)**

```xml
<?xml version="1.0"?>
<sdf version="1.9">
  <world name="warehouse">

    <physics name="1ms" type="ignored">
      <max_step_size>0.001</max_step_size>
      <real_time_factor>1.0</real_time_factor>
    </physics>

    <!-- World-level systems (names use the Harmonic+ gz convention) -->
    <plugin filename="gz-sim-physics-system" name="gz::sim::systems::Physics"/>
    <plugin filename="gz-sim-user-commands-system" name="gz::sim::systems::UserCommands"/>
    <plugin filename="gz-sim-scene-broadcaster-system" name="gz::sim::systems::SceneBroadcaster"/>
    <plugin filename="gz-sim-sensors-system" name="gz::sim::systems::Sensors">
      <render_engine>ogre2</render_engine>
    </plugin>
    <plugin filename="gz-sim-imu-system" name="gz::sim::systems::Imu"/>

    <gravity>0 0 -9.81</gravity>

    <light type="directional" name="sun">
      <cast_shadows>true</cast_shadows>
      <pose>0 0 10 0 0 0</pose>
      <diffuse>0.9 0.9 0.9 1</diffuse>
      <specular>0.2 0.2 0.2 1</specular>
      <direction>-0.5 0.1 -0.9</direction>
    </light>

    <model name="ground_plane">
      <static>true</static>
      <link name="link">
        <collision name="collision">
          <geometry><plane><normal>0 0 1</normal><size>100 100</size></plane></geometry>
        </collision>
        <visual name="visual">
          <geometry><plane><normal>0 0 1</normal><size>100 100</size></plane></geometry>
          <material>
            <ambient>0.8 0.8 0.8 1</ambient>
            <diffuse>0.8 0.8 0.8 1</diffuse>
          </material>
        </visual>
      </link>
    </model>

    <model name="crate">
      <static>true</static>
      <pose>3 0 0.5 0 0 0</pose>
      <link name="link">
        <collision name="collision">
          <geometry><box><size>1 1 1</size></box></geometry>
        </collision>
        <visual name="visual">
          <geometry><box><size>1 1 1</size></box></geometry>
        </visual>
      </link>
    </model>

  </world>
</sdf>
```

For Fortress, replace plugin file and name strings with the `ignition-gazebo-*-system` and `ignition::gazebo::systems::*` forms.

### Robot Description for Gazebo

A simulated robot reuses the ROS URDF/xacro (links, joints, inertias, collisions), and adds Gazebo-specific plugins, sensors, and surface properties inside `<gazebo>` elements.

**Support point and friction (a differential-drive base needs a third contact point)**

```xml
<link name="caster">
  <collision><geometry><sphere radius="0.04"/></geometry></collision>
  <visual><geometry><sphere radius="0.04"/></geometry></visual>
  <inertial>
    <mass value="0.2"/>
    <inertia ixx="0.0001" ixy="0" ixz="0" iyy="0.0001" iyz="0" izz="0.0001"/>
  </inertial>
</link>
<joint name="caster_joint" type="fixed">
  <parent link="base_link"/>
  <child link="caster"/>
  <origin xyz="-0.15 0 -0.02"/>
</joint>

<!-- Friction: wheels grip, caster slides. mu1/mu2 are converted to SDF friction coefficients. -->
<gazebo reference="left_wheel"><mu1>1.0</mu1><mu2>1.0</mu2></gazebo>
<gazebo reference="right_wheel"><mu1>1.0</mu1><mu2>1.0</mu2></gazebo>
<gazebo reference="caster"><mu1>0.0</mu1><mu2>0.0</mu2></gazebo>
```

**Model-level systems: differential drive and joint states**

```xml
<gazebo>
  <plugin filename="gz-sim-diff-drive-system" name="gz::sim::systems::DiffDrive">
    <left_joint>left_wheel_joint</left_joint>
    <right_joint>right_wheel_joint</right_joint>
    <wheel_separation>0.30</wheel_separation>
    <wheel_radius>0.05</wheel_radius>
    <topic>cmd_vel</topic>
    <odom_topic>odom</odom_topic>
    <tf_topic>tf</tf_topic>
    <frame_id>odom</frame_id>
    <child_frame_id>base_footprint</child_frame_id>
    <odom_publish_frequency>30</odom_publish_frequency>
    <max_linear_acceleration>1.0</max_linear_acceleration>
    <max_angular_acceleration>2.0</max_angular_acceleration>
  </plugin>

  <plugin filename="gz-sim-joint-state-publisher-system"
          name="gz::sim::systems::JointStatePublisher">
    <topic>joint_states</topic>
  </plugin>
</gazebo>
```

The `DiffDrive` system consumes `gz.msgs.Twist` on its `topic`, publishes `gz.msgs.Odometry` and, on `tf_topic`, a `gz.msgs.Pose_V` carrying the `odom` to `base_footprint` transform. `JointStatePublisher` publishes joint positions and velocities as a `gz.msgs.Model`, which the bridge converts to `sensor_msgs/msg/JointState`, letting `robot_state_publisher` animate the wheel and mast joints.

**Sensors: lidar and IMU**

```xml
<gazebo reference="laser">
  <sensor name="lidar" type="gpu_lidar">
    <topic>scan</topic>
    <gz_frame_id>laser</gz_frame_id>
    <update_rate>10</update_rate>
    <always_on>true</always_on>
    <visualize>false</visualize>
    <lidar>
      <scan>
        <horizontal>
          <samples>360</samples>
          <resolution>1</resolution>
          <min_angle>-3.14159</min_angle>
          <max_angle>3.14159</max_angle>
        </horizontal>
      </scan>
      <range><min>0.12</min><max>12.0</max><resolution>0.01</resolution></range>
      <noise><type>gaussian</type><mean>0.0</mean><stddev>0.01</stddev></noise>
    </lidar>
  </sensor>
</gazebo>

<gazebo reference="imu_link">
  <sensor name="imu_sensor" type="imu">
    <topic>imu</topic>
    <gz_frame_id>imu_link</gz_frame_id>
    <update_rate>100</update_rate>
    <always_on>true</always_on>
    <imu>
      <angular_velocity>
        <z><noise type="gaussian"><mean>0.0</mean><stddev>0.0002</stddev></noise></z>
      </angular_velocity>
      <linear_acceleration>
        <x><noise type="gaussian"><mean>0.0</mean><stddev>0.017</stddev></noise></x>
      </linear_acceleration>
    </imu>
  </sensor>
</gazebo>
```

A camera sensor follows the same pattern (`type="camera"` with `<camera>` containing `horizontal_fov`, `image` width/height/format, and `clip` near/far). Gazebo publishes a `camera_info` topic alongside the image topic; inspect `gz topic -l` to confirm the exact names in the installed release.

[Unverified] The element name for the frame identifier inside a sensor (`gz_frame_id` versus the older `ignition_frame_id`) and some sensor tag names differ across releases; use the tag documented for the installed Gazebo version.

When a URDF is converted to SDF, links connected by fixed joints can be merged ("lumped"); sensor and frame definitions are preserved, but verify that required frames still exist in the simulated model and consider the `preserveFixedJoint` extension when a fixed joint must remain explicit.

### The ROS-Gazebo Bridge

#### Syntax

`ros_gz_bridge` is configured with a topic name, a ROS message type, and a Gazebo message type, with a direction marker.

```text
/topic@ros_pkg/msg/Type@gz.msgs.Type    bidirectional
/topic@ros_pkg/msg/Type[gz.msgs.Type    Gazebo to ROS
/topic@ros_pkg/msg/Type]gz.msgs.Type    ROS to Gazebo
```

```bash
ros2 run ros_gz_bridge parameter_bridge \
  /clock@rosgraph_msgs/msg/Clock[gz.msgs.Clock \
  /cmd_vel@geometry_msgs/msg/Twist]gz.msgs.Twist
```

#### Common Message Mappings

| ROS 2 type | Gazebo type | Typical direction |
| --- | --- | --- |
| `rosgraph_msgs/msg/Clock` | `gz.msgs.Clock` | Gazebo to ROS |
| `geometry_msgs/msg/Twist` | `gz.msgs.Twist` | ROS to Gazebo (commands) |
| `nav_msgs/msg/Odometry` | `gz.msgs.Odometry` | Gazebo to ROS |
| `tf2_msgs/msg/TFMessage` | `gz.msgs.Pose_V` | Gazebo to ROS |
| `sensor_msgs/msg/JointState` | `gz.msgs.Model` | Gazebo to ROS |
| `sensor_msgs/msg/LaserScan` | `gz.msgs.LaserScan` | Gazebo to ROS |
| `sensor_msgs/msg/PointCloud2` | `gz.msgs.PointCloudPacked` | Gazebo to ROS |
| `sensor_msgs/msg/Imu` | `gz.msgs.IMU` | Gazebo to ROS |
| `sensor_msgs/msg/Image` | `gz.msgs.Image` | Gazebo to ROS |
| `sensor_msgs/msg/CameraInfo` | `gz.msgs.CameraInfo` | Gazebo to ROS |
| `sensor_msgs/msg/NavSatFix` | `gz.msgs.NavSat` | Gazebo to ROS |
| `std_msgs/msg/String` | `gz.msgs.StringMsg` | either |

Run `ros2 run ros_gz_bridge parameter_bridge --help` or consult the package documentation for the full list in the installed release; unsupported pairs fail at bridge startup.

#### YAML Configuration

For more than a few topics, a YAML file is more maintainable than a command line.

```yaml
# config/bridge.yaml
- ros_topic_name: "/clock"
  gz_topic_name: "/clock"
  ros_type_name: "rosgraph_msgs/msg/Clock"
  gz_type_name: "gz.msgs.Clock"
  direction: GZ_TO_ROS

- ros_topic_name: "/cmd_vel"
  gz_topic_name: "/cmd_vel"
  ros_type_name: "geometry_msgs/msg/Twist"
  gz_type_name: "gz.msgs.Twist"
  direction: ROS_TO_GZ

- ros_topic_name: "/odom"
  gz_topic_name: "/odom"
  ros_type_name: "nav_msgs/msg/Odometry"
  gz_type_name: "gz.msgs.Odometry"
  direction: GZ_TO_ROS

- ros_topic_name: "/tf"
  gz_topic_name: "/tf"
  ros_type_name: "tf2_msgs/msg/TFMessage"
  gz_type_name: "gz.msgs.Pose_V"
  direction: GZ_TO_ROS

- ros_topic_name: "/joint_states"
  gz_topic_name: "/joint_states"
  ros_type_name: "sensor_msgs/msg/JointState"
  gz_type_name: "gz.msgs.Model"
  direction: GZ_TO_ROS

- ros_topic_name: "/scan"
  gz_topic_name: "/scan"
  ros_type_name: "sensor_msgs/msg/LaserScan"
  gz_type_name: "gz.msgs.LaserScan"
  direction: GZ_TO_ROS

- ros_topic_name: "/imu"
  gz_topic_name: "/imu"
  ros_type_name: "sensor_msgs/msg/Imu"
  gz_type_name: "gz.msgs.IMU"
  direction: GZ_TO_ROS

- ros_topic_name: "/camera/camera_info"
  gz_topic_name: "/camera/camera_info"
  ros_type_name: "sensor_msgs/msg/CameraInfo"
  gz_type_name: "gz.msgs.CameraInfo"
  direction: GZ_TO_ROS
```

Images are bridged either through `parameter_bridge` (`sensor_msgs/msg/Image` with `gz.msgs.Image`) or through `ros_gz_image`'s `image_bridge`, which republishes with `image_transport` and therefore supports compressed transports:

```bash
ros2 run ros_gz_image image_bridge /camera/image_raw
```

#### Bridge Design Rules

- Bridge only what the ROS side needs; every bridged topic costs serialization and bandwidth (images and point clouds especially).
- Keep ROS topic names identical to the real robot's so application nodes do not change.
- A type mismatch between the sensor's actual Gazebo message type and the declared type produces no data or startup errors; verify with `gz topic -i -t <topic>`.
- Bridge `/clock` first; nothing else behaves correctly under simulated time without it.
- Services and actions are not bridged automatically; `ros_gz_bridge` supports selected services (for example world control and entity management through `ros_gz_interfaces`), and other interactions use `gz service` or dedicated nodes. Availability varies by release.

### Launch Integration

**Example: simulation bringup (`sim.launch.py`)**

```python
import os
from ament_index_python.packages import get_package_share_directory
from launch import LaunchDescription
from launch.actions import (AppendEnvironmentVariable, DeclareLaunchArgument,
                            IncludeLaunchDescription)
from launch.launch_description_sources import PythonLaunchDescriptionSource
from launch.substitutions import Command, LaunchConfiguration
from launch_ros.actions import Node
from launch_ros.parameter_descriptions import ParameterValue


def generate_launch_description():
    pkg = get_package_share_directory('diff_bot_gz')
    gz_sim_pkg = get_package_share_directory('ros_gz_sim')

    world = os.path.join(pkg, 'worlds', 'warehouse.sdf')
    xacro_file = os.path.join(pkg, 'urdf', 'diff_bot.urdf.xacro')
    bridge_cfg = os.path.join(pkg, 'config', 'bridge.yaml')

    robot_description = ParameterValue(Command(['xacro ', xacro_file]), value_type=str)

    return LaunchDescription([
        DeclareLaunchArgument('gz_args', default_value=f'-r -v 3 {world}',
                              description='Arguments passed to gz sim (add -s for server only)'),

        # Let Gazebo resolve package:// mesh URIs from installed ROS packages.
        AppendEnvironmentVariable('GZ_SIM_RESOURCE_PATH', os.path.dirname(pkg)),

        IncludeLaunchDescription(
            PythonLaunchDescriptionSource(os.path.join(gz_sim_pkg, 'launch', 'gz_sim.launch.py')),
            launch_arguments={'gz_args': LaunchConfiguration('gz_args')}.items(),
        ),

        Node(
            package='robot_state_publisher', executable='robot_state_publisher',
            output='screen',
            parameters=[{'robot_description': robot_description, 'use_sim_time': True}],
        ),

        # Spawn the robot from the robot_description topic published by robot_state_publisher.
        Node(
            package='ros_gz_sim', executable='create', output='screen',
            arguments=['-topic', 'robot_description', '-name', 'diff_bot',
                       '-x', '0.0', '-y', '0.0', '-z', '0.1'],
        ),

        Node(
            package='ros_gz_bridge', executable='parameter_bridge', output='screen',
            parameters=[{'config_file': bridge_cfg, 'use_sim_time': True}],
        ),

        Node(
            package='ros_gz_image', executable='image_bridge', output='screen',
            arguments=['/camera/image_raw'],
            parameters=[{'use_sim_time': True}],
        ),
    ])
```

**`gz sim` option summary (passed through `gz_args`)**

| Option | Meaning |
| --- | --- |
| `-r` | Start running immediately (otherwise the simulation starts paused) |
| `-s` | Server only (no GUI) |
| `-g` | GUI only (connect to an existing server) |
| `-v N` | Verbosity level (0 to 4) |
| `--headless-rendering` | Use headless (EGL) rendering for sensors on machines without a display |
| `--render-engine ogre2` | Select the rendering engine |
| `--physics-engine <plugin>` | Select a physics engine plugin |

`ros_gz_sim create` accepts the model source through `-topic` (a topic carrying the description, such as `robot_description`), `-string`, or `-file`, together with `-name` and pose arguments (`-x -y -z -R -P -Y`). The `remove` executable and entity services delete models.

**Output** (illustrative, after launch)

```text
$ ros2 topic list
/clock
/cmd_vel
/imu
/joint_states
/odom
/robot_description
/scan
/tf
/tf_static

$ ros2 topic hz /scan
average rate: 10.002

$ ros2 topic pub --once /cmd_vel geometry_msgs/msg/Twist "{linear: {x: 0.3}}"
```

### Simulated Time

All ROS 2 nodes interacting with the simulator must use the simulation clock:

1. Bridge `/clock` (`GZ_TO_ROS`).
2. Set `use_sim_time: true` on every node (`robot_state_publisher`, Nav2 and controller servers, estimators, custom nodes). A node left on wall time sees timestamps that are decades apart from sensor stamps and fails transform lookups.
3. Do not publish wall-clock timestamps from nodes in a simulated system; use the node's clock (`get_clock().now()`), which follows `/clock` when `use_sim_time` is set.

With `use_sim_time`, pausing the simulation pauses ROS timers, and a faster or slower RTF scales ROS timing consistently. Nodes that must measure real elapsed time (for example for compute-latency profiling) should use a steady clock explicitly.

Controlling the simulation (pause, step, reset) uses the world control service:

```bash
gz service -s /world/warehouse/control \
  --reqtype gz.msgs.WorldControl --reptype gz.msgs.Boolean \
  --timeout 3000 --req 'pause: true'

gz service -s /world/warehouse/control \
  --reqtype gz.msgs.WorldControl --reptype gz.msgs.Boolean \
  --timeout 3000 --req 'multi_step: 100'     # advance 100 physics steps
```

### ros2_control Integration

For manipulators and for mobile robots whose real hardware uses `ros2_control`, the best practice is to run the same controllers in simulation and replace only the hardware interface. `gz_ros2_control` provides a Gazebo system plugin that instantiates a controller manager inside the simulator and exposes simulated joints as command and state interfaces.

**URDF additions (replace the `DiffDrive` gz plugin when using `diff_drive_controller`; do not drive the same joints from both)**

```xml
<ros2_control name="GazeboSimSystem" type="system">
  <hardware>
    <plugin>gz_ros2_control/GazeboSimSystem</plugin>
  </hardware>
  <joint name="left_wheel_joint">
    <command_interface name="velocity"/>
    <state_interface name="position"/>
    <state_interface name="velocity"/>
  </joint>
  <joint name="right_wheel_joint">
    <command_interface name="velocity"/>
    <state_interface name="position"/>
    <state_interface name="velocity"/>
  </joint>
</ros2_control>

<gazebo>
  <plugin filename="gz_ros2_control-system"
          name="gz_ros2_control::GazeboSimROS2ControlPlugin">
    <parameters>$(find diff_bot_gz)/config/controllers.yaml</parameters>
  </plugin>
</gazebo>
```

**Controller configuration (`controllers.yaml`)**

```yaml
controller_manager:
  ros__parameters:
    update_rate: 100          # keep an integer divisor of the physics rate
    use_sim_time: true

    joint_state_broadcaster:
      type: joint_state_broadcaster/JointStateBroadcaster

    diff_drive_controller:
      type: diff_drive_controller/DiffDriveController

diff_drive_controller:
  ros__parameters:
    left_wheel_names: ["left_wheel_joint"]
    right_wheel_names: ["right_wheel_joint"]
    wheel_separation: 0.30
    wheel_radius: 0.05
    odom_frame_id: odom
    base_frame_id: base_footprint
    enable_odom_tf: true
    publish_rate: 50.0
    cmd_vel_timeout: 0.5
    use_sim_time: true
```

Recent releases of `diff_drive_controller` subscribe to stamped velocity commands (`geometry_msgs/msg/TwistStamped`) by default; older ones use `Twist` on `~/cmd_vel_unstamped` or a `use_stamped_vel` parameter. Check the controller documentation for the installed release, and remap the topic if needed.

**Launch additions (spawn controllers after the robot exists)**

```python
from launch.actions import RegisterEventHandler
from launch.event_handlers import OnProcessExit

spawn_jsb = Node(package='controller_manager', executable='spawner',
                 arguments=['joint_state_broadcaster', '--controller-manager', '/controller_manager'])
spawn_drive = Node(package='controller_manager', executable='spawner',
                   arguments=['diff_drive_controller', '--controller-manager', '/controller_manager'])

# 'spawn_robot' is the ros_gz_sim create node defined earlier
chain = [
    RegisterEventHandler(OnProcessExit(target_action=spawn_robot, on_exit=[spawn_jsb])),
    RegisterEventHandler(OnProcessExit(target_action=spawn_jsb, on_exit=[spawn_drive])),
]
```

With this arrangement the `joint_state_broadcaster` publishes `/joint_states` from the simulated hardware interface, so the `JointStatePublisher` gz plugin and the `/joint_states` bridge entry are removed. The bridge still carries `/clock`, sensors, and (if used) `/tf` from other Gazebo systems; with `enable_odom_tf: true` the controller publishes `odom` to `base_footprint` through ROS, so the Gazebo `/tf` bridge entry is also removed to prevent two publishers for the same transform.

### Startup Sequence

```mermaid
sequenceDiagram
    participant L as ros2 launch
    participant G as gz sim (server + plugins)
    participant R as robot_state_publisher
    participant S as ros_gz_sim create
    participant B as ros_gz_bridge
    participant C as ros2_control manager (in sim)
    participant A as ROS application nodes
    L->>G: start world (physics, sensors, scene systems)
    L->>R: start with robot_description, use_sim_time
    L->>B: start bridge (config YAML)
    G-->>B: /clock (gz-transport)
    B-->>A: /clock (ROS 2) enables simulated time
    S->>R: read robot_description topic (transient local)
    S->>G: create entity from description
    G-->>C: plugin loads controller manager with sim joints
    L->>C: spawn joint_state_broadcaster, diff_drive_controller
    C-->>R: /joint_states
    R-->>A: /tf, /tf_static
    G-->>B: /scan, /imu, /camera/image_raw
    B-->>A: sensor topics (ROS 2)
    A->>B: /cmd_vel
    B->>G: cmd to simulated joints (via controller)
```

### Automated Simulation Tests

Simulation lets continuous integration verify behavior that normally needs hardware. A `launch_testing` integration test starts the simulator headless with the full bringup, then asserts on observable behavior.

```python
import time
import unittest

import launch
import launch_testing
import launch_testing.actions
import pytest
import rclpy
from ament_index_python.packages import get_package_share_directory
from launch.actions import IncludeLaunchDescription
from launch.launch_description_sources import PythonLaunchDescriptionSource
from geometry_msgs.msg import Twist
from nav_msgs.msg import Odometry
from rclpy.parameter import Parameter
import os


@pytest.mark.launch_test
def generate_test_description():
    pkg = get_package_share_directory('diff_bot_gz')
    sim = IncludeLaunchDescription(
        PythonLaunchDescriptionSource(os.path.join(pkg, 'launch', 'sim.launch.py')),
        launch_arguments={'gz_args': '-s -r --headless-rendering ' +
                          os.path.join(pkg, 'worlds', 'warehouse.sdf')}.items())
    return launch.LaunchDescription([sim, launch_testing.actions.ReadyToTest()])


class TestDriveForward(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        rclpy.init()

    @classmethod
    def tearDownClass(cls):
        rclpy.shutdown()

    def setUp(self):
        self.node = rclpy.create_node(
            'drive_test',
            parameter_overrides=[Parameter('use_sim_time', Parameter.Type.BOOL, True)])
        self.odom = []
        self.node.create_subscription(Odometry, '/odom', lambda m: self.odom.append(m), 10)
        self.cmd = self.node.create_publisher(Twist, '/cmd_vel', 10)

    def tearDown(self):
        self.node.destroy_node()

    def spin_until(self, predicate, timeout_s):
        deadline = time.monotonic() + timeout_s
        while time.monotonic() < deadline:
            rclpy.spin_once(self.node, timeout_sec=0.1)
            if predicate():
                return True
        return False

    def test_moves_forward(self):
        # Wait for the simulator, bridge, and controller to come up (generous wall-time timeout).
        self.assertTrue(self.spin_until(lambda: len(self.odom) > 0, 60.0), 'no odometry received')
        x0 = self.odom[-1].pose.pose.position.x

        twist = Twist()
        twist.linear.x = 0.3
        reached = self.spin_until(
            lambda: (self.cmd.publish(twist) or True)
            and (self.odom[-1].pose.pose.position.x - x0) > 0.5, 60.0)
        self.assertTrue(reached, 'robot did not advance 0.5 m')


@launch_testing.post_shutdown_test()
class TestExitCodes(unittest.TestCase):
    def test_exit_codes(self, proc_info):
        launch_testing.asserts.assertExitCodes(proc_info, allowable_exit_codes=[0, -2, -15])
```

If the controller expects `TwistStamped`, publish that type instead. [Inference] Test durations depend on hardware and RTF; use generous timeouts and condition-based waits rather than fixed sleeps, and fail the test with diagnostics (last odometry, topic list) on timeout.

CI considerations:

- Run the simulator headless (`-s`, `--headless-rendering`); sensors that need rendering require EGL/GPU support, so choose a CI runner or container configuration that supports it, or restrict tests to non-rendering sensors (IMU, odometry, contact).
- Set a unique `GZ_PARTITION` and `ROS_DOMAIN_ID` per job to avoid cross-talk between parallel test runs on the same host.
- Pin Gazebo and ROS versions in container images.
- Record bags from simulated runs as artifacts for post-mortem.

### Performance and Determinism

- **Step size and update rates**: smaller `max_step_size` improves stability and costs time; sensor `update_rate` values add rendering cost. Controller update rates should be an integer divisor of the physics rate (for example 1 kHz physics, 100 Hz controller).
- **Rendering cost** dominates for cameras and GPU lidars; reduce resolution, rate, or ray count, use headless mode, and avoid unnecessary sensors. High-resolution camera images bridged to ROS consume significant CPU and DDS bandwidth.
- **Collision geometry**: use primitive shapes or simplified meshes for collisions; keep detailed meshes for visuals only.
- **Inertia values** that are unrealistic (too small, or inconsistent with the geometry) cause jitter and explosions; compute inertia tensors from geometry or CAD.
- **Physics engine choice** affects contact behavior and speed; evaluate engines for the task.
- **Determinism**: fixed step sizes and seeded noise models improve repeatability, though multi-threaded rendering, DDS timing, and process scheduling still introduce variation. [Inference] Treat tests as statistically robust (tolerances and retries for known flaky interactions) rather than bit-exact.
- **Monitor RTF**: inspect world statistics with `gz topic -e -t /world/warehouse/stats`; an RTF well below 1.0 signals an overloaded simulation.
- **Unconstrained speed**: the world's `real_time_factor` can be raised (or physics run as fast as possible) for batch testing, provided the ROS nodes under test keep up in simulated time.

### Troubleshooting

**Useful diagnostics**

```bash
gz topic -l | sort
gz topic -i -t /scan
ros2 topic info -v /scan
ros2 topic echo /clock --once
ros2 run tf2_tools view_frames
ros2 node list | grep bridge
```

| Symptom | Likely cause | Remedy |
| --- | --- | --- |
| No sensor data on Gazebo topics | `Sensors` or `Imu` system missing in the world | Add the world plugins; check rendering engine and GPU/headless support |
| ROS topic exists but is empty | Bridge direction or type pair wrong, or the Gazebo topic name differs | Compare `gz topic -l` and `-i` output with the YAML; fix names/types |
| Nodes report timestamps far in the past/future | `use_sim_time` missing, or `/clock` not bridged | Bridge `/clock`; set `use_sim_time: true` on all nodes |
| Robot falls through the ground or explodes | Missing collision geometry, bad inertia, `Physics` plugin missing | Add collisions and valid inertia; ensure world physics system loaded |
| Robot does not move | Command topic mismatch (`/cmd_vel` vs `/model/<name>/cmd_vel`), controller not active, stamped vs unstamped Twist | Check `gz topic -l`, `ros2 control list_controllers`, and the controller's subscribed type |
| Duplicate or flickering TF | Two publishers for the same transform (Gazebo `Pose_V` bridge plus controller or EKF) | Choose one publisher per transform edge; remove the other bridge entry |
| Meshes appear as missing or white | `package://` or `model://` URI not resolvable | Add the install share parent to `GZ_SIM_RESOURCE_PATH`; install mesh directories |
| Controller manager not found | `gz_ros2_control` plugin missing or parameter file path wrong | Verify the `<plugin>` block and `$(find ...)` path; check node/service names |
| Instability from fast wheels or slipping | Friction values, damping, velocity limits | Tune `mu1`/`mu2`, joint damping/friction, and acceleration limits |
| Sim and ROS in different network contexts (containers) | `GZ_PARTITION`/`GZ_IP`, DDS configuration, multicast unavailable | Configure transport environment variables; run in host network or set discovery appropriately |
| GUI crashes or runs very slowly | GPU/driver issues | Use server-only mode with headless rendering, or software rendering for debugging |
| Bridge fails to start | Unsupported type pair or typo in type names | Check supported message pairs and spelling (`gz.msgs.*`) |

### Software Engineering Practices

1. **Keep simulation-specific content in its own package** (for example `*_gz`): worlds, Gazebo URDF extensions, bridge configuration, and launch files. The robot's real-hardware packages must not depend on Gazebo.
2. **Share the robot description.** Use one xacro with arguments (for example `use_sim`) so simulated and real robots differ only in hardware and Gazebo tags; keep frame names, joint names, and topics identical.
3. **Abstract hardware with `ros2_control`.** Swap the hardware plugin (simulated vs real) while controllers and application code remain unchanged.
4. **Version bridge configuration** as a reviewed interface: any change to topic names or message types is a contract change.
5. **Match QoS and rates to the real robot.** Sensor rates, latency, and noise models should reflect datasheets; document where simulation is idealized.
6. **Establish a fidelity ladder.** Start with kinematic/odometry-level tests, add sensors and noise, then physics-level contact and friction; do not infer real-world performance from idealized simulation. [Inference] Sim-to-real gaps (friction, sensor artifacts, latency, actuator dynamics) remain even in high-fidelity setups, so field validation is still required.
7. **Automate simulation tests** (launch tests for smoke, motion, navigation goals, and failure injection such as sensor dropout) and gate merges on them.
8. **Pin versions.** Record ROS, Gazebo, `ros_gz`, and plugin versions in container images and project documentation; upgrade pairings deliberately.
9. **Manage assets.** Keep worlds and meshes versioned with licenses recorded; cache Fuel downloads in CI to avoid network dependence.
10. **Inject faults deliberately**: drop the lidar topic, add latency in the bridge, perturb friction, or kill nodes, and verify diagnostics and supervisors react.

**Conclusion**

Gazebo and ROS 2 integrate through a clear separation of concerns: Gazebo simulates physics and sensors and communicates over `gz-transport`, while `ros_gz_bridge`, `ros_gz_sim`, `ros_gz_image`, and `gz_ros2_control` translate and connect that world to the ROS 2 graph. Reliable integration depends on a correct ROS/Gazebo version pairing, enabled world and model systems, explicit and minimal bridge configuration, one authoritative publisher per transform, consistent simulated time, and robot descriptions shared with the real platform. Combined with `ros2_control` hardware abstraction and headless CI tests, simulation becomes a dependable part of the software development lifecycle rather than a separate demo environment. Package names, plugin names, and defaults change across releases, so confirm them against the installed documentation.

**Related Topics**

- SDF in depth: nested models, includes, Fuel assets, joints, and surface properties
- Gazebo systems and writing custom system plugins (C++)
- Sensor models: depth cameras, RGB-D, segmentation, thermal, GNSS, magnetometer, contact
- `ros2_control` hardware interfaces, controller chaining, and resource management
- Nav2 and MoveIt 2 simulation setups (costmaps, planning scenes, sim-time configuration)
- Multi-robot simulation: namespacing, bridge per robot, `GZ_PARTITION` strategies
- Domain randomization and large-scale parallel simulation for learning-based methods
- Alternative simulators and bridges (Isaac Sim, Webots, MuJoCo) and when to choose them
- Hardware-in-the-loop and software-in-the-loop test architectures
- Containerized and cloud-based simulation pipelines, GPU scheduling, and headless rendering