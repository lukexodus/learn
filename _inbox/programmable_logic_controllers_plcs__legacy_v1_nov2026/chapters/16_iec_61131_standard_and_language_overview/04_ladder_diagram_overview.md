## Ladder Diagram Overview


### Overview

**Ladder Diagram (LD)** is a graphical programming language of the IEC 61131-3 standard that expresses control logic in a form derived from electrical relay ladder schematics. A program is drawn as a series of horizontal **rungs** (also called **networks**) placed between two vertical **power rails**. Each rung combines **contacts** (conditions) and **coils** (actions), and may include **function blocks** and **functions** for timing, counting, arithmetic, and comparison.

**Refresher: the IEC 61131-3 language set.** IEC 61131-3 is the part of the IEC 61131 series that defines the programming languages and software model for programmable controllers. Ladder Diagram is one of its graphical languages. The others are Function Block Diagram (FBD) and Sequential Function Chart (SFC), plus the textual language Structured Text (ST). Older editions also defined Instruction List (IL). Ladder Diagram is the most widely used language for discrete (on/off) machine control, largely because electricians and maintenance technicians can read it with little training.

LD is valued for:

- **Readability for troubleshooting:** online monitoring highlights which contacts conduct and which coils are energized, so a technician can see why an output is on or off.
- **Direct correspondence to relay logic:** legacy relay schematics translate naturally into ladder.
- **Compact expression of Boolean interlocks and permissives.**

**Disclaimer:** Symbol sets, available coil types, edge-detection behavior, rung evaluation order, right-power-rail handling, the treatment of function blocks and `EN`/`ENO`, and the handling of jumps differ between vendors, tools, and editions of the standard. Behavior described as implementation-dependent below should be verified against the documentation for the specific controller, programming tool, and firmware.

### The Relay-Logic Analogy

An electrical control schematic shows a power source on the left, a path of switches (contacts), and a load (a relay coil or lamp) on the right. If a continuous conducting path exists, the load energizes. LD preserves this picture, but the "conducting path" is now a **Boolean state** evaluated by the controller.

| Relay circuit | Ladder Diagram element | Meaning in the controller |
| --- | --- | --- |
| Positive supply line | Left power rail | Always TRUE (logic source) |
| Return line | Right power rail | Termination of the rung (often implicit or ignored by the tool) |
| Normally open switch | Normally open (NO) contact | Passes TRUE when its Boolean variable is TRUE |
| Normally closed switch | Normally closed (NC) contact | Passes TRUE when its Boolean variable is FALSE |
| Switches in series | Contacts in series | Logical **AND** |
| Switches in parallel | Contacts in parallel (branch) | Logical **OR** |
| Relay coil or lamp | Coil | Writes the rung's state to a Boolean variable |
| Wire | Link (horizontal or vertical line) | Carries a Boolean state, called **power flow** |

**Key Points**

- No real current flows. **Power flow** is the metaphor for the Boolean value carried by a link.
- A link is either **TRUE** (power flows) or **FALSE** (no power flow).
- Unlike a hardwired circuit, a ladder program is **evaluated sequentially** in software. Coils do not act simultaneously, and the order of evaluation matters (see the evaluation section).

### Anatomy of a Ladder Diagram

```mermaid
flowchart TD
    LD["Ladder Diagram program"]
    RAIL["Power rails: left rail always TRUE"]
    NET["Rungs / Networks: evaluated in order"]
    COND["Condition elements: contacts, comparison and logic boxes"]
    ACT["Action elements: coils, assignment, function block calls"]
    FLOW["Flow control: jumps, labels, return"]
    LINK["Links: horizontal AND, vertical OR"]
    LD --> RAIL
    LD --> NET
    NET --> COND
    NET --> ACT
    NET --> FLOW
    NET --> LINK
```

#### Rungs (Networks)

A **rung** is one connected group of elements between the left power rail and its output(s). A rung may contain several outputs and a mix of series and parallel logic. Tools number rungs, and many allow a title and comment for each.

#### Links and Power Flow

- A **horizontal link** passes the state from the element on its left to the element on its right.
- A **vertical link** joins the outputs of parallel branches. The state of a vertical link is the **logical OR** of the states entering it from the left.
- A TRUE state propagates **left to right**. Standard-conforming ladder does not allow power flow from right to left (a "backward" path). Some relay-style tools reject such rungs, and some historical tools allow them with ambiguous meaning. Avoid them.

#### Contacts

