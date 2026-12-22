## Pneumatic Cylinders and Grippers


### Overview

Pneumatic cylinders convert compressed-air energy into linear motion. Pneumatic grippers are specialized actuators that use the same principle to open and close fingers (jaws) for holding parts. In PLC-based machines they are the "muscles" of pick-and-place units, clamping stations, pushers, sorters, stoppers, and assembly cells. The PLC controls them through **solenoid valves** (outputs) and monitors them through **position sensors** (inputs), usually magnetic or inductive proximity sensors.

A typical pneumatic actuator loop looks like this:

1. The PLC energizes a valve coil (digital output).
2. The valve redirects compressed air to one chamber of the cylinder or gripper and exhausts the other.
3. The piston moves, driven by the pressure difference.
4. An end-position sensor switches (digital input).
5. The PLC program sees the sensor, confirms the motion, and advances the sequence.

### Fundamentals

**Working principle.** Compressed air at a typical working pressure of 4–8 bar (commonly 6 bar, or 0.6 MPa) acts on a piston surface. The force is the pressure multiplied by the effective piston area. Because air is compressible, pneumatic motion is fast and cheap but has limited stiffness, so it is poorly suited for intermediate positioning under variable load.

**Air preparation.** A filter-regulator-lubricator (FRL) unit, or a filter-regulator for lube-free components, conditions the supply. Typical goals are clean, dry air at a regulated and stable pressure. Always follow the component datasheet for air quality and lubrication requirements.

**Graphical symbols.** Circuit diagrams use ISO 1219-1 symbols. A cylinder is drawn as a rectangle with a piston and rod. A valve is drawn as adjacent squares, one per switching position, labeled "5/2" for 5 ports and 2 positions, with port labels following ISO 5599 (P for supply, A and B for work ports, R and S for exhaust).

### Cylinder Types

| Type | Description | Typical use |
| --- | --- | --- |
| Single-acting, spring return | Air drives one direction, spring returns | Clamping, light pushers, safe fallback position |
| Single-acting, spring extend | Spring extends, air retracts | Stoppers, normally-extended locks |
| Double-acting | Air drives both directions | General-purpose actuation, the most common type |
| Double-acting, through-rod | Rod on both sides, equal forces both ways | Balanced force, mounting of sensors or limit cams |
| Compact / short-stroke | Short body, large bore | Tight installation space |
| Guided cylinders | Piston rod plus guide rods or bearings | Resisting side loads and torque (Z-axis lifts) |
| Rodless (magnetic coupling, mechanical slot, cable) | Carriage moves along the barrel | Long strokes in compact length |
| Tandem | Two pistons in series | Higher force from a small bore |
| Multi-position (back-to-back) | Two cylinders joined | Three discrete positions |
| Rotary actuators (vane, rack-and-pinion) | Produce rotation (for example 90° or 180°) | Flipping, indexing |
| Bellows / diaphragm | Flexible element | Short stroke, high force, low friction |
| Telescopic | Nested stages | Long stroke from a short retracted length |

### Cylinder Anatomy and Key Specifications

**Main components:** barrel (tube), piston with seals and a magnet ring (for sensing), piston rod, end caps, ports, cushioning elements, and mounting (foot, flange, clevis, trunnion).

**Key specifications to read from a datasheet:**

- **Bore** (D) and **rod diameter** (d). Common bores are 8, 10, 12, 16, 20, 25, 32, 40, 50, 63, 80, 100, 125, 160, 200, 250, and 320 mm.
- **Stroke** (L).
- **Operating pressure range.**
- **Cushioning type:** elastic (rubber bumpers) or adjustable pneumatic cushioning.
- **Permitted speed and mass range.**
- **Mounting style and permitted side load.**
- **Temperature range and seal material.**

### Sizing and Calculations

**Theoretical force.** The cap (extend) side has the full piston area:

$$F_{ext} = P \cdot A_{piston} = P \cdot \frac{\pi D^2}{4}$$

