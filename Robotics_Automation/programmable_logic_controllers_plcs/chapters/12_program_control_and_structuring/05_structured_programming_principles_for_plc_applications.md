## Structured Programming Principles for PLC Applications


Structured programming is a disciplined approach to writing Programmable Logic Controller (PLC) software in which a program is built from small, well-defined, single-purpose units with clear interfaces, predictable execution flow, and controlled data access. Rather than a single long sequence of rungs or statements that mixes input handling, sequencing, alarms, and output writing, a structured program separates concerns, hides internal details behind parameters, reuses tested logic, and makes the machine's behavior easy to read, test, and change. The principles apply across all IEC 61131-3 languages (Ladder Diagram, Function Block Diagram, Structured Text, Sequential Function Chart, Instruction List) and across vendor platforms.

Terminology, language support, and tooling vary by manufacturer, platform, and firmware version. Always verify against the documentation for the specific controller in use. Structured programming improves software quality but does not replace hardwired safety circuits or certified safety-rated logic.

### Goals of Structured Programming

| Goal | Meaning | Practical benefit |
| --- | --- | --- |
| Readability | Code is understandable without the original author | Faster troubleshooting and onboarding |
| Modularity | Program divided into independent units | Parallel development, isolated testing |
| Reusability | Logic written once, used many times | Consistency, less duplicated code |
| Maintainability | Changes are local and low risk | Lower lifecycle cost |
| Testability | Units can be verified on their own | Earlier defect detection |
| Predictability | Execution order and timing are known | Deterministic machine behavior |
| Scalability | Adding equipment does not require rewriting | Faster machine variants |

### Core Principles

```mermaid
flowchart TD
    A[Structured PLC Programming] --> B[Modularity]
    A --> C[Abstraction and Encapsulation]
    A --> D[Separation of Concerns]
    A --> E[Single Writer Rule]
    A --> F[Controlled Data Flow]
    A --> G[Consistent Naming and Style]
    A --> H[Defensive Design]
    A --> I[Documentation and Version Control]
    B --> B1[Small single-purpose units]
    C --> C1[Interfaces hide internals]
    D --> D1[Inputs / logic / outputs separated]
    E --> E1[One location writes each output]
    F --> F1[Parameters over global tags]
    H --> H1[Validate, limit, fail safe]
```

#### 1. Modularity and Single Responsibility

Each unit (routine, function, function block, or program) should do **one job** and do it completely. A useful test is whether the unit's purpose can be described in one sentence without using the word "and."

**Key Points**

- Small units are easier to read, test, and reuse. There is no universal size limit, but a routine that no longer fits on a few screens is usually doing too much.
- Group logic by equipment or function (for example, one block per motor, valve, or axis) rather than by instruction type (all timers together, all coils together).
- Avoid "god routines" that contain the entire machine sequence, alarm handling, and I/O mapping in one place.

#### 2. Abstraction and Encapsulation

Abstraction exposes **what** a unit does through a defined interface; encapsulation hides **how** it does it. Internal variables, timers, and latches stay private to the block, and callers interact only through inputs and outputs.

**Example (Encapsulated Function Block)**



```
FUNCTION_BLOCK FB_Valve
VAR_INPUT
    open_cmd    : BOOL;
    fb_open     : BOOL;      (* open limit switch *)
    fb_closed   : BOOL;      (* closed limit switch *)
    enable      : BOOL;
END_VAR
VAR_OUTPUT
    out_open    : BOOL;      (* command to valve solenoid *)
    fault       : BOOL;
END_VAR
VAR
    travel_tmr  : TON;       (* private state *)
END_VAR

out_open := enable AND open_cmd;

travel_tmr(IN := out_open AND NOT fb_open, PT := T#5s);
fault := travel_tmr.Q OR (fb_open AND fb_closed);
END_FUNCTION_BLOCK
```

The caller sets commands and reads `fault` without knowing about `travel_tmr`. If the timeout logic changes, callers are unaffected.

#### 3. Separation of Concerns

Divide the program into layers with distinct responsibilities, and let data flow in one direction through them.

