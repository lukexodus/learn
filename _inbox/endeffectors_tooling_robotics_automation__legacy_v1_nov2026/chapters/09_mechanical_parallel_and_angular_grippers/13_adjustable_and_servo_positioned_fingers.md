## Adjustable and servo positioned fingers


### Overview and Scope

In a mechanical parallel or angular gripper, the **fingers** are the tooling that touches the workpiece. They bolt to the moving **jaws** (carriages) of the gripper body. A finger position is the distance, or angle, at which the contact surface meets the part. Two broad strategies exist for setting it:

- **Adjustable fingers**: the contact geometry or mounting location is changed mechanically (manually or with tool-assisted indexing) during setup or changeover. The position is then fixed for the production run.
- **Servo-positioned fingers**: an electric servo axis (motor, feedback, transmission, controller) places the jaws at any commanded position inside the stroke, under program control. It can do so during the cycle, and usually with controllable force.

The two are complementary. A servo gripper still needs correctly designed fingers, and an adjustable finger set on a pneumatic gripper is often the cheapest way to cover a small part family. This reference covers mechanical adjustment, servo kinematics and force, control strategy, calibration, accuracy, sizing, integration, and failure modes.

### Core Terminology

| Term | Meaning |
| --- | --- |
| Jaw / carriage | The moving member of the gripper body that guides the finger (linear slide or pivot). |
| Finger | The customer-specific tooling attached to the jaw; contains the contact geometry. |
| Pad / insert | Replaceable contact element (polyurethane, brass, hardened steel, serrated) fixed to a finger. |
| Stroke | Travel of one jaw. Total opening change of a symmetric gripper is twice the per-jaw stroke. |
| Gripping range | Range of part widths the finger set can hold with one setup. |
| Grip force | Normal force applied by each finger pad on the part, normally specified at a stated finger length. |
| Finger length | Distance from the jaw reference face (or pivot) to the force application point; drives moments on the guide. |
| Repeatability | Spread of position when returning to the same commanded position under the same conditions. |
| Pre-grip (approach) position | Open width just wider than the part, used to shorten the closing move. |
| Homing | Establishing a position reference, by hard stop or index signal, for incremental feedback. |

### Why Finger Positioning Matters

1. **Part variety and changeover**: one gripper must handle several widths or diameters without a full tooling swap.
2. **Cycle time**: the shorter the travel between open and grip, the faster the cycle (quantified in the control section).
3. **Grip point selection**: grasping near the center of mass, away from features, or at a stiff section improves stability.
4. **Clearance**: fingers must enter bins, fixtures, and nests without collision; a narrow pre-grip width helps in dense layouts.
5. **Load capacity**: finger length and offset set the moments on the jaw guide, which limits the usable payload.
6. **Process information**: a servo-positioned finger measures the part width as a by-product of gripping, which enables part-presence and part-identity checks.

### Taxonomy of Finger Positioning Methods

| Method | Adjustment | Repositionable during cycle | Typical use | Main limitation |
| --- | --- | --- | --- | --- |
| Fixed dedicated fingers | Replace fingers | No | Single part family, high volume | Changeover means a tooling swap |
| Manually adjustable (slot, clamp, shim) | Tools, minutes | No | Small batches, prototype cells | Operator-dependent repeatability |
| Indexed (serrated, pin-hole, detent) | Quick, discrete steps | No | Known set of sizes | Only discrete positions |
| Adjustable stroke stops on pneumatic gripper | Screw or stop block | No | Limiting opening to save cycle time | Fixed window per setup |
| Multi-position pneumatic (tandem cylinders) | Automatic, discrete | Yes (few positions) | Mixed lots with 2–3 sizes | Limited positions, little force control |
| Servo-positioned (electric) | Automatic, continuous | Yes | Mixed-model lines, variable parts, force/width checks | Cost, control integration, holding energy |
| Independent dual-servo fingers | Each finger separately | Yes | Off-center and edge gripping | Two axes to calibrate and synchronize |
| External axis pitch changer | Servo carriage spacing | Yes | Multi-part picking at variable pitch | Added mass and complexity |

