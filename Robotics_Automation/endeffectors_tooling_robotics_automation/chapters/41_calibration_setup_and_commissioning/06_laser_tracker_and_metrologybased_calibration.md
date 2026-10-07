## Laser Tracker and Metrology-Based Calibration


### Overview

**Metrology-based calibration** uses an external, traceable measuring instrument, most often a **laser tracker**, to measure where a robot, tool, or fixture really is. The measurements are then used to correct the frames and parameters the controller assumes. The instrument must be several times more accurate than the thing it calibrates, so its data can serve as the reference.

Four frames are used throughout:

- **Tracker frame {L}:** the coordinate frame of the measuring instrument.
- **Robot base frame {B}:** the frame fixed to the robot's base, in which the controller expresses Cartesian poses.
- **Flange frame {F}** (mechanical interface frame): a frame at the center of the robot's mounting flange. Its pose in {B} comes from forward kinematics.
- **Tool Center Point (TCP) and tool frame:** the working point of the tool, defined as an offset (and optionally an orientation) relative to {F}.

A tracker-based campaign can calibrate several things:

| Target | What is identified | Typical use |
| --- | --- | --- |
| Tracker-to-robot registration | Rigid transform ${}^{L}T_{B}$ between {L} and {B} | Required by every other measurement |
| Tool frame (TCP) | Offset and orientation of the tool relative to {F} | High-accuracy tools: drilling, welding, dispensing, inspection |
| Work object (user frame) | Pose of a fixture, part, or cell datum in {B} | Fixture and cell setup |
| Robot kinematic parameters | Joint offsets, link lengths, axis misalignments, compliance | Raising absolute accuracy of the arm |
| End-effector geometry | Finger, cup, and datum positions relative to CAD | Alignment and acceptance checks |
| Robot performance | Pose accuracy and repeatability per ISO 9283 | Commissioning acceptance, periodic audits |

**Accuracy and repeatability.** Repeatability is how closely the robot returns to the same commanded pose. Absolute accuracy is how close it gets to the pose in space. Calibration improves accuracy by correcting systematic (geometric and compliance) errors. It cannot improve repeatability, which sets the floor for what calibration can achieve.

**Why use a laser tracker.** Pointing at a pin or using a touch-up procedure is limited by the operator's eye, often to a few tenths of a millimeter. Typical robot absolute errors are on the order of millimeters before calibration [Unverified: depends on model, size, and load]. A tracker with micrometer-class uncertainty resolves them directly.

### Laser Tracker Measurement Principle

A laser tracker follows a **spherically mounted retroreflector (SMR)** with a steered laser beam. It measures three quantities:

- **Range $r$:** distance to the SMR, from an interferometer (IFM, relative displacement) or an absolute distance meter (ADM).
- **Azimuth $\alpha$ and elevation $\varepsilon$:** beam angles read from two high-resolution angle encoders.

The SMR center in the tracker frame is

$$p_L = \begin{bmatrix} r\cos\varepsilon\cos\alpha \\ r\cos\varepsilon\sin\alpha \\ r\sin\varepsilon \end{bmatrix}$$

Axis and sign conventions differ between vendors. The tracker software normally reports Cartesian coordinates directly.

**Why the SMR is the measured point.** The SMR is a corner-cube retroreflector set inside a precision sphere. Its optical center coincides with the sphere's center to micrometer-level accuracy [Unverified: depends on grade]. The measured point therefore does not change as the sphere rotates in its nest, so the same point can be measured from many directions.

**Angular error becomes lateral error.** For an angular uncertainty $\sigma_\theta$ at range $r$:

$$u_{lat} = r\,\sigma_\theta$$

One arc-second is 4.848 µrad, so 1 arc-second at 5 m is about 24 µm. Angular error therefore dominates at long range, while range error is largely independent of distance. A simplified 3D uncertainty combining one range error and two equal angular errors is $u^2 = u_r^2 + 2\,(r\,\sigma_\theta)^2$ [Inference: real specifications use manufacturer MPE formulas that also model other terms].

**Typical specification form.** Manufacturers state a maximum permissible error as a constant plus a range-proportional term, for example "$a + b\,r$" in µm with $r$ in meters. Values of tens of micrometers at several meters are typical [Unverified: model specific]. Verify the figures in the datasheet and acceptance test of the actual instrument. Performance is commonly evaluated per ASME B89.4.19 or ISO 10360-10 [Unverified: edition and applicability].

**Environmental effects.** The refractive index of air changes the optical path length. As rough rules of thumb, 1 °C of unmodeled temperature change is about 1 ppm of range, and 1 hPa of pressure is about 0.27 ppm [Unverified: approximate]. At 10 m, a 1 °C error is about 10 µm. Trackers use a weather station input or manual entry for compensation. Keep the beam path away from heat sources, drafts, and gradients.

**Related instruments.**

| Instrument | Measures | Typical strength | Typical limitation |
| --- | --- | --- | --- |
| Laser tracker with SMR | 3D point | Best accuracy over several meters, large volume | One point at a time, line of sight needed |
| Tracker with 6DoF probe or target | Full pose (position and orientation) | Direct tool orientation, dynamic tracking | Heavier target, narrower acceptance angle [Unverified: model specific] |
| Laser tracker with handheld scanner or probe | Surface and feature geometry | Feature inspection in place | Added uncertainty from the probe |
| Portable articulated-arm CMM | 3D points on tools and fixtures | Contact probing near the robot | Short reach |
| Photogrammetry or camera-based optical tracking | Multiple targets at once | Fast multi-point capture, dynamic | Lower accuracy than trackers over long ranges [Unverified: varies] |
| Laser radar | Non-contact 3D surface points | No reflector needed | Slower, setup specific |
| Touch probe, ballbar, or dial indicator | Local deviation | Low cost, simple | Limited volume and degrees of freedom |

