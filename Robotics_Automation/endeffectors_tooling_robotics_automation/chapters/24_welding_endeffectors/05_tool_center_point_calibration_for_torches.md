## Tool Center Point Calibration for Torches


### Overview and Scope

The tool center point (TCP) of a welding torch is the reference point, expressed in the robot flange frame, that the controller drives along the programmed seam. For arc welding it is usually the wire tip (MIG/MAG), the electrode tip (TIG), or a defined point relative to the nozzle (plasma). TCP calibration is the procedure that measures the rigid transform between the robot flange and that point (and, for welding, the torch axis orientation) so that commanded Cartesian poses produce the intended tip positions and torch angles.

- **Position calibration** determines the translation $\mathbf{p}$ from the flange origin to the tip.
- **Orientation calibration** determines the rotation $\mathbf{R}$ that aligns the tool $z$-axis with the wire or electrode axis (and the tool $x$-axis with the desired travel or work-angle reference).
- **Verification** checks that an existing TCP is still valid after a collision, consumable change, or torch swap.
- **Automatic calibration and correction** uses sensors (light curtains, lasers, cameras, touch probes) to measure the tip and update the tool frame without operator touch-up.

**Key Points**

- Welding tolerances are tight. A TCP error of 1 mm translates directly into wire-aim error, and for thin sheet or narrow grooves this can decide between a good weld and a defect.
- TCP is not a one-time setting. Contact tip changes, wire stickout variation, bent necks, loosened clamps, and collisions all shift it.
- Orientation errors matter as much as position errors. A few degrees of axis error changes work and travel angles and makes the TCP position error grow with distance from the flange.
- Calibration accuracy is limited by the robot's own kinematic accuracy (repeatability is far better than absolute accuracy), so the calibration poses should resemble the welding poses.
- Verification strategy (interval, tolerance, automatic or manual) is part of the process design, not an afterthought.
- Procedures, accuracy figures, and menu names vary by robot manufacturer and model, so confirm against the controller documentation.

### Coordinate Frames and the Tool Transform

Let $T_{base}^{flange}$ be the flange pose in the robot base frame (computed from joint angles by forward kinematics) and $T_{flange}^{tcp}$ the fixed tool transform. The TCP pose in the base frame is:

$$T_{base}^{tcp}=T_{base}^{flange}\,T_{flange}^{tcp}$$

where each $T$ is a $4\times4$ homogeneous transform:

$$T=\begin{bmatrix}\mathbf{R}&\mathbf{p}\\\mathbf{0}^T&1\end{bmatrix}$$

Calibration estimates $T_{flange}^{tcp}$ (or its position part $\mathbf{p}$ and orientation part $\mathbf{R}$). For a wire-tip TCP, the convention in most welding cells is:

- **Origin** at the wire end.
- **$z$-axis** along the wire, pointing from the torch toward the workpiece.
- **$x$-axis** in the torch-neck plane, or aligned to the travel direction, as defined by the robot brand's welding convention.

**Sensitivity of the tip to orientation error.** A small rotation error $\delta\theta$ about an axis perpendicular to the tool axis displaces the tip by approximately

$$\delta p\approx \ell\,\delta\theta$$

where $\ell$ is the distance from the rotation center (typically the wrist center) to the tip. For $\ell=250$ mm and $\delta\theta=1°\approx0.01745$ rad, $\delta p\approx4.4$ mm. This explains why a rough visual axis alignment cannot be rescued by a precise position measurement: the error grows with lever arm.

**Two-part error model.** The total tip error at a commanded pose has three sources:

1. **TCP calibration error** (error in $T_{flange}^{tcp}$).
2. **Robot absolute accuracy error** (kinematic model error, compliance, thermal growth).
3. **Workpiece and fixture position error** (frame calibration).

Only the first is addressed by TCP calibration, but the method chosen determines how much of the second leaks into it (see the discussion of pose selection below).

### Sources of TCP Drift in Welding Cells

