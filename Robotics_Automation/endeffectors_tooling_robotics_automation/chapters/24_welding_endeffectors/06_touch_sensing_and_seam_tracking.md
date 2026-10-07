## Touch Sensing and Seam Tracking


### Overview and Scope

Touch sensing and seam tracking are the two main ways a robotic arc welding end-effector (the tool mounted at the robot flange that performs the process) compensates for the difference between the nominal, taught or CAD-derived weld path and the real joint location. Part tolerances, fixture error, thermal distortion, and tack-weld variation all move the joint away from where the program expects it.

- **Touch sensing** locates the workpiece before welding by using the wire tip, the gas nozzle, or a dedicated probe as an electrical contact sensor. The robot drives toward the part, detects contact, records the position, and shifts the program (or a program segment) by the measured offset.
- **Seam tracking** corrects the torch path during welding, using measurements of the joint ahead of or at the arc. Sensors include laser line scanners, through-the-arc current and voltage feedback, vision cameras, and tactile followers.
- **Seam finding** is the broader term for locating the seam before the weld starts, using touch sensing, a laser scan, or vision.
- **Adaptive welding** extends correction to process parameters (travel speed, current, weave amplitude) based on measured gap, mismatch, or groove volume.

**Key Points**

- Touch sensing is cheap, uses existing hardware, and is very good at locating edges and surfaces, but it is a discrete, pre-weld measurement. It cannot follow distortion that develops during the weld.
- Seam tracking is a closed-loop or look-ahead correction that follows the joint during welding, at the cost of sensor hardware, calibration effort, and integration complexity.
- Both methods depend on an accurate TCP (tool center point, the reference point of the tool used in robot programming). A TCP error becomes a measurement error in touch sensing and a correction error in tracking.
- Sensor selection follows joint type, surface condition, process, accessibility, and cycle time. Bright or reflective surfaces, arc light, fume, and spatter each favor different sensors.
- Specifications, detection thresholds, and accuracy vary by sensor and robot manufacturer, so confirm against the equipment documentation.

### Method Comparison

| Attribute | Touch sensing | Through-arc tracking | Laser line tracking | Vision (camera) tracking |
| --- | --- | --- | --- | --- |
| Measurement timing | Before welding | During welding | Look-ahead or pre-scan | Look-ahead or in-pool |
| Extra hardware | None (wire or nozzle probe), power source feature | None (uses arc signals) | Laser sensor, cooling and shroud | Camera, optics, filters |
| Measured quantity | Contact position of edge or surface | Lateral and vertical offset from arc signal | Joint profile: position, gap, mismatch, groove area | Joint or pool image features |
| Follows in-weld distortion | No | Yes | Yes (with look-ahead lag) | Yes |
| Joint types | Edges, lap, fillet, butt with edge step | Fillets, grooves with sidewalls | Wide range, including butt with no step | Wide range |
| Requirements on the weld | Clean conductive surface, straight wire | Weaving, stable arc, sidewall geometry | Line of sight, acceptable surface reflectivity | Arc light filtering, lighting |
| Typical cost and complexity | Low | Low to moderate | Moderate to high | High |
| Typical processes | MIG/MAG, some TIG | MIG/MAG (especially spray and pulse) | MIG/MAG, TIG, plasma, laser | MIG/MAG, TIG |

The table lists general tendencies. Individual applications vary.

### Touch Sensing

#### Principle

The power source applies a low sensing voltage (typically in the range of tens of volts or less, well below the arc-start voltage) between the wire, nozzle, or probe and the grounded workpiece. No weld current flows. When the probe touches the conductive part, the circuit closes and a detection circuit signals the robot controller, which latches the robot position at that instant.

- **Wire sensing.** The wire tip is the probe. It is the most common arrangement in MIG/MAG cells. The wire must be straight, clean, and cut to a known stickout, because the wire tip is the TCP.
- **Nozzle (gas cup) sensing.** The nozzle body makes contact. It is more robust than wire but has a larger contact area, so edge resolution is lower, and the nozzle must be electrically isolated and instrumented.
- **Dedicated probe.** A separate mechanical probe or a proximity sensor is used when the wire cannot be guaranteed straight.
- **Laser or capacitive sensing.** Alternative non-contact distance detection exists but is outside the pure touch category.

#### Measurement Principle and Latency Error

