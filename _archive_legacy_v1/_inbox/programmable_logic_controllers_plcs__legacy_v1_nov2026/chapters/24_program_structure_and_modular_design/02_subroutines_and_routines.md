## Subroutines and Routines


### Introduction

A **subroutine** (called a **routine** on some platforms) is a named block of logic that is called from other logic and returns control to the caller when it finishes. Subroutines let a programmer break a large control program into smaller, named, reusable pieces, which reduces duplication and improves readability and maintainability.

The concept predates IEC 61131-3 and is implemented in different ways on different platforms:

- **Rockwell Studio 5000 Logix Designer** organizes code into **Tasks → Programs → Routines**, and routines are called with the `JSR` (Jump to Subroutine) instruction.
- **Siemens STEP 7 / TIA Portal** uses **Functions (FC)** and **Function Blocks (FB)**, which are called from Organization Blocks. Classic STEP 7 uses `CALL` and `UC`/`CC` instructions.
- **Mitsubishi** platforms use **pointer-based subroutines** (`CALL P0` ... `SRET`) in GX Works2, and POUs in GX Works3.
- **Allen-Bradley SLC 500 / PLC-5 / MicroLogix** use numbered **subroutine files** called with `JSR`, with `SBR` and `RET` instructions.
- **Omron, Schneider, and others** have similar constructs under names such as "subroutine," "section," "sub-program," or "function."

Under IEC 61131-3, there is no POU type literally called "subroutine." The closest equivalents are **Functions**, **Function Blocks**, and, in Edition 3, **Methods**. Vendor "routines" are best understood as organizational units that sit between a program and its logic.

This topic covers the concept, call mechanics, parameter passing, scan-cycle behavior, vendor syntax, design patterns, and pitfalls.

### Core Concepts

#### Definition and Purpose

A subroutine:

1. Has a **name** or **identifier** (number, label, or symbolic name).
2. Contains a **body** of logic in one of the supported languages.
3. Is **invoked** by a call instruction or call statement.
4. **Returns** to the instruction immediately after the call when it ends (normally or via an explicit return).

Reasons to use subroutines:

| Goal | How subroutines help |
| --- | --- |
| Reuse | Logic written once is called from many places |
| Readability | A main routine reads like a table of contents |
| Maintainability | A change is made in one place |
| Team work | Different people own different routines |
| Selective execution | Routines can be called conditionally to skip unneeded work |
| Testing | Small units are easier to test in isolation |

#### Main Routine and Called Routines

Most platforms distinguish a **main routine** (the entry point that the scheduler runs) from **called routines** (executed only when invoked).

```mermaid
flowchart TD
    SCAN["Scheduler starts program scan"] --> MAIN["Main routine executes"]
    MAIN --> J1["Call: Motor_Control"]
    J1 --> R1["Motor_Control executes, then returns"]
    R1 --> J2["Call: Alarm_Handling"]
    J2 --> R2["Alarm_Handling executes, then returns"]
    R2 --> J3["Call: Analog_Scaling"]
    J3 --> R3["Analog_Scaling executes, then returns"]
    R3 --> DONE["Main routine ends, scan continues"]
```

#### Call Stack and Return

When a subroutine is called, the controller records a **return address** so execution can resume after the call. Nested calls (a subroutine calling another subroutine) push additional return addresses. Platforms limit the **nesting depth**, and exceeding the limit causes a major or minor fault on many controllers. The limit is platform-specific, so consult the target manual.

```mermaid
sequenceDiagram
    participant Main as Main routine
    participant A as Routine A
    participant B as Routine B
    Main->>A: Call (return address 1 saved)
    A->>B: Call (return address 2 saved)
    B-->>A: Return (resume at address 2)
    A-->>Main: Return (resume at address 1)
```

#### Scan-Cycle Behavior

A routine does not run on its own. It runs only if (and when) a call to it is executed during the scan.

