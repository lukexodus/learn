## Part detection and grip verification


### Overview and Scope

**Part detection** answers the question "is there a part where the gripper expects one?" **Grip verification** answers the follow-up questions: "did the gripper actually acquire the correct part, is it held securely, and is it still held while the robot moves?" Together they close the loop between the commanded grip action and the physical result, and they are the primary defense against missed picks, wrong-part picks, crooked grips, drops in transit, and failed releases.

In an electric or smart gripper, verification draws on several information sources:

- **Intrinsic sensing**: jaw position, stall behavior, motor current, force estimate, and temperature already available inside the gripper controller.
- **Extrinsic sensing**: external presence sensors, vision, scales, force/torque sensors at the robot wrist, and fixture or station sensors.
- **Finger-integrated sensing**: strain, tactile, optical, or capacitive sensors in the fingers or pads.
- **Process logic**: timing windows, state machines, plausibility checks, and recovery strategies.

This reference covers the verification states, sensing principles, width-window logic, force and current signatures, slip and drop detection, sensor fusion, timing, PLC and robot logic, safety considerations, commissioning, validation metrics, failure modes, and selection.

Product capabilities differ widely, so every threshold, signal name, and bit assignment in this reference is illustrative. Verify behavior against the specific gripper's documentation.

### Core Terminology

| Term | Meaning |
| --- | --- |
| Part presence | Confirmation that a part exists at the pick location or between the fingers. |
| Part detection | Determining that a part has been contacted or captured by the gripper. |
| Grip verification | Confirming a successful, correct, and secure grip. |
| Missed pick | Gripper closes without capturing a part. |
| Wrong part | A part is captured, but its measured dimension falls outside the expected window. |
| Crooked (mis-seated) grip | Part is held at an unintended orientation or position, often visible as a width or force anomaly. |
| Double pick | Two parts are captured when one is expected. |
| Width window | Acceptable range of jaw opening (or part width) at stall. |
| Stall detection | Recognition that jaw motion has stopped under load. |
| Slip | Relative motion between part and pad during carry. |
| Drop | Loss of the part during transit. |
| Hold force | Force maintained after the grip is established. |
| False positive / false negative | Reporting a good grip when none exists, or reporting a failure when the grip is good. |
| Plausibility check | Cross-check of two or more independent indications. |
| Dwell time | Time a signal must persist before it is accepted. |

### Why Grip Verification Matters

1. **Quality**: a wrong or crooked part passed downstream produces assembly defects.
2. **Throughput**: early detection of a missed pick avoids carrying an empty gripper through a full cycle.
3. **Equipment protection**: a part dropped mid-transit can jam a conveyor, fixture, or machine tool.
4. **Safety**: a dropped heavy part is a hazard, and an unverified release can leave a part in a pinch zone.
5. **Traceability**: logged width, force, and result per cycle supports process records.
6. **Autonomy**: unattended cells depend on automatic detection and recovery.
7. **Predictive maintenance**: a drifting stall width or rising holding current signals wear.

### Gripper State Model for Verification

A verification-capable gripper cycle distinguishes more states than open and closed.

| State | Typical indication |
| --- | --- |
| Open, ready | Open position reached, no fault |
| Approaching | Jaws moving toward pre-grip width |
| Closing | Contact search in progress |
| Gripped (valid) | Stall inside the width window, force within the expected band |
| Missed pick | Jaws closed past the minimum valid width without a stall |
| Wrong part (undersize or oversize) | Stall outside the width window |
| Holding, in transit | Width and force stable, no slip event |
| Lost part (drop) | Width collapses toward the minimum or force drops during carry |
| Releasing | Jaws opening at the place location |
| Release confirmed | Open position reached, part absent from the fingers |
| Fault | Timeout, over-temperature, over-current, or sensor inconsistency |

```mermaid
stateDiagram-v2
    [*] --> Open
    Open --> Approach: pick command
    Approach --> Closing: pre-grip width reached
    Closing --> GrippedValid: stall inside width window and force in band
    Closing --> MissedPick: closed past minimum width
    Closing --> WrongPart: stall outside width window
    Closing --> Fault: timeout
    GrippedValid --> Carry: robot moves
    Carry --> LostPart: width collapse or force drop
    Carry --> Placing: arrive at place
    Placing --> Releasing: release command
    Releasing --> ReleaseConfirmed: open reached and part absent
    Releasing --> ReleaseFault: part still detected
    MissedPick --> Open: recovery
    WrongPart --> Open: recovery and reject
    LostPart --> Fault: stop and alarm
    ReleaseConfirmed --> Open
    ReleaseFault --> Fault
    Fault --> Open: operator reset
```