### Measurement Setup

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 360" role="img" font-family="sans-serif" font-size="14">
<title>Laser Tracker Measuring a Robot-Mounted SMR (svg_diagram)</title>
<text x="320" y="24" text-anchor="middle" fill="currentColor" font-size="16" font-weight="bold">Laser Tracker Measuring a Robot-Mounted SMR (svg_diagram)</text>
<rect x="55" y="170" width="70" height="60" fill="none" stroke="currentColor" stroke-width="2" />
<circle cx="90" cy="150" r="16" fill="none" stroke="currentColor" stroke-width="2" />
<line x1="90" y1="230" x2="90" y2="300" stroke="currentColor" stroke-width="2" />
<line x1="55" y1="300" x2="125" y2="300" stroke="currentColor" stroke-width="2" />
<text x="90" y="326" text-anchor="middle" fill="currentColor">Laser tracker, frame {L}</text>
<rect x="470" y="276" width="100" height="24" fill="none" stroke="currentColor" stroke-width="2" />
<line x1="520" y1="276" x2="520" y2="200" stroke="currentColor" stroke-width="6" />
<circle cx="520" cy="200" r="8" fill="none" stroke="currentColor" stroke-width="2" />
<line x1="520" y1="200" x2="436" y2="136" stroke="currentColor" stroke-width="6" />
<rect x="418" y="124" width="24" height="12" fill="none" stroke="currentColor" stroke-width="2" />
<circle cx="404" cy="130" r="7" fill="none" stroke="currentColor" stroke-width="2" />
<line x1="106" y1="150" x2="397" y2="130" stroke="currentColor" stroke-width="1" stroke-dasharray="6 4" />
<text x="250" y="118" text-anchor="middle" fill="currentColor">Laser beam: range, azimuth, elevation</text>
<text x="404" y="106" text-anchor="middle" fill="currentColor">SMR</text>
<text x="470" y="112" text-anchor="start" fill="currentColor">Flange {F}</text>
<text x="520" y="320" text-anchor="middle" fill="currentColor">Robot base, frame {B}</text>
<line x1="130" y1="296" x2="468" y2="290" stroke="currentColor" stroke-width="1" stroke-dasharray="3 3" />
<text x="300" y="282" text-anchor="middle" fill="currentColor">Registration transform from {L} to {B}</text>
<text x="320" y="350" text-anchor="middle" fill="currentColor" font-size="12">SMR = spherically mounted retroreflector. The beam path must stay unobstructed in every pose.</text>
</svg>

**Preconditions for any tracker campaign**

1. **Instrument readiness.** Warm up the tracker for the vendor-recommended time (commonly 20 to 30 minutes [Unverified: model specific]). Run the manufacturer's compensation or health checks, and compare the result against a known length artifact (scale bar) when accuracy matters.
2. **Stable mounting.** Place the tracker on a rigid stand or floor-mounted base, away from robot-induced vibration, forklift traffic, and sunlight. A stand that moves between measurements invalidates the registration.
3. **Environmental control.** Let the cell reach thermal equilibrium. Enter air temperature, pressure, and humidity in the tracker software.
4. **Robot warm-up.** Run a representative program until joint temperatures settle. Joint friction and link temperature change robot behavior, and calibration done on a cold arm can be wrong for hot operation.
5. **Representative load.** Fit the real tool or an equivalent mass. Joint deflection depends on payload, so a calibration made with an empty flange may not hold under load.
6. **Line of sight.** Plan the tracker location so the beam stays unobstructed across the planned poses, including the SMR's orientation limits (the SMR only reflects beams inside its acceptance angle).
7. **Distance.** Mid-range distances typically give the best compromise between angular error and visibility [Inference: depends on the instrument and workspace]. Move the tracker or use multiple stations for very large workspaces.
8. **Rigid SMR mounting.** Use a magnetic nest or a purpose-made adapter. A wobbling or flexible mount directly adds to the error budget.
9. **Static sampling.** Stop the robot, wait for vibration to decay, then average the tracker readings over a fixed window (for example 1 to 2 seconds [Inference: choose per vibration level]). Continuous (dynamic) measurement adds time-synchronization and latency issues.
10. **Reduced-speed safe mode.** Run test motions in a manual, reduced-speed mode with the area cleared.

**Registering the SMR to the flange.** Mount the SMR so its center lies at a stable, ideally known, location relative to {F}. Its location in {F} is unknown at first and is itself identified, as shown in the tool frame section.

### Mathematics of Registration

**Rigid transform between two point sets.** Given $n \geq 3$ non-collinear corresponding points $a_i$ in one frame and $b_i$ in another, find the rotation $R$ and translation $t$ minimizing

$$\sum_{i=1}^{n}\lVert R\,a_i + t - b_i\rVert^2$$

The closed-form SVD (Kabsch, also called the orthogonal Procrustes solution) is:

1. Compute centroids $\bar a$ and $\bar b$, and the cross-covariance $H = \sum_i (a_i-\bar a)(b_i-\bar b)^{T}$.
2. Take the SVD $H = U\Sigma V^{T}$.
3. Set $R = V\,\mathrm{diag}\left(1,1,\det(VU^{T})\right)U^{T}$ and $t = \bar b - R\,\bar a$.

The determinant term prevents a reflection from being returned instead of a rotation.

**Quality metrics**

$$\mathrm{FRE} = \sqrt{\frac{1}{n}\sum_{i=1}^{n}\lVert R\,a_i + t - b_i\rVert^2}$$

