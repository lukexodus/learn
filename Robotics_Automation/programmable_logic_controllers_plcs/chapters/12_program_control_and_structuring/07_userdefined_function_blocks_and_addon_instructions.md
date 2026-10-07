## User-Defined Function Blocks and Add-On Instructions


A **user-defined function block (UDFB)** is a reusable program unit that a programmer creates to package logic, an interface of inputs and outputs, and private internal memory into a single named instruction. Every use of the block is an **instance** with its own data, so one definition can control many devices while each retains independent state. In IEC 61131-3 this construct is the `FUNCTION_BLOCK`. Vendors implement the same idea under different names and with different features: Rockwell Logix calls it an **Add-On Instruction (AOI)**, Siemens uses **function blocks (FB)** with instance data blocks, Schneider Electric uses **derived function blocks (DFB)** or user-defined function blocks (UDFB), CODESYS-based systems use standard IEC function blocks, and Mitsubishi uses user-defined function blocks (labels-based FBs). Typical uses include motor, valve, and drive control, PID wrappers, alarm handlers, sequence templates, communications handlers, and data utilities.

Terminology, feature sets, execution models, source protection, online-edit rules, and limits vary by manufacturer, platform, and firmware version. Always verify against the documentation for the specific controller and engineering software in use. Reusable blocks improve consistency but do not replace hardwired safety circuits or certified safety-rated logic.

### Concept Overview

```mermaid
flowchart TD
    A[User-Defined Function Blocks / AOIs] --> B[Definition]
    A --> C[Interface]
    A --> D[Instances]
    A --> E[Logic and Execution]
    A --> F[Lifecycle]
    B --> B1[Name, description, revision]
    B --> B2[Language: LD / FBD / ST / SFC]
    C --> C1[Input parameters]
    C --> C2[Output parameters]
    C --> C3[In/Out parameters by reference]
    C --> C4[Local / static / temporary data]
    D --> D1[One instance per device]
    D --> D2[Independent private data]
    E --> E1[Prescan / EnableIn / EnableOut]
    E --> E2[Scan-time execution]
    F --> F1[Versioning and signatures]
    F --> F2[Source protection]
    F --> F3[Export / import and libraries]
```

| Term | Meaning |
| --- | --- |
| Definition | The single shared description of the block: interface, logic, and metadata |
| Instance | One use of the block in a program, with its own private data |
| Interface | The parameters visible to the caller |
| Local (static) data | Private memory that persists between calls |
| Temporary data | Scratch memory valid only during one execution |
| Encapsulation | Hiding internal logic and data behind the interface |
| Revision | Version identifier of the block definition |

### Comparison of Reusable Unit Types

| Unit | Persistent memory | Parameters | Typical use |
| --- | --- | --- | --- |
| Subroutine / routine | No (uses program or global tags) | Limited or none | Splitting a program into sections |
| Function (FC / `FUNCTION`) | No | Yes; returns a value | Stateless calculations |
| Function block (FB / UDFB / DFB) | Yes, per instance | Yes | Devices and algorithms with state |
| Add-On Instruction (Logix) | Yes, per instance | Yes | Rockwell packaged function block behaving like a native instruction |
| User-defined type (UDT / `STRUCT`) | Data only | Not applicable | Grouping related data |

**Key Points**

- Use a function when the result depends only on the inputs. Use a function block or AOI whenever the logic needs timers, counters, edge memory, latches, or a state machine.
- A block that must remember something between scans (for example, a debounce timer) cannot be a stateless function.

### Interface Design

The interface is the contract between the block and its callers.

| Parameter class | Direction | Description | Notes |
| --- | --- | --- | --- |
| Input | Caller to block | Commands, feedback, enables, setpoints | Read-only inside the block on most platforms |
| Output | Block to caller | Commands and status | Written inside the block |
| In/Out (InOut) | Both, by reference | Large structures or arrays modified in place | Caller must supply a writable variable, not a constant |
| Local / static | Internal | Private state retained between scans | Not visible to the caller (on some platforms it can be made visible for debugging) |
| Temporary | Internal | Scratch data | Value undefined at the start of each execution unless initialized |
| Constant | Internal | Fixed values | Compile-time values |

