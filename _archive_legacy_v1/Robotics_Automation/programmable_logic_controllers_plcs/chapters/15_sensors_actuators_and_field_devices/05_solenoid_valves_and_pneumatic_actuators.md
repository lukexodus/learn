## Solenoid Valves and Pneumatic Actuators


Solenoid valves and pneumatic actuators are among the most common final control and motion elements driven by PLC discrete outputs. A **solenoid valve** is an electrically operated valve that uses an electromagnetic coil to shift a valve mechanism and direct or block fluid or air flow. A **pneumatic actuator** converts compressed-air energy into linear or rotary mechanical motion (cylinders, rotary actuators, grippers, and valve actuators). Together, the PLC energizes a solenoid, the solenoid directs air to an actuator, and position sensors report the result back to the PLC.

### Role in a PLC System

The PLC output module supplies a discrete signal (typically 24 VDC) to the solenoid coil. The valve routes compressed air to the actuator. Feedback devices, such as reed switches, magnetic proximity sensors, or limit switches, confirm the actuator position and close the control loop in software.

```mermaid
flowchart LR
    A[PLC Program] --> B[Discrete Output Module]
    B --> C[Interposing Relay or Direct Drive]
    C --> D[Solenoid Coil]
    D --> E[Directional Control Valve]
    F[Compressed Air Supply and FRL] --> E
    E --> G[Pneumatic Actuator]
    G --> H[Load / Mechanism]
    G --> I[Position Sensors]
    I --> J[PLC Discrete Input Module]
    J --> A
```

### Compressed Air Supply and Conditioning

Reliable pneumatic operation depends on clean, dry, regulated air.

| Component | Function |
| --- | --- |
| Compressor and receiver tank | Generates and stores compressed air, smoothing pressure fluctuations |
| Air dryer | Removes moisture that causes corrosion and freezing |
| Filter | Removes particulates and condensate |
| Regulator | Sets and maintains working pressure |
| Lubricator (where used) | Adds oil mist; many modern components are lubrication-free and should not be lubricated (check manufacturer guidance) |
| FRL unit | Combined filter, regulator, and lubricator assembly |
| Shutoff and soft-start valve | Isolates supply and pressurizes the system gradually |

Typical industrial working pressures are in the range of 4–8 bar (about 60–120 psi), though component ratings vary.

### Solenoid Valve Fundamentals

#### Operating Principle

When current flows through the coil, it produces a magnetic field that pulls a ferromagnetic **plunger (armature)** into the coil core. The plunger movement opens or closes an orifice or shifts a spool. When de-energized, a spring returns the mechanism to its default state.

Coil power is approximated by:

$$P = V \times I$$

and, for a DC coil, current is set by coil resistance:

$$I = \frac{V}{R}$$

**Example**

A 24 VDC solenoid coil has a resistance of 96 Ω.

$$I = \frac{24}{96} = 0.25\ \text{A}, \qquad P = 24 \times 0.25 = 6\ \text{W}$$

#### Direct-Acting vs Pilot-Operated

| Type | Operation | Characteristics |
| --- | --- | --- |
| Direct-acting | Coil force directly moves the sealing element | Works from zero pressure differential; limited orifice size; higher power per flow |
| Pilot-operated (indirect) | Coil opens a small pilot port; line pressure then moves the main element | Larger flow with lower coil power; needs a minimum pressure differential to operate |
| Semi-direct (assisted lift) | Combines direct and pilot action | Operates at zero differential with larger flow |

#### Valve Function Notation (Ways and Positions)

Directional control valves are described as **ways/positions** (for example, 3/2 or 5/2). "Ways" counts the ported connections; "positions" counts the distinct switching states.

| Designation | Ports | Positions | Typical Use |
| --- | --- | --- | --- |
| 2/2 | 2 | 2 | On/off flow control (blocking or passing) |
| 3/2 | 3 | 2 | Single-acting cylinder control, air venting |
| 5/2 | 5 | 2 | Double-acting cylinder control |
| 5/3 | 5 | 3 | Double-acting cylinder with a center position (closed, open, or exhaust) |

Port labeling under ISO 5599 / ISO 1219 conventions commonly uses:

| Label | Function |
| --- | --- |
| 1 (P) | Pressure supply |
| 2, 4 (A, B) | Working outlets to the actuator |
| 3, 5 (R, S / EA, EB) | Exhaust ports |
| 12, 14 | Pilot signals (12 connects 1 to 2; 14 connects 1 to 4) |