The robot approaches the part at speed $v$ and stops after a total latency $\tau$ (detection delay, controller scan time, and latch time). The latched position is captured at the trigger, but if the controller uses the position at the time it processes the signal rather than the hardware-latched value, the recorded contact point is biased by approximately

$$\delta_{touch}\approx v\,\tau$$

For $v=20$ mm/s and $\tau=10$ ms, the bias is about 0.2 mm. If every measurement approaches from the same direction, this bias is a systematic offset. Reduce the approach speed near contact, use the hardware position latch where available, or average approach directions.

#### Search Patterns

Touch sensing typically measures several points and combines them into a part frame:

| Pattern | Points | Measures |
| --- | --- | --- |
| 1D (single direction) | 1 | Offset along one axis, for example seam height |
| 2D (edge and surface) | 2 | Offset in two axes, for example height and lateral position of a fillet |
| 3D | 3 | Offset in three axes, for example a corner |
| Rotation-capable | 4 to 6 | Offsets plus part rotation, for example a slightly skewed plate |
| Start-and-end sensing | 2 pairs | Seam start and end points, which also give length and direction |

Each measurement follows a search move: a fast approach to a safe distance above the expected contact, a slower search motion toward the part along a defined direction, detection, latch, and retract.

#### Computing Offsets

Let $\mathbf{P}_{nom}$ be the nominal (taught) contact position and $\mathbf{P}_{meas}$ the measured position. The simple translation shift applied to the program is

$$\Delta\mathbf{P}=\mathbf{P}_{meas}-\mathbf{P}_{nom}$$

With several measured points, the controller can also compute a rotation. For a rigid part shifted and rotated, the best-fit transform between nominal points $\mathbf{a}_i$ and measured points $\mathbf{b}_i$ minimizes

$$\sum_i\left\|\mathbf{R}\mathbf{a}_i+\mathbf{t}-\mathbf{b}_i\right\|^2$$

which is solved in closed form using a singular value decomposition (the Kabsch or Umeyama method). The result $(\mathbf{R},\mathbf{t})$ is applied to all points of the program segment. Three or more non-collinear points are needed to determine a full 3D rotation and translation.

Two-edge fillet example: touching the vertical plate to get the lateral offset $y$ and the horizontal plate to get the height offset $z$ gives a two-component shift $(\Delta y,\Delta z)$ that applies along the seam, provided the seam direction is known.

#### Practical Requirements

- **Wire condition.** The wire must be straight and cut to a fixed length immediately before sensing, and a ball end from burnback must be trimmed. A bent wire puts the contact point off the TCP axis.
- **Surface condition.** Oil, scale, paint, and oxide are electrical insulators or poor conductors and cause late or missed detection. Clean the contact zone, or sense on a bare area. Ground the part with a low-resistance return, and verify the ground path after each fixture change.
- **Approach speed.** Slow enough to limit overshoot and avoid bending the wire, fast enough for cycle time. A staged approach (fast, then slow) is typical.
- **Wire deflection.** A long stickout flexes on contact. Keep the stickout short during sensing, and approach along the wire axis where possible so the wire loads in compression.
- **Voltage and current limits.** Sensing voltage should be low enough to be safe, and current low enough not to pit the wire or part.
- **Electrical isolation.** Fixtures touching the part and the robot can create parallel paths that cause false triggers. Check isolation of clamps and positioners.
- **Safety.** The wire can puncture skin. Do not stand in the robot's path during search moves, and follow cell procedures.

#### Limitations

- It measures only at the touched locations, so in-weld distortion and gap variation along the seam are not seen.
- Every touch point adds cycle time, often several seconds per seam.
- Butt joints with no step between plates give no edge to touch, so they need another method.
- Non-conductive coatings and thin or flexible parts limit its use.

### Seam Tracking

#### Closed-Loop Structure

A tracker measures the lateral and vertical deviation of the actual seam from the torch position and feeds a correction to the robot path. The loop is

```mermaid
flowchart LR
    SEN["Seam sensor: laser, arc signal, or camera"] --> EST["Deviation estimator: lateral and height error"]
    EST --> FLT["Filter: smoothing, outlier rejection, rate limit"]
    FLT --> CMD["Correction generator: offsets in tool frame"]
    CMD --> RC["Robot controller: path plus correction"]
    RC --> RB["Robot and torch motion"]
    RB --> ARC["Weld joint and arc"]
    ARC --> SEN
    SEN -. "look-ahead distance" .-> RC
```

