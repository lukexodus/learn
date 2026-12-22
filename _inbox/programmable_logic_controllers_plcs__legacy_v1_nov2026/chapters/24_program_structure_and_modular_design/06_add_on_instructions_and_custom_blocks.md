## Add On Instructions and Custom Blocks


### Introduction

An **Add-On Instruction (AOI)** is a user-defined, reusable instruction in Rockwell Automation's Studio 5000 Logix Designer environment (ControlLogix, CompactLogix, and related Logix 5000 controllers). It packages logic, a parameter interface, and private local data into a single object that behaves like a native instruction. A **custom block** is the generic term for the equivalent construct on other platforms: a Function Block (FB) in IEC 61131-3 systems such as CODESYS, TwinCAT, and Siemens TIA Portal, or a Derived Function Block (DFB) in Schneider Control Expert.

A **Function Block** is an IEC 61131-3 Program Organization Unit (POU) that combines an algorithm with per-instance persistent data. **Instance data** is the private memory belonging to one use of such a block, holding its parameters, timers, counters, edge memory, and state variables. A **parameter interface** is the set of inputs, outputs, and in-out variables through which a block exchanges data with its caller. These concepts are the foundation for everything below.

Custom blocks provide:

| Benefit | Description |
| --- | --- |
| Encapsulation | Logic and its internal data are hidden behind a defined interface |
| Reuse | One definition serves many devices, each with its own instance |
| Consistency | Every motor, valve, or drive behaves identically |
| Maintainability | A change to the definition applies to every instance |
| Readability | A rung or call line replaces dozens of rungs |
| Standardization | Alarm, status, and command conventions are enforced in one place |

This topic covers the AOI architecture, parameters, logic routines, instance data, scan behavior, creation and export, protection and versioning, language support, limits, equivalents on other platforms, design patterns, a worked example, and common pitfalls. Details are version dependent, so confirm them in the documentation for the controller firmware and software release in use.

### Concept Overview

```mermaid
flowchart TD
    DEF["AOI definition: parameters, local tags, logic routines"] --> I1["Instance tag Motor_M1 (own data)"]
    DEF --> I2["Instance tag Motor_M2 (own data)"]
    DEF --> I3["Instance tag Motor_M3 (own data)"]
    I1 --> C1["Called from a rung or routine"]
    I2 --> C2["Called from a rung or routine"]
    I3 --> C3["Called from a rung or routine"]
```

The definition exists **once**. Each use creates an **instance tag** whose data type is the AOI. The compiled logic is shared, and the data is per instance.

### Anatomy of an Add-On Instruction

| Element | Purpose |
| --- | --- |
| **General properties** | Name, description, revision, revision note, vendor, edited date |
| **Parameters** | Interface: Input, Output, InOut |
| **Local tags** | Private instance data (timers, counters, latches, intermediate values) |
| **Logic routine** | Main execution logic, run when the instruction is enabled |
| **Prescan routine** (optional) | Runs when the controller transitions from Program to Run mode |
| **EnableInFalse routine** (optional) | Runs when the instruction's rung condition is false |
| **Signature and protection** | Optional source protection and a signature for change detection |

#### The Hidden Parameters

Every AOI has the following implicit parameters in addition to those defined by the user:

| Parameter | Type | Meaning |
| --- | --- | --- |
| `EnableIn` | BOOL (input) | TRUE when the rung condition leading to the instruction is true |
| `EnableOut` | BOOL (output) | Follows `EnableIn` by default; logic can modify it |

When `EnableIn` is FALSE, the main logic routine does not execute, and the EnableInFalse routine (if defined) runs instead. Behavior details depend on the software version.

### Parameters

#### Parameter Usage Types

| Usage | Direction | Mechanism | Notes |
| --- | --- | --- | --- |
| **Input** | Into the AOI | Copied into the instance | Read-only to the logic by convention and by tool restriction |
| **Output** | Out of the AOI | Written by the logic, copied to the wired tag | Persist in the instance between scans |
| **InOut** | Both | Passed by **reference** | Caller's tag is used directly; must be a tag, not a literal |
| **Local** (a local tag, not a parameter) | Internal | Stored in the instance | Not visible on the instruction face |

#### Parameter Attributes

