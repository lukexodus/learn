## Ladder Diagram Programming


### Overview

Ladder Diagram (LD) is a graphical programming language defined in IEC 61131-3. It derives from electrical relay-logic schematics, in which control circuits were drawn as rungs between two vertical power rails. LD remains the most widely used PLC language on factory floors because electricians and technicians can read it as a circuit. In Cyber-Physical Systems (CPS) and Industry 4.0, LD typically implements discrete interlocking, sequencing, and machine-level control, while higher-level orchestration and data exchange are handled by other layers.

A PLC executes ladder logic cyclically: it copies inputs into an input image, evaluates rungs top to bottom and left to right, and then copies the output image to physical outputs. This scan-based execution model (input scan, program scan, output scan) explains most ladder behaviors, including rung-order effects and one-scan delays.

**Key Points**

- A ladder program is a set of **rungs** between a **left power rail** and a **right power rail**.
- **Power flow** (a logical "true" signal) travels left to right through **contacts** (conditions) to **coils** (actions).
- Contacts in series implement AND, contacts in parallel implement OR, and a normally-closed contact implements NOT.
- Rungs are evaluated in order each scan, so rung order can change behavior.
- IEC 61131-3 standardizes the symbols and semantics, while addressing, instruction names, and some behaviors vary by vendor.

---

### Ladder Diagram Fundamentals

#### Anatomy of a Rung

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 300" width="760" height="300" font-family="Helvetica, Arial, sans-serif" font-size="12">
<title>Anatomy of a Ladder Rung (svg_diagram)</title>
<text x="380" y="22" text-anchor="middle" font-size="15" font-weight="bold">Anatomy of a Ladder Rung (svg_diagram)</text>
<line x1="60" y1="50" x2="60" y2="270" stroke="#34495e" stroke-width="4" />
<line x1="700" y1="50" x2="700" y2="270" stroke="#34495e" stroke-width="4" />
<text x="60" y="288" text-anchor="middle" font-size="11">Left rail</text>
<text x="700" y="288" text-anchor="middle" font-size="11">Right rail</text>
<line x1="60" y1="100" x2="140" y2="100" stroke="#000" stroke-width="2" />
<line x1="140" y1="85" x2="140" y2="115" stroke="#1b4f72" stroke-width="3" />
<line x1="170" y1="85" x2="170" y2="115" stroke="#1b4f72" stroke-width="3" />
<text x="155" y="75" text-anchor="middle" fill="#1b4f72">Start_PB</text>
<text x="155" y="135" text-anchor="middle" font-size="10">NO contact</text>
<line x1="170" y1="100" x2="270" y2="100" stroke="#000" stroke-width="2" />
<line x1="270" y1="85" x2="270" y2="115" stroke="#1b4f72" stroke-width="3" />
<line x1="300" y1="85" x2="300" y2="115" stroke="#1b4f72" stroke-width="3" />
<line x1="268" y1="112" x2="302" y2="88" stroke="#1b4f72" stroke-width="2" />
<text x="285" y="75" text-anchor="middle" fill="#1b4f72">Stop_PB</text>
<text x="285" y="135" text-anchor="middle" font-size="10">NC contact</text>
<line x1="300" y1="100" x2="520" y2="100" stroke="#000" stroke-width="2" />
<path d="M 520 80 Q 505 100 520 120" fill="none" stroke="#145a32" stroke-width="3" />
<path d="M 560 80 Q 575 100 560 120" fill="none" stroke="#145a32" stroke-width="3" />
<text x="540" y="75" text-anchor="middle" fill="#145a32">Motor</text>
<text x="540" y="135" text-anchor="middle" font-size="10">Output coil</text>
<line x1="560" y1="100" x2="700" y2="100" stroke="#000" stroke-width="2" />
<line x1="60" y1="190" x2="140" y2="190" stroke="#000" stroke-width="2" />
<line x1="140" y1="175" x2="140" y2="205" stroke="#1b4f72" stroke-width="3" />
<line x1="170" y1="175" x2="170" y2="205" stroke="#1b4f72" stroke-width="3" />
<text x="155" y="165" text-anchor="middle" fill="#1b4f72">Motor</text>
<text x="155" y="225" text-anchor="middle" font-size="10">Seal-in contact</text>
<line x1="100" y1="100" x2="100" y2="190" stroke="#000" stroke-width="2" />
<line x1="170" y1="190" x2="220" y2="190" stroke="#000" stroke-width="2" />
<line x1="220" y1="190" x2="220" y2="100" stroke="#000" stroke-width="2" />
<text x="380" y="215" text-anchor="middle" font-size="11" fill="#555">Condition logic (left of coil) drives the action (coil on the right)</text>
</svg>

