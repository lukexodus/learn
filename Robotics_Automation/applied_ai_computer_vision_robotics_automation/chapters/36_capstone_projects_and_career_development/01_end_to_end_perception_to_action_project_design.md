## End to End Perception to Action Project Design


### Overview

An end-to-end perception-to-action project is a robotic or automation system in which sensor data is converted into a scene understanding, that understanding is converted into a decision or plan, and the plan is executed by an actuator, with the result observed again by the sensors. This closed loop is the defining structure of applied robotics and computer vision (CV), and it is the natural scope for a capstone project because it forces integration of every layer: sensing, calibration, perception models, state estimation, planning, control, safety, evaluation, and deployment.

This reference presents a complete design methodology. It covers problem scoping, requirements and metrics, system architecture, sensing and calibration, perception pipelines, coordinate frames and geometry, planning and control, learning-based alternatives, simulation and data strategy, middleware, safety and fault handling, testing and evaluation, project management, and portfolio and career presentation. A worked reference design (vision-guided pick-and-place) is included with runnable code sketches.

**Key Points**

- A capstone succeeds when the **closed loop works reliably and measurably**, not when an individual model reaches a high benchmark score.
- Define the task, the operating envelope, and the success metrics **before** choosing models or hardware.
- Most integration failures originate in **calibration, timing, coordinate frames, and latency**, not in the neural network.
- Build the loop **incrementally** (a thin vertical slice first), then improve each stage.
- Instrument everything: logs, replayable datasets, and per-stage metrics make debugging and evaluation possible.
- Safety, failure handling, and honest reporting of limitations are part of the design, not afterthoughts.

---

### The Perception-to-Action Loop

The canonical loop has five functional stages plus a feedback path.

| Stage | Function | Typical Outputs |
| --- | --- | --- |
| **Sense** | Acquire raw data from cameras, depth sensors, LiDAR, IMU, encoders, force/torque sensors | Images, point clouds, joint states, wrench |
| **Perceive** | Extract task-relevant information | Detections, segmentation masks, 6-DoF poses, keypoints, depth maps |
| **Estimate / Model** | Fuse and maintain a world state | Object tracks, occupancy maps, robot pose, uncertainty |
| **Decide / Plan** | Choose goals, sequences, and trajectories | Grasp selection, task plan, collision-free trajectory |
| **Act** | Execute commands and regulate them with feedback | Joint torques/velocities, gripper commands, base velocities |

The loop closes because actions change the environment, which the sensors then observe. Two feedback patterns are common:

- **Look-then-move (open-loop perception):** perceive once, plan, execute blindly. Simple, but sensitive to calibration error and scene change.
- **Visual servoing / continuous closed loop:** perception runs during execution and corrects the motion in real time. More robust to calibration error but demanding on latency and stability.

```mermaid
flowchart LR
    S[Sensors: RGB-D, IMU, Encoders, F/T] --> P[Perception: Detection, Segmentation, Pose]
    P --> E[State Estimation and World Model]
    E --> D[Decision and Planning]
    D --> C[Control and Actuation]
    C --> R[Robot and Environment]
    R --> S
    E -. uncertainty .-> D
    M[Monitoring, Safety, Logging] -. supervises .-> P
    M -. supervises .-> D
    M -. supervises .-> C
```

---

### Phase 1: Problem Definition and Scoping

#### Choosing a Project

A good capstone problem has these properties:

- **Bounded:** a clearly limited object set, workspace, and task variety.
- **Measurable:** success can be computed automatically from trials.
- **Integrative:** it exercises perception, planning, and control together.
- **Feasible:** hardware and data are attainable within the time budget.
- **Demonstrable:** results can be shown in a short video and a reproducible repository.

Illustrative project archetypes:

| Archetype | Perception | Action | Difficulty Drivers |
| --- | --- | --- | --- |
| Vision-guided pick-and-place | Object detection and pose from RGB-D | Arm motion planning, grasping | Calibration, grasp reliability |
| Sorting and inspection line | Classification, defect detection | Diverter/arm actuation | Throughput, false-reject rate |
| Mobile robot navigation to visual goals | Semantic segmentation, SLAM | Path planning, velocity control | Localization drift, dynamic obstacles |
| Visual servoing to a target | Keypoint or marker tracking | Real-time end-effector control | Latency, stability |
| Human-aware collaborative task | Pose estimation of humans, hand tracking | Speed/separation monitoring, handover | Safety certification concerns, latency |
| Aerial or drone inspection | Detection, tracking | Flight control, waypoint following | Real-time compute, weather |

#### Problem Statement Template

Write a one-paragraph statement covering: the task, the environment, the robot and sensors, the operating conditions, and what "done" means.

> "Given a fixed-height table workspace and a 6-DoF arm with a parallel gripper and a wrist-mounted RGB-D camera, the system shall detect, grasp, and place up to five known object categories from a cluttered bin into labeled trays, achieving at least 90% pick success at a minimum throughput of 6 picks per minute, under indoor lighting variation of 200–800 lux."

#### Operating Design Domain (ODD)

Explicitly define the conditions under which the system is expected to work, and the conditions where it is not:

- Object set, size and weight limits, materials (transparent, reflective, deformable objects are difficult cases).
- Lighting range, background variability, occlusion level.
- Workspace geometry and reachability.
- Human presence and interaction assumptions.
- Speed and payload limits.

Stating the ODD keeps the project honest and makes failures interpretable: an out-of-ODD failure is a scoping fact, while an in-ODD failure is a design defect.

---

### Phase 2: Requirements and Metrics

#### Requirement Categories

- **Functional:** what the system must do (detect, grasp, place).
- **Performance:** accuracy, success rate, throughput, latency.
- **Robustness:** tolerance to lighting, clutter, sensor noise, and object variation.
- **Safety:** stop conditions, speed limits, and collision behavior.
- **Resource:** compute budget, power, cost, memory.
- **Operational:** setup time, recovery from failure, maintainability.

#### Metrics at Each Level

Track metrics per stage **and** end-to-end, so failures can be attributed.

| Level | Example Metrics |
| --- | --- |
| Perception | mAP, precision/recall, mask IoU, pose error (translation in mm, rotation in degrees), depth error |
| State estimation | Track ID switches, localization RMSE, latency |
| Planning | Planning success rate, planning time, path length, collision count |
| Control | Tracking error, settling time, overshoot |
| End-to-end | Task success rate, cycle time, throughput, intervention rate, mean time between failures |

For success-rate claims, report confidence intervals rather than bare percentages. For $n$ trials with $k$ successes and observed rate $\hat{p} = k/n$, a Wilson score interval is preferable to the normal approximation when $n$ is small:

$$\hat{p}_{\text{Wilson}} = \frac{\hat{p} + \frac{z^2}{2n} \pm z\sqrt{\frac{\hat{p}(1-\hat{p})}{n} + \frac{z^2}{4n^2}}}{1 + \frac{z^2}{n}}$$

where $z \approx 1.96$ for a 95% interval. For example, 18 successes in 20 trials yields an observed rate of 90% but a 95% Wilson interval of roughly 70% to 97%, which shows that 20 trials cannot support a strong reliability claim. [Inference: exact interval endpoints should be computed with a statistics library; the approximate range is given for intuition.]

#### Latency Budget

A closed loop has an end-to-end latency budget that should be allocated across stages:

$$T_{\text{loop}} = T_{\text{capture}} + T_{\text{transfer}} + T_{\text{perception}} + T_{\text{planning}} + T_{\text{command}} + T_{\text{actuation}}$$

For a look-then-move pick, the latency budget is loose (hundreds of milliseconds to seconds). For visual servoing, the loop typically needs to run at tens of hertz or faster, and delay reduces the stability margin of the control loop. [Inference: the required rate depends on the plant dynamics and controller design.]

---

### Phase 3: System Architecture

#### Layered Architecture

Separate concerns so that each layer can be tested, replaced, and simulated independently.

```mermaid
flowchart TB
    subgraph Application["Application Layer"]
        TASK[Task Manager / Behavior Tree or State Machine]
    end
    subgraph Cognition["Perception and Planning Layer"]
        PERC[Perception Nodes]
        WM[World Model / Scene Graph]
        PLAN[Motion and Grasp Planner]
    end
    subgraph Control["Control Layer"]
        TRAJ[Trajectory Generation]
        CTRL[Low-level Controllers]
    end
    subgraph HW["Hardware Abstraction Layer"]
        CAM[Camera Drivers]
        ARM[Robot Driver]
        GRIP[Gripper Driver]
    end
    subgraph Cross["Cross-Cutting"]
        SAFE[Safety Monitor / E-Stop]
        LOG[Logging and Telemetry]
        CFG[Configuration and Calibration Store]
    end
    TASK --> PERC
    TASK --> PLAN
    PERC --> WM
    WM --> PLAN
    PLAN --> TRAJ
    TRAJ --> CTRL
    CTRL --> ARM
    CTRL --> GRIP
    CAM --> PERC
    SAFE -. overrides .-> CTRL
    LOG -. records .-> PERC
    LOG -. records .-> PLAN
    CFG -. supplies .-> PERC
    CFG -. supplies .-> PLAN
```

#### Task Orchestration: State Machines and Behavior Trees

Sequencing behaviors and handling failures is best done with an explicit formalism:

- **Finite state machines (FSMs):** simple and easy to reason about for linear workflows; can become tangled with many recovery paths.
- **Behavior trees (BTs):** modular, reusable, and well-suited to fallbacks and retries; widely used in robotics (for example, BehaviorTree.CPP and the Nav2 navigation stack).
- **Hierarchical or task-level planners:** for multi-step tasks with symbolic goals.

A pick-and-place FSM sketch:

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> Scan: start
    Scan --> SelectTarget: objects found
    Scan --> Idle: nothing found (timeout)
    SelectTarget --> PlanGrasp
    PlanGrasp --> Approach: plan ok
    PlanGrasp --> SelectTarget: plan failed
    Approach --> Grasp
    Grasp --> Verify
    Verify --> Transport: grasp ok
    Verify --> Retry: grasp failed
    Retry --> Scan
    Transport --> Place
    Place --> Scan
    Scan --> Fault: sensor error
    Approach --> Fault: collision / limit
    Fault --> Idle: reset acknowledged
