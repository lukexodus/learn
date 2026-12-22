## Teach by demonstration for gripper setup


### Overview and Scope

**Teach by demonstration** (also called teach-in, lead-through setup, or programming by demonstration) is a family of setup methods in which a person shows the gripper or robot what to do, and the system records the result as parameters instead of the person typing numeric values. For a gripper, the "demonstration" is usually one of the following:

- Placing a real part between the fingers and commanding a **teach** action, so the controller stores the measured part width as a position or a width window.
- Hand-guiding the fingers (back-driving the jaws, or moving them with a jog button) to a desired open position, pre-grip position, or release position, and storing it.
- Gripping a part at a chosen force level (using a pendant, button, or app) and recording the resulting force and stall width.
- Moving the robot by hand-guiding to the pick and place poses, with the gripper actions recorded at those poses.
- Showing several example parts so the system derives statistical limits.
- Recording a full demonstrated cycle (approach, grip, carry, release) and replaying it as a recipe.

The purpose is to shorten commissioning and changeover, reduce transcription errors, make setup accessible to operators who are not programmers, and tie parameters to real parts rather than to drawing dimensions. The weakness is that a demonstration captures only what was shown, so repeatability, representativeness, and documentation need explicit control.

This reference covers the teachable quantities, teach mechanisms, data flow, the underlying math (offsets, statistics, force teaching), algorithms for deriving windows and recipes, hand-guiding and robot-level teaching, user interfaces and interlocks, validation, safety, and failure modes.

Teach functions, button behavior, parameter names, and storage behavior differ by manufacturer, so all signal names, commands, and thresholds in this reference are illustrative. Verify behavior against the specific gripper and controller documentation.

### Core Terminology

| Term | Meaning |
| --- | --- |
| Teach / teach-in | Storing a measured or demonstrated value into a parameter. |
| Teach by demonstration | Setup in which a human shows a behavior or example and the system derives parameters from it. |
| Teach command | Control signal (button, bit, service call, pendant action) that triggers the store. |
| Reference part (golden part) | A known-good part used to teach nominal values. |
| Sample set | Several parts used to estimate variation. |
| Width window | Acceptable range of part width at stall. |
| Finger offset | Distance between the jaw reference face and the finger contact face. |
| Recipe | Stored set of position, speed, force, and window values for a part type. |
| Hand-guiding | Physically moving a robot or gripper axis by hand, with the controller reading the motion. |
| Kinesthetic teaching | Hand-guiding a robot through a motion to record it. |
| Back-drivable | A mechanism that can be moved by external force on the output side. |
| Teach lock / write protection | Mechanism that prevents unauthorized or accidental teach actions. |
| Verification run | A test cycle executed after teaching to confirm the taught values work. |
| Provenance | Record of who taught what, when, with which part, and under which software version. |

### Why Teach by Demonstration

1. **Speed**: a width taught from a real part takes seconds, whereas measuring, calculating offsets, and typing values takes minutes.
2. **Fewer transcription errors**: a stored measurement avoids mistyped digits and unit mix-ups (mm versus 0.1 mm, N versus percent).
3. **Real-part fidelity**: the taught value includes real effects (pad compliance, finger deflection, part shape) that a drawing dimension omits.
4. **Operator accessibility**: line operators and technicians can set up new part variants without a programming tool.
5. **Changeover**: a teach button on the gripper or pendant supports quick recipe creation for a new variant.
6. **Consistency between setup and production**: the same gripper measures the part during teaching and during production, which cancels some systematic errors (for example a constant offset).

The same properties introduce risks: a bad demonstration (a worn, oversize, or contaminated sample) bakes a bad value into the recipe, and an undocumented teach action can silently change production behavior.

### What Can Be Taught

| Quantity | Demonstration | Notes |
| --- | --- | --- |
| Part width (stall position) | Grip a reference part, teach | Basis for the width window and part verification |
| Open (release) position | Jog fingers to the desired clearance, teach | Sets approach clearance and cycle time |
| Pre-grip (approach) position | Jog fingers to part width plus margin, teach | Margin should cover part and placement tolerance |
| Grip force | Choose force on the pendant or app while gripping, store | Force may be commanded as a percentage or in newtons |
| Hold force | Reduce the force after grip, store | Reduces heat in servo grippers |
| Finger offset | Close fingers on a gauge block, teach | Needed so commanded width equals contact width |
| Missed-pick limit | Close with no part, teach | Closed-width threshold with a margin |
| Tolerance window | Grip several parts, derive statistically | Needs sample size and a representative set |
| Speed and acceleration | Observe a test run and adjust by feel | Usually tuned and then stored |
| Grip pose on the part (robot) | Hand-guide the robot to the grasp pose, teach | Defines the tool center point relation to the part |
| Pick and place waypoints | Hand-guide through the path, record | Gripper actions attached to waypoints |
| Complete grip sequence | Record a demonstrated cycle | Replayed as a recipe |