### Part Detection Methods

#### Taxonomy

| Method | Principle | Detects | Strengths | Limitations |
| --- | --- | --- | --- | --- |
| Jaw position (stall width) | Position at which closing stops | Presence, width, wrong part | No extra hardware in servo grippers | Indirect; affected by backlash and finger deflection |
| Motor current / force estimate | Current rises on contact | Contact, grip force trend | Free with servo drive | Open-loop estimate; friction and temperature dependent |
| Discrete position sensors (magnetic, inductive) | End and intermediate switching points | Open, closed, part window | Simple, robust | Fixed windows; adjustment needed |
| Analog position sensor | Continuous signal across stroke | Width measurement | Continuous data | Calibration; drift |
| Through-beam or reflective optical sensor | Beam interruption or reflection at the fingers | Part between fingers | Direct presence | Dirt, coolant, glossy or transparent parts |
| Fiber-optic head in finger | Remote optics, small head | Part at a pad | Fits small spaces | Alignment, fiber handling |
| Capacitive or inductive proximity at pad | Field change by the part | Part contact or proximity | Compact | Material dependent; contamination |
| Strain gauge or load cell in finger | Direct force measurement | Force, slip trend | True force data | Cost, wiring, moving-finger cabling |
| Tactile array / skin | Distributed pressure | Contact distribution, slip | Rich information | Complexity, durability |
| Vacuum-style leak monitoring (analog) | Not applicable to mechanical grippers | n/a | n/a | n/a |
| Vision (pre-pick and post-pick) | Camera checks location, orientation, or the held part | Presence, pose, identity, orientation | Flexible, rich | Lighting, cycle time, calibration |
| Robot wrist force/torque sensor | Weight and moment of the payload | Part mass, drop, double pick | Mass-based verification | Cost; noise during motion |
| Station sensors | Sensors at the pick or place fixture | Part absent from nest after pick | Independent confirmation | Extra hardware per station |
| Scale or weight check | Measures mass | Wrong part, double pick | Strong identity check | Slow; needs a stable stop |

#### Intrinsic Sensing in Electric Grippers

**Stall width.** The jaw position when closing stops under the force limit is the measured part width (after finger offset correction). With finger pad inward thickness $t_f$ on each finger and jaw reference-face distance $w_{jaw}$:

$$w_{part} = w_{jaw} - 2t_f$$

The controller compares $w_{part}$ against the window $[w_{nom} - \Delta_-,\; w_{nom} + \Delta_+]$.

**Contact detection by velocity and current.** A common implementation declares contact when:

1. Measured velocity drops below a threshold $v_{th}$,
2. Motor current reaches a fraction of the force limit, and
3. Both conditions persist for a dwell time $t_d$.

Dwell prevents a transient (a stiction event or a vibration) from being misread as contact. The dwell time adds directly to the detection latency, so choose it as short as noise allows.

**Force estimate.** For a symmetric screw drive, the grip force per jaw follows from the motor current:

$$F_g = \frac{\pi\,\eta_s\,\eta_g\, i\, K_t\, I}{p}$$

with screw efficiency $\eta_s$, gearbox efficiency $\eta_g$, ratio $i$, torque constant $K_t$, current $I$, and screw lead $p$ (in metres). This is an estimate, and friction, temperature, and position change the relation. Where force verification is a quality requirement, calibrate against a force gauge.

### Width-Window Logic

#### Defining the Window

Let the nominal part width be $w_{nom}$ and the part manufacturing tolerance $\pm T_p$. The gripper measurement has an uncertainty $\varepsilon_m$ (backlash, calibration, deflection, thermal). The detection window must contain all valid parts yet reject invalid ones:

$$w_{nom} - T_p - \varepsilon_m \;\le\; w_{meas} \;\le\; w_{nom} + T_p + \varepsilon_m$$

This is the **widest** acceptable window. A tighter window rejects more bad parts but risks false rejects of good parts when $\varepsilon_m$ is large. The width resolution needed to discriminate a wrong part with a dimensional difference $\delta$ requires:

$$\varepsilon_m + T_p < \frac{\delta}{2}$$

as a rule of thumb for reliable separation [Inference; apply a margin appropriate to the process].