| Layer | Responsibility | Should not |
| --- | --- | --- |
| Input layer | Read hardware, scale, filter, debounce, map to internal tags | Contain machine sequence logic |
| Control layer | Modes, sequences, interlocks, control algorithms | Access physical I/O addresses directly |
| Equipment layer | Motor, valve, drive, and axis blocks | Know about the overall sequence |
| Output layer | Apply final permissives, write physical outputs | Make process decisions |
| Diagnostics / HMI layer | Alarms, logging, data for operators | Alter control decisions |

```mermaid
flowchart LR
    HW1[Physical inputs] --> IN[Input layer]
    IN --> CT[Control layer: modes and sequences]
    CT --> EQ[Equipment layer: motors, valves, axes]
    EQ --> OUT[Output layer]
    OUT --> HW2[Physical outputs]
    CT --> DG[Diagnostics and HMI layer]
    EQ --> DG
```

**Key Points**

- Mapping physical I/O to named internal tags in one place (the input and output layers) means a hardware change or replacement affects only those layers.
- Simulation and offline testing become easier because the control layer sees only internal tags, which can be forced or driven by a test routine.

#### 4. Single Writer Rule (One Output, One Location)

Every output or shared tag should be **written from exactly one place** in the program. Multiple writers cause conflicts in which the last-executed instruction wins, and the result depends on execution order.

**Example (Faulty vs. Correct)**



```
(* Faulty: two locations write Conv_Run, the second overrides the first *)
Conv_Run := Auto_Run;         (* routine A *)
Conv_Run := Manual_Run;       (* routine B, executed later in the scan *)

(* Correct: one location combines the sources *)
Conv_Run := (Mode_Auto AND Auto_Run) OR (Mode_Manual AND Manual_Run);
```

**Key Points**

- Ladder platforms may warn about duplicate output coils; latch and unlatch instructions on the same bit are also multiple writers in effect.
- Where several sources must influence one bit, use an arbitration block (for example, an equipment block with auto, manual, and maintenance command inputs).

#### 5. Controlled Data Flow (Interfaces over Globals)

Pass data through **formal parameters** rather than reaching into global tags from inside a routine. Hidden dependencies on global data make a routine impossible to reuse and hard to test.

| Data mechanism | Guidance |
| --- | --- |
| Input parameters | Preferred for values the unit only reads |
| Output parameters | Preferred for results returned to the caller |
| In/out (by reference) parameters | Use for large structures or arrays that are modified |
| Global tags | Use sparingly for genuinely shared signals (for example, HMI interface, machine state) |
| Static instance data | Use for private state that must persist between calls |
| Temporary data | Use for scratch values; initialize before use |

**Key Points**

- Match data types exactly across an interface and document units and valid ranges in comments.
- Group related data in user-defined types (structures) so that a device's commands, status, and configuration travel together.

**Example (User-Defined Type)**



```
TYPE UDT_Motor :
STRUCT
    Cmd_Start   : BOOL;
    Cmd_Stop    : BOOL;
    Sts_Running : BOOL;
    Sts_Fault   : BOOL;
    Cfg_StartDelay : TIME;
END_STRUCT
END_TYPE

VAR
    Pump : ARRAY[1..4] OF UDT_Motor;
END_VAR
```

#### 6. Consistent Execution Order

Structure the main routine so that execution order is fixed and meaningful, because most PLC behavior depends on order within the scan.

| Step | Purpose |
| --- | --- |
| 1 | Input processing (scaling, filtering, mapping) |
| 2 | Fault, alarm, and interlock evaluation |
| 3 | Mode and state selection |
| 4 | Sequence and process logic |
| 5 | Equipment control blocks |
| 6 | Output processing |
| 7 | Diagnostics and HMI data |

**Key Points**

- Logic that reads a value should run **after** the logic that produces it in the same scan; otherwise the value is one scan old.
- Always-required logic (faults, alarms, output writing) should be called unconditionally so it cannot be skipped by a mode, jump, or conditional call.

#### 7. Use the Appropriate Language for Each Task