| Event | Effect on TCP | Typical response |
| --- | --- | --- |
| Contact tip replacement | Changes tip end position along the axis and possibly wire exit direction | Re-measure or re-verify |
| Wire cut or stickout change | Changes wire-tip position along the wire axis | Wire cutter plus feed-out calibration, verify |
| Nozzle replacement or heavy spatter | Affects nozzle-referenced TCP (plasma, nozzle-relative definitions) | Clean and verify |
| Neck bent after a collision | Shifts position and rotates axis | Full recalibration, inspect the neck |
| Collision sensor trip and reset | Possible offset of the torch relative to the flange | Verify, recalibrate if outside tolerance |
| Loose clamp or fastener | Slow or sudden shift | Tighten, recalibrate |
| Torch change or quick-change coupling | Repeatability limited by the coupling | Verify after every swap |
| Thermal growth of torch and robot | Small, gradual drift during long runs | Periodic verification |
| Wire curvature (cast) | Wire exits at an angle to the tip bore axis | Straighten, or calibrate on the actual wire |
| TIG tungsten regrind | Changes electrode stickout | Re-set stickout, verify |

The sensitivity of the tip to a bend in the neck is the same lever-arm relationship as above: a 1° bend with 150 mm between the bend and the tip moves the tip by roughly 2.6 mm.

### Calibration Methods

#### Manual Touch-Up to a Fixed Point

The operator jogs the torch tip to the same fixed reference point (a sharp cone, a pointer mounted on a fixture) from several different orientations. The controller then solves for the tool offset that keeps the reference point stationary.

- **Number of poses.** Four-point (XYZ) methods use four orientations. Six-point methods add orientation information, with extra points defining the tool $z$ and $x$ directions.
- **Operator skill.** Accuracy depends on how precisely the operator aligns the tip with the point, so use magnification or a fixed visual aid.
- **Pose diversity.** The orientations should differ substantially (large angular spread about different axes). Poses that are nearly the same make the solution ill-conditioned.

#### Mathematical Formulation (Sphere Fitting)

For $n$ touches of the same fixed point $\mathbf{q}$ (unknown, in the base frame) with flange poses $(\mathbf{R}_i,\mathbf{t}_i)$ from the robot and unknown tool offset $\mathbf{p}$ (in the flange frame):

$$\mathbf{R}_i\,\mathbf{p}+\mathbf{t}_i=\mathbf{q},\qquad i=1,\dots,n$$

Subtracting the first equation from each other equation eliminates $\mathbf{q}$:

$$(\mathbf{R}_i-\mathbf{R}_1)\,\mathbf{p}=\mathbf{t}_1-\mathbf{t}_i$$

Stacking the $n-1$ equations gives a linear least-squares problem $\mathbf{A}\mathbf{p}=\mathbf{b}$ with $\mathbf{A}\in\mathbb{R}^{3(n-1)\times3}$, solved by

$$\mathbf{p}=\left(\mathbf{A}^T\mathbf{A}\right)^{-1}\mathbf{A}^T\mathbf{b}$$

In practice the solution uses a stable method (QR or SVD), and the point $\mathbf{q}$ is recovered by averaging $\mathbf{R}_i\mathbf{p}+\mathbf{t}_i$. The **residual** of the fit, the spread of the computed $\mathbf{q}_i$ values, is a direct quality measure: a large residual indicates poor touching, loose clamping, or flange pose error.

**Conditioning.** The matrix $\mathbf{A}$ is well conditioned only when the rotation differences $\mathbf{R}_i-\mathbf{R}_1$ span all three directions. If every pose differs only by a rotation about one axis, the component of $\mathbf{p}$ along that axis is unobservable. This is why the poses must be spread about at least two non-parallel axes.

#### Orientation Calibration (Tool Axes)

Position alone does not define the torch axis. Common approaches:

- **Two-point axis method.** After the tip position is known, move the tip to a second reference point along the wire axis (for example, by aligning the wire with a straight edge or pin), and define $z$ from the vector between them.
- **Three-point or six-point method.** Touch a reference, then move along the desired $+z$ (approach) direction to define the axis, then along the desired $+x$ direction to define the plane.
- **Align-to-world method.** Orient the tool so the wire is parallel to a known world axis (checked with a gauge or sight line), then record the flange pose to fix $\mathbf{R}$.
- **Calibration block or fixture.** A machined fixture with defined pocket and pin features sets both position and axis in one seating.

For a wire that is not straight (cast or bent near the tip), define the TCP axis along the contact tip bore axis or an average wire direction, and accept the residual aim error, or straighten the wire by trimming a short stickout.

#### Fixed Pointer and Gauge Methods

A rigid cone or pointer with a known position in the cell is used for repeated manual touch-up, and a check gauge (a hole or fork) can test TCP alignment quickly. Gauge methods are fast and support go/no-go checks in production but give limited numerical output.

#### Automatic TCP Calibration Stations

A dedicated station measures the tip without operator action:

| Sensor type | Principle | Strengths | Limitations |
| --- | --- | --- | --- |
| Light curtain (through-beam) | The tip breaks beams from two or more perpendicular directions | Fast, no contact, good repeatability | Spatter, smoke, and wire fineness affect detection; needs clean optics |
| Laser beam-break or laser line | Tip interrupts a laser sheet or is profiled | High precision, measures tip position and sometimes angle | Reflection on bright surfaces, alignment of optics |
| Camera (vision) | Images of the tip from two or more directions | Can measure position and axis angle, tolerant of different tips | Lighting, arc light and spatter control, calibration of cameras |
| Inductive or contact probe | Tip touches a proximity sensor or conductive pad | Simple, cheap | Contact wear, limited to position check, risk of spatter buildup |
| Electrical touch-sensing | Low-voltage contact between wire and reference pad | Uses existing power source capability | Needs clean, straight wire; contaminated surfaces give false contacts |

An automatic station typically runs a sequence: present the tip to the sensor from several directions, compute the actual tip position (and optionally axis), compare with the stored TCP, and either correct the tool frame (if within a correction window) or alarm (if outside).

#### Touch Sensing with the Wire

The power source applies a low sensing voltage to the wire, and the controller registers contact when the wire touches a grounded reference. Probing a fixed reference surface from several directions locates the tip relative to that reference.

- **Wire must be straight and cut to length.** A bent or ball-ended wire gives position error.
- **Reference surface condition.** Oil, scale, and oxide produce false or delayed contact. Use a clean, dedicated target.
- **Touch speed.** Slow approach reduces overshoot error, which is determined by the detection latency and speed:

$$\delta_{touch}\approx v\,\tau$$

where $v$ is the approach speed and $\tau$ the total detection and stop latency. For $v=10$ mm/s and $\tau=20$ ms, the overshoot is about 0.2 mm, and this becomes a systematic offset if the approach direction is always the same, so approach from several directions or compensate.

#### Vision-Based and Seam-Sensor-Based Calibration

Laser line sensors mounted near the torch (for seam tracking) need their own calibration, mapping sensor coordinates to the TCP frame (often called hand-eye calibration). A common procedure measures a known target (sphere or step block) from multiple poses, then solves for the transform between sensor and tool. An error in TCP propagates into tracking corrections, so calibrate the TCP first and the sensor second.

### Choosing Poses to Minimize Downstream Error

- **Match welding poses.** Calibrate with flange poses close to those used in the program, because robot accuracy errors vary across the workspace, and calibrating near the working region compensates for a part of them.
- **Spread orientations.** Use large angular differences (for example 30° to 60° tilts about two non-parallel axes) to make the fit well conditioned, but stay within the robot's good-accuracy region and away from singularities and joint limits.
- **Use more points than the minimum.** Six to ten touches with least-squares averaging reduce the effect of individual touch errors.
- **Approach from varied directions.** This averages out systematic effects such as touch overshoot and operator bias.
- **Check at the end.** After calibration, run a verification: reorient the tool about the tip in place (the "TCP reorient" test), and confirm the tip stays within tolerance of the reference.

