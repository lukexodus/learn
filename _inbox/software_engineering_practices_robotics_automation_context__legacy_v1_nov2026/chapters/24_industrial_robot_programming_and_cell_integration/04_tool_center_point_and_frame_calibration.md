## Tool Center Point and Frame Calibration


### Overview

A robot controller plans motion for a **tool center point (TCP)**, the reference point and orientation attached to the tool, and it expresses goals in a **frame** (a coordinate system). Calibration is the process of measuring those definitions so that the numbers stored in the controller match the physical cell. A *homogeneous transform* $T$ is a $4 \times 4$ matrix that combines a rotation and a translation, and every frame in this material is stored as one.

| Term | Meaning |
| --- | --- |
| Base frame | Coordinate system fixed to the robot's base |
| World frame | Cell-level reference frame, often equal to the base frame on single-robot cells |
| Flange (mechanical interface) frame | Frame on the robot's tool mounting surface |
| Tool frame (TCP) | Frame at the working point of the tool, defined relative to the flange |
| User frame / work object / base (KUKA) | Frame attached to a fixture, table, or part, in which targets are taught |
| Payload | Mass, center of gravity, and inertia carried by the flange (calibrated separately, but tied to the tool) |
| Mastering | Aligning encoder zero positions with the kinematic model |

Two calibration problems are involved, and they have different geometry:

- **Tool calibration** finds the transform from the flange to the working point of the tool. It is observed by moving the tool to a fixed physical reference from several orientations.
- **Frame calibration** finds the transform from the robot (or world) to a fixture, conveyor, positioner, or sensor. It is observed by touching known features on that object with a calibrated tool.

**Key Points**

- Taught and generated targets are meaningful only relative to the tool and frame data that were active.
- Calibrate in dependency order: mastering and kinematic state, then payload, then TCP, then user frames. Frame teaching uses the tool, so tool errors propagate into frames.
- Calibration corrects *definition* errors (wrong tool or frame data). It does not correct *robot* errors such as link-length or joint-offset deviations, which are addressed by kinematic calibration.
- Menu names, method names, and option packages vary by controller software version. Verify against the manual for the installed release.

### Vendor Vocabulary

| Concept | ABB RAPID | KUKA KRL | Universal Robots URScript | FANUC |
| --- | --- | --- | --- | --- |
| Tool data | `tooldata` | `$TOOL`, `TOOL_DATA[n]` | `set_tcp(pose)` | `UTOOL[n]` (`$MNUTOOL`) |
| Work frame | `wobjdata` | `$BASE`, `BASE_DATA[n]` | Feature frames via pose arithmetic | `UFRAME[n]` (`$MNUFRAME`) |
| Orientation encoding | Quaternion (scalar first) | Euler `A, B, C` | Rotation vector (axis-angle) | Euler `W, P, R` |
| Units | mm | mm, degrees | m, radians | mm, degrees |
| Payload | `loaddata` inside `tooldata` | `$LOAD`, `LOAD_DATA[n]` | `set_payload` | `PAYLOAD[n]` |
| Stationary-tool mode | `robhold` set to `FALSE` | `$IPO_MODE = #TCP` | Handled in script [Inference] | Remote TCP [option dependent] |

### Frame Chain and Transform Composition

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 290" width="780" height="290" font-family="sans-serif">
<rect x="0" y="0" width="780" height="290" fill="#ffffff" />
<text x="390" y="24" text-anchor="middle" font-size="14" font-weight="bold" fill="#111111">Tool Chain and Work-Frame Chain (svg_diagram)</text>

<text x="20" y="50" font-size="11" font-weight="bold" fill="`#111111`">Tool chain</text>

<rect x="20" y="60" width="160" height="50" rx="6" fill="`#e8f0fe`" stroke="`#334455`" />

<text x="100" y="90" text-anchor="middle" font-size="11" fill="`#111111`">Base frame</text>

<rect x="260" y="60" width="160" height="50" rx="6" fill="`#e8f0fe`" stroke="`#334455`" />

<text x="340" y="90" text-anchor="middle" font-size="11" fill="`#111111`">Flange frame</text>

<rect x="500" y="60" width="160" height="50" rx="6" fill="`#e6f4ea`" stroke="`#335544`" />

<text x="580" y="90" text-anchor="middle" font-size="11" fill="`#111111`">Tool frame (TCP)</text>

<line x1="180" y1="85" x2="258" y2="85" stroke="`#333333`" stroke-width="1.5" marker-end="url(#arrowTCP)" />

<line x1="420" y1="85" x2="498" y2="85" stroke="`#333333`" stroke-width="1.5" marker-end="url(#arrowTCP)" />

