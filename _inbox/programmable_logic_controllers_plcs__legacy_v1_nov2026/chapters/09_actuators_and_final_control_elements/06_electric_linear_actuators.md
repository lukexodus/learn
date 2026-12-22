## Electric Linear Actuators


### Overview

An **electric linear actuator** converts the rotary motion of an electric motor into straight-line (linear) motion, producing a push or pull force over a defined stroke length. In PLC systems it is a final control element used for positioning, clamping, lifting, pushing, tilting, valve and damper operation, adjustable machine guards, and format changeover. The PLC commands extend, retract, stop, or a target position, and reads back end-of-travel and position feedback.

This topic covers actuator types and construction, the physics of force, speed, and power, motor and drive options, control methods, PLC interfaces, feedback, protection, safety, installation, commissioning, and troubleshooting. Ratings, speeds, duty cycles, and features vary by manufacturer and model, so the datasheet of the selected actuator and controller always governs.

### Prerequisites

Each concept below is defined briefly before it is built on.

#### Force, Stroke, and Speed

- **Force ($F$)** is the push or pull the actuator exerts, in newtons (N). A mass $m$ held against gravity requires $F = m g$.
- **Stroke ($s$)** is the usable travel distance between fully retracted and fully extended positions, in millimeters.
- **Linear speed ($v$)** is travel per unit time, in mm/s.
- **Mechanical power** is force times speed:

$$P_{mech} = F \cdot v$$

with $F$ in N and $v$ in m/s, giving watts.

#### Screw Pitch and Lead

A **lead screw** converts rotation to linear travel. The **lead** $L$ is the linear distance advanced per screw revolution (mm/rev). For a single-start thread, lead equals pitch.

$$v = L \cdot n_{screw}$$

where $n_{screw}$ is screw speed in rev/s (and $v$ in mm/s if $L$ is in mm).

#### Duty Cycle

**Duty cycle** is the fraction of time an actuator may be energized, usually stated as on-time over total cycle time at a given load and ambient temperature, for example 25 % at 10 minutes. Exceeding it overheats the motor.

#### Voltage and Current Basics

Most small electric actuators run on **12 V DC or 24 V DC**, while larger industrial units use **AC (single- or three-phase)** motors, often with a drive. Current rises with load, and a motor stalls (draws very high current) if it is blocked.

**Key Points**

- Linear speed equals screw lead times screw rotation speed.
- Mechanical output power is force times speed, so more force at a given power means less speed.
- Duty cycle limits how much of the time the actuator may run.

### Operating Principle and Construction

```mermaid
flowchart LR
    PWR["Power supply"] --> CTRL["Controller or driver"]
    CMD["PLC command: extend, retract, or position setpoint"] --> CTRL
    CTRL --> MOTOR["Electric motor"]
    MOTOR --> GEAR["Gear reduction (optional)"]
    GEAR --> SCREW["Lead screw or ball screw"]
    SCREW --> NUT["Nut travels along screw"]
    NUT --> ROD["Push rod or carriage"]
    ROD --> LOAD["Load moves linearly"]
    ROD -. "end of travel" .-> LIM["Limit switches"]
    ROD -. "position" .-> FB["Feedback: potentiometer, Hall, encoder, LVDT"]
    LIM --> CTRL
    FB --> CTRL
    CTRL --> STAT["Status to PLC: limits, position, fault"]
```

#### Main Components

| Component | Function |
| --- | --- |
| **Motor** | Provides rotation. Types: brushed DC, brushless DC (BLDC), AC induction, stepper, servo |
| **Gear train** | Reduces speed and raises torque (spur, worm, planetary), matched to the motor |
| **Screw** | Converts rotation to linear motion: acme (lead) screw, ball screw, or roller screw |
| **Nut** | Rides on the screw and drives the rod or carriage |
| **Push rod / carriage** | Transmits force to the load. A rod extends from a tube, while a carriage rides on a rail (rodless style) |
| **Housing and guide** | Protects internals and keeps the nut from rotating |
| **Limit switches or electronic limits** | Stop motion at the ends of travel |
| **Feedback sensor** | Reports position (see Feedback section) |
| **Clutch or overload protection** | Slips or disengages on excessive force to protect the gears and screw |
| **Mounting hardware** | Clevis ends, trunnions, flanges, or brackets |

#### Actuator Styles

| Style | Description | Typical use |
| --- | --- | --- |
| **Inline (rod type)** | Motor in line with the screw, rod extends from the tube | Compact, simple pushing and pulling |
| **Parallel (folded)** | Motor mounted beside the tube and coupled by gears or a belt | Shorter overall length for tight spaces |
| **Rodless (carriage type)** | Carriage rides on the body, driven by screw or belt | Long strokes, no extending rod, side-mounted loads |
| **Belt-driven linear axis** | Toothed belt moves a carriage | Fast, long travel, lighter loads |
| **Linear servo / stepper actuator** | Motor shaft integrates the screw (hollow-shaft or captive/non-captive designs) | Precision positioning |
| **Tubular linear motor (direct drive)** | No screw, motion comes from magnetic force | Very fast, precise, but costly |
| **Telescopic** | Nested stages extend for a long stroke from a short retracted length | Space-limited installations |

