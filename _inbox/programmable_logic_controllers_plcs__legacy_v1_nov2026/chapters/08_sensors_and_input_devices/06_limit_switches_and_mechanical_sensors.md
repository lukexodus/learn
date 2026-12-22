## Limit Switches and Mechanical Sensors

### Introduction

A **limit switch** is an electromechanical device that detects the presence or position of an object through **physical contact**. A moving part (a machine slide, a cam, a door, a product on a conveyor) pushes an **actuator** (lever, plunger, rod, or wobble stick). The actuator moves an internal **switching mechanism** that opens or closes electrical contacts. The contacts are wired to a PLC discrete input, to a safety relay, or directly in a control circuit.

**Mechanical sensors** is the broader family of contact-based detection devices. It includes basic limit switches, snap-action microswitches, rotary cam (geared) limit switches, pressure and vacuum switches with mechanical elements, float switches, paddle and rotary level switches, tilt and rolling-ball switches, pull-cord and belt-misalignment switches, bumper and safety edge switches, and mechanical pushbutton-type detection devices.

Despite the spread of non-contact sensors, mechanical sensors remain widely used because they are simple, inexpensive, tolerant of electrical noise, capable of switching substantial AC or DC loads directly, visible and testable by hand, and independent of target material, color, or conductivity.

**Key Points**

- A limit switch reports a **binary mechanical event**: the actuator is either operated or released, and the **operating point** is defined by the travel of the actuator, not by distance in air.
- **Contact configuration** (NO, NC, or both) and the choice of which contact the PLC reads determine **fail-safe behavior**. A broken wire or failed contact should drive the system to a safe state.
- Mechanical contacts **bounce** on closing and opening, so the PLC program or input filter must debounce the signal.
- Contact life depends heavily on the **electrical load**. Switching low-level signals needs gold-plated or dry-circuit contacts, and switching inductive loads needs arc suppression.
- Mechanical switches wear, so **actuator travel, over-travel, and approach speed** must be matched to the device ratings.
- Ratings, travel values, and life figures quoted here are typical. Behavior varies by manufacturer and model, so consult the datasheet.

---

### Operating Principle

#### Basic Mechanism

When an external force moves the actuator, the motion is transferred to the contact assembly. Contacts change state at a specific actuator position and return to their original state when the force is removed.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 300" width="700" height="300" font-family="sans-serif" font-size="13">
<text x="350" y="24" text-anchor="middle" font-weight="bold" fill="currentColor">Limit Switch Functional Blocks (svg_diagram)</text>
<rect x="40" y="110" width="110" height="60" rx="6" fill="none" stroke="#888" stroke-width="2" />
<text x="95" y="135" text-anchor="middle" fill="currentColor">Moving part</text>
<text x="95" y="153" text-anchor="middle" fill="currentColor">(cam / dog)</text>
<rect x="200" y="110" width="110" height="60" rx="6" fill="none" stroke="#888" stroke-width="2" />
<text x="255" y="145" text-anchor="middle" fill="currentColor">Actuator</text>
<rect x="360" y="110" width="110" height="60" rx="6" fill="none" stroke="#888" stroke-width="2" />
<text x="415" y="135" text-anchor="middle" fill="currentColor">Switching</text>
<text x="415" y="153" text-anchor="middle" fill="currentColor">mechanism</text>
<rect x="520" y="110" width="110" height="60" rx="6" fill="none" stroke="#888" stroke-width="2" />
<text x="575" y="135" text-anchor="middle" fill="currentColor">Contact block</text>
<text x="575" y="153" text-anchor="middle" fill="currentColor">NO / NC</text>
<line x1="150" y1="140" x2="198" y2="140" stroke="#888" stroke-width="2" marker-end="url(#la)" />
<line x1="310" y1="140" x2="358" y2="140" stroke="#888" stroke-width="2" marker-end="url(#la)" />
<line x1="470" y1="140" x2="518" y2="140" stroke="#888" stroke-width="2" marker-end="url(#la)" />
<line x1="630" y1="140" x2="680" y2="140" stroke="#888" stroke-width="2" marker-end="url(#la)" />
<text x="655" y="128" text-anchor="middle" fill="currentColor">to PLC</text>
<text x="350" y="230" text-anchor="middle" fill="currentColor">Force and travel in, electrical state change out</text>
<text x="350" y="252" text-anchor="middle" fill="currentColor">Return spring restores the contacts on release</text>
</svg>

