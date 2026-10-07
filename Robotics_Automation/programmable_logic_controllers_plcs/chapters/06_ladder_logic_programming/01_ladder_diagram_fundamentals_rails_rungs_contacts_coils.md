## Ladder Diagram Fundamentals: Rails, Rungs, Contacts, Coils


### Overview

**Ladder Diagram (LD)** is one of the five programming languages defined by IEC 61131-3. It is a graphical language derived from electromechanical relay-logic schematics. A program is drawn between two vertical **power rails** and is composed of horizontal **rungs**, each containing **contacts** (conditions) and **coils** (actions). Conceptually, "power flow" moves from the left rail through contacts to the coils on the right. A rung's coils are energized only when a continuous path of TRUE contacts connects the left rail to the coil.

A **Program Organization Unit (POU)** is the standard's reusable code container (a Program, Function, or Function Block). Ladder Diagram is one of the languages in which a POU body can be written, and it shares the same variable declaration model (`VAR`, `VAR_INPUT`, `VAR_OUTPUT`, and so on) as the other four languages.

**Key Points**

- LD is well suited to discrete (Boolean) logic such as interlocks, motor start/stop, and permissives.
- Power flow is a conceptual model: nothing physically flows, and the runtime evaluates Boolean expressions during the scan.
- Symbols, instruction names, and rung-structure rules vary by vendor. Behavior and syntax may vary by product and version.

### Historical and Conceptual Background

Ladder logic mirrors the wiring diagrams used for relay control panels, where a control voltage is applied between two vertical supply lines and each horizontal line holds switches and a relay coil. PLC ladder programming preserved this layout so that electricians could read and troubleshoot logic without learning a new notation.

| Relay Panel Concept | Ladder Diagram Equivalent |
| --- | --- |
| Vertical supply lines (L1, L2) | Left and right power rails |
| Horizontal control line | Rung |
| Pushbutton or limit switch contact | Contact bound to a BOOL variable |
| Relay coil or pilot light | Coil bound to a BOOL variable |
| Series wiring | Logical AND |
| Parallel wiring | Logical OR |
| Auxiliary relay | Internal (memory) BOOL variable |

### Structure of a Ladder Program

```mermaid
flowchart LR
    L[Left power rail] --> C1[Contact: condition]
    C1 --> C2[Contact: condition]
    C2 --> K[Coil: output]
    K --> R[Right power rail]
```

An LD network is a set of graphical elements connected by horizontal and vertical lines:

| Element | Role |
| --- | --- |
| **Left power rail** | Source of the "power flow" state, always TRUE |
| **Right power rail** | Optional termination, and in the standard has no state of its own; many tools draw it, some omit it |
| **Rung (network)** | One horizontal logic line, evaluated as a unit |
| **Link (connection line)** | Carries a Boolean power-flow state between elements |
| **Contact** | Tests a BOOL and passes or blocks power flow |
| **Coil** | Writes a BOOL from the incoming power-flow state |
| **Function or function block box** | Called from a rung, optionally with `EN`/`ENO` pins |

### Power Rails

The **left power rail** is the origin of power flow. Every rung begins from it, and the flow state entering the first element of a rung is TRUE. The **right power rail** closes the drawing. In the IEC 61131-3 model, it is a graphical boundary rather than a data element, and some vendors omit it visually or place coils at the far right by convention.

**Key Points**

- Rungs are independent networks. Each must connect to the left rail through at least one path.
- A rung with no contacts (only a coil) is permitted, and the coil is always energized. It is rarely a good design choice.

### Rungs

A **rung** is a single network that evaluates conditions and drives one or more outputs. Rungs are typically evaluated **top to bottom** and, within a rung, **left to right**, once per scan of the owning task.

**Logic Rules Within a Rung**

| Wiring | Logical Meaning | Boolean Expression |
| --- | --- | --- |
| Contacts in **series** | AND | $A \land B$ |
| Contacts in **parallel** branches | OR | $A \lor B$ |
| Series contact after a branch | AND with the branch result | $(A \lor B) \land C$ |

**Example: Series and Parallel Combination**

```plaintext
|                                                                |
|---+----[ A ]----+----[ C ]----------------( Out )-------------|
|   |             |                                              |
|   +----[ B ]----+                                              |
|                                                                |
```

$$Out = (A \lor B) \land C$$

**Rung Evaluation Order and Its Consequences**

```mermaid
flowchart TD
    S[Scan start] --> I[Read inputs into the input image]
    I --> R1[Evaluate rung 1]
    R1 --> R2[Evaluate rung 2]
    R2 --> RN[Evaluate rung N]
    RN --> O[Write output image to outputs]
    O --> E[Scan end]
```