The **fiducial registration error (FRE)** is the residual at the points used to fit. It is not the error at other locations. The **target registration error (TRE)** at a point away from the fiducials is larger when the points are clustered, and it grows with distance from their centroid. An approximation for isotropic, independent point errors with RMS value $\mathrm{FLE}$ is:

$$\mathrm{TRE}^2 \approx \frac{\mathrm{FLE}^2}{N-2}\left(1 + \frac{1}{3}\sum_{k=1}^{3}\frac{d_k^2}{f_k^2}\right)$$

where $d_k$ is the target's distance from the $k$-th principal axis of the fiducial set and $f_k$ is the RMS distance of the fiducials from that axis [Inference: valid only under the stated noise assumptions]. The practical lessons are to spread the points widely and to place some near the area where accuracy matters.

**Pose composition.** Writing ${}^{X}T_{Y}$ for the pose of frame $Y$ expressed in frame $X$, the tool frame {C} in the base frame is obtained from a 6DoF measurement of a probe or target frame {P}, whose fixed offset to the TCP is ${}^{P}T_{C}$:

$${}^{B}T_{C} = \left({}^{L}T_{B}\right)^{-1}\,{}^{L}T_{P}\,{}^{P}T_{C}$$

The tool frame relative to the flange, using the forward-kinematics pose ${}^{B}T_{F}$ at the measured joint angles, is

$${}^{F}T_{C} = \left({}^{B}T_{F}\right)^{-1}\,{}^{B}T_{C}$$

### Registering the Tracker to the Robot Base

| Method | How | Notes |
| --- | --- | --- |
| Robot-carried SMR | Move the SMR to several well-spread poses. At each, record the tracker point and the SMR position in {B} computed by forward kinematics. Solve the rigid transform. | No fixtures needed, but robot errors enter the registration. Use poses spread across the workspace. |
| Base-mounted reference nests | Measure nests rigidly fixed to the robot base or floor, whose positions in {B} are known from drawings or earlier calibration | Independent of arm errors, but needs known base geometry |
| Joint-axis fitting | Rotate a single joint with the SMR on the arm and fit a circle and plane, giving that axis's position and direction in {L}. Repeat for several axes to locate {B} | Needs several axes. Models axes as ideal rotation about fixed lines [Inference]. |

When registering with robot-carried points, remember that the same arm errors that are being calibrated affect the fit. This is why a two-stage procedure is used for full kinematic calibration, in which the registration and the kinematic parameters are solved together (see the kinematic calibration section).

### Tool Frame Calibration with a Tracker

**Position of the SMR in the flange frame.** Mount the SMR on the tool. The unknown $s$ is the SMR center in {F}. At pose $i$, flange orientation $R_i$ and origin $p_i$ (both in {B}) come from forward kinematics, and the tracker measures $m_i$ in {L}:

$$m_i = {}^{L}R_{B}\left(R_i\,s + p_i\right) + {}^{L}t_{B}$$

The registration is unknown too, but distances are invariant to it. For any pair of poses:

$$\lVert m_i - m_j\rVert = \lVert (p_i - p_j) + (R_i - R_j)\,s\rVert$$

This is a nonlinear least-squares problem in only the three components of $s$. Gauss-Newton iteration converges quickly from a rough CAD starting value. After $s$ is known, the registration follows from the rigid-transform fit of $R_i s + p_i$ against $m_i$.

**Observability.** The term $(R_i-R_j)\,s$ vanishes along the common rotation axis of the relative rotations. If all poses differ by rotation about one axis, the component of $s$ along that axis cannot be found. Use rotations about at least two non-parallel axes, as in the TCP pivot methods.

**From SMR position to TCP.** The SMR center is rarely at the working point. A tooling-ball nest near the tip has a known offset $d$ (in tool axes) from the TCP. With tool axes aligned to the flange axes:

$$t_{TCP} = s - d$$

If the tool axes are rotated relative to {F}, express $d$ in {F} first, or use the orientation methods below.

**Tool orientation.**

- **6DoF probe or target:** the tracker measures the target pose directly. Compute ${}^{F}T_{C}$ with the composition equation above.
- **Three or more SMR nests:** define the tool axes from three non-collinear points. Normalize $z$ from the first two, project the third for $x$, and set $y = z\times x$.
- **Two-station directions:** measure the SMR at the tool origin point, then after moving along the tool axis with constant flange orientation. This gives the axis direction.

**Order of operations.** Arm geometry errors get absorbed into $s$ if the robot has not been kinematically calibrated. A tool frame calibrated on an uncalibrated arm is valid mainly in the region where it was measured. For large-workspace accuracy, calibrate the arm first and the tool second.

### Work Object (User Frame) Calibration

A fixture or part datum frame is built from measured features using the plane-line-point (3-2-1) method:

1. **Primary plane:** measure at least three points, spread widely, and fit a plane. Its normal defines $z$.
2. **Secondary line:** measure at least two points along an edge. Project the line direction onto the plane, which defines $x$.
3. **Tertiary point:** measure one point on a third feature. Project it onto the plane to place the origin.
4. Set $y = z \times x$, and form $R = [x\ y\ z]$.

The result is expressed in {L}. Convert it to {B} using the registration, then enter it as the work object or user frame. Repeat the measurement after fixture clamping, because clamping can distort the datum features.

### Robot Kinematic Calibration

**Model.** The nominal forward kinematics $p_{nom}(q, \phi_0)$ uses nominal geometric parameters $\phi_0$ (for example Denavit-Hartenberg or modified DH parameters, or a product-of-exponentials model). The real robot has parameters $\phi = \phi_0 + \Delta\phi$. The measured position error, linearized, is:

$$\Delta p = p_{meas} - p_{nom}(q,\phi_0) \approx J_\phi\,\Delta\phi$$