#### Normally Closed vs Normally Open

- **Normally closed (NC):** Valve blocks flow when the coil is de-energized and opens when energized. Most common because loss of power results in a closed, vented state.
- **Normally open (NO):** Valve passes flow when de-energized and blocks when energized.

The choice of default state determines the **fail-safe** behavior on power loss and should follow the process safety requirement.

#### Actuation Methods

| Method | Description |
| --- | --- |
| Single solenoid, spring return | One coil; spring returns the valve when de-energized. Position is defined at power loss |
| Double solenoid (bistable / impulse) | Two coils; valve holds its last position when both are de-energized. Needs logic to avoid energizing both coils simultaneously |
| Manual override | Lever or push-button to shift the valve without electrical power, useful for commissioning and maintenance |

**Key Points**

- A single-solenoid, spring-return valve is inherently fail-safe: the actuator returns to a defined position on power loss.
- A double-solenoid valve retains position on power loss, which may or may not be acceptable for the application.
- Never program both coils of a double-solenoid 5/2 valve ON at the same time; use interlock logic or a valve that mechanically tolerates it (behavior varies by model).

### Pneumatic Actuators

#### Linear Actuators (Cylinders)

| Type | Description | Typical Use |
| --- | --- | --- |
| Single-acting, spring return | Air drives one direction; spring returns | Clamping, simple push or lift |
| Double-acting | Air drives both directions | Most general automation motion |
| Rodless | Carriage moves along the barrel | Long strokes in compact space |
| Compact / short-stroke | Low-profile body | Tight spaces |
| Guided | Integrated guide rods | Load support and anti-rotation |
| Telescopic | Multiple stages | Long stroke from short retracted length |

#### Cylinder Force

Theoretical force from a piston of diameter $D$ at gauge pressure $p$:

$$F = p \times A = p \times \frac{\pi D^2}{4}$$

For the **retract stroke** of a double-acting cylinder, the rod reduces the effective area:

$$A_{retract} = \frac{\pi (D^2 - d^2)}{4}$$

where $d$ is the rod diameter. Real force is lower because of friction, seal drag, and back pressure, so an efficiency or safety factor is commonly applied.

**Example**

A double-acting cylinder has a 50 mm bore and a 20 mm rod, operating at 6 bar (0.6 MPa).

Extend force:

$$F_{ext} = 0.6 \times 10^{6} \times \frac{\pi (0.05)^2}{4} \approx 1178\ \text{N}$$

Retract force:

$$F_{ret} = 0.6 \times 10^{6} \times \frac{\pi (0.05^2 - 0.02^2)}{4} \approx 990\ \text{N}$$

(Theoretical values, before friction losses.)

#### Air Consumption

Air consumption per cycle relates cylinder volume to the compression ratio:

$$V_{free} = V_{cyl} \times \frac{p_{gauge} + p_{atm}}{p_{atm}}$$

Air used by a double-acting cylinder per full cycle is the sum of the extend and retract volumes, each multiplied by the compression ratio. This informs compressor and pipe sizing.

#### Rotary Actuators

| Type | Description |
| --- | --- |
| Rack-and-pinion | Piston-driven racks turn a pinion; common for 90°, 180°, or adjustable rotation |
| Scotch-yoke | High breakaway torque; often used on quarter-turn valves |
| Vane | Vane rotates in a chamber; compact, limited torque |
| Air motor | Continuous rotation |

#### Grippers and Vacuum Devices

- **Pneumatic grippers:** Parallel, angular, or three-finger designs for part handling.
- **Vacuum generators (ejectors):** Use the Venturi effect with compressed air to create suction for suction cups.
- **Vacuum switches:** Confirm part presence by detecting vacuum level.

#### Pneumatic Valve Actuators (Process Control)

Quarter-turn (ball, butterfly) and linear (globe) process valves are often driven by pneumatic actuators.

| Configuration | Description |
| --- | --- |
| Spring-return (single-acting) | Spring drives to a fail position (fail-open or fail-closed) on loss of air or signal |
| Double-acting | Air drives both directions; fails in place on air loss unless a fail-safe accumulator is added |

A solenoid valve mounted on the actuator (often to a **NAMUR** interface, standardized for direct mounting) provides on/off control. Position feedback is commonly provided by a **limit switch box**.

### Basic Circuit Patterns

#### Single-Acting Cylinder with 3/2 Valve

- Energize the solenoid: air fills the cylinder, and the piston extends.
- De-energize: the valve exhausts the cylinder, and the spring retracts it.

