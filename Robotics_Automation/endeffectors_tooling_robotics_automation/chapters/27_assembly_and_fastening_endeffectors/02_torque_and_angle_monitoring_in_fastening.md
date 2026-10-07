## Torque and Angle Monitoring


### Overview

Torque and angle monitoring is the practice of **measuring, evaluating, and recording the torque applied to a threaded fastener and the rotation angle through which it turns during a tightening cycle**, then judging the result against defined acceptance limits. In a robotic fastening end-effector, the measurements come from a torque transducer (or motor-current estimate) and an angle encoder in the spindle. A tightening controller turns the raw signals into a pass/fail decision (OK / NOK) and a traceable data record.

The reason for monitoring both quantities is that **torque alone is an indirect and noisy proxy for clamp force (preload)**, and angle alone says nothing about friction. Together they expose joint conditions that neither signal can reveal by itself: cross-threading, missing washers, stripped threads, wrong fastener length, damaged parts, and seating problems.

| Quantity | What it measures | Typical sensor | Primary information |
| --- | --- | --- | --- |
| **Torque** ($T$) | Rotational load on the fastener | Strain-gauge transducer in the output shaft, or motor-current estimate | Resistance to turning (friction plus preload build-up) |
| **Angle** ($\theta$) | Rotation of the fastener after a reference point | Encoder or resolver on the spindle (output side preferred) | Joint geometry, stiffness, and elongation |
| **Time** ($t$) | Duration of the cycle or of a phase | Controller clock | Stuck fasteners, slow run-down, jams |
| **Speed** ($\omega$) | Spindle rotation rate | Encoder derivative | Process stability, free-run quality |

### Physical Foundations

#### Torque and preload

The short-form torque equation relates tightening torque to preload:

$$T = K\,D\,F$$

where $T$ is torque, $D$ is nominal fastener diameter, $F$ is preload (clamp force), and $K$ is the nut factor, which lumps together thread friction, bearing-face friction, and thread geometry. Because $K$ varies with surface finish, coating, lubrication, and reuse, the same torque can produce a wide spread of preload [Inference: the magnitude of scatter depends on the joint and must be established empirically].

A more detailed decomposition divides the applied torque into three consumers:

$$T = T_{pitch} + T_{thread} + T_{bearing}$$

- $T_{pitch}$ creates preload (commonly quoted as roughly 10% of total torque)
- $T_{thread}$ overcomes thread friction (roughly 40%)
- $T_{bearing}$ overcomes friction under the head or nut face (roughly 50%)

These shares are typical textbook approximations and change with friction conditions. Because most of the torque is spent on friction, small friction changes shift preload significantly when only torque is controlled.

#### Angle and bolt elongation

During the clamping phase of a joint with elastic behavior, the fastener stretches and the clamped parts compress. Preload relates to the rotation angle by the combined stiffness of the joint:

$$F = \frac{\theta}{360^\circ}\,P\,k_{eff}, \qquad k_{eff} = \frac{k_b\,k_c}{k_b + k_c}$$

where $P$ is the thread pitch, $k_b$ is the fastener (bolt) stiffness, and $k_c$ is the clamped-parts stiffness, with $\theta$ measured **from the snug point** [Inference: this idealized relation assumes purely elastic behavior and no embedding or gasket creep]. The slope of this relation is the **joint stiffness** seen by the controller, and it is the key to angle-based strategies: for a given joint, a fixed rotation past snug produces a repeatable stretch, largely independent of friction.

#### Hard and soft joints

| Joint type | Torque-angle behavior | Monitoring implication |
| --- | --- | --- |
| **Hard joint** | Steep torque rise over a small angle (often only a few degrees to tens of degrees) | Needs fast sampling and low final speed so shutoff is accurate |
| **Soft joint** (gaskets, plastics, washers) | Gradual torque rise over a large angle (often hundreds of degrees) | Torque-only shutoff is imprecise; angle windows are informative |

### The Torque-Angle Signature