**Reorient test metric.** With the robot commanded to rotate the tool about the TCP through a set of orientations while holding position, the observed tip excursion $\Delta$ from the reference point is a single number for TCP position quality. An excursion under about half of the weld positional tolerance is a reasonable target as an inference, not a standard.

### Worked Example: Four-Point TCP Solve and Verification

**Example**

The following Python code simulates four touch poses on a fixed reference point with small measurement noise, solves the least-squares problem for the tool offset, and reports the residual, then evaluates the effect of an orientation error on tip position. The poses and noise values are illustrative.

```python
import numpy as np


def rot(axis: str, deg: float) -> np.ndarray:
    a = np.radians(deg)
    c, s = np.cos(a), np.sin(a)
    if axis == "x":
        return np.array([[1, 0, 0], [0, c, -s], [0, s, c]])
    if axis == "y":
        return np.array([[c, 0, s], [0, 1, 0], [-s, 0, c]])
    return np.array([[c, -s, 0], [s, c, 0], [0, 0, 1]])


def solve_tcp(rotations, translations):
    """Least-squares tool offset p (in flange frame) from touches of one fixed point."""
    r1, t1 = rotations[0], translations[0]
    a_rows, b_rows = [], []
    for r_i, t_i in zip(rotations[1:], translations[1:]):
        a_rows.append(r_i - r1)
        b_rows.append(t1 - t_i)
    a = np.vstack(a_rows)
    b = np.concatenate(b_rows)
    p, *_ = np.linalg.lstsq(a, b, rcond=None)
    q_est = np.mean([r @ p + t for r, t in zip(rotations, translations)], axis=0)
    resid = [np.linalg.norm(r @ p + t - q_est) for r, t in zip(rotations, translations)]
    return p, q_est, max(resid)


if __name__ == "__main__":
    rng = np.random.default_rng(7)

    # Ground truth: tool offset in the flange frame (mm) and fixed reference point in base frame (mm)
    p_true = np.array([12.0, -8.0, 235.0])
    q_true = np.array([800.0, 100.0, 300.0])

    # Four flange orientations, deliberately spread about two non-parallel axes
    rotations = [
        rot("y", 180) @ rot("z", 0),
        rot("y", 180) @ rot("x", 35),
        rot("y", 180) @ rot("y", 35) @ rot("z", 20),
        rot("y", 180) @ rot("x", -30) @ rot("y", -25),
    ]

    # Flange positions that make the tool tip land on q_true, plus 0.05 mm touch noise
    translations = [q_true - r @ p_true + rng.normal(0.0, 0.05, 3) for r in rotations]

    p_est, q_est, max_resid = solve_tcp(rotations, translations)
    err = np.linalg.norm(p_est - p_true)

    print("Estimated TCP offset (mm):", np.round(p_est, 2))
    print(f"TCP position error (mm)  : {err:.3f}")
    print(f"Max fit residual (mm)    : {max_resid:.3f}")

    # Effect of a 1 degree axis error when the tip is 235 mm from the flange
    lever = np.linalg.norm(p_true)
    print(f"Tip shift from 1 deg axis error (mm): {lever * np.radians(1.0):.2f}")
```

**Output**

The exact digits depend on the random noise draw, so the values below are representative of a typical run rather than a fixed result:

```text
Estimated TCP offset (mm): [ 11.97  -8.04 234.96]
TCP position error (mm)  : 0.066
Max fit residual (mm)    : 0.052
Tip shift from 1 deg axis error (mm): 4.10
```

