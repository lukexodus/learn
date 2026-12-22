## Pneumatic Circuit Design and Sequencing


### Overview

**Pneumatic circuit design** is the process of turning a machine task ("clamp the part, press it, release it") into a working arrangement of actuators, valves, sensors, and control logic. **Sequencing** is the ordered execution of actuator motions, where each motion starts only after the previous one is confirmed. Sequencing is what turns a set of cylinders into a machine cycle.

Three building blocks are used throughout this topic:

- A **double-acting cylinder** is a linear actuator driven by air in both directions. It extends ("+") and retracts ("-").
- A **5/2 directional control valve** has 5 ports and 2 switching positions and normally drives one double-acting cylinder. A **monostable** (single-solenoid, spring-return) valve falls back to its rest position when the coil is off. A **bistable** (double-solenoid) valve keeps its last position and needs a set signal and a reset signal.
- A **position sensor** (magnetic reed or solid-state sensor, or a mechanical limit valve) reports that a cylinder is at its retracted end (suffix 0) or extended end (suffix 1). For cylinder A these are $a_0$ and $a_1$.

A well-designed sequence has four properties: every step is triggered by a confirmed condition, no valve receives conflicting commands, a defined safe state exists for loss of air or power, and faults are detected and reported instead of hanging silently.

### Circuit Architecture

A pneumatic control circuit is organized in layers. Signals flow from the energy supply up to the actuators, and diagrams are drawn to match.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 360" width="640" height="360" role="img">
<title>Pneumatic Circuit Layers (svg_diagram)</title>
<rect width="640" height="360" fill="white" />
<text x="320" y="22" text-anchor="middle" font-family="Arial" font-size="14" font-weight="bold">Pneumatic Circuit Layers (svg_diagram)</text>
<rect x="110" y="40" width="420" height="40" fill="#eef3ff" stroke="#333" stroke-width="2" />
<text x="320" y="64" text-anchor="middle" font-family="Arial" font-size="12">Actuators: cylinders, grippers, motors (x.0)</text>
<rect x="110" y="100" width="420" height="40" fill="#e6f4e6" stroke="#333" stroke-width="2" />
<text x="320" y="124" text-anchor="middle" font-family="Arial" font-size="12">Final control elements: directional control valves (x.1)</text>
<rect x="110" y="160" width="420" height="40" fill="#fff6e0" stroke="#333" stroke-width="2" />
<text x="320" y="184" text-anchor="middle" font-family="Arial" font-size="12">Signal processing: logic valves, memories, timers, PLC program</text>
<rect x="110" y="220" width="420" height="40" fill="#f4eaff" stroke="#333" stroke-width="2" />
<text x="320" y="244" text-anchor="middle" font-family="Arial" font-size="12">Signal input: sensors, limit valves, pushbuttons (x.2, x.3 ...)</text>
<rect x="110" y="280" width="420" height="40" fill="#f2f2f2" stroke="#333" stroke-width="2" />
<text x="320" y="304" text-anchor="middle" font-family="Arial" font-size="12">Energy supply: compressor, filter-regulator, shutoff and dump valve (0.x)</text>
<line x1="320" y1="280" x2="320" y2="264" stroke="#333" stroke-width="2" />
<polygon points="320,260 314,270 326,270" fill="#333" />
<line x1="320" y1="220" x2="320" y2="204" stroke="#333" stroke-width="2" />
<polygon points="320,200 314,210 326,210" fill="#333" />
<line x1="320" y1="160" x2="320" y2="144" stroke="#333" stroke-width="2" />
<polygon points="320,140 314,150 326,150" fill="#333" />
<line x1="320" y1="100" x2="320" y2="84" stroke="#333" stroke-width="2" />
<polygon points="320,80 314,90 326,90" fill="#333" />
<text x="320" y="345" text-anchor="middle" font-family="Arial" font-size="11">Energy and signals flow upward from the supply to the actuators (diagram convention).</text>
</svg>

| Layer | Typical components | Role |
| --- | --- | --- |
| Energy supply | Compressor, reservoir, filter-regulator, shutoff valve, soft-start and dump valve | Clean, regulated, isolatable air |
| Signal input | Reed or solid-state sensors, roller limit valves, pushbuttons, pressure switches | Tell the controller where the actuators are and what the operator wants |
| Signal processing | Shuttle valve (OR), dual-pressure valve (AND), 3/2 normally-open valve (NOT), bistable valve (memory), timers, relays, PLC | Decide what to do next |
| Final control elements | 3/2, 5/2, 5/3 valves | Route air to actuators |
| Actuators | Cylinders, grippers, rotary actuators, vacuum generators | Produce motion and force |

### Circuit Diagram Conventions

Circuit diagrams follow ISO 1219-1 (symbols) and ISO 1219-2 (circuit diagram practice). Verify the current edition of each standard before use.

**Layout rules.**

- Actuators are drawn at the top, final control valves directly below them, signal elements below those, and the energy supply at the bottom or left.
- Each control chain (one actuator and the elements that control it) forms a vertical column. Columns are ordered left to right in the order the actuators move in the sequence.
- All components are drawn in their **initial (rest) position**. Sensors that are actuated in the rest position, for example a limit sensor held active by a retracted cylinder, are drawn already actuated, with a marker showing it.
- Valves are drawn without regard to physical location, and the cylinder position is shown only through the sensor symbols.