### Screw Technologies

| Screw type | Efficiency | Self-locking | Notes |
| --- | --- | --- | --- |
| **Acme (lead) screw** | Low to moderate | Often self-locking, depending on lead and friction | Simple, low cost, quiet, moderate speed |
| **Ball screw** | High | Generally not self-locking, so a brake is usually needed | High speed, long life, precise, for frequent or continuous duty |
| **Roller screw** | High | Generally not self-locking | Very high load capacity and life |

**Self-locking** means the load cannot back-drive the screw, so the actuator holds position without power. It depends on the screw lead angle and the friction. [Inference] Self-locking should not be assumed to guarantee load holding under vibration or on vertical loads, because friction can vary with lubrication, wear, and vibration. For vertical loads, a brake or mechanical lock is typically specified by the manufacturer.

#### Screw Force and Torque

For a power screw, the motor torque at the screw needed to produce axial force $F$ is

$$T = \frac{F \cdot L}{2\pi \cdot \eta}$$

where $L$ is lead (m/rev), $F$ is in N, $\eta$ is screw efficiency, and $T$ is in N·m.

[Unverified] Typical efficiencies are often quoted at roughly 20 to 40 % for acme screws and 85 to 95 % for ball screws, but real values depend on lead angle, lubrication, and construction.

**Example:** An acme screw with lead 4 mm ($0.004$ m) and efficiency 0.3 must produce 2 000 N.

$$T = \frac{2000 \times 0.004}{2\pi \times 0.3} \approx 4.24\ \text{N·m}$$

The same force with a ball screw of efficiency 0.9:

$$T = \frac{2000 \times 0.004}{2\pi \times 0.9} \approx 1.41\ \text{N·m}$$

This shows why ball screws need much smaller motors for the same output force, and why low efficiency is the price paid for self-locking.

### Performance Calculations

#### Force and Load Types

| Load type | Description | Force calculation |
| --- | --- | --- |
| **Vertical lift** | Lifting against gravity | $F \ge m g$ plus friction and acceleration |
| **Horizontal push** | Sliding or rolling on a surface | $F \ge \mu m g$ plus acceleration |
| **Inclined** | Moving along a slope | $F \ge m g(\sin\theta + \mu\cos\theta)$ |
| **Pivoting (lever)** | Load rotates about a hinge | Force depends on lever geometry (see below) |
| **Clamping or pressing** | Force against a fixed resistance | Required clamp force, plus margin |

The actuator must also supply the force to accelerate the load:

$$F_{accel} = m \cdot a$$

and the total design force with a safety factor $SF$ is

$$F_{design} = SF \cdot (F_{static} + F_{friction} + F_{accel})$$

[Unverified] A safety factor of roughly 1.25 to 2 is often used depending on uncertainty, shock, and duty, but the manufacturer's guidance and application standards govern.

#### Static vs. Dynamic Rating

Datasheets list a **dynamic (working) load**, the force the actuator can deliver while moving, and a **static (holding) load**, the force it can hold while stopped. Static is often higher than dynamic, but the two differ by model. Never exceed the dynamic rating while moving.

#### Pivoting (Lever) Loads

For a hinged load, such as a lid or ramp, the actuator pushes at an angle and at a distance from the hinge, so the required force depends on geometry. Torque balance about the hinge:

$$F_{act} \cdot d_{\perp} = m g \cdot r_{cg} \cdot \cos\phi$$

where $d_{\perp}$ is the perpendicular distance from the hinge to the actuator line of action, $r_{cg}$ is the distance from the hinge to the load's center of gravity, and $\phi$ is the load angle from horizontal. The required actuator force is highest where $d_{\perp}$ is smallest, often near the start of travel, so the mounting points should be chosen to keep this distance reasonable over the whole motion. A mounting geometry that gives a small $d_{\perp}$ can demand a force several times the load weight.

**Example:** A 20 kg hatch has its center of gravity 0.5 m from the hinge. At $\phi = 0°$ (horizontal), the hatch torque is

$$T_{hatch} = 20 \times 9.81 \times 0.5 \approx 98\ \text{N·m}$$

If the actuator attaches 0.2 m from the hinge with its line of action perpendicular to the hatch at that position ($d_{\perp} = 0.2$ m):

$$F_{act} = \frac{98}{0.2} = 490\ \text{N}$$

If the geometry reduces $d_{\perp}$ to 0.1 m, the force doubles to 980 N.

#### Speed and Travel Time

Travel time for a stroke $s$ at speed $v$:

$$t = \frac{s}{v}$$

Speed typically falls as load rises for DC actuators, because motor speed droops under load. Datasheets give speeds at no load and at full load.

**Example:** A 300 mm stroke at 10 mm/s under load takes $300/10 = 30$ s.