### Manually Adjustable Fingers

#### Mounting Interfaces

- **Slotted or T-slot finger blanks**: the finger slides along a slot and is clamped with a screw. It offers continuous adjustment, but the position depends on clamp torque and friction.
- **Dowel-pin plus screw interface**: two ground pins fix location; screws provide clamping. Adding extra pin holes at several pitches yields discrete, highly repeatable positions.
- **Serrated (toothed) interface**: mating serrations lock the finger at pitch increments. They resist shear well and give quick repeatable steps.
- **Quick-change jaw interfaces**: commercial systems exist for tool-less finger exchange. Compare the datasheet's stated changeover repeatability before relying on one.
- **Adjustable pads**: threaded or slotted contact pads with jam nuts allow fine setting of pad height or offset.
- **Shim packs**: precision shims set the finger offset and are easy to document, but they need disassembly to change.

#### Common Finger Concepts

- **Stepped fingers**: multiple contact steps at different distances so the same finger covers several diameters.
- **V-groove fingers**: two-point contact per finger on round parts, giving self-centering of cylinders.
- **Reversible fingers**: one finger set usable for external grip (closing) and internal grip (expanding into a bore), which swaps the stroke direction.
- **Spring-loaded or floating pads**: provide compliance to tolerate part variation or misalignment.
- **Lightweight pocketed fingers**: reduce moving mass, which improves allowable acceleration and reduces moment loading.

#### Material and Pad Selection

| Contact material | Indicative friction coefficient $\mu$ on steel or aluminum parts | Notes |
| --- | --- | --- |
| Hardened steel, smooth | 0.15–0.25 | Durable; may mark soft parts |
| Serrated steel | 0.3–0.5 (plus partial form lock) | Marks the part surface |
| Polyurethane pad | 0.5–0.8 | Good for finished surfaces; wears and attracts contamination |
| Silicone or rubber | 0.6–1.0 | Compliant; may creep under long holds |
| POM / PEEK | 0.2–0.35 | Dimensional stability, low marking |

These values are indicative only [Inference]. Friction depends on surface finish, contamination (oil, coolant), and temperature, so validate by test with the real part.

#### Setup Repeatability Practices

1. Reference every adjustable finger to a datum: a pin, a shoulder, or a setting gauge block.
2. Use torque-controlled tightening on clamp screws and record the value in the setup sheet.
3. Use go/no-go gauges or a calibrated shim to set the opening for each part type.
4. Keep a **setting sheet** per part family: finger set ID, position or pin-hole index, pad type, and stop screw setting.
5. Re-verify after any collision, since slot-clamped fingers can slip under overload.

#### Worked Example: Moment and Deflection Check for a Long Finger

An aluminum finger (rectangular section, bending thickness $h = 10$ mm, width $b = 20$ mm, free length $L = 80$ mm, $E = 70$ GPa) carries a grip force of 74 N at its tip.

The grip force creates a moment on the jaw guide equal to force times finger offset:

$$M = F\,L = 74 \times 0.08 \approx 5.9\ \text{N·m}$$

The finger behaves approximately as a cantilever, so its tip deflection is:

$$\delta = \frac{F L^{3}}{3 E I},\qquad I = \frac{b h^{3}}{12}$$



$$I = \frac{0.020 \times 0.010^{3}}{12} = 1.67\times10^{-9}\ \text{m}^4,\qquad \delta = \frac{74 \times 0.08^{3}}{3 \times 70\times10^{9} \times 1.67\times10^{-9}} \approx 1.1\times10^{-4}\ \text{m} \approx 0.11\ \text{mm}$$

A deflection of about 0.11 mm per finger is small for a robust grip but is significant for precision assembly. The deflection is not seen by the gripper's internal encoder (see the accuracy budget below). The estimate treats the finger as an ideal cantilever and ignores fastener compliance and the pad.