When rung 5 reads a variable that rung 9 writes, rung 5 sees the value from the previous scan. Rung order therefore matters for any variable written and read within the same program. The I/O image model shown above (inputs latched at scan start, outputs written at scan end) is typical, but timing and image handling differ by platform. [Unverified: some controllers update I/O immediately or on separate schedules.]

### Contacts

A **contact** reads the value of an associated BOOL variable and decides whether power flow passes through it. Contacts never modify the variable.

| Contact | Symbol | Passes Power When |
| --- | --- | --- |
| Normally Open (NO) | `--[ ]--` | Variable is TRUE |
| Normally Closed (NC) | `--[/]--` | Variable is FALSE |
| Positive transition-sensing | `--[P]--` | Variable changes FALSE to TRUE (one scan) |
| Negative transition-sensing | `--[N]--` | Variable changes TRUE to FALSE (one scan) |

**Truth Table for NO and NC Contacts**

| Variable | NO Contact Output | NC Contact Output |
| --- | --- | --- |
| FALSE | Blocked (FALSE) | Passes (TRUE) |
| TRUE | Passes (TRUE) | Blocked (FALSE) |

The output of a contact is:

$$Q_{out} = Q_{in} \land V \quad \text{(NO)} \qquad Q_{out} = Q_{in} \land \lnot V \quad \text{(NC)}$$

where $Q_{in}$ is the incoming power-flow state and $V$ is the contact's variable.

**Physical Versus Logical Interpretation (Important)**

An NO or NC contact in ladder refers to the **state of the variable**, not the wiring of the physical device. A field pushbutton wired normally closed (NC) produces a TRUE input when unpressed. To act on "button pressed," the logic must therefore use an NC contact (or equivalent) on that input. Confusing the two is a common source of inverted logic.

```plaintext
Field device: Stop pushbutton, wired NC (fail-safe)
Input state:  TRUE when unpressed, FALSE when pressed or wire broken
Ladder use:   --[ Stop_PB ]--   (NO contact) passes power while NOT pressed
```

Wiring stop buttons NC means a broken wire is treated as a stop request, which is the conventional fail-safe practice. Ladder logic then uses a normal-open contact to mean "not stopped."

**Edge Contacts**

Transition-sensing contacts pass power for exactly one scan when the variable changes state. They are implemented internally with a stored previous value, so each use consumes its own memory. Their tool representation varies: some platforms provide edge contacts, others require `R_TRIG` and `F_TRIG` function blocks.

```iecst
(* Equivalent using standard function blocks, in ST *)
StartEdge(CLK := Start_PB);
IF StartEdge.Q THEN
    Counter := Counter + 1;
END_IF;
```

**Comparison and Function Contacts**

Many tools allow comparison blocks (`>`, `<`, `=`) to act as contacts that pass power when the comparison is TRUE. In the standard, these are functions with `EN`/`ENO` semantics placed in the rung.

### Coils

A **coil** writes the incoming power-flow state to a BOOL variable. It is the normal end element of a rung.

| Coil | Symbol | Behavior |
| --- | --- | --- |
| Standard (output) coil | `--( )--` | Variable := power flow (TRUE or FALSE, every scan) |
| Negated coil | `--(/)--` | Variable := NOT power flow |
| Set (latch) coil | `--(S)--` | Sets variable TRUE when power flows. Does nothing otherwise |
| Reset (unlatch) coil | `--(R)--` | Sets variable FALSE when power flows. Does nothing otherwise |
| Positive transition coil | `--(P)--` | Variable TRUE for one scan on power-flow rising edge |
| Negative transition coil | `--(N)--` | Variable TRUE for one scan on power-flow falling edge |

**Coil Behavior Summary**

| Power Flow | `( )` Coil | `(/)` Coil | `(S)` Coil | `(R)` Coil |
| --- | --- | --- | --- | --- |
| FALSE | Variable = FALSE | Variable = TRUE | Unchanged | Unchanged |
| TRUE | Variable = TRUE | Variable = FALSE | Variable = TRUE | Variable = FALSE |

**Key Points**

- A standard coil writes on every scan: it both sets and clears the variable. Set and reset coils write only when their rung is TRUE, so the variable holds its value otherwise.
- Latched variables (`S` coil) should have a clear, single reset location. Scattered set and reset coils for the same variable are hard to debug.
- Multiple standard coils writing the same variable across different rungs create a conflict: the last write in the scan wins, and earlier writes are overwritten. Avoid this pattern.
- Coils are normally connected to internal or output BOOL variables. Whether a coil may drive an input variable is tool dependent.

### Variables Behind Contacts and Coils

Contacts and coils are bound to BOOL variables declared in the POU (or global variable lists). Physical I/O is reached by mapping variables to direct addresses.