### Teach Mechanisms

#### Physical Teach Button or Switch

Some grippers and sensors provide a teach input (a button on the housing or a dedicated wire). The user places the reference part, presses the button, and the device stores the width. Typical features include a status LED (flashing during teach, steady on success, a distinct pattern for error) and a timeout.

#### Teach Command over the Interface

Digital I/O, IO-Link, or fieldbus interfaces often expose a **teach command bit** or a **system command**. The PLC or robot program can then run a teach sequence automatically, for example after an operator confirms that a reference part is loaded.

#### Pendant or Software Wizard

Robot vendors provide gripper plug-ins with guided screens ("Close on part, press OK, grip width stored"). The plug-in writes the values to the gripper or into the robot program.

#### Web Interface or Mobile App

Some grippers host a configuration page with jog, teach, test, and save functions. This is convenient for commissioning, but the saved parameters must be exported to the project so a replacement device can be configured.

#### Hand-Guiding the Robot

For robot-level teaching, the user moves the arm by hand (using a force/torque sensor, joint torque sensing, or a freedrive mode) to the grasp pose and triggers the gripper close. The controller stores the pose and the gripper result as a waypoint action. Hand-guiding is normally limited to collaborative or specially configured robots, and it requires a risk assessment because the robot moves under human contact.

```mermaid
flowchart TD
    A["Teach request"] --> B{"Teach source"}
    B --> C["Physical button on gripper"]
    B --> D["Command bit / system command over I/O or IO-Link"]
    B --> E["Pendant or software wizard"]
    B --> F["Hand-guided robot pose + gripper action"]
    C --> G["Gripper controller measures and stores"]
    D --> G
    E --> G
    F --> H["Robot controller stores pose + triggers gripper teach"]
    H --> G
    G --> I["Validate: range, plausibility, repeatability"]
    I --> J["Store to recipe in gripper, PLC, or robot"]
    J --> K["Verification run"]
```

### Teaching Part Width

#### Basic Procedure

1. Confirm that the gripper is homed, the finger offset is calibrated, and the fingers are tight.
2. Place the **reference part** at the intended grip location (not just anywhere between the fingers, because the grip location affects width on tapered or irregular parts).
3. Close at the intended contact speed and force (a different speed or force can change the stall position for compliant parts).
4. Wait for the settling time, then trigger the teach.
5. The controller stores the stall width as $w_{nom}$ and applies the default or specified window.
6. Open, remove the part, and repeat. Compare the repeated values.

#### Width Computation

The gripper reports the distance between jaw reference faces $w_{jaw}$. With pad inward thickness $t_f$ on each finger, the true contact width of an external grip is:

$$w_{part} = w_{jaw} - 2t_f$$

If the finger offset is wrong by $\Delta t$, the taught width carries an error of $2\Delta t$, but a teach performed with the same fingers and the same offset can still verify parts consistently, since the same error appears at production time. The error does reappear when the finger set changes, when the offset is later corrected, or when a taught value is compared with a drawing dimension. Record the offset that was active during the teach.

#### Teaching Statistics from Multiple Parts

For $n$ taught samples $w_1, \ldots, w_n$:

$$\bar{w} = \frac{1}{n}\sum_{k=1}^{n} w_k,\qquad s = \sqrt{\frac{1}{n-1}\sum_{k=1}^{n}(w_k - \bar{w})^2}$$

The sample standard deviation $s$ uses Bessel's correction. A candidate window is:

$$[\,\bar{w} - h,\; \bar{w} + h\,],\qquad h = \max\!\big(k\,s,\; T_p + \varepsilon_m\big)$$

with $k$ commonly near 3, the part tolerance half-width $T_p$, and the measurement uncertainty $\varepsilon_m$. The $\max$ prevents a very small sample variation (for example, ten parts from the same machine and shift) from producing a window that is narrower than the part's real tolerance.

