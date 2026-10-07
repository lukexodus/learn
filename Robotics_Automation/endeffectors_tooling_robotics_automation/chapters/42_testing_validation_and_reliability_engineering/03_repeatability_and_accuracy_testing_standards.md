## Repeatability and Accuracy Testing Standards


### Purpose and Scope

Repeatability and accuracy testing quantifies how closely a robot-plus-end-effector system reaches a commanded pose (position plus orientation) and how consistently it returns to the same pose. Results feed tolerance allocation, acceptance testing, process qualification, and periodic reliability monitoring. For end-effectors and tooling, three levels need to be separated:

- **Robot level:** the pose of the robot's mechanical interface (the tool-mounting flange, standardized in ISO 9409-1), tested with a defined payload.
- **Tool level:** the pose of the Tool Center Point (TCP), the reference point of the tool where the process happens (gripper pick point, torch tip, nozzle exit). TCP error includes robot error, tool geometry error, and TCP calibration error.
- **Function level:** repeatability of the end-effector's own mechanisms, namely gripper jaw positioning, part centering after grasp, and tool-changer re-mating.

Values and behaviors in this topic vary by robot model, controller firmware, payload, speed, temperature, and measurement system. Always record the test conditions together with the results.

### Core Definitions

Terminology follows ISO 5725 (accuracy of measurement methods: trueness and precision) and ISO 8373 (robotics vocabulary).

| Term | Meaning | Statistical analogue |
| --- | --- | --- |
| **Accuracy (pose accuracy)** | Closeness of the mean attained pose to the commanded pose | Bias (trueness) |
| **Repeatability (pose repeatability)** | Closeness of agreement among poses attained after repeated approaches to the same commanded pose | Precision (spread) |
| **Resolution** | Smallest commanded or measurable increment | Not accuracy; a fine encoder does not imply an accurate robot |
| **Absolute accuracy** | Accuracy of a pose commanded in a Cartesian world frame (depends on kinematic calibration) | Bias over the workspace |
| **Relative accuracy** | Accuracy of a move measured from a taught or measured reference pose | Local bias |
| **Drift** | Slow change in pose over time, typically thermal | Non-stationary mean |
| **Reproducibility** | Agreement under changed conditions (different operator, instrument, day, or robot) | Between-condition variation |

(svg_diagram) below illustrates the accuracy and repeatability distinction.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 300" width="100%" role="img" aria-labelledby="t1">
<title id="t1">Accuracy vs Repeatability Target Analogy (svg_diagram)</title>
<rect width="800" height="300" fill="#ffffff" />
<text x="400" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#222222">Accuracy vs Repeatability (svg_diagram)</text>
<g fill="#eef3fa" stroke="#888888" stroke-width="1">
<circle cx="100" cy="135" r="70" /><circle cx="100" cy="135" r="45" /><circle cx="100" cy="135" r="20" />
<circle cx="300" cy="135" r="70" /><circle cx="300" cy="135" r="45" /><circle cx="300" cy="135" r="20" />
<circle cx="500" cy="135" r="70" /><circle cx="500" cy="135" r="45" /><circle cx="500" cy="135" r="20" />
<circle cx="700" cy="135" r="70" /><circle cx="700" cy="135" r="45" /><circle cx="700" cy="135" r="20" />
</g>
<g fill="#c0392b">
<circle cx="96" cy="132" r="4" /><circle cx="103" cy="137" r="4" /><circle cx="99" cy="140" r="4" /><circle cx="104" cy="131" r="4" /><circle cx="97" cy="136" r="4" />
<circle cx="335" cy="100" r="4" /><circle cx="341" cy="105" r="4" /><circle cx="338" cy="110" r="4" /><circle cx="344" cy="99" r="4" /><circle cx="336" cy="106" r="4" />
<circle cx="470" cy="110" r="4" /><circle cx="535" cy="115" r="4" /><circle cx="505" cy="175" r="4" /><circle cx="468" cy="150" r="4" /><circle cx="520" cy="92" r="4" /><circle cx="495" cy="140" r="4" />
<circle cx="655" cy="95" r="4" /><circle cx="680" cy="80" r="4" /><circle cx="740" cy="105" r="4" /><circle cx="665" cy="118" r="4" /><circle cx="722" cy="90" r="4" /><circle cx="690" cy="102" r="4" />
</g>
<g font-family="sans-serif" font-size="13" text-anchor="middle" fill="#222222">
<text x="100" y="228" font-weight="bold">Accurate and repeatable</text><text x="100" y="246">low bias, low spread</text>
<text x="300" y="228" font-weight="bold">Repeatable, not accurate</text><text x="300" y="246">high bias, low spread</text>
<text x="500" y="228" font-weight="bold">Accurate, not repeatable</text><text x="500" y="246">low bias, high spread</text>
<text x="700" y="228" font-weight="bold">Neither</text><text x="700" y="246">high bias, high spread</text>
</g>
<text x="400" y="282" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#555555">Accuracy relates to the bias of the mean pose; repeatability relates to the spread of attained poses.</text>
</svg>