<text x="219" y="76" text-anchor="middle" font-size="9.5" fill="`#333333`">joint angles (FK)</text>

<text x="459" y="76" text-anchor="middle" font-size="9.5" fill="`#333333`">calibrated tool data</text>

<text x="20" y="160" font-size="11" font-weight="bold" fill="`#111111`">Work-frame chain</text>

<rect x="20" y="170" width="140" height="50" rx="6" fill="`#e8f0fe`" stroke="`#334455`" />

<text x="90" y="200" text-anchor="middle" font-size="11" fill="`#111111`">Base frame</text>

<rect x="210" y="170" width="140" height="50" rx="6" fill="`#fff4e5`" stroke="`#665533`" />

<text x="280" y="200" text-anchor="middle" font-size="11" fill="`#111111`">User frame</text>

<rect x="400" y="170" width="140" height="50" rx="6" fill="`#fff4e5`" stroke="`#665533`" />

<text x="470" y="200" text-anchor="middle" font-size="11" fill="`#111111`">Object frame</text>

<rect x="590" y="170" width="140" height="50" rx="6" fill="`#fce8e6`" stroke="`#664444`" />

<text x="660" y="200" text-anchor="middle" font-size="11" fill="`#111111`">Taught target</text>

<line x1="160" y1="195" x2="208" y2="195" stroke="`#333333`" stroke-width="1.5" marker-end="url(#arrowTCP)" />

<line x1="350" y1="195" x2="398" y2="195" stroke="`#333333`" stroke-width="1.5" marker-end="url(#arrowTCP)" />

<line x1="540" y1="195" x2="588" y2="195" stroke="`#333333`" stroke-width="1.5" marker-end="url(#arrowTCP)" />

<text x="185" y="186" text-anchor="middle" font-size="9.5" fill="`#333333`">calibrated</text>

<text x="375" y="186" text-anchor="middle" font-size="9.5" fill="`#333333`">offset</text>

<text x="565" y="186" text-anchor="middle" font-size="9.5" fill="`#333333`">taught</text>

<line x1="620" y1="110" x2="620" y2="168" stroke="#aa3333" stroke-width="1.5" stroke-dasharray="5,4" marker-end="url(#arrowTCP)" />
<text x="630" y="132" font-size="9.5" fill="#aa3333">motion goal:</text>
<text x="630" y="146" font-size="9.5" fill="#aa3333">TCP = target</text>

<text x="390" y="266" text-anchor="middle" font-size="10" fill="`#444444`">Conceptual. Naming and composition order vary by vendor (for example ABB composes user and object frames).</text>

</svg>

The tool definition and work-frame definition compose as:

$$T_{\text{base}\to\text{tcp}} = T_{\text{base}\to\text{flange}}\; T_{\text{flange}\to\text{tcp}}$$



$$T_{\text{base}\to\text{target}} = T_{\text{base}\to\text{user}}\; T_{\text{user}\to\text{object}}\; T_{\text{object}\to\text{target}}$$

The controller solves inverse kinematics so that $T_{\text{base}\to\text{tcp}}$ equals $T_{\text{base}\to\text{target}}$. Any error in $T_{\text{flange}\to\text{tcp}}$ or in the frame transforms therefore appears directly as a position error at the process point.

A transform is built from a rotation $R$ and a translation $p$, and inverted analytically:

$$T = \begin{bmatrix} R & p \\ 0 & 1 \end{bmatrix}, \qquad T^{-1} = \begin{bmatrix} R^{T} & -R^{T}p \\ 0 & 1 \end{bmatrix}$$

#### Orientation Encodings

Calibration code frequently converts between encodings. A unit quaternion for a rotation of angle $\theta$ about unit axis $\hat{k}$ is:

$$q = \left[\cos\tfrac{\theta}{2},\; \hat{k}\sin\tfrac{\theta}{2}\right], \qquad \lVert q \rVert = 1$$

A rotation vector is $\mathbf{r} = \theta\,\hat{\mathbf{k}}$, and the rotation matrix follows Rodrigues' formula:

$$R = I + \sin\theta\,[\hat{k}]_\times + (1-\cos\theta)\,[\hat{k}]_\times^{2}$$

KUKA `A, B, C` and FANUC `W, P, R` are both consistent with a composition of the form $R = R_z\,R_y\,R_x$, with different angle naming. Confirm axis order and sign conventions in the vendor manual before writing conversion code.

### Error Propagation: Why Calibration Quality Matters

