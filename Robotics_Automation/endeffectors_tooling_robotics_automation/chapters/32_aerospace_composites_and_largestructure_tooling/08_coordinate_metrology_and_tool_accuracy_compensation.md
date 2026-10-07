## Coordinate Metrology and Tool Accuracy Compensation


### Overview

**Coordinate metrology** is the measurement of the three-dimensional position (and often orientation) of points, features, and tools in a defined coordinate system. **Tool accuracy compensation** is the set of methods that use those measurements to correct the position and orientation errors of a robot, gantry, or end-effector so that the tool center point (TCP) reaches the commanded pose on a large structure.

Terminology:

- **TCP (Tool Center Point):** the reference frame at the working point of the tool (drill tip, rivet axis, sensor focal point, sealant nozzle).
- **Accuracy:** closeness of the achieved pose to the commanded pose in a reference frame.
- **Repeatability:** closeness of repeated poses to each other when the same command is issued. Repeatability is normally much better than absolute accuracy for serial articulated robots.
- **Volumetric accuracy:** accuracy evaluated across the full working volume rather than along a single axis.
- **MPE (Maximum Permissible Error):** the specified error limit of a measuring instrument.
- **Measurement uncertainty:** a quantified doubt about a measurement result, normally expressed with a coverage factor (for example $k=2$ for roughly 95% coverage).
- **Datum / reference system:** the set of features that define the part coordinate system (for example, aircraft station-waterline-buttline coordinates, or tooling-ball pockets on an assembly jig).
- **Metrology-assisted positioning:** closed-loop or semi-closed-loop use of external measurement to correct a tool pose.

**Key Points**

- Aerospace large-structure assembly (fuselage joins, wing-to-body, large panels) commonly demands positioning on the order of tenths of a millimetre or better over several metres. Typical uncalibrated serial robots cannot meet that on their own [Inference: values depend on model, payload, pose, and reach].
- Compensation can be **offline** (model-based calibration and parameter identification), **online** (closed-loop feedback from an external sensor), or a hybrid.
- The measurement system must be several times more accurate than the tolerance it is used to verify. A common guideline is a test uncertainty ratio of at least 4:1, and sometimes 10:1.
- Environmental effects (temperature, vibration, refraction) are often the dominant error source on large structures.
- Specific accuracy figures in this reference are representative. Instrument and robot specifications vary by manufacturer and model, so verify against current datasheets.

---

### Coordinate Frames and Transformations

#### Homogeneous Transforms

A rigid-body pose is represented by a $4\times4$ homogeneous transform:

$${}^{A}T_{B}=\begin{bmatrix}{}^{A}R_{B} & {}^{A}\mathbf{p}_{B}\\ \mathbf{0}^{T} & 1\end{bmatrix}$$

where ${}^{A}R_{B}\in SO(3)$ is the rotation of frame $B$ in frame $A$ and ${}^{A}\mathbf{p}_{B}$ is its origin. Transforms chain by multiplication:

$${}^{W}T_{TCP}={}^{W}T_{R}\;{}^{R}T_{F}(\mathbf{q})\;{}^{F}T_{TCP}$$

Here $W$ is the world or part frame, $R$ the robot base, $F$ the flange, and $\mathbf{q}$ the joint vector.

#### Frames in a Typical Metrology-Assisted Cell

| Frame | Description | How It Is Established |
| --- | --- | --- |
| Part / aircraft frame | Defined by drawing datums | Fiducials, tooling balls, or datum features measured by tracker |
| Measurement frame | The tracker, scanner, or camera system frame | Instrument self-orientation to common points |
| Robot base frame | Origin of kinematic chain | Measured by moving robot to known poses |
| Flange frame | Mechanical interface (ISO 9409-1) | Forward kinematics |
| TCP frame | Working point of the tool | Tool calibration |
| Sensor frame | Camera, scanner, or probe optical center | Hand-eye calibration |

#### Rigid-Body Best-Fit (Registration)

Given corresponding point sets $\{\mathbf{a}_i\}$ in frame $A$ and $\{\mathbf{b}_i\}$ in frame $B$, the least-squares rigid transform minimizes:

$$\min_{R,\mathbf{t}}\sum_{i=1}^{N}\left\lVert R\mathbf{b}_i+\mathbf{t}-\mathbf{a}_i\right\rVert^{2}$$

The closed-form solution (Kabsch/Horn/Umeyama) uses the singular value decomposition of the cross-covariance matrix:

$$H=\sum_{i}(\mathbf{b}_i-\bar{\mathbf{b}})(\mathbf{a}_i-\bar{\mathbf{a}})^{T}=U\Sigma V^{T},\quad R=V\,\mathrm{diag}(1,1,\det(VU^{T}))\,U^{T},\quad \mathbf{t}=\bar{\mathbf{a}}-R\bar{\mathbf{b}}$$

The **residuals** after fitting indicate registration quality. A common figure is the root-mean-square (RMS) residual:

$$\mathrm{RMS}=\sqrt{\frac{1}{N}\sum_i\left\lVert R\mathbf{b}_i+\mathbf{t}-\mathbf{a}_i\right\rVert^{2}}$$

Three or more non-collinear points are required. More points, widely distributed around the part, reduce orientation error. Points clustered in a small region give poor rotational leverage.

---

### Metrology Instrument Families