**Worked example.** Ten good parts yield $\bar{w} = 32.04$ mm and $s = 0.04$ mm. With $k = 3$, $ks = 0.12$ mm. The drawing tolerance is $\pm 0.20$ mm and the measurement uncertainty is 0.15 mm, so $T_p + \varepsilon_m = 0.35$ mm. Then $h = \max(0.12, 0.35) = 0.35$ mm, giving a window of $32.04 \pm 0.35$ mm, i.e. 31.69 to 32.39 mm.

**Confidence in the mean.** The standard error of the mean is $s/\sqrt{n}$. For the example, $0.04/\sqrt{10} \approx 0.013$ mm, so the nominal value is well determined, while the window is governed by tolerance and measurement uncertainty and not by sample size.

**Check discrimination.** If a look-alike variant differs by $\delta$, the rule of thumb for reliable separation is $T_p + \varepsilon_m < \delta/2$ [Inference; add margin suited to the process]. When this check fails, a width window cannot separate the variants, and a second indication (mass, vision, or a code) is needed.

#### Outlier Handling in Teach

A sample set may contain a bad part or a mis-seated grip. Simple robust handling:

- Compute the median and the median absolute deviation (MAD).
- Flag samples beyond $\text{median} \pm 3.5 \cdot 1.4826 \cdot \text{MAD}$ as suspect, and ask the operator to confirm or repeat.
- Reject teach commands where the repeat spread exceeds a limit, and show an error.

### Teaching Positions by Jogging

For open and pre-grip positions, the operator jogs the fingers (a button, pendant, or software) and stores the position.

- **Pre-grip position** should equal the largest part width in the family plus a margin that covers part tolerance, placement error, and finger deflection. A tighter pre-grip shortens travel, which reduces time (see below).
- **Release position** should clear the part on release without hitting nest walls. For nested parts, the available clearance is set by the nest geometry, not the part alone.
- **Verify the stroke envelope**: the taught open width plus finger geometry must fit inside the nest, bin, or fixture. Offline simulation or a slow test move confirms this.

**Cycle time effect of pre-grip.** For a trapezoidal velocity profile with per-jaw travel $d$, speed limit $v$, and acceleration $a$:

$$t = \frac{d}{v} + \frac{v}{a}\quad (d \ge v^{2}/a),\qquad t = 2\sqrt{\frac{d}{a}}\quad (d < v^{2}/a)$$

With $v = 100$ mm/s and $a = 1000$ mm/s², a full-open approach of $d = 40$ mm takes $0.5$ s, whereas a taught pre-grip with $d = 6$ mm takes $2\sqrt{0.006} \approx 0.155$ s. Teaching a tight but safe pre-grip therefore saves about 0.35 s per move.

### Teaching Force

Force can be demonstrated by closing on the real part at several levels and observing the result, then storing the chosen level.

#### Procedure

1. Start with a low force and close on the part.
2. Check for slip with a hold test at the production acceleration (a robot motion test, or a manual shake test at a safe speed).
3. Increase force in steps until the part is secure, then add the safety margin.
4. Check the part for damage (deformation, marks) at that force.
5. Store the force and, where supported, a lower hold force.

#### Sizing Cross-Check

A taught value should be compared with the calculated requirement for a friction grip with $n$ contacts, friction coefficient $\mu$, part mass $m$, peak acceleration $a$, and safety factor $S$:

$$F_g = \frac{m\,(g + a)\,S}{n\,\mu}$$

**Worked example.** $m = 1.5$ kg, $a = 5$ m/s², $\mu = 0.3$, $n = 2$, $S = 2$ gives

$$F_g = \frac{1.5 \times (9.81 + 5) \times 2}{2 \times 0.3} \approx 74\ \text{N}$$

If the operator's demonstration settles at 30 N, the shake test at slow speed may pass while production acceleration would slip the part. The cross-check exposes a force taught under non-representative conditions. A demonstration should therefore use the **production acceleration and orientation** where possible.

#### Force Estimate Limits

In servo grippers the force is commonly estimated from motor current, so the taught value inherits the current-to-force uncertainty from friction, temperature, and position. Where the force tolerance is tight (fragile parts), verify with a force gauge and record the gauge reading with the taught value. A taught "percent" value on one gripper size does not transfer to another gripper size or model.