The rod side has an annular area, so the retract force is smaller:

$$F_{ret} = P \cdot A_{annulus} = P \cdot \frac{\pi (D^2 - d^2)}{4}$$

Real output force is lower because of seal friction and the back-pressure on the exhaust side. A widely used planning assumption is an efficiency factor of roughly 0.85–0.95, but the true value depends on seals, speed, and pressure, so use the manufacturer's force tables where available.

**Speed.** Piston speed relates to the volumetric flow at working pressure:

$$v = \frac{Q}{A}$$

In practice, speed is limited by the valve flow capacity, tubing size, exhaust throttling, and cushioning.

**Air consumption per stroke** (converted to free air, in normal liters):

$$V_{free} = A \cdot L \cdot \frac{P_{gauge} + P_{atm}}{P_{atm}}$$

**Rod buckling.** Long strokes with compressive loading can buckle the rod. The Euler critical load is:

$$F_{cr} = \frac{\pi^2 E I}{(K L)^2}, \quad I = \frac{\pi d^4}{64}$$

where $E$ is the elastic modulus of the rod material, $K$ is a factor that depends on the mounting (end fixity), and $L$ is the free length. Always use the manufacturer's stroke-versus-load diagram for final selection.

**Cushioning energy.** The kinetic energy of the moving mass at end of stroke must stay below the cushion capacity in the datasheet:

$$E_k = \tfrac{1}{2} m v^2$$

**Example: sizing a double-acting cylinder**

Given: bore $D=40$ mm, rod $d=16$ mm, pressure 6 bar (600000 Pa), stroke 100 mm, efficiency assumed as 0.9, target speed 0.5 m/s, 30 cycles per minute.

- Piston area: $A=\pi(0.04)^2/4 \approx 1.257\times10^{-3}$ m²
- Annulus area: $A_{ann}=\pi(0.04^2-0.016^2)/4 \approx 1.056\times10^{-3}$ m²
- Theoretical extend force: $600000 \times 1.257\times10^{-3} \approx 754$ N
- Theoretical retract force: $600000 \times 1.056\times10^{-3} \approx 633$ N
- With 0.9 efficiency: about 679 N extend, 570 N retract
- Flow at 0.5 m/s extend: $Q = 1.257\times10^{-3} \times 0.5 \approx 6.28\times10^{-4}$ m³/s, about 37.7 L/min at working pressure. Converted to free air with a pressure ratio of about 6.92 (7.013 bar absolute over 1.013 bar), that is roughly 261 NL/min.
- Air per cycle: extend $0.1257$ L plus retract $0.1056$ L is about $0.231$ L at pressure, which is about $1.60$ NL of free air. At 30 cycles per minute that is about 48 NL/min (excluding tubing and valve dead volume).

**Output:** the 40 mm cylinder can theoretically move loads up to roughly 570–680 N of axial force (after the assumed losses) at 6 bar. A real selection should add a safety margin, since motion under load needs additional force reserve.

### Controlling Cylinders: Valves and Flow

**Directional control valves.**

| Valve | Behavior | Notes |
| --- | --- | --- |
| 3/2, normally closed | Pressurizes or exhausts one port | Single-acting cylinders |
| 5/2, single solenoid, spring return | Returns to rest when the coil is off | Fallback position on power loss |
| 5/2, double solenoid (bistable) | Keeps its last position when both coils are off | Holds position on power loss but not on air loss |
| 5/3, closed center | All ports blocked in center | Stops mid-stroke, though drift occurs because air is compressible |
| 5/3, exhaust center | Both work ports vented | Cylinder floats, useful for manual positioning |
| 5/3, pressure center | Both work ports pressurized | Balanced, useful for differential-area cylinders |

**Speed control.** For double-acting cylinders, **meter-out** flow control (throttling the exhaust air) is the usual choice because it gives stable speed under varying load. Meter-in is common for single-acting cylinders. **Quick-exhaust valves** speed up the return stroke by venting directly near the cylinder.

