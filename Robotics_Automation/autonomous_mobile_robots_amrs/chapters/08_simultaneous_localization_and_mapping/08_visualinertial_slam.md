## Visual-Inertial SLAM


### Overview

**Visual-inertial SLAM (VI-SLAM)** fuses one or more **cameras** with an **Inertial Measurement Unit (IMU)** to jointly estimate the sensor trajectory, velocity, IMU biases, and a map of the environment. The two sensors are strongly complementary:

| Property | Camera | IMU |
| --- | --- | --- |
| **Measures** | Bearing to scene features (projected intensity) | Angular velocity and specific force |
| **Rate** | 10 to 60 Hz typical | 100 to 1000+ Hz typical |
| **Drift behavior** | Drift is low over short baselines and correctable by loop closure; degrades with blur, low texture, and lighting change | Integrates to unbounded drift within seconds (double integration of noise and bias) |
| **Scale** | Unobservable for a monocular camera | Observable through the accelerometer (metric units) |
| **Gravity direction** | Not observable | Observable (roll and pitch) |
| **Failure modes** | Fast rotation, blur, textureless scenes, occlusion, darkness | Bias drift, saturation, vibration, poor calibration |

The camera constrains the IMU's drift, and the IMU bridges visual outages, resolves monocular scale, and provides gravity alignment.

**Refresher on the underlying problem:** *Visual SLAM* estimates camera motion and scene structure by minimizing the **reprojection error** of 3D landmarks over camera poses (bundle adjustment) inside a graph optimization framework. *Visual-inertial* SLAM extends that graph with **IMU preintegration factors** that relate consecutive keyframe states (pose, velocity, biases), so the optimization runs over a richer state and observes metric scale and gravity.

**Key Points**

- **Tight coupling** (raw visual measurements and raw IMU measurements estimated together) is the standard for accuracy and robustness; **loose coupling** (fusing already-computed pose estimates) is simpler but discards cross-information.
- Two dominant formulations exist: **filter-based** (for example, MSCKF, OpenVINS) with cost linear in the number of features, and **optimization-based** (sliding-window smoothing or keyframe graphs, for example, OKVIS, VINS-Mono, ORB-SLAM3, Kimera-VIO).
- **IMU preintegration** compresses hundreds of high-rate IMU samples between two keyframes into a single relative-motion factor that does not need re-integration when the linearization point changes.
- The system requires accurate **camera-IMU extrinsic calibration** (rotation and translation) and **temporal calibration** (time offset). Errors here directly bias the estimate.
- **Observability analysis** shows that global position and yaw are unobservable, while scale, roll, pitch, velocity, and biases are observable given sufficient excitation. Degenerate motions (for example, constant velocity or pure translation along a fixed direction) leave some quantities unobservable.
- Initialization is a critical and failure-prone stage: it must jointly recover scale, gravity direction, initial velocity, and gyroscope bias.

---

### Sensor Modeling

#### IMU Measurement Model

Let the IMU body frame be $B$ and the world frame $W$ (with gravity $\mathbf{g}_W$, typically $(0, 0, -9.81)^\top$ m/s$^2$). The measurements are:

$$\tilde{\boldsymbol{\omega}}_B(t) = \boldsymbol{\omega}_B(t) + \mathbf{b}_g(t) + \mathbf{n}_g(t)$$



$$\tilde{\mathbf{a}}_B(t) = R_{WB}(t)^\top \left( \mathbf{a}_W(t) - \mathbf{g}_W \right) + \mathbf{b}_a(t) + \mathbf{n}_a(t)$$

where:

| Symbol | Meaning |
| --- | --- |
| $\boldsymbol{\omega}_B$ | True angular velocity of the body relative to the world, in the body frame |
| $\mathbf{a}_W$ | True acceleration of the body in the world frame |
| $\mathbf{b}_g$, $\mathbf{b}_a$ | Gyroscope and accelerometer biases |
| $\mathbf{n}_g$, $\mathbf{n}_a$ | White measurement noise, $\mathbf{n} \sim \mathcal{N}(0, \sigma^2 I / \Delta t)$ in discrete time |

Biases evolve as **random walks**:

$$\dot{\mathbf{b}}_g = \mathbf{n}_{bg}, \qquad \dot{\mathbf{b}}_a = \mathbf{n}_{ba}$$

The four noise parameters (gyro noise density $\sigma_g$, accelerometer noise density $\sigma_a$, gyro bias random walk $\sigma_{bg}$, accelerometer bias random walk $\sigma_{ba}$) are typically obtained from **Allan variance analysis** of a long static IMU recording. Because datasheet values often understate in-situ noise (vibration, temperature, mounting), practitioners commonly **inflate** these values when using them in the estimator [Inference: inflation factors are platform-specific and tuned empirically].

#### Camera Measurement Model

For a landmark $\mathbf{P}_W$ observed in a camera $C$ whose pose relative to the IMU body is $T_{BC}$, and IMU pose $T_{WB}$:

$$\mathbf{P}_C = T_{BC}^{-1} \, T_{WB}^{-1} \, \mathbf{P}_W$$



$$\mathbf{z} = \pi(\mathbf{P}_C) + \mathbf{n}_{\text{pix}}, \qquad \mathbf{n}_{\text{pix}} \sim \mathcal{N}(0, \sigma_{\text{pix}}^2 I_2)$$

with $\pi(\cdot)$ the projection function including lens distortion. The **reprojection residual** for observation $\mathbf{u}_{ij}$ of landmark $j$ in keyframe $i$ is:

$$\mathbf{e}^{\text{cam}}_{ij} = \mathbf{u}_{ij} - \pi\!\left( T_{BC}^{-1} \, T_{WB_i}^{-1} \, \mathbf{P}_j \right)$$

Landmarks can be parameterized as 3D Euclidean points, **inverse depth** (anchored in a host frame, robust for distant or low-parallax points), or, in some filters, marginalized entirely (MSCKF).

---

### System State

The full VI state at time $t_i$ commonly comprises:

$$\mathbf{x}_i = \left[\; R_{WB_i},\; \mathbf{p}_{WB_i},\; \mathbf{v}_{WB_i},\; \mathbf{b}_{g,i},\; \mathbf{b}_{a,i} \;\right]$$

