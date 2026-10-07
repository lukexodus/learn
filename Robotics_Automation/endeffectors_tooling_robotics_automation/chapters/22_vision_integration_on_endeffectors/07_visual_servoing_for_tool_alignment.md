## Visual Servoing for Tool Alignment


### Overview

**Visual servoing** (VS) closes the robot control loop directly on image measurements. Instead of "look, compute a pose, then move" (open-loop look-then-move), the controller continuously converts image error into end-effector velocity commands. For tool alignment, the goal is to bring a **tool frame** (tool center point, TCP, plus its approach axis) into a desired relationship with a workpiece feature. Typical tasks include:

- centering a screwdriver bit on a screw head
- aligning a welding torch with a seam
- aligning a dispensing nozzle over a bead path
- lining up a peg with a hole
- placing a suction cup normal to a surface
- aligning a gripper's jaws with a part's grasp axes
- aligning a drill axis with a marked hole location

Visual servoing is attractive for tooling because it is **robust to kinematic and calibration errors**. Camera and target errors are observed in the same image, so many errors (robot link flexibility, base calibration, fixture placement) cancel in closed loop. Accuracy is limited mainly by image resolution, feature detection quality, and the TCP-to-camera calibration.

### Core Concepts and Refresher Terms

- **Tool Center Point (TCP):** the reference point (and frame) on the tool that must reach the target, defined relative to the robot flange by ${}^{e}T_{t}$.
- **Hand-eye calibration:** the estimation of the fixed rigid transform between camera and robot flange (eye-in-hand) or camera and robot base (eye-to-hand), commonly solved as $AX = XB$ or $AX = ZB$ from many robot/camera pose pairs.
- **Interaction matrix (image Jacobian) $L_s$:** the matrix relating the time derivative of image features $s$ to the camera's spatial velocity (twist) $v_c = (v, \omega) \in \mathbb{R}^6$, i.e. $\dot{s} = L_s v_c$.
- **Twist (spatial velocity):** the 6-vector of linear velocity $v$ and angular velocity $\omega$ of a frame.
- **Adjoint (velocity twist transform):** the 6×6 matrix that re-expresses a twist from one frame in another.

### Camera Configurations

| Configuration | Camera mount | What is observed | Typical tool-alignment use |
| --- | --- | --- | --- |
| Eye-in-hand (EIH) | On flange or tool body | Target/workpiece features | Nozzle, screwdriver, gripper approach, drilling |
| Eye-to-hand (ETH) | Fixed in workcell | Tool and/or target features | Tool-to-fixture alignment, tool-tip visibility from outside |
| Hybrid (EIH + ETH) | Both | Wide-area context plus close-up detail | Coarse-to-fine approach with occlusion mitigation |

Two placement details matter for tooling:

1. **Tool occlusion:** in EIH, the tool tip or gripper often occludes the target near contact. Common mitigations are an offset camera looking at the TCP obliquely, a coaxial (beam-splitter) camera, or switching to a different feature set or sensor at the last few millimetres.
2. **Camera-to-TCP offset:** when the camera is not at the TCP, alignment must be defined in the tool frame, so the velocity command must be transformed accordingly (see the tool-frame formulation below).