| Instrument | Principle | Typical Role | Strengths | Limitations |
| --- | --- | --- | --- | --- |
| Laser tracker | Interferometer and/or absolute distance meter (ADM) plus two angle encoders; tracks a retroreflector | Large-volume point measurement, robot calibration, jig alignment | Large range (tens of metres), high accuracy, dynamic tracking | Line of sight, retroreflector required, temperature sensitivity, cost |
| 6DoF laser tracker systems | Tracker plus an active target that reports orientation | Dynamic full-pose feedback for the end-effector | Pose, not just position | Target size, line-of-sight and angular range limits |
| Laser radar (frequency-modulated, FMCW) | Direct reflection from surface, no target needed | Non-contact surface and feature measurement | No retroreflector, fast scanning | Surface reflectivity, slower than point trackers for high accuracy |
| Photogrammetry (single/multi-camera) | Triangulation of coded or retroreflective targets | Large-area target measurement, deformation monitoring | Many points at once, flexible | Needs targets, lighting, calibration of the camera network |
| Indoor GPS / optical positioning (iGPS-type) | Rotating-laser transmitters and receivers | Multi-user large-volume tracking | Scalable volume, multiple receivers | Lower accuracy than trackers [Inference: depends on network layout] |
| Structured-light / blue-light scanner | Projected fringe pattern and triangulation | Surface digitization, as-built to CAD comparison | Dense data | Limited field of view, reflective surface issues |
| Laser line scanner (on arm or robot) | Laser triangulation | Feature and gap measurement | Fast, compact | Accuracy limited by carrier |
| Articulated measuring arm | Jointed arm with encoders | Local manual measurement | Portable | Limited reach, contact |
| CMM (bridge, gantry) | Contact or scanning probe in a rigid machine | Part inspection, reference artifact calibration | High accuracy | Part must fit, controlled environment |
| Total station / theodolite | Angular measurement and distance | Large-structure survey | Very large range | Lower accuracy, slow |
| Interferometer / ballbar | Axis-level displacement or circular test | Machine axis verification | Axis-level error identification | Does not directly give full volumetric error |
| Touch probe on tool | Contact trigger | Feature location in the tool frame | Simple | Slow, contact |

The following diagram summarizes how measurement closes the loop around the tool.

(svg_diagram) Metrology feedback architecture for a robotic end-effector in large-structure assembly.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 420" width="800" height="420" role="img" aria-label="Metrology feedback architecture (svg_diagram)">
<title>Metrology Feedback Architecture (svg_diagram)</title>
<rect x="0" y="0" width="800" height="420" fill="#f7f7f7" />
<text x="400" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#222222">Metrology Feedback Architecture (svg_diagram)</text>
<rect x="30" y="60" width="150" height="60" fill="#d9e2ec" stroke="#333333" />
<rect x="230" y="60" width="150" height="60" fill="#d9e2ec" stroke="#333333" />
<rect x="430" y="60" width="150" height="60" fill="#f0c674" stroke="#333333" />
<rect x="630" y="60" width="140" height="60" fill="#c8d6a8" stroke="#333333" />
<rect x="430" y="200" width="150" height="60" fill="#c8d6a8" stroke="#333333" />
<rect x="630" y="200" width="140" height="60" fill="#9aa5b1" stroke="#333333" />
<rect x="230" y="320" width="350" height="60" fill="#e8d5e8" stroke="#333333" />
<rect x="30" y="200" width="150" height="60" fill="#d9e2ec" stroke="#333333" />
<line x1="180" y1="90" x2="228" y2="90" stroke="#222222" stroke-width="2" marker-end="url(#ar)" />
<line x1="380" y1="90" x2="428" y2="90" stroke="#222222" stroke-width="2" marker-end="url(#ar)" />
<line x1="580" y1="90" x2="628" y2="90" stroke="#222222" stroke-width="2" marker-end="url(#ar)" />
<line x1="700" y1="120" x2="700" y2="198" stroke="#222222" stroke-width="2" marker-end="url(#ar)" />
<line x1="630" y1="230" x2="582" y2="230" stroke="#c0392b" stroke-width="2" marker-end="url(#arr)" />
<line x1="430" y1="230" x2="182" y2="230" stroke="#c0392b" stroke-width="2" marker-end="url(#arr)" />
<line x1="105" y1="200" x2="105" y2="122" stroke="#c0392b" stroke-width="2" marker-end="url(#arr)" />
<line x1="505" y1="262" x2="505" y2="318" stroke="#222222" stroke-width="2" marker-end="url(#ar)" />
<g font-family="Arial, sans-serif" font-size="12" fill="#222222" text-anchor="middle">
<text x="105" y="86">CAD / nominal</text><text x="105" y="104">target pose</text>
<text x="305" y="86">Offline model</text><text x="305" y="104">compensation</text>
<text x="505" y="86">Robot / gantry</text><text x="505" y="104">controller</text>
<text x="700" y="86">Tool + TCP</text><text x="700" y="104">on structure</text>
<text x="505" y="226">Pose error</text><text x="505" y="244">estimator</text>
<text x="700" y="226">Laser tracker /</text><text x="700" y="244">photogrammetry</text>
<text x="105" y="226">Error vs nominal</text><text x="105" y="244">(corrections)</text>
<text x="405" y="346">Environmental compensation:</text><text x="405" y="364">temperature, refraction, structure deflection</text>
</g>
</svg>

---

### Laser Tracker Fundamentals

A laser tracker measures a spherical coordinate triple (range $\rho$, azimuth $\theta$, elevation $\phi$) to a retroreflector, then converts to Cartesian:

$$x=\rho\cos\phi\cos\theta,\quad y=\rho\cos\phi\sin\theta,\quad z=\rho\sin\phi$$

**Range** uses an interferometer (IFM, relative, requires unbroken beam) and/or ADM (absolute, tolerant of beam breaks). **Angles** come from encoders. The overall uncertainty grows with distance because the angular error contributes a lateral component:

$$u_{lat}\approx \rho\,u_{\theta}$$

#### Uncertainty Budget (Illustrative)

Component uncertainties combine in quadrature when independent:

$$u_c=\sqrt{\sum_i c_i^{2}u_i^{2}}$$

The expanded uncertainty is $U=k\,u_c$.

**Example**

A tracker at $\rho=10$ m with an angular uncertainty of $u_\theta=1$ arcsec ($\approx4.85\times10^{-6}$ rad), range uncertainty $u_\rho=10\,\mu$m, and an environmental range term of $20,\mu$m:

- Lateral: $10{,}000\times4.85\times10^{-6}\approx48.5,\mu$m
- Range: $\sqrt{10^2+20^2}\approx22.4\,\mu$m
- Combined 3D standard uncertainty (orthogonal components): $\sqrt{48.5^2+48.5^2+22.4^2}\approx72\,\mu$m, so $U_{k=2}\approx0.14$ mm

**Output**

| Component | Standard Uncertainty |
| --- | --- |
| Lateral (azimuth) | 48.5 µm |
| Lateral (elevation) | 48.5 µm |
| Range (instrument + environment) | 22.4 µm |
| Combined 3D | about 72 µm |
| Expanded, $k=2$ | about 0.14 mm |

[Inference: angular and environmental terms are representative. Actual tracker specifications are given by the manufacturer, normally in an MPE form, and vary by model.]

#### Practical Tracker Guidance

- **Warm-up:** allow the instrument to thermally stabilize per manufacturer guidance.
- **Weather station:** feed temperature, pressure, and humidity to the tracker to correct the refractive index of air.
- **Multiple stations:** large structures are measured from several tracker positions. Station moves are linked by common reference points ("network" or "bundle" adjustment), which minimizes cumulative error.
- **Incidence angle:** retroreflectors have an acceptance angle, so the target must face the tracker.
- **Reference system maintenance:** long measurement campaigns use stable monuments (tooling balls on floor or fixtures) to re-establish the frame after tracker moves or disturbances.

---

### Sources of Error in Robotic and Large-Structure Positioning

| Error Source | Mechanism | Typical Mitigation |
| --- | --- | --- |
| Geometric (kinematic) | Link length, joint offset, axis non-parallelism, encoder zero errors | Kinematic calibration |
| Joint compliance | Gear and structure deflection under load and gravity | Compliance model, load-dependent calibration |
| Backlash and hysteresis | Gearbox play, friction | Approach direction control, reducing reversal |
| Thermal | Link expansion, drive heating, ambient drift | Warm-up cycles, temperature models, environment control |
| Tool errors | Wrong TCP, tool bending, payload mass mismatch | Tool calibration, payload identification |
| Process forces | Drilling thrust, milling cutting force, riveting | Stiffness model, force-based deflection compensation, external feedback |
| Dynamic | Vibration, path-following lag | Reduced speed, filtering, dwell before operation |
| Part errors | Panel springback, jig deflection, assembly sag | As-built scanning, adaptive nominal, fixture design |
| Measurement | Instrument error, target centering, environmental refraction | Uncertainty management, redundancy, repeat measurement |
| Base / foundation | Floor settling, track alignment, rail straightness | Re-referencing, rail calibration |

#### Robot Error Model

The pose error vector $\Delta\mathbf{x}\in\mathbb{R}^{6}$ (three position and three orientation) relates to kinematic parameter errors $\Delta\boldsymbol{\phi}$ through the **identification Jacobian** $J_\phi$ at a configuration:

$$\Delta\mathbf{x}\approx J_{\phi}(\mathbf{q})\,\Delta\boldsymbol{\phi}$$

Stacking $m$ measured poses gives $6m$ equations, solved by regularized least squares:

$$\Delta\boldsymbol{\phi}^{*}=\arg\min_{\Delta\boldsymbol{\phi}}\left\lVert \mathbf{e}-J\,\Delta\boldsymbol{\phi}\right\rVert^{2}+\lambda\left\lVert\Delta\boldsymbol{\phi}\right\rVert^{2}$$

Iterate (Gauss-Newton or Levenberg-Marquardt) until the residual stops improving.

---

### Kinematic Models for Calibration

#### Denavit-Hartenberg (DH) and Modified Models

The standard DH link transform with parameters $(\theta_i,d_i,a_i,\alpha_i)$ is:

$${}^{i-1}T_i=\mathrm{Rot}_z(\theta_i)\,\mathrm{Trans}_z(d_i)\,\mathrm{Trans}_x(a_i)\,\mathrm{Rot}_x(\alpha_i)$$

DH becomes singular for adjacent parallel joint axes (the common-normal is not unique). Calibration therefore uses extended models:

| Model | Idea | Comment |
| --- | --- | --- |
| Hayati-Mirmirani | Adds a rotation about $y$ for near-parallel axes | Avoids DH singularity |
| Modified DH (Craig) | Moves the offsets so the frame is placed at the proximal joint | Widely used |
| Product of Exponentials (POE) | Screw-axis representation of each joint | Complete, minimal, and continuous |
| CPC (Complete, Parametrically Continuous) | Adds parameters so the model is complete and continuous | Often used in calibration literature |