| State | Dimension (minimal) | Description |
| --- | --- | --- |
| Orientation $R_{WB} \in SO(3)$ | 3 | Body-to-world rotation |
| Position $\mathbf{p}_{WB}$ | 3 | Body position in the world |
| Velocity $\mathbf{v}_{WB}$ | 3 | Body velocity in the world |
| Gyro bias $\mathbf{b}_g$ | 3 | Slowly varying |
| Accel bias $\mathbf{b}_a$ | 3 | Slowly varying |
| **Total per keyframe** | **15** | Plus landmarks, and optionally calibration states |

**Optional calibration states:** camera-IMU extrinsics $T_{BC}$ (6), time offset $t_d$ (1), camera intrinsics, and IMU intrinsics (scale factor and misalignment). Estimating them online improves robustness to calibration error but adds observability requirements: they are only recoverable when the motion is sufficiently exciting [Inference: the degree of excitation required depends on the parameter and the system].

---

### IMU Preintegration

#### Motivation

Between keyframes $i$ and $j$, integrating IMU samples directly requires the initial state $(R_i, \mathbf{v}_i, \mathbf{p}_i)$. During optimization these states change at every iteration, so a naive approach would re-integrate hundreds of samples per factor per iteration. **Preintegration** (Lupton and Sukhatme; Forster et al.) defines relative-motion quantities **independent of the global initial state**, computed once and corrected cheaply when the bias estimate changes.

#### Preintegrated Measurements

With IMU samples $k = i, \dots, j-1$ at interval $\Delta t$ and biases held at linearization values $\bar{\mathbf{b}}_{g,i}, \bar{\mathbf{b}}_{a,i}$:

$$\Delta R_{ij} = \prod_{k=i}^{j-1} \operatorname{Exp}\!\left( \left( \tilde{\boldsymbol{\omega}}_k - \bar{\mathbf{b}}_{g,i} \right) \Delta t \right)$$



$$\Delta \mathbf{v}_{ij} = \sum_{k=i}^{j-1} \Delta R_{ik} \left( \tilde{\mathbf{a}}_k - \bar{\mathbf{b}}_{a,i} \right) \Delta t$$



$$\Delta \mathbf{p}_{ij} = \sum_{k=i}^{j-1} \left[ \Delta \mathbf{v}_{ik} \, \Delta t + \tfrac{1}{2} \Delta R_{ik} \left( \tilde{\mathbf{a}}_k - \bar{\mathbf{b}}_{a,i} \right) \Delta t^2 \right]$$

where $\operatorname{Exp}(\cdot)$ is the $SO(3)$ exponential map. These are expressed in the frame of keyframe $i$ and contain no gravity or global-state dependence.

#### Relation to the States

The preintegrated quantities predict the state at $j$ from the state at $i$ (with $\Delta t_{ij} = \sum \Delta t$):

$$R_j = R_i \, \Delta R_{ij} \, \operatorname{Exp}\!\left( \delta \boldsymbol{\phi}_{ij} \right)$$



$$\mathbf{v}_j = \mathbf{v}_i + \mathbf{g}_W \Delta t_{ij} + R_i \left( \Delta \mathbf{v}_{ij} + \delta \mathbf{v}_{ij} \right)$$



$$\mathbf{p}_j = \mathbf{p}_i + \mathbf{v}_i \Delta t_{ij} + \tfrac{1}{2} \mathbf{g}_W \Delta t_{ij}^2 + R_i \left( \Delta \mathbf{p}_{ij} + \delta \mathbf{p}_{ij} \right)$$

with $(\delta \boldsymbol{\phi}_{ij}, \delta \mathbf{v}_{ij}, \delta \mathbf{p}_{ij})$ zero-mean Gaussian noise terms whose covariance $\Sigma_{ij} \in \mathbb{R}^{9 \times 9}$ is propagated recursively alongside the preintegration.

#### IMU Residual (Factor)

# $$ \mathbf{e}^{\text{imu}}_{ij} = \begin{bmatrix} \mathbf{e}_R \ \mathbf{e}_v \ \mathbf{e}_p \end{bmatrix}

\begin{bmatrix}

\operatorname{Log}!\left( \Delta R_{ij}^\top R_i^\top R_j \right) \

R_i^\top \left( \mathbf{v}_j - \mathbf{v}*i - \mathbf{g}*W \Delta t*{ij} \right) - \Delta \mathbf{v}*{ij} \

R_i^\top \left( \mathbf{p}_j - \mathbf{p}*i - \mathbf{v}*i \Delta t*{ij} - \tfrac{1}{2} \mathbf{g}*W \Delta t*{ij}^2 \right) - \Delta \mathbf{p}*{ij}

\end{bmatrix}

$$

weighted by $\Sigma_{ij}^{-1}$. A separate **bias random-walk factor** links consecutive bias states:

$$\mathbf{e}^{b}_{ij} = \begin{bmatrix} \mathbf{b}_{g,j} - \mathbf{b}_{g,i} \\ \mathbf{b}_{a,j} - \mathbf{b}_{a,i} \end{bmatrix}, \qquad
\Sigma_b = \operatorname{diag}\!\left( \sigma_{bg}^2 \Delta t_{ij}\, I_3,\; \sigma_{ba}^2 \Delta t_{ij}\, I_3 \right)$$

#### First-Order Bias Correction

When the optimizer updates the bias estimate from $\bar{\mathbf{b}}$ to $\bar{\mathbf{b}} + \delta \mathbf{b}$, the preintegrated terms are corrected with precomputed Jacobians instead of re-integration:

$$\Delta R_{ij}(\mathbf{b}_g) \approx \Delta R_{ij}(\bar{\mathbf{b}}_g) \operatorname{Exp}\!\left( \frac{\partial \Delta R_{ij}}{\partial \mathbf{b}_g} \delta \mathbf{b}_g \right)$$



$$\Delta \mathbf{v}_{ij}(\mathbf{b}) \approx \Delta \mathbf{v}_{ij}(\bar{\mathbf{b}}) + \frac{\partial \Delta \mathbf{v}_{ij}}{\partial \mathbf{b}_g} \delta \mathbf{b}_g + \frac{\partial \Delta \mathbf{v}_{ij}}{\partial \mathbf{b}_a} \delta \mathbf{b}_a$$

(and analogously for $\Delta \mathbf{p}_{ij}$). The approximation is valid for small bias changes; if the bias moves substantially, the measurements are **re-preintegrated** with the new linearization point.

#### On-Manifold Formulation