| Language | Strengths | Typical use |
| --- | --- | --- |
| Ladder Diagram (LD) | Familiar to electricians; good for discrete interlocks and troubleshooting | Interlocks, simple sequencing, permissives |
| Function Block Diagram (FBD) | Data-flow view; good for signal processing | Analog processing, control loops |
| Structured Text (ST) | Compact, supports loops, arrays, and complex math | Calculations, data handling, string and array processing |
| Sequential Function Chart (SFC) | Visual step-and-transition sequences | Batch and machine sequences |
| Instruction List (IL) | Low-level; deprecated in the current IEC standard edition | Legacy code only |

Mixing languages within one project is normal, provided each unit has a clear purpose and the choice follows the site's maintenance skills. [Unverified] Language availability differs by platform.

#### 8. Defensive Design

Write code that behaves safely when inputs are invalid, hardware fails, or the program starts in an unexpected state.

**Techniques**

- **Range checking:** validate array indices, analog values, and recipe data before using them.
- **Division guards:** test divisors for zero.
- **Limiting:** clamp setpoints and outputs to safe ranges.
- **Watchdogs and timeouts:** detect stuck sequences, missing feedback, and communications loss.
- **Default safe states:** define the output state for fault, stop, and startup.
- **Explicit initialization:** set variables at first scan or startup rather than relying on defaults.
- **Fail-safe logic:** design so that a wire break or lost signal produces a safe result (for example, normally-closed stop contacts).

**Example**



```
(* Guarded scaling *)
IF (raw_max <> raw_min) THEN
    eu := eu_min + (raw - raw_min) / (raw_max - raw_min) * (eu_max - eu_min);
ELSE
    eu := eu_min;
    cfg_fault := TRUE;
END_IF;

(* Clamp result *)
IF eu > eu_max THEN eu := eu_max; END_IF;
IF eu < eu_min THEN eu := eu_min; END_IF;
```

### Structured Control Flow

Structured programming favors a small set of predictable control constructs over arbitrary jumps.

| Construct | Description | Preferred over |
| --- | --- | --- |
| Sequence | Statements executed in order | (baseline) |
| Selection (`IF`/`ELSIF`/`ELSE`, `CASE`) | Conditional branches with a single entry and exit | Jump/label forks |
| Iteration (`FOR`, `WHILE`, `REPEAT`) with bounds | Repeated execution with explicit exit conditions | Backward jumps |
| Subroutine / function block call | Reusable, parameterized unit | Copy-and-paste logic |
| State machine (`CASE` or SFC) | Explicit states and transitions | Ad hoc latching sequences |

**Key Points**

- Avoid unconditional jumps and labels where a structured alternative exists. Skipped code leaves outputs, timers, and edge bits frozen, which creates hard-to-find faults.
- Bound every loop with a maximum iteration count so the scan time and the watchdog margin are known.
- Give each construct a single entry point and a single exit path wherever the language allows; multiple early `RETURN` statements are acceptable for guard conditions but should be used deliberately.

### State-Machine Design

Machine sequences are most reliably built as explicit state machines, where the current state is held in one variable and each state has defined entry actions, activities, and exit conditions.

```mermaid
flowchart TD
    IDLE[State 0: Idle] -->|Start and Ready| FILL[State 10: Fill]
    FILL -->|Level high| HEAT[State 20: Heat]
    HEAT -->|Temp reached| HOLD[State 30: Hold timer]
    HOLD -->|Timer done| DRAIN[State 40: Drain]
    DRAIN -->|Level low| IDLE
    FILL -->|Fault| FAULT[State 99: Fault]
    HEAT -->|Fault| FAULT
    HOLD -->|Fault| FAULT
    DRAIN -->|Fault| FAULT
    FAULT -->|Reset acknowledged| IDLE
```

**Example (Structured Text)**



