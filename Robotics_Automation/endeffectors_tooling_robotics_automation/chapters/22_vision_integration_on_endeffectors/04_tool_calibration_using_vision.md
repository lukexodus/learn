## Tool Calibration Using Vision


### Overview and Purpose

Tool calibration estimates the rigid transform between the robot's flange (mounting frame) and the **Tool Center Point (TCP)**, the functional point of an end-effector such as a gripper fingertip midpoint, a suction cup face, a welding wire tip, a dispensing needle, or a probe. The controller only knows the flange pose from forward kinematics. Any error in the assumed TCP appears directly as positioning error at the workpiece, and orientation error in the tool axis is amplified by the tool length.

Vision-based tool calibration measures the tool with a camera instead of physically touching it to a reference point. It is non-contact, fast enough to repeat after every tool change or suspected collision, and works for tools that cannot tolerate contact (needles, laser heads, fragile probes).

The unknown is a homogeneous transform in $SE(3)$:

$$T_{e,tcp} = \begin{bmatrix} R_{tcp} & t_{tcp} \\ 0 & 1 \end{bmatrix}$$

where $e$ is the flange (end-effector) frame and $tcp$ is the tool frame.

**Key Points**

- Tool calibration and hand-eye calibration are distinct problems. Hand-eye calibration finds the camera pose relative to the robot. Tool calibration finds the tool pose relative to the flange. Several vision-based tool methods require a hand-eye result, while others do not.
- Tool calibration has two parts: **TCP position** (3 unknowns) and **tool orientation** (3 unknowns). Many tasks (a spherical probe, a drill along a known axis) need only position plus one axis direction.
- Vision-based methods fall into three families: pivot/point-locking, target-on-tool, and direct tool detection.
- Accuracy is bounded by robot kinematic accuracy, camera resolution at the working distance, and how well the physical tool tip can be localized.

### Tool Frame Conventions

| Item | Definition |
| --- | --- |
| Flange frame $\{e\}$ | Mechanical mounting frame at the robot's last link |
| TCP frame $\{tcp\}$ | Frame at the functional point of the tool |
| Tool axis | Usually the $z$ axis of $\{tcp\}$, pointing from the flange toward the work surface |
| Tool offset | $t_{tcp}$, the translation from the flange origin to the TCP expressed in $\{e\}$ |
| Tool orientation | $R_{tcp}$, rotation of the TCP frame relative to $\{e\}$ |

Controllers store the TCP in different formats (position plus Euler angles, position plus rotation vector, quaternion), with different angle conventions and units (mm versus m, degrees versus radians). Confirm the vendor convention before writing a calibrated value to the controller. Conventions vary between manufacturers.

### Method Families

| Family | Principle | Needs Hand-Eye? | Estimates | Typical Use |
| --- | --- | --- | --- | --- |
| Pivot calibration (visual tip locking) | Rotate the tool about a fixed tip location seen by the camera | Optional | $t_{tcp}$ (and world point) | Probe tips, needles, pointed tools |
| Target-on-tool | Fixed calibration target on the tool; solve as hand-eye problem | No (camera can be arbitrary) | $T_{e,tool}$ full pose | Tools with a flat mounting surface for a marker |
| Direct tool detection (edge/silhouette) | Detect tip or axis in image from multiple views, triangulate | Yes, or a calibrated stereo rig | $t_{tcp}$, axis direction | Grippers, welding torches, dispensers |
| Fiducial touch / visual servo to reference | Servo tool tip to a known visual reference from several orientations | Optional | $t_{tcp}$ | Contact-free TCP identification |
| 3D model registration | Register tool CAD model to depth data | Yes | Full pose | Complex tool geometry |

### Mathematical Foundations

#### Pivot Calibration

If the tool tip is held at a fixed point in space while the flange rotates about it, the tip position is constant in the base frame for every pose $i$:

$$R_e^{(i)}\, t_{tcp} + t_e^{(i)} = p_{tip}$$