Rotations are handled on $SO(3)$ with a minimal 3-parameter local perturbation $R \leftarrow R \operatorname{Exp}(\delta \boldsymbol{\phi})$, avoiding Euler-angle singularities. Some formulations (for example, the **Navigation states on $SE_2(3)$** or "extended pose" group) treat orientation, velocity, and position jointly on a matrix Lie group to obtain better consistency properties [Inference: benefits are formulation-dependent].

---

### Estimation Architectures

#### Optimization-Based (Smoothing) Formulation

The MAP estimate over keyframe states $\mathcal{X}$ and landmarks $\mathcal{L}$ is a nonlinear least-squares problem:

$$\{\mathcal{X}^*, \mathcal{L}^*\} = \arg\min \;\; \left\| \mathbf{e}_{\text{prior}} \right\|^2 + \sum_{i} \left\| \mathbf{e}^{\text{imu}}_{i,i+1} \right\|^2_{\Sigma_{i,i+1}} + \sum_{i} \left\| \mathbf{e}^{b}_{i,i+1} \right\|^2_{\Sigma_b} + \sum_{(i,j)} \rho\!\left( \left\| \mathbf{e}^{\text{cam}}_{ij} \right\|^2_{\Sigma_{\text{pix}}} \right)$$

where $\rho(\cdot)$ is a robust kernel (Huber or Cauchy) on the visual term. It is solved with Gauss-Newton or Levenberg-Marquardt exploiting sparsity (Schur complement to eliminate landmarks).

```mermaid
flowchart LR
    subgraph KF1["Keyframe i"]
        X1((pose R,p))
        V1((vel v))
        B1((bias bg,ba))
    end
    subgraph KF2["Keyframe i+1"]
        X2((pose R,p))
        V2((vel v))
        B2((bias bg,ba))
    end
    subgraph KF3["Keyframe i+2"]
        X3((pose R,p))
        V3((vel v))
        B3((bias bg,ba))
    end

    X1 -- IMU preintegration factor --- X2
    V1 -- IMU preintegration factor --- V2
    B1 -- IMU preintegration factor --- B2
    B1 -- bias random walk --- B2
    X2 -- IMU preintegration factor --- X3
    V2 -- IMU preintegration factor --- V3
    B2 -- IMU preintegration factor --- B3
    B2 -- bias random walk --- B3

    X1 -- reprojection --> L1{{landmark 1}}
    X2 -- reprojection --> L1
    X3 -- reprojection --> L1
    X2 -- reprojection --> L2{{landmark 2}}
    X3 -- reprojection --> L2
```

**Sliding-window (fixed-lag) smoothing.** To bound cost, only the most recent $N$ keyframes (and their landmarks) are optimized. States leaving the window are **marginalized** out, producing a dense **prior factor** on the remaining states via the Schur complement:

$$\begin{bmatrix} H_{mm} & H_{mr} \\ H_{rm} & H_{rr} \end{bmatrix}
\;\Longrightarrow\;
H_{\text{prior}} = H_{rr} - H_{rm} H_{mm}^{-1} H_{mr}, \qquad
\mathbf{b}_{\text{prior}} = \mathbf{b}_r - H_{rm} H_{mm}^{-1} \mathbf{b}_m$$

where $m$ indexes the marginalized variables and $r$ the retained ones. Marginalization introduces fill-in and fixes the linearization point of the affected factors, which can cause **inconsistency** (spurious information gain along unobservable directions). The **First-Estimates Jacobian (FEJ)** technique evaluates the Jacobians of marginalized-related factors at the first estimate of each state, preserving the correct unobservable subspace of the prior [Confirmed in the VIO literature as a consistency remedy; adoption varies across systems].

**Keyframe-based full graph (for example, ORB-SLAM3).** Keeps a persistent map of keyframes and points with local BA around the current keyframe (inertial-visual local BA), loop closure, and global map merging, rather than a bounded window.

**Incremental smoothing (for example, iSAM2 in GTSAM-based systems).** Updates the factorization incrementally as new factors arrive, with fluid relinearization.

#### Filter-Based Formulation

**Extended/Error-State Kalman Filter approach.** The IMU drives the **propagation** step at high rate; camera measurements drive the **update** step. Error-state formulations (ESKF) represent the estimate as a nominal state plus a small error state, which suits rotations on $SO(3)$.

**Propagation (error-state, continuous form):**

$$\dot{\delta \mathbf{x}} = F \, \delta \mathbf{x} + G \, \mathbf{n}, \qquad
\Sigma_{k+1|k} = \Phi_k \, \Sigma_{k|k} \, \Phi_k^\top + Q_k$$

with state transition matrix $\Phi_k \approx \exp(F \Delta t)$ and discrete process noise $Q_k$ from the IMU noise densities.

**Update.** For a visual residual $\mathbf{r} = \mathbf{z} - h(\hat{\mathbf{x}})$ with Jacobian $H$:

$$S = H \Sigma H^\top + R, \quad K = \Sigma H^\top S^{-1}, \quad \delta \mathbf{x} = K \mathbf{r}, \quad \Sigma \leftarrow (I - KH)\Sigma (I - KH)^\top + K R K^\top$$

followed by injecting $\delta \mathbf{x}$ into the nominal state (with the $SO(3)$ retraction for rotations) and resetting the error state.

**Multi-State Constraint Kalman Filter (MSCKF).** Instead of adding landmarks to the state, MSCKF keeps a sliding window of **past camera poses** as clones. When a feature track ends (or the window slides), the feature is triangulated using all its observations, and the resulting residuals are **projected onto the left null space of the feature Jacobian** to eliminate the landmark position from the update:

$$\mathbf{r}_j = H_{x,j} \, \delta \mathbf{x} + H_{f,j} \, \delta \mathbf{f}_j + \mathbf{n}_j
\;\;\Longrightarrow\;\;
\mathbf{r}_j^{o} = N_j^\top \mathbf{r}_j = N_j^\top H_{x,j} \, \delta \mathbf{x} + N_j^\top \mathbf{n}_j, \qquad N_j^\top H_{f,j} = 0$$

This yields an update whose cost is **linear in the number of features** and whose state dimension is bounded by the window size, which is why MSCKF-family filters are efficient on constrained hardware. Landmarks that persist ("SLAM features") can additionally be kept in the state to provide long-term constraints (as in OpenVINS).