### Servo-Positioned Fingers

#### Architecture

A servo-positioned finger system combines six elements:

1. **Actuator**: brushless DC, coreless DC, or stepper motor (closed-loop or with stall detection), often with a planetary gearbox. Smart serial-bus actuators and voice-coil actuators are used in some research and small-stroke designs.
2. **Transmission**: lead screw or ball screw (most common), rack and pinion, belt, cam, or a linkage (for angular fingers).
3. **Guidance**: linear guides or crossed-roller slides for parallel jaws; pivot bearings for angular fingers.
4. **Feedback**: incremental or absolute encoder, or a potentiometer on low-cost units.
5. **Drive and controller**: current, velocity, and position loops; force limiting; protection.
6. **Fieldbus or I/O interface**: connection to a PLC or robot controller.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 320" width="640" height="320" font-family="Arial, sans-serif" role="img" aria-label="Servo-positioned parallel gripper schematic (svg_diagram)">
<rect width="640" height="320" fill="#ffffff" />
<text x="320" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">Servo-Positioned Parallel Gripper (svg_diagram)</text>
<text x="320" y="44" text-anchor="middle" font-size="11" fill="#111111">Lead screw (LH and RH threads)</text>
<rect x="60" y="50" width="520" height="70" rx="4" fill="#e8eef5" stroke="#333333" stroke-width="2" />
<rect x="8" y="62" width="52" height="46" rx="4" fill="#d9d9d9" stroke="#333333" stroke-width="2" />
<text x="6" y="134" font-size="11" fill="#111111">Servo + encoder</text>
<rect x="60" y="80" width="520" height="10" fill="#b8b8b8" stroke="#333333" />
<line x1="320" y1="76" x2="320" y2="94" stroke="#333333" stroke-dasharray="3 2" />
<text x="500" y="108" text-anchor="middle" font-size="10" fill="#111111">Housing + guides</text>
<rect x="210" y="58" width="44" height="54" fill="#c9d6e8" stroke="#333333" stroke-width="2" />
<rect x="386" y="58" width="44" height="54" fill="#c9d6e8" stroke="#333333" stroke-width="2" />
<text x="232" y="72" text-anchor="middle" font-size="10" fill="#111111">Nut</text>
<text x="408" y="72" text-anchor="middle" font-size="10" fill="#111111">Nut</text>
<rect x="238" y="112" width="16" height="120" fill="#9fb4cf" stroke="#333333" stroke-width="2" />
<rect x="386" y="112" width="16" height="120" fill="#9fb4cf" stroke="#333333" stroke-width="2" />
<rect x="254" y="175" width="5" height="57" fill="#555555" />
<rect x="381" y="175" width="5" height="57" fill="#555555" />
<rect x="259" y="175" width="122" height="57" fill="#f4d58d" stroke="#333333" stroke-width="2" />
<text x="320" y="208" text-anchor="middle" font-size="12" fill="#111111">Part</text>
<text x="232" y="205" text-anchor="end" font-size="11" fill="#111111">Finger + pad</text>
<text x="408" y="205" text-anchor="start" font-size="11" fill="#111111">Finger + pad</text>
<line x1="236" y1="140" x2="196" y2="140" stroke="#111111" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="404" y1="140" x2="444" y2="140" stroke="#111111" stroke-width="1.5" marker-end="url(#arr)" />
<text x="216" y="133" text-anchor="middle" font-size="11" fill="#111111">x</text>
<text x="424" y="133" text-anchor="middle" font-size="11" fill="#111111">x</text>
<line x1="259" y1="232" x2="259" y2="262" stroke="#333333" stroke-dasharray="3 2" />
<line x1="381" y1="232" x2="381" y2="262" stroke="#333333" stroke-dasharray="3 2" />
<line x1="259" y1="256" x2="381" y2="256" stroke="#111111" stroke-width="1.5" marker-start="url(#arr)" marker-end="url(#arr)" />
<text x="320" y="278" text-anchor="middle" font-size="12" fill="#111111">w = w₀ + 2x (symmetric travel x per jaw)</text>
<text x="320" y="304" text-anchor="middle" font-size="11" fill="#111111">Encoder counts → jaw position | Motor current → grip force</text>
</svg>