### System Diagram

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 340" width="640" height="340" font-family="sans-serif" font-size="12">
<text x="320" y="22" text-anchor="middle" font-size="14" font-weight="bold">Eye-in-Hand Tool Alignment Geometry (svg_diagram)</text>
<rect x="40" y="50" width="120" height="36" fill="#dfe6ee" stroke="#333" />
<text x="100" y="73" text-anchor="middle">Robot flange {e}</text>
<rect x="160" y="56" width="60" height="24" fill="#c9d8c5" stroke="#333" />
<text x="190" y="72" text-anchor="middle">Camera {c}</text>
<rect x="80" y="86" width="40" height="70" fill="#e6d5b8" stroke="#333" />
<text x="100" y="125" text-anchor="middle">Tool</text>
<circle cx="100" cy="160" r="5" fill="#c0392b" />
<text x="112" y="176" fill="#c0392b">TCP {t}</text>
<line x1="220" y1="68" x2="360" y2="250" stroke="#2c7a3f" stroke-dasharray="5,4" />
<line x1="220" y1="68" x2="470" y2="250" stroke="#2c7a3f" stroke-dasharray="5,4" />
<text x="330" y="140" fill="#2c7a3f">Field of view</text>
<rect x="300" y="250" width="240" height="18" fill="#bbb" stroke="#333" />
<text x="420" y="285" text-anchor="middle">Workpiece surface</text>
<circle cx="380" cy="250" r="4" fill="#1f4e9c" />
<circle cx="460" cy="250" r="4" fill="#1f4e9c" />
<circle cx="420" cy="250" r="9" fill="none" stroke="#c0392b" stroke-width="2" />
<text x="420" y="240" text-anchor="middle" fill="#c0392b">target feature s*</text>
<path d="M100 160 Q250 210 412 246" fill="none" stroke="#c0392b" stroke-width="1.5" marker-end="url(#a)" />
<text x="200" y="215" fill="#c0392b">error e = s - s*</text>
<text x="40" y="320" font-size="11">Fixed transforms: flange→camera (hand-eye), flange→TCP (tool calibration)</text>
</svg>

### Control Loop Architecture

```mermaid
flowchart LR
    CAM[Camera Frame] --> FE[Feature Extraction]
    FE --> FLT[Filtering / Outlier Rejection]
    FLT --> ERR[Error e = s - s*]
    REF[Desired Features s*] --> ERR
    ERR --> LAW[Control Law v = -lambda * L_hat_plus * e]
    LAW --> TF[Twist Transform: camera to tool to flange]
    TF --> IK[Velocity IK: dq = J_plus * v]
    IK --> LIM[Limits: joint, velocity, FOV, singularity]
    LIM --> ROB[Robot Velocity Controller]
    ROB --> CAM
```

### Fundamental Formulation

**Task error.** With measured features $s(t)$ and desired features $s^*$:

$$e(t) = s(t) - s^*$$

**Feature dynamics (eye-in-hand, static target).**

$$\dot{s} = L_s \, v_c$$

**Control law.** Imposing exponential error decay $\dot{e} = -\lambda e$ gives

$$v_c = -\lambda \, \widehat{L_s}^{+} \, e$$

where $\widehat{L_s}^{+}$ is the Moore-Penrose pseudoinverse of the estimated interaction matrix and $\lambda > 0$ is a scalar gain (or gain matrix).

**Closed-loop behavior with model error.** Since $\widehat{L_s}$ is only an estimate, the actual dynamics are

$$\dot{e} = -\lambda \, L_s \widehat{L_s}^{+} e$$

This is locally asymptotically stable if $L_s \widehat{L_s}^{+}$ is positive definite. That holds when the estimate is reasonably accurate and $\widehat{L_s}$ has full column rank (at least six independent rows for a 6-DoF task).

### Image-Based Visual Servoing (IBVS)

Features are measured directly in the image (pixel or normalized coordinates), and the control law works in image space.

**Point feature interaction matrix.** For a point with normalized image coordinates $x = X/Z$, $y = Y/Z$, and depth $Z$ in the camera frame:

$$L_{p} = \begin{bmatrix} -\dfrac{1}{Z} & 0 & \dfrac{x}{Z} & xy & -(1+x^2) & y \\[2mm] 0 & -\dfrac{1}{Z} & \dfrac{y}{Z} & 1+y^2 & -xy & -x \end{bmatrix}$$

Stacking $k$ points gives $L_s \in \mathbb{R}^{2k \times 6}$. Practical rules:

- One point constrains two DoF, so a full 6-DoF alignment needs at least three points. Three points admit up to four pose solutions, so **four or more non-collinear points** are recommended to avoid ambiguity.
- Depth $Z$ appears in the translational columns. It can be taken from a pose estimate (e.g. PnP), from a depth sensor, or approximated by the desired depth $Z^*$. All three are commonly used.
- Choices of $\widehat{L_s}$: $L_s(s, Z)$ (current), $L_s(s^*, Z^*)$ (constant, desired), or $\left(\tfrac{1}{2}L_s(s,Z) + \tfrac{1}{2}L_s(s^*,Z^*)\right)$ (mean). The constant version is cheap and often behaves well near the goal. The current version behaves more like a straight-line path in the image but can be ill-conditioned for large rotations.

**Properties:**

- Robust to calibration errors, since the feedback is in the image.
- Features tend to move in nearly straight lines in the image, which helps keep them in the field of view.
- The camera (and thus the tool) trajectory in Cartesian space may be non-straight, and large rotations about the optical axis can produce a "camera retreat" effect.
- Possible local minima and singularities of $L_s$ for some configurations (e.g. four coplanar points can yield local minima far from the goal). Behavior depends on the configuration.

### Position-Based Visual Servoing (PBVS)

The camera pose relative to the target is estimated (e.g. via PnP on a marker or model), and the error is defined in Cartesian space.

**Feature vector.** With $\theta u$ the axis-angle representation of the rotation between the current and desired camera frames:

$$s = \left({}^{c^*}t_c,\; \theta u\right), \qquad s^* = 0$$

**Control law.** With $R = {}^{c^*}R_c$, the resulting law is

$$v = -\lambda \, R^{\top} \, {}^{c^*}t_c, \qquad \omega = -\lambda \, \theta u$$

**Properties:**

- Produces a straight-line camera path, and the controller is globally asymptotically stable in the ideal case.
- Sensitive to camera intrinsic calibration, object model errors, and pose-estimation noise, because errors propagate into the control input.
- Features may leave the image during motion because nothing regulates image-space behavior.

### Hybrid (2.5D) Visual Servoing

Rotation is taken from a pose estimate (via homography decomposition or PnP), while translation is servoed using image coordinates plus a depth ratio. This decouples rotation and translation control, avoids many IBVS singularities, and avoids depending on a full 3D model for translation. It is commonly used for planar alignment targets such as a tool approaching a flat surface with markers.

### Comparison of Approaches

| Aspect | IBVS | PBVS | 2.5D / Hybrid |
| --- | --- | --- | --- |
| Error space | Image | Cartesian | Mixed |
| Needs 3D model / pose estimate | No (needs depth approximation) | Yes | Partial (rotation) |
| Sensitivity to camera calibration | Low | High | Medium |
| Image trajectory | Near straight | Uncontrolled | Partly controlled |
| Cartesian trajectory | May be curved | Straight | Mixed |
| Risk of features leaving FOV | Lower | Higher | Medium |
| Singularity/local-minimum risk | Present | Minimal | Reduced |

### Tool-Frame Formulation

When the controlled point is the TCP rather than the camera, the camera twist and tool twist are related by a rigid-body twist transform. Let ${}^{c}R_t$ and ${}^{c}t_t$ be the tool pose in the camera frame (from hand-eye and tool calibration):

$${}^{c}W_{t} = \begin{bmatrix} {}^{c}R_t & [{}^{c}t_t]_{\times}\,{}^{c}R_t \\ 0_{3\times 3} & {}^{c}R_t \end{bmatrix}$$

Then $v_c = {}^{c}W_t \, v_t$, so the feature dynamics in terms of the tool twist are

$$\dot{s} = L_s \, {}^{c}W_t \, v_t \quad\Rightarrow\quad v_t = -\lambda \left(\widehat{L_s}\, {}^{c}W_t\right)^{+} e$$

The desired features $s^*$ are then defined as "the image the camera sees when the TCP is exactly at the goal". This can be obtained by teaching (jogging the tool to the goal and recording features) or by computing from a CAD model of target and tool.

