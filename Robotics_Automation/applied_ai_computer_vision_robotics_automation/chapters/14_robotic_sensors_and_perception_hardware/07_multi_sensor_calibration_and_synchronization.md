## Multi-Sensor Calibration and Synchronization


### Overview

Multi-sensor perception systems (camera + LiDAR + IMU + radar, etc.) require two distinct alignment processes to produce coherent fused data: **calibration** (determining the geometric/optical relationship between sensors and the world) and **synchronization** (aligning sensor measurements in time). Errors in either domain propagate directly into downstream state estimation and object detection, often in ways that are subtle and difficult to diagnose without dedicated validation procedures.

### Calibration Categories

#### Intrinsic Calibration

Determines a sensor's internal optical/geometric parameters, independent of its mounting.

**Camera Intrinsics**

- **Key Points**: recovers focal length ($f_x, f_y$), principal point ($c_x, c_y$), and lens distortion coefficients (radial $k_1, k_2, k_3$ and tangential $p_1, p_2$)
- Standard approach: capture a planar checkerboard (or ChArUco/AprilTag board) from multiple poses and angles, then solve via Zhang's method to recover the camera matrix $K$:

$$K = \begin{bmatrix} f_x & 0 & c_x \\ 0 & f_y & c_y \\ 0 & 0 & 1 \end{bmatrix}$$

- Distortion model (standard radial-tangential):

$$x_{corrected} = x(1 + k_1r^2 + k_2r^4 + k_3r^6) + [2p_1xy + p_2(r^2+2x^2)]$$

**LiDAR Intrinsics**

- Manufacturer-calibrated per-channel angle offsets and range-correction curves; typically factory-provided but should be validated periodically, as [Inference] mechanical shock or thermal cycling can shift per-channel angular offsets slightly over a unit's operating lifetime

**IMU Intrinsics**

- Accelerometer/gyroscope scale factor, axis misalignment (non-orthogonality), and bias estimation, typically via a 6-axis "cube" calibration procedure or Allan variance analysis to characterize noise density and bias instability

#### Extrinsic Calibration

Determines the rigid-body transformation (rotation $R$ and translation $t$) between two sensors' coordinate frames:

$$T = \begin{bmatrix} R & t \\ 0 & 1 \end{bmatrix} \in SE(3)$$

**Camera-Camera (Stereo) Extrinsics**

- Recovers baseline and relative rotation between two cameras using shared checkerboard observations, essential for accurate stereo triangulation; small errors in relative rotation between the two cameras produce disproportionately large depth errors at long range

**Camera-LiDAR Extrinsics**

- **Key Points**: aligns dense-but-semantically-rich camera pixels with sparse-but-metrically-accurate LiDAR points
- Common approaches: target-based methods using planar checkerboards or specially-designed 3D targets visible to both sensors, and targetless methods that align edges/features detected independently in both modalities
- This transformation is required to project LiDAR points into the image plane (or vice versa) for tasks like colorized point clouds or LiDAR-guided depth completion

**Camera-IMU Extrinsics**

- Critical for visual-inertial odometry (VIO); typically solved jointly with time offset estimation (below) since visual and inertial data have fundamentally different noise characteristics and update rates
- Standard tools: Kalibr, an open-source calibration toolbox that jointly estimates camera intrinsics, camera-IMU extrinsics, and time offset using a moving checkerboard/AprilTag grid observed by both sensors

**LiDAR-IMU Extrinsics**

- Necessary for LiDAR-inertial odometry (LIO) systems; typically solved via motion-based hand-eye calibration, aligning the ego-motion trajectory estimated independently by each sensor

### Synchronization

#### Why Synchronization Matters

Sensors operating at different rates and with different internal latencies produce measurements that are not simultaneous even if triggered "at the same time." On a moving platform, even a 10 ms timing offset between a camera and LiDAR can produce several centimeters of spatial misalignment at typical vehicle speeds — [Inference] the exact magnitude of this effect is platform-speed-dependent and becomes more pronounced at higher velocities or angular rates.

#### Hardware Synchronization

- **Key Points**: uses a shared physical trigger signal (typically a PPS — pulse-per-second — signal from GNSS, or a dedicated hardware trigger board) to fire multiple sensors' capture simultaneously
- Preferred method when available, since it eliminates software-induced jitter (OS scheduling delays, USB/Ethernet transmission latency)
- Common implementation: a GNSS receiver provides a PPS signal distributed to cameras (via hardware trigger input) and a LiDAR unit (via its native PPS/NMEA sync input), while an FPGA or microcontroller-based sync board fans out the trigger to additional sensors lacking native GNSS sync support

#### Software Synchronization