### Teaching the Finger Offset

1. Fit the fingers and tighten them to the specified torque.
2. Close the fingers on a **gauge block** of known width $w_{g}$, or close them against each other if the geometry allows.
3. Read the jaw reference distance $w_{jaw}$.
4. Compute the offset per finger:

$$t_f = \frac{w_{jaw} - w_g}{2}$$

5. Store $t_f$ with the finger-set ID.

**Worked example.** A 30.00 mm gauge block is gripped and the controller reports $w_{jaw} = 47.02$ mm, so $t_f = (47.02 - 30.00)/2 = 8.51$ mm. Repeat with a second gauge block of different size, for example 10.00 mm, to check for scale error as well as offset. If the two blocks give offsets that differ by more than the expected measurement uncertainty, the transmission has a scale or backlash problem, or the pads are compliant, and a single-point offset is not enough.

### Teaching Missed-Pick Limit

Close the gripper with no part, at the normal contact speed, and record the width at which it stops ($w_0$, the closed-limit width with fingers fitted). Set the missed-pick threshold slightly above $w_0$:

$$w_{miss} = w_0 + m_0$$

where $m_0$ is a margin covering noise and thermal drift. The threshold must stay **below the smallest valid part width minus its tolerance and measurement uncertainty**, or good small parts will be flagged. Re-teach after a finger change or pad replacement.

### Teaching at the Robot Level

#### Hand-Guided Grasp Poses

1. Put the robot in hand-guiding (freedrive) mode, following the robot manufacturer's procedure and enabling devices.
2. Guide the tool so the open fingers surround the part at the intended grasp location.
3. Release the hand-guide, then trigger the gripper close with the pendant or the guiding handle button.
4. The robot stores the pose (position and orientation), and the gripper reports the stall width and force.
5. Repeat for the approach and retreat poses, normally with offsets along the tool Z axis.
6. Run the sequence at low speed, then increase.

**Approach and retreat poses.** Instead of teaching every waypoint, teach the grasp pose $T_{grasp}$ and derive the approach pose by an offset along the tool's approach axis:

$$T_{approach} = T_{grasp}\cdot \text{Trans}(0,0,-d_{app})$$

with $d_{app}$ a clearance distance (the retreat is similar). This reduces teach effort and keeps the approach direction consistent.

#### Part-Relative (Frame-Based) Teaching

Teach the grasp pose **relative to a part frame** (a fixture or a nest frame) and not in robot base coordinates. If the fixture moves or a second cell is built, only the frame needs to be re-taught, and not every grasp pose. For a taught grasp pose in base coordinates $T_{base}^{grasp}$ and a measured fixture frame $T_{base}^{fix}$:

$$T_{fix}^{grasp} = \left(T_{base}^{fix}\right)^{-1} T_{base}^{grasp}$$

Store $T_{fix}^{grasp}$, and recompute the base-frame pose when the fixture frame is re-measured.

#### Teaching Several Grasp Candidates

For parts that can be grasped in more than one way, demonstrate several grasps and rank them by robustness (stall width consistency, force margin, collision clearance). Production logic then chooses the first feasible grasp, which supports reachability and collision avoidance.

#### Full-Cycle Recording

Recording a demonstrated pick-and-place cycle (poses, gripper commands, timing) allows replay. Recorded motions typically contain human-hand jitter and unplanned speed variation, so cleaning the recording is good practice:

- Resample the path to uniform spacing.
- Smooth with a low-pass filter, and remove hesitation segments.
- Keep only key waypoints and let the motion planner generate the transitions.
- Re-run at a controlled speed profile rather than the demonstrated speed.

### Algorithm Overview: Deriving a Recipe from Demonstration

```mermaid
flowchart TD
    A["Operator loads reference part"] --> B["Close at production contact speed and force"]
    B --> C["Wait for settling time"]
    C --> D["Read stall width, force, current signature"]
    D --> E{"Sample accepted?"}
    E -- "No: noisy, out of range, or outlier" --> F["Reject, prompt operator, repeat"]
    E -- "Yes" --> G["Append to sample set"]
    F --> A
    G --> H{"Enough samples?"}
    H -- "No" --> A
    H -- "Yes" --> I["Compute mean, spread, window with tolerance floor"]
    I --> J["Set pre-grip, release, missed-pick limit"]
    J --> K["Run verification cycle"]
    K --> L{"Verification passed?"}
    L -- "No" --> M["Review samples and parameters, re-teach"]
    L -- "Yes" --> N["Save recipe with provenance and lock"]
```