**Key Points**

- On Rockwell AOIs, parameters have usage attributes: **Input**, **Output**, and **InOut**, and each can be marked **Required** and/or **Visible** on the instruction faceplate. Local tags can also be defined. [Unverified] The exact set of attributes and limits depends on the software version.
- In IEC ST, named parameter assignment uses `:=` for inputs and `=>` for outputs, which reduces argument-order errors.
- Group related values into user-defined types (command, status, configuration) rather than long parameter lists.
- Document each parameter's data type, units, valid range, and default value.

### Anatomy of a Function Block (IEC 61131-3)



```
FUNCTION_BLOCK FB_Valve
VAR_INPUT
    Enable    : BOOL;
    OpenCmd   : BOOL;
    FbOpen    : BOOL;        (* open limit switch *)
    FbClosed  : BOOL;        (* closed limit switch *)
    TravelTime: TIME := T#5s;
END_VAR
VAR_OUTPUT
    OutOpen   : BOOL;        (* solenoid command *)
    Fault     : BOOL;
END_VAR
VAR
    travelTmr : TON;         (* static: retained between calls *)
    faultLat  : BOOL;
END_VAR
VAR_TEMP
    wantOpen  : BOOL;        (* temporary: exists during one call *)
END_VAR

wantOpen := Enable AND OpenCmd AND NOT faultLat;
OutOpen  := wantOpen;

travelTmr(IN := OutOpen AND NOT FbOpen, PT := TravelTime);

IF travelTmr.Q OR (FbOpen AND FbClosed) THEN
    faultLat := TRUE;
END_IF;

IF NOT Enable THEN
    faultLat := FALSE;       (* documented reset behavior *)
END_IF;

Fault := faultLat;
END_FUNCTION_BLOCK
```

**Instantiation and call**



```
VAR
    V1 : FB_Valve;
    V2 : FB_Valve;
END_VAR

V1(Enable := TRUE, OpenCmd := V1_Cmd, FbOpen := V1_LS_Open,
   FbClosed := V1_LS_Closed, TravelTime := T#4s);
V2(Enable := TRUE, OpenCmd := V2_Cmd, FbOpen := V2_LS_Open,
   FbClosed := V2_LS_Closed);

V1_Out := V1.OutOpen;
V2_Out := V2.OutOpen;
```

`V1` and `V2` share the same code but keep independent `travelTmr` and `faultLat` data.

### Add-On Instructions in Rockwell Logix

An AOI is defined in Studio 5000 Logix Designer and used like a native instruction in ladder logic, function block diagram, or structured text.

| AOI element | Description |
| --- | --- |
| Name and description | Instruction name, description, and help text |
| Revision and revision note | Version identifier, edit date, and change note |
| Parameters | Input, Output, and InOut parameters with data types |
| Local tags | Private data retained between scans (per instance) |
| Logic routine | Main logic in ladder, FBD, ST, or sequential function chart (language support depends on version) |
| Prescan routine | Optional logic executed during transition to run mode |
| EnableInFalse routine | Optional logic executed when the rung condition is false |
| Postscan routine | Optional logic executed after a program-to-test transition (version dependent) |
| Signature | Checksum used to verify the definition has not changed |
| Source protection | Optional locking of internal logic from viewing or editing |

**EnableIn and EnableOut**

Every AOI has implicit `EnableIn` and `EnableOut` parameters. When the rung or call condition is true, `EnableIn` is true, and the main logic routine executes. When it is false, the main logic does not execute, and the optional `EnableInFalse` routine runs instead. This makes defined behavior on a false rung explicit rather than leaving outputs frozen.

**Example (Ladder call of a motor AOI, textual representation)**



