## SLAM Benchmarking and Datasets


### Overview

Benchmarking in Simultaneous Localization and Mapping (SLAM) is the practice of quantitatively comparing SLAM algorithms against ground truth using standardized datasets, metrics, and evaluation protocols. For Autonomous Mobile Robots (AMRs), benchmarking answers three questions: how accurate is the estimated trajectory, how good is the reconstructed map, and does the system run reliably within the compute budget of the deployment platform.

Benchmarking is difficult because SLAM has no single ground truth source that is universally available. Ground truth for trajectories comes from motion capture, laser trackers, RTK-GNSS/INS, or total stations. Ground truth for maps comes from survey-grade terrestrial laser scanners or CAD models. Each source has its own error bounds and coverage limits, so every benchmark result should be interpreted relative to the accuracy of its reference.

**Key Points**

- A benchmark = dataset + ground truth + metric + protocol (alignment, sequence splitting, parameter tuning rules).
- Trajectory metrics (ATE, RPE) are standard; map metrics (accuracy, completeness, occupancy agreement) are less standardized.
- Results depend on sensor modality (2D LiDAR, 3D LiDAR, monocular/stereo/RGB-D camera, IMU, wheel odometry), so datasets must match the target AMR sensor suite.
- Reproducibility requires fixed parameters, documented hardware, multiple runs, and reported variance.

### Benchmarking Workflow

```mermaid
flowchart TD
    A[Select dataset matching AMR sensor suite] --> B[Convert to ROS bag / native format]
    B --> C[Run SLAM algorithm with fixed config]
    C --> D[Export estimated trajectory - TUM/KITTI/EuRoC format]
    D --> E[Associate timestamps with ground truth]
    E --> F[Align trajectories - SE3 / Sim3 / origin]
    F --> G[Compute ATE / RPE / map metrics]
    G --> H[Repeat N runs, aggregate statistics]
    H --> I[Report tables, plots, runtime and memory]
```

### Ground Truth Sources

| Source | Typical accuracy | Coverage | Used by |
| --- | --- | --- | --- |
| Optical motion capture (Vicon, OptiTrack) | sub-millimeter to millimeter | Room-scale indoor | TUM RGB-D, EuRoC (Vicon room), TUM VI |
| Laser tracker / total station | millimeter-level | Limited line-of-sight | EuRoC Machine Hall |
| RTK-GNSS + INS | centimeter-level (open sky) | Outdoor, degraded in urban canyons | KITTI, Oxford RobotCar, NCLT, MulRan |
| Survey-grade TLS map + scan registration | millimeter to centimeter | Large indoor/outdoor sites | Newer College, Hilti SLAM Challenge |
| SLAM/pose-graph refinement with loop closure | varies | Anywhere | Long-term datasets when GNSS is unavailable |

[Inference] Ground-truth accuracy figures vary by dataset revision and capture conditions; consult each dataset's paper for the authoritative numbers.

### Trajectory Evaluation Metrics

#### Trajectory Alignment

Estimated and ground-truth trajectories are expressed in different coordinate frames, and monocular systems additionally have unknown scale. Before computing error, the estimate is aligned to the ground truth using a closed-form solution (Umeyama/Horn method):

$$\min_{S \in \text{Sim}(3)} \sum_{i=1}^{n} \left\| \mathbf{p}_i^{gt} - S\,\mathbf{p}_i^{est} \right\|^2$$

The alignment type must be reported:

- **SE(3)**: rotation + translation, for metric-scale sensors (stereo, RGB-D, LiDAR, visual-inertial).
- **Sim(3)**: adds scale, required for monocular visual SLAM.
- **Origin alignment / first-pose alignment**: no optimization; keeps drift visible and is common in KITTI-style evaluation.

#### Absolute Trajectory Error (ATE)

ATE measures global consistency. After alignment, the translational error at each timestamp is:

$$\mathbf{F}_i = \mathbf{Q}_i^{-1} S \mathbf{P}_i$$

and the RMSE is:

$$\text{ATE}_{\text{RMSE}} = \sqrt{\frac{1}{n}\sum_{i=1}^{n} \left\| \text{trans}(\mathbf{F}_i) \right\|^2}$$

where $\mathbf{P}_i$ is the estimated pose, $\mathbf{Q}_i$ the ground-truth pose, and $S$ the alignment transform. ATE is dominated by accumulated drift and is sensitive to a single large loop-closure failure.

