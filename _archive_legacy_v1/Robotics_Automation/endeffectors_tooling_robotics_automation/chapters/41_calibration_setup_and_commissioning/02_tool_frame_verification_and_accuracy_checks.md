## Tool Frame Verification and Accuracy Checks

### Overview

**Tool frame verification** is the set of tests that confirm a previously calibrated tool frame matches the physical tool. Calibration computes the frame, and verification proves it. Verification also detects drift later in the tool's life.

Two terms are used throughout:

- **Tool Center Point (TCP):** the working point of the tool (nozzle tip, weld wire end, gripper pad center, probe sphere center), expressed as a translation $t$ in the **flange frame**, the frame fixed to the robot's mounting flange.
- **Tool frame:** a coordinate frame at the TCP with orientation $R_{ft}$ relative to the flange. Its axes define what "tool Z" and "tool X" mean for jogging, linear approach moves, and programmed orientations.

A tool frame has two independent accuracy dimensions that need different tests:

- **Position accuracy:** is the TCP where the controller thinks it is?
- **Orientation accuracy:** do the frame axes (usually Z, the approach axis) point where the physical tool points?

Verification is also required after events that can silently invalidate a frame:

- Mounting a new tool, or re-mounting a changed tool
- A collision or crash
- Tool bending, wear, or stick-out change
- Controller backup restore or controller replacement
- A robot repair, re-mastering, or kinematic recalibration
- Any scheduled interval set by the process

### Error Model

**Position error.** Let the true offset be $t + \delta t$, where $t$ is the stored offset and $\delta t$ is the unknown error in the flange frame. At flange orientation $R$, the true tip differs from the commanded TCP by $R\,\delta t$. A fixed error vector in the flange frame produces a tip error that rotates with the tool.

When the controller reorients the tool about its stored TCP, the true tip moves between two orientations by $(R_2 - R_1)\,\delta t$. Let $\theta$ be the relative rotation angle and $\delta t_\perp$ the component of $\delta t$ perpendicular to the rotation axis. The tip displacement is:

$$\|\delta p\| = 2\,\|\delta t_\perp\|\,\sin\left(\frac{\theta}{2}\right)$$

Inverting this gives an estimate of the error magnitude from an observed drift $d$:

$$\|\delta t_\perp\| = \frac{d}{2\sin(\theta/2)}$$

The component of $\delta t$ **along the rotation axis is invisible** to that rotation. This gives two rules:

- Rotating only about tool Z reveals X and Y offset errors but never a Z (tool-axis) offset error.
- Tilting about tool X and tool Y exposes the Z error, so a reorientation test needs rotations about at least two non-parallel axes.

**Orientation error.** An angular error $\varepsilon$ between the frame's approach axis and the physical tool axis causes a lateral deviation at distance $L$ along the axis:

$$e = L\,\tan\varepsilon$$

| Axis error $\varepsilon$ | Lateral error at $L = 200$ mm |
| --- | --- |
| 0.1° | 0.35 mm |
| 0.5° | 1.75 mm |
| 1.0° | 3.49 mm |
| 2.0° | 6.98 mm |

Orientation errors are **invisible to a pure reorientation test** about the TCP. The tip stays put regardless of how the axes are labeled. They show up in linear moves along a tool axis and in wobble of the tool body when rotating about the tool axis.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 350" role="img" font-family="sans-serif" font-size="14">
<title>Reorientation Test with TCP Error (svg_diagram)</title>
<text x="320" y="24" text-anchor="middle" fill="currentColor" font-size="16" font-weight="bold">Reorientation Test with TCP Error (svg_diagram)</text>
<line x1="230" y1="80" x2="329" y2="267" stroke="currentColor" stroke-width="3" />
<line x1="410" y1="80" x2="311" y2="267" stroke="currentColor" stroke-width="3" />
<circle cx="230" cy="80" r="7" fill="none" stroke="currentColor" stroke-width="2" />
<circle cx="410" cy="80" r="7" fill="none" stroke="currentColor" stroke-width="2" />
<text x="205" y="68" text-anchor="middle" fill="currentColor">Flange, pose A</text>
<text x="435" y="68" text-anchor="middle" fill="currentColor">Flange, pose B</text>
<line x1="311" y1="242" x2="329" y2="258" stroke="currentColor" stroke-width="2" />
<line x1="311" y1="258" x2="329" y2="242" stroke="currentColor" stroke-width="2" />
<line x1="445" y1="248" x2="334" y2="250" stroke="currentColor" stroke-width="1" stroke-dasharray="4 3" />
<text x="450" y="254" text-anchor="start" fill="currentColor">Nominal TCP (fixed pointer)</text>
<circle cx="329" cy="267" r="4" fill="currentColor" />
<circle cx="311" cy="267" r="4" fill="currentColor" />
<text x="345" y="278" text-anchor="start" fill="currentColor">True tip, pose A</text>
<text x="295" y="278" text-anchor="end" fill="currentColor">True tip, pose B</text>
<line x1="311" y1="294" x2="329" y2="294" stroke="currentColor" stroke-width="2" />
<line x1="311" y1="288" x2="311" y2="300" stroke="currentColor" stroke-width="2" />
<line x1="329" y1="288" x2="329" y2="300" stroke="currentColor" stroke-width="2" />
<text x="320" y="320" text-anchor="middle" fill="currentColor">Apparent tip drift between poses</text>
<text x="320" y="340" text-anchor="middle" fill="currentColor" font-size="12">The stored offset is too short, so the true tips separate while the nominal TCP stays fixed</text>
</svg>

