## Mixing FBD with Ladder and ST


### Definition and Purpose

**Mixing languages** means building one PLC project in which different IEC 61131-3 languages are used for the units each is best at, and combining them through well-defined interfaces. The most common combination is **Function Block Diagram (FBD)** for signal flow and regulatory control, **Ladder Diagram (LD)** for discrete relay-style logic, and **Structured Text (ST)** for algorithms, data handling, and loops.

Three refreshers define the languages:

- **Function Block Diagram (FBD)** is an IEC 61131-3 graphical language in which blocks are connected by wires and data flows from block outputs to block inputs.
- **Ladder Diagram (LD)** is an IEC 61131-3 graphical language derived from relay schematics, with contacts and coils placed on rungs between two power rails.
- **Structured Text (ST)** is an IEC 61131-3 textual language with assignments, conditionals, loops, and function calls.

IEC 61131-3 defines a **Program Organization Unit (POU)** as the unit of code: a program, a function block, or a function. A POU is written in **one** implementation language. Mixing happens **between POUs** (calling one from another) and, in some tools, **inside a POU** through language-specific constructs such as network-level language selection. Support for the second form is vendor-specific.

**Key Points**

- Choose the language per POU by what the unit does, not by habit.
- The unit of mixing is the POU interface: inputs, outputs, and instance data. A clean interface lets the language behind it change without affecting the callers.
- All languages compile to the same runtime and execute under the same cyclic task model. Mixing does not create parallel execution.
- Block names, language-switching features, and call syntax vary by platform and version, so verify them in the manufacturer's documentation.

---

### Language Strengths and Selection

| Aspect | FBD | LD | ST |
| --- | --- | --- | --- |
| Representation | Blocks and wires | Contacts, coils, rungs | Text statements |
| Strongest at | Signal chains, regulatory control, Boolean logic with timers and latches | Discrete interlocks, motor and valve logic, relay-style permissives | Math, arrays, loops, state machines, string and data handling |
| Weakest at | Loops, array indexing, complex branching | Math, data structures, repetition | Visual online monitoring of logic flow |
| Typical readers | Controls and process engineers | Electricians, maintenance technicians | Software-oriented engineers |
| Online monitoring | Live values on pins and wires | Contacts and coils highlight state | Variable watch, tool-dependent inline values |
| Reuse unit | Function block with graphical body | Function block with ladder body | Function block, function, or method |

#### Selection Guide

| Task | Suggested language | Reason |
| --- | --- | --- |
| Scaling, filtering, PID wiring, selectors | FBD | Signal flow is visible and maps to loop sheets |
| Start/stop seal-in, permissive and trip logic | LD or FBD | Matches cause-and-effect and relay documentation |
| Recipe tables, array processing, sorting | ST | Loops and indexing are natural |
| State machines with many states | ST (`CASE`) or SFC | Compact, easy to extend |
| Complex formulas (compensation, lookup, statistics) | ST | Readable expressions |
| Communication parsing, string handling | ST | Text operations are native |
| Maintenance-facing troubleshooting logic | LD | Technicians trace power flow quickly |
| Hardware-near I/O mapping | ST or FBD | Straight assignments and conversions |

---

### Mixing Mechanisms

| Mechanism | Description | Portability |
| --- | --- | --- |
| **Call across POUs** | A POU in one language instantiates or calls a function block or function written in another | Fully standard. This is the recommended approach |
| **Shared variables** | POUs exchange data through global variables, structures, or I/O images | Standard, but needs discipline to avoid hidden coupling |
| **Mixed networks in one POU** | Some tools allow selecting a language per network, or placing LD and FBD elements in the same editor | Vendor-specific and not portable |
| **Inline ST in graphical editors** | Some tools allow expression boxes or ST snippets inside a graphical network | Vendor-specific and not portable |
| **Ladder with FBD boxes** | Standard LD syntax lets function and function block boxes sit on a rung, driven by `EN` and passing `ENO` | Standard in principle, details vary |

#### Calling Across Languages

Calls are by interface only. The caller does not know or care what language the callee uses.