```
Rung 0:  Auto_Enable ------[ AOI_Motor  Motor1_Data
                                        Cmd      : Motor1_Cmd
                                        Permit   : Motor1_Permit
                                        FbRun    : Motor1_FbRun
                                        OutRun   : Motor1_OutRun ]
```

**Key Points**

- Each usage of the AOI in a program requires a tag of the AOI's data type, which stores the instance's parameters and local tags.
- Use the `EnableInFalse` routine to place outputs in a defined safe state when the instruction is not being executed.
- Prescan logic initializes internal state when the controller changes to run mode. [Unverified] Whether prescan runs, and when, depends on firmware and mode-change type.
- AOI definitions can be exported to files and imported into other projects, but importing changes to an existing definition may affect every instance. [Unverified] Behavior on import, and whether online replacement is permitted, varies by version.

### Platform Comparison

| Platform | Construct | Instance data | Notes |
| --- | --- | --- | --- |
| IEC 61131-3 / CODESYS | `FUNCTION_BLOCK` | Instance declared as a variable of the block type | Supports methods, properties, and inheritance in object-oriented extensions on some systems |
| Rockwell Logix | Add-On Instruction (AOI) | Instance is a tag of the AOI data type | Used as a native-style instruction; includes prescan and EnableInFalse routines |
| Siemens TIA Portal | Function block (FB) | Instance data block or multi-instance inside another FB | Interface sections: Input, Output, InOut, Static, Temp, Constant |
| Schneider Electric (EcoStruxure Control Expert / Machine Expert) | DFB / UDFB, or IEC function block | Instance variable | DFB support depends on the software family |
| Mitsubishi (GX Works3) | User-defined function block | Instance label | Defined in the project library |
| Omron (Sysmac Studio) | Function block | Instance variable | Supports IEC languages and libraries |

[Unverified] The table gives representative terms. Confirm names, limits, and features in the current vendor documentation.

### Instances, Multi-Instances, and Arrays

#### Single Instances

Each instance needs its own memory, so two devices must never share one instance.

#### Arrays of Instances

Where the platform supports it, an array of instances processes many identical devices with one loop.



```
VAR
    Motor : ARRAY[1..8] OF FB_Motor;
END_VAR

FOR i := 1 TO 8 DO
    Motor[i](Cmd := MotorCmd[i], Cfg := MotorCfg[i],
             Permit := MotorPermit[i], FbRun := MotorFb[i]);
    MotorOut[i] := Motor[i].OutRun;
END_FOR;
```

[Unverified] Support for arrays of function block instances, and whether they can be called inside a `FOR` loop, depends on the platform. Some platforms (including Logix AOIs in ladder) require each instance to be called explicitly, although ST loops over an array of AOI tags are permitted in current versions.

#### Nested and Multi-Instance Blocks

A function block can contain instances of other function blocks, forming a hierarchy.

```mermaid
flowchart TD
    FBC[FB_Conveyor] --> M[FB_Motor instance]
    FBC --> S1[FB_Sensor instance: entry]
    FBC --> S2[FB_Sensor instance: exit]
    FBC --> J[FB_JamDetect instance]
    M --> T[TON instance]
    J --> T2[TON instance]
```

**Key Points**

- Nested instances keep all data for a composite device inside one instance, which simplifies reuse and avoids separate data blocks (on Siemens, this is the multi-instance mechanism).
- Platforms limit nesting depth and total AOI or FB counts. [Unverified] Confirm limits in the documentation.
- Recursion (a block containing an instance of itself, directly or indirectly) is generally not permitted.

### Execution Model and Scan Behavior

```mermaid
flowchart TD
    C[Caller reaches the block call] --> E{Call condition true?}
    E -- Yes --> P[Copy inputs to instance data]
    P --> L[Execute block logic]
    L --> O[Copy outputs from instance data]
    O --> N[Continue caller logic]
    E -- No --> F{Alternate routine defined?}
    F -- Yes --> FR[Run EnableInFalse-style logic]
    F -- No --> FZ[Block not executed; outputs and state remain as last scanned]
    FR --> N
    FZ --> N
```