### Implementation Example: Teaching a Recipe from Demonstrated Samples

The Python sketch below derives a recipe from several demonstrated grips. It rejects outliers using a MAD rule, computes the width window with a tolerance floor, checks look-alike discrimination, and records provenance. The data are simulated, and the thresholds are illustrative.

**Example**

```python
import statistics as st
from dataclasses import dataclass, field
from datetime import datetime, timezone


@dataclass
class Sample:
    width_mm: float      # part width after finger-offset correction
    force_n: float       # force estimate at stall


@dataclass
class Recipe:
    part_id: str
    nominal_mm: float
    window_half_mm: float
    force_n: float
    pre_grip_mm: float
    missed_pick_mm: float
    finger_offset_mm: float
    n_samples: int
    provenance: dict = field(default_factory=dict)


def reject_outliers(samples, z=3.5):
    """Median/MAD outlier rejection; returns (kept, rejected)."""
    widths = [s.width_mm for s in samples]
    med = st.median(widths)
    mad = st.median([abs(w - med) for w in widths])
    if mad == 0:
        return samples, []
    scale = 1.4826 * mad
    kept, rejected = [], []
    for s in samples:
        (kept if abs(s.width_mm - med) / scale <= z else rejected).append(s)
    return kept, rejected


def teach_recipe(part_id, samples, part_tol_mm, meas_unc_mm,
                 lookalike_delta_mm, no_part_width_mm, finger_offset_mm,
                 approach_margin_mm=4.0, k=3.0, min_samples=5, user="operator1"):
    kept, rejected = reject_outliers(samples)
    if len(kept) < min_samples:
        raise ValueError(f"need >= {min_samples} valid samples, got {len(kept)}")

    widths = [s.width_mm for s in kept]
    mean_w = st.mean(widths)
    s_w = st.stdev(widths)                      # sample std (n-1)
    half = max(k * s_w, part_tol_mm + meas_unc_mm)

    # Discrimination check against a look-alike variant
    discriminates = (part_tol_mm + meas_unc_mm) < (lookalike_delta_mm / 2.0)

    force = st.median(s.force_n for s in kept)
    pre_grip = mean_w + half + approach_margin_mm
    missed = no_part_width_mm + 1.0             # margin above the no-part width
    if missed >= mean_w - half:
        raise ValueError("missed-pick limit overlaps the part window")

    return Recipe(
        part_id=part_id,
        nominal_mm=round(mean_w, 3),
        window_half_mm=round(half, 3),
        force_n=round(force, 1),
        pre_grip_mm=round(pre_grip, 2),
        missed_pick_mm=round(missed, 2),
        finger_offset_mm=finger_offset_mm,
        n_samples=len(kept),
        provenance={
            "taught_by": user,
            "timestamp_utc": datetime.now(timezone.utc).isoformat(timespec="seconds"),
            "rejected_samples": len(rejected),
            "lookalike_separable": discriminates,
            "std_mm": round(s_w, 4),
        },
    )


demo = [Sample(32.03, 41.0), Sample(32.06, 42.5), Sample(32.01, 41.8),
        Sample(32.05, 42.0), Sample(32.04, 41.2), Sample(32.07, 42.3),
        Sample(35.90, 41.5),   # a mis-seated grip (outlier)
        Sample(32.02, 41.9), Sample(32.05, 42.1), Sample(32.03, 41.7)]

r = teach_recipe("bracket_A", demo, part_tol_mm=0.20, meas_unc_mm=0.15,
                 lookalike_delta_mm=1.0, no_part_width_mm=0.4,
                 finger_offset_mm=8.51)

print(f"nominal      : {r.nominal_mm} mm")
print(f"window       : +/- {r.window_half_mm} mm")
print(f"force        : {r.force_n} N")
print(f"pre-grip     : {r.pre_grip_mm} mm")
print(f"missed-pick  : {r.missed_pick_mm} mm")
print(f"samples used : {r.n_samples}, rejected: {r.provenance['rejected_samples']}")
print(f"separable    : {r.provenance['lookalike_separable']}")
```

