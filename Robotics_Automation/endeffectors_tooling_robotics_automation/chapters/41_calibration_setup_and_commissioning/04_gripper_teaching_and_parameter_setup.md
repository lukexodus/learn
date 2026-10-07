## Gripper Teaching and Parameter Setup


### Overview

**Gripper teaching** is the process of defining where a gripper's fingers (or cups) must be for each phase of handling a part: open, approach, grasp, hold, and release. **Parameter setup** is the matching configuration of how the gripper gets there: speed, force, acceleration, timeouts, detection windows, and signals. Together they turn a mechanically installed gripper into a repeatable, safe handling device.

Three related terms are used throughout:

- **Flange frame (mechanical interface frame):** the coordinate frame at the center of the robot's mounting flange. The gripper mounts here.
- **Tool Center Point (TCP):** the working point of the tool, expressed as an offset from the flange frame. For a gripper it is usually the center of the fingertip pad contact area.
- **Payload data:** the mass, center of gravity (COG), and inertia that the controller adds to its dynamic model. For a gripper it covers the gripper, its fingers, and the part it holds.

Gripper setup has four layers, and each needs its own data:

| Layer | Content | Typical failure if wrong |
| --- | --- | --- |
| Mechanical | Mounting, fingertips, sensor placement, air or vacuum routing | Misaligned fingers, leaks, loose pads |
| Electrical and signals | Power, I/O or fieldbus, sensor wiring, valve logic | Inverted signals, no feedback, dropped parts on power loss |
| Gripper parameters | Positions, speeds, forces, thresholds, timeouts | Slip, part damage, slow cycles, false alarms |
| Robot-side data | TCP, payload sets, pick and place poses, program logic | Wrong pick position, collision false trips, torque errors |

### Gripper Types and Their Setup Parameters

Names, ranges, and available settings differ by manufacturer and model. Always confirm them in the product datasheet and manual.

| Gripper type | How force is generated | Main parameters to set | Feedback commonly available |
| --- | --- | --- | --- |
| Pneumatic parallel or angular | Air pressure on a piston | Supply pressure, flow-control (speed) settings, valve type, finger length | Magnetic or inductive end-position sensors |
| Electric servo (parallel) | Motor current through a drive train | Position, speed, acceleration, force or current limit, homing | Position, motor current, stall status |
| Vacuum (cups, ejector) | Pressure difference across cup area | Vacuum level, cup size and count, blow-off pulse, vacuum switch threshold | Vacuum switch or analog pressure sensor |
| Magnetic | Permanent or electro-magnet | On or off, release (demagnetize) pulse | Sometimes part-present sensor |
| Soft or adaptive fingers | Pneumatic or tendon actuation of compliant fingers | Actuation pressure or position, grip time | Often none, or pressure only |

**Grip principle.** A **force-fit (friction) grip** holds the part by friction from clamping force. A **form-fit grip** holds the part by geometry (shaped fingers or an internal expanding grip), so less force is needed. Setup choices depend on which principle is used.

### Required Parameters

| Parameter | Meaning | Notes |
| --- | --- | --- |
| Open width $w_{open}$ | Finger-to-finger distance when released and during approach | Part width plus clearance on each side |
| Grip width $w$ | Finger-to-finger distance when the part is held | Taught from the real part or from CAD |
| Detection window $[w_{min}, w_{max}]$ | Accepted grip widths for "part present" | Narrower than part tolerance allows, wider than measurement noise |
| Approach speed | Finger speed while moving to the open position | Higher is acceptable when the part is not yet contacted |
| Grip speed | Finger speed just before and during contact | Lower reduces impact and part damage |
| Grip force | Clamping force applied while holding | Sized for part mass, acceleration, and friction |
| Acceleration and deceleration | Finger motion profile | Limits shock and vibration |
| Timeouts | Maximum wait for grip or release confirmation | Triggers an error rather than waiting forever |
| Homing or referencing | Establishes the position zero of electric grippers | Required after power-up on many incremental-encoder grippers [Unverified: product dependent] |
| Fingertip data | Mass and geometry of fingers and pads | Needed for TCP and payload |
| Payload set | Mass, COG, inertia for each load state | One set for empty gripper, one per part type |

**Open width and clearance.** With per-side clearance $c$, the open width is:

$$w_{open} = w + 2c$$