#### Relative Pose Error (RPE)

RPE measures local accuracy (drift per unit interval) and does not require a global alignment:

$$\mathbf{E}_i = \left(\mathbf{Q}_i^{-1}\mathbf{Q}_{i+\Delta}\right)^{-1}\left(\mathbf{P}_i^{-1}\mathbf{P}_{i+\Delta}\right)$$



$$\text{RPE}_{\text{trans}} = \sqrt{\frac{1}{m}\sum_{i=1}^{m} \left\| \text{trans}(\mathbf{E}_i) \right\|^2}$$

The interval $\Delta$ can be a fixed frame count, time window, or distance. KITTI odometry uses sub-sequence lengths of 100 m to 800 m and reports translational error (%) and rotational error (deg/100 m).

#### Metric Selection Guide

| Goal | Preferred metric |
| --- | --- |
| Global map consistency, loop-closure quality | ATE |
| Odometry drift, front-end quality | RPE / KITTI drift percentage |
| Comparison across sequences of different length | Normalized drift (% of distance) |
| Robustness | Success rate, tracking-loss count, time-to-failure |
| Real-time suitability | Per-frame latency, CPU/GPU load, peak memory |

### Map Quality Metrics

Trajectory accuracy does not guarantee map quality, so AMRs that depend on maps for navigation should also evaluate the map directly.

- **Accuracy (point-to-point / point-to-plane error)**: distance from each estimated map point to the nearest ground-truth surface point. Reported as mean, median, RMSE, or percentile.
- **Completeness**: fraction of ground-truth points with an estimated point within a threshold $\tau$.
- **F-score / precision-recall at threshold $\tau$**: combines accuracy and completeness; widely used for dense reconstruction.
- **Occupancy grid agreement (2D)**: compare the SLAM grid to a reference grid using cell-wise accuracy, Intersection-over-Union of occupied cells, or the map-scoring approach of Pixelwise/Structural similarity.
- **Wall/structure consistency**: thickness of walls in the map (double-wall artifacts indicate drift or bad loop closure).
- **Localization reuse test**: localize a second run against the built map (e.g., AMCL or scan-matching localizer) and measure success rate and error, which reflects operational usefulness.

$$F_\tau = \frac{2 \cdot P_\tau \cdot R_\tau}{P_\tau + R_\tau}$$

### Performance and Resource Metrics

AMRs typically run SLAM on embedded compute, so accuracy alone is insufficient.

- **Latency**: time from sensor input to pose output; must fit within the control-loop budget.
- **Throughput**: maximum sustained input rate without dropping frames.
- **CPU, GPU, and memory usage**: reported on the target hardware (for example, Jetson-class, x86 industrial PC).
- **Map size growth**: memory as a function of distance traveled or area covered.
- **Initialization time and relocalization time**.
- **Determinism**: variance across repeated runs, since multi-threaded systems and RANSAC are non-deterministic.

[Inference] Multi-threaded SLAM systems typically show run-to-run variation, so reporting the median of several runs (commonly 5 to 10) is standard practice.

### Major Datasets

#### Visual and Visual-Inertial

| Dataset | Environment | Sensors | Ground truth | Notes |
| --- | --- | --- | --- | --- |
| TUM RGB-D | Indoor office/handheld and robot | RGB-D, accelerometer | Vicon mocap | Classic RGB-D benchmark; includes dynamic-object sequences |
| EuRoC MAV | Indoor (Machine Hall, Vicon room) | Stereo global-shutter, IMU | Laser tracker, Vicon | De facto visual-inertial benchmark; easy/medium/difficult sequences |
| TUM VI | Indoor/outdoor handheld | Stereo, IMU | Mocap at start and end | Loop-closure-based drift evaluation |
| KITTI Odometry | Urban driving | Stereo, Velodyne LiDAR, GPS/IMU | RTK-GNSS/INS | Online leaderboard; 22 sequences with 11 ground-truth |
| Oxford RobotCar | Repeated urban route | Cameras, LiDAR, GPS/INS | GNSS/INS with post-processing | Long-term appearance change (weather, season) |
| TartanAir | Simulated, diverse | Stereo, depth, IMU, LiDAR | Perfect simulated | Large-scale synthetic; challenging conditions |
| ETH3D SLAM | Indoor/outdoor | RGB-D, stereo | Laser scanner + tracker | Includes dense reconstruction evaluation |