```

#### Middleware and Frameworks

Common choices (verify current versions and support status for your target platform):

| Concern | Options |
| --- | --- |
| Robot middleware | ROS 2 (DDS-based messaging, TF2, actions, lifecycle nodes), or lighter custom pub/sub |
| Motion planning | MoveIt 2, OMPL, cuRobo, or vendor planners |
| Perception | PyTorch, ONNX Runtime, TensorRT, OpenCV, Open3D, PCL |
| Simulation | NVIDIA Isaac Sim, Gazebo, MuJoCo, PyBullet, Webots |
| Behavior orchestration | BehaviorTree.CPP, py_trees, SMACH-style state machines |
| Experiment tracking | MLflow, Weights & Biases, DVC |
| Containerization | Docker, with GPU passthrough |

---

### Phase 4: Sensing and Calibration

#### Sensor Selection

| Sensor | Strengths | Weaknesses |
| --- | --- | --- |
| RGB camera | Cheap, high resolution, rich appearance | No direct depth, lighting sensitivity |
| Stereo camera | Passive depth, outdoor-capable | Textureless regions, compute cost |
| Structured light / ToF RGB-D | Dense indoor depth | Reflective/transparent failures, sunlight interference |
| LiDAR | Accurate range, robust geometry | Cost, sparse at range, weak on semantics |
| IMU | High-rate motion | Drift |
| Force/torque | Contact detection, grasp verification | Noise, cost |

Mounting matters: an **eye-in-hand** (wrist-mounted) camera offers flexible viewpoints and close-up detail but complicates calibration and motion coupling; an **eye-to-hand** (fixed external) camera gives a stable, calibrate-once view but can suffer occlusion by the arm.

#### Intrinsic and Extrinsic Calibration

- **Intrinsics:** focal lengths, principal point, and distortion coefficients, typically estimated from a checkerboard or ChArUco board.
- **Extrinsics:** the rigid transform between the camera and another frame.
- **Hand-eye calibration:** estimates the transform between the camera and the robot end-effector (eye-in-hand) or the robot base (eye-to-hand), classically formulated as $AX = XB$ where $A$ and $B$ are relative motions of the gripper and camera and $X$ is the unknown transform.

A pinhole camera model projects a 3D point $\mathbf{P}_c = [X, Y, Z]^\top$ in the camera frame to pixel coordinates:

$$\begin{bmatrix} u \\ v \\ 1 \end{bmatrix} = \frac{1}{Z}\begin{bmatrix} f_x & 0 & c_x \\ 0 & f_y & c_y \\ 0 & 0 & 1 \end{bmatrix}\begin{bmatrix} X \\ Y \\ Z \end{bmatrix}$$

Back-projecting a pixel $(u, v)$ with measured depth $Z$ recovers the 3D point:

$$X = \frac{(u - c_x) Z}{f_x}, \qquad Y = \frac{(v - c_y) Z}{f_y}$$

```python
import numpy as np

def deproject_pixel(u, v, depth_m, K):
    """Convert a pixel and depth (meters) to a 3D point in the camera frame."""
    fx, fy = K[0, 0], K[1, 1]
    cx, cy = K[0, 2], K[1, 2]
    X = (u - cx) * depth_m / fx
    Y = (v - cy) * depth_m / fy
    return np.array([X, Y, depth_m])

def transform_point(T_base_cam, p_cam):
    """Apply a 4x4 homogeneous transform to a 3D point."""
    p_h = np.append(p_cam, 1.0)
    return (T_base_cam @ p_h)[:3]

K = np.array([[615.0, 0.0, 320.0],
              [0.0, 615.0, 240.0],
              [0.0,   0.0,   1.0]])
# Example transform (illustrative values only)
T_base_cam = np.eye(4)
T_base_cam[:3, 3] = [0.40, 0.00, 0.55]