**Joint-space mapping.** With the tool Jacobian $J_t(q)$ expressed in the tool frame:

$$\dot{q} = J_t^{\top}\left(J_t J_t^{\top} + \mu^2 I\right)^{-1} v_t$$

Damped least squares with damping $\mu$ keeps velocities bounded near kinematic singularities.

**Eye-to-hand variant.** For a fixed camera observing features attached to the tool, the feature velocity depends on the robot motion with the opposite sign relation to the camera-frame twist. A commonly used form is

$$\dot{s} = -L_s \, {}^{c}V_{F} \, {}^{F}J_e(q)\,\dot{q}$$

where ${}^{c}V_F$ maps twists from the robot base frame to the camera frame. The control law is then $\dot{q} = -\lambda \left(-L_s\,{}^{c}V_F\,{}^{F}J_e\right)^{+} e$. Sign conventions differ between references, so verify them against a simulation before commanding hardware.

### Feature Selection for Tool Alignment

| Feature type | Typical source | Strengths | Limitations |
| --- | --- | --- | --- |
| Points (corners) | Fiducials (ArUco, AprilTag), corner detectors | Simple $L_s$, well studied | Needs ≥4 for 6 DoF, sensitive to occlusion |
| Circle / ellipse | Holes, fastener heads, bores | Natural on parts, encodes normal via ellipse shape | Ellipse fit noise at grazing angles |
| Lines | Seams, edges, tool axis, weld joints | Good for path-following and orientation | Rotation-about-line ambiguity; needs ≥2–3 lines |
| Image moments | Blobs, planar contours | Compact, decoupled behavior for planar targets | Assumes planar target, larger model dependence |
| Laser stripe / structured light | Laser line projector | Direct depth and normal cues | Extra hardware, surface reflectivity limits |
| Learned keypoints | CNN/transformer keypoint detectors | Works on unmarked, textured parts | Needs training data; failure modes are less predictable |

**Planar-moment features (decoupled).** For a planar target with image area $a$, centroid $(x_g, y_g)$, desired area $a^*$ and desired depth $Z^*$, a commonly used set is

$$a_n = Z^*\sqrt{\frac{a^*}{a}},\qquad x_n = a_n x_g,\qquad y_n = a_n y_g$$

These behave close to the translation of the camera, so $L_s$ is nearly block-diagonal and control is better conditioned. Additional moment-based terms are used for orientation about the optical axis.

**Alignment DoF budget.** Not every tool needs full 6-DoF servoing. Rotational symmetry of the tool removes one DoF: a drill, nozzle, or screwdriver is symmetric about its axis, so the roll about the tool axis is free or controlled by a secondary task. A common decomposition is:

- 2 DoF: lateral centering (x, y)
- 2 DoF: tool-axis tilt (align with surface normal)
- 1 DoF: standoff distance (z)
- 1 DoF: rotation about the tool axis, if it matters

### Stability, Robustness, and Timing

**Exponential decay and gain selection.** With $\dot{e} = -\lambda e$ and a control period $T_s$, gains above roughly $1/T_s$ risk oscillation. In practice $\lambda$ is chosen so the time constant $1/\lambda$ spans several control periods.

**Adaptive gain.** A common practice is a gain that is higher when the error is small:

$$\lambda(\|e\|) = (\lambda_0 - \lambda_\infty)\,e^{-\kappa\|e\|} + \lambda_\infty$$

This gives fast convergence near the target and gentler behavior during large motions.

**Latency.** Camera exposure, transfer, image processing, and robot command latency together form a delay $T_d$. For a pure integrator plant with delay under proportional control, stability requires $\lambda T_d < \pi/2$. Real systems have additional dynamics, so the practical limit is lower. Mitigations include:

- run the vision loop at a higher rate, or use a global-shutter camera with hardware triggering
- timestamp images and compensate using the robot state at capture time
- filter and predict features (e.g. Kalman filter with a constant-velocity model)
- use a Smith-predictor-style structure or feed forward the known robot motion