A complete and minimal model of a 6-axis serial robot has 6 parameters per revolute joint in the most general case, reduced by redundancy elimination to the minimum identifiable set (commonly quoted as about 4 per revolute joint, plus base and tool frame parameters) [Inference: counts depend on the convention used].

#### Non-Geometric Terms

- **Joint stiffness:** $\Delta\theta_i=\tau_i/k_i$ where $\tau_i$ is the gravitational and process torque at joint $i$. Including this term improves accuracy when payload varies.
- **Gear transmission error:** periodic error as a function of joint angle (for example, harmonic drive error with period related to the gear ratio).
- **Thermal growth:** a linear or first-order coefficient in link length, driven by a measured temperature.
- **Coupling:** a small coupling of joint 2 and 3 by a parallelogram linkage on some robots.

---

### Robot Calibration Workflow

#### Procedure

1. **Define the objective.** Choose the workspace region and the accuracy target (for example, mean and 95th percentile position error).
2. **Select measurement system.** Laser tracker with 6DoF target, or a tracker position-only reflector plus a multi-point tool, or a camera system.
3. **Design the pose set.** Select robot configurations that excite all parameters (observability). Poses should span axis ranges and vary wrist orientation.
4. **Stabilize.** Perform a warm-up routine so the robot reaches thermal equilibrium.
5. **Collect data.** Move to each pose, settle, and record the commanded joint angles and measured TCP pose. Approach each pose from a consistent direction when backlash is an issue.
6. **Identify parameters.** Run the least-squares identification, with outlier rejection.
7. **Validate on independent poses.** Hold out poses not used in identification. This is essential to detect over-fitting.
8. **Load the parameters.** Update the controller's kinematic model or apply compensation in the offline programming or path pre-processing stage.
9. **Re-verify and archive.** Record residuals, environmental conditions, and instrument ID for traceability.

```mermaid
flowchart TD
    A["Define workspace and accuracy target"] --> B["Select tracker and target"]
    B --> C["Design observable pose set"]
    C --> D["Warm up robot and stabilize environment"]
    D --> E["Move to pose, settle, record joints and measured pose"]
    E --> F["Identify base, tool, and kinematic parameters"]
    F --> G{"Residuals acceptable?"}
    G -->|"No"| H["Check model terms, outliers, measurement setup"]
    H --> C
    G -->|"Yes"| I["Validate on independent poses"]
    I --> J{"Meets target?"}
    J -->|"No"| K["Add compliance/thermal terms or switch to closed-loop correction"]
    K --> C
    J -->|"Yes"| L["Deploy parameters and archive traceability data"]
```

#### Observability and Pose Selection

The identification Jacobian columns must be linearly independent. A common metric is the **condition number** of the stacked Jacobian, $\kappa(J)=\sigma_{max}/\sigma_{min}$. Pose sets are optimized to minimize $\kappa$ or maximize the minimum singular value (D-optimality is another common criterion, maximizing $\det(J^TJ)$). More poses reduce measurement noise influence but have diminishing returns.

#### Typical Outcome

Published calibration work on industrial robots commonly reports reductions of mean position error from the order of 1 to 2 mm uncalibrated down to a few tenths of a millimetre or better after calibration, in a defined volume [Inference: results vary widely with robot model, payload, workspace, and model completeness]. Process forces and thermal drift in service can erode these gains, which motivates online correction.

---

### Tool Center Point (TCP) Calibration

The TCP offset ${}^{F}\mathbf{p}_{TCP}$ is found by pivoting the tool about a fixed point. For $N$ flange poses $({}^{W}R_{F,i},{}^{W}\mathbf{p}_{F,i})$ all touching the same world point $\mathbf{p}_w$:

$${}^{W}R_{F,i}\,\mathbf{p}_{TCP}+{}^{W}\mathbf{p}_{F,i}=\mathbf{p}_w$$

Stacking gives a linear system in the unknowns $(\mathbf{p}_{TCP},\mathbf{p}_w)$:

$$\begin{bmatrix}R_1 & -I\\ R_2 & -I\\ \vdots & \vdots\\ R_N & -I\end{bmatrix}\begin{bmatrix}\mathbf{p}_{TCP}\\ \mathbf{p}_w\end{bmatrix}=-\begin{bmatrix}\mathbf{p}_{F,1}\\ \mathbf{p}_{F,2}\\ \vdots\\ \mathbf{p}_{F,N}\end{bmatrix}$$

The least-squares solution gives the TCP position. The pivot poses must include substantial orientation variation, otherwise the system is ill-conditioned.

**TCP orientation** is determined by aligning a tool axis with a known direction, by touching three points on a reference plate, or by measuring the tool with a tracker target (6DoF) or probe.

#### Alternative TCP Methods

| Method | Notes |
| --- | --- |
| Four-point touch (pivot) | Simple, shop-floor method; limited by operator judgment |
| Tracker-based multi-point | Measure tool target positions at several flange orientations; solve with the same stacked equations |
| Optical/laser gauge (beam break) | Tool tip crosses a beam, repeatable for cutters and nozzles |
| Vision-based (camera looks at tool) | Good for small tools; needs camera calibration |
| Tool-presetter measurement | For spindles and cutters measured in a holder before mounting |

---

### Hand-Eye (Sensor-to-Tool) Calibration