$J_\phi$ is the **identification Jacobian**, the derivative of the end-effector position with respect to the parameters. Stacking $n$ poses gives $3n$ equations. The regularized Levenberg-Marquardt update is:

$$\Delta\phi = \left(J_\phi^{T}J_\phi + \lambda I\right)^{-1}J_\phi^{T}\,e$$

where $e$ is the stack of measured-minus-predicted positions. Iterate until the update is negligible.

**Parameters to identify.** Joint zero offsets usually dominate, followed by link lengths and axis misalignments. The base transform ${}^{L}T_{B}$ and the SMR offset $s$ are solved at the same time. Some parameters are redundant (for example, collinear joint offsets) and make the Jacobian rank deficient. Use a model without redundancy, merge or fix parameters, or rely on the regularization.

**Non-geometric effects.** Gravity and payload deflect the joints. A common model for joint $i$ with stiffness $k_i$ and gravity torque $\tau_i(q)$ is:

$$\delta q_i = \frac{\tau_i(q)}{k_i}$$

This adds one stiffness parameter per joint. Thermal growth, gear transmission errors, and backlash are further sources. For a link of length $L$ and expansion coefficient $\alpha_T$, thermal growth is $\Delta L = \alpha_T L\,\Delta T$. Aluminum is around $23\times10^{-6}$ per kelvin, so a 1 m aluminum arm section warmed by 10 K grows about 0.23 mm.

**Pose selection.**

| Guideline | Reason |
| --- | --- |
| Use many poses spread over the whole working volume, with a wide range of orientations | Needed to make the parameters observable and to avoid fitting only one region |
| Keep each joint exercised over a wide range | Joint offset and compliance errors need variation of the joint angle |
| Avoid singularities and joint limits | Ill-conditioning and safety |
| Keep the data count several times the parameter count | Redundancy and noise averaging (practical campaigns often use tens to a few hundred poses [Unverified: varies by robot and goal]) |
| Include poses at the load and orientation used in production | Compliance is configuration and load dependent |
| Reserve a separate set of poses for validation | Prevents over-fitting |

**Observability metrics.** Examine the singular values $\sigma_k$ of the column-scaled Jacobian. A large condition number means some parameter combinations are poorly determined. One commonly cited index (Borm and Menq) for $m$ poses and $L$ parameters is:

$$O_1 = \frac{\left(\sigma_1\sigma_2\cdots\sigma_L\right)^{1/L}}{\sqrt{m}}$$

Because parameters have different units (radians and millimeters), scale the columns before judging conditioning. Pose sets can be optimized to maximize such an index [Inference: the choice of index affects results].

**Parameter covariance.** With independent measurement noise $\sigma$, the parameter covariance is approximately $\sigma^2\left(J_\phi^{T}J_\phi\right)^{-1}$ [Inference: real data also contains model error].

**Applying the results.** Controllers typically do not let users edit internal kinematic parameters directly. Options are vendor calibration packages that load a calibrated kinematic model (ABB AbsoluteAccuracy is one example), controller-supported compensation tables, or off-line compensation of programmed poses. Availability and procedure are vendor, model, and version specific [Unverified]. Without such an option, calibration results can still be used to correct tool and work object frames, or to correct targets at program generation time.

### Calibration Workflow

```mermaid
flowchart TD
    A["Define accuracy requirement and region of interest"] --> B["Select instrument with at least 4 times better uncertainty"]
    B --> C["Set up tracker, warm up, verify against a length artifact"]
    C --> D["Mount SMR rigidly, install real payload, warm up robot"]
    D --> E["Register tracker to robot base"]
    E --> F{"Kinematic calibration needed?"}
    F -- "Yes" --> G["Measure many poses and identify parameters"]
    F -- "No" --> H["Calibrate tool frame from SMR or 6DoF target"]
    G --> I["Apply parameters or compensation"]
    I --> H
    H --> J["Calibrate work objects from fixture features"]
    J --> K["Validate on independent poses and ISO 9283 test"]
    K --> L{"Within acceptance limits?"}
    L -- "No" --> M["Check mounting, registration spread, thermal drift, model"]
    M --> E
    L -- "Yes" --> N["Store frames and records, schedule re-verification"]
```

### Performance Testing with a Tracker (ISO 9283)

ISO 9283 defines tests for pose accuracy and repeatability of industrial manipulators. A tracker is a standard measuring instrument for these. Test cube locations, loads, speeds, and cycle counts follow the standard's rules, and the exact edition should be consulted [Unverified: details depend on edition].

For $n$ repeated visits to one commanded pose $c$ (the standard uses 30 cycles) with measured points $M_j$ and mean $\bar M$:

$$AP_P = \lVert \bar M - c\rVert$$



$$l_j = \lVert M_j - \bar M\rVert,\qquad \bar l = \frac{1}{n}\sum_j l_j,\qquad S_l = \sqrt{\frac{\sum_j (l_j-\bar l)^2}{n-1}},\qquad RP_l = \bar l + 3\,S_l$$

$AP_P$ is the pose position accuracy and $RP_l$ is the position repeatability. Commissioning acceptance often compares them against the robot data sheet and the process need. Measure under controlled load and speed, and record the tracker uncertainty alongside the result.

### Error Budget