**Key Points**

- Repeatability is usually far better than absolute accuracy for industrial articulated robots, so a repeatability figure alone does not predict whether a robot can hit a CAD-defined coordinate.
- Repeatability can be exploited through teaching or relative moves. Absolute accuracy requires kinematic calibration or external sensing.
- Vendor-quoted repeatability is typically the ISO 9283 pose repeatability under stated conditions, but the payload, speed, and thermal state used can differ from your application [Unverified for any specific vendor].

### Standards Landscape

| Standard | Title / Topic | Relevance to end-effector and tooling testing |
| --- | --- | --- |
| **ISO 9283** | Manipulating industrial robots: performance criteria and related test methods | Primary method for pose accuracy and repeatability, distance accuracy, path accuracy, stabilization time, overshoot, drift, and compliance |
| **ISO/TR 13309** | Informative guide on test equipment and metrology methods for ISO 9283 | Guidance on instruments, setups, and measurement uncertainty |
| **ISO 9946** | Manipulating industrial robots: presentation of characteristics | Format for reporting performance data |
| **ISO 8373** | Robotics: vocabulary | Defines pose, TCP, mechanical interface, payload |
| **ISO 9409-1** | Mechanical interfaces, Part 1: plates | Defines the flange where the end-effector mounts and where interface-level tests are referenced |
| **ISO 11593** | Automatic end effector exchange systems: vocabulary and presentation of characteristics | Tool-changer characteristics including repositioning repeatability |
| **ISO 14539** | Object handling with grasp-type grippers: vocabulary and presentation of characteristics | Gripper characterization, including positional characteristics of grasped objects |
| **ISO 5725** series | Accuracy (trueness and precision) of measurement methods and results | Statistical framework for repeatability, reproducibility, and trueness |
| **JCGM 100 (GUM)** | Guide to the expression of uncertainty in measurement | Uncertainty budgets for the test measurement system |
| **ISO/IEC 17025** | Competence of testing and calibration laboratories | Required for accredited calibration or third-party verification |
| **ISO 14253-1** | Decision rules for verifying conformity with specifications (GPS) | Guard-banding of pass/fail decisions against measurement uncertainty |
| **ISO 10218-1 / -2** | Safety requirements for industrial robots and robot systems | Safety validation, not accuracy, but affects test setup safeguards (check the edition currently in force) |
| **ISO/TS 15066** | Collaborative robots | Force and pressure validation for collaborative end-effectors (check how current editions of ISO 10218-2 incorporate it) |
| **ISO 230-2** | Machine tools test code: positioning accuracy and repeatability of axes | Analogous methodology, often borrowed for linear stages and gantry tooling |
| **ASTM E2919** | Evaluating static 6DOF pose measurement systems | Qualifying the measurement system used as the reference |
| Legacy ANSI/RIA R15.05 series; national adoptions (e.g., JIS B 8432, GB/T 12642) | Point-to-point and path performance evaluation | Largely parallel ISO 9283 [Unverified: numbering and current status vary] |

### ISO 9283 Performance Criteria

ISO 9283 defines a family of criteria. The core ones for pose testing are below.