- If a call is **skipped** (for example, the call rung is false), the routine does **not execute**, and the outputs it normally drives **keep their last values** (for latching coils or retained bits), unless other logic changes them.
- Because a skipped routine is not scanned, **timers inside it do not update** and **one-shot (edge) instructions do not see transitions**. Timer behavior in non-executed code differs between platforms, so verify on the target.
- Every called routine consumes scan time. Total scan time is approximately:

$$T_{scan} = T_{input} + T_{main} + \sum_{i=1}^{n} T_{sub,i} + T_{output} + T_{overhead}$$

where $T_{sub,i}$ is counted only for subroutines actually executed in that scan.

### Parameter Passing and Data Scope

#### Approaches to Passing Data

| Method | Description | Typical platforms |
| --- | --- | --- |
| **Shared (global/program-scope) tags** | Caller and callee read and write the same tags | Almost all platforms |
| **Input/output parameters on JSR** | The call instruction carries input and return parameters | Logix `JSR` with parameters |
| **Formal interface (typed parameters)** | The callee declares inputs and outputs that the caller maps | Siemens FC/FB, IEC Functions and FBs |
| **Indirect/pointer addressing** | The routine works on a base address supplied by the caller | Mitsubishi index registers, Siemens pointers |

#### Scope Rules

| Scope | Visibility | Example |
| --- | --- | --- |
| **Controller scope** | Every program and routine | Logix controller tags |
| **Program scope** | Every routine in one program | Logix program tags |
| **Routine-local** | Only inside one routine (where supported) | IEC `VAR`, Siemens `Temp` |

**Key Points**

- Using program-scope tags shared by all routines is simple but creates **hidden coupling**. Two routines that write the same tag can overwrite each other.
- Passing data through explicit parameters documents the dependency and makes a routine easier to reuse.
- Where a platform has no true local variables, apply a **naming convention** that identifies a tag's owner routine.

### Vendor Implementations

#### Rockwell Studio 5000 Logix Designer (ControlLogix / CompactLogix)

**Hierarchy**

```plaintext
Controller
└── Task (Continuous / Periodic / Event)
    └── Program (scheduled in a task)
        ├── Program tags
        ├── Main Routine   (entry point, one per program)
        ├── Fault Routine  (optional)
        ├── Routine_A      (called via JSR)
        └── Routine_B      (called via JSR)
```

Each program has one **Main Routine** that executes when the program is scheduled. Other routines run only when called. A program may also have an optional **Fault Routine**, which runs when an instruction fault occurs in that program.

**Instructions**

| Instruction | Purpose |
| --- | --- |
| `JSR` | Jump to Subroutine; optionally passes input and return parameters |
| `SBR` | Subroutine entry; receives input parameters (must be the first rung, if parameters are used) |
| `RET` | Return from subroutine; optionally returns values |
| `JXR` | Jump to External Routine; calls a routine in a different program, with parameters |

**Call with parameters (textual representation of ladder)**

```text
Main Routine:
  Rung 0:  |---[ Start_Cmd ]---JSR( Motor_Ctrl , 2 , Motor1_Cmd , Motor1_Spd , Motor1_Fault )---|

Motor_Ctrl routine:
  Rung 0:  SBR( In_Cmd , In_Spd )            (* receives 2 input parameters *)
  Rung 1:  ... logic using In_Cmd, In_Spd ...
  Rung N:  RET( Out_Fault )                  (* returns 1 value *)
```

**Key Points**

- Input parameters are **copied** into the routine's parameters (by value). Return parameters are copied back to the caller when the routine returns. [Inference] Verify the exact copy timing for the firmware version in use.
- Logix **Add-On Instructions** (AOIs) are the preferred mechanism for stateful, reusable, encapsulated logic. `JSR` routines remain appropriate for organizing the program.
- Routines can be written in ladder diagram, function block diagram, structured text, or sequential function chart.
- A `JSR` to a routine with more parameters than declared, or mismatched counts, causes a fault. Match the number of parameters on `JSR`, `SBR`, and `RET`.

#### Rockwell SLC 500, MicroLogix, and PLC-5

These platforms organize code into numbered **program files**:

| File | Content |
| --- | --- |
| File 0 | System |
| File 1 | Reserved |
| File 2 | Main ladder program |
| File 3 and above | User subroutine files |

```text
File 2 (Main):
  Rung 0:  |---[ Pump_Run_Enable ]---JSR  U:3---|      (* Call subroutine file 3 *)

File 3 (Subroutine):
  Rung 0:  SBR                                      (* optional entry marker *)
  Rung 1:  ... logic ...
  Rung N:  RET                                      (* optional return *)
```

The `SBR` and `RET` instructions are optional in some of these processors. If no `RET` is present, the routine returns at its last rung. Data is passed through shared data table files, because a call does not carry parameters (some models and instructions provide limited parameter support).

#### Siemens S7 (TIA Portal and STEP 7)

Siemens separates code into **blocks**:

| Block | Role | State |
| --- | --- | --- |
| **OB** (Organization Block) | Entry points scheduled by the CPU (cyclic OB1/OB30, interrupt OBs, startup OBs) | None, other than temp |
| **FC** (Function) | Reusable code with a formal interface, no private memory | Stateless (`Temp` only), though it may use global DBs |
| **FB** (Function Block) | Reusable code with a formal interface plus **instance data block** | Stateful |
| **DB** (Data Block) | Data storage | Data only |

An FC is the Siemens equivalent of a subroutine with parameters. It is called from an OB or from another block.

```pascal
FUNCTION "FC_ScaleAnalog" : Real
{ S7_Optimized_Access := 'TRUE' }
VAR_INPUT
    raw    : Int;
    engLo  : Real;
    engHi  : Real;
END_VAR
VAR_TEMP
    span : Real;
END_VAR
BEGIN
    #span := INT_TO_REAL(27648);
    #"FC_ScaleAnalog" := #engLo + (INT_TO_REAL(#raw) / #span) * (#engHi - #engLo);
END_FUNCTION
```

Calling from OB1 in SCL:

```pascal
"Tank_Level_Pct" := "FC_ScaleAnalog"(raw := "Tank_Raw", engLo := 0.0, engHi := 100.0);
```

**Key Points**

- Classic STEP 7 (LAD/FBD/STL) offers `CALL` (unconditional) and `CC` / `UC` (conditional and unconditional call without parameters) for block calls.
- A Siemens FC may read and write global data, so it does not have the side-effect-free restriction that the IEC standard places on a pure function.
- `Temp` variables do not persist between calls and are not initialized automatically. Initialize them before use.

#### Mitsubishi MELSEC (GX Works2, Pointer-Based Subroutines)

```text
Main program:
  LD   M0
  CALL P1            (* call subroutine at pointer P1 *)
  ...
  FEND               (* end of main program *)

Subroutine area (after FEND):
  P1                 (* pointer label marks the subroutine start *)
  LD   SM400
  OUT  Y10
  SRET               (* return to caller *)
  END
```

| Instruction | Purpose |
| --- | --- |
| `CALL Pn` | Call subroutine at pointer `n` |
| `SRET` | Return from subroutine |
| `FEND` | First end: marks the end of the main program, with subroutines placed after it |
| `CALLP` | Pulse-executed call (one scan on a rising edge) |
| `CJ` / `SCJ` | Conditional jump, which is **not** a subroutine because it does not return |

**Key Points**

- The pointer area must come after `FEND`. Placing subroutines before `FEND` causes them to execute as part of the main flow.
- GX Works3 supports IEC-style POUs (programs, functions, function blocks) alongside label-based programming.

#### Omron, Schneider, and Others

| Vendor | Typical construct | Notes |
| --- | --- | --- |
| Omron (CX-Programmer) | `SBS` (Subroutine Entry), `SBN` (Subroutine Definition), `RET` | Subroutines are numbered; `SBN`/`RET` define the body |
| Omron Sysmac Studio | IEC POUs (programs, FBs, functions) | IEC 61131-3 style |
| Schneider Control Expert (Unity) | **Sections**, **Subroutines (SR)**, **Derived Function Blocks (DFB)**, **Elementary Functions (EF)** | Subroutines are called from sections |
| Schneider Machine Expert | CODESYS-based IEC POUs | IEC style |
| CODESYS / Beckhoff TwinCAT | Functions, FBs, Methods, Actions | No separate "subroutine" type |