```
CASE state OF
    0:  (* Idle *)
        valve_fill := FALSE; heater := FALSE; valve_drain := FALSE;
        IF start_cmd AND ready THEN state := 10; END_IF;

    10: (* Fill *)
        valve_fill := TRUE;
        IF level_high THEN valve_fill := FALSE; state := 20; END_IF;

    20: (* Heat *)
        heater := TRUE;
        IF temp >= setpoint THEN state := 30; END_IF;

    30: (* Hold *)
        hold_tmr(IN := TRUE, PT := T#10m);
        IF hold_tmr.Q THEN heater := FALSE; hold_tmr(IN := FALSE); state := 40; END_IF;

    40: (* Drain *)
        valve_drain := TRUE;
        IF level_low THEN valve_drain := FALSE; state := 0; END_IF;

    99: (* Fault *)
        valve_fill := FALSE; heater := FALSE; valve_drain := FALSE;
        IF reset_cmd AND NOT fault_active THEN state := 0; END_IF;

    ELSE
        state := 99;         (* undefined state -> fault *)
END_CASE;

IF fault_active AND state <> 99 THEN state := 99; END_IF;
```

**Key Points**

- Use a single state variable and change it in one place per scan to avoid two transitions in one scan.
- Define every output explicitly in every state (or reset outputs at the top of the state machine), so outputs do not remain on when the state changes.
- Include a fault state and a default branch for illegal values.
- Retain the state variable appropriately: decide whether it is retained across power loss, and whether restart requires operator confirmation.
- Expose the state number and a text description to the HMI for diagnostics.

### Modes of Operation

Structured programs separate the **mode** (manual, automatic, maintenance, semi-automatic) from the **sequence** and from the **equipment control**.

| Layer | Responsibility |
| --- | --- |
| Mode manager | Determines the active mode from operator selections, interlocks, and faults |
| Sequence | Generates auto commands only when the mode is auto |
| Equipment block | Arbitrates auto, manual, and maintenance commands and applies interlocks |

**Key Points**

- Mode changes should be handled in one place with defined transition conditions (for example, only from a safe or stopped state).
- On leaving a mode, reset the sequence and any latched outputs it controlled.

### Naming Conventions and Style

A consistent naming standard makes code searchable and self-documenting.

| Item | Suggested convention | Example |
| --- | --- | --- |
| Routines / programs | Prefix and purpose | `R_Auto_Sequence`, `P_Line1` |
| Function blocks / AOIs | `FB_` prefix | `FB_Motor` |
| Functions | `FC_` or verb-based | `FC_Scale` |
| User-defined types | `UDT_` prefix | `UDT_Valve` |
| Inputs / outputs | Direction indicator | `i_StartPB`, `q_MotorRun` |
| Commands / status | `Cmd_`, `Sts_` | `Cmd_Start`, `Sts_Running` |
| Alarms / faults | `Alm_`, `Flt_` | `Alm_HighLevel` |
| Constants | Upper case | `MAX_RECIPES` |
| Configuration | `Cfg_` | `Cfg_StartDelay` |

**Key Points**

- Choose one standard for the whole project (or company) and apply it consistently. The specific convention matters less than consistency.
- Use descriptive tag names (`Tank1_Level_Pct`) rather than terse or numeric names, and include engineering units.
- Follow relevant guidelines such as the PLCopen coding guidelines or the vendor's style guide where the organization has no standard.

### Documentation and Comments

- Write a header comment for each routine or block: purpose, author, date, version, inputs, outputs, and assumptions.
- Comment **why** a decision was made, not just what the code does.
- Comment each rung or logical section of ladder logic with a short title and description.
- Keep documentation current; outdated comments are worse than none.
- Maintain a functional specification or design document that maps to the program structure (for example, state diagrams, I/O lists, interlock matrices).

### Reuse and Libraries

| Practice | Description |
| --- | --- |
| Standard library | Central set of tested blocks (motor, valve, PID wrapper, alarm, scaling) |
| Versioning | Each block has a version number and change log |
| Type-based design | Equipment described by user-defined types and instance arrays |
| Template projects | Standard project skeleton with tasks, naming, and folder structure |
| Backward compatibility | Interface changes are managed so existing callers continue to work |

**Key Points**

- Fix a defect in a library block once and every instance benefits, but changes must be tested against all users of the block.
- Avoid copying a block and editing the copy for each project; this creates diverging versions that are hard to maintain.
- Keep library blocks free of project-specific tags; pass everything in through the interface.