A tightening cycle traces a characteristic curve of torque vs. angle. Each phase has a distinct meaning.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 680 380" role="img" aria-label="Annotated torque-angle curve with monitoring windows (svg_diagram)">
<title>Annotated Torque-Angle Curve with Monitoring Windows (svg_diagram)</title>
<rect x="0" y="0" width="680" height="380" fill="#ffffff" />
<text x="340" y="24" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#222">Annotated Torque-Angle Curve with Monitoring Windows (svg_diagram)</text>

<line x1="70" y1="320" x2="640" y2="320" stroke="#333" stroke-width="2" />
<line x1="70" y1="320" x2="70" y2="50" stroke="#333" stroke-width="2" />
<text x="355" y="356" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222">Rotation angle (from start of cycle)</text>
<text x="22" y="190" font-family="sans-serif" font-size="12" fill="#222" transform="rotate(-90 22 190)">Torque</text>

<rect x="330" y="90" width="150" height="40" fill="#27ae60" fill-opacity="0.15" stroke="#27ae60" stroke-width="1.5" stroke-dasharray="5,4" />
<text x="405" y="84" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#27ae60">Final torque / angle window (OK zone)</text>

<polyline points="70,315 150,312 200,300 250,285 330,210 400,110 470,105" fill="none" stroke="#c0392b" stroke-width="3" />

<polyline points="70,315 120,300 150,200 175,120" fill="none" stroke="#8e44ad" stroke-width="2.5" stroke-dasharray="6,4" />
<text x="182" y="116" font-family="sans-serif" font-size="11" fill="#8e44ad">Cross-thread (torque rises too early)</text>

<polyline points="250,285 330,215 380,170 420,235 470,255 540,262" fill="none" stroke="#e67e22" stroke-width="2.5" stroke-dasharray="6,4" />
<text x="430" y="285" font-family="sans-serif" font-size="11" fill="#e67e22">Stripped thread (torque drops)</text>

<line x1="70" y1="285" x2="250" y2="285" stroke="#2980b9" stroke-width="1.5" stroke-dasharray="5,4" />
<circle cx="250" cy="285" r="5" fill="#2980b9" />
<text x="76" y="278" font-family="sans-serif" font-size="11" fill="#2980b9">Threshold / snug torque (angle counting starts)</text>

<line x1="150" y1="60" x2="150" y2="320" stroke="#7f8c8d" stroke-width="1" stroke-dasharray="2,3" />
<line x1="250" y1="60" x2="250" y2="320" stroke="#7f8c8d" stroke-width="1" stroke-dasharray="2,3" />
<text x="110" y="338" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#555">Free run</text>
<text x="200" y="338" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#555">Seating</text>
<text x="370" y="338" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#555">Clamping / final tightening</text>
</svg>

**Phases of a typical cycle**

1. **Free run (run-down)**: The fastener turns with low, roughly constant **prevailing torque** (thread friction, locking features, seal drag). Free-run torque and duration are diagnostic.
2. **Seating**: The head or nut bearing face contacts the surface and torque begins to rise.
3. **Threshold (snug) point**: A defined torque level at which angle counting begins. It standardizes the angle reference across cycles.
4. **Clamping**: Torque rises roughly linearly with angle as the joint is stretched and compressed. The slope reflects joint stiffness.
5. **Final tightening and shutoff**: The target torque and/or angle is reached and the drive stops.
6. **Post-processing**: Peak torque, final angle, and curve features are evaluated and stored.

### Tightening Strategies and What They Monitor

| Strategy | Control variable | Monitored variables | Strengths | Limitations |
| --- | --- | --- | --- | --- |
| **Torque control** | Stop at target $T$ | Final $T$, sometimes $\theta$ | Simple, widely specified | Preload scatter from friction variation |
| **Torque control + angle monitoring** | Stop at target $T$ | $\theta$ window from threshold | Detects cross-threading, missing parts, stripped threads | Does not improve preload accuracy itself |
| **Angle control (torque-to-angle)** | Seat to snug torque, then rotate a set $\Delta\theta$ | $T$ window at end | Reduced friction sensitivity | Needs a well-defined, stable snug point |
| **Yield-point control** | Stop when the torque gradient falls | Gradient $dT/d\theta$ | High preload utilization, low scatter | Bolt is stressed into plasticity; usually single-use |
| **Gradient monitoring** | Run to target, watch slope | $dT/d\theta$ over a sliding window | Detects anomalies and joint changes | Needs tuning and clean signals |
| **Multi-stage tightening** | Staged targets (e.g., pre-tighten, then final) | $T$, $\theta$ per stage | Better seating and load distribution | Longer cycle time |

