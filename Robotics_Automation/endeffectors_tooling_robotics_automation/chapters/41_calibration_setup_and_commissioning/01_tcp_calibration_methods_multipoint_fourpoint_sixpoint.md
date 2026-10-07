## TCP Calibration Methods (Multi-Point, Four-Point, Six-Point)

### Overview

**Tool Center Point (TCP) calibration** determines the pose of a tool's working point (nozzle tip, gripper pad center, weld wire tip, probe sphere center) relative to the robot's **mechanical interface (flange) frame**. The result is a **tool frame** that the controller composes with forward kinematics, so Cartesian programming, linear interpolation, and reorientation are all expressed at the tool's working point.

Three families of methods are used in practice:

- **Four-point (position only):** the tool tip touches one fixed reference point from four different orientations. It returns the TCP position $(x, y, z)$ and a residual error estimate.
- **Multi-point (overdetermined position):** the same principle with 5 to 12 or more poses, solved by least squares. It adds robustness, outlier rejection, and a statistical accuracy estimate.
- **Six-point (position and orientation):** four approach poses locate the TCP, and two extra "direction" points define the tool's Z and X axes. This gives the full 6-DOF tool frame. Some controllers split it as 3 position points plus 3 orientation points.

### Foundations

**Flange frame (mechanical interface frame):** a frame attached to the robot's last link, with its origin at the center of the mounting flange. Its pose in the robot base frame, $T_{bf} = (R, p)$, is computed from joint angles by forward kinematics. $R$ is a $3 \times 3$ rotation matrix and $p$ is a position vector.

**Tool frame:** a frame fixed rigidly to the tool, defined relative to the flange by a translation $t$ (the TCP offset) and a rotation $R_{ft}$. A complete tool calibration yields $(t, R_{ft})$.

**Pose composition:** the TCP position in the base frame is

$$q = R\,t + p$$

and the tool orientation in the base frame is $R_{bt} = R\,R_{ft}$.

**Why calibration is required**

- The nominal CAD offset ignores mounting tolerance, tool deflection, wear, and bending after collisions.
- Reorientation moves (changing tool attitude while holding the tip stationary) are only correct if $t$ is accurate.
- Process quality (weld seam position, dispensing bead location, deburring depth) depends directly on TCP accuracy.
- A tool change or crash invalidates the previous calibration.

### Mathematical Model

All position-based methods rely on one geometric fact: **the TCP stays at the same fixed point in space while the flange pose changes.** If the robot touches the same physical reference point in $n$ poses $(R_i, p_i)$, then

$$R_i\,t + p_i = q_w \quad \text{for } i = 1,\dots,n$$

where $t$ is the unknown tool offset in the flange frame and $q_w$ is the unknown location of the reference point in the base frame. Rearranging gives a linear system in six unknowns:

$$\begin{bmatrix} R_i & -I_3 \end{bmatrix} \begin{bmatrix} t \\ q_w \end{bmatrix} = -p_i$$

Stacking all poses gives $Ax = b$ with $A \in \mathbb{R}^{3n \times 6}$, solved in the least-squares sense:

$$\hat{x} = \arg\min_x \|Ax - b\|^2 = (A^{T}A)^{-1}A^{T}b$$

Production code should use SVD or QR (for example `numpy.linalg.lstsq`) instead of forming $A^{T}A$ explicitly, because the explicit form squares the condition number.

**Differencing form (eliminates $q_w$):**

$$(R_i - R_j)\,t = p_j - p_i$$

**Minimum number of poses.** Counting equations suggests 2 poses (6 equations for 6 unknowns), but that system is rank-deficient. Since $R_i - R_j = R_j(R_j^{T}R_i - I)$ and any rotation has an eigenvalue of 1 (its axis), each pair of poses yields only 2 independent equations. In general:

- $A$ has full column rank only if the relative rotations $R_1^{T}R_i$ share **no common axis**.
- If every pose differs from the first by rotation about one single axis, the component of $t$ along that axis is unobservable.
- Therefore at least **3 poses** with rotations about at least two non-parallel axes are required, and **4 or more** are used in practice to obtain redundancy and a residual.

**Quality metrics**