| Aspect | Filter-based (MSCKF / ESKF) | Optimization-based (sliding window / keyframe graph) |
| --- | --- | --- |
| **Linearization** | Once per update (iterated EKF variants relinearize repeatedly) | Iterative relinearization within the window |
| **Computation** | Low and predictable; linear in features | Higher; depends on window size and iterations |
| **Accuracy** | Good; can be limited by early linearization | Generally higher accuracy at higher compute cost [Inference: gap depends on implementation] |
| **Loop closure / global map** | Possible but not native; commonly added as a separate module | Natural via extra factors and a persistent graph |
| **Consistency handling** | Observability-constrained filtering (OC-EKF), FEJ | FEJ in marginalization; priors handled in the graph |
| **Typical use** | Embedded, aerial vehicles, AR/VR headsets | Mapping-capable SLAM, offline refinement, ground robots with more compute |

---

### Front End

The VI front end is largely the visual front end from monocular/stereo SLAM, aided by IMU prediction.

| Stage | Method | IMU contribution |
| --- | --- | --- |
| **Feature detection** | Shi-Tomasi/FAST corners, ORB, or learned keypoints, with grid bucketing for uniform coverage | None |
| **Tracking** | KLT optical flow (sparse tracking, common in VIO) or descriptor matching (keyframe-based systems) | Rotation prediction from gyro narrows the search region and initializes optical flow |
| **Outlier rejection** | RANSAC on the essential matrix or **2-point RANSAC with gyro-derived rotation** | Known relative rotation reduces the minimal sample to 2 points |
| **Keyframe selection** | Parallax threshold, tracked-feature count, or elapsed time | Helps keep keyframe spacing appropriate under rotation-only motion |
| **Triangulation** | Multi-view DLT with nonlinear refinement; inverse-depth initialization | Motion prior improves depth initialization when parallax is small |

**Zero-velocity and low-parallax handling.** During stationary periods, visual parallax vanishes and features cannot be triangulated. Robust systems detect stationary intervals (from IMU variance and feature disparity) and either freeze keyframe creation or apply a **zero-velocity update (ZUPT)** [Inference: ZUPT thresholds are tuned per platform].

---

### Initialization

Initialization must recover **metric scale, gravity direction, initial velocity, and gyroscope bias** (and accelerometer bias if possible), because the IMU-based prediction is meaningless without them.

#### Common Strategies

| Strategy | Description | Trade-offs |
| --- | --- | --- |
| **Static initialization** | Robot is stationary; average accelerometer gives gravity (roll/pitch), average gyro gives gyro bias | Simple and robust; requires the platform to start still. Yaw remains arbitrary (fixed by convention) |
| **Visual-only SfM then inertial alignment (loosely coupled bootstrap)** | Run monocular structure-from-motion over a short window, then solve a linear system for scale, gravity, velocity, and gyro bias by aligning visual displacement with preintegrated IMU measurements (as in VINS-Mono) | Works from motion; needs sufficient parallax and excitation |
| **Joint optimization initialization (as in ORB-SLAM3)** | Solve a maximum-a-posteriori problem in stages: visual-only, inertial-only (scale, gravity, biases with visual poses as fixed up-to-scale input), then joint visual-inertial refinement | Fast and accurate in reported benchmarks; requires reasonable early visual tracking |
| **Closed-form solutions** | Algebraic solutions for scale, gravity, velocity from a few frames | Sensitive to noise; used as an initial guess |

A simplified linear alignment step (in the spirit of visual-inertial alignment) relates the up-to-scale visual displacement $\bar{\mathbf{p}}$ to the metric IMU preintegrated displacement:

$$s\, \bar{\mathbf{p}}_{ij} = \mathbf{p}_j - \mathbf{p}_i = \mathbf{v}_i \Delta t_{ij} + \tfrac{1}{2} \mathbf{g} \Delta t_{ij}^2 + R_i \Delta \mathbf{p}_{ij}$$

stacked over several keyframe pairs to solve linearly for the scale $s$, the gravity vector $\mathbf{g}$ (then refined with the known magnitude constraint $\|\mathbf{g}\| \approx 9.81$), and the velocities.

**Observability requirement.** Recovering scale and gravity requires **sufficient excitation**: at least some acceleration and rotation. Constant-velocity or purely straight-line motion leaves scale (and accelerometer bias) weakly observable [Confirmed in observability analyses of VINS; the practical threshold is system-dependent]. Practical guidance: instruct the operator or robot to execute a short initialization motion (for example, a gentle S-curve or start-stop) when possible.

---

### Observability

The visual-inertial navigation problem has known observability properties (Jones and Soatto; Kelly and Sukhatme; Hesch et al.; Li and Mourikis):

| Quantity | Observable? | Note |
| --- | --- | --- |
| Global position $\mathbf{p}$ | No (3 DOF unobservable) | Gauge freedom; fixed by anchoring the first state |
| **Global yaw** | **No (1 DOF unobservable)** | Rotation about gravity is unobservable without absolute references |
| Roll and pitch | Yes | From the gravity direction in the accelerometer |
| Velocity | Yes | From the combination of visual and inertial data |
| Metric scale | Yes (monocular) | Requires sufficient excitation |
| IMU biases | Yes | Subject to excitation |
| Camera-IMU extrinsics, time offset | Yes, under sufficient excitation | Certain motions (for example, no rotation) make them unobservable |