#### Electrical Power and Current

Electrical input power:

$$P_{elec} = \frac{P_{mech}}{\eta_{total}}$$

where $\eta_{total}$ includes motor, gear, and screw efficiency. Current from power for a DC actuator:

$$I = \frac{P_{elec}}{V}$$

**Example:** An actuator pushes 1 500 N at 8 mm/s (0.008 m/s) with an overall efficiency of 0.25.

$$P_{mech} = 1500 \times 0.008 = 12\ \text{W}$$



$$P_{elec} = \frac{12}{0.25} = 48\ \text{W}$$



$$I = \frac{48}{24} = 2.0\ \text{A at 24 V}$$

The power supply and wiring should handle the peak current, which includes startup inrush and stall current, not just the running value. Check the datasheet for the actuator's current at maximum load.

#### Thermal Limits and Duty Cycle

For an intermittent duty actuator rated for 25 % duty cycle, the on-time and cycle time define permissible usage:

$$D = \frac{t_{on}}{t_{on} + t_{off}}$$

**Example:** A 20 s extend plus 20 s retract with 100 s rest gives

$$D = \frac{40}{40 + 100} \approx 0.29\ (29\ \%)$$

which would exceed a 25 % rating. Increase the rest time to at least 120 s to get $D = 40/160 = 25\ \%$. Ambient temperature raises heating, so ratings often derate at high ambient.

**Key Points**

- Ball screws are efficient and not self-locking, acme screws are less efficient but often self-locking.
- Required force includes load, friction, acceleration, and a safety factor, and lever geometry can multiply it.
- Size the power supply for peak and stall current, and respect the duty cycle.

### Motor and Drive Types

| Motor type | Control | Strengths | Limitations |
| --- | --- | --- | --- |
| **Brushed DC** | Polarity reversal (relay or H-bridge), PWM for speed | Simple and low cost, direct reversing by swapping polarity | Brush wear, electrical noise, less precise speed |
| **Brushless DC (BLDC)** | Electronic driver | Long life, efficient, good speed control | Needs a dedicated driver |
| **AC induction** | Contactors or VFD | Rugged, high power | Slower response, needs brake for holding |
| **Stepper** | Step-and-direction driver | Open-loop positioning, simple | Can lose steps if overloaded, resonance, heat |
| **Servo** | Servo drive with encoder | High precision, closed-loop, high dynamics | Higher cost and tuning effort |

#### Reversing a Brushed DC Actuator

A brushed DC actuator extends or retracts depending on polarity. Two common wiring approaches:

- **Two relays (or one DPDT relay) in an H-bridge arrangement:** one relay selects polarity and another applies power, or two relays each connect one terminal to supply or ground.
- **Electronic H-bridge motor driver:** allows PWM speed control and soft starts.

```plaintext
Extend:   Motor (+) = +24 V,  Motor (-) = 0 V
Retract:  Motor (+) = 0 V,    Motor (-) = +24 V

Relay interlock: never connect both motor terminals to opposite supplies through a single path
that could short the supply, and never energize extend and retract relays together.
```

Both direction commands must be **interlocked** in the PLC logic and ideally also in hardware, so that the supply is never shorted through the relay contacts.

#### PLC Output Limits

Small PLC transistor outputs usually cannot drive actuator motors directly, because of current and the inductive nature of a motor. Use relays, contactors, or a motor driver, and add suppression.

#### Motor Back-EMF and Suppression

A motor stores energy and generates a voltage spike when current is interrupted. Use diodes, varistors, or RC snubbers as recommended, and keep suppression compatible with the driver and relay type. Brushed DC motors also create electrical noise, so separate their wiring from analog and low-level signals.

### Feedback and Position Sensing

| Feedback type | Principle | Output | Notes |
| --- | --- | --- | --- |
| **Limit switches (integral)** | Mechanical or magnetic switches at end positions | Discrete | Simple, only end positions |
| **Potentiometer** | Resistive track whose wiper moves with stroke | Analog voltage or resistance | Low cost, absolute position, wear over time |
| **Hall-effect sensors (pulse)** | Sensors count motor or magnet rotations | Pulse train | Relative position, needs re-homing after power loss |
| **Optical or magnetic encoder** | Counts or reads position of motor or screw | Pulses (incremental) or digital word (absolute) | Higher resolution |
| **LVDT / linear transducer** | Magnetic coupling gives a linear signal | Analog or digital | Precise absolute position |
| **External linear scale** | Measures actual carriage position | Pulses or serial | Corrects for backlash and screw error |

#### Resolution from Pulse Feedback

For a pulse-feedback actuator with $N_p$ pulses per screw revolution and screw lead $L$:

$$\Delta x = \frac{L}{N_p}$$

**Example:** Lead 5 mm and 20 pulses per revolution:

$$\Delta x = \frac{5}{20} = 0.25\ \text{mm per pulse}$$

The PLC counts pulses to track position:

$$x = x_{home} \pm \Delta x \cdot N_{count}$$

Counting direction must follow the direction of motion, and the count is lost on power failure unless stored, so **homing** (driving to a limit to establish a known zero) is needed after power-up for incremental feedback.

#### Absolute vs. Relative Position

- **Absolute** feedback (potentiometer, absolute encoder) knows position at power-up.
- **Relative** feedback (pulse counting) needs a homing routine.

#### Backlash and Accuracy

Backlash in the gear train and nut produces a dead zone when reversing direction, so repeatability is better when positions are approached from the same direction. Feedback on the motor side cannot see backlash, whereas an external linear scale can.

### Control Methods

| Method | How it works | Typical use |
| --- | --- | --- |
| **Two-wire (power polarity)** | Apply +24 V one way to extend, reverse to retract, limits cut power at ends | Simple lift and tilt |
| **Discrete extend/retract with limit feedback** | Two PLC outputs through relays, limit signals returned to PLC | Basic positioning to end stops |
| **Analog position control** | Actuator with integral controller accepts 4–20 mA, 0–10 V, or similar position setpoint | Proportional positioning, dampers, valves |
| **PWM or serial command** | Digital command sets position or speed | Smart actuators |
| **Pulse/direction (stepper)** | PLC sends pulses and a direction bit | Open-loop precise moves |
| **Fieldbus control** | PROFINET, EtherNet/IP, EtherCAT, Modbus, CANopen, IO-Link | Position, speed, and diagnostics over a network |
| **Servo motion control** | Servo drive with PLC motion block or axis | Precise, synchronized, dynamic |

#### Choosing a Method

| Requirement | Suitable method |
| --- | --- |
| Move between two end stops | Discrete extend/retract with end limits |
| Proportional position from a PID output | Analog position input or fieldbus smart actuator |
| Repeatable multiple preset positions | Analog, fieldbus, or encoder-based control |
| Coordinated multi-axis motion | Servo or fieldbus motion control |
| Many actuators needing diagnostics | Smart actuators on a fieldbus (such as IO-Link or industrial Ethernet) |

#### Analog Position Command Scaling

For a 4–20 mA command over a stroke $s_{max}$:

$$x_{cmd} = \frac{I - 4}{16}\, s_{max}$$

**Example:** A 200 mm actuator with a 14 mA command:

$$x_{cmd} = \frac{14 - 4}{16}\times 200 = 125\ \text{mm}$$

For PID output in percent:

$$I = 4 + 16\cdot\frac{OUT\%}{100}$$

Check the actuator's direction convention (whether 4 mA means retracted or extended) and the action on loss of signal.

#### Synchronizing Multiple Actuators

Lifting a platform with two or more actuators needs them to stay level, but identical actuators drift apart because of load differences and speed tolerance.

- **Mechanical synchronization:** shared drive shaft or linkage.
- **Electrical synchronization:** position feedback on each actuator, with a controller that corrects the speed of one to track the other.
- **Master-follower control:** one actuator leads, the other follows.

A PLC can compare feedback positions and trim speeds if the actuators have variable speed control. Alarm on position difference exceeding a limit and stop to prevent racking or twisting the load.

```plaintext
Position_Diff := ABS(Pos_A - Pos_B);
IF Position_Diff > Max_Diff_mm THEN
    Stop_All := TRUE;     // prevent racking
    Sync_Alarm := TRUE;
END_IF;
```

### PLC Interfaces

#### Signals Between PLC and Actuator

| Signal | Direction | Typical form |
| --- | --- | --- |
| Extend command | PLC to actuator or driver | Digital output via relay or driver input |
| Retract command | PLC to actuator or driver | Digital output via relay or driver input |
| Position setpoint | PLC to actuator | Analog output or fieldbus word |
| Speed setpoint | PLC to driver | Analog output or fieldbus word |
| Fully extended / retracted | Actuator to PLC | Digital inputs (limit switches) |
| Position feedback | Actuator to PLC | Analog input, pulse input, or fieldbus word |
| Fault / overload | Actuator or driver to PLC | Digital input or fieldbus status |
| Motor current | Driver to PLC | Analog input or fieldbus word |

#### Pulse Counting Considerations

Feedback pulses can be fast relative to a standard digital input's filter and scan. Use a **high-speed counter input** or an interrupt-capable input, and set the filter time short enough for the pulse rate.

Pulse rate:

$$f_{pulse} = \frac{v}{\Delta x}$$

**Example:** At $v = 20$ mm/s and $\Delta x = 0.25$ mm, $f_{pulse} = 80$ Hz, which is within the range of many standard inputs with a short filter, but faster actuators or finer resolution could require high-speed inputs.

#### Typical PLC Logic: Extend/Retract with Limits and Timeout