**Worked example.** A bracket has $w_{nom} = 32.0$ mm and $T_p = \pm 0.2$ mm. A similar variant is 33.0 mm wide ($\delta = 1.0$ mm). Measurement uncertainty is $\varepsilon_m = 0.15$ mm. The window is $32.0 \pm 0.35$ mm, so $31.65$ to $32.35$ mm. The variant at 32.8 to 33.2 mm falls outside the window, and a gap of at least $0.45$ mm remains between the upper window edge and the variant's lower tolerance limit. The check $\varepsilon_m + T_p = 0.35 < \delta/2 = 0.5$ holds.

#### Classifying the Closure Result

| Closure result | Interpretation |
| --- | --- |
| Stall width inside the window | Valid grip |
| Stall width below the window (but above the closed limit) | Undersize or crooked part, or part held on an edge |
| Stall width above the window | Oversize part, wrong variant, or double pick (if the stall is near twice the width) |
| No stall; jaws reach the minimum width | Missed pick |
| Stall before the expected approach distance | Obstruction or part misplaced, collision with the nest |
| Stall at the pre-grip width itself | Part larger than the pre-grip opening, interference |

#### Double Pick Detection

For two parts of width $w$ stacked in the grip direction, the stall width approaches $2w$ (plus any gap). For parts stacked in other directions, the width may look normal, and verification then requires mass (wrist force/torque or a scale) or vision.

### Force and Current Signatures

The profile of current and force during closing often carries more information than the final value.

| Signature feature | Possible meaning |
| --- | --- |
| Smooth rise to the force limit at the expected width | Normal grip |
| Early current spike followed by a stall at a smaller width than expected | Burr, chip, or foreign object |
| Slow, soft rise before stall | Compliant part (rubber, thin wall) or compliant pad |
| Current rises with no stall until the limit, then position creeps | Part deforming or sliding |
| Current oscillation during hold | Part rotating, vibrating, or the control loop hunting |
| Current at the baseline (no rise) until the minimum width | Missed pick |
| Rising baseline current over weeks | Increasing friction, contamination, wear |

**Force verification band.** After the grip is established, the force estimate should lie within a band $[F_{min}, F_{max}]$ around the commanded value. A force far below the commanded value at the same width may indicate a mechanical problem, and a force above the expected value suggests an obstruction or a part that is larger than assumed.

### Hold Monitoring and Slip/Drop Detection

After the grip, the gripper (or the cell) must verify that the part remains held during transport.

#### Position-Based Monitoring

Continue to read the jaw position during carry. For an established grip at width $w_g$, flag an event when:

$$|w(t) - w_g| > \Delta_{hold}$$

with $\Delta_{hold}$ a threshold above measurement noise. A sudden decrease toward the minimum width indicates a lost part, and a gradual change can indicate creep, a deforming part, or a loosening finger.

#### Force/Current-Based Monitoring

- A drop in holding current or estimated force below the hold band suggests a mechanical fault or loss of contact.
- Holding current in a gripper with a brake or self-locking element can be near zero by design, so current-based monitoring is only valid for devices that actively hold. Use position and external sensing for those.

#### Slip Detection Approaches

| Approach | Description | Notes |
| --- | --- | --- |
| Position creep | Slow change in jaw width under load | Weak indicator for rigid parts |
| Tactile/vibration sensing | High-frequency signature when pad slides | Needs a tactile or high-bandwidth force sensor |
| Force ratio monitoring | Ratio of tangential to normal force approaches the friction limit | Needs a two-axis finger force sensor |
| Wrist force/torque | Payload weight change | Indirect; sees the whole part, not slip itself |
| Vision | Camera tracks part position relative to the gripper | Cycle-time and field-of-view dependent |

The friction condition for no slip, for a total tangential load $F_t$ (weight plus inertia) carried by $n$ contacts each with normal force $F_n$ and friction coefficient $\mu$:

$$n\,\mu\,F_n \ge S\,F_t$$

with safety factor $S$. Slip detection supports **adaptive grip**, where force is raised only when slip is sensed, but this strategy depends on the sensing bandwidth and the reaction time [Inference; effectiveness varies by part and sensor].

**Worked example (mass check by wrist force/torque).** Expected part mass $m = 1.50$ kg with tolerance $\pm 3\%$. A wrist sensor reads the static payload during a pause in motion. The vertical force from the part is $F = m g \approx 14.7$ N. A reading of $\approx 29.4$ N suggests two parts, and a reading of approximately 0 N suggests a missed pick or a drop. The sensor reading must be taken when acceleration is near zero, or compensated using the known robot motion.