**Double-solenoid rule.** Never energize both coils of a bistable valve at the same time. Implement a software interlock so only one coil is ever on, and decide which coil dominates if both commands arise.

### Position Sensing

Cylinders with a magnet ring on the piston can use external sensors mounted in the barrel T-slot or on a tie-rod mount.

| Sensor type | Characteristics |
| --- | --- |
| Reed switch | Mechanical contact, 2-wire, simple, sensitive to inductive loads and inrush |
| Hall-effect / magnetoresistive (solid-state) | 3-wire PNP or NPN, no contact wear, fast |
| Inductive proximity (for non-magnetic setups) | Senses metal targets or cams |
| Analog position (IO-Link or analog) | Continuous stroke feedback for diagnostics or proportional systems |

**Wiring reminders.** A 3-wire PNP sensor sources +24 V to a sinking PLC input when active. Check that the sensor and PLC input types match (PNP with sourcing/sinking input rules). Reed sensors may need series resistors or current limiting for high-capacitance cables, so follow datasheet guidance.

**Common pitfalls:**

- Sensors on neighboring cylinders can be triggered by stray magnetic fields.
- Hysteresis means the switching point differs between approach and retreat.
- Sensors mounted too close to ferromagnetic material can drift in sensitivity.

### Pneumatic Grippers

**Common gripper types.**

| Type | Motion | Typical use |
| --- | --- | --- |
| Parallel (2-finger) | Fingers move in parallel, linearly | Rectangular parts, trays, general pick-and-place |
| Parallel (3-finger) | Three fingers move radially | Self-centering of round parts |
| Angular | Fingers pivot through an angle | Large opening for bulky parts |
| Radial / pivoting (toggle lever) | Fingers swing | Gripping while clearing a workspace |
| Concentric (3-finger or 4-finger) | Fingers close towards a center | Cylindrical parts, tubes, bottle caps |
| Vacuum (suction cup, Venturi ejector) | No fingers, uses suction | Flat or smooth parts, sheets, packaging |

**Internal mechanisms** include wedge-hook, scotch-yoke, lever, rack-and-pinion, and roller-wedge designs. The mechanism determines gripping force, stroke, finger guide quality, and permitted finger loads.

**Single-acting versus double-acting grippers.** A single-acting gripper uses a spring for the return motion. A spring-closed gripper is normally closed (NC), so it keeps holding a part when air is lost, which can be an advantage. A double-acting gripper uses air for both opening and closing and gives higher, adjustable force, but it releases (or may move unpredictably) on total air loss unless protected with check valves or a spring assist.

**Calculating the required gripping force.** For a friction (force-fit) grip, the gripping force per finger must satisfy:

$$F_G = \frac{m (g + a) \cdot S}{n \cdot \mu}$$

where:

- $m$ is the part mass in kg
- $g$ is gravity (9.81 m/s²)
- $a$ is the peak acceleration of the handling motion in m/s²
- $S$ is a safety factor (a value of 2 or more is common, higher for critical applications)
- $n$ is the number of contact surfaces sharing the load
- $\mu$ is the friction coefficient between finger pad and part

For form-fit grips, where the finger geometry mechanically encloses the part, the required force can be much lower, but finger design becomes part-specific.

**Example: gripper force check**

Given: part mass 0.5 kg, peak acceleration 5 m/s², $\mu=0.2$, $S=2$, two contact faces ($n=2$).

$$F_G = \frac{0.5 \times (9.81 + 5) \times 2}{2 \times 0.2} \approx 37 \text{ N per finger}$$

**Output:** a gripper must deliver at least about 37 N per finger at the actual finger length and operating pressure. Gripping force specifications in datasheets are usually given at a reference pressure (often 6 bar) and a reference finger length, and they drop as finger length increases because of the lever effect. Check the datasheet's force-versus-finger-length and permitted moment/load diagrams.