| Attribute | Effect |
| --- | --- |
| **Data type** | BOOL, SINT, INT, DINT, REAL, and structures or arrays supported by the AOI rules. Support for particular types varies by version |
| **Required** | The parameter must be wired on the instruction. A required parameter must be supplied when the AOI is used in a ladder rung |
| **Visible** | The parameter is displayed on the instruction face when the AOI is used in ladder |
| **Default value** | Initial value of the parameter in new instances |
| **Constant** | Marks the parameter as constant in the tag editor (version dependent) |
| **External access** | Read/Write, Read Only, or None, controlling HMI and external-system access |
| **Description** | Appears in tooltips and documentation |

**Key Points**

- Input and Output parameters are stored in the **instance tag**. They can be read or written from outside the AOI through the instance, for example `Motor_M1.Status`, subject to the External Access setting and software version.
- InOut parameters refer to the caller's tag. Large structures and arrays are better passed as InOut to avoid copying.
- Because Input values are copied, passing a large structure as an Input increases execution time and instance memory.
- Whether an unwired, non-required parameter keeps its previous value or takes its default follows the rule for instance data: the parameter lives in the instance, so it retains its last value.

### Logic and Languages

#### Supported Routine Languages

AOI logic can be written in **ladder diagram (LD)**, **function block diagram (FBD)**, **structured text (ST)**, and **sequential function chart (SFC)** in recent software versions. Earlier versions had narrower support, so the available languages depend on the software version.

#### Referencing Parameters and Locals

Inside the AOI, parameters and local tags are referenced by name. The AOI's own instance is implicit.

```pascal
(* Structured Text logic routine of an AOI named AOI_Valve *)
(* Inputs: CmdOpen, Permissive, FbOpen, FbClosed, FaultReset, TravelTime_ms (DINT) *)
(* Outputs: OpenCmd, IsOpen, IsClosed, Fault *)
(* Locals: Travel_TON (TIMER), RST_ONS (BOOL) *)

IF FaultReset AND NOT RST_ONS THEN
    Fault := FALSE;
END_IF;
RST_ONS := FaultReset;

OpenCmd  := CmdOpen AND Permissive AND NOT Fault;
IsOpen   := FbOpen AND NOT FbClosed;
IsClosed := FbClosed AND NOT FbOpen;

Travel_TON.PRE := TravelTime_ms;
Travel_TON.TimerEnable := (OpenCmd AND NOT IsOpen) OR (NOT OpenCmd AND NOT IsClosed);

IF Travel_TON.DN THEN
    Fault := TRUE;
END_IF;
```

#### Timers and Counters

Logix timer and counter tags are structures (`TIMER`, `COUNTER`). In ST, the instruction `TONR` or the timer structure is used with an instruction call such as `TON(Travel_TON);`. In an AOI, timers are declared as **local tags** so that each instance owns its own timer. The exact ST syntax for timer instructions is described in the Logix instruction reference. Always call timer instructions every scan when they must time correctly.

#### One-Shots

Edge detection uses **one-shot instructions** (`ONS`, `OSR`, `OSF`) or a stored previous-state bit. The storage bit for a one-shot must be a **local tag**, never a shared tag, because two instances sharing one storage bit would interfere.

### Scan Behavior

#### Execution Model

```mermaid
flowchart TD
    CALL["AOI instruction reached in routine"] --> EN{"EnableIn TRUE?"}
    EN -- "Yes" --> IN["Copy Input parameters into the instance"]
    IN --> BIND["Bind InOut references"]
    BIND --> MAIN["Execute Logic routine"]
    MAIN --> OUT["Output parameters available in instance and wired tags"]
    EN -- "No" --> EIF{"EnableInFalse routine defined?"}
    EIF -- "Yes" --> RUNEIF["Execute EnableInFalse routine"]
    EIF -- "No" --> SKIP["No logic executes; outputs hold last values"]
```

#### Key Behaviors

| Behavior | Description |
| --- | --- |
| **Rung condition false** | Main logic does not run. If an EnableInFalse routine exists it executes. Otherwise, instance outputs keep their last values |
| **Outputs hold** | A non-executed AOI leaves its output parameters unchanged unless EnableInFalse logic rewrites them |
| **Timers and one-shots** | Not updated when the main logic does not run. Do not rely on timers progressing while the instruction is disabled |
| **Prescan** | Runs once on transition from Program to Run mode (and on certain download or restart events). Used to initialize locals, for example resetting state |
| **Call every scan** | For devices with timers and edge memory, call the AOI unconditionally and gate behavior with an enable input parameter instead of the rung condition |
| **Recursion** | An AOI cannot call itself, directly or indirectly |
| **Nesting** | AOIs can call other AOIs, within platform limits on nesting depth |

**Key Points**