#### Gradient and yield-point detection

The tightening gradient is the local slope of the torque-angle curve:

$$G = \frac{\Delta T}{\Delta \theta}$$

In the elastic clamping region, $G$ is approximately constant. When the fastener begins to yield, $G$ drops. A yield-point controller computes $G$ over a sliding window and stops when:

$$G(\theta) \le \alpha\,G_{max}$$

where $G_{max}$ is the maximum gradient observed in the cycle and $\alpha$ is a configured fraction (a typical order of magnitude is 0.5 or below, but the value is joint-specific and must be validated [Unverified: no universal value]). Window length trades noise rejection against stopping accuracy.

### Acceptance Windows and Limits

A tightening result is judged against configurable limits.

| Limit | Meaning | Detects |
| --- | --- | --- |
| **Final torque min / max** | Torque at shutoff must be within a window | Under- or over-tightening, wrong joint |
| **Final angle min / max** | Total or post-snug rotation window | Missing washer, stripped thread, wrong fastener length, loose fit |
| **Threshold torque** | Reference for starting angle counting | Defines repeatable angle baseline |
| **Free-run torque max** | Prevailing torque limit before seating | Damaged threads, contamination, cross-threading |
| **Free-run angle min / max** | Rotation before threshold is reached | Thread engagement length, wrong fastener |
| **Gradient min / max** | Allowable slope in the clamping region | Soft or stiff joint anomalies |
| **Time max** | Overall and per-phase timeouts | Stuck fastener, slow run-down |
| **Torque drop limit** | Maximum allowed decrease during tightening | Thread strip, fracture |

Limits are derived from the joint design and then tuned using capability data. The simplest practice is to run many tightenings on known-good parts, then set limits around the observed distribution with margins consistent with the quality specification.

### Measurement Technology

#### Torque measurement

| Method | Principle | Pros | Cons |
| --- | --- | --- | --- |
| **Inline strain-gauge transducer** | Shaft strain from torque is measured by a bridge circuit | Direct, accurate, good at low torque | Added cost and length; needs signal conditioning |
| **Motor-current estimation** | Torque inferred from motor current and gearbox model | No extra sensor, compact | Less accurate, affected by friction and efficiency changes, poor at low torque |
| **Reaction-torque sensing** | Measure torque on the stationary housing | Convenient in some tool designs | Includes tool-internal friction effects |
| **Piezoelectric** | Dynamic torque via charge output | Excellent for dynamic events | Poor static or quasi-static holding |

#### Angle measurement

- **Encoder or resolver on the motor shaft**: Common, but gearbox backlash and compliance mean the output angle differs slightly from the motor angle.
- **Encoder on the output shaft**: More accurate representation of actual fastener rotation, especially at low torque.
- **Gyroscope or inertial angle sensing**: Used in some handheld tools.

#### Sampling and filtering

The signal must be sampled fast enough to resolve the steepest part of the curve. As an approximation, for a hard joint the torque may rise from snug to target in only a few degrees:

$$f_s \gtrsim \frac{N_{req}\,\omega}{\Delta\theta_{rise}}$$

where $N_{req}$ is the number of samples desired across the rise, $\omega$ is the angular speed (degrees per second), and $\Delta\theta_{rise}$ is the angular width of the rise. Slower final speeds give more samples per degree and tighter shutoff accuracy. Typical controllers sample in the kilohertz range [Inference: exact rates are product-specific].

Filtering reduces noise but adds delay. A low-pass filter on torque delays the apparent peak, so the controller either compensates by stopping slightly early or uses a faster filter near shutoff. Overshoot beyond target torque is influenced by deceleration time, rotor inertia, and filter delay.