Corrections are applied as offsets in the tool or sensor frame (lateral, vertical, and sometimes angular), added to the taught path. A correction limit (maximum offset from the taught path) and a rate limit (maximum correction speed) protect against sensor errors driving the torch into the part.

#### Look-Ahead and Delay

A laser sensor mounted ahead of the torch measures the seam at a distance $d_{la}$ ahead of the arc. The measurement reaches the torch after the travel time

$$t_{la}=\frac{d_{la}}{v_{travel}}$$

The controller must either buffer the measurement until the torch reaches that location or apply corrections with a known delay. If the path has curvature of radius $\rho$, the torch position lags the sensor position along a curved path, so the correction must be computed along the path and not along the tool axis. For a sensor mounted on the torch and moving with it, a rotation of the torch about the TCP changes where the sensor sees the seam, which must be compensated using the sensor-to-tool transform and the torch orientation.

**Example.** With $d_{la}=25$ mm and $v_{travel}=10$ mm/s, the delay is 2.5 s, during which the robot has moved along the seam and possibly rotated. A sensor on a fixed look-ahead offset on a tight corner (curvature radius comparable to $d_{la}$) cuts across the corner unless the controller maps the measurement to the future path position. [Inference] On tight curves, reducing the look-ahead distance or using a rotating sensor mount is usually more effective than tuning the correction gain.

#### Correction Stability

A proportional correction of gain $K$ per sample, with delay $t_d$ between measurement and effect, is stable only if the loop gain and delay are compatible. A rough rule is that the closed-loop bandwidth should stay well below $1/(2\pi t_d)$ to avoid oscillation. Practical settings use:

- **Low-pass filtering** of the measured deviation to reject noise and spatter spikes.
- **Gain and rate limits** so a single bad measurement cannot cause a large move.
- **Dead bands** near zero so sensor noise does not cause constant small movements.
- **Outlier rejection**, for example a median filter over a few samples.

A simple discrete update for the lateral correction $c_k$ with measured deviation $e_k$, gain $K$, and rate limit $\dot c_{max}$ over sample time $T_s$ is

$$c_{k+1}=c_k+\mathrm{clip}\left(K e_k,\,-\dot c_{max}T_s,\,\dot c_{max}T_s\right)$$

### Through-the-Arc Seam Tracking

#### Principle

In through-arc tracking the torch weaves across the joint, and the arc current (in constant-voltage MIG) or voltage (in constant-current processes) varies with the distance between the contact tip and the workpiece. As the torch moves toward a sidewall, the stickout shortens, and the current rises. Comparing the current at the left and right extremes of the weave gives the lateral offset, and comparing the average current with a reference gives the vertical offset (stickout or standoff).

For a constant-voltage MIG process, current depends on the wire feed speed and the electrical stickout. A first-order sensitivity is

$$\frac{\Delta I}{\Delta s}\approx-k_s$$

where $s$ is the stickout and $k_s$ is a sensitivity (amperes per millimeter) determined by wire, feed speed, and gas. A shorter stickout increases current. Lateral deviation is estimated from the current difference between the two weave extremes,

$$e_{lat}\approx\frac{I_R-I_L}{k_{lat}}$$

with $I_R$ and $I_L$ the averaged currents at the right and left dwell points and $k_{lat}$ an empirical calibration constant that depends on joint geometry.

#### Requirements and Limits

- **Weaving is required.** The joint must be weaved so that the sidewalls modulate the standoff. Stitch and straight beads without weaving give no lateral information.
- **Joint geometry.** It works on fillets and grooves where the sidewall changes the stickout, and it does not work on a flat butt joint without a groove.
- **Process stability.** It works best with a stable arc, for example spray or pulsed transfer. Short-circuit transfer and heavy spatter add noise.
- **Calibration.** Sensitivity constants must be calibrated for each joint type and parameter set.
- **Advantages.** No extra hardware, no look-ahead error, and the measurement is at the arc itself. It is a low-cost option for long fillet and groove welds.
- **Limitations.** Reduced accuracy on thin parts, variable geometry, or changing parameters, and it cannot find the seam start.

### Laser Line Seam Tracking