| Symbol | Name | Passes TRUE when |
| --- | --- | --- |
| `-- |  | --` |
| `-- | / | --` |
| `-- | P | --` |
| `-- | N | --` |

A contact computes:

$$Y = L \wedge X \quad \text{(NO contact)} \qquad Y = L \wedge \overline{X} \quad \text{(NC contact)}$$

where $L$ is the incoming link state, $X$ is the Boolean variable, and $Y$ is the outgoing link state.

**Key Points**

- A contact **reads** a variable. It never changes it.
- The word "normally" refers to the contact's un-energized state, not to the state of the real field device. A normally closed **field device** wired to an input can need either an NO or NC contact in software, depending on how the wiring is arranged. See the wiring-fail-safe note in the best-practice section.
- Edge-sensing contacts need memory of the previous state. The tool provides this memory, often as a hidden or automatically allocated bit. [Inference: the allocation, scope, and first-scan behavior of that hidden bit are implementation-specific.]

#### Coils

A **coil** takes the state of the incoming link and writes a Boolean variable.

| Symbol | Name | Effect |
| --- | --- | --- |
| `( )` | Coil (non-retentive) | Variable := incoming state, written every evaluation (TRUE or FALSE) |
| `(/)` | Negated coil | Variable := NOT (incoming state) |
| `(S)` | Set (latch) coil | Variable becomes TRUE when the incoming state is TRUE, and otherwise keeps its value |
| `(R)` | Reset (unlatch) coil | Variable becomes FALSE when the incoming state is TRUE, and otherwise keeps its value |
| `(M)`, `(/M)` | Retentive (memorized) coils | Coil variable retained across a restart, where supported |
| `(SM)`, `(RM)` | Retentive set and reset coils | Set or reset with retained value, where supported |
| `(P)`, `(N)` | Positive and negative transition-sensing coils | Variable is TRUE for one evaluation on a rising (P) or falling (N) edge of the incoming state |

[Inference: the exact set of coil symbols available differs by tool. Many vendors provide only `( )`, `(S)`, `(R)`, and edge-related instructions, and implement retention through variable properties instead of special coil symbols.]

**Key Points**

- A **non-retentive coil** writes its variable on **every execution**, whether the incoming state is TRUE or FALSE. It therefore makes the rung the single controlling writer of that variable.
- **Set and reset coils** change the variable only on a TRUE incoming state. They create **memory** and also create the risk of a variable that stays ON after a restart or after the logic that set it is gone.
- Two coils writing the same variable (a **double coil**) cause the last executed coil to win. Avoid double coils.

#### Parallel Branches

A **branch** provides alternative paths between two points. Its output is TRUE if any path is TRUE.

```text
        Start_PB
|----+----| |----+----
|    |           |
|    +----| |----+
|        Auto_Req
```

Either `Start_PB` or `Auto_Req` allows power flow to the next element. The Boolean equivalent is `Start_PB OR Auto_Req`.

Branches can be **nested** (a branch inside a branch). Heavily nested ladder is hard to read, so prefer intermediate variables or splitting the logic across rungs.

#### Function Blocks and Functions in Ladder

Boxes represent functions and function blocks. The left side holds inputs, and the right side holds outputs.

- **EN** (enable) is an optional Boolean input. When TRUE, the function or function block executes. When FALSE, it does not execute.
- **ENO** (enable out) is an optional Boolean output. It is TRUE if the box executed without error, and it can pass power flow on to following elements.
- A function block box shows an **instance name** above the box (for example, `Delay_1` above a `TON`).
- Standard timers, counters, bistables, edge detectors, comparison functions, arithmetic functions, and conversion functions can all appear as boxes.

#### Execution Control Elements

| Element | Symbol | Meaning |
| --- | --- | --- |
| **Jump** | `-->>Label` | If the incoming state is TRUE, execution continues at the network marked by the label |
| **Label** | `Label:` | Marks a network as a jump target |
| **Return** | `--<RETURN>` | If the incoming state is TRUE, execution of the current POU ends |

**Key Points**

- Skipping networks stops updating anything in the skipped section, including timers, counters, and edge detectors. Their outputs and internal states then freeze or become stale. Jump over logic only when that is acceptable.
- Heavy use of jumps makes ladder harder to follow and defeats the graphical readability that justifies using LD.

### Evaluation Order and Execution Semantics

The standard describes LD in terms of power flow. In practice, controllers evaluate each rung by computing contact states and then writing coil variables, and they process rungs in a defined order.

