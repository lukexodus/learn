## Modeling Sensors and Physical Properties


### Overview

Beyond the core link/joint kinematic structure, a complete robot description needs two additional categories of information: **physical properties** for realistic physics simulation (mass, inertia, friction, contact behavior) and **sensor modeling** for simulated perception (cameras, LIDAR, IMUs) that feeds the same downstream algorithms used with real hardware. URDF alone (via `<inertial>`) covers basic mass/inertia; sensor definitions and more advanced physical properties are typically expressed through Gazebo-specific extension tags embedded in the URDF/xacro, since URDF itself has no native sensor vocabulary.

### Inertial Properties Recap and Calculation

```xml
<inertial>
  <origin xyz="0 0 0" rpy="0 0 0"/>
  <mass value="1.5"/>
  <inertia ixx="0.0125" ixy="0.0" ixz="0.0" iyy="0.0125" iyz="0.0" izz="0.0225"/>
</inertial>
```

The inertia tensor's diagonal elements (`ixx`, `iyy`, `izz`) and off-diagonal elements (`ixy`, `ixz`, `iyz`) describe how mass is distributed relative to the link's origin, directly affecting how the link responds to torques in physics simulation. For simple geometric primitives, standard closed-form formulas exist:

**Solid box** (dimensions $w \times d \times h$, mass $m$):

$$I_{xx} = \frac{m}{12}(d^2 + h^2), \quad I_{yy} = \frac{m}{12}(w^2 + h^2), \quad I_{zz} = \frac{m}{12}(w^2 + d^2)$$

**Solid cylinder** (radius $r$, height $h$, mass $m$, axis along z):

$$I_{xx} = I_{yy} = \frac{m}{12}(3r^2 + h^2), \quad I_{zz} = \frac{m r^2}{2}$$

For complex mesh geometry, inertia is typically computed by CAD software during export, or via dedicated tools that estimate the tensor from mesh geometry and a specified material density, rather than derived by hand.

### Gazebo Extension Tags: Physical Material Properties

Beyond mass/inertia, realistic physics simulation requires friction and contact properties, expressed via Gazebo-specific `<gazebo>` tags referencing a link:

```xml
<gazebo reference="wheel_left">
  <mu1>1.0</mu1>
  <mu2>1.0</mu2>
  <kp>1000000.0</kp>
  <kd>100.0</kd>
  <material>Gazebo/Black</material>
</gazebo>
```

- `mu1`/`mu2` — friction coefficients in two principal directions of the contact surface, governing how the link slides/grips against other surfaces (critical for wheel-ground contact realism)
- `kp`/`kd` — contact stiffness and damping parameters for the underlying physics engine's contact model, affecting how "hard" or "soft" collisions behave
- `<material>` — a Gazebo-specific visual material name, distinct from URDF's own `<material>` tag (used for RViz-facing color/appearance), since Gazebo's rendering pipeline has historically used its own material system

These tags exist entirely outside core URDF's schema — they are Gazebo-specific extensions tolerated within a URDF/xacro file because Gazebo's URDF parser recognizes and applies them, while RViz and other pure-URDF consumers simply ignore unrecognized `<gazebo>` elements.

### Sensor Modeling via Gazebo Plugins

Sensors are modeled by combining a `<link>` representing the physical sensor housing (for visualization/collision) with a `<gazebo>` tag containing a sensor plugin definition that tells the simulator what data to generate and publish:

```xml
<link name="camera_link">
  <visual>
    <geometry><box size="0.02 0.05 0.02"/></geometry>
  </visual>
</link>

<joint name="camera_joint" type="fixed">
  <parent link="base_link"/>
  <child link="camera_link"/>
  <origin xyz="0.15 0 0.1" rpy="0 0 0"/>
</joint>

<gazebo reference="camera_link">
  <sensor type="camera" name="front_camera">
    <update_rate>30.0</update_rate>
    <camera>
      <horizontal_fov>1.3962634</horizontal_fov>
      <image>
        <width>640</width>
        <height>480</height>
        <format>R8G8B8</format>
      </image>
      <clip>
        <near>0.02</near>
        <far>300</far>
      </clip>
    </camera>
    <plugin name="camera_controller" filename="libgazebo_ros_camera.so">
      <ros>
        <namespace>/camera</namespace>
      </ros>
      <frame_name>camera_link</frame_name>
    </plugin>
  </sensor>
</gazebo>
```

The `<plugin>` element bridges Gazebo's internal sensor simulation to actual ROS2 topics — `libgazebo_ros_camera.so` (or the equivalent plugin for LIDAR, IMU, etc.) takes Gazebo's simulated sensor output and publishes it as a standard ROS2 message (`sensor_msgs/msg/Image` for a camera, `sensor_msgs/msg/LaserScan` for a 2D LIDAR, `sensor_msgs/msg/Imu` for an IMU) on a topic, indistinguishable in format from what a real hardware driver would publish.

### Common Sensor Plugin Types