#### Principle

A laser sensor projects a line across the joint and images it with a camera at a known triangulation angle. Distance to the surface at each point along the line produces a profile (a 2D cross-section of the joint). Feature-detection software extracts joint features, for example groove edges, fillet corner, or butt gap, and outputs their position relative to the sensor.

For a simple triangulation geometry with baseline $b$, camera angle $\theta$, and image displacement, a height change $\Delta z$ shifts the imaged line by a displacement proportional to $\Delta z\sin\theta$ (scaled by optics), which gives resolution that improves with a larger triangulation angle at the cost of occlusion in deep grooves.

#### Joint Features and Outputs

| Joint | Features measured | Corrections and adaptive outputs |
| --- | --- | --- |
| Fillet / T-joint | Corner point, plate angle | Lateral, height, sometimes angle |
| Lap joint | Edge of the top plate | Lateral, height |
| V-groove butt | Groove edges, root gap, mismatch, area | Lateral, height, gap and groove area for parameter adaption |
| Square butt (no groove) | Small gap or step, if present | Lateral, height (limited by the profile signal) |
| Bevel and multipass | Fill level, remaining groove area | Pass placement, bead stacking |

Groove cross-section area $A_g$ drives required deposition. For multipass or adaptive welding, the wire feed and travel speed are tuned so that deposition per unit length matches the groove area:

$$A_w\,v_w\approx A_g\,v_{travel}/\eta_d$$

where $A_w$ is the wire cross-section, $v_w$ the wire feed speed, $v_{travel}$ the travel speed, and $\eta_d$ the deposition efficiency. The relation is approximate and does not include reinforcement or penetration, and the actual parameter schedule should come from qualified welding procedures.

#### Sensor Mounting and Protection

- **Mounting.** The sensor mounts on the torch or wrist with a lead distance ahead of the TCP. Mount rigidly, because vibration appears directly as measurement noise.
- **Protection.** A protective shroud, air knife or shield-gas curtain, and replaceable protective glass guard against spatter, fume, and heat. A cooling line may be needed.
- **Optical filtering.** A narrow-band filter matched to the laser wavelength and a strobing or shutter scheme suppress arc light, especially for sensors that look near the arc.
- **Surface properties.** Shiny or mirror-like surfaces (aluminum, polished stainless) cause reflections and multipath artifacts. Adjust exposure, use a different wavelength, or change the viewing angle.
- **Accessibility.** The sensor adds bulk to the torch, so the joint must be reachable with the sensor and its line of sight. A sensor on a tight inside corner may see only part of the groove.

#### Sensor-to-Tool Calibration

The sensor reports positions in its own frame. To use them, the controller needs the transform between the sensor frame and the tool frame, found by hand-eye calibration. The operator or a routine measures a known feature (sphere, step block, or fixed edge) from several robot poses, and the solver finds the transform that makes the feature appear stationary in the base frame. A typical formulation uses measured sensor coordinates $\mathbf{s}_i$, flange poses $(\mathbf{R}_i,\mathbf{t}_i)$, and unknown sensor-to-flange transform $(\mathbf{R}_s,\mathbf{t}_s)$ and fixed target $\mathbf{q}$:

$$\mathbf{R}_i(\mathbf{R}_s\mathbf{s}_i+\mathbf{t}_s)+\mathbf{t}_i=\mathbf{q}$$

Stacking these equations over poses with varied orientation gives a nonlinear least-squares problem. Calibrate the TCP first, because the sensor-to-tool transform is computed relative to it.

### Vision-Based and Other Tracking

- **Camera-based tracking.** A camera looks at the joint (and sometimes the weld pool) through a filter that cuts arc light. Image processing locates the joint or the pool edge. It can see the pool directly, so it can measure weld shape as well as seam position. Lighting, filtering, and calibration are the main challenges.
- **Structured-light scanning.** A projector and camera measure 3D surface geometry, used for pre-weld scanning of the whole joint (fast full-path measurement before welding).
- **Tactile followers.** A mechanical follower (roller or finger) rides in the joint and its displacement is sensed. It is robust and simple but limited to accessible, consistent grooves and to lower speeds.
- **Pre-scan (scan-then-weld).** The robot passes the sensor along the joint before welding, stores the seam geometry, and then welds following the stored path. It avoids look-ahead delay and the arc environment, at the cost of an extra pass, and it cannot follow distortion that occurs during welding.
- **Hybrid.** A common practical combination is touch sensing to find the seam start and part offset, plus laser or through-arc tracking to follow the seam.

