## Simulating Cameras, Lidar, and IMU


### Overview

Gazebo Sim implements sensor simulation as dedicated ECS systems (the `Sensors` system) that read scene/physics state each simulation step and generate synthetic measurement data — rendered images for cameras, ray-cast range data for lidar, and simulated inertial readings for IMUs. Each sensor is declared as a `<sensor>` element attached to a link in SDF, and published as a Gazebo Transport topic that can be bridged to ROS2 via `ros_gz_bridge` for consumption by standard ROS2 perception and estimation nodes.

### Common Sensor Declaration Pattern

All sensor types share a common outer structure regardless of modality:

```xml
<link name="sensor_link">
  <sensor name="<sensor_name>" type="<sensor_type>">
    <always_on>true</always_on>
    <update_rate>30</update_rate>
    <visualize>true</visualize>
    <topic><custom_topic_name></topic>
    <!-- type-specific configuration block -->
  </sensor>
</link>
```

**Key Points**

- `update_rate` requests a target publish frequency, but the achievable rate is bounded by the physics engine's step rate; requesting a sensor rate above the physics step rate does not yield additional real updates.
- `<topic>` overrides the auto-generated Gazebo Transport topic name; setting this explicitly is standard practice when the topic name must match a specific `ros_gz_bridge` configuration downstream.
- `always_on` controls whether the sensor generates data even when no subscriber is actively listening; disabling it can reduce simulation overhead for sensors that are only occasionally needed.

### Camera Simulation

```xml
<sensor name="rgb_camera" type="camera">
  <camera>
    <horizontal_fov>1.047</horizontal_fov>
    <image>
      <width>640</width>
      <height>480</height>
      <format>R8G8B8</format>
    </image>
    <clip>
      <near>0.1</near>
      <far>100</far>
    </clip>
    <noise>
      <type>gaussian</type>
      <mean>0.0</mean>
      <stddev>0.007</stddev>
    </noise>
  </camera>
  <always_on>true</always_on>
  <update_rate>30</update_rate>
  <topic>camera/image_raw</topic>
</sensor>
```

**Key Points**

- `horizontal_fov` is specified in radians, not degrees.
- `<clip><near>/<far></clip>` defines the rendering frustum; objects outside this range are not rendered and will not appear in the image, mirroring standard rasterization/ray-tracing near/far plane behavior.
- Gaussian pixel noise is commonly added to better approximate real sensor characteristics; a `stddev` of zero produces a perfectly noiseless synthetic image, which can cause perception algorithms tuned on real camera noise to behave differently in simulation.

**Bridging to ROS2:**

```bash
ros2 run ros_gz_bridge parameter_bridge \
  /camera/image_raw@sensor_msgs/msg/Image[gz.msgs.Image \
  /camera/camera_info@sensor_msgs/msg/CameraInfo[gz.msgs.CameraInfo
```

**Optical frame convention**: ROS2 image consumers expect a z-forward optical frame per REP-103, while Gazebo's native camera frame convention differs (x-forward). The bridge's `override_frame_id` parameter is the standard mechanism to redirect the bridged message's `frame_id` to a properly-oriented optical frame, which is typically established via a static transform publisher rather than by altering the camera link's physical pose in SDF.

### Depth Camera and RGBD

A depth or RGBD camera uses `type="depth_camera"` or `type="rgbd_camera"`, extending the same block with depth-specific clipping:

```xml
<sensor name="rgbd_camera" type="rgbd_camera">
  <camera>
    <horizontal_fov>1.047</horizontal_fov>
    <image><width>640</width><height>480</height></image>
    <clip><near>0.1</near><far>10.0</far></clip>
    <depth_camera>
      <clip><near>0.1</near><far>10.0</far></clip>
    </depth_camera>
  </camera>
  <update_rate>15</update_rate>
</sensor>
```

This produces multiple correlated topics simultaneously (color image, depth image, point cloud), each bridged independently, e.g. `/rgbd_camera/image` and `/rgbd_camera/depth_image` paired against `sensor_msgs/msg/Image`.

### Lidar / Laser Scan Simulation

```xml
<sensor name="lidar" type="gpu_lidar">
  <lidar>
    <scan>
      <horizontal>
        <samples>360</samples>
        <resolution>1</resolution>
        <min_angle>-3.14159</min_angle>
        <max_angle>3.14159</max_angle>
      </horizontal>
    </scan>
    <range>
      <min>0.12</min>
      <max>10.0</max>
      <resolution>0.01</resolution>
    </range>
    <noise>
      <type>gaussian</type>
      <mean>0.0</mean>
      <stddev>0.01</stddev>
    </noise>
  </lidar>
  <always_on>true</always_on>
  <update_rate>10</update_rate>
  <topic>scan</topic>
</sensor>
```

**Key Points**