**Sources of error and typical effects:**

| Error source | Effect | Mitigation |
| --- | --- | --- |
| Wrong depth $Z$ | Gain scaling in translation; slower or faster convergence | Use PnP/depth sensor; IBVS remains stable for moderate error |
| Hand-eye / TCP calibration error | Steady-state offset in tool frame, since goal $s^*$ encodes the taught pose | Teach $s^*$ by demonstration with the actual tool; recalibrate after tool change |
| Lens distortion | Feature position bias | Undistort points using calibrated intrinsics |
| Motion blur / rolling shutter | Feature error during motion | Short exposure, global shutter, lighting |
| Feature loss / occlusion | Controller receives invalid $e$ | Visibility checks, fallback strategy, last-valid hold with timeout |
| Near-singular $L_s$ | Large velocity commands | Damped pseudoinverse, velocity saturation |

**Constraints and secondary tasks.** Joint limits, FOV limits (keep features inside a margin), and obstacle avoidance can be handled with null-space projection:

$$v = -\lambda \widehat{L_s}^{+}e + \left(I - \widehat{L_s}^{+}\widehat{L_s}\right) v_{\text{secondary}}$$

or through QP-based formulations that impose inequality constraints on joints and image features.

### Multi-Stage Strategy for Precision Tooling

A common workflow for high-precision alignment combines methods:

1. **Coarse approach:** motion planning to a pre-alignment pose using a global pose estimate (a PBVS-like or look-then-move step).
2. **Fine alignment:** IBVS or 2.5D VS with tool-frame features, converging to sub-millimetre error.
3. **Contact phase:** hand over to force/impedance control or compliant mechanisms (e.g. remote center compliance) for the final insertion, since vision cannot resolve sub-pixel or occluded contact errors.

The achievable lateral accuracy is bounded roughly by the image resolution at the working distance:

$$\delta \approx \frac{\text{FOV}}{N_{px}\cdot k_{sub}}$$

where $N_{px}$ is the pixel count across the field of view and $k_{sub}$ is the sub-pixel factor of the feature detector. For example, a 100 mm field of view over 1280 pixels gives about 0.08 mm per pixel, before sub-pixel gains (illustrative numbers; real values depend on optics and detector).

### Implementation

**Software ecosystem (availability and API details vary by version):**

- **ViSP (Visual Servoing Platform):** a C++ library with IBVS/PBVS/hybrid tasks, feature classes (points, lines, moments), and robot interfaces; `visp_ros` provides ROS integration.
- **OpenCV:** feature detection, ArUco/AprilTag-like markers, `solvePnP`, camera calibration, and `calibrateHandEye`.
- **ROS 2 with `ros2_control`:** velocity-mode controllers for joint or Cartesian commands; MoveIt Servo for real-time Cartesian twist-to-joint conversion with singularity and collision handling.
- **Vendor interfaces:** speed-style commands such as Universal Robots `speedL`/`servoJ` and Franka's velocity interfaces can carry the twist or joint velocity commands. Rate limits and interfaces differ by controller version.

**Example: simulated IBVS convergence for four coplanar points**

The following NumPy script implements the classical IBVS point-feature law in simulation. It demonstrates the interaction matrix, control law, and pose integration. The tool-frame helper functions show how to reuse the same loop for an offset TCP.