| Source | Effect | Mitigation |
| --- | --- | --- |
| Tracker angular and range uncertainty | Random and range-dependent error | Shorter range, averaging, tracker verification |
| Refractive index (temperature, pressure) | Range-proportional error | Weather station input, stable environment |
| SMR centering and sphericity | Micrometer-class error, grows if the SMR is worn or dirty | Use a certified SMR, clean it, handle with care |
| SMR nest or mount stiffness | Pose-dependent shift | Rigid mount, check by re-seating |
| Tracker stand movement | Drift between points | Rigid stand, check a reference point at intervals |
| Beam breaks and re-acquisition | Lost data, possible bias after re-acquisition | Plan paths, re-measure a reference point after any break |
| Robot vibration at the sampling instant | Noisy readings | Wait for settling, average over a window |
| Robot repeatability | Limits the achievable accuracy after calibration | Judge against the repeatability value |
| Thermal drift of robot and tool | Time-varying error | Warm-up, repeat check over time |
| Model error (unmodeled compliance, backlash) | Residual after calibration | Add model terms, validate on independent poses |
| Registration (FRE versus TRE) | Hidden error away from the fiducials | Spread points widely, use many of them |

For independent sources, the combined standard uncertainty is

$$u_c = \sqrt{\sum_i u_i^2}$$

and the expanded uncertainty is $U = k\,u_c$ with $k = 2$ for roughly 95 percent coverage under a normal assumption [Inference: independence and normality are approximations]. A common guideline is a test accuracy ratio of about 4:1, so the measurement uncertainty is at most about a quarter of the tolerance verified [Unverified as a universal requirement].

### Implementation

**Core routines (Python, NumPy)**

```python
import numpy as np

ARCSEC = np.pi / (180.0 * 3600.0)

def spherical_to_cartesian(r, az_deg, el_deg):
    """Tracker range, azimuth, elevation to Cartesian (convention varies by vendor)."""
    az, el = np.radians(az_deg), np.radians(el_deg)
    return np.array([r*np.cos(el)*np.cos(az), r*np.cos(el)*np.sin(az), r*np.sin(el)])

def angular_lateral_error_um(range_m, angle_arcsec):
    """Lateral error (micrometers) from an angular error at a given range."""
    return range_m * 1e6 * angle_arcsec * ARCSEC

def rigid_transform(A, B):
    """Kabsch/SVD fit B ~ R A + t. Returns R, t, FRE, per-point residuals."""
    A = np.asarray(A, float); B = np.asarray(B, float)
    ca, cb = A.mean(axis=0), B.mean(axis=0)
    H = (A - ca).T @ (B - cb)
    U, S, Vt = np.linalg.svd(H)
    d = np.sign(np.linalg.det(Vt.T @ U.T))
    R = Vt.T @ np.diag([1.0, 1.0, d]) @ U.T
    t = cb - R @ ca
    res = np.linalg.norm((R @ A.T).T + t - B, axis=1)
    return R, t, float(np.sqrt((res**2).mean())), res

def rot_axis_angle(axis, theta):
    """Rodrigues rotation matrix."""
    a = np.asarray(axis, float); a = a/np.linalg.norm(a)
    K = np.array([[0,-a[2],a[1]],[a[2],0,-a[0]],[-a[1],a[0],0]])
    return np.eye(3) + np.sin(theta)*K + (1-np.cos(theta))*(K@K)

def fit_smr_offset(R, p, m, s0, iters=30):
    """
    SMR center s in the flange frame, independent of the tracker registration.
    R: (n,3,3) flange orientations in base frame, p: (n,3) flange origins in base frame,
    m: (n,3) tracker points. Uses pairwise-distance Gauss-Newton.
    Returns s and the condition number of the final Jacobian.
    """
    R = np.asarray(R, float); p = np.asarray(p, float); m = np.asarray(m, float)
    s = np.asarray(s0, float).copy()
    n = len(R); pairs = [(i, j) for i in range(n) for j in range(i+1, n)]
    for _ in range(iters):
        f = np.zeros(len(pairs)); J = np.zeros((len(pairs), 3))
        for k, (i, j) in enumerate(pairs):
            d = (p[i]-p[j]) + (R[i]-R[j]) @ s
            nd = np.linalg.norm(d)
            f[k] = nd - np.linalg.norm(m[i]-m[j])
            J[k] = d @ (R[i]-R[j]) / nd
        step, *_ = np.linalg.lstsq(J, f, rcond=None)
        s -= step
        if np.linalg.norm(step) < 1e-12:
            break
    return s, np.linalg.cond(J)

def calibrate_kinematics(fk, q, meas, phi0, iters=50, lam=1e-6, h=1e-7):
    """
    Levenberg-Marquardt identification with a numerical Jacobian.
    fk(q_i, phi) -> predicted position, q: poses, meas: measured positions in the base frame.
    Returns parameters, per-pose residual norms, and the Jacobian condition number.
    """
    phi = np.asarray(phi0, float).copy()
    meas = np.asarray(meas, float)
    for _ in range(iters):
        pred = np.array([fk(qi, phi) for qi in q])
        e = (meas - pred).ravel()
        J = np.zeros((e.size, phi.size))
        for k in range(phi.size):
            dp = np.zeros_like(phi); dp[k] = h
            predk = np.array([fk(qi, phi + dp) for qi in q])
            J[:, k] = ((predk - pred) / h).ravel()
        dphi = np.linalg.solve(J.T @ J + lam*np.eye(phi.size), J.T @ e)
        phi += dphi
        if np.linalg.norm(dphi) < 1e-12:
            break
    pred = np.array([fk(qi, phi) for qi in q])
    resid = np.linalg.norm(meas - pred, axis=1)
    return phi, resid, np.linalg.cond(J)

def iso9283_ap_rp(measured, commanded):
    """Pose position accuracy AP and repeatability RP_l from repeated visits."""
    M = np.asarray(measured, float); c = np.asarray(commanded, float)
    mean = M.mean(axis=0)
    ap = float(np.linalg.norm(mean - c))
    l = np.linalg.norm(M - mean, axis=1)
    rp = float(l.mean() + 3.0*l.std(ddof=1))
    return ap, rp

def frame_from_321(plane_pts, line_pts, point):
    """Work-object frame from a plane (>=3 pts), a line (2 pts), and a point."""
    P = np.asarray(plane_pts, float); c = P.mean(axis=0)
    _, _, Vt = np.linalg.svd(P - c)
    z = Vt[2]
    L = np.asarray(line_pts, float)
    dl = L[-1] - L[0]
    x = dl - (dl @ z)*z; x /= np.linalg.norm(x)
    y = np.cross(z, x)
    origin = np.asarray(point, float)
    origin = origin - ((origin - c) @ z)*z
    return np.column_stack((x, y, z)), origin
```