**Finger design tips.** Keep fingers as light and as short as practical, since added mass and length reduce effective speed, force, and lifetime. Use rubber or polyurethane pads for higher friction, and size the finger stroke so it never reaches the end stop when holding a part (so the part is truly clamped, not bottoming out).

**Vacuum grippers (related).** Suction systems use a Venturi ejector or vacuum pump, a suction cup, and a vacuum switch. The PLC energizes the vacuum valve to pick, reads the vacuum switch to confirm a part is held, and uses a short blow-off pulse to release. The holding force is approximately the pressure differential times the cup area, reduced by a safety factor for leaks and dynamic loads.

**Electric and IO-Link grippers** offer adjustable force and stroke, position feedback, and diagnostics, and are alternatives when flexibility outweighs the simplicity and cost of pneumatics.

### PLC Integration

**Typical I/O assignment for a pick-and-place unit.**

| Address | Tag | Description |
| --- | --- | --- |
| %IX0.0 | PB_Start | Start pushbutton |
| %IX0.1 | PB_Reset | Fault reset pushbutton |
| %IX0.2 | S_PartAtPick | Part-present sensor at pick position |
| %IX0.3 | B_Z_Up | Z cylinder retracted (up) |
| %IX0.4 | B_Z_Down | Z cylinder extended (down) |
| %IX0.5 | B_X_Pick | X cylinder retracted (pick position) |
| %IX0.6 | B_X_Place | X cylinder extended (place position) |
| %IX0.7 | B_Grip_Open | Gripper fully open |
| %IX1.0 | B_Grip_Part | Gripper closed with part held |
| %IX1.1 | B_Grip_Closed | Gripper fully closed (no part) |
| %IX1.2 | PS_AirOK | Supply pressure switch |
| %QX0.0 | Y_Z_Down | Z valve coil |
| %QX0.1 | Y_X_Place | X valve coil |
| %QX0.2 | Y_Grip_Close | Gripper valve coil |

**Electrical notes.** Solenoid valve coils typically draw on the order of 1–3 W at 24 V DC, but confirm the value on the datasheet and compare it to the PLC output rating. Integrated surge protection and indicator LEDs are common on modern coils. Valves are often grouped on a **valve manifold or valve terminal**, which can be connected through fieldbus (PROFINET, EtherNet/IP, EtherCAT) or IO-Link to cut wiring.

**Illustration of cylinder, valve, and sensor arrangement**

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 260" width="640" height="260" role="img">
<title>Double-Acting Cylinder with 5/2 Valve and End Sensors (svg_diagram)</title>
<rect width="640" height="260" fill="white" />
<text x="320" y="22" text-anchor="middle" font-family="Arial" font-size="14" font-weight="bold">Double-Acting Cylinder, 5/2 Valve and End Sensors (svg_diagram)</text>
<rect x="225" y="45" width="150" height="40" fill="#f2f2f2" stroke="#333" stroke-width="2" />
<text x="300" y="70" text-anchor="middle" font-family="Arial" font-size="12">5/2 valve, coil Y1</text>
<path d="M 255 85 V 105 H 175 V 130" fill="none" stroke="#333" stroke-width="2" />
<path d="M 345 85 V 105 H 385 V 130" fill="none" stroke="#333" stroke-width="2" />
<text x="120" y="100" font-family="Arial" font-size="11">A (cap end)</text>
<text x="395" y="100" font-family="Arial" font-size="11">B (rod end)</text>
<text x="390" y="65" font-family="Arial" font-size="11">P: 6 bar supply, R/S: exhaust</text>
<rect x="150" y="130" width="260" height="60" fill="#eef3ff" stroke="#333" stroke-width="2" />
<rect x="152" y="130" width="12" height="60" fill="#666" stroke="#333" />
<rect x="164" y="152" width="356" height="16" fill="#bbb" stroke="#333" />
<rect x="160" y="196" width="26" height="14" fill="#cfeccf" stroke="#333" />
<rect x="380" y="196" width="26" height="14" fill="#cfeccf" stroke="#333" />
<text x="173" y="226" text-anchor="middle" font-family="Arial" font-size="11">B1 retracted</text>
<text x="393" y="226" text-anchor="middle" font-family="Arial" font-size="11">B2 extended</text>
<text x="320" y="250" text-anchor="middle" font-family="Arial" font-size="11">Y1 on: P to A, B exhausts (extend). Y1 off: spring returns, P to B (retract).</text>
</svg>

