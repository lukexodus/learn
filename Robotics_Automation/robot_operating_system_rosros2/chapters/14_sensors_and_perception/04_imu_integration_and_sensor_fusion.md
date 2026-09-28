## IMU Integration and Sensor Fusion


### Overview

An IMU (Inertial Measurement Unit) reports angular velocity and linear acceleration, typically at high rates (100–1000 Hz), directly from onboard gyroscopes and accelerometers. Unlike position sensors, an IMU cannot directly report a robot's pose — pose must be obtained by numerically integrating its rate measurements, a process that accumulates error over time. Sensor fusion combines the IMU's high-rate but drift-prone estimates with lower-rate, drift-free (or lower-drift) sources — wheel odometry, GPS, visual odometry — to produce a pose estimate more accurate and temporally responsive than any single source alone. This is the standard justification for the `robot_localization` package and the Extended Kalman Filter (EKF) architecture common throughout ROS2 navigation stacks.

### The `sensor_msgs/msg/Imu` Message



```
Header header
geometry_msgs/Quaternion orientation
float64[9] orientation_covariance
geometry_msgs/Vector3 angular_velocity
float64[9] angular_velocity_covariance
geometry_msgs/Vector3 linear_acceleration
float64[9] linear_acceleration_covariance
```

**Key Points**

- `orientation` is optional — many raw IMUs report only angular velocity and linear acceleration, with orientation left as an identity quaternion or unset; if `orientation_covariance[0]` is set to `-1`, this signals to consumers that orientation data is not available and should be ignored, rather than the identity quaternion being mistaken for an actual zero-orientation reading.
- All three covariance fields are 3×3 row-major matrices flattened into 9-element arrays, and correctly populating them (rather than leaving them at all-zero) is essential for any Kalman-filter-based fusion, since the filter uses these values to weight the IMU's contribution relative to other sensors.

### Why Raw IMU Data Requires Integration

Linear acceleration alone gives no position information directly; velocity and position require successive integration:

$$v(t) = v_0 + \int_0^t a(\tau)\, d\tau \qquad p(t) = p_0 + \int_0^t v(\tau)\, d\tau$$

Similarly, orientation is obtained by integrating angular velocity over time (commonly using quaternion integration to avoid gimbal lock):

$$q(t + \Delta t) \approx q(t) + \frac{1}{2} q(t) \otimes \begin{bmatrix} 0 \\ \boldsymbol{\omega} \end{bmatrix} \Delta t$$

**Key Points**

- Every integration step accumulates the sensor's measurement noise and, critically, any constant or slowly-varying **bias** in the raw readings — a small constant bias in angular velocity integrates into steadily growing orientation error over time, which is the fundamental reason IMU-only dead reckoning is unsuitable as a robot's sole pose source over any appreciable duration.
- `[Inference]` This drift characteristic is why an IMU is almost always fused with at least one additional, non-drifting or slower-drifting reference (wheel odometry, GPS, visual features) rather than used standalone, since the fusion process allows the other source to periodically correct the IMU-integrated estimate before drift accumulates to an unacceptable magnitude.

### Extended Kalman Filter Fusion Architecture

