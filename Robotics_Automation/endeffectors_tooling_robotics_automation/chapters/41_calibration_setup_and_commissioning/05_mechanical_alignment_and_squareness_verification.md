## Mechanical Alignment and Squareness Verification

### Overview

**Mechanical alignment** is the geometric agreement between the physical features of an end-effector (mounting faces, pilots, dowel holes, tool axis, finger faces, suction-cup planes) and the coordinate frames the robot controller assumes. **Squareness verification** is the measurement that confirms two features are perpendicular (or parallel) within a stated tolerance.

Four terms are used throughout:

- **Flange frame (mechanical interface frame):** a frame at the center of the robot's mounting flange. Its Z axis normally coincides with the rotation axis of the last joint.
- **Tool Center Point (TCP):** the working point of the tool, expressed as an offset from the flange frame.
- **Tool frame:** a frame fixed at the TCP. TCP calibration computes its translation, and optionally its orientation, from robot poses.
- **Lever arm $L$:** the distance from the mounting interface to the working point. It converts every angular error into a lateral error.

**Why it matters.** TCP calibration compensates for a *known, stable* offset in the tool frame, but it cannot correct several errors:

- A tilted contact face, such as a gripper finger face or a suction-cup plane, still meets the part at the wrong angle even if the TCP position is perfect.
- An angular error that changes with how the tool is mounted (loose bolts, debris, a rocking adapter plate) makes the calibration unrepeatable.
- Misalignment that varies with temperature or load direction is not constant, so a one-time frame calibration cannot absorb it.
- Large misalignment consumes the robot's accuracy budget before the process starts.

Mechanical alignment should therefore be fixed and verified first, and the tool frame calibrated afterwards.

### Features and Geometric Tolerances

Geometric tolerancing terms follow the common definitions in ISO 1101 and ASME Y14.5 [Unverified: wording differs slightly between standards and editions].

| Feature | Meaning | Typical instrument |
| --- | --- | --- |
| **Flatness** | A surface lies between two parallel planes | Surface plate, indicator, feeler gauge |
| **Perpendicularity (squareness)** | A surface or axis is at 90° to a datum | Precision square, indicator on a rotating axis, inclinometer |
| **Parallelism** | A surface or axis is parallel to a datum | Gauge pins and blocks, indicator, micrometer |
| **Coplanarity** | Several contact points (cups, pads) lie in one plane | Plane fit to measured heights, surface plate with height gauge |
| **Radial runout (TIR)** | Total indicator reading of a surface rotated about a datum axis | Dial indicator on a rotating joint |
| **Face (axial) runout** | Axial wobble of a face rotated about an axis | Dial indicator at a known radius |
| **Concentricity or coaxiality** | Axes coincide | Indicator at two stations on a mandrel |
| **Position** | A feature (hole, dowel, finger) lies at its nominal location | CMM, gauge pins, optical measurement |

**Datum structure.** An alignment check needs a datum. For an end-effector the primary datum is the **mounting face** against the flange (or the master plate of a tool changer), and the secondary datum is the **pilot diameter** or locating dowels. The tool axis, finger faces, and cup plane are all measured relative to these two.

**Standard flange interface.** Robot flanges follow ISO 9409-1 (plates). It defines a mounting face, a pilot, a bolt circle, and a dowel hole [Unverified: designations and dimensions depend on edition and flange size]. Always use the robot manufacturer's flange drawing for the real dimensions.

### Mathematical Model

**Angle to lateral error.** An angular error $\varepsilon$ between the physical tool axis and the axis the controller assumes produces, at distance $L$ along the tool:

$$e = L\tan\varepsilon \approx L\,\varepsilon \quad (\varepsilon \text{ in rad})$$

Inverting this gives the angular tolerance for an allowed lateral error $e_{max}$:

$$\varepsilon_{max} = \arctan\left(\frac{e_{max}}{L}\right)$$

Useful conversions: $1\ \text{mrad} = 0.0573°$, and 1 mrad corresponds to 0.1 mm over a 100 mm span.

**Squareness from an indicator.** If an indicator shows a difference $\Delta$ over a measured span $D$:

$$\varepsilon = \arctan\left(\frac{\Delta}{D}\right)$$

**Radial runout and eccentricity.** For a surface rotated about a datum axis, the total indicator reading (TIR) is twice the eccentricity $e$ of the surface axis relative to the rotation axis (for a perfectly round surface):

$$\mathrm{TIR} = 2e$$

**Face runout and tilt.** A face tilted by angle $\alpha$ relative to the plane perpendicular to the rotation axis shows an axial wobble at radius $r$ of:

$$\mathrm{TIR}_{face} = 2\,r\,\alpha \quad\Rightarrow\quad \alpha = \frac{\mathrm{TIR}_{face}}{2r}$$

**Tool axis fit from two or more stations.** Measure a test mandrel at axial stations $z_k$ measured from the flange face. At each station the eccentricity is a 2D vector $e_k$. For an axis with offset $e_0$ at the flange face and a tilt vector $\varepsilon$:

$$e(z) = e_0 + \varepsilon\,z$$

With four indicator readings $r_0, r_{90}, r_{180}, r_{270}$ taken at joint angles 0°, 90°, 180°, 270°, the eccentricity vector at one station is (up to a consistent sign convention for the indicator direction):

$$e_x = \frac{r_0 - r_{180}}{2}, \qquad e_y = \frac{r_{90} - r_{270}}{2}$$

With two stations, the tilt vector is $\varepsilon = (e_2 - e_1)/(z_2 - z_1)$. With more stations, solve by least squares. The lateral error at a working point at distance $z_t$ is $\lVert e_0 + \varepsilon z_t\rVert$.

Using only the *magnitudes* of TIR at two stations is valid only if offset and tilt are in the same angular direction, so the vector form is preferred.

**Interface gaps.** A feeler-gauge gap $g$ measured at the edge of a mounting plate across a span $S$ gives a rocking angle $\varepsilon = \arctan(g/S)$. Shim thickness to cancel a tilt $\alpha$ across bolt spacing $S$ is $t = S\tan\alpha$.

**Tolerance stack-up.** A tool is a chain of interfaces: flange to adapter, adapter to gripper body, body to finger. For per-interface tilts $\varepsilon_i$:

$$\varepsilon_{worst} = \sum_i \varepsilon_i, \qquad \varepsilon_{RSS} = \sqrt{\sum_i \varepsilon_i^2}$$

The root-sum-square (RSS) value is a realistic estimate only when the errors are independent and randomly oriented [Inference]. The worst-case sum is the safe bound.

**Finger parallelism.** With gauge-pin widths $w_{base}$ and $w_{tip}$ measured at two positions a distance $\ell_f$ apart along the finger faces, the included angle between the faces is:

$$\theta_f = \arctan\left(\frac{w_{tip} - w_{base}}{\ell_f}\right)$$

**Process sensitivity examples.**

- **Peg-in-hole insertion.** For a peg of depth $\ell$ entering a hole with diametral clearance $c$, the small-angle jamming limit on tilt is approximately $\theta_{max} \approx c/\ell$.
- **Cosine error.** A displacement sensor or probe tilted by $\theta$ relative to the measured direction under-reads by approximately $L(1-\cos\theta)$.
- **Thermal growth.** A length $L$ of material with thermal expansion coefficient $\alpha_T$ grows by $\Delta L = \alpha_T L\,\Delta T$. Aluminum alloys are around $23\times10^{-6}$ per kelvin, so a 250 mm aluminum tool warmed by 10 K grows about 0.06 mm.
- **Gravity deflection of a cantilever tool.** For a tip load $F = mg$ on a uniform beam of length $L$, modulus $E$, and second moment of area $I$, the tip deflection is $\delta = FL^3/(3EI)$ and the tip slope is $\theta = FL^2/(2EI)$. This is why alignment can change with tool orientation.

### Geometry of Axis Misalignment

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 350" role="img" font-family="sans-serif" font-size="14">
<title>Tool Axis Tilt and Lateral TCP Error (svg_diagram)</title>
<text x="320" y="24" text-anchor="middle" fill="currentColor" font-size="16" font-weight="bold">Tool Axis Tilt and Lateral TCP Error (svg_diagram)</text>
<rect x="240" y="46" width="160" height="22" fill="none" stroke="currentColor" stroke-width="2" />
<text x="230" y="62" text-anchor="end" fill="currentColor">Flange face</text>
<line x1="320" y1="68" x2="320" y2="300" stroke="currentColor" stroke-width="1" stroke-dasharray="6 4" />
<text x="310" y="250" text-anchor="end" fill="currentColor">Flange axis (reference)</text>
<line x1="320" y1="68" x2="351" y2="286" stroke="currentColor" stroke-width="3" />
<text x="360" y="200" text-anchor="start" fill="currentColor">Physical tool axis</text>
<text x="336" y="132" text-anchor="start" fill="currentColor">ε</text>
<circle cx="351" cy="286" r="5" fill="currentColor" />
<text x="362" y="290" text-anchor="start" fill="currentColor">TCP at distance L</text>
<line x1="320" y1="308" x2="351" y2="308" stroke="currentColor" stroke-width="2" />
<line x1="320" y1="302" x2="320" y2="314" stroke="currentColor" stroke-width="2" />
<line x1="351" y1="302" x2="351" y2="314" stroke="currentColor" stroke-width="2" />
<text x="335" y="334" text-anchor="middle" fill="currentColor">Lateral error e = L tan ε</text>
</svg>

The tilt is exaggerated for clarity. A tilt of only 0.05° produces about 0.2 mm of lateral error at $L = 250$ mm.

### Sources of Misalignment