$$r_i = \|R_i\,\hat{t} + p_i - \hat{q}_w\|, \qquad \text{RMS} = \sqrt{\frac{1}{n}\sum_{i=1}^{n} r_i^{2}}, \qquad \text{Max} = \max_i r_i$$

Under isotropic Gaussian noise $\sigma$ on the measured flange positions, the estimate covariance is approximately $\sigma^{2}(A^{T}A)^{-1}$ [Inference: real noise also includes rotation and kinematic errors, which this simple model ignores]. The condition number $\kappa(A)$ indicates how well the pose set constrains the solution. A large $\kappa(A)$ means poor orientation diversity.

**Sensitivity of TCP error to reorientation.** A tool-offset error $\delta t$ produces an apparent tip displacement between two poses of $(R_i - R_j)\,\delta t$. For a rotation of angle $\theta$ about an axis perpendicular to $\delta t$:

$$\|\delta p\| = 2\,\|\delta t\|\,\sin\left(\frac{\theta}{2}\right)$$

A 10 mm offset error therefore causes about 1.7 mm of tip motion at a 10° reorientation and about 14 mm at 90°. This is why small reorientation checks reveal gross errors and large reorientations reveal fine ones.

### Geometry of the Four-Point Approach

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 340" role="img" font-family="sans-serif" font-size="14">
<title>TCP Four-Point Approach Geometry (svg_diagram)</title>
<text x="320" y="24" text-anchor="middle" fill="currentColor" font-size="16" font-weight="bold">TCP Four-Point Approach Geometry (svg_diagram)</text>
<line x1="182" y1="134" x2="320" y2="250" stroke="currentColor" stroke-width="3" />
<line x1="258" y1="81" x2="320" y2="250" stroke="currentColor" stroke-width="3" />
<line x1="382" y1="81" x2="320" y2="250" stroke="currentColor" stroke-width="3" />
<line x1="458" y1="134" x2="320" y2="250" stroke="currentColor" stroke-width="3" />
<circle cx="182" cy="134" r="7" fill="none" stroke="currentColor" stroke-width="2" />
<circle cx="258" cy="81" r="7" fill="none" stroke="currentColor" stroke-width="2" />
<circle cx="382" cy="81" r="7" fill="none" stroke="currentColor" stroke-width="2" />
<circle cx="458" cy="134" r="7" fill="none" stroke="currentColor" stroke-width="2" />
<text x="150" y="122" text-anchor="middle" fill="currentColor">Pose 1</text>
<text x="240" y="66" text-anchor="middle" fill="currentColor">Pose 2</text>
<text x="400" y="66" text-anchor="middle" fill="currentColor">Pose 3</text>
<text x="490" y="122" text-anchor="middle" fill="currentColor">Pose 4</text>
<polygon points="320,250 308,282 332,282" fill="none" stroke="currentColor" stroke-width="2" />
<line x1="290" y1="282" x2="350" y2="282" stroke="currentColor" stroke-width="2" />
<text x="320" y="306" text-anchor="middle" fill="currentColor">Fixed reference point (pin tip)</text>
<text x="320" y="328" text-anchor="middle" fill="currentColor" font-size="12">Circles = flange origins (different per pose); tool tips coincide at one point</text>
</svg>

### Four-Point Method

**Principle:** the operator jogs the tool tip to touch a fixed reference point four times, with a markedly different tool orientation each time. The controller records the flange pose at each touch and solves the system above.

**Procedure**

1. Mount the tool rigidly and verify that it does not flex or wobble.
2. Enter the tool's payload data (mass, center of gravity, inertia), which is separate from TCP geometry but required for correct dynamics.
3. Choose a reference point with a sharp, well-defined tip (a fixed pin or cone, or a sharpened calibration spike). It must be rigid and immovable relative to the robot base.
4. Jog the tool tip to the reference point from direction 1 and record the point.
5. Reorient the tool by at least 30° to 45°, preferably about a different axis than the previous change, and touch the same point. Record points 2, 3, and 4.
6. Check the reported error. Retake the worst point if the error is too large.
7. Save the tool frame under a tool number and document its values.

**Pose selection guidelines**