**Key Points**

- A block that is not executed does not update its outputs, timers, or internal state. Outputs and instance data keep their last values, and timers in the block do not advance (behavior varies by instruction type and platform).
- To avoid frozen outputs, call safety-relevant and output-writing blocks unconditionally and use an `Enable` input to drive outputs to a safe state.
- Instance data persists between scans, so static variables retain values until changed, initialized, or reset by the download or restart behavior.
- Inputs are read when the block executes; the block sees the value at that time, not a snapshot from the start of the scan.
- Execution time adds to the scan time of the calling task. The total for $N$ instances is approximately:

$$T_{block,total} \approx N \cdot T_{instance}$$

[Unverified] Actual per-instance time depends on the CPU, the language used, and firmware; measure on the target controller.

### Initialization, Restart, and Retention

| Topic | Guidance |
| --- | --- |
| Initial values | Declare default values for static variables and configuration inputs |
| First scan / startup | Use the platform's first-scan bit, prescan routine, or an explicit initialization flag to set a known state |
| Retentive data | Decide which static variables (counters, accumulated values, faults) survive power loss; mark them retentive where required |
| Cold vs. warm restart | Define whether state is initialized or preserved and whether an operator confirmation is needed |
| Download effects | Changing an interface can reinitialize instance data on some platforms |

**Example (Initialization flag)**



```
VAR
    initDone : BOOL := FALSE;
END_VAR

IF NOT initDone THEN
    latchRun := FALSE;
    faultLat := FALSE;
    initDone := TRUE;
END_IF;
```

### Design Guidelines

#### Single Responsibility and Scope

A block should do one clearly defined job. If describing it requires unrelated tasks joined by "and," split it into separate blocks.

#### No Hidden Dependencies

- Do not reference global tags or hardware addresses inside the block; pass everything through the interface.
- Keep physical I/O mapping in a separate input/output layer.
- Avoid reading system-specific data (for example, controller status bits) inside a generic block unless it is an explicit parameter.

#### Defined Behavior in All Conditions

| Condition | Recommended behavior |
| --- | --- |
| Not enabled | Outputs go to a documented safe state; internal state resets as documented |
| Invalid configuration | Set a configuration fault, hold outputs safe |
| Fault | Latch until acknowledged (or as specified) |
| First scan / restart | Initialize explicitly |
| Out-of-range input | Clamp or flag; guard against division by zero and index overflow |

#### Command, Status, and Configuration Structures

**Example**



```
TYPE UDT_MotorCmd :
STRUCT
    Start   : BOOL;
    Stop    : BOOL;
    Reset   : BOOL;
    Manual  : BOOL;
END_STRUCT
END_TYPE

TYPE UDT_MotorSts :
STRUCT
    Running : BOOL;
    Faulted : BOOL;
    Ready   : BOOL;
    State   : INT;
END_STRUCT
END_TYPE

TYPE UDT_MotorCfg :
STRUCT
    StartDelay      : TIME;
    FeedbackTimeout : TIME;
    HasFeedback     : BOOL;
END_STRUCT
END_TYPE
```

Using consistent structures across all equipment types allows uniform HMI faceplates and diagnostics.

#### Output Ownership

Each output of a block instance should be written from one place. When commands arrive from several sources (auto, manual, maintenance), place the arbitration inside the block so that the block decides priority.



```
IF Cmd.Maintenance THEN
    runReq := Cmd.MaintRun;
ELSIF Cmd.Manual THEN
    runReq := Cmd.ManualRun;
ELSIF Cmd.Auto THEN
    runReq := Cmd.AutoRun;
ELSE
    runReq := FALSE;
END_IF;
```

### Complete Example: Reusable Motor Block