p_cam = deproject_pixel(350, 260, 0.62, K)
p_base = transform_point(T_base_cam, p_cam)
print("Point in camera frame:", np.round(p_cam, 4))
print("Point in base frame:  ", np.round(p_base, 4))
```

**Output**



```
Point in camera frame: [0.0302 0.0202 0.62  ]
Point in base frame:   [0.4302 0.0202 1.17  ]
```

(The base-frame values depend on the illustrative transform above, which contains only a translation.)

#### Calibration Verification

Never assume a calibration is good. Verify with an independent check:

- **Reprojection error** for intrinsics (report RMS in pixels).
- **Touch test:** command the end-effector to touch fiducial points identified by the camera and measure the residual in millimeters.
- **Repeatability test:** re-run calibration and compare transforms.
- Schedule **recalibration triggers** (after bumps, temperature changes, or lens refocusing).

#### Time Synchronization

Fuse or align only data that correspond to the same time. Use hardware triggers or synchronized clocks where possible, timestamp at acquisition (not at processing), and account for camera exposure and transport delay. In ROS 2, the message-filters approximate-time synchronizer and TF2 time-travel lookups are standard tools.

---

### Phase 5: Perception Pipeline Design

#### Choosing the Perception Formulation

The output representation should match what the planner needs.

| Task Need | Perception Formulation |
| --- | --- |
| Where are objects (coarse)? | 2D object detection (YOLO-family, DETR-family) |
| Which pixels belong to an object? | Instance/semantic segmentation (Mask R-CNN, SAM-family, Mask2Former) |
| Where can the gripper go? | 6-DoF object pose or direct grasp-pose prediction |
| Where is free space? | Depth completion, occupancy/TSDF, point-cloud segmentation |
| How is a part oriented? | Keypoint detection, oriented boxes, pose regression |
| Is the part defective? | Classification, anomaly detection, segmentation |
| What is the human doing? | Pose estimation, hand tracking, action recognition |

#### Classical vs Learned Components

A robust project frequently **combines** classical geometry with learned perception:

- Learned model proposes candidates (detection or segmentation).
- Geometric processing refines them (depth filtering, plane removal, ICP registration, RANSAC).
- Consistency checks reject implausible outputs (size, height, reachability, collision).

This hybrid pattern is often more reliable and easier to debug than a single monolithic network. [Inference: outcomes are task dependent, and large pretrained vision-language or foundation models can reduce the need for task-specific training in some settings.]

#### Example: Detection to 3D Target Pipeline

```python
import numpy as np

def mask_to_3d_target(depth_m, mask, K, T_base_cam, depth_range=(0.2, 1.2)):
    """
    Convert a segmentation mask + depth image to a 3D grasp target in the robot base frame.
    depth_m: HxW float array in meters (0 or NaN = invalid)
    mask:    HxW bool array for one object instance
    """
    ys, xs = np.nonzero(mask)
    z = depth_m[ys, xs]

    # 1) Reject invalid / out-of-range depth
    valid = np.isfinite(z) & (z > depth_range[0]) & (z < depth_range[1])
    if valid.sum() < 50:               # too few points => unreliable
        return None
    xs, ys, z = xs[valid], ys[valid], z[valid]

    # 2) Deproject to camera frame
    fx, fy, cx, cy = K[0,0], K[1,1], K[0,2], K[1,2]
    X = (xs - cx) * z / fx
    Y = (ys - cy) * z / fy
    pts_cam = np.stack([X, Y, z], axis=1)

    # 3) Robust centroid (median resists depth outliers)
    centroid_cam = np.median(pts_cam, axis=0)

    # 4) Transform into the robot base frame
    p_h = np.append(centroid_cam, 1.0)
    centroid_base = (T_base_cam @ p_h)[:3]

    # 5) Confidence proxy: number of supporting points and depth spread
    spread = np.std(pts_cam[:, 2])
    return {"position": centroid_base,
            "n_points": int(valid.sum()),
            "depth_spread_m": float(spread)}
```

A downstream module should treat `None` and low-confidence results as first-class outcomes and trigger a re-scan or alternate viewpoint rather than acting on a poor estimate.

#### Handling Uncertainty

Propagate uncertainty rather than discarding it:

- Use detection confidence, mask quality, and depth spread as gating signals.
- Track objects over time with filters (Kalman, particle) or a tracker to smooth noise and handle brief occlusion.
- Consider ensembles, test-time augmentation, or calibrated confidence scores (temperature scaling) for decision thresholds.
- Prefer conservative actions when uncertainty is high (slow down, re-observe, request help).

#### Model Deployment Considerations

- Export to ONNX and optimize with TensorRT or equivalent for edge GPUs.
- Use FP16 or INT8 quantization where accuracy permits; re-validate accuracy after quantization.
- Profile the full pipeline (pre-processing, inference, post-processing), since data movement often dominates.
- Pin batch size, input resolution, and warm-up behavior to avoid latency spikes.

---

### Phase 6: Geometry and Coordinate Frames

Coordinate-frame errors are among the most common integration bugs. Maintain a single, documented frame tree.

```mermaid
flowchart TD
    W[world / map] --> B[base_link]
    B --> J1[link_1]
    J1 --> J2[link_2]
    J2 --> EE[tool0 / end_effector]
    EE --> G[gripper_tcp]
    EE --> CAMW[wrist_camera_link]
    W --> CAMF[fixed_camera_link]
    W --> OBJ[object_frame]