**Output**

```text
nominal      : 32.043 mm
window       : +/- 0.35 mm
force        : 41.9 N
pre-grip     : 36.39 mm
missed-pick  : 1.4 mm
samples used : 9, rejected: 1
separable    : True
```

The example shows the central ideas: outliers from a bad demonstration are removed and reported, the window has a tolerance floor so a small sample cannot produce an unrealistically tight window, the missed-pick limit is checked against the part window, and provenance is recorded. A production implementation would write the recipe to the gripper or controller through its documented interface, require confirmation before overwriting, and run a verification cycle.

### Teach Interlocks and User Interface Design

| Feature | Purpose |
| --- | --- |
| Teach mode enable (key switch, password, or access level) | Prevent accidental or unauthorized teaching |
| Mode indication (LED, pendant banner) | Make clear that the system is in teach mode and not in production |
| Reduced speed and force in teach mode | Protect the operator and the part |
| Two-step confirmation (store, then confirm) | Avoid overwriting a good recipe by mistake |
| Range and plausibility checks | Reject a teach that is physically implausible (for example, width of zero with a part present) |
| Repeat-spread check | Require consistent results over several repeats |
| Undo and restore previous recipe | Recover from a bad teach |
| Production lock | Disable teach commands while the machine runs automatically |
| Audit log | Record who, when, what, and the old and new values |

A teach button on a gripper can be **pressed accidentally** (by a passing hand or a collision). Where a physical teach input exists, protect it with a cover, a multi-press sequence, a timeout, or a disable parameter, in line with the manufacturer's options.

### Verification After Teaching

A taught recipe should be treated as a **candidate** until it passes a verification run.

1. **Replay with the reference part**: run the full cycle and confirm that the grip is valid, with width inside the window and force inside the band.
2. **Production-dynamics test**: run at the intended robot speed and acceleration with a part in the grip, and confirm that there is no slip and the hold monitor does not false-trigger.
3. **Variation test**: grip parts from the low and high ends of the tolerance range and confirm they are accepted.
4. **Negative test**: present no part, an undersize part, an oversize part, and a look-alike variant, and confirm that each is rejected.
5. **Repeatability test**: repeat the grip of one part many times and compute the spread of the stall width. The spread should be small relative to the window.
6. **Environmental check**: repeat after warm-up, since thermal state can shift position and force.

Repeatability can be summarized by the sample standard deviation $s$ of repeated stall widths, and a simple capability index for the measurement against the window half-width $h$:

$$C_m = \frac{h}{3\,s}$$

A larger $C_m$ means the window is wide compared with the measurement scatter. As an illustration, $h = 0.35$ mm and $s = 0.04$ mm give $C_m \approx 2.9$. The acceptable value depends on the process and the cost of errors, so treat the index as a comparison aid and not as a certification [Inference].

### Data Storage and Provenance

- **Where the recipe lives**: in the gripper's non-volatile memory, in the PLC, in the robot program, or in a central database. Pick one **authoritative** location and keep copies as backups.
- **What to store with each recipe**: part ID, nominal width, window, force, speeds, finger set ID and offset, firmware and software version, teach date, the person or role who taught, number of samples, and verification result.
- **Version control**: keep a change history, and mark one version as released.
- **Device replacement**: if a gripper holds recipes internally, back them up so a replacement can be configured. Where IO-Link data storage is used, confirm that the recipe table is within the stored set and its size limit.
- **Write endurance**: teaching writes to flash or EEPROM. Teach occasionally, and do not use teach as a per-cycle adaptive mechanism where the device warns of write limits.
- **Units and scaling**: store values with explicit units, since a teach in raw counts or percent does not transfer between gripper sizes or models.

### Adaptive and Learning Extensions

Some systems extend teach-in into continuous refinement.

| Extension | Description | Caution |
| --- | --- | --- |
| Running statistics | Update the window as production parts are measured | Can drift to accept bad parts if not bounded; fix hard limits from the part tolerance |
| Auto-tune of speed and force | System searches for the fastest speed and lowest force that pass the hold test | Needs safe test limits and a defined stop rule |
| Learned slip thresholds | Hold-monitor thresholds derived from recorded good cycles | Needs representative data across the process |
| Learned grasp success model | Statistical model from many demonstrated or executed grasps | Requires data volume and validation; behavior outside the training set is uncertain [Inference] |