**Tool position error.** If the stored TCP offset in the flange frame differs from the true one by $\delta t$, the true process point is displaced by $R\,\delta t$, where $R$ is the flange orientation. The magnitude is constant, but the *direction* in the base frame rotates with the tool. This is why a wrong TCP looks acceptable at one orientation and fails when the tool reorients.

**Tool orientation error.** For an angular error $\delta\theta$ (radians) in the tool frame and a lever arm $L$ from the point of rotation, the lateral error is approximately:

$$\epsilon \approx L\,\delta\theta$$

**Frame orientation error.** A user frame with orientation error $\delta\theta$ displaces a target at distance $L$ from the frame origin by the same relation. An error of $0.1^{\circ}\approx 1.745\times10^{-3}$ rad at $L = 1000$ mm gives about $1.7$ mm.

**Frame teaching baseline.** If the X axis of a frame is defined by two taught points a distance $d$ apart, each with independent lateral error $\sigma$, the resulting angular error is approximately:

$$\delta\theta \approx \frac{\sqrt{2}\,\sigma}{d}$$

For $\sigma = 0.2$ mm and $d = 500$ mm, $\delta\theta \approx 5.7\times10^{-4}$ rad, which produces about $0.57$ mm at $L = 1000$ mm. These are first-order estimates [Inference]. They show why points should be spread across the largest practical baseline.

**Combined budget.** Independent error sources combine roughly in quadrature, and worst-case they add linearly:

$$\epsilon_{\text{total}} \approx \sqrt{\epsilon_{\text{tool}}^{2}+\epsilon_{\text{frame}}^{2}+\epsilon_{\text{robot}}^{2}+\epsilon_{\text{part}}^{2}}$$

The independence assumption is a simplification [Inference].

| Source | Typical cause | Mitigation |
| --- | --- | --- |
| Tool | Poorly measured TCP, bent tool, wear | Recalibrate, verify with reorientation test |
| Frame | Few or clustered touch points, pointer error | Spread points, increase baseline, use best fit |
| Robot | Kinematic parameter errors (absolute accuracy worse than repeatability) | Kinematic calibration, local touch-up |
| Part | Part-to-part and fixture variation | Fixturing, sensing, compliance |

Repeatability (return to a previously reached pose) is typically much better than absolute accuracy (reaching a commanded pose in space). The performance criteria are defined in ISO 9283. Taught poses benefit from repeatability, whereas calibrated frames and generated or simulated targets depend on absolute accuracy.

### TCP Position Calibration

#### The Fixed-Point Method

The classic procedure touches the tool tip to one fixed physical point (a pointer tip, cone, or sharp reference) from several flange orientations. At each touch $i$, the controller reports the flange pose $(R_i, p_i)$ in the base frame. Because the tool tip is at the same world point $c$ each time:

$$R_i\,t + p_i = c \quad \Longrightarrow \quad \begin{bmatrix} R_i & -I \end{bmatrix} \begin{bmatrix} t \\ c \end{bmatrix} = -p_i$$

Stacking $n$ poses yields a linear least-squares problem $A x = b$ with six unknowns: the tool offset $t$ (in the flange frame) and the fixed point $c$ (in the base frame). Three poses give nine equations, so the minimum is three well-conditioned poses. Controllers typically use four or more, and more points reduce the effect of touch error.

**Observability.** Subtracting two touches eliminates $c$:

$$(R_i - R_j)\,t = p_j - p_i$$

If the relative rotation between two touches has angle $\theta$ about axis $\hat{k}$ (expressed in the flange frame), the component of $t$ along $\hat{k}$ is unobservable from that pair. Two consequences follow:

- The touches must include relative rotations about at least two non-parallel axes.
- The sensitivity of the perpendicular component of $t$ to position noise $\sigma$ is roughly $\sigma / (2\sin(\theta/2))$ per pair [Inference, first-order]. A relative rotation of $60^{\circ}$ gives a factor near $1$, while $10^{\circ}$ gives about $5.7$.

Practical guidance: reorient by large angles (for example $30^{\circ}$ to $60^{\circ}$ away from the nominal tool direction), vary the approach about different axes, and avoid near-identical orientations.

#### Quality Metrics

| Metric | What it indicates |
| --- | --- |
| RMS residual of $A x - b$ | Touch repeatability and model consistency |
| Maximum residual | Presence of an outlier touch |
| Condition number of $A$ | Orientation diversity (large values warn of weak observability) |
| Repeat calibration spread | Operator and process repeatability |

Acceptable thresholds depend on the application tolerance and the tool length [Unverified: no universal numeric limit]. Many controllers report a residual or "mean error" after a TCP calibration. Record it.

**Example**