Because names and capabilities differ, the portable idea is the same: separate logic into a named unit, call it from a controlling unit, and return.

### Conditional and Unconditional Calls

#### Unconditional Call

The routine runs every scan. This is the normal approach for logic that must scan continuously, such as alarm handling or analog scaling.

```text
Main Routine:
  Rung 0:  JSR( Analog_Scaling )
  Rung 1:  JSR( Motor_Control )
  Rung 2:  JSR( Alarm_Handling )
```

#### Conditional Call

The call is enabled by a rung condition, so the routine runs only when the condition is true.

```text
Main Routine:
  Rung 0:  |---[ Mode_Auto ]---JSR( Auto_Sequence )---|
  Rung 1:  |---[ Mode_Manual ]---JSR( Manual_Control )---|
```

**Key Points**

- Conditionally called routines **do not run** when their call is false. Outputs written by coils (`OTE`) inside a routine that is not scanned **hold their last state** in many platforms, because nothing rewrites them. This is a common cause of "stuck outputs" after a mode change.
- Place a mode's **shutdown logic** (drive outputs to their safe state) in an always-scanned location, or explicitly clear outputs on mode exit.
- Timer, counter, and one-shot behavior in a non-scanned routine is platform-dependent. Do not rely on timers progressing while a routine is not called.

```mermaid
flowchart TD
    A["Main routine scan"] --> B{"Mode_Auto true?"}
    B -- "Yes" --> C["Call Auto_Sequence"]
    B -- "No" --> D["Auto_Sequence skipped, its outputs hold last values"]
    C --> E{"Mode_Manual true?"}
    D --> E
    E -- "Yes" --> F["Call Manual_Control"]
    E -- "No" --> G["Manual_Control skipped"]
    F --> H["End of main routine"]
    G --> H
```

### Return Mechanisms

| Mechanism | Description |
| --- | --- |
| **Fall-through return** | The routine returns automatically after its last rung or statement |
| **Explicit return** | `RET`, `SRET`, or a `RETURN` statement returns early, optionally conditionally |
| **Return value** | The routine passes one or more values back through output parameters |

Structured Text early return:

```pascal
IF NOT enable THEN
    RETURN;          (* leave the routine without running the rest *)
END_IF;

(* remaining logic runs only when enabled *)
```

**Key Points**

- A conditional `RET` in ladder skips the remaining rungs for that scan. Rung-level outputs after the `RET` are not updated in that scan.
- An early return placed before output-update logic can leave outputs stale. Place the default output assignments **before** the return, or structure the code so that every path assigns outputs.

### Nesting, Recursion, and Limits

- **Nesting**: a subroutine calling another subroutine. Each level consumes controller stack. The maximum depth is platform-dependent. As a representative example, some Logix controllers allow a considerable depth, while smaller PLCs have strict limits. Check the manual.
- **Recursion** (a routine calling itself, directly or indirectly) is **not supported or not recommended** on most PLC platforms. Recursion makes scan time unpredictable and risks a stack overflow. Replace it with iteration using a loop or a counter.
- **Call count and routine count** limits exist per program or per project. They are platform-specific.

### Design Patterns

#### Pattern 1: Table-of-Contents Main Routine

The main routine contains only calls, which makes the program's structure obvious.

```text
Main Routine
  Rung 0:  JSR( Inputs_Processing )     (* debounce, scaling, validation *)
  Rung 1:  JSR( Modes_And_Permissives ) (* auto/manual, interlocks *)
  Rung 2:  JSR( Equipment_Control )     (* motors, valves *)
  Rung 3:  JSR( Sequence_Logic )        (* process steps *)
  Rung 4:  JSR( Alarms )                (* alarm generation *)
  Rung 5:  JSR( Outputs_Mapping )       (* final output writes *)
```