```mermaid
flowchart TD
    A["Start of POU execution"] --> B["Select first network"]
    B --> C["Left rail state = TRUE"]
    C --> D["Evaluate elements left to right: AND for series, OR for parallel"]
    D --> E{"Output element reached"}
    E -- "Coil" --> F["Write variable: coil rule applies"]
    E -- "Function block or function" --> G["Execute if EN is TRUE, update outputs and ENO"]
    E -- "Jump" --> H["Continue at labeled network if state is TRUE"]
    F --> I{"More networks?"}
    G --> I
    H --> I
    I -- "Yes" --> B
    I -- "No" --> J["End of POU execution"]
```

**Typical behavior (verify per platform)**

1. Networks are evaluated **top to bottom**.
2. Within a network, elements are evaluated **left to right**, with branches combined by OR.
3. A contact reads the variable's **current value** at the moment it is evaluated. If the coil that writes that variable sits **later** in the program, the contact sees the value from the **previous execution**.
4. Writing a variable is immediate within memory, but physical outputs change only when the controller updates its output image at the end of the task or cycle.
5. If several rungs write the same variable, the **last** executed write determines the final value.

#### One-Execution Delay From Rung Ordering

```text
Network 1:     Ready
|----------------| |------------------( )---- Lamp
Network 2:    Sensor      Pump_On
|--------------| |---------| |----------( )---- Ready
```

In this arrangement, `Lamp` follows `Ready` one execution **late**, because the contact in network 1 reads `Ready` before network 2 updates it. Placing network 2 before network 1 removes the delay.

**Key Points**

- Order rungs as **inputs and conditioning, then decisions, then outputs**, so that consumers follow producers.
- An intentional one-execution delay should be marked with a comment.
- Evaluation order and the timing of I/O updates differ among platforms, so verify how the target handles them.

### Boolean Equivalence and Scan Behavior

Every ladder rung of contacts and a coil is a Boolean equation. For a rung with series and parallel elements, series corresponds to AND and parallel to OR.

For the standard start/stop seal-in rung, let $S$ be the start input, $M$ the motor output, $T$ the stop input, and $F$ the fault. The output at execution $n$ is:

$$M_n = (S_n \vee M_{n-1}) \wedge \overline{T_n} \wedge \overline{F_n}$$

where $M_{n-1}$ is the value of the coil variable from the previous execution (the "seal-in" contact reads the old value, since the coil is evaluated after the contact on the same rung).

**Truth table**

| $S_n$ | $M_{n-1}$ | $T_n$ | $F_n$ | $M_n$ | Comment |
| --- | --- | --- | --- | --- | --- |
| 0 | 0 | 0 | 0 | 0 | Idle |
| 1 | 0 | 0 | 0 | 1 | Start |
| 0 | 1 | 0 | 0 | 1 | Held by seal-in |
| 0 | 1 | 1 | 0 | 0 | Stop dominates |
| 1 | 0 | 1 | 0 | 0 | Stop blocks start |
| 1 | 1 | 0 | 1 | 0 | Fault dominates |