```mermaid
flowchart TD
    MAIN["PRG_Main (ST) - orchestration and task entry"] --> A["FB_TankLoop (FBD) - scale, filter, PID, limit"]
    MAIN --> B["FB_PumpIlk (LD) - permissives, run interlocks, trip latch"]
    MAIN --> C["FB_Recipe (ST) - array lookup and setpoint calculation"]
    C -->|"setpoint"| A
    B -->|"RUN_OK"| D["Output gating (ST assignments)"]
    A -->|"CV"| D
    D --> OUT["Physical outputs"]
```

**Example: Interface-first design**

Define the interface of a function block once, then implement the body in whichever language fits.

```iecst
FUNCTION_BLOCK FB_PumpIlk
VAR_INPUT
    START_CMD    : BOOL;
    STOP_CMD     : BOOL;
    RESET_CMD    : BOOL;
    ILK_ESTOP_OK : BOOL;    // healthy = TRUE
    ILK_OVLD_OK  : BOOL;    // healthy = TRUE
END_VAR
VAR_OUTPUT
    RUN_CMD : BOOL;
    TRIPPED : BOOL;
END_VAR
// Body: implemented in LD or FBD by the engineer
```

A caller in ST sees only the declared interface:

```iecst
fbPumpIlk(START_CMD    := xStartHmi,
          STOP_CMD     := xStopHmi,
          RESET_CMD    := xResetHmi,
          ILK_ESTOP_OK := xEstopNC,
          ILK_OVLD_OK  := xOverloadNC);
xContactor := fbPumpIlk.RUN_CMD;
```

---

### Equivalence of the Three Languages

The same logic can be written in all three languages. Understanding the mapping makes conversion and review easier.

**Example: Motor seal-in logic**

Logic requirement: start on a start pulse, hold until stop or interlock loss.

**Ladder (textual representation of the rung)**

```plaintext
|  START_PB    STOP_PB    RUN_OK        RUN_CMD |
|----] [---------]/[--------] [-----------( )---|
|                                                 |
|  RUN_CMD                                        |
|----] [-----------------------------------------|
```

The second contact in parallel with the start contact is the seal-in. A series chain of contacts is an AND, and a parallel branch is an OR.

**FBD (textual representation of the network)**

```plaintext
START_PB ----+
             >=1 ----+
RUN_CMD  ----+       |
                     & ---- RUN_CMD
NOT STOP_PB ---------+
|
RUN_OK --------------+
```

**Structured Text**

```iecst
RUN_CMD := (START_PB OR RUN_CMD) AND NOT STOP_PB AND RUN_OK;
```

All three describe the Boolean expression:

$$RUN\_CMD_k = (START\_PB_k + RUN\_CMD_{k-1})\cdot\overline{STOP\_PB_k}\cdot RUN\_OK_k$$

The self-reference reads the previous value of `RUN_CMD` until the statement or rung updates it, so the evaluation order within the scan matters.

| Construct | Ladder | FBD | ST |
| --- | --- | --- | --- |
| AND | Contacts in series | `&` block | `AND` |
| OR | Contacts in parallel | `>=1` block | `OR` |
| NOT | Normally-closed contact | Negation circle or `NOT` block | `NOT` |
| Latch | Seal-in or set/reset coils | `RS` / `SR` block | `IF` statements or `RS` instance call |
| Edge | Positive/negative transition contact | `R_TRIG` / `F_TRIG` block | `R_TRIG` / `F_TRIG` instance call |
| Timer | `TON` box on a rung | `TON` block | `TON` instance call |
| Comparison | Comparison box | `GT`, `LT`, `EQ` blocks | Relational operators |

**Key Points**

- Set/reset coils in ladder retain state outside the rung's power flow. The equivalent in FBD and ST must be an explicit latch.
- The behavior of a rung with a plain output coil is a direct assignment each scan, so the coil follows the rung state.
- Behavior of mixed-style constructs, such as multiple coils on the same variable, depends on scan order and the tool, and should be avoided.

---

### Execution Order Across Mixed Languages

All POUs in one task run in the order the task calls them. Within a POU, the rules depend on the language.

| Language | Order inside a POU |
| --- | --- |
| ST | Statements run top to bottom |
| LD | Rungs run top to bottom, and each rung evaluates left to right |
| FBD | A block runs after the blocks feeding it, with network-level order set by the tool |
| CFC | Explicit execution order numbers |