#### Switching Mechanisms

| Mechanism | Description | Characteristics |
| --- | --- | --- |
| **Snap-action** | A spring (often a snap-over leaf or toggle) flips the contacts rapidly at a fixed actuator position, independent of actuator speed | Fast, consistent contact pressure, minimal arcing time, small differential travel |
| **Slow-action (creep)** | Contacts move at the same speed as the actuator | Contact speed depends on approach speed, so arcing is longer. Used for low-power circuits and some NC-opening designs |
| **Dependent-operation (positive-opening)** | Actuator force directly separates welded or stuck NC contacts | Required for safety functions that rely on NC contacts |
| **Maintained (latching)** | Remains in the operated state until reset by a second actuation or by a reset mechanism | Used for presence detection that holds state |

#### Key Travel Terms

| Term | Meaning |
| --- | --- |
| **Free position** | Actuator position with no external force |
| **Pretravel (PT)** | Actuator travel from the free position to the point where the contacts change state |
| **Operating point (OP)** | The actuator position at which contacts switch |
| **Overtravel (OT)** | Further actuator travel beyond the operating point before the actuator reaches its mechanical limit. This travel provides a safety margin and **must be used**, so the mechanical stop of the machine stops the actuator inside this zone |
| **Release point (RP)** | The position at which contacts return to their original state when the actuator moves back |
| **Differential (hysteresis) travel** | Distance between the operating point and the release point, which prevents chatter |
| **Total travel (TT)** | Pretravel plus overtravel |
| **Operating force (OF)** | Force needed to reach the operating point |
| **Release force (RF)** | Force at which the contacts reset |

$$TT = PT + OT, \qquad \text{Differential travel} = PT - RP_{travel}$$

where $RP_{travel}$ is the actuator travel at which the contacts reset on the return stroke.

**Example: Checking that overtravel is not exceeded**

A plunger limit switch has pretravel $PT = 1.5\ \text{mm}$ and total travel $TT = 5\ \text{mm}$. A cam presses the plunger. The designer wants the machine's end stop to halt the cam after 3.5 mm of actuator travel.

$$OT_{available} = TT - PT = 5 - 1.5 = 3.5\ \text{mm}$$



$$OT_{used} = 3.5 - 1.5 = 2.0\ \text{mm}$$

**Output:** the contacts operate at 1.5 mm, and the cam stops at 3.5 mm of travel, so 2.0 mm of overtravel is used and 1.5 mm of margin remains before the actuator hits its mechanical limit. Always keep the final stopping position inside the specified overtravel, and never let a machine member crash the actuator into its end stop. Account for mounting tolerance and wear when setting the margin.

---

### Types of Limit Switches and Mechanical Sensors

#### Actuator Styles

| Actuator | Motion | Typical use |
| --- | --- | --- |
| **Plunger (push pin)** | Linear, axial | Direct, high-precision end-of-travel detection. Requires a head-on approach |
| **Roller plunger** | Linear with a roller at the tip | Cam or dog approaching at an angle |
| **Roller lever** | Rotary lever with a roller | Common choice for cam-operated detection, adjustable lever length on some models |
| **Adjustable roller lever** | Lever with adjustable length | Fine adjustment of the operating point |
| **Fork lever (maintained)** | Fork lever that stays in the operated position until pushed back | Detects two directions of motion, with latching behavior |
| **Rod (wobble stick, coil spring)** | Flexible rod operated from any direction | Detects irregular or off-position objects, such as passing parts |
| **Cat whisker** | Thin flexible wire | Very light-force detection of small or lightweight items |
| **Wobble or bump** | Short flexible stick | Detects a non-aligned or randomly oriented part |
| **Key or coded-actuator type (interlock)** | Separate actuator tongue or key engages the head | Safety interlock switches for guards |