- Using the rung condition as a command is a common error. A rung that disables the AOI stops its internal logic. Use a dedicated Input parameter (for example `CmdEnable`) and keep the rung unconditionally true.
- The **EnableInFalse** routine is the place to drive outputs to a safe state when the instruction is not enabled. Its exact semantics depend on the software version.

### Creating and Using an AOI

#### Procedure in Studio 5000 Logix Designer

1. **Create** the AOI in the Controller Organizer under Assets (Add-On Instructions) and give it a name and description.
2. **Define parameters**: add Inputs, Outputs, and InOuts with data types, defaults, and Required/Visible flags.
3. **Define local tags** for timers, counters, latches, and intermediate values.
4. **Write the logic** in the Logic routine, and optionally the Prescan and EnableInFalse routines.
5. **Set properties**: revision, revision note, vendor, and description.
6. **Verify** the AOI (it must compile cleanly).
7. **Create an instance tag** whose data type is the AOI.
8. **Use the instruction** in a routine, selecting the instance tag and wiring parameters.
9. **Test** online, using the instance tag's data monitor.

Menu names and workflow details vary by software version.

#### Using the AOI in Ladder

```text
Rung 0:
  ---[ Always_On ]----AOI_Valve( Valve_V101, Open_Cmd_V101, Perm_V101,
                                 Fb_Open_V101, Fb_Closed_V101, Reset_PB,
                                 Valve_V101_Out, ... )----
```

The first operand is the **instance tag**, followed by the visible parameters in declaration order. In ladder, the displayed parameters are those marked Visible, and Required parameters must be wired.

#### Using the AOI in Structured Text

```pascal
AOI_Valve(Valve_V101, Open_Cmd_V101, Perm_V101, Fb_Open_V101,
          Fb_Closed_V101, Reset_PB);

(* Reading results from the instance tag afterward *)
V101_OpenOut := Valve_V101.OpenCmd;
V101_Fault   := Valve_V101.Fault;
```

In ST, parameters are passed positionally in the order they are defined, as the AOI call syntax is non-formal. Reordering parameters in the definition therefore silently changes how existing ST calls map arguments, so avoid reordering after release.

#### Using the AOI in Function Block Diagram

In FBD, the AOI appears as a block with pins for the visible parameters. Wiring is graphical, and the `EnableIn`/`EnableOut` pins can be used to chain execution.

### Instance Tags and Data

An AOI instance is a tag whose data type is the AOI.

```text
Tag declarations (controller or program scope):
  Valve_V101 : AOI_Valve
  Valve_V102 : AOI_Valve
  Valve_Bank : AOI_Valve[8]        (* array of instances, where supported *)
```

| Instance data aspect | Detail |
| --- | --- |
| **Contents** | Inputs, Outputs, InOut references, local tags, EnableIn, EnableOut |
| **Memory** | Each instance allocates memory for all its members, so memory grows with instance count and with large local arrays |
| **Independence** | Timers, latches, and one-shot bits in separate instances do not interact |
| **Access** | Members are addressed as `InstanceTag.Member`. Local tags are accessible according to External Access and software rules |
| **Arrays of instances** | Supported in Logix, and each element is independent. Index validation is the programmer's responsibility |
| **Sharing one instance** | Calling one instance from two places in the same scan corrupts its state, because the second call overwrites inputs, edge memory, and timers from the first |

```pascal
(* UNSAFE: the same instance tag called twice in one scan *)
AOI_Valve(Valve_V101, ...);   (* call 1 *)
AOI_Valve(Valve_V101, ...);   (* call 2 overwrites call 1's state *)
```

Use one instance per physical device.

### Source Protection, Signatures, and Revision

| Feature | Purpose | Notes |
| --- | --- | --- |
| **Revision and revision note** | Track version and describe the change | Informational; the tool does not enforce semantic rules |
| **Edited date** | Records last change | Updated by the software |
| **Source protection** | Hides logic from viewers who lack the source key | Loss of the key can make later changes impossible, so manage keys under a documented process |
| **Signature (AOI Signature)** | A computed identifier of the AOI content, used to confirm that two copies are identical | Useful for change detection and validation records. Availability depends on the version |
| **Signature history** | Retains records of signatures | Supports audit and traceability in regulated environments |
| **Import/export** | AOIs are exported to and imported from `.L5X` files | See the next section |

**Key Points**

- A **protected** AOI limits online debugging of its internals. Plan supportability before applying protection.
- Escrow protection keys per company policy so that maintenance is possible if the original author is unavailable.
- Whether a protected AOI can be modified, copied, or re-exported depends on the source key and software version.

