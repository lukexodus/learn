## Sensor Fusion Pipelines Validated in Simulation


### Overview

Sensor fusion combines measurements from multiple heterogeneous sensors (camera, LiDAR, radar, IMU, wheel odometry, GPS/GNSS) to produce a state estimate more accurate and robust than any single sensor could provide alone. Validating these pipelines in simulation allows engineers to test fusion algorithms against known ground truth, inject controlled sensor faults, and exercise rare or dangerous edge cases (sensor dropout, adverse weather, occlusion, EMI interference) that are difficult or unsafe to reproduce physically.

Because a simulator maintains an internal ground-truth world state, every fused estimate can be scored directly against the true trajectory/pose, enabling quantitative accuracy metrics that are otherwise unobtainable without expensive motion-capture-grade instrumentation.

### Key Points

- **Ground-truth-referenced evaluation**: Simulation supplies exact pose, velocity, and object state, allowing direct computation of estimation error rather than relative or qualitative assessment.
- **Fault injection**: Sensor dropout, latency, bias drift, noise inflation, and miscalibration can be injected deterministically and repeatably — impossible to guarantee with physical hardware.
- **Synchronization control**: Multi-rate sensor timing (e.g., camera at 30 Hz, IMU at 200 Hz, LiDAR at 10 Hz) can be modeled precisely, including bus latency and clock skew, to validate the fusion algorithm's time-alignment logic.
- **Determinism and repeatability**: The same scenario can be re-run with a fixed random seed, enabling A/B comparison of fusion algorithm variants under identical conditions.
- **Reduced hardware coupling**: Fusion logic (e.g., an Extended Kalman Filter or factor graph) can be tested against synthetic sensor streams before physical sensors are integrated or even procured.
- **Sim-to-real gap**: [Inference] Performance validated in simulation does not guarantee identical performance on real sensors, since sensor noise models, physical mounting misalignment, and real-world multipath/reflection effects are only approximations of physical sensor behavior.

### Core Fusion Architectures

| Architecture | Description | Typical Application |
| --- | --- | --- |
| Extended Kalman Filter (EKF) | Linearizes nonlinear process/measurement models around current estimate; recursive, low compute cost | IMU + wheel odometry + GPS localization |
| Unscented Kalman Filter (UKF) | Uses sigma-point sampling to better capture nonlinearity than EKF's linearization | Highly nonlinear motion models (aerial robots) |
| Particle Filter | Represents belief as a weighted sample set, handles multimodal/non-Gaussian distributions | Global localization, kidnapped-robot recovery |
| Factor Graph / Smoothing (e.g., iSAM2, GTSAM-based) | Formulates fusion as a nonlinear least-squares optimization over a pose/landmark graph | Visual-inertial odometry, SLAM back-ends |
| Deep fusion networks | Learned fusion of raw or feature-level sensor data via neural architectures | Camera-LiDAR object detection (e.g., BEV fusion) |

### Fusion Levels

- **Low-level (raw) fusion**: Combines raw sensor signals before feature extraction (e.g., stacking LiDAR point cloud with projected camera pixels). Preserves maximum information but is sensitive to calibration error.
- **Feature-level fusion**: Combines extracted features (e.g., detected corners, tracked keypoints, LiDAR clusters) from each sensor into a common representation.
- **Decision/track-level fusion**: Each sensor independently produces object detections/tracks, which are then associated and merged (e.g., via the Hungarian algorithm and covariance intersection).

### EKF Fusion Formulation

For a robot state $x_k$ (pose, velocity) propagated through a motion model $f$ and corrected via measurement model $h$:

**Prediction:**

$$\hat{x}_k^- = f(\hat{x}_{k-1}, u_k)$$



$$P_k^- = F_k P_{k-1} F_k^T + Q_k$$

**Update (per sensor):**

$$K_k = P_k^- H_k^T (H_k P_k^- H_k^T + R_k)^{-1}$$