#### Housing and Construction Styles

| Style | Notes |
| --- | --- |
| **Metal-enclosed (die-cast, aluminum, or zinc)** | Heavy-duty industrial standard (for example, the common 30 mm or 40 mm rectangular body families), conduit entry or connector |
| **Compact or miniature** | Smaller body for machines with restricted space |
| **Plastic housing** | Corrosion resistant, double-insulated, lower cost |
| **Stainless steel** | Washdown, food-and-beverage, and corrosive areas |
| **Plug-in (connector) or cable-pre-wired** | Faster replacement with M12 or similar connectors |
| **Sealed (IP65 to IP69K)** | Dust and water protection to suit the environment |
| **Hazardous-area rated** | Explosion-proof or intrinsically-safe variants with certification |

#### Snap-Action (Microswitch) Detail

A **microswitch** (miniature snap-action switch) is the core element in many limit switches and mechanical sensors. A leaf spring flips the moving contact between a NC and a NO terminal with a small actuating movement and a defined force. Typical features:

- Small operating travel (fractions of a millimeter to a few millimeters).
- Common terminals marked **COM**, **NO**, and **NC** (a **Form C**, or SPDT, arrangement).
- Available with a variety of lever and plunger options.
- Rated for a stated number of mechanical operations (often in the millions) and a lower number at full electrical load.

#### Rotary Cam (Geared) Limit Switches

A **rotary cam limit switch** is driven by a rotating shaft through reduction gearing, and cams on a shaft operate multiple switch contacts at adjustable angular positions.

- Each cam channel is set to switch on and off over an angular range of the driven shaft.
- Typical applications: crane and hoist travel limits, gate and lock position, press cycle timing, and positioners where a rotation maps linearly to a travel.
- Because a single revolution of the input shaft may correspond to a slow rotation of the cam shaft (through the gear ratio), the cams can cover a long travel with a single stage.

For a gear reduction ratio $i$, input shaft turns $N_{in}$ per cam-shaft turn:

$$N_{in} = i \cdot N_{cam}$$

**Example:** a gate drive shaft makes 18 turns from fully closed to fully open. A rotary cam switch with a reduction ratio of 24:1 is attached to the drive.

$$N_{cam} = \frac{18}{24} = 0.75\ \text{cam-shaft turn}$$

**Output:** the cam shaft turns 270° over the full travel, so every cam can be positioned to switch anywhere inside that range (for instance, a slow-down point at 80% of travel) without making a full revolution. Choose a ratio so the full travel uses most, but not more than, a single cam-shaft revolution.

#### Other Mechanical Sensors

| Device | Principle | Typical use |
| --- | --- | --- |
| **Float switch** | A buoyant float and lever or reed operate a contact as liquid level changes | Sump, tank, and pump control. Choose material compatible with the liquid |
| **Rotary paddle level switch** | A motor-driven paddle stops when covered with bulk material, which trips a switch | Silo and hopper level for solids |
| **Tilt and rolling-ball switch** | A ball or mercury-free conductive element rolls to close contacts at an angle | Tip-over detection, simple inclination |
| **Pressure and vacuum switch** | Diaphragm, piston, or bellows moves against a spring and operates a microswitch at a set pressure | Compressors, hydraulic and pneumatic systems |
| **Differential pressure switch** | Senses the pressure difference across two ports | Filter clogging, airflow monitoring |
| **Flow (paddle or vane) switch** | A vane in a pipe moves with flow and operates a contact | Cooling water and lubrication flow proving |
| **Temperature switch (bimetal or capillary)** | A bimetal disc or filled capillary operates a snap contact at a set temperature | Thermal protection, thermostats |
| **Pull-cord (rope) switch** | A cable along a conveyor operates a switch when pulled | Emergency stop along conveyors. Safety versions are certified |
| **Belt misalignment (sway) switch** | A roller lever deflected by belt edge | Conveyor belt tracking protection |
| **Zero-speed (rotation) switch** | Mechanical or centrifugal operation at a speed threshold | Rotation monitoring |
| **Safety edge and bumper** | A pressure-sensitive edge changes contact or resistance | Collision protection for gates and vehicles. Safety versions are certified |
| **Mechanical door or interlock switch** | Actuator or key operates a switch when a guard closes | Guard monitoring. Safety use needs certified interlocks |
| **Detent or position switch (rotary selector, thumbwheel)** | Operator-positioned mechanical contacts | Mode selection, manual inputs |