**Ladder logic example (single-solenoid 5/2 with timeout).**

```text
Rung 1: Extend with seal-in, stop when extended sensor is reached
|--+--[ START_PB ]--[ B1_RET ]--+--[/ B2_EXT ]--[/ FAULT ]--( Y1_EXTEND )--|
|  |                            |
|  +--[ Y1_EXTEND ]-------------+

Rung 2: Travel-time supervision
|--[ Y1_EXTEND ]--[/ B2_EXT ]--( TON  T_EXT  PT:=T#2S )--|

Rung 3: Latch fault on timeout
|--+--[ T_EXT.Q ]--+--[/ RESET_PB ]--( FAULT )--|
|  |                |
|  +--[ FAULT ]-----+
```

The seal-in branch is drawn parallel to both the start button and the retracted sensor, because the retracted sensor opens as soon as the piston leaves its home position.

**Structured Text function block for a double-acting cylinder** (IEC 61131-3; syntax details can vary slightly by vendor):

```text
FUNCTION_BLOCK FB_Cylinder
VAR_INPUT
    bExtend   : BOOL;           // command: TRUE = extend, FALSE = retract
    bSensRet  : BOOL;           // retracted-end sensor
    bSensExt  : BOOL;           // extended-end sensor
    bReset    : BOOL;           // fault reset
    tTimeout  : TIME := T#2S;   // maximum allowed travel time
END_VAR
VAR_OUTPUT
    bValveExt : BOOL;           // valve coil output
    bIsRet    : BOOL;           // confirmed retracted
    bIsExt    : BOOL;           // confirmed extended
    bBusy     : BOOL;           // moving toward commanded position
    bFault    : BOOL;           // latched fault
    iFaultCode: INT;            // 1 = extend timeout, 2 = retract timeout, 3 = both sensors active
    tTravel   : TIME;           // last observed travel time (approximate)
END_VAR
VAR
    tonTravel : TON;
    bAtTarget : BOOL;
END_VAR

IF bReset THEN
    bFault := FALSE;
    iFaultCode := 0;
END_IF;

// Plausibility: both end sensors active at once is not physically valid
IF bSensRet AND bSensExt THEN
    bFault := TRUE;
    iFaultCode := 3;
END_IF;

bAtTarget := (bExtend AND bSensExt) OR ((NOT bExtend) AND bSensRet);

tonTravel(IN := (NOT bAtTarget) AND (NOT bFault), PT := tTimeout);

IF tonTravel.Q AND (NOT bFault) THEN
    bFault := TRUE;
    IF bExtend THEN
        iFaultCode := 1;
    ELSE
        iFaultCode := 2;
    END_IF;
END_IF;

IF NOT bAtTarget THEN
    tTravel := tonTravel.ET;    // last value before arrival approximates travel time
END_IF;

// Fault behavior is application-specific; here the valve drops to its spring-return state
bValveExt := bExtend AND (NOT bFault);
bIsRet    := bSensRet AND (NOT bSensExt);
bIsExt    := bSensExt AND (NOT bSensRet);
bBusy     := (NOT bAtTarget) AND (NOT bFault);
END_FUNCTION_BLOCK
```

**Structured Text function block for a gripper with part detection:**