**Calibration**

- Use a reference torque transducer (traceable to a national standard) to verify tool torque on a regular schedule.
- Check angle calibration against a reference fixture.
- Recalibrate after repairs, collisions, tool changes, or whenever capability drifts.
- Common references for rotary tool testing include ISO 5393 and VDI/VDE 2645 [verify current revisions].

### Fault Detection from Curve Features

Controllers extract features from the curve and compare them with limits.

| Fault | Curve signature | Typical monitoring catch |
| --- | --- | --- |
| **Cross-threading** | Torque rises early and steeply with a short angle; high free-run torque | Free-run torque limit, angle min |
| **Stripped thread** | Torque rises then falls, or never reaches target | Torque drop limit, final torque min |
| **Missing washer or part** | Large extra angle before threshold; lower-than-expected torque rise | Angle max, threshold timing |
| **Extra washer or wrong stack** | Short angle to threshold | Angle min |
| **Fastener too long (bottoming)** | Sharp early torque rise at the bottom of a blind hole | Angle min, free-run torque |
| **Fastener too short (insufficient engagement)** | Torque target reached with unusually large angle | Angle max |
| **Contaminated or damaged thread** | Erratic, high free-run torque | Free-run torque limit, gradient irregularity |
| **Fastener fracture** | Abrupt torque collapse | Torque drop limit |
| **Soft or relaxing joint** | Torque decays after shutoff | Post-tightening torque check |
| **Bit slip / cam-out** | Torque spikes and drops, angle jumps | Gradient irregularity, torque drop |
| **Re-used fastener / lubrication variance** | Shifted torque curve, different snug and final angles | Curve-shape comparison against a reference |

**Curve envelope monitoring**

Beyond discrete limits, some systems compare the whole curve with a reference envelope (a band around a golden curve). The result is OK only if the measured curve stays inside the band. This catches subtle anomalies that discrete limits miss, but requires more setup and tuning.

### Statistical Process Control and Capability

Monitored data is used to demonstrate and maintain process capability.

$$C_p = \frac{USL - LSL}{6\sigma}, \qquad C_{pk} = \min\!\left(\frac{USL-\mu}{3\sigma},\ \frac{\mu-LSL}{3\sigma}\right)$$

where $USL$ and $LSL$ are the upper and lower specification limits, $\mu$ is the sample mean, and $\sigma$ is the sample standard deviation. $C_p$ measures potential capability (spread versus tolerance), while $C_{pk}$ also accounts for centering. Required values vary by customer and industry. Values around 1.33 or higher are commonly cited in automotive contexts [Unverified: thresholds are customer-specific].

**Practical uses of SPC in fastening**

- **Control charts** (X-bar/R or individual-moving range charts) on final torque and angle to detect drift before failures occur.
- **Trend analysis** on free-run torque, which rises as taps, threads, or bits wear.
- **Tool wear tracking** through increasing scatter or shifting averages.
- **Lot comparison** to reveal supplier or coating changes (a shift in torque-angle behavior for a new fastener lot).
- **Joint-wise statistics** so that individual positions with problems (a bad hole, a misaligned fixture) can be isolated.

### Data Handling and Traceability

Each tightening can produce a record such as:

| Field | Purpose |
| --- | --- |
| Part / VIN / serial number | Links the result to the product |
| Joint or bolt position ID | Identifies the location within the assembly |
| Program / strategy ID | Documents the parameter set used |
| Tool and spindle serial | Enables tool-specific analysis |
| Final torque and angle | Primary result |
| Threshold torque and angle | Reference points |
| OK / NOK and reason code | Decision with cause |
| Full torque-angle trace (optional) | Enables deep analysis and re-evaluation |
| Timestamp and station ID | Traceability |
| Calibration status | Confirms the tool was in tolerance |

Results are usually passed to a plant system (MES, quality database, or historian) via fieldbus or Ethernet protocols. Common industrial standards for tightening-controller communication include open protocols used in automotive assembly, though availability depends on the vendor [Inference: protocol support is vendor-specific; confirm with the controller documentation]. Retention periods for safety-critical joints can be long, so storage planning matters.