Across POUs, the **call order** in the parent program defines the data-flow order. A POU that produces a value must be called before the POU that consumes it in the same scan. A consumer called first reads the value from the previous scan, which adds one scan of delay per crossing.

$$\Delta t_{extra}=b\cdot T_s$$

where $b$ is the number of backward crossings on the signal path and $T_s$ is the task period.

**Example: Order of calls**

```iecst
PROGRAM PRG_Main
VAR
    fbRecipe : FB_Recipe;      // ST body
    fbLoop   : FB_TankLoop;    // FBD body
    fbIlk    : FB_PumpIlk;     // LD body
END_VAR

// 1. Calculate setpoint first
fbRecipe(STEP := iRecipeStep);

// 2. Control loop consumes the current-scan setpoint
fbLoop(SP := fbRecipe.SP_OUT, PV := rLevel);

// 3. Interlock evaluation precedes output gating
fbIlk(START_CMD := xStart, STOP_CMD := xStop, RESET_CMD := xReset,
      ILK_ESTOP_OK := xEstopNC, ILK_OVLD_OK := xOverloadNC);

// 4. Output gating and writes last
xContactor := fbIlk.RUN_CMD;
rValveCmd  := SEL(fbIlk.TRIPPED, fbLoop.CV, 0.0);
END_PROGRAM
```

```mermaid
sequenceDiagram
    participant T as Cyclic Task
    participant R as FB_Recipe (ST)
    participant L as FB_TankLoop (FBD)
    participant I as FB_PumpIlk (LD)
    participant O as Output Image
    T->>R: call (calculate setpoint)
    R-->>L: SP_OUT (current scan)
    T->>L: call (scale, filter, PID)
    T->>I: call (permissives, trip latch)
    I-->>O: RUN_CMD
    L-->>O: CV (gated by TRIPPED)
    T->>O: write outputs once
```

**Key Points**

- Treat the parent program's call list as the single source of truth for execution order.
- A graphical order number inside one FBD or CFC POU has no effect on the order of other POUs.
- Do not move a call without checking every consumer of its outputs.

---

### Language-Specific Pitfalls at the Boundaries

#### Boolean Logic Written in ST

ST allows compact Boolean expressions, but short-circuit evaluation is not guaranteed by IEC 61131-3 and depends on the compiler. Do not rely on it for protection, such as `IF (i < 10) AND (arr[i] > 0)`. Guard the index in a separate statement.

```iecst
// Safer: guard first, then access
IF iIdx >= 0 AND iIdx <= 9 THEN
    xCond := arr[iIdx] > 0;
ELSE
    xCond := FALSE;
END_IF
```

#### Stateful Blocks Inside Conditional Branches

Timers (`TON`), edge detectors (`R_TRIG`), latches (`RS`), and function block instances need to be **called every scan** to update correctly. This applies in every language.

```iecst
// Wrong: the timer is only updated when xEnable is TRUE
IF xEnable THEN
    tonDelay(IN := xCond, PT := T#5s);
END_IF

// Right: call every scan, gate the result
tonDelay(IN := xCond AND xEnable, PT := T#5s);
```

The same problem occurs in ladder with a jump over a rung, in FBD with a jump or return, and in CFC with a jump label.

#### Multiple Writers to One Variable

When an ST statement, a ladder coil, and an FBD output all write the same variable, the final value is whichever executes last. Assign **each variable to exactly one writer**.

| Situation | Result | Remedy |
| --- | --- | --- |
| Ladder coil and ST assignment write the same BOOL | Last writer wins, scan-order dependent | One writer per variable |
| Two ladder coils on one variable | Last evaluated rung wins | Combine conditions in one rung |
| Set and reset coils from several rungs | Order-dependent final state | Centralize set/reset in one POU |

#### Data Type Conversions

Mixed languages share the same type system, but graphical editors enforce type matching on a wire and ST reports type errors at compile time. Convert explicitly.

| From | To | ST function | Note |
| --- | --- | --- | --- |
| INT | REAL | `INT_TO_REAL` | Exact for the INT range |
| REAL | INT | `REAL_TO_INT` | Rounding behavior is defined by IEC 61131-3, but out-of-range results are implementation-dependent |
| WORD | INT | `WORD_TO_INT` | Reinterpret carefully for sign |
| DINT | LREAL | `DINT_TO_LREAL` | Use for wide totalizers |