The Extended Kalman Filter is the standard technique for fusing multiple asynchronous, noisy sensor sources into a single consistent state estimate, alternating between a **prediction** step (propagating the state forward using a motion model, commonly driven by IMU data) and an **update** step (correcting the predicted state whenever a new measurement — odometry, GPS — arrives, weighted by each source's covariance):

```mermaid
flowchart TD
    subgraph Inputs
        IMU["/imu/data<br/>(high rate)"]
        Odom["/wheel/odometry<br/>(medium rate)"]
        GPS["/gps/fix<br/>(low rate)"]
    end
    subgraph EKF["Extended Kalman Filter (robot_localization)"]
        Predict[Prediction Step:<br/>propagate state using motion model]
        Update[Update Step:<br/>correct with new measurement,<br/>weighted by covariance]
    end
    IMU --> Predict
    Odom --> Update
    GPS --> Update
    Predict --> Update
    Update --> Output["/odometry/filtered"]
    Output -.->|feeds back| Predict
```

**Key Points**

- A sensor's covariance directly determines how strongly it influences the fused estimate: a source reporting low covariance (high confidence) pulls the fused estimate toward its measurement more strongly than a source reporting high covariance (low confidence) — this is why correctly calibrated covariance values matter more to fusion quality than the raw accuracy of any single sensor in isolation.
- The prediction step commonly runs at the IMU's high update rate (providing smooth, responsive state estimates between slower updates), while the correction step only executes when a new odometry or GPS message actually arrives, naturally handling sensors publishing at different, asynchronous rates within the same filter.

### `robot_localization` Package Configuration

`robot_localization` provides both an EKF and an Unscented Kalman Filter (UKF) node, configured via YAML specifying which fields of each input source to trust:

```yaml
ekf_filter_node:
  ros__parameters:
    frequency: 30.0
    two_d_mode: true
    publish_tf: true

    odom0: /wheel/odometry
    odom0_config: [true,  true,  false,
                   false, false, true,
                   true,  false, false,
                   false, false, true,
                   false, false, false]

    imu0: /imu/data
    imu0_config: [false, false, false,
                  false, false, false,
                  false, false, false,
                  false, false, true,
                  true,  false, false]
```

**Key Points**

- The 15-element boolean config array per input source selects which state variables (x, y, z, roll, pitch, yaw, and their velocities/accelerations) that source is trusted to contribute — this is how a designer explicitly tells the filter, for example, to trust wheel odometry for x/y position and forward velocity but trust the IMU rather than odometry for yaw rate, reflecting each sensor's actual strengths.
- `two_d_mode: true` constrains the filter to planar operation (ignoring z, roll, pitch), which is standard for ground robots and prevents small IMU tilt noise from injecting spurious drift into a planar pose estimate that has no physical out-of-plane motion to explain.
- Setting `publish_tf: true` makes the fusion node itself the broadcaster of the `odom` → `base_link` transform, meaning a separately-running wheel-odometry-only broadcaster should generally not also publish that same transform, to avoid the two-broadcasters-for-one-frame conflict.

### IMU Frame Conventions

An IMU's physical mounting orientation relative to the robot's `base_link` frame must be captured correctly, typically via a static transform, since angular velocity and linear acceleration are reported in the IMU's own local axes:

```xml
<sensor name="imu" type="imu">
  <pose>0 0 0.05 0 0 0</pose>  <!-- mounting offset relative to parent link -->
</sensor>
```

**Key Points**

- REP-103 establishes the standard ROS convention of x-forward, y-left, z-up for a robot's body frames; an IMU physically mounted with a different native axis orientation must have its raw readings rotated into this convention, either in the driver itself or via an explicit static transform, before fusion — a mismatched IMU frame convention is a common source of a fused estimate that drifts or oscillates in ways that trace back to a sign or axis-swap error rather than a genuine sensor fault.

### Complementary Filters as a Lightweight Alternative

For applications not requiring full multi-sensor EKF fusion, a **complementary filter** combines high-pass-filtered gyroscope integration (responsive, but drifts) with low-pass-filtered accelerometer-derived tilt (drift-free over time, but noisy and slow to respond) using a simple weighted blend:

$$\theta_{fused} = \alpha (\theta_{prev} + \omega \, \Delta t) + (1 - \alpha)\,\theta_{accel}$$

where $\alpha$ is close to 1 (e.g., 0.98), heavily weighting the responsive gyro-integrated estimate while still letting the accelerometer's drift-free tilt slowly correct accumulated gyro bias.

**Key Points**

- `[Inference]` A complementary filter is computationally far cheaper than an EKF and is commonly sufficient for simple orientation estimation (e.g., stabilizing a camera gimbal) where full 3D pose fusion with other sensor sources isn't required, but it does not naturally extend to fusing arbitrary additional sensors the way an EKF architecture does, making the EKF the standard choice once more than orientation-only estimation is needed.

### Common IMU Fusion Failure Modes

| Symptom | Likely Cause |
| --- | --- |
| Fused yaw drifts steadily over time | Uncorrected gyro bias with no yaw-correcting source in the fusion configuration |
| Fused pose oscillates or "jumps" | Mismatched IMU frame convention, or incorrect/inconsistent covariance values across sources |
| Fused estimate lags real motion | `two_d_mode` misconfiguration, or `frequency` set too low relative to actual sensor rates |
| EKF diverges entirely | Poorly initialized covariance, inconsistent timestamps across fused sources (see time synchronization) |

**Related Topics**

- Simulating Cameras, Lidar, and IMU
- Time Synchronization Across Transforms
- Sensor Driver Integration Patterns
- `robot_localization` EKF/UKF Configuration Deep Dive
- Wheel Odometry and Dead Reckoning Fundamentals