where $(R_e^{(i)}, t_e^{(i)})$ is the flange pose from forward kinematics and $p_{tip}$ is the unknown fixed tip location in the base frame. Rearranging for $N$ poses gives one linear system in six unknowns:

$$\begin{bmatrix} R_e^{(1)} & -I \\ R_e^{(2)} & -I \\ \vdots & \vdots \\ R_e^{(N)} & -I \end{bmatrix} \begin{bmatrix} t_{tcp} \\ p_{tip} \end{bmatrix} = \begin{bmatrix} -t_e^{(1)} \\ -t_e^{(2)} \\ \vdots \\ -t_e^{(N)} \end{bmatrix}$$

This is solved by linear least squares (or SVD). The system is well-conditioned only when the flange orientations are diverse. Rotations about a single axis leave the translation along that axis unobservable.

In the visual variant, the camera observes the tip position in the image and the robot is servoed (by a visual error signal) so that the tip pixel stays fixed at a reference location while the orientation changes. The pivot constraint is then satisfied by feedback rather than by a mechanical socket.

#### Target-on-Tool (Hand-Eye Style)

A marker or calibration board is rigidly attached to the tool. Let $M$ be the marker frame. Define $X = T_{e,m}$ as the unknown flange-to-marker transform. A camera with a known or arbitrary fixed pose observes the marker at several flange poses:

$$T_{b,e}^{(i)}\, X = T_{b,c}\, T_{c,m}^{(i)}$$

This is the robot-world/hand-eye problem $A_i X = Z B_i$ with $Z = T_{b,c}$ (camera in the base frame) also unknown, and it is solvable without a prior hand-eye calibration. After $X$ is found, the TCP is obtained from a known marker-to-TCP offset (from the mechanical design) or by a second, tip-specific step:

$$T_{e,tcp} = X\, T_{m,tcp}$$

This method returns the full 6-DoF marker pose. It does not by itself locate the physical tip. Accuracy at the tip depends on how accurately the marker-to-tip transform is known.

#### Direct Tip Triangulation

With a calibrated camera pair (or one camera moved to two known poses), the tip is detected as a 2D point in each view. Triangulating the rays gives the 3D tip position in the camera frame:

$$p_c = \arg\min_p \sum_{j} \left\| u_j - \pi\!\left(K_j,\; T_{j}\, p\right) \right\|^2$$

The base-frame tip position follows from the hand-eye result: $p_b = T_{b,c}\, p_c$. If the flange pose is known for the same capture, the TCP offset in the flange frame is:

$$t_{tcp} = \left(R_e\right)^{\top}\left(p_b - t_e\right)$$

Repeating over many flange orientations and averaging (or solving the linear least-squares problem for a single constant $t_{tcp}$) reduces the influence of noise and hand-eye error.

#### Tool Axis Estimation

The tool axis direction is estimated from multiple views by fitting a line to detected edges or to the tip and a second point along the tool. In the image, the tool axis projects as a 2D line, which defines a plane through the camera center (an interpretation plane). With two views, the axis direction is the intersection of the two planes. Let $n_1$, $n_2$ be the plane normals in a common frame:

$$d_{axis} = \frac{n_1 \times n_2}{\left\| n_1 \times n_2 \right\|}$$

The axis direction becomes the $z$ axis of the TCP, and the remaining orientation degree of freedom (roll about the axis) is either arbitrary (for axisymmetric tools) or determined from an asymmetric feature or from mechanical design.