A rung consists of:

- **Input (condition) elements**: contacts, comparison blocks, and function-block outputs placed on the left.
- **Output (action) elements**: coils, and function or function-block calls placed on the right.
- **Connections**: horizontal links (series) and vertical links (parallel branches).

#### Standard Graphical Elements (IEC 61131-3)

| Element | Symbol (text form) | Meaning |
| --- | --- | --- |
| **Normally open (NO) contact** | `--[ ]--` | Passes power when its Boolean variable is TRUE |
| **Normally closed (NC) contact** | `--[/]--` | Passes power when its Boolean variable is FALSE |
| **Positive-transition contact** | `--[P]--` | Passes power for one scan on a FALSE-to-TRUE change |
| **Negative-transition contact** | `--[N]--` | Passes power for one scan on a TRUE-to-FALSE change |
| **Coil** | `--( )--` | Writes the incoming power state to a Boolean variable |
| **Negated coil** | `--(/)--` | Writes the inverse of the incoming power state |
| **Set (latch) coil** | `--(S)--` | Sets variable TRUE when power flows and keeps it TRUE |
| **Reset (unlatch) coil** | `--(R)--` | Sets variable FALSE when power flows and keeps it FALSE |
| **Positive/negative-transition coils** | `--(P)--`, `--(N)--` | Output TRUE for one scan on the respective edge |

Naming note: the term "normally open" refers to the symbol's logic behavior with respect to the *variable*, not to the physical sensor wiring. Whether a physical sensor is wired NO or NC is a separate design decision.

#### Logic Equivalents

| Ladder arrangement | Boolean equivalent |
| --- | --- |
| Contacts in **series** | AND: $Y = A \cdot B$ |
| Contacts in **parallel** | OR: $Y = A + B$ |
| NC contact | NOT: $\overline{A}$ |
| Series-parallel network | Combined expression, e.g. $Y = (A + B) \cdot \overline{C}$ |

**Example**: the Boolean expression $Y = (A + B)\cdot\overline{C}$ is a parallel pair of contacts A and B in series with an NC contact C driving coil Y.



```
|--+--[ A ]--+--[/ C ]------------( Y )--|
|  |         |
|  +--[ B ]--+
```

---

### Ladder Execution Semantics

#### Rung Evaluation and the Scan Cycle

```mermaid
flowchart TD
    A[Input scan: physical inputs copied to input image] --> B[Evaluate rung 1]
    B --> C[Evaluate rung 2]
    C --> D[Evaluate rung N]
    D --> E[Output scan: output image copied to physical outputs]
    E --> F[Housekeeping and communications]
    F --> A
```

- Within a scan, rungs are evaluated sequentially in program order. Within a rung, power flow is evaluated left to right.
- A coil updates its variable immediately in the output image or internal memory, so later rungs in the same scan see the *new* value, while earlier rungs saw the *old* value.
- Physical outputs change only at the output scan. If a coil is written several times in one scan, only the final value reaches the field.

**Key Points**

- **Order dependency**: a consumer rung placed *before* its producer rung sees the previous scan's value, producing a one-scan delay.
- **Double coil problem**: writing the same Boolean with a standard coil in more than one rung makes the last evaluated rung win, which usually causes hard-to-diagnose behavior. Use a single coil per output and combine conditions with parallel branches, or use set/reset coils deliberately.
- Edge detection (P/N contacts or `R_TRIG`/`F_TRIG`) is per scan, so pulses shorter than one scan may be missed.

#### Memory and Addressing

IEC 61131-3 defines symbolic variables and optional direct addresses:

| Prefix | Area | Example |
| --- | --- | --- |
| `%I` | Input | `%IX0.0` |
| `%Q` | Output | `%QX0.0` |
| `%M` | Memory (markers) | `%MX1.0`, `%MW10` |

Best practice is to use **symbolic names** (`Start_PB`, `Motor_Run`) and bind them to addresses once in the I/O table or variable declarations, so logic remains readable and portable. Vendors may use their own address formats (for example, tag-based addressing in some platforms). Check the target platform's documentation.

---

### Core Ladder Patterns

#### Pattern 1: Direct Output



```
|--[ Sensor_Present ]--------------( Lamp ) --|
```

`Lamp` follows `Sensor_Present` each scan.

#### Pattern 2: Seal-In (Latching) Circuit