| Source | Typical effect | Mitigation |
| --- | --- | --- |
| Dirt, burrs, paint, or sealant on mating faces | Rocking, tilt, non-repeatable seating | Clean and deburr, inspect with a straightedge or feeler gauge |
| Nicked or damaged pilot or dowel holes | Lateral offset, wobble | Replace pins, repair or replace the flange or plate |
| Loose dowel fit or oversized dowel holes | Lateral play, repeatability loss | Use the specified fit, replace worn dowels |
| Uneven fastener preload or wrong tightening order | Face distortion, tilt | Torque in a star pattern in stages, to the specified value |
| Non-flat or non-parallel adapter plate | Built-in tilt | Inspect incoming parts, rework or reject |
| Bent tool, extension, or fingertip after a collision | Axis tilt, offset | Mechanical inspection and straightening or replacement |
| Worn or loosened tool-changer coupling | Repeatability loss | Inspect, clean, and service per the vendor manual |
| Finger or jaw guide wear (gripper) | Finger non-parallelism, play | Replace guides, check backlash |
| Temperature gradients | Differential expansion | Allow thermal stabilization, check at working temperature |
| Gravity and payload deflection | Pose-dependent tilt | Check in more than one tool orientation |

### Measurement Methods

Controller menu names, joint-jog modes, and accuracy figures vary by vendor and model. Confirm them in the installed manual. Instrument resolutions below are typical orders of magnitude [Unverified as universal values] and depend on equipment, setup, and operator.

#### A. Preconditions

1. **Mechanical safety:** put the robot in a manual, reduced-speed mode and secure the area. Support heavy tools before loosening bolts.
2. **Stable environment:** allow the robot and tool to reach working temperature, and avoid drafts and direct heat on the setup.
3. **Clean datums:** clean the flange face, pilot, adapter faces, and dowels. Inspect every mating surface for damage.
4. **Calibrated instruments:** use instruments in calibration, with a known resolution.
5. **Reduced uncertainty:** the measurement uncertainty should be a small fraction of the tolerance being checked. A test accuracy ratio of about 4:1 is a common guideline [Unverified as a universal requirement].

#### B. Mating-surface and Interface Inspection

**Visual and touch inspection.** Look for burrs, scratches, raised edges around dowel holes, and corrosion. Run a fingernail across edges.

**Rocking check.** Seat the adapter plate (or gripper) on the flange with the specified fasteners hand-tight. Probe the gap around the perimeter with feeler gauges. A gap $g$ over a span $S$ is a tilt of $\arctan(g/S)$. Tighten in a star pattern in 2 or 3 stages to the specified torque and check again. A gap that appears or grows during tightening indicates a non-flat surface.

**Dowel check.** Confirm the dowel type and fit, and that the dowels seat fully without forcing. A dowel that needs force to seat is a sign of damaged holes or contamination.

#### C. Flange Pilot and Face Runout (Bare Robot Reference)

Measure the robot's own flange before installing the tool. This isolates the robot's contribution from the tool's.

1. Fix a dial indicator on a stable magnetic base or stand attached to a rigid surface.
2. Touch the pilot diameter radially and rotate the last joint slowly through a full turn (using the joint jog mode). Rotate in one direction only to avoid backlash. Record TIR.
3. Touch the flange face axially at a known radius $r$ and rotate. Record $\mathrm{TIR}_{face}$ and compute $\alpha = \mathrm{TIR}_{face}/(2r)$.
4. Compare with the robot manufacturer's flange tolerances [Unverified: values are model specific]. If the flange itself is out of tolerance, no tool alignment will fix it.

#### D. Tool Axis Runout with a Test Mandrel

A precision test mandrel or ground pin of known straightness is mounted on the tool in place of (or along with) the working feature. Its axis stands in for the tool axis.

1. Mount the mandrel so its axis is nominally coaxial with the flange axis.
2. Set up an indicator on a fixed stand touching the mandrel radially at station $z_1$.
3. Rotate the last joint through 360°. Record the readings at 0°, 90°, 180°, and 270° (or record the full TIR plus the maximum direction). Repeat at a second station $z_2$, and ideally a third.
4. Compute the eccentricity vectors, fit $e(z)=e_0+\varepsilon z$, and evaluate the lateral error at the working distance.
5. Separate contributions by measuring step by step: bare flange, then flange with adapter plate, then with the gripper body, then with the fingers or mandrel. The step where the error jumps identifies the guilty interface.

**Limitation.** Rotating the last joint measures alignment to the robot's last-joint rotation axis. The flange pilot is concentric with that axis only within the manufacturer's tolerance, which the bare-flange measurement in section C quantifies.

#### E. Squareness of Tool Faces

**Surface plate and precision square.** Place the tool (or a removable tool section) on a granite surface plate and compare the contact face with a precision square. Granite plates are specified by flatness grade (ISO 8512-2 is one reference for grades [Unverified: edition and grade table]). Sweep a height gauge or indicator over a span $D$ and compute $\varepsilon = \arctan(\Delta/D)$.