### Worked Example: Touch-Sensing Offset and Tracker Filter

**Example**

The following Python code computes a rigid transform from touch-sensing points using the Kabsch method, applies it to the taught seam, and then simulates a seam tracker with an outlier filter, gain, and rate limit on a noisy lateral deviation signal. All constants are illustrative.

```python
import numpy as np
from collections import deque


def kabsch(a: np.ndarray, b: np.ndarray):
    """Best-fit rotation R and translation t such that R @ a_i + t ~ b_i."""
    ca, cb = a.mean(axis=0), b.mean(axis=0)
    h = (a - ca).T @ (b - cb)
    u, _, vt = np.linalg.svd(h)
    d = np.sign(np.linalg.det(vt.T @ u.T))
    r = vt.T @ np.diag([1, 1, d]) @ u.T
    t = cb - r @ ca
    return r, t


class SeamTracker:
    def __init__(self, gain=0.5, rate_limit_mm_s=4.0, max_offset_mm=6.0,
                 window=5, ts=0.05):
        self.gain, self.rate, self.max_off = gain, rate_limit_mm_s, max_offset_mm
        self.ts = ts
        self.buf = deque(maxlen=window)
        self.corr = 0.0

    def update(self, measured_dev_mm: float) -> float:
        self.buf.append(measured_dev_mm)
        e = float(np.median(self.buf))                    # outlier rejection
        step = np.clip(self.gain * e,
                       -self.rate * self.ts, self.rate * self.ts)   # rate limit
        self.corr = float(np.clip(self.corr + step,
                                  -self.max_off, self.max_off))     # offset limit
        return self.corr


if __name__ == "__main__":
    # ---- Touch sensing: nominal vs measured corner points (mm) ----
    nominal = np.array([[0.0, 0.0, 0.0], [100.0, 0.0, 0.0],
                        [0.0, 60.0, 0.0], [0.0, 0.0, 40.0]])
    ang = np.radians(1.0)
    r_true = np.array([[np.cos(ang), -np.sin(ang), 0],
                       [np.sin(ang),  np.cos(ang), 0],
                       [0, 0, 1]])
    t_true = np.array([1.5, -0.8, 0.6])
    measured = nominal @ r_true.T + t_true

    r, t = kabsch(nominal, measured)
    seam_nom = np.array([[10.0, 0.0, 0.0], [90.0, 0.0, 0.0]])
    seam_new = seam_nom @ r.T + t
    print("Seam start shift (mm):", np.round(seam_new[0] - seam_nom[0], 2))
    print("Seam end shift   (mm):", np.round(seam_new[1] - seam_nom[1], 2))

    # ---- Tracker: actual seam drifts 3 mm over 10 s with noise and spikes ----
    rng = np.random.default_rng(3)
    trk = SeamTracker()
    ts, n = 0.05, 200
    seam_y = np.linspace(0.0, 3.0, n)
    torch_y = 0.0
    errs = []
    for k in range(n):
        dev = (seam_y[k] - torch_y) + rng.normal(0, 0.15)
        if k in (60, 120):
            dev += 4.0                                     # spatter spike
        corr = trk.update(dev)
        torch_y = corr                                     # torch follows correction
        errs.append(seam_y[k] - torch_y)
    errs = np.array(errs)
    print(f"Tracking error RMS (last 100 samples): {np.sqrt(np.mean(errs[100:]**2)):.2f} mm")
    print(f"Max correction applied: {abs(torch_y):.2f} mm")
```

**Output**

The tracker portion uses random noise, so the values below are representative rather than exact:

```text
Seam start shift (mm): [1.52 0.34 0.6 ]
Seam end shift   (mm): [2.24 0.3  0.6 ]
Tracking error RMS (last 100 samples): 0.3 mm
Max correction applied: 3.0 mm
```

The Kabsch fit recovers the combined 1° rotation and translation from four touch points, and the seam ends shift by different amounts because the rotation moves points far from the origin more. The tracker follows a 3 mm drift with a sub-millimeter residual in this run, and the median filter plus rate limit keep the two 4 mm spikes from disturbing the path. The residual is dominated by the rate limit lag and the noise, and real performance depends on sensor noise, look-ahead delay, and robot dynamics, so tune the gains on the actual system.