### Sensor Fusion and Plausibility Checks

No single indicator is perfectly reliable. Combine independent evidence.

| Combination | Logic | Catches |
| --- | --- | --- |
| Stall width + force estimate | Both must be valid | Foreign object on a pad, soft grip |
| Stall width + station sensor | Part absent from the nest after pick | Gripper reports a grip but the part remained |
| Stall width + wrist mass | Width in window and mass within tolerance | Wrong variant with similar width, double pick |
| Grip state + vision after pick | Camera verifies pose and identity | Crooked grip, wrong orientation |
| Hold monitoring + wrist force | Position stable and payload present | Drop in transit |
| Release width + place-station sensor | Open reached and part detected at place | Failed release |

**Decision logic.** For independent indicators with individual false-accept probabilities $p_1, p_2, \ldots$, requiring all to agree reduces the combined false-accept probability toward the product $\prod p_k$, while it increases the false-reject probability [Inference; assumes independence, which is rarely perfect in practice]. Choose the logic (AND, majority vote, weighted score) according to the relative cost of a missed fault versus a false stop.

### Timing and Latency

The verification chain adds delay between the physical event and the decision.

$$t_{detect} = t_{sensor} + t_{dwell} + t_{fw} + t_{bus} + t_{PLC}$$

| Term | Source |
| --- | --- |
| $t_{sensor}$ | Sensor response and filtering |
| $t_{dwell}$ | Debounce or dwell time for acceptance |
| $t_{fw}$ | Gripper firmware processing |
| $t_{bus}$ | Fieldbus or IO-Link cycle wait |
| $t_{PLC}$ | Controller scan and program execution |

**Worked example.** Sensor filter 2 ms, dwell 10 ms, firmware 1 ms, IO-Link cycle 3 ms, PLC scan 4 ms gives a detection latency of about 20 ms. If the robot moves at 1 m/s, the tool travels roughly 20 mm during this delay. Start the lift only after the "gripped" status is confirmed, and for fast cells consider a hardwired status output from the gripper.

**Settling time before verification.** Verification at the instant of contact can read a transient force or width. A short **settling window** (a fraction of a second, application dependent) after the stall lets the grip stabilize before the width and force are judged. Longer settling reduces false rejects but adds to the cycle time.

### Implementation Example: Grip Verification Logic

The Python sketch below classifies a grip from stall width, force estimate, and an optional wrist-measured mass. It also includes a hold monitor that flags position drift. The hardware is simulated, and thresholds are illustrative.

**Example**