**Indicator against a reference face.** With the robot stationary, a tool-mounted indicator can sweep across a reference block or plate. Move the robot a short distance along a path parallel to the reference and read the change. Because the robot's own path error and the reference's orientation are included, repeat the measurement with the tool removed or rotated 180° to separate them where possible.

**Electronic inclinometer or level.** Place the instrument on the tool face and on the flange face (or master plate) in the same robot posture, and subtract. A typical resolution is a few arc-seconds to tens of arc-seconds depending on the instrument [Unverified]. Gravity-referenced instruments measure tilt about horizontal axes only. They cannot measure rotation about a vertical axis.

**Autocollimator or laser alignment.** Used for very small angular tolerances. These instruments measure the angle of a reflective face relative to the optical axis.

#### F. Gripper Finger Parallelism and Symmetry

1. Close the fingers on gauge blocks or pins of known size at the base of the finger faces (near the guides) and at the tip (near the pad).
2. Measure the gripped width at both positions with a micrometer or caliper, or compare gauge sizes. Compute the included angle $\theta_f$.
3. Repeat at a second stroke position (for example near fully open and near the working width) to check guide wear or non-linearity.
4. **Symmetry check (centering grippers).** Verify that each finger reaches the same distance from the gripper centerline. Grip a precision gauge and measure the part-center offset relative to the tool axis.
5. **Backlash check.** Push and pull a finger by hand (power off, pressure released where appropriate) and read play with an indicator.

#### G. Suction Cup and Pad Coplanarity

1. Measure the height of each cup lip or pad face relative to a common datum, using a height gauge on a surface plate or a tool-mounted indicator over a flat plate.
2. Fit a plane to the points, compute each point's residual, and report **coplanarity** (maximum minus minimum residual) and the plane's tilt relative to the tool mounting face.
3. Compare with the cups' compliance stroke. A bellows cup can absorb height differences up to a fraction of its stroke, while flat cups need tighter coplanarity.
4. Verify contact with pressure-sensitive film or a feeler gauge on a flat reference plate. Check the seal visually and with vacuum level readings.

#### H. Linear Axis-Direction Check with the Robot

This check combines the tool's alignment with the robot's linear-motion accuracy and the stored tool frame.

1. Fix an indicator on a stand touching the side of the test mandrel.
2. Using the tool-coordinate jog mode, move along the stored tool Z axis over a stroke $L$ (for example 100 to 200 mm), and read the lateral drift. Repeat with a second indicator 90° around the mandrel.
3. A drift $\Delta$ over a stroke $L$ implies an axis tilt of $\arctan(\Delta/L)$ between the physical axis and the stored tool Z.
4. If the physical tool axis is aligned and the drift persists, suspect the stored tool orientation or the robot's linear accuracy.

#### I. Tool Changers

- Check the master plate mounting on the flange the same way as any adapter (face, pilot, dowels, torque).
- Check the tool plate mounting on each tool.
- Measure the **coupled** alignment with the mandrel method for each tool. Repeat several couple and uncouple cycles and record the scatter, which gives the changer's repeatability in your setup [Inference: manufacturers publish nominal repeatability, but installed values depend on mounting and wear].
- Check that locking features, seals, and signal pins seat fully, and keep the coupling faces clean.

#### J. External Metrology

| Method | Measures | Indicative capability | Notes |
| --- | --- | --- | --- |
| Dial or digital indicator | Runout, local deviation | 0.01 mm resolution typical, finer with some types | Needs a stable stand and a smooth surface |
| Gauge pins and blocks, micrometer | Widths, parallelism of finger faces | Micrometer-level | Quick and traceable |
| Electronic level or inclinometer | Tilt about horizontal axes | Arc-second to tens of arc-seconds [Unverified] | Gravity referenced only |
| Autocollimator, laser alignment | Small angles on reflective faces | Arc-second class [Unverified] | Needs a mirror face |
| CMM | Full geometry of removable tools | Micrometer class | Tool must be removed from the robot |
| Portable articulated arm or laser tracker | Tool geometry in place | Tens of micrometers or better [Unverified] | Needs registration to the robot base frame |
| Camera or laser tip detection | Tip position, finger position | Setup dependent | Needs camera-to-robot registration |

When an external instrument measures a feature, its coordinate system must be related to the robot base frame, and that registration adds to the uncertainty.

### Tolerance Allocation

Alignment tolerances should be derived from the process, not picked arbitrarily.

1. **State the process requirement:** the maximum lateral error $e_{max}$ at the working point, or the maximum angular error at the contact face.
2. **Convert to an angle:** $\varepsilon_{max} = \arctan(e_{max}/L)$.
3. **Allocate to interfaces:** divide the budget among flange to adapter, adapter to body, body to finger or cup. Tighter allocation goes to the interfaces that are hardest to improve.
4. **Check by stack-up:** worst-case for safety-critical or unrepeatable cases, RSS for a typical estimate.
5. **Convert to a measurement:** for an indicator over span $D$, the readable deviation is $D\tan\varepsilon_{max}$.
6. **Reserve margin** for wear and re-assembly. A margin of 10 to 20 percent is a common practice [Unverified as universal].