Adaptive refinement should always keep **fixed outer limits** set by the part tolerance and the safety assessment, so that a gradual drift cannot silently widen acceptance.

### Safety Considerations

- **Hand-guiding**: robot hand-guiding is an operating mode governed by the robot manufacturer's safety instructions. It typically needs an enabling device, reduced speed, force limits, and a risk assessment. Relevant references include the ISO 10218 series for industrial robots, ISO/TS 15066 for collaborative operation, and ISO 12100 for risk assessment. Check the current edition status for your region.
- **Pinch hazards**: during finger teaching, the operator's hands are near the jaws. Use reduced force and speed, a jog interface that stops on release, and avoid placing fingers between the jaws. A taught force is the force that will occur in production, so assess hazards at that force.
- **Teach lock in production**: prevent teaching while the cell runs automatically.
- **Unexpected motion**: a teach command can start a closing move. Keep the area clear, and use a controlled enable.
- **Power and communication loss during teach**: confirm that a part held during a teach does not drop when the supply fails.
- **Standard teach functions are not safety functions**: a teach bit or button has no safety rating unless the product specifies one.
- **Lockout**: de-energize and verify zero energy before reaching into the gripper mechanism.

Behavior varies by product, so confirm with the manufacturer's documentation.

### Failure Modes and Mitigations

| Failure mode | Consequence | Mitigation |
| --- | --- | --- |
| Teaching with a non-representative part (worn, oversize, dirty) | Window offset from the production population | Use a golden part plus a sample set, measure the part independently |
| Teaching at a different speed or force than production | Stall width shifts for compliant parts | Teach at production contact speed and force |
| Wrong or missing finger offset | Width mismatch against drawing or other grippers | Calibrate and record the offset before teaching |
| Accidental teach button press | Valid recipe overwritten | Teach lock, confirmation step, undo |
| Window too tight (from a small sample) | Frequent false rejects | Tolerance floor, larger sample set |
| Window too wide (to avoid nuisance stops) | Wrong parts accepted | Discrimination check, second indication |
| Grip location differs between teach and production | Width differs on tapered or irregular parts | Teach at the production grip location, constrain the nest |
| Recipe not backed up | Replacement device starts with defaults | Store the authoritative copy, test the restore |
| Demonstrated motion contains hesitation or hand tremor | Slow or jerky replay | Clean the recording, regenerate the motion |
| Taught force verified only by a slow test | Slip at production acceleration | Test at production dynamics, cross-check with the force calculation |
| Thermal state differs between teach and production | Drift in width and force | Teach after warm-up or verify at operating temperature |
| Undocumented teach | Unexplained behavior change | Audit log, provenance record |

### Selection and Procedure Checklist

```mermaid
flowchart TD
    A["New part variant"] --> B{"Is a reference part available?"}
    B -- "No" --> C["Enter values numerically from drawing, then verify with first parts"]
    B -- "Yes" --> D["Calibrate and record finger offset"]
    D --> E["Teach width from golden part"]
    E --> F{"Tolerance spread significant?"}
    F -- "Yes" --> G["Teach multiple samples, derive window with tolerance floor"]
    F -- "No" --> H["Use single-sample teach with default tolerance"]
    G --> I["Set pre-grip, release, missed-pick limit"]
    H --> I
    I --> J["Choose force with production-dynamics test"]
    J --> K["Run positive and negative verification tests"]
    K --> L{"Passed?"}
    L -- "No" --> M["Adjust and re-teach"]
    L -- "Yes" --> N["Save recipe, lock teach, back up"]
```

**Checklist**

1. **Reference parts**: a golden part and a sample set, ideally covering the tolerance range, plus look-alike and bad parts for negative tests.
2. **Gripper capability**: supports teach commands, stores recipes, exposes width and force values, and provides write protection.
3. **Calibration state**: homed, offset calibrated, fingers torqued, pads in good condition.
4. **Teach conditions**: production contact speed, force, orientation, grip location, and temperature.
5. **Window method**: statistical window with a tolerance and measurement uncertainty floor.
6. **Discrimination**: $T_p + \varepsilon_m < \delta/2$ for look-alike variants, or a second indication.
7. **Force validation**: calculated requirement, production-dynamics hold test, and damage check.
8. **Access control**: teach lock, confirmation, audit log.
9. **Storage**: authoritative recipe location, backup, version control, and device replacement path.
10. **Safety**: hand-guiding and pinch-hazard assessment, reduced force and speed during teaching.
11. **Training**: operators trained on the teach procedure, including what a bad demonstration looks like.