### Export, Import, and Library Distribution

AOIs are distributed as **`.L5X`** files (an XML export format) or as part of a project export.

| Operation | Notes |
| --- | --- |
| **Export** | Right-click the AOI and export it to `.L5X`. Dependencies such as user-defined data types may be exported with it, depending on the option selected |
| **Import** | Import into another project. If an AOI of the same name exists, the tool presents conflict-resolution options |
| **Version conflicts** | Importing an AOI with a different interface over an existing one can change the data type of every instance tag. This changes the instance memory layout |
| **Source control** | The XML text can be placed in version control. Diffs are readable though verbose |
| **Libraries** | Many organizations maintain a controlled library of exported AOIs, UDTs, and sample rungs. Rockwell also provides library and code-management tooling whose capabilities depend on the product and version |

#### Import Considerations

1. Back up the project before importing.
2. Check for name collisions with existing AOIs and UDTs.
3. Review the import dialog's conflict resolution choices (overwrite, use existing, rename).
4. Verify the project after import and test affected instances.
5. Compare signatures to confirm the imported AOI matches the released version.

### Interface Stability and Online Changes

| Change | Typical effect |
| --- | --- |
| Edit logic only (no interface change) | Instances keep their data. May be possible online, depending on the version and protection |
| Add, remove, or retype a parameter or local tag | The instance data type changes. Instance values may be re-initialized, and online editing may be restricted |
| Change parameter order | Existing ST calls and positional wiring are affected |
| Change a default value | New instances use the new default. Existing instances generally keep their stored values |
| Change a Required flag | Existing rungs that no longer meet the requirement can produce verification errors |

[Inference] Because an interface change alters every instance's memory layout, treat it as a breaking change: stage it on a test controller, back up retained values, and plan a controlled download. Behavior varies by software and firmware version, so verify.

### Equivalents on Other Platforms

| Platform | Custom block construct | Instance mechanism | Notes |
| --- | --- | --- | --- |
| Rockwell Studio 5000 | **Add-On Instruction (AOI)** | Instance tag of the AOI data type | Hidden `EnableIn`/`EnableOut`; Prescan and EnableInFalse routines |
| CODESYS and TwinCAT 3 | **Function Block** (`FUNCTION_BLOCK`) | Variable declared as the FB type | Supports methods, interfaces, and inheritance in the third edition |
| Siemens TIA Portal | **Function Block (FB)** | **Instance data block**, multi-instance, or parameter instance | Library types and versioning in the project and global libraries |
| Schneider Control Expert | **Derived Function Block (DFB)** | DFB instance variable | Also Elementary Function Blocks (EFBs, native or C-based) |
| Schneider Machine Expert | `FUNCTION_BLOCK` | CODESYS-based | IEC style |
| Mitsubishi GX Works3 | **Function Block (FB)** | Label of the FB type | IEC style with label-based programming |
| Omron Sysmac Studio | **Function Block (FB)** | Instance variable | IEC style; libraries `.slr` |
| Legacy Rockwell (SLC, PLC-5) | None equivalent | Not applicable | Subroutines with shared data files only |

```mermaid
flowchart LR
    CONCEPT["Reusable stateful block"] --> AOI["Rockwell: Add-On Instruction"]
    CONCEPT --> FB["IEC 61131-3: Function Block"]
    CONCEPT --> SFB["Siemens: FB with instance DB"]
    CONCEPT --> DFB["Schneider: Derived Function Block"]
    AOI --> T1["Instance = tag of AOI type"]
    FB --> T2["Instance = variable of FB type"]
    SFB --> T3["Instance = instance DB or multi-instance"]
    DFB --> T4["Instance = variable of DFB type"]
```

#### Comparison of AOI and IEC Function Block

| Aspect | Rockwell AOI | IEC 61131-3 Function Block |
| --- | --- | --- |
| Interface directions | Input, Output, InOut | `VAR_INPUT`, `VAR_OUTPUT`, `VAR_IN_OUT` |
| Private data | Local tags | `VAR` (static) |
| Enable handling | Built-in `EnableIn`/`EnableOut` | Optional `EN`/`ENO` in graphical languages (implementation dependent) |
| Call syntax | Positional in ST; graphical wiring in LD/FBD | Formal calls with named parameters are supported and preferred |
| Instance creation | Create a tag of the AOI type | Declare a variable of the FB type |
| Special routines | Prescan, EnableInFalse | None defined by the standard (vendor initialization mechanisms vary) |
| Object orientation | Not available | Methods, inheritance, and interfaces in Edition 3 |
| Export format | `.L5X` | Vendor-specific, or PLCopen XML on some platforms |
| Portability | Within Logix | Better across IEC systems, but libraries remain vendor specific |

