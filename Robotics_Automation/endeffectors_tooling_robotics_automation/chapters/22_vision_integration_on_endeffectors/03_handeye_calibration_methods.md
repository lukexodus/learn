## Hand-Eye Calibration Methods


### Overview and Purpose

Hand-eye calibration estimates the fixed rigid-body transform between a camera (or other vision sensor) and a robot kinematic frame. Without it, a vision system reports object poses in the camera frame while the robot can only execute motions in its base or flange frame. The calibrated transform closes that loop, so a grasp pose detected in an image can be converted into a motion command.

The result is a homogeneous transform in $SE(3)$:

$$T = \begin{bmatrix} R & t \\ 0 & 1 \end{bmatrix}, \quad R \in SO(3),\ t \in \mathbb{R}^3$$

The methods differ in what they assume about the mounting geometry, how they decouple rotation from translation, and whether they optimize an algebraic or a geometric (image-space) error.

**Key Points**

- Hand-eye calibration is a fixed-transform estimation problem solved from multiple robot poses observing a stationary calibration target.
- It is separate from camera intrinsic calibration, which should be completed first.
- Two mounting configurations exist (eye-in-hand and eye-to-hand), and each yields the same algebraic form with different frame definitions.
- Accuracy is limited by robot kinematic error, target pose estimation error, and pose diversity, not only by the solver choice.

### Calibration Configurations

| Property | Eye-in-Hand | Eye-to-Hand |
| --- | --- | --- |
| Camera mounting | Rigidly attached to the end-effector, flange, or wrist | Fixed in the workcell, observing the robot |
| Unknown transform | $T_{\text{ee}}^{\text{cam}}$ (camera pose in the flange frame) | $T_{\text{base}}^{\text{cam}}$ (camera pose in the base frame) |
| Calibration target | Fixed in the workspace | Rigidly attached to the end-effector |
| Field of view | Changes with robot motion | Constant |
| Typical use | Bin picking with a wrist camera, inspection, visual servoing | Workcell monitoring, conveyor tracking, collision awareness |
| Tool-change sensitivity | Camera moves with the tool, so a mount change invalidates the result | Independent of the tool, but the target-to-flange offset must be stable |

A third formulation, robot-world/hand-eye calibration, solves for both the hand-eye transform and the unknown pose of the calibration target (world frame) relative to the robot base at once.

### Mathematical Formulation

#### The $AX = XB$ Problem (Eye-in-Hand)

Let $T_{b,e}^{(i)}$ be the flange pose in the base frame at pose $i$, obtained from forward kinematics. Let $T_{c,t}^{(i)}$ be the target pose in the camera frame, obtained from PnP or a similar estimator. Let $X = T_{e,c}$ be the unknown flange-to-camera transform. Because the target is stationary, its pose in the base frame is constant:

$$T_{b,e}^{(i)}\, X\, T_{c,t}^{(i)} = T_{b,t} \quad \forall i$$

Equating two poses $i$ and $j$ and rearranging gives:

$$\underbrace{\left(T_{b,e}^{(j)}\right)^{-1} T_{b,e}^{(i)}}_{A_{ij}}\; X = X\; \underbrace{T_{c,t}^{(j)} \left(T_{c,t}^{(i)}\right)^{-1}}_{B_{ij}}$$



$$A X = X B$$

$A$ is the relative flange motion and $B$ is the relative camera motion. Splitting into rotation and translation blocks gives two coupled equations:

$$R_A R_X = R_X R_B$$



$$(R_A - I)\, t_X = R_X t_B - t_A$$

The rotation equation does not involve translation, so most classical methods solve $R_X$ first and then find $t_X$ by linear least squares.

For the eye-to-hand case, the same form holds with $X = T_{c,b}$ (camera pose relative to the base). $A$ is the relative target motion in the camera frame and $B$ is the relative flange motion in the base frame.

#### Rotation Axis Constraint

If $k_A$ and $k_B$ are the rotation axes (unit vectors from the axis-angle form) of $R_A$ and $R_B$, then $R_A R_X = R_X R_B$ implies:

$$k_A = R_X\, k_B$$

The rotation angles of $A$ and $B$ are equal. Each motion pair therefore supplies one axis correspondence, and recovering $R_X$ is a rotation-alignment (Wahba-type) problem.

#### The $AX = ZB$ Problem (Robot-World/Hand-Eye)

With an unknown constant base-to-world transform $Z = T_{b,w}$, the constraint becomes:

$$T_{b,e}^{(i)}\, X\, T_{c,w}^{(i)} = Z \quad\Longrightarrow\quad A_i X = Z B_i$$

with $A_i = T_{b,e}^{(i)}$ and $B_i = \left(T_{c,w}^{(i)}\right)^{-1}$. This form does not need pairwise relative motions. It uses absolute poses and solves for both $X$ and $Z$.

### Frame Geometry

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 340" width="640" height="340" font-family="sans-serif" font-size="13">
<title>Eye-in-Hand Calibration Frames (svg_diagram)</title>
<text x="320" y="22" text-anchor="middle" font-weight="bold">Eye-in-Hand Transform Chain (svg_diagram)</text>
<rect x="30" y="240" width="110" height="60" fill="#e8eef7" stroke="#333" />
<text x="85" y="275" text-anchor="middle">Base {b}</text>
<rect x="250" y="130" width="120" height="60" fill="#e8f7ea" stroke="#333" />
<text x="310" y="165" text-anchor="middle">Flange {e}</text>
<rect x="470" y="60" width="120" height="60" fill="#fff4e0" stroke="#333" />
<text x="530" y="95" text-anchor="middle">Camera {c}</text>
<rect x="470" y="240" width="120" height="60" fill="#f7e8e8" stroke="#333" />
<text x="530" y="275" text-anchor="middle">Target {t}</text>
<line x1="140" y1="255" x2="250" y2="170" stroke="#333" stroke-width="2" marker-end="url(#arr)" />
<text x="140" y="200" text-anchor="middle">T_be (FK)</text>
<line x1="370" y1="150" x2="470" y2="95" stroke="#c0392b" stroke-width="2" stroke-dasharray="6,4" marker-end="url(#arr)" />
<text x="435" y="150" text-anchor="middle" fill="#c0392b">X (unknown)</text>
<line x1="530" y1="120" x2="530" y2="240" stroke="#333" stroke-width="2" marker-end="url(#arr)" />
<text x="585" y="185" text-anchor="middle">T_ct (PnP)</text>
<line x1="140" y1="280" x2="470" y2="280" stroke="#333" stroke-width="2" stroke-dasharray="2,3" marker-end="url(#arr)" />
<text x="305" y="300" text-anchor="middle">T_bt (constant, unknown)</text>
</svg>

The closed loop $T_{b,e} \cdot X \cdot T_{c,t} = T_{b,t}$ holds at every pose. Because $T_{b,t}$ is constant, each pose adds one constraint on $X$.

### Observability and Degenerate Motions

**Key Points**

- A single relative motion $(A, B)$ does not determine $X$ uniquely. Rotation is constrained only about the plane orthogonal to the rotation axis.
- At least two relative motions with non-parallel rotation axes are needed for a unique solution, which means at least three distinct robot poses.
- Pure translations (no rotation) give no information about $R_X$ from the rotation equation and constrain $t_X$ only weakly.
- Pure rotation about a single fixed axis leaves the rotation about that axis and the translation along it unobservable.
- In practice, 15 to 30 well-distributed poses are used, and the rotation between poses should be large (commonly tens of degrees or more) because small rotations amplify noise.

### Solver Families

