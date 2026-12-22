## Programmable stroke and force electric grippers


### Overview and Scope

An **electric gripper** uses an electric motor, rather than compressed air, to open and close its jaws. A **programmable stroke and force** electric gripper lets the user set, by software and without hardware changes, two quantities that define how it handles a part:

- **Stroke (position)**: how far the jaws travel, where they stop when opening, and the width at which they begin the final grip.
- **Force**: how hard the fingers press on the part once contact is made.

A pneumatic gripper achieves a comparable result with mechanical stops, flow controls, and a pressure regulator. An electric gripper replaces these with commanded parameters, which can be stored per part number and changed within the cycle. This is the basis for mixed-model handling, delicate-part gripping, and part verification by measured width.

This reference covers architecture, kinematics and force relationships, control loops and operating modes, parameter programming, force accuracy limits, thermal and duty limits, communication interfaces, sizing, commissioning, diagnostics, and failure modes.

### Core Terminology

| Term | Meaning |
| --- | --- |
| Stroke | Total jaw travel, or travel per jaw. Always check whether the datasheet quotes per-jaw or total stroke. |
| Programmable stroke | Ability to set open position, close position, and approach positions by command. |
| Programmable force | Ability to set the grip force (usually as a percentage or newton value) by command. |
| Grip force | Normal force applied by each finger on the part, specified at a stated finger length. |
| Holding force | Force the gripper maintains against the part; may differ from the maximum grip force, and may depend on a brake or self-locking element. |
| Clamping (grip) position | Jaw position at which the part contact occurs. |
| Pre-grip (approach) position | Open width just wider than the part, used to shorten travel. |
| Stall detection | Recognition that jaw motion has stopped under load, used to detect contact. |
| Torque constant ($K_t$) | Ratio of motor torque to motor current. |
| Current limit | Maximum motor current permitted; sets the force ceiling in current-based force control. |
| Homing | Process of establishing a position reference. |
| Recipe | A stored set of parameters (position, speed, force) for a part type. |
| Duty cycle | Fraction of time the gripper is energized under load, which governs heating. |

### Why Programmable Stroke and Force Matter

1. **Mixed parts**: one gripper handles a range of widths, with the program selecting positions per part number.
2. **Delicate parts**: low force avoids deforming thin walls, glass, electronics, or food.
3. **Heavy or slippery parts**: higher force is applied only where needed, and no regulator adjustment is required.
4. **Cycle time**: pre-positioning the jaws just wider than the part reduces travel.
5. **Verification**: the position at which closing stops gives the measured part width, which can confirm part presence and part identity.
6. **Changeover**: recipes replace manual stop and regulator adjustments.
7. **Data**: position, force estimate, and temperature can be logged for traceability and diagnostics.

### System Architecture

A programmable electric gripper typically contains:

1. **Motor**: brushless DC (BLDC), brushed DC, coreless DC, or stepper motor. BLDC is common in industrial units for life and efficiency.
2. **Gearbox (optional)**: planetary or harmonic reduction raises force and reduces motor speed.
3. **Transmission**: lead screw, ball screw, rack and pinion, belt, cam, or linkage that converts rotation to jaw motion.
4. **Guidance**: linear guides, crossed-roller bearings, or T-slot guides for parallel jaws; pivot bearings for angular jaws.
5. **Feedback**: incremental or absolute encoder, Hall sensors, and sometimes a potentiometer.
6. **Embedded controller and drive**: current, velocity, and position loops, protection logic, and temperature monitoring.
7. **Brake or self-locking element (optional)**: maintains grip on power loss.
8. **Communication interface**: digital I/O, IO-Link, or fieldbus.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 330" width="700" height="330" font-family="Arial, sans-serif" role="img" aria-label="Programmable electric gripper control architecture (svg_diagram)">
<rect width="700" height="330" fill="#ffffff" />
<text x="350" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">Programmable Electric Gripper Architecture (svg_diagram)</text>
<rect x="20" y="60" width="120" height="60" rx="5" fill="#e8eef5" stroke="#333333" stroke-width="2" />
<text x="80" y="86" text-anchor="middle" font-size="12" fill="#111111">PLC / Robot</text>
<text x="80" y="104" text-anchor="middle" font-size="11" fill="#111111">Recipe + commands</text>
<rect x="190" y="60" width="130" height="60" rx="5" fill="#c9d6e8" stroke="#333333" stroke-width="2" />
<text x="255" y="86" text-anchor="middle" font-size="12" fill="#111111">Embedded controller</text>
<text x="255" y="104" text-anchor="middle" font-size="11" fill="#111111">Position loop</text>
<rect x="370" y="60" width="120" height="60" rx="5" fill="#c9d6e8" stroke="#333333" stroke-width="2" />
<text x="430" y="86" text-anchor="middle" font-size="12" fill="#111111">Motor drive</text>
<text x="430" y="104" text-anchor="middle" font-size="11" fill="#111111">Velocity + current</text>
<rect x="540" y="60" width="140" height="60" rx="5" fill="#d9d9d9" stroke="#333333" stroke-width="2" />
<text x="610" y="86" text-anchor="middle" font-size="12" fill="#111111">Motor + gearbox</text>
<text x="610" y="104" text-anchor="middle" font-size="11" fill="#111111">+ encoder</text>
<rect x="540" y="190" width="140" height="60" rx="5" fill="#9fb4cf" stroke="#333333" stroke-width="2" />
<text x="610" y="216" text-anchor="middle" font-size="12" fill="#111111">Screw / rack / cam</text>
<text x="610" y="234" text-anchor="middle" font-size="11" fill="#111111">Transmission</text>
<rect x="330" y="190" width="150" height="60" rx="5" fill="#f4d58d" stroke="#333333" stroke-width="2" />
<text x="405" y="216" text-anchor="middle" font-size="12" fill="#111111">Jaws + fingers</text>
<text x="405" y="234" text-anchor="middle" font-size="11" fill="#111111">Contact with part</text>
<line x1="140" y1="90" x2="188" y2="90" stroke="#111111" stroke-width="1.5" marker-end="url(#a1)" />
<line x1="320" y1="90" x2="368" y2="90" stroke="#111111" stroke-width="1.5" marker-end="url(#a1)" />
<line x1="490" y1="90" x2="538" y2="90" stroke="#111111" stroke-width="1.5" marker-end="url(#a1)" />
<line x1="610" y1="120" x2="610" y2="188" stroke="#111111" stroke-width="1.5" marker-end="url(#a1)" />
<line x1="540" y1="220" x2="482" y2="220" stroke="#111111" stroke-width="1.5" marker-end="url(#a1)" />
<path d="M 640 62 C 640 30 300 30 255 58" fill="none" stroke="#555555" stroke-width="1.5" stroke-dasharray="4 3" marker-end="url(#a1)" />
<text x="450" y="44" text-anchor="middle" font-size="11" fill="#111111">Encoder feedback</text>
<text x="350" y="290" text-anchor="middle" font-size="11" fill="#111111">Programmed: stroke, speed, acceleration, force (current limit) | Reported: position, state, fault, temperature</text>
</svg>

### Kinematics: Stroke to Motor Angle

For a symmetric parallel gripper driven by a left-hand/right-hand screw of lead $p$ (travel per screw revolution) and a gearbox ratio $i$ (motor revolutions per screw revolution), the travel of one jaw is:

$$x = \frac{p\,\theta_m}{2\pi\, i}$$

where $\theta_m$ is the motor angle in radians. The opening width is $w = w_0 + 2x$, with $w_0$ the width at the reference (homed) position.

**Position resolution** with an encoder of $N$ counts per motor revolution:

$$\Delta x = \frac{p}{N\, i}$$

**Worked example**: $p = 4$ mm, $i = 3$, $N = 4096$ counts per revolution. Then $\Delta x = 0.004 / (4096 \times 3) \approx 0.33\ \mu\text{m}$ per count.

This is a theoretical resolution. Backlash, lead error, compliance, and finger deflection dominate the real accuracy at the part.

**Angular grippers** use a pivot and finger length $L$. For a finger angle $\theta$ from the closed orientation and pivot spacing $w_c$:

$$w = w_c + 2L\sin\theta$$

The contact point travels on an arc, so the pad face is parallel to the part only at one angle.

### Force: Motor Current to Grip Force

Motor torque is proportional to current: $\tau_m = K_t I$. For a symmetric screw drive, the grip force per jaw is approximately:

$$F_g = \frac{\pi\,\eta_s\,\eta_g\, i\, K_t\, I}{p}$$

where $\eta_s$ is screw efficiency, $\eta_g$ gearbox efficiency, and $p$ the lead in metres per revolution. If a single screw drives one jaw only, replace $\pi$ with $2\pi$.

**Worked example**: $p = 4$ mm, $\eta_s = 0.4$, $i = 3$, $\eta_g = 0.9$, $K_t = 0.05$ N·m/A, $I = 2$ A. Screw torque is $0.05 \times 2 \times 3 \times 0.9 = 0.27$ N·m, so:

$$F_g = \frac{\pi \times 0.4 \times 0.27}{0.004} \approx 85\ \text{N}$$

**Force programming resolution**: with a current command of $n$ bits across the maximum current, force resolution is roughly $F_{max}/2^{n}$. Real force repeatability is limited by friction variation, temperature, and mechanism efficiency rather than by command resolution.

**Efficiency and self-locking**: a screw's efficiency is a function of lead angle and friction:

$$\eta_s = \frac{\tan\lambda}{\tan(\lambda + \phi)},\qquad \lambda = \arctan\frac{p}{\pi d_m},\quad \phi = \arctan\mu_t$$

A low-lead trapezoidal screw may be self-locking ($\lambda < \phi$) but has low efficiency, while a ball screw has high efficiency and generally does not self-lock. The efficiency choice governs both the force per ampere and the ability to hold without power. Do not depend on self-locking alone for safety-critical holding, since vibration can back-drive a marginal thread.

**Force measurement approaches**

| Approach | How it works | Accuracy and notes |
| --- | --- | --- |
| Current-based estimate | Force inferred from motor current | Cheapest; accuracy depends on friction, temperature, and position |
| Calibrated current map | Manufacturer characterizes force versus current across stroke | Better, with the map stored in firmware |
| Strain gauge or load cell in finger or drive train | Direct measurement | Closed-loop force, higher cost and wiring |
| Series elastic element + encoder | Deflection of a spring gives force | Compliant, enables force feedback with position sensors |

Current-based force is an open-loop estimate. Where force tolerance is tight, such as on fragile parts, verify with a force gauge or a load-cell test fixture.

### Finger Length and Force Derating

Force at the contact point depends on where along the finger it is applied. For a parallel gripper, the datasheet force is quoted at a stated finger offset, and the allowable force falls as the offset grows, because the moment on the jaw guide ($M = F \cdot L$) is limited. Always read the force chart at the *actual* finger length and for the *actual* load direction. For angular grippers, the force at the tip scales approximately as $\tau/(L\cos\theta)$, so longer fingers give lower tip force for the same torque.

### Control Loops and Operating Modes

Servo grippers run cascaded loops: an inner **current loop** (torque), a **velocity loop**, and an outer **position loop**. Programmable force is typically implemented by limiting the current reference.

```mermaid
flowchart LR
    A["Position setpoint"] --> B["Position loop"]
    B --> C["Velocity loop"]
    C --> D["Current loop with limit"]
    D --> E["Motor + transmission"]
    E --> F["Jaw position"]
    F --> G["Encoder"]
    G --> B
    G --> C
    H["Force limit parameter"] --> D
    I["Current sense"] --> D
```

| Mode | Behavior | Typical use |
| --- | --- | --- |
| Position move | Moves to a commanded width with speed and acceleration limits | Pre-positioning, release |
| Velocity move | Constant speed until stop or limit | Searching for contact |
| Force-limited close | Closes and holds with a current limit | Gripping |
| Position then force | Position to pre-grip, then force-limited close | Standard pick cycle |
| Stall detection | Stop recognized as velocity near zero with current rising | Contact detection |
| Hold | Maintains force after contact; may reduce current to limit heat | Carrying a part |
| Compliance or soft-contact | Reduced stiffness or low speed near contact | Delicate parts |