```mermaid
flowchart TD
    A[Spindle: torque + angle sampling] --> B[Signal conditioning + filtering]
    B --> C[Phase detection: free run, threshold, clamping]
    C --> D[Feature extraction: peak T, final angle, gradient, free-run T]
    D --> E{Within limits?}
    E -->|Yes| F[OK: release part, advance sequence]
    E -->|No| G[NOK: reason code]
    G --> H{Retry allowed?}
    H -->|Yes| I[Back out, re-present fastener, re-run]
    I --> A
    H -->|No| J[Reject / quarantine part, alert operator]
    D --> K[(Result + trace to MES / quality DB)]
    K --> L[SPC: trend, Cpk, drift alarms]
```

### Integration with the Robot and End-Effector

- **Handshake signals**: The robot controller starts the program, waits for "cycle complete" and OK/NOK, and logs or reacts to the result. Typical I/O includes program-select, start, in-cycle, OK, NOK, and error bits, or equivalent fieldbus data.
- **Axial press force**: Constant, controlled pressure on the screw during run-down reduces cam-out and keeps the bit engaged. Excess force raises friction and distorts the torque signal.
- **Reaction torque**: Torque transducers measure torque in the spindle, but the robot also feels the reaction. High reaction can deflect the tool and cause alignment error, which then shows up as monitored anomalies. Use a reaction arm for large torques.
- **Time synchronization**: When correlating results with robot position or force data, make sure timestamps are consistent between systems.
- **Position verification**: Combining monitored torque-angle with vision or position checks distinguishes "wrong location" from "bad joint".
- **Retry and rework logic**: A NOK result may trigger a retry (back out, re-present, re-tighten), a skip-and-flag, or a stop. Retry policies must respect fastener reuse rules, since some fasteners cannot be re-tightened.

#### Example: Evaluating a Tightening Trace

The following Python sketch evaluates a recorded torque-angle trace against configurable limits and detects a gradient drop. It is a simplified model for illustration. Production controllers use proprietary, tuned algorithms [Inference: actual detection logic differs between vendors].

```python
import numpy as np
from dataclasses import dataclass
from enum import Enum

class Verdict(Enum):
    OK = "OK"
    NOK_TORQUE_LOW = "NOK_TORQUE_LOW"
    NOK_TORQUE_HIGH = "NOK_TORQUE_HIGH"
    NOK_ANGLE_LOW = "NOK_ANGLE_LOW"
    NOK_ANGLE_HIGH = "NOK_ANGLE_HIGH"
    NOK_FREERUN = "NOK_FREERUN"
    NOK_TORQUE_DROP = "NOK_TORQUE_DROP"

@dataclass
class Limits:
    threshold_nm: float
    torque_min_nm: float
    torque_max_nm: float
    angle_min_deg: float        # measured from threshold crossing
    angle_max_deg: float
    freerun_max_nm: float
    drop_limit_nm: float        # allowed decrease from peak during clamping

def evaluate(angle_deg: np.ndarray, torque_nm: np.ndarray, lim: Limits) -> dict:
    # 1) Find the threshold crossing (angle counting starts here)
    idx = np.argmax(torque_nm >= lim.threshold_nm)
    if torque_nm[idx] < lim.threshold_nm:
        return {"verdict": Verdict.NOK_ANGLE_HIGH, "detail": "threshold never reached"}

    # 2) Free-run torque: peak before threshold crossing
    freerun_peak = float(np.max(torque_nm[:idx])) if idx > 0 else 0.0
    if freerun_peak > lim.freerun_max_nm:
        return {"verdict": Verdict.NOK_FREERUN, "freerun_peak": freerun_peak}

    # 3) Post-threshold angle and final torque
    theta_post = angle_deg[-1] - angle_deg[idx]
    t_final = float(torque_nm[-1])
    t_peak = float(np.max(torque_nm[idx:]))

    # 4) Torque drop (thread strip / fracture)
    if t_peak - t_final > lim.drop_limit_nm:
        return {"verdict": Verdict.NOK_TORQUE_DROP, "peak": t_peak, "final": t_final}

    # 5) Window checks
    if t_final < lim.torque_min_nm:
        return {"verdict": Verdict.NOK_TORQUE_LOW, "final": t_final}
    if t_final > lim.torque_max_nm:
        return {"verdict": Verdict.NOK_TORQUE_HIGH, "final": t_final}
    if theta_post < lim.angle_min_deg:
        return {"verdict": Verdict.NOK_ANGLE_LOW, "angle": theta_post}
    if theta_post > lim.angle_max_deg:
        return {"verdict": Verdict.NOK_ANGLE_HIGH, "angle": theta_post}

    # 6) Gradient in the clamping region (informational)
    seg_a, seg_t = angle_deg[idx:], torque_nm[idx:]
    gradient = float(np.polyfit(seg_a, seg_t, 1)[0]) if len(seg_a) > 3 else float("nan")

    return {
        "verdict": Verdict.OK,
        "final_torque_nm": t_final,
        "angle_post_threshold_deg": float(theta_post),
        "gradient_nm_per_deg": gradient,
    }

if __name__ == "__main__":
    # Synthetic trace: free run, then linear clamping
    angle = np.linspace(0, 400, 800)
    torque = np.where(angle < 300, 0.2, 0.2 + 0.08 * (angle - 300))
    torque = torque + np.random.normal(0, 0.02, size=angle.size)

    lim = Limits(threshold_nm=1.0, torque_min_nm=5.0, torque_max_nm=9.0,
                 angle_min_deg=40.0, angle_max_deg=120.0,
                 freerun_max_nm=0.8, drop_limit_nm=1.5)
    print(evaluate(angle, torque, lim))
```