### Worked Example

**Example**

The script below runs five checks with synthetic data: lateral error versus range, tracker-to-base registration, SMR offset identification (including a degenerate pose set), kinematic calibration of a planar two-link arm, and an ISO 9283-style accuracy and repeatability evaluation. Positions are in millimeters. Random noise uses fixed seeds.

```python
# 1. Angular error to lateral error, and a spherical-to-Cartesian conversion
print("lateral_um_2_5_10m:", [round(angular_lateral_error_um(r, 1.0), 1) for r in (2, 5, 10)])
print("xyz_mm:", np.round(spherical_to_cartesian(5.0, 30.0, 20.0), 4).tolist())

# 2. Registration of 5 fiducials (robot base frame -> tracker frame) with small noise
base = np.array([[0,0,0],[400,0,0],[0,300,0],[0,0,200],[400,300,100]], float)
Rtrue = rot_axis_angle([0,0,1], np.radians(25)) @ rot_axis_angle([1,0,0], np.radians(10))
ttrue = np.array([1500., -800., 300.])
pert = np.array([[0.02,-0.01,0.01],[-0.015,0.02,-0.01],[0.01,0.01,0.02],
                 [-0.02,-0.01,-0.015],[0.005,-0.02,0.01]])
trk = (Rtrue @ base.T).T + ttrue + pert
R, t, fre, res = rigid_transform(base, trk)
print("FRE_mm, residuals:", round(fre, 4), np.round(res, 4).tolist())
print("t_mm, rot_err_deg:", np.round(t, 3).tolist(),
      round(float(np.degrees(np.arccos((np.trace(R.T @ Rtrue) - 1) / 2))), 5))

# 3. SMR offset in the flange frame from 6 poses (noise-free), then a degenerate set
s_true = np.array([50., -30., 120.])
Rs = [np.eye(3), rot_axis_angle([1,0,0], np.radians(40)), rot_axis_angle([0,1,0], np.radians(-35)),
      rot_axis_angle([1,1,0], np.radians(50)), rot_axis_angle([0,1,1], np.radians(-45)),
      rot_axis_angle([1,0,1], np.radians(60))]
ps = np.array([[600,0,500],[650,100,450],[550,-150,520],[700,200,400],[500,250,550],[620,-200,480]], float)
ms = np.array([Rtrue @ (Ri @ s_true + pi) + ttrue for Ri, pi in zip(Rs, ps)])
s_est, cond = fit_smr_offset(Rs, ps, ms, [0, 0, 100])
print("smr_offset, cond:", np.round(s_est, 6).tolist(), round(float(cond), 2))
Q = np.array([Ri @ s_est + pi for Ri, pi in zip(Rs, ps)])
R3, t3, fre3, _ = rigid_transform(Q, ms)
print("FRE_after, t_mm:", round(fre3, 8), np.round(t3, 4).tolist())

Rz_only = [rot_axis_angle([0,0,1], np.radians(a)) for a in (0, 30, 60, 90, 120, 150)]
ms2 = np.array([Rtrue @ (Ri @ s_true + pi) + ttrue for Ri, pi in zip(Rz_only, ps)])
s2, c2 = fit_smr_offset(Rz_only, ps, ms2, [0, 0, 100])
print("z_axis_only:", np.round(s2, 3).tolist(), "%.3e" % c2)

# 4. Kinematic calibration of a planar 2R arm: joint offsets d1, d2 (rad), length errors dL1, dL2 (mm)
L1n, L2n = 500.0, 400.0
def fk(q, phi):
    d1, d2, dL1, dL2 = phi
    a = q[0] + d1; b = q[0] + q[1] + d1 + d2
    return np.array([(L1n+dL1)*np.cos(a) + (L2n+dL2)*np.cos(b),
                     (L1n+dL1)*np.sin(a) + (L2n+dL2)*np.sin(b)])
phi_true = np.array([0.002, -0.0015, 0.30, -0.20])
rng = np.random.default_rng(0)
qs = np.array([[q1, q2] for q1 in np.radians([-60,-30,0,30,60,90]) for q2 in np.radians([30,70,110])])
meas = np.array([fk(q, phi_true) for q in qs]) + rng.normal(0, 0.02, (len(qs), 2))
before = np.linalg.norm(meas - np.array([fk(q, np.zeros(4)) for q in qs]), axis=1)
phi, resid, cond4 = calibrate_kinematics(fk, qs, meas, np.zeros(4))
print("phi, n_poses:", np.round(phi, 6).tolist(), len(qs))
print("rms_before, max_before, rms_after, max_after, cond:",
      round(float(np.sqrt((before**2).mean())), 4), round(float(before.max()), 4),
      round(float(np.sqrt((resid**2).mean())), 4), round(float(resid.max()), 4), round(float(cond4), 1))
qv = np.array([[np.radians(-45), np.radians(50)], [np.radians(15), np.radians(95)],
               [np.radians(75), np.radians(40)], [np.radians(-10), np.radians(120)]])
tv = np.array([fk(q, phi_true) for q in qv])
ev_b = np.linalg.norm(tv - np.array([fk(q, np.zeros(4)) for q in qv]), axis=1)
ev_a = np.linalg.norm(tv - np.array([fk(q, phi) for q in qv]), axis=1)
print("validation_before, validation_after:", np.round(ev_b, 4).tolist(), np.round(ev_a, 4).tolist())

# 5. ISO 9283-style accuracy and repeatability for 30 visits to one pose
rng = np.random.default_rng(1)
cmd = np.array([500., 200., 300.])
M = cmd + np.array([0.20, -0.10, 0.15]) + rng.normal(0, 0.03, (30, 3))
ap, rp = iso9283_ap_rp(M, cmd)
print("AP_mm, RP_mm:", round(ap, 4), round(rp, 4))
```