#### Contact Detection

A common method: close at a controlled speed, monitor velocity and current, and declare contact when velocity drops below a threshold while current approaches the limit for a minimum time. Impact force depends on approach speed, so **slow down before contact** for delicate parts. A rough relation for impact force with an equivalent moving mass $m_e$ at contact speed $v$ stopping over a compliance $\delta_c$:

$$F_{impact} \approx v\sqrt{k_c\, m_e}$$

where $k_c$ is the combined contact stiffness of pad and part [Inference; simplified single-mass model]. The relationship shows that halving the contact speed halves the peak impact force for the same stiffness and mass.

#### Cycle Time Planning

For a trapezoidal velocity profile with per-jaw travel $d$, velocity limit $v$, and acceleration $a$:

$$t = \frac{d}{v} + \frac{v}{a}\ \ (d \ge v^{2}/a),\qquad t = 2\sqrt{\frac{d}{a}}\ \ (d < v^{2}/a)$$

**Worked example**: with $v = 100$ mm/s and $a = 1000$ mm/s², a full-open approach of $d = 40$ mm takes $t = 0.4 + 0.1 = 0.5$ s. A pre-positioned approach of $d = 6$ mm (below $v^2/a = 10$ mm) takes $t = 2\sqrt{0.006} \approx 0.155$ s, a saving of about 0.35 s per move.

For delicate parts, the final contact approach speed may be slower than the profile peak, so the practical time lies between the values.

### Programmable Parameters

| Parameter | Function | Typical practice |
| --- | --- | --- |
| Target position (width) | Where jaws move to | Pre-grip: part width plus margin |
| Grip position window | Acceptable width at stall | Nominal width ± tolerance |
| Speed | Jaw velocity | Lower near contact for delicate parts |
| Acceleration / deceleration | Motion smoothness | Limit for heavy fingers or fragile parts |
| Force limit | Current ceiling for gripping | Set to part and friction needs |
| Hold force | Force after grip is established | May be lower than closing force to reduce heat |
| Release position | Open width after placing | Just beyond the part width |
| Timeout | Maximum time for the move | $k \times$ nominal move time |
| Finger offset | Distance from jaw reference face to contact face | Needed for correct width values |
| Payload / finger mass | Tuning input | Stored per finger set |
| Gripping direction | External or internal | Sets the stroke direction |
| Soft limits | Software travel limits | Prevents hitting hard stops |

#### Required Grip Force Sizing

For a friction grip with $n$ contact surfaces and friction coefficient $\mu$ at the pad-part interface, the force per finger must exceed the load:

$$F_g = \frac{m\,(g + a)\,S}{n\,\mu}$$

with part mass $m$, peak acceleration $a$ along the worst direction, and safety factor $S$ (commonly 2 up to 4 for dynamic handling, per the application and manufacturer guidance).

**Worked example**: $m = 1.5$ kg, $a = 5$ m/s², $\mu = 0.3$, $n = 2$, $S = 2$:

$$F_g = \frac{1.5 \times (9.81 + 5) \times 2}{2 \times 0.3} \approx 74\ \text{N}$$

Force-programmable grippers allow different $F_g$ per part, but the *maximum* rated force must cover the heaviest or slipperiest part in the family, and the force at the actual finger length must be confirmed.

**Friction reference values** (indicative only [Inference]; validate by test):

| Pad material | Typical $\mu$ against steel or aluminum |
| --- | --- |
| Hardened steel, smooth | 0.15–0.25 |
| Serrated steel | 0.3–0.5 (plus partial form lock) |
| Polyurethane | 0.5–0.8 |
| Silicone or rubber | 0.6–1.0 |
| POM / PEEK | 0.2–0.35 |

#### Gripping Fragile Parts

Maximum force is set by the part, not the gripper. For a thin-walled cylinder, the radial load causes local deformation, so find the allowable load by test or from the part's specification. Strategies include:

- Lower force with high-friction pads so the grip depends on friction and not on squeezing.
- Form-fitting finger geometry that spreads the load over a larger area.
- Slower contact speed and reduced acceleration.
- A force ramp: start at low force, then increase only if slip is detected [Inference; depends on available sensing].

### Gripper Cycle State Machine

```mermaid
stateDiagram-v2
    [*] --> Homing
    Homing --> Open: reference found
    Open --> PreGrip: recipe loaded
    PreGrip --> Closing: pre-grip width reached
    Closing --> Gripped: stall inside width window
    Closing --> MissedPick: closed past minimum width
    Closing --> WrongPart: stall outside width window
    Closing --> Fault: timeout or over-temperature
    Gripped --> Releasing: place complete
    Releasing --> Open: release width reached
    MissedPick --> Open: recovery
    WrongPart --> Open: recovery
    Fault --> Open: operator reset
```

### Calibration and Homing

- **Homing**: incremental encoders need a reference move, normally to a hard stop at low force and speed. Absolute encoders retain position but still need a one-time zero.
- **Finger offset calibration**: with fingers installed, close onto a calibration block or on each other and record the offset so that commanded width corresponds to real contact width. For external grip with pads of inward thickness $t_f$:

$$w_{contact} = w_{jaw} - 2t_f$$

- **Force calibration**: verify the force at a few setpoints with a gripper force gauge, because the current-to-force relation depends on position, temperature, and wear.
- **Re-calibrate** after a collision, after changing fingers, after maintenance, and on a defined schedule.

### Thermal Behavior and Duty Cycle

The motor heats in proportion to $I^2R$. A grip that holds high current for a long time raises winding temperature:

$$P_{loss} = I^{2} R$$

**Worked example**: a winding resistance $R = 2\ \Omega$ with a holding current $I = 2$ A dissipates $P = 8$ W. If the same grip needs only 1 A, the loss is 2 W, a four-fold reduction. This is why many grippers allow a lower **hold force** after the part is secured.

Design practices:

- **Reduce hold current** once the part is clamped, where the application permits.
- **Use self-locking or a brake** for long holds, which can hold with no current. Verify the release behavior and emergency recovery.
- **Respect the duty-cycle rating** in the datasheet. Over-temperature protection will derate or stop the motor.
- **Ambient temperature** and mounting heat sinking affect the allowed continuous force.
- **Gripper warm-up** can shift force and position slightly [Inference; varies by product].

### Holding on Power Loss

| Method | Behavior on power loss | Notes |
| --- | --- | --- |
| No lock, back-drivable | Part may drop | Acceptable only for non-critical parts |
| Self-locking screw | Often holds | Reduced efficiency; vibration can back-drive a marginal lock |
| Electromagnetic brake (spring-applied) | Brake engages, holds | Adds cost and size; define the release procedure |
| Mechanical latch or spring-assisted jaw | Holds or opens by design | Product-specific |

Behavior varies by product, so confirm it in the manufacturer's documentation and test it.

### Communication Interfaces

| Interface | Capability | Typical use |
| --- | --- | --- |
| Digital I/O | Open, close, a few stored positions or force levels | Simple cells |
| IO-Link | Process data (position, force command, status) and parameters; automatic device replacement parameter transfer | Flexible, low wiring effort |
| Modbus RTU/TCP | Register-based read and write | Widely supported, simple to integrate |
| EtherCAT, PROFINET, EtherNet/IP | Cyclic real-time exchange with diagnostics | Integrated PLC and robot systems |
| CANopen | Object-dictionary-based control | Machine and mobile systems |
| Robot-vendor plug-ins | Function blocks and UI in the robot teach pendant | Plug-and-play with a specific robot |

Availability and register maps differ by product.

### Implementation Example: Recipe-Driven Grip with Width Verification

The Python sketch below simulates a programmable gripper. It selects a recipe, moves to the pre-grip width, closes with a force limit, evaluates the stall width against the tolerance window, and reports the result. The hardware layer is simulated. A real driver would use the vendor's API or fieldbus map.

**Example**

