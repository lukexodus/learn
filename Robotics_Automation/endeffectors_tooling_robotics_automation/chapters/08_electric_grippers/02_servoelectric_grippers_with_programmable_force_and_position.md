## Servo-Electric Grippers with Programmable Force and Position


### Overview

A **servo-electric gripper** is an end-effector in which a servo motor (a motor operated in closed loop with position feedback and a current-controlled drive) moves the jaws through a transmission. Unlike a pneumatic gripper, whose stroke ends are fixed by mechanical stops and whose force is set by pressure, a servo-electric gripper treats **jaw position, jaw speed, and grip force as software parameters**. The controller can command any jaw position within the stroke, choose the closing speed, and limit the grip force, and it can change these values from one part to the next without hardware changes.

This capability supports several capabilities that fixed-stroke grippers cannot offer easily:

- **Mixed-part handling:** one gripper picks parts of different sizes, with a stored recipe per part type.
- **Delicate handling:** low force and low speed for fragile or deformable parts.
- **Part-size verification:** the stall position reveals the part dimension and identifies wrong or missing parts.
- **Force-controlled processes:** press-fit assistance, gentle release, and compliant insertion.
- **Reduced cycle time:** the jaws open only as far as the part needs, so the approach stroke is short.
- **Data collection:** position, current, and temperature trends support quality control and predictive maintenance.

**Key Points**

- Grip force is controlled **indirectly** through motor current (torque), so the accuracy of the force depends on the transmission efficiency, friction, temperature, and calibration, unless a dedicated force sensor is used.
- Position accuracy at the fingertip depends on encoder resolution, transmission backlash, and finger and structure compliance, not on the encoder alone.
- Programmable parameters need validation against the real part, because the electrical command and the mechanical result differ.
- Ratings and behavior vary by manufacturer and model; the values in this document are illustrative.

```mermaid
flowchart TD
    A[Servo-electric gripper] --> B[Programmable parameters]
    A --> C[Control architecture]
    A --> D[Feedback sensing]
    A --> E[Integration]
    B --> B1[Target position]
    B --> B2[Speed and acceleration]
    B --> B3[Grip force limit]
    B --> B4[Hold behavior and timeouts]
    C --> C1[Current / torque loop]
    C --> C2[Velocity loop]
    C --> C3[Position loop]
    C --> C4[Force-limited grip mode]
    D --> D1[Motor encoder]
    D --> D2[Current sensing]
    D --> D3[Optional force sensor]
    D --> D4[Temperature sensing]
    E --> E1[Fieldbus / IO-Link / digital I/O]
    E --> E2[Robot controller URCaps or plug-ins]
    E --> E3[Recipe management]
```

---

### System Architecture

A servo-electric gripper is a small mechatronic system. The main blocks are:

| Block | Function | Notes |
| --- | --- | --- |
| Servo motor (commonly brushless DC or PMSM; some small units use coreless DC or closed-loop stepper) | Produces torque proportional to current | Continuous and peak torque ratings limit force and duty cycle |
| Transmission (screw, rack and pinion, wedge, cam, belt, or linkage) | Converts rotation to jaw motion and multiplies force | Determines stroke, speed, efficiency, and self-locking |
| Position encoder (incremental or absolute) | Measures rotor angle | Absolute encoders avoid a homing move after power-up |
| Drive electronics (integrated in the gripper body or external) | Regulates current, speed, and position | Integrated designs reduce cabling |
| Controller and interface | Accepts commands and returns status | Digital I/O, fieldbus (for example EtherCAT, PROFINET, EtherNet/IP, Modbus), IO-Link, or robot-specific tool interfaces |
| Brake or self-locking element (optional) | Retains force without power | Depends on model |
| Jaw guides and fingers | Carry the load to the part | Finger mass and length affect dynamics |

Most industrial units integrate the drive and controller in the gripper body, exposing a simple command set (move to position, grip with force, release) to the robot or PLC.

---

### Programmable Parameters

#### Core Parameter Set

| Parameter | Meaning | Typical Effect |
| --- | --- | --- |
| Target position (or width) | Desired jaw opening | Sets the approach and release width |
| Speed | Jaw velocity during free motion | Affects cycle time and impact at part contact |
| Acceleration and deceleration | Ramp rates | Affects vibration, part slip, and motor current peaks |
| Grip force (or current limit) | Maximum force applied after contact | Sets holding force and part deformation risk |
| Grip position window | Expected stall range for a valid part | Enables part-presence and size checks |
| Grip direction | External (closing on the part) or internal (expanding inside a bore) | Selects the motion sense at contact |
| Hold mode | Force-held, position-held, or reduced hold force | Affects heat and part stress |
| Timeout | Maximum time allowed to reach the target or stall | Detects jams and missing parts |
| Release distance | Jaw opening after release | Sets clearance for retraction |