**What drives the requirement for different processes**

| Process | Sensitive quantity | Governing relation |
| --- | --- | --- |
| Peg-in-hole or press-fit insertion | Tilt of tool axis against hole axis | $\theta_{max}\approx c/\ell$ (small angle) |
| Vacuum picking | Cup plane against part surface | Coplanarity within the cup's compliance, seal integrity |
| Gripping of flat or prismatic parts | Finger-face parallelism | $\theta_f$ small enough that contact is across the full pad |
| Screwdriving, drilling, deburring | Tool axis against workpiece normal | Lateral error $L\tan\varepsilon$ and side load |
| Dispensing, welding | TCP position and torch angle | Lateral error and stand-off error |
| Probing, laser inspection | Probe axis against measured direction | Cosine error $L(1-\cos\theta)$ |

Remote-center compliance devices and floating mounts widen the capture range for insertion but do not replace a well-aligned mounting. They also add compliance that can degrade positioning accuracy.

### Verification Workflow

```mermaid
flowchart TD
    A["Define process tolerance and lever arm"] --> B["Derive angular tolerance and indicator limits"]
    B --> C["Inspect and clean mating surfaces and dowels"]
    C --> D["Measure bare flange pilot and face runout"]
    D --> E{"Flange within tolerance?"}
    E -- "No" --> F["Report robot flange issue to the manufacturer"]
    E -- "Yes" --> G["Mount adapter and tool in torque stages"]
    G --> H["Rocking check with feeler gauge"]
    H --> I["Measure tool axis with mandrel at two or more stations"]
    I --> J{"Axis error within allocated limit?"}
    J -- "No" --> K["Isolate interface by incremental build-up and correct it"]
    K --> G
    J -- "Yes" --> L["Check finger parallelism or cup coplanarity"]
    L --> M{"Contact faces within limit?"}
    M -- "No" --> K
    M -- "Yes" --> N["Check in a second tool orientation for deflection"]
    N --> O["Calibrate tool frame and run reorientation check"]
    O --> P["Record results and release the tool"]
```

### Procedure for Mounting and Verifying a Tool

1. **Prepare.** Clean all faces, check dowels and fasteners, and confirm the fastener grade, length, and torque from the manufacturer's documentation.
2. **Measure the bare flange** (pilot runout and face runout) and record it as the robot's contribution.
3. **Fit the first interface** (adapter plate or tool-changer master plate). Seat the dowels, run the fasteners in by hand, and tighten in a star pattern in stages (for example about 30 percent, 60 percent, then full torque) [Inference: stage percentages are a common practice, not a universal rule]. Re-measure the rocking gap and the runout.
4. **Fit the next interface** (gripper or tool body) the same way and re-measure.
5. **Fit the working features** (fingers, cups, spindle, nozzle) and measure the tool axis with the mandrel, finger parallelism, or cup coplanarity as appropriate.
6. **Check in a second orientation.** Re-measure with the tool axis horizontal and vertical to expose gravity deflection and looseness.
7. **Correct** any out-of-tolerance interface (see the correction section), then repeat the measurement.
8. **Calibrate** the TCP (and tool orientation if needed) *after* the mechanical alignment is accepted, then verify with a reorientation test.
9. **Record** the measured values, instrument IDs, and the torque values used.

### Correction Methods

| Cause | Preferred correction | Notes |
| --- | --- | --- |
| Dirt or burrs | Clean, deburr, re-seat | Always the first step |
| Damaged dowel or hole | Replace dowels, repair or replace the part | Do not enlarge holes to force a fit |
| Non-flat adapter or plate | Re-machine or lap the mating face, or replace | Check the plate's flatness spec on drawings |
| Small residual tilt | Replace or rework the interface. A precision shim only where the manufacturer allows | $t = S\tan\alpha$ gives the shim size, but shims can add compliance and drift [Inference] |
| Bent tool | Replace or straighten with verification | A bent tool may have internal damage |
| Wrong fastener preload | Retorque in sequence | Use a calibrated torque tool |
| Worn guides or couplings | Service or replace | Follow the vendor procedure |
| Adjustable mounts | Adjust and lock, then re-measure | Check that locking does not shift the setting |

**Software compensation.** An orientation calibration of the tool frame can absorb a *stable* tilt of the tool axis so that the TCP moves correctly. It does **not** correct a tilted contact face (a finger face or cup plane at the wrong angle to the part), a rocking or non-repeatable interface, or a pose-dependent deflection. Fix those mechanically.

### Pose-Dependent and Environmental Effects