Vendors often use different names for conversion blocks in graphical editors, so confirm them in the tool.

#### Initialization and First-Scan Behavior

Latches and edge detectors start in a defined state, but the initial value of a retentive or non-retentive variable depends on the declaration and the platform. A first-scan flag should be written by **one** POU and read by the others.

---

### Interface Design for Mixed Projects

#### Use Structures for Command, Status, and Parameters

Passing structures keeps interfaces stable as signals are added and prevents long wire lists in graphical editors.

```iecst
TYPE ST_MotorCmd :
STRUCT
    Start  : BOOL;
    Stop   : BOOL;
    Reset  : BOOL;
    ManOn  : BOOL;
END_STRUCT
END_TYPE

TYPE ST_MotorSts :
STRUCT
    Running   : BOOL;
    Tripped   : BOOL;
    StartOK   : BOOL;
    FirstOut  : INT;
    BypassAct : BOOL;
END_STRUCT
END_TYPE

FUNCTION_BLOCK FB_Motor
VAR_INPUT
    Cmd : ST_MotorCmd;
END_VAR
VAR_OUTPUT
    Sts : ST_MotorSts;
END_VAR
```

A graphical caller can wire the structure as a single connection, or use a composer/selector element where the tool supports it.

#### Rules for Good Interfaces

1. Use **healthy = TRUE** polarity for protective inputs in every language, so that a broken wire fails safe.
2. Use **engineering units** and document them in the variable comment.
3. Keep **commands as inputs** and **status as outputs**. Do not write to a block's internal variables from outside.
4. Give every output a **single meaning**. Do not overload a BOOL as both an alarm and a status.
5. Expose **diagnostic outputs** (reason a start is blocked, first-out code) so the HMI does not need logic.
6. Version interfaces. A change in pin order or type is a breaking change for every caller.

---

### Worked Design Example: Heated Tank Station

Requirements: scale and filter a temperature, control it with PID, interlock the heater against low level and over-temperature, and select setpoints from a recipe table.

| POU | Language | Responsibility | Reason |
| --- | --- | --- | --- |
| `PRG_Main` | ST | Task entry, call order, output writes | Clear order and explicit assignments |
| `FB_TempLoop` | FBD | Scale, filter, PID, limit | Signal chain reads like the loop sheet |
| `FB_HeaterIlk` | LD | Permissive, run interlock, trip latch | Technicians trace relay-style logic |
| `FB_Recipe` | ST | Table lookup and ramp rate calculation | Arrays and indexing |
| `FB_Alarms` | FBD | Limit checks with hysteresis and delay | Comparator and timer blocks |

**Example: Recipe lookup in ST**

```iecst
FUNCTION_BLOCK FB_Recipe
VAR_INPUT
    STEP : INT;
END_VAR
VAR_OUTPUT
    SP_OUT   : REAL;
    RAMP_RATE : REAL;
    VALID    : BOOL;
END_VAR
VAR CONSTANT
    N_STEPS : INT := 4;
END_VAR
VAR
    aSp   : ARRAY[1..4] OF REAL := [40.0, 60.0, 80.0, 60.0];
    aRamp : ARRAY[1..4] OF REAL := [2.0, 1.0, 0.5, 1.0];   // degC per minute
END_VAR

VALID := (STEP >= 1) AND (STEP <= N_STEPS);
IF VALID THEN
    SP_OUT    := aSp[STEP];
    RAMP_RATE := aRamp[STEP];
ELSE
    SP_OUT    := 0.0;      // defined fallback when the step is invalid
    RAMP_RATE := 0.0;
END_IF
END_FUNCTION_BLOCK
```

**Example: Top-level program in ST**