$$\hat{x}_k = \hat{x}_k^- + K_k(z_k - h(\hat{x}_k^-))$$



$$P_k = (I - K_k H_k) P_k^-$$

Here $Q_k$ is the process noise covariance (motion model uncertainty) and $R_k$ is the measurement noise covariance for a given sensor — both of which are directly parameterizable from the simulator's configured sensor noise models, allowing the filter's tuned covariances to be validated against the simulator's known injected noise distribution.

### Simulation-Based Validation Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 480" font-family="Helvetica, Arial, sans-serif">
<text x="450" y="28" font-size="18" text-anchor="middle" font-weight="bold">Sensor Fusion Validation Loop (svg_diagram)</text>
<rect x="30" y="60" width="200" height="60" rx="6" fill="#dbe9f7" stroke="#2b6cb0" />
<text x="130" y="85" font-size="12" text-anchor="middle" font-weight="bold">Simulated World</text>
<text x="130" y="103" font-size="10" text-anchor="middle">Ground-truth pose/state</text>
<rect x="30" y="150" width="200" height="220" rx="6" fill="#c6f6d5" stroke="#2f855a" />
<text x="130" y="172" font-size="12" text-anchor="middle" font-weight="bold">Simulated Sensors</text>
<text x="130" y="200" font-size="10" text-anchor="middle">Camera (30 Hz)</text>
<text x="130" y="225" font-size="10" text-anchor="middle">LiDAR (10 Hz)</text>
<text x="130" y="250" font-size="10" text-anchor="middle">IMU (200 Hz)</text>
<text x="130" y="275" font-size="10" text-anchor="middle">Wheel Odom (50 Hz)</text>
<text x="130" y="300" font-size="10" text-anchor="middle">GPS (5 Hz)</text>
<text x="130" y="330" font-size="9" text-anchor="middle" font-style="italic">+ noise, latency,</text>
<text x="130" y="344" font-size="9" text-anchor="middle" font-style="italic">dropout injection</text>
<rect x="320" y="150" width="220" height="120" rx="6" fill="#fefcbf" stroke="#b7791f" />
<text x="430" y="180" font-size="12" text-anchor="middle" font-weight="bold">Time Synchronizer</text>
<text x="430" y="200" font-size="10" text-anchor="middle">Buffering, interpolation,</text>
<text x="430" y="215" font-size="10" text-anchor="middle">timestamp alignment</text>
<text x="430" y="235" font-size="10" text-anchor="middle">(e.g., message_filters</text>
<text x="430" y="250" font-size="10" text-anchor="middle">ApproximateTimeSync)</text>
<rect x="320" y="290" width="220" height="100" rx="6" fill="#fed7d7" stroke="#c53030" />
<text x="430" y="315" font-size="12" text-anchor="middle" font-weight="bold">Fusion Algorithm</text>
<text x="430" y="335" font-size="10" text-anchor="middle">EKF / UKF / Factor Graph /</text>
<text x="430" y="350" font-size="10" text-anchor="middle">Deep Fusion Network</text>
<text x="430" y="368" font-size="10" text-anchor="middle">→ Estimated state x̂</text>
<rect x="620" y="150" width="220" height="90" rx="6" fill="#e9d8fd" stroke="#6b46c1" />
<text x="730" y="175" font-size="12" text-anchor="middle" font-weight="bold">Error Metrics</text>
<text x="730" y="195" font-size="10" text-anchor="middle">ATE, RPE, RMSE,</text>
<text x="730" y="210" font-size="10" text-anchor="middle">NEES consistency check</text>
<text x="730" y="225" font-size="10" text-anchor="middle">vs. ground truth x</text>
<rect x="620" y="260" width="220" height="90" rx="6" fill="#e9d8fd" stroke="#6b46c1" />
<text x="730" y="285" font-size="12" text-anchor="middle" font-weight="bold">Scenario Report</text>
<text x="730" y="305" font-size="10" text-anchor="middle">Pass/fail vs. threshold,</text>
<text x="730" y="320" font-size="10" text-anchor="middle">regression comparison</text>
<text x="730" y="335" font-size="10" text-anchor="middle">across algorithm versions</text>
<line x1="130" y1="120" x2="130" y2="150" stroke="#333" stroke-width="1.5" marker-end="url(#arrow2)" />
<line x1="230" y1="220" x2="320" y2="210" stroke="#333" stroke-width="1.5" marker-end="url(#arrow2)" />
<line x1="430" y1="270" x2="430" y2="290" stroke="#333" stroke-width="1.5" marker-end="url(#arrow2)" />
<line x1="540" y1="330" x2="620" y2="195" stroke="#333" stroke-width="1.5" marker-end="url(#arrow2)" />
<line x1="130" y1="90" x2="620" y2="195" stroke="#666" stroke-width="1.2" stroke-dasharray="5,4" marker-end="url(#arrow2)" />
<text x="400" y="110" font-size="9" fill="#666">ground truth (for scoring, not fed to filter)</text>
<line x1="730" y1="240" x2="730" y2="260" stroke="#333" stroke-width="1.5" marker-end="url(#arrow2)" />
</svg>