### Graphical Example: Seal-In Rung

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 270" width="820" height="270" role="img" aria-label="Ladder rung with start contact, seal-in branch, stop and fault contacts, and a motor coil">
<title>Start/Stop Seal-In Rung (svg_diagram)</title>
<rect width="820" height="270" fill="#ffffff" />
<text x="20" y="28" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Start/Stop Seal-In Rung (svg_diagram)</text>
<line x1="60" y1="50" x2="60" y2="220" stroke="#111111" stroke-width="3" />
<line x1="760" y1="50" x2="760" y2="220" stroke="#111111" stroke-width="3" />
<text x="60" y="242" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">left rail</text>
<text x="760" y="242" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">right rail</text>
<line x1="60" y1="100" x2="110" y2="100" stroke="#111111" stroke-width="2" />
<line x1="110" y1="100" x2="110" y2="160" stroke="#111111" stroke-width="2" />
<line x1="110" y1="100" x2="160" y2="100" stroke="#111111" stroke-width="2" />
<line x1="110" y1="160" x2="160" y2="160" stroke="#111111" stroke-width="2" />
<line x1="160" y1="82" x2="160" y2="118" stroke="#1f5fa8" stroke-width="3" />
<line x1="180" y1="82" x2="180" y2="118" stroke="#1f5fa8" stroke-width="3" />
<text x="170" y="72" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Start_PB</text>
<text x="170" y="134" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#555555">NO</text>
<line x1="160" y1="142" x2="160" y2="178" stroke="#1f5fa8" stroke-width="3" />
<line x1="180" y1="142" x2="180" y2="178" stroke="#1f5fa8" stroke-width="3" />
<text x="170" y="198" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Motor_Run</text>
<text x="170" y="212" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#555555">seal-in, NO</text>
<line x1="180" y1="100" x2="250" y2="100" stroke="#111111" stroke-width="2" />
<line x1="180" y1="160" x2="250" y2="160" stroke="#111111" stroke-width="2" />
<line x1="250" y1="100" x2="250" y2="160" stroke="#111111" stroke-width="2" />
<line x1="250" y1="100" x2="340" y2="100" stroke="#111111" stroke-width="2" />
<line x1="340" y1="82" x2="340" y2="118" stroke="#2e7d32" stroke-width="3" />
<line x1="360" y1="82" x2="360" y2="118" stroke="#2e7d32" stroke-width="3" />
<line x1="334" y1="116" x2="366" y2="84" stroke="#2e7d32" stroke-width="2" />
<text x="350" y="72" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Stop_PB</text>
<text x="350" y="134" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#555555">NC</text>
<line x1="360" y1="100" x2="460" y2="100" stroke="#111111" stroke-width="2" />
<line x1="460" y1="82" x2="460" y2="118" stroke="#2e7d32" stroke-width="3" />
<line x1="480" y1="82" x2="480" y2="118" stroke="#2e7d32" stroke-width="3" />
<line x1="454" y1="116" x2="486" y2="84" stroke="#2e7d32" stroke-width="2" />
<text x="470" y="72" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Fault</text>
<text x="470" y="134" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#555555">NC</text>
<line x1="480" y1="100" x2="655" y2="100" stroke="#111111" stroke-width="2" />
<path d="M 667 82 Q 650 100 667 118" fill="none" stroke="#c62828" stroke-width="3" />
<path d="M 693 82 Q 710 100 693 118" fill="none" stroke="#c62828" stroke-width="3" />
<text x="680" y="72" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Motor_Run</text>
<text x="680" y="134" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#555555">coil</text>
<line x1="705" y1="100" x2="760" y2="100" stroke="#111111" stroke-width="2" />

<text x="110" y="62" font-family="Arial, sans-serif" font-size="10" fill="`#555555`">OR branch</text>

<text x="330" y="196" font-family="Arial, sans-serif" font-size="11" fill="`#333333`">Series elements = AND, parallel branch = OR</text>

<text x="330" y="214" font-family="Arial, sans-serif" font-size="11" fill="`#333333`">Power flows left to right</text>

</svg>

### Worked Examples

#### Example 1: Motor Start/Stop With Seal-In

```text
Network 1: Motor start/stop with seal-in and fault interlock

      Start_PB                Stop_PB     Fault             Motor_Run
|----+---| |---+------------|/|---------|/|----------------( )----|
|    |         |
|    |         |
|    +---| |---+
|      Motor_Run
```

**Structured Text equivalent**

```pascal
Motor_Run := (Start_PB OR Motor_Run) AND NOT Stop_PB AND NOT Fault;
```

**Output (execution trace)**

| Execution | `Start_PB` | `Stop_PB` | `Fault` | `Motor_Run` after rung |
| --- | --- | --- | --- | --- |
| 1 | 0 | 0 | 0 | 0 |
| 2 | 1 | 0 | 0 | 1 |
| 3 | 0 | 0 | 0 | 1 (held by the `Motor_Run` contact) |
| 4 | 0 | 1 | 0 | 0 (stop breaks the path) |
| 5 | 0 | 0 | 0 | 0 (seal-in is gone, so a new start is needed) |

**Key Points**

- The stop and fault contacts sit in series **after** the seal-in branch, so they cut both the start path and the hold path. This makes stop dominant.
- Using NC contacts for stop in software assumes the physical stop button is wired normally closed (a wire break then acts as a stop). This is the common fail-safe wiring approach. Safety-relevant stops must also meet the applicable safety requirements, and cannot rely on standard ladder logic alone.

#### Example 2: Forward/Reverse With Software Interlock

```text
Network 2: Forward

      Fwd_PB                Stop_PB     Rev_Run     Fault       Fwd_Run
|----+---| |---+----------|/|---------|/|---------|/|--------( )----|
|    |         |
|    +---| |---+
|      Fwd_Run

Network 3: Reverse

      Rev_PB                Stop_PB     Fwd_Run     Fault       Rev_Run
|----+---| |---+----------|/|---------|/|---------|/|--------( )----|
|    |         |
|    +---| |---+
|      Rev_Run
```