```plaintext
|--[ Extend_Req ]--[ /Retract_Req ]--[ /Fully_Extended ]--[ /Fault ]--[ Permissive ]---( Y_Extend )--|
|--[ Retract_Req ]--[ /Extend_Req ]--[ /Fully_Retracted ]--[ /Fault ]--[ Permissive ]--( Y_Retract )--|

|--[ Y_Extend ]--[ /Fully_Extended ]--[ TON T_Ext PT=T_stroke+margin ]--|
|--[ T_Ext.DN ]------------------------------------------------( Fault_ExtendTimeout )--|

|--[ Fully_Extended ]--[ Fully_Retracted ]-------------------------------( Limit_Wiring_Alarm )--|
```

Key ideas: mutual exclusion of the two directions, stop at the end limit, a timeout set slightly longer than the specified stroke time (to catch jamming or stalling), and an alarm on the impossible state of both limits active.

#### Position Control in Structured Text (Analog Command)

```plaintext
// Convert desired position (mm) to 4-20 mA scaled counts (0-27648, module dependent)
Pos_Cmd_Clamped := LIMIT(0.0, Pos_Req_mm, Stroke_mm);
Cmd_Pct         := Pos_Cmd_Clamped / Stroke_mm * 100.0;
AO_Raw          := REAL_TO_INT(Cmd_Pct * 276.48);

// Convert analog feedback to mm
Pos_Fb_mm := INT_TO_REAL(AI_Raw) / 276.48 / 100.0 * Stroke_mm;

// In-position test with deadband and dwell
In_Pos_Raw := ABS(Pos_Req_mm - Pos_Fb_mm) < InPos_Band_mm;
InPos_TON(IN := In_Pos_Raw, PT := T#500ms);
In_Position := InPos_TON.Q;
```

Raw count ranges and wire-break behavior depend on the analog module and must be taken from its manual.

#### Homing Routine (Incremental Feedback)

1. Drive slowly toward the retracted limit.
2. When the limit is reached, stop and set the position counter to zero (or to the known limit position).
3. Optionally back off a small distance for a repeatable reference.
4. Flag "homed" so that position moves are allowed only after homing completes.
5. Clear the homed flag on power-up, encoder fault, or feedback loss.

### Protection and Interlocks

| Hazard or fault | Typical protection | PLC role |
| --- | --- | --- |
| **Overtravel** | End limit switches, electronic limits, mechanical hard stops | Stop on limit, alarm if limit passed |
| **Overload / jam** | Current limit in driver, built-in clutch, overload relay | Detect fault, stop, inhibit restart until cleared |
| **Stall** | Current monitoring, timeout | Trip on timeout or high current |
| **Overheating** | Thermal cutoff in motor, duty cycle limiting | Respect duty cycle, alarm on thermal fault |
| **Side loading and buckling** | Correct mounting and guiding, rod not stressed in bending | Mechanical design (see Installation) |
| **Position loss (incremental feedback)** | Homing, absolute encoder | Block moves until homed |
| **Loss of feedback** | Signal range checking | Alarm and safe state |
| **Wiring fault** | Wire-break detection (4–20 mA), limit state checks | Fault handling |
| **Unexpected motion** | Brake, self-locking screw, safe stop | Hold position on power loss |

#### Limit Switch Behavior

Most actuators with integral limit switches cut power to the motor in the direction of travel at the end, but still allow motion in the opposite direction. External PLC logic should treat these limit signals as position information and also stop commands, as a redundant protection against actuator limit failure.

#### Current Monitoring and Force Estimation

For a DC motor actuator, motor current is roughly proportional to output force. A PLC (or driver) can detect a jam or collision by comparing measured current against an expected profile:

```plaintext
|--[ Current_A > Current_Trip_A ]--[ TON T_Stall PT=500ms ]--|
|--[ T_Stall.DN ]-------------------------------------------( Fault_Overcurrent )--|
```

The delay must allow for startup inrush and normal load peaks. [Inference] Current-based force estimation is approximate, because friction, temperature, and supply voltage also affect current, so it is used for protection rather than precise force measurement.

#### Collision and Pinch Protection

Where an actuator moves a guard, table, lid, or other element that could trap a person, apply risk assessment and use appropriate safeguards such as force-limited motion, light curtains, presence-sensing devices, or enabling controls. Standard actuator logic alone is not a safety function.

### Mechanical Installation

#### Mounting Rules

- **Align the force along the actuator axis.** Side loads bend the rod and wear the guide bushings, nut, and screw.
- **Use pivoting (clevis) mounts at both ends** for loads that swing, so the actuator can rotate in its plane and avoid bending moments.
- **Provide lateral support or external guides** if the load can generate side force.
- **Check the actuator's rod buckling limit** at long strokes under compressive load. A slender extended rod fails at a load far below the rated force. Use the manufacturer's maximum load versus stroke chart.
- **Do not use the rod as a guide or lever.**
- **Prevent rod rotation** unless the actuator has an anti-rotation design.
- **Do not drive into mechanical stops at full force.** Set electronic or switch limits slightly inside the mechanical stops.
- **Fasten with the specified pins and retaining clips**, and keep fastener torque within data limits.