#### Transmission Kinematics (Screw-Driven Symmetric Parallel Gripper)

A left-hand/right-hand screw with lead $p$ (travel per screw revolution) drives both jaws at once. With motor angle $\theta_m$ (rad) and gearbox ratio $i$ (motor revolutions per screw revolution), the displacement of one jaw is:

$$x = \frac{p\,\theta_m}{2\pi\, i}$$

The opening width is $w = w_0 + 2x$, where $w_0$ is the width at the reference position (the closed or homed state).

**Position resolution** with an encoder of $N$ counts per motor revolution:

$$\Delta x = \frac{p}{N\, i}$$

Resolution is rarely the limiting factor. Backlash, lead error, and compliance usually dominate the real accuracy.

**Grip force from motor current**: for a symmetric LH/RH screw, the motor torque is shared between two threads, so the force each jaw applies is:

$$F_g = \frac{\pi\,\eta_s\,\eta_g\, i\, K_t\, I}{p}$$

where $\eta_s$ is screw efficiency, $\eta_g$ gearbox efficiency, $K_t$ the motor torque constant (N·m/A), and $I$ the motor current (A). If a single screw drives only one jaw, replace the leading $\pi$ with $2\pi$. The result applies for $p$ in metres per revolution. In practice $\eta_s$, linkage geometry, temperature, and friction all alter the current-to-force relationship, so manufacturers calibrate or characterize it.

**Worked example**: $p = 4$ mm, $\eta_s = 0.4$ (trapezoidal thread), $i = 3$, $\eta_g = 0.9$, $K_t = 0.05$ N·m/A, $I_{lim} = 2$ A. Screw torque is $0.05 \times 2 \times 3 \times 0.9 = 0.27$ N·m, so:

$$F_g = \frac{\pi \times 0.4 \times 0.27}{0.004} \approx 85\ \text{N}$$

A 4096-count encoder gives $\Delta x = 0.004/(4096 \times 3) \approx 0.33\ \mu\text{m}$ per count.

#### Holding Behavior and Self-Locking

A screw may resist back-driving when its lead angle is small relative to thread friction:

$$\lambda = \arctan\frac{p}{\pi d_m},\qquad \tan\lambda \lesssim \mu_t$$

where $d_m$ is the mean thread diameter and $\mu_t$ the effective thread friction coefficient. Trapezoidal threads often hold; ball screws generally do not. Vibration can still back-drive a marginally self-locking thread, so do not rely on it alone for safety-critical holding.

- **Without self-locking or a brake**, the servo must keep current flowing to maintain grip force. This produces motor heating during long holds, and the grip is lost on power failure.
- **With self-locking or a brake**, power loss does not drop the part, but the finger may not release automatically in an emergency (design the recovery procedure accordingly).

Behavior varies by model, so verify the power-loss behavior in the datasheet.

#### Angular Servo Fingers

In an angular gripper, each finger rotates about a pivot. For finger length $L$ (pivot to contact) and finger angle $\theta$ from the closed, parallel orientation, with pivot spacing $w_c$:

$$w = w_c + 2L\sin\theta$$

The contact point follows an **arc**, so the contact surface is not parallel to the part face except at one angle. For ideal frictionless contact at the tip with pivot torque $\tau$ per finger, the normal force on a vertical part face is:

$$N = \frac{\tau}{L\cos\theta}$$

Design consequences:

- Longer fingers give a larger opening for the same angle but lower force for the same torque.
- Changing finger length (an adjustable-finger operation) changes both the gripping range and the force.
- Angular fingers are well suited to large opening ratios and compact layouts, while parallel fingers keep the pad face parallel to the part over the full stroke.

#### Independent (Dual-Axis) Servo Fingers