- Vary the tool orientation about at least two non-parallel axes. Tilting in different directions, for example left, right, forward, and back, works well.
- Avoid poses that differ only by rotation about the tool's own axis, because those leave the tip fixed and carry no information about $t$ (this is the common-axis degeneracy).
- Use large reorientations where possible. Small angles amplify human alignment error relative to the signal.
- Approach the point at slow jog speed with fine increments, and always finish the approach from the same side to cancel backlash.

**Strengths and limits**

- Quick, needs no extra equipment, and gives a built-in residual check.
- Accuracy is limited by how precisely the operator aligns the tip visually (typically a few tenths of a millimeter) [Inference: depends on operator skill and magnification aids].
- Returns position only. The tool orientation stays as the flange orientation (or a default) unless a follow-up orientation step is used.

### Multi-Point Method

**Principle:** the same fixed-point constraint, but with $n \geq 5$ poses (commonly 8 to 12) and a least-squares solution. Redundancy averages out operator pointing noise.

**Advantages over four-point**

- Reduced variance: random pointing error averages down, roughly with $1/\sqrt{n}$ for well-conditioned pose sets [Inference].
- Outlier detection: a badly aligned pose shows up as a large per-pose residual and can be rejected.
- Better conditioning: a deliberate spread of orientations (for example a cone of tilts plus rolls) lowers $\kappa(A)$.

**Robust procedure**

1. Solve the least-squares system with all poses.
2. Compute residuals $r_i$ and the robust scale (median absolute deviation, scaled by 1.4826).
3. Reject poses with $r_i$ above the median plus $k$ times the scale ($k \approx 3$), keeping at least 4 poses.
4. Re-solve and repeat until the inlier set is stable.

**Automated variants.** When the tip position can be sensed, the pose collection can be automated. Examples are a beam-break light sensor, a touch probe, a laser or camera that detects the tip, or a laser tracker. This eliminates visual alignment error. Commercial optical TCP check stations exist from robot vendors (ABB BullsEye is one example). The same pivot-calibration mathematics is used for tracked surgical and metrology tools [Inference: exact formulations differ per product].

### Six-Point Method

**Goal:** obtain the full tool frame, with TCP position $t$ and tool orientation $R_{ft}$. Naming and the exact point split vary by vendor.

**Variant A: 4 approach points plus 2 direction points (ABB-style "TCP & Z,X")**

- The first four points (or more) determine the TCP position as in the four-point method.
- **Z elongator point:** keep the orientation constant and translate the tool along the direction that should become the tool +Z axis (for example along a nozzle axis).
- **X elongator point:** keep the orientation constant and translate along the direction that should become +X (or the XZ-plane direction).

**Variant B: 3 approach points plus 3 orientation points (FANUC-style "Six Point")**

- Three approach points define the TCP position.
- An **orient origin point** is taken with the tool held in the desired attitude, then an **X direction point** and a **Z direction point** are taken by translating along the desired axes.

**Orientation math.** Let $P_0$, $P_z$, $P_x$ be the TCP positions in the base frame at the origin, Z-direction, and X-direction points. Each is computed from the recorded flange pose as $P = p + R\,t$. During the direction moves the flange orientation $R_{bf}$ is held constant, so:

$$z = \frac{P_z - P_0}{\|P_z - P_0\|}, \qquad y = \frac{z \times (P_x - P_0)}{\|z \times (P_x - P_0)\|}, \qquad x = y \times z$$



$$R_{bt} = \begin{bmatrix} x & y & z \end{bmatrix}, \qquad R_{ft} = R_{bf}^{T}\,R_{bt}$$

The Z direction fixes 2 of the 3 rotational degrees of freedom (pointing), and the X direction fixes the last one (roll about Z). The cross products orthogonalize the measured directions.

**Observability note.** A point-touching procedure cannot determine roll about a rotationally symmetric tool's axis, because it is physically irrelevant. The X direction is therefore a convention (for example aligned with the weld travel direction or a gripper jaw opening direction).

**Alternative orientation techniques**

- **Alignment to a known frame:** align the tool axes with a fixture or world frame and read the flange orientation.
- **Plane contact:** press a flat tool face against a calibration plane to align the Z axis with the plane normal [Inference: requires compliance or force sensing to avoid damage].
- **CAD offset entry:** type in the nominal $(x, y, z, \text{rotation})$ values and validate them with a touch test.