**Output**

If `Fwd_Run` is TRUE, the NC contact on `Fwd_Run` in network 3 blocks `Rev_Run`. If both start buttons are pressed in the same execution from idle, network 2 evaluates first and sets `Fwd_Run`. Network 3 then sees `Fwd_Run` as TRUE and blocks `Rev_Run`. The outcome depends on rung order, so it should be a documented decision.

**Key Points**

- A software interlock does **not** replace the hardware interlock (mechanical or electrical) on the contactors. Software ordering does not control physical switching time, so reversing contactors need hardware protection.
- Cross-referencing coil states (rather than raw push-button states) makes the interlock robust against button timing.

#### Example 3: Positive Edge (One-Shot) Contact

```text
Network 4: Count a part on the rising edge of the sensor

      Part_Sensor                                  Part_Pulse
|----------|P|--------------------------------------( )----|
```

**Structured Text equivalent**

```pascal
Edge_Detect(CLK := Part_Sensor);    (* R_TRIG instance *)
Part_Pulse  := Edge_Detect.Q;
```

**Output**

| Execution | `Part_Sensor` | `Part_Pulse` |
| --- | --- | --- |
| 1 | 0 | 0 |
| 2 | 1 | 1 (one execution only) |
| 3 | 1 | 0 |
| 4 | 0 | 0 |
| 5 | 1 | 1 |

**Key Points**

- Edge detection works at the **task execution rate**. A pulse shorter than the execution period, or a rising edge between executions, can be missed. Use a faster task, hardware input filtering and interrupt inputs, or a high-speed counter for fast signals.
- Do not place an edge contact in a section that is not executed every cycle (skipped by a jump, for example), because it may then miss an edge or detect a false edge on resumption.

#### Example 4: On-Delay Timer in a Rung

```text
Network 5: Confirm pump running after 5 s

      Pump_On           Pump_Dly
                       +----------+
|------| |-------------| TON      |
|                      |          |
|                      |         Q|------------( )---- Pump_OK
|                      |          |
|             T#5s ----| PT      ET|---- Pump_Elapsed
|                      +----------+
```

**Structured Text equivalent**

```pascal
Pump_Dly(IN := Pump_On, PT := T#5s);
Pump_OK := Pump_Dly.Q;
Pump_Elapsed := Pump_Dly.ET;
```

**Output**

| Condition | `Pump_Dly.Q` | `Pump_Dly.ET` |
| --- | --- | --- |
| `Pump_On` FALSE | FALSE | `T#0s` |
| `Pump_On` TRUE for less than 5 s | FALSE | Rising toward `T#5s` |
| `Pump_On` TRUE for 5 s or more | TRUE | Held at `T#5s` |
| `Pump_On` returns to FALSE | FALSE | Reset to `T#0s` |

The timer measures elapsed time from the system clock, but its outputs refresh only when its instance is executed. Execute it every cycle.

#### Example 5: Up Counter

```text
Network 6: Count parts, reset on operator command

      Part_Pulse         Part_Cnt
                       +----------+
|-------| |------------| CTU      |
|                      |          |
|                      |         Q|------------( )---- Batch_Full
|                      |          |
|        Reset_PB -----| R      CV|---- Part_Count
|                      |          |
|          INT#50 -----| PV       |
|                      +----------+
```

**Output**