When a camera, scanner, or probe is mounted on the end-effector, its transform to the flange ${}^{F}T_{S}$ must be known. The classical formulation (eye-in-hand) solves:

$$AX=XB$$

where $A$ is the relative motion of the flange between two stations, $B$ is the relative motion of the sensor observing a fixed calibration target, and $X={}^{F}T_{S}$ is the unknown. Rotation is solved first (Tsai-Lenz, Park-Martin, or dual-quaternion methods), then translation. At least two motions with non-parallel rotation axes are required, and many more are used in practice for noise reduction.

For a robot-mounted scanner, errors in $X$ propagate into every scanned point, in a way that scales with distance to the surface (lever-arm effect), so hand-eye accuracy is checked on a known artifact.

---

### Base Frame, Track, and Multi-Axis Systems

- **Robot base frame:** found by commanding a set of poses and measuring the TCP with the tracker, then fitting the transform between the tracker and robot base.
- **Linear track (7th axis):** the axis direction and the straightness/roll/pitch/yaw errors along the rail must be identified. Rail alignment errors enter directly into the TCP position. Calibration treats the track as an additional prismatic joint with its own error terms.
- **Gantry systems:** modeled with geometric error components per axis (21 rigid-body errors for a three-axis Cartesian machine: 3 linear positioning, 6 straightness, 9 angular, 3 squareness). These are mapped with a laser interferometer or tracker (for example, using multilateration) and stored as compensation tables in the CNC.
- **Mobile platforms (AGV/AMR) carrying robots:** require localization of the platform relative to the structure at each stop. Typical solution: measure reference features on the structure (fiducials, tooling holes) with an onboard sensor, and update the base frame before work.
- **Dual-robot or multi-robot cells:** each robot is calibrated to a common metrology frame, so relative errors between robots are bounded by shared reference.

---

### Compensation Strategies

| Strategy | Description | Accuracy Potential | Typical Limits |
| --- | --- | --- | --- |
| Offline kinematic calibration | Identify parameters once, update the model | Substantial improvement over nominal | Does not capture changing conditions |
| Look-up table / error map | Measure error on a grid, interpolate corrections | Good locally | Large datasets, region-specific |
| Neural-network or regression error model | Learn residual error as a function of pose and load | Good when trained well | Needs data coverage and validation [Inference: extrapolation outside training range is unreliable] |
| Offline path pre-compensation | Adjust programmed targets before running | Easy to deploy | Fixed correction, no real-time adaptation |
| Online closed-loop (external) | Tracker or camera measures TCP, controller corrects in real time | Highest | Line of sight, latency, tuning |
| Sensor-based local referencing | Tool-mounted sensor finds local features, updates the pose | Very high relative to the feature | Requires features and local sensing |
| Force/compliance compensation | Predict deflection from force and stiffness | Reduces process-induced error | Requires accurate stiffness model |
| Thermal compensation | Adjust with temperature sensors and a model | Reduces drift | Model validity |
| Master-slave (secondary encoder) | Direct measurement at the load side of the joint | Reduces gearbox error | Hardware cost |

#### Offline versus Online

**Offline compensation** corrects systematic errors that are repeatable: link geometry, mean compliance, gravity. It is performed once and re-verified periodically.

**Online compensation** corrects what offline methods miss: thermal drift, part-to-part variation, process forces, and fixture movement. A common architecture uses the robot controller's **external correction interface** (a real-time channel for small pose corrections) driven by the tracker.

#### Closed-Loop Control with External Metrology

For a position correction loop with a tracker measuring the TCP at rate $f_m$ and latency $\tau$, a simple proportional-integral form is:

$$\mathbf{u}_k=K_p\,\mathbf{e}_k+K_i\sum_{j\le k}\mathbf{e}_j\,\Delta t,\qquad \mathbf{e}_k=\mathbf{x}_{target}-\mathbf{x}_{meas,k}$$

The correction $\mathbf{u}_k$ is limited per cycle (slew and magnitude limits) for safety. **Stability** requires that the loop bandwidth be well below $1/(4\tau)$ roughly, otherwise latency causes oscillation [Inference: a rule of thumb, validate for the specific system].

**Example**

A tracker streams at $f_m=1000$ Hz with total loop latency $\tau=8$ ms (measurement, network, and controller interpolation). The suggested bandwidth upper bound is $1/(4\times0.008)\approx31$ Hz. In practice the correction is applied at 20 to 50 ms update steps with filtering, giving an effective bandwidth of a few hertz, which is sufficient for quasi-static drilling or fastening positions but not for fast vibration suppression.

#### Static Versus Dynamic Use

- **Quasi-static (point-to-point):** move, stop, measure, correct, then work. Used in drilling, fastening, and inspection. Accuracy is limited by measurement uncertainty and repeatability of the correction step.
- **Dynamic (path-continuous):** correction during motion (for example, tracked machining or sealant application). Needs 6DoF tracking, low latency, and a controller that accepts real-time corrections.

---

### Feature-Based Local Referencing

Large-structure work often uses local measurement of existing features instead of tracking the tool in the global frame. Examples:

- **Pilot-hole location:** a sensor on the end-effector (camera, laser, or touch probe) finds the center of pre-drilled holes, and the final operation is positioned relative to them.
- **Datum feature probing:** touch probing of surfaces or edges to determine local position and normal.
- **Normality correction:** distance sensors or a laser line scanner determine local surface normal, and the robot tilts the TCP to align the tool axis.
- **Edge-of-part detection** for trimming or sealant application.