| Method | Category | Rotation Representation | Notes |
| --- | --- | --- | --- |
| Shiu-Ahmad (1989) | Separable | Axis-angle | Original $AX=XB$ formulation; needs at least two motions |
| Tsai-Lenz (1989) | Separable, linear | Modified rotation vector | Fast, closed-form; error in $R_X$ propagates into $t_X$ |
| Chou-Kamel | Separable | Quaternion | Quaternion-based linear rotation solve |
| Park-Martin (1994) | Separable, Lie-group | Matrix logarithm | Least-squares over $SO(3)$ via SVD; robust with many poses |
| Horaud-Dornaika (1995) | Nonlinear | Quaternion | Nonlinear minimization; better accuracy with noise |
| Andreff (1999) | Separable, Kronecker | Vectorized rotation | Linear in $\text{vec}(R_X)$; also handles unknown-scale camera motion |
| Daniilidis (1999) | Simultaneous | Dual quaternion | Solves rotation and translation together; less error propagation |
| Shah, Li et al. | Simultaneous ($AX=ZB$) | Kronecker / dual quaternion | Solve $X$ and $Z$ from absolute poses |
| Reprojection-error refinement | Iterative | Any (typically axis-angle) | Minimizes image-space error; usually the most accurate |

#### Separable Methods

Separable methods solve rotation and translation in two stages. The advantage is simplicity and speed. The drawback is that any error in $R_X$ carries into $t_X$ because $t_X$ is computed using $R_X$.

**Tsai-Lenz.** Using the modified rotation vector $P = 2\sin(\theta/2)\,k$, the rotation constraint reduces to a linear system in an intermediate vector $P'$:

$$\text{Skew}(P_A + P_B)\, P' = P_B - P_A$$