Two independently driven fingers with positions $x_L$ and $x_R$ measured from a common reference give:

$$w = x_R - x_L,\qquad c = \frac{x_R + x_L}{2}$$

Here $w$ is the opening width and $c$ the grip center. A synchronized symmetric gripper holds $c$ constant. An independent system can shift $c$, which allows:

- Gripping off-center features (edges, flanges, tabs).
- Reaching into tight nests from one side.
- Compensating for a measured part offset (for example from vision).

The cost is two axes to home, calibrate, and synchronize, and the control must prevent fingers from colliding with each other.

#### Pitch-Changing Multi-Finger Systems

When several parts are picked at once, a servo-driven pitch changer adjusts the spacing between grippers. Common mechanisms are a scissor (lazy-tong) linkage, a cam-slot plate, or a lead screw with variable lead. A single motor with a mechanical ratio sets the pitch, so every gripper moves proportionally to its position in the row.

### Control Strategy

#### Cascaded Loops and Operating Modes

Servo grippers typically run three nested loops: an inner **current loop** (torque), a **velocity loop**, and an outer **position loop**. Because motor torque is $\tau = K_t I$, limiting current limits grip force. Common modes:

| Mode | Behavior | Use |
| --- | --- | --- |
| Position | Move to a commanded width with speed and acceleration limits | Pre-positioning, release |
| Velocity | Constant closing speed until stall | Searching for contact |
| Force (current limit) | Close and hold at a set force | Gripping |
| Hybrid position-then-force | Position move to pre-grip, then force-limited close | Standard pick cycle |
| Stall detect | Closing stops when velocity drops to zero while current rises | Part-contact detection |

Force limiting through motor current is an open-loop estimate. Closed-loop force control needs a force or strain sensor in the finger or drive train.

#### Pre-Positioning and Cycle Time

For a trapezoidal velocity profile with per-jaw travel $d$, velocity limit $v$, and acceleration $a$:

$$t = \frac{d}{v} + \frac{v}{a}\quad (d \ge v^{2}/a),\qquad t = 2\sqrt{\frac{d}{a}}\quad (d < v^{2}/a)$$

With $v = 100$ mm/s and $a = 1000$ mm/s²:

- Full-open approach, $d = 40$ mm: $t = 0.4 + 0.1 = 0.5$ s.
- Pre-positioned approach, $d = 6$ mm (below $v^2/a = 10$ mm, triangular profile): $t = 2\sqrt{0.006} \approx 0.155$ s.

Saving about 0.35 s per move over a cycle that includes an approach and a release move is a meaningful gain on a fast line. The gain comes entirely from shorter travel, which is why servo grippers can outperform fixed-stroke grippers on mixed parts.

#### Grip Cycle State Machine

```mermaid
stateDiagram-v2
    [*] --> Homing
    Homing --> Open: reference found
    Open --> PrePosition: recipe loaded
    PrePosition --> Closing: part width plus margin reached
    Closing --> Gripped: stall within width window
    Closing --> Fault: no stall or out of window
    Gripped --> Releasing: place complete
    Releasing --> Open: release width reached
    Fault --> Open: operator reset
```

### Calibration, Homing, and Finger Offsets

- **Homing**: incremental encoders require a reference move (drive to a hard stop or an index mark). Absolute encoders retain position through power cycles but still need a one-time zero calibration.
- **Zero calibration with fingers installed**: close the fingers (or a calibration block of known width) and record the offset so that the commanded width matches the real contact width.
- **Finger offset compensation**: the controller reports the distance between jaw reference faces, $w_{jaw}$. For external grip with pads of inward thickness $t_f$ on each finger, the true contact width is:

$$w_{contact} = w_{jaw} - 2 t_f$$

For internal grip with fingers extending outward by $t_f'$, the contact diameter is $w_{jaw} + 2t_f'$. Store $t_f$ in the finger-set record and reload it whenever the finger set changes.