- **Gravity.** A long or heavy tool deflects differently in different orientations. Measure alignment with the flange axis vertical and horizontal, and in the orientation used for the critical operation.
- **Thermal.** Spindles, heated tools, and sun-exposed tooling grow and tilt. Verify at working temperature, and consider re-checking after a warm-up cycle.
- **Process loads.** Pressing, drilling, and screwing apply side forces. Elastic deflection under those loads adds to the geometric error [Inference: magnitude depends on tool stiffness].
- **Dress pack and cables.** Cable tension on a lightly mounted tool can tilt it. Route cables with slack and check alignment with cables attached.
- **Robot errors.** The robot's absolute accuracy and repeatability (commonly characterized per ISO 9283) set a floor under any alignment verification. They are separate from the tool's alignment.

### Implementation

**Alignment calculations (Python, NumPy)**

```python
import numpy as np

def eccentricity_vector(r0, r90, r180, r270):
    """Eccentricity (mm) at one station from indicator readings at 0/90/180/270 deg."""
    return np.array([(r0 - r180) / 2.0, (r90 - r270) / 2.0])

def fit_axis(z_stations, ecc_vectors):
    """
    Least-squares fit of e(z) = e0 + eps * z  (at least two stations).
    z_stations: (n,) axial distances from the flange face (mm)
    ecc_vectors: (n, 2) eccentricity vectors (mm)
    Returns e0 (mm), eps (rad), residual norms (mm).
    """
    z = np.asarray(z_stations, dtype=float)
    E = np.asarray(ecc_vectors, dtype=float)
    if len(z) < 2:
        raise ValueError("At least two stations are required")
    A = np.column_stack((np.ones_like(z), z))
    coef, *_ = np.linalg.lstsq(A, E, rcond=None)
    resid = np.linalg.norm(A @ coef - E, axis=1)
    return coef[0], coef[1], resid

def lateral_error_at(z_tcp, e0, eps):
    """Lateral distance (mm) of the physical axis from the flange axis at z_tcp."""
    return float(np.linalg.norm(e0 + eps * z_tcp))

def tilt_from_face_runout(tir_face, radius):
    """Face tilt (rad) from axial TIR measured at a radius."""
    return tir_face / (2.0 * radius)

def tilt_from_gap(gap, span):
    """Rocking angle (rad) from a feeler-gauge gap over a span."""
    return float(np.arctan(gap / span))

def shim_thickness(tilt_rad, spacing):
    """Shim thickness to cancel a tilt across a bolt spacing."""
    return float(spacing * np.tan(tilt_rad))

def stack_up(tilts):
    """Worst-case sum and RSS of independent interface tilts (rad)."""
    t = np.asarray(tilts, dtype=float)
    return float(t.sum()), float(np.sqrt((t ** 2).sum()))

def max_tilt_for_tolerance(e_max, length):
    """Angular tolerance (rad) for an allowed lateral error at a lever arm."""
    return float(np.arctan(e_max / length))

def indicator_reading_for_tilt(tilt_rad, span):
    """Indicator difference expected for a given tilt over a span."""
    return float(span * np.tan(tilt_rad))

def finger_parallelism(w_base, w_tip, length):
    """Included angle (rad) between finger faces from two width measurements."""
    return float(np.arctan((w_tip - w_base) / length))

def plane_fit(points):
    """
    Fit z = a*x + b*y + c to cup or pad heights (least squares in z).
    points: (n, 3) array of x, y, z in mm.
    Returns (a, b, c), residuals (mm), plane tilt (rad).
    """
    P = np.asarray(points, dtype=float)
    A = np.column_stack((P[:, 0], P[:, 1], np.ones(len(P))))
    coef, *_ = np.linalg.lstsq(A, P[:, 2], rcond=None)
    resid = P[:, 2] - A @ coef
    tilt = float(np.arctan(np.hypot(coef[0], coef[1])))
    return coef, resid, tilt

def max_insertion_tilt(diametral_clearance, depth):
    """Small-angle jamming limit (rad) for peg insertion."""
    return diametral_clearance / depth

def cosine_error(length, tilt_rad):
    """Under-read (same units as length) of a probe tilted from the measured direction."""
    return length * (1.0 - np.cos(tilt_rad))
```

### Worked Example

**Example**

A dispensing tool has its working point 250 mm from the flange face. The process allows at most 0.2 mm lateral error at the working point, and 0.15 mm of that is allocated to the flange-to-mandrel interface chain. A test mandrel is measured at stations 20 mm and 120 mm from the flange face.