---

### Contact Configurations and Electrical Ratings

#### Contact Arrangements

| Form | Description | Terminals |
| --- | --- | --- |
| **1NO** | One normally open contact | 2 |
| **1NC** | One normally closed contact | 2 |
| **1NO + 1NC (slow or snap action)** | Two independent contact sets | 4 |
| **SPDT (Form C)** | Single pole changeover, shared common | 3 |
| **DPDT** | Two poles, each changing over | 6 |

A **normally open (NO)** contact is open in the free position and closes when the actuator is operated. A **normally closed (NC)** contact is closed in the free position and opens when the actuator is operated.

#### Choosing NO or NC for the PLC Input

The contact selected for the PLC input decides the **fail-safe behavior** against a wire break or a power failure:

| Wiring | Normal (not operated) | Operated | Wire break appears as |
| --- | --- | --- | --- |
| Use the **NO** contact | Input OFF | Input ON | Same as "not operated", so the fault is hidden |
| Use the **NC** contact | Input ON | Input OFF | Same as "operated", so the fault is **detected** as a limit reached |

For end-of-travel limits that must stop a motion, the NC contact is preferred in a "limit reached = stop" scheme, because a broken wire or lost supply then produces the same result as reaching the limit, and the machine stops. For a position confirmation used to allow a movement (for example, "guard closed"), the NC-wiring logic is still valuable, so the program can distinguish "valid not-operated" from "wire break" using a **second** contact in the opposite state.

Many designs read **both** the NO and NC contacts of a double-contact switch. In healthy operation, the two inputs are always opposite. The PLC raises a fault if they are equal for longer than the contact transit time.

#### Electrical Ratings

| Rating | Meaning |
| --- | --- |
| **Rated insulation voltage ($U_i$)** | The voltage for which insulation is designed |
| **Rated operational voltage and current ($U_e$, $I_e$)** | Load voltage and current for each **utilization category** |
| **Utilization category** | Defined in IEC 60947-5-1. AC-15 describes control of AC electromagnetic loads, and DC-13 describes control of DC electromagnets |
| **Conventional thermal current ($I_{th}$)** | Continuous current without exceeding temperature limits |
| **Short-circuit protection** | The maximum fuse or breaker size for protecting the contacts |
| **Mechanical life** | Number of operations without load, often in the millions |
| **Electrical life** | Number of operations at rated load, always lower than the mechanical life |

Inductive loads, such as relay coils and solenoid valves, carry a much heavier duty than resistive loads, so the same contact has a lower current rating for inductive categories (AC-15 and DC-13) than for resistive categories (AC-12 and DC-12).

#### Low-Level Switching and Contact Material

| Contact material | Best for |
| --- | --- |
| **Silver or silver alloy** | Power-level loads (typically above tens of mA and several volts), self-cleaning effect from arcing |
| **Gold or gold-plated** | **Dry-circuit** and low-level signals (for example, a few volts and mA), where silver would form a resistive oxide film |

PLC inputs draw only a few mA at 24 V DC. A contact that has previously switched a high-current load may have a roughened surface that is poor for low-level signals, and a silver contact that has never switched power can develop a high-resistance film. For PLC inputs, use contacts rated for the low-level or logic-level range (gold-flashed, or with a minimum load rating that includes 24 V and a few mA), and avoid using the same contact to switch both power loads and PLC inputs.

#### Arc Suppression for Inductive Loads

When an inductive load is switched off, the collapsing field generates a voltage spike that can arc across the opening contacts, causing erosion, welding, and electrical noise.

| Load | Suppression |
| --- | --- |
| DC coil | Flyback (freewheeling) diode across the coil, with the cathode on the positive side |
| AC coil | RC snubber across the coil or contact, or a varistor (MOV) across the coil |
| Contacts switching a PLC relay or contactor | Place the suppressor **at the load**, as close as possible to the coil |

**Example: RC snubber starting values**

A common starting-point rule for an AC snubber across a contact is $R \approx 1\ \Omega/V$ of contact voltage and $C \approx 0.1$ to $1\ \mu\text{F}$ per amp of load current, but this is a rough guideline, so confirm with the load and contact manufacturer's recommendations. [Inference: values depend on the load's inductance and the contact's rating.]

---

### Electrical Interface to a PLC

#### Wiring a Limit Switch to a Discrete Input

A mechanical contact is a **dry contact**. It has no polarity and no internal power, so it works with both sinking and sourcing inputs.

- **Sinking input (current flows into the input):** connect the contact between +24 V and the input terminal. When the contact closes, the input receives +24 V.
- **Sourcing input (current flows out of the input):** connect the contact between 0 V and the input terminal. When the contact closes, the input is pulled to 0 V.

Follow the input module's wiring diagram, because common-terminal arrangements vary by manufacturer.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 560 270" width="560" height="270" font-family="sans-serif" font-size="13">
<text x="280" y="22" text-anchor="middle" font-weight="bold" fill="currentColor">Limit Switch to Sinking PLC Input (svg_diagram)</text>
<line x1="40" y1="60" x2="520" y2="60" stroke="#888" stroke-width="3" />
<text x="40" y="52" fill="currentColor">+24 V DC</text>
<line x1="40" y1="240" x2="520" y2="240" stroke="#888" stroke-width="3" />
<text x="40" y="258" fill="currentColor">0 V</text>
<line x1="110" y1="60" x2="110" y2="100" stroke="#888" stroke-width="2" />
<rect x="70" y="100" width="80" height="70" rx="6" fill="none" stroke="#888" stroke-width="2" />
<text x="110" y="130" text-anchor="middle" fill="currentColor">Limit</text>
<text x="110" y="148" text-anchor="middle" fill="currentColor">switch</text>
<line x1="150" y1="135" x2="330" y2="135" stroke="#888" stroke-width="2" />
<text x="160" y="125" fill="currentColor">Signal wire</text>
<rect x="330" y="95" width="150" height="80" rx="6" fill="none" stroke="#888" stroke-width="2" />
<text x="405" y="130" text-anchor="middle" fill="currentColor">PLC digital input</text>
<text x="405" y="150" text-anchor="middle" fill="currentColor">(sinking)</text>
<line x1="405" y1="175" x2="405" y2="240" stroke="#888" stroke-width="2" />
<text x="413" y="215" fill="currentColor">Input common</text>
</svg>

#### Contact Bounce

When the contacts of a mechanical switch close or open, they bounce for a short time, producing multiple rapid transitions. Typical bounce durations range from a fraction of a millisecond for good snap-action switches to several milliseconds for slower or worn contacts. The PLC may interpret these as multiple events, which causes miscounts and false edges.

Mitigations:

- Use the PLC input module's **input filter** (commonly adjustable between sub-millisecond and tens of milliseconds).
- Add a software debounce timer (TON) on the input.
- For counting, use an input with a filter long enough to exceed the bounce, but shorter than the shortest valid pulse.

#### Long Cable Runs and Noise

- Mechanical contacts are tolerant of noise because they carry relatively high current compared with solid-state outputs, but long cables can still pick up induced voltage that partly turns on an input.
- Keep sensor cables away from motor and VFD power cables, and use shielded cable in noisy areas.
- Consider the **wetting current**, the minimum current needed to keep the contact surface clean. A 24 V input with a few mA is usually adequate for gold contacts, but some PLC input modules specify a minimum load.

---

### Selection and Mounting

#### Selection Flow

```mermaid
flowchart TD
    A["Define the motion, target, force and travel"] --> B{"Contact with the target acceptable?"}
    B -- "No, wear, fragile or high speed" --> C["Use a non-contact sensor: inductive, photoelectric or magnetic"]
    B -- "Yes" --> D{"Target approach direction?"}
    D -- "Head-on, short stroke" --> E["Plunger actuator"]
    D -- "Cam or dog, side approach" --> F["Roller plunger or roller lever"]
    D -- "Irregular or multi-direction" --> G["Rod, wobble stick or cat whisker"]
    D -- "Guard or door" --> H["Safety interlock switch, certified"]
    E --> I["Check pretravel, overtravel and operating force"]
    F --> I
    G --> I
    H --> J["Select per safety standard and wire to safety relay"]
    I --> K["Choose contacts: NO / NC, snap or slow action, contact material"]
    K --> L["Choose housing, IP rating, connection, temperature range"]
    L --> M["Verify electrical life at load, arc suppression and PLC input type"]
```

#### Selection Checklist

| Factor | Question |
| --- | --- |
| Motion and approach | Linear or rotary, head-on or angled, approach speed |
| Force and travel | Available force, required pretravel, overtravel margin |
| Contacts | NO, NC, or both, number of poles, snap or slow action |
| Load | Voltage, current, resistive or inductive, low-level PLC signal |
| Life | Required cycles, mechanical and electrical life |
| Environment | Dust, water, oil, chemicals, temperature, washdown, hazardous area |
| Connection | Terminal block, conduit entry, M12 connector, pre-wired cable |
| Safety | Is the device part of a safety function? If yes, a certified device is required |
| Maintenance | Accessibility for adjustment and replacement, visible indication |

#### Cam and Dog Design

The shape and speed of the cam determine the actuator's motion and the loading on the switch.

- Use a cam angle that gives a smooth ramp-on, because a steep or abrupt cam shock-loads the actuator.
- Respect the **maximum approach speed** stated in the datasheet (for example, roller levers are often rated up to a few meters per second, with limits that vary by model).
- Approach the roller lever from the direction the lever is designed for. Some levers are **unidirectional**, and a reverse approach can damage them.
- Ensure the cam length covers the entire motion range to maintain the contact in the operated state.

#### Mounting Guidelines

| Topic | Guidance |
| --- | --- |
| Rigid mounting | Use rigid brackets and fasteners with locking washers or thread-locker to prevent vibration loosening |
| Positive stop | Do not use the limit switch as the mechanical end stop. Provide a separate hard stop, and set the switch to operate before it |
| Alignment | Align the actuator with the cam motion, and avoid side loads on plunger types |
| Pin or dowel locating | Use dowel pins for repeatable positioning of the switch after replacement |
| Protect against debris | Mount so that chips, dust, and liquids drain away from the actuator and the cable entry |
| Cable entry | Use a proper gland, seal unused entries, and provide strain relief and a drip loop |
| Lubrication | Follow the manufacturer's guidance for the actuator and bearing |
| Adjustment | Set the operating point with margin from the end of the travel. Lock the adjustment after setting |
| Redundancy for critical limits | Add a second, independent limit (an **overtravel limit**) beyond the normal limit for protection on cranes, gates, and lifts |

---

### PLC Programming Examples

#### Example 1: Debounced Limit with Wire-Break Detection Using a Two-Contact Switch (Structured Text)

A limit switch has one NO and one NC contact, both wired to PLC inputs. In healthy operation, exactly one is active. The program debounces the signal, flags a fault if the contacts disagree, and issues a validated "limit reached" signal.

```iecst
PROGRAM LimitSwitchMonitor
VAR
    xNO           AT %IX0.0 : BOOL;   // NO contact: TRUE when the actuator is operated
    xNC           AT %IX0.1 : BOOL;   // NC contact: TRUE when the actuator is NOT operated
    xFaultReset   AT %IX0.2 : BOOL;

    tonDebounce   : TON;
    tonMismatch   : TON;
    xLimitReached : BOOL;
    xContactFault : BOOL;
END_VAR

// Filter contact bounce (ignore changes shorter than 10 ms)
tonDebounce(IN := xNO, PT := T#10ms);

// Healthy state: NO and NC are always opposite. Equal states indicate a wire break, a short, or a failed contact
tonMismatch(IN := (xNO = xNC), PT := T#100ms);

IF tonMismatch.Q THEN
    xContactFault := TRUE;
END_IF;

IF xFaultReset AND NOT tonMismatch.Q THEN
    xContactFault := FALSE;
END_IF;

// Report the limit only if the switch is healthy
xLimitReached := tonDebounce.Q AND NOT xContactFault;
END_PROGRAM
```

**Output:** `xLimitReached` becomes TRUE only after the NO contact has been stable for 10 ms and no fault exists. `xContactFault` latches when the NO and NC inputs have matched for 100 ms, and clears only when the mismatch is gone and the reset is pressed. The 100 ms window should exceed the contact transit time and the input filter delay. Downstream logic should treat `xContactFault` as a stop condition.

#### Example 2: Travel Limits on a Powered Gate With Direction Interlocks

An open limit and a close limit use their NC contacts, wired so that the PLC input is TRUE while the limit has **not** been reached. A broken wire reads FALSE and is treated as a limit reached, which stops the motion.

```iecst
PROGRAM GateControl
VAR
    xOpenOK       AT %IX0.3 : BOOL;   // TRUE while the gate has NOT reached the open limit (NC contact)
    xCloseOK      AT %IX0.4 : BOOL;   // TRUE while the gate has NOT reached the close limit (NC contact)
    xOpenCmd      AT %IX0.5 : BOOL;   // Operator open request
    xCloseCmd     AT %IX0.6 : BOOL;   // Operator close request

    xMotorOpen    AT %QX0.0 : BOOL;
    xMotorClose   AT %QX0.1 : BOOL;
END_VAR

// Open allowed only if the open limit is not reached and no close command is active
xMotorOpen  := xOpenCmd  AND xOpenOK  AND NOT xCloseCmd AND NOT xMotorClose;

// Close allowed only if the close limit is not reached and no open command is active
xMotorClose := xCloseCmd AND xCloseOK AND NOT xOpenCmd  AND NOT xMotorOpen;
END_PROGRAM
```

**Output:** the motor runs only while its limit input is TRUE, so reaching the limit, a wire break, or a lost supply on the limit circuit stops the motion in that direction. The interlock prevents both outputs from being active together. This is a simplified illustration. Real gates and lifts need additional protection (overtravel limits, motor protection, and safety devices), and the outputs should also have a hardware interlock where required.

#### Example 3: Stroke-Cycle Counting With Lifetime Monitoring

A limit switch counts press strokes. The program counts cycles and warns when the count approaches the switch's rated electrical life.

```iecst
PROGRAM CycleLifeMonitor
VAR
    xLimit        AT %IX0.7 : BOOL;   // Limit switch contact, TRUE when operated
    xCounterReset AT %IX1.0 : BOOL;   // Reset after switch replacement

    tonDebounce   : TON;
    rtCycle       : R_TRIG;
    ctrCycles     : CTU_DINT;
    dwRatedLife   : DINT := 1000000;  // Rated electrical operations at the actual load
    dwWarnLevel   : DINT;
    xWearWarning  : BOOL;
    xEndOfLife    : BOOL;
END_VAR

// Debounce and detect one rising edge per stroke
tonDebounce(IN := xLimit, PT := T#10ms);
rtCycle(CLK := tonDebounce.Q);

// Count up to a large maximum, reset on replacement
ctrCycles(CU := rtCycle.Q, R := xCounterReset, PV := 2147483647);

// Warn at 80% of rated life, flag end of life at 100%
dwWarnLevel  := dwRatedLife * 8 / 10;
xWearWarning := ctrCycles.CV >= dwWarnLevel;
xEndOfLife   := ctrCycles.CV >= dwRatedLife;
END_PROGRAM
```

**Output:** `xWearWarning` becomes TRUE at 80% of the configured life and `xEndOfLife` at 100%, so maintenance can replace the switch before it fails. The rated life value must come from the datasheet **for the actual load and utilization category**, because electrical life at full inductive load is far lower than the mechanical life. The counter is not retentive unless declared as a retain variable, so use retentive memory if the count must survive a power cycle.

---

### Troubleshooting

| Symptom | Possible cause | Corrective action |
| --- | --- | --- |
| Switch does not operate | Cam or dog out of position, actuator bent or broken, mounting loosened | Reposition, replace the actuator, retighten and lock the mount |
| Switch operates but PLC input stays off | Wiring open, loose terminal, contact film or contamination (low-level load), wrong input type | Check terminals and continuity, use a gold-contact or low-level rated switch, verify wiring to sinking or sourcing input |
| Input always on | Welded contact, short in the cable, stuck actuator, NC contact used where NO was intended | Replace the switch, test the cable, free the actuator, check the logic |
| Intermittent signal | Contact bounce, loose wiring, worn contacts, actuator vibration | Increase the input filter or debounce time, secure wiring, replace the switch, dampen the cam motion |
| Switching point drifts | Wear of actuator or cam, loose mounting, thermal expansion | Replace worn parts, lock the adjustment, recheck the margin |
| Actuator breaks repeatedly | Overtravel exceeded, excessive approach speed, wrong approach direction, side loads | Reset the stopping position inside overtravel, reduce the speed, use a suitable actuator |
| Contacts erode or weld | Inductive load without suppression, load above rating, inrush current | Add a diode or RC suppressor, use the contact to pilot a relay, reduce the load |
| False counts | Contact bounce | Add input filter or software debounce |
| Switch fails after washdown | Seal failure, wrong IP rating, water ingress at the cable entry | Use a higher-IP or stainless-steel switch, replace seals and cable glands |
| Slow response of the machine at the limit | Slow-action contacts and slow approach | Use a snap-action switch, or increase the cam speed through the operating point |
| Fault flagged between NO and NC contacts | Wire break, short, or contact failure | Test each contact and its wiring, replace the switch |

---

### Safety Considerations

- A standard limit switch is **not** a safety device. Do not use a general-purpose limit switch as the only means of protecting personnel or as a guard-door monitor.
- **Safety interlock switches** must meet the applicable standards. For example, devices with **positive (direct) opening operation** of the NC contacts are designed to IEC 60947-5-1 Annex K, and interlock devices for guards follow ISO 14119. Select the device and the circuit architecture for the required **Performance Level (ISO 13849-1)** or **SIL (IEC 62061 / IEC 61508)**.
- Wire safety interlocks to a **safety relay or safety PLC** using dual-channel evaluation, with cross-monitoring and fault detection, and do not feed them through a standard PLC input.
- **Defeat resistance** matters. A mechanical actuator (the key or tongue) must be hard to bypass with a spare piece, and coded actuators reduce the chance of simple defeat.
- Use a **hard mechanical stop**, in addition to the switch, on travel axes where an overrun could injure people or damage the machine. For cranes and hoists, use independent **final (overtravel) limit switches** that cut the power directly.
- Keep switches accessible for **testing and maintenance**, and include limit-switch checks in a routine inspection program.
- In **explosive atmospheres**, use switches with the appropriate hazardous-area certification, and use intrinsically safe or flameproof designs as required by the zone.
- Lock out and tag out machinery before adjusting, replacing, or testing limit switches on moving equipment.

---

**Conclusion**

Limit switches and mechanical sensors provide simple, robust, and low-cost detection by physical contact. Their characteristics are defined by the actuator style, the switching mechanism, the contact configuration, and the electrical ratings, and their reliability depends on respecting travel limits, approach speed, and load ratings. Reliable PLC integration depends on choosing NO or NC contacts for the right fail-safe behavior, using contacts suited to low-level signals, suppressing inductive loads, debouncing the input, monitoring paired contacts for faults, and keeping safety functions on certified devices and safety-rated circuits.

### Related Topics

**Related Topics**

- Inductive and capacitive proximity sensors
- Photoelectric sensors
- Magnetic and reed sensors
- Pushbuttons, selector switches, and pilot devices
- Pressure, temperature, and flow switches
- Safety interlock switches, safety relays, and safety PLCs
- Rotary encoders and position feedback
- Sinking and sourcing discrete input modules
- Input filtering, debouncing, and high-speed inputs
- Arc suppression and contact protection
- Sensor wiring practices, shielding, and EMC