### Method Comparison

| Method | Poses | Output | Redundancy | Typical use |
| --- | --- | --- | --- | --- |
| Three-point | 3 | TCP position | None (exactly determined) | Quick rough setup |
| Four-point | 4 | TCP position + error estimate | Low | Standard pointed tools, welding torches, probes |
| Multi-point | 5 to 12+ | TCP position + statistics | High, outlier rejection | High-accuracy or noisy setups |
| Six-point | 4 + 2 (or 3 + 3) | TCP position + orientation | Depends on the position part | Tools whose axes must align with process directions |

### Vendor Implementation Notes

Controller behavior and menu names vary by vendor and software version. Consult the vendor manual for the installed version.

| Controller | Position method | Orientation method |
| --- | --- | --- |
| ABB (FlexPendant) | "TCP (default orientation)" with a user-selected number of approach points (4 or more is typical) | "TCP & Z" and "TCP & Z,X" add elongator points |
| KUKA | "XYZ 4-Point" | "ABC 2-Point" and "ABC World" |
| FANUC | "Three Point" | "Six Point" (3 approach, orient origin, X direction, Z direction) or direct entry |
| Universal Robots | TCP position wizard using several touches (commonly four) [Unverified: wizard details vary by version] | Orientation wizard or manual entry |

Other controllers (for example Yaskawa, Kawasaki, Denso, Stäubli) provide analogous multi-pose tool-calibration utilities, with different point counts and naming.

**Result representations differ by vendor:** ABB uses a position plus quaternion, KUKA uses XYZ plus ABC Euler angles, FANUC uses XYZ plus WPR angles, and UR uses a pose with an axis-angle rotation vector. Convert carefully when transferring values between systems.

### Calibration Workflow

```mermaid
flowchart TD
    A["Mount tool and check rigidity"] --> B["Set payload data"]
    B --> C["Select fixed reference point"]
    C --> D{"Orientation required?"}
    D -- "No" --> E["Four-point or multi-point touch"]
    D -- "Yes" --> F["Approach points plus Z and X direction points"]
    E --> G["Compute TCP and residual error"]
    F --> G
    G --> H{"Error within tolerance?"}
    H -- "No" --> I["Retake worst poses with more orientation spread"]
    I --> G
    H -- "Yes" --> J["Reorientation verification test"]
    J --> K{"Tip stays fixed?"}
    K -- "No" --> I
    K -- "Yes" --> L["Save tool frame and document values"]
```

### Implementation

**Least-squares TCP solver with robust rejection (Python, NumPy)**

```python
import numpy as np

def calibrate_tcp(rotations, positions):
    """
    Solve R_i @ t + p_i = q for tool offset t (flange frame)
    and fixed reference point q (base frame).
    rotations: (n, 3, 3) flange orientations in base frame
    positions: (n, 3) flange origins in base frame
    Returns t, q, per-pose residuals, condition number of A.
    """
    R = np.asarray(rotations, dtype=float)
    P = np.asarray(positions, dtype=float)
    n = R.shape[0]
    if n < 3:
        raise ValueError("At least 3 poses are required")
    A = np.zeros((3 * n, 6))
    b = np.zeros(3 * n)
    for i in range(n):
        A[3*i:3*i+3, 0:3] = R[i]
        A[3*i:3*i+3, 3:6] = -np.eye(3)
        b[3*i:3*i+3] = -P[i]
    sv = np.linalg.svd(A, compute_uv=False)
    cond = sv[0] / sv[-1] if sv[-1] > 0 else np.inf
    x, *_ = np.linalg.lstsq(A, b, rcond=None)
    t, q = x[:3], x[3:]
    residuals = np.linalg.norm(R @ t + P - q, axis=1)
    return t, q, residuals, cond


def calibrate_tcp_robust(rotations, positions, k=3.0, floor=0.05, max_iter=5):
    """Iteratively reject poses whose residual exceeds median + k*MAD-scale."""
    R = np.asarray(rotations, dtype=float)
    P = np.asarray(positions, dtype=float)
    keep = np.ones(len(P), dtype=bool)
    for _ in range(max_iter):
        t, q, _, cond = calibrate_tcp(R[keep], P[keep])
        full = np.linalg.norm(R @ t + P - q, axis=1)
        med = np.median(full[keep])
        scale = 1.4826 * np.median(np.abs(full[keep] - med))
        thr = max(med + k * scale, floor)
        new_keep = full <= thr
        if new_keep.sum() < 4 or np.array_equal(new_keep, keep):
            break
        keep = new_keep
    t, q, res, cond = calibrate_tcp(R[keep], P[keep])
    return t, q, res, cond, keep


def tool_orientation(R_bf, P0, Pz, Px):
    """
    R_bf: flange orientation (base frame), constant during the direction moves
    P0, Pz, Px: TCP positions in base frame (origin, Z-direction, X-direction points)
    Returns R_ft, the tool orientation relative to the flange.
    """
    z = Pz - P0
    z = z / np.linalg.norm(z)
    y = np.cross(z, Px - P0)
    y = y / np.linalg.norm(y)
    x = np.cross(y, z)
    R_bt = np.column_stack((x, y, z))
    return R_bf.T @ R_bt
```