### Setup Geometry

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 660 360" width="660" height="360" font-family="sans-serif" font-size="13">
<title>Vision-Based TCP Calibration Frames (svg_diagram)</title>
<text x="330" y="22" text-anchor="middle" font-weight="bold">Vision-Based TCP Calibration Geometry (svg_diagram)</text>
<rect x="30" y="270" width="100" height="55" fill="#e8eef7" stroke="#333" />
<text x="80" y="302" text-anchor="middle">Base {b}</text>
<rect x="250" y="120" width="110" height="55" fill="#e8f7ea" stroke="#333" />
<text x="305" y="152" text-anchor="middle">Flange {e}</text>
<rect x="290" y="230" width="30" height="70" fill="#dddddd" stroke="#333" />
<text x="305" y="320" text-anchor="middle">Tool</text>
<circle cx="305" cy="305" r="6" fill="#c0392b" />
<text x="345" y="308" fill="#c0392b">TCP</text>
<rect x="500" y="80" width="120" height="55" fill="#fff4e0" stroke="#333" />
<text x="560" y="112" text-anchor="middle">Camera {c}</text>
<line x1="130" y1="285" x2="250" y2="160" stroke="#333" stroke-width="2" marker-end="url(#a2)" />
<text x="150" y="215" text-anchor="middle">T_be (FK)</text>
<line x1="305" y1="175" x2="305" y2="230" stroke="#c0392b" stroke-width="2" stroke-dasharray="6,4" marker-end="url(#a2)" />
<text x="240" y="205" fill="#c0392b">T_e,tcp (unknown)</text>
<line x1="130" y1="300" x2="500" y2="120" stroke="#333" stroke-width="2" stroke-dasharray="2,3" marker-end="url(#a2)" />
<text x="400" y="245" text-anchor="middle">T_bc (hand-eye)</text>
<line x1="500" y1="130" x2="315" y2="300" stroke="#333" stroke-width="2" marker-end="url(#a2)" />
<text x="490" y="215" text-anchor="middle">tip observation</text>
</svg>

### Workflow

```mermaid
flowchart TD
    A[Calibrate camera intrinsics] --> B[Perform hand-eye calibration or use stereo rig]
    B --> C[Select method: pivot, marker, or direct detection]
    C --> D[Move robot to diverse tool orientations]
    D --> E[Capture image and record flange pose]
    E --> F[Detect tip / marker / axis]
    F --> G{Detection quality OK?}
    G -- No --> D
    G -- Yes --> H[Store observation]
    H --> I{Enough poses?}
    I -- No --> D
    I -- Yes --> J[Solve for TCP by least squares]
    J --> K[Nonlinear refinement on reprojection error]
    K --> L[Validate with held-out poses and physical check]
    L --> M{Within tolerance?}
    M -- No --> C
    M -- Yes --> N[Write TCP to controller and log result]
```

### Tip Detection in Images

Detecting the tool tip with sub-pixel accuracy is often the limiting step.

| Technique | Description | Strengths | Weaknesses |
| --- | --- | --- | --- |
| Backlit silhouette | Diffuse backlight behind the tool; threshold and extract contour | Very high contrast, sharp edges | Needs a backlight and a clear line of sight |
| Edge and line fitting | Fit lines to tool edges, intersect for tip | Sub-pixel precision with good edges | Sensitive to blur and specular highlights |
| Template matching | Match a tip template | Simple | Scale and rotation sensitivity |
| Fiducial on tool | Detect markers of known geometry near the tip | Full pose from PnP | Marker-to-tip offset must be known |
| Learned keypoint detector | Neural network predicts tip pixel | Works with cluttered scenes | Requires training data; accuracy varies [Unverified for any specific deployment] |
| Depth-based | Segment tool in point cloud and fit tip | Works without lighting control | Depth noise limits accuracy |

For pointed tools, the tip can be modeled as the intersection of two edge lines, and the sub-pixel location can be refined by fitting a parametric model to intensity gradients. For flat or complex tips (suction cups, gripper fingers), the functional point is defined by design (for example, the center of the suction face), and detection targets a proxy feature whose offset to the functional point is known.

### Implementation with OpenCV and NumPy

**Example: Linear pivot calibration**