The classic start/stop motor circuit holds an output on using its own contact.



```
|--+--[ Start_PB ]--+--[/ Stop_PB ]--[/ Overload ]--( Motor_Run )--|
|  |                |
|  +--[ Motor_Run ]-+
```

**Behavior**

1. Pressing `Start_PB` energizes `Motor_Run`.
2. The parallel `Motor_Run` contact keeps the rung true after `Start_PB` is released (the **seal-in**).
3. Opening any series NC condition (`Stop_PB` pressed or `Overload` tripped) breaks power flow and drops the coil.

**Wiring convention**: for fail-safe behavior, stop buttons and overload contacts are usually wired as physically **normally closed** field devices, so a broken wire reads as FALSE and stops the motor. With an NC field device wired to an input, the input is TRUE when healthy. The ladder then uses a normally **open** (examine-if-true) contact for it, because the variable is TRUE during normal operation. The `[/ Stop_PB ]` symbols above assume the variable is TRUE when the button is *pressed*. Always confirm the logic polarity of each tag.

#### Pattern 3: Set/Reset Latch



```
|--[ Start_PB ]----------------------(S) Motor_Run--|
|--[ Stop_PB ]-----------------------(R) Motor_Run--|
```

- If both rungs are true in the same scan, the **last rung wins**. Put the reset rung last to give stop priority (reset-dominant).
- Set/reset latches retain state in memory, whereas seal-in logic depends on continuous rung conditions.

#### Pattern 4: Interlocking (Mutual Exclusion)



```
|--[ Fwd_PB ]--[/ Rev_Run ]--[/ Stop_PB ]--( Fwd_Run )--|
|--[ Rev_PB ]--[/ Fwd_Run ]--[/ Stop_PB ]--( Rev_Run )--|
```

Each direction's coil contains an NC contact of the opposing coil, so both cannot be energized together. For safety-critical reversing, also provide **hardware interlocks** (mechanically interlocked contactors), since software alone is not sufficient.

#### Pattern 5: One-Shot (Edge Detection)



```
|--[P Start_PB ]-----------------------( Start_Pulse )--|
```

`Start_Pulse` is TRUE for exactly one scan after `Start_PB` goes from FALSE to TRUE. This is useful for incrementing counters, triggering sequences, and logging events.

#### Pattern 6: Flasher (Oscillator) Using Timers



```
|--[ Enable ]--[/ T2.Q ]--[ TON T1, PT=T#500ms ]--|
|--[ T1.Q ]----------------[ TON T2, PT=T#500ms ]--|
|--[ T1.Q ]--------------------------( Blink )--|
```

Two on-delay timers alternate: T1 times the "on" interval and T2 times the "off" interval, producing a periodic square wave of period $T = PT_1 + PT_2$.

---

### Function Blocks in Ladder

#### Timers (IEC 61131-3 Standard Function Blocks)

| FB | Behavior |
| --- | --- |
| **TON** (on-delay) | `Q` goes TRUE after `IN` has been TRUE for `PT`. `ET` shows elapsed time. `Q` drops when `IN` goes FALSE |
| **TOF** (off-delay) | `Q` goes TRUE when `IN` goes TRUE and stays TRUE for `PT` after `IN` goes FALSE |
| **TP** (pulse) | `Q` is TRUE for exactly `PT` after a rising edge on `IN`, independent of further input changes during the pulse |

Inputs and outputs: `IN` (BOOL), `PT` (TIME), `Q` (BOOL), `ET` (TIME).



```
        +-------+
|  TON  |
Start --|IN    Q|--( Alarm_Delayed )
 T#5s --|PT   ET|--
        +-------+
```

Timer accuracy is limited by the scan or task period, because timers are updated when the block is executed. Resolution and exact behavior vary by vendor. Many Allen-Bradley-style platforms use different timer structures (`TON` with `.PRE`, `.ACC`, `.DN`), so check platform documentation.

#### Counters

| FB | Behavior |
| --- | --- |
| **CTU** (count up) | Increments `CV` on each rising edge of `CU`. `Q` TRUE when `CV >= PV`. `R` resets |
| **CTD** (count down) | Decrements `CV` on each rising edge of `CD`. `Q` TRUE when `CV <= 0`. `LD` loads `PV` |
| **CTUD** (up/down) | Combines both, with `QU` and `QD` outputs |



```
          +-------+
Part_Sw --|CU   Q |--( Batch_Full )
Reset   --|R    CV|--
   12   --|PV     |
          +-------+
```