| Criterion | Symbol | What it quantifies |
| --- | --- | --- |
| Pose accuracy (position, orientation) | $AP_P$, $AP_a$, $AP_b$, $AP_c$ | Bias of the mean attained pose from the commanded pose |
| Pose repeatability (position, orientation) | $RP_l$, $RP_a$, $RP_b$, $RP_c$ | Spread of attained poses around their barycentre |
| Multi-directional pose accuracy variation | $vAP$ | Change in accuracy when the pose is approached from different directions |
| Distance accuracy / repeatability | $AD_P$, $RD_P$ | Error and spread of the distance between two poses |
| Pose stabilization time | $t_s$ | Time to settle within a defined band after reaching the pose |
| Pose overshoot | $OV$ | Maximum excursion beyond the final pose |
| Drift of pose accuracy / repeatability | $d_{AP}$, $d_{RP}$ | Change over an extended run (commonly several hours; verify duration in the edition used) |
| Path accuracy / repeatability | $AT$, $RT$ | Deviation and spread along a prescribed path |
| Path velocity accuracy, repeatability, fluctuation | $AV$, $RV$, $FV$ | Speed behavior along the path |
| Corner and weaving deviations | $CR$, $CO$, weaving criteria | Corner rounding, overshoot, weave accuracy |
| Static compliance |  | Deflection per unit applied load |
| Exchangeability |  | Accuracy after replacing a robot or component (e.g., a tool) |

### Pose Test Methodology

#### Test Conditions

- **Payload:** rated load fixed at the mechanical interface with a specified center of gravity. ISO 9283 contemplates several load levels (rated, reduced, and unloaded) so end-effector mass and inertia matter. Test with the actual end-effector mass when qualifying a specific tool.
- **Speed:** a maximum-speed run plus reduced-speed runs (commonly 50% and 10% of maximum) to separate dynamic from quasi-static error.
- **Thermal state:** warm-up before measurement to reach a thermal steady state, ambient temperature stable near 20 °C, and no drafts or direct sunlight on the robot or fixture.
- **Location in workspace:** a test cube placed in the part of the workspace most relevant to the application, ideally the largest cube that fits the working volume.
- **Measurement:** the target (sphere, retroreflector, or probe-tip fixture) is mounted at the interface or the TCP and measured by an external instrument that is independent of the robot's own encoders.

#### Pose Locations

ISO 9283 measures five poses, P1 to P5, located on a diagonal plane of the test cube. P1 sits at the intersection of the plane's diagonals, and the other four sit on the diagonals at 10% of the diagonal length from the corners. (svg_diagram) shows the layout. Corner numbering here is illustrative, so consult the standard for exact assignment.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 600 410" width="100%" role="img" aria-labelledby="t2">
<title id="t2">ISO 9283 Test Plane and Pose Locations (svg_diagram)</title>
<rect width="600" height="410" fill="#ffffff" />
<text x="300" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#222222">ISO 9283 Test Plane and Poses P1 to P5 (svg_diagram)</text>
<rect x="80" y="50" width="424" height="300" fill="#f4f7fb" stroke="#444444" stroke-width="2" />
<line x1="80" y1="50" x2="504" y2="350" stroke="#999999" stroke-dasharray="6 4" />
<line x1="504" y1="50" x2="80" y2="350" stroke="#999999" stroke-dasharray="6 4" />
<g fill="#c0392b">
<circle cx="292" cy="200" r="7" /><circle cx="122.4" cy="80" r="7" /><circle cx="461.6" cy="80" r="7" /><circle cx="461.6" cy="320" r="7" /><circle cx="122.4" cy="320" r="7" />
</g>
<g font-family="sans-serif" font-size="14" font-weight="bold" fill="#222222">
<text x="304" y="190">P1</text><text x="132" y="74">P2</text><text x="470" y="74">P3</text><text x="470" y="344">P4</text><text x="132" y="344">P5</text>
</g>
<g font-family="sans-serif" font-size="12" fill="#555555" text-anchor="middle">
<text x="300" y="376">Poses P2 to P5 lie on the plane diagonals, inset 10% of the diagonal length from each corner.</text>
<text x="300" y="394">Sequence P1, P2, P3, P4, P5 is repeated for n = 30 cycles.</text>
</g>
</svg>

#### Cycle Count and Sequence