### Alarm and Fault Handling Structure

- Centralize alarm generation in a defined layer or block type, and give each alarm a unique identifier.
- Distinguish severity (information, warning, fault, critical) and the required response (reset, acknowledge, restart).
- Latch faults until acknowledged, and require a valid reset condition before restart.
- Keep alarm logic in routines that always execute, and avoid placing it inside conditionally executed regions.
- Provide a first-out or root-cause indication where the process needs it.

### Testing and Verification

Structured code supports layered testing.

| Level | Scope | Method |
| --- | --- | --- |
| Unit test | One function or function block | Drive inputs with a test routine or simulator; check outputs against expected values |
| Integration test | Several blocks working together | Simulated I/O with realistic sequences and fault injection |
| System test | Whole program with I/O | Factory acceptance test on the real or emulated machine |
| Regression test | After changes | Re-run stored test cases to confirm unchanged behavior |

**Example (Unit Test Table for a Scaling Function)**

| Raw input | Expected output (0 to 100 range, 0 to 32767 raw) | Purpose |
| --- | --- | --- |
| 0 | 0.0 | Lower limit |
| 32767 | 100.0 | Upper limit |
| 16384 | approx. 50.0 | Midpoint |
| -100 | 0.0 (clamped) | Below range |
| 40000 | 100.0 (clamped) | Above range |

**Key Points**

- Test boundary values, invalid inputs, mode changes, power-up, and fault conditions, not just the normal path.
- Keep a checklist of test cases with expected results and record the outcomes.
- Use simulation tools where available to test before commissioning. [Unverified] Simulator fidelity for timing and I/O behavior varies by platform.

### Performance and Scan-Time Considerations

- Structure adds call overhead, but the cost is normally small compared with the benefits; measure on the target controller when scan time is critical.
- Avoid unnecessary copying of large arrays and strings between blocks; pass by reference where supported.
- Limit heavy computation and long loops within a scan; spread them over several scans using an index and a state variable.
- Place time-critical logic in fast periodic tasks and non-critical logic in slower tasks, keeping each task's utilization within its period.
- Record maximum scan time, not only the average, during commissioning under the worst load.

### Safety and Structure

- Keep safety functions in dedicated, independent logic, preferably on a certified safety controller or with hardwired safety relays, following the applicable standards and risk assessment.
- Do not embed safety logic in mixed or conditionally executed code where a mode, jump, or maintenance edit could disable it.
- Change control for safety-related software should follow a formal process, including verification and validation.

### Common Anti-Patterns

| Anti-pattern | Problem | Better approach |
| --- | --- | --- |
| One huge routine | Hard to read, test, or change | Divide into single-purpose routines and blocks |
| Copy-and-paste logic per device | Inconsistent fixes, code bloat | Reusable function block with instances |
| Direct hardware addresses throughout | Hardware change touches everything | Map I/O once in input and output layers |
| Multiple writers to one output | Order-dependent, unpredictable behavior | Single arbitration point |
| Heavy use of global tags | Hidden dependencies | Parameters and instance data |
| Jumps and labels for flow control | Frozen outputs, hard to trace | `IF`/`CASE`, state machines, subroutines |
| Latched sequences with no state variable | Difficult to reset and debug | Explicit state machine |
| Magic numbers in logic | Unclear meaning, error-prone changes | Named constants and configuration data |
| Unbounded loops | Watchdog faults | Bounded `FOR` loops, time-slicing |
| Undocumented online edits | Program drifts from documentation | Change log and version control |
| Alarm logic mixed into sequence logic | Alarms hidden when the sequence is not running | Dedicated always-executed alarm layer |

### Structured Program Skeleton (Example)



```
PROGRAM Main
    (* 1. Inputs *)
    Inputs_Map();
    Analog_Scale();

    (* 2. Faults, alarms, interlocks *)
    Fault_Manager();
    Alarm_Manager();

    (* 3. Mode selection *)
    Mode_Manager();

    (* 4. Sequences *)
    Line_Sequence();

    (* 5. Equipment control blocks *)
    FOR i := 1 TO NUM_MOTORS DO
        Motor[i](/* interface */);
    END_FOR;
    FOR i := 1 TO NUM_VALVES DO
        Valve[i](/* interface */);
    END_FOR;

    (* 6. Outputs *)
    Outputs_Map();

    (* 7. Diagnostics and HMI *)
    HMI_Interface();
END_PROGRAM
```