$P_X$ is then recovered from $P'$ by a closed-form normalization ($P_X = 2P'/\sqrt{1+\|P'\|^2}$). Translation follows from linear least squares. Conventions for which vector plays the role of $P_A$ and $P_B$ vary between references, so verify against a known implementation.

**Park-Martin.** Let $\alpha_i = \log(R_{A_i})$ and $\beta_i = \log(R_{B_i})$ be the axis-angle vectors. Since $\alpha_i = R_X \beta_i$, the least-squares problem is:

$$R_X = \arg\min_{R \in SO(3)} \sum_i \left\| \alpha_i - R\beta_i \right\|^2$$

With $M = \sum_i \beta_i \alpha_i^{\top}$, the closed-form solution is:

$$R_X = \left(M^{\top} M\right)^{-1/2} M^{\top}$$

This is equivalent to the Kabsch/SVD solution: if $M = U \Sigma V^{\top}$, then $R_X = V\, \text{diag}(1, 1, \det(VU^{\top}))\, U^{\top}$.

**Andreff (Kronecker product).** Vectorizing $R_A R_X = R_X R_B$ gives a linear homogeneous system:

$$\left(I_3 \otimes R_A - R_B^{\top} \otimes I_3\right)\text{vec}(R_X) = 0$$

Stacking all motions and taking the null-space direction by SVD yields $R_X$, which is then projected onto $SO(3)$.

#### Simultaneous Methods

**Daniilidis (dual quaternion).** Rigid motions are represented as unit dual quaternions $\hat{q} = q + \varepsilon q'$. The hand-eye relation becomes a linear constraint on $\hat{x}$, and stacking all motion pairs yields a matrix whose null space, obtained by SVD, gives the rotation and translation parts together. Because the two parts are estimated jointly, rotation error does not feed forward into translation the way it does in separable methods.

#### Nonlinear Refinement

Algebraic solvers minimize an error that is not the physical measurement error. A refinement stage minimizes reprojection error directly. With unknowns $X$ and $T_{b,t}$ (and optionally intrinsics), the cost is:

$$\min_{X,\, T_{b,t}} \sum_{i=1}^{N} \sum_{k=1}^{K} \left\| u_{ik} - \pi\!\left(K,\; X^{-1} \left(T_{b,e}^{(i)}\right)^{-1} T_{b,t}\, p_k\right) \right\|^2$$

where $u_{ik}$ are detected corner pixels, $p_k$ are target points, and $\pi$ is the camera projection. Any of the closed-form solvers can initialize this Levenberg-Marquardt optimization, which is typically solved with Ceres, g2o, or SciPy's `least_squares`.

### Calibration Targets and Target Pose Estimation

| Target | Advantages | Limitations |
| --- | --- | --- |
| Checkerboard | Precise corner localization, widely supported | Needs the full board visible; no unique ID |
| ChArUco | Partial visibility allowed, unique corner IDs | Slightly lower corner precision |
| AprilTag / ArUco grid | Robust detection, works at oblique angles | Lower sub-pixel accuracy than corners |
| Circle grid | Good sub-pixel centroid accuracy | Perspective bias at oblique angles |
| 3D sphere / known object | Suits depth sensors | Requires point-cloud fitting |

The target pose $T_{c,t}$ is typically estimated by `solvePnP` (or a planar-target variant) from detected corners using calibrated intrinsics. Pose error is anisotropic. Rotation about axes in the image plane and depth (range) translation are the noisiest components, so the target should fill a large portion of the image, and the target should be flat and rigid.

### Data Acquisition Protocol

1. Calibrate camera intrinsics and distortion first, and keep focus and zoom fixed afterwards.
2. Rigidly mount the camera (or target). Any flexing between poses appears as calibration error.
3. Command 15 to 30 poses that vary in orientation (large rotations about several non-parallel axes), distance to the target, and position in the image.
4. Wait for the robot to settle before each capture, and use a triggered or timestamp-matched image so the joint state and image correspond to the same instant.
5. Record the flange pose from forward kinematics and the corresponding target pose from PnP.
6. Reject poses with poor detection (low corner count, motion blur, glare, large reprojection error).

### Workflow

```mermaid
flowchart TD
    A[Calibrate camera intrinsics] --> B[Mount camera and target rigidly]
    B --> C[Plan diverse robot poses]
    C --> D[Move to pose and wait to settle]
    D --> E[Capture image and joint state]
    E --> F[Detect target and run PnP]
    F --> G{Quality gate passed?}
    G -- No --> D
    G -- Yes --> H[Store T_base_ee and T_cam_target]
    H --> I{Enough poses?}
    I -- No --> D
    I -- Yes --> J[Closed-form solver: Park / Tsai / Daniilidis]
    J --> K[Nonlinear refinement: reprojection error]
    K --> L[Validate: consistency and hold-out tests]
    L --> M{Within tolerance?}
    M -- No --> C
    M -- Yes --> N[Publish transform to TF / robot config]
```

### Implementation with OpenCV

OpenCV provides `cv2.calibrateHandEye` (for $AX = XB$) and `cv2.calibrateRobotWorldHandEye` (for $AX = ZB$). Available solver flags include `CALIB_HAND_EYE_TSAI`, `CALIB_HAND_EYE_PARK`, `CALIB_HAND_EYE_HORAUD`, `CALIB_HAND_EYE_ANDREFF`, and `CALIB_HAND_EYE_DANIILIDIS`, and the robot-world variants `CALIB_ROBOT_WORLD_HAND_EYE_SHAH` and `CALIB_ROBOT_WORLD_HAND_EYE_LI`. Argument conventions and available flags may vary between OpenCV versions, so check the documentation for the installed release.

**Example**

```python
import cv2
import numpy as np
from scipy.spatial.transform import Rotation as Rot

# ---------- Target pose from an image (planar checkerboard) ----------
def target_pose_from_image(gray, K, dist, pattern=(9, 6), square=0.025):
    ok, corners = cv2.findChessboardCorners(gray, pattern)
    if not ok:
        return None
    criteria = (cv2.TERM_CRITERIA_EPS + cv2.TERM_CRITERIA_MAX_ITER, 50, 1e-4)
    corners = cv2.cornerSubPix(gray, corners, (11, 11), (-1, -1), criteria)

    obj = np.zeros((pattern[0] * pattern[1], 3), np.float32)
    obj[:, :2] = np.mgrid[0:pattern[0], 0:pattern[1]].T.reshape(-1, 2) * square

    ok, rvec, tvec = cv2.solvePnP(obj, corners, K, dist,
                                  flags=cv2.SOLVEPNP_IPPE)
    if not ok:
        return None
    R, _ = cv2.Rodrigues(rvec)
    return R, tvec  # target -> camera

# ---------- Collected data (one entry per robot pose) ----------
# R_g2b, t_g2b : gripper (flange) pose in base frame from forward kinematics
# R_t2c, t_t2c : target pose in camera frame from PnP
# Units must be consistent (meters recommended).

def run_hand_eye(R_g2b, t_g2b, R_t2c, t_t2c, method=cv2.CALIB_HAND_EYE_PARK):
    R_c2g, t_c2g = cv2.calibrateHandEye(
        R_gripper2base=R_g2b, t_gripper2base=t_g2b,
        R_target2cam=R_t2c, t_target2cam=t_t2c,
        method=method)
    X = np.eye(4)
    X[:3, :3] = R_c2g
    X[:3, 3] = t_c2g.ravel()
    return X  # camera pose expressed in the gripper frame
```

For the eye-to-hand case with `calibrateHandEye`, the commonly documented approach is to pass the inverted robot poses (base-to-gripper) in place of gripper-to-base. The returned transform is then the camera pose in the base frame. Confirm this against the documentation for the specific OpenCV version.

**Robot-world/hand-eye example**

```python
R_b2w, t_b2w, R_g2c, t_g2c = cv2.calibrateRobotWorldHandEye(
    R_world2cam=R_w2c, t_world2cam=t_w2c,
    R_base2gripper=R_b2g, t_base2gripper=t_b2g,
    method=cv2.CALIB_ROBOT_WORLD_HAND_EYE_SHAH)
```

### From-Scratch Park-Martin Implementation

**Example**

```python
import numpy as np
from scipy.spatial.transform import Rotation as Rot

def to_T(R, t):
    T = np.eye(4)
    T[:3, :3] = R
    T[:3, 3] = np.asarray(t).ravel()
    return T

def build_motion_pairs(T_be_list, T_ct_list):
    """A_ij = T_be[j]^-1 @ T_be[i];  B_ij = T_ct[j] @ T_ct[i]^-1."""
    A, B = [], []
    n = len(T_be_list)
    for i in range(n - 1):
        j = i + 1
        A.append(np.linalg.inv(T_be_list[j]) @ T_be_list[i])
        B.append(T_ct_list[j] @ np.linalg.inv(T_ct_list[i]))
    return A, B

def park_martin(A_list, B_list):
    # Rotation: R_X = argmin sum || alpha_i - R beta_i ||^2
    M = np.zeros((3, 3))
    for A, B in zip(A_list, B_list):
        alpha = Rot.from_matrix(A[:3, :3]).as_rotvec()
        beta = Rot.from_matrix(B[:3, :3]).as_rotvec()
        M += np.outer(beta, alpha)
    U, S, Vt = np.linalg.svd(M)
    V = Vt.T
    D = np.diag([1.0, 1.0, np.linalg.det(V @ U.T)])
    R_X = V @ D @ U.T

    # Translation: (R_A - I) t_X = R_X t_B - t_A  (linear least squares)
    C = np.vstack([A[:3, :3] - np.eye(3) for A in A_list])
    d = np.concatenate([R_X @ B[:3, 3] - A[:3, 3]
                        for A, B in zip(A_list, B_list)])
    t_X, *_ = np.linalg.lstsq(C, d, rcond=None)
    return to_T(R_X, t_X)
```

Using consecutive poses as motion pairs is simple but can be dominated by noise when consecutive poses are close. Selecting pairs with large relative rotation generally improves conditioning.

### Validation

Validation should never rely on the solver's internal residual alone.

**Consistency (loop-closure) check.** If $X$ is correct, $T_{b,t}^{(i)} = T_{b,e}^{(i)} X\, T_{c,t}^{(i)}$ should be nearly identical for all $i$.

```python
def consistency(T_be_list, T_ct_list, X):
    T_bt = [Tbe @ X @ Tct for Tbe, Tct in zip(T_be_list, T_ct_list)]
    t = np.array([T[:3, 3] for T in T_bt])
    R_mean = Rot.from_matrix([T[:3, :3] for T in T_bt]).mean()
    rot_dev = [np.degrees((Rot.from_matrix(T[:3, :3]) * R_mean.inv()).magnitude())
               for T in T_bt]
    return t.std(axis=0), np.mean(rot_dev), np.max(rot_dev)
```

**Geodesic rotation error** between an estimate $R_1$ and a reference $R_2$:

$$\theta = \arccos\!\left(\frac{\operatorname{tr}(R_1^{\top} R_2) - 1}{2}\right)$$

**Additional checks**

- Hold-out test: compute $X$ from a subset of poses and evaluate consistency on unseen poses.
- Touch-point or pointer test: command the tool to a point detected by the camera and measure the physical offset with a feeler gauge, dial indicator, or reference fixture.
- Solver agreement: run several methods (Park, Tsai, Daniilidis) and compare. Large disagreement usually signals poor pose diversity or noisy data rather than a solver bug.
- Reprojection error: after refinement, check RMS pixel error across all views.

Achievable accuracy depends heavily on robot repeatability, camera resolution, working distance, and target quality. Sub-millimeter and sub-degree results are often reported for well-executed setups on industrial arms [Inference], but this should be verified for each installation.

### Error Sources and Mitigation

| Source | Effect | Mitigation |
| --- | --- | --- |
| Robot kinematic error (link lengths, joint offsets) | Systematic error in $T_{b,e}$ that no solver can remove | Perform kinematic calibration; calibrate within the working volume that will be used |
| Intrinsic/distortion error | Biased PnP poses, especially at image edges | Calibrate intrinsics with a dedicated dataset; keep targets away from extreme edges if distortion is poorly modeled |
| Target pose noise (PnP) | Noisy $B$, especially range and tilt | Larger target, more corners, sub-pixel refinement, better lighting |
| Insufficient pose diversity | Ill-conditioned system, unstable $t_X$ | Use non-parallel rotation axes and large rotations |
| Timing skew | Image and joint state mismatch | Stop motion before capture or use hardware synchronization |
| Mechanical flex or slip | Calibration drifts between poses | Stiff mount, strain-relieved cables, torque-checked fasteners |
| Target inaccuracies (warp, print scale) | Scale and shape errors in $B$ | Rigid, flat backing; verify printed square size |
| Thermal drift | Slow change of intrinsics and structure | Warm up the system and recalibrate after large temperature changes |

### 3D Sensors and Target-Free Approaches

**Depth cameras and point clouds.** With a 3D sensor, the calibration target can be a sphere, cone, or known-geometry object, and the pose is recovered by geometric fitting. If corresponding 3D points are known in both the camera frame ($p_c$) and the base frame ($p_b$, for example from a tool-mounted probe), $X$ can be recovered directly by rigid point-set registration (Kabsch/Umeyama):

$$\min_{R,\,t} \sum_i \left\| p_{b,i} - (R\, p_{c,i} + t) \right\|^2$$

**Monocular scale ambiguity.** If camera motion is estimated by structure-from-motion instead of a metric target, the translation of $B$ is known only up to a scale $s$. Methods such as Andreff's extend the formulation to solve for $R_X$, $t_X$, and $s$:

$$(R_A - I)\, t_X + s\, t_A' = R_X t_B$$

**Target-free and online methods.** Approaches based on visual SLAM or natural-feature tracking estimate camera motion without a calibration board, then solve $AX = XB$. Learning-based and online self-calibration methods also exist. These typically trade some accuracy for convenience, and their results depend heavily on scene texture and motion excitation [Unverified for any specific deployment].

### Integration with ROS 2 and Tool Definitions

Common tooling includes MoveIt's `moveit_calibration` package (with an RViz-based hand-eye calibration panel) and community packages such as `easy_handeye2`. Both collect pose samples, compute the transform using OpenCV solvers, and publish the result as a static transform. Package names, parameters, and supported ROS distributions vary and should be checked against current documentation.

**Publishing a result as a static transform**

```bash
ros2 run tf2_ros static_transform_publisher \
  --x 0.05 --y 0.0 --z 0.08 \
  --qx 0.0 --qy 0.0 --qz 0.0 --qw 1.0 \
  --frame-id tool0 --child-frame-id camera_link
```

The values above are placeholders, not calibration results. Always confirm that the calibrated frame (optical frame versus the driver's `camera_link` frame) matches the frame used during PnP. Optical frames typically follow the convention $z$ forward, $x$ right, $y$ down, which differs from the body-frame convention.

**Using the calibration**

To convert a point or pose detected in the camera frame into the base frame for planning:

$$p_b = T_{b,e} \cdot X \cdot p_c$$

For a grasp pose $T_{c,g}$ in the camera frame, the target pose for the end-effector is:

$$T_{b,g} = T_{b,e} \cdot X \cdot T_{c,g}$$

The calibration relates the camera to the flange (or the frame the robot reports). The tool center point (TCP) offset of the gripper, suction cup, or other tool is a separate transform that must be composed correctly when commanding motion.

### End-Effector-Specific Considerations

- **Tool changers:** A wrist camera mounted on the tool side moves with the tool, so a tool swap generally requires recalibration or a repeatability-validated kinematic mount. A camera mounted on the robot side of the changer keeps its calibration across tool swaps, but the TCP for each tool must be known separately.
- **Reference frames:** Confirm whether the robot reports the flange pose or a TCP pose. If the controller applies a nonzero TCP, either reset it to identity during calibration or account for it explicitly, since $X$ is defined relative to whichever frame the pose data represents.
- **Cable and mount rigidity:** Cable drag on wrist-mounted cameras can shift the mount during motion. Secure and strain-relieve cables.
- **Gripper occlusion:** Verify that fingers, suction cups, or tool geometry do not enter the field of view differently across poses, since they can bias detection or hide the target.
- **Calibration volume:** Calibrate in the region where the robot will operate. Kinematic errors and lens distortion vary across the workspace, so a calibration performed in one region may not hold in another.
- **Re-verification:** After collisions, remounting, or maintenance, rerun a quick validation. A consistency check with a few poses takes minutes and detects most shifts.

### Troubleshooting

| Symptom | Likely Cause | Action |
| --- | --- | --- |
| Translation results vary widely between runs | Insufficient rotation diversity or noisy target poses | Add poses with larger, non-parallel rotations; improve target detection |
| Solvers disagree strongly | Bad samples or too few poses | Remove outliers; increase the number of poses |
| Small consistent offset at pick time | Kinematic error, TCP error, or wrong frame | Verify TCP definition; check flange versus tool frame; consider robot kinematic calibration |
| Result is a mirrored or rotated frame | Convention mismatch (inverse transform, optical versus body frame) | Check the direction of every input transform and the camera frame convention |
| Error grows away from calibration poses | Local robot or lens error | Calibrate across the whole working volume; refine intrinsics |
| Rotation looks correct but translation is off by a scale | Wrong units (mm versus m) or scaled target | Confirm units for robot poses and target square size |
| Orientation errors of exactly 90 or 180 degrees | Euler angle or rotation-vector convention mismatch from the controller | Verify convention with a known test pose |

**Conclusion**

Hand-eye calibration converts vision measurements into robot-executable coordinates by estimating a single fixed transform from multiple observations of a stationary target. The classical formulation $AX = XB$ (and its extension $AX = ZB$) can be solved with separable closed-form methods such as Tsai-Lenz and Park-Martin, simultaneous methods such as Daniilidis' dual quaternion approach, or nonlinear refinement on reprojection error. In practice, the quality of the result depends less on the choice among solvers than on well-calibrated intrinsics, diverse and large-rotation pose sets, accurate robot kinematics, and rigorous validation against held-out data and physical tests.

**Related Topics**

- Camera intrinsic calibration and distortion models
- Perspective-n-Point (PnP) pose estimation and its error characteristics
- Robot kinematic calibration and TCP calibration
- Dual quaternion and Lie group representations of rigid motion
- Bundle adjustment and Levenberg-Marquardt optimization for calibration refinement
- Point-cloud registration (ICP, Kabsch/Umeyama) for 3D sensor calibration
- Image-based visual servoing (IBVS) and position-based visual servoing (PBVS)
- Multi-camera and multi-robot extrinsic calibration
- Online calibration drift detection and recalibration triggers
- Grasp pose planning from calibrated camera measurements