### Verification Methods

Controller menu names, jog-mode labels, and behavior vary by vendor and software version. Confirm details in the manual for the installed version.

#### 1. Sanity Check Against Nominal Values

Compare the stored tool data with the CAD or drawing offset.

- Check the **magnitude** (a 150 mm tool stored as 15 mm indicates a unit or typing error).
- Check the **signs** of each component.
- Check the **angle convention** (Euler angles, quaternion, or axis-angle rotation vector).
- Check that the **active tool number** is the one that was calibrated.

A large deviation from nominal is not necessarily wrong, because mounting tolerance and wear are real. It is a prompt to investigate before proceeding.

#### 2. Reorientation Test (Position Check)

This is the primary field test for TCP position.

**Procedure**

1. Select the tool and set a reduced jog speed.
2. Position the tip on a fixed, sharp reference (a pointer, a cone, or the tip of a second tool).
3. Switch the jog mode to **tool reorientation**, where rotations occur about the TCP (on common controllers this is a tool-coordinate rotation mode).
4. Rotate about tool X by about ±30° or more and observe the tip. Repeat about tool Y. Repeat about tool Z.
5. Judge the drift against the application tolerance. Convert the observed drift to an offset error using the inversion formula above.

**Interpretation**

- Drift during X and Y rotations, but none during Z rotation: the error is mostly along the tool axis.
- Drift during Z rotation: there is a lateral (X or Y) error.
- Drift that scales with the rotation angle is a TCP error. Drift that does not scale suggests a loose tool, a moving reference, or a robot problem.

#### 3. Axis Direction Tests (Orientation Check)

**Linear jog along a tool axis.** Jog the TCP along tool Z for a long stroke (for example 100 to 200 mm) against a straightedge, a plumb reference, or a taught line. If the real tool axis differs from tool Z by $\varepsilon$, the tip drifts sideways by approximately $L\tan\varepsilon$ over a stroke $L$.

**Wobble test.** Rotate about tool Z with the tip on the pointer. The tip stays fixed (it is on the rotation axis), but if the physical tool axis is not aligned with tool Z, the tool body sweeps a cone. Visible precession indicates axis misalignment.

**Roll about Z (the X direction).** Neither test above can verify roll, since a rotationally symmetric tool has no physical X axis. Verify against a real feature: a gripper jaw opening direction, a torch plane, or a weld travel direction. A straightedge or a fixture edge works for a linear jog along tool X.

#### 4. Multi-Orientation Convergence Program

Write a short test program that holds a single Cartesian position (the pointer) and commands several orientations. These typically include a nominal pose, tilts of ±20° to ±45° about tool X and tool Y, and a roll about tool Z.

- Run it at reduced speed with the tip near but not touching the pointer, or with a dial indicator.
- A good TCP keeps all tips within the process tolerance.
- Repeat with the pointer in different parts of the work envelope to separate TCP error from robot pose-dependent error.

#### 5. Independent Measurement

An external reference removes operator judgment. Indicative resolutions below are typical orders of magnitude and depend on equipment [Unverified as universal figures]:

| Method | Measures | Indicative resolution | Notes |
| --- | --- | --- | --- |
| Visual pointer check | Tip drift | 0.2 to 0.5 mm | Depends on operator skill and magnification [Inference] |
| Dial indicator or contact probe | Local deviation on a surface or sphere | 0.01 to 0.05 mm | Limited by robot repeatability and probe force |
| Light-beam (beam-break) sensor | Tip crossing position | 0.01 to 0.1 mm | Often automated, can compute and apply a correction |
| Calibration sphere with touch probe | Sphere center fit | Better than 0.05 mm | Fit gives position without a sharp point |
| Camera or laser tip detection | Tip position in image or beam | Setup dependent | Needs camera or laser registration to the robot base |
| Laser tracker or CMM | Full 3D tip position, tool pose | Tens of micrometers or better | Needs registration between measurement and robot frames |