### Custom Blocks Beyond Function Blocks

Platforms offer other ways to create custom reusable elements.

| Construct | Description | Typical platform |
| --- | --- | --- |
| **User-defined data type (UDT)** | Reusable structure that groups related tags | Logix UDT, IEC `STRUCT`, Siemens PLC data type, Schneider DDT |
| **User-defined function** | Stateless calculation block | IEC `FUNCTION`, Siemens FC |
| **Custom instruction in a library (compiled)** | Block distributed without source | Protected AOI, compiled CODESYS library, Siemens know-how protected block |
| **Native or C-based block** | Block written in a lower-level language for performance or hardware access | Schneider EFB, vendor function libraries [Inference] availability and toolchain depend on the platform |
| **Faceplate or HMI object bundled with the block** | Operator-interface elements paired with the logic block | FactoryTalk View Global Objects, Siemens WinCC faceplates, CODESYS visualization frames |
| **Template or master copy** | Pre-built group of logic and tags copied into projects | Siemens master copies, Logix sample code |

A **control module** pattern pairs a logic block, a data type, and an HMI faceplate so that the same status structure drives both the program and the operator display.

### Design Patterns

#### Pattern 1: Command/Status Structure Interface

Use one structure for commands and one for status, rather than many scalar parameters.

```text
UDT_Cmd    : { Start BOOL, Stop BOOL, Reset BOOL, ManualMode BOOL }
UDT_Status : { Running BOOL, Faulted BOOL, Ready BOOL, State DINT, RunHours REAL }
```

The AOI takes `Cmd` as an Input (or InOut) and `Status` as an Output. Adding a member to a UDT changes the data type but not the parameter list, which reduces wiring changes, although instance memory still changes.

#### Pattern 2: Mode and Command Arbitration

The block accepts requests from several sources (auto sequence, operator, remote) and arbitrates them internally.

```pascal
(* Mode arbitration inside the block *)
IF Cmd.ManualMode THEN
    RunRequest := Cmd.OperatorStart AND NOT Cmd.OperatorStop;
ELSE
    RunRequest := AutoRequest;
END_IF;
```

#### Pattern 3: State Machine Inside the Block

```pascal
CASE State OF
    0: (* Stopped *)
        IF RunRequest AND Permissive AND NOT Fault THEN State := 1; END_IF;
    1: (* Starting *)
        IF FbRun THEN State := 2;
        ELSIF StartTimerDone THEN Fault := TRUE; State := 3; END_IF;
    2: (* Running *)
        IF NOT RunRequest OR NOT Permissive OR NOT FbRun THEN State := 0; END_IF;
    3: (* Faulted *)
        IF ResetEdge THEN Fault := FALSE; State := 0; END_IF;
END_CASE;
```

Expose the state as an output so that the HMI and the parent program can use it.

#### Pattern 4: Safe-State Handling

| Mechanism | Purpose |
| --- | --- |
| EnableInFalse routine (AOI) | Drive outputs to a defined state when the instruction is not enabled |
| Fail-safe default on enable and permissive inputs | An omitted or unwired input must not energize equipment |
| Prescan routine (AOI) | Reset sequence steps and latches on a mode change to Run |
| Explicit reset input | Return the instance to a known state without a restart |

#### Pattern 5: Parent-Child Composition

Complex equipment is built from nested blocks, for example a pump station block that contains pump, valve, and level-switch instances.

| Rule | Reason |
| --- | --- |
| Declare child instances as local tags of the parent | Parent instance owns child state |
| Call each child every scan | Child timers and edges stay valid |
| Respect the platform's nesting limits | Deep nesting may be restricted |
| Avoid circular references | A block cannot contain itself, directly or indirectly |

#### Pattern 6: Diagnostics Output

Provide an output code and a message index rather than strings, so the block stays small and the HMI can map the code to text.

| Code | Meaning |
| --- | --- |
| 0 | No error |
| 1 | Invalid parameter |
| 2 | Feedback timeout |
| 3 | Interlock active |
| 99 | Internal error |

### Limits and Restrictions

The following are typical restrictions. Exact limits vary by controller family and software version, so consult the documentation for the release in use.