With 0.05 mm of touch noise, the least-squares solution recovers the offset to within about 0.07 mm, and the residual gives an independent check of touch quality. The last line shows why the orientation must be calibrated separately and carefully: a 1° axis error at a 235 mm lever arm moves the tip by about 4 mm, dwarfing the position-solve error. Real systems add kinematic error and operator error, so validate results with the reorient test on the actual robot.

### Calibration Procedure: Step by Step

```mermaid
flowchart TD
    A["Prepare torch: fit new consumables, cut wire to standard stickout, tighten all fasteners"] --> B["Inspect neck and mounting for bend, looseness, or damage"]
    B --> C{"Automatic TCP station available?"}
    C -- "Yes" --> D["Run station measurement from multiple directions"]
    C -- "No" --> E["Manual touch-up to fixed point from spread orientations"]
    D --> F["Compute tool transform"]
    E --> F
    F --> G["Define or confirm tool axis orientation"]
    G --> H["Enter or update the tool frame in the controller"]
    H --> I["Run TCP reorient verification"]
    I --> J{"Excursion within tolerance?"}
    J -- "No" --> K["Check for looseness, touch error, bent wire; repeat"]
    K --> C
    J -- "Yes" --> L["Verify against a physical gauge or test weld"]
    L --> M["Record TCP values, date, and operator or station ID"]
```

**Detailed steps (manual method)**

1. **Stabilize the torch.** Install the contact tip and nozzle, tighten the tip holder, and cut the wire to the standard stickout (the wire cutter station gives a repeatable length). Confirm the torch is firmly clamped and the collision sensor is in its nominal position.
2. **Select the reference.** Use a fixed, rigid pointer or cone. Check that it has not moved.
3. **Touch-up.** Jog slowly to bring the wire tip to the reference from the first orientation and record. Change orientation substantially, re-approach, and record. Repeat for the required number of points.
4. **Solve and inspect.** Let the controller compute the TCP. Examine the reported error or residual, and repeat if it exceeds the limit.
5. **Set orientation.** Apply the orientation method the controller supports, then confirm that the tool $z$ points along the wire by jogging in tool coordinates along $z$ and checking that the tip moves along the wire.
6. **Reorient test.** Command reorientation about the TCP through several angles and watch the tip against the reference.
7. **Functional check.** Run a check program to a gauge or perform a test weld on a fixture with known geometry, and inspect aim and standoff.
8. **Document.** Store the tool frame values, the date, the method, and the verification result.

### Verification and Automatic Correction

#### Verification Strategy

| Trigger | Action |
| --- | --- |
| After any collision or collision-sensor trip | Mandatory verification |
| After contact tip, nozzle, or neck change | Verification, recalibration if out of tolerance |
| After a torch or quick-change coupling exchange | Verification |
| Start of shift or production run | Quick gauge or station check |
| Every N parts or arc-on hours | Periodic station check |
| When weld quality indicators drift (aim, standoff, seam-tracking corrections growing) | Investigate TCP first |

#### Tolerance Bands and Correction Windows

Two thresholds are common:

- **Correction window.** If the measured deviation is below a first threshold $\delta_{corr}$, the controller applies the correction automatically.
- **Alarm limit.** If the deviation exceeds a second, larger threshold $\delta_{alarm}$, the cell stops and requests inspection, because large shifts suggest damage (a bent neck, a loose clamp) that a software offset would hide.

A sensible starting point is a correction window well inside the weld positional tolerance and an alarm limit near the tolerance itself. These are design choices, not standard values. [Inference] Setting the alarm limit tight enough to catch bent necks usually helps more than widening the correction window to avoid stops.

**Automatic update.** If the station measures a deviation $\Delta\mathbf{p}$ in the tool frame, the updated offset is

$$\mathbf{p}_{new}=\mathbf{p}_{old}+\Delta\mathbf{p}$$

For a rotation correction $\Delta\mathbf{R}$, the update must respect the frame in which it was measured:

$$T_{flange}^{tcp}\leftarrow T_{flange}^{tcp}\,\Delta T\quad\text{(if }\Delta T\text{ is expressed in the tool frame)}$$