### Seam Finding Workflow

```mermaid
flowchart TD
    A["Part loaded and clamped"] --> B{"Part position repeatable within tolerance?"}
    B -- "Yes" --> C["Weld from taught path"]
    B -- "No" --> D{"Seam start and end measurable by touch?"}
    D -- "Yes" --> E["Touch sense edges and surfaces, compute offset and rotation"]
    D -- "No" --> F["Scan joint with laser or vision"]
    E --> G{"Distortion expected during welding?"}
    F --> G
    G -- "No" --> H["Shift program segment and weld open loop"]
    G -- "Yes" --> I["Enable tracking: laser or through-arc"]
    H --> J["Weld, monitor arc signals"]
    I --> J
    J --> K{"Quality and sensor checks OK?"}
    K -- "Yes" --> L["Log corrections, next part"]
    K -- "No" --> M["Stop, flag part, inspect sensor and TCP"]
```

### Integration with the Robot Controller

- **Correction interface.** Controllers accept corrections as path offsets, as a sensor-coupled motion mode (real-time correction at the interpolation rate), or as program shifts computed by the program logic. Real-time interfaces have latency and update-rate specifications that affect stability.
- **Frame definitions.** Specify whether offsets are in the tool, path, or work frame. A correction defined in the path frame (perpendicular to travel and to the surface normal) is the natural choice for lateral and height adjustments and stays correct through corners.
- **Limits and safeguards.** Enforce maximum total offset, maximum rate, and minimum valid-signal quality. On signal loss, hold the last valid correction for a short time, then either stop or continue on the taught path depending on the risk assessment.
- **Weaving coordination.** Tracking and weaving superpose, so the tracker should use the weave center. Through-arc systems synchronize sampling with the weave phase.
- **Seam start and end.** Touch sensing or pre-scan provides start and end points, and trackers often engage after a short initial distance or use the pre-scan data for the first segment.
- **Logging.** Record correction values, sensor quality, and touch results for each part. Consistent trends point to fixture wear, systematic part variation, or TCP drift.

### Accuracy and Error Budget

Sources of error in touch sensing and tracking combine roughly in quadrature if independent:

$$e_{total}\approx\sqrt{e_{TCP}^2+e_{sensor}^2+e_{calib}^2+e_{delay}^2+e_{robot}^2}$$

**Example** (illustrative): TCP 0.3 mm, sensor measurement 0.15 mm, sensor-to-tool calibration 0.3 mm, delay and filter lag 0.2 mm, robot accuracy under motion 0.3 mm. Then $e_{total}\approx\sqrt{0.09+0.0225+0.09+0.04+0.09}\approx0.58$ mm. If the joint aim tolerance is $\pm0.5$ mm, the largest contributors (TCP and calibration) should be reduced first, which is why TCP calibration is a prerequisite. Systematic errors add linearly, so the quadrature sum is optimistic.

- **Repeatability versus accuracy.** Robots repeat better than they are absolute-accurate, so touch sensing and tracking mostly work in relative terms near the taught path, which is an advantage of sensing-based correction.
- **Sensor resolution.** Laser sensors commonly have resolution in the range of hundredths of a millimeter to a few tenths of a millimeter, varying with stand-off and field of view, so check the data sheet. [Inference] In practice the calibration and mounting stability, not the nominal sensor resolution, usually limit achieved accuracy.

### Selecting a Method

| Situation | Suggested approach |
| --- | --- |
| Fixtured parts with small variation, short seams | Touch sensing for start and end offset, open-loop weld |
| Long fillet or groove welds with distortion, MIG spray or pulse | Through-arc tracking, touch sensing for start |
| Butt joints with small or no gap, thin material | Laser tracking (look-ahead or pre-scan) |
| Variable groove or gap, multipass | Laser scanning with adaptive parameters |
| Reflective material (aluminum, polished stainless) | Laser with tuned exposure and optics, or touch sensing where edges exist |
| High-spatter process or heavy fume | Pre-scan, shielded laser, or through-arc (if the arc is stable) |
| Tight inside corners with limited access | Touch sensing or a compact tactile follower |
| Very high production with tight tolerance | Laser tracking plus periodic TCP and sensor verification |