```iecst
PROGRAM MotorLadder
VAR
    Start_PB   AT %IX0.0 : BOOL;   (* Start pushbutton, wired NO *)
    Stop_PB    AT %IX0.1 : BOOL;   (* Stop pushbutton, wired NC *)
    Overload   AT %IX0.2 : BOOL;   (* Thermal overload, TRUE = healthy *)
    Motor_Run  AT %QX0.0 : BOOL;   (* Contactor coil output *)
END_VAR
(* Body drawn in Ladder Diagram *)
END_PROGRAM
```

### Worked Example 1: Seal-In (Latching) Start/Stop Circuit

The most common ladder pattern uses an output's own contact in parallel with the start button to hold the output on after the button is released.

```plaintext
|                                                                    |
|---+---[ Start_PB ]---+---[ Stop_PB ]---[ Overload ]---( Motor_Run )--|
|   |                  |                                              |
|   +---[ Motor_Run ]--+                                              |
|                                                                    |
```

Note: in the standard drawing, the seal-in branch spans from the rail side of `Start_PB` to the junction after it. The text sketch above is illustrative.

Boolean equivalent:

$$Motor\_Run = (Start\_PB \lor Motor\_Run) \land Stop\_PB \land Overload$$

Here `Stop_PB` and `Overload` are NO contacts on inputs that are TRUE when healthy (NC field wiring), so either a stop press or a tripped overload breaks the rung.

The same logic in Structured Text:

```iecst
Motor_Run := (Start_PB OR Motor_Run) AND Stop_PB AND Overload;
```

**Output (Scan-by-Scan Behavior)**

| Scan | Start_PB | Stop_PB | Overload | Motor_Run (result) | Explanation |
| --- | --- | --- | --- | --- | --- |
| 1 | FALSE | TRUE | TRUE | FALSE | Nothing requested |
| 2 | TRUE | TRUE | TRUE | TRUE | Start pressed |
| 3 | FALSE | TRUE | TRUE | TRUE | Held by the seal-in contact |
| 4 | FALSE | FALSE | TRUE | FALSE | Stop pressed, seal-in broken |
| 5 | FALSE | TRUE | TRUE | FALSE | Motor stays off until restarted |

### Worked Example 2: Set/Reset Latching

```plaintext
|---[ Start_PB ]------------------------------( S )-- Motor_Run----|
|                                                                  |
|---[/ Stop_Ok ]------------------------------( R )-- Motor_Run----|
```

Here `Stop_Ok` is a hypothetical BOOL that is TRUE when the system is healthy, so the NC contact passes power when a stop condition exists.

Set/reset latching is compact, but the order matters. If both rungs are TRUE in the same scan, the **later rung wins** because it executes last. Placing the reset rung after the set rung produces reset-dominant behavior, which is the safer default for start/stop logic. The standard also offers the `SR` (set-dominant) and `RS` (reset-dominant) function blocks, which make dominance explicit.

```iecst
Latch(SET1 := Start_PB, RESET := NOT Stop_Ok);  (* RS: reset dominant *)
Motor_Run := Latch.Q1;
```

[Unverified: exact `SR`/`RS` instance parameter names follow the standard in most tools but may differ in some.]

### Worked Example 3: Interlocked Forward/Reverse Control

```plaintext
|---[ Fwd_PB ]---[/ Rev_Out ]---[ Stop_PB ]---( Fwd_Out )---------|
|                                                                 |
|---[ Rev_PB ]---[/ Fwd_Out ]---[ Stop_PB ]---( Rev_Out )---------|
```

$$Fwd\_Out = Fwd\_PB \land \lnot Rev\_Out \land Stop\_PB$$



$$Rev\_Out = Rev\_PB \land \lnot Fwd\_Out \land Stop\_PB$$

Each direction's coil is blocked by the opposite direction's output through an NC contact (**software interlock**). This prevents both being commanded at once in logic. Where a simultaneous energization could damage equipment, also provide a hardware interlock (mechanically or electrically interlocked contactors), because software alone does not protect against a failed output or welded contact. Safety-related interlocks should follow the applicable safety standards and use certified safety components rather than standard ladder logic alone.

### Branches, Parallel Coils, and Junctions

| Feature | Description |
| --- | --- |
| **Parallel branch (OR)** | Multiple paths join at a junction, and power flows if any path is TRUE |
| **Multiple coils on one rung** | Several coils in parallel each receive the same power-flow state |
| **Nested branches** | A branch inside another branch, with depth limits varying by tool |
| **Vertical connections** | Joins horizontal links so that flow can move between lines, and support varies by tool |

```plaintext
|---[ Enable ]---+---( Lamp_1 )----------------------------|
|                 |                                        |
|                 +---( Lamp_2 )----------------------------|
```

**Key Points**

- Power flow moves left to right through contacts. Whether power may flow backward through a vertical connection is undefined or restricted by the standard and by tools, so avoid drawing sneak paths.
- Some environments restrict coil placement (one coil per rung, coils only at the right edge). Check the target tool.