Ordering inputs → logic → outputs mirrors the scan cycle and keeps all physical outputs written in one place.

#### Pattern 2: Single Output Writer

Each physical output is written by **exactly one routine**. Other routines request an output by setting an internal command bit, and the output-mapping routine combines requests with permissives and interlocks.

```mermaid
flowchart LR
    MAN["Manual_Control sets Cmd_Manual"] --> OUT["Outputs_Mapping"]
    AUTO["Auto_Sequence sets Cmd_Auto"] --> OUT
    INT["Interlocks sets Permissive"] --> OUT
    OUT --> PHY["Physical output Y"]
```

This prevents double-coil and multiple-writer conflicts.

#### Pattern 3: Per-Equipment Routine with Indirect Addressing

For repeated equipment, one routine processes many identical items by using an array and an index, rather than copying the logic.

```pascal
(* Structured Text: process each of 8 identical valves *)
FOR i := 1 TO 8 DO
    Valve[i].OpenCmd := Valve[i].AutoReq OR Valve[i].ManualReq;
    IF Valve[i].Interlock THEN
        Valve[i].OpenCmd := FALSE;
    END_IF;
END_FOR;
```

If each item needs its own timers, counters, or edge detection, use an **Add-On Instruction** or **Function Block** with one instance per item instead of one shared routine, because a single shared routine has only one set of timer memory.

#### Pattern 4: State-Machine Routine

A routine holds a step variable and executes the logic for the current step.

```pascal
CASE Step OF
    0: (* Idle *)
        IF StartCmd THEN Step := 10; END_IF;
    10: (* Fill *)
        FillValve := TRUE;
        IF LevelHigh THEN
            FillValve := FALSE;
            Step := 20;
        END_IF;
    20: (* Mix *)
        Mixer := TRUE;
        MixTimer(IN := TRUE, PT := T#30s);
        IF MixTimer.Q THEN
            Mixer := FALSE;
            MixTimer(IN := FALSE);
            Step := 30;
        END_IF;
    30: (* Drain *)
        DrainValve := TRUE;
        IF LevelLow THEN
            DrainValve := FALSE;
            Step := 0;
        END_IF;
END_CASE;
```

#### Pattern 5: Startup and Initialization Routine

A routine that runs once after a power-up or mode change sets initial values and clears sequence state. Most platforms offer a first-scan flag or a startup event for this purpose:

| Platform | Mechanism |
| --- | --- |
| Logix | `S:FS` first-scan bit (SLC/PLC-5), `S:FS` equivalent via the **Prescan** or `Program` startup logic; a common approach is a Controller **Startup** fault-handler-free routine triggered by a first-scan flag [Inference] |
| Siemens | OB100 (startup OB) |
| Mitsubishi | `SM402` (RUN-first-scan on) |
| CODESYS | First-cycle flag via system function or init logic in `FB_init` |

The exact first-scan flag is platform-specific. Consult the target manual for the supported mechanism.

### Subroutine Versus Function Versus Function Block

| Aspect | Subroutine / Routine | IEC Function | IEC Function Block / AOI |
| --- | --- | --- | --- |
| Has formal parameter interface | Optional or limited | Yes | Yes |
| Keeps private memory between calls | No (uses shared tags) | No | Yes, per instance |
| Multiple independent copies | No, one routine | Not applicable | Yes |
| Typical purpose | Organizing a program | Pure calculation | Reusable stateful device logic |
| Portability between vendors | Low | High | Medium to high |

**Guideline:** use routines to **organize** a program, functions for **stateless calculation**, and function blocks or AOIs for **reusable stateful devices**.

### Worked Example: Tank Control with Called Routines

**Example**

A tank has an analog level transmitter, an inlet valve, an outlet pump, and a high-level alarm. The program is divided into four routines called from the main routine.

Tags (program scope):