- **Mass setup**: some controllers need the finger set mass to tune acceleration limits and to compute payload margins.
- **Recalibrate** after a collision, after finger replacement, and periodically against a gauge block.

### Accuracy Budget

Position accuracy at the part contact differs from the encoder's reported position. Contributors:

| Source | Typical cause | Mitigation |
| --- | --- | --- |
| Encoder quantization | Counts per revolution, gearing | Rarely dominant |
| Backlash | Screw nut, gear train | Preloaded nuts, approach from one direction |
| Lead error | Screw manufacturing | Per-unit calibration |
| Finger deflection | Long or thin fingers under grip force | Shorter and stiffer fingers; compensation |
| Thermal growth | $\Delta L = \alpha L \Delta T$ | Warm-up, compensation |
| Calibration error | Zeroing, offset data | Gauge-block verification |

Thermal example: an aluminum finger ($\alpha \approx 23\times10^{-6}$ /K) of 80 mm length warming 20 K grows $23\times10^{-6} \times 0.08 \times 20 \approx 0.037$ mm.

Independent error sources can be combined statistically for an estimate, while the worst case is their arithmetic sum:

$$\varepsilon_{tot} \approx \sqrt{\varepsilon_{enc}^{2} + \varepsilon_{bl}^{2} + \varepsilon_{def}^{2} + \varepsilon_{th}^{2} + \varepsilon_{cal}^{2}}$$

Datasheet repeatability for electric parallel grippers is commonly quoted in the range of hundredths of a millimetre [Inference; varies by model and test conditions]. Repeatability is not the same as absolute accuracy at the part.

### Sensing and Part Verification

- **Width measurement at stall**: the position at which closing stalls on the part is the measured part width. Compare it to a tolerance window to detect a wrong part, a missing part, or a part gripped crooked.
- **Missed pick**: closing finishes at or near the minimum width without a stall.
- **Part slip or drop**: a position drift or sudden width change while holding.
- **Force/current monitoring**: abnormal holding current indicates a jam or a part that has shifted.
- **Finger-mounted sensors**: tactile, strain, or optical sensors give real contact information and slip detection beyond what the motor current offers.

### Selection and Sizing Procedure

```mermaid
flowchart TD
    A["Part family defined"] --> B{"Width variation across batch?"}
    B -- "Small or none" --> C["Fixed or manually adjustable fingers"]
    B -- "Large or frequent changeover" --> D{"Need in-cycle width change or force control?"}
    D -- "No" --> E["Multi-position pneumatic or tool-less adjustable stops"]
    D -- "Yes" --> F["Servo-positioned fingers"]
    F --> G{"Parts need off-center grip?"}
    G -- "Yes" --> H["Independent dual-servo fingers"]
    G -- "No" --> I["Synchronized symmetric servo gripper"]
```

#### Step 1: Required Grip Force

For a friction grip, the total friction available from $n$ contact surfaces must exceed the part's inertial and gravitational load with a safety factor $S$:

$$F_g = \frac{m\,(g + a)\,S}{n\,\mu}$$

where $m$ is the part mass, $a$ the peak acceleration along the worst-case direction, and $\mu$ the pad-part friction coefficient. Safety factors from 2 up to 4 are commonly used for dynamic handling; choose per application and manufacturer guidance.

Example: $m = 1.5$ kg, $a = 5$ m/s², $\mu = 0.3$, $n = 2$, $S = 2$:

$$F_g = \frac{1.5 \times (9.81 + 5) \times 2}{2 \times 0.3} \approx 74\ \text{N}$$

#### Step 2: Stroke and Opening

The maximum opening must exceed the largest part width plus the approach margin; the minimum width reachable (with fingers installed) must be below the smallest part width. Include finger offsets $t_f$ in these checks.

#### Step 3: Finger Length and Moment Check

Compute moments from grip force and load offsets (force times lever arm). Compare them to the datasheet's static and dynamic limits. Manufacturers also publish combined-load rules, commonly of the form:

$$\frac{F_z}{F_{z,max}} + \frac{M_x}{M_{x,max}} + \frac{M_y}{M_{y,max}} + \frac{M_z}{M_{z,max}} \le 1$$

The exact criterion is model-specific, so use the datasheet's own formula. The 80 mm finger from the earlier example produces roughly 5.9 N·m from the grip force alone, which is a large load for small grippers.

#### Step 4: Force Available at Finger Length

Gripping force is specified at a given finger length, and many grippers derate it as length increases. Check the force chart at the real finger length. The 85 N from the current-limit example above exceeds the 74 N requirement, but only if that value holds at the real finger length.

#### Step 5: Speed, Duty, and Holding

Check closing speed against cycle time, and check the motor's continuous holding current at the required force for the longest hold. Add a brake or self-locking element if the grip must persist through power loss.

#### Step 6: Interfaces and Environment

Verify the fieldbus, supply voltage, protection rating (dust, coolant), mounting interface, and cable routing.

### Implementation Example

The Python simulation below models recipe-based finger positioning with a simulated servo gripper. It pre-positions fingers to the part width plus a margin, closes until stall, and verifies the measured width. The hardware layer is simulated, so a real driver would replace `SimServoGripper` with calls to the vendor's API or fieldbus (register maps and commands vary by product).

**Example**

```python
from dataclasses import dataclass


@dataclass
class Recipe:
    name: str
    nominal_width_mm: float
    tolerance_mm: float
    approach_margin_mm: float
    grip_force_n: float
    speed_mm_s: float


class SimServoGripper:
    """Simulated servo gripper; position is total opening width in mm."""

    def __init__(self, min_width=0.0, max_width=85.0):
        self.min_width = min_width
        self.max_width = max_width
        self.width = max_width
        self.part_width = None  # width of a simulated part between the fingers

    def move_to(self, target_mm, speed_mm_s, force_n):
        target = min(max(target_mm, self.min_width), self.max_width)
        # Closing onto a part: motion stalls at the part width
        if self.part_width is not None and target < self.part_width <= self.width:
            self.width = self.part_width
            return "STALLED"
        self.width = target
        return "REACHED"


def pick(gripper, r):
    pre_grip = r.nominal_width_mm + r.approach_margin_mm
    gripper.move_to(pre_grip, r.speed_mm_s, r.grip_force_n)
    status = gripper.move_to(0.0, r.speed_mm_s / 4, r.grip_force_n)
    measured = gripper.width
    if status != "STALLED":
        return f"{r.name}: FAIL no part detected (width={measured:.1f} mm)"
    if abs(measured - r.nominal_width_mm) > r.tolerance_mm:
        return (f"{r.name}: FAIL wrong part (width={measured:.1f} mm, "
                f"expected {r.nominal_width_mm:.1f} ± {r.tolerance_mm:.1f})")
    return f"{r.name}: OK part width={measured:.1f} mm"


recipe = Recipe("bracket_A", 32.0, 0.3, 6.0, 40.0, 120.0)
g = SimServoGripper(max_width=85.0)

for label, width in [("good part", 32.1), ("wrong part", 36.0), ("no part", None)]:
    g.part_width = width
    print(f"[{label}] " + pick(g, recipe))
    g.part_width = None
    g.move_to(g.max_width, recipe.speed_mm_s, recipe.grip_force_n)
```

**Output**

```text
[good part] bracket_A: OK part width=32.1 mm
[wrong part] bracket_A: FAIL wrong part (width=36.0 mm, expected 32.0 ± 0.3)
[no part] bracket_A: FAIL no part detected (width=0.0 mm)
```

For a real device, structure the driver layer around a small interface (`home()`, `move_to(width, speed, force)`, `get_position()`, `get_force()`, `is_stalled()`), and keep recipes (finger set ID, offsets, pre-grip margin, force, speed) in configuration data rather than code.

### Integration