Counters respond to edges evaluated once per scan. If input pulses can arrive faster than the scan rate, use a **high-speed counter** hardware feature instead.

#### Edge Detection Blocks

`R_TRIG` and `F_TRIG` produce a one-scan pulse on `Q` for a rising or falling edge of `CLK`. Each instance stores the previous state, so **each edge detection needs its own instance**.

#### Bistable Blocks

`SR` (set-dominant) and `RS` (reset-dominant) are standard bistable function blocks. Their dominance rules define the outcome when set and reset are simultaneously TRUE.

#### Comparison, Math, and Move Operations

Ladder implementations commonly provide boxed operations with an enable input (`EN`) and an enable output (`ENO`):

| Category | Examples |
| --- | --- |
| **Comparison** | `GT`, `GE`, `EQ`, `NE`, `LE`, `LT` |
| **Arithmetic** | `ADD`, `SUB`, `MUL`, `DIV`, `MOD` |
| **Data movement** | `MOVE` (assignment) |
| **Selection** | `SEL`, `MAX`, `MIN`, `LIMIT`, `MUX` |
| **Type conversion** | `INT_TO_REAL`, `REAL_TO_INT`, and similar |

**Example**: scaling a raw 16-bit analog count to engineering units:

$$EU = EU_{min} + \frac{Raw - Raw_{min}}{Raw_{max} - Raw_{min}}(EU_{max} - EU_{min})$$



```
|--[ Scaling_En ]--[ DIV_Check ]--+---------------+--|
| Temp_EU :=    |
| SCALE(Raw_AI) |
                                  +---------------+
```

Guard against divide-by-zero and range errors. Many platforms flag math faults, so verify behavior in the vendor documentation.

---

### Worked Example: Conveyor with Batch Counting

**Example**

**Requirements**

- Start and stop pushbuttons control a conveyor motor with seal-in logic.
- An overload trip stops the motor.
- A photoeye counts parts. After 10 parts, the motor stops and a batch-complete lamp turns on.
- A reset pushbutton clears the batch.

**Variable table**

| Name | Type | Role |
| --- | --- | --- |
| `Start_PB` | BOOL | Start button (TRUE when pressed) |
| `Stop_OK` | BOOL | Stop circuit healthy (TRUE when not pressed, NC field wiring) |
| `Overload_OK` | BOOL | Overload healthy (TRUE when OK, NC field wiring) |
| `Photoeye` | BOOL | Part detected (TRUE when beam broken) |
| `Reset_PB` | BOOL | Batch reset |
| `Batch_Done` | BOOL | Internal flag |
| `Conveyor_Run` | BOOL | Motor contactor output |
| `Batch_Lamp` | BOOL | Indicator output |
| `Part_Counter` | CTU | Counter instance |

**Ladder logic**



```
Rung 1: Conveyor run (seal-in with healthy-circuit permissives)
|--+--[ Start_PB ]----+--[ Stop_OK ]--[ Overload_OK ]--[/ Batch_Done ]--( Conveyor_Run )--|
|  |                  |
|  +--[ Conveyor_Run ]+

Rung 2: Part counting
        +---------+
Photoeye|CU      Q|--( Batch_Done )
Reset_PB|R      CV|--
    10  |PV       |
        +---------+
        Part_Counter (CTU)

Rung 3: Batch lamp
|--[ Batch_Done ]-------------------------------( Batch_Lamp )--|
```

**Output / behavior**

1. Pressing `Start_PB` energizes `Conveyor_Run`, which seals itself in.
2. Each photoeye rising edge increments `Part_Counter.CV`.
3. At `CV = 10`, `Batch_Done` becomes TRUE. Rung 1 loses its `/Batch_Done` permissive, so the conveyor stops, and `Batch_Lamp` turns on.
4. `Reset_PB` clears the counter, `Batch_Done` goes FALSE, and the operator can restart.
5. Pressing the stop button (opening `Stop_OK`) or an overload trip also drops `Conveyor_Run`.

**Conclusion**: this example combines seal-in logic, fail-safe NC field wiring, counters, and permissive interlocks in a small, readable structure. Rung 2 appears after Rung 1, so `Batch_Done` takes effect on the following scan (a one-scan delay), which is typically harmless here.

---

### Structured Text Equivalent

The same logic expressed in Structured Text (ST), useful for understanding the language mapping:

```iecst
PROGRAM Conveyor
VAR
    Start_PB     : BOOL;
    Stop_OK      : BOOL;
    Overload_OK  : BOOL;
    Photoeye     : BOOL;
    Reset_PB     : BOOL;
    Conveyor_Run : BOOL;
    Batch_Lamp   : BOOL;
    Part_Counter : CTU;
END_VAR

Part_Counter(CU := Photoeye, R := Reset_PB, PV := 10);

Conveyor_Run := (Start_PB OR Conveyor_Run)
                AND Stop_OK
                AND Overload_OK
                AND NOT Part_Counter.Q;

Batch_Lamp := Part_Counter.Q;
END_PROGRAM
```

Here the counter is evaluated before the motor logic, so the stop condition takes effect in the same scan. This illustrates how execution order changes timing.

---

### Program Organization in Ladder

IEC 61131-3 Program Organization Units (POUs) apply to ladder as well:

| POU | Description | Use in LD |
| --- | --- | --- |
| **Program** | Top-level executable unit assigned to a task | Main machine logic |
| **Function Block (FB)** | Reusable unit with internal state (instances) | Motor control block, valve block, PID wrapper |
| **Function (FC)** | Stateless, returns a value | Scaling, limit checks |

Recommended structure:

- Encapsulate repeated equipment logic (motors, valves, drives) into **function blocks** with standardized inputs and outputs, and instantiate them per device.
- Separate **I/O mapping**, **equipment control**, **sequencing**, and **alarm** logic into distinct programs or routines.
- Keep rungs short and single-purpose, with a rung comment describing intent.

---

### Common Pitfalls and Troubleshooting

| Issue | Cause | Remedy |
| --- | --- | --- |
| Output flickers or behaves erratically | Double coil on the same variable | Use one coil per variable and merge conditions |
| One-scan delay in logic | Consumer rung placed before producer rung | Reorder rungs or accept and document the delay |
| Missed fast pulse | Input pulse shorter than the scan time or the input filter | Use interrupts, a high-speed counter, or a faster task |
| Motor starts unexpectedly after power restoration | Retentive latch or seal-in state restored | Clear states on startup or require a fresh start command |
| Logic inverted relative to field | Confusion between NC field device and NO/NC ladder symbol | Document tag polarity in the variable table |
| Timer value drifts or is coarse | Timer updated only when executed, limited by scan time | Run timing logic in a fixed-interval task |
| Counter counts multiple times per event | Level-sensitive input or contact bounce | Use edge detection and input filtering |
| Stuck in fault after trip | Latch not reset | Provide explicit reset logic with permissives |

**Debugging tools**: online monitoring (power flow highlighting), forcing (use with extreme caution, since forcing bypasses logic and can create hazards), cross-reference tables, and scan-time monitoring.

---

### Best Practices

- Use **meaningful symbolic names** and a documented naming convention.
- Write **rung comments** explaining *why* the logic exists, not only *what* it does.
- Prefer **normally-closed field wiring** for stop and safety-related inputs so wire breaks fail safe.
- Avoid **double coils**, and avoid deep nesting that hurts readability.
- Do not implement **personnel-safety functions** (emergency stop, light curtains, guard interlocks) in standard ladder alone. Use safety-rated hardware and logic per applicable standards (for example IEC 62061 and ISO 13849).
- Define **startup, shutdown, and fault behavior** explicitly.
- Use **function blocks** for reusable equipment modules.
- Version-control programs and review changes. Test in simulation before deployment.
- Use **Structured Text** for algorithms, string handling, and complex math, and ladder for discrete interlocks and troubleshooting-friendly logic. Mixed-language projects are common.

**Key Points**

- LD is optimized for **readability by maintenance staff** and for Boolean logic. It is less convenient for complex data processing.
- Behavior depends on the scan model, so reasoning about *order* and *timing* is a core skill.
- Vendor implementations differ in instruction sets, addressing, timer and counter structures, and import/export formats, even though the IEC 61131-3 semantics are the common foundation. Behavior may vary by platform and firmware version.

---

**Related Topics**

- Function Block Diagram (FBD) programming
- Structured Text (ST) programming
- Sequential Function Chart (SFC) and state-machine design
- Instruction List (IL) and its deprecation in recent editions of the standard
- IEC 61131-3 data types, variables, and Program Organization Units
- Task configuration, scheduling, and interrupt-driven execution
- PID control and analog scaling in PLCs
- Motor control circuits and interlocking design
- Safety logic and functional safety (IEC 61508, IEC 62061, ISO 13849)
- PLCopen standards (motion control, XML exchange format)
- Simulation, testing, and version control for PLC projects
- Object-oriented extensions in IEC 61131-3 (3rd edition)