### EN/ENO and Function Blocks in Rungs

Functions and function blocks may be placed on a rung as boxes. Optional `EN` (enable) and `ENO` (enable out) pins connect them to power flow.

| Pin | Meaning |
| --- | --- |
| `EN` | When TRUE the box executes. When FALSE it is skipped |
| `ENO` | TRUE if the box executed without error. Otherwise FALSE |

```plaintext
|---[ Enable ]---| ADD  |---( Done )----|
|                | IN1 OUT |            |
|   Value_A -----| IN2     |----- Sum   |
|   Value_B -----|         |            |
```

When a function block is skipped because `EN` is FALSE, its internal state is not updated. For timers and edge detectors, this means they do not see the current input, so behavior can differ from expectations. [Unverified: skipped-instance behavior depends on the block and runtime.]

### Standard Function Blocks Commonly Used in Ladder

| Block | Typical Role |
| --- | --- |
| `TON` | On-delay timer |
| `TOF` | Off-delay timer |
| `TP` | Pulse timer |
| `CTU`, `CTD`, `CTUD` | Up, down, and up-down counters |
| `R_TRIG`, `F_TRIG` | Rising and falling edge detectors |
| `SR`, `RS` | Set-dominant and reset-dominant bistables |

**Example: On-Delay Alarm**

```plaintext
|---[ Level_High ]---| TON        |---( Alarm )-------------|
|                    | IN     Q   |                         |
|             T#5s --| PT     ET  |                         |
```

`Alarm` becomes TRUE once `Level_High` has remained TRUE continuously for 5 seconds. Timer accuracy is bounded by the task cycle time.

### Ladder Versus Other Languages

| Aspect | LD | ST | FBD |
| --- | --- | --- | --- |
| Best fit | Discrete interlocks and control | Math, data, algorithms | Analog and signal flow |
| Online diagnostics | Live highlighted power flow | Value display only (typically) | Live signal values |
| Readability at scale | Moderate, sprawling for large logic | High if structured | Moderate |
| Learning curve for electricians | Low | Higher | Medium |

### Best Practices

- Keep one rung to one logical purpose, and add a rung comment describing intent.
- Use descriptive variable names, following a consistent convention, and comment I/O addresses.
- Write each output variable with a **single standard coil** in one location.
- Prefer seal-in patterns or `RS`/`SR` blocks with an explicit dominance choice over scattered `S` and `R` coils.
- Wire stop, overload, and emergency stop devices **normally closed** and use the resulting TRUE-when-healthy state in logic.
- Keep field-device addressing at the program layer, and pass values into reusable function blocks.
- Keep rungs short enough to read on one screen, and split long logic across rungs using intermediate BOOL variables.
- Order rungs so that a variable is written before it is read in the same scan, wherever possible.
- Document any deliberate reliance on previous-scan values.

### Common Pitfalls

- Confusing the device's wiring (NO or NC) with the contact type used in the logic.
- Multiple standard coils writing the same variable, leaving only the last write effective.
- Scattering `S` and `R` coils for the same variable, making state changes hard to trace.
- Forgetting that `S`/`R` coils do not clear or set the variable when their rung is FALSE.
- Relying on rung order without realizing that a later rung's write is not visible to an earlier rung until the next scan.
- Using an edge contact or edge function block instance in more than one place, so the instances interfere.
- Skipping timer or counter instances with conditional rungs, freezing their internal state.
- Depending on software interlocks alone for equipment or personnel protection.
- Assuming that coil placement, branch depth, and instruction names behave identically across vendors.
- Leaving latched outputs without a defined state after power loss, since `RETAIN` and restart behavior vary by platform.

**Conclusion**

Ladder Diagram represents discrete control logic as rungs between power rails, with contacts testing Boolean variables in series (AND) and parallel (OR) and coils writing the result. Understanding power-flow evaluation, the scan order of rungs, the difference between device wiring and contact type, and the distinct write behavior of standard, negated, set, and reset coils gives a sound basis for reading and writing ladder programs. Clear single-writer outputs, fail-safe input wiring conventions, and careful rung ordering produce logic that is readable and dependable.

**Related Topics**

- Timers and counters in ladder logic (TON, TOF, TP, CTU, CTD)
- Latching, seal-in, and dominance (SR versus RS)
- Edge detection: rising and falling edge contacts and function blocks
- Comparison and math instructions in ladder
- Scan cycle, I/O image, and rung execution order
- Interlocks, permissives, and start/stop circuit design patterns
- EN/ENO handling and error propagation
- Ladder program structure with subroutines and function block calls
- Troubleshooting ladder with online power-flow monitoring
- Safety circuits and safety-rated PLC programming