- **Communication**: digital I/O for simple open/close/position presets; IO-Link, Modbus RTU/TCP, CANopen, EtherCAT, PROFINET, or EtherNet/IP for full position, force, and diagnostics access. Availability depends on the product.
- **Robot controller**: many robot vendors provide gripper plug-ins or function blocks; otherwise map the gripper's register interface to robot I/O or fieldbus.
- **Mechanical interface**: the gripper mounts to the robot flange (commonly an ISO 9409-1 pattern) directly or through a tool changer. Account for finger mass in the payload.
- **Recipes and part families**: store pre-grip width, force, speed, and finger offsets per part number; load them with the job.
- **Terminology and characterization**: ISO 14539 defines vocabulary and characteristics for grasp-type grippers; use it as a common reference for specifications.

### Safety and Reliability

- **Power loss**: decide the intended behavior (hold, release, or hold with controlled release) and verify the product behaves that way.
- **Force limits**: in collaborative applications, finger geometry (rounded, no pinch points) and limited force and speed matter. Risk assessment follows the ISO 10218 series and ISO/TS 15066 (check current edition status for your region).
- **Collision handling**: fingers can be knocked out of position; use shear pins or a slip clutch in the mount where collisions are plausible.
- **Overload**: moment and force limits apply even for short peaks, such as during robot emergency stops.
- **Thermal**: sustained holding at high current heats the motor; apply derating or a reduced-current hold mode where the product supports it.
- **Maintenance**: lubricate guides and screws per schedule, inspect pads for wear and contamination, check clamp torque and dowel fit, and re-verify calibration.

Behavior of specific products varies, so always confirm with the manufacturer's documentation.

### Common Pitfalls

| Problem | Likely cause | Mitigation |
| --- | --- | --- |
| Part drops during fast moves | Grip force sized without acceleration or safety factor | Size with $F_g = m(g+a)S/(n\mu)$; reduce acceleration |
| Position error at the part | Finger deflection or offset not compensated | Shorten finger, add stiffness, apply offset |
| Guide wear or jaw play | Finger too long or heavy | Reduce length and mass; check moment limits |
| Wrong width after finger change | Finger offset not updated | Store offsets per finger set; recalibrate |
| Servo overheats | Long high-current hold | Brake or self-locking, duty derating |
| Inconsistent grip force | Current-to-force mapping varies with position and temperature | Calibrate; use force sensing if tolerance is tight |
| Slipping adjustable finger | Clamp torque too low or contaminated slot | Dowel pins, torque spec, clean interface |
| False part-present signal | Stall detected on a foreign object | Check width window and force profile |

**Key Points**

- Adjustable fingers change contact geometry or position mechanically between runs; servo-positioned fingers change it automatically, in-cycle, with controllable force.
- Finger length drives guide moments and force derating, so keep fingers short, stiff, and light.
- Screw-driven servo grippers relate motor angle to jaw position by $x = p\theta_m/(2\pi i)$ and motor current to grip force through efficiency and lead.
- Pre-positioning to part width plus a margin shortens every move and is a primary cycle-time lever.
- Width measured at stall gives built-in part verification.
- Account for finger offsets, deflection, backlash, and thermal growth when claiming accuracy at the part.
- Define power-loss behavior and holding strategy before selecting a transmission.

**Conclusion**

Choosing between adjustable and servo-positioned fingers is a trade between changeover effort, flexibility, force control, and cost. Manually adjustable and indexed fingers suit stable part families with infrequent changeovers. Servo-positioned fingers suit mixed-model lines where width, force, and verification must change automatically. In both cases, correct sizing (grip force, moments, deflection) and disciplined calibration determine whether the nominal specification is achieved at the part.

**Related Topics**

- Finger and pad design for form-fit and friction grips
- Internal versus external gripping strategies
- Grip force control and slip detection
- Pneumatic versus electric gripper actuation
- Quick-change finger systems and tool changers
- Soft and adaptive finger designs
- Tactile and force sensing in fingertips
- Vision-guided grasp planning and gripper width selection
- Collaborative gripper safety and ISO standards
- Multi-gripper pitch changers