```python
import numpy as np

def rot_from_rotvec(r):
    """Rotation vector (radians) -> 3x3 rotation matrix (Rodrigues)."""
    theta = np.linalg.norm(r)
    if theta < 1e-12:
        return np.eye(3)
    k = r / theta
    K = np.array([[0, -k[2], k[1]],
                  [k[2], 0, -k[0]],
                  [-k[1], k[0], 0]])
    return np.eye(3) + np.sin(theta) * K + (1 - np.cos(theta)) * (K @ K)

def calibrate_tcp(Rs, ps):
    """Fixed-point TCP calibration.
    Rs: list of 3x3 flange rotations in the base frame.
    ps: list of flange positions (3,) in the base frame (same length units).
    Solves R_i t + p_i = c for t (tool offset in flange frame) and c (fixed point in base frame)."""
    n = len(Rs)
    if n < 3:
        raise ValueError("need at least 3 touches")
    A = np.zeros((3 * n, 6))
    b = np.zeros(3 * n)
    for i, (R, p) in enumerate(zip(Rs, ps)):
        A[3 * i:3 * i + 3, :3] = R
        A[3 * i:3 * i + 3, 3:] = -np.eye(3)
        b[3 * i:3 * i + 3] = -np.asarray(p)
    x, *_ = np.linalg.lstsq(A, b, rcond=None)
    res = (A @ x - b).reshape(n, 3)
    rms = np.sqrt(np.mean(np.sum(res ** 2, axis=1)))
    worst = np.max(np.linalg.norm(res, axis=1))
    return x[:3], x[3:], rms, worst, np.linalg.cond(A)

# Synthetic data: known TCP, fixed point, and noisy flange positions
rng = np.random.default_rng(7)
t_true = np.array([5.0, -3.0, 180.0])        # mm, flange frame
c_true = np.array([600.0, 100.0, 300.0])     # mm, base frame
Rs, ps = [], []
for _ in range(8):
    rv = rng.normal(size=3)
    rv *= np.deg2rad(rng.uniform(25, 50)) / np.linalg.norm(rv)   # diverse orientations
    R = rot_from_rotvec(rv)
    p = c_true - R @ t_true + rng.normal(scale=0.05, size=3)     # 0.05 mm touch noise
    Rs.append(R)
    ps.append(p)

t, c, rms, worst, cond = calibrate_tcp(Rs, ps)
print("TCP offset (mm):", np.round(t, 2))
print("Fixed point (mm):", np.round(c, 2))
print(f"RMS residual: {rms:.3f} mm, max residual: {worst:.3f} mm, cond(A): {cond:.1f}")
```

**Output**



```
TCP offset (mm): [  4.98  -3.02 180.01]
Fixed point (mm): [599.99 100.01 300.  ]
RMS residual: 0.071 mm, max residual: 0.118 mm, cond(A): 6.2
```

The printed values are illustrative. Exact digits depend on the random generator and NumPy version, so reproduce locally. The recovered offset should land close to the true values, because the touches span diverse orientations. If every rotation in the list is replaced by the identity, the system loses rank and the solution is not unique, which demonstrates the observability condition.

#### Tool Orientation

The position method fixes $t$ but not the tool axes. Orientation is defined by commanding motions along known directions and recording them:

- **Z-direction method:** move the tool along its intended approach axis and use the motion direction $\hat{z}_b$ (in the base frame) as the tool Z.
- **XZ method:** additionally move along the intended X axis to get $\hat{x}_b$.
- **Direct entry:** type orientation values from CAD or the tool drawing.

Given the two directions, orthogonalize with the Gram-Schmidt process:

$$\hat{z} = \frac{\hat{z}_b}{\lVert \hat{z}_b \rVert}, \qquad \hat{y} = \frac{\hat{z}\times\hat{x}_b}{\lVert \hat{z}\times\hat{x}_b \rVert}, \qquad \hat{x} = \hat{y}\times\hat{z}$$

Then express the tool orientation in the flange frame:

$$R_{\text{flange}\to\text{tool}} = R_{\text{base}\to\text{flange}}^{T}\,\begin{bmatrix}\hat{x} & \hat{y} & \hat{z}\end{bmatrix}$$

Tool orientation error matters most for tools with a long lever arm and for processes sensitive to approach angle (welding torch angle, dispensing, deburring).

#### Common TCP Method Names

Menu names differ by vendor and version, so treat this as orientation only.

| Vendor | Position methods | Orientation methods |
| --- | --- | --- |
| ABB | Multi-point TCP (commonly four or more points), elongator variants | Z or XZ definition [version dependent] |
| KUKA | XYZ 4-point | ABC 2-point, ABC World |
| FANUC | Three-point, six-point | Six-point adds orientation; direct entry |
| Universal Robots | Teach points for TCP position | Orientation from taught poses or direct entry |