Names and available options differ among manufacturers.

#### Recipes

A **recipe** (or program set) stores a parameter group for one part type. The robot or PLC selects the recipe by number or name, so a changeover becomes a data change:

```plaintext
Recipe 01: Cap, 24 mm      position 26 mm, speed 80 mm/s, force 15 N, window 23.5 to 24.5 mm
Recipe 02: Housing, 60 mm  position 64 mm, speed 50 mm/s, force 60 N, window 59.0 to 61.0 mm
Recipe 03: Foam pad        position 40 mm, speed 20 mm/s, force  4 N, window 35 to 41 mm
```

Values are illustrative.

---

### Control Architecture

#### Cascaded Control Loops

Servo drives use nested loops, with the innermost being the fastest:

1. **Current (torque) loop:** regulates motor current $I$, hence torque $T = K_t I$, at a rate of several kHz in many drives.
2. **Velocity loop:** regulates speed from encoder feedback.
3. **Position loop:** regulates jaw position.

Grip force control is implemented by limiting or commanding the current loop after contact.

#### Proportional-Integral-Derivative Structure

A position loop with a PID structure produces a velocity or torque command from position error $e(t) = x_{ref} - x$:

$$u(t) = K_p\, e(t) + K_i \int e(t)\, dt + K_d \frac{de(t)}{dt}$$

In gripper drives, the manufacturer usually tunes these gains internally. Custom tuning is uncommon, but understanding the trade-offs helps explain behavior:

- High $K_p$ gives stiff, fast response but can cause overshoot and chatter with backlash.
- Integral action removes steady-state error but can wind up during a stall, so drives include **anti-windup** limits.
- Derivative action damps motion but amplifies encoder noise.

#### Modes of Operation

| Mode | Description | Typical Use |
| --- | --- | --- |
| Position mode | Moves to a target width with speed and acceleration limits | Approach, release, repositioning |
| Force-limited grip mode | Moves until contact, then applies commanded force (current limit) | Standard part gripping |
| Torque (force) control mode | Directly commands current or force | Force-controlled processes, compliant handling |
| Velocity mode | Commands jaw speed | Special motions, calibration |
| Homing / referencing | Finds a reference position using a hard stop, index pulse, or absolute encoder | Start-up |

#### Contact Transition

The critical event is the transition from free motion to contact. A well-designed sequence has three phases:

1. **Approach:** position-controlled move at a chosen speed to a position just short of the expected part surface.
2. **Contact:** reduced speed until contact is detected (position stops advancing while current rises).
3. **Grip:** current is limited to the value corresponding to the desired force, which then holds.

```mermaid
sequenceDiagram
    participant R as Robot / PLC
    participant G as Gripper controller
    participant M as Motor and mechanism
    participant P as Part
    R->>G: Select recipe, command GRIP
    G->>M: Position move to approach width at speed v1
    M-->>G: Encoder feedback: position reached
    G->>M: Close at contact speed v2 with current limit I_max
    M->>P: Fingers contact part
    M-->>G: Speed near zero, current at limit (stall)
    G->>G: Check stall position against window
    alt Position inside window
        G-->>R: GRIPPED, position, current
    else Reached closed limit
        G-->>R: NO PART
    else Outside window
        G-->>R: WRONG SIZE
    end
    R->>G: Command RELEASE
    G->>M: Move to release width
    G-->>R: RELEASED
```

---

### Force Programming

#### Force from Motor Current

For a transmission with effective lead $L$ (linear travel per motor revolution, including any reduction), efficiency $\eta$, and motor torque constant $K_t$:

$$F_{grip} = \frac{2\pi\, \eta\, K_t\, I}{L}$$

Rearranged to give the current limit for a requested grip force $F_{set}$:

$$I_{limit} = \frac{F_{set}\, L}{2\pi\, \eta\, K_t}$$

**Example**

A gripper has $K_t = 0.04\ \text{N·m/A}$, effective lead $L = 3\ \text{mm}$ per motor revolution after reduction, and efficiency $\eta = 0.8$. The requested grip force is $F_{set} = 40\ \text{N}$:

$$I_{limit} = \frac{40 \cdot 0.003}{2\pi \cdot 0.8 \cdot 0.04} = \frac{0.12}{0.2011} \approx 0.60\ \text{A}$$

**Output**

A current limit of about 0.60 A corresponds to 40 N under these assumptions. Friction and efficiency variations mean that the actual force can differ; manufacturers usually publish a force-versus-setting characteristic that the controller uses internally, and a calibration step against a force gauge is advisable for critical processes.

#### Force Resolution and Accuracy

Force is often programmable as a percentage of the rated grip force, or in newtons in fixed steps. Accuracy depends on:

- Torque constant variation with temperature (magnet strength falls as the motor heats).
- Friction changes with temperature, lubrication age, and jaw position.
- Backlash and stiction (breakaway friction) at the moment of contact.
- Current measurement accuracy and resolution.
- Jaw position along the stroke (for lever, wedge, or toggle mechanisms the multiplication varies).

**Key Points**

- Treat programmed force as a **setpoint**, and measure actual force with a calibrated force gauge or a load cell fixture during commissioning.
- For tight force tolerance, add a **fingertip force sensor** or choose a gripper with integrated force sensing and closed-loop force control.
- Force repeatability between cycles is usually better than absolute force accuracy.

#### Force Over the Stroke

Some grippers deliver constant force across the stroke (screw and rack designs), whereas others show force that varies with jaw position (wedge, cam, toggle). The datasheet gives a force-versus-position curve or specifies the force at a reference position; use the curve at the actual grip position.

#### Required Grip Force

To hold a part of mass $m$ under gravity and acceleration $a$ with friction coefficient $\mu$ at $n$ contact surfaces and safety factor $SF$:

$$F_{req} = \frac{m\,(g + a)\, SF}{\mu\, n}$$

**Example**

A 1.2 kg part, $\mu = 0.3$ on $n = 2$ surfaces, robot acceleration $a = 8\ \text{m/s}^2$, $SF = 2$:

$$F_{req} = \frac{1.2 \cdot (9.81 + 8) \cdot 2}{0.3 \cdot 2} = \frac{42.7}{0.6} \approx 71\ \text{N}$$

**Output**

About 71 N of total fingertip clamping force is needed. Here $F_{req}$ is the force each fingertip presses against the part; the gripper's rated force is normally specified per the manufacturer's definition (per jaw or total), so confirm the definition on the datasheet. The programmed force would be set at or slightly above this value, and never above the part's tolerance to deformation.

---

### Position Programming

#### Position Resolution and Repeatability

| Quantity | Meaning | Typical Limiting Factor |
| --- | --- | --- |
| Encoder resolution | Smallest measurable motor rotation | Encoder counts per revolution and interpolation |
| Jaw position resolution | Smallest jaw movement the controller can represent | Encoder resolution divided by the transmission ratio |
| Repeatability | Variation when returning to the same target under the same conditions | Backlash, friction, control tuning, and finger deflection |
| Accuracy | Difference between commanded and actual position | Calibration, thermal expansion, mechanism tolerances |

Jaw position resolution for an encoder with $N_{enc}$ counts per motor revolution and lead $L$:

$$\Delta x = \frac{L}{N_{enc}}$$

**Example**

An encoder with 4096 counts per revolution and a lead of 3 mm:

$$\Delta x = \frac{3}{4096} \approx 0.00073\ \text{mm}$$

**Output**

The theoretical resolution is below 1 µm, but practical fingertip repeatability is typically much coarser, because backlash, jaw guide clearance, and finger deflection dominate. [Inference] Repeatability of a few hundredths of a millimeter is common on industrial units, but the specific value depends on the model and should be taken from the datasheet.

#### Finger Compliance

Fingers and jaws deflect under load. A finger of length $\ell$ approximated as a cantilever with a force $F$ at its tip deflects by:

$$\delta = \frac{F\, \ell^3}{3\, E I}$$

where $E$ is the modulus of elasticity and $I$ the second moment of area. The deflection is not seen by the motor encoder, so the position reported by the gripper is the *jaw base* position, not the fingertip position under load.

**Example**

An aluminum finger with $E = 70\ \text{GPa}$, length $\ell = 80\ \text{mm}$, a rectangular section $10 \times 6\ \text{mm}$ (bending about the 6 mm dimension: $I = \frac{b h^3}{12} = \frac{10 \cdot 6^3}{12} = 180\ \text{mm}^4$), and a tip force $F = 40\ \text{N}$:

$$\delta = \frac{40 \cdot 80^3}{3 \cdot 70000 \cdot 180} = \frac{2.048 \times 10^{7}}{3.78 \times 10^{7}} \approx 0.54\ \text{mm}$$

**Output**

Deflection of about 0.54 mm at the fingertip, which is large compared with encoder resolution. Use stiff, short fingers, or compensate the part-size measurement for finger deflection at the programmed force.

#### Position-Based Part Detection

The controller compares the stall position with the recipe window:

| Stall Position | Interpretation |
| --- | --- |
| Within window | Part gripped, size in tolerance |
| Below window (jaws nearly closed) | No part, or part too small |
| Above window | Part too large, wrong part, or misaligned part |
| Timeout without stall | Jam, low current limit, or mechanical fault |

The window should account for measurement uncertainty (backlash, deflection, and thermal effects) in addition to the part tolerance.

---

### Speed, Acceleration, and Cycle Time

A trapezoidal motion profile with acceleration $a_j$, maximum speed $v_{max}$, and stroke $s$ has a move time:

$$t_{move} = \frac{s}{v_{max}} + \frac{v_{max}}{a_j} \qquad \text{(when } s \ge v_{max}^2 / a_j \text{)}$$

For a shorter stroke where the maximum speed is not reached (triangular profile):

$$t_{move} = 2\sqrt{\frac{s}{a_j}}$$

**Example**

Stroke of $s = 20\ \text{mm}$ per jaw, $v_{max} = 100\ \text{mm/s}$, $a_j = 1000\ \text{mm/s}^2$. The check $v_{max}^2/a_j = 10\ \text{mm}$, which is less than 20 mm, so the trapezoidal formula applies:

$$t_{move} = \frac{20}{100} + \frac{100}{1000} = 0.20 + 0.10 = 0.30\ \text{s}$$

**Output**

About 0.30 s for the move. Reducing the approach stroke to 6 mm (by opening only as far as needed) uses the triangular profile: $t_{move} = 2\sqrt{6/1000} \approx 0.155\ \text{s}$, saving nearly half of the time. This is one of the practical advantages of programmable stroke.

#### Contact Speed and Impact

The contact speed affects impact force and part damage. Kinetic energy at contact for effective moving mass $m_{eff}$:

$$E_k = \tfrac{1}{2}\, m_{eff}\, v_c^2$$

Choose a low contact speed (a few mm/s to tens of mm/s, depending on the part) for fragile parts, with a fast approach to just before contact. Speed and force are independent parameters in a servo gripper, unlike pneumatic grippers where both depend on pressure and flow.

---

### Holding Force, Power Loss, and Thermal Behavior

#### Holding Methods

| Method | Behavior | Consideration |
| --- | --- | --- |
| Continuous holding current | Motor keeps torque to hold force | Produces $I^2 R$ heat; force is lost on power failure |
| Reduced hold force | Force drops to a lower value after gripping | Saves heat; verify that the reduced force still exceeds the requirement |
| Self-locking transmission | Mechanism retains force without power | Lower efficiency; retained force is geometry and friction dependent |
| Spring-applied brake | Brake engages on power loss | Adds fail-safe retention; requires brake release power |
| Mechanical latch or detent | Positive lock | Needs a release mechanism |

Power-off retention must be verified as a certified value from the manufacturer, and the safe state (hold or release) chosen from a risk assessment.

#### Thermal Limit

Copper loss in the winding during holding:

$$P_{cu} = I^2 R$$

The winding temperature rise for thermal resistance $R_{th}$:

$$\Delta T = P_{cu}\, R_{th}$$

For a duty cycle, use the RMS current:

$$I_{rms} = \sqrt{\frac{\sum I_k^2\, t_k}{t_p}}$$

which should stay below the motor's continuous rating.

**Example**

A cycle of 4 s: 0.3 s at 3 A (accelerate and grip), 3.2 s at 1.2 A (hold during transfer), 0.5 s at 0.3 A (idle):

$$I_{rms} = \sqrt{\frac{3^2 \cdot 0.3 + 1.2^2 \cdot 3.2 + 0.3^2 \cdot 0.5}{4}} = \sqrt{\frac{2.7 + 4.608 + 0.045}{4}} = \sqrt{1.838} \approx 1.36\ \text{A}$$

**Output**

The RMS current is about 1.36 A. Comparing against a continuous rating of, say, 1.5 A leaves little margin at elevated ambient temperature, and reducing the hold current is the most effective lever, because holding current dominates this cycle. Many grippers monitor internal temperature and reduce force or fault out when a limit is exceeded, so a design that runs near the limit can experience derating.