The robot visits the five poses in sequence and the sequence is repeated for $n=30$ cycles, with each attained pose recorded after the robot has settled. Thirty samples give a usable estimate of standard deviation. The 95% confidence interval for the true $\sigma$ spans roughly $0.80s$ to $1.34s$, where $s$ is the sample standard deviation. Fewer cycles widen this interval considerably.

#### Pose Accuracy

For commanded position $(x_c,y_c,z_c)$ and measured positions $(x_j,y_j,z_j)$, $j=1\ldots n$:

$$\bar{x}=\frac{1}{n}\sum_{j=1}^{n}x_j,\qquad \bar{y}=\frac{1}{n}\sum_{j=1}^{n}y_j,\qquad \bar{z}=\frac{1}{n}\sum_{j=1}^{n}z_j$$



$$AP_P=\sqrt{(\bar{x}-x_c)^2+(\bar{y}-y_c)^2+(\bar{z}-z_c)^2}$$

Orientation accuracy is the difference of the mean attained angle from the commanded angle, for example $AP_a=\bar{a}-a_c$, and likewise for $b$ and $c$.

#### Pose Repeatability

Each sample's distance from the barycentre $(\bar{x},\bar{y},\bar{z})$ is:

$$l_j=\sqrt{(x_j-\bar{x})^2+(y_j-\bar{y})^2+(z_j-\bar{z})^2}$$



$$\bar{l}=\frac{1}{n}\sum_{j=1}^{n}l_j,\qquad S_l=\sqrt{\frac{\sum_{j=1}^{n}(l_j-\bar{l})^2}{n-1}}$$



$$RP_l=\bar{l}+3S_l$$

$RP_l$ is the radius of a sphere centered on the barycentre. Its exact coverage probability depends on the distribution of $l_j$, which is not Gaussian, so treat the "3S" construction as a conservative envelope rather than an exact 99.7% bound [Inference]. Orientation repeatability is $RP_a=\pm 3S_a$ with $S_a=\sqrt{\sum (a_j-\bar{a})^2/(n-1)}$, and likewise for $b$ and $c$.

#### Distance Accuracy and Repeatability

For two poses with measured distances $D_j$ between them and commanded distance $D_c$:

$$AD_P=\bar{D}-D_c,\qquad RD_P=\pm 3S_D$$

where $S_D$ is the sample standard deviation of the $D_j$. This is useful for stroke-type moves such as pick-to-place spans.

#### Angular Distance Between Orientations

Euler-angle differences suffer from wrap-around and singularities. When evaluating orientation spread near such conditions, an alternative is the angle between orientation quaternions:

$$\theta=2\arccos\left(\left|\mathbf{q}_1\cdot\mathbf{q}_2\right|\right)$$

Document which orientation representation was used, since it changes the numeric result.

**Key Points**

- Always report conditions: payload mass and center of gravity, speed, thermal state, cube location, approach strategy, and instrument uncertainty.
- Accuracy and repeatability are evaluated per pose, then summarized (worst pose, mean, or all five). State which.
- Orientation errors are amplified into position errors at the TCP by the tool's lever arm.

### End-Effector Specific Testing

#### TCP Definition and Lever-Arm Amplification

The TCP is defined as an offset (and orientation) from the mechanical interface. Errors in this offset, and small orientation errors at the flange, create position errors at the tool tip. For a small angular error $\delta\theta$ (radians) and a tool length $L$:

$$\delta_p\approx L\cdot\delta\theta$$

For example, a $0.01^\circ$ orientation error is about $1.745\times10^{-4}$ rad. With $L=300$ mm this yields about $0.052$ mm at the tip, which can exceed the robot's own positional repeatability. Long tools therefore need orientation-sensitive testing.

TCP calibration methods include multi-point touch-up to a fixed reference, probing a calibration sphere or cone, vision-based tip detection, and laser-tracker measurement of a target mounted on the tool. TCP calibration quality is evaluated by re-measuring the tip pose after reorienting the tool and checking the residual.

#### Gripper Testing

Separate three quantities, because they have different causes and different fixes:

1. **Intrinsic jaw positioning repeatability:** the gripper is rigidly mounted on a test fixture (not on a robot). Jaw positions at the commanded open and closed stroke ends are recorded with a capacitive probe, LVDT, or dial indicator for 30 or more cycles, and approach from both directions to capture hysteresis. Drive state is fixed, for example constant supply pressure for pneumatic grippers or fixed current and force settings for electric ones.
2. **Part centering and location repeatability:** with a reference part, the part pose relative to the gripper frame is measured after each grasp, for example by releasing the part onto a measurement stage or probing it while held.
3. **System repeatability:** the robot moves the gripped part to a measured placement and the final pose is recorded over many cycles.

If the error sources are independent, they combine approximately in quadrature:

$$\sigma_{sys}=\sqrt{\sigma_{robot}^2+\sigma_{grip}^2+\sigma_{part}^2}$$

Part geometry tolerance, surface condition, and grip force strongly influence centering, so test with representative parts and with limit-of-tolerance parts. ISO 14539 provides the vocabulary and characteristic-presentation framework for grasp-type grippers.

#### Tool Changer Testing

For an automatic end effector exchange system (ISO 11593 vocabulary), the key figure is repositioning repeatability: how consistently the tool plate returns to the same pose relative to the master plate after unlock and relock.

- Mount the master side on a rigid base and fix a precision reference artifact (sphere or probing block) to the tool plate.
- After each lock cycle, measure the artifact pose in up to six degrees of freedom with a CMM probe, laser tracker, or a set of three orthogonal displacement probes.
- Repeat for 30 or more cycles at each mounting orientation relative to gravity, because stiffness, preload, and gravity affect re-seating.
- Repeat after wear-in and after extended cycling to capture degradation, and with controlled contamination if the application is dirty.
- Report per-axis repeatability, for example $\pm 3\sigma$, and the worst orientation case.

Catalog values for precision tool changers are on the order of tens of micrometres [Unverified; vendor and model dependent]. Any compliance in the locking mechanism adds orientation uncertainty that is amplified by the tool length.

#### Process Tooling

For welding torches, dispensing nozzles, screwdriving spindles, and deburring tools, the relevant metric is process-point accuracy and path accuracy at process speed with the real tool mass attached. ISO 9283 path tests (prescribed square, circle, or line paths, typically 10 repetitions) can be adapted by attaching the measurement target at the TCP. Process-specific effects (cable drag, hose stiffness, tool vibration, reaction forces) are not captured by static pose tests and need dedicated checks.

#### Force-Sensing and Compliant Tooling

Force and torque accuracy of sensing end-effectors is verified against traceable force references, and compliance devices are characterized by their stiffness and remote-center behavior. For collaborative applications, contact force and pressure are validated with measurement devices as described in ISO/TS 15066, which is a safety validation rather than a positioning accuracy test.

**Key Points**

- Test the end-effector with the mass, center of gravity, cables, and orientations of the real application.
- Isolate intrinsic tool repeatability (bench test) from system repeatability (on robot) to locate the dominant error source.
- Tool length amplifies orientation errors, so measure angular repeatability, not only position.

### Measurement System Requirements

#### Instrument Selection

| Instrument | Measures | Typical use | Considerations |
| --- | --- | --- | --- |
| Laser tracker | 3D position (6DOF with probes or targets) over large volumes | Absolute accuracy, path testing, TCP calibration | Line of sight, air-temperature compensation, target mounting |
| Laser interferometer | Linear displacement along one axis | Stroke accuracy of linear stages and gantries | Alignment effort, single axis |
| Ballbar | Circular-path deviation | Quick circularity and servo checks on gantries | Limited radius, planar |
| CMM or probe station | High-accuracy position of artifacts | Tool changer, gripper, and part pose checks | Small volume, laboratory environment |
| Capacitive, LVDT, dial gauges | Single-axis displacement | Gripper jaws, three-probe fixtures | Limited range, orthogonal mounting error |
| Optical, photogrammetry, vision | 3D or 6D pose of targets | Dynamic and in-line verification | Calibration quality, lighting, lens distortion |

#### Uncertainty and Test Capability

The measurement system must be much more accurate than the quantity being measured. A common guideline is a test uncertainty ratio of at least about 4:1 (some organizations require 10:1) [Unverified; guideline varies by organization]. The combined and expanded uncertainties follow the GUM:

$$u_c=\sqrt{\sum_i u_i^2},\qquad U=k\,u_c\quad(k=2\text{ for approximately 95\% coverage})$$