```python
from dataclasses import dataclass
from enum import Enum


class Result(Enum):
    GRIPPED_OK = "GRIPPED_OK"
    MISSED_PICK = "MISSED_PICK"
    WRONG_PART_UNDERSIZE = "WRONG_PART_UNDERSIZE"
    WRONG_PART_OVERSIZE = "WRONG_PART_OVERSIZE"
    DOUBLE_PICK_SUSPECTED = "DOUBLE_PICK_SUSPECTED"
    FORCE_OUT_OF_BAND = "FORCE_OUT_OF_BAND"
    MASS_MISMATCH = "MASS_MISMATCH"


@dataclass(frozen=True)
class Spec:
    nominal_width_mm: float
    width_tol_mm: float          # half-window including measurement uncertainty
    min_valid_width_mm: float    # below this, jaws are considered closed on nothing
    force_band_n: tuple          # (min, max) expected force estimate
    mass_kg: float | None = None
    mass_tol_frac: float = 0.05


@dataclass
class Measurement:
    stalled: bool
    width_mm: float              # part width after finger-offset correction
    force_n: float
    mass_kg: float | None = None


def verify_grip(spec: Spec, m: Measurement) -> Result:
    # 1) Missed pick: no stall, or width at or below the closed limit
    if (not m.stalled) or m.width_mm <= spec.min_valid_width_mm:
        return Result.MISSED_PICK

    # 2) Double pick suspected: width near twice the nominal
    if abs(m.width_mm - 2 * spec.nominal_width_mm) <= spec.width_tol_mm * 2:
        return Result.DOUBLE_PICK_SUSPECTED

    # 3) Width window
    low = spec.nominal_width_mm - spec.width_tol_mm
    high = spec.nominal_width_mm + spec.width_tol_mm
    if m.width_mm < low:
        return Result.WRONG_PART_UNDERSIZE
    if m.width_mm > high:
        return Result.WRONG_PART_OVERSIZE

    # 4) Force band
    fmin, fmax = spec.force_band_n
    if not (fmin <= m.force_n <= fmax):
        return Result.FORCE_OUT_OF_BAND

    # 5) Optional mass check (wrist sensor reading taken at rest)
    if spec.mass_kg is not None and m.mass_kg is not None:
        if abs(m.mass_kg - spec.mass_kg) > spec.mass_kg * spec.mass_tol_frac:
            return Result.MASS_MISMATCH

    return Result.GRIPPED_OK


class HoldMonitor:
    """Flags position drift during carry relative to the established grip width."""

    def __init__(self, grip_width_mm: float, threshold_mm: float, debounce_samples: int = 3):
        self.w0 = grip_width_mm
        self.thr = threshold_mm
        self.n = debounce_samples
        self.count = 0

    def update(self, width_mm: float) -> bool:
        if abs(width_mm - self.w0) > self.thr:
            self.count += 1
        else:
            self.count = 0
        return self.count >= self.n   # True = part lost or slipping


spec = Spec(32.0, 0.35, 2.0, (35.0, 50.0), mass_kg=1.5)
tests = [
    ("good part",     Measurement(True, 32.1, 42.0, 1.51)),
    ("no part",       Measurement(False, 0.5, 5.0, 0.0)),
    ("oversize part", Measurement(True, 33.0, 42.0, 1.50)),
    ("double pick",   Measurement(True, 64.2, 42.0, 3.00)),
    ("weak force",    Measurement(True, 32.0, 20.0, 1.50)),
    ("wrong mass",    Measurement(True, 32.0, 42.0, 1.80)),
]
for label, meas in tests:
    print(f"{label:14s} -> {verify_grip(spec, meas).value}")

mon = HoldMonitor(32.1, 0.5)
samples = [32.1, 32.2, 32.1, 31.4, 30.0, 12.0, 2.0]
flags = [mon.update(s) for s in samples]
print("hold flags:", flags)
```

**Output**

```text
good part      -> GRIPPED_OK
no part        -> MISSED_PICK
oversize part  -> WRONG_PART_OVERSIZE
double pick    -> DOUBLE_PICK_SUSPECTED
weak force     -> FORCE_OUT_OF_BAND
wrong mass     -> MASS_MISMATCH
hold flags: [False, False, False, False, False, True, True]
```

In the hold monitor, the first off-threshold sample (31.4 mm) starts the debounce counter, and the flag is raised only after three consecutive off-threshold samples, so the event is reported at the sixth sample. A production implementation would add timestamps, logging of each result, latching of faults, and a reset path.

### PLC and Robot Logic

#### Handshake Pattern

1. Master writes target width, speed, and force limit, then issues the close command.
2. Gripper reports **Busy**, then either **Gripped** (stall in window), **Missed pick**, or **Wrong part**.
3. The program starts the lift **only** when *Gripped* is true and has held for the settling time.
4. During carry, the program monitors a *Part held* status (or the hold monitor) and stops the motion on a loss event.
5. At the place position, the program issues release, then waits for **Open reached** and, if available, a place-station sensor confirming the part is deposited.

#### Reference PLC Logic (Structured Text)

**Example**

```iecst
FUNCTION_BLOCK FB_GripVerify
VAR_INPUT
    iCloseCmd     : BOOL;    // close request
    iStalled      : BOOL;    // gripper reports stall
    iWidth        : REAL;    // part width after offset correction, mm
    iForce        : REAL;    // force estimate, N
    iNomWidth     : REAL;
    iWidthTol     : REAL;
    iMinValid     : REAL;    // width at or below this = closed on nothing
    iForceMin     : REAL;
    iForceMax     : REAL;
    iSettleTime   : TIME := T#150ms;
    iTimeout      : TIME := T#1500ms;
END_VAR
VAR_OUTPUT
    oGripOK       : BOOL;
    oMissedPick   : BOOL;
    oWrongPart    : BOOL;
    oForceFault   : BOOL;
    oTimeout      : BOOL;
END_VAR
VAR
    tSettle : TON;
    tOut    : TON;
    inWin   : BOOL;
    inBand  : BOOL;
END_VAR

inWin  := ABS(iWidth - iNomWidth) <= iWidthTol;
inBand := (iForce >= iForceMin) AND (iForce <= iForceMax);

// Timeout supervision for the close move
tOut(IN := iCloseCmd AND NOT iStalled, PT := iTimeout);
oTimeout := tOut.Q;

// Missed pick: stall absent and width at the closed limit
oMissedPick := iCloseCmd AND (iWidth <= iMinValid);

// Wrong part: stalled, above the closed limit, outside the window
oWrongPart := iCloseCmd AND iStalled AND (iWidth > iMinValid) AND NOT inWin;

// Valid grip must persist for the settling time before being accepted
tSettle(IN := iCloseCmd AND iStalled AND inWin AND inBand, PT := iSettleTime);
oGripOK := tSettle.Q;

// Force fault: stalled in window but force outside the band
oForceFault := iCloseCmd AND iStalled AND inWin AND NOT inBand;
```