```python
import numpy as np

def pivot_calibration(R_list, t_list):
    """
    R_list : list of 3x3 flange rotations in base frame (from FK)
    t_list : list of 3-vectors, flange positions in base frame
    Solves  R_i @ p_tcp + t_i = p_pivot  for p_tcp and p_pivot.
    Returns (p_tcp in flange frame, p_pivot in base frame, rms residual).
    """
    N = len(R_list)
    A = np.zeros((3 * N, 6))
    b = np.zeros(3 * N)
    for i, (R, t) in enumerate(zip(R_list, t_list)):
        A[3*i:3*i+3, 0:3] = R
        A[3*i:3*i+3, 3:6] = -np.eye(3)
        b[3*i:3*i+3] = -np.asarray(t).ravel()

    x, *_ = np.linalg.lstsq(A, b, rcond=None)
    p_tcp, p_pivot = x[:3], x[3:]

    residual = A @ x - b
    rms = np.sqrt(np.mean(residual.reshape(-1, 3) ** 2))
    return p_tcp, p_pivot, rms

def condition_check(R_list):
    """Warn if orientation diversity is poor (large condition number)."""
    A = np.vstack([np.hstack([R, -np.eye(3)]) for R in R_list])
    s = np.linalg.svd(A, compute_uv=False)
    return s[0] / s[-1]
```

A large condition number indicates near-degenerate rotations (for example, rotations about a single axis). Increase orientation diversity before trusting the result.

**Example: Tip triangulation from two calibrated views**

```python
import cv2
import numpy as np

def triangulate_tip(K1, T1_cw, K2, T2_cw, uv1, uv2):
    """
    K1, K2      : 3x3 intrinsics
    T1_cw, T2_cw: 4x4 transforms taking a point from the common
                  reference frame (e.g., base) to each camera frame
    uv1, uv2    : tip pixel coordinates (undistorted)
    Returns the 3D tip position in the common reference frame.
    """
    P1 = K1 @ T1_cw[:3, :]
    P2 = K2 @ T2_cw[:3, :]
    pts1 = np.asarray(uv1, dtype=np.float64).reshape(2, 1)
    pts2 = np.asarray(uv2, dtype=np.float64).reshape(2, 1)
    X_h = cv2.triangulatePoints(P1, P2, pts1, pts2)
    return (X_h[:3] / X_h[3]).ravel()

def tcp_from_observations(obs):
    """
    obs: list of (R_e, t_e, p_tip_base) tuples
    Each gives  t_tcp_i = R_e.T @ (p_tip_base - t_e).
    The mean is a simple estimate of the constant TCP offset.
    """
    offs = np.array([R.T @ (p - t) for R, t, p in obs])
    return offs.mean(axis=0), offs.std(axis=0)
```

The standard deviation returned by `tcp_from_observations` is a useful diagnostic. A large spread across orientations suggests hand-eye error, kinematic error, or inconsistent tip detection.

**Example: Target-on-tool using robot-world/hand-eye**

```python
import cv2
import numpy as np

def tool_marker_calibration(R_b2e, t_b2e, R_m2c, t_m2c):
    """
    Marker attached to the tool, camera fixed at an unknown pose.
    Inputs (per pose):
      R_b2e, t_b2e : base -> flange transform
      R_m2c, t_m2c : marker -> camera transform (from PnP)
    Returns X = flange -> marker and Z = base -> camera (or the
    inverse, depending on the OpenCV convention for your version).
    """
    R_b2c, t_b2c, R_e2m, t_e2m = cv2.calibrateRobotWorldHandEye(
        R_world2cam=R_m2c, t_world2cam=t_m2c,
        R_base2gripper=R_b2e, t_base2gripper=t_b2e,
        method=cv2.CALIB_ROBOT_WORLD_HAND_EYE_SHAH)
    return (R_b2c, t_b2c), (R_e2m, t_e2m)
```

Argument naming and output conventions of OpenCV's robot-world/hand-eye function can differ between versions, so validate the returned transforms against a known test pose before use.

**Example: Composing the final TCP**

```python
def compose_tcp(T_e_m, T_m_tcp):
    """T_e_tcp = T_e_m @ T_m_tcp (4x4 numpy arrays)."""
    return T_e_m @ T_m_tcp
```