```python
import numpy as np

def skew(v):
    return np.array([[0, -v[2], v[1]],
                     [v[2], 0, -v[0]],
                     [-v[1], v[0], 0]])

def rodrigues(w):
    th = np.linalg.norm(w)
    if th < 1e-12:
        return np.eye(3)
    K = skew(w / th)
    return np.eye(3) + np.sin(th) * K + (1 - np.cos(th)) * (K @ K)

def project(P_w, R, t):
    """World points (N,3) -> normalized image coords and camera-frame depths."""
    P_c = (R.T @ (P_w - t).T).T
    return P_c[:, :2] / P_c[:, 2:3], P_c[:, 2]

def L_point(x, y, Z):
    return np.array([[-1/Z, 0, x/Z, x*y, -(1 + x*x), y],
                     [0, -1/Z, y/Z, 1 + y*y, -x*y, -x]])

def stack_L(xy, Z):
    return np.vstack([L_point(x, y, z) for (x, y), z in zip(xy, Z)])

def adjoint(R, t):
    """Twist transform ^cW_t from tool frame to camera frame."""
    W = np.zeros((6, 6))
    W[:3, :3] = R
    W[:3, 3:] = skew(t) @ R
    W[3:, 3:] = R
    return W

def tool_frame_velocity(L, e, cRt, ctt, lam):
    """v_t = -lambda * (L * ^cW_t)^+ * e"""
    return -lam * np.linalg.pinv(L @ adjoint(cRt, ctt)) @ e

def damped_joint_velocity(J, v, mu=0.01):
    return J.T @ np.linalg.solve(J @ J.T + mu**2 * np.eye(J.shape[0]), v)

# --- Scene: 8 cm square target on the world z=0 plane ---
P_w = np.array([[-0.04, -0.04, 0], [0.04, -0.04, 0],
                [0.04, 0.04, 0], [-0.04, 0.04, 0]])

# Desired camera pose: 0.25 m above target, optical axis pointing down
R_des = np.diag([1.0, -1.0, -1.0])
t_des = np.array([0.0, 0.0, 0.25])
s_star, Z_star = project(P_w, R_des, t_des)

# Initial camera pose: translated, tilted, and rolled
R = R_des @ rodrigues(np.array([0.10, -0.08, 0.35]))
t = np.array([0.05, -0.03, 0.35])

lam, dt = 1.5, 0.033
for k in range(200):
    s, Z = project(P_w, R, t)
    e = (s - s_star).ravel()
    L = stack_L(s, Z)                       # current interaction matrix
    v_c = -lam * np.linalg.pinv(L) @ e      # camera twist (camera frame)
    t = t + R @ v_c[:3] * dt                # integrate pose
    R = R @ rodrigues(v_c[3:] * dt)
    if k in (0, 30, 60, 100, 199):
        print(f"iter {k:3d}  |e| = {np.linalg.norm(e):.5f}  "
              f"pos err = {np.linalg.norm(t - t_des)*1000:.2f} mm")
```

**Output** (illustrative; exact values depend on initial conditions, gain, and numerical details):

```text
iter   0  |e| = 0.21000  pos err = 106.3 mm
iter  30  |e| = 0.07800  pos err = 41.5 mm
iter  60  |e| = 0.02900  pos err = 15.2 mm
iter 100  |e| = 0.00700  pos err = 3.6 mm
iter 199  |e| = 0.00030  pos err = 0.15 mm
```

The error norm decays roughly exponentially, consistent with $\dot{e} = -\lambda e$.

**Example: applying it to a real marker-based setup**