This block is a simplified illustration. Production logic should add fault latching, a reset input, hold-phase monitoring, handling of a stall flag that arrives before a stable width, and consistent data handling across fieldbus words.

### Teaching and Calibration

1. **Finger offset calibration**: establish $t_f$ so that reported width equals the true contact width. Verify with a gauge block at two sizes to catch scale and offset errors.
2. **Teach nominal width**: grip a known-good part and store the stall width as $w_{nom}$. Repeat several times and use the statistics to set the window.
3. **Window from statistics**: for $n$ grips of good parts with sample mean $\bar{w}$ and standard deviation $s$, a window of $\bar{w} \pm k s$ with $k$ around 3 is a common starting point, then widened to include part tolerance and the thermal range [Inference; confirm against actual part distributions].
4. **Force verification**: record the force estimate for good grips and set the band around that, and compare with a force gauge reading.
5. **Missed-pick limit**: set the closed-width threshold slightly above the width reached when closing with no part, to avoid noise-induced false classification.
6. **Re-teach** after a finger change, a pad replacement, a collision, or maintenance.

**Worked example (window from statistics).** Ten good grips yield $\bar{w} = 32.04$ mm and $s = 0.04$ mm. With $k = 3$, the statistical window is $32.04 \pm 0.12$ mm. The part tolerance is $\pm 0.2$ mm, so the window is widened to cover the tolerance plus measurement uncertainty, for example $32.04 \pm 0.35$ mm, because the sample of ten may not represent the full production range.

### Validation Metrics

Quantify how well the verification performs, using a labeled test set of good and bad grips.

| Metric | Definition |
| --- | --- |
| True positive rate (sensitivity) | Fraction of bad grips correctly flagged |
| False negative rate | Fraction of bad grips accepted (escapes) |
| False positive rate | Fraction of good grips wrongly flagged (nuisance stops) |
| Precision | Fraction of flagged grips that were truly bad |
| Detection latency | Time from the physical event to the status |

For counts $TP$, $FN$, $FP$, $TN$:

$$\text{Sensitivity} = \frac{TP}{TP + FN},\qquad \text{False positive rate} = \frac{FP}{FP + TN}$$

**Worked example.** In 500 trials of seeded bad grips, 495 are flagged, so sensitivity is 99.0 %. Across 10,000 good grips, 20 trigger a false stop, so the false positive rate is 0.2 %. If each false stop costs 30 s of downtime, the nuisance cost is $0.002 \times 30 = 0.06$ s per cycle averaged, which can be compared with the cost of an escaped defect when tuning the window. Real values depend on the part, the gripper, and the environment [illustrative numbers].

Use a **gauge repeatability and reproducibility (R&R)** style study when the gripper's width measurement is part of a quality check, because a measurement system must be shown to be capable relative to the tolerance it is judging.

### Environmental and Part Factors

| Factor | Effect | Mitigation |
| --- | --- | --- |
| Part tolerance and variation | Window width, false rejects | Set the window from real part data |
| Soft or compliant parts | Width depends on force | Verify at a fixed force, and compare to a force-dependent width model |
| Thin or deformable parts | Width changes during hold | Use short settling and a repeatable force |
| Oily or coolant-wet parts | Slip, sensor fouling | High-friction pads, cleaning, protected sensors |
| Dust, chips, debris | False detection or foreign-object stalls | Cover, blow-off, periodic cleaning |
| Temperature | Thermal growth, sensor drift | Warm-up, compensation, temperature-rated sensors |
| Reflective, dark, or transparent parts | Optical sensor errors | Choose sensor type for the material, or use contact/force methods |
| Vibration | Noise on force or position | Filtering, dwell time |
| Finger wear | Offset and width drift | Re-teach, scheduled pad replacement |
| Part orientation or surface features | Width varies with grip point | Define a consistent grip location, use form-fit fingers |