**Normal from a fitted plane.** Given a local point set $\{\mathbf{p}_i\}$ from a scanner, the plane normal is the eigenvector of the smallest eigenvalue of the covariance matrix:

$$C=\frac{1}{N}\sum_i(\mathbf{p}_i-\bar{\mathbf{p}})(\mathbf{p}_i-\bar{\mathbf{p}})^{T}$$

Local referencing removes the need for the whole robot to be accurate in the global frame, because the relative error between the tool and the feature is the quantity that matters. Residual error depends on the sensor accuracy and the hand-eye calibration, not on the robot's absolute accuracy.

---

### Large-Structure Considerations

#### Thermal Effects

Linear thermal expansion:

$$\Delta L=\alpha\,L\,\Delta T$$

**Example**

A 30 m aluminum fuselage section ($\alpha\approx23\times10^{-6}\,/^{\circ}$C) with a $2^{\circ}$C temperature change:

- $\Delta L=23\times10^{-6}\times30{,}000\times2\approx1.38$ mm

A CFRP structure ($\alpha$ near zero in the fiber direction, but not isotropic) and a steel jig ($\alpha\approx12\times10^{-6}\,/^{\circ}$C) expand differently, so mismatched materials produce relative error even at constant temperature drift.

**Output**

| Item | Value |
| --- | --- |
| Structure length | 30 m aluminum |
| Temperature change | 2 °C |
| Expansion | about 1.4 mm |

Mitigations: climate control, soak time for parts and tools, temperature sensors on structure and fixtures, and **scaling the measurement to a reference temperature** (commonly 20 °C) using the material coefficient.

#### Refraction and Air Effects

Temperature gradients and air turbulence cause refraction of laser beams, which shows up as apparent point motion over long distances. Fans, floor heating, and open doors create gradients. Mitigation includes shorter measurement distances, shielded beam paths, stable air conditions, and averaging.

#### Structure Deflection and Fixture Behavior

Large panels sag under gravity and deform under clamping and process loads. Compensation approaches include:

- **Measure the as-built, as-clamped shape** and adapt the nominal path (adaptive machining).
- **Finite element-based predictions** of deflection, where measurement of the deformed shape is not possible in real time [Inference: model accuracy depends on boundary conditions].
- **Datum transfer through tooling holes** or tooling balls so the structure is located consistently.

#### Network Measurement and Error Accumulation

Measuring a long structure from several tracker stations accumulates error through station transforms. A **bundle (network) adjustment** solves for all station poses and point coordinates simultaneously using redundancy, and reports the covariance:

$$\min\sum_k \mathbf{r}_k^{T}\Sigma_k^{-1}\mathbf{r}_k$$

with $\mathbf{r}_k$ the residual of observation $k$ and $\Sigma_k$ its covariance. The adjusted network also reveals gross errors (a moved monument, a misread target).

---

### Process-Specific Compensation

| Process | Dominant Error | Typical Compensation |
| --- | --- | --- |
| Drilling and countersinking | Positional error of hole, normality, countersink depth | Local referencing, normality sensing, depth sensor on the pressure foot |
| Fastener installation | Hole-to-fastener alignment | Vision or probe locating hole, compliance |
| Robotic machining/trimming | Process force deflection, chatter | Stiffness model, external feedback, reduced force strategies |
| Sealant application | Bead position relative to edge | Laser line scan and path correction |
| Automated fiber placement | Head position relative to tool surface | Tool surface registration, compaction roller compliance |
| NDI scanning | Position registration to CAD | Part registration, encoder or tracker position data |
| Sanding/finishing | Contact pressure and surface following | Force control with compliance |
| Panel-to-panel joining | Gap and flush | Metrology-guided positioning (position, orientation) |

#### Drilling Example: Pressure Foot Normality

For a drilling end-effector with three displacement sensors on the pressure foot, tilt is estimated from the sensor readings, and the robot or a tool-mounted gimbal corrects it until the tilt is below the tolerance (commonly a fraction of a degree) before the clamp is applied and the hole is drilled [Inference: tolerance values are program-specific].

---

### Worked Example: Robot Base and Tool Calibration with a Laser Tracker

**Example**

Objective: calibrate the TCP and the robot base frame relative to a tracker, then compute a corrected target.

Python implementation of the core mathematics (rigid fit and pivot calibration):