```text
FUNCTION_BLOCK FB_Gripper
VAR_INPUT
    bClose      : BOOL;           // TRUE = close, FALSE = open
    bSensOpen   : BOOL;           // fully open
    bSensPart   : BOOL;           // closed on a part (mid-stroke window sensor)
    bSensClosed : BOOL;           // fully closed, meaning no part between fingers
    bReset      : BOOL;
    tTimeout    : TIME := T#1S;
END_VAR
VAR_OUTPUT
    bValveClose : BOOL;
    bOpen       : BOOL;
    bGripped    : BOOL;           // part held
    bMissed     : BOOL;           // closed fully with no part
    bFault      : BOOL;
    iFaultCode  : INT;            // 1 = timeout
END_VAR
VAR
    tonGrip     : TON;
    bAtTarget   : BOOL;
END_VAR

IF bReset THEN
    bFault := FALSE;
    iFaultCode := 0;
END_IF;

bAtTarget := (bClose AND (bSensPart OR bSensClosed)) OR ((NOT bClose) AND bSensOpen);
tonGrip(IN := (NOT bAtTarget) AND (NOT bFault), PT := tTimeout);

IF tonGrip.Q AND (NOT bFault) THEN
    bFault := TRUE;
    iFaultCode := 1;
END_IF;

bValveClose := bClose;      // the sequencer decides what to do on fault, so a held part is not dropped here
bOpen       := bSensOpen;
bGripped    := bClose AND bSensPart AND (NOT bSensClosed);
bMissed     := bClose AND bSensClosed;
END_FUNCTION_BLOCK
```

The meaning of "part sensor" and "fully closed sensor" depends on how the sensors are mounted on the gripper, so verify the logic against the actual stroke geometry.

**Structured Text sequencer for a pick-and-place unit:**

```text
PROGRAM PickPlace
VAR
    fbZ      : FB_Cylinder;
    fbX      : FB_Cylinder;
    fbGrip   : FB_Gripper;
    iStep    : INT := 0;
    tonDwell : TON;
    nCycles  : UDINT;
END_VAR

CASE iStep OF
    0:  // Idle, outputs retracted/open
        fbZ.bExtend := FALSE;
        fbX.bExtend := FALSE;
        fbGrip.bClose := FALSE;
        IF PB_Start AND PS_AirOK AND fbZ.bIsRet AND fbX.bIsRet AND fbGrip.bOpen THEN
            iStep := 10;
        END_IF;

    10: // Wait for part
        IF S_PartAtPick THEN iStep := 20; END_IF;

    20: // Lower Z
        fbZ.bExtend := TRUE;
        IF fbZ.bIsExt THEN iStep := 30; END_IF;

    30: // Close gripper
        fbGrip.bClose := TRUE;
        IF fbGrip.bGripped THEN
            iStep := 40;
        ELSIF fbGrip.bMissed THEN
            iStep := 900;       // no part picked
        END_IF;

    40: // Raise Z
        fbZ.bExtend := FALSE;
        IF fbZ.bIsRet THEN iStep := 50; END_IF;

    50: // Move X to place position
        fbX.bExtend := TRUE;
        IF fbX.bIsExt THEN iStep := 60; END_IF;

    60: // Lower Z at place position
        fbZ.bExtend := TRUE;
        IF fbZ.bIsExt THEN iStep := 70; END_IF;

    70: // Open gripper
        fbGrip.bClose := FALSE;
        IF fbGrip.bOpen THEN iStep := 80; END_IF;

    80: // Raise Z
        fbZ.bExtend := FALSE;
        IF fbZ.bIsRet THEN iStep := 85; END_IF;

    85: // Return X to pick position
        fbX.bExtend := FALSE;
        IF fbX.bIsRet THEN
            nCycles := nCycles + 1;
            iStep := 0;
        END_IF;

    900: // Fault state, commands are held and recovery needs an operator reset
        IF PB_Reset THEN
            // Operator must restore the machine to a safe home state, then restart
            iStep := 0;
        END_IF;
END_CASE;

// Interlock and fault detection
IF (NOT PS_AirOK) OR fbZ.bFault OR fbX.bFault OR fbGrip.bFault THEN
    iStep := 900;
END_IF;

// Function block calls after the sequence logic
fbZ(bSensRet := B_Z_Up,   bSensExt := B_Z_Down,   bReset := PB_Reset);
fbX(bSensRet := B_X_Pick, bSensExt := B_X_Place,  bReset := PB_Reset);
fbGrip(bSensOpen := B_Grip_Open, bSensPart := B_Grip_Part,
       bSensClosed := B_Grip_Closed, bReset := PB_Reset);

Y_Z_Down     := fbZ.bValveExt;
Y_X_Place    := fbX.bValveExt;
Y_Grip_Close := fbGrip.bValveClose;
END_PROGRAM
```