**Output**

Up to print formatting, and noting that values from the seeded random generators can differ slightly across NumPy versions:

```plaintext
lateral_um_2_5_10m: [9.7, 24.2, 48.5]
xyz_mm: [4.069, 2.3492, 1.7101]
FRE_mm, residuals: 0.022 [0.0304, 0.0226, 0.0145, 0.0242, 0.0139]
t_mm, rot_err_deg: [1499.997, -799.997, 299.996] 0.00402
smr_offset, cond: [50.0, -30.0, 120.0] 2.4
FRE_after, t_mm: 0.0 [1500.0, -800.0, 300.0]
z_axis_only: [50.0, -30.0, 100.0] inf
phi, n_poses: [0.002, -0.001485, 0.301196, -0.199079] 18
rms_before, max_before, rms_after, max_after, cond: 0.9189 1.1038 0.0212 0.0465 1677.6
validation_before, validation_after: [0.976, 0.7926, 1.0253, 0.7617] [0.0056, 0.0051, 0.0058, 0.0051]
AP_mm, RP_mm: 0.2673 0.095
```

**Interpretation**

- **Range scaling.** One arc-second of angular error gives 9.7 µm at 2 m, 24.2 µm at 5 m, and 48.5 µm at 10 m. This is why measurement distance is kept moderate for demanding work.
- **Registration.** With roughly 0.01 to 0.02 mm of simulated noise on each fiducial, the fit recovers the translation within 0.004 mm and the rotation within 0.004°. The reported FRE of 0.022 mm reflects the noise at the fiducials. It does not give the error at a target far from them, which is larger (see the TRE approximation).
- **SMR offset.** The pairwise-distance fit recovers the true flange-frame offset $(50, -30, 120)$ mm exactly from noise-free data, without needing the registration. The registration then follows, with zero residual.
- **Degenerate pose set.** When all rotations are about one axis (here the base $z$ axis), the Jacobian is rank deficient (condition number infinite). The $x$ and $y$ components are recovered, but the $z$ component stays at its starting guess of 100 mm instead of the true 120 mm. The result looks plausible but is wrong, which is why rotations about at least two non-parallel axes are needed and why the condition number should be checked.
- **Kinematic calibration.** From 18 poses with 0.02 mm simulated noise per axis, the planar arm's joint offsets and length errors are recovered closely (true $\phi = [0.002, -0.0015, 0.30, -0.20]$). The RMS position error falls from 0.92 mm to 0.021 mm, which is at the noise level.
- **Validation.** On four poses not used in the fit, the error against the true robot falls from 0.76 to 1.03 mm to about 0.005 to 0.006 mm. Validation on independent poses is the check that the model generalizes. Fitting error alone can hide over-fitting.
- **Conditioning.** The Jacobian condition number of 1677.6 mixes radians and millimeters. Scale columns before interpreting it as a measure of observability.
- **ISO 9283-style metrics.** The simulated bias of about 0.27 mm shows up as the pose accuracy, $AP = 0.2673$ mm, and the scatter gives $RP = 0.095$ mm. A calibration can reduce $AP$ by removing the bias, but it leaves $RP$ essentially unchanged.

### Validation and Acceptance

| Check | Method | What it shows |
| --- | --- | --- |
| Independent pose validation | Measure poses not used in the calibration and compare with the corrected model | Generalization of the calibration |
| Residual statistics | Report mean, RMS, maximum, and 95th percentile of the position error | The distribution of error, not only the average |
| ISO 9283 accuracy and repeatability | 30-cycle tests at defined test poses | Comparison with the data sheet and standard practice |
| Tool frame reorientation | Rotate about the TCP at a fixed point and watch the tracker for drift | Tool frame position correctness |
| Tool axis check | Move along the tool axis and fit a line to the tracker points | Axis direction error |
| Work object check | Touch up several fixture points with the robot and compare against the tracker | Frame placement across the fixture |
| Repeat after thermal soak | Re-run a subset after a warm-up period | Drift with temperature |
| Re-seat test | Remove and re-mount the SMR or tool, then repeat | Mounting repeatability |
| Process-level test | Run the real process on a test piece | Practical effect on the application |

Acceptance criteria should be derived from the process. For example, the maximum residual may be required to stay within a quarter of the process tolerance, with expanded measurement uncertainty reported alongside. Record the instrument ID, calibration date, environmental readings, and software versions.

```json
{
  "campaign_id": "CELL_02_CAL",
  "date": "YYYY-MM-DD",
  "instrument": "laser_tracker_01",
  "instrument_check": "length artifact verified",
  "environment": {"temperature_c": 21.0, "pressure_hpa": 1013, "humidity_pct": 45},
  "robot_state": "warmed up, production payload mounted",
  "registration_fre_mm": 0.022,
  "tool_frame_residual_mm": 0.03,
  "kinematic_calibration": {"poses": 120, "rms_before_mm": 0.92, "rms_after_mm": 0.06},
  "validation_poses": 30,
  "validation_max_error_mm": 0.12,
  "iso9283": {"AP_mm": 0.27, "RP_mm": 0.095},
  "result": "pass",
  "next_check": "scheduled interval or after crash"
}
```