**Component identification.** A common numbering scheme (used in many textbooks and training materials) is:

| Number | Meaning |
| --- | --- |
| 0.1, 0.2 ... | Energy supply components (filter-regulator, shutoff valve) |
| 1.0, 2.0 ... | Actuators of control chain 1, 2 ... |
| 1.1, 2.1 ... | Final control element (valve) of that chain |
| 1.2, 1.4 ... (even) | Signal elements that influence the **advance** (extending) motion |
| 1.3, 1.5 ... (odd) | Signal elements that influence the **return** (retracting) motion |
| 1.01, 1.02 ... | Elements between the valve and actuator (flow control valves, quick-exhaust valves) |

Other schemes use letters (A for cylinders, S for sensors, Y for valve coils). The scheme matters less than using **one scheme consistently** across the schematic, the I/O list, and the PLC tags.

### Control Philosophy Options

| Approach | How logic is implemented | Strengths | Limitations |
| --- | --- | --- | --- |
| Pure pneumatic | Limit valves, logic valves, bistable memory valves, timers | No electricity, suited to explosive atmospheres, robust | Hard to modify, signal overlap handled with hardware, little diagnostics |
| Electropneumatic (relay) | Sensors, relays, solenoid valves | Easy to wire and change, fast signals | Large relay panels for long sequences, limited diagnostics |
| PLC-based | Sequencer program (step flags, state machine, SFC) | Flexible, diagnostics, modes, timing, communication | Needs a power supply and programming, safety functions need rated components |

Modern machines are almost always PLC-based. The older techniques still matter because the same logic problems (signal conflicts, step confirmation, memory) appear in every implementation.

### Describing a Sequence

#### Notation

The **sequence notation** lists motions in order. Each cylinder has a letter, "+" means extend, and "-" means retract.

| Notation | Meaning |
| --- | --- |
| A+ B+ B- A- | A extends, then B extends, then B retracts, then A retracts |
| (A+ B+) | A and B move simultaneously |
| A+ B+ A- B- | A extends, B extends, A retracts, B retracts |
| A1 B1 B0 A0 | Alternative numeric form of the same idea (1 = extended, 0 = retracted) |

**Example: clamp and stamp station.** Cylinder A clamps a workpiece and cylinder B stamps it. The sequence is **A+ B+ B- A-**. The workpiece must stay clamped for the whole stamping motion, so A retracts last.

#### Displacement-Step Diagram

The **displacement-step diagram** plots each cylinder's position against the step number. It makes the sequence visible, shows where sensors are triggered, and is the starting point for finding signal conflicts. A **displacement-time diagram** uses time on the horizontal axis instead and shows durations and overlaps.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 340" width="640" height="340" role="img">
<title>Displacement-Step Diagram for A+ B+ B- A- (svg_diagram)</title>
<rect width="640" height="340" fill="white" />
<text x="320" y="24" text-anchor="middle" font-family="Arial" font-size="14" font-weight="bold">Displacement-Step Diagram, Sequence A+ B+ B- A- (svg_diagram)</text>
<line x1="140" y1="45" x2="140" y2="270" stroke="#999" stroke-dasharray="4 4" />
<line x1="230" y1="45" x2="230" y2="270" stroke="#999" stroke-dasharray="4 4" />
<line x1="320" y1="45" x2="320" y2="270" stroke="#999" stroke-dasharray="4 4" />
<line x1="410" y1="45" x2="410" y2="270" stroke="#999" stroke-dasharray="4 4" />
<line x1="500" y1="45" x2="500" y2="270" stroke="#999" stroke-dasharray="4 4" />
<text x="20" y="110" font-family="Arial" font-size="13" font-weight="bold">Cyl A</text>
<text x="20" y="220" font-family="Arial" font-size="13" font-weight="bold">Cyl B</text>
<text x="130" y="84" text-anchor="end" font-family="Arial" font-size="11">1 (out)</text>
<text x="130" y="134" text-anchor="end" font-family="Arial" font-size="11">0 (in)</text>
<text x="130" y="194" text-anchor="end" font-family="Arial" font-size="11">1 (out)</text>
<text x="130" y="244" text-anchor="end" font-family="Arial" font-size="11">0 (in)</text>
<path d="M 60 130 H 140 L 230 80 H 410 L 500 130 H 580" fill="none" stroke="#1a4fb3" stroke-width="3" />
<path d="M 60 240 H 230 L 320 190 L 410 240 H 580" fill="none" stroke="#b34a1a" stroke-width="3" />
<circle cx="230" cy="80" r="4" fill="#c00" />
<text x="230" y="70" text-anchor="middle" font-family="Arial" font-size="11">a1</text>
<circle cx="320" cy="190" r="4" fill="#c00" />
<text x="320" y="180" text-anchor="middle" font-family="Arial" font-size="11">b1</text>
<circle cx="410" cy="240" r="4" fill="#c00" />
<text x="410" y="258" text-anchor="middle" font-family="Arial" font-size="11">b0</text>
<circle cx="500" cy="130" r="4" fill="#c00" />
<text x="500" y="148" text-anchor="middle" font-family="Arial" font-size="11">a0</text>
<text x="185" y="290" text-anchor="middle" font-family="Arial" font-size="12">Step 1: A+</text>
<text x="275" y="290" text-anchor="middle" font-family="Arial" font-size="12">Step 2: B+</text>
<text x="365" y="290" text-anchor="middle" font-family="Arial" font-size="12">Step 3: B-</text>
<text x="455" y="290" text-anchor="middle" font-family="Arial" font-size="12">Step 4: A-</text>
<text x="320" y="316" text-anchor="middle" font-family="Arial" font-size="11">a0/a1 = A retracted/extended, b0/b1 = B retracted/extended.</text>
<text x="320" y="332" text-anchor="middle" font-family="Arial" font-size="11">Red dots mark the sensor that releases the next step.</text>
</svg>