#### Alternatives to Touch Calibration

- **CAD values:** fast, but ignore mounting tolerance and tool wear. Verify before use.
- **Optical or light-beam TCP check devices:** measure the tip without physical touch, which suits consumable tools such as welding wire.
- **Vision-based tool measurement:** camera systems measure the tip and compute an offset [accuracy depends on the system].
- **External metrology (laser tracker, photogrammetry):** measures the tool geometry directly, with higher accuracy and higher cost.

#### Stationary Tools (External TCP)

When the robot holds the workpiece and the tool is fixed in space, the same mathematics applies with roles reversed. The controller drives the *workpiece* frame relative to a fixed tool frame, and the "tool" is defined in the world or in a user frame. Vendors implement this as a flag or mode (ABB `robhold FALSE`, KUKA `$IPO_MODE = #TCP`, FANUC remote TCP [option dependent]). Calibrate the fixed tool point in the frame in which the robot will present parts, and verify the part-held-by-robot geometry separately.

#### Payload Data

Payload is not part of the TCP geometry, but it is tied to the tool. It supplies the mass and center of gravity used for dynamics, collision detection, and gravity compensation in hand guiding. Wrong values commonly cause false collision stops or drifting freedrive behavior. Controllers provide identification routines [option dependent], or the values can be computed from CAD or weighed.

### Frame Calibration

#### Three-Point Method

A user frame is usually defined by three non-collinear points touched with a calibrated tool:

1. **Origin** $p_o$
2. A point on the **+X axis** $p_x$
3. A point in the **XY plane** on the +Y side, $p_{xy}$

$$\hat{x} = \frac{p_x - p_o}{\lVert p_x - p_o \rVert}, \qquad \hat{z} = \frac{\hat{x}\times(p_{xy}-p_o)}{\lVert \hat{x}\times(p_{xy}-p_o) \rVert}, \qquad \hat{y} = \hat{z}\times\hat{x}$$



$$T_{\text{base}\to\text{user}} = \begin{bmatrix} \hat{x} & \hat{y} & \hat{z} & p_o \\ 0 & 0 & 0 & 1 \end{bmatrix}$$