```iecst
PROGRAM PRG_TankStation
VAR
    fbRecipe : FB_Recipe;
    fbLoop   : FB_TempLoop;
    fbIlk    : FB_HeaterIlk;
    fbAlarms : FB_Alarms;
    iStep    : INT := 1;
    rTemp    : REAL;
    rHeaterPct : REAL;
END_VAR

// Order matters: producers before consumers
fbRecipe(STEP := iStep);

fbLoop(PV      := rTemp,
       SP      := fbRecipe.SP_OUT,
       RAMP    := fbRecipe.RAMP_RATE,
       RUN_OK  := fbIlk.RUN_OK);        // previous-scan value, see note

fbIlk(START_CMD    := xStart,
      STOP_CMD     := xStop,
      RESET_CMD    := xReset,
      ILK_LEVEL_OK := xLevelOK,
      ILK_TEMP_OK  := (rTemp < 95.0));

fbAlarms(PV := rTemp);

// Output gating, written once
rHeaterPct := SEL(fbIlk.RUN_CMD, 0.0, fbLoop.CV);
END_PROGRAM
```

Because `fbLoop` is called before `fbIlk`, the `RUN_OK` it receives is one scan old. That is a deliberate backward crossing here. The final output gate uses the current-scan `RUN_CMD`, so the heater still drops in the same scan as an interlock loss. If a current-scan value were required inside the loop, `fbIlk` would be called first.

---

### Mixing Within a Single POU

Some tools allow more than one graphical or textual element in one POU. These features are not portable, so use them sparingly and document them.

| Feature | Typical use | Caution |
| --- | --- | --- |
| Ladder with function block boxes | Call a PID or timer from a rung with `EN`/`ENO` | `EN = FALSE` skips the box, so stateful blocks freeze |
| FBD with expression boxes | Insert a short formula in a network | Hidden logic reduces readability |
| ST inside a graphical network (tool-specific) | Small calculations in a chart | Harder to review, and not exportable to every tool |
| Network-level language choice (tool-specific) | Ladder network next to a FBD network in one POU | Execution order between networks follows the tool's rules |
| Inline actions in SFC | ST or LD action bodies on steps | SFC action qualifiers define when they execute |

**Example: Ladder rung driving an FBD-style block**

```plaintext
|  RUN_OK    START_OK                  +-------+          |
|----] [-------] [---------------------|  EN   |          |
|                                       |  TON  |---Q--( )-- STARTED
|                                  IN --|       |          |
|                                  PT --|       |          |
|                                       +-------+          |
```

When the rung condition is false, the box does not execute in many tools, so the timer does not update. The safest practice is to drive the timer's `IN` input with the condition and keep the box permanently enabled.

---

### Mixing Languages Across Tasks and Programs

When several programs in several tasks exchange data, the mix of languages is less significant than the data-sharing rules.

| Concern | Guidance |
| --- | --- |
| Race conditions | A program in a slower task can read a value mid-update by a faster task. Use a handshake or copy the value at a defined point |
| Multi-word data consistency | A structure or array written by one task and read by another can be read partly updated. Use a valid flag or double buffer |
| Task priority | A higher-priority task can interrupt a lower one between statements |
| Sample time | A PID block in a slower task must use that task's period as its sample time |

Whether a multi-word write is atomic depends on the platform, so use a documented handshake rather than assuming atomicity.

---

### Library and Project Organization

```mermaid
flowchart TD
    P["Project"] --> L1["Library: Signal conditioning (FBD)"]
    P --> L2["Library: Equipment modules (LD / FBD)"]
    P --> L3["Library: Algorithms and data (ST)"]
    P --> A["Application programs (ST orchestration)"]
    A --> L1
    A --> L2
    A --> L3
    P --> T["Task configuration"]
    T --> A
```

1. Group POUs by **function** (conditioning, equipment, algorithms), not by language.
2. Keep application programs thin. They create instances, call them in order, and write outputs.
3. Use a **naming convention** that carries type and role, for example `fbLT101_Filt` for an instance and `FB_Motor` for a type.
4. Add the implementation language to the POU documentation header, so a reviewer knows which editor to open.
5. Record library versions with each release, and test interface changes against every caller.

---

### Testing Mixed-Language Projects