Light-beam systems are used for automated TCP checks. Robot vendors offer optical TCP check stations (ABB BullsEye is one example) [Inference: product capabilities differ by version]. A periodic automated check can compare the measured tip with the stored TCP and raise a deviation alarm.

**Registration caveat.** When an external instrument measures the tip, its coordinate system must be related to the robot base frame. That registration has its own error, which adds to the result.

#### 6. Process-Level Verification

The final check is the process itself:

- Arc welding: a test weld bead position, wire touch sensing, or stick-out checks.
- Dispensing: a test bead on a gauge plate.
- Pick and place: a test pick from a precision nest.
- Machining or deburring: a test cut depth.

This validates accuracy as the process experiences it, including effects that the frame verification alone cannot capture, such as tool flex.

### Verification Workflow

```mermaid
flowchart TD
    A["Trigger: new tool, crash, tool change, schedule, restore"] --> B["Confirm correct tool number and mounting"]
    B --> C["Sanity check against nominal offset"]
    C --> D["Reorientation test about at least two tool axes"]
    D --> E{"Tip drift within limit?"}
    E -- "No" --> R["Recalibrate tool frame"]
    E -- "Yes" --> F["Axis tests: tool-axis jog and wobble"]
    F --> G{"Axis deviation within limit?"}
    G -- "No" --> R
    G -- "Yes" --> H["Independent measurement or process test"]
    H --> I{"Within acceptance tolerance?"}
    I -- "No" --> R
    I -- "Yes" --> J["Record results and release the tool"]
    R --> C
```

### Quantifying and Accepting Results

**Statistics for repeated checks.** For $n$ repeated measurements of tip deviation $d_i$:

$$\bar d = \frac{1}{n}\sum_{i=1}^{n} d_i, \qquad s = \sqrt{\frac{1}{n-1}\sum_{i=1}^{n}\left(d_i - \bar d\right)^2}$$

- The mean $\bar d$ reflects systematic error (a wrong stored offset).
- The standard deviation $s$ reflects random error (operator, sensor, and robot repeatability).
- A large mean with small spread means the frame is wrong. A small mean with large spread means the measurement process, the robot, or the tool mounting is unstable.

**Error budget.** For independent error sources (operator pointing, reference placement, sensor, robot), a common estimate combines them in quadrature:

$$u = \sqrt{u_{op}^2 + u_{ref}^2 + u_{rob}^2 + u_{sens}^2}$$

[Inference: valid only when the sources are independent, which real systems only approximate.]

**Choosing the tolerance.** The verification method must be better than what it verifies. A common metrology guideline is a test accuracy ratio of about 4:1, so the verification uncertainty is at most about a quarter of the process tolerance [Unverified as a universal requirement]. Typical process-driven tolerances, which are rough guidelines and not universal [Unverified]:

| Application | Typical TCP tolerance |
| --- | --- |
| Material handling | 1 mm or more |
| Arc welding, dispensing | 0.5 mm or better |
| Precision assembly, inspection | 0.1 mm or better |

Robot absolute accuracy and repeatability set a floor on what verification can show. Robot specifications are commonly characterized per ISO 9283 (pose accuracy and repeatability), but that standard describes the robot and not the tool frame.

**Warning and action levels.** Set a warning level (for example 50% of the limit) and an action level (100% of the limit). A trend toward the warning level signals wear or loosening before it becomes a defect.

### Implementation

**Predicting and interpreting reorientation drift, and estimating the true offset (Python, NumPy)**