```

Best practices:

- Use a standard convention (for example, ROS REP-103 and REP-105) and document axis directions.
- Store transforms in the calibration store, with metadata (date, method, residual error).
- Represent rotations with quaternions or rotation matrices; avoid ad hoc Euler-angle chaining, which suffers from gimbal lock and convention ambiguity.
- Write unit tests for frame transforms using known synthetic cases.

A rigid transform composes as:

$$T^{A}_{C} = T^{A}_{B}\, T^{B}_{C}, \qquad T = \begin{bmatrix} R & \mathbf{t} \\ \mathbf{0}^\top & 1 \end{bmatrix}$$

so a point known in frame $C$ is expressed in frame $A$ by $\mathbf{p}_A = T^{A}_{C}\,\mathbf{p}_C$ in homogeneous coordinates.

---

### Phase 7: Planning and Control

#### Grasp and Task Planning

Grasp selection can be:

- **Analytic/heuristic:** use object geometry (top-down grasps aligned to principal axes, antipodal point pairs).
- **Sampling and scoring:** generate candidate grasps and rank them by quality metrics, reachability, and collision.
- **Learned grasp prediction:** networks that output grasp poses directly from depth or point clouds (for example, the Contact-GraspNet or AnyGrasp families; verify licensing and availability).

Filter grasp candidates by: kinematic reachability (inverse kinematics has a solution), collision-free approach, gripper width limits, and stability margin.

#### Motion Planning

- **Sampling-based planners** (RRT-Connect, PRM, and optimized variants) find collision-free paths in high dimensions.
- **Optimization-based planners** (CHOMP, STOMP, TrajOpt) refine paths for smoothness and clearance.
- **Time parameterization** (for example, time-optimal path parameterization) respects velocity and acceleration limits.
- The planner requires an up-to-date **collision model**: robot model, workspace obstacles, and perceived objects (via octomap, voxel grids, or meshes).

#### Control

Commonly used low-level behaviors:

- **Joint-space position/velocity control** for point-to-point moves.
- **Cartesian impedance or admittance control** for compliant contact and insertion.
- **Visual servoing:** Image-Based (IBVS) uses image-feature error directly; Position-Based (PBVS) estimates pose and controls in Cartesian space. The classic IBVS law is

$$\mathbf{v}_c = -\lambda\, \mathbf{L}_e^{+}\,(\mathbf{s} - \mathbf{s}^*)$$

where $\mathbf{v}_c$ is the commanded camera velocity, $\lambda$ is a gain, $\mathbf{s}$ and $\mathbf{s}^*$ are current and desired image features, and $\mathbf{L}_e^{+}$ is the pseudo-inverse of the interaction matrix (image Jacobian). Stability and performance depend on depth estimates, calibration accuracy, and loop latency. [Inference: gain tuning generally involves a trade-off between convergence speed and robustness to delay.]

#### Grasp Verification and Recovery

Do not assume that a commanded grasp succeeded. Verify using:

- Gripper width or finger-position feedback.
- Motor current or force/torque signatures.
- Wrist-camera confirmation or a lift-and-check motion.

On failure, follow a defined recovery policy: retry with a different grasp, re-scan, move to a safe pose, and escalate to an operator after N failures.

---

### Phase 8: Learning-Based and End-to-End Alternatives

"End-to-end" is used in two senses. This document primarily uses it to mean **the full pipeline from sensing to actuation**. A second meaning refers to **learned policies that map observations directly to actions**.

| Approach | Description | Trade-offs |
| --- | --- | --- |
| **Modular pipeline** | Separate perception, planning, control modules | Interpretable, debuggable, component-wise upgrades; error propagation between modules |
| **Imitation learning (behavior cloning)** | Policy trained on human demonstrations (for example, ACT, Diffusion Policy families) | Data-efficient for a narrow task; distribution shift and limited generalization |
| **Reinforcement learning** | Policy optimized through trial and reward, often in simulation | Flexible; sample-inefficient, reward design, sim-to-real gap |
| **Vision-language-action (VLA) models** | Large pretrained multimodal models mapping images + instructions to actions | Promising generalization; compute-heavy, evolving reliability [Unverified: capabilities and best practices are changing rapidly] |
| **Hybrid** | Learned perception or grasp proposal combined with classical planning and control | Often a strong practical compromise |

For a capstone, a modular or hybrid design is generally the safer choice because it yields per-stage metrics and predictable failure modes. A learned policy can be added as an extension or as a clearly scoped comparison against the modular baseline.

#### Sim-to-Real Transfer

When training or testing in simulation:

- Apply **domain randomization** (lighting, textures, camera pose, object mass and friction).
- Use realistic sensor noise models and physically plausible contacts.
- Perform **system identification** to align simulated and real dynamics.
- Fine-tune with a small amount of real data where possible.
- Evaluate on **real hardware** before making any real-world performance claim; simulated success does not imply real success.

---

### Phase 9: Data Strategy

#### Data Lifecycle

```mermaid
flowchart LR
    A[Collect: real + synthetic] --> B[Label / Auto-label]
    B --> C[Curate and Split]
    C --> D[Train and Validate]
    D --> E[Deploy to Robot]
    E --> F[Log Failures and Edge Cases]
    F --> G[Triage and Mine Hard Examples]
    G --> A