### Safety Considerations

- **Laser safety.** Trackers commonly use Class 2 or similar low-power visible lasers, but classification is model specific [Unverified]. Check the label and follow IEC 60825-1 and the site rules. Do not look into the beam path or into the retroreflector.
- **Robot motion.** Calibration poses are unusual and often near the edge of the workspace. Run in a reduced-speed manual mode, with the area cleared and an enabling device in hand. Check reach and collision clearance before each new pose.
- **Equipment in the cell.** Tracker stands, tripods, and cables near the robot are collision hazards. Mark their positions and keep them outside the robot's reach where possible.
- **SMR and nest retention.** A magnetic nest holding an SMR can detach under acceleration and become a projectile. Use secure mounts and moderate speeds, and do not exceed the SMR mount's rated acceleration.
- **Cable management.** Cables to a 6DoF target or SMR assembly can snag during wrist motions. Check the allowed joint rotation and cable slack.
- **Safety functions.** If the corrected tool frame or kinematic data feeds safety-rated speed or position monitoring, repeat the safety configuration verification after changing it. Behavior is controller specific, so consult the vendor safety manual.

### Common Pitfalls

| Symptom | Likely cause | Action |
| --- | --- | --- |
| Residuals look small but the robot is wrong elsewhere | Over-fitting, or fiducials clustered in one region (FRE misleading) | Spread points, add more poses, validate on independent poses |
| Tool offset component along one axis is wrong | Rotations about a single axis, so that component is unobservable | Add rotations about at least two non-parallel axes, check conditioning |
| Registration drifts between sessions | Tracker stand moved, or thermal gradient | Rigid stand, check a reference point regularly |
| Noisy or biased readings | Robot not settled, dirty or damaged SMR, weak beam return | Wait, average, clean or replace the SMR, check the beam |
| Results differ after re-seating the SMR | Loose or flexible nest | Use a rigid mount, characterize re-seat repeatability |
| Calibration good when cold, poor after production | Thermal drift of the arm | Calibrate at working temperature, add thermal checks |
| Good in the empty-flange state, poor with the real tool | Load-dependent compliance | Calibrate with the production payload |
| Large errors after a beam break | Re-acquisition bias or tracker disturbance | Re-measure a reference point, repeat the affected points |
| Kinematic fit unstable | Redundant parameters, weak pose set | Remove redundant parameters, regularize, improve pose diversity |
| Tool calibration good only in one area | Arm errors absorbed in the tool offset | Calibrate the arm first, or restrict use to the measured region |
| Parameters physically implausible | Model or scaling problem | Scale parameters, bound them, check frame conventions |
| Corrections not applied correctly on the controller | Different angle or unit conventions | Convert explicitly, verify by re-measurement |

### Best Practices

- Choose an instrument whose uncertainty is a small fraction (about one quarter or less) of the tolerance to be verified, and record its uncertainty with the results.
- Verify the tracker with a length artifact or manufacturer check before relying on it, and keep the environment stable.
- Mount the SMR rigidly, and treat the SMR location in the flange frame as an unknown to be identified.
- Spread the poses across the workspace and use varied orientations. Avoid singularities.
- Calibrate in order: instrument verification, registration, kinematic calibration if needed, tool frame, work objects, validation.
- Perform measurements at working temperature and with the production payload.
- Report both fit residuals and independent-pose validation results, and use the validation as the pass criterion.
- Check conditioning and observability before trusting any identified parameter.
- Back up controller data before and after applying any correction.
- Re-verify after collisions, mechanical repairs, joint or gearbox replacement, and at planned intervals.
- Document the method, date, instrument, environment, and results so later checks can detect change.

**Key Points**

- A laser tracker measures SMR position through range, azimuth, and elevation, and its angular error grows with distance as $u_{lat}=r\,\sigma_\theta$.
- A tracker-to-base registration is a rigid transform solved with the SVD method, and FRE understates the error away from the fiducials (TRE).
- The SMR offset in the flange frame can be solved from pairwise distances without knowing the registration, but only if rotations about at least two non-parallel axes are used.
- Kinematic calibration identifies geometric (and optionally compliance) parameters from many measured poses by regularized least squares. It improves accuracy, not repeatability.
- Validation on independent poses, ISO 9283 tests, and process-level checks decide acceptance, and calibration under realistic load and temperature is needed to hold in production.
- Applying results depends on the controller, and some vendors only allow calibrated kinematic models through supported packages.

**Conclusion**

Tracker-based calibration provides the reference that visual and touch-up methods cannot: micrometer-class, traceable positions across a robot's working volume. A good campaign starts with a verified instrument and a stable setup, uses well-spread poses to register the tracker and identify the tool frame and, when needed, the arm's geometry, and ends with independent validation under production conditions. Checking observability and conditioning, reporting uncertainty, and recording results keep the calibration trustworthy and make later drift visible.

**Related Topics**

- Robot kinematic modeling (Denavit-Hartenberg, modified DH, product of exponentials)
- Joint compliance, thermal, and gear error compensation
- Tool frame calibration methods and verification
- Work object (user frame) and base frame calibration
- ISO 9283 performance testing procedures
- 6DoF probes and dynamic tracking for closed-loop correction
- Hand-eye calibration for camera-guided end-effectors
- Measurement uncertainty evaluation (GUM) and test accuracy ratios
- Multi-station tracker networks and bundle adjustment
- Calibration data management and re-verification scheduling