```python
# 1. Tool axis from mandrel readings
e1 = eccentricity_vector(0.528, 0.506, 0.472, 0.494)
e2 = eccentricity_vector(0.368, 0.286, 0.232, 0.314)
e0, eps, resid = fit_axis([20, 120], [e1, e2])
print(np.round(e1, 6).tolist(), np.round(e2, 6).tolist())
print(np.round(e0, 6).tolist(), np.round(eps, 6).tolist())
print(round(float(np.degrees(np.linalg.norm(eps))), 4))
print(round(lateral_error_at(250.0, e0, eps), 4))

# 2. Tolerance conversion
eps_max = max_tilt_for_tolerance(0.2, 250.0)
print(round(eps_max, 6), round(float(np.degrees(eps_max)), 4),
      round(indicator_reading_for_tilt(eps_max, 100.0), 3))

# 3. Face runout and shim
tilt = tilt_from_face_runout(0.04, 50.0)
print(round(tilt, 6), round(shim_thickness(tilt, 80.0), 4))

# 4. Stack-up of three interfaces
worst, rss = stack_up([0.0002, 0.0003, 0.0004])
print(round(worst * 250, 4), round(rss * 250, 4))

# 5. Finger parallelism
theta_f = finger_parallelism(30.00, 30.06, 50.0)
print(round(theta_f, 6), round(float(np.degrees(theta_f)), 4))

# 6. Vacuum cup coplanarity
pts = [(40, 30, 0.00), (-40, 30, 0.05), (-40, -30, 0.02), (40, -30, -0.01)]
coef, res, tilt_p = plane_fit(pts)
print(round(float(coef[0]), 6), round(float(coef[1]), 6), round(float(coef[2]), 4))
print(np.round(res, 6).tolist(), round(float(np.ptp(res)), 4),
      round(float(np.degrees(tilt_p)), 4))

# 7. Insertion tilt limit
t_ins = max_insertion_tilt(0.05, 20.0)
print(round(t_ins, 4), round(float(np.degrees(t_ins)), 4))
```

**Output**

Up to floating-point rounding and print formatting:

```plaintext
[0.028, 0.006] [0.068, -0.014]
[0.02, 0.01] [0.0004, -0.0002]
0.0256
0.1265
0.0008 0.0458 0.08
0.0004 0.032
0.225 0.1346
0.0012 0.0688
-0.0005 0.000333 0.015
[-0.005, 0.005, -0.005, 0.005] 0.01 0.0344
0.0025 0.1432
```

**Interpretation**

- **Tool axis.** The fit gives an offset of $(0.020, 0.010)$ mm at the flange face and a tilt vector of $(0.0004, -0.0002)$ rad, a magnitude of $4.47\times10^{-4}$ rad (0.0256°). At the 250 mm working point the physical axis is $\lVert(0.02+0.0004\cdot250,\ 0.01-0.0002\cdot250)\rVert = \lVert(0.12,\ -0.04)\rVert \approx 0.1265$ mm from the flange axis. That is inside the 0.15 mm allocation, with about 16 percent margin, so the interface chain passes.
- **Tolerance conversion.** A total allowable 0.2 mm at 250 mm corresponds to 0.8 mrad (0.0458°), which an indicator across a 100 mm span would show as a 0.08 mm difference. The measured 0.447 mrad tilt is about 56 percent of that figure.
- **Face runout.** A 0.04 mm face TIR at a 50 mm radius is a tilt of 0.4 mrad. Cancelling it across an 80 mm bolt spacing would take a 0.032 mm shim, but whether shimming is acceptable depends on the interface design. Re-lapping or replacing the part is often preferable.
- **Stack-up.** Three interface tilts of 0.2, 0.3, and 0.4 mrad give 0.225 mm lateral at 250 mm in the worst case but about 0.135 mm by RSS. Use the worst-case value when the tilts are not independent, such as when one plate warp feeds the next.
- **Finger parallelism.** Gauge widths of 30.00 mm at the base and 30.06 mm at the tip over a 50 mm finger length give an included angle of 1.2 mrad (0.0688°), meaning the pad touches the part along an edge rather than across its face.
- **Cup plane.** The best-fit plane tilts 0.0344° relative to the mounting datum, and the cup lips deviate by $\pm0.005$ mm from it, so the coplanarity is 0.01 mm. That is far below the compliance stroke of typical bellows cups [Inference: confirm against the actual cup datasheet]. The plane tilt is the figure that matters for orientation relative to the part surface.
- **Insertion.** For a hole with 0.05 mm diametral clearance and 20 mm insertion depth, the small-angle tilt limit is about 2.5 mrad (0.143°). A 0.447 mrad tool tilt uses roughly 18 percent of that limit.

### Documentation and Acceptance

Record the measurement so a later re-check can detect change.

```json
{
  "tool_id": "TOOL_05",
  "date": "YYYY-MM-DD",
  "trigger": "new installation",
  "datum": "flange face and pilot",
  "lever_arm_mm": 250,
  "bare_flange": {"pilot_tir_mm": 0.01, "face_tir_mm_at_r50": 0.01},
  "mandrel_stations_mm": [20, 120],
  "axis_tilt_deg": 0.0256,
  "lateral_error_at_tcp_mm": 0.1265,
  "allocated_limit_mm": 0.15,
  "finger_parallelism_deg": 0.0688,
  "fastener_torque": "per manufacturer, star pattern, staged",
  "instrument_ids": ["INDICATOR_12", "MANDREL_03"],
  "result": "pass",
  "second_orientation_checked": true
}
```

**Acceptance criteria example:** each interface within its allocated tilt, tool-axis lateral error at the working point within the allocated limit in both tool orientations, finger or cup geometry within limit, and results repeatable after removing and re-seating the tool.