```
FUNCTION_BLOCK FB_Motor
VAR_INPUT
    Enable   : BOOL;
    Cmd      : UDT_MotorCmd;
    Cfg      : UDT_MotorCfg;
    Permit   : BOOL;         (* interlocks: TRUE = allowed to run *)
    FbRun    : BOOL;         (* running feedback *)
END_VAR
VAR_OUTPUT
    Sts      : UDT_MotorSts;
    OutRun   : BOOL;
END_VAR
VAR
    fbTmr    : TON;
    latchRun : BOOL;
    faultLat : BOOL;
    rstPrev  : BOOL;
END_VAR

(* Disabled: safe state *)
IF NOT Enable THEN
    latchRun := FALSE;
    OutRun   := FALSE;
    faultLat := FALSE;
    fbTmr(IN := FALSE, PT := Cfg.FeedbackTimeout);
    Sts.Running := FALSE;
    Sts.Faulted := FALSE;
    Sts.Ready   := FALSE;
    RETURN;
END_IF;

(* Fault reset on rising edge *)
IF Cmd.Reset AND NOT rstPrev AND NOT fbTmr.Q THEN
    faultLat := FALSE;
END_IF;
rstPrev := Cmd.Reset;

(* Stop and interlock priority over start *)
IF Cmd.Stop OR NOT Permit OR faultLat THEN
    latchRun := FALSE;
ELSIF Cmd.Start THEN
    latchRun := TRUE;
END_IF;

OutRun := latchRun;

(* Feedback supervision *)
fbTmr(IN := Cfg.HasFeedback AND OutRun AND NOT FbRun, PT := Cfg.FeedbackTimeout);
IF fbTmr.Q THEN
    faultLat := TRUE;
    latchRun := FALSE;
    OutRun   := FALSE;
END_IF;

Sts.Running := FbRun;
Sts.Faulted := faultLat;
Sts.Ready   := Permit AND NOT faultLat;
END_FUNCTION_BLOCK
```

**Output (Trace)**



```
Enable=TRUE, Permit=TRUE, Start pulse, FbRun follows -> OutRun=TRUE, Sts.Running=TRUE
Start and Stop together                              -> OutRun=FALSE (stop priority)
Permit drops while running                           -> OutRun=FALSE
OutRun=TRUE, FbRun never TRUE, timeout elapses       -> Faulted=TRUE, OutRun=FALSE
Enable=FALSE                                         -> all outputs FALSE, fault cleared
```

**Key Points**

- The early `RETURN` in the disabled branch leaves all outputs defined. `RETURN` support inside function blocks is standard in ST, but check the platform.
- Stop, interlock, and fault have priority over start.
- A separate output layer, not this block, maps `OutRun` to the physical address.

### Versioning and Change Management

| Element | Practice |
| --- | --- |
| Revision number | Increment with each released change; a common scheme is `Major.Minor.Patch` |
| Revision note | Record what changed and why |
| Signature / checksum | Use where the platform provides it to detect unauthorized edits |
| Change log | Maintained with the library, listing affected projects |
| Release testing | Unit tests plus regression tests on all supported configurations |
| Deprecation | Keep an older version available and document the migration path |

| Change | Suggested increment |
| --- | --- |
| Interface change that breaks callers | Major |
| New optional feature with backward-compatible defaults | Minor |
| Bug fix with no interface change | Patch |

**Key Points**

- Editing the definition of an AOI or function block changes the behavior of **every** instance in the project, so test all uses after a change.
- Adding, removing, or reordering parameters can change instance data layout and may require recompilation of callers or reinitialize instance data. [Unverified] Confirm platform behavior for online edits and interface changes.
- Avoid copying a block and editing the copy per project; add a configuration option to the shared block or wrap it.

### Source Protection and Intellectual Property

| Feature | Purpose |
| --- | --- |
| Source protection / know-how protection | Prevents viewing or editing internal logic while allowing use |
| Password or license protection | Restricts editing to authorized users |
| Signature | Verifies that the block has not changed since release |
| Export / import files | Transfers definitions between projects and teams |

**Key Points**

- Protection is useful for commercial libraries and OEM know-how, but it can hinder troubleshooting. Maintain a secure copy of unprotected source and its passwords under a documented process.
- [Unverified] The strength of protection and the licensing options differ by vendor and version.