#### Double-Acting Cylinder with 5/2 Valve

- Coil A energized: port 1 connects to 4, and the cylinder extends.
- Coil de-energized (single-solenoid valve) or Coil B energized (double-solenoid valve): port 1 connects to 2, and the cylinder retracts.

#### Speed Control

- **Flow control valves (throttle-check)** adjust speed. **Meter-out** control (restricting exhaust air) generally gives smoother, more stable motion for double-acting cylinders and is commonly preferred over meter-in.
- **Quick exhaust valves** increase retract speed by venting directly at the cylinder port.

#### Cushioning

Adjustable end-of-stroke **air cushions** decelerate the piston to reduce impact and noise.

### PLC Output Interfacing

#### Output Module Types

| Output Type | Suitable Load | Considerations |
| --- | --- | --- |
| Sourcing transistor (DC) | 24 VDC solenoids | Fast switching, limited current per point; check the per-point and per-module ratings |
| Sinking transistor (DC) | 24 VDC solenoids in sinking configurations | Match wiring to the module type |
| Relay | AC or DC loads | Higher current, isolated, but limited switching life |
| Triac (AC) | AC solenoids | Can exhibit leakage current when off |

#### Inductive Load Protection

When a coil is de-energized, its collapsing magnetic field generates a voltage spike:

$$V = -L\,\frac{di}{dt}$$

This spike can damage output circuits and generate electrical noise. Protection measures:

| Coil Type | Suppression Device | Notes |
| --- | --- | --- |
| DC coil | Flyback (freewheeling) diode across the coil | Cathode toward the positive side; slows coil drop-out slightly |
| DC coil | Zener diode plus diode, or varistor | Faster release than diode alone |
| AC coil | RC snubber or MOV across the coil | Sized for coil and supply voltage |

Many solenoid valve connectors include built-in suppression and an LED indicator. Check the datasheet before adding external suppression.

#### Interposing Relays

Use an interposing relay or contactor when the coil current exceeds the output point rating, when the coil voltage differs from the PLC output voltage, or when isolation is required.

#### Wiring Example (24 VDC)

```plaintext
+24V ----------------------+
|
                       [Solenoid Coil]---[Flyback Diode across coil]
|
PLC Output (sinking) ------+

0V (Common) --------------- PLC output common
```

Actual wiring depends on whether the module is sourcing or sinking; follow the module wiring diagram.

#### Valve Islands and Fieldbus

Valve manifolds (**valve islands**) group multiple solenoid valves on a common base with shared air supply and a single electrical interface. Options include multipin connectors, or fieldbus nodes (PROFINET, EtherNet/IP, EtherCAT, PROFIBUS, Modbus, IO-Link) that reduce wiring. Diagnostics such as coil open-circuit, short-circuit, and undervoltage may be reported through the bus depending on the product.

### Position Feedback

| Sensor | Principle | Notes |
| --- | --- | --- |
| Reed switch (magnetic) | Magnetic piston band closes a reed contact | Simple and common; low switching current rating |
| Hall-effect / solid-state magnetic | Detects piston magnet electronically | No contact wear, faster response |
| Inductive proximity | Detects metal target | Requires a metallic target |
| Mechanical limit switch | Physical contact | Robust; subject to wear |
| Analog position (magnetostrictive, potentiometric) | Continuous position | Precise positioning; more complex |

Many cylinders include a groove for mounting magnetic sensors directly on the barrel.

### PLC Control Logic

#### Single Cylinder Extend/Retract (Structured Text)

```iecst
PROGRAM PRG_Cylinder
VAR
    StartCmd      : BOOL;   // operator or sequence request
    SensExtended  : BOOL;   // DI: extended position sensor
    SensRetracted : BOOL;   // DI: retracted position sensor
    ValveExtend   : BOOL;   // DO: solenoid coil (single-solenoid 5/2)
    Fault         : BOOL;
    tExtend       : TON;
    tRetract      : TON;
END_VAR

// Command valve
ValveExtend := StartCmd AND NOT Fault;

// Travel-time supervision
tExtend(IN := ValveExtend AND NOT SensExtended, PT := T#3S);
tRetract(IN := NOT ValveExtend AND NOT SensRetracted, PT := T#3S);

IF tExtend.Q OR tRetract.Q THEN
    Fault := TRUE;
END_IF;

// Sensor plausibility: both sensors active is impossible
IF SensExtended AND SensRetracted THEN
    Fault := TRUE;
END_IF;
END_PROGRAM
```