| Sensor | Gazebo Plugin (typical) | ROS2 Message Type |
| --- | --- | --- |
| Camera | `libgazebo_ros_camera.so` | `sensor_msgs/msg/Image` |
| 2D LIDAR | `libgazebo_ros_ray_sensor.so` | `sensor_msgs/msg/LaserScan` |
| 3D LIDAR / depth | `libgazebo_ros_ray_sensor.so` (configured for point cloud) | `sensor_msgs/msg/PointCloud2` |
| IMU | `libgazebo_ros_imu_sensor.so` | `sensor_msgs/msg/Imu` |
| Differential drive | `libgazebo_ros_diff_drive.so` | `nav_msgs/msg/Odometry`, subscribes `geometry_msgs/msg/Twist` |

[Unverified] Exact plugin filenames, their configuration schema, and which plugins are bundled by default have shifted across Gazebo Classic vs. the newer Gazebo (Ignition-lineage) simulators and their respective ROS2 integration packages, so the specific plugin names and XML configuration structure should be confirmed against the currently targeted Gazebo version's documentation rather than assumed fixed across all Gazebo releases.

### Sim-to-Real Consistency

```mermaid
flowchart LR
    A["Real hardware driver"] --> C["sensor_msgs/msg/LaserScan on /scan"]
    B["Gazebo LIDAR plugin"] --> C
    C --> D["Navigation/perception stack (unaware of source)"]
```

The design intent of this plugin-based sensor modeling is that downstream consumers (navigation, perception, `MoveIt`) operate identically whether the incoming sensor data originates from a real sensor driver or a Gazebo plugin — both ultimately publish the same standard ROS2 message type on a topic, making the simulated and real deployment paths interchangeable from the consumer's perspective. This is the practical payoff of standard message types (`sensor_msgs/*`) being shared across simulation and hardware driver ecosystems.

### Physical/Sensor Modeling Diagram (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 300">
\<style\>
.box{fill:#1e293b;stroke:#38bdf8;stroke-width:1.5;}
.txt{fill:#e2e8f0;font-family:monospace;font-size:12px;}
.title{fill:#38bdf8;font-family:monospace;font-size:14px;font-weight:bold;}
\</style\>
<text x="10" y="20" class="title">URDF + Gazebo Extensions (svg_diagram)</text>
<rect x="20" y="45" width="280" height="55" class="box" />
<text x="30" y="65" class="txt">Core URDF: link, joint,</text>
<text x="30" y="80" class="txt">visual, collision, inertial</text>
<text x="30" y="93" class="txt">(consumed by RViz, robot_state_publisher)</text>
<rect x="340" y="45" width="280" height="55" class="box" />
<text x="350" y="65" class="txt">&lt;gazebo&gt; extension tags</text>
<text x="350" y="80" class="txt">mu1/mu2, kp/kd, sensor,</text>
<text x="350" y="93" class="txt">plugin (Gazebo-only, ignored elsewhere)</text>
<rect x="180" y="130" width="280" height="40" class="box" />
<text x="190" y="150" class="txt">Sensor plugin (camera/LIDAR/IMU)</text>
<text x="190" y="163" class="txt">bridges Gazebo sim to ROS2 topic</text>
<line x1="480" y1="100" x2="320" y2="130" stroke="#38bdf8" />
<rect x="20" y="200" width="600" height="35" class="box" />
<text x="30" y="223" class="txt">Published as standard sensor_msgs/* - identical format to real hardware driver</text>
<rect x="20" y="245" width="600" height="35" class="box" />
<text x="30" y="268" class="txt">Navigation/perception stack consumes identically regardless of sim vs real source</text>
</svg>

### Common Pitfalls

- Using placeholder or zero inertia values on links intended for realistic physics simulation, producing unstable, unrealistic, or non-physical dynamic behavior despite a visually correct model
- Confusing URDF's own `<material>` tag (RViz-facing color) with Gazebo's `<material>` tag inside `<gazebo>` extensions — the two are independent and not automatically synchronized, so a link can render differently in RViz versus Gazebo if only one is set
- Assuming sensor plugin filenames and configuration schemas are stable across Gazebo versions — the ecosystem has undergone significant architecture changes (Gazebo Classic vs. newer Ignition-lineage Gazebo), and plugin names/parameters are a common source of version-mismatch errors when following outdated tutorials
- Placing a sensor's `<gazebo>` sensor/plugin definition under the wrong link reference, causing the simulated sensor's output frame or physical mounting position to not match the intended sensor link's actual pose in the kinematic tree
- Forgetting that friction (`mu1`/`mu2`) and contact stiffness (`kp`/`kd`) parameters are simulation-only concerns with no real-hardware equivalent — tuning these purely for "realistic-looking" simulation behavior without validating against actual physical robot behavior can produce a simulation that diverges meaningfully from reality despite appearing plausible

[Inference] The broader transition in the Gazebo ecosystem (Classic vs. newer Gazebo/Ignition-based simulators) affects not just plugin filenames but potentially the underlying sensor/physics configuration schema more broadly, so any specific sensor or physical-property configuration presented here should be treated as representative of common patterns rather than a guaranteed-current schema for whichever exact Gazebo version and ROS2 distribution pairing is actually in use.

**Related Topics**

- URDF Fundamentals and Xacro Macros and Parameterized Models
- Gazebo Classic vs. Modern Gazebo (Ignition-Lineage) Architecture Differences
- Physics Engine Contact Models and Tuning (ODE, Bullet, DART)
- Sim-to-Real Transfer Considerations for Sensor Data
- `ros2_control` Simulation Interfaces vs. Gazebo Plugin-Based Sensors