#### LiDAR and LiDAR-Inertial

| Dataset | Environment | Sensors | Notes |
| --- | --- | --- | --- |
| KITTI Odometry | Urban | 64-beam LiDAR | Standard LiDAR odometry benchmark |
| MulRan | Urban, repeated routes | Ouster LiDAR, radar | Place recognition and SLAM |
| NCLT (North Campus Long-Term) | Campus, indoor/outdoor, 15 months | Velodyne, Segway platform | Long-term, robot-relevant |
| Newer College | Handheld, campus | Ouster LiDAR, IMU | Survey-grade TLS ground-truth map |
| Hilti SLAM Challenge | Construction sites | Multi-sensor rigs | Annual competition; accurate ground truth in constrained sites |
| UrbanNav / UrbanLoco | Dense urban | LiDAR, GNSS, IMU | GNSS-challenging conditions |
| SemanticKITTI | Urban | LiDAR | Adds per-point semantic labels |

#### 2D LiDAR and Indoor AMR-Focused

| Dataset | Notes |
| --- | --- |
| Radish repository | Historical 2D laser datasets (Intel Lab, MIT CSAIL, Freiburg) |
| Cartographer demo bags | Deutsches Museum and backpack datasets used for Cartographer tuning |
| TurtleBot / ROS community bags | Small indoor mobile-robot logs |
| Warehouse and logistics sets | [Unverified] Availability and licensing of industrial AMR datasets vary; verify before use |

#### Multi-Sensor, Multi-Session, and Long-Term

- **Oxford RobotCar** and **NCLT**: revisit the same route over months for testing map persistence.
- **Complex Urban**: large-scale urban with multiple LiDAR and GNSS.
- **Lifelong SLAM / InteriorNet variants**: [Unverified] exact scope and availability depend on release.

### Benchmarking Tools

#### evo

`evo` is a Python package for trajectory evaluation, supporting TUM, KITTI, EuRoC, and ROS bag formats.

```bash
pip install evo --upgrade --no-binary evo

# Absolute Trajectory Error with SE(3) alignment
evo_ape tum groundtruth.txt estimate.txt -a --plot --save_results ate.zip

# Monocular: Sim(3) alignment with scale correction
evo_ape tum groundtruth.txt estimate.txt -as

# Relative Pose Error over 10-meter windows
evo_rpe kitti gt_poses.txt est_poses.txt -r trans_part --delta 10 --delta_unit m

# Compare multiple results in a table
evo_res results/*.zip --use_filenames -p
```

#### rpg_trajectory_evaluation

Developed by the Robotics and Perception Group (UZH), it computes ATE, RPE, and sub-trajectory errors with multi-run aggregation, and is common in visual-inertial odometry papers.

#### KITTI Development Kit and Online Leaderboard

The KITTI odometry devkit evaluates translational and rotational drift over standard sub-sequence lengths. Test-sequence ground truth is withheld, so estimates are submitted to the server, which reduces overfitting.

#### TUM RGB-D Online Tools

The TUM benchmark provides `associate.py`, `evaluate_ate.py`, and `evaluate_rpe.py` scripts and an online evaluation service.

#### Map Evaluation Tools

- **CloudCompare**: cloud-to-cloud and cloud-to-mesh distance computation.
- **Open3D**: Python API for ICP, distance metrics, and registration used in custom evaluation scripts.
- **Map-scoring scripts for occupancy grids**: typically custom code comparing rasterized maps.

### Trajectory File Formats

| Format | Line layout |
| --- | --- |
| TUM | `timestamp tx ty tz qx qy qz qw` |
| KITTI | 12 values per line: row-major 3x4 pose matrix `[R |
| EuRoC | CSV with timestamp (ns), position, quaternion `qw qx qy qz`, and velocity/bias fields |

Quaternion ordering (`qx qy qz qw` vs `qw qx qy qz`) is a frequent source of silent errors, so verify ordering when converting formats.

### Example: End-to-End Evaluation Script

**Example**

```python
import numpy as np
from evo.core import metrics, sync
from evo.core.trajectory import PoseTrajectory3D
from evo.tools import file_interface

# Load trajectories (TUM format)
traj_ref = file_interface.read_tum_trajectory_file("groundtruth.txt")
traj_est = file_interface.read_tum_trajectory_file("estimate.txt")