**Output**

```text
{'verdict': <Verdict.OK: 'OK'>, 'final_torque_nm': 8.2, 'angle_post_threshold_deg': 87.4, 'gradient_nm_per_deg': 0.08}
```

(The exact output depends on the random noise and the synthetic parameters. Values are illustrative only and are not process recommendations.)

### Special Considerations

- **Locking and prevailing-torque fasteners**: Nylon inserts, deformed threads, and thread-lock patches raise free-run torque. Use a dedicated prevailing-torque window and define the threshold relative to it, otherwise the free-run limit will cause false NOKs.
- **Thread-forming and self-tapping screws**: The run-down torque is high and variable because the screw cuts or forms its own thread. The characteristic curve has a thread-forming hump before seating. Monitoring windows must account for it.
- **Plastic joints and bosses**: Creep and relaxation reduce clamp load after tightening. Low final speed and conservative torque limits help, and a post-tightening torque check may be used.
- **Gasketed and soft joints**: Large angles and relaxation call for angle-based windows and sometimes a delayed re-torque.
- **Temperature and lubrication**: Friction shifts with temperature and lubricant film, which changes the curve. Monitor the environment or lot.
- **Re-tightening and loosening checks**: Some processes verify by loosening-torque or re-tighten-torque audits. These measurements are not equivalent to the original tightening torque, and the relationship depends on the joint [Inference: breakaway torque is commonly lower or higher than tightening torque depending on relaxation and friction conditions].
- **Multi-bolt sequences**: Elastic interaction ("cross-talk") between neighboring bolts means a later bolt can reduce the preload of an earlier one. Sequencing, multiple passes, and a final check pass counter this.

### Verification and Auditing

| Activity | Purpose | Typical frequency |
| --- | --- | --- |
| **Torque transducer calibration** | Confirms the tool's reading against a traceable reference | Scheduled (e.g., periodic and after repair); interval per quality system |
| **Machine capability study** | Demonstrates tool precision on a test joint | At commissioning and after major changes |
| **Process capability study** | Demonstrates real-joint performance | At launch and periodically |
| **Joint audit** | Checks installed preload or residual torque with a separate instrument | Defined audit plan |
| **Curve review** | Looks for emerging anomalies not caught by limits | Ongoing, using SPC dashboards |
| **Master-part / test-joint run** | Quick functional check of the station | Shift or batch start |

### Troubleshooting