```python
from dataclasses import dataclass


@dataclass(frozen=True)
class Recipe:
    name: str
    nominal_width_mm: float
    tolerance_mm: float
    approach_margin_mm: float
    force_n: float
    approach_speed_mm_s: float
    contact_speed_mm_s: float


class SimElectricGripper:
    """Simulated electric gripper. Position is the opening width in mm."""

    def __init__(self, min_width=0.0, max_width=80.0, max_force_n=100.0):
        self.min_width = min_width
        self.max_width = max_width
        self.max_force_n = max_force_n
        self.width = max_width
        self.part_width = None  # simulated part between the fingers

    def move_to(self, target_mm, speed_mm_s):
        target = min(max(target_mm, self.min_width), self.max_width)
        self.width = target
        return "REACHED"

    def close_with_force(self, force_n, speed_mm_s):
        if force_n > self.max_force_n:
            raise ValueError("force exceeds gripper rating")
        if self.part_width is not None and self.part_width <= self.width:
            self.width = self.part_width
            return "STALLED"
        self.width = self.min_width
        return "NO_CONTACT"


def run_cycle(g: SimElectricGripper, r: Recipe) -> str:
    pre_grip = r.nominal_width_mm + r.approach_margin_mm
    g.move_to(pre_grip, r.approach_speed_mm_s)
    status = g.close_with_force(r.force_n, r.contact_speed_mm_s)
    measured = g.width
    if status != "STALLED":
        return f"{r.name}: MISSED PICK (closed to {measured:.1f} mm)"
    if abs(measured - r.nominal_width_mm) > r.tolerance_mm:
        return (f"{r.name}: WRONG PART (width {measured:.1f} mm, "
                f"expected {r.nominal_width_mm:.1f} +/- {r.tolerance_mm:.1f})")
    return f"{r.name}: GRIPPED width={measured:.1f} mm at {r.force_n:.0f} N"


recipes = {
    "housing": Recipe("housing", 40.0, 0.4, 5.0, 60.0, 120.0, 20.0),
    "glass_vial": Recipe("glass_vial", 18.0, 0.3, 4.0, 8.0, 120.0, 10.0),
}

g = SimElectricGripper()
tests = [
    ("housing", 40.2),
    ("housing", 43.0),
    ("glass_vial", 18.1),
    ("glass_vial", None),
]
for key, part in tests:
    g.part_width = part
    print(run_cycle(g, recipes[key]))
    g.part_width = None
    g.move_to(g.max_width, 120.0)
```

**Output**

```text
housing: GRIPPED width=40.2 mm at 60 N
housing: WRONG PART (width 43.0 mm, expected 40.0 +/- 0.4)
glass_vial: GRIPPED width=18.1 mm at 8 N
glass_vial: MISSED PICK (closed to 0.0 mm)
```

In a production driver, keep the same structure but add the real device calls (`home()`, `move_to(width, speed, accel)`, `set_force(limit)`, `read_position()`, `read_status()`), a timeout on every move, fault handling, and recipes stored in configuration data and not in code.

### Integration with Robots and PLCs

- **Mounting**: the gripper mounts to the robot flange (commonly an ISO 9409-1 pattern) directly or via a tool changer. Include gripper and finger mass in the payload.
- **Cabling**: use flex-rated cable, strain relief, and a service loop on rotating wrists. Check supply voltage (commonly 24 V DC) and peak current during acceleration and gripping.
- **Power supply sizing**: allow for peak current, not only average. Voltage dips at the gripper can cause drive resets or lost force.
- **Recipe handling**: store part-specific parameters in the PLC or robot controller and load them with the job.
- **Handshake**: use *command*, *in-position*, *grip-detected*, *fault* signals, and timeouts.
- **Teach-pendant or software wizards**: many robot vendors offer gripper plug-ins to set parameters graphically.
- **Offline simulation**: confirm that the gripper's stroke and finger envelope clear the nest and fixtures at the pre-grip width.

### Selection and Sizing Procedure

