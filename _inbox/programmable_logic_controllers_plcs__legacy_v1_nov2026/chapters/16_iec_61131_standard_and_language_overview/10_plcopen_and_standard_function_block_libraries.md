## PLCopen and Standard Function Block Libraries


### Purpose and Scope

Reusable function blocks (FBs) are central to IEC 61131-3 programming. A **function block** is a Program Organization Unit (POU) that bundles input and output parameters with internal state, so each declared **instance** remembers its own data between calls. Timers, counters, and edge detectors are classic examples.

Two kinds of libraries build on this concept:

1. **The standard function block library** defined in IEC 61131-3 itself. It contains a small, portable set of blocks (bistables, edge detectors, counters, timers) plus the standard functions.
2. **PLCopen libraries and specifications.** PLCopen is an independent association that publishes vendor-neutral specifications for function blocks, safety, XML exchange, and coding practice. PLCopen was founded in 1992 as an independent worldwide association of industrial suppliers and users. Its contributions include a motion control library, safety specifications, an XML specification, and reusability and conformity levels. [automation](https://www.automation.com/en-us/articles/2008-1/plcopen-releases-motion-control-part-3)[plcopen](https://www.plcopen.org/sites/default/files/downloads/explanation_combined_technologies_of_plcopen_and_opc_foundation.pdf)

This reference covers:

- The standard function blocks and their precise semantics
- The PLCopen organization and its technical work areas
- The PLCopen Motion Control library, including state machine, command semantics, and examples
- PLCopen Safety function blocks, PLCopen XML, and the OPC UA connection
- Designing, evaluating, and maintaining user-derived libraries
- Vendor differences, pitfalls, and a selection checklist

### Standard Function Block Library of IEC 61131-3

#### Categories

| Category | Blocks | Role |
| --- | --- | --- |
| Bistable | `SR` (set dominant), `RS` (reset dominant) | Latching memory elements |
| Edge detection | `R_TRIG`, `F_TRIG` | Produce a one-scan pulse on a rising or falling edge |
| Counters | `CTU`, `CTD`, `CTUD` | Count up, down, or both |
| Timers | `TP`, `TON`, `TOF` | Pulse, on-delay, off-delay |

The third edition added **typed variants** of counters and timers for specific data types (for example, versions that use `DINT`, `LINT`, or `LTIME`). Availability and naming of these variants vary by platform and edition. Standard **functions**, which are stateless and return a value, form a companion library: conversion, numeric, arithmetic, selection, comparison, bit-string, and string functions.

#### Semantics

**Bistables**

The two bistables differ only in which input wins when both are active.

$$SR:\quad Q1 = S1 \lor \left(\lnot R \land Q1\right)$$



$$RS:\quad Q1 = \lnot R1 \land \left(S \lor Q1\right)$$

With `S1` and `R` both TRUE, `SR` outputs TRUE (set dominant). With `S` and `R1` both TRUE, `RS` outputs FALSE (reset dominant). Choose the one that gives the safer outcome for the application.

**Edge detectors**

`R_TRIG` sets `Q` for exactly one call when `CLK` changes from FALSE to TRUE. `F_TRIG` does the same for TRUE to FALSE. The block stores the previous value of `CLK` internally, so it must be called **every scan**.

**On-delay timer (`TON`)**

`Q` becomes TRUE after `IN` has been continuously TRUE for the preset time `PT`. `ET` shows the elapsed time.

$$ET(t) = \min\left(t - t_{IN\uparrow},\; PT\right) \qquad Q = IN \land \left(ET \geq PT\right)$$

When `IN` falls, `ET` resets to zero and `Q` falls immediately. Because timers are updated when called, `Q` can become TRUE up to roughly one scan period after `PT` has elapsed. Exact behavior may vary by vendor.

**Off-delay timer (`TOF`)** holds `Q` TRUE for `PT` after `IN` falls. **Pulse timer (`TP`)** generates a pulse of fixed length `PT` on a rising edge of `IN` and ignores further edges while the pulse runs.

**Counters**

| Block | Count behavior | Output |
| --- | --- | --- |
| `CTU` | `CV` increments on each rising edge of `CU`, `RESET` sets `CV` to 0 | `Q` is TRUE when `CV >= PV` |
| `CTD` | `CV` decrements on each rising edge of `CD`, `LOAD` sets `CV` to `PV` | `Q` is TRUE when `CV <= 0` |
| `CTUD` | Counts up on `CU` and down on `CD`, with `RESET` and `LOAD` | `QU` is TRUE when `CV >= PV`, `QD` is TRUE when `CV <= 0` |

Counters respond to **edges** internally, so the input does not need external edge detection.

**Example**

Part-counting with a start delay and a one-shot pulse for a reject gate:

```iecst
PROGRAM ConveyorCount
VAR_INPUT
    Run_Cmd    : BOOL;
    PartSensor : BOOL;
    ResetCount : BOOL;
END_VAR
VAR_OUTPUT
    BatchDone  : BOOL;
    Conveyor   : BOOL;
END_VAR
VAR
    StartDelay : TON;
    PartCount  : CTU;
    DoneEdge   : R_TRIG;
END_VAR

StartDelay(IN := Run_Cmd, PT := T#2s);
Conveyor := StartDelay.Q;

PartCount(CU := PartSensor AND Conveyor, RESET := ResetCount, PV := 10);
DoneEdge(CLK := PartCount.Q);
BatchDone := DoneEdge.Q;
END_PROGRAM
```

**Output**

| Condition | `StartDelay.Q` | `PartCount.CV` | `BatchDone` |
| --- | --- | --- | --- |
| `Run_Cmd` TRUE for under 2 s | FALSE | 0 | FALSE |
| `Run_Cmd` TRUE for 2 s or more | TRUE | 0 | FALSE |
| 9 parts counted | TRUE | 9 | FALSE |
| 10th part counted | TRUE | 10 | TRUE for one scan only |
| `ResetCount` TRUE | TRUE | 0 | FALSE |

#### Usage Rules for Standard Function Blocks

1. **One instance per use.** Sharing one timer instance across unrelated logic corrupts its state.
2. **Call every scan.** Gate the inputs, not the call, so internal state updates continue.
3. **Read outputs from the instance** (`Instance.Q`, `Instance.ET`).
4. **Understand retention.** Whether instance data survives power loss depends on the declaration (`RETAIN`, `PERSISTENT`) and platform behavior.
5. **Do not write to input parameters from outside** the call, unless the platform documents it as supported.

### PLCopen Organization and Work Areas

PLCopen develops its specifications through technical committees. The work areas that matter most for libraries are:

| Work area | Deliverable | Library relevance |
| --- | --- | --- |
| Motion control (TC2) | Function blocks for motion control, user guidelines, coordinated motion, homing, fluid power | Standardized axis control API |
| Communication (TC4) | Communication function blocks, including a joint effort with the OPC Foundation | Standardized data exchange |
| Safety (TC5) | Safety function blocks and user guidelines | Standardized safety logic building blocks |
| XML (TC6) | XML schemas for IEC 61131-3 languages | Library and project exchange |
| Coding and conformity | Coding guidelines, reusability and conformity levels | Library quality and portability |

The PLCopen history also lists coding guidelines, the logic, motion, and safety combination, and a joint working group with OPC UA. Specifications are published for free download, and vendors claim compliance through documented procedures. Release dates and versions change over time, so check the PLCopen site for current documents. [plcopen](https://plcopen.org/sites/default/files/downloads/plcopen_25anniversary.pdf)

### PLCopen Motion Control Library

#### Purpose

The motion control specification defines a **vendor-independent set of function blocks** that command axes, so that application logic does not depend on the drive or motion platform. The same program structure (power the axis, home it, move it, stop it) can then be reused across products.

#### Specification History and Structure

| Document | Content |
| --- | --- |
| Part 1 and Part 2 (merged) | Basic and extension function blocks. Part 1 was first released in November 2001, Part 2 appeared in 2005, and the two were merged into a new version 2.0 specification. Version 2.0 was officially released on 17 March 2011. |
| Part 3, User Guidelines | Shows how users create libraries of user-derived function blocks that combine standard POUs with the PLCopen motion function blocks. |
| Part 4, Coordinated Motion | Multi-axis groups, interpolated paths |
| Part 5, Homing Procedures | Standardized homing methods |
| Part 6, Fluid Power Extensions | An addition to the version 2.0 motion control specification for fluid power, published in November 2011. [plcopen releases motion control spec +3](https://www.automation.com/article/plcopen-releases-motion-control-spec) |

Version 2.0 introduced a continuous-update input on relevant motion blocks, a block that combines two axes into a third, and blocks for reading motion state and axis information. [automation](https://www.automation.com/article/plcopen-releases-motion-control-spec)

#### Core Concepts

**Axis reference.** Every motion block takes an `Axis` parameter of type `AXIS_REF` as a `VAR_IN_OUT`. The structure behind `AXIS_REF` is vendor-defined, and it ties the generic block to the actual drive.

**Command model.** Blocks fall into two groups:

| Style | Trigger | Behavior |
| --- | --- | --- |
| `Execute` blocks | Rising edge of `Execute` | Start one command. Outputs report completion. Inputs are latched at the rising edge unless a continuous-update input is used. |
| `Enable` blocks | Level of `Enable` | Active while `Enable` is TRUE, with `Valid` indicating that outputs are meaningful. |

**Common output signals**

| Output | Meaning |
| --- | --- |
| `Done` | Command completed successfully |
| `Busy` | Block is executing, from the rising edge until `Done`, `Error`, or `CommandAborted` |
| `Active` | The block currently controls the axis |
| `CommandAborted` | Another command took over before completion |
| `Error` | An error occurred in the block or axis |
| `ErrorID` | Vendor-defined error code |

Timing rules: `Done`, `Error`, and `CommandAborted` stay TRUE until `Execute` goes FALSE, and if `Execute` falls earlier they pulse for at least one call.

**Buffer modes.** The `BufferMode` input controls how a new command interacts with a running one:

| Mode | Effect |
| --- | --- |
| `mcAborting` | The new command replaces the running one immediately |
| `mcBuffered` | The new command starts after the running one completes |
| `mcBlendingLow` | Blend into the next move at the lower of the two velocities |
| `mcBlendingPrevious` | Blend at the velocity of the previous move |
| `mcBlendingNext` | Blend at the velocity of the next move |
| `mcBlendingHigh` | Blend at the higher of the two velocities |

#### Representative Function Blocks

| Group | Blocks |
| --- | --- |
| Administrative | `MC_Power`, `MC_Reset`, `MC_ReadStatus`, `MC_ReadAxisError`, `MC_ReadActualPosition`, `MC_ReadParameter`, `MC_WriteParameter`, `MC_ReadMotionState`, `MC_ReadAxisInfo` |
| Homing and position | `MC_Home`, `MC_SetPosition`, `MC_TouchProbe` |
| Stopping | `MC_Stop`, `MC_Halt` |
| Discrete motion | `MC_MoveAbsolute`, `MC_MoveRelative`, `MC_MoveAdditive`, `MC_MoveSuperimposed` |
| Continuous motion | `MC_MoveVelocity` |
| Synchronized motion | `MC_GearIn`, `MC_GearOut`, `MC_GearInPos`, `MC_CamIn`, `MC_CamOut`, `MC_PhasingAbsolute`, `MC_CombineAxes` |
| Coordinated motion (Part 4) | Group and interpolated path blocks, such as linear and circular moves |

Block names and parameter sets are defined by the specification, but the set a vendor actually implements varies. [Unverified] Exact coverage differs between products and versions.

#### Axis State Machine

The specification defines a state machine that governs which commands are allowed in which state.

```mermaid
stateDiagram-v2
    [*] --> Disabled
    Disabled --> Standstill : MC_Power enabled and ready
    Standstill --> Disabled : MC_Power disabled
    Standstill --> Homing : MC_Home
    Homing --> Standstill : homing done
    Standstill --> DiscreteMotion : MC_MoveAbsolute, MC_MoveRelative, MC_MoveAdditive
    DiscreteMotion --> Standstill : move done
    Standstill --> ContinuousMotion : MC_MoveVelocity
    ContinuousMotion --> DiscreteMotion : discrete move command
    Standstill --> SynchronizedMotion : MC_GearIn, MC_CamIn
    SynchronizedMotion --> Standstill : MC_GearOut, MC_CamOut
    DiscreteMotion --> Stopping : MC_Stop
    ContinuousMotion --> Stopping : MC_Stop
    SynchronizedMotion --> Stopping : MC_Stop
    Stopping --> Standstill : stopped and stop command released
    DiscreteMotion --> ErrorStop : axis error
    ContinuousMotion --> ErrorStop : axis error
    SynchronizedMotion --> ErrorStop : axis error
    Standstill --> ErrorStop : axis error
    ErrorStop --> Standstill : MC_Reset and power still on
    ErrorStop --> Disabled : MC_Reset and power off
```

Practical implications:

- A motion command issued in a state that does not permit it produces an **error** on that block.
- `MC_Stop` has priority. While `Execute` of `MC_Stop` is TRUE, the axis stays in `Stopping` and no new motion command is accepted.
- `ErrorStop` requires an explicit `MC_Reset`. Clearing the physical fault alone does not leave the state.
- Leaving a state depends on both the command and the axis. Vendors can add states or restrict transitions, so check the product's compliance statement.

#### Handshake Timing

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 340" width="640" height="340" font-family="Arial, Helvetica, sans-serif" font-size="13">
<rect x="0" y="0" width="640" height="340" fill="#ffffff" />
<text x="20" y="28" font-size="16" font-weight="bold" fill="#222">Execute Command Handshake (svg_diagram)</text>
<line x1="180" y1="45" x2="180" y2="310" stroke="#888" stroke-width="1" stroke-dasharray="4,4" />
<line x1="380" y1="45" x2="380" y2="310" stroke="#888" stroke-width="1" stroke-dasharray="4,4" />
<line x1="480" y1="45" x2="480" y2="310" stroke="#888" stroke-width="1" stroke-dasharray="4,4" />
<text x="180" y="326" text-anchor="middle" fill="#222">t1: Execute rises</text>
<text x="380" y="326" text-anchor="middle" fill="#222">t2: move complete</text>
<text x="480" y="326" text-anchor="middle" fill="#222">t3: Execute falls</text>
<text x="20" y="90" fill="#222" font-weight="bold">Execute</text>
<path d="M120 100 L180 100 L180 70 L480 70 L480 100 L580 100" fill="none" stroke="#1a56db" stroke-width="3" />
<text x="20" y="150" fill="#222" font-weight="bold">Busy</text>
<path d="M120 160 L180 160 L180 130 L380 130 L380 160 L580 160" fill="none" stroke="#b45309" stroke-width="3" />
<text x="20" y="210" fill="#222" font-weight="bold">Active</text>
<path d="M120 220 L180 220 L180 190 L380 190 L380 220 L580 220" fill="none" stroke="#047857" stroke-width="3" />
<text x="20" y="270" fill="#222" font-weight="bold">Done</text>
<path d="M120 280 L380 280 L380 250 L480 250 L480 280 L580 280" fill="none" stroke="#b91c1c" stroke-width="3" />
</svg>

In this normal case, `Busy` and `Active` run from the rising edge until completion, and `Done` is TRUE from completion until `Execute` is released. If `Execute` falls before completion, the motion still finishes, and `Done` only pulses for at least one call. In buffered modes, `Active` can rise later than `Busy`.

**Example**

A basic positioning sequence in Structured Text with fault handling. Parameter units are user units defined by the platform. Verify enumeration names, data types, and required inputs against the target library.

```iecst
PROGRAM AxisPositioning
VAR_INPUT
    PowerReq  : BOOL;
    StartCmd  : BOOL;
    TargetPos : REAL;
END_VAR
VAR
    Axis1    : AXIS_REF;
    Power    : MC_Power;
    MoveAbs  : MC_MoveAbsolute;
    ResetFB  : MC_Reset;
    MoveReq  : BOOL;
    ResetReq : BOOL;
    Step     : INT := 0;
END_VAR

// Instances are called every scan
Power(Axis := Axis1, Enable := PowerReq,
      Enable_Positive := TRUE, Enable_Negative := TRUE);

MoveAbs(Axis := Axis1, Execute := MoveReq,
        Position := TargetPos, Velocity := 200.0,
        Acceleration := 1000.0, Deceleration := 1000.0,
        Jerk := 0.0, Direction := mcShortestWay,
        BufferMode := mcAborting);

ResetFB(Axis := Axis1, Execute := ResetReq);

CASE Step OF
    0:  // wait until the axis is powered
        IF Power.Status THEN Step := 10; END_IF;

    10: // ready: start a move on request
        IF StartCmd THEN
            MoveReq := TRUE;
            Step := 20;
        END_IF;

    20: // wait for the move to finish
        IF MoveAbs.Done THEN
            MoveReq := FALSE;
            Step := 30;
        ELSIF MoveAbs.Error OR MoveAbs.CommandAborted THEN
            MoveReq := FALSE;
            Step := 90;
        END_IF;

    30: // require StartCmd release before the next move
        IF NOT StartCmd THEN Step := 10; END_IF;

    90: // fault: request reset, then restart
        ResetReq := TRUE;
        IF ResetFB.Done THEN
            ResetReq := FALSE;
            Step := 0;
        END_IF;
END_CASE;

IF NOT PowerReq THEN
    MoveReq  := FALSE;
    ResetReq := FALSE;
    Step     := 0;
END_IF;
END_PROGRAM
```

**Output**

| Step | Event | `MoveReq` | Axis behavior |
| --- | --- | --- | --- |
| 0 | Waiting for `Power.Status` | FALSE | Standstill after power |
| 10 | `StartCmd` TRUE | TRUE | Rising edge starts the move |
| 20 | Move in progress | TRUE | `MoveAbs.Busy` TRUE |
| 20 to 30 | `MoveAbs.Done` TRUE | FALSE | Axis at target |
| 30 | Wait for `StartCmd` release | FALSE | Axis in standstill |
| 20 to 90 | Error or abort | FALSE | Fault path, `MC_Reset` issued |

Because the `CASE` evaluates after the block calls, each state change takes effect one scan after the triggering output appears.

#### Compliance

An implementation that claims compliance with the PLCopen motion specification must offer a set of function blocks that includes at least the basic inputs and outputs marked as basic in the specification. Vendors document their coverage in a compliance list per function block. Published compliance statements exist for a number of controller and drive families, including subsets of the specification. A claim of "PLCopen motion support" therefore does not mean every block, input, or buffer mode is available. [plcopen](https://plcopen.org/sites/default/files/files/statements/siemens_simatic_s7-1500_part1.pdf)[plcopen](https://www.plcopen.org/sites/default/files/files/statements/se_integrated_lexium_library_part1.pdf)

### PLCopen Safety Function Blocks

PLCopen Safety defines a **standard set of safety function blocks** so that safety logic uses a common interface and diagnostics style across vendors. The history lists a Part 1 with the basics, a Part 2 with user guidelines, and a Part 3 with extensions that harmonize the diagnostics interface. The user guidelines cover topics such as creating a safety plan, terminology, examples of safety functions in a production line, safe drives, diagnostics, and two-hand control. [plcopen](https://plcopen.org/sites/default/files/downloads/plcopen_25anniversary.pdf)[plcopen](https://www.plcopen.org/sites/default/files/downloads/plcopen_na_on_skid.pdf)

Typical block families (names illustrative of the specification's approach):

| Function | Typical block examples |
| --- | --- |
| Emergency stop | `SF_EmergencyStop` |
| Guarding | `SF_GuardMonitoring`, `SF_ESPE` |
| Operator interaction | `SF_TwoHandControlTypeII`, `SF_TwoHandControlTypeIII`, `SF_EnableSwitch` |
| Input consistency | `SF_Equivalent`, `SF_Antivalent` |
| Muting | `SF_MutingSeq`, `SF_MutingPar` |
| Output and monitoring | `SF_OutControl`, `SF_EDM` |
| Mode selection | `SF_ModeSelector` |

[Unverified] The exact block list, parameter names, and diagnostic codes depend on the specification version and vendor implementation.

Safety notes:

- The specification standardizes **interfaces and behavior**. It does not certify any application. Safety integrity depends on the certified safety controller, its certified block library, and the application's safety verification.
- A vendor's block named like a PLCopen block may implement only part of the specified behavior. Check the vendor's safety manual and certificate.
- Standard (non-safety) logic must not be used to implement a safety function.

### PLCopen XML (TC6)

PLCopen XML defines an **XML schema for IEC 61131-3 programs**. It covers all the IEC languages, represents graphical information, and serves as a basis for distributing function block libraries, with version 1.0 released in April 2005. The specification was expected to become an integral part of the IEC 61131 series as Part 10. [uvigo](https://tv.uvigo.es/uploads/material/Video/8453/PONENCIA_PLCOPEN_JAI2010.pdf)[plcopen](https://plcopen.org/sites/default/files/downloads/plcopen_25anniversary.pdf)

Uses:

| Use case | Benefit |
| --- | --- |
| Exchanging libraries between tools | Move blocks across engineering environments |
| Archiving projects in a tool-neutral form | Reduce lock-in |
| Code generation and model-based workflows | Generate POUs from external models or databases |
| Automated analysis and testing | Parse and check programs with generic XML tools |

Limits to plan for:

- Vendor tools import and export subsets, and graphical layout fidelity varies. [Unverified] Support levels differ per product and version.
- Vendor-specific instructions, data types, and library calls are not portable through the schema.
- A round trip through XML rarely reproduces a project exactly, so test after import.

### OPC UA and PLCopen

Two PLCopen and OPC Foundation results connect function block programming to OPC UA:

| Specification | Role |
| --- | --- |
| OPC UA client function blocks | A set of IEC 61131-3 function blocks that map OPC UA client functionality, so a controller can exchange complex data horizontally with other controllers or vertically with other devices. Version 1.1 was published in October 2016. |
| OPC UA information model for IEC 61131-3 (OPC 30000) | Released as version 1.02 on 25 November 2020. It defines an OPC UA information model that represents the IEC 61131-3 architectural models, so clients such as visualization and MES see controllers in a consistent form. [opcfoundation.org +3](https://reference.opcfoundation.org/PLCopen/docs/1) |

The information model represents controller elements such as programs, tasks, resources, and function blocks as OPC UA objects and variables. The prefix Ctrl is used to avoid name conflicts between IEC 61131-3 and OPC UA terms. Support is vendor-specific, so confirm which parts a given controller exposes. [Unverified] Coverage of the third-edition data types and fourth-edition changes depends on the product. [opcfoundation](https://reference.opcfoundation.org/specs/OPC-30000/full)

### Coding Guidelines, Reusability, and Conformity

PLCopen also publishes **coding guidelines** for IEC 61131-3 programs, and has defined **reusability and conformity levels** to describe how portable a library or program is. [Unverified] The exact number and definitions of levels should be checked in the current PLCopen documents.

Common themes in guideline documents, regardless of the exact source:

- Consistent naming for POUs, variables, and types
- Limits on vendor-specific constructs in reusable code
- Explicit initialization and type conversion
- Documented interfaces and error behavior
- Separation of hardware access from logic

### Designing User-Derived Libraries

The motion control user guidelines point out that user-derived function blocks are essential for building libraries from standard POUs and PLCopen blocks. A good user library wraps repeated patterns behind a stable interface. [automation](https://www.automation.com/en-us/articles/2008-1/plcopen-releases-motion-control-part-3)

#### Layered Library Pattern

| Layer | Content | Rule |
| --- | --- | --- |
| Adapter | Platform-specific I/O, drive, and communication calls | The only layer allowed to use vendor-specific calls |
| Device blocks | Valve, motor, axis, and analog channel wrappers | Use PLCopen or standard blocks plus adapters |
| Function blocks | Reusable logic: sequencing helpers, alarm handling, scaling | Pure IEC code with no vendor calls |
| Application | Machine-specific sequencing and recipes | Uses the layers below, defines no hardware access |

#### Interface Design Guidelines

1. **Follow the PLCopen handshake style** (`Execute`, `Done`, `Busy`, `Error`, `ErrorID`) in your own blocks, so users meet one consistent pattern.
2. **Keep inputs few and typed.** Group related parameters in a `STRUCT` passed as `VAR_IN_OUT` or `VAR_INPUT`.
3. **Return clear status.** Use an enumeration for state and a structured error code with a text lookup.
4. **Avoid hidden global access.** Everything the block uses should pass through its interface.
5. **Make the block idempotent per call.** Calling it every scan must be safe.
6. **Document units and ranges** for every parameter.

**Example**

A simple wrapper that combines power, move, and reset logic behind one command interface:

```iecst
FUNCTION_BLOCK FB_PositionAxis
VAR_INPUT
    Enable   : BOOL;
    Execute  : BOOL;
    Position : REAL;
    Velocity : REAL;
END_VAR
VAR_IN_OUT
    Axis     : AXIS_REF;
END_VAR
VAR_OUTPUT
    Ready  : BOOL;
    Done   : BOOL;
    Busy   : BOOL;
    Error  : BOOL;
    ErrorID : WORD;
END_VAR
VAR
    Pwr     : MC_Power;
    Mov     : MC_MoveAbsolute;
    Rst     : MC_Reset;
    ExecEdge: R_TRIG;
    Latched : BOOL;
END_VAR

Pwr(Axis := Axis, Enable := Enable,
    Enable_Positive := TRUE, Enable_Negative := TRUE);
Ready := Pwr.Status;

ExecEdge(CLK := Execute);
IF ExecEdge.Q AND Ready THEN
    Latched := TRUE;
END_IF;

Mov(Axis := Axis, Execute := Latched,
    Position := Position, Velocity := Velocity,
    Acceleration := 1000.0, Deceleration := 1000.0,
    Jerk := 0.0, Direction := mcShortestWay,
    BufferMode := mcAborting);

IF Mov.Done OR Mov.Error OR Mov.CommandAborted THEN
    Latched := FALSE;
END_IF;

Rst(Axis := Axis, Execute := Mov.Error);

Done    := Mov.Done;
Busy    := Mov.Busy;
Error   := Mov.Error OR Pwr.Error;
ErrorID := Mov.ErrorID;
END_FUNCTION_BLOCK
```

The wrapper hides the call sequence from callers. In production code, add a dedicated error state, a timeout, and handling for aborted moves, as the specification's patterns suggest.

#### Versioning and Maintenance

- Use **semantic versioning** (major, minor, patch) and record it in the library metadata.
- Keep a change log that identifies interface changes, since those break callers.
- Provide **test programs** that exercise each block, including error and boundary cases.
- Isolate platform dependencies, so porting touches only the adapter layer.
- Archive the library together with the engineering software version used to build it.

### Evaluating a Library

| Check | Question |
| --- | --- |
| Specification fit | Which PLCopen document and version does it claim to implement? |
| Coverage | Which blocks, inputs, and buffer modes are supported? Is there a compliance list? |
| Behavior | Do `Done`, `Busy`, `Active`, and `CommandAborted` follow the specified timing? |
| Error handling | Are `ErrorID` values documented? |
| Determinism | Are execution times bounded and documented? |
| Portability | Does it use only IEC constructs outside adapters? |
| Safety | For safety blocks, is there a valid certification for the exact version and platform? |
| Licensing and support | Who maintains it, and for how long? |
| Testing | Are test suites or simulation support available? |
| Documentation | Is the interface, units, and state behavior described? |

### Vendor and Platform Notes

Behavior varies by vendor, firmware, and version. Verify against current documentation.

| Platform family | Notes |
| --- | --- |
| CODESYS and derivatives | Commonly ship PLCopen motion libraries and standard blocks. Coverage depends on the runtime and motion add-on. [Unverified] |
| Beckhoff and B&R | Both companies contributed to the motion control specification as members of the task force. Their libraries generally follow the PLCopen style, with vendor extensions. |
| Siemens | Siemens has published a compliance statement for a subset of the PLCopen motion specification for the S7-1500. Other families use their own motion instructions. [Unverified] |
| Schneider Electric | Schneider Electric has published a compliance list for a Lexium-related library covering an earlier specification version. |
| Rockwell Studio 5000 | Uses its own motion instruction set with a similar command style. PLCopen-style access varies by product. [Unverified] [plcopen motion control part 1 version 2.0 +2](https://plcopen.org/system/files/downloads/plcopen_motion_control_part_1_version_2.0.pdf) |

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Sharing one timer or counter instance | Corrupted state and erratic behavior | Declare one instance per use |
| Calling a function block conditionally | Timers and edge detectors stop updating | Call every scan and gate the inputs |
| Holding `Execute` TRUE constantly | No new rising edge, so the command never retriggers | Drive `Execute` from a state machine and release it after completion |
| Ignoring `CommandAborted` | Sequence waits forever for `Done` | Handle `Done`, `Error`, and `CommandAborted` together |
| Issuing a command in the wrong axis state | Error output with no motion | Check the state or use `MC_ReadStatus` |
| Not resetting `ErrorStop` | Axis stays faulted | Call `MC_Reset` and confirm the state change |
| Assuming full PLCopen compliance from a marketing claim | Missing blocks or modes at commissioning | Read the compliance list |
| Misusing buffer modes | Unexpected blending or aborted moves | Test each mode on the real axis |
| Treating a PLCopen safety block as certified safety | Unverified safety function | Rely only on certified libraries and verified applications |
| Vendor calls scattered through application code | Porting becomes a rewrite | Isolate them in an adapter layer |
| Assuming XML round-trips perfectly | Lost layout or vendor data | Re-test imported code |
| Unbounded error codes | Poor diagnostics | Document and expose `ErrorID` values |

**Key Points**

- The **standard function block library** contains bistables, edge detectors, counters, and timers. Each instance holds its own state and must be called every scan.
- `SR` is set dominant and `RS` is reset dominant. Counters detect edges internally, and `TON` follows $Q = IN \land (ET \geq PT)$.
- **PLCopen** is an independent association whose specifications cover motion control, safety, XML exchange, communication, and coding practice.
- The **Motion Control** library uses an `AXIS_REF`, `Execute` and `Enable` command styles, a defined output handshake, buffer modes, and an axis state machine.
- Version 2.0 merged the original basic and extension parts, and further parts address user guidelines, coordinated motion, homing, and fluid power.
- **Compliance** is partial by design. Vendors publish lists of the blocks and parameters they implement.
- **PLCopen Safety** standardizes interfaces and diagnostics but does not replace certification of the platform and application.
- **PLCopen XML** supports exchange of IEC 61131-3 programs and libraries, with tool support that varies.
- **OPC UA** function blocks and an information model connect IEC 61131-3 controllers to OPC UA clients.
- Well-designed **user-derived libraries** use layered architecture, consistent handshakes, versioning, and an isolated adapter layer.

**Conclusion**

The standard function block library gives every IEC 61131-3 platform a common vocabulary of timers, counters, edge detectors, and bistables. PLCopen extends that idea to larger domains. Its motion control library standardizes how programs command axes, its safety blocks standardize safety logic interfaces, and its XML and OPC UA work improves tool and system interoperability. Applying these libraries well means understanding their exact handshake and state semantics, verifying vendor compliance lists, and wrapping them in a layered, versioned library of your own. That approach keeps application logic readable, testable, and portable across controllers.

**Related Topics**

- Function block instances, data retention, and scan-order behavior
- Timer and counter behavior under conditional calls
- PLCopen Motion Control homing procedures and coordinated motion
- Cam and gear synchronization function blocks
- Fluid power motion control extensions
- Functional safety programming and certified safety libraries
- PLCopen XML import and export workflows
- OPC UA client function blocks and the OPC UA information model for IEC 61131-3
- Object-oriented extensions for libraries: methods, interfaces, and inheritance
- Library versioning, namespaces, and release management
- Unit testing and simulation of function block libraries
- PLC coding standards and naming conventions

**Next Steps**

- Build a small test program that exercises `TON`, `CTU`, and `R_TRIG` with a simulator, and trace the outputs scan by scan.
- Draw the axis state diagram for your target platform and mark which commands are legal in each state.
- Review a vendor's PLCopen compliance list and identify blocks, inputs, and buffer modes it does not support.
- Write a layered wrapper library (adapter, device block, application) for a single axis or valve, with a documented error code table.
- Export a small POU through PLCopen XML on your toolchain and verify what survives the round trip.