### Release Verification

A complete cycle also confirms the part was released:

- **Open reached** and the width equals the programmed release width.
- **Part absent from fingers**: a finger-mounted presence sensor, a position-based check (no stall on a small test closing), or vision.
- **Part present at the place station**: nest sensor, vision, or a force check.
- **Stuck part**: a part that clings to a pad or is wedged between fingers generates a *release fault*, so define a recovery routine (for example a small shake, retry, or alarm).

### Failure Modes and Safety

| Failure mode | Consequence | Detection and mitigation |
| --- | --- | --- |
| Sensor stuck ON or OFF | Wrong state reported | Plausibility between two indicators, periodic functional test |
| Stall misinterpretation (foreign object) | Wrong part accepted | Width window plus force band plus a second indication |
| Part dropped in transit | Jam, damage, hazard | Hold monitoring, wrist payload check, conservative accelerations |
| Power or communication loss while holding | Part released or retained depending on the design | Brake or self-locking, defined failure reaction, tested behavior |
| Calibration drift | Systematic window error | Scheduled gauge-block check |
| Latency too long | Lift starts before the grip is established | Interlock the lift on the confirmed status, include a settling time |
| Over-temperature derating | Reduced force, grip weakens | Monitor temperature, lower hold force, duty-cycle management |
| Nuisance trips | Lost throughput | Tune windows with statistics, add recovery routines |

- A grip verification signal derived from a standard gripper interface is generally **not a safety-rated function**. Where a dropped part or an unverified grip creates a hazard that the risk assessment cannot accept, use safety-rated sensing and logic, in line with ISO 12100 (risk assessment), the ISO 10218 series (industrial robots), and ISO/TS 15066 (collaborative operation). Check the current edition status for your region.
- In collaborative cells, finger geometry, force limits, and the behavior at release also matter, because a verified grip does not remove pinch hazards at the fingers.
- Lock out and verify zero energy before adjusting sensors or fingers.

Behavior of specific products varies, so confirm with the manufacturer's documentation and test fault reactions on the actual installation.

### Selection Procedure

```mermaid
flowchart TD
    A["Define verification needs: presence, size, identity, hold, release"] --> B{"Gripper type"}
    B -- "Servo gripper" --> C["Use stall width + force estimate as baseline"]
    B -- "Pneumatic gripper" --> D["Add position sensors: end positions + intermediate or analog"]
    C --> E{"Need identity beyond width?"}
    D --> E
    E -- "Yes: similar widths or double pick risk" --> F["Add mass check: wrist F/T or scale, or vision"]
    E -- "No" --> G["Width window sufficient"]
    F --> H{"Transit drop hazard or high cost?"}
    G --> H
    H -- "Yes" --> I["Add hold monitoring + independent presence sensor"]
    H -- "No" --> J["Basic hold monitoring by position"]
    I --> K{"Hazard needs safety rating?"}
    J --> K
    K -- "Yes" --> L["Use safety-rated sensing and logic per risk assessment"]
    K -- "No" --> M["Standard sensing with plausibility checks and recovery routines"]
```

**Checklist**

1. **Fault catalog**: list the credible failures (missed, wrong, double, crooked, dropped, stuck) and their cost.
2. **Discrimination need**: dimensional difference between valid parts and look-alikes versus measurement uncertainty.
3. **Sensor independence**: at least two indications where an escape is costly.
4. **Timing**: detection latency versus lift speed, with a settling time.
5. **Gripper capability**: stall width resolution, force estimate quality, availability of hold monitoring, and status outputs.
6. **Environment**: contamination, temperature, and part optical properties.
7. **Recipe handling**: window and force band stored per part type.
8. **Recovery strategy**: retry, reject, alarm, and operator reset.
9. **Data logging**: width, force, and result per cycle for traceability.
10. **Safety classification**: whether the function must meet a performance level or SIL.
11. **Maintenance**: re-teach triggers, scheduled calibration, and sensor cleaning.

### Commissioning and Maintenance

**Commissioning steps**

1. Calibrate the finger offset and confirm with gauge blocks.
2. Perform no-part closure and record the width and current baseline.
3. Grip a set of good parts, then record width and force statistics.
4. Set the windows and the force band, and the settling time.
5. Seed faults: no part, undersize, oversize, double part, foreign object on a pad.
6. Run the carry test at maximum production acceleration and verify that the hold monitor does not false-trigger.
7. Test failure reactions: communication loss, power loss, over-temperature.
8. Validate the metrics (sensitivity, false positive rate, latency) on a representative sample.
9. Document the recipe, thresholds, firmware version, and test results.