1. **Unit test each POU through its interface.** Drive the inputs, check the outputs, and do not depend on the language of the body.
2. **Test the call order.** Step the scan, or use a trace, to confirm that producers update before consumers.
3. **Test boundary values.** Include invalid recipe steps, out-of-range analog values, and mode combinations that should be rejected.
4. **Test stateful blocks.** Confirm that timers, edge detectors, and latches update every scan, including when a function is disabled.
5. **Check single-writer ownership.** Use the tool's cross-reference to list every writer of each output and shared variable.
6. **Test restart behavior.** Power-cycle in each state and compare against the documented policy.
7. **Review in the right editor.** Graphical logic is reviewed with live monitoring, and ST is reviewed with watch tables or traces.
8. **Remove forces.** Clear every force and temporary value before release.

---

### Common Pitfalls

| Pitfall | Consequence | Remedy |
| --- | --- | --- |
| Choosing a language by habit | Hard-to-read logic, such as math in ladder or Boolean chains in long ST | Select by task suitability |
| Calling a consumer before its producer | A one-scan delay, stale values, oscillation in loops | Order calls from sources to sinks |
| Stateful blocks inside `IF` branches or skipped rungs | Frozen timers, missed edges | Call every scan and gate the inputs |
| Several writers to one variable | Scan-order dependent results | Assign one writer per variable |
| Relying on short-circuit evaluation in ST | Array index violations or faults | Guard in a separate statement |
| Vendor-specific mixed networks | Logic cannot be exported or reused on another platform | Mix at POU level, document any exceptions |
| Interface changes without versioning | Callers break or behave incorrectly | Version interfaces and test every caller |
| Hidden logic in expression boxes | Reviewers miss behavior | Keep calculations in named ST blocks |
| Sample time mismatch across tasks | Wrong integral and derivative times | Match each block's sample time to its task |
| Unprotected cross-task data | Torn reads of structures | Use handshakes or buffers |
| Different healthy polarity between languages | Interlocks fail unsafe | Use healthy = TRUE everywhere |

---

### Vendor Considerations

Details differ by platform and version, so verify them in the manufacturer's documentation.

| Aspect | Siemens (TIA Portal) | Rockwell (Studio 5000) | CODESYS |
| --- | --- | --- | --- |
| Languages per POU | One language per block (LAD, FBD, SCL, STL where supported) | One language per routine (ladder, FBD, ST, SFC) | One language per POU, with CFC also available |
| Cross-language calls | Standard block calls | `JSR` and Add-On Instructions across routine languages | Standard calls |
| Reuse unit | Function block or function | Add-On Instruction | Function block or function |
| Structured text name | SCL | Structured Text | ST |
| Mixed networks in one unit | Network-level language is fixed per block | Not supported within one routine | CFC and graphical editors have their own element sets |

---

### Standards and Related Frameworks

- **IEC 61131-3** defines the POU model, the interfaces between POUs, and the LD, FBD, ST, IL (deprecated in later editions), and SFC languages.
- **PLCopen XML (TC6)** defines an exchange format for IEC 61131-3 programs. Support for graphical layout and vendor extensions varies by tool.
- **PLCopen Coding Guidelines** give naming and structure recommendations that apply across languages.
- **IEC 61499** defines an event-driven function block model, which is an alternative to cyclic multi-language projects.
- **IEC 61508 and IEC 61511** apply when mixed-language logic implements safety functions, and may restrict language subsets and constructs.

**Conclusion**

Mixing FBD, Ladder, and ST works best when each POU uses the language that fits its job, and when the POU interface, not the language, defines how units connect. Reliable mixed projects share a few habits: a thin orchestration program with a deliberate call order, a single writer per variable, stateful blocks called every scan, consistent healthy = TRUE polarity, explicit type conversions, and versioned interfaces. Features that mix languages inside one POU are vendor-specific, so use them sparingly and confirm their behavior in the platform documentation.

**Related Topics**

- Function block and function interface design in IEC 61131-3
- Structured Text control flow, `CASE` state machines, and arrays
- Ladder Diagram instructions, `EN`/`ENO`, and set/reset coils
- Sequential Function Chart (SFC) actions written in LD, FBD, or ST
- Task configuration, priorities, and cross-task data exchange
- Add-On Instructions and reusable library design
- PLCopen XML import and export of mixed-language projects
- Coding standards and naming conventions for PLC projects
- Unit testing and simulation of PLC function blocks
- Converting between ladder, FBD, and ST during migration