### Evaluation Metrics

- **Absolute Trajectory Error (ATE)**: RMSE between the estimated trajectory and ground-truth trajectory after alignment (e.g., via Umeyama alignment for scale/rotation/translation).

$$\text{ATE}_{RMSE} = \sqrt{\frac{1}{N}\sum_{i=1}^{N} \| \hat{p}_i - p_i \|^2}$$

- **Relative Pose Error (RPE)**: Measures local drift over fixed time intervals $\Delta$, useful for assessing odometric consistency independent of global drift.

$$\text{RPE}_i = (\hat{p}_{i}^{-1}\hat{p}_{i+\Delta}) \ominus (p_i^{-1}p_{i+\Delta})$$

- **Normalized Estimation Error Squared (NEES)**: Assesses filter consistency — whether the estimated covariance $P_k$ correctly reflects actual error magnitude.

$$\text{NEES}_k = (x_k - \hat{x}_k)^T P_k^{-1} (x_k - \hat{x}_k)$$

A well-tuned filter's average NEES should fall within a chi-squared confidence bound for the state dimension; consistent overconfidence (NEES too high) or underconfidence (NEES too low) indicates miscalibrated $Q$/$R$ matrices — a diagnosis only practical when ground truth is available, as it is in simulation.

### Example: ROS 2 + Gazebo/Ignition Fusion Validation Setup

```python
# robot_localization EKF node configuration (params.yaml)
ekf_filter_node:
  ros__parameters:
    frequency: 50.0
    two_d_mode: false
    odom0: /wheel_odom
    odom0_config: [true, true, false,   # x, y, z
                   false, false, true,  # roll, pitch, yaw
                   true, true, false,   # vx, vy, vz
                   false, false, true,  # vroll, vpitch, vyaw
                   false, false, false] # ax, ay, az
    imu0: /imu/data
    imu0_config: [false, false, false,
                  true, true, true,
                  false, false, false,
                  true, true, true,
                  true, true, true]
    imu0_remove_gravitational_acceleration: true
```

```python
# Fault-injection scenario script: drop IMU stream for 2s to test resilience
import rclpy
from rclpy.node import Node

class ImuDropoutInjector(Node):
    def __init__(self):
        super().__init__('imu_dropout_injector')
        self.sub = self.create_subscription(Imu, '/imu/raw', self.cb, 10)
        self.pub = self.create_publisher(Imu, '/imu/data', 10)
        self.dropout_active = False

    def cb(self, msg):
        if not self.dropout_active:
            self.pub.publish(msg)  # pass through unless dropout window active

    def trigger_dropout(self, duration_sec):
        self.dropout_active = True
        self.create_timer(duration_sec, self._end_dropout)

    def _end_dropout(self):
        self.dropout_active = False
```