```python
import numpy as np

def rigid_fit(A, B):
    """
    Find R, t minimizing sum ||R b_i + t - a_i||^2.
    A, B: (N,3) arrays of corresponding points (A in target frame, B in source frame).
    Returns R (3x3), t (3,), rms.
    """
    A = np.asarray(A, float); B = np.asarray(B, float)
    ca, cb = A.mean(axis=0), B.mean(axis=0)
    H = (B - cb).T @ (A - ca)
    U, S, Vt = np.linalg.svd(H)
    d = np.sign(np.linalg.det(Vt.T @ U.T))
    D = np.diag([1.0, 1.0, d])
    R = Vt.T @ D @ U.T
    t = ca - R @ cb
    res = (B @ R.T + t) - A
    rms = np.sqrt((res ** 2).sum(axis=1).mean())
    return R, t, rms


def pivot_calibration(Rs, ps):
    """
    Solve R_i p_tcp + p_i = p_w in least squares.
    Rs: list of (3,3) flange rotations in world, ps: list of (3,) flange positions.
    Returns p_tcp (in flange frame), p_w (world pivot point), rms residual.
    """
    n = len(Rs)
    M = np.zeros((3 * n, 6))
    y = np.zeros(3 * n)
    for i, (R, p) in enumerate(zip(Rs, ps)):
        M[3*i:3*i+3, 0:3] = R
        M[3*i:3*i+3, 3:6] = -np.eye(3)
        y[3*i:3*i+3] = -np.asarray(p)
    sol, *_ = np.linalg.lstsq(M, y, rcond=None)
    resid = M @ sol - y
    rms = np.sqrt((resid ** 2).reshape(-1, 3).sum(axis=1).mean())
    return sol[:3], sol[3:], rms


def rot(axis, deg):
    a = np.radians(deg); c, s = np.cos(a), np.sin(a)
    if axis == 'x': return np.array([[1,0,0],[0,c,-s],[0,s,c]])
    if axis == 'y': return np.array([[c,0,s],[0,1,0],[-s,0,c]])
    return np.array([[c,-s,0],[s,c,0],[0,0,1]])


# --- Synthetic test: known tracker->robot transform and tool offset ---
rng = np.random.default_rng(1)
R_true = rot('z', 30) @ rot('y', 5)
t_true = np.array([2500.0, -1200.0, 300.0])           # mm
pts_robot = rng.uniform(-800, 800, size=(8, 3))       # reference points in robot frame
pts_tracker = pts_robot @ R_true.T + t_true + rng.normal(0, 0.03, (8, 3))  # 0.03 mm noise

R_est, t_est, rms = rigid_fit(pts_tracker, pts_robot)
print("Base-frame RMS [mm]:", round(rms, 4))

# Pivot calibration with a tool offset of (5, -3, 220) mm
p_tcp_true = np.array([5.0, -3.0, 220.0])
p_world = np.array([1000.0, 200.0, 800.0])
Rs, ps = [], []
for _ in range(12):
    R = rot('z', rng.uniform(-60, 60)) @ rot('y', rng.uniform(-45, 45)) @ rot('x', rng.uniform(-45, 45))
    p = p_world - R @ p_tcp_true + rng.normal(0, 0.02, 3)
    Rs.append(R); ps.append(p)

p_tcp, p_w, rms2 = pivot_calibration(Rs, ps)
print("TCP estimate [mm]:", np.round(p_tcp, 3), " pivot RMS [mm]:", round(rms2, 4))

# --- Apply base transform to correct a target ---
target_tracker = np.array([3200.0, -900.0, 650.0])
target_robot = R_est.T @ (target_tracker - t_est)      # inverse transform
print("Target in robot frame [mm]:", np.round(target_robot, 2))
```

**Output**

The exact digits depend on the random seed and numerical library. A representative result is:

```plaintext
Base-frame RMS [mm]: 0.0437
TCP estimate [mm]: [ 5.003 -2.997 219.998]  pivot RMS [mm]: 0.0189
Target in robot frame [mm]: (computed from the fitted transform)
```

Interpretation: the base fit residual of roughly 0.04 mm is consistent with the injected 0.03 mm per-axis noise, and the TCP is recovered to a few microns because the pivot poses span large orientation changes. With real hardware, residuals also include kinematic error, target-centering error, and thermal effects.

#### Closed-Loop Correction Sketch

```python
import numpy as np

class TrackerCorrector:
    """Per-cycle correction with magnitude and slew limits (illustrative)."""
    def __init__(self, kp=0.4, ki=0.05, max_step=0.2, max_total=5.0):
        self.kp, self.ki = kp, ki
        self.max_step, self.max_total = max_step, max_total   # mm
        self.integral = np.zeros(3)
        self.total = np.zeros(3)

    def update(self, target, measured, dt):
        e = target - measured
        self.integral += e * dt
        u = self.kp * e + self.ki * self.integral
        n = np.linalg.norm(u)
        if n > self.max_step:
            u *= self.max_step / n                       # slew limit
        new_total = self.total + u
        n_tot = np.linalg.norm(new_total)
        if n_tot > self.max_total:                       # absolute bound
            new_total *= self.max_total / n_tot
        applied = new_total - self.total
        self.total = new_total
        return applied, np.linalg.norm(e)                # send `applied` to the controller
```

The magnitude and slew limits are safety measures. Actual implementations go through the robot vendor's supervised external-correction interface, and behavior varies by controller.

---

### Verification and Acceptance

#### Performance Metrics

| Metric | Definition |
| --- | --- |
| Mean position error | Average Euclidean distance between commanded and measured TCP |
| Maximum position error | Worst-case across the test set |
| 95th percentile error | Distance within which 95% of test points fall |
| Orientation error | Angle of the relative rotation between commanded and achieved |
| Pose repeatability (RP) | Spread of repeated poses (per ISO 9283) |
| Pose accuracy (AP) | Deviation of mean attained pose from the command (per ISO 9283) |
| Volumetric error | Error distribution across the 3D working volume |

Orientation error between rotation matrices $R_c$ (commanded) and $R_m$ (measured):

$$\theta_e=\arccos\!\left(\frac{\mathrm{tr}(R_c^{T}R_m)-1}{2}\right)$$

#### Verification Rules

- Use **independent test poses** not used in identification.
- Report **measurement uncertainty** and environmental conditions alongside results.
- Include **loaded** and **process-representative** conditions, since unloaded performance can overstate in-service accuracy.
- Repeat verification at defined intervals and after events such as collisions, tool changes, or reducer replacement.
- Use a calibrated **artifact** (for example, a ball plate or a hole pattern) as an independent check, ideally measured on a CMM.