#### Function Chart (Step Table)

For control design, the diagram is converted into a step table that states what each step does, which valve coils are on, and what condition ends the step. For monostable (spring-return) valves A and B:

| Step | Motion | Y_A (A extend coil) | Y_B (B extend coil) | Transition condition to next step |
| --- | --- | --- | --- | --- |
| 0 | Idle | 0 | 0 | Start AND $a_0$ AND $b_0$ AND air OK |
| 1 | A+ | 1 | 0 | $a_1$ |
| 2 | B+ | 1 | 1 | $b_1$ AND stamp dwell time elapsed |
| 3 | B- | 1 | 0 | $b_0$ |
| 4 | A- | 0 | 0 | $a_0$ (returns to step 0) |

Because the valves are monostable, a coil must stay on for every step in which its cylinder should be extended. Step 3 therefore keeps Y_A on while Y_B drops out.

### Design Methodology

```mermaid
flowchart TD
    A[Define task and constraints] --> B[Write sequence notation]
    B --> C[Draw displacement-step diagram]
    C --> D[Assign sensors and step conditions]
    D --> E{Signal overlap on any valve?}
    E -- No --> F[Direct control with chosen valve types]
    E -- Yes --> G[Apply cascade, step chain, or PLC step logic]
    F --> H[Size actuators, valves, tubing]
    G --> H
    H --> I[Add speed control, safety, and operating modes]
    I --> J[Document circuit, I/O list, and sequence chart]
    J --> K[Commission and tune]
```

1. **Define the task.** Forces, strokes, speeds, cycle rate, part data, environment, and safety requirements.
2. **Write the sequence** in notation and confirm it with the process owner. Note any dwell times, pressure conditions, or parallel motions.
3. **Draw the displacement-step diagram** and mark sensor positions.
4. **Size the actuators** from force and speed requirements, then the valves from flow requirements.
5. **Choose valve types** per actuator. A monostable valve gives a defined position on power loss. A bistable valve keeps its position and saves energy.
6. **Check for signal conflicts** (next section) and choose a method to eliminate them.
7. **Add the support functions**: speed control, safety, operating modes, fault detection.
8. **Document** the circuit, I/O list, and sequence chart. Then **commission** step by step.

### Signal Overlap

**Signal overlap** (signal conflict) occurs on a **bistable valve** when its set signal and reset signal are both present at the same time. A bistable valve with both signals active either does nothing, jams, or switches unpredictably, depending on the design. The check is done on the displacement-step diagram: for each bistable valve, list the sensor signals that set it and reset it, and look for steps where both are active.

**Example: sequence A+ B+ B- A-.** Assume bistable valves, with the sensor that triggers each motion as its set or reset signal:

- Valve A: set (A+) by Start with $b_0$ as interlock, reset (A-) by $b_0$. At the start of the cycle $b_0$ is already active (B is retracted), so the reset signal is present at the moment the set signal arrives. **Overlap on valve A.**
- Valve B: set (B+) by $a_1$, reset (B-) by $b_1$. Signal $a_1$ stays active from the end of step 1 until A retracts in step 4, so it is still present when $b_1$ arrives at the end of step 2. **Overlap on valve B.**

**Sequences compared.**

| Sequence | Overlap? | Reason |
| --- | --- | --- |
| A+ B+ A- B- | No | Triggers are $b_0$ (A+, with Start), $a_1$ (B+), $b_1$ (A-), $a_0$ (B-). For each valve the set and reset signals never coexist |
| A+ B+ B- A- | Yes, on A and B | Signals $b_0$ and $a_1$ persist while the opposite motion is commanded |
| A+ B+ C+ A- B- C- | No | Triggers are $c_0$ with Start (A+), $a_1$ (B+), $b_1$ (C+), $c_1$ (A-), $a_0$ (B-), $b_0$ (C-). Each valve's set and reset signals occupy separate periods |

**Overlap elimination techniques.**