#### Euler Buckling Reminder

For a long, slender rod loaded in compression, the critical (buckling) load is

$$F_{cr} = \frac{\pi^2 E I}{(K\,l)^2}$$

where $E$ is the modulus of elasticity, $I$ is the second moment of area of the rod, $l$ is the unsupported length, and $K$ is the end-fixity factor (for example 1 for pinned-pinned and 2 for fixed-free). The critical load falls with the square of length, so a long extended stroke can limit the usable compressive force well below the dynamic rating. The manufacturer's published curves already account for this and should be used.

#### Environmental Protection

| Factor | Consideration |
| --- | --- |
| **Ingress protection** | Choose an IP rating suited to dust, spray, and washdown (for example IP65, IP66, IP67, or IP69K) |
| **Temperature** | Motors, grease, and electronics have limits, and performance and duty cycle derate at high ambient |
| **Corrosion** | Stainless steel or coated parts for chemical and food environments |
| **Dust and debris** | Boots or bellows protect the rod and seals |
| **Vibration and shock** | Check the actuator and feedback ratings, and secure all fasteners |
| **Hazardous areas** | Use certified equipment for explosive atmospheres per the applicable zone or division |

**Key Points**

- Keep the load axial, use pivot mounts, and check rod buckling at long strokes.
- Set limits inside the mechanical stops.
- Match IP rating and materials to the environment.

### Wiring

- Use cable sized for the **peak current**, with voltage drop kept within the actuator's tolerance. For a two-conductor run of length $L$ (one-way) and cross-section $A$:

$$V_{drop} = I \cdot \frac{\rho \cdot 2L}{A}$$

with copper resistivity $\rho \approx 0.0175\ \Omega\cdot\text{mm}^2/\text{m}$.

**Example:** 3 A over 10 m with 1.5 mm² copper:

$$V_{drop} = 3 \times \frac{0.0175 \times 2 \times 10}{1.5} = 3 \times 0.233 \approx 0.7\ \text{V}$$

On a 24 V supply this is acceptable, though low-voltage (12 V) systems and long runs deserve closer checks.

- Fuse the supply according to the actuator and wire ratings.
- Separate motor power wiring from feedback and analog signal wiring.
- Use **shielded cable** for encoder, potentiometer, and analog connections, and terminate shields according to the plant's grounding practice.
- Observe polarity on DC actuators, because reversed polarity reverses direction, and on some electronics can damage them.
- Protect the supply: choose a power supply with enough current capacity, since many switch-mode supplies limit or shut down on stall or inrush current.

### Commissioning

1. **Mechanical checks:** mounting, alignment, clear travel path, secure pins and fasteners, and no side loading.
2. **Electrical checks:** correct supply voltage and polarity, protection and fuse ratings, grounding, and wiring.
3. **No-load jog:** move the actuator briefly with the load disconnected (if practical) to verify direction, limits, and smooth motion.
4. **Verify limits:** confirm that end limit switches stop the motor and that direction logic is correct. Never test limits by driving into a hard stop.
5. **Set travel limits:** configure electronic limits, or adjust limit switch positions, slightly inside the mechanical stops.
6. **Calibrate feedback:** for analog feedback, record readings at both ends and scale in the PLC. For pulse feedback, home the actuator and verify counts per millimeter against a measured distance.
7. **Loaded test:** run under real load, record current and travel time, and compare with the datasheet.
8. **Tune control:** for position control, set deadband and speed profile so there is no hunting.
9. **Test faults:** simulate overload, loss of feedback, and power loss, and confirm the response.
10. **Record baselines:** current, travel time, and temperatures for future comparison.

### Worked Examples

#### Example 1: Sizing a Vertical Lift Actuator

**Requirement:** Lift a 60 kg platform (including load) vertically through 250 mm in about 20 s, with two actuators sharing the load equally and a safety factor of 1.5.

Total weight:

$$F_{static} = 60 \times 9.81 \approx 589\ \text{N}$$

Allow 10 % for friction and 5 % for acceleration, so the total is about

$$F_{total} \approx 589 \times 1.15 \approx 677\ \text{N}$$

Per actuator, with the safety factor:

$$F_{design} = \frac{677}{2}\times 1.5 \approx 508\ \text{N}$$

Required speed:

$$v = \frac{250}{20} = 12.5\ \text{mm/s}$$

**Output:** Choose actuators with a dynamic load rating above about 510 N at a speed near or above 12.5 mm/s under load, a stroke of at least 250 mm, and either a self-locking screw or a brake for vertical holding. With position feedback on each actuator, the PLC can keep the platform level.

#### Example 2: Actuator Power Supply Sizing

**Requirement:** Two 24 V actuators, each drawing 3 A at full load, may run at the same time. Stall current for each is 6 A.

Running current: $2 \times 3 = 6$ A. Worst-case (both at stall): $2 \times 6 = 12$ A.