### Libraries and Reuse

| Practice | Description |
| --- | --- |
| Central library | One controlled repository for released blocks, types, and documentation |
| Standard set | Motor, valve, analog input, PID wrapper, alarm, scaling, communications |
| Templates | Project skeletons with standard tasks, folders, and I/O mapping layers |
| Wrapper pattern | A project-specific block wraps a library block to add behavior without editing it |
| Documentation | Interface table, behavior description, limitations, and example usage with each block |
| Dependency tracking | Record which project uses which version |

**Example (Wrapper)**



```
FUNCTION_BLOCK FB_PumpStation
VAR_INPUT
    Cmd    : UDT_MotorCmd;
    LowLvl : BOOL;
END_VAR
VAR_OUTPUT
    Sts    : UDT_MotorSts;
    OutRun : BOOL;
END_VAR
VAR
    Pump   : FB_Motor;
END_VAR

Pump(Enable := TRUE, Cmd := Cmd, Cfg := Cfg_Pump,
     Permit := NOT LowLvl, FbRun := Fb_Pump);
Sts    := Pump.Sts;
OutRun := Pump.OutRun;
END_FUNCTION_BLOCK
```

The station block adds a low-level permissive without modifying `FB_Motor`.

### Testing User-Defined Blocks

| Test level | Method |
| --- | --- |
| Unit test | A test routine drives the inputs and checks outputs against expected values |
| Boundary test | Minimum, maximum, and just-outside-range values |
| State test | All states and transitions, including illegal ones |
| Fault injection | Lost feedback, lost enable, invalid configuration |
| Multi-instance test | Several instances at once to confirm data independence |
| Restart test | Power cycle and mode changes with retained and non-retained data |
| Regression test | Re-run stored cases after each change |
| Integration test | The block within a representative machine context |

**Example (Test cases for FB_Valve)**

| Case | Inputs | Expected result |
| --- | --- | --- |
| Normal open | `Enable`, `OpenCmd`, `FbOpen` true within `TravelTime` | `OutOpen` true, no fault |
| Travel timeout | `OutOpen` true, `FbOpen` never true | `Fault` true after `TravelTime` |
| Both limits | `FbOpen` and `FbClosed` true together | `Fault` true |
| Disable | `Enable` false | `OutOpen` false, fault cleared |
| Two instances | Command `V1` only | `V2` outputs unchanged |

**Key Points**

- Keep test cases and expected results with the library so that they can be repeated.
- Use simulation or emulation where available; confirm timing behavior on real hardware. [Unverified] Simulator fidelity varies.

### Interaction with Tasks

- If two tasks call the same instance, a higher-priority task can preempt the lower one mid-execution and corrupt the instance data. Give each task its own instance, or serialize access. [Inference] Guarantees depend on the platform's scheduler and memory model.
- Exchange data between tasks through defined interfaces, single-writer ownership, or platform-provided synchronization.
- Blocks with no static data and no global writes are generally the safest to call from several tasks, subject to reentrancy rules. [Unverified]
- Place a block in a task whose period suits it, especially blocks that assume a constant sample time (for example, PID wrappers, filters, and rate-of-change calculations).

### Performance and Memory

- Each instance consumes data memory:

$$M_{total} \approx N_{instances} \cdot S_{instance}$$

where $S_{instance}$ is the size of the instance's static data (parameters plus local tags).

- Code is shared across instances, but each call adds execution time.
- Avoid copying large arrays or strings by value; use InOut (by reference) parameters where supported.
- Limit heavy loops and string processing inside blocks executed every scan. Use time-slicing with an index and a state variable.
- Some platforms allow AOIs or blocks to be compiled in a way that affects speed. [Unverified] Performance relative to inline code depends on the CPU and version; measure if scan time is critical.

### Common Anti-Patterns