```python
import numpy as np

def rot_axis_angle(axis, theta):
    """Rodrigues rotation matrix for an axis and an angle in radians."""
    a = np.asarray(axis, dtype=float)
    a = a / np.linalg.norm(a)
    K = np.array([[0.0, -a[2], a[1]],
                  [a[2], 0.0, -a[0]],
                  [-a[1], a[0], 0.0]])
    return np.eye(3) + np.sin(theta) * K + (1.0 - np.cos(theta)) * (K @ K)


def apparent_tip_displacement(delta_t, axis, theta_deg):
    """
    Predicted tip motion when reorienting about the nominal TCP.
    delta_t: (true offset - stored offset) in the flange frame, mm
    axis:    rotation axis expressed in the flange frame
    """
    R_rel = rot_axis_angle(axis, np.radians(theta_deg))
    return np.linalg.norm((R_rel - np.eye(3)) @ np.asarray(delta_t, dtype=float))


def offset_error_from_drift(drift_mm, theta_deg):
    """Magnitude of the offset component perpendicular to the rotation axis."""
    return drift_mm / (2.0 * np.sin(np.radians(theta_deg) / 2.0))


def estimate_true_offset(R, p, m, t_nominal):
    """
    Estimate the true tool offset from independently measured tip positions.
    R: (n, 3, 3) flange orientations in base frame
    p: (n, 3) flange origins in base frame
    m: (n, 3) measured tip positions in the SAME base frame (after registration)
    Model: m_i = p_i + R_i @ t_true
    """
    R = np.asarray(R, dtype=float)
    p = np.asarray(p, dtype=float)
    m = np.asarray(m, dtype=float)
    n = len(R)
    A = R.reshape(3 * n, 3)
    b = (m - p).reshape(3 * n)
    t_true, *_ = np.linalg.lstsq(A, b, rcond=None)
    residuals = np.linalg.norm(R @ t_true + p - m, axis=1)
    delta_t = t_true - np.asarray(t_nominal, dtype=float)
    return t_true, delta_t, residuals


def axis_misalignment_deg(measured_dir, expected_dir):
    """Angle between the measured physical tool axis and the frame axis."""
    u = np.asarray(measured_dir, dtype=float)
    v = np.asarray(expected_dir, dtype=float)
    u = u / np.linalg.norm(u)
    v = v / np.linalg.norm(v)
    return np.degrees(np.arccos(np.clip(np.dot(u, v), -1.0, 1.0)))


def lateral_error(angle_deg, distance_mm):
    """Lateral deviation at a distance along the tool axis."""
    return distance_mm * np.tan(np.radians(angle_deg))


def check_report(deviations_mm, process_tol_mm, fraction=0.25):
    """Summarize repeated deviations against a fraction of the process tolerance."""
    d = np.asarray(deviations_mm, dtype=float)
    limit = fraction * process_tol_mm
    return {
        "mean": float(d.mean()),
        "std": float(d.std(ddof=1)) if len(d) > 1 else 0.0,
        "max": float(d.max()),
        "limit": float(limit),
        "pass": bool(d.max() <= limit),
    }
```

**Pass/fail logging record (JSON)**

```json
{
  "tool_id": "TOOL_03",
  "date": "YYYY-MM-DD",
  "trigger": "scheduled",
  "method": "reorientation + axis jog + light-beam check",
  "stored_offset_mm": [0.0, 0.0, 150.0],
  "max_drift_mm": 0.18,
  "axis_deviation_deg": 0.1,
  "process_tolerance_mm": 1.0,
  "result": "pass",
  "backup_file": "tool_data_backup_file_name"
}
```

### Worked Example

**Example**

A tool has a stored offset $t = (0, 0, 150)$ mm. Unknown to the operator, the true offset error is $\delta t = (0.8, 0, 0.6)$ mm, so $\|\delta t\| = 1.0$ mm. Three reorientation tests are predicted:

```python
dt = [0.8, 0.0, 0.6]
for axis, ang in [([0, 1, 0], 30), ([0, 0, 1], 30), ([0, 1, 0], 90)]:
    print(axis, ang, round(apparent_tip_displacement(dt, axis, ang), 4))

print(round(offset_error_from_drift(0.5176, 30), 3))
print(round(lateral_error(1.0, 200.0), 2))
```

**Output**

```plaintext
[0, 1, 0] 30 0.5176
[0, 0, 1] 30 0.4141
[0, 1, 0] 90 1.4142
1.0
3.49
```

**Interpretation**

- Rotating 30° about Y gives 0.5176 mm drift because the whole error vector is perpendicular to Y: $2 \times 1.0 \times \sin 15° = 0.5176$ mm.
- Rotating 30° about Z gives only 0.4141 mm drift. The 0.6 mm Z component lies along the rotation axis and contributes nothing, leaving $2 \times 0.8 \times \sin 15° = 0.4141$ mm.
- A test limited to Z rotation would therefore under-report the total error. Using two non-parallel axes finds the full error.
- A larger reorientation magnifies the signal: at 90° the drift grows to 1.4142 mm.
- Inverting the 0.5176 mm drift at 30° recovers the 1.0 mm perpendicular offset magnitude.
- Separately, a 1° axis misalignment would cause 3.49 mm of lateral deviation over a 200 mm tool-axis jog.

### Pose-Dependent and Workspace Checks

A TCP error is fixed in the flange frame, but other errors depend on the robot's configuration:

- **Kinematic errors** (link length and zero-offset errors) change with posture and scale with distance from the base.
- **Gravity and payload deflection** vary with arm posture and tool weight.
- **Thermal effects** can shift robot geometry during warm-up [Inference: magnitude depends on the robot model], so verify after the robot reaches its normal operating temperature.

To separate TCP error from these, repeat the convergence test at several work-envelope locations and from multiple arm configurations. An error that appears identically everywhere points to the TCP. An error that changes with location points to the robot.

### Controller Notes

Names vary by vendor and version [Unverified for any particular release]:

| Controller | Typical tool-based reorientation jog |
| --- | --- |
| ABB | Reorient motion mode with the tool coordinate system active |
| KUKA | Jog keys with the Tool coordinate system selected, rotating about the TCP |
| FANUC | TOOL jog frame with rotation keys (W, P, R) |
| Universal Robots | Move tab with the Tool feature selected, rotation arrows |

Programs should assert or confirm the **active tool number** at the start of a routine. A frame can be correct yet unused because a wrong tool was selected.

### Safety Considerations

- Perform tests in a reduced-speed manual mode with a clear working area, and keep the enabling device in hand.
- Keep reorientation moves slow near a sharp pointer, because a large error moves the tip toward the pointer or the fixture.
- Safety-rated functions that monitor TCP speed or position use configured tool geometry. A wrong tool frame can mean the monitored point differs from the physical tool, so repeat verification after any change that affects those functions. Behavior and configuration are controller-specific, so consult the vendor safety manual.
- Treat a suspected crash or bent tool as a reason to stop and inspect mechanically before any recalibration.

### Troubleshooting

| Symptom | Likely cause | Action |
| --- | --- | --- |
| Drift in X and Y tilts, none in Z roll | Tool-axis (Z) offset error | Recalibrate the TCP with more tilt diversity |
| Drift in Z roll | Lateral (X or Y) offset error | Recalibrate the TCP position |
| Tip stable, tool body wobbles during Z roll | Tool Z not aligned with the physical axis | Redo the orientation (Z and X direction points) |
| Straight tool-axis jog curves sideways | Axis misalignment | Recalibrate orientation and verify with a straightedge |
| Drift unchanged by rotation angle | Moving reference, loose mount, or robot error | Check fixturing, tighten the mount, test at other locations |
| Passes at one location, fails at another | Robot kinematic or pose-dependent error | Check robot calibration and mastering |
| Large error right after a backup restore | Wrong tool slot or stale data | Compare against the stored backup and the nominal values |
| Gradual drift over weeks | Wear or loosening | Add scheduled verification and tool maintenance |

### Best Practices

- Verify with a method independent of the calibration method, or at least with different poses, so a bias in calibration is not repeated in the check.
- Test rotations about at least two non-parallel tool axes, and include both a position test and an orientation test.
- Use reorientations of 30° or more, because small angles hide errors under human pointing noise.
- Verify across several workspace locations before trusting a single-location result.
- Choose the verification method so its uncertainty is a small fraction of the process tolerance.
- Record each result alongside the tool ID, date, method, and stored values, and keep a trend record.
- Re-verify after every tool change, crash, backup restore, and robot maintenance event, and on a schedule suited to wear-prone tools.
- Always finish with a process-level test before releasing to production.

**Key Points**

- Verification tests whether the stored tool frame matches the physical tool, for both TCP position and axis orientation.
- A reorientation test shows position errors perpendicular to the rotation axis only, so it needs rotations about at least two non-parallel axes.
- Reorientation tests cannot reveal orientation errors. Use tool-axis jogs, wobble tests, and real-feature alignment for those.
- Tip drift scales as $2\sin(\theta/2)$, and axis error scales as $L\tan\varepsilon$ with distance along the tool.
- Independent measurement, repeated statistics, and process-level tests establish confidence beyond what the visual test provides.

**Conclusion**

A tool frame is trustworthy only after it has passed both position and orientation checks under conditions that match real use. A layered verification sequence of a sanity check, a multi-axis reorientation test, axis-direction tests, independent measurement, and a process test, documented against clear tolerances, catches errors before they become scrap or collisions. Scheduled re-verification keeps the frame valid as the tool wears.

**Related Topics**

- TCP calibration methods (four-point, multi-point, six-point)
- Tool frame orientation conventions (Euler angles, quaternions, axis-angle)
- Payload and load identification
- User frame and work object calibration
- Automated TCP measurement with light-beam sensors, touch probes, and vision
- Robot kinematic calibration and mastering
- ISO 9283 pose accuracy and repeatability testing
- Drift monitoring and preventive maintenance for end-effectors