### Visual Servoing Variant for Pivot Calibration

In an image-based pivot procedure, the tip pixel $u$ is regulated to a reference $u^*$ while the robot changes orientation. The commanded Cartesian motion is derived from the image Jacobian (interaction matrix) $L$:

$$\dot{q}_{cam} = -\lambda\, L^{+}\, (u - u^*)$$

For a point feature at normalized image coordinates $(x, y)$ and depth $Z$, the interaction matrix rows are:

$$L = \begin{bmatrix} -\frac{1}{Z} & 0 & \frac{x}{Z} & xy & -(1+x^2) & y \\ 0 & -\frac{1}{Z} & \frac{y}{Z} & 1+y^2 & -xy & -x \end{bmatrix}$$

Because the tip pivot point coincides with the servoed feature, the loop converges when the tip remains at $u^*$ during rotation, and the recorded flange poses then satisfy the pivot constraint. The depth $Z$ can be approximated by a constant during servoing since the loop is feedback-driven, so errors in $Z$ affect convergence rate rather than the final constraint satisfaction [Inference].

### Validation

Validation should use physical evidence independent of the fitting data.

**Residual and consistency checks**

- **Pivot residual RMS:** After a pivot solve, the RMS of $R_i t_{tcp} + t_i - p_{pivot}$ indicates fit quality. Residuals near the noise floor of robot repeatability and tip detection are expected.
- **Orientation-independence test:** Place the tool tip at a visual reference from several orientations. The tip pixel (or triangulated 3D position) should stay constant. Its spread is a direct measure of TCP error.
- **Hold-out poses:** Solve with a subset, then test the constancy of the reconstructed tip on unused poses.

**Physical checks**

- Touch a reference fixture (precision sphere, pin gauge, or a cone) with the tool from multiple orientations and compare contact positions.
- Compare with a conventional contact-based TCP procedure at least once per tool type to verify the vision method.
- For tools with a defined axis (dispensing needle, welding torch), verify axis alignment by moving along the commanded tool $z$ axis and checking that the tip traces a straight line in the image with no lateral drift.

**Error propagation**

For a tool of length $L$, an angular error $\delta\theta$ in the tool axis produces a lateral tip error of approximately:

$$\delta_{tip} \approx L \cdot \delta\theta \quad (\delta\theta \text{ in radians, small angles})$$

For example, a 150 mm tool with 0.5° axis error gives roughly $0.150 \times 0.00873 \approx 1.3$ mm of lateral tip error, which shows why orientation calibration matters as much as position calibration.

### Error Sources and Mitigation

| Source | Effect | Mitigation |
| --- | --- | --- |
| Robot kinematic error | Systematic error in flange pose, biases $t_{tcp}$ | Robot kinematic calibration; calibrate near the working configuration |
| Hand-eye error | Biased tip position in the base frame | Recalibrate hand-eye; use a pivot method that does not depend on it |
| Insufficient orientation diversity | Ill-conditioned pivot system | Use large, non-coplanar rotations; check the condition number |
| Sub-pixel tip localization error | Noise in tip position | Backlight, higher resolution, sub-pixel edge fitting, averaging |
| Depth (range) uncertainty | Larger error along the optical axis | Use two views with a wide baseline; stereo or multi-view triangulation |
| Lens distortion | Bias in tip location, especially at image edges | Accurate intrinsics; keep the tip near the image center |
| Tool flex or gripper compliance | Tip shifts with orientation or load | Calibrate under working conditions; use rigid tool construction |
| Gripper finger asymmetry | Ambiguous functional point | Define TCP from design intent and verify with the actual task |
| Thermal drift | Slow change in tool dimensions | Allow warm-up; recalibrate when temperature shifts substantially |
| Timing skew | Mismatch between image and joint state | Capture after motion settles or use synchronized triggers |

### Tool Changer and Multi-Tool Workflows