| Anti-pattern | Problem | Better approach |
| --- | --- | --- |
| Block reads or writes global tags directly | Hidden dependencies; not portable | Pass data through the interface |
| Hard-coded addresses inside the block | Hardware change requires edits to logic | Use a mapping layer |
| Copy, paste, and edit per device | Fixes do not propagate | One block, many instances |
| Very long parameter lists | Error prone | Group into user-defined types |
| "Do everything" block | Hard to test and reuse | Split by responsibility |
| Timer or latch inside a stateless function | Never counts or holds state | Use a function block |
| Undefined behavior when disabled | Outputs frozen ON | Enable input and safe-state logic |
| Shared instance across tasks | Data corruption | One instance per task |
| Interface changed without versioning | Callers break | Version numbering, migration notes |
| Uncontrolled edits to library blocks | Projects diverge | Released, protected library |
| Magic numbers inside logic | Unclear and hard to adapt | Configuration parameters and constants |

### Common Errors and Troubleshooting

| Symptom | Likely Cause | Remedy |
| --- | --- | --- |
| Two instances affect each other | Block uses global or shared data | Move all data into interface or instance data |
| Output remains ON when the block stops executing | Block not called or `EnableIn` false with no false-routine logic | Call unconditionally; add safe-state logic |
| Timer in the block never times out | Timer in a function, or block not executed each scan | Use a function block and execute it every scan |
| Verification error after editing definition | Interface mismatch with existing callers | Update the call parameters and recompile |
| Instance values reset after a change | Interface or data layout modified | Plan interface changes; use a controlled download |
| Cannot edit block logic | Source protection enabled | Use the authorized unprotected source |
| Block behaves differently in another project | Hidden assumption about scaling, task rate, or tags | Document assumptions and parameterize |
| Unexpected behavior at startup | Missing initialization or prescan logic | Add explicit initialization |
| Scan time increases after adding instances | Many heavy instances in one task | Measure; optimize or distribute across tasks |
| HMI faceplate shows wrong data | Inconsistent structure versions across blocks | Standardize and version user-defined types |
| Import overwrites existing definition | Same block name, different revision | Check revision and signature before import |

### Best Practices

- Give each block a single, clearly stated responsibility.
- Define a stable interface with meaningful names, documented units, ranges, and defaults.
- Keep blocks independent of project-specific tags and hardware addresses.
- Use function blocks or AOIs for anything with memory, and functions for stateless calculations.
- Group related data in command, status, and configuration structures.
- Include an enable input and a defined safe state; call blocks unconditionally when outputs must be controlled.
- Initialize state explicitly and decide which data is retentive.
- Handle multiple command sources inside the block using a fixed priority.
- Use wrappers or configuration options instead of editing copies of library blocks.
- Version every release, keep a change log, and regression-test all users before deploying a change.
- Test each block in isolation, with boundary, fault, restart, and multi-instance cases.
- Document purpose, interface, behavior, limitations, and examples.
- Give each task its own instances and protect shared data.
- Keep safety functions independent of general application blocks, using certified safety logic and hardwired circuits as required by the risk assessment.

**Conclusion**

User-defined function blocks and Add-On Instructions package logic, an interface, and private state into a reusable instruction that is instantiated once per device. Their value lies in writing and testing behavior once, applying it uniformly, and localizing change through a single definition. Reliable use depends on a clear single-purpose interface, defined behavior when disabled, faulted, or restarted, careful treatment of instance data and execution conditions, disciplined versioning, and thorough testing of every instance and configuration. Because feature sets, terminology, protection options, and online-change rules differ across vendors, engineers should confirm platform-specific capabilities and keep safety-related functions independent of general application libraries.

**Related Topics**

- Modular and reusable code design
- Structured programming principles for PLC applications
- Program organization: main routines, subroutines, and tasks
- User-defined data types and structured tags
- IEC 61131-3 function blocks, methods, and object-oriented extensions
- Library management and version control for PLC software
- HMI faceplates and standardized device interfaces
- State machine templates and sequencing blocks
- Simulation, unit testing, and regression testing of PLC libraries
- Functional safety and safety-rated function blocks