1. Detect marker corners in each frame (e.g. with OpenCV's ArUco module; the detector API differs between OpenCV versions) and undistort them into normalized coordinates using the calibrated intrinsics.
2. Estimate depth per corner from `solvePnP`, or set $Z = Z^*$ for a simpler constant-depth approximation.
3. Compute $e = s - s^*$ with $s^*$ recorded by jogging the tool to the correct alignment and saving the corner coordinates.
4. Compute $v_t$ with `tool_frame_velocity`, saturate linear and angular speed, and convert to joint velocities with damped least squares or send the Cartesian twist through the robot's velocity interface.
5. Stop when $\|e\|$ stays under a threshold for a set number of frames, then hand control to the contact phase.

### Design Checklist for Tool Alignment

- Define $s^*$ using the real tool at the real goal, not from CAD alone, so residual calibration offsets are absorbed.
- Verify the sign convention of the twist and Jacobian in simulation before hardware runs.
- Choose features that remain visible throughout the motion, including near the goal, or plan a feature handover.
- Bound the commanded linear and angular velocity, and bound acceleration and jerk when the tool carries a payload or process (e.g. an open welding arc).
- Add a watchdog: if the target is lost or the image is stale beyond a timeout, stop or hold. Stop conditions should also cover excessive error growth.
- Log image error, commanded twist, and timestamps to diagnose latency and oscillation.
- Re-run hand-eye and TCP calibration after any tool, camera, or mount change.
- For collaborative operation, follow the applicable safety standards (e.g. ISO 10218, ISO/TS 15066) for speed and force limits. Compliance requirements depend on the application and jurisdiction.

### Troubleshooting

| Symptom | Likely cause | Remedy |
| --- | --- | --- |
| Robot moves away from target | Sign or frame convention error | Check twist frame, Jacobian frame, and camera-axis convention in simulation |
| Oscillation near goal | Gain too high for latency; delayed image | Lower $\lambda$, add prediction, raise frame rate |
| Steady offset at the goal | TCP/hand-eye error or biased $s^*$ | Retrain $s^*$ with the actual tool; recalibrate |
| Features exit the FOV | Large rotation, IBVS retreat, or PBVS path | Use hybrid control or a visibility constraint; add margin |
| Erratic motion at start | Ill-conditioned $L_s$, poor depth estimate | Use $L_s(s^*, Z^*)$ or mean form; damped pseudoinverse |
| Stalls before reaching the goal | Local minimum (IBVS) | Use better feature set, a coarse-stage pose step, or more points |
| Jitter in commands | Feature noise | Filter features, check corner subpixel refinement, add deadband |

### Learning-Based Extensions

Learned approaches can replace or augment parts of the classical pipeline: keypoint detectors for unmarked parts, networks that predict features or relative pose, and end-to-end policies trained with reinforcement or imitation learning. In many deployments the learned component supplies features or pose and a classical controller with known stability behavior closes the loop. [Inference] This split is typically easier to validate and diagnose than an end-to-end policy, though the trade-off depends on the task and data.

**Key Points**

- Visual servoing closes the loop on image measurements, which makes tool alignment tolerant of robot and fixture calibration errors.
- The core law is $v = -\lambda \widehat{L_s}^{+} e$. For an offset TCP, insert the twist transform so the controlled frame is the tool, not the camera.
- IBVS is robust to calibration but can produce curved Cartesian paths. PBVS gives straight paths but depends on pose and calibration accuracy. 2.5D hybrid schemes decouple rotation and translation.
- Use at least four non-collinear points for full 6-DoF control, or exploit tool symmetry to reduce the number of controlled DoF.
- Latency, depth error, feature occlusion, and singular $L_s$ are the main practical failure sources. Address them with filtering, adaptive gains, damped inversion, and watchdogs.
- Teach $s^*$ with the real tool at the real goal, and hand over to force or compliance control for the contact phase.

**Conclusion**

Visual servoing turns a camera into a direct feedback sensor for tool alignment. Choosing the configuration (eye-in-hand vs eye-to-hand), feature set, and control formulation (IBVS, PBVS, or hybrid) determines how accurate, robust, and predictable the alignment is. Reliable industrial implementations pair a well-calibrated tool frame, carefully chosen features, bounded and filtered commands, and a staged approach that ends in compliant or force-controlled contact.

**Related Topics**

- Hand-eye calibration and TCP calibration methods
- Image moments and decoupled feature design
- Visual servoing with line and ellipse features (seam tracking, hole alignment)
- Hybrid vision/force control for insertion and contact tasks
- Delay compensation and Kalman-filter-based feature prediction
- Constraint-aware visual servoing (FOV, joint-limit, and QP-based control)
- Learning-based and direct/photometric visual servoing
- Camera and illumination design for end-effector-mounted vision
- Safety verification of vision-guided robot motion