```

Guidelines:

- **Collect data from the deployment setup** (same camera, mounting, lighting range) whenever possible.
- **Split by scene or session**, not by random frame, to avoid leakage between near-duplicate images in train and test sets.
- Reserve a **held-out test set** that is never used for tuning.
- Use **auto-labeling and foundation models** (for example, promptable segmentation) to accelerate annotation, followed by human verification.
- Version datasets and record label schemas and annotation guidelines.
- Keep a **failure-case dataset** from real trials; it is often the most valuable training and analysis resource.
- Track class balance and rare conditions (occlusion, glare, motion blur).

#### Synthetic Data

Synthetic data from simulators or procedural renderers can bootstrap a project, especially for 6-DoF pose and grasp tasks, but should be validated against real-data performance. Mix real and synthetic data and evaluate the effect of each explicitly.

---

### Phase 10: Safety, Reliability, and Fault Handling

#### Safety Design Principles

- Provide a **hardware emergency stop** independent of software.
- Enforce **software limits**: joint limits, workspace bounds, velocity and force caps, and a "safe home" pose.
- Add a **watchdog** that halts motion if perception or control messages stop arriving.
- Use **speed and separation monitoring** or power-and-force limiting when humans share the workspace, following applicable standards such as ISO 10218 and ISO/TS 15066. [Unverified: consult the current standards text and a qualified safety professional before any deployment involving people; a capstone prototype is not a certified safety system.]
- Prefer **fail-safe** behaviors: on uncertainty or sensor loss, stop or retreat rather than continue.

#### Failure Mode Analysis

Use a lightweight FMEA (failure modes and effects analysis) table:

| Failure Mode | Cause | Effect | Detection | Mitigation |
| --- | --- | --- | --- | --- |
| Missed detection | Occlusion, glare | Object skipped | Low object count vs expected | Re-scan from new viewpoint |
| False detection | Background clutter | Grasp at empty space | Depth inconsistency, gripper width check | Geometric validation, verify-after-grasp |
| Depth dropout | Reflective object | Invalid 3D target | Low valid-point count | Alternate viewpoint, RGB-only fallback |
| Calibration drift | Camera bump | Systematic offset | Periodic touch test | Recalibration routine |
| Grasp slip | Poor contact | Dropped object | Force/current signature | Regrasp, slower transport |
| Planner failure | Cluttered workspace | No trajectory | Planner status | Choose alternate target/grasp |
| Latency spike | Compute contention | Late command | Timestamp checks | Watchdog, prioritized scheduling |
| Communication loss | Network/driver error | Stale commands | Heartbeat timeout | Controlled stop |

#### Reliability Practices

- Timeouts and retries with bounded attempts.
- Idempotent, restartable task steps.
- Health monitoring for each node with structured status messages.
- Graceful degradation (for example, fall back to a slower, simpler strategy).

---

### Phase 11: Testing and Evaluation

#### Test Pyramid for Robotics

| Level | Scope | Tools |
| --- | --- | --- |
| Unit | Functions (transforms, geometry, filters) | pytest, GoogleTest |
| Component | Single node against recorded data | ROS bag replay, offline dataset evaluation |
| Integration | Multiple nodes in simulation | Gazebo/Isaac Sim, launch tests |
| System | Full loop on hardware | Scripted trials with logging |
| Field / Stress | Varied conditions, long duration | Soak tests, adversarial scenes |

#### Evaluation Protocol

1. Define a **test set of scenes** covering nominal and hard cases inside the ODD.
2. Fix the **number of trials** based on the confidence you need (see the Wilson interval discussion above).
3. Randomize object placement and order; record the random seed or layout.
4. Log every trial: inputs, decisions, outcomes, timing, and failure category.
5. Report **task success rate with confidence intervals**, cycle time distribution, and a **failure taxonomy** (perception, planning, control, hardware).
6. Perform **ablations**: remove or swap a component (for example, disable geometric validation) to quantify its contribution.
7. Compare against a **baseline** (a simple heuristic or prior approach).

```python
import numpy as np
from collections import Counter

def wilson_interval(k, n, z=1.96):
    if n == 0:
        return (0.0, 0.0)
    p = k / n
    denom = 1 + z**2 / n
    center = (p + z**2 / (2*n)) / denom
    half = z * np.sqrt(p*(1-p)/n + z**2/(4*n**2)) / denom
    return (center - half, center + half)

# Illustrative trial log (not real data)
trials = [
    {"success": True,  "cycle_s": 9.8,  "failure": None},
    {"success": True,  "cycle_s": 10.4, "failure": None},
    {"success": False, "cycle_s": 12.1, "failure": "grasp_slip"},
    {"success": True,  "cycle_s": 9.5,  "failure": None},
    {"success": False, "cycle_s": 11.0, "failure": "missed_detection"},
    {"success": True,  "cycle_s": 10.1, "failure": None},
    {"success": True,  "cycle_s": 9.9,  "failure": None},
    {"success": True,  "cycle_s": 10.6, "failure": None},
    {"success": True,  "cycle_s": 9.7,  "failure": None},
    {"success": False, "cycle_s": 13.2, "failure": "grasp_slip"},
]

n = len(trials)
k = sum(t["success"] for t in trials)
lo, hi = wilson_interval(k, n)
cycle = [t["cycle_s"] for t in trials if t["success"]]
fails = Counter(t["failure"] for t in trials if not t["success"])

print(f"Success: {k}/{n} = {k/n:.0%}  (95% Wilson CI: {lo:.0%}-{hi:.0%})")
print(f"Cycle time (successful): mean={np.mean(cycle):.1f}s, "
      f"p90={np.percentile(cycle, 90):.1f}s")