---

### Sensing and Feedback

#### Integrated Feedback Signals

| Signal | Source | Use |
| --- | --- | --- |
| Jaw position | Motor encoder mapped through the transmission | Position control, size measurement |
| Motor current | Drive current sensing | Force estimation, stall detection |
| Speed | Derived from encoder | Contact detection, diagnostics |
| Temperature | Winding or housing sensor | Thermal protection and derating |
| Status flags | Drive logic | Gripped, released, moving, fault |
| Supply voltage | Drive input | Brownout detection |

#### Optional Sensors

- **Fingertip force or tactile sensors** measure force at the contact instead of inferring it from current, improving accuracy for delicate parts.
- **Jaw-side linear encoders** measure actual jaw position, removing the effect of backlash between motor and jaw.
- **Part-presence sensors** at the pickup and place locations provide an independent confirmation.

#### Slip Detection

If the part begins to slip, the jaw position changes slightly or current spikes. Some controllers monitor position drift during hold and can re-apply force or flag a fault. Slip detection through position alone is limited by encoder-to-fingertip compliance, so use it as a supplementary indicator.

```python
def classify_grip(pos_mm, speed_mm_s, current_a, current_limit_a,
                  closed_limit_mm, win_min_mm, win_max_mm, moving_thresh=0.5):
    """Classify a closing move using position, speed, and current."""
    stalled = abs(speed_mm_s) < moving_thresh and current_a >= 0.9 * current_limit_a
    if not stalled:
        return "MOVING"
    if pos_mm <= closed_limit_mm + 0.2:
        return "NO_PART"
    if win_min_mm <= pos_mm <= win_max_mm:
        return "GRIPPED"
    return "WRONG_SIZE"


def slip_check(pos_history_mm, tol_mm=0.05):
    """Flag a slip if the jaw position drifts during a hold."""
    return (max(pos_history_mm) - min(pos_history_mm)) > tol_mm
```

---

### Interfaces and Integration

#### Command Interfaces

| Interface | Characteristics | Typical Use |
| --- | --- | --- |
| Digital I/O | Simple open/close and status signals; fixed preprogrammed positions | Basic tasks, legacy PLCs |
| IO-Link (IEC 61131-9) | Point-to-point digital link with parameter access, process data, and diagnostics | Small grippers, recipe selection, sensor-style integration |
| Fieldbus (EtherCAT, PROFINET, EtherNet/IP, Modbus TCP, CANopen, and others) | Full parameter, position, and status access | Flexible cells, real-time control |
| Robot tool flange communication | Power and data through the robot's tool connector | Collaborative robots, plug-and-play grippers |
| Vendor software plug-ins for robot controllers | Graphical programming of grip, release, and recipes | Fast setup without coding |

#### Typical Command Set

A vendor-independent command set usually includes:

- **Reference (home):** establish position reference if the encoder is incremental.
- **Move to position:** target position, speed, acceleration, force limit.
- **Grip:** direction, force, speed, and expected position window.
- **Release:** release distance and speed.
- **Status query:** position, force estimate, temperature, state flags, and error codes.
- **Parameter set and recipe select.**

```python
# Vendor-independent pseudo-API illustrating a pick with size check
def pick_part(gripper, recipe_id, robot):
    gripper.select_recipe(recipe_id)                 # position, speed, force, window
    gripper.move_to(gripper.recipe.approach_mm,
                    speed=gripper.recipe.speed_mm_s)
    robot.descend_to_part()
    result = gripper.grip(force_n=gripper.recipe.force_n,
                          window_mm=gripper.recipe.window_mm,
                          timeout_s=1.0)
    if result.state == "GRIPPED":
        robot.lift_and_transfer()
        return True
    elif result.state == "NO_PART":
        robot.raise_alarm("Part missing at pickup")
    elif result.state == "WRONG_SIZE":
        robot.raise_alarm(f"Wrong part width: {result.position_mm:.2f} mm")
    else:
        robot.raise_alarm("Grip timeout or gripper fault")
    return False
```

Function names are illustrative and do not correspond to a specific vendor library.

#### Power and Wiring

- The gripper usually needs a DC supply (commonly 24 V DC in industrial units; verify per model) with adequate peak current capacity, because peak current during acceleration and grip exceeds the average.
- Separate the logic supply from the motor supply where the design allows, so that an emergency stop can remove motor power while retaining communication.
- Use shielded, flex-rated cables on robot-mounted grippers, route them away from high-current lines, and provide strain relief at the gripper.