Applying the multiplication in the wrong order is a common cause of a correction that makes the error worse.

#### Drift Trending

Log every verification result. Trends reveal slow problems: a consistent shift in one direction after each tip change suggests a mounting or tip-holder issue, and a growing scatter suggests wear or looseness. A control-chart style limit on the recorded deviation flags issues before they reach the alarm limit.

### TCP Stability with Consumable Cycles

- **Wire cutter station.** Cutting to a fixed feed-out length resets stickout, which keeps the wire-tip TCP within a small band. See the torch cleaning and wire cutting procedure for feed-out verification.
- **Stickout error.** The error in the lateral aim from a stickout error $\delta s$ at work angle $\alpha$ is approximately $\delta_{lat}\approx\delta s\,\tan\alpha$, so a 1 mm stickout variation at a 45° work angle gives about 1 mm of aim error.
- **Nozzle-referenced TCP (plasma, some TIG set-ups).** Define the TCP from the nozzle or cup face plus a programmed standoff, and verify the standoff separately, since it is set by hardware rather than wire length.
- **TIG tungsten.** Re-set the electrode stickout to a fixed gauge after regrinding and verify the TCP, because the tip geometry changes after every regrind.
- **Contact tip change.** Some robots keep the TCP at the contact tip end with stickout handled as a program offset along $z$, which means a tip change needs only a check and the stickout value stays in the welding schedule.

### Interaction with Seam Finding and Tracking

- **Touch sensing** locates the workpiece using the wire tip, so any TCP error becomes a part-location error (and is sometimes partially cancelled when the same TCP is used in both sensing and welding). Keep sensing and welding with the same tool frame and the same wire condition.
- **Laser seam tracking** corrections are computed in the sensor frame and transformed through a sensor-to-tool calibration. TCP error adds to the path. If tracking corrections grow over a shift, check the TCP before adjusting parameters.
- **Through-arc tracking** works on arc signals, so it is less sensitive to TCP but is affected by consistent stickout and weave settings.
- **Offline programming.** Paths generated from CAD carry the nominal TCP. The real TCP must match the model, or the program needs a TCP-referenced touch-up. A cell-level calibration of robot base and workpiece frames complements TCP calibration.

### Accuracy, Uncertainty, and Error Budget

An error budget combines independent sources in quadrature. For contributions $e_1,\dots,e_k$ at the tip:

$$e_{total}\approx\sqrt{e_1^2+e_2^2+\cdots+e_k^2}$$

**Example** (illustrative values): TCP calibration error 0.3 mm, robot absolute accuracy 0.5 mm, fixture location 0.3 mm, wire cast and stickout variation 0.4 mm, thermal drift 0.2 mm. Then

$$e_{total}\approx\sqrt{0.09+0.25+0.09+0.16+0.04}=\sqrt{0.63}\approx0.79\ \text{mm}$$

If the weld joint tolerance on aim is $\pm0.5$ mm, this budget fails, and the design must reduce the largest contributors (robot accuracy through calibration near the working region, or seam tracking that measures the actual joint) instead of only refining the TCP. The quadrature sum assumes independent, zero-mean errors, and systematic errors add linearly, so real worst cases are larger.

- **Repeatability versus accuracy.** Robots are usually far more repeatable than accurate in absolute terms, so a TCP calibrated near the taught points works better than one calibrated in a remote region of the workspace.
- **Measurement uncertainty.** Verify the calibration reference and gauge themselves on a schedule.

### Offline Verification in Simulation

- Model the torch with its actual dimensions (adapter, insulator, sensor, neck, nozzle) and compare the modeled TCP with the measured one.
- A large mismatch between modeled and measured TCP signals an assembly or modeling mistake, which is easier to catch before programming.
- Use the simulation to choose calibration poses that lie within the robot's reachable, non-singular region and that avoid collisions with the station.

### Safety and Practical Considerations