print("Failure taxonomy:", dict(fails))
```

**Output**



```
Success: 7/10 = 70%  (95% Wilson CI: 40%-89%)
Cycle time (successful): mean=10.0s, p90=10.5s
Failure taxonomy: {'grasp_slip': 2, 'missed_detection': 1}
```

The wide interval demonstrates why ten trials are insufficient for a strong claim, and the failure taxonomy shows where engineering effort should go next.

---

### Phase 12: Reference Design — Vision-Guided Bin Picking

This worked outline shows how the phases combine into a concrete capstone.

#### System Summary

- **Hardware:** 6-DoF collaborative arm, parallel-jaw gripper with position feedback, wrist-mounted RGB-D camera, workstation with an NVIDIA GPU.
- **Software:** ROS 2, MoveIt 2, PyTorch/ONNX Runtime, Open3D, BehaviorTree.CPP or py_trees.
- **Objects:** five known categories on a table or in a shallow bin.

#### Node Graph

```mermaid
flowchart LR
    CAM[camera_driver] -->|rgb, depth, info| PERC[perception_node]
    PERC -->|detections + masks| LIFT[pose_and_grasp_node]
    LIFT -->|grasp candidates| PLAN[motion_planner_node]
    ARM[robot_driver] -->|joint_states| PLAN
    PLAN -->|trajectory| EXEC[trajectory_executor]
    EXEC -->|commands| ARM
    GRIP[gripper_driver] -->|width, status| BT[behavior_tree_task_manager]
    BT -->|goals| LIFT
    BT -->|goals| PLAN
    BT -->|open/close| GRIP
    SAFE[safety_monitor] -. e-stop / limits .-> EXEC
    LOGGER[bag_logger] -. records .-> PERC
    LOGGER -. records .-> BT
```

#### Milestone Plan

| Week | Milestone | Deliverable |
| --- | --- | --- |
| 1 | Scope, ODD, metrics, hardware bring-up | Requirements doc, repo skeleton |
| 2 | Camera and robot drivers, frame tree, calibration | Verified hand-eye calibration (touch-test residual) |
| 3 | Thin vertical slice: fixed-object pick using a marker | Working end-to-end demo |
| 4–5 | Learned detection/segmentation and 3D target extraction | Perception module with offline metrics |
| 6 | Grasp planning, collision-aware motion planning | Reachability and planning success statistics |
| 7 | Behavior tree, recovery logic, grasp verification | Robust task loop |
| 8 | Systematic trials, ablations, failure analysis | Evaluation report with confidence intervals |
| 9 | Safety review, documentation, packaging | Docker image, README, reproducible launch |
| 10 | Demo video, write-up, portfolio | Final presentation |

The schedule illustrates a principle: **get a crude, working loop by the middle of the project** and improve it, rather than perfecting perception in isolation.

#### Behavior Tree Sketch

```python
# Illustrative py_trees-style structure (pseudocode-level; adapt to your framework)
import py_trees as pt

def build_tree():
    root = pt.composites.Sequence(name="PickPlaceCycle", memory=True)

    scan   = pt.behaviours.Success(name="ScanScene")          # replace with action client
    select = pt.behaviours.Success(name="SelectTarget")
    plan   = pt.behaviours.Success(name="PlanGraspAndMotion")
    exec_  = pt.behaviours.Success(name="ExecuteApproachAndGrasp")
    verify = pt.behaviours.Success(name="VerifyGrasp")
    place  = pt.behaviours.Success(name="TransportAndPlace")

    # Fallback: if grasp planning fails, rescan and retry (bounded)
    plan_with_retry = pt.decorators.Retry(name="RetryPlan", child=plan, num_failures=3)
    grasp_with_recovery = pt.composites.Selector(name="GraspOrRecover", memory=False)
    grasp_with_recovery.add_children([
        pt.composites.Sequence(name="Attempt", memory=True,
                               children=[exec_, verify]),
        pt.behaviours.Success(name="ReleaseAndRescan"),
    ])

    root.add_children([scan, select, plan_with_retry, grasp_with_recovery, place])
    return root