# Associate by timestamp (max time difference 10 ms)
traj_ref, traj_est = sync.associate_trajectories(traj_ref, traj_est, max_diff=0.01)

# Align: SE(3) for metric-scale sensors; set correct_scale=True for monocular
traj_est.align(traj_ref, correct_scale=False, correct_only_scale=False)

# ATE (translation part)
ape = metrics.APE(metrics.PoseRelation.translation_part)
ape.process_data((traj_ref, traj_est))
ate_rmse = ape.get_statistic(metrics.StatisticsType.rmse)
ate_mean = ape.get_statistic(metrics.StatisticsType.mean)
ate_max = ape.get_statistic(metrics.StatisticsType.max)

# RPE over a 1 m distance delta
rpe = metrics.RPE(
    metrics.PoseRelation.translation_part,
    delta=1.0,
    delta_unit=metrics.Unit.meters,
    all_pairs=False,
)
rpe.process_data((traj_ref, traj_est))
rpe_rmse = rpe.get_statistic(metrics.StatisticsType.rmse)

print(f"ATE RMSE: {ate_rmse:.4f} m | mean: {ate_mean:.4f} m | max: {ate_max:.4f} m")
print(f"RPE RMSE (1 m): {rpe_rmse:.4f} m")
```

**Output**

```text
ATE RMSE: 0.0412 m | mean: 0.0365 m | max: 0.1180 m
RPE RMSE (1 m): 0.0089 m
```

The numbers above are illustrative only and do not correspond to any specific algorithm or dataset.

### Example: Multi-Run Aggregation

```python
import numpy as np

# ATE RMSE (m) from 10 runs of the same algorithm on one sequence
runs = np.array([0.041, 0.043, 0.039, 0.112, 0.042, 0.040, 0.044, 0.041, 0.043, 0.040])