---

### Programming Strategies

#### Approach-Then-Grip Strategy

1. Open only as far as needed for the part plus clearance, not to full stroke.
2. Move at high speed to a position slightly above the expected contact.
3. Close at a reduced speed until contact.
4. Apply the programmed force.
5. Verify the stall position, then proceed.

#### Force Profiles

- **Constant force:** the standard approach for stable parts.
- **Two-stage force:** a higher force for the acceleration phase of the transfer and a lower force during a stationary hold, to limit heat and part stress.
- **Ramped force:** a gradual force increase at contact to avoid impact marks on soft surfaces.
- **Force reduction on release:** gentle release to avoid part ejection.

#### Handling Deformable and Fragile Parts

- Use low contact speed and low current limit.
- Choose soft or compliant fingertip pads to spread contact load.
- Use a position window rather than only a force limit, so that over-compression is caught.
- Validate part damage limits by test; a force that seems low can still deform thin-walled parts.

#### Internal (Expanding) Grip

Gripping inside a bore reverses the motion sense. The stall position corresponds to the bore diameter, and the force setting acts to expand the jaws against the bore wall. Verify the finger geometry so that the contact is at the intended location, and set a maximum expansion limit to prevent bore damage.

#### Changeover

With recipes, changeover between part types is a data selection. Include a check that the recipe matches the part on the line (for example, from a barcode or the robot program), so that a wrong recipe does not crush a part.

---

### Comparison with Other Gripper Types

| Aspect | Servo-Electric | Pneumatic | Basic (Non-Servo) Electric |
| --- | --- | --- | --- |
| Position control | Programmable across stroke | Fixed end positions (or limited multi-position) | Often two or few positions |
| Force control | Programmable (current) | Pressure-set, fixed at commissioning | Limited or fixed |
| Speed control | Programmable | Throttle-set | Limited |
| Part-size measurement | Yes (stall position) | Limited (discrete sensors) | Limited |
| Air supply | Not needed | Required | Not needed |
| Force density | Lower to moderate in a given size [Inference: varies widely by design] | High | Moderate |
| Holding force at power loss | Depends on transmission or brake | Depends on spring or lock design | Depends on design |
| Cost and complexity | Higher | Lower | Intermediate |
| Best suited to | Variable parts, delicate handling, data-rich cells | High-volume, fixed tasks | Simple electric automation |

---

### Example: Setting Up a Mixed-Part Gripper Cell

**Scenario**

A cell assembles electronics housings and handles three part types with widths of 24 mm, 42 mm, and 60 mm. The 24 mm part is plastic and fragile; the other two are metal. The robot moves at up to $6\ \text{m/s}^2$. The gripper must confirm the size of each part and reject the wrong ones. A power failure while carrying a part must not drop it.

**Step 1: Required force per part**

Assume $\mu = 0.35$, $n = 2$, $SF = 2$ and masses of 0.05 kg, 0.4 kg, and 1.0 kg:

$$F_{req} = \frac{m\,(9.81 + 6) \cdot 2}{0.35 \cdot 2} = 45.2\, m$$

| Part | Mass | $F_{req}$ (approx.) |
| --- | --- | --- |
| 24 mm plastic | 0.05 kg | 2.3 N |
| 42 mm metal | 0.4 kg | 18 N |
| 60 mm metal | 1.0 kg | 45 N |

**Step 2: Set recipes**

| Recipe | Approach width | Contact speed | Force | Position window |
| --- | --- | --- | --- | --- |
| 24 mm plastic | 27 mm | 10 mm/s | 4 N (low, to protect the part) | 23.6 to 24.4 mm |
| 42 mm metal | 46 mm | 30 mm/s | 25 N | 41.5 to 42.5 mm |
| 60 mm metal | 64 mm | 30 mm/s | 60 N | 59.0 to 61.0 mm |

Force values are set above $F_{req}$ with margin; for the plastic part, the check against deformation limits is done by test.

**Step 3: Holding strategy for power loss**

Choose a gripper whose transmission is self-locking or that includes a power-off brake, with a manufacturer-certified retained force above the largest $F_{req}$. Verify by test with the 1.0 kg part at the maximum robot deceleration with power removed.

**Step 4: Thermal check**

Holding times are long, so verify RMS current with the 60 N recipe; if the current is near the rating, use a reduced hold force or rely on the self-locking retention while transferring.