The clearance should cover part tolerance, positioning error of the robot at the pick pose, and any part-feeding uncertainty. A larger $c$ is more forgiving but lengthens the finger travel and the cycle time.

**Detection window.** With a measurement tolerance $\tau$ around the taught grip width:

$$w_{min} = w - \tau, \qquad w_{max} = w + \tau$$

A closed position near zero width indicates no part was caught. A position above $w_{max}$ indicates a wrong part, an off-center grasp, or a part that slipped.

**Finger travel time (trapezoidal motion profile).** For a travel $s$ with maximum speed $v$ and acceleration $a$ (equal acceleration and deceleration), and $s \ge v^2/a$:

$$t_{move} = \frac{s}{v} + \frac{v}{a}$$

If $s < v^2/a$ the profile never reaches full speed and $t_{move} = 2\sqrt{s/a}$. With $v = 100$ mm/s and $a = 1000$ mm/s², a full 80 mm stroke takes 0.9 s, and a reduced 16 mm travel takes 0.26 s. Setting the open position close to the part width therefore shortens every cycle.

### Gripper Geometry and Taught Positions

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 330" role="img" font-family="sans-serif" font-size="14">
<title>Gripper Taught Widths and TCP (svg_diagram)</title>
<text x="320" y="24" text-anchor="middle" fill="currentColor" font-size="16" font-weight="bold">Gripper Taught Widths and TCP (svg_diagram)</text>
<rect x="230" y="50" width="180" height="60" fill="none" stroke="currentColor" stroke-width="2" />
<text x="320" y="86" text-anchor="middle" fill="currentColor">Gripper body</text>
<rect x="250" y="110" width="24" height="100" fill="none" stroke="currentColor" stroke-width="2" />
<rect x="366" y="110" width="24" height="100" fill="none" stroke="currentColor" stroke-width="2" />
<text x="238" y="130" text-anchor="end" fill="currentColor">Finger</text>
<text x="402" y="130" text-anchor="start" fill="currentColor">Finger</text>
<rect x="290" y="150" width="60" height="60" fill="none" stroke="currentColor" stroke-width="2" />
<line x1="312" y1="172" x2="328" y2="172" stroke="currentColor" stroke-width="2" />
<line x1="320" y1="164" x2="320" y2="180" stroke="currentColor" stroke-width="2" />
<text x="320" y="200" text-anchor="middle" fill="currentColor" font-size="12">TCP (pad center)</text>
<line x1="274" y1="236" x2="366" y2="236" stroke="currentColor" stroke-width="2" />
<line x1="274" y1="228" x2="274" y2="244" stroke="currentColor" stroke-width="2" />
<line x1="366" y1="228" x2="366" y2="244" stroke="currentColor" stroke-width="2" />
<text x="320" y="258" text-anchor="middle" fill="currentColor">Open width (w_open = w + 2c)</text>
<line x1="290" y1="274" x2="350" y2="274" stroke="currentColor" stroke-width="2" />
<line x1="290" y1="266" x2="290" y2="282" stroke="currentColor" stroke-width="2" />
<line x1="350" y1="266" x2="350" y2="282" stroke="currentColor" stroke-width="2" />
<text x="320" y="298" text-anchor="middle" fill="currentColor">Grip width (w)</text>
<text x="282" y="224" text-anchor="middle" fill="currentColor" font-size="12">c</text>
<text x="358" y="224" text-anchor="middle" fill="currentColor" font-size="12">c</text>
<text x="320" y="320" text-anchor="middle" fill="currentColor" font-size="12">c = clearance per side. Fingers drawn open, part resting between them.</text>
</svg>

**TCP of a parallel gripper.** For a symmetric, self-centering parallel gripper, the TCP is on the gripper axis. Its offset from the flange along that axis is the sum of the adapter, gripper body, and finger lengths to the pad contact center:

$$t_z = h_{adapter} + h_{body} + h_{finger}, \qquad t_x = t_y = 0$$

**Non-centering grippers.** If one jaw is fixed and the other moves, the part rests against the fixed jaw. Its center then sits at $w/2$ from the fixed jaw, so it shifts with part size. Either teach pick poses per part size or place the TCP at the fixed jaw and apply a part-size offset in the program.

### Sizing the Grip Force

**Friction grip.** For a part of mass $m$ carried with acceleration $a$ (worst-case direction, added to gravity $g$), a friction coefficient $\mu$ between pad and part, $n$ friction contacts, and a safety factor $S$, the per-contact normal force must satisfy:

$$F_{req} = \frac{S\,m\,(g + a)}{\mu\,n}$$

- The factor $S$ covers uncertain friction, shock, and force loss. A value of 2 is a common starting point, and values of 4 or more are common for vertical or overhead handling [Unverified as a universal rule].
- Friction coefficients depend on materials, surface condition, oil, and dust. Use measured values where possible.
- For a form-fit grip the required clamping force can be far lower, because geometry carries the load. The fingers must still be strong enough for the part mass and acceleration.

**Pressure scaling (pneumatic grippers).** Gripper force is often rated at a reference pressure $p_{rated}$. Force scales roughly linearly with supply pressure:

$$F \approx F_{rated}\,\frac{p}{p_{rated}}$$

[Inference: valid over the datasheet pressure range. Use the manufacturer's force-versus-pressure and finger-length curves for final values.]

**Finger length derating.** Datasheets list reduced force or a maximum allowed finger length and overhang, because a longer finger puts a moment load on the guides. Use the gripper's published permitted load and moment limits.

**Vacuum grip.** The theoretical force from a cup of diameter $d$ at a vacuum level $\Delta p$ (below atmosphere) is $F = \Delta p \cdot \pi d^2/4$, derated by a factor $\eta$ for leakage and partial sealing:

$$F_{cup} = \eta\,\Delta p\,\frac{\pi d^2}{4}$$

The number of cups needed is $\lceil F_{need}/F_{cup} \rceil$, where $F_{need} = S\,m\,(g+a)$ for a direct lift along the cup axis, and $F_{need} = S\,m\,(g+a)/\mu$ when the load acts in shear across the cup surface and friction holds it.

**Electric grippers.** Force is set through current limiting, usually as a force percentage or a force value. Hold force may be configured separately from closing force. Whether the gripper can maintain force without power depends on the mechanism (self-locking designs exist) [Unverified: product dependent].

### Teaching Methods

| Method | How it works | Strengths | Limits |
| --- | --- | --- | --- |
| Direct entry from CAD or drawing | Compute $w$, $w_{open}$, finger offsets from part geometry | Fast, no part needed | Ignores tolerance, wear, and finger deflection |
| Manual jog with a master part | Jog fingers by pendant or software, record positions at open and grip | Uses the real part | Operator dependent |
| Auto-teach (close until stall) | Close at low force and speed until the stall or force threshold is reached | Repeatable, gives the true grip width | Needs position or stall feedback |
| Teach by hand-guiding | The fingers are moved by hand with the drive in a compliant mode, on products that offer it | Intuitive | Product dependent [Unverified] |
| Recipe-driven teaching | Store parameter sets per part type and load them from the program | Scales to many part types | Needs a recipe structure and validation |
| Vision-assisted | A camera measures part width or pose and adjusts open width or pick pose | Handles variation | Needs camera-to-robot calibration |

**Auto-teach safety.** Use a low closing force and low speed so the teaching close cannot deform or crush the part. Then verify the result with a normal grip at the production force.

### Setup Procedure

#### Step 1: Mechanical Installation and Check

1. Mount the gripper on the adapter plate and flange with the specified fasteners and torque, and fit the locating pins. A mounting that is not rigid or not square to the tool axis degrades TCP accuracy.
2. Fit the fingers or pads and check that both fingers are symmetric and of equal length on a centering gripper.
3. Check the free movement by hand where allowed, and listen for binding.
4. Route air hoses, vacuum lines, and cables with enough slack for all wrist motions, and secure them so they cannot snag.
5. Mount position sensors as the datasheet requires, and check their switching points.

#### Step 2: Signals and Communication

1. Wire power and signals. Verify polarity, logic type (PNP or NPN for discrete sensors), and voltage levels.
2. For pneumatic grippers, decide the valve type:
   - **Single-solenoid, spring return:** one signal. Position after air loss depends on the spring.
   - **Double-solenoid (5/2):** one signal each for open and close. It holds its last position after a power loss.
   - **5/3 center-closed or center-exhausted:** extra behavior on power loss. Pick the one that matches the safety requirement.
3. For electric grippers, configure the interface used (discrete I/O, IO-Link, Modbus, or an industrial Ethernet fieldbus) with the vendor's configuration files [Unverified: interface options differ per product].
4. Map each signal to a named controller input or output, and test every signal by forcing outputs and watching inputs.

#### Step 3: Gripper Parameters

1. Set the supply pressure (pneumatic) or the current and force limits (electric) to a low safe value first.
2. Set speeds and accelerations conservatively, then raise them after validation.
3. For pneumatic grippers, adjust the flow-control valves on each port to set closing and opening speed. Meter-out control (restricting exhaust air) generally gives smoother motion than meter-in [Inference: depends on the circuit].
4. For electric grippers, reference (home) the gripper. Then set soft limits so fingers cannot over-travel.
5. For vacuum grippers, set the vacuum switch threshold below the level needed to hold the heaviest part with margin, and set hysteresis so the signal does not chatter. Set the blow-off time long enough to release the part, and no longer.

#### Step 4: Teach the Gripper Positions

1. Place a master part (a real part at nominal size) in a known position.
2. Run auto-teach or jog the fingers to find the grip width $w$.
3. Calculate $w_{open}$ with a clearance that covers positioning and part tolerance.
4. Calculate the detection window $[w_{min}, w_{max}]$ from the taught width and the measurement tolerance $\tau$.
5. Repeat on parts at the tolerance extremes (smallest and largest) to confirm the window accepts good parts and rejects wrong ones.
6. Store the values in a recipe or parameter set.

#### Step 5: TCP and Payload

1. Define the TCP at the fingertip pad center and verify it with a reorientation test. A pointed fingertip or a calibration tip is useful here.
2. Create payload sets for each state: gripper only (with fingers), and gripper plus each part type.
3. Combine components by mass-weighted averaging. For components $k$ with mass $m_k$ and COG $c_k$ in the same frame:

$$m = \sum_k m_k, \qquad c = \frac{1}{m}\sum_k m_k\,c_k$$

4. Remember to update the payload and TCP after any change of fingers, pads, or adapter.

#### Step 6: Teach the Robot Poses

1. **Approach pose:** open gripper, above the part, along the grip approach axis, with enough clearance to avoid collision with the part and its surroundings.
2. **Pick pose:** the TCP centered on the part's grip features, fingers straddling the part, with the correct finger depth.
3. **Retreat pose:** straight back along the approach axis after grip confirmation.
4. Teach the place poses the same way. Use offsets from a single taught pose where possible, so pallet or tray positions can be calculated.
5. Move along the approach axis with a linear motion near the part so the fingers enter without a sweep.

#### Step 7: Program the Grip Sequence

A robust grip sequence includes confirmation, a timeout, and an error branch:

```mermaid
flowchart TD
    A["Move to approach pose, gripper open"] --> B["Linear move to pick pose"]
    B --> C["Close gripper with grip speed and force"]
    C --> D{"Grip confirmed within timeout?"}
    D -- "No" --> E["Open gripper, retreat, raise grip error"]
    D -- "Yes" --> F{"Width inside detection window?"}
    F -- "No" --> E
    F -- "Yes" --> G["Switch payload to loaded set"]
    G --> H["Linear retreat along approach axis"]
    H --> I["Move to place approach pose"]
    I --> J["Linear move to place pose"]
    J --> K["Open gripper"]
    K --> L{"Release confirmed within timeout?"}
    L -- "No" --> M["Raise release error"]
    L -- "Yes" --> N["Switch payload to empty set and retreat"]
```

Programming guidelines:

- Wait for the sensor confirmation, not just a fixed delay. A fixed delay is a fallback and must be longer than the worst-case closing time.
- Switch the payload only when the part is held securely and the arm is not accelerating hard, so the controller's collision detection does not see a torque step. Some controllers apply a new payload at the next motion statement and others immediately [Unverified: controller dependent].
- Add a brief dwell after closing when the gripper needs time to build force, before accelerating.
- Check "part still held" during transport for critical processes (width window or vacuum level), and stop safely on loss.
- After release, confirm the open state before the robot retreats.

### Part Recipes

A recipe stores everything that depends on the part, so changeover is a data change and not a reteach. Example:

```json
{
  "recipe_id": "PART_A42",
  "gripper_id": "GRP_01",
  "mode": "force_fit_parallel",
  "open_width_mm": 48.0,
  "grip_width_mm": 42.0,
  "detect_window_mm": [41.5, 42.5],
  "approach_speed_mm_s": 100,
  "grip_speed_mm_s": 30,
  "grip_force_n": 100,
  "grip_timeout_ms": 500,
  "release_width_mm": 48.0,
  "payload_set": 2,
  "fingertip_id": "PAD_RUBBER_01"
}
```

Include a version or date, and record which fingertips and gripper were used, so a recipe is not applied to different hardware by mistake.

### Implementation

**Parameter calculators, auto-teach logic, and grasp classification (Python)**

```python
import math

G = 9.81  # m/s^2

def friction_grip_force(mass, accel, mu, n_contacts=2, safety=2.0, g=G):
    """Per-contact normal force (N) for a friction (force-fit) grip."""
    return safety * mass * (g + accel) / (mu * n_contacts)

def pressure_scaled_force(f_rated, p_rated_bar, p_bar):
    """Approximate force at a different supply pressure (linear scaling)."""
    return f_rated * p_bar / p_rated_bar

def vacuum_cup_force(vacuum_kpa, diameter_mm, derating=0.8):
    """Usable holding force (N) of one cup at a vacuum level below atmosphere."""
    area = math.pi * (diameter_mm / 1000.0 / 2.0) ** 2
    return derating * vacuum_kpa * 1000.0 * area

def cups_required(mass, accel, vacuum_kpa, diameter_mm,
                  mu=None, safety=2.0, derating=0.8, g=G):
    """Number of cups; pass mu when the load acts in shear across the cups."""
    need = safety * mass * (g + accel)
    if mu is not None:
        need /= mu
    per_cup = vacuum_cup_force(vacuum_kpa, diameter_mm, derating)
    return math.ceil(need / per_cup), need, per_cup

def move_time(s, v, a):
    """Trapezoidal (or triangular) profile travel time. Units: mm, mm/s, mm/s^2."""
    if s >= v * v / a:
        return s / v + v / a
    return 2.0 * math.sqrt(s / a)

def combine_z(parts):
    """Combine (mass, z_cog) pairs along the tool axis; returns (mass, z_cog)."""
    m = sum(p[0] for p in parts)
    return m, sum(p[0] * p[1] for p in parts) / m

class SimulatedGripper:
    """Stand-in for a real driver. Width is the finger-to-finger distance in mm."""
    def __init__(self, stroke_mm, part_width_mm=None):
        self.stroke = stroke_mm
        self.part = part_width_mm
        self.pos = stroke_mm

    def move_until_stall(self, target_mm, speed_mm_s, force_n):
        if self.part is not None and self.part > target_mm:
            self.pos = self.part
            return self.pos, True
        self.pos = target_mm
        return self.pos, False

def teach_part_width(gripper, close_target=0.0, speed=10.0, force=5.0,
                     clearance=3.0, tol=0.5):
    """Close at low speed and force until stall, then derive the stored parameters."""
    pos, stalled = gripper.move_until_stall(close_target, speed, force)
    if not stalled:
        raise RuntimeError("No part detected during auto-teach")
    return {
        "grip_width": pos,
        "open_width": pos + 2.0 * clearance,
        "detect_min": pos - tol,
        "detect_max": pos + tol,
    }

def classify_grasp(pos, w_min, w_max, fully_closed=0.0, eps=0.3):
    """Evaluate the finger position after a grip command."""
    if pos <= fully_closed + eps:
        return "NO_PART"
    if w_min <= pos <= w_max:
        return "PART_OK"
    return "WRONG_SIZE_OR_MISGRASP"
```

### Worked Example

**Example**

A 2.0 kg part (42 mm wide) is handled with a two-finger parallel gripper (80 mm stroke) at up to 5 m/s² acceleration. The pad friction coefficient is 0.3 and the safety factor is 2. The same part is also considered for vacuum handling with 40 mm cups at 60 kPa vacuum, a surface friction coefficient of 0.5 for the shear case, and a derating factor of 0.8. The gripper weighs 1.2 kg with its COG 0.05 m from the flange along the tool axis, and the part COG is 0.12 m from the flange.

```python
print(round(friction_grip_force(2.0, 5.0, 0.3, 2, 2.0), 2))

n, need, per = cups_required(2.0, 5.0, 60.0, 40.0, mu=0.5, safety=2.0, derating=0.8)
print((n, round(need, 2), round(per, 2)))

g = SimulatedGripper(stroke_mm=80.0, part_width_mm=42.0)
recipe = teach_part_width(g, clearance=3.0, tol=0.5)
print(recipe)

w_min, w_max = recipe["detect_min"], recipe["detect_max"]
print(classify_grasp(0.1, w_min, w_max),
      classify_grasp(42.2, w_min, w_max),
      classify_grasp(55.0, w_min, w_max))

m, cz = combine_z([(1.2, 0.05), (2.0, 0.12)])
print(round(m, 3), round(cz, 5))

print(round(move_time(80, 100, 1000), 3), round(move_time(16, 100, 1000), 3))
```

**Output**

Up to print formatting:

```plaintext
98.73
(2, 118.48, 60.32)
{'grip_width': 42.0, 'open_width': 48.0, 'detect_min': 41.5, 'detect_max': 42.5}
NO_PART PART_OK WRONG_SIZE_OR_MISGRASP
3.2 0.09375
0.9 0.26
```

**Interpretation**

- Hand check of the friction grip: $F_{req} = \dfrac{2 \times 2.0 \times (9.81 + 5.0)}{0.3 \times 2} = \dfrac{59.24}{0.6} \approx 98.73$ N per finger. A gripper rated at least 100 N per finger at the working pressure and finger length (or a rated total clamping force of about 200 N) is a reasonable choice, subject to the datasheet's force and moment limits.
- Each 40 mm cup gives about $0.8 \times 60\,000 \times 1.2566\times10^{-3} \approx 60.32$ N. In shear the part needs $118.48$ N of normal force, so two cups are required. A single cup would only suffice for a direct vertical lift at about 59.24 N, which is marginal against its 60.32 N capability.
- The auto-teach returns a 42.0 mm grip width. With 3 mm clearance per side the open width is 48.0 mm, so the fingers travel only 6 mm in width to close, instead of the 80 mm stroke.
- The detection window of 41.5 to 42.5 mm correctly separates a missed grasp (0.1 mm), a good grasp (42.2 mm), and a wrong or off-center grasp (55.0 mm).
- The combined payload is 3.2 kg with its COG 0.09375 m from the flange, which should be entered as the loaded payload set. Using the gripper-only payload while carrying the part would under-compensate the wrist.
- Reducing the finger travel from 80 mm to 16 mm cuts the move time from 0.9 s to 0.26 s in this illustration.

### Commissioning Tests

| Test | Method | What it shows |
| --- | --- | --- |
| Signal check | Force each output, observe each input | Wiring, polarity, and mapping errors |
| Stroke and homing | Command open and closed positions, read back position | Zero reference and soft limit correctness |
| Force verification | Close on a force gauge or load cell at several settings | Actual clamping force against the setting |
| Detection window test | Grip parts at tolerance limits and a wrong part | Window accepts good and rejects bad |
| Slip test | Run the real motion profile at full speed with the real part (and with a safe catch below) | Margin against slip and drop |
| Repeatability | Cycle 100 or more grips and log the grip width | Position repeatability and drift |
| Power or air loss test | Remove air or power safely with the part held and the arm stationary and supported | Behavior on failure, drop or hold |
| Vacuum leak and response | Measure vacuum rise time and hold decay | Cup condition, leakage, and blow-off timing |
| Release test | Verify the part leaves the fingers or cups cleanly | Sticking, residual vacuum, static or magnetic effects |
| Payload and collision test | Run the full cycle with loaded payload and collision detection on | False stops from payload or switching timing |

Run the force verification and drop-safety tests with the area guarded, and keep body parts out of the finger path.

### Safety Considerations

- **Pinch and crush hazard:** gripper fingers can exert forces that injure hands. Guarding, force and speed limitation, and a proper risk assessment are needed. For collaborative operation, contact force and pressure limits in ISO/TS 15066 are commonly used references, and the robot and gripper standards ISO 10218-1 and ISO 10218-2 apply to industrial robot systems. Confirm the applicable editions [Unverified: edition and applicability depend on the application and region].
- **Loss of air, vacuum, or power:** a gripper that opens on supply loss can drop the part. Choose spring-assisted, self-locking, or check-valve-protected designs where a drop is hazardous. For vacuum, use a reservoir or check valve and a vacuum monitor for the same reason.
- **Overhead and vertical handling:** use a higher safety factor and a mechanically locking grip principle where possible.
- **Part-presence interlocks:** do not start a transport move unless the grip is confirmed.
- **Stored energy:** pneumatic systems retain pressure after shutdown. Follow lockout and depressurization procedures before servicing fingers.
- **Cobot grippers:** finger force and speed must keep within the limits set in the risk assessment. Re-evaluate whenever the fingertip shape or part changes.

### Common Pitfalls

| Symptom | Likely cause | Fix |
| --- | --- | --- |
| Part slips during fast moves | Force too low for acceleration, pad wear, oily surface | Recalculate with the actual $\mu$ and acceleration, replace pads, reduce acceleration |
| Part dented or crushed | Force too high or closing too fast | Lower force, add a slow final approach, use compliant pads |
| Grip works at one pick spot but misses at another | Insufficient clearance or TCP/pick pose error | Increase clearance $c$, re-verify TCP and pick pose |
| False "no part" alarms | Detection window too tight or the sensor threshold at noise level | Widen $\tau$ slightly, check sensor mounting and filtering |
| Gripper stops short of the open position | Soft limit, homing error, or obstruction | Re-home, check limits and finger interference |
| Different closing and opening speeds | Unequal flow-control settings | Adjust per port |
| Robot protective stop right after the grasp | Payload switch late or wrong values | Switch at the correct program point and re-check payload data |
| Vacuum part drops in transit | Low vacuum margin, worn cup, porous surface | Add cups, replace cups, raise vacuum, reduce acceleration |
| Part sticks after release | Residual vacuum, static, or magnetization | Longer or stronger blow-off, demagnetize pulse |
| Pick offset varies with part size | Non-centering gripper | Teach per size or apply part-size compensation |
| Wrong values after a fingertip change | TCP and payload not updated | Update tool and payload data and rerun the validation |

### Maintenance and Re-teaching

- Re-teach or re-verify the gripper after fingertip changes, collisions, or gripper replacement.
- Check pads and cups for wear on a schedule. Worn pads reduce friction and can change the effective grip width.
- Check pneumatic supply pressure, filters, and leaks periodically, and keep air quality within the manufacturer's requirement [Unverified: requirement is product specific].
- For electric grippers, monitor motor current and stall trends, since a rising current for the same motion can indicate wear or contamination [Inference].
- Back up all gripper parameters, recipes, and controller data, and record the date and the person who made changes.

### Best Practices

- Start with CAD values and a safe, low-force setup, then refine with the real part.
- Prefer sensor-confirmed grip and release over fixed delays, and always add timeouts and error branches.
- Choose the open width close to the part width plus realistic clearance, to save cycle time without risking collisions.
- Use auto-teach with a low force and speed, and always validate at the production force.
- Size the force from mass, acceleration, friction, and a safety factor, and then verify with a force measurement.
- Create payload sets for every load state, and switch them at defined program points.
- Store part-dependent data in recipes with a version and the hardware identifiers.
- Test the failure cases (air loss, power loss, wrong part, missed part) before production.
- Keep fingertips, adapter, and TCP data under change control, so a hardware change triggers a re-validation.

**Key Points**

- Gripper setup covers the mechanical layer, signals, gripper parameters, and robot-side data (TCP, payload, poses).
- Taught values are the open width, grip width, and detection window. The open width is the part width plus clearance on each side.
- Grip force follows $F_{req} = \dfrac{S\,m\,(g + a)}{\mu\,n}$ for a friction grip and must be checked against the datasheet force, finger length, and moment limits.
- Auto-teach (closing until stall at low force and speed) gives the real grip width, and a detection window around it classifies each grasp.
- Gripper plus part payload must be entered as separate payload sets and switched at the right moment.
- Safe operation depends on sensor confirmation, timeouts, behavior on supply loss, and a validated risk assessment.

**Conclusion**

A reliable gripper setup combines correct hardware, verified signals, and force and speed values sized from the real load. Its taught positions come from the actual part, and its robot-side TCP and payload data match the real tool. Storing the results as versioned recipes and validating them with slip, repeatability, and failure tests turns the gripper into a predictable part of the process. Re-teaching after any hardware or part change keeps that reliability over time.

**Related Topics**

- TCP calibration methods and tool frame verification
- Payload and center of gravity identification
- Fingertip and pad design, material, and friction
- Pneumatic circuit design for grippers (valves, flow control, fail-safe states)
- Vacuum system design (ejectors, cup selection, leak monitoring)
- IO-Link and fieldbus integration for end-effectors
- Tool changer setup and signal handoff
- Vision-guided picking and grasp pose calibration
- Collaborative gripper risk assessment and force limitation