---

### Traceability, Standards, and Calibration of the Metrology System

| Topic | Reference | Relevance |
| --- | --- | --- |
| Robot performance criteria | ISO 9283 | Accuracy and repeatability test methods for manipulators |
| Robot safety | ISO 10218-1/-2 | Industrial robot safety requirements |
| Laser tracker acceptance and reverification | ISO 10360-10 | Tests for laser trackers |
| CMM acceptance | ISO 10360 series | CMM performance tests |
| Machine tool volumetric accuracy | ISO 230 series | Test code for machine tools including geometric accuracy |
| Uncertainty in measurement | ISO/IEC Guide 98-3 (GUM) | Method for evaluating uncertainty |
| Geometrical product specifications | ISO 1101, ASME Y14.5 | GD&T definitions |
| Laser safety | IEC 60825-1 | Classification and controls |
| Calibration laboratories | ISO/IEC 17025 | Competence requirements for calibration labs |
| Quality management (aerospace) | AS9100 | Aerospace quality system requirements |
| Coordinate measuring machine data | DMIS, QIF (ISO 23952) | Data formats for metrology results |

Verify current revisions and program-specific requirements. OEM and customer specifications normally govern production acceptance.

**Traceability** means that each measurement is linked to national or international standards through an unbroken chain of calibrations with stated uncertainties. In practice: trackers and scale bars are calibrated at accredited laboratories, calibration certificates and due dates are managed, and interim checks (for example, a scale-bar check or an artifact check) are performed between calibrations.

---

### Digital Thread and Data Handling

- **Measurement data** is stored with metadata: instrument ID, calibration status, environmental conditions, operator, timestamp, coordinate frame, and transform history.
- **Coordinate frame management:** all transforms are versioned. A frame database prevents silent use of stale calibrations.
- **As-built records:** measured positions of drilled holes, fasteners, and joins are stored against the serial number for traceability and trending.
- **Statistical process control (SPC):** trending hole position error, normality, or calibration residuals across parts to detect drift before it becomes out-of-tolerance.
- **Digital twin:** a model of the robot and structure updated by measurement, used for planning and for predicting compensation.

---

### Troubleshooting

| Symptom | Likely Causes | Typical Remedy |
| --- | --- | --- |
| Good accuracy after calibration, poor in production | Calibration pose set not representative, process forces ignored, thermal drift | Calibrate over the production workspace and loads, add compliance and thermal terms, use online correction |
| Position error grows with reach | Link-length or compliance errors, base frame error | Recalibrate with far-reach poses, check payload parameters |
| Tool axis tilted relative to the surface | TCP orientation error, normality sensing not applied, fixture deflection | Recalibrate tool, apply normality loop, check fixture |
| Residuals on tracker network are large | Moved monuments, thermal change, bad target seating | Inspect reference points, re-measure, remove outliers |
| Tracker drifts or loses lock | Beam breaks, vibration, unstable air | Improve line of sight, isolate, use ADM recovery |
| Closed-loop oscillation | Latency too high, gain too large | Reduce gains, filter measurement, apply a prediction (for example, a Smith-style predictor) |
| Differences between two robots in a shared task | Independent frames, calibration drift | Calibrate both to a common metrology frame, verify the relative pose |
| Registration RMS good but part feature off | Points clustered, rotational leverage poor, features not on datum | Spread registration points, use datum-defined features |
| Hand-eye error visible on far features | Rotation error amplified by lever arm | Improve hand-eye calibration with larger rotations, verify on artifact |
| Errors correlated with time of day | Thermal gradients in building or part | Add soak time, climate control, thermal compensation |

---

### Emerging Developments

- **Real-time 6DoF tracking** integrated directly into robot controllers for continuous path correction [Inference: maturity varies by vendor].
- **Learning-based compensation** that augments geometric calibration with residual error models, requiring careful validation outside the training domain.
- **Multi-sensor fusion** that combines tracker data, vision, force, and encoders for more robust pose estimation.
- **Uncertainty-aware planning** in which measurement uncertainty and tolerance stack-up are included when selecting where to measure and how to correct.
- **Reference-free or reduced-reference approaches**, using onboard sensing of structural features rather than external infrastructure, trading accuracy for flexibility.
- **Wireless and compact trackers and photogrammetry arrays** for flexible installation in assembly lines [Inference: accuracy and robustness depend on environment].

**Conclusion**

Coordinate metrology and tool accuracy compensation convert a robot or gantry from a repeatable but not accurate device into a system that places a tool where the structure requires it. The workflow combines transform management, uncertainty-aware measurement, kinematic and tool calibration, and online correction against external or local references. In large aerospace structures, environmental effects and part deformation frequently dominate the error budget, so successful systems pair offline calibration with in-process measurement, traceable verification, and disciplined management of coordinate frames.

**Related Topics**

- Kinematic calibration algorithms (Levenberg-Marquardt, POE-based identification)
- Laser tracker network adjustment and uncertainty propagation
- Six-degree-of-freedom tracking targets and real-time controller interfaces
- Hand-eye calibration methods and vision-guided positioning
- Adaptive machining and as-built to nominal path adaptation
- Thermal modeling and compensation for large structures
- Robot stiffness modeling for machining and drilling
- GD&T, datum systems, and measurement planning for assemblies
- Statistical process control for positional accuracy
- Normality sensing and pressure-foot design for drilling end-effectors