**Step 5: Validation**

Test with real parts, check the force with a calibrated gauge at each recipe, verify that the wrong-size and no-part cases trigger the correct faults, and run an endurance test while monitoring temperature and current.

**Output**

A three-recipe programmable configuration with size verification, low force for the fragile part, retained force on power loss from a self-locking or braked mechanism, and thermal validation. All values are illustrative; confirm against the manufacturer's datasheet and by testing.

---

### Conceptual Diagram

The raw SVG below illustrates the programmable stroke and force compared with a fixed-stroke gripper.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 340" width="820" height="340" font-family="Arial, sans-serif" font-size="12">
<title>Programmable Position and Force (svg_diagram)</title>
<rect x="0" y="0" width="820" height="340" fill="#ffffff" />
<text x="410" y="22" text-anchor="middle" font-size="15" font-weight="bold">Programmable Position and Force (svg_diagram)</text>

<g transform="translate(20,45)">
<text x="180" y="0" text-anchor="middle" font-weight="bold">Fixed-Stroke Gripper</text>
<rect x="20" y="20" width="320" height="30" fill="#cfd8dc" stroke="#37474f" />
<rect x="20" y="50" width="30" height="90" fill="#90caf9" stroke="#37474f" />
<rect x="310" y="50" width="30" height="90" fill="#90caf9" stroke="#37474f" />
<text x="180" y="100" text-anchor="middle">Always opens to full stroke</text>
<line x1="60" y1="160" x2="300" y2="160" stroke="#c62828" stroke-width="2" />
<text x="180" y="180" text-anchor="middle" fill="#c62828">Long approach for every part</text>
<text x="180" y="205" text-anchor="middle">Force set by air pressure</text>
</g>

<g transform="translate(440,45)">
<text x="180" y="0" text-anchor="middle" font-weight="bold">Servo-Electric Gripper</text>
<rect x="20" y="20" width="320" height="30" fill="#cfd8dc" stroke="#37474f" />
<rect x="120" y="50" width="30" height="90" fill="#90caf9" stroke="#37474f" />
<rect x="210" y="50" width="30" height="90" fill="#90caf9" stroke="#37474f" />
<rect x="150" y="80" width="60" height="40" fill="#ffe0b2" stroke="#37474f" />
<text x="180" y="105" text-anchor="middle">Part</text>
<line x1="150" y1="160" x2="210" y2="160" stroke="#2e7d32" stroke-width="2" />
<text x="180" y="180" text-anchor="middle" fill="#2e7d32">Short approach, opens only as needed</text>
<text x="180" y="205" text-anchor="middle">Force set by current limit (recipe)</text>
</g>

<text x="410" y="285" text-anchor="middle">Stall position identifies part size; the recipe selects width, speed, and force per part type</text>

<text x="410" y="305" text-anchor="middle">Programmed force is a setpoint: verify with a force gauge during commissioning</text>

</svg>

---

### Reliability, Maintenance, and Troubleshooting

#### Preventive Maintenance

- Lubricate guides, screws, and gears per the manufacturer's schedule and specified grease.
- Recalibrate or re-reference after any mechanical repair, finger change, or encoder work.
- Verify grip force periodically with a calibrated gauge, and trend the current needed for a standard motion.
- Check cable and connector condition on moving robot tooling.
- Inspect fingertip pads and finger fasteners.
- Check brake function and retained force on power-off designs at defined intervals.
- Update firmware only in line with the manufacturer's release notes and validate recipes afterward.

#### Troubleshooting

| Symptom | Likely Cause | Corrective Action |
| --- | --- | --- |
| Grip force lower than programmed | Efficiency drop, worn transmission, temperature derating, wrong force scaling | Calibrate with a force gauge, lubricate, service the mechanism, check for derating flags |
| Part crushed or marked | Force too high, contact speed too high, stiff fingertips | Lower force and contact speed, use soft pads, add position window |
| False "no part" or "wrong size" | Window too tight, finger deflection, backlash, contaminated jaw guides | Widen window per measured uncertainty, use stiffer fingers, clean and lubricate |
| Gripper overheats or derates | High hold current, high ambient temperature, blocked airflow | Reduce hold force, use self-locking or brake retention, improve cooling |
| Jaws drift under load | Backdrivable mechanism without brake or with insufficient hold current | Increase hold force, enable brake, use a locking design |
| Position offset after power-up | Incremental encoder without referencing, encoder fault | Perform homing, check encoder wiring, use absolute encoder |
| Communication errors | Cable damage, EMC noise, wrong address or configuration | Replace shielded flex cable, improve grounding, verify network settings |
| Vibration or chatter at contact | Control tuning with backlash, high contact speed, loose fingers | Reduce contact speed, tighten fingers, use vendor-recommended settings |
| Timeout without stall | Current limit too low, jam, wrong recipe | Verify force setting, clear jams, confirm recipe selection |
| Force varies with temperature | Torque constant and friction drift | Warm up before critical measurements, calibrate at operating temperature |