**Repeatability.** Remove and re-mount the tool two or three times (or couple and uncouple a tool changer) and repeat the measurement. Scatter between runs indicates contamination, a loose fit, or a changer problem, and it limits what a single successful measurement means.

### Safety Considerations

- Perform all jogging in a reduced-speed manual mode, with a clear area, and keep the enabling device in hand.
- Support heavy tools with a lift or stand before loosening fasteners, and de-energize, depressurize, or lock out the tool's power and air before servicing.
- Indicator stands, magnetic bases, and mandrels near the robot are collision hazards. Check clearances and jog slowly toward them.
- Rotating the last joint with cables attached can wind them. Check the allowed rotation range and the dress pack slack.
- Use appropriate eye safety for lasers, and follow the class rules for alignment lasers.
- After a collision, inspect the tool, flange, and dowels mechanically before measuring or recalibrating, because a bent or cracked part should be replaced and not adjusted.
- Where the TCP geometry feeds safety-rated speed or position monitoring, repeat the safety configuration verification after any tool change. Behavior is controller specific, so consult the vendor safety manual.

### Troubleshooting

| Symptom | Likely cause | Action |
| --- | --- | --- |
| Runout changes each time the tool is re-seated | Contamination, burr, loose dowel fit | Clean, deburr, replace dowels, re-torque in sequence |
| Rocking gap appears during tightening | Non-flat plate or uneven preload | Check flatness, correct the plate, retorque in stages |
| Large error from the bare flange | Robot flange damage or an indicator setup error | Re-check the setup, then contact the robot manufacturer |
| Error jumps at one interface during incremental build-up | That interface is out of tolerance | Rework or replace that component |
| Tool axis passes with the flange vertical but fails horizontal | Gravity deflection or looseness | Stiffen the tool, shorten the lever arm, re-check preload |
| Axis error grows with warm-up | Thermal growth or distortion | Verify at working temperature, add thermal stabilization |
| Finger faces not parallel | Guide wear, bent finger, loose fingertip | Inspect the guides, replace worn parts, re-seat the fingers |
| Uneven suction-cup contact | Cup plane tilt or poor coplanarity | Re-seat the cup plate, adjust or replace cups, verify the plate flatness |
| Linear tool-axis jog drifts sideways | Axis tilt, or a wrong stored tool orientation | Compare with the mandrel result, then recalibrate the tool frame |
| Tool-changer coupling shows scatter | Contamination or wear | Clean, inspect and service per the vendor manual |
| Part marks or jams on insertion | Tool tilt exceeds the process limit | Compare with $c/\ell$, correct the alignment, review compliance devices |

### Best Practices

- Define the process tolerance first and convert it to an angular and an indicator limit before measuring.
- Measure the bare flange as the robot's reference, then build up interface by interface so errors can be isolated.
- Use a test mandrel and the four-reading vector method at two or more stations instead of relying on a single TIR value.
- Clean and inspect every mating surface, and tighten fasteners in a star pattern in stages to the specified torque with a calibrated tool.
- Check alignment in at least two tool orientations and at working temperature.
- Fix mechanical errors mechanically. Use tool-frame orientation calibration only for stable offsets that cannot cause contact-face errors.
- Verify finger parallelism and cup coplanarity separately from the tool axis.
- Keep measurement uncertainty well below the tolerance, and note the instrument IDs.
- Re-verify after collisions, tool or finger changes, changer service, and at scheduled intervals for wear-prone tooling.
- Record the results and keep them with the tool's calibration history.

**Key Points**

- Alignment errors convert to lateral error at the working point as $e = L\tan\varepsilon$, so long tools amplify small angles.
- Datum features are the flange face and pilot. The tool axis, finger faces, and cup plane are all verified against them.
- A test mandrel measured at two or more stations, with eccentricity vectors from four readings, gives the tool axis offset and tilt.
- Interface errors stack. Worst-case summation is the safe bound, and RSS applies only to independent errors.
- Software tool-frame calibration cannot correct a tilted contact face or a non-repeatable mounting.
- Gravity, temperature, and process loads change alignment, so checks should cover the real operating conditions.

**Conclusion**

Reliable end-effector performance starts with geometry that is verified and not assumed. Deriving the tolerance from the process, measuring from the flange datum with a mandrel and indicators, and checking each interface and contact face separately make errors visible and traceable. Correcting them mechanically, then calibrating the tool frame and keeping a measurement record, gives a tool whose behavior stays predictable across reassembly, wear, and temperature.

**Related Topics**

- TCP calibration methods and tool frame verification
- Payload and center of gravity identification
- Gripper teaching and parameter setup
- Tool changer alignment, repeatability, and maintenance
- Fastener preload, torque sequencing, and dowel pin fits
- Remote center compliance and floating mounts
- Robot accuracy and repeatability testing (ISO 9283)
- Laser tracker and portable CMM measurement of end-effectors
- Thermal and deflection compensation for long tools