- Each tool needs its own TCP. Store calibrated TCPs per tool ID and reload them after a change.
- Kinematic couplings on quick-change plates give repeatable mounting, so a stored TCP often remains valid after a swap. Verify with a fast visual check (tip location from two orientations) rather than assuming validity [Inference; repeatability depends on the changer].
- A camera mounted on the robot side of the changer stays fixed relative to the flange across tool changes, so the same hand-eye result applies to every tool.
- A fixed calibration station (camera and backlight at a known pose) can automate tool checks after each pick-up, comparing the observed tip against the stored TCP and flagging drift.
- After a collision, a bent tool, or maintenance, re-run the vision check before resuming production.

### Integration Steps

1. Define the TCP convention the controller expects (units, angle format, reference frame).
2. Calibrate camera intrinsics and, if required, hand-eye.
3. Run the vision-based procedure and compute $T_{e,tcp}$ or $t_{tcp}$.
4. Convert the result into the controller's format, taking care with Euler angle order and units.
5. Write the TCP to the controller, then activate it.
6. Run the physical and consistency validations above.
7. Log the TCP, residuals, date, tool ID, and temperature for traceability.

**Converting a rotation matrix to a rotation vector (example)**

```python
from scipy.spatial.transform import Rotation as Rot

R_tcp = T_e_tcp[:3, :3]
rotvec = Rot.from_matrix(R_tcp).as_rotvec()   # axis * angle, radians
pose = [*T_e_tcp[:3, 3], *rotvec]             # [x, y, z, rx, ry, rz]
```

Some controllers expect millimeters and degrees, others meters and radians. Convert explicitly.

### Troubleshooting

| Symptom | Likely Cause | Action |
| --- | --- | --- |
| Pivot residual is large | Poor tip detection or inconsistent fixed point | Improve lighting; verify the tip stays at the reference pixel; reject outlier poses |
| $t_{tcp}$ varies between runs | Ill-conditioned poses | Increase orientation diversity; check the condition number |
| TCP seems right at the calibration pose but drifts elsewhere | Robot kinematic error or hand-eye error | Calibrate in the working volume; run kinematic calibration |
| Tool axis appears tilted in moves along tool $z$ | Orientation of the TCP is wrong | Re-estimate axis from multiple views; verify the frame convention |
| Result mirrored or offset by a constant | Inverse transform used, or frame convention mismatch | Check direction of every transform and the camera optical-frame convention |
| Error scales with tool length | Small axis-angle error amplified by lever arm | Improve orientation estimation; verify with a long-reach test |
| Tip detection unstable | Specular highlights or motion blur | Diffuse or backlight the tool; wait for the robot to settle before capture |
| Controller rejects the value | Unit or angle-format mismatch | Confirm units and angle convention against the controller manual |

**Conclusion**

Vision-based tool calibration determines the flange-to-TCP transform without physical contact by using image observations of the tool tip, a marker rigidly attached to the tool, or the tool axis. Pivot calibration solves a linear least-squares system for the TCP position, target-on-tool methods reuse robot-world/hand-eye solvers, and direct triangulation combines a calibrated camera with tip detection. Reliable results depend on diverse tool orientations, accurate camera intrinsics and (where needed) hand-eye calibration, sub-pixel tip localization, and validation against held-out poses and a physical reference. Because lateral tip error grows with tool length, orientation accuracy deserves as much attention as position accuracy.

**Related Topics**

- Hand-eye calibration methods ($AX = XB$ and $AX = ZB$)
- Camera intrinsic calibration and lens distortion models
- Robot kinematic calibration and TCP contact-based calibration
- Stereo triangulation and multi-view geometry
- Image-based and position-based visual servoing
- Sub-pixel edge and keypoint detection
- Automated tool inspection stations and wear monitoring
- Quick-change tool systems and repeatability analysis
- Rigid point-set registration (Kabsch/Umeyama, ICP)
- Grasp pose compensation using calibrated TCP data