#### Double-Solenoid Valve with Interlock

```iecst
// Mutual exclusion: never energize both coils
CoilExtend  := ExtendReq  AND NOT RetractReq;
CoilRetract := RetractReq AND NOT ExtendReq;
```

#### Sequenced Two-Cylinder Operation (State Machine)

```iecst
TYPE E_Step : (IDLE, CLAMP, PUSH, RETURN_PUSH, UNCLAMP) ; END_TYPE

PROGRAM PRG_Sequence
VAR
    Step : E_Step := IDLE;
    Start, ClampExt, ClampRet, PushExt, PushRet : BOOL; // inputs
    ClampValve, PushValve : BOOL;                       // outputs
END_VAR

CASE Step OF
    IDLE:
        ClampValve := FALSE; PushValve := FALSE;
        IF Start AND ClampRet AND PushRet THEN Step := CLAMP; END_IF;
    CLAMP:
        ClampValve := TRUE;
        IF ClampExt THEN Step := PUSH; END_IF;
    PUSH:
        PushValve := TRUE;
        IF PushExt THEN Step := RETURN_PUSH; END_IF;
    RETURN_PUSH:
        PushValve := FALSE;
        IF PushRet THEN Step := UNCLAMP; END_IF;
    UNCLAMP:
        ClampValve := FALSE;
        IF ClampRet THEN Step := IDLE; END_IF;
END_CASE;
END_PROGRAM
```

**Output**

On a start command with both cylinders retracted, the clamp cylinder extends and is confirmed by its sensor. The push cylinder then extends and is confirmed, retracts, and finally the clamp releases. The sequence returns to IDLE. Each transition waits for sensor confirmation rather than a fixed time, which makes the sequence robust to load and pressure variations. Actual timing depends on the hardware.

### Sequence Notation

Sequences are often expressed as **step diagrams**, using A and B for cylinders, and + and − for extend and retract. For example, `A+ B+ B− A−` means: A extends, B extends, B retracts, A retracts.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 260" width="640" height="260" font-family="sans-serif" font-size="12">
<title>Cylinder Sequence A+ B+ B- A- (svg_diagram)</title>
<text x="320" y="20" text-anchor="middle" font-size="14" font-weight="bold">Cylinder Sequence A+ B+ B- A- (svg_diagram)</text>
<text x="20" y="80" font-weight="bold">Cyl A</text>
<text x="20" y="160" font-weight="bold">Cyl B</text>
<polyline points="80,100 160,100 200,60 400,60 480,60 520,100 620,100" fill="none" stroke="#1a73e8" stroke-width="2" />
<polyline points="80,180 240,180 280,140 360,140 400,180 620,180" fill="none" stroke="#e8710a" stroke-width="2" />
<line x1="80" y1="215" x2="620" y2="215" stroke="#333" />
<text x="120" y="235" text-anchor="middle">Step 1</text>
<text x="240" y="235" text-anchor="middle">A+</text>
<text x="320" y="235" text-anchor="middle">B+</text>
<text x="400" y="235" text-anchor="middle">B-</text>
<text x="500" y="235" text-anchor="middle">A-</text>
<text x="80" y="55" fill="#555">extended</text>
<text x="80" y="118" fill="#555">retracted</text>
</svg>

### Sizing and Selection

#### Valve Flow Capacity

Valve flow is characterized by a **flow coefficient** such as $C_v$ (US) or $K_v$ (metric), or by the **nominal flow rate** ($Q_n$, in L/min at a reference condition) in pneumatic catalogs. The valve must supply enough air to reach the required speed. Undersized valves or tubing cause slow motion.

An approximate relationship between $K_v$ and $C_v$:

$$C_v \approx 1.156\,K_v$$

#### Cylinder Speed

Average piston speed is approximately:

$$v = \frac{Q}{A}$$

where $Q$ is the volumetric flow entering the cylinder (at working pressure) and $A$ is the piston area. Speed is limited by valve capacity, tubing size, and exhaust restrictions. The exhaust path often limits speed more than the supply path.

#### Selection Checklist