| Tag | Type | Description |
| --- | --- | --- |
| `Level_Raw` | INT | Analog input, 0 to 27648 |
| `Level_Pct` | REAL | Scaled level, 0 to 100 percent |
| `Level_Hi_Alm` | BOOL | High-level alarm |
| `Fill_Req` | BOOL | Request to fill the tank |
| `Pump_Req` | BOOL | Request to run the pump |
| `Inlet_Valve_Cmd` | BOOL | Inlet valve command |
| `Pump_Cmd` | BOOL | Pump command |
| `Auto_Mode` | BOOL | Mode selector |

The scaling is linear:

$$Level_{pct} = \frac{Level_{raw}}{27648} \times 100$$

For example, $Level_{raw} = 20736$ gives $Level_{pct} = 75.0$.

Main routine (Structured Text form for clarity):

```pascal
(* MainRoutine *)
JSR(Analog_Scaling);
JSR(Sequence_Logic);
JSR(Alarms);
JSR(Outputs_Mapping);
```

Analog scaling routine:

```pascal
(* Analog_Scaling *)
Level_Pct := (INT_TO_REAL(Level_Raw) / 27648.0) * 100.0;
IF Level_Pct < 0.0 THEN Level_Pct := 0.0; END_IF;
IF Level_Pct > 100.0 THEN Level_Pct := 100.0; END_IF;
```

Sequence logic routine:

```pascal
(* Sequence_Logic *)
Fill_Req := FALSE;
Pump_Req := FALSE;

IF Auto_Mode THEN
    (* Hysteresis: start filling below 30 percent, stop above 80 percent *)
    IF Level_Pct < 30.0 THEN
        FillLatch := TRUE;
    ELSIF Level_Pct > 80.0 THEN
        FillLatch := FALSE;
    END_IF;

    Fill_Req := FillLatch;
    Pump_Req := Level_Pct > 40.0;
ELSE
    FillLatch := FALSE;     (* clear state when leaving Auto *)
END_IF;
```

Alarms routine:

```pascal
(* Alarms *)
IF Level_Pct > 90.0 THEN
    Level_Hi_Alm := TRUE;
ELSIF Level_Pct < 85.0 THEN
    Level_Hi_Alm := FALSE;     (* 5 percent deadband *)
END_IF;
```

Outputs mapping routine (single writer for each physical output):

```pascal
(* Outputs_Mapping *)
Inlet_Valve_Cmd := Fill_Req AND NOT Level_Hi_Alm;
Pump_Cmd        := Pump_Req AND (Level_Pct > 10.0);   (* dry-run protection *)
```

**Output**

| Scan | `Level_Pct` | `Auto_Mode` | `FillLatch` | `Inlet_Valve_Cmd` | `Pump_Cmd` | `Level_Hi_Alm` |
| --- | --- | --- | --- | --- | --- | --- |
| 1 | 25.0 | TRUE | TRUE | TRUE | FALSE | FALSE |
| 2 | 50.0 | TRUE | TRUE | TRUE | TRUE | FALSE |
| 3 | 82.0 | TRUE | FALSE | FALSE | TRUE | FALSE |
| 4 | 91.0 | TRUE | FALSE | FALSE | TRUE | TRUE |
| 5 | 88.0 | TRUE | FALSE | FALSE | TRUE | TRUE |
| 6 | 84.0 | TRUE | FALSE | FALSE | TRUE | FALSE |
| 7 | 50.0 | FALSE | FALSE | FALSE | FALSE | FALSE |

In scan 5, the alarm stays latched because the level (88.0) is inside the deadband between 85 and 90. In scan 7, leaving Auto mode clears `FillLatch` and the requests, so the outputs fall to FALSE in the same scan. Because `Sequence_Logic` assigns the requests every scan (defaults first), no stale request survives a mode change.

### Debugging and Troubleshooting