| Topic | Typical consideration |
| --- | --- |
| **Recursion** | Not allowed |
| **Nesting depth** | Limited, so avoid deep chains |
| **Parameter count and size** | Limited number of parameters, and a limit on total instance size |
| **Data types** | Some types (for example certain structures or arrays as Input) are restricted or handled differently across versions |
| **Online editing** | Interface changes and protected AOIs may restrict online edits |
| **Direct addressing** | Physical I/O addressing inside the logic is not the convention. Pass signals as parameters |
| **Tag scope** | Logic accesses its own parameters and locals; access to controller-scope tags from inside the AOI is generally avoided for reuse, with version-specific rules |
| **Language support** | Which languages are allowed in AOI routines depends on version |
| **Instruction restrictions** | Some instructions cannot be used inside AOIs. Check the instruction reference |

### Worked Example: Motor AOI With Feedback Supervision

**Example**

A packaging line has three conveyor motors. Each needs a start request, a stop circuit, a permissive, run feedback supervision, a fault latch with reset, and a run-hours counter. One AOI named `AOI_Motor` provides the logic, and three instance tags provide independent state.

**Parameters**

| Name | Usage | Type | Required | Visible | Default | Description |
| --- | --- | --- | --- | --- | --- | --- |
| `CmdStart` | Input | BOOL | Yes | Yes | 0 | Start request, rising edge |
| `StopHealthy` | Input | BOOL | Yes | Yes | 0 | 1 while the stop circuit is intact |
| `Permissive` | Input | BOOL | No | Yes | 0 | Upstream interlock, fail-safe default |
| `FbRun` | Input | BOOL | Yes | Yes | 0 | Contactor run feedback |
| `FaultReset` | Input | BOOL | No | Yes | 0 | Reset request, rising edge |
| `FbTimeout_ms` | Input | DINT | No | No | 3000 | Allowed time without feedback |
| `RunCmd` | Output | BOOL |  | Yes | 0 | Command to the starter |
| `Running` | Output | BOOL |  | Yes | 0 | Commanded and confirmed |
| `Fault` | Output | BOOL |  | Yes | 0 | Latched feedback fault |
| `RunSecs` | Output | DINT |  | No | 0 | Accumulated confirmed run time, seconds |

**Local tags**

| Name | Type | Purpose |
| --- | --- | --- |
| `StartPrev` | BOOL | Previous scan state for start edge detection |
| `ResetPrev` | BOOL | Previous scan state for reset edge detection |
| `RunLatch` | BOOL | Seal-in run state |
| `Fb_TON` | TIMER | Feedback supervision timer |
| `Tick_TON` | TIMER | One-second tick for run-time accumulation |

**Logic routine (Structured Text)**

```pascal
(* Edge detection using stored previous states *)
StartEdge := CmdStart AND NOT StartPrev;
ResetEdge := FaultReset AND NOT ResetPrev;
StartPrev := CmdStart;
ResetPrev := FaultReset;

(* Fault reset *)
IF ResetEdge AND Fault THEN
    Fault := FALSE;
END_IF;

(* Seal-in run latch *)
IF NOT StopHealthy OR NOT Permissive OR Fault THEN
    RunLatch := FALSE;
ELSIF StartEdge THEN
    RunLatch := TRUE;
END_IF;

(* Feedback supervision: command present but no feedback *)
Fb_TON.PRE := FbTimeout_ms;
Fb_TON.TimerEnable := RunLatch AND NOT FbRun;
IF Fb_TON.DN THEN
    Fault    := TRUE;
    RunLatch := FALSE;
END_IF;

RunCmd  := RunLatch;
Running := RunLatch AND FbRun;

(* Run-time accumulation: one count per second while confirmed running *)
Tick_TON.PRE := 1000;
Tick_TON.TimerEnable := Running AND NOT Tick_TON.DN;
IF Tick_TON.DN THEN
    RunSecs := RunSecs + 1;
END_IF;
```

`StartEdge` and `ResetEdge` are additional local BOOL tags. Timer instruction syntax follows the Logix conventions for the software version in use, and the timer structures are updated by the timer instruction executing each scan. Because the timer pattern above is simplified for illustration, [Inference] verify the exact timer instruction calls and the self-resetting tick behavior against the Logix instruction reference before deployment.

**EnableInFalse routine**

```pascal
RunCmd  := FALSE;
Running := FALSE;
RunLatch := FALSE;
```

When the rung condition is false, the motor command drops to a safe state.

**Prescan routine**

```pascal
StartPrev := FALSE;
ResetPrev := FALSE;
RunLatch  := FALSE;
```