Include contributions from instrument accuracy, target mounting, alignment, thermal expansion, vibration, and data processing. Apply decision rules such as those in ISO 14253-1 when a result lies near a limit: with guard-banding, a result is not declared conforming unless the measured value lies inside the tolerance reduced by the expanded uncertainty.

#### Environmental Effects

Thermal expansion of fixtures and artifacts is often comparable to the repeatability being tested:

$$\Delta L=\alpha\,L\,\Delta T$$

For an aluminum fixture ($\alpha\approx 23\times10^{-6}$ K$^{-1}$), a 500 mm length and a 2 K temperature change produce $\Delta L\approx 0.023$ mm. Use low-expansion materials for reference artifacts where precision matters, allow thermal soak, and log the temperature during the test. Laser-based instruments also need air temperature, pressure, and humidity compensation.

#### Qualifying the Measurement System

For a gauge or probe used repeatedly, a Type 1 capability study on a reference standard evaluates the measuring system itself. With tolerance $T$, the standard deviation $s_g$ of repeated measurements of a reference, and its bias relative to the reference value $x_{ref}$:

$$C_g=\frac{0.2\,T}{6\,s_g},\qquad C_{gk}=\frac{0.1\,T-\left|\bar{x}_g-x_{ref}\right|}{3\,s_g}$$

Values of at least 1.33 are a widely used acceptance threshold [Unverified; criteria differ between industries and customers]. A gauge repeatability and reproducibility (R&R) study covers operator and setup effects.

### Systematic Test Protocol

```mermaid
flowchart TD
    A["Define requirements and tolerances"] --> B["Select standard and test plan"]
    B --> C["Select instrument and estimate uncertainty"]
    C --> D["Mount end-effector and rated payload"]
    D --> E["Calibrate TCP and tool frames"]
    E --> F["Warm up and thermally stabilize"]
    F --> G["Execute pose or path cycles"]
    G --> H["Record measured poses and temperatures"]
    H --> I["Compute accuracy and repeatability metrics"]
    I --> J{"Meets acceptance criteria with guard band?"}
    J -- "Yes" --> K["Issue test report"]
    J -- "No" --> L["Corrective action: calibration, compensation, repair"]
    L --> E
```

Detailed steps:

1. **Specify requirements.** Convert the process tolerance into required accuracy and repeatability, with a margin. A rule of thumb is that repeatability should be a small fraction (for example one quarter to one tenth) of the tolerance [Unverified; rule of thumb].
2. **Plan the test.** Choose poses or paths, payload cases, speeds, orientations, number of cycles, and environment limits.
3. **Prepare the setup.** Rigid, thermally stable measurement fixtures; the instrument qualified and its uncertainty known.
4. **Calibrate frames.** TCP, tool frame, and base frame relationships established before measurement, because their errors otherwise contaminate the results.
5. **Warm up.** Run the robot through representative motion until the thermal state is stable.
6. **Execute and record.** Capture all samples, timestamps, temperature, and any anomalies.
7. **Analyze.** Compute metrics, check outliers and normality, and test for trend (drift) across the sequence.
8. **Decide and report.** Compare against criteria with guard bands and document everything per the reporting format of ISO 9946.

### Error Sources and Error Budget

| Source | Typical effect | Mitigation |
| --- | --- | --- |
| Kinematic parameter errors (link lengths, joint offsets) | Position-dependent accuracy bias | Kinematic calibration with a laser tracker |
| Joint compliance and payload deflection | Pose error that scales with load and posture | Load-specific calibration, stiffer tooling, lighter end-effector |
| Gear backlash and hysteresis | Direction-dependent error (affects repeatability and $vAP$) | Unidirectional approach, backlash compensation |
| Thermal growth | Drift of accuracy over hours | Warm-up, thermal compensation, climate control |
| TCP calibration error | Systematic tip offset, amplified by lever arm | Redundant calibration, re-verification |
| End-effector deflection and vibration | Overshoot, long stabilization time | Rigid design, damping, settle-time gating |
| Gripper jaw backlash, wear | Part location scatter | Preloaded mechanisms, maintenance intervals |
| Tool changer seating, contamination | Re-mating scatter | Cleaning, air blow-off, wear monitoring |
| Cable and hose forces | Posture-dependent bias | Cable management, test with real routing |
| Measurement system error | Apparent robot error | Uncertainty budget, TUR, qualified instruments |