```

[Inference: the API details of py_trees decorators and composites vary by version; treat this as a structural sketch and consult the library documentation for the exact signatures.]

---

### Phase 13: Reproducibility, Documentation, and Engineering Practice

- **Version control:** Git with meaningful commits; separate repositories or clear submodules for hardware-specific code.
- **Environments:** Docker or dev containers pinning OS, CUDA, ROS, and Python dependency versions.
- **Configuration:** externalize parameters (thresholds, frame names, calibration paths) into YAML files rather than hard-coding.
- **CI:** automated linting, unit tests, and simulation smoke tests on each commit.
- **Experiment tracking:** log model versions, datasets, hyperparameters, and results.
- **Documentation:** a README with setup instructions, an architecture diagram, an ODD statement, known limitations, and a troubleshooting guide.
- **Data and model cards:** describe training data, intended use, evaluation results, and known failure modes.
- **Licensing:** verify licenses for datasets, pretrained models, and third-party code before publishing.

---

### Phase 14: Ethics, Standards, and Responsible Design

Even a capstone should record its position on responsible deployment:

- **Safety standards awareness:** ISO 10218, ISO/TS 15066, ISO 13849, and applicable regional machinery rules for physical systems.
- **Privacy:** if cameras capture people, minimize and protect that data (on-device processing, anonymization, retention limits).
- **Bias and robustness:** test perception across lighting, skin tones, clothing, and environments when humans are in the scene.
- **Labor and societal impact:** assess how the automation changes tasks and consider augmentation and transition impacts.
- **Transparency:** state limitations, ODD boundaries, and failure rates honestly.
- **Dual-use awareness:** consider foreseeable misuse of the capability.

---

### Phase 15: Career Development and Portfolio Presentation

The capstone is also a professional artifact. Design it to communicate competence to hiring managers and collaborators.

#### What Employers Look For

- Evidence of **systems thinking**: an integrated loop with clear architecture, not just isolated notebooks.
- **Quantified results** with honest statistics and failure analysis.
- **Engineering discipline**: tests, reproducible setup, documentation, clean code.
- **Debugging and iteration narrative**: what failed, how it was diagnosed, and what changed.
- **Hardware and real-world exposure** where possible, or rigorous simulation with a stated sim-to-real plan.

#### Portfolio Deliverables

| Artifact | Purpose |
| --- | --- |
| **Demo video (1–3 minutes)** | Shows the working loop, including a failure and recovery |
| **Repository with README** | Reproducible setup, architecture diagram, results table |
| **Technical report / blog post** | Problem, design decisions, evaluation, lessons learned |
| **Results summary** | Success rate with confidence intervals, failure taxonomy, ablations |
| **Architecture diagram** | Communicates system design quickly |
| **Slide deck** | For interviews and presentations |

#### Presenting Results Effectively

- Lead with the **problem and the outcome**, then the method.
- Show **quantitative comparisons** (baseline vs. final, with and without a component).
- Include a **limitations and future work** section; candid reporting builds credibility.
- Prepare to explain design trade-offs (for example, why a modular pipeline instead of a learned policy, why RGB-D instead of stereo).
- Tailor emphasis to the target role: perception engineer, robotics software engineer, controls engineer, ML engineer, or systems integrator.

#### Skills Map

```mermaid
mindmap
  root((Perception to Action Skills))
    Perception
      Detection and Segmentation
      3D Vision and Point Clouds
      Calibration and Geometry
    Decision and Planning
      Motion Planning
      Grasp Planning
      Behavior Trees and Task Planning
    Control
      Kinematics and Dynamics
      Impedance and Servoing
    Systems
      ROS 2 and Middleware
      Real-time and Latency
      Deployment and Optimization
    Practice
      Testing and Evaluation
      Safety and Standards
      Documentation and Communication
```

---

### Common Pitfalls

- **Starting with the model instead of the task:** leads to impressive benchmarks and a nonfunctional system.
- **Skipping calibration verification:** results in systematic offsets misattributed to the perception model.
- **Ignoring latency and synchronization:** causes moving-target errors and unstable control.
- **Testing only in ideal conditions:** hides brittleness that appears under different lighting or clutter.
- **No recovery logic:** the first unexpected event stops the entire demo.
- **Too few trials:** produces unreliable success-rate claims.
- **Data leakage across splits:** inflates offline metrics.
- **Overscoping:** too many object types, environments, or features to finish integration.
- **No logging:** makes failures unrepeatable and undiagnosable.
- **Claiming sim results as real-world results:** damages credibility.

---

### Design Checklist

- [ ] Problem statement, ODD, and success metrics written down
- [ ] Architecture diagram and frame tree documented
- [ ] Calibration performed **and verified** with an independent test
- [ ] Time synchronization and latency budget measured
- [ ] Thin vertical slice working end-to-end early
- [ ] Per-stage and end-to-end metrics logged
- [ ] Failure detection and recovery behaviors implemented
- [ ] Safety limits, watchdog, and emergency stop verified
- [ ] Held-out evaluation with confidence intervals and failure taxonomy
- [ ] Ablations and baseline comparison completed
- [ ] Reproducible environment, tests, and documentation
- [ ] Ethics, privacy, and limitation statements included
- [ ] Demo video and portfolio write-up prepared

---

### Conclusion

An end-to-end perception-to-action project is best designed as a **measured, incremental, and safety-conscious integration effort**. Success comes from a clearly bounded task, explicit metrics, a modular architecture with verified calibration and timing, hybrid use of learned and geometric methods, robust failure handling, and honest, statistically sound evaluation. The same practices that make the system dependable also make the project a strong professional portfolio piece: they demonstrate systems thinking, engineering rigor, and the ability to communicate results and limitations clearly.

**Related Topics**

- Hand-eye calibration methods and error analysis
- Visual servoing (IBVS, PBVS, hybrid) and stability under latency
- 6-DoF pose estimation and grasp detection networks
- Behavior trees vs. finite state machines for robot task orchestration
- ROS 2 real-time performance, QoS, and lifecycle nodes
- Sim-to-real transfer and domain randomization
- Imitation learning and diffusion policies for manipulation
- Vision-language-action models for robotics
- Safety standards for collaborative robots (ISO 10218, ISO/TS 15066)
- Robotics experiment design and statistical reporting
- Technical portfolio, demo video, and interview preparation for robotics roles