### Worked Example

**Example**

Assume (unknown to the solver) a true tool offset $t = (0, 0, 150)$ mm and a reference point at $q_w = (500, 0, 300)$ mm in the base frame. Four noise-free flange poses are recorded:

| Pose | $R_i$ | $p_i$ (mm) |
| --- | --- | --- |
| 1 | $I$ | (500, 0, 150) |
| 2 | $R_x(90°)$ | (500, 150, 300) |
| 3 | $R_y(90°)$ | (350, 0, 300) |
| 4 | $R_y(-90°)$ | (650, 0, 300) |

Hand verification with the differencing form:

- Poses 1 and 2: $(I - R_x(90°))\,t = p_2 - p_1$ gives $t_y + t_z = 150$ and $-t_y + t_z = 150$, so $t_y = 0$ and $t_z = 150$.
- Poses 1 and 3: $(I - R_y(90°))\,t = p_3 - p_1$ gives $t_x - t_z = -150$ and $t_x + t_z = 150$, so $t_x = 0$ and $t_z = 150$.
- The reference point is $q_w = p_1 + R_1\,t = (500, 0, 300)$.

The same data in code:

```python
def Rx(a):
    c, s = np.cos(a), np.sin(a)
    return np.array([[1, 0, 0], [0, c, -s], [0, s, c]])

def Ry(a):
    c, s = np.cos(a), np.sin(a)
    return np.array([[c, 0, s], [0, 1, 0], [-s, 0, c]])

R = np.array([np.eye(3), Rx(np.pi/2), Ry(np.pi/2), Ry(-np.pi/2)])
P = np.array([[500, 0, 150], [500, 150, 300], [350, 0, 300], [650, 0, 300]], dtype=float)

t, q, res, cond = calibrate_tcp(R, P)
print(np.round(t, 6), np.round(q, 6), np.round(res, 6))
```

**Output**

For noise-free data, up to floating-point rounding, the solver returns `t = [0, 0, 150]`, `q = [500, 0, 300]`, and all residuals approximately 0.

**Orientation example (six-point).** With $R_{bf} = I$ held constant, take $P_0 = (500, 0, 300)$, the Z-direction point at $P_0 + (35.355, 0, 35.355)$, and the X-direction point at $P_0 + (35.355, 0, -35.355)$. Then $z = (0.7071, 0, 0.7071)$, $y = (0, 1, 0)$, $x = (0.7071, 0, -0.7071)$, so $R_{bt} = R_y(45°)$ and $R_{ft} = R_y(45°)$. This describes a tool tilted 45° about the flange Y axis.

### Accuracy and Error Sources