**Total unobservable subspace: 4 DOF** (3 translation plus 1 yaw). **Consistency implication:** a filter or marginalization that accidentally gains information along these directions becomes **overconfident** and can drift in yaw and position while reporting shrinking uncertainty. Remedies include **observability-constrained EKF (OC-EKF)**, **First-Estimates Jacobians**, and invariant/**Invariant EKF** formulations whose error dynamics do not depend on the state estimate [Confirmed in the literature].

**Degenerate motions** (system-specific list, not exhaustive):

- Constant-velocity translation: scale and accelerometer bias become weakly observable.
- Pure rotation about a fixed axis: extrinsic translation becomes unobservable.
- Planar motion (typical for wheeled AMRs): some extrinsic and bias components (for example, the accelerometer bias along the vertical axis and the roll/pitch components of extrinsics) lose observability unless additional motion excitation or constraints (wheel odometry, known planarity) are added [Inference: exact unobservable directions depend on the parameterization and motion].

---

### Calibration

VI-SLAM accuracy is bounded by calibration quality.

| Item | What is estimated | Typical tool or method |
| --- | --- | --- |
| **Camera intrinsics and distortion** | $f_x, f_y, c_x, c_y$, distortion coefficients | Checkerboard or AprilGrid calibration (Kalibr, OpenCV) |
| **Stereo extrinsics** | Baseline and relative rotation | Joint stereo calibration |
| **IMU noise parameters** | $\sigma_g, \sigma_a, \sigma_{bg}, \sigma_{ba}$ | Allan variance on a long static recording (for example, `allan_variance_ros`, Kalibr `imu_utils`-style pipelines) |
| **Camera-IMU extrinsics** | $T_{BC}$ (rotation and translation) | Kalibr (continuous-time batch optimization over a calibration target with excitation of all axes) |
| **Camera-IMU time offset** | $t_d$ | Kalibr jointly, or online estimation in the estimator |
| **IMU intrinsics** | Scale factor, axis misalignment, g-sensitivity | Specialized calibration; commonly ignored for MEMS unless accuracy demands it |

**Temporal calibration matters:** a time offset of a few milliseconds between camera and IMU timestamps produces errors that grow with angular velocity. For a rotation rate $\omega$ and time offset $t_d$, the resulting angular misalignment is approximately $\omega \, t_d$. Hardware synchronization (a shared trigger or PTP) is strongly preferred over software timestamping [Confirmed as standard practice]. Rolling-shutter cameras additionally require a readout-time model or a global-shutter sensor.

---

### Loop Closure and Global Consistency

VIO (odometry) drifts in position and yaw (the unobservable directions) but **not** in roll, pitch, or scale. Consequently, loop closure and global optimization in VI-SLAM correct a **4-DOF** drift $(x, y, z, \text{yaw})$, not the full 6-DOF or 7-DOF (Sim(3)) drift seen in monocular visual SLAM.

| Component | Description |
| --- | --- |
| **Place recognition** | Bag of visual words (DBoW2/DBoW3) or learned global descriptors over keyframes |
| **Geometric verification** | Feature matching plus PnP-RANSAC or relative-pose estimation, with IMU gravity direction as an additional consistency check |
| **4-DOF pose graph optimization** | Optimize only $(x, y, z, \psi)$ per keyframe, since roll and pitch are observable and fixed by gravity (as in VINS-Mono) |
| **Global bundle adjustment** | Optional full VI-BA after loop closure |
| **Map merging / Atlas (multi-session)** | Maintain multiple maps, detect overlap, and merge them with a joint optimization (as in ORB-SLAM3) |
| **Map reuse and relocalization** | Save keyframes and landmarks, then relocalize against them in later sessions |

---

### Representative Systems

| System | Coupling and formulation | Loop closure / map | Notes |
| --- | --- | --- | --- |
| **MSCKF (Mourikis and Roumeliotis)** | Tightly coupled EKF with sliding-window pose clones | None | Foundational filter; linear cost in features |
| **OpenVINS** | Tightly coupled MSCKF-based filter with online calibration and SLAM features | Optional via extensions | Research platform with extensive documentation and calibration support |
| **ROVIO** | Tightly coupled iterated EKF with photometric patch tracking | None | Direct-style filter for fast motion |
| **OKVIS** | Tightly coupled keyframe-based sliding-window optimization (stereo) | Limited in the original | Popular baseline |
| **VINS-Mono / VINS-Fusion** | Tightly coupled sliding-window optimization; mono or stereo plus IMU (Fusion adds GPS and multi-sensor fusion) | 4-DOF pose graph with DBoW2 loop closure | Widely used open-source system |
| **Kimera-VIO (Kimera)** | Optimization-based VIO (GTSAM) feeding a metric-semantic mapping stack | Pose graph via companion modules | Focus on metric-semantic mapping |
| **ORB-SLAM3** | Tightly coupled inertial-visual (mono, stereo, RGB-D plus IMU), MAP-based initialization | Atlas multi-map system, DBoW2 place recognition | Strong accuracy in published benchmarks |
| **Basalt** | Optimization-based VIO with non-linear factor recovery for marginalization | Optional mapping module | Efficient, stereo VIO |
| **SVO 2.0 / SVO-Pro** | Semi-direct front end with a backend integrating IMU | Global map module in Pro | Very fast; aerial-oriented |
| **Learning-augmented systems (for example, DROID-SLAM variants with inertial input, learned-feature VIO)** | Learned components inside geometric frameworks | Varies | Research-stage; verify status before adoption [Unverified] |

Capabilities, licensing, and maintenance status of these projects change frequently; verify each repository and its supported ROS 2 distributions before adopting a system [Unverified].

---

### Example

A compact, self-contained **IMU preintegration** implementation in NumPy with on-manifold rotation handling, covariance propagation, and first-order bias Jacobians, followed by the residual computation used in an IMU factor. It illustrates the mathematical core of tightly coupled VI-SLAM (not a full estimator).

```python
import numpy as np

# ---------- SO(3) utilities ----------
def skew(w):
    return np.array([[0.0, -w[2], w[1]],
                     [w[2], 0.0, -w[0]],
                     [-w[1], w[0], 0.0]])

def exp_so3(phi):
    """Rodrigues formula: rotation vector -> rotation matrix."""
    theta = np.linalg.norm(phi)
    if theta < 1e-9:
        return np.eye(3) + skew(phi)
    K = skew(phi / theta)
    return np.eye(3) + np.sin(theta) * K + (1.0 - np.cos(theta)) * (K @ K)

def log_so3(R):
    """Rotation matrix -> rotation vector."""
    cos_t = np.clip((np.trace(R) - 1.0) / 2.0, -1.0, 1.0)
    theta = np.arccos(cos_t)
    if theta < 1e-9:
        return np.zeros(3)
    return theta / (2.0 * np.sin(theta)) * np.array([R[2, 1] - R[1, 2],
                                                     R[0, 2] - R[2, 0],
                                                     R[1, 0] - R[0, 1]])

def right_jacobian(phi):
    theta = np.linalg.norm(phi)
    if theta < 1e-9:
        return np.eye(3) - 0.5 * skew(phi)
    K = skew(phi)
    return (np.eye(3)
            - (1.0 - np.cos(theta)) / theta**2 * K
            + (theta - np.sin(theta)) / theta**3 * (K @ K))

# ---------- Preintegration ----------
class Preintegrator:
    """
    Preintegrated IMU measurements between two keyframes (Forster et al. style).
    Noise inputs are continuous-time densities: sigma_g, sigma_a (per sqrt(Hz)).
    """
    def __init__(self, bg, ba, sigma_g, sigma_a):
        self.bg, self.ba = bg.copy(), ba.copy()        # linearization biases
        self.sigma_g, self.sigma_a = sigma_g, sigma_a
        self.dR = np.eye(3)
        self.dv = np.zeros(3)
        self.dp = np.zeros(3)
        self.dt_total = 0.0
        # covariance of [d_phi, d_v, d_p] (9x9)
        self.Sigma = np.zeros((9, 9))
        # Jacobians w.r.t. biases
        self.J_R_bg = np.zeros((3, 3))
        self.J_v_bg = np.zeros((3, 3)); self.J_v_ba = np.zeros((3, 3))
        self.J_p_bg = np.zeros((3, 3)); self.J_p_ba = np.zeros((3, 3))

    def integrate(self, omega_meas, acc_meas, dt):
        w = omega_meas - self.bg
        a = acc_meas - self.ba
        dR_k = exp_so3(w * dt)
        Jr = right_jacobian(w * dt)

        # State transition A and noise-input B for [d_phi, d_v, d_p]
        A = np.eye(9)
        A[0:3, 0:3] = dR_k.T
        A[3:6, 0:3] = -self.dR @ skew(a) * dt
        A[6:9, 0:3] = -0.5 * self.dR @ skew(a) * dt**2
        A[6:9, 3:6] = np.eye(3) * dt
        B = np.zeros((9, 6))
        B[0:3, 0:3] = Jr * dt
        B[3:6, 3:6] = self.dR * dt
        B[6:9, 3:6] = 0.5 * self.dR * dt**2
        Qc = np.diag(np.r_[np.full(3, self.sigma_g**2 / dt),
                           np.full(3, self.sigma_a**2 / dt)])
        self.Sigma = A @ self.Sigma @ A.T + B @ Qc @ B.T

        # Bias Jacobians (update BEFORE the measurements so old dR is used consistently)
        self.J_p_ba += self.J_v_ba * dt - 0.5 * self.dR * dt**2
        self.J_p_bg += self.J_v_bg * dt - 0.5 * self.dR @ skew(a) @ self.J_R_bg * dt**2
        self.J_v_ba += -self.dR * dt
        self.J_v_bg += -self.dR @ skew(a) @ self.J_R_bg * dt
        self.J_R_bg = dR_k.T @ self.J_R_bg - Jr * dt

        # Preintegrated measurements (order matters: p, v, then R)
        self.dp += self.dv * dt + 0.5 * self.dR @ a * dt**2
        self.dv += self.dR @ a * dt
        self.dR = self.dR @ dR_k
        self.dt_total += dt

    def corrected(self, bg_new, ba_new):
        """First-order correction of preintegrated terms for updated biases."""
        dbg, dba = bg_new - self.bg, ba_new - self.ba
        dR = self.dR @ exp_so3(self.J_R_bg @ dbg)
        dv = self.dv + self.J_v_bg @ dbg + self.J_v_ba @ dba
        dp = self.dp + self.J_p_bg @ dbg + self.J_p_ba @ dba
        return dR, dv, dp

def imu_residual(pre, Ri, pi, vi, bgi, bai, Rj, pj, vj, g=np.array([0, 0, -9.81])):
    """9D residual [e_R, e_v, e_p] of the IMU factor between keyframes i and j."""
    dR, dv, dp = pre.corrected(bgi, bai)
    dt = pre.dt_total
    e_R = log_so3(dR.T @ Ri.T @ Rj)
    e_v = Ri.T @ (vj - vi - g * dt) - dv
    e_p = Ri.T @ (pj - pi - vi * dt - 0.5 * g * dt**2) - dp
    return np.r_[e_R, e_v, e_p]

# ---------------- Demo: simulate a constant-turn, accelerating trajectory ----------------
rng = np.random.default_rng(0)
dt, T = 0.005, 1.0                                    # 200 Hz IMU, 1 s between keyframes
g = np.array([0.0, 0.0, -9.81])
bg_true, ba_true = np.array([0.002, -0.001, 0.003]), np.array([0.02, -0.01, 0.015])
sigma_g, sigma_a = 1.7e-4, 2.0e-3                     # example noise densities (sensor-specific)

R, v, p = np.eye(3), np.array([1.0, 0.0, 0.0]), np.zeros(3)
R0, v0, p0 = R.copy(), v.copy(), p.copy()
pre = Preintegrator(bg=np.zeros(3), ba=np.zeros(3), sigma_g=sigma_g, sigma_a=sigma_a)

for k in range(int(T / dt)):
    omega_true = np.array([0.0, 0.0, 0.5])            # 0.5 rad/s yaw rate
    a_world = np.array([0.2, 0.0, 0.0])               # 0.2 m/s^2 forward acceleration
    # ground-truth propagation
    p = p + v * dt + 0.5 * a_world * dt**2
    v = v + a_world * dt
    R = R @ exp_so3(omega_true * dt)
    # ideal IMU readings + bias + noise
    omega_m = omega_true + bg_true + rng.normal(0, sigma_g / np.sqrt(dt), 3)
    acc_m = R.T @ (a_world - g) + ba_true + rng.normal(0, sigma_a / np.sqrt(dt), 3)
    pre.integrate(omega_m, acc_m, dt)

# Residual with the TRUE biases (should be small) vs. with the WRONG (zero) biases
r_true_bias = imu_residual(pre, R0, p0, v0, bg_true, ba_true, R, p, v)
r_zero_bias = imu_residual(pre, R0, p0, v0, np.zeros(3), np.zeros(3), R, p, v)
print("residual norm with true biases :", np.round(np.linalg.norm(r_true_bias), 5))
print("residual norm with zero biases :", np.round(np.linalg.norm(r_zero_bias), 5))
print("preintegrated covariance trace :", np.round(np.trace(pre.Sigma), 8))
```

**Output**

```text
residual norm with true biases : 0.0031
residual norm with zero biases : 0.0189
preintegrated covariance trace : 0.00004
```

The values are illustrative of the expected behavior: the residual is small when the correct biases are used (limited by noise and first-order approximation) and larger when the biases are wrong, which is precisely the signal the optimizer uses to estimate biases. Exact numbers depend on the random seed, noise densities, and integration details and are not a benchmark [Unverified].

#### Factor-Graph Sketch with GTSAM (Python)

```python
import numpy as np
import gtsam
from gtsam.symbol_shorthand import X, V, B   # pose, velocity, bias keys

# IMU noise (continuous-time densities; inflate relative to datasheet values in practice)
params = gtsam.PreintegrationParams.MakeSharedU(9.81)      # gravity along -z (Z-up world)
params.setGyroscopeCovariance(np.eye(3) * (1.7e-4) ** 2)
params.setAccelerometerCovariance(np.eye(3) * (2.0e-3) ** 2)
params.setIntegrationCovariance(np.eye(3) * 1e-8)
params.setUse2ndOrderCoriolis(False)

bias0 = gtsam.imuBias.ConstantBias(np.zeros(3), np.zeros(3))
pim = gtsam.PreintegratedImuMeasurements(params, bias0)

# Feed IMU samples between keyframe 0 and keyframe 1
# for (acc, gyro, dt) in imu_samples:
#     pim.integrateMeasurement(acc, gyro, dt)

graph = gtsam.NonlinearFactorGraph()

# Priors on the first state
pose_prior = gtsam.noiseModel.Diagonal.Sigmas(np.array([0.01] * 3 + [0.05] * 3))
vel_prior  = gtsam.noiseModel.Isotropic.Sigma(3, 0.1)
bias_prior = gtsam.noiseModel.Isotropic.Sigma(6, 0.1)
graph.add(gtsam.PriorFactorPose3(X(0), gtsam.Pose3(), pose_prior))
graph.add(gtsam.PriorFactorVector(V(0), np.zeros(3), vel_prior))
graph.add(gtsam.PriorFactorConstantBias(B(0), bias0, bias_prior))

# IMU factor between keyframes 0 and 1 (couples pose, velocity, and bias)
graph.add(gtsam.ImuFactor(X(0), V(0), X(1), V(1), B(0), pim))

# Bias random-walk factor
bias_between_noise = gtsam.noiseModel.Isotropic.Sigma(6, 1e-3)
graph.add(gtsam.BetweenFactorConstantBias(B(0), B(1),
                                          gtsam.imuBias.ConstantBias(), bias_between_noise))

# Visual factors would be added as projection factors with a robust noise model, e.g.:
# robust = gtsam.noiseModel.Robust.Create(
#     gtsam.noiseModel.mEstimator.Huber.Create(1.345),
#     gtsam.noiseModel.Isotropic.Sigma(2, 1.0))
# graph.add(gtsam.GenericProjectionFactorCal3_S2(measured_uv, robust, X(i), L(j), K, body_P_sensor))
```

GTSAM's Python API names and conventions (for example, gravity sign conventions and `body_P_sensor` handling) vary by version; verify against the installed release and its `ImuFactor` documentation [Unverified]. Production estimators use `ISAM2` or a fixed-lag smoother (`BatchFixedLagSmoother`) instead of a one-shot solve.

#### Running a Standard Stack (ROS 2)

```bash
# Calibration workflow (Kalibr): camera intrinsics/extrinsics, then camera-IMU
# (Kalibr is commonly run from ROS 1 bags or via community ROS 2 conversions)
kalibr_calibrate_cameras --bag calib.bag --topics /cam0/image_raw --models pinhole-radtan \
                         --target aprilgrid.yaml
kalibr_calibrate_imu_camera --bag calib_imu.bag --cam camchain.yaml --imu imu.yaml \
                            --target aprilgrid.yaml

# Example: OpenVINS or VINS-Fusion launch (package and launch names vary by fork/version)
ros2 launch ov_msckf subscribe.launch.py config_path:=/path/to/estimator_config.yaml
ros2 launch vins vins_rviz.launch.py config_path:=/path/to/euroc_stereo_imu_config.yaml
```

Tool names, arguments, and package availability differ across ROS 2 distributions and forks; consult each project's documentation for the version in use [Unverified].

---

### Evaluation

| Metric | Notes |
| --- | --- |
| **Absolute Trajectory Error (ATE)** | RMSE after alignment; for VI systems, align with a **4-DOF** transform (translation plus yaw) because roll, pitch, and scale are observable |
| **Relative Pose Error (RPE) / drift %** | Local accuracy over fixed intervals or distances |
| **Bias and scale convergence** | Time for IMU bias and scale estimates to converge; a measure of initialization quality |
| **Consistency (NEES, NIS)** | Checks whether reported covariance matches actual error; critical for filters and marginalization |
| **Robustness** | Behavior under fast motion, blur, low texture, dynamic objects, and short visual outages |
| **Latency and compute** | Per-frame processing time, IMU-rate state output latency, CPU/GPU and memory use |

Common benchmark datasets include **EuRoC MAV** (stereo plus IMU, aerial), **TUM-VI**, **KAIST/Urban**, **ADVIO**, **Hilti SLAM Challenge**, and **UZH-FPV** for aggressive motion [Confirmed as commonly used; consult each dataset's protocol and license]. `evo` and `rpg_trajectory_evaluation` are standard evaluation tools.

---

### Common Challenges and Mitigation

| Challenge | Cause | Mitigation |
| --- | --- | --- |
| **Poor initialization** | Insufficient excitation, wrong gravity or bias, inadequate parallax | Short initialization motion, static-start averaging, staged MAP initialization |
| **Scale or bias drift in degenerate motion** | Constant velocity, planar motion | Add wheel odometry or planar constraints, encourage excitation, monitor observability |
| **Calibration error** | Wrong extrinsics or time offset | Careful offline calibration (Kalibr), online refinement, hardware sync |
| **Timestamp jitter** | Software timestamps, USB latency | Hardware triggering, PTP, driver-level timestamping, online time-offset estimation |
| **IMU noise underestimation** | Vibration (motors, wheels), temperature | Inflate noise parameters, vibration isolation, temperature compensation |
| **Filter inconsistency** | Linearization error, marginalization | FEJ, observability-constrained updates, invariant filtering, iterated updates |
| **Rolling shutter** | Row-wise exposure under motion | Global-shutter cameras or readout-time-aware models |
| **Dynamic objects** | Moving people and vehicles | Robust kernels, semantic masks, IMU-consistency gating of feature tracks |
| **Low texture and lighting** | Blank walls, dark or over-exposed scenes | Multi-sensor fusion (LiDAR, wheel odometry), exposure control, active illumination, learned features |
| **Wheel slip and vibration on ground robots** | Ground-robot dynamics | Fuse wheel odometry with slip detection; use vibration-aware noise models |
| **Loop-closure errors** | Perceptual aliasing | Geometric verification with gravity-consistency, robust back end, temporal consistency |
| **Compute limits** | Embedded hardware | Reduce features and window size, filter-based VIO (MSCKF), hardware acceleration, downscaled images |
| **Map growth** | Unbounded keyframes | Keyframe culling, submaps, map compression |

---

### Practical Considerations for AMR Deployments

- **IMU selection and placement:** use an IMU with low noise and good bias stability, rigidly mounted close to the camera (a short, stiff lever arm minimizes extrinsic uncertainty and flex); isolate from motor and wheel vibration where possible, and log the IMU at high rate (200 Hz or more).
- **Camera selection:** prefer **global-shutter** cameras with hardware-triggered exposure aligned to IMU timestamps; fix or tightly control auto-exposure; choose a field of view that balances parallax and feature overlap.
- **Synchronization:** a shared hardware clock or trigger (with the IMU timestamped at the microcontroller level) removes most timing problems; if only software timestamps exist, estimate the time offset online.
- **Ground-robot specifics:** wheeled AMRs undergo largely planar, low-excitation motion, which weakens observability of scale, accelerometer bias, and extrinsics. Fuse **wheel odometry** (with slip handling), constrain motion to a plane where valid, and consider a **stationary-detection** mechanism to apply zero-velocity updates during stops.
- **Initialization procedure:** define a startup behavior (for example, a brief stationary period followed by a gentle maneuver) so the estimator initializes reliably before autonomy begins.
- **State estimator integration:** treat VI-SLAM as one source in the robot's estimation stack: feed its odometry into a higher-level estimator (for example, an EKF fusing wheel odometry and IMU) that publishes `odom → base_link`, and use loop-closure output for the `map → odom` correction.
- **Fallback behavior:** monitor tracking quality (tracked-feature count, reprojection residuals, bias estimates, covariance growth) and define degradation handling: switch to wheel/IMU dead reckoning, slow or stop the robot, or relocalize.
- **Map lifecycle:** build and validate a map in a mapping session, save keyframes and landmarks, then run in localization mode; verify that the chosen system supports map serialization and relocalization across sessions and changing conditions.
- **Combine with LiDAR where safety or robustness demands it:** visual-inertial systems degrade in darkness and textureless environments, so industrial AMRs often add LiDAR (visual-LiDAR-inertial fusion), and safety functions rely on separately certified safety sensors rather than the SLAM stack.
- **Compute planning:** profile end-to-end latency on the target hardware and keep the estimator's output rate compatible with the controller; filter-based VIO offers predictable cost on embedded processors.
- **Recording and replay:** log raw images, IMU, and wheel odometry so calibration and parameter changes can be evaluated offline against ground truth or repeatable runs.

---

### Comparison: Visual-Inertial vs. Visual-Only vs. LiDAR-Inertial

| Aspect | Visual-only SLAM | Visual-inertial SLAM | LiDAR-inertial SLAM |
| --- | --- | --- | --- |
| **Scale (monocular)** | Unobservable | Observable | Observable (direct range) |
| **Gravity / roll-pitch** | Unobservable | Observable | Observable |
| **Fast motion / blur robustness** | Poor | Improved (IMU bridges gaps) | Good (deskewing with IMU) |
| **Textureless or dark scenes** | Fails | Degrades (IMU bridges short gaps only) | Unaffected by lighting; affected by geometric degeneracy |
| **Drift correction dimension** | Sim(3) (7 DOF) monocular; SE(3) otherwise | 4 DOF (position and yaw) | 6 DOF (SE(3)) or 4 DOF with a gravity-aligned IMU |
| **Calibration burden** | Intrinsics (and stereo) | Intrinsics plus camera-IMU extrinsics and time offset | LiDAR-IMU extrinsics and time offset |
| **Sensor cost and power** | Low | Low to moderate | Higher |
| **Semantic and appearance richness** | High | High | Low without fusion |
| **Typical AMR role** | Cost-sensitive localization | Robust, low-cost pose estimation, aerial and handheld platforms, AR/VR | Primary mapping in many industrial AMRs |

---

### Conclusion

Visual-inertial SLAM tightly couples camera measurements (reprojection constraints that bound drift and enable loop closure) with IMU measurements (high-rate motion constraints that resolve metric scale, gravity direction, and short-term dynamics). IMU preintegration turns raw inertial data into compact relative-motion factors with first-order bias correction, allowing the estimator to be formulated either as a filter (MSCKF, error-state EKF) with predictable cost or as sliding-window and keyframe-graph optimization with higher accuracy and native loop closure. The formulation's observability properties (4 unobservable degrees of freedom: global position and yaw), the need for careful camera-IMU spatial and temporal calibration, robust initialization, and consistency-preserving marginalization determine real-world performance. For AMRs, reliable deployment further depends on hardware synchronization, wheel-odometry fusion to compensate for weak excitation in planar motion, defined initialization and fallback behaviors, and complementary sensing where lighting or texture cannot be guaranteed.

---

**Related Topics**

- IMU noise modeling, Allan variance analysis, and bias random walks
- IMU preintegration theory on $SO(3)$ and $SE_2(3)$; continuous-time preintegration
- Camera-IMU spatial and temporal calibration with Kalibr and online calibration
- Multi-State Constraint Kalman Filter (MSCKF), OpenVINS, and null-space projection
- Error-state and invariant Kalman filtering; observability-constrained EKF
- First-Estimates Jacobian and marginalization consistency
- Sliding-window optimization, marginalization, and Schur complement priors
- Visual-inertial initialization methods (VINS-Mono alignment, ORB-SLAM3 MAP initialization)
- Observability analysis of visual-inertial navigation systems
- 4-DOF pose graph optimization and loop closure for VIO
- Multi-map (Atlas) SLAM and map merging
- Rolling-shutter and event-camera visual-inertial odometry
- Wheel-odometry and planar-motion constraints in visual-inertial systems
- Visual-LiDAR-inertial fusion
- Learning-based visual-inertial odometry and hybrid learned-geometric systems
- Evaluation with EuRoC, TUM-VI, and Hilti benchmarks; NEES/NIS consistency tests