| Technique | Domain | How it works | Notes |
| --- | --- | --- | --- |
| Idle-return roller limit valve | Pure pneumatic | Signal exists only while the cylinder cam passes over the roller | Cannot detect a stopped end position, and reliability at low speeds varies with the design |
| Reversing (memory) valve and cascade | Pure pneumatic, electropneumatic | Sequence split into groups, only one group line is pressurized at a time | See next section |
| Shift register or stepper module | Pure pneumatic, electropneumatic | One memory per step, each step resets the previous one | Scales to long sequences |
| Relay step chain | Electropneumatic | Each step relay is set by the previous step and a sensor, and reset by the next step | Valve coils driven from step relays, not raw sensors |
| Pulse shaping by timer | Either | Shortens a long signal into a pulse | Fragile, depends on timing |
| PLC step logic | PLC | Coils are driven from the step number, not from raw sensor signals | No overlap by construction |

### Cascade Method

The **cascade method** divides the sequence into **groups**. Only one group's air supply line (the **group line**) is pressurized at any time. Limit sensors are fed from the active line, so a sensor signal can only exist while its own group is active, and the overlap disappears.

**Rules.**

1. Write the sequence and read from left to right, starting a new group whenever a cylinder letter repeats.
2. Each group has one pressure line. For $n$ groups, $n$ lines and $n-1$ bistable (memory) valves are needed.
3. The **first** motion in each group is triggered by the group line pressure itself.
4. The **last** motion's sensor in each group switches the memory valve to the next group.
5. The last group's final sensor switches back to group 1 (together with the Start condition in the first group).

**Example: A+ B+ B- A-.** Splitting at the repeated letter B gives two groups.

| Group | Motions | First motion triggered by | Group change triggered by |
| --- | --- | --- | --- |
| I | A+ B+ | Line I with Start and interlock | $b_1$ (B extended) |
| II | B- A- | Line II | $a_0$ (A retracted), returning to group I |

**Example: A+ B+ B- C+ C- A-.** Splitting at repeats (B repeats, then C repeats) gives three groups.

| Group | Motions | Group change triggered by |
| --- | --- | --- |
| I | A+ B+ | $b_1$ |
| II | B- C+ | $c_1$ |
| III | C- A- | $a_0$ |

Three groups need three lines and two memory valves. Cascade circuits become complicated and slower as the number of groups grows, because every group change requires air to move through the memory valves and lines [Inference]. For long sequences, shift registers or a PLC are more practical.

### PLC Implementation

A PLC replaces the signal-processing layer with a program. The logic problem is the same, but it is solved in software with **step flags** or a **state machine**. The key idea is that valve coils are driven from the **current step**, not directly from raw sensor signals, so signal overlap cannot occur.

#### I/O List for the Clamp and Stamp Station

| Address | Tag | Description |
| --- | --- | --- |
| %IX0.0 | PB_Start | Cycle start pushbutton |
| %IX0.1 | PB_Reset | Fault reset pushbutton |
| %IX0.2 | SS_Auto | Mode selector, TRUE = automatic, FALSE = manual |
| %IX0.3 | PB_JogA | Manual jog, clamp |
| %IX0.4 | PB_JogB | Manual jog, stamp |
| %IX0.5 | A_Ret | Clamp retracted ($a_0$) |
| %IX0.6 | A_Ext | Clamp extended ($a_1$) |
| %IX0.7 | B_Ret | Stamp retracted ($b_0$) |
| %IX1.0 | B_Ext | Stamp extended ($b_1$) |
| %IX1.1 | AirOK | Supply pressure switch |
| %IX1.2 | EStop_OK | Emergency-stop chain healthy (TRUE = healthy) |
| %QX0.0 | Y_A_Ext | Clamp valve coil (monostable) |
| %QX0.1 | Y_B_Ext | Stamp valve coil (monostable) |

#### Ladder Logic: Step Flags

Each step has a flag. Only one flag is active at a time. A transition sets the next flag and resets the current one.

```text
Rung 1: Initialize to idle step on first scan
|--[ FIRST_SCAN ]--(SET S0)--|

Rung 2: S0 to S1 (start, home position, air OK, no fault)
|--[ S0 ]--[ PB_Start ]--[ A_Ret ]--[ B_Ret ]--[ AirOK ]--[/ FAULT ]--(SET S1)--(RESET S0)--|

Rung 3: S1 to S2 (clamp extended)
|--[ S1 ]--[ A_Ext ]--(SET S2)--(RESET S1)--|

Rung 4: Dwell timer while stamp is down
|--[ S2 ]--[ B_Ext ]--( TON T_Dwell PT:=T#500MS )--|

Rung 5: S2 to S3 (stamp extended and dwell elapsed)
|--[ S2 ]--[ B_Ext ]--[ T_Dwell.Q ]--(SET S3)--(RESET S2)--|

Rung 6: S3 to S4 (stamp retracted)
|--[ S3 ]--[ B_Ret ]--(SET S4)--(RESET S3)--|

Rung 7: S4 to S0 (clamp retracted, cycle complete)
|--[ S4 ]--[ A_Ret ]--(SET S0)--(RESET S4)--|

Rung 8: Clamp valve is on during steps 1, 2, and 3
|--+--[ S1 ]--+--[ AirOK ]--( Y_A_Ext )--|
|  +--[ S2 ]--+
|  +--[ S3 ]--+

Rung 9: Stamp valve is on during step 2 only
|--[ S2 ]--[ AirOK ]--( Y_B_Ext )--|
```