```mermaid
flowchart TD
    A["Define part family: widths, mass, fragility"] --> B["Compute required grip force F_g with safety factor"]
    B --> C["Check force at actual finger length on force chart"]
    C --> D["Check stroke covers max width + approach margin and min width"]
    D --> E["Check payload and moment limits with finger mass"]
    E --> F{"Long holds or power-loss risk?"}
    F -- "Yes" --> G["Choose brake or self-locking version"]
    F -- "No" --> H["Standard version with reduced hold current"]
    G --> I["Check speed, cycle time and duty cycle"]
    H --> I
    I --> J["Select interface: digital I/O, IO-Link or fieldbus"]
    J --> K["Check environment: IP rating, temperature, cleanroom"]
```

**Checklist**

1. **Force**: required grip force with safety factor, confirmed at the real finger length and the real load direction.
2. **Stroke**: covers the largest part plus approach margin and the smallest part, with finger offsets included.
3. **Speed and cycle time**: closing and opening time at the programmed acceleration, including a slow contact segment where needed.
4. **Moments and payload**: combined load from grip force, finger mass, and part mass within the datasheet limits. A common combined-load check has the form $F_z/F_{z,max} + M_x/M_{x,max} + M_y/M_{y,max} + M_z/M_{z,max} \le 1$, but use the manufacturer's own formula.
5. **Duty cycle and thermal**: holding current and hold time against the continuous rating.
6. **Power-loss behavior**: required holding or release behavior.
7. **Interface and controller**: protocol, parameter access, and robot support.
8. **Force accuracy**: whether current-based estimation is sufficient or a sensor is needed.
9. **Environment**: dust, coolant, washdown, cleanroom, temperature range.
10. **Lifecycle**: rated cycles, maintenance interval, and spare parts.

### Comparison: Electric versus Pneumatic Grippers

| Aspect | Electric programmable | Pneumatic |
| --- | --- | --- |
| Stroke setting | Software, continuous | Mechanical stops or discrete positions |
| Force setting | Software (current limit) | Pressure regulator |
| Force repeatability | Depends on friction and thermal state | Depends on pressure stability and friction |
| Speed control | Programmable profiles | Flow control valves |
| Part-width measurement | Yes, from stall position | Needs extra sensors |
| Holding without energy | Needs a brake or self-locking | Possible with a spring or holding valve |
| Peak force and speed | Often lower per size | Often higher per size |
| Infrastructure | Electrical supply and communication | Compressed-air supply |
| Energy use | Mostly during motion and hold | Air consumption per cycle |
| Cost | Typically higher unit cost | Typically lower unit cost |

The balance depends on the application, so evaluate on force, cycle time, flexibility, and total cost of ownership.

### Safety and Reliability

- **Collaborative applications**: limit force, speed, and finger geometry so contact forces and pinch hazards meet the risk assessment. The relevant references include ISO 10218 (robots), ISO/TS 15066 (collaborative operation), and ISO 12100 (risk assessment). Check current edition status for your region. A force limit in a gripper is not by itself a certified safety function unless the product is specified for that purpose.
- **Power loss**: confirm whether jaws hold, open, or free-wheel, and design around that.
- **Part drop**: use a part-presence or width check during carry, and limit acceleration if the grip is marginal.
- **Parameter protection**: restrict who can change force and stroke values, and log changes.
- **Over-temperature and over-current**: respect the drive's protection and design a recovery routine.
- **Lockout**: de-energize and verify zero energy before touching fingers or adjusting the gripper, because a jaw can move unexpectedly if a command is issued.
- **Emergency recovery**: define how a gripped part is released with the system unpowered (manual release features, if available).

Behavior of specific products varies, so confirm with the manufacturer's documentation.

### Diagnostics and Condition Monitoring

Signals commonly available:

| Signal | Use |
| --- | --- |
| Position | Part width, drift, missed pick |
| Motor current | Force estimate, abnormal friction, jam |
| Motor temperature | Duty-cycle margin, derating |
| Closing and opening time | Wear, contamination, lubrication |
| Cycle count | Maintenance scheduling |
| Error codes | Fault history |
| Supply voltage | Brown-out detection |