In this pattern, each command variable stays at its last assigned value until another step changes it, which is why Step 0 clears all of them.

**State machine diagram**

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> WaitPart: Start and home conditions OK
    WaitPart --> LowerZPick: Part present
    LowerZPick --> CloseGrip: Z down confirmed
    CloseGrip --> RaiseZPick: Part gripped
    CloseGrip --> Fault: Gripper fully closed (no part)
    RaiseZPick --> MoveXPlace: Z up confirmed
    MoveXPlace --> LowerZPlace: X at place
    LowerZPlace --> OpenGrip: Z down confirmed
    OpenGrip --> RaiseZPlace: Gripper open
    RaiseZPlace --> ReturnX: Z up confirmed
    ReturnX --> Idle: X at pick, cycle counted
    Idle --> Fault: Air loss or timeout
    WaitPart --> Fault: Air loss or timeout
    Fault --> Idle: Operator reset
```

**Predictive diagnostics.** Because the PLC measures travel time on every stroke, it can store a baseline and flag drift, for example when the measured time deviates from the commissioning value by a configured percentage. Rising travel time often indicates leakage, worn seals, clogged filters, restricted exhaust throttles, or increased friction. The threshold is application-specific, so choose it from observed data. A cycle counter also supports maintenance based on actual use.

### Safety Considerations

- **Loss of air or power.** Decide the safe state for each actuator. A spring-return 5/2 valve gives a defined position on power loss. A bistable valve holds its position on power loss, but a double-acting gripper can release a part when air is lost, so consider spring-assisted grippers, check valves, or a dump-valve strategy for hanging loads.
- **Stored energy.** Compressed air in tubing and cylinders remains after the supply is off. Provide a lockable, exhausting shutoff valve and a controlled way to release pressure for maintenance.
- **Soft-start / dump valves.** Gradual pressurization avoids sudden uncontrolled motion on startup.
- **Pinch and crush hazards.** Grippers and cylinders can deliver injurious force even at low pressure, so guard them and perform a risk assessment. Standard references include ISO 4414 (general rules for pneumatic systems) and ISO 13849-1 for safety-related control functions. Safety functions should use properly rated safety components, not ordinary PLC logic alone.
- **Mid-stroke stop.** Do not rely on closed-center 5/3 valves to hold a vertical load, since air leaks and compressibility cause drift.
- **Overpressure.** Keep regulator settings within the component rating, and protect circuits with pressure relief where required.

Behavior in these situations varies by component, valve type, and installation, so verify against the manufacturer's documentation and the machine's risk assessment.

### Diagnostics and Troubleshooting

| Symptom | Possible causes | Checks |
| --- | --- | --- |
| Cylinder does not move | No air, valve not energized, blocked exhaust, overload | Pressure gauge, coil LED and voltage, manual override on the valve |
| Slow or jerky motion | Leakage, low pressure, undersized tubing or valve, stick-slip from poor lubrication | Compare travel time with baseline, check fittings, check flow controls |
| Hard impact at end of stroke | Cushioning too light or set wrong, mass or speed too high | Adjust cushion screws, add shock absorbers, reduce speed |
| Sensor does not trigger | Mispositioned sensor, weak magnet, wiring or PNP/NPN mismatch | Move the sensor, check the LED, measure the signal at the PLC input |
| Both sensors on at once | Wiring mix-up, sensor shifted, stray magnetic field | Isolate each sensor, check wiring and location |
| Gripper loses the part | Insufficient force, long fingers, worn pads, low pressure | Recompute force, shorten fingers, replace pads, check pressure |
| Gripper reports missed part | Part absent, sensor window wrongly positioned | Verify sensor mounting and stroke geometry |
| Air leaks | Worn piston or rod seals, damaged fittings | Soapy-water test, replace seals or fittings |
| Valve coil burnout | Wrong voltage, continuous duty beyond rating, no surge protection | Check rated voltage, duty cycle, and suppression |

### Standards and Reference

Verify the current edition of each standard before use.

| Standard | Scope |
| --- | --- |
| ISO 15552 | Dimensions of profile-barrel pneumatic cylinders (for larger bores) |
| ISO 6432 | Dimensions of small round-body cylinders |
| ISO 21287 | Compact cylinders |
| ISO 5599 | Pneumatic valve mounting interfaces and port markings |
| ISO 1219-1 | Graphical symbols for fluid power |
| ISO 4414 | General safety rules for pneumatic systems |
| ISO 13849-1 | Safety-related parts of control systems |
| IEC 61131-3 | PLC programming languages |

### Best Practices

- Use **meter-out** throttling on double-acting cylinders and tune speeds with cushioning in mind.
- Match the actuator to the load with margin, and use guided cylinders for side loads.
- Place sensors at both ends of every cylinder, plus gripper position sensing where part presence matters.
- Supervise every move with a **timeout** and sensor plausibility checks, and report distinct fault codes.
- Interlock bistable valve coils and gate motion on a supply-pressure switch.
- Wrap actuators in reusable function blocks so every cylinder and gripper has the same command, status, and fault interface.
- Use a step-based state machine that advances only on sensor confirmation, never on timers alone, except for deliberate process dwell times.
- Keep an air-supply and valve schematic with tag names that match the PLC I/O list.
- Record cycle counts and travel times to schedule maintenance.

**Key Points**

- Cylinder force is $F=P\cdot A$, with the retract force lower on double-acting cylinders because of the rod's area.
- Cylinders are controlled with solenoid valves and monitored with end-position sensors, and the PLC closes the loop by waiting for sensor confirmation.
- Gripper selection depends on part mass, acceleration, friction, safety factor, finger length, and the failure state on air loss.
- Reusable function blocks with timeouts and plausibility checks make pneumatic sequences robust and easy to diagnose.
- Safety depends on defining safe states for air loss and power loss and on proper guarding and risk assessment.

**Conclusion**

Pneumatic cylinders and grippers combine simple mechanics, low cost, and fast motion with straightforward PLC control. Good designs size the actuator from force, speed, and consumption calculations, choose valves to give the right fallback behavior, and add reliable sensing so that every motion is verified by the program. Modular function blocks, timeout supervision, and travel-time monitoring turn a basic pneumatic circuit into a diagnosable, maintainable automation element.

**Related Topics**

- Pneumatic directional control valves and valve terminals
- Vacuum generation, suction cups, and Venturi ejectors
- Flow control, quick-exhaust circuits, and air-consumption optimization
- Hydraulic cylinders and force-multiplication circuits
- Proportional and servo-pneumatic positioning
- IO-Link integration for smart valves, sensors, and grippers
- Electric grippers and linear actuators compared with pneumatics
- Safety functions for pneumatic systems (ISO 13849-1, ISO 4414)
- Sequential function chart (SFC/GRAFCET) programming of pneumatic sequences
- Predictive maintenance using cycle and travel-time data