- Timestamps each sensor packet upon arrival at a common host clock, then aligns streams post-hoc via interpolation or nearest-neighbor matching
- **Key Points**: simpler to implement (no dedicated hardware), but subject to variable latency from OS-level buffering, driver overhead, and transport-layer delays (USB vs. Ethernet vs. serial)
- Message-filter approaches (e.g., ROS's `message_filters` package with `ApproximateTimeSynchronizer`) bucket incoming messages by timestamp proximity within a configurable slop window

#### Time Offset Estimation

Even with hardware triggering, small residual time offsets between sensors (e.g., due to differing internal processing pipelines) are common and must be explicitly estimated:

- **Continuous-time trajectory methods**: fit a continuous spline to the estimated trajectory from one sensor and optimize the temporal offset that best aligns it with the trajectory implied by a second sensor's motion
- Jointly estimated alongside extrinsics in toolboxes like Kalibr, since spatial and temporal misalignment can otherwise be conflated during optimization (an uncorrected extrinsic rotation error can partially "absorb" into an incorrect time offset estimate, and vice versa)

### Calibration and Synchronization Pipeline

```mermaid
flowchart TD
    A[Mount sensors rigidly on platform] --> B[Intrinsic calibration per sensor]
    B --> C[Hardware sync wiring: PPS/trigger distribution]
    C --> D[Collect joint calibration dataset: checkerboard/AprilTag motion sequence]
    D --> E[Extrinsic calibration: solve SE3 transforms between sensor pairs]
    E --> F[Time offset estimation: joint spatiotemporal optimization]
    F --> G[Validate: reproject LiDAR onto image, check IMU-visual consistency]
    G --> H{Reprojection error acceptable?}
    H -->|No| D
    H -->|Yes| I[Deploy calibration file to runtime fusion pipeline]
```

### Extrinsic Transform Chain (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 300">
\<style\>
.node { fill: #eef3fb; stroke: #4a6fa5; stroke-width: 1.5; }
.label { font-family: sans-serif; font-size: 13px; fill: #222; }
.tf { font-family: sans-serif; font-size: 12px; fill: #b8860b; font-style: italic; }
\</style\>
<rect class="node" x="30" y="120" width="140" height="50" />
<text class="label" x="100" y="150" text-anchor="middle">Robot Base</text>
<rect class="node" x="260" y="30" width="140" height="50" />
<text class="label" x="330" y="60" text-anchor="middle">IMU Frame</text>
<rect class="node" x="260" y="210" width="140" height="50" />
<text class="label" x="330" y="240" text-anchor="middle">LiDAR Frame</text>
<rect class="node" x="530" y="120" width="140" height="50" />
<text class="label" x="600" y="150" text-anchor="middle">Camera Frame</text>
<line x1="170" y1="135" x2="260" y2="60" stroke="#555" stroke-width="1.5" marker-end="url(#ar)" />
<text class="tf" x="185" y="90">T_imu_base</text>
<line x1="170" y1="155" x2="260" y2="230" stroke="#555" stroke-width="1.5" marker-end="url(#ar)" />
<text class="tf" x="180" y="205">T_lidar_base</text>
<line x1="400" y1="60" x2="530" y2="135" stroke="#555" stroke-width="1.5" marker-end="url(#ar)" />
<text class="tf" x="415" y="95">T_cam_imu</text>
<line x1="400" y1="230" x2="530" y2="155" stroke="#555" stroke-width="1.5" marker-end="url(#ar)" />
<text class="tf" x="410" y="210">T_cam_lidar</text>
</svg>

### Validation Techniques

- **Reprojection error**: project LiDAR points into the camera image using the estimated extrinsics and visually/quantitatively check alignment against known edges (e.g., building corners, checkerboard edges); reprojection error in pixels is a standard quantitative metric
- **Cross-sensor consistency checks**: for VIO/LIO systems, compare short-term trajectory estimates derived independently from each sensor pair — persistent divergence indicates residual extrinsic or time-offset error
- **Repeatability testing**: re-run calibration multiple times with varied target poses; high variance across runs indicates insufficient observation diversity (e.g., checkerboard shown only in a narrow range of angles/depths, which under-constrains the optimization)

### Example

A drone platform combining a global-shutter camera, a solid-state LiDAR, and an IMU for autonomous inspection:

1. Camera intrinsics calibrated once in a lab using a checkerboard at 15+ poses spanning the full image FOV
2. Hardware PPS trigger line routed from a GNSS module to both the camera's external trigger input and the LiDAR's sync port, ensuring frame-level temporal alignment
3. Camera-LiDAR extrinsics solved using an AprilTag-based 3D calibration target, with reprojection error validated below 1.5 pixels RMS
4. Camera-IMU extrinsics and time offset jointly estimated via Kalibr using a hand-held figure-eight motion sequence exciting all IMU axes

### Conclusion

Calibration establishes *where* each sensor's measurements exist in a common spatial reference frame, while synchronization establishes *when* those measurements were actually taken relative to one another. Both must be solved — and their solutions validated independently — before multi-sensor fusion outputs (localization, object detection, mapping) can be trusted, since spatial and temporal errors compound and are difficult to distinguish from each other in the final fused output.

### Related Topics

- Visual-inertial odometry (VIO) and LiDAR-inertial odometry (LIO) algorithms
- Kalibr and other open-source calibration toolboxes
- ROS `message_filters` and `ApproximateTimeSynchronizer`
- Allan variance analysis for IMU noise characterization
- Hand-eye calibration formulations (AX=XB problem)
- Sensor fusion architectures (Kalman filter, factor graph optimization)
- Online (continuous) self-calibration for long-duration deployed systems