| Source | Effect | Mitigation |
| --- | --- | --- |
| Visual alignment error | Random noise in $p_i$ | More poses, magnification, automated tip sensing |
| Insufficient orientation spread | High $\kappa(A)$, unobservable offset components | Tilt by at least 30° to 45° about different axes |
| Tool or fixture flex | Pose-dependent apparent offset | Rigid mounting, gravity-aware poses, lighter tools |
| Reference point movement | Systematic inconsistency | Rigidly fixed pin, check for drift |
| Robot kinematic error (mastering, link offsets) | Orientation-dependent error, scales with $\|t\|$ | Keep robot calibrated and mastered |
| Backlash and hysteresis | Inconsistent touches | Approach from the same direction, slow final jog |
| Tip wear or deformation (weld wire stick-out, nozzle damage) | Gradual TCP drift | Scheduled re-checks |

**Typical accuracy guidance:** acceptable TCP residual is application-dependent. As rough guidelines [Unverified as universal thresholds], material handling may tolerate 1 mm or more, arc welding and dispensing usually aim for 0.5 mm or better, and precision assembly or inspection tools aim for 0.1 mm or better. Robot absolute accuracy and repeatability set a floor on what is achievable.

### Verification and Acceptance

**Reorientation test**

1. Select the calibrated tool and jog in **tool reorientation mode** (the tip should remain stationary while the attitude changes).
2. Position the tip on a fixed pointer or sharp reference.
3. Rotate about each tool axis in turn by at least ±30°.
4. Observe the tip. A well-calibrated TCP stays within the application tolerance. Visible drift indicates an error that grows with the reorientation angle (see the $2\sin(\theta/2)$ relationship above).

**Additional checks**

- Compare the calibrated $t$ with the nominal CAD offset. Large deviations indicate a mounting problem or a bad touch.
- Repeat the calibration and compare. Variation between runs estimates calibration repeatability.
- Check the TCP in the actual process (a test weld, a test bead, or a test pick) before releasing to production.

### Common Pitfalls

| Symptom | Likely cause | Fix |
| --- | --- | --- |
| Large reported error or one large residual | One badly aligned point | Retake the worst point, use the multi-point robust method |
| Tip drifts during reorientation test | Small reorientation spread during calibration, or bad touch | Recalibrate with larger tilts about different axes |
| Result unstable between runs | Insufficient rotation diversity or flexible tool | Improve pose spread, stiffen tool |
| Orientation correct but tip offset off | Position and orientation steps mixed up | Do the position calibration first, then orientation |
| Values wrong after copying to another robot | Different angle conventions (quaternion, Euler, axis-angle) | Convert representations explicitly |
| Tool frame lost or changed after a crash | Tool bent or shifted | Recalibrate and re-verify after every collision |

### Best Practices

- Calibrate after any tool change, collision, or maintenance of the tool mounting.
- Use a dedicated, rigid, sharp reference point with a known, stable location.
- Prefer multi-point (5 or more poses) for high-accuracy tasks, and keep the per-pose residuals.
- Spread the orientations deliberately, avoiding poses that differ only by rotation about the tool axis.
- Back up the controller's tool data and record the date, method, and residual alongside the tool number.
- Re-verify periodically with the reorientation test, and more often for wear-prone tools such as welding torches.
- Treat vendor-specific point counts, menu names, and results as version-dependent, and confirm them in the installed software.

**Key Points**

- The TCP is found from the constraint that the tip stays at a fixed point while the flange moves: $R_i\,t + p_i = q_w$.
- At least 3 poses with rotations about at least two non-parallel axes are needed. Practical methods use 4 or more for a residual check.
- Four-point is the standard quick method, multi-point adds statistical robustness, and six-point adds tool orientation.
- Orientation spread, rigid reference, and verification by reorientation decide the real accuracy.

**Conclusion**

Choosing between four-point, multi-point, and six-point calibration comes down to what the process needs: position only or full orientation, and how much accuracy the application demands. A well-conditioned pose set, a robust solver, and a reorientation check give a TCP that supports accurate Cartesian programming and process quality.

**Related Topics**

- Tool frame orientation conventions (Euler angles, quaternions, axis-angle)
- Payload and load identification (mass, center of gravity, inertia)
- User frame and work object (base frame) calibration
- Automated TCP measurement with light-beam sensors, touch probes, and vision
- Robot kinematic calibration and mastering
- Hand-eye calibration for camera-guided end-effectors
- TCP drift monitoring and scheduled re-validation