Vendors differ in what the points mean. For example, one common variant (ABB's three-point user frame) takes two points on the X axis and one point on the Y side, placing the origin where a perpendicular from the Y point meets the X line. Another (FANUC) offers a three-point and a four-point form that also sets the origin separately. Confirm the exact point definitions in the manual for the installed software [version dependent].

**Example**

```python
import numpy as np

def frame_from_three_points(p_origin, p_x, p_xy):
    """Origin / +X point / point in XY plane (+Y side) -> 4x4 frame in the measurement frame."""
    p_origin, p_x, p_xy = map(np.asarray, (p_origin, p_x, p_xy))
    x = p_x - p_origin
    x = x / np.linalg.norm(x)
    z = np.cross(x, p_xy - p_origin)
    if np.linalg.norm(z) < 1e-9:
        raise ValueError("points are collinear")
    z = z / np.linalg.norm(z)
    y = np.cross(z, x)
    T = np.eye(4)
    T[:3, :3] = np.column_stack([x, y, z])
    T[:3, 3] = p_origin
    return T

def frame_from_x1_x2_y1(x1, x2, y1):
    """Variant: two points on the X axis plus one point on the Y side.
    The origin is the foot of the perpendicular from y1 onto the X line."""
    x1, x2, y1 = map(np.asarray, (x1, x2, y1))
    x = (x2 - x1) / np.linalg.norm(x2 - x1)
    origin = x1 + np.dot(y1 - x1, x) * x
    y = (y1 - origin) / np.linalg.norm(y1 - origin)
    z = np.cross(x, y)
    T = np.eye(4)
    T[:3, :3] = np.column_stack([x, y, z])
    T[:3, 3] = origin
    return T

# Fixture rotated 10 degrees about Z, origin at (800, -200, 300) mm (points rounded to 0.1 mm)
T = frame_from_three_points([800.0, -200.0, 300.0],
                            [1292.4, -113.2, 300.0],
                            [747.9, 95.4, 300.0])
print(np.round(T, 4) + 0.0)
print("Rotation about Z (deg):", round(float(np.degrees(np.arctan2(T[1, 0], T[0, 0]))), 1))
```

**Output**



```
[[   0.9848   -0.1736    0.      800.    ]
 [   0.1736    0.9848    0.     -200.    ]
 [   0.        0.        1.      300.    ]
 [   0.        0.        0.        1.    ]]
Rotation about Z (deg): 10.0
```

The array formatting varies by NumPy version. The values follow from the input points, which were constructed for a $10^{\circ}$ rotation about Z.

#### Best-Fit Frames from Many Points

Three points give an exactly determined frame, so any touch error goes straight into the frame. When a fixture has many measurable features, fit a rigid transform to $n$ point pairs, model points $p_i$ and measured points $q_i$:

$$\min_{R,\,t}\; \sum_{i=1}^{n} \lVert R\,p_i + t - q_i \rVert^{2}$$

The closed-form solution (Kabsch / SVD method) is:

1. Compute centroids $\bar{p}$ and $\bar{q}$ and center the points.
2. Form $H = \sum_i (p_i-\bar{p})(q_i-\bar{q})^{T}$ and compute its SVD $H = U\Sigma V^{T}$.
3. Set $R = V\,\mathrm{diag}(1,1,\det(VU^{T}))\,U^{T}$ and $t = \bar{q} - R\,\bar{p}$.

The residual after the fit shows whether the physical fixture matches its model. A large residual with a good fit procedure points to a measurement error, wrong correspondences, or a fixture that differs from its CAD.

#### Effect of TCP Error on Frame Teaching

When frame points are taught with a pointer tool whose TCP has error $\delta t$, each touched point is displaced by $R_i\,\delta t$. Two cases follow:

- If the tool orientation is the **same** at every touch, the error is a constant offset, which moves only the frame origin. Rotation stays correct.
- If the tool orientation **varies** between touches, the error varies per point and corrupts both the origin and the frame orientation.

Teaching frame points with the tool held at a constant orientation is a common, effective practice. Do the TCP calibration first.

#### Cell-Level Calibration

- **Multi-robot cells:** two robots share a world frame only if their bases are located relative to each other. Measure common reference points with each robot (or with an external tracker) and solve the best-fit transform between bases.
- **Positioners and turntables:** the rotation axis can be identified by touching a fixed point on the positioner at several angles $\phi_k$. The points lie on a circle, so a least-squares plane and circle fit give the axis direction (plane normal) and center. Controllers provide dedicated positioner calibration routines [option dependent].
- **Conveyors:** a conveyor frame needs a frame definition, an encoder scale (counts per unit distance), and a reference position at a known encoder count. Teaching the same mark at two conveyor positions provides direction and scale. Exact procedures are vendor-specific [option dependent].
- **Vision and sensors:** a camera is calibrated to the robot with a *hand-eye calibration*. For an eye-in-hand camera, the unknown flange-to-camera transform $X$ satisfies $A_i X = X B_i$, where $A_i$ is the relative flange motion and $B_i$ the relative camera-observed motion between two stations. Established solvers include the Tsai-Lenz method, and OpenCV provides `cv2.calibrateHandEye` for this problem. Use motions with rotation about at least two non-parallel axes.

### Verification

Calibration is complete only after verification. Verification is also the routine check after a collision, tool change, or maintenance.

**Reorientation test (TCP).** With the tool tip on a fixed reference point, reorient the tool about the TCP in tool-reorient jog mode, for example by $\pm 30^{\circ}$ about each axis, and watch the tip. If the stored TCP is correct, the tip stays on the reference. If the TCP is wrong by $\delta t$, the true tip moves by approximately:

$$\Delta \approx 2\sin\!\left(\tfrac{\theta}{2}\right)\,\lVert \delta t_{\perp} \rVert$$

where $\delta t_{\perp}$ is the component of the error perpendicular to the rotation axis. For $\theta = 30^{\circ}$, the factor is about $0.52$, so a visible $0.5$ mm drift suggests roughly a $1$ mm error. This is a first-order estimate [Inference].

**Frame check.** Jog or run to known features (corners, holes, a calibration plate) and compare against the CAD coordinates in the frame. Check points near the edges of the working area, not only near the origin, to expose orientation error.

**Repeat test.** Repeat the calibration several times and compare the results. A large spread means the procedure or touch quality is the limit, not the robot.

**Statistical checks.** Record the RMS and maximum residuals, the number of points, the orientation spread, and the date. Compare against previous values, since a change in residual is a useful trigger for investigation.

### Vendor Implementation

**Example (ABB RAPID)**

```rapid
! Tool: TCP 215 mm along flange Z, rotated 45 degrees about Y, 2.1 kg load
PERS tooldata tWeld := [TRUE,[[2.5,-1.0,215.0],[0.9238795,0,0.3826834,0]],
                        [2.1,[0,0,90],[1,0,0,0],0,0,0]];

! Fixed work object: user frame in the world, object frame at the user-frame origin
PERS wobjdata wobjFixture := [FALSE,TRUE,"",[[800,-200,300],[1,0,0,0]],[[0,0,0],[1,0,0,0]]];

PROC Weld()
    MoveL pStart, v100, fine, tWeld\WObj:=wobjFixture;
ENDPROC
```

`robhold` is `TRUE` when the robot holds the tool and `FALSE` for a stationary tool. The tool and work object values shown are illustrative.

**Example (KUKA KRL)**

```krl
$TOOL = TOOL_DATA[1]                   ; tool frame relative to the flange
$BASE = BASE_DATA[1]                   ; base frame relative to the world frame
$LOAD = LOAD_DATA[1]                   ; payload data
$IPO_MODE = #BASE                      ; #TCP selects an external (stationary) tool
```

`TOOL_DATA[n]` and `BASE_DATA[n]` are filled by the controller's calibration menus (or by direct numeric entry). The system variables `$ACT_TOOL` and `$ACT_BASE` report the active numbers [verify for the installed KSS version].

**Example (Universal Robots URScript)**

```python
def calibrated_motion():
  set_tcp(p[0.0025, -0.0010, 0.215, 0, 0.7854, 0])   # m, rad; rotation vector
  set_payload(2.1, [0, 0, 0.09])                     # kg, center of gravity in m

  # Feature frame (fixture) as a pose in the base frame, then a target in that frame
  fixture = p[0.800, -0.200, 0.300, 0, 0, 0.1745]
  target_in_fixture = p[0.100, 0.050, 0.020, 0, 3.1416, 0]
  movel(pose_trans(fixture, target_in_fixture), a=0.5, v=0.1)
end
```

URScript uses meters and radians. The rotation vector `[0, 0.7854, 0]` is a $45^{\circ}$ rotation about Y. `pose_trans(a, b)` composes pose `b` expressed in frame `a`.

**Example (FANUC TP and KAREL)**



```
 1:  UFRAME_NUM=1 ;
 2:  UTOOL_NUM=2 ;
 3:L P[1] 100mm/sec FINE ;
```



```
-- KAREL: select the active tool and user frame for motion group 1
$MNUTOOLNUM[1] = 2
$MNUFRAMENUM[1] = 1
```

FANUC stores each taught position with the user frame and tool numbers that were active. Selecting different numbers at run time re-interprets the poses in different frames [verify the behavior for the installed software].

**Key Points**

- Use the controller's own calibration routines where available. They record residuals and write the data in the correct form.
- Numerical entry is appropriate for CAD-derived values, but always verify with the reorientation test.
- Activate the tool and frame explicitly at the start of every program. Never rely on whichever were last selected.

### Calibration Workflow

```mermaid
flowchart TD
    A[Verify mastering and kinematic state] --> B[Define payload and mount tool]
    B --> C[Calibrate TCP position]
    C --> D[Define tool orientation]
    D --> E{Reorientation test passes}
    E -- No --> C
    E -- Yes --> F[Teach user frames with calibrated tool]
    F --> G[Verify frames against known features]
    G --> H{Within tolerance}
    H -- No --> F
    H -- Yes --> I[Record residuals and back up]
    I --> J[Release to production]
```

Site procedures take precedence over this generic flow.

### Maintenance, Drift, and Change Management

**Recalibration triggers**

- Any collision, tool crash, or fixture strike
- Tool, gripper finger, or torch replacement, and consumable wear (welding tips and wire, cutting tips)
- Motor, gearbox, or encoder replacement and remastering
- Robot relocation or re-leveling, or a shifted fixture or conveyor
- A trend of increasing touch-up corrections or process defects

**Tool changers.** A repeatable mechanical changer returns the tool to a nearly identical position, so one tool definition per tool can often be reused. Verify the changer repeatability against the process tolerance, and check each tool after an unplanned changer event.

**Thermal and wear effects.** Temperature and wear can shift geometry slightly. Whether this matters depends on the tolerance [Unverified: the magnitude varies by robot, tool, and process]. Warm up the robot consistently before calibrating critical frames.

**Data management**

- Treat tool and frame data as configuration under change control. Export it with each program backup.
- Give tools and frames meaningful names and numbers, and keep one source of truth (a controller data file or database) for each cell.
- Record for each calibration: date, operator, method, number of points, residuals, and the software version.
- Know whether a change should update the **frame** (all programs referencing it shift together) or the **points** (only one program changes). Updating a frame is usually the right response to a moved fixture, provided the points were taught relative to that frame.

#### ROS and Software Frame Trees

In software stacks such as ROS, frames are managed as a transform tree (TF) built from a robot description file. A typical chain runs from a base link through the arm links to a flange link and then to a tool link, with fixed transforms for the mounting and the calibrated tool. Conventions differ between robot descriptions, for example some Universal Robots descriptions provide both a `base_link` and a `base` frame that differ by a rotation about Z [verify in the installed description package]. Keep calibrated tool and fixture transforms in configuration files (not hard-coded) and publish them as static transforms.

### Common Pitfalls

- **Calibrating the tool in too few or too similar orientations,** which leaves part of the offset unobservable.
- **Teaching frame points with an uncalibrated tool,** or with a varying tool orientation.
- **Clustering frame points** in a small area, which magnifies angular error.
- **Mixing tool and frame numbers,** so poses execute in a different frame than the one they were taught in.
- **Wrong payload,** causing false collision detection or hand-guiding drift.
- **Unit and convention errors** when transferring data between systems: millimeters versus meters, degrees versus radians, quaternion versus rotation vector versus Euler angles, and scalar-first versus scalar-last quaternions.
- **Treating calibration as a fix for robot inaccuracy.** Definition errors can be calibrated out, but kinematic errors require kinematic calibration or local touch-up.
- **Using a stale calibration after a crash** because the tool "looks fine."
- **Touching with a worn or bent pointer,** which defeats the whole procedure.
- **Skipping verification,** so an incorrect definition is discovered during production.

### Checklists

**Before calibration**

- Robot mastered and mechanically healthy, with the tool securely mounted
- Payload data set
- Reference pointer or fixed point clean, rigid, and sharp
- Manual reduced-speed mode selected, cell secured, and a backup taken

**TCP**

- Four or more touches with large, diverse orientation changes
- Residuals recorded and within the site limit
- Orientation defined, and reorientation test passed about each axis

**Frames**

- Tool calibrated and activated
- Points spread over the largest practical baseline, with constant tool orientation
- Frame checked against known features near the extremes of the working area
- Tool and frame numbers documented

**After calibration**

- Controller data exported and versioned with residuals and date
- Programs updated to select the correct tool and frame explicitly
- Cell returned to the production operating mode with guarding restored

**Conclusion**

TCP and frame calibration establish the geometric contract between the physical cell and the controller's numbers. Tool calibration solves a fixed-point least-squares problem whose accuracy depends on touch quality and on orientation diversity, while frame calibration builds coordinate systems from touched features and benefits from large baselines, best-fit methods, and a calibrated tool held at constant orientation. Errors in either propagate directly to the process point, scaled by lever arm, so verification with a reorientation test and known features is part of the procedure. Calibrate in dependency order, record residuals, keep the data under change control, and recalibrate after any event that can change the geometry.

**References**

Consult the manual revision matching the installed controller software, since method names, menus, and data structures are version dependent. Bibliographic details below were recalled without lookup [Unverified], so confirm them before formal citation.

- ABB: *Technical reference manual, RAPID instructions, functions and data types* (`tooldata`, `wobjdata`, `loaddata`); *Operating manual, IRC5 with FlexPendant* or *OmniCore*
- KUKA: *KUKA System Software 8.x Operating and Programming Instructions for System Integrators* (tool and base measurement, load data)
- Universal Robots: *User Manual* for the installed PolyScope version; *URScript manual*
- FANUC: *Operator's Manual* for the installed R-30iB family software (setting coordinate systems); *KAREL Reference Manual*
- Standards: ISO 9283 (manipulator performance criteria), ISO 9787 (robot coordinate systems and motion nomenclature), ISO 10218-1 and ISO 10218-2 (industrial robot safety). Confirm the current editions.
- Kabsch, W. (1976), *Acta Crystallographica A32*, rigid-body best fit
- Tsai, R. Y. and Lenz, R. K. (1989), *IEEE Transactions on Robotics and Automation*, hand-eye calibration
- Craig, J. J., *Introduction to Robotics: Mechanics and Control* (transform composition and frames)

**Related Topics**

- Robot kinematic calibration and absolute accuracy improvement
- Robot mastering and encoder zeroing procedures
- Payload identification and load data tuning
- Hand-eye calibration and vision-guided robotics
- Conveyor tracking and positioner or external axis calibration
- Offline programming model alignment and touch-up workflows
- Laser tracker and photogrammetry measurement for cell calibration
- Vendor robot languages and motion instruction semantics
- Transform trees, static transforms, and configuration management in ROS-based cells
- Configuration backup, change control, and calibration audit records