**Use in the program**

```text
Tag declarations:
  Mtr_Infeed : AOI_Motor
  Mtr_Belt   : AOI_Motor
  Mtr_Outfeed: AOI_Motor

Main routine rungs (conditions are always true so each instance executes every scan):
  AOI_Motor( Mtr_Belt,    PB_StartBelt,    Stop_Belt_OK,    TRUE,                 Fb_Belt,    PB_Reset )
  AOI_Motor( Mtr_Infeed,  PB_StartInfeed,  Stop_Infeed_OK,  Mtr_Belt.Running,     Fb_Infeed,  PB_Reset )
  AOI_Motor( Mtr_Outfeed, PB_StartOutfeed, Stop_Outfeed_OK, Mtr_Infeed.Running,   Fb_Outfeed, PB_Reset )

Output mapping:
  Q_Belt    := Mtr_Belt.RunCmd
  Q_Infeed  := Mtr_Infeed.RunCmd
  Q_Outfeed := Mtr_Outfeed.RunCmd
```

The belt is called first, so the infeed reads the belt's current-scan `Running` state, and the outfeed reads the infeed's current-scan state. Reversing the call order would introduce a one-scan lag.

The run-time conversion is:

$$H = \frac{RunSecs}{3600}$$

For example, `Mtr_Belt.RunSecs = 7200` gives $H = 2.0$ hours.

**Output**

Scripted sequence on a 20 ms task. Timeout events can lag by up to one scan.

| Time (s) | Event | `Mtr_Belt.RunCmd` | `Mtr_Belt.Running` | `Mtr_Infeed.RunCmd` | `Mtr_Outfeed.RunCmd` | Faults |
| --- | --- | --- | --- | --- | --- | --- |
| 0.0 | Stop circuits healthy, no commands | 0 | 0 | 0 | 0 | none |
| 1.0 | Infeed start pulse (belt not running) | 0 | 0 | 0 | 0 | none |
| 2.0 | Belt start pulse | 1 | 0 | 0 | 0 | none |
| 2.4 | Belt feedback arrives | 1 | 1 | 0 | 0 | none |
| 3.0 | Infeed start pulse | 1 | 1 | 1 | 0 | none |
| 3.3 | Infeed feedback arrives | 1 | 1 | 1 | 0 | none |
| 4.0 | Outfeed start pulse | 1 | 1 | 1 | 1 | none |
| 6.0 | Belt stop circuit opens | 0 | 0 | 0 | 0 | none |
| 10.0 | Belt stop circuit restored (healthy) | 0 | 0 | 0 | 0 | none |
| 11.0 | Belt start pulse, feedback never arrives | 1 | 0 | 0 | 0 | none |
| about 14.0 | Belt feedback timeout (3 s default) expires | 0 | 0 | 0 | 0 | Belt fault |
| 16.0 | Reset pulse | 0 | 0 | 0 | 0 | none |

At 6.0 s the belt stop circuit opens, so the belt's `Running` drops in that scan. Because the infeed and outfeed blocks are called after the belt and use the upstream `Running` output as a permissive, the infeed drops in the same scan, and the outfeed drops in the same scan because the infeed's `Running` has just been cleared. The three instances keep separate timers, latches, and run-hour counts, so the belt's feedback fault at about 14.0 s does not alter the state of the other two motors.

### Testing and Commissioning

| Test | Method |
| --- | --- |
| **Single-instance functional test** | Drive inputs through scripted scans and compare outputs and local state to expected values |
| **Multi-instance independence** | Run two or more instances with different inputs at the same time and confirm that outputs do not interact |
| **Disabled-instruction behavior** | Disable the call (rung false) and confirm that outputs match the EnableInFalse design |
| **Prescan and mode change** | Switch between Program and Run mode and confirm initialization |
| **Restart behavior** | Check which values persist after a power cycle or download |
| **Boundary values** | Zero, negative, and maximum values on numeric inputs |
| **Interface change regression** | After a definition change, check every instance and every call site, especially ST calls |
| **Scan-time measurement** | Record the execution time per instance and multiply by the instance count |
| **Signature check** | Confirm the deployed AOI signature matches the released version |
| **HMI integration** | Verify that faceplate tags map to the correct members and External Access settings |

### Documentation Practices