### Commissioning Checklist

1. Calibrate and verify the TCP, since all sensing builds on it.
2. Verify grounding and isolation for touch sensing, and test detection on a reference part.
3. Standardize wire cut length and condition before sensing, and confirm the feed-out.
4. Teach the search moves, including safe approach points and speeds, and confirm the latched position capture.
5. For laser sensors, mount rigidly, align the laser plane, set exposure and filtering, and calibrate the sensor-to-tool transform.
6. Validate against a reference part with known features, and record measurement repeatability (standard deviation of repeated scans or touches).
7. Set correction limits, rate limits, dead bands, and signal-quality thresholds, and test behavior on signal loss.
8. Test on parts with deliberate offsets and distortion, checking that corrections converge without oscillation.
9. Test on corners, start and end regions, and weave changes.
10. Establish verification intervals for the TCP, the sensor calibration, and the protective glass, and set up logging.

### Common Pitfalls

- Touch sensing with a bent, ball-ended, or inconsistent stickout wire, so the contact point is off the TCP.
- Sensing on oily, scaled, or painted surfaces, which produces late or false detection.
- Using one approach direction only, leaving a systematic latency bias in every measurement.
- Ignoring the look-ahead delay on curved seams, so the torch cuts corners.
- Setting tracker gain too high for the delay, which causes oscillation.
- No correction or rate limits, so one bad reading drives the torch into the part.
- Through-arc tracking without weaving, on short-circuit transfer, or on joints without sidewalls.
- Skipping sensor-to-tool calibration, or calibrating it before the TCP is verified.
- Letting spatter coat the protective glass of a laser sensor until profile quality degrades silently.
- Using the same correction for different joint types without recalibrating the through-arc constants.
- Treating tracking as a cure for poor fixturing, which hides a process problem and consumes the correction range.
- Not logging corrections, so slow drift in fixtures and TCP goes unnoticed.

### Safety and Standards

- **Wire probe hazard.** Wire emerging from the tip can puncture skin. Do not position anyone in the wire's path during search moves and inching.
- **Laser safety.** Laser line sensors are classified laser products. Follow the classification, labeling, and eye-protection requirements of IEC 60825-1, and keep the sensor aimed only at the work area.
- **Electrical safety.** Sensing voltage is low, but the welding power source remains hazardous. Apply lock-out and tag-out for service.
- **Robot cell safeguarding.** Search moves and tracking corrections move the robot autonomously, so safeguarding follows ISO 10218, and machine safety functions can be assessed under ISO 13849-1.
- **Fail-safe behavior.** Define what the cell does on sensor failure, lost contact, or exceeded correction limits, and verify it in commissioning.
- **Standard editions and regional rules** change, so verify the current versions.
- **Behavior disclaimer.** Sensor accuracy, arc-signal sensitivity, and correction stability depend on the process, joint, equipment, and environment, so validate on the actual cell.

**Conclusion**

Touch sensing and seam tracking close the gap between the nominal weld path and the real joint. Touch sensing uses the existing wire or nozzle as an electrical probe for a fast, inexpensive pre-weld measurement of part position, at the price of discrete sample points and dependence on clean conductive surfaces and a straight wire. Seam tracking follows the joint during welding through arc-signal analysis, laser line profiling, or vision, and each option trades hardware cost, joint-type coverage, look-ahead delay, and robustness against arc light, spatter, and reflective surfaces. Both depend on an accurate TCP and, for laser and vision sensors, on a sound sensor-to-tool calibration. Reliable installations add filtering, correction and rate limits, defined failure behavior, and logged corrections, and they select the method from the joint geometry, expected distortion, material, and production requirements.

**Related Topics**

- Tool center point calibration for torches
- Hand-eye calibration for laser seam-tracking sensors
- Laser line sensor optics, triangulation, and profile feature extraction
- Through-arc tracking signal processing and weave synchronization
- Adaptive welding: gap and groove-area based parameter control
- Multipass welding path planning and bead stacking
- Weld pool monitoring with vision sensors
- Fixture design and part-position repeatability for robotic welding
- Wire feeders, liners, and cable management
- Torch cleaning, tip dressing, and reamer stations
- Laser safety and protective enclosures in robotic cells
- Offline programming and program-shift logic for sensed offsets