Each rising edge on `CU` (here fed by `Part_Pulse`) increments `CV`. When `CV >= PV`, `Q` becomes TRUE. `Reset_PB` TRUE resets `CV` to 0. Because `CTU` detects its own rising edge on `CU`, feeding it a level signal such as `Part_Sensor` directly also works. [Inference: some tools expect an explicit one-shot before the counter input, so check the instruction's documentation.]

#### Example 6: Set/Reset Latching and Dominance

```text
Network 7: Alarm latch

      High_Temp                                     Alarm_Latch
|----------| |------------------------------------(S)----|

Network 8: Operator reset

      Ack_PB            Temp_OK                     Alarm_Latch
|----------| |----------| |-------------------------(R)----|
```

**Output**

| `High_Temp` | `Ack_PB` and `Temp_OK` | `Alarm_Latch` |
| --- | --- | --- |
| TRUE | any | Becomes TRUE (latched) |
| FALSE | FALSE | Stays TRUE (memory) |
| FALSE | TRUE | Becomes FALSE |
| TRUE | TRUE | Network 8 executes last, so the reset wins |

**Key Points**

- When both set and reset conditions are TRUE in one execution, the coil **lower** in the program order executes last and wins. Place the dominant action (for example, reset or stop) last, and add a comment stating the intent.
- A latched bit with retentive storage remains set after a power cycle. Decide deliberately whether that is wanted, and reset command latches in initialization logic.
- The standard `SR` (set dominant) and `RS` (reset dominant) function blocks state the dominance explicitly, so they are often clearer than separate set and reset coils.

#### Example 7: Comparison and Arithmetic With EN/ENO

```text
Network 9: High-level alarm with hysteresis

           +---------+                 +---------+
|----------| GT      |-----------------| SR      |-----...
|  Level --| IN1   Q |                 |  S1     |
|  80.0 ---| IN2     |                 |         |
|          +---------+                 |         |
                                       ...

Network 10: Scale a raw analog count

 Enable_Scale     +----------+
|-------| |-------| EN   ENO |-------( )---- Scale_OK
|                 |          |
|    Raw_Count ---| IN       |
|                 |  Scale   |
|                 |       OUT|---- Level_Pct
|                 +----------+
```

The first diagram sketches a comparison box feeding a bistable. The second shows a function or user-defined function block enabled by `EN`, with `ENO` passing success status to a coil.

**Structured Text equivalent of network 10**

```pascal
IF Enable_Scale THEN
    Level_Pct := Scale(Raw_Count);
    Scale_OK  := TRUE;
ELSE
    Scale_OK  := FALSE;
END_IF
```

**Key Points**

- When `EN` is FALSE, the function block or function is **not executed**. Its outputs keep their last values (function block instance) or are not updated (function). This difference is easy to overlook.
- `ENO` indicates that the box ran without error (for example, no overflow or invalid conversion). [Inference: which errors set `ENO` FALSE is implementation-specific.]
- Comparison boxes convert numeric conditions into Boolean power flow, which lets numeric logic participate in a ladder rung.

#### Example 8: Jump and Return

```text
Network 11: Skip manual logic in automatic mode

      Auto_Mode
|----------| |--------------------------------->>Skip_Manual

Network 12: Manual jog logic
      Jog_PB         Man_Enable                 Jog_Out
|-----| |--------------| |---------------------( )----|

Skip_Manual:
Network 13: Common logic
...
```

**Key Points**

- Everything in networks between the jump and its label is **skipped**, so `Jog_Out` is neither written nor updated. A non-retentive coil in skipped logic **keeps its last value**, and can leave an output stuck ON.
- A skipped timer does not update. Clear any outputs that must be FALSE in the skipped mode before jumping, or avoid jumps and gate the logic with enable contacts.

### Elements Summary

| Category | Elements | Role |
| --- | --- | --- |
| Rails | Left rail, right rail | Source and optional termination of power flow |
| Links | Horizontal link, vertical link | AND by series connection, OR by parallel connection |
| Contacts | `-- |  |
| Coils | `( )`, `(/)`, `(S)`, `(R)`, retentive and edge coils | Write Boolean variables |
| Boxes | Standard functions, standard function blocks, user POUs | Timing, counting, arithmetic, comparison, conversion, custom logic |
| Flow control | Jump, label, return | Skip or end execution of sections |
| Annotation | Network title, comment, variable comments | Documentation |

### Variables and Data Types in LD

- **Contacts and coils operate on Boolean variables** (type `BOOL`). To use other types in ladder conditions, pass them through a **comparison function** (`GT`, `LT`, `EQ`, and so on) or access a bit of a word (for example, `Status.3`, where supported).
- **Located variables** (`AT %IX0.0`, `%QX0.1`) tie a Boolean variable to a physical or memory address. Declaring them with symbolic names in a program keeps the ladder readable.
- **Structures and arrays** can be used if the tool allows member access in contact and coil fields (for example, `Valve[3].Open`).
- Use **symbolic names** with a consistent convention that carries meaning (for example, `PB_Start`, `LS_Door_Closed`, `M101_Run`). Addresses alone make ladder hard to maintain.

### Ladder in the Context of Other Languages

| Aspect | Ladder Diagram | Function Block Diagram | Structured Text | Sequential Function Chart |
| --- | --- | --- | --- | --- |
| Style | Power flow, relay-like | Data-flow blocks | Procedural text | Steps and transitions |
| Strength | Interlocks, discrete logic, online diagnosis | Signal processing, continuous control | Math, algorithms, loops, data handling | Sequences and batch procedures |
| Weakness | Complex math and loops are cumbersome | Complex branching is awkward | Less intuitive to non-programmers | Not for algorithmic logic |
| Typical user | Electricians, maintenance staff | Control engineers | Software-oriented programmers | Process and sequence designers |

A **single project can mix languages**. A common arrangement uses SFC for sequencing, LD for interlocks and device permissives, ST for calculations and data handling, and FBD for control loops. Every POU is written in one language, and POUs call each other regardless of language.

### Vendor Mapping

Vendors present LD with different symbols and instruction names. The following table is a conceptual orientation.

| IEC concept | Rockwell Logix (Relay Ladder Logic) | Siemens TIA Portal (LAD) | Mitsubishi (ladder) | Omron (ladder) | CODESYS-based tools (LD) |
| --- | --- | --- | --- | --- | --- |
| NO contact | XIC | Normally open contact | LD, AND, OR | LD, AND, OR | NO contact |
| NC contact | XIO | Normally closed contact | LDI, ANI, ORI | LD NOT, AND NOT, OR NOT | NC contact |
| Output coil | OTE | Assignment coil | OUT | OUT | Coil |
| Set / reset | OTL / OTU | S / R coils (and set/reset bit-field) | SET / RST | SET / RSET, KEEP | Set / Reset coils |
| Rising edge | ONS, OSR | P contact, P_TRIG | PLS | DIFU | R_TRIG, P contact |
| Falling edge | OSF | N contact, N_TRIG | PLF | DIFD | F_TRIG, N contact |
| On-delay timer | TON | TON | OUT T (timer instruction) | TIM | TON |

[Inference: instruction names, availability, and behavior (especially one-shot instructions, set/reset semantics, and execution order within a rung) vary between vendors and firmware versions. Treat the table as an orientation and consult the instruction reference for the target platform.]

**Key Points**

- Rockwell **Relay Ladder Logic** and Siemens **LAD** are LD-style languages that follow their own architectures. They are not strictly the IEC text, but the concepts (power flow, contacts, coils, boxes) are the same.
- Instruction-list-style Japanese PLC ladder editors often map between graphical rungs and mnemonic lists, which can reveal how a rung is evaluated.

### Strengths and Limitations

| Strengths | Limitations |
| --- | --- |
| Familiar to electricians and technicians, so training is quick | Large programs become visually sprawling |
| Online monitoring shows live power flow, aiding troubleshooting | Math, string handling, and loop logic are clumsy |
| Natural for interlocks and permissive chains | Complex state-based logic can turn into tangled latching |
| Compact for Boolean logic | Reusable abstraction requires function blocks, not just rungs |
| Direct mapping from relay schematics | Version comparison and text-based code review are harder than for text languages (tool-dependent) |
| Widely supported across vendors | Behavior of edge and set/reset instructions differs by vendor |

### Best Practices

**Key Points**

1. **One coil per variable.** Write each output or internal Boolean in exactly one place. Combine all conditions into a single rung or use intermediate request bits with one output arbitration section.
2. **Order rungs deliberately:** inputs and conditioning, then decisions and sequences, then outputs. A consumer should follow its producer to avoid accidental one-execution delays.
3. **Prefer meaningful symbolic names** with comments. Document each rung with a title that states its purpose.
4. **Keep rungs short.** A rung should fit on one screen and express one idea. Split long logic using intermediate variables.
5. **Make stop and fault dominant.** Place stop and fault contacts after the seal-in branch so they break both paths.
6. **Use NC contacts for stop and safety-related field devices** wired normally closed, so wire breaks drive the logic to the safe state. Safety functions must be implemented in a certified safety system, not in standard ladder alone.
7. **Use function blocks for repeated logic.** Package device behavior (motor, valve) once, and instantiate it per device.
8. **Execute timers, counters, and edge detectors every cycle.** Avoid placing them in skipped sections.
9. **Avoid backward power flow, deep branch nesting, and excessive use of jumps.**
10. **Handle first-scan and restart behavior explicitly.** Clear command latches and seed edge detection at startup when needed.
11. **Buffer physical inputs** into internal variables once per cycle where I/O update timing is asynchronous, and read only the buffered copies.
12. **Debounce and filter noisy inputs** in hardware filters or logic before using them for edge detection or counting.

### Common Pitfalls

| Pitfall | Consequence | Remedy |
| --- | --- | --- |
| Double coil (two coils on one variable) | Last coil wins and earlier logic seems ignored | Use one coil per variable and combine conditions |
| Consumer rung placed before producer rung | One-execution delay, transient wrong states | Reorder rungs as inputs, decisions, then outputs |
| Seal-in without a dominant stop or fault | Motor cannot be stopped, or restarts after a fault | Place stop and fault contacts in series after the seal-in |
| Latched bit left set after restart | Equipment restarts unexpectedly | Reset command latches during initialization |
| Edge contact skipped by a jump | Missed or false edges | Keep edge logic in always-executed networks |
| Timer called conditionally | Timer stops updating or holds stale outputs | Execute timers every cycle and gate with the `IN` input |
| Jumping over a coil | Output keeps its last value | Clear outputs before the jump, or use enable contacts instead |
| NC field device and NC contact confusion | Logic inverted from intent | Document the wiring polarity and the logic polarity for each input |
| Relying on rung order for software interlocks of reversing contactors | Both contactors can be commanded during switching | Add hardware interlocks |
| Fast signals counted at task rate | Missed counts | Use hardware counters or interrupt-driven tasks |
| Using raw address names | Unreadable, error-prone program | Use symbolic names with comments |
| Very large single rungs | Hard to read and debug | Split into several rungs with intermediate variables |
| Assuming identical behavior across vendors | Porting errors | Verify instruction semantics on the target platform |

### Troubleshooting With Ladder

Ladder's strongest practical feature is live status display.

1. **Find the output coil** that is in the wrong state and trace its rung left to right.
2. **Locate the first element that does not pass power flow.** That is the blocking condition.
3. **Follow the blocking variable back to the rung that writes it**, and repeat. This chain of cause and effect typically leads to a field input, a timer, a latch, or an interlock.
4. **Check for second writers** (cross-reference the coil). A variable with unexpected behavior often has another coil, a set or reset coil, or a write from an HMI, a function block output, or another task.
5. **Distinguish logic state from physical state.** A coil can be TRUE while the physical output is OFF because of a module fault, a forced output, a disabled output, or a wiring problem.
6. **Use forcing carefully.** Forcing overrides logic or I/O values, can create hazardous conditions, and can mask the real problem. Follow site lockout and safety procedures.

[Inference: online editing, forcing, and monitoring features and their safeguards differ between tools and controller states.]

### Review and Test Checklist

- Does each variable have exactly one coil or controlling writer?
- Are rungs ordered so each consumer follows its producer, and are intentional delays commented?
- Do stop, fault, and permissive contacts break both start and seal-in paths?
- Is the polarity of each physical input documented (NO or NC field device) and consistent with the logic?
- Are timers, counters, edge detectors, and bistables executed every cycle?
- Are set, reset, and retentive coils reviewed for restart behavior and dominance?
- Are jumps minimal, and do they leave outputs in a safe state?
- Has the program been tested for simultaneous commands (start and stop together, forward and reverse together) and for fault injection?
- Has restart behavior been tested with a power cycle and a stop-to-run transition?
- Are rung titles, comments, and symbolic names present and accurate?

**Conclusion**

Ladder Diagram expresses control logic as rungs of contacts and coils between power rails, with series connections acting as AND, parallel branches acting as OR, and a left-to-right power flow that mirrors relay schematics. Standard function blocks and functions extend the language to timing, counting, comparison, and arithmetic, and `EN`/`ENO` provide conditional execution. Its strength is clear, diagnosable discrete logic. Its weaknesses appear in heavy math, loops, and sprawling programs. Reliable ladder code depends on deliberate rung ordering, one writer per variable, dominant stop and fault paths, careful handling of latches, edges, and jumps, and consistent verification of vendor-specific behavior on the target controller.

**Related Topics**

- Contacts, Coils, and Edge-Detection Elements in Ladder Diagram
- Set/Reset Coils, Latching, and Dominance
- Function Blocks and EN/ENO in Ladder Diagram
- Timers and Counters in Ladder Logic (TON, TOF, TP, CTU, CTD)
- Rung Ordering, Execution Order, and One-Scan Delay
- Seal-In, Interlock, and Permissive Logic Patterns
- Structured Text Overview
- Function Block Diagram Overview
- Sequential Function Chart Overview
- Mixed-Language Programming and Language Selection
- Vendor Ladder Dialects (Logix Relay Ladder, Siemens LAD, CODESYS LD)
- Online Monitoring, Forcing, and Troubleshooting Ladder Programs
- First Scan and Initialization Logic in Ladder