### Troubleshooting

| Symptom | Likely cause | Corrective action |
| --- | --- | --- |
| Teach rejected with an error | Width out of range, unstable stall, part not detected | Check the part placement, offset, and the closed-limit width; repeat |
| Taught width differs from the drawing by a constant | Finger offset error or pad compression | Re-calibrate the offset with gauge blocks, check pad condition |
| Taught value drifts between sessions | Thermal state, loose finger, backlash | Warm up, retorque, approach from one direction |
| Good parts rejected after teach | Window too tight, sample not representative | Rebuild from a larger sample, apply the tolerance floor |
| Look-alike variant accepted | Window too wide, insufficient discrimination | Tighten, add a mass or vision check |
| Part slips in production but not in teach | Force taught at low dynamics | Re-test at production acceleration, raise force within the part limit |
| Recipe lost after power cycle | Not saved to non-volatile memory | Execute the store command, verify after a restart |
| Replacement gripper behaves differently | Recipe not restored, offset differs | Restore from backup, re-calibrate the offset, re-verify |
| Teach button triggers unexpectedly | Accidental contact, no lock | Enable the teach lock, cover or disable the button |
| Replayed motion is jerky | Recorded hand-guided jitter | Filter and resample the recording, regenerate the path |

### Common Pitfalls

1. Teaching from a single sample and treating the result as the population mean.
2. Teaching at jog speed or low force, then running production at a different contact speed and force.
3. Failing to record the finger offset and finger set used during the teach.
4. Letting the taught window be the only protection against look-alike parts when the tolerance and measurement uncertainty exceed half the dimensional difference.
5. Leaving the teach function unlocked in production.
6. Overwriting the recipe without confirmation, backup, or undo.
7. Skipping the negative tests, so escape rates are unknown.
8. Using adaptive window updating without fixed outer limits.
9. Teaching force with a slow shake test and neglecting the production acceleration.
10. Transferring a taught percent value between different gripper sizes or models.
11. Storing taught values only in the gripper, with no external backup.
12. Treating a teach input as a safety function.

**Key Points**

- Teach by demonstration derives gripper parameters (width, window, pre-grip, release, force, offset, missed-pick limit) from real parts and real motions, which speeds setup and reduces transcription errors.
- A taught width is only as good as the demonstration: use a representative part, the production grip location, contact speed, force, and a calibrated finger offset.
- Use several samples with outlier handling and a window of $\bar{w} \pm h$, where $h = \max(ks,\; T_p + \varepsilon_m)$, so a small sample does not produce an unrealistically tight window.
- Check discrimination of look-alike variants with $T_p + \varepsilon_m < \delta/2$, and add a second indication where it fails.
- Validate taught force against the sizing relation $F_g = m(g+a)S/(n\mu)$ and test at production dynamics, because a slow demonstration can understate the required force.
- At the robot level, teach grasp poses relative to a part frame, derive approach poses by offsets, and clean hand-guided recordings before replay.
- Control teaching with enable levels, confirmation, undo, production lock, audit log, and provenance, and always run positive and negative verification tests before release.
- Hand-guiding and teaching near moving jaws need a risk assessment, and teach functions are not safety functions by default. Behavior varies by product, so confirm against the manufacturer's documentation.

**Conclusion**

Teach by demonstration turns gripper setup from a numeric data-entry task into a measurement-driven one, which is faster and often more faithful to the real part. Its reliability depends on disciplined demonstrations (representative parts, production conditions, calibrated offsets), statistically sound derivation of windows and forces, verification with both good and bad parts, and controlled storage with access protection and provenance. Handled this way, teach functions give operators a quick path to new recipes while keeping the resulting parameters traceable, repeatable, and safe to run in production.

**Related Topics**

- Part detection and grip verification
- Programmable stroke and force electric grippers
- IO Link grippers and device parametrization
- Integrated controllers and fieldbus options
- Adjustable and servo positioned fingers
- Quick change fingers
- Hand-guiding and collaborative robot programming
- Grip force control and slip detection
- Vision-assisted grasp teaching and pose estimation
- Recipe management and version control for end-effectors