- **Manual touch-up with the robot.** Jog at reduced speed in teach mode, with the enabling device, and keep the wire tip away from personnel, since the wire end can puncture skin.
- **Wire inching.** Follow cell procedures, and never aim the torch at a person while inching.
- **Automatic stations.** Guard moving parts, and apply lock-out and tag-out for service. Sensor optics need cleaning, and stations should ignore arc light and spatter by design, including shrouds.
- **Standards.** Robot cell safeguarding is addressed in ISO 10218, machine safety functions can be assessed under ISO 13849-1, and performance testing for industrial robots is in ISO 9283. Editions change, so verify the current versions and regional requirements.
- **Behavior disclaimer.** Achievable TCP accuracy depends on the robot model, torch, sensor, and operator procedure, so validate on the actual system. Controller menu names and numerical limits differ by manufacturer.

### Commissioning Checklist

1. Verify torch assembly: consumables fitted, clamp torque correct, collision sensor centered, insulation intact.
2. Standardize wire cut length and confirm feed-out calibration.
3. Choose the calibration method (manual, station, or vision) and verify the reference (pointer, gauge, or sensor) itself.
4. Select poses in the working region with wide angular spread, away from singularities.
5. Run the calibration, record residuals, and accept only if the residual is inside the set limit.
6. Define tool axis orientation and confirm by jogging along the tool $z$-axis.
7. Perform the reorient test and record the tip excursion.
8. Run a physical check (gauge or test weld) and inspect aim and standoff.
9. Set correction window, alarm limit, and verification triggers (events and periodic).
10. Configure logging of TCP values and deviations, and train operators on the procedure.

### Common Pitfalls

- Calibrating with nearly identical orientations, leaving part of the offset unobservable and the solution ill-conditioned.
- Checking position only and leaving the torch axis orientation unverified, so a few degrees of axis error remain hidden.
- Calibrating with a bent, ball-ended, or long wire, then welding with a different wire condition.
- Leaving the TCP unverified after a collision or neck change.
- Letting an automatic correction hide a real mechanical problem by using a correction window that is too wide.
- Applying a correction in the wrong frame or multiplication order, which can worsen the error.
- Calibrating in a far corner of the workspace where robot accuracy differs from the working region.
- Using touch sensing on oily or scaled references, producing false contact points.
- Ignoring touch overshoot from approach speed and latency.
- Treating repeatability as accuracy, then expecting absolute paths from offline programs to match without a cell calibration.
- Not recording calibration history, so drift trends and root causes go undetected.
- Assuming controller-specific conventions (axis directions, $x$-axis definition) without confirming them in the manual.

**Conclusion**

TCP calibration for welding torches establishes the rigid transform between the robot flange and the wire or electrode tip, including the torch axis, so that programmed poses yield the intended aim, standoff, and angles. Reliable practice combines a well-conditioned measurement (widely spread orientations, more points than the minimum, poses near the working region), separate attention to axis orientation because its error grows with lever arm, and verification by reorient tests and physical gauges. Because consumable changes, collisions, and thermal effects continuously perturb the TCP, production cells pair a repeatable stickout process (wire cutting) with periodic or automatic verification stations, tolerance bands that separate correctable drift from mechanical damage, and logging that exposes trends. An explicit error budget ties the TCP work back to the weld tolerance and shows whether the calibration, the robot accuracy, or the seam tracking needs improvement.

**Related Topics**

- Torch mounting, neck geometry, and reach
- Torch cleaning, tip dressing, and reamer stations
- Wire feeders, liners, and cable management
- Hand-eye calibration for laser seam-tracking sensors
- Robot kinematic calibration and absolute accuracy improvement
- Workpiece and fixture frame calibration (user frames, base frames)
- Touch sensing and wire retract for seam finding
- Offline programming, simulation, and cell calibration
- Collision sensors and TCP recovery after impact
- Torch angle planning: work angle, travel angle, and wire aim
- Automatic TCP measurement with laser and vision systems