The step flags are normally non-retentive, so a power cycle restarts from the initial step. Whether to retain them depends on the process and the valve type.

#### Structured Text Sequencer

The following program implements the same sequence with a state machine, step timeout supervision, fault codes, and a manual mode with interlocks (IEC 61131-3; syntax details can vary by vendor). The tags from the I/O list are assumed to be global.

```text
PROGRAM ClampStamp
VAR
    iStep        : INT := 0;   // 0 idle, 10 A+, 20 B+ with dwell, 30 B-, 40 A-, 900 fault
    iStepPrev    : INT := 0;
    bStepChanged : BOOL;
    bFault       : BOOL;
    iFaultCode   : INT;        // 1..4 = timeout in step 10..40, 5 = sensor conflict, 6 = air loss or E-stop
    bHomeOK      : BOOL;
    bStartOK     : BOOL;
    bEnable      : BOOL;
    bCmdA        : BOOL;
    bCmdB        : BOOL;
    rtStart      : R_TRIG;
    tonDwell     : TON;
    tonWatch     : TON;
    nCycles      : UDINT;
END_VAR

// ---- Conditions evaluated every scan ----
rtStart(CLK := PB_Start);
bHomeOK  := A_Ret AND B_Ret AND (NOT A_Ext) AND (NOT B_Ext);
bEnable  := AirOK AND EStop_OK;
bStartOK := rtStart.Q AND bHomeOK AND bEnable AND (NOT bFault) AND SS_Auto;

// Leaving automatic mode abandons the cycle (a latched fault stays latched)
IF (NOT SS_Auto) AND (iStep <> 900) THEN
    iStep := 0;
END_IF;

// One-scan flag after every step change, used to restart the watchdog
bStepChanged := (iStep <> iStepPrev);
iStepPrev := iStep;

// ---- Timers are called every scan ----
tonDwell(IN := (iStep = 20) AND B_Ext, PT := T#500MS);
tonWatch(IN := (iStep >= 10) AND (iStep <= 40) AND (NOT bStepChanged), PT := T#3S);

// ---- Step transitions ----
CASE iStep OF
    0:   IF bStartOK THEN iStep := 10; END_IF;
    10:  IF A_Ext THEN iStep := 20; END_IF;
    20:  IF B_Ext AND tonDwell.Q THEN iStep := 30; END_IF;
    30:  IF B_Ret THEN iStep := 40; END_IF;
    40:  IF A_Ret THEN
             nCycles := nCycles + 1;
             iStep := 0;
         END_IF;
    900: IF PB_Reset AND bHomeOK AND bEnable THEN
             bFault := FALSE;
             iFaultCode := 0;
             iStep := 0;
         END_IF;
END_CASE;

// ---- Fault detection ----
IF (iStep >= 10) AND (iStep <= 40) AND (NOT bFault) THEN
    IF tonWatch.Q THEN
        bFault := TRUE;
        iFaultCode := iStep / 10;
    ELSIF (A_Ret AND A_Ext) OR (B_Ret AND B_Ext) THEN
        bFault := TRUE;
        iFaultCode := 5;
    END_IF;
END_IF;

IF (NOT bEnable) AND (NOT bFault) THEN
    bFault := TRUE;
    iFaultCode := 6;
END_IF;

IF bFault THEN
    iStep := 900;
END_IF;

// ---- Output commands ----
IF SS_Auto THEN
    IF iStep = 900 THEN
        bCmdB := FALSE;          // stamp retracts first
        bCmdA := NOT B_Ret;      // clamp stays on until the stamp is confirmed up
    ELSE
        bCmdA := (iStep = 10) OR (iStep = 20) OR (iStep = 30);
        bCmdB := (iStep = 20);
    END_IF;
ELSE
    bCmdB := PB_JogB AND A_Ext;          // stamp only moves while the clamp is extended
    bCmdA := PB_JogA OR (NOT B_Ret);     // clamp cannot release while the stamp is not up
END_IF;

Y_A_Ext := bCmdA AND bEnable;
Y_B_Ext := bCmdB AND bEnable;
END_PROGRAM
```

Notes on the design:

- Fault reactions are application-specific. Here the stamp retracts first and the clamp is held until the stamp sensor confirms it is up, which prevents releasing a workpiece under the stamp. If the stamp sensor itself has failed, the clamp stays extended, so the plant needs a manual recovery procedure.
- The fault reset requires the home position. If the machine is not at home after a fault, the operator must use manual mode to recover it.
- The step watchdog restarts on every step change because `bStepChanged` is TRUE for exactly one scan after the change, which resets the TON timer.

#### Bistable Valve Outputs

With bistable (double-solenoid) valves, coils are driven from the step number. Only one coil per valve is ever on, because each step number is unique, so the overlap problem of the raw-sensor approach does not appear.

```text
Y_A_Plus  := (iStep = 10) AND bEnable;
Y_A_Minus := ((iStep = 40) OR ((iStep = 900) AND B_Ret)) AND bEnable;
Y_B_Plus  := (iStep = 20) AND bEnable;
Y_B_Minus := ((iStep = 30) OR (iStep = 900)) AND bEnable;
```