A simple condition-monitoring method records the baseline current and time for a standard cycle and flags deviations beyond a threshold. Rising friction typically shows as increased current and longer move time [Inference; confirm with trend data per application].

### Maintenance and Troubleshooting

| Symptom | Likely cause | Corrective action |
| --- | --- | --- |
| Part slips | Force too low, pad worn or contaminated, acceleration too high | Increase force within the part limit, replace pads, lower acceleration |
| Part damaged | Force too high, contact speed too high | Reduce force and contact speed, use compliant pads |
| Width reading inconsistent | Finger loose, offset not updated, backlash | Torque fingers, recalibrate offset, approach from one direction |
| Gripper overheats | Long high-current hold, high ambient temperature | Reduce hold force, use brake or self-lock, improve cooling |
| Force varies between cycles | Friction change, temperature, supply voltage | Calibrate, check the supply, consider a force sensor |
| Fails to home | Obstruction, mis-set homing force, encoder fault | Clear, adjust, inspect |
| Position error after collision | Finger shifted or mechanism damaged | Inspect, recalibrate, replace parts as needed |
| Communication drops | Cable fault, EMI, wrong baud rate or address | Check cable and shielding, parameters |
| Jaws drift when holding | Back-driving under load without lock | Use a brake or self-locking version |
| Noise or vibration | Wear, loose fastener, resonance | Inspect, lubricate per manual, adjust acceleration |

**Preventive maintenance**

- Lubricate guides and screws per the manufacturer's schedule.
- Inspect pads and fingers for wear and contamination.
- Check the fastener torque on fingers and mounting.
- Verify force against a gauge on a schedule.
- Inspect cables at flex points.
- Re-home and recalibrate after repairs.

### Common Pitfalls

1. Programming force from the datasheet maximum without checking the force chart at the actual finger length.
2. Treating current-based force as a precise measurement for tight-tolerance fragile parts.
3. Holding high current continuously, causing overheating and derating.
4. Forgetting finger offsets after a finger change, so commanded width is wrong.
5. Approaching at full speed, producing high impact force on delicate parts.
6. Assuming the gripper holds the part on power loss when no brake or lock is present.
7. Sizing the supply for average current and ignoring peaks.
8. Omitting a width-window check, so a wrong part or a missed pick goes unnoticed.
9. Ignoring moment limits when using long or heavy fingers.
10. Not storing recipes in controlled configuration data, so changeover relies on manual entry.

**Key Points**

- Programmable stroke and force replace mechanical stops and regulators with commanded position, speed, and current-limit parameters.
- Position follows from encoder counts through the transmission ratio, $x = p\theta_m/(2\pi i)$, and force follows from motor current, $F_g = \pi\eta_s\eta_g i K_t I/p$ for a symmetric screw drive.
- Force from current is an open-loop estimate affected by friction, temperature, and position, so use calibration or force sensing when tolerance is tight.
- A position-then-force sequence with a slow contact approach shortens cycle time while limiting impact.
- The stall position gives the measured part width, enabling presence and identity verification.
- Thermal limits and holding behavior drive the choice of hold force, brake, or self-locking.
- Recipes should store position, speed, force, finger offset, and tolerance per part.
- Behavior and ratings vary by product, so confirm against the manufacturer's documentation.

**Conclusion**

Programmable stroke and force electric grippers turn gripping into a parameterized, data-rich operation. Correct sizing of force at the real finger length, careful treatment of contact speed, finger offsets, and thermal limits, and disciplined recipe management let a single gripper handle a varied and delicate part family. Combined with width verification and condition monitoring, they provide both flexibility and traceability, provided that the force accuracy, power-loss behavior, and safety requirements are verified for the specific product and application.

**Related Topics**

- Adjustable and servo positioned fingers
- Quick change fingers
- Position sensing and accessories for mechanical grippers
- Grip force control and slip detection
- Fingertip tactile, force, and strain sensing
- IO-Link integration for end-of-arm tooling
- Collaborative gripper design and ISO/TS 15066
- Brake and self-locking mechanisms in electric grippers
- Gripper communication protocols and plug-ins
- Condition monitoring and predictive maintenance for end-effectors