```python
# Post-run evaluation using evo (trajectory evaluation library)
# evo_ape tum ground_truth.tum estimated.tum -a --plot --save_results results.zip
```

### Fault Injection Scenarios for Fusion Robustness Testing

| Fault Type | Injection Method | Validates |
| --- | --- | --- |
| Sensor dropout | Suppress message publication for a time window | Filter's ability to fall back on remaining sensors, covariance growth handling |
| Latency spike | Delay message timestamps/publication | Time-synchronization and buffering logic |
| Bias drift | Add slowly growing offset to IMU/odometry readings | Bias-state estimation (if modeled) or long-term drift behavior |
| Miscalibration | Offset extrinsic transform (camera-to-IMU, LiDAR-to-base_link) | Sensitivity to calibration error, need for online calibration |
| Outlier/spoofed measurement | Inject single large erroneous reading | Outlier rejection (e.g., Mahalanobis distance gating, RANSAC) |
| Partial occlusion | Simulate LiDAR/camera FOV blockage | Degraded-mode fusion weighting |

### Validation Workflow

```mermaid
flowchart TD
    A[Define test scenario + ground truth trajectory] --> B[Configure simulated sensor suite + noise models]
    B --> C[Run baseline scenario, no faults]
    C --> D[Record fused estimate + ground truth]
    D --> E[Compute ATE, RPE, NEES]
    E --> F{Meets accuracy threshold?}
    F -- No --> G[Tune filter Q/R or algorithm]
    G --> C
    F -- Yes --> H[Inject fault scenario: dropout, latency, bias]
    H --> I[Re-run and re-evaluate metrics]
    I --> J{Degrades gracefully?}
    J -- No --> G
    J -- Yes --> K[Regression suite: lock scenario for CI]
    K --> L[Re-validate on real sensor data / hardware-in-the-loop]
```

### Common Simulation Tooling

- **Gazebo/Ignition + ROS 2**: `robot_localization` (EKF/UKF), `sensor_msgs`, GPS/IMU/LiDAR plugins with configurable Gaussian noise.
- **NVIDIA Isaac Sim**: Synthetic multi-sensor rigs with physically based noise models, integrated with Isaac ROS fusion nodes.
- **CARLA**: Vehicle-centric sensor suites (camera, LiDAR, radar, GNSS, IMU) with weather/lighting variation for autonomous driving fusion stacks.
- **AirSim**: Aerial/ground vehicle sensor simulation with configurable IMU/GPS noise for UAV state estimation validation.
- **evo / rpg_trajectory_evaluation**: Standalone trajectory evaluation libraries for computing ATE/RPE from recorded ground-truth and estimated trajectories (TUM/KITTI format).

### Design Considerations

- **Noise model realism**: The fidelity of validation is bounded by how well the simulator's sensor noise models (Gaussian, bias random walk, quantization, multipath) match real sensor error characteristics; overly clean simulated noise can mask fusion weaknesses that appear only on real hardware.
- **Hardware-in-the-loop (HIL) bridging**: A common intermediate validation step feeds real sensor data (or real sensor drivers) into a simulated world/state estimator, isolating fusion algorithm bugs from full physical deployment risk.
- **Extrinsic/intrinsic calibration parity**: Simulated sensor mounting transforms and intrinsics should mirror the physical robot's calibrated values, since fusion algorithms are highly sensitive to extrinsic transform accuracy.
- **Behavior may vary**: [Unverified] The exact accuracy improvement from simulation-based tuning to real-world deployment depends heavily on the specific noise-model-to-hardware match and is not guaranteed to generalize across different sensor makes/models.

### Next Steps

- IMU/GPS/LiDAR noise modeling techniques (Allan variance-derived noise parameters)
- Time synchronization strategies for multi-rate sensor streams
- Kalman filter tuning and consistency analysis (NEES/NIS)
- Hardware-in-the-loop (HIL) testing architectures
- Visual-inertial odometry (VIO) and SLAM back-end validation
- Domain randomization for sensor noise robustness training