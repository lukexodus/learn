## Rungs, Rails, and Program Flow

### Overview

Ladder Diagram (LD) is a graphical PLC programming language defined in IEC 61131-3. It borrows its visual form from electromechanical relay control schematics. A ladder program looks like a ladder lying on its side: two vertical **rails** and many horizontal **rungs** between them. Each rung expresses one piece of control logic, and the PLC evaluates the rungs in a defined order during every program scan.

This topic covers how a ladder program is structured, how logic "flows" through a rung, how rungs are ordered and executed, and how execution is steered across routines.

**Key Points**

- Rails are the vertical lines at the left and right of the diagram. They represent the logical power source and return, not real electrical conductors.
- A rung is one horizontal network of input conditions (contacts) and output actions (coils, function blocks, instructions).
- "Power flow" (also called logical continuity) is a metaphor: it shows whether a rung's conditions evaluate to TRUE.
- Rungs execute top to bottom and left to right inside each scan. Rung order can change program behavior.
- Program flow can be redirected with jumps, subroutine calls, and master control instructions, depending on the platform.

---

### Origin and Concept

Before PLCs, machine control used hard-wired relay panels. Engineers documented them as **ladder schematics**: a hot line on the left, a neutral or return line on the right, and each control circuit drawn as a horizontal line between them with switches in series and a load at the end. PLC manufacturers adopted this notation so that electricians and technicians could read and maintain PLC programs without learning a new paradigm.

| Relay-Panel Concept | PLC Ladder Equivalent |
| --- | --- |
| Control power line (L1) | Left power rail |
| Return line (L2 / neutral) | Right power rail (often implicit) |
| Normally open pushbutton or relay contact | Normally open (NO) contact, "examine if closed" |
| Normally closed pushbutton or relay contact | Normally closed (NC) contact, "examine if open" |
| Relay coil, pilot light, contactor coil | Output coil |
| Switches wired in series | Contacts in series (AND logic) |
| Switches wired in parallel | Contacts in parallel branches (OR logic) |

---

### Anatomy of a Ladder Program

#### Power Rails

- **Left power rail:** The starting point of every rung. Logical "power" originates here and is always considered TRUE.
- **Right power rail:** The termination point. In IEC 61131-3 it completes the circuit metaphor. Many software environments draw it but do not require it, and some hide it entirely. Behavior and appearance vary by vendor.

#### Rungs

A rung is a single connected network that begins at the left rail. Conceptually it has two zones:

1. **Condition zone (left side):** Input contacts, comparisons, and other tests that produce a Boolean result.
2. **Action zone (right side):** Output coils or instruction blocks that execute or change state when the condition zone is TRUE (or according to the instruction's own rules).

#### Basic Elements

| Element | Symbol (text form) | Meaning |
| --- | --- | --- |
| Normally open contact | `--[ ]--` | TRUE when the referenced bit is 1 |
| Normally closed contact | `--[/]--` | TRUE when the referenced bit is 0 |
| Output coil | `--( )--` | Writes rung state to a bit |
| Negated coil | `--(/)--` | Writes the inverse of rung state |
| Set (latch) coil | `--(S)--` | Sets bit to 1 when rung is TRUE; holds it afterward |
| Reset (unlatch) coil | `--(R)--` | Clears bit to 0 when rung is TRUE; holds it afterward |
| Positive-transition contact | `--[P]--` | TRUE for one scan on a 0 to 1 change |
| Negative-transition contact | `--[N]--` | TRUE for one scan on a 1 to 0 change |

#### Rung Diagram

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 220" width="640" height="220" font-family="monospace" font-size="13">
<title>Anatomy of a Ladder Rung (svg_diagram)</title>
<rect x="0" y="0" width="640" height="220" fill="white" />
<text x="320" y="20" text-anchor="middle" font-weight="bold">Anatomy of a Ladder Rung (svg_diagram)</text>
<line x1="40" y1="40" x2="40" y2="200" stroke="black" stroke-width="4" />
<line x1="600" y1="40" x2="600" y2="200" stroke="black" stroke-width="4" />
<text x="40" y="214" text-anchor="middle">Left rail</text>
<text x="600" y="214" text-anchor="middle">Right rail</text>
<line x1="40" y1="80" x2="140" y2="80" stroke="black" stroke-width="2" />
<line x1="140" y1="68" x2="140" y2="92" stroke="black" stroke-width="2" />
<line x1="160" y1="68" x2="160" y2="92" stroke="black" stroke-width="2" />
<line x1="160" y1="80" x2="260" y2="80" stroke="black" stroke-width="2" />
<text x="150" y="58" text-anchor="middle">Start_PB</text>
<text x="150" y="108" text-anchor="middle">NO contact</text>
<line x1="260" y1="68" x2="260" y2="92" stroke="black" stroke-width="2" />
<line x1="280" y1="68" x2="280" y2="92" stroke="black" stroke-width="2" />
<line x1="258" y1="92" x2="282" y2="68" stroke="black" stroke-width="2" />
<line x1="280" y1="80" x2="380" y2="80" stroke="black" stroke-width="2" />
<text x="270" y="58" text-anchor="middle">Stop_PB</text>
<text x="270" y="108" text-anchor="middle">NC contact</text>
<path d="M 460 64 Q 450 80 460 96" fill="none" stroke="black" stroke-width="2" />
<path d="M 480 64 Q 490 80 480 96" fill="none" stroke="black" stroke-width="2" />
<line x1="380" y1="80" x2="460" y2="80" stroke="black" stroke-width="2" />
<line x1="480" y1="80" x2="600" y2="80" stroke="black" stroke-width="2" />
<text x="470" y="58" text-anchor="middle">Motor_Run</text>
<text x="470" y="108" text-anchor="middle">Output coil</text>
<line x1="140" y1="150" x2="140" y2="80" stroke="black" stroke-width="2" />
<line x1="40" y1="150" x2="100" y2="150" stroke="black" stroke-width="2" />
<line x1="100" y1="138" x2="100" y2="162" stroke="black" stroke-width="2" />
<line x1="120" y1="138" x2="120" y2="162" stroke="black" stroke-width="2" />
<line x1="120" y1="150" x2="140" y2="150" stroke="black" stroke-width="2" />
<text x="110" y="180" text-anchor="middle">Motor_Run</text>
<text x="330" y="150" text-anchor="middle">Branch = OR path (seal-in)</text>
<text x="210" y="38" text-anchor="middle">Condition zone</text>
<text x="500" y="38" text-anchor="middle">Action zone</text>
</svg>

---

### Power Flow as a Logical Concept

"Power flow" describes whether a continuous path of TRUE elements exists from the left rail to a given point. Nothing electrical moves in the PLC. The processor evaluates Boolean states from memory.

- A **normally open contact** passes power flow when its bit is **1**.
- A **normally closed contact** passes power flow when its bit is **0**.
- Elements in **series** pass flow only if **all** pass flow (AND).
- Elements in **parallel** pass flow if **any** branch passes flow (OR).
- A coil receives the rung-condition-in state and writes it to its bit.

**Boolean mapping**

$$Output = (A \cdot B) + C$$

This corresponds to contacts A and B in series, with contact C on a parallel branch.

| Ladder Pattern | Boolean Expression | Structured Text Equivalent |
| --- | --- | --- |
| A in series with B | $A \cdot B$ | `Y := A AND B;` |
| A in parallel with B | $A + B$ | `Y := A OR B;` |
| NC contact of A | $\overline{A}$ | `Y := NOT A;` |
| (A series B) parallel C | $(A \cdot B) + C$ | `Y := (A AND B) OR C;` |
| Seal-in (latching) circuit | $Y = (Start + Y) \cdot \overline{Stop}$ | `Y := (Start OR Y) AND NOT Stop;` |

**Important:** Because it is not true current flow, ladder logic permits constructs that would be impossible or dangerous in hard wiring, such as using the same contact address many times, or reading a coil's state anywhere in the program. Conversely, some wiring concepts such as reverse-direction "sneak paths" are restricted or rejected by programming software. Rules differ by vendor.

---

### Execution Order: Left to Right, Top to Bottom

Within a routine or program organization unit, the PLC solves logic in a fixed order.

1. Rungs execute **from the first rung to the last** (top to bottom).
2. Within a rung, elements are evaluated **from left to right**, with branches resolved as the logic reads them.
3. A rung's output instructions update the bit states in memory immediately (in most platforms) so that later rungs in the same scan can see the new value.

**Key Points**

- An output changed in rung 5 is visible to rung 6 in the same scan.
- The same output is **not** visible to rung 4 until the next scan, because rung 4 has already executed.
- Whether a rung's output writes directly to the physical output point or to an output image table first depends on the platform and configuration. Most systems write to an image and transfer it to hardware at the end of the scan [behavior varies by platform and by any immediate-output instructions used].

---

### The PLC Scan Cycle

Ladder rungs run inside a repeating cycle called the **scan**.

```mermaid
flowchart TD
    A[Power-up / Mode = RUN] --> B[Read physical inputs into input image]
    B --> C[Execute program: Rung 0, Rung 1, ... Rung N]
    C --> D[Write output image to physical outputs]
    D --> E[Housekeeping: communications, diagnostics, watchdog reset]
    E --> B
```

| Phase | Action |
| --- | --- |
| Input scan | Field input states are copied to an input image table (a memory snapshot). |
| Program scan | Rungs are solved in order using the input image and internal memory. |
| Output update | The output image table is transferred to the physical output modules. |
| Housekeeping | Communications, diagnostics, and watchdog service occur. |

**Scan time**

$$T_{scan} = T_{input} + T_{program} + T_{output} + T_{overhead}$$

A commonly used estimate of the worst-case delay between a field input change and the corresponding output response is:

$$T_{response,max} \approx T_{filter} + 2 \cdot T_{scan} + T_{output}$$

The factor of two arises because an input change can occur just after the input scan and wait nearly a full scan to be read, then take another scan to be processed and written. This is an approximation. Actual timing depends on module update rates, task configuration, and whether immediate I/O instructions are used.

**Input snapshot consequence:** Because inputs are sampled once per scan, an input pulse shorter than the scan time (plus input filtering) can be missed entirely. High-speed events need interrupt tasks, hardware high-speed counters, or immediate-input features.

---

### Worked Example: Start/Stop Seal-In Rung

**Requirement:** A momentary Start button starts a motor. A momentary Stop button (wired normally closed) stops it. The motor must stay running after Start is released.

**Tags**

| Tag | Type | Description |
| --- | --- | --- |
| `Start_PB` | Input | NO pushbutton |
| `Stop_PB` | Input | NC pushbutton, field wired so the bit is 1 when not pressed |
| `Overload_OK` | Input | Overload relay auxiliary, 1 when healthy |
| `Motor_Run` | Output | Motor contactor coil |

**Ladder representation (text form)**

```plaintext
|                                                          |
|   Start_PB      Stop_PB     Overload_OK      Motor_Run   |
|---[ ]----+-------[ ]----------[ ]-------------( )--------|
|          |                                               |
|  Motor_Run                                               |
|---[ ]----+                                               |
|                                                          |
```

**Equivalent Structured Text**



```
Motor_Run := (Start_PB OR Motor_Run) AND Stop_PB AND Overload_OK;
```

**Example scan trace**

| Scan | Start_PB | Stop_PB | Overload_OK | Motor_Run (before) | Motor_Run (after) | Explanation |
| --- | --- | --- | --- | --- | --- | --- |
| 1 | 0 | 1 | 1 | 0 | 0 | No path: Start_PB and Motor_Run are both 0 |
| 2 | 1 | 1 | 1 | 0 | 1 | Start_PB closes the top branch; coil turns on |
| 3 | 0 | 1 | 1 | 1 | 1 | Start released; Motor_Run branch keeps the rung TRUE |
| 4 | 0 | 0 | 1 | 1 | 0 | Stop pressed; Stop_PB contact opens the series path |
| 5 | 0 | 1 | 1 | 0 | 0 | Stop released; no path, motor stays off |

**Output**

The motor starts on a Start press, holds without Start, and drops out on Stop or an overload trip. Failing safe means that a broken wire on `Stop_PB` (bit reads 0) stops the motor, which is why stop functions are wired normally closed.

---

### Branches, Parallel Paths, and Nesting

A **branch** splits power flow into parallel paths that rejoin later in the same rung.

- **OR logic:** A branch placed around contacts makes any one path sufficient.
- **Nested branches:** Branches may sit inside other branches for complex Boolean expressions.
- **Output branches:** Multiple outputs can be placed on parallel branches at the right side of a rung so that one condition drives several actions.

**Example: one condition driving multiple outputs**

```plaintext
|   Cycle_Start                                   Pump_On  |
|---[ ]----+--------------------------------------( )------|
|          |                                               |
|          |                                      Light_On |
|          +--------------------------------------( )------|
|                                                          |
```

**Example: nested branch**

$$Y = (A + B) \cdot (C + D \cdot E)$$

```plaintext
|    A          C                              Y           |
|---[ ]--+----[ ]--+----------------------------( )--------|
|        |         |                                       |
|    B   |     D      E                                    |
|---[ ]--+    [ ]----[ ]                                   |
|             (D and E series on lower branch of C-group)  |
```

**Platform restrictions** [behavior varies by software]:

- Some platforms do not allow power flow to run right to left through a branch.
- Some limit the number of branch levels or the placement of contacts on a vertical link.
- A few allow vertical "bridge" contacts. Others reject them and require the logic to be redrawn.

---

### Rung Order and Its Effects

Because rungs are solved sequentially and memory updates immediately, the **placement of rungs changes behavior**.

#### Order Dependence

**Example A: dependent output after its source**

```plaintext
Rung 0:  --[ Sensor_A ]------------------( Flag )--
Rung 1:  --[ Flag ]----------------------( Lamp )--
```

`Lamp` follows `Sensor_A` in the **same scan**, because `Flag` is updated before rung 1 reads it.

**Example B: reversed order**

```plaintext
Rung 0:  --[ Flag ]----------------------( Lamp )--
Rung 1:  --[ Sensor_A ]------------------( Flag )--
```

`Lamp` follows `Sensor_A` one scan later, because rung 0 reads the old value of `Flag`. At typical scan times this delay is small, but it can matter with one-shots, counters, and state-sequencing logic.

#### Duplicate Coils

If the same bit is written by output coils in more than one rung, the **last rung executed in the scan wins**, because it overwrites earlier results. The processor does not combine the rungs.

```plaintext
Rung 10: --[ A ]--------------------( Y )--
Rung 20: --[ B ]--------------------( Y )--
```

`Y` reflects only `B` at the end of the scan, because rung 20 overwrites rung 10. Most programming tools warn about duplicate coils. A common fix is to combine conditions on one rung:

```plaintext
|   A                                                  Y    |
|---[ ]----+-------------------------------------------( )--|
|          |                                                |
|   B      |                                                |
|---[ ]----+                                                |
```

**Note:** Set and reset coils are commonly used on the same bit across rungs by design. Even then, the last executed instruction determines the final state in a scan.

#### Rung Execution with Latching Instructions

| Instruction pair | Rung TRUE | Rung FALSE |
| --- | --- | --- |
| Set / Latch | Bit set to 1 | Bit unchanged |
| Reset / Unlatch | Bit cleared to 0 | Bit unchanged |
| Standard coil | Bit set to 1 | Bit cleared to 0 |

If both a Set and a Reset rung are TRUE in the same scan, the one placed **later** in the program wins. This is sometimes used deliberately to create "reset-dominant" logic, with the reset rung placed last.

---

### Rung Types by Function

| Rung Type | Description | Example |
| --- | --- | --- |
| Permissive / interlock | Conditions that must be TRUE before an action | Guard closed AND air pressure OK |
| Seal-in (holding) | Output contact in parallel with start condition | Motor start/stop |
| Latch / unlatch | Set and reset coils retain state through power flow loss | Alarm memory |
| Timer rung | Condition enables a timer instruction | TON timer for a delay |
| Counter rung | Pulses increment or decrement a count | Parts counter |
| Compare / math | Comparison contacts or computation blocks | Level greater than setpoint |
| One-shot | Produces a single-scan pulse on a transition | Rising edge trigger |
| Sequencing (state) | Each rung or step energizes the next state | Step 10 to Step 20 |

---

### Controlling Program Flow

Normal flow is "run every rung in the main routine every scan." Platforms provide instructions to change that.

#### Organization Units

IEC 61131-3 defines **Program Organization Units (POUs)**: programs, function blocks, and functions. Vendors map these into their own structures:

| Concept | IEC 61131-3 | Typical Rockwell | Typical Siemens |
| --- | --- | --- | --- |
| Top-level cyclic code | Program | Main routine in a Program, inside a Task | OB1 (Organization Block) |
| Reusable block without memory | Function | Add-On Instruction (stateless style) or subroutine | FC |
| Reusable block with memory | Function Block | Add-On Instruction | FB with instance data block |
| Task scheduling | Task (cyclic, event) | Continuous, periodic, event tasks | Cyclic and interrupt OBs |

Names and details vary by manufacturer and software version.

#### Jump and Label

A **jump** (JMP) skips rungs by moving execution to a matching **label** (LBL).

```plaintext
Rung 5:  --[ Skip_Section ]------------------( JMP  Skip_Label )--
Rung 6:  ... (skipped when Skip_Section = 1)
Rung 7:  ... (skipped)
Rung 8:  --( LBL  Skip_Label )--
```

**Key Points**

- Rungs skipped by a jump are **not executed**.
- Outputs in skipped rungs **hold their last state**. Coils are not turned off automatically. Timers and counters in skipped rungs freeze rather than reset, in most platforms.
- Jumping backward can create loops that extend scan time, risking a watchdog fault.

#### Subroutine Calls

A **jump to subroutine** (JSR) transfers execution to another routine, which runs its rungs and returns (RET) to the rung after the call.

```plaintext
Main routine:
Rung 0:  --[ Auto_Mode ]----------------------( JSR  Auto_Sequence )--
Rung 1:  --[ Manual_Mode ]--------------------( JSR  Manual_Control )--
```

Calling a subroutine only when its mode is active is a way to reduce scan time and organize the program, with the same "frozen outputs" caveat for routines not called.

#### Master Control Relay (MCR)

An MCR instruction pair brackets a zone of rungs. When the MCR rung is FALSE, **non-retentive outputs** in the zone are de-energized, while retentive (latch) outputs are generally not affected. The zone is still scanned. It is a software zone-disable and **must not** replace a hard-wired emergency stop circuit.

| Method | Skipped rungs scanned? | Non-retentive outputs |
| --- | --- | --- |
| JMP / LBL | No | Hold last state |
| JSR (not called) | No | Hold last state |
| MCR zone (FALSE) | Yes | Turned off |

[Exact behavior of MCR, jumps, and timers in skipped areas varies by PLC family. Consult the instruction reference for the target platform.]

---

### Sequencing with Rungs

Ladder programs often structure sequences as **states** where one rung (or rung group) latches a step bit and clears the previous one.

```plaintext
Rung 0:  Step_Idle  Start_Cmd                 Step_Fill
         --[ ]--------[ ]----------------------(L)--
                                              Step_Idle
                                              --(U)--

Rung 1:  Step_Fill  Level_High                Step_Drain
         --[ ]--------[ ]----------------------(L)--
                                              Step_Fill
                                              --(U)--

Rung 2:  Step_Fill                            Fill_Valve
         --[ ]---------------------------------( )--
```

Place state-transition rungs carefully, because transition rungs placed before action rungs affect when actions respond. Many programmers group all transitions first, then all outputs, to keep behavior predictable.

---

### Program Flow Through a Rung: Step-by-Step Evaluation

**Example rung**

```plaintext
|   A        B                                      Y        |
|---[ ]-----[/]--+----------------------------------( )------|
|                 |                                           |
|   C             |                                           |
|---[ ]-----------+                                           |
```

Expression: $Y = (A \cdot \overline{B}) + C$ (shown schematically; the exact branch position determines the grouping).

| A | B | C | $A \cdot \overline{B}$ | Y |
| --- | --- | --- | --- | --- |
| 0 | 0 | 0 | 0 | 0 |
| 1 | 0 | 0 | 1 | 1 |
| 1 | 1 | 0 | 0 | 0 |
| 0 | 0 | 1 | 0 | 1 |
| 1 | 1 | 1 | 0 | 1 |

---

### Design Best Practices

- **One idea per rung.** Short rungs are easier to read, monitor, and troubleshoot.
- **Place conditions on the left, actions on the right.** Follow the convention so any technician can read the program.
- **Use one output coil per bit** (except deliberate set/reset usage) and keep that coil in a predictable location.
- **Order rungs logically:** inputs and permissives, then mode logic, sequencing, then output rungs.
- **Prefer normally closed field wiring for stops and safety-related sensors** so wire breaks fail safe.
- **Use rung comments and descriptive tag names.** `Conv1_Motor_Run` beats `B3:0/5`.
- **Keep the scan time predictable.** Avoid loops that depend on external conditions to end.
- **Do not use the PLC program alone for personnel safety.** Use certified safety relays or safety PLCs with hard-wired emergency stops, and follow applicable standards.
- **Document branch intent.** Complex nested branches should be annotated or simplified.
- **Use edge-detect (one-shot) instructions** for triggers rather than relying on scan timing.

---

### Common Mistakes and Troubleshooting

| Symptom | Likely Cause | Remedy |
| --- | --- | --- |
| Output flickers or never holds | Duplicate coils overwriting each other | Combine rung logic or find the other coil with cross-reference |
| Motor runs, then will not stop | Stop wired NO but programmed as NC, or missing Stop contact in seal-in rung | Verify field wiring and rung logic together |
| Logic acts one scan late | Dependent rung placed before its source rung | Reorder rungs |
| Event missed intermittently | Input pulse shorter than scan time | Use interrupt task, high-speed input, or pulse-stretch hardware |
| Timer does not reset | Timer rung in a skipped or uncalled routine | Reset timers explicitly or restructure the flow |
| Output stuck ON in "disabled" section | Rungs skipped by JMP or JSR leave outputs unchanged | Explicitly turn off outputs or use MCR logic |
| Watchdog fault | Excessive scan time or an infinite loop | Remove or limit backward jumps; split into tasks |

**Online monitoring:** In RUN mode, programming software highlights contacts and coils that are TRUE, which makes power flow visible. Use this to trace why a rung is not energizing: follow the highlighted path from the left rail and find the first element that does not pass flow.

---

### Practice Exercises

1. Draw a start/stop circuit that also requires a guard-closed input and drops out if a thermal overload trips.
2. Write the Boolean expression for a rung with contacts A and B in series, in parallel with contact C, followed by NC contact D. Convert it to Structured Text.
3. Given two rungs that both drive coil `Y`, predict `Y` for all combinations of `A` and `B`, then rewrite them correctly.
4. Explain why swapping the order of a flag-setting rung and a flag-using rung changes the response time by one scan.
5. Estimate the worst-case response time for a system with a 10 ms scan, 5 ms input filter, and 2 ms output delay using the approximate response formula.

**Exercise 5 answer outline**

$$T_{response,max} \approx 5 + 2 \cdot 10 + 2 = 27 \text{ ms}$$



---

**Conclusion**

Ladder diagrams express control logic as rungs between two rails. Logical power flow determines whether each rung's outputs turn on, and the PLC solves rungs in a fixed top-to-bottom, left-to-right order every scan. Correct programs account for the scan cycle, rung order, duplicate coils, and flow-control instructions such as jumps, subroutine calls, and master control zones.

**Related Topics**

- Normally open and normally closed contact behavior
- Output coil types: latch, unlatch, negated, one-shot
- Timers and counters in ladder logic
- Edge detection (rising and falling transitions)
- Interlocking and permissive design
- Scan cycle optimization and task configuration
- IEC 61131-3 languages: Structured Text, Function Block Diagram, Sequential Function Chart
- State-machine design in ladder logic
- Online editing and forcing I/O safely
- Safety circuits and safety-rated PLCs