---

### Safety Considerations

- **Force and speed limits:** program the lowest force and speed that satisfy the task; in collaborative applications evaluate contact forces and pressures against ISO/TS 15066 and the risk assessment (consult current editions).
- **Pinch and crush hazards:** even small electric grippers can produce high force at low speed; guard pinch points, and consider protective finger covers or finger designs that limit trapped-hand risk.
- **Safe state on power loss:** decide whether the gripper should hold or release, and confirm the mechanism (self-locking, brake, or spring) provides this behavior with certified values.
- **Safe torque off and emergency stop behavior:** verify what the gripper does when motor power is removed while communication remains, and what the robot does when the gripper reports a fault.
- **Interlocks:** prevent release while the robot is moving with a part, and prevent robot motion until the grip state is confirmed.
- **Software parameter protection:** restrict access to force and speed parameters, log changes, and validate recipes after edits. A wrong parameter can be as hazardous as a hardware fault.
- **Safety-rated functions:** where the dropped part or unexpected motion presents a serious hazard, evaluate a safety-rated architecture (for example under ISO 13849-1) rather than relying on standard, non-safety-rated gripper status signals.
- **Lockout for maintenance:** remove power and secure against restart before adjusting fingers; note that self-locking or braked mechanisms can retain stored force.
- **Cybersecurity:** networked grippers should be integrated with attention to access control and firmware integrity, as with other industrial devices.

---

### Practical Design Checklist

- Define the part range: sizes, masses, materials, fragility, and surface friction.
- Calculate required grip force with worst-case acceleration, friction, and a safety factor, and check part deformation limits.
- Select a gripper whose force, stroke, speed, and retained force meet the needs with margin, and confirm the datasheet's force definition.
- Choose a transmission and holding method that fit the power-loss requirement and thermal duty cycle.
- Set up recipes with approach width, contact speed, force, and position windows including measurement uncertainty.
- Check finger stiffness and mass, and correct position readings for finger deflection where size measurement matters.
- Verify RMS current and temperature for the real duty cycle at the highest ambient temperature.
- Choose an interface (digital I/O, IO-Link, fieldbus, or robot plug-in) and plan cabling, supply, and shielding.
- Implement interlocks, timeouts, and fault handling for no-part, wrong-size, and jam conditions.
- Calibrate force with a gauge, validate with real parts, and repeat after maintenance.
- Trend current, temperature, position, and cycle time for maintenance.
- Address safety with a formal risk assessment and, where needed, safety-rated components.

**Conclusion**

Servo-electric grippers turn jaw position, speed, and grip force into programmable parameters through closed-loop control of a servo motor and a known transmission. This enables recipe-based changeover, gentle handling of delicate parts, part-size verification from the stall position, shorter cycle times through minimal stroke, and rich diagnostic data. The main engineering cautions are that force is inferred from motor current and therefore needs calibration and validation, fingertip position differs from encoder position because of backlash and finger compliance, continuous holding produces heat unless a self-locking element or brake is used, and safe behavior on power loss and fault must be designed deliberately. Reliable applications combine correct force and thermal sizing, well-defined recipes and windows, robust interfaces, interlocks, and periodic verification. All numerical examples in this document are illustrative; force ratings, resolution, repeatability, and thermal limits vary by manufacturer and model and should be confirmed from current datasheets and validated by testing.

**Related Topics**

- Electric actuation principles: motors, screws, racks, cams, and belts
- Grip force calculation, friction coefficients, and safety factors
- Force and torque control loops, current limiting, and anti-windup
- Fingertip force and tactile sensing for closed-loop force control
- IO-Link, fieldbus, and robot-controller integration for electric grippers
- Encoders, homing, and absolute position feedback
- Brakes, self-locking mechanisms, and power-off retention
- Thermal management and duty-cycle analysis for actuators
- Collaborative gripper design and force limits (ISO/TS 15066)
- Recipe management, part identification, and quality data logging