| Item | Content |
| --- | --- |
| **Description fields** | Fill in the AOI description and every parameter description, because they appear as tooltips |
| **Revision note** | State what changed and its compatibility impact |
| **Parameter table** | Name, usage, type, default, range, units, and behavior |
| **Call requirements** | For example "call every scan, unconditionally; one instance per motor" |
| **Restart behavior** | What Prescan does and which values persist |
| **Examples** | A tested ladder and ST example |
| **Known limitations** | Supported firmware, instruction restrictions, and instance memory size |

### Common Pitfalls

| Pitfall | Consequence | Remedy |
| --- | --- | --- |
| Driving the command through the rung condition | Logic stops running when the rung is false; timers freeze and outputs hold | Keep the rung unconditionally true and use an enable input parameter |
| One instance called from two places | State, timers, and edges are corrupted | One instance tag per device |
| Reordering parameters after release | Existing ST calls shift arguments silently | Append new parameters at the end and version the AOI |
| Importing an AOI with a changed interface over an existing one | Instance data type changes; values may be re-initialized | Stage and test, back up retained data, use signatures to confirm |
| Shared storage bit for a one-shot | Instances interfere with each other's edge detection | Use local tags for all one-shot and timer storage |
| Accessing controller-scope tags directly from inside the AOI | Hidden dependency; block is not reusable | Pass values through parameters |
| Large structures as Input parameters | Extra copy time and instance memory | Pass as InOut |
| Unsafe defaults on permissive or enable inputs | Equipment may start unexpectedly | Use fail-safe defaults |
| Missing EnableInFalse logic | Outputs hold their last values when the instruction is disabled | Implement EnableInFalse or avoid disabling the instruction |
| Protecting an AOI without escrowing the source key | Cannot modify or debug later | Store keys under a documented process |
| Deep nesting of AOIs | Hits platform limits and complicates debugging | Keep call trees shallow |
| Assuming recursion is available | Not supported | Use iteration with a bounded loop |
| Assuming an AOI is portable to another vendor | Rework needed on migration | Isolate portable logic and document platform-specific parts |
| Out-of-range array index in an instance array | Fault or memory corruption | Validate indices before use |
| Ignoring scan-time cost of many instances | Task overrun | Measure the per-instance time and budget it |

### Design Guidelines

- **One instance per device**, and one call per instance per scan.
- **Keep the rung condition true** and gate behavior with an explicit enable parameter.
- **Keep all persistent data local** to the block, including timers and edge-detection bits.
- **Use fail-safe defaults** and implement the disabled-state and initialization routines deliberately.
- **Prefer structures** for related commands and statuses, and pass large data as InOut.
- **Design the interface first**, then implement, and treat the interface as a public contract.
- **Version every release** with a revision, a revision note, and a signature, and treat interface changes as breaking.
- **Avoid hidden dependencies** on controller-scope tags and global state.
- **Provide a diagnostics code** and a state output so the HMI and the parent program can react.
- **Test multi-instance behavior** and restart behavior before release.
- **Control distribution** through a managed library, and record which revision is deployed on each machine.
- **Plan for support**: document protection keys, supported firmware, and ownership.

### Conclusion

Add-On Instructions are Rockwell's mechanism for building reusable, encapsulated custom blocks, and they correspond to Function Blocks in IEC 61131-3 systems, to Function Blocks with instance data blocks in Siemens TIA Portal, and to Derived Function Blocks in Schneider Control Expert. Each packages logic, a parameter interface, and private per-instance data, so that the same algorithm can serve many devices without interference. Effective use depends on understanding the execution model (what runs when the instruction is enabled, disabled, or prescanned), keeping persistent data local, calling each instance every scan, choosing fail-safe defaults, and managing the interface as a versioned contract, because changes to parameters or local tags alter instance memory and can break existing calls. Distribution through exported and signed files or a library, together with documentation, testing, and a named owner, turns a custom block into a dependable shared asset. Syntax, limits, and online-editing behavior vary by controller family and software version, so confirm them in the documentation for the target platform.

**Related Topics**

- Programs, Functions, and Function Blocks (IEC 61131-3 POU types)
- Instance Data and Reentrancy
- Input, Output, and In Out Parameters
- Reusable Libraries
- User-Defined Data Types (UDTs) and Structures
- Prescan, First-Scan, and Startup Logic
- Siemens FB, Instance Data Blocks, and Library Types
- Schneider Derived Function Blocks and Elementary Function Blocks
- CODESYS and TwinCAT Function Block Methods, Interfaces, and Inheritance
- Faceplates, Global Objects, and HMI Integration with Custom Blocks
- L5X Export, Import, and Source Control of Logix Projects
- Unit Testing and Simulation of Reusable Blocks