**Preventive maintenance**

- Re-verify the finger offset and the stall width on a gauge block on a schedule.
- Inspect and replace worn pads, and clean sensor faces.
- Trend the baseline current and closing time to detect friction growth.
- Re-teach after any finger change or collision.
- Back up recipes and thresholds.

### Troubleshooting

| Symptom | Likely cause | Corrective action |
| --- | --- | --- |
| Frequent false missed-pick faults | Closed-limit threshold too high, part at the lower tolerance edge | Lower the threshold toward the measured no-part width plus margin |
| Wrong-part alarms on good parts | Window too narrow, offset error, finger loose | Widen from statistics, recalibrate offset, torque fingers |
| Wrong parts accepted | Window too wide, no second indicator | Tighten, add mass or vision check |
| Width reading varies between cycles | Backlash, soft part, inconsistent grip point | Approach from one direction, use consistent force, fix the grip location |
| Drops in transit not detected | Hold monitoring disabled or brake-holding device with no current signature | Enable position monitoring, add an external indicator |
| Lift starts before grip is stable | No settling time, status read too early | Add a settling window and an interlock |
| Force estimate disagrees with a gauge | Friction or temperature effects, uncalibrated map | Calibrate, add a force sensor if tolerance is tight |
| Optical presence sensor unreliable | Dirty lens, reflective or transparent part | Clean, change sensing mode, or use a contact method |
| Release not confirmed | Part sticks to a pad, sensor misadjusted | Change pad material, add a recovery shake, adjust the sensor |
| Detection drifts over weeks | Wear, thermal drift, loosened sensor | Re-teach, retorque, schedule calibration |

### Common Pitfalls

1. Treating "both end sensors off" as proof that a part is held.
2. Using the maximum width window "to avoid nuisance stops," which lets wrong variants through.
3. Starting the lift on the first stall indication without a settling time.
4. Relying on motor-current force as a measurement where a force gauge-verified value is required.
5. Not re-teaching after a finger or pad change, so width values shift.
6. Using current-based hold monitoring on a gripper that holds with a brake or self-locking, where holding current is near zero.
7. Ignoring double-pick scenarios where the grip direction does not reveal the extra part.
8. Single-channel verification for a costly or hazardous failure.
9. Not testing the reaction to communication or power loss while a part is held.
10. Skipping a statistical validation, so false-reject and escape rates are unknown.
11. Treating a standard status bit as a safety function.

**Key Points**

- Grip verification goes beyond "closed": it confirms the presence, correctness, security, and release of a part.
- In servo grippers, stall width and force or current signatures give a baseline verification without extra sensors, but they are indirect measurements affected by finger offset, backlash, deflection, and temperature.
- The width window should contain the part tolerance plus measurement uncertainty and must discriminate look-alike variants, so require $\varepsilon_m + T_p < \delta/2$ as a rule of thumb.
- Force bands, closing-profile signatures, and settling time reduce false accepts of foreign objects and unstable grips.
- Hold monitoring (position, force, wrist payload) detects slip and drops during carry, but it must match how the gripper holds (active current or brake).
- Combine independent indicators, such as width plus mass or station sensors, where an escape is costly, and quantify sensitivity and false positive rate on labeled trials.
- Detection latency adds to the cycle, so interlock the lift on a confirmed status.
- Standard grip status is not a safety function, and safety needs follow the risk assessment. Behavior varies by product, so confirm against the manufacturer's documentation.

**Conclusion**

Reliable part detection and grip verification combine the information already inside a smart gripper (stall width, force or current signatures, temperature, counters) with targeted external sensing where discrimination, hold monitoring, or independence is needed. Well-derived width windows, force bands, settling times, plausibility checks, and tested recovery routines convert raw signals into dependable decisions, and statistical validation shows whether the system's escape and nuisance rates are acceptable for the process.

**Related Topics**

- Programmable stroke and force electric grippers
- IO Link grippers and device parametrization
- Integrated controllers and fieldbus options
- Position sensing and accessories for mechanical grippers
- Grip force control and slip detection
- Fingertip tactile, force, and strain sensing
- Wrist force/torque sensing for payload verification
- Vision-based pick verification and part identification
- Condition monitoring and predictive maintenance for end-effectors
- Safety-rated gripper functions and risk assessment