| Criterion | Considerations |
| --- | --- |
| Force or torque | Load, friction, safety factor, working pressure |
| Stroke and speed | Cycle time, valve and tubing capacity, cushioning |
| Mounting | Foot, flange, clevis, trunnion; side loading tolerance |
| Environment | Temperature, washdown, corrosive atmosphere, ATEX zone, cleanroom |
| Coil voltage and duty | 24 VDC, 110/230 VAC; continuous-duty rating; power consumption |
| Response time | Coil pull-in and drop-out times, typically milliseconds |
| Fail-safe state | Spring-return vs double-acting; NC vs NO |
| Media compatibility | Air only, or also vacuum, water, or inert gas; seal material |
| Interface | Individual valve, manifold, valve island, or fieldbus node |

### Fail-Safe Design

- Define the **safe state** for each actuator on loss of power and loss of air (for example, gripper opens or holds, valve closes).
- Use **spring-return** actuators or **fail-safe accumulators** where a defined position is needed on air loss.
- For hazardous motion, use **dual-channel safety valves** or **safety exhaust valves** with monitoring, coordinated with a safety PLC or safety relay. Machinery safety functions must follow the applicable standards (for example, ISO 13849-1); these are not achieved by standard PLC logic alone.
- Include a **lockable exhaust valve** for lockout/tagout of stored pneumatic energy.
- Consider a **soft-start valve** so cylinders do not move abruptly on repressurization.

### Troubleshooting

| Symptom | Possible Causes | Checks |
| --- | --- | --- |
| Valve does not shift | No coil voltage, burned coil, low air pressure, contamination, pilot pressure below minimum | Verify output LED, measure coil voltage and resistance, check supply pressure |
| Coil overheats | Over-voltage, continuous duty on an intermittent-rated coil, ambient heat, incorrect coil type | Compare voltage with the nameplate, check duty rating |
| Cylinder slow | Undersized tubing or valve, over-restricted flow control, low pressure, leaks, high friction | Measure pressure at the cylinder, inspect tubing and fittings |
| Cylinder jerky | Stick-slip friction, moisture, contaminated or missing lubrication, unsuitable speed setting | Check air quality, switch to meter-out control |
| Position sensor not detected | Sensor misaligned, wrong sensor type, wiring fault | Check the sensor LED, reposition along the barrel |
| Air leakage | Worn seals, loose fittings, damaged tubing | Use leak detection spray, listen for hissing |
| Valve sticks after idle period | Varnish, contamination, incompatible lubricant | Clean or replace, verify air quality |
| Both coils energized on a double-solenoid valve | Programming error or output wiring fault | Add interlock logic, review the logic |
| Intermittent PLC output failure | Missing suppression causing noise or arcing | Add flyback diode or RC snubber |

Measuring coil resistance can confirm coil health: an open circuit reads very high resistance, while a shorted winding reads well below the specified value.

### Maintenance Practices

- Maintain the air supply: drain filters, check regulator settings, and replace filter elements on schedule.
- Inspect tubing, fittings, and seals for wear and leakage.
- Cycle-count critical valves and cylinders (a PLC counter can track this) to schedule preventive replacement.
- Use consistent, manufacturer-approved lubricant only where the component requires it.
- Record baseline travel times; growing travel times indicate wear, leaks, or restriction.

### Common Pitfalls

- Omitting suppression on inductive loads, which damages outputs and injects noise.
- Exceeding the per-point or per-module output current rating of the PLC.
- Using a double-solenoid valve without considering the state at power-up or after an emergency stop.
- Assuming a pneumatic actuator holds position under load when air is lost.
- Controlling motion by fixed timers alone, without sensor confirmation.
- Under-sizing tubing and valves, which limits cylinder speed.
- Treating a standard PLC output as a safety function.
- Ignoring a pilot-operated valve's minimum operating pressure differential.
- Not accounting for stored pneumatic energy during maintenance.

### Conclusion

Solenoid valves give a PLC electrical control over compressed air, and pneumatic actuators turn that air into motion. Robust designs pair correct valve selection (ways, positions, default state, and pilot type) with properly sized actuators, protected outputs, feedback sensing, defined fail-safe states, and sensor-confirmed sequence logic. Specific ratings, response times, and fault behaviors vary by manufacturer and product, so datasheets and applicable safety standards remain the authoritative references.

**Related Topics**

- Hydraulic actuators and directional control valves
- Electric actuators and motor starters
- Proportional and servo-pneumatic valves
- Pneumatic and electro-pneumatic circuit diagrams (ISO 1219)
- Safety relays and machine safety functions (ISO 13849-1)
- Valve island fieldbus integration and IO-Link
- Discrete output module selection and sourcing/sinking wiring
- Sequential control with GRAFCET and state machines
- Vacuum handling and gripper design
- Predictive maintenance using cycle counts and travel-time monitoring