**Output:** A 24 V supply rated for at least 6 A continuous covers running current, and a current limit or a rating that tolerates brief overload covers startup and stall. [Inference] If the supply folds back or shuts down at overload, a stall on one actuator could drop the voltage seen by the other, so a supply with enough headroom (or separate protected outputs) is preferable. Use fuses or circuit protection per actuator.

#### Example 3: Resolution and Position Counting

**Requirement:** An actuator has a 6 mm lead and 24 Hall pulses per screw revolution. Find the resolution and the pulses for a 90 mm move.

$$\Delta x = \frac{6}{24} = 0.25\ \text{mm per pulse}$$



$$N = \frac{90}{0.25} = 360\ \text{pulses}$$

**Output:** The PLC counts 360 pulses to travel 90 mm. Stopping at the target needs allowance for coasting, so a slow-down before the target position gives better accuracy.

#### Example 4: Hatch Mounting Geometry

**Requirement:** A 15 kg hatch, center of gravity 0.4 m from the hinge, must be opened from horizontal.

$$T_{hatch} = 15 \times 9.81 \times 0.4 \approx 58.9\ \text{N·m}$$

Option A: actuator attached 0.15 m from the hinge, perpendicular distance 0.15 m at the start.

$$F_A = \frac{58.9}{0.15} \approx 393\ \text{N}$$

Option B: attachment 0.30 m from the hinge, perpendicular distance 0.30 m.

$$F_B = \frac{58.9}{0.30} \approx 196\ \text{N}$$

**Output:** Option B halves the required force at the start of travel, but needs a longer stroke. A mounting point farther from the hinge allows a smaller actuator at the cost of travel length and speed requirement.

#### Example 5: Duty Cycle Check

**Requirement:** An actuator rated 20 % duty cycle at 10 minutes moves 40 s per cycle. What minimum cycle time is allowed?

$$D = \frac{t_{on}}{t_{cycle}} \le 0.20 \;\Rightarrow\; t_{cycle} \ge \frac{40}{0.20} = 200\ \text{s}$$

**Output:** One move cycle can start at most every 200 s. If the process needs faster cycling, select an actuator with a higher duty rating (a ball-screw or brushless unit rated for continuous duty), and check the datasheet's duty definition.

### Troubleshooting

| Symptom | Likely causes | Checks |
| --- | --- | --- |
| Actuator does not move | No supply, blown fuse, relay or driver fault, limit already reached, interlock or permissive missing | Measure voltage at the actuator, check fuse and relay, check limit states and PLC outputs |
| Moves in the wrong direction | Polarity swapped, command wiring swapped, analog direction setting wrong | Verify wiring and direction configuration |
| Moves slowly | Low supply voltage, voltage drop in long cable, heavy load, worn parts | Measure voltage at the actuator under load, check load and mechanics |
| Stops mid-stroke | Overload clutch or thermal cutout, overcurrent trip, power supply limiting | Check current, temperature, supply capacity, load |
| Overheats or thermal trips | Duty cycle exceeded, high ambient, excessive load | Review duty cycle, reduce load or cycle rate |
| Does not hold position (vertical load) | Non-self-locking screw without brake, brake failure, worn nut | Check screw type, brake function, wear |
| Position drifts or inaccurate | Lost pulses, no homing, noisy feedback, backlash, loose mounting | Home the actuator, check shielding, check mechanical play |
| Hunting around setpoint | Deadband too small, control gain too high, backlash, noisy feedback | Increase deadband, retune, filter signal |
| Two actuators unlevel | Speed mismatch, differing load, lost feedback on one | Compare feedback, add synchronization, check mounting |
| Noise or grinding | Lack of lubrication, misalignment, side loading, worn gears | Inspect mounting alignment, lubricate per datasheet |
| Rod bent or bearings worn quickly | Side loads, buckling, impact into hard stops | Correct mounting, check limits, use guide |
| Both limit inputs active | Wiring fault or failed limit switch | Inspect wiring and switches |
| PLC output module fails or relay contacts weld | No suppression, inrush or stall current exceeds rating | Use properly rated relays or drivers, add suppression |
| Feedback signal reads below 4 mA | Wire break, power loss to feedback, wrong wiring | Check continuity and module diagnostics |
| Intermittent control | Loose connectors, supply dips, electrical noise | Check terminals, supply voltage under load, shielding |

### Maintenance

| Task | Reason |
| --- | --- |
| Lubricate per manufacturer schedule (if the design requires it) | Reduces wear and heat |
| Inspect rod, boot, and seals | Prevents ingress and contamination |
| Check mounting pins, clevis, and fasteners | Prevents looseness and misalignment |
| Verify limit switch and feedback calibration | Maintains accuracy and protection |
| Exercise rarely used actuators | Prevents sticking and keeps grease distributed |
| Monitor motor current and travel time trends | Early detection of wear and rising friction |
| Inspect cables and connectors | Detects damage from flexing and vibration |
| Test brake and holding function | Confirms load holding |
| Check backlash and nut wear on acme screws | Acme nuts are wear parts |