- `type="gpu_lidar"` uses GPU-accelerated ray casting and is strongly preferred over the CPU-based `type="ray"`/`type="lidar"` variant for real-time performance, particularly at high sample counts; `[Inference]` the performance gap widens substantially as `samples` increases, since ray-cast cost scales with beam count.
- `<samples>` and the angle range together determine angular resolution: with 360 samples spanning a full $2\pi$ radians, angular resolution is $\frac{2\pi}{360} \approx 1°$ per sample.
- For a 3D lidar, a `<vertical>` block parallel to `<horizontal>` adds a second scan axis (samples, min/max angle) to produce a full point-cloud-style sweep rather than a single planar scan.

**Bridging** a planar scan to ROS2's standard message type:

```bash
ros2 run ros_gz_bridge parameter_bridge \
  /scan@sensor_msgs/msg/LaserScan[gz.msgs.LaserScan
```

### IMU Simulation

```xml
<sensor name="imu_sensor" type="imu">
  <always_on>true</always_on>
  <update_rate>200</update_rate>
  <topic>imu</topic>
  <imu>
    <angular_velocity>
      <x><noise type="gaussian"><mean>0</mean><stddev>0.0003</stddev></noise></x>
      <y><noise type="gaussian"><mean>0</mean><stddev>0.0003</stddev></noise></y>
      <z><noise type="gaussian"><mean>0</mean><stddev>0.0003</stddev></noise></z>
    </angular_velocity>
    <linear_acceleration>
      <x><noise type="gaussian"><mean>0</mean><stddev>0.017</stddev></noise></x>
      <y><noise type="gaussian"><mean>0</mean><stddev>0.017</stddev></noise></y>
      <z><noise type="gaussian"><mean>0</mean><stddev>0.017</stddev></noise></z>
    </linear_acceleration>
  </imu>
</sensor>
```

**Key Points**

- IMU update rates are typically configured much higher than camera or lidar rates (commonly 100–500 Hz) to match real IMU hardware characteristics and to feed high-rate state estimation filters (e.g., an EKF fusing IMU with odometry).
- Per-axis noise is independently configurable for both `angular_velocity` and `linear_acceleration`, allowing asymmetric noise models where, for instance, the yaw-axis gyro has different characteristics than roll/pitch, matching real MEMS IMU datasheets more closely than an isotropic noise model would.

**Bridging:**

```bash
ros2 run ros_gz_bridge parameter_bridge \
  /imu@sensor_msgs/msg/Imu[gz.msgs.IMU
```

### Sensor Data Flow Through the ECS

```mermaid
flowchart TD
    subgraph PhysicsStep["Physics Step"]
        A[Pose/Velocity Components Updated]
    end
    subgraph SensorsSystem["Sensors System (PostUpdate)"]
        B[Camera: Render Scene from Sensor Pose]
        C[Lidar: Ray-Cast Against Collision Geometry]
        D[IMU: Differentiate Pose/Velocity + Apply Noise Model]
    end
    subgraph Transport["Gazebo Transport"]
        E["gz.msgs.Image"]
        F["gz.msgs.LaserScan"]
        G["gz.msgs.IMU"]
    end
    subgraph Bridge["ros_gz_bridge"]
        H[Type Conversion]
    end
    subgraph ROS["ROS2 Topics"]
        I["sensor_msgs/msg/Image"]
        J["sensor_msgs/msg/LaserScan"]
        K["sensor_msgs/msg/Imu"]
    end
    A --> B --> E --> H --> I
    A --> C --> F --> H --> J
    A --> D --> G --> H --> K
```

Sensor generation occurs in the `PostUpdate` phase of the simulation loop, since sensors read out results at the end of a simulation step rather than influencing the physics computed during that same step — this is why sensor systems only require read-only ECM access.

**Key Points**

- A camera or RGBD sensor will not produce any output at all until the simulation is actively running (unpaused); a common early debugging pitfall is expecting image topics to populate while the simulation is loaded but still paused.
- All three sensor modalities' noise blocks follow the same Gaussian `mean`/`stddev` schema, giving a consistent authoring pattern across otherwise very different underlying rendering/physics computations.

### Validating Sensor Output

```bash
gz topic -l | grep -E "camera|scan|imu"
ros2 topic hz /scan
ros2 run rqt_image_view rqt_image_view /camera/image_raw
```

**Key Points**

- Checking raw Gazebo topics with `gz topic -l` before bridging isolates whether a missing ROS2 topic is a sensor-configuration problem (no Gazebo-side data) or a bridge-configuration problem (data exists but isn't being translated).

**Related Topics**

- Modern Gazebo Sim Architecture
- SDF World and Model Format
- Sensor Noise Modeling and Calibration for Simulation-to-Real Transfer
- `ros_gz_bridge` Message Type Pairing Reference
- Broadcasting and Listening to Transforms (sensor optical frame alignment)