Each called unit has one purpose, and the main program reads like an outline of the machine.

### Design Process

1. **Analyze requirements:** functional specification, I/O list, modes, interlocks, and safety needs.
2. **Define the structure:** tasks, programs, layers, equipment modules, and naming standard.
3. **Design interfaces:** parameters, user-defined types, and data ownership (who writes what).
4. **Design sequences:** state diagrams with faults and restart behavior.
5. **Implement and comment:** write blocks to the standard, with headers and comments.
6. **Test in layers:** unit, integration, and system tests, including fault injection.
7. **Commission and record:** measure scan times, verify against the specification, and archive the final version.
8. **Maintain:** apply change control, update documentation, and re-run regression tests.

### Common Errors and Troubleshooting

| Symptom | Likely Cause | Remedy |
| --- | --- | --- |
| Output flickers or behaves inconsistently | Multiple writers to the same output | Consolidate to a single writer |
| Block behaves differently in two places | Copied block edited separately | Replace copies with one library block |
| Change in one area breaks another | Hidden dependency on global tags | Use interfaces; refactor shared data |
| Sequence stuck | Missing transition condition or feedback fault | Add timeouts and fault transitions |
| Outputs remain on after stop | Outputs not reset when state or mode changes | Reset outputs at state entry or in a single output layer |
| Alarm missing at times | Alarm logic inside a conditionally executed region | Move to an always-executed routine |
| Scan time grows unpredictably | Heavy loops or large copies in the main scan | Time-slice, pass by reference, move to slower tasks |
| Cannot reuse a block on another machine | Project-specific tags inside the block | Parameterize the interface |
| Difficult to locate logic | Inconsistent naming or structure | Adopt and apply a naming and folder standard |
| Restart causes unexpected motion | Retained state or latches not handled at startup | Define explicit initialization and restart behavior |

### Best Practices

- Divide the program into small, single-purpose units organized by equipment and function.
- Separate input, control, equipment, output, and diagnostic layers, and map hardware I/O in one place.
- Write each output from exactly one location.
- Communicate through formal interfaces and user-defined types instead of hidden global tags.
- Use functions for stateless calculations and function blocks for anything with memory.
- Prefer `IF`/`CASE`, bounded loops, subroutines, and state machines over jumps and unbounded loops.
- Model sequences as explicit state machines with fault and default handling.
- Call safety, fault, alarm, and output logic unconditionally.
- Apply a consistent naming convention, comment headers, and current documentation.
- Build and version a tested library of reusable blocks.
- Validate inputs, clamp outputs, and define safe states for faults and startup.
- Test each unit in isolation, then integrated, including boundary and fault conditions.
- Keep safety functions independent of application logic and follow applicable standards.

**Conclusion**

Structured programming for PLC applications rests on modularity, encapsulation, separation of concerns, single-writer output ownership, controlled data flow, predictable execution order, and defensive design. Applying these principles yields programs built from small, reusable, testable units coordinated by a clear main routine, with explicit state machines for sequences and disciplined handling of modes, alarms, and faults. The result is code that is easier to read, verify, commission, and maintain across the machine's lifecycle. Because language features, task models, and tooling differ between platforms, engineers should confirm vendor-specific capabilities and apply the organization's standards, while keeping safety functions independent of the application logic.

**Related Topics**

- Program organization: main routines, subroutines, and tasks
- Function blocks, functions, and Add-On Instructions
- Sequential Function Chart (SFC) and state-machine design
- User-defined data types and structured tags
- PLCopen coding guidelines and company programming standards
- Alarm management and fault-handling design
- ISA-88 and ISA-95 modular software models
- Simulation, unit testing, and factory acceptance testing
- Version control and change management for PLC software
- Functional safety and safety-rated programming (IEC 61508, IEC 62061, ISO 13849)