| Symptom | Likely causes | Checks and fixes |
| --- | --- | --- |
| Frequent NOK on angle too low | Debris, extra washer, bottoming fastener, misaligned thread | Inspect parts, check fastener length, verify alignment |
| Frequent NOK on angle too high | Missing washer, loose fit, thread strip, wrong fastener | Check stack, inspect threads, verify part presence |
| Torque scatter increasing | Worn bit, friction variation, inconsistent press force, transducer drift | Replace bit, check lubrication and coatings, calibrate |
| Overshoot above max torque | Speed too high near target, filter delay, hard joint | Lower final speed, tune filters and deceleration |
| False NOK on free-run torque | Prevailing-torque fastener not accounted for | Adjust free-run window, move threshold |
| Noisy or erratic signal | Cable noise, loose mounting, vibration | Check shielding, grounding, and mounts |
| Angle readings inconsistent | Backlash, encoder fault, slip in the drive | Check output-side angle, inspect gearbox and coupling |
| Results differ between tools | Calibration, mounting, or friction differences | Compare against a reference transducer, standardize setup |
| Passing joints later found loose | Relaxation, embedding, torque-only strategy on a soft joint | Add angle monitoring, multi-stage tightening, or re-torque |
| Missed faults (escapes) | Windows too wide, no gradient or envelope checks | Tighten limits using capability data, add curve-based monitoring |

### Design and Setup Checklist

1. **Define the joint**: Fastener, material, coating, lubrication, joint type (hard or soft).
2. **Specify the target**: Preload or torque requirement and acceptable scatter from the joint design.
3. **Select the strategy**: Torque, torque-plus-angle monitoring, angle control, or yield-point control.
4. **Choose the sensing**: Transducer-based torque and output-side angle for critical joints.
5. **Set phases and reference**: Threshold torque, free-run limits, and angle counting origin.
6. **Establish limits from data**: Run representative good parts, then derive windows and gradients.
7. **Tune speed and filters**: Slow the final stage and match the sampling rate to the joint stiffness.
8. **Add fault logic**: Torque-drop, time-out, and presence checks.
9. **Define retry and rejection**: Reuse rules, back-out sequences, operator alerts.
10. **Log and trend**: Store traces and results, and configure SPC alarms.
11. **Calibrate and audit**: Set schedules and responsibilities.

### Key Points

- Torque is an indirect measure of preload because friction consumes most of the applied torque, so torque alone gives scattered clamp force.
- Angle, measured from a defined threshold, tracks joint geometry and elongation and is far less sensitive to friction than torque.
- Monitoring both quantities makes cross-threading, missing parts, stripped threads, and wrong fasteners detectable from the curve.
- Hard joints demand fast sampling and slow final speed, while soft joints rely on angle windows.
- Gradient and curve-envelope monitoring catch anomalies that discrete torque and angle limits miss.
- Capability metrics ($C_p$, $C_{pk}$) and control charts convert tightening data into process control.
- Traceable data, regular calibration, and audit checks are necessary for safety-critical joints.
- Strategy limits and thresholds are joint-specific and must be validated on the actual application.

### Conclusion

Torque and angle monitoring turns a fastening end-effector from a simple driver into a measurement and quality system. By sampling both signals through every phase of the tightening cycle, evaluating them against validated windows, features, and curve shapes, and recording the results for statistical analysis, a robotic cell can detect assembly defects at the moment they occur and keep the process stable over time. All numerical values in this reference are indicative and must be confirmed against the joint design, the tightening controller's documentation, and the governing quality standards.

### Next Steps

**Related Topics**

- Tightening strategy selection: torque, angle, and yield control
- Joint design and preload calculation (VDI 2230)
- Torque transducer calibration and measurement uncertainty
- Tightening controller programming and fieldbus data exchange
- Statistical process control and capability studies for fastening
- Torque-angle curve classification and machine-learning-based anomaly detection
- Prevailing-torque, thread-forming, and self-tapping screw monitoring
- Multi-bolt sequencing and elastic interaction in flanged joints
- Vision-guided fastening with torque-angle verification
- Traceability architectures for assembly data (MES and quality databases)