| Symptom | Likely cause | Action |
| --- | --- | --- |
| Routine never runs | Call rung is false, or no call exists | Check the `JSR`; monitor the call condition |
| Outputs stay on after a mode change | Routine with the coil is no longer called | Clear outputs on mode exit or always scan the output routine |
| Controller faults on `JSR` | Parameter count mismatch, or nesting too deep | Match `JSR`/`SBR`/`RET` parameters; reduce depth |
| Timer does not time in a routine | Routine is called intermittently | Call every scan, or move the timer to an always-scanned location |
| One-shot never fires | Routine not scanned on the transition scan | Ensure the routine is scanned every scan |
| Two routines fight over a tag | Multiple writers | Enforce a single owner per tag |
| Subroutine runs as part of main flow (Mitsubishi) | Pointer area placed before `FEND` | Move subroutines after `FEND` |
| Scan time grows unexpectedly | Loops or large array operations inside routines | Bound loop counts; measure scan time per routine |

Most IDEs provide **cross-reference** tools to find every reader and writer of a tag, and **online monitoring** to confirm which routines are executing. Capabilities vary by platform.

### Best Practices

- **Meaningful names**: name routines by their function (`Motor_Control`, not `Routine7`).
- **One job per routine**: keep a routine focused and short enough to read on a screen or two.
- **Table-of-contents main routine**: keep the entry point as a list of calls.
- **Inputs, logic, outputs ordering**: process inputs first, apply logic, then write outputs.
- **Single writer per output**: avoid double coils and multiple-writer conflicts.
- **Initialize deliberately**: set defaults at the top of each routine or in a startup routine.
- **Limit nesting**: shallow call trees are easier to debug and stay within stack limits.
- **Avoid recursion**: use bounded iteration.
- **Prefer explicit parameters** where the platform supports them, to document dependencies.
- **Use AOIs or Function Blocks for repeated stateful logic** rather than copying routines.
- **Document each routine**: purpose, tags read, tags written, and assumptions.
- **Test each routine in isolation** by forcing inputs in a simulator, then test the integrated program.
- **Mind the scan time**: measure and budget it, since every executed routine adds to it.
- **Use a consistent convention** for routine and tag naming across the whole project.

### Common Pitfalls

| Pitfall | Consequence | Remedy |
| --- | --- | --- |
| Calling a routine only in certain modes without handling its outputs | Stuck or stale outputs | Clear outputs on exit, or centralize output writing |
| Duplicating logic by copy and paste | Fixes must be made in many places | Use one routine, an array loop, or an AOI/FB |
| Using one routine for several devices that each need timers | Devices share one timer, producing wrong timing | Use one FB or AOI instance per device |
| Hidden global dependencies | Routine cannot be reused or tested alone | Pass values through parameters or document tags |
| Deep or circular call chains | Stack faults, hard debugging | Flatten the structure |
| Relying on call order without documenting it | A later edit reorders calls and changes behavior | Comment the order dependency |
| Putting safety functions in ordinary routines | Not certified, and may be modified accidentally | Use the platform's safety task and certified safety logic |
| Ignoring vendor differences when porting | Logic behaves differently on another platform | Review timer, scan, and return semantics when migrating |

### Conclusion

Subroutines and routines are the basic organizational tool of PLC programs. A main routine calls named routines, each performing one job, and control returns to the caller when each finishes. Platforms differ in terminology and capability: Logix uses routines with `JSR`, Siemens uses FCs and FBs, Mitsubishi uses pointer-based `CALL`/`SRET`, and IEC 61131-3 systems use Functions, Function Blocks, and Methods. The common design principles hold across all of them: keep routines focused, make the main routine a table of contents, give each output a single writer, understand what happens to a routine's outputs and timers when it is not scanned, and use function blocks or add-on instructions when repeated stateful behavior requires separate memory per instance. Always confirm syntax, nesting limits, and scan behavior against the target controller's documentation.

**Related Topics**

- Programs, Functions, and Function Blocks (IEC 61131-3 POU types)
- Add-On Instructions (AOIs) and user-defined instructions
- Tasks, scheduling, and scan-time analysis
- Variable scope, tags, and data organization
- Indirect addressing, arrays, and loops
- Sequential Function Chart and state-machine design
- First-scan, startup, and fault-handling routines
- Interrupt and event-driven routines
- Libraries, code reuse, and version control
- Cross-referencing, online monitoring, and debugging
- Naming conventions and coding standards
- Safety programming and separation of safety routines