## Parameterized Templates and Typical Blocks


### Overview

A **typical block** (also called a *standard block*, *type definition*, or *template*) is a single, tested piece of PLC logic written once and instantiated many times to control many instances of the same kind of equipment: motors, valves, PID loops, analog inputs, and so on. A **parameterized template** is a typical block whose behavior is tailored per instance through **parameters** (configuration values) rather than by editing or copying its code.

The central idea is **write once, instantiate many**. Instead of authoring 40 slightly different motor routines, the programmer writes one `FB_Motor`, then creates 40 instances, each supplied with its own signals, limits, timeouts, and options.

| Concept | Meaning |
| --- | --- |
| Template / type | The reusable definition (code plus interface) |
| Instance | One use of the template, with its own private state memory |
| Parameter | A value that adapts an instance (timeout, scaling range, enable options) |
| Command/Status interface | Standardized data structures exchanged with HMI, sequences, and other blocks |
| Library | A versioned collection of typical blocks shared across projects |

### Why Use Typical Blocks

- **Consistency**: every motor behaves, alarms, and displays the same way.
- **Single point of maintenance**: a fix in the template reaches every instance (subject to the platform's library or AOI update workflow).
- **Reduced engineering time**: adding a device means adding an instance and filling parameters, not writing logic.
- **Better testing**: the template is validated once, thoroughly, instead of every copy partially.
- **Easier HMI integration**: standardized interfaces allow HMI faceplates to be reused.
- **Simpler troubleshooting**: maintenance staff learn one behavior and recognize it everywhere.

### Anatomy of a Typical Block

A well-formed typical block has five elements:

```mermaid
flowchart LR
    subgraph Caller
        A[Process signals: feedback, interlocks]
        B[HMI / Sequence commands]
        C[Configuration parameters]
    end
    subgraph TypicalBlock[Typical Block - FB_Motor]
        D[Input interface]
        E[Private logic: state machine, timers, alarms]
        F[Output interface]
    end
    subgraph Result
        G[Field outputs: contactor, VFD run]
        H[Status to HMI and alarms]
    end
    A --> D
    B --> D
    C --> D
    D --> E --> F
    F --> G
    F --> H
```

1. **Process interface**: signals tied to field devices (feedback, outputs).
2. **Command interface**: requests from operators or sequences (start, stop, mode select).
3. **Configuration interface**: parameters that adapt behavior (timeouts, ranges, options).
4. **Status interface**: state, alarms, and diagnostics sent to the HMI and supervisory code.
5. **Private logic**: internal state machine, timers, edge detection, latching; hidden from callers.

### Parameter Categories

Separating parameters by *when* and *how often* they change guides where they should live.

| Category | Example | Typical change time | Typical storage |
| --- | --- | --- | --- |
| Structural (compile-time) | Device has VFD? Number of limit switches | Engineering | Constants, conditional logic, separate template variants |
| Configuration | Start-feedback timeout, scaling range, alarm limits | Commissioning | Config UDT/struct, often retentive |
| Tuning | PID gains, ramp times | Commissioning or operations | Retentive struct, recipe-capable |
| Command | Start, Stop, Reset, Auto/Manual | Runtime | Command struct |
| Status | State, alarms, run hours | Runtime | Status struct, non-retentive or retentive as required |

### Design Pattern: Command / Configuration / Status Structures

Grouping the interface into three UDTs keeps the block's connections short and the data standardized.

```iecst
TYPE E_MotorMode :
(
    Manual := 0,
    Auto   := 1,
    Maint  := 2
);
END_TYPE

TYPE ST_MotorCmd :
STRUCT
    bStartReq : BOOL;   // Operator/sequence start request
    bStopReq  : BOOL;   // Operator/sequence stop request
    bReset    : BOOL;   // Fault reset request
    eModeReq  : E_MotorMode;
END_STRUCT
END_TYPE

TYPE ST_MotorCfg :
STRUCT
    tFeedbackTimeout : TIME := T#3S;     // Max time to receive run feedback
    tStopTimeout     : TIME := T#3S;     // Max time for feedback to drop
    bHasFeedback     : BOOL := TRUE;     // Use run feedback supervision
    bHasOverload     : BOOL := TRUE;     // Use overload input supervision
    nMaxStartsPerHr  : UINT := 6;        // Start limit
END_STRUCT
END_TYPE

TYPE ST_MotorSts :
STRUCT
    bRunning   : BOOL;
    bFault     : BOOL;
    bAutoMode  : BOOL;
    nFaultCode : UINT;                   // 0 = no fault
    udiRunSecs : UDINT;
END_STRUCT
END_TYPE
```

### Example: Parameterized Motor Block

The block below is parameterized by `ST_MotorCfg`, so one definition covers motors with or without feedback supervision, and with different timeouts.

```iecst
FUNCTION_BLOCK FB_MotorTemplate
VAR_INPUT
    stCmd        : ST_MotorCmd;
    stCfg        : ST_MotorCfg;
    bInterlockOK : BOOL;    // TRUE = process permits running
    bRunFeedback : BOOL;
    bOverloadOK  : BOOL;
END_VAR
VAR_OUTPUT
    bRunCmd : BOOL;
    stSts   : ST_MotorSts;
END_VAR
VAR
    fbStartTmr  : TON;
    fbStopTmr   : TON;
    fbResetEdge : R_TRIG;
    fbRunSecs   : TON;
    bLatchedFlt : BOOL;
    nFault      : UINT;
END_VAR

fbResetEdge(CLK := stCmd.bReset);

// ---- Request resolution ----
IF stCmd.bStopReq OR NOT bInterlockOK THEN
    bRunCmd := FALSE;
ELSIF stCmd.bStartReq AND NOT bLatchedFlt THEN
    bRunCmd := TRUE;
END_IF

// ---- Supervision (selected by configuration) ----
fbStartTmr(IN := bRunCmd AND NOT bRunFeedback AND stCfg.bHasFeedback,
           PT := stCfg.tFeedbackTimeout);
fbStopTmr (IN := NOT bRunCmd AND bRunFeedback AND stCfg.bHasFeedback,
           PT := stCfg.tStopTimeout);

IF fbStartTmr.Q THEN
    bLatchedFlt := TRUE;  nFault := 1;   // Failed to start
ELSIF fbStopTmr.Q THEN
    bLatchedFlt := TRUE;  nFault := 2;   // Failed to stop
ELSIF stCfg.bHasOverload AND NOT bOverloadOK THEN
    bLatchedFlt := TRUE;  nFault := 3;   // Overload trip
END_IF

IF bLatchedFlt THEN
    bRunCmd := FALSE;
END_IF

// ---- Fault reset ----
IF fbResetEdge.Q AND (NOT stCfg.bHasOverload OR bOverloadOK) THEN
    bLatchedFlt := FALSE;
    nFault := 0;
END_IF

// ---- Status ----
stSts.bRunning   := bRunCmd AND (bRunFeedback OR NOT stCfg.bHasFeedback);
stSts.bFault     := bLatchedFlt;
stSts.nFaultCode := nFault;
stSts.bAutoMode  := (stCmd.eModeReq = E_MotorMode.Auto);
```

Instantiation shows the "many instances, different parameters" benefit:

```iecst
PROGRAM PRG_Pumps
VAR
    fbPump1 : FB_MotorTemplate;
    fbPump2 : FB_MotorTemplate;
    fbFan1  : FB_MotorTemplate;

    cfgPump : ST_MotorCfg := (tFeedbackTimeout := T#5S, tStopTimeout := T#5S,
                              bHasFeedback := TRUE, bHasOverload := TRUE, nMaxStartsPerHr := 6);
    cfgFan  : ST_MotorCfg := (tFeedbackTimeout := T#2S, tStopTimeout := T#2S,
                              bHasFeedback := FALSE, bHasOverload := TRUE, nMaxStartsPerHr := 10);
END_VAR

fbPump1(stCmd := HMI_Pump1_Cmd, stCfg := cfgPump, bInterlockOK := Pump1_Interlock,
        bRunFeedback := Map_Pump1_Aux, bOverloadOK := Map_Pump1_OL);
Map_Pump1_Contactor := fbPump1.bRunCmd;
HMI_Pump1_Sts       := fbPump1.stSts;

fbPump2(stCmd := HMI_Pump2_Cmd, stCfg := cfgPump, bInterlockOK := Pump2_Interlock,
        bRunFeedback := Map_Pump2_Aux, bOverloadOK := Map_Pump2_OL);
Map_Pump2_Contactor := fbPump2.bRunCmd;
HMI_Pump2_Sts       := fbPump2.stSts;

fbFan1(stCmd := HMI_Fan1_Cmd, stCfg := cfgFan, bInterlockOK := Fan1_Interlock,
       bRunFeedback := FALSE, bOverloadOK := Map_Fan1_OL);
Map_Fan1_Contactor := fbFan1.bRunCmd;
HMI_Fan1_Sts       := fbFan1.stSts;
```

**Output** (illustrative behavior, assuming `fbPump1` receives a start request but the auxiliary contact never closes):

| Time | bStartReq | bRunFeedback | bRunCmd | bFault | nFaultCode |
| --- | --- | --- | --- | --- | --- |
| 0.0 s | TRUE | FALSE | TRUE | FALSE | 0 |
| 4.9 s | TRUE | FALSE | TRUE | FALSE | 0 |
| 5.0 s | TRUE | FALSE | FALSE | TRUE | 1 |

The same logic on `fbFan1`, where `bHasFeedback := FALSE`, never raises code 1 because that supervision path is disabled by configuration. In this sketch the start-limit parameter `nMaxStartsPerHr` is declared but not enforced; a production block would add a start counter that uses it.

### Vendor Mechanisms for Templates

Mechanisms differ across platforms, so verify details against your platform's documentation. Behavior may vary by version.

| Platform | Template mechanism | Parameter handling | Notes |
| --- | --- | --- | --- |
| IEC 61131-3 / CODESYS-style | `FUNCTION_BLOCK` in a library | `VAR_INPUT`, structured inputs, constants | Libraries can be versioned and referenced by many projects |
| Siemens TIA Portal | FB with instance DB or multi-instance; **Library Types** (Type objects) | Interface parameters; structured PLC data types | Library types support versioning and propagate updates to instances |
| Rockwell Studio 5000 Logix | **Add-On Instruction (AOI)** | Input/Output/InOut parameters, each with `Required` and `Visible` flags; local tags | AOIs can be exported/imported, versioned, and optionally source-protected |
| Rockwell (UDT-driven) | User-defined data types for tags | Structure members as parameters | Often paired with AOIs and HMI faceplates |

### Design Pattern: Template Variants Through Parameters vs Separate Blocks

Choosing between one flexible block and several specialized blocks is a core design decision.

| Approach | Strengths | Weaknesses |
| --- | --- | --- |
| One parameterized block | Single codebase, one test suite | Grows complex as options accumulate; every instance carries unused logic |
| Separate blocks per variant | Each block is simple and tight | Duplicated logic; fixes must be applied to each |
| Common core plus thin wrappers | Shared logic reused; variants are small | Requires disciplined layering |

A practical rule of thumb [Inference]: use parameters for variations in *values* and *optional supervision*, and create a separate block when the *state machine or I/O structure* genuinely differs (for example, a single-solenoid valve versus a two-position motorized valve with separate open and close drives).

### Handling Parameters Safely

- **Provide defaults.** Declare sensible initial values in the configuration UDT so a newly placed instance behaves safely before commissioning.
- **Validate on entry.** Reject or clamp invalid configuration, such as a timeout of zero, a low limit above a high limit, or a scaling span of zero.
- **Do not change structural parameters at runtime.** Parameters that alter the block's meaning (for example enabling feedback supervision) should change only while the equipment is stopped.
- **Mind retentivity.** Decide which parameters must survive power loss. Configuration and tuning are commonly retentive; commands and transient status are not.
- **Prevent divide-by-zero.** Always guard parameters used as divisors.

Example of configuration validation with a derived, guarded scaling calculation:

```iecst
FUNCTION_BLOCK FB_AnalogIn
VAR_INPUT
    iRaw     : INT;
    rRawMin  : REAL := 0.0;
    rRawMax  : REAL := 27648.0;
    rEngMin  : REAL := 0.0;
    rEngMax  : REAL := 100.0;
END_VAR
VAR_OUTPUT
    rEng     : REAL;
    bCfgErr  : BOOL;
END_VAR
VAR
    rSpan    : REAL;
END_VAR

rSpan   := rRawMax - rRawMin;
bCfgErr := (rSpan = 0.0) OR (rEngMax <= rEngMin);

IF NOT bCfgErr THEN
    rEng := rEngMin + (INT_TO_REAL(iRaw) - rRawMin) / rSpan * (rEngMax - rEngMin);
END_IF
```

The scaling follows the linear relationship:

$$y = y_{min} + \frac{x - x_{min}}{x_{max} - x_{min}} \left(y_{max} - y_{min}\right)$$

Here $x$ is the raw count and $y$ is the engineering value. The raw range depends on the analog module and its configuration.

### Array-Based Instantiation

When many identical devices exist, instances can be placed in arrays and processed in a loop. Support for arrays of function block instances and loop-based FB calls depends on the platform, and some platforms restrict or discourage it, so verify before adopting this pattern.

```iecst
PROGRAM PRG_ValveBank
VAR
    aValve     : ARRAY[1..16] OF FB_ValveTemplate;
    aValveCmd  : ARRAY[1..16] OF ST_ValveCmd;
    aValveSts  : ARRAY[1..16] OF ST_ValveSts;
    aValveCfg  : ARRAY[1..16] OF ST_ValveCfg;
    aValveInOK : ARRAY[1..16] OF BOOL;
    i          : INT;
END_VAR

FOR i := 1 TO 16 DO
    aValve[i](stCmd := aValveCmd[i],
              stCfg := aValveCfg[i],
              bInterlockOK := aValveInOK[i]);
    aValveSts[i] := aValve[i].stSts;
END_FOR
```

Advantages are compact code and a simple path to table-driven configuration. Trade-offs include harder online-edit and monitoring on some platforms, and less obvious signal tracing since the I/O mapping is indexed rather than named.

### Standard Practice: Library Organization

```mermaid
flowchart TD
    L[Corporate PLC Library] --> D[Devices]
    L --> C[Control]
    L --> U[Utilities]
    L --> T[Types]
    D --> D1[FB_MotorTemplate]
    D --> D2[FB_ValveTemplate]
    D --> D3[FB_VFDTemplate]
    C --> C1[FB_PIDTemplate]
    C --> C2[FB_SequenceStep]
    U --> U1[FB_AnalogIn]
    U --> U2[FB_Debounce]
    U --> U3[FB_Alarm]
    T --> T1[ST_MotorCmd / Cfg / Sts]
    T --> T2[ST_ValveCmd / Cfg / Sts]
    T --> T3[Enumerations]
```

Recommended library practices:

- **Naming convention**: consistent prefixes (`FB_`, `ST_`, `E_`, `I_`) and parameter names (`b` BOOL, `r` REAL, `t` TIME).
- **Version number and change log** in each block's header comment or library metadata.
- **Backward compatibility policy**: add new optional parameters with safe defaults instead of changing or removing existing ones.
- **Separate repository or library project**, with controlled release and approval.
- **Documentation per block**: purpose, interface table, state behavior, fault codes, call rate requirement, and known limitations.

### Interface Standardization for HMI and Diagnostics

Typical blocks pay off further when the HMI is also standardized.

| Standard element | Benefit |
| --- | --- |
| Same Cmd/Sts structure per device class | One HMI faceplate serves all instances |
| Standard fault-code table | Alarm text lookup is generic |
| Consistent mode model (Manual, Auto, Maintenance) | Operators learn one behavior |
| Instance name and area metadata | Alarm and event lists are filterable |

A fault-code table keeps meaning consistent across the library:

| Code | Meaning | Typical cause |
| --- | --- | --- |
| 0 | No fault | - |
| 1 | Failed to start | No run feedback within timeout |
| 2 | Failed to stop | Feedback persists after stop command |
| 3 | Overload trip | Thermal overload input lost |
| 4 | Interlock trip | Process permissive removed during run |

### Template Lifecycle and Change Management

```mermaid
stateDiagram-v2
    [*] --> Draft
    Draft --> Tested : Unit tests pass
    Tested --> Released : Review and approval
    Released --> InUse : Instantiated in projects
    InUse --> Revised : Defect or enhancement
    Revised --> Tested
    Released --> Deprecated : Replaced by new version
    Deprecated --> [*]
```

Key considerations when updating a released template:

1. Confirm the new version keeps the public interface compatible, or document migration steps.
2. Re-run the template's test suite, including every parameter combination that has been used in the field.
3. Understand how the platform propagates changes to existing instances. Some platforms update all instances automatically on a library update, others require an explicit upgrade step, and instance data layout changes may reset retained values or require a download that affects a running process. Behavior varies, so test offline first.
4. Plan the rollout so only intended projects receive the new version.

### Testing Typical Blocks

A parameterized template multiplies the test space, so structure the testing deliberately:

- **Per-state tests**: verify each state and transition using scripted inputs.
- **Parameter-matrix tests**: exercise representative combinations (feedback enabled/disabled, overload enabled/disabled, minimum/maximum timeouts).
- **Boundary tests**: zero spans, equal limits, maximum values, rapid command toggling.
- **Fault tests**: confirm that every fault latches, drives outputs to a safe state, and clears only through the defined reset path.
- **Scan-order independence**: confirm results do not depend on the order in which instances are called.
- **Regression suite**: keep tests with the library and rerun them on every revision.

If the number of parameters is $p$ and each has $n_i$ meaningful test values, the exhaustive combination count is:

$$N = \prod_{i=1}^{p} n_i$$

Because this grows quickly, use pairwise or representative-case selection rather than full enumeration [Inference].

### Common Pitfalls

| Pitfall | Symptom | Remedy |
| --- | --- | --- |
| Parameter creep | Block accumulates dozens of flags and becomes hard to reason about | Split variants or group options in a config UDT |
| Hidden global dependencies | Block reads global tags directly and cannot be reused elsewhere | Pass every dependency through the interface |
| Unvalidated parameters | Divide-by-zero or inverted limits at commissioning | Validate and expose a configuration-error status |
| Template drift | Engineers copy and edit a template locally, producing unmanaged variants | Enforce library use and controlled change process |
| Retentive confusion | Config unexpectedly reverts or persists after download | Define retention policy per parameter group |
| Breaking interface changes | Callers fail to compile after a library update | Add optional parameters; deprecate instead of delete |
| Untested optional paths | Disabled-feature branches contain latent errors | Include each option state in the test matrix |
| Conditional FB calls | Timers and outputs stop updating when the block is skipped | Call unconditionally; gate behavior through inputs |

### Exercises

1. Define `ST_ValveCmd`, `ST_ValveCfg`, and `ST_ValveSts` for a two-position valve with open and close limit switches, including a travel-time timeout parameter.
2. Extend `FB_MotorTemplate` to enforce `nMaxStartsPerHr`, adding a start-limit fault code and a status flag showing the count.
3. Write a configuration-validation routine that returns an error code for a PID template when the output limits are inverted or the sample time is zero.
4. Convert a project with 12 hand-copied pump routines into one template plus 12 instances; list which values become configuration parameters and which become process-interface inputs.
5. Draft a test matrix for `FB_AnalogIn` covering normal, zero-span, inverted-limit, and out-of-range raw inputs.

**Key Points**

- A typical block is one tested definition instantiated many times; parameters adapt each instance without code changes.
- Organize the interface into process, command, configuration, and status groups, ideally as standardized UDTs.
- Use parameters for variation in values and optional supervision; create separate blocks when state logic or I/O structure truly differs.
- Provide safe defaults, validate parameters, and treat structural parameters as fixed while equipment runs.
- Libraries need naming conventions, version control, a compatibility policy, and documented contracts.
- Standardized Cmd/Sts structures and fault codes let one HMI faceplate and alarm scheme serve every instance.
- Test the template across its parameter combinations, and verify platform-specific update and retentivity behavior before deploying revisions.

**Conclusion**

Parameterized templates and typical blocks convert repetitive device control into a library of consistent, versioned, and thoroughly tested components. By standardizing the interface, isolating the logic, and expressing differences as validated parameters, a project gains faster engineering, uniform operator experience, and a single place to fix defects. The discipline lies in keeping each template focused, controlling its interface changes, and testing its configuration space.

**Related Topics**

- Function Block instantiation, instance data, and multi-instance design
- Add-On Instructions (Rockwell) and Library Types (Siemens)
- User-Defined Types and data structure design
- HMI faceplate design and tag standardization
- Library versioning, release, and change management
- Table-driven and recipe-driven configuration
- Unit testing frameworks for PLC code
- ISA-88 control module and equipment module patterns
- PLC naming conventions and coding standards
- IEC 61131-3 Edition 3 object-oriented extensions for reuse (inheritance, interfaces)