For independent random contributions, combine in quadrature. Systematic contributions of known sign should be corrected or added conservatively:

$$E_{total}=\sqrt{\sum_i e_i^2}$$

### Statistical Analysis Practices

- **Outliers:** investigate before excluding, because they can indicate real intermittent faults such as gripper slip or a seating failure.
- **Normality and independence:** check histograms or normal probability plots, and examine residuals versus cycle number for trends, since autocorrelation violates the assumptions behind the standard-deviation estimates.
- **Process capability of placement:** for a tolerance with limits LSL and USL, with process mean $\mu$ and standard deviation $\sigma$:

$$C_{pk}=\min\left(\frac{USL-\mu}{3\sigma},\;\frac{\mu-LSL}{3\sigma}\right)$$

- **Confidence intervals:** for the true standard deviation use the chi-square relationship, with $\chi^2$ quantiles for $n-1$ degrees of freedom:

$$\sqrt{\frac{(n-1)s^2}{\chi^2_{\alpha/2,\,n-1}}}\;\le\;\sigma\;\le\;\sqrt{\frac{(n-1)s^2}{\chi^2_{1-\alpha/2,\,n-1}}}$$

- **Drift tracking:** plot barycentre position versus time. A slowly changing mean points to thermal growth, whereas increasing scatter points to wear or loosening.

### Worked Example

**Example**

An illustrative pose test with only $n=5$ samples (the standard requires 30) at a commanded position of $(100.000,\,200.000,\,300.000)$ mm:

| j | x (mm) | y (mm) | z (mm) |
| --- | --- | --- | --- |
| 1 | 100.012 | 200.004 | 300.008 |
| 2 | 100.018 | 199.998 | 300.012 |
| 3 | 100.010 | 200.006 | 300.004 |
| 4 | 100.015 | 200.001 | 300.010 |
| 5 | 100.020 | 200.000 | 300.006 |

The barycentre is $(100.0150,\,200.0018,\,300.0080)$ mm, so:

$$AP_P=\sqrt{0.0150^2+0.0018^2+0.0080^2}\approx 0.0171\text{ mm}$$

The distances from the barycentre are $l_j\approx(0.00372,\,0.00628,\,0.00766,\,0.00215,\,0.00568)$ mm, giving $\bar{l}\approx0.00510$ mm and $S_l\approx0.00217$ mm. Therefore:

$$RP_l=\bar{l}+3S_l\approx0.00510+0.00651\approx0.0116\text{ mm}$$

The following Python script computes the same quantities and adds distance and orientation metrics:

```python
import numpy as np

def pose_metrics(measured_xyz, commanded_xyz):
    """ISO 9283-style position accuracy and repeatability for one pose.
    measured_xyz: (n, 3) array; commanded_xyz: (3,) array (same units)."""
    m = np.asarray(measured_xyz, dtype=float)
    c = np.asarray(commanded_xyz, dtype=float)
    barycentre = m.mean(axis=0)
    ap_p = np.linalg.norm(barycentre - c)
    l_j = np.linalg.norm(m - barycentre, axis=1)
    l_bar = l_j.mean()
    s_l = l_j.std(ddof=1)
    rp_l = l_bar + 3.0 * s_l
    return {"AP_P": ap_p, "l_bar": l_bar, "S_l": s_l, "RP_l": rp_l,
            "barycentre": barycentre}

def distance_metrics(p1_samples, p2_samples, commanded_distance):
    """Distance accuracy and repeatability between two poses."""
    d = np.linalg.norm(np.asarray(p1_samples, float) - np.asarray(p2_samples, float), axis=1)
    return {"AD_P": d.mean() - commanded_distance,
            "RD_P": 3.0 * d.std(ddof=1)}

def angle_metrics(measured_deg, commanded_deg):
    """Orientation accuracy and repeatability for one angle (degrees),
    with wrap-around handling. Beware Euler-angle singularities."""
    diff = (np.asarray(measured_deg, float) - commanded_deg + 180.0) % 360.0 - 180.0
    return {"AP_angle": diff.mean(), "RP_angle": 3.0 * diff.std(ddof=1)}

def gauge_capability(readings, reference, tolerance):
    """Type 1 study indices Cg and Cgk for a measuring system."""
    r = np.asarray(readings, float)
    s = r.std(ddof=1)
    cg = 0.2 * tolerance / (6.0 * s)
    cgk = (0.1 * tolerance - abs(r.mean() - reference)) / (3.0 * s)
    return {"Cg": cg, "Cgk": cgk}

samples = [
    [100.012, 200.004, 300.008],
    [100.018, 199.998, 300.012],
    [100.010, 200.006, 300.004],
    [100.015, 200.001, 300.010],
    [100.020, 200.000, 300.006],
]
result = pose_metrics(samples, [100.0, 200.0, 300.0])
for k, v in result.items():
    print(k, np.round(v, 5))
```