### Safety Considerations

- **Lockout/tagout:** isolate electrical power before work, and secure loads that could move or fall. A raised platform held by an actuator can descend if the screw back-drives or the brake fails, so support it mechanically before maintenance.
- **Crush and pinch hazards:** actuators generate high force at low speed, and a slow movement can still crush a hand. Guard pinch points, and use presence-sensing devices or force limiting where people are near.
- **Unexpected motion:** automatic or remote start commands, power restoration, or a PLC restart can move the actuator. Use local disconnects and clear warnings.
- **Vertical loads:** a standard actuator is not automatically a safe load-holding device. Use a self-locking design only where the manufacturer allows it, or add a brake or mechanical support, and consider the consequences of failure.
- **Emergency stop:** wire in line with the machine's risk assessment. A stop removes motor power, while the load may still be held or may drift depending on the screw and brake.
- **Safety functions:** a standard PLC output and standard actuator are not a safety function. Safety-related stops and safe limited motion require certified components and architecture meeting the required performance level (ISO 13849-1) or SIL (IEC 62061, IEC 61508), with safety relays or a safety PLC, and servo or driver safety functions such as Safe Torque Off (STO) or Safely Limited Speed where applicable.
- **Hazardous areas:** use only certified equipment, wiring, and installation methods.

### Checkpoint

Try these before moving on. Answers follow.

1. An actuator has a 5 mm lead screw turning at 10 rev/s. What is the linear speed?
2. Why does a ball screw actuator typically need a brake for a vertical load, while an acme screw often does not?
3. What is the difference between a dynamic and a static load rating?
4. A 24 V actuator draws 2.5 A at full load. What is the electrical input power?
5. Why must an incremental-feedback actuator be homed after power-up?
6. Why must extend and retract commands be interlocked on a brushed DC actuator driven through relays?

**Answers**

1. $v = L \cdot n = 5\ \text{mm/rev} \times 10\ \text{rev/s} = 50\ \text{mm/s}$.
2. A ball screw has high efficiency and can be back-driven by the load, so it is generally not self-locking. An acme screw has high friction and is often self-locking, though this should be confirmed in the data and not assumed for vibration or safety-critical cases.
3. Dynamic rating is the force the actuator can deliver while moving. Static rating is the force it can hold while stopped, and is often higher.
4. $P = V \cdot I = 24 \times 2.5 = 60\ \text{W}$.
5. Pulse counts are relative and are lost on power-down, so the PLC does not know the position until it drives to a known reference (a limit) and sets the counter.
6. Energizing both could short the supply through the relay contacts or put conflicting commands on the motor, damaging the relays, the supply, or the actuator.

### Practical Selection Checklist

- **Load:** force (static, dynamic, with safety factor), load orientation (vertical, horizontal, inclined, pivoting), side loads, and shock.
- **Motion:** stroke, speed under load, acceleration, accuracy and repeatability, and cycle rate.
- **Duty:** duty cycle, ambient temperature, and expected life in cycles.
- **Screw and holding:** acme or ball screw, self-locking or brake, and holding force.
- **Motor and driver:** DC, BLDC, AC, stepper, or servo, with matching driver, voltage, and current capacity.
- **Feedback:** limit switches, potentiometer, Hall pulses, encoder, or external scale, and absolute versus relative needs.
- **Control interface:** discrete, analog, pulse, fieldbus, or servo motion, and the action on signal loss.
- **Mounting:** clevis or flange style, buckling limit at full stroke, guiding, and anti-rotation.
- **Environment:** IP rating, temperature, corrosion, vibration, and hazardous area certification.
- **Protection:** overload clutch, current limiting, thermal protection, and overtravel limits.
- **Safety:** pinch and crush hazards, vertical load holding, STO, and risk-assessment requirements.
- **Lifecycle:** spares, lubrication, diagnostics, and energy use.

**Conclusion**

An electric linear actuator turns motor rotation into controlled straight-line force and travel, and its behavior is set by the screw type, motor and driver, and mounting geometry. Reliable PLC control starts with sizing for the real force (including friction, acceleration, lever geometry, and a safety factor), choosing a screw and brake arrangement that matches the holding requirement, and matching the power supply to peak and stall current. Sound feedback and homing, interlocked direction control, current and timeout protection, correct axial mounting with attention to side loads and buckling, and a certified safety design for any pinch or load-holding hazard keep these actuators accurate, durable, and safe. Commissioning baselines and trend monitoring of current and travel time support dependable long-term operation.

**Related Topics**

- Pneumatic cylinders and solenoid valves
- Servo drives and motion control
- Stepper motor drives and step/direction control
- Motorized and actuated valves
- Encoders, potentiometers, and linear position sensors
- High-speed counter inputs and interrupt inputs
- DC motor drives and H-bridge circuits
- Safety relays, safety PLCs, and Safe Torque Off
- Multi-axis synchronization and electronic gearing
- Predictive maintenance and condition monitoring