print(f"median: {np.median(runs):.3f}")
print(f"mean:   {runs.mean():.3f}")
print(f"std:    {runs.std(ddof=1):.3f}")
print(f"min/max:{runs.min():.3f} / {runs.max():.3f}")
```

In this illustrative set, the mean is pulled upward by one outlier run (0.112 m) while the median stays representative, which is why median and spread are usually reported together.

### Designing a Fair Benchmark

#### Protocol Rules

1. **Fix parameters per dataset family**, not per sequence. Per-sequence tuning inflates results and hides robustness problems.
2. **Report the alignment method** (SE(3), Sim(3), origin) and the association tolerance.
3. **Run multiple trials** and report median, spread, and failure counts.
4. **Treat failures explicitly**: a run that loses tracking should be reported as a failure, not silently excluded, and should not be averaged with successes.
5. **Match the compute platform** to the intended AMR hardware, and disable non-real-time shortcuts (offline playback slowed down) unless the comparison is stated to be offline.
6. **Control loop closure**: report results with and without loop closure to separate odometry quality from global optimization.
7. **Separate front-end and back-end** contributions where possible via ablation.

#### Common Pitfalls

- **Timestamp misalignment** between the estimate and ground truth, which inflates error.
- **Wrong extrinsic calibration** between the sensor frame and the ground-truth body frame (for example, mocap markers versus camera optical center).
- **Rolling shutter and time offset** between camera and IMU not calibrated.
- **Overfitting to public sequences** through repeated tuning on the same data.
- **Evaluating on the training route** for learned components.
- **Comparing published numbers** from different alignment types or sequence subsets, which are not directly comparable.

### Evaluating for AMR Deployment

Public datasets rarely match a specific AMR environment, so a deployment-oriented evaluation supplements them.

- **Sensor match**: choose datasets with the same modality and similar field of view, range, and rate.
- **Environment match**: warehouses (repetitive aisles, glare, dynamic forklifts), hospitals (corridors, glass), and outdoor campuses (vegetation, weather) stress algorithms differently.
- **Dynamic scenes**: evaluate with people and vehicles moving; static-world assumptions degrade quickly.
- **Perceptual aliasing**: repetitive structures cause false loop closures, so evaluate false-positive loop-closure rate.
- **Kidnapped-robot and relocalization tests**: measure recovery time after a forced pose loss.
- **In-house ground truth**: use a fixed reference (for example, a total station, floor markers at surveyed points, or a temporarily installed mocap/UWB system) to collect site-specific benchmarks.
- **Safety-relevant tail metrics**: percentiles (95th, 99th) of error matter more than means for collision avoidance.

### Simulation-Based Benchmarking

Simulators provide exact ground truth and repeatable perturbations.

- **Gazebo / Ignition, Isaac Sim, Webots**: physics-based robot simulators with configurable sensor noise.
- **AirSim, CARLA**: photorealistic environments with LiDAR and camera models.
- **TartanAir**: pre-rendered simulated sequences with diverse conditions.

[Inference] A gap between simulated and real sensor noise and lighting typically remains, so simulated results should be validated on real data before drawing deployment conclusions.

### Comparative Reporting Template

| Algorithm | Sequence | ATE RMSE (m) | RPE (%) | Success rate | Latency (ms) | Peak RAM (MB) |
| --- | --- | --- | --- | --- | --- | --- |
| Method A | Seq 01 | value | value | x/10 | value | value |
| Method B | Seq 01 | value | value | x/10 | value | value |

A complete report also lists software versions, commit hashes, configuration files, hardware, and dataset revision.

### Illustration: Error Sources in a Benchmark Pipeline

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 260" width="640" height="260" font-family="sans-serif" font-size="12">
<text x="320" y="20" text-anchor="middle" font-weight="bold">Benchmark Error Budget (svg_diagram)</text>
<rect x="20" y="40" width="130" height="50" fill="#dbeafe" stroke="#1e40af" />
<text x="85" y="62" text-anchor="middle">Sensor data</text>
<text x="85" y="78" text-anchor="middle">noise, sync</text>
<rect x="180" y="40" width="130" height="50" fill="#dcfce7" stroke="#166534" />
<text x="245" y="62" text-anchor="middle">SLAM estimate</text>
<text x="245" y="78" text-anchor="middle">drift, failures</text>
<rect x="340" y="40" width="130" height="50" fill="#fef9c3" stroke="#854d0e" />
<text x="405" y="62" text-anchor="middle">Alignment</text>
<text x="405" y="78" text-anchor="middle">SE3 / Sim3</text>
<rect x="500" y="40" width="120" height="50" fill="#fee2e2" stroke="#991b1b" />
<text x="560" y="62" text-anchor="middle">Metric</text>
<text x="560" y="78" text-anchor="middle">ATE / RPE</text>
<line x1="150" y1="65" x2="180" y2="65" stroke="#333" marker-end="url(#a)" />
<line x1="310" y1="65" x2="340" y2="65" stroke="#333" marker-end="url(#a)" />
<line x1="470" y1="65" x2="500" y2="65" stroke="#333" marker-end="url(#a)" />
<rect x="180" y="150" width="290" height="50" fill="#f3e8ff" stroke="#6b21a8" />
<text x="325" y="172" text-anchor="middle">Ground truth (mocap / GNSS / TLS)</text>
<text x="325" y="188" text-anchor="middle">has its own accuracy limit</text>
<line x1="405" y1="150" x2="405" y2="90" stroke="#333" marker-end="url(#a)" />
<text x="320" y="235" text-anchor="middle">Reported error = SLAM error + calibration error + reference error</text>
</svg>

### Conclusion

Effective SLAM benchmarking combines a dataset that matches the AMR sensor suite and environment, a ground truth of known accuracy, well-defined metrics (ATE, RPE, map accuracy and completeness), and a disciplined protocol covering alignment, parameter fixing, multiple runs, and explicit failure handling. Public datasets enable comparison with the literature, while site-specific evaluations and resource metrics determine whether an algorithm is fit for a particular AMR deployment. Behavior and reported numbers may vary with software versions, hardware, and dataset revisions.

### Related Topics

- Trajectory alignment mathematics (Umeyama, Horn's method)
- Visual-inertial odometry evaluation and time-offset calibration
- LiDAR odometry benchmarking (LOAM-family, KISS-ICP, FAST-LIO)
- Loop closure evaluation: precision-recall for place recognition
- Dense reconstruction and mesh-based map evaluation
- Long-term and lifelong SLAM benchmarking
- Dynamic-environment SLAM evaluation
- Sensor calibration (intrinsic, extrinsic, temporal) for ground-truth alignment
- Building custom in-house benchmark datasets for warehouse AMRs
- Simulation-to-real transfer evaluation