**Output**

```text
AP_P 0.0171
l_bar 0.0051
S_l 0.00217
RP_l 0.01161
barycentre [100.015  200.0018 300.008 ]
```

### Reporting and Documentation

Following the intent of ISO 9946, a test report should contain:

| Field | Content |
| --- | --- |
| Identification | Robot model and serial number, controller and software version, end-effector identification |
| Load | Payload mass, center of gravity, inertia, cable routing |
| Conditions | Speed levels, temperature log, warm-up procedure, approach directions |
| Geometry | Test cube size and location, pose coordinates, TCP definition and calibration method |
| Measurement | Instrument, calibration status, uncertainty budget, sampling method |
| Results | Per-pose metrics, worst case, drift, stabilization time, overshoot, raw data location |
| Decision | Acceptance criteria, guard-band rule, pass or fail, deviations from the standard |

### Reliability and Periodic Verification

Initial qualification is not enough. Wear in grippers and tool changers, thermal cycling, collisions, and reducer wear gradually shift performance. A verification plan typically includes:

- **Reference artifact checks:** an on-station calibration sphere, cone, or probing block measured by the robot with a touch probe or vision at set intervals.
- **Control charts:** plot the barycentre offset and spread for each check on an individuals and moving-range chart, with limits such as $\bar{x}\pm3\sigma$ taken from the baseline.
- **Event-triggered re-tests:** after collisions, tool replacement, gearbox or motor service, or controller software updates.
- **Wear-based intervals:** retest tool changers and gripper mechanisms after a defined cycle count based on application data.
- **Trend alarms:** a slow shift in barycentre indicates drift or wear, while rising spread indicates looseness or contamination.

### Common Pitfalls

- Treating catalog repeatability as absolute accuracy.
- Testing only unloaded or only at low speed when the application runs loaded and fast.
- Skipping warm-up, then attributing thermal drift to the robot's repeatability.
- Attributing TCP calibration error to the robot, or the reverse.
- Comparing figures that use different repeatability definitions (for example $\pm3\sigma$-based versus $\pm\sigma$-based, or the mean-plus-3S sphere radius versus a simple range).
- Measuring a single pose, or only unidirectional approaches, when the application is multi-directional.
- Using a measurement system without quantified uncertainty relative to the tolerance.
- Ignoring orientation error, which tool length amplifies into position error at the TCP.
- Confusing encoder or command resolution with accuracy.

**Conclusion**

ISO 9283 provides the foundation for robot pose accuracy and repeatability testing, and this method extends to end-effectors by measuring at the TCP, loading with the real tool, and separately characterizing the gripper, tool changer, and process tool. Credible results depend on defined test conditions, a qualified measurement system with known uncertainty, sufficient sample size, and statistically sound analysis. Periodic re-verification connects one-time qualification to long-term reliability.

**Related Topics**

- Kinematic calibration and TCP calibration methods
- Measurement uncertainty budgets and the GUM
- Laser tracker and 6DOF measurement system qualification (ASTM E2919)
- Path accuracy, cornering, and velocity testing under ISO 9283
- Tool changer cycle life and wear testing
- Gripper force, stroke, and grasp-stability characterization (ISO 14539)
- Gauge R&R and measurement system analysis
- Statistical process control for robotic placement processes
- Thermal error modeling and compensation
- Collaborative end-effector force and pressure validation (ISO/TS 15066)