A bistable valve keeps its position through power loss, so after a power-up the spool position is unknown. A start-up initialization routine should drive the machine to a known home state (retract B first, then A, by sensor feedback) before the automatic sequence is allowed to start. If the coil must not stay energized (heat, energy), command a pulse instead of a level, and check the minimum pulse time in the valve datasheet.

#### State Diagram

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> A_Out: Start, home OK, air OK
    A_Out --> B_Out_Dwell: a1 reached
    B_Out_Dwell --> B_In: b1 reached and dwell elapsed
    B_In --> A_In: b0 reached
    A_In --> Idle: a0 reached, cycle counted
    A_Out --> Fault: Step timeout
    B_Out_Dwell --> Fault: Step timeout
    B_In --> Fault: Step timeout
    A_In --> Fault: Step timeout
    Idle --> Fault: Air loss or E-stop
    Fault --> Idle: Reset with home position OK
```

#### SFC / GRAFCET Representation

The sequence can also be written as a **Sequential Function Chart** (IEC 61131-3) or **GRAFCET** (IEC 60848). Both describe a machine as steps (with actions) connected by transitions (with conditions):

```text
Step S0 (initial)
    Transition T0: PB_Start AND bHomeOK AND AirOK
Step S1   Action (N): Y_A_Ext
    Transition T1: A_Ext
Step S2   Action (N): Y_A_Ext, Y_B_Ext
    Transition T2: B_Ext AND dwell elapsed
Step S3   Action (N): Y_A_Ext
    Transition T3: B_Ret
Step S4   (no actions, valves at rest)
    Transition T4: A_Ret  -> back to S0
```

The qualifier N means the action is active only while the step is active. With bistable valves, the S (set) and R (reset) qualifiers are used instead, and the programmer is responsible for not leaving a coil latched.

### Advanced Sequencing

#### Parallel (Simultaneous) Motions

Sequence **A+ (B+ C+) A- (B- C-)** has two cylinders moving at the same time. In GRAFCET this is a **simultaneous divergence** (both branches start together) followed by a **convergence** (the next step starts only when both branches finish).

```mermaid
flowchart TD
    S0[Step 0: Idle] -->|Start| S1[Step 1: A+]
    S1 -->|a1| FORK{{Fork}}
    FORK --> S2[Step 2: B+]
    FORK --> S3[Step 3: C+]
    S2 -->|b1| JOIN{{Join}}
    S3 -->|c1| JOIN
    JOIN --> S4[Step 4: A-]
    S4 -->|a0| S5[Step 5: B- and C-]
    S5 -->|b0 and c0| S0
```

In a state-machine implementation, the parallel step simply commands both cylinders, and the transition requires the AND of both confirmations. Give each cylinder its own timeout, so a fault report says which one failed.

#### Pressure-Dependent Transitions

Some processes need a **force confirmation** rather than a position confirmation. For example, a clamp should be at full holding pressure before a press starts. A pressure switch (or a pressure sequence valve in a pure pneumatic circuit) on the clamp cylinder gives the transition condition: $a_1$ AND clamp pressure OK. The pressure condition should include a timeout, because a leak or worn seal otherwise stalls the sequence silently.

#### Time-Dependent Steps

Dwell times (cure time, pressing time, settling time) are timer-based transitions. They should be **additional** to the sensor confirmation, for example "$b_1$ AND dwell elapsed", and not a replacement for it, so the dwell only starts when the cylinder has actually arrived.

#### Repeated Motions and Alternative Branches

A motion repeated several times (for example B+ B- three times) is implemented with a **counter** in a loop: the step after B- either returns to B+ (count less than the target) or continues. In SFC this is an **alternative divergence**, with mutually exclusive transition conditions, so exactly one branch is taken.

#### Operating Modes

Real machines need more than an automatic cycle. A common structured approach is the **GEMMA** guide (Guide d'Etude des Modes de Marches et d'Arrets), which organizes modes into groups: normal production, stopping procedures, and failure procedures.

| Mode | Behavior |
| --- | --- |
| Automatic, continuous | Cycles repeat until stopped |
| Automatic, single cycle | One cycle per start command |
| Step-by-step | Each transition needs an operator confirmation, used for commissioning |
| Manual / jog | Individual actuators moved by pushbuttons, with interlocks preventing damaging motions |
| Initialization / homing | Drive the machine to the home position from any state |
| Cycle stop | Finish the current cycle, then stop in the home state |
| Emergency stop | Remove energy as defined by the safety concept, then restart only through a controlled reset |

### Timing, Flow, and Air Consumption

**Stroke time.** For a cylinder with stroke $L$ and average speed $v$:

$$t_{stroke}=\frac{L}{v}$$

Cycle time is the sum of all stroke times, valve and sensor response delays, and dwell times. Speed is set mainly by flow control valves, valve capacity, and tubing, and the cylinder's cushioning limits the usable end-of-stroke speed.

**Air consumption per cycle** (one extension and one retraction of each cylinder, converted to free air):

$$V_{cycle}=\sum_i\left(A_{i,piston}+A_{i,annulus}\right)\cdot L_i\cdot\frac{P_{gauge}+P_{atm}}{P_{atm}}$$

**Example: sizing the clamp and stamp station**

Given: cylinder A bore 32 mm, rod 12 mm, stroke 100 mm. Cylinder B bore 50 mm, rod 20 mm, stroke 150 mm. Supply pressure 6 bar gauge. Assumed average speeds: A 0.25 m/s, B 0.30 m/s. Assumed valve and sensor delay 0.05 s per step (4 steps) and a 0.5 s stamp dwell.

- Cylinder A: piston area $\pi(0.032)^2/4\approx8.04$ cm², annulus area $\pi(0.032^2-0.012^2)/4\approx6.91$ cm². Swept volume per cycle: $(8.04+6.91)\times10\approx149.5$ cm³, about 0.150 L.
- Cylinder B: piston area about 19.63 cm², annulus area about 16.49 cm². Swept volume per cycle: $(19.63+16.49)\times15\approx541.8$ cm³, about 0.542 L.
- Total swept volume: about 0.692 L at working pressure.
- Pressure ratio: $(6+1.013)/1.013\approx6.92$. Free-air consumption: $0.692\times6.92\approx4.79$ NL per cycle.
- At 10 cycles per minute: about 48 NL/min, before any allowance for tubing and valve dead volume and leakage.
- Stroke times: A takes $0.100/0.25=0.40$ s each way and B takes $0.150/0.30=0.50$ s each way.
- Cycle time: $0.40+0.50+0.50+0.40+0.20+0.50=2.5$ s, so the theoretical maximum rate is 24 cycles per minute.
- Peak flow, B extending at 0.30 m/s: $19.63\times10^{-4}\times0.30\approx5.89\times10^{-4}$ m³/s, about 35.3 L/min at working pressure, which is about 245 NL/min of free air.

**Output:** the compressed-air supply must deliver about 48 NL/min on average (plus margin) at 10 cycles per minute. The valve for cylinder B should have a rated flow comfortably above 245 NL/min, because tubing and fittings reduce the flow the cylinder actually receives. Use the manufacturer's flow curves for the final choice.

### Speed Control and Cycle Optimization

- **Meter-out throttling** (flow control in the exhaust line) gives stable speed on double-acting cylinders under varying load, and is the usual choice.
- **Quick-exhaust valves** mounted near the cylinder speed up the return stroke by venting directly.
- **Cushioning** (adjustable pneumatic or elastic) must be set so the cylinder reaches its end position without impact. The kinetic energy $E_k=\tfrac{1}{2}mv^2$ of the moving mass must stay below the cushion rating.
- **Valve placement.** Mounting valves close to the actuator shortens tubing, which improves response and reduces consumption.
- **Overlapping motions.** Where the process allows, start the next motion before the previous one completes only through explicitly designed parallel steps, never by relaxing sensor confirmation.
- **Reduced return pressure** (dual-pressure circuits) saves air on strokes that do no work.
- **Sensor placement.** Position sensors slightly before the end of stroke only if the process tolerates it. Early sensor signals shorten cycle time, but they must still confirm the final position needed for the next step.

### Safety and Fault Handling

- **Define the safe state.** Decide per actuator what should happen on loss of power or air. A monostable valve returns to a known position. A bistable valve holds its last position, and a double-acting gripper can release a part when air is lost. Make this decision from a risk assessment.
- **Emergency stop and energy isolation.** A hardware E-stop chain should act independently of the PLC program. A dump valve (a 3/2 valve that closes the supply and exhausts the downstream circuit) removes stored pressure. Compressed air remains in tubing after the supply is off, so provide a controlled exhaust path for maintenance.
- **Soft start.** Gradual pressurization after an E-stop or air loss avoids sudden uncontrolled motion.
- **Hazards.** Cylinders can deliver injurious force even at modest pressure. Guarding, two-hand control, and light curtains are applied according to the risk assessment. Safety functions require components and architectures that meet the required performance level under ISO 13849-1 (or IEC 62061); a standard PLC output and valve are not sufficient by themselves.
- **Interlocks.** Encode physical dependencies, such as "do not retract the clamp while the stamp is down", in the program and, where the risk demands it, in hardware.
- **Step supervision.** Each step needs a timeout. A cylinder that does not reach its sensor within the allowed time indicates air loss, a stuck valve, a failed sensor, or a mechanical block. Report distinct fault codes per cause.
- **Sensor plausibility.** Both end sensors of one cylinder active at once is physically impossible and indicates a wiring or sensor fault.
- **Standards.** Common references are ISO 4414 (pneumatic fluid power safety), ISO 12100 (risk assessment), and ISO 13849-1 (safety-related control systems). Confirm the current editions.

Behavior varies by component, supply conditions, and installation, so verify against manufacturer documentation and the machine's risk assessment.

### Commissioning

1. **Verify the air supply** at the correct pressure, with the regulator set within component ratings.
2. **Check tubing** against the schematic before applying pressure, because swapped lines reverse motion.
3. **Test each valve manually** with its manual override (with the cylinders unobstructed and the area clear) and confirm the direction of motion.
4. **Set flow controls** to a slow speed first, then increase gradually while adjusting cushioning.
5. **Adjust and test sensors**, confirming every sensor LED and every PLC input state at both end positions.
6. **Run step-by-step mode**, confirming that each transition fires on the intended sensor.
7. **Run automatic mode** with fault injection (block a cylinder, remove air, disconnect a sensor) and confirm the fault behavior.
8. **Record baseline stroke times** for each motion. These become the reference for later diagnostics.

### Troubleshooting

| Symptom | Possible causes | Checks |
| --- | --- | --- |
| Sequence stops at a step | Sensor not triggered, cylinder stuck, valve not switching, air supply low | Compare the PLC input state with the actual position, check coil LED and manual override, check pressure |
| Cylinder moves the wrong way | Swapped tubing, wrong coil assignment | Compare tubing with the schematic and the I/O list |
| Both bistable coils on at once | Signal overlap, a program error | Check the step logic, drive coils from steps and not directly from sensors |
| Jerky or slow motion | Leakage, throttles set too tight, undersized valve or tubing, friction | Compare stroke time with baseline, check flow controls and fittings |
| Heavy impact at the end of stroke | Cushioning too light, speed too high | Adjust cushioning, add shock absorbers, reduce speed |
| Sequence skips a step | Sensor stuck active, sensor mounted too early, transition on a wrong sensor | Check the input at the PLC, check the sensor position and the transition conditions |
| Random false faults | Timeout set too tight, contact bounce, electrical noise | Review timeout values against measured times, add input filtering, check wiring |
| Cycle time creeping upward | Wear, leakage, clogged filters, restricted exhaust | Trend the recorded stroke times, inspect seals and filters |
| Machine restarts unexpectedly after a stop | Latched step flags or valve states not initialized | Check the initialization routine and the start conditions |

### Design Checklist

1. Is the sequence written in notation and drawn as a displacement-step diagram?
2. Has every valve been checked for signal overlap?
3. Does every step have a confirmation condition and a timeout?
4. Is the safe state defined for loss of air, loss of power, and E-stop, and does the circuit achieve it?
5. Are bistable valves interlocked, and is there an initialization routine?
6. Are interlocks in place for every motion that could damage parts or hurt people?
7. Are actuators sized for force with margin, and are valves sized for flow?
8. Are speed control, cushioning, and quick exhaust specified?
9. Are manual, step-by-step, and automatic modes defined, with homing and reset behavior?
10. Do the schematic, I/O list, and program use the same tag names?

### Best Practices

- Drive valve coils from the **step number**, not directly from raw sensor signals, to remove signal overlap.
- Confirm every motion with a sensor and supervise it with a timeout, and use distinct fault codes.
- Use a **single sequencer structure** (state machine, step flags, or SFC) for the whole machine, and keep one step per motion or per parallel group.
- Prefer **monostable valves** where a defined position on power loss is wanted, and **bistable valves** where position retention matters, with a start-up homing routine.
- Provide a **home position check** before every automatic start.
- Wrap each actuator in a reusable function block with a common command, status, and fault interface.
- Record stroke times and cycle counts, and flag drift from the commissioning baseline.
- Keep the schematic, I/O list, sequence chart, and program consistent, and update them together.
- Design manual mode with interlocks as carefully as automatic mode, since many incidents happen during setup and recovery.

**Key Points**

- A sequence is described in notation (A+ B+ B- A-), drawn as a displacement-step diagram, and turned into a step table of valve commands and transition conditions.
- Signal overlap occurs on bistable valves when set and reset signals coexist. Sequences such as A+ B+ B- A- have it, while A+ B+ A- B- does not.
- The cascade method removes overlap by splitting the sequence into groups. $n$ groups need $n$ pressure lines and $n-1$ memory valves.
- PLC sequencers avoid overlap by driving coils from the step number, and add timeouts, plausibility checks, modes, and fault codes.
- Cycle time, peak flow, and air consumption follow from stroke times and swept volumes, and they size valves and the air supply.
- A defined safe state, interlocks, and a controlled restart are part of the circuit design, not an afterthought.

**Conclusion**

Pneumatic circuit design and sequencing connect actuator physics with control logic. A good design starts from a clear sequence and displacement-step diagram, checks for signal conflicts, and chooses a control method that eliminates them, whether that is a cascade, a shift register, or a PLC step sequencer. Sizing from force, speed, and air consumption calculations ensures the hardware can deliver the required cycle, while sensor confirmation, timeouts, interlocks, and defined safe states make the machine dependable. Structured modes, documentation, and baseline timing data then keep the system commissionable and maintainable over its life.

**Related Topics**

- Pneumatic cylinders and grippers
- Directional control valves
- Vacuum systems
- Flow control, quick-exhaust, and speed control circuits
- Pressure control and pressure sequence valves
- GRAFCET (IEC 60848) and Sequential Function Chart programming
- GEMMA operating-mode design
- Safety functions for pneumatic machinery (ISO 13849-1, ISO 4414)
- Valve terminals and fieldbus or IO-Link integration
- Predictive maintenance from stroke-time and cycle-count data