## PLC Software Architecture and Modularization


PLC software architecture is the structured organization of control logic into layers, modules, tasks, and interfaces. Done well, it yields programs that are deterministic, reusable, testable, diagnosable, and maintainable across a machine's lifecycle. Modularization is the practice of decomposing a control application into self-contained units with explicit contracts, so that a motor, valve, conveyor, or whole production unit can be developed, tested, and replaced independently.

This reference covers the execution model, IEC 61131-3 building blocks, layered architecture, decomposition strategies, device and unit patterns, interface design, state machines, scheduling, safety separation, testing, and vendor mappings. Code samples use IEC 61131-3 Structured Text (ST). Syntax details (enumeration scoping, interface declaration, instance access) vary between CODESYS, TwinCAT 3, Siemens TIA Portal, and Rockwell Studio 5000, so verify against your target runtime.

---

### PLC Execution Model and Scan Cycle

A PLC executes its program cyclically. A classic scan consists of:

1. **Input scan**: physical inputs are copied into an input image.
2. **Program execution**: tasks execute POUs against the process image.
3. **Output update**: the output image is written to physical outputs.
4. **Housekeeping**: communications, diagnostics, and watchdog servicing.

Scan time is approximately:

$$T_{scan} = T_{in} + \sum_{i=1}^{n} T_{prog,i} + T_{out} + T_{sys}$$

The runtime watchdog requires $T_{scan} < T_{wd}$, or the CPU enters a fault state. A rough worst-case reaction from an input edge to an output response is:

$$T_{resp,max} \approx T_{filter} + 2\,T_{scan} + T_{out,delay}$$

The factor of two arises because an input change occurring just after the input scan is not seen until the next scan. Actual figures depend on the platform, and some platforms support immediate or direct I/O access that bypasses the process image.

**Architectural consequences of the scan model:**

- **Execution order is data-flow order.** Within a task, a module that reads another module's outputs sees either the current-scan or previous-scan value, depending on call order. Architectures must make call order explicit and deliberate.
- **Logic must be non-blocking.** There are no waits in PLC code. Delays are modeled with timers and states, never loops.
- **Determinism is a design asset.** Dynamic memory allocation, unbounded loops, and recursion are avoided in control code.

---

### IEC 61131-3 Building Blocks

**Program Organization Units (POUs):**

| POU Type | Has Persistent State | Typical Role | Notes |
| --- | --- | --- | --- |
| FUNCTION | No | Stateless computation (scaling, conversions, checksums) | Same inputs yield the same outputs; no instance memory |
| FUNCTION_BLOCK | Yes (instance data) | Devices, controllers, state machines, reusable behavior | Instantiated; the primary unit of reuse |
| PROGRAM | Yes | Top-level orchestration assigned to a task | Usually one per task or subsystem |
| METHOD / PROPERTY / ACTION | Via owning FB | Behavior grouping inside an FB | Methods and properties are part of the IEC 61131-3 3rd edition object-oriented extensions |
| INTERFACE | N/A | Polymorphic contract | 3rd edition; implemented via `IMPLEMENTS` |

**Languages:** Ladder Diagram (LD), Function Block Diagram (FBD), Structured Text (ST), Sequential Function Chart (SFC), and Instruction List (IL, deprecated in the 3rd edition). A common convention is ST for logic-heavy modules and state machines, LD or FBD for simple interlocks that electricians read, and SFC for strictly sequential processes. Mixing is acceptable if module boundaries are respected.

**Data organization:**

- **Structures (UDTs)** group related data into contracts.
- **Enumerations** replace magic numbers for states, modes, and commands.
- **Variable scopes**: `VAR` (local), `VAR_INPUT`, `VAR_OUTPUT`, `VAR_IN_OUT` (by reference), `VAR_GLOBAL`, and `VAR_EXTERNAL`.
- **Retentive variables** persist across power cycles. Their behavior is platform-specific.

---

### Architectural Quality Attributes

| Attribute | Architectural Technique |
| --- | --- |
| Determinism | Fixed task cycles, bounded logic, no dynamic allocation |
| Reusability | Typed library function blocks with standardized interfaces |
| Maintainability | Layering, naming conventions, single responsibility per module |
| Testability | Hardware abstraction layer, simulation mode, interface-based mocking |
| Diagnosability | Uniform status and fault structures, central alarm manager |
| Scalability | Instance arrays, configuration-driven composition |
| Safety | Physical and logical separation of safety logic from standard logic |
| Portability | Vendor-neutral core logic, thin platform adaptation layer |

---

### Layered Reference Architecture

A widely used decomposition aligns with the ISA-88 physical model (Process Cell, Unit, Equipment Module, Control Module) and the ISA-95 functional hierarchy. Commands flow down the layers and status flows up. A layer interacts only with the layer immediately below it, so a lower layer can change without rewriting upper layers.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 440" width="100%" role="img" aria-label="PLC layered software architecture">
<title>PLC Layered Software Architecture (svg_diagram)</title>
<rect x="0" y="0" width="760" height="440" fill="#ffffff" />
<text x="380" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#1a1a1a">PLC Layered Software Architecture (svg_diagram)</text>
<rect x="90" y="44" width="580" height="56" rx="6" fill="#dbeafe" stroke="#1d4ed8" stroke-width="1.5" />
<text x="380" y="68" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#1a1a1a">Line / Cell Coordination</text>
<text x="380" y="88" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">Mode management, unit orchestration, HMI/SCADA/MES interface</text>
<rect x="90" y="110" width="580" height="56" rx="6" fill="#e0e7ff" stroke="#4338ca" stroke-width="1.5" />
<text x="380" y="134" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#1a1a1a">Unit / Machine Sequencing</text>
<text x="380" y="154" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">State machines (PackML-style), recipes, phases</text>
<rect x="90" y="176" width="580" height="56" rx="6" fill="#dcfce7" stroke="#15803d" stroke-width="1.5" />
<text x="380" y="200" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#1a1a1a">Equipment Modules</text>
<text x="380" y="220" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">Coordinated device groups: pump station, conveyor zone, axis group</text>
<rect x="90" y="242" width="580" height="56" rx="6" fill="#fef9c3" stroke="#a16207" stroke-width="1.5" />
<text x="380" y="266" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#1a1a1a">Control Modules (Device Blocks)</text>
<text x="380" y="286" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">FB_Motor, FB_Valve, FB_PID, FB_Axis, interlocks, fault handling</text>
<rect x="90" y="308" width="580" height="56" rx="6" fill="#fde2e2" stroke="#b91c1c" stroke-width="1.5" />
<text x="380" y="332" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#1a1a1a">Hardware Abstraction / I/O Mapping</text>
<text x="380" y="352" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">Signal scaling, simulation switch, typed signal structures</text>
<rect x="90" y="374" width="580" height="46" rx="6" fill="#e5e7eb" stroke="#374151" stroke-width="1.5" />
<text x="380" y="402" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">Fieldbus and Physical I/O (EtherCAT, PROFINET, IO-Link, ...)</text>
<line x1="58" y1="50" x2="58" y2="414" stroke="#444444" stroke-width="2" marker-end="url(#arr)" />
<text transform="translate(34,232) rotate(-90)" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">Commands (down)</text>
<line x1="702" y1="414" x2="702" y2="50" stroke="#444444" stroke-width="2" marker-end="url(#arr)" />
<text transform="translate(734,232) rotate(-90)" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">Status (up)</text>
</svg>

The same hierarchy as a module-instance tree:

```mermaid
flowchart TD
    HMI["HMI / SCADA / MES"] <--> LINE["Line Coordinator"]
    LINE --> U1["Unit: Infeed"]
    LINE --> U2["Unit: Filler"]
    LINE --> U3["Unit: Outfeed"]
    U1 --> EM1["Equipment Module: Conveyor Zone"]
    U2 --> EM2["Equipment Module: Dosing Station"]
    U3 --> EM3["Equipment Module: Pack Station"]
    EM1 --> CM1["Control Module: Motor"]
    EM1 --> CM2["Control Module: Photo-eye"]
    EM2 --> CM3["Control Module: Valve"]
    EM2 --> CM4["Control Module: Flow PID"]
    EM3 --> CM5["Control Module: Axis"]
    CM1 --> IO["I/O Mapping Layer"]
    CM2 --> IO
    CM3 --> IO
    CM4 --> IO
    CM5 --> IO
    IO --> FB["Fieldbus / Physical I/O"]
```

**Dependency rules:**

- Upward calls are prohibited. A control module never reads or writes its parent's variables.
- Skip-level access is avoided. A unit does not directly toggle a physical output.
- Cross-module data exchange occurs only through declared interfaces.

---

### Decomposition Strategies

| Strategy | Principle | Strengths | Weaknesses |
| --- | --- | --- | --- |
| Functional (by task type) | Group by function: all motors, all alarms, all sequences | Simple for small projects | Logic for one machine section is scattered; poor reuse |
| Equipment-oriented (ISA-88 style) | Group by physical equipment hierarchy | Mirrors the plant; strong reuse; clear ownership | Requires up-front equipment modeling |
| Feature or technology-oriented | Group by capability (motion, vision, recipe handling) | Good for specialized libraries | Needs strong interface standards |
| Hybrid | Equipment hierarchy for structure, libraries for devices | Most common in practice | Needs governance to avoid drift |

**ISA-88 procedural model** (for batch and sequenced processes): Procedure → Unit Procedure → Operation → Phase. Phases are the lowest-level sequenced actions (for example "Fill" or "Heat") and map naturally to function blocks with a standard state machine.

**Single Responsibility.** Each module does one thing: a motor block drives a motor and does not decide production policy. If the description of a block needs the word "and" more than once, it should likely be split.

**Granularity heuristics:**

- Too fine: dozens of trivial blocks add call overhead and navigation burden.
- Too coarse: monolithic blocks cannot be reused or tested.
- A useful test is whether the block could be dropped into a different machine with only configuration changes.

---

### Control Module Pattern

A control module wraps a single field device and exposes a standardized contract. Common responsibilities are command arbitration (auto, manual, maintenance), interlock evaluation, feedback supervision, fault latching with reset, and status reporting.

**Standard contract structures:**

```iecst
TYPE E_Mode :
(
    MODE_AUTO        := 0,
    MODE_MANUAL      := 1,
    MODE_MAINTENANCE := 2
) UINT;
END_TYPE

TYPE E_MotorState :
(
    MS_STOPPED  := 0,
    MS_STARTING := 1,
    MS_RUNNING  := 2,
    MS_FAULTED  := 3
) UINT;
END_TYPE

TYPE ST_MotorCfg :
STRUCT
    bHasFeedback  : BOOL := TRUE;
    tStartTimeout : TIME := T#3S;   // max time to see run feedback after command
    tLossTime     : TIME := T#500MS; // tolerated feedback dropout while running
    tStopTimeout  : TIME := T#3S;   // max time feedback may persist after stop
END_STRUCT
END_TYPE

TYPE ST_MotorSts :
STRUCT
    eState           : E_MotorState;
    bRunning         : BOOL;
    bFaulted         : BOOL;
    bAvailable       : BOOL;
    bInterlockActive : BOOL;
    wFaultCode       : WORD;
END_STRUCT
END_TYPE

TYPE ST_MotorHmi :
STRUCT
    bManStart : BOOL;  // set by HMI, cleared by PLC after consumption
    bManStop  : BOOL;
    bReset    : BOOL;
END_STRUCT
END_TYPE
```

**Function block:**

```iecst
FUNCTION_BLOCK FB_Motor
VAR_INPUT
    eMode        : E_Mode;
    bAutoRun     : BOOL;   // run request from parent module
    bInterlockOk : BOOL;   // TRUE = permissive satisfied
    bFeedbackRun : BOOL;   // physical run feedback
    bReset       : BOOL;   // reset request from parent module
END_VAR
VAR_OUTPUT
    bContactor   : BOOL;   // physical output
    stSts        : ST_MotorSts;
END_VAR
VAR_IN_OUT
    stCfg        : ST_MotorCfg;
    stHmi        : ST_MotorHmi;
END_VAR
VAR
    eState       : E_MotorState := MS_STOPPED;
    bRunCmd      : BOOL;
    rtReset      : R_TRIG;
    tonStartFb   : TON;
    tonLossFb    : TON;
    tonStopFb    : TON;
END_VAR

// ---- 1. Timers and edges: executed every scan, unconditionally ----
rtReset(CLK := bReset OR stHmi.bReset);
tonStartFb(IN := (eState = MS_STARTING) AND stCfg.bHasFeedback AND NOT bFeedbackRun,
           PT := stCfg.tStartTimeout);
tonLossFb(IN := (eState = MS_RUNNING) AND stCfg.bHasFeedback AND NOT bFeedbackRun,
          PT := stCfg.tLossTime);
tonStopFb(IN := (eState = MS_STOPPED) AND stCfg.bHasFeedback AND bFeedbackRun,
          PT := stCfg.tStopTimeout);

// ---- 2. Command arbitration ----
CASE eMode OF
    MODE_AUTO:
        bRunCmd := bAutoRun;
    MODE_MANUAL:
        IF stHmi.bManStart THEN bRunCmd := TRUE;  END_IF
        IF stHmi.bManStop  THEN bRunCmd := FALSE; END_IF
    ELSE
        bRunCmd := FALSE;
END_CASE
stHmi.bManStart := FALSE;   // consume HMI one-shot requests
stHmi.bManStop  := FALSE;

// ---- 3. Interlock has priority over every command source ----
stSts.bInterlockActive := NOT bInterlockOk;
IF NOT bInterlockOk THEN
    bRunCmd := FALSE;
END_IF

// ---- 4. State transitions (no outputs written here) ----
CASE eState OF
    MS_STOPPED:
        IF tonStopFb.Q THEN
            stSts.wFaultCode := 16#0004;      // feedback present while stopped
            eState := MS_FAULTED;
        ELSIF bRunCmd THEN
            eState := MS_STARTING;
        END_IF

    MS_STARTING:
        IF NOT bRunCmd THEN
            eState := MS_STOPPED;
        ELSIF (NOT stCfg.bHasFeedback) OR bFeedbackRun THEN
            eState := MS_RUNNING;
        ELSIF tonStartFb.Q THEN
            stSts.wFaultCode := 16#0001;      // start feedback timeout
            eState := MS_FAULTED;
        END_IF

    MS_RUNNING:
        IF NOT bRunCmd THEN
            eState := MS_STOPPED;
        ELSIF tonLossFb.Q THEN
            stSts.wFaultCode := 16#0002;      // feedback lost while running
            eState := MS_FAULTED;
        END_IF

    MS_FAULTED:
        // Reset accepted only when no run request is pending (prevents auto-restart)
        IF rtReset.Q AND NOT bRunCmd THEN
            stSts.wFaultCode := 16#0000;
            eState := MS_STOPPED;
        END_IF
END_CASE

// ---- 5. Outputs derived from the (new) state ----
bContactor := (eState = MS_STARTING) OR (eState = MS_RUNNING);

// ---- 6. Status publication ----
stSts.eState     := eState;
stSts.bRunning   := (eState = MS_RUNNING);
stSts.bFaulted   := (eState = MS_FAULTED);
stSts.bAvailable := (eMode = MODE_AUTO) AND bInterlockOk AND (eState <> MS_FAULTED);
stHmi.bReset     := FALSE;
```

**Design notes:**

- Transitions and output logic are separated, so each output is written in exactly one place.
- Timers are called unconditionally each scan, because a timer not called does not progress on most runtimes.
- A fault reset does not restart the motor automatically.
- Standard-PLC interlocks in this block are not a substitute for a safety function. Emergency stop and protective-stop logic belongs in the safety layer (see Safety Separation).

**Example**: behavior trace at a 10 ms task cycle, in Auto mode with feedback supervision enabled:

| Scan | bAutoRun | bFeedbackRun | State After Scan | bContactor | Note |
| --- | --- | --- | --- | --- | --- |
| 1 | TRUE | FALSE | MS_STARTING | TRUE | Run command accepted; output energized |
| 2 | TRUE | FALSE | MS_STARTING | TRUE | Start timeout timer running |
| 3 | TRUE | TRUE | MS_RUNNING | TRUE | Feedback confirmed |
| 4 | TRUE | TRUE | MS_RUNNING | TRUE | Steady state |
| 5 | FALSE | TRUE | MS_STOPPED | FALSE | Stop request |
| n (feedback never arrives within 3 s) | TRUE | FALSE | MS_FAULTED | FALSE | `wFaultCode = 16#0001` |

**Output**: the trace shows state changes and output changes within the same scan, which follows from deriving outputs after the transition logic.

---

### Interface Contracts

#### Cmd / Sts / Cfg separation

Every module interface is divided into four concerns:

- **Command**: what the parent wants (inputs).
- **Status**: what the module reports (outputs).
- **Configuration**: static parameters (a `VAR_IN_OUT` struct or a `VAR_INPUT` constant block).
- **HMI/Service**: operator and maintenance interaction (a separate struct, so its access rights can differ).

#### Parameter passing

| Mechanism | Use When | Caution |
| --- | --- | --- |
| `VAR_INPUT` / `VAR_OUTPUT` | Scalar signals and small structs | Copy semantics for inputs may add overhead for large structs |
| `VAR_IN_OUT` | Large structs, shared HMI blocks, configuration | By reference; the caller must supply a valid variable |
| Global variables | Process image, HMI-bound tags | Overuse creates hidden coupling; restrict to boundary layers |
| Direct instance access (`fbX.stSts`) | Reading a child's status | Value reflects the last call; call order matters |

#### Interface-based polymorphism (IEC 61131-3 3rd edition)

Where the runtime supports object-oriented extensions (for example CODESYS and TwinCAT 3), interfaces allow a manager to handle different device types uniformly. Declaration layout is vendor-specific (some IDEs store methods as separate editor objects).

```iecst
INTERFACE I_Actuator
    METHOD Enable : BOOL
    END_METHOD
    METHOD Disable : BOOL
    END_METHOD
    PROPERTY IsFaulted : BOOL
    END_PROPERTY
END_INTERFACE

FUNCTION_BLOCK FB_MotorDevice IMPLEMENTS I_Actuator
// ... implementation of Enable, Disable, IsFaulted ...
END_FUNCTION_BLOCK

FUNCTION_BLOCK FB_ValveDevice IMPLEMENTS I_Actuator
// ... implementation ...
END_FUNCTION_BLOCK
```

A coordinator can then hold `ARRAY[1..n] OF I_Actuator` and iterate over mixed devices. Interface references must be assigned before use, and calling through an unassigned interface reference is a runtime error on most platforms. Platforms without OOP (for example Siemens S7 in classic TIA Portal projects, Rockwell Logix) achieve similar results with standardized struct layouts and consistent naming. [Inference: OOP feature availability changes between product generations; confirm for your firmware and IDE version.]

#### Data consistency across tasks

When two tasks at different priorities exchange multi-word structures, a preempted write can be read half-updated (tearing). Mitigations, whose applicability varies by platform:

- Exchange data through a single task whenever possible.
- Use a handshake or a sequence counter: the writer increments a counter before and after writing, and the reader discards data when the counter is odd or changed.
- Use runtime-provided atomic copy or buffered-exchange mechanisms where available.

---

### Unit Sequencing and State Machines

Unit-level logic is expressed as an explicit state machine. A recognized standard model is PackML (ISA-TR88.00.02), which defines states, modes, and commands for packaging machines and is widely reused for other discrete machinery. The simplified subset below shows the principal states.

```mermaid
stateDiagram-v2
    [*] --> Stopped
    Stopped --> Resetting : Reset
    Resetting --> Idle : State complete
    Idle --> Starting : Start
    Starting --> Execute : State complete
    Execute --> Completing : Production complete
    Completing --> Complete : State complete
    Complete --> Resetting : Reset
    Execute --> Holding : Hold
    Holding --> Held : State complete
    Held --> Unholding : Unhold
    Unholding --> Execute : State complete
    Execute --> Stopping : Stop
    Holding --> Stopping : Stop
    Held --> Stopping : Stop
    Stopping --> Stopped : State complete
    Execute --> Aborting : Abort or fault
    Starting --> Aborting : Abort or fault
    Aborting --> Aborted : State complete
    Aborted --> Clearing : Clear
    Clearing --> Stopped : State complete
```

**Acting vs. waiting states.** In PackML terminology, acting states (Starting, Stopping, Completing) perform work and end with a "State Complete" event, while waiting states (Idle, Held, Complete, Stopped, Aborted) hold until a command arrives.

**Implementation pattern.** Use an enumeration for the state, a `CASE` block for transitions, and derive outputs separately. Example of a compact conveyor unit that composes the motor block:

```iecst
TYPE E_UnitCmd : (UC_NONE := 0, UC_START := 1, UC_STOP := 2, UC_RESET := 3) UINT;
END_TYPE

TYPE E_UnitState :
(
    US_STOPPED := 0,
    US_STARTING := 1,
    US_EXECUTE := 2,
    US_STOPPING := 3,
    US_ABORTED := 4
) UINT;
END_TYPE

FUNCTION_BLOCK FB_ConveyorUnit
VAR_INPUT
    eMode       : E_Mode;
    eCmd        : E_UnitCmd;
    bEnergyOk   : BOOL;      // permissive from the safety layer (read-only status)
    bMotorRunFb : BOOL;
END_VAR
VAR_OUTPUT
    eState      : E_UnitState := US_STOPPED;
    bMotorOut   : BOOL;
END_VAR
VAR_IN_OUT
    stMotorCfg  : ST_MotorCfg;
    stMotorHmi  : ST_MotorHmi;
END_VAR
VAR
    fbMotor     : FB_Motor;
    bRunRequest : BOOL;
END_VAR

CASE eState OF
    US_STOPPED:
        bRunRequest := FALSE;
        IF (eCmd = UC_START) AND bEnergyOk THEN
            eState := US_STARTING;
        END_IF

    US_STARTING:
        bRunRequest := TRUE;
        IF fbMotor.stSts.bFaulted OR NOT bEnergyOk THEN
            eState := US_ABORTED;
        ELSIF fbMotor.stSts.bRunning THEN
            eState := US_EXECUTE;
        END_IF

    US_EXECUTE:
        bRunRequest := TRUE;
        IF fbMotor.stSts.bFaulted OR NOT bEnergyOk THEN
            eState := US_ABORTED;
        ELSIF eCmd = UC_STOP THEN
            eState := US_STOPPING;
        END_IF

    US_STOPPING:
        bRunRequest := FALSE;
        IF NOT fbMotor.stSts.bRunning THEN
            eState := US_STOPPED;
        END_IF

    US_ABORTED:
        bRunRequest := FALSE;
        IF (eCmd = UC_RESET) AND bEnergyOk THEN
            eState := US_STOPPED;
        END_IF
END_CASE

fbMotor(eMode        := eMode,
        bAutoRun     := bRunRequest,
        bInterlockOk := bEnergyOk,
        bFeedbackRun := bMotorRunFb,
        bReset       := (eCmd = UC_RESET),
        stCfg        := stMotorCfg,
        stHmi        := stMotorHmi);
bMotorOut := fbMotor.bContactor;
```

Because the child block is called after the state logic, the unit reads the motor status from the previous scan, which is a deterministic one-scan latency. Calling order can be inverted if the opposite behavior is wanted, but the choice should be made consistently across a library.

**State-machine guidelines:**

- Every state has an explicit exit for fault or abort conditions.
- No state relies on a transient event that may be missed. Commands are latched or edge-detected.
- Expose the state as an enumeration to the HMI and diagnostics.
- SFC is appropriate for strictly linear sequences, but `CASE`-based machines are easier to diff, review, and test in text form.

---

### Mode Management and Command Arbitration

Operating modes determine who may command equipment:

| Mode | Command Source | Typical Constraints |
| --- | --- | --- |
| Auto | Sequencer / parent module | Interlocks fully enforced |
| Manual | Operator via HMI | Interlocks enforced; sequences inhibited |
| Maintenance | Technician via service HMI | Restricted access; some interlocks may be bypassed only through explicitly designed and authorized mechanisms |
| Simulation | Simulated I/O | Physical outputs disabled |

**Rules:**

- A single owner of the mode variable exists per scope (machine, unit, or device). Mode changes are processed at defined points.
- Mode transitions are conditioned on safe states (for example only from Stopped).
- Interlock evaluation sits above command sources, so no command path (including manual) can bypass it.
- Bypass features are access-controlled, logged, time-limited where possible, and never applied to safety functions.

---

### Hardware Abstraction and Signal Conditioning

An I/O mapping layer is the only place where physical addresses appear. It converts raw signals to typed, scaled, validated process variables and provides a simulation path.

```iecst
FUNCTION F_ScaleLinear : REAL
VAR_INPUT
    rRaw    : REAL;
    rRawMin : REAL;
    rRawMax : REAL;
    rEngMin : REAL;
    rEngMax : REAL;
END_VAR

IF rRawMax = rRawMin THEN
    F_ScaleLinear := rEngMin;      // guard against division by zero
    RETURN;
END_IF
F_ScaleLinear := rEngMin + (rRaw - rRawMin) * (rEngMax - rEngMin) / (rRawMax - rRawMin);
```

The scaling relation is:

$$y = y_{min} + (x - x_{min})\,\frac{y_{max} - y_{min}}{x_{max} - x_{min}}$$

For a 4-20 mA transmitter measured as a raw count, wire-break detection is typically implemented by checking whether the raw value falls below the 4 mA equivalent minus a tolerance, and flagging the signal invalid. Exact count ranges depend on the analog module.

**I/O mapping program sketch:**

```iecst
PROGRAM PRG_IoMap
VAR
    rTankLevel : REAL;
END_VAR

// Inputs: physical -> logical
IF GVL_Sim.bEnable THEN
    GVL_Process.bConv1RunFb := GVL_Sim.bConv1RunFb;
ELSE
    GVL_Process.bConv1RunFb := GVL_Hw.xDI_Conv1_RunFb;
END_IF

rTankLevel := F_ScaleLinear(rRaw := INT_TO_REAL(GVL_Hw.iAI_TankLevel),
                            rRawMin := 0.0, rRawMax := 27648.0,
                            rEngMin := 0.0, rEngMax := 5.0);
GVL_Process.rTankLevel_m := LIMIT(0.0, rTankLevel, 5.0);

// Outputs: logical -> physical (disabled in simulation)
GVL_Hw.xDO_Conv1_Contactor := GVL_Process.bConv1Cmd AND NOT GVL_Sim.bEnable;
```

The 27648 count is a typical full-scale value for some Siemens analog modules and is only an illustration. Use your module's documented range.

**Benefits:** hardware swaps change one program, simulation and offline testing become possible, and the same device library runs against real or virtual I/O.

---

### Task Configuration and Scheduling

PLC runtimes schedule POUs through tasks, which may be cyclic, event-driven, or free-running, each with a priority and (usually) a watchdog.

| Task (example) | Cycle | Relative Priority | Typical Content |
| --- | --- | --- | --- |
| Fast / Motion | 1 ms | Highest | Motion control, high-speed counters |
| Main | 10 ms | Medium | I/O mapping, devices, sequences |
| Background | 100 ms | Low | Alarm aggregation, trending, recipe handling |
| Free-running | Not fixed | Lowest | Logging, non-critical diagnostics |

These values are illustrative and not prescriptive.

CPU utilization of a set of periodic tasks is:

$$U = \sum_{i=1}^{n} \frac{C_i}{T_i}$$

where $C_i$ is the execution time and $T_i$ the period of task $i$. For fixed-priority preemptive scheduling, the Liu-Layland bound $U \le n(2^{1/n} - 1)$ is a well-known sufficient schedulability test. [Inference: its applicability to a specific PLC runtime depends on how that runtime schedules tasks, handles I/O, and consumes system overhead, so measure on target hardware.] A common practice is to keep a margin of headroom (often well below full utilization) so that bursts such as communication handling do not cause watchdog trips.

**Guidelines:**

- Assign each POU to exactly one task. Avoid calling the same instance from two tasks.
- Keep fast tasks small and free of communications and string handling.
- Monitor actual cycle time, jitter, and maximum cycle time as runtime diagnostics. Vendors expose these differently.
- Avoid dependence on exact task phase relationships, which can vary with load.

---

### Alarms and Diagnostics Architecture

Devices should not each implement their own alarm logic or screen messages. A common pattern is:

1. Each module exposes a fault code and a fault flag in its status structure.
2. A central **alarm manager** polls or receives those statuses, assigns priority, timestamps events, handles acknowledgment and shelving, and publishes an alarm list to the HMI or SCADA.
3. Fault codes are defined in a shared catalog with severity, text identifier, and recommended action.

```iecst
TYPE ST_AlarmEvent :
STRUCT
    dwId        : DWORD;      // unique alarm identifier from the catalog
    eSeverity   : UINT;       // 1 = info ... 4 = critical
    bActive     : BOOL;
    bAcked      : BOOL;
    dtRaised    : DATE_AND_TIME;
    sSource     : STRING(40); // module instance path
END_STRUCT
END_TYPE
```

**Practices:**

- Use first-out detection for cascading faults so that the root cause is distinguishable from consequences.
- ISA-18.2 (IEC 62682) provides alarm management lifecycle guidance, including rationalization and performance metrics such as alarm rate.
- Separate alarms (need operator action) from events and messages (information only).
- Provide module-level diagnostics (state, last fault code, counters like starts and runtime hours) for predictive maintenance.

---

### Parameters, Recipes, and Persistence

| Data Class | Examples | Lifetime | Typical Storage |
| --- | --- | --- | --- |
| Machine configuration | Axis limits, device addresses, timeouts | Commissioning | Persistent/retain variables, configuration files |
| Recipe / product data | Setpoints per product | Per product change | Recipe database or structured data block, loaded on demand |
| Operational counters | Starts, hours, counts | Continuous | Retentive memory |
| Runtime state | State machine states, handshake flags | Per run | Non-retentive; defined re-initialization behavior |

**Guidelines:**

- Define explicit initialization on cold start, warm start, and download, and test each. Retention semantics are platform-specific.
- Validate loaded recipes (range, consistency) before activating them.
- Separate configuration structures from runtime state so a configuration can be exported or imported without side effects.
- Version configuration structures, so that library upgrades can migrate stored data.

---

### Safety Separation

Safety functions (emergency stop, guard monitoring, safe torque off, light curtains) must be implemented in a safety-rated controller or safety program certified for the required integrity level (SIL per IEC 61508 or Performance Level per ISO 13849-1), using certified function blocks such as the PLCopen Safety libraries or the vendor's certified library.

**Architectural rules:**

- Keep safety code in a physically or logically separate program and task, with controlled access to modify and a separate checksum or signature.
- Pass information from safety to standard logic as read-only status (for example "safety circuit OK"). Standard logic must not write safety variables.
- Do not rely on the standard program's interlocks to satisfy a risk-reduction requirement.
- Treat the safety layer's output as a permissive, as in the `bEnergyOk` input above.

---

### Communication and Integration Boundaries

| Concern | Typical Technologies | Architectural Placement |
| --- | --- | --- |
| Field devices | EtherCAT, PROFINET, EtherNet/IP, IO-Link | I/O mapping layer |
| Motion | PLCopen Motion Control function blocks (for example MC_Power, MC_MoveAbsolute) | Equipment module or device library |
| Vertical integration | OPC UA (including OPC UA for Machinery), MQTT | Dedicated gateway module in the background task |
| HMI/SCADA | Tag-based or structure-based exposure | Boundary structs: the only global data exposed |
| Machine-to-machine | PackML tag structures, handshake protocols | Line coordination layer |

**Principles:**

- Isolate each protocol behind an adapter FB, so replacing it does not touch device or unit logic.
- Communications failures must degrade gracefully, and the machine must define its behavior on lost connection (hold, continue, or stop).
- Expose a curated interface structure to external systems rather than raw internal variables.

---

### Platform Mapping

The architectural concepts map to each vendor's constructs as follows. Names and features depend on product versions.

| Concept | Siemens TIA Portal | Rockwell Studio 5000 | Beckhoff TwinCAT 3 | CODESYS |
| --- | --- | --- | --- | --- |
| Scheduling | Organization Blocks (OB) | Tasks (continuous, periodic, event) | PLC tasks with cycle times | Task configuration |
| Reusable stateful block | Function Block (FB) with instance DB or multi-instance | Add-On Instruction (AOI) or UDT with routines | Function Block (OOP supported) | Function Block (OOP supported) |
| Stateless routine | Function (FC) | Subroutine / Function | Function | Function |
| Data contract | PLC data type (UDT) | User-Defined Type | STRUCT | STRUCT |
| Global data | Global DBs | Controller-scoped tags | GVL | GVL |
| Reuse / library | Global or project libraries with type versioning | Add-On Instruction import, shared projects | Libraries (PLC library manager) | Library Manager |
| Interfaces / inheritance | Limited in classic SCL projects [verify for your version] | Not available in standard Logix model | Supported | Supported |

---

### Naming, Coding Standards, and Library Governance

**Naming conventions** (choose one and enforce it):

- Type prefixes: `FB_`, `ST_` for structs, `E_` for enums, `I_` for interfaces, `GVL_` for global variable lists.
- Variable prefixes for data type (`b` BOOL, `i` INT, `r` REAL, `t` TIME, `e` enum, `st` struct, `fb` FB instance) are common in CODESYS/TwinCAT communities, but this is a convention, not a standard.
- Encode equipment hierarchy in instance names (for example `Filler_Dosing_Valve01`).

**Standards and rules:**

- PLCopen publishes coding guidelines for IEC 61131-3 and a set of static-analysis-oriented rules.
- Prohibit or restrict `JUMP`, global write access, hidden side effects in functions, and implicit type conversions.
- Initialize all variables explicitly, and avoid magic numbers by using constants and enumerations.
- Document each library block's contract: inputs, outputs, state behavior, fault codes, and scan-order assumptions.

**Library governance:**

- Library blocks are versioned (semantic versioning is a practical choice), with changelogs and compatibility notes.
- Applications reference a specific library version. Upgrades are deliberate and regression-tested.
- Customer-specific logic stays out of the shared library and is added as specialization or configuration.

---

### Testing, Simulation, and Version Control

#### Test strategy

| Level | Target | Approach |
| --- | --- | --- |
| Unit | Function blocks | Drive inputs, assert outputs and states using a PLC test framework (examples: CODESYS Test Manager, TcUnit for TwinCAT) |
| Integration | Module compositions | Run units against the simulated I/O layer |
| System / virtual commissioning | Full machine logic | Couple the PLC (real or emulated) to a plant simulation model |
| Acceptance | Real machine | Factory and site acceptance tests |

Because device blocks have no direct hardware access, they can be exercised entirely with simulated inputs. A unit test for the earlier motor block would, for example, assert that the state becomes `MS_FAULTED` with `wFaultCode = 16#0001` when run feedback is withheld longer than `tStartTimeout`.

#### Version control

- Store source in text-friendly formats: TwinCAT stores POUs in XML-based files, CODESYS and others can export PLCopen XML, and Siemens offers export mechanisms such as the Openness API and a Version Control Interface. [Unverified: capabilities vary by TIA Portal version.]
- Use branching, code review, and tagged releases the same way as general software.
- Binary project files hinder diffing, so prefer export-based workflows where the platform needs them.
- Continuous integration for PLC code typically covers static analysis, build or compile checks, and automated unit tests on a simulator or soft-PLC.

---

### Anti-Patterns

| Anti-Pattern | Problem | Remedy |
| --- | --- | --- |
| Monolithic main program | Unreadable, untestable, no reuse | Decompose by equipment hierarchy |
| Global variable web | Hidden coupling; any module can write anything | Typed interfaces; restrict globals to boundaries |
| Copy-paste devices | Fixes must be applied in every copy | Library function blocks with instances |
| Output written from many places | Race between writers; undefined final value | Single writer per output |
| Blocking constructs (loops waiting on inputs) | Scan-time overrun, watchdog trip | Timers and state machines |
| Mixed concerns (device block deciding production logic) | Blocks cannot be reused | Single responsibility |
| Safety logic mixed into standard logic | Certification and change-control problems | Separate safety program |
| Magic numbers for states/modes | Opaque code | Enumerations and constants |
| Timers called conditionally | Timers fail to reset or progress | Call every scan |
| Auto-restart after fault reset | Unexpected machine motion | Require re-issued command after reset |

---

### Metrics and Review Checklist

**Structural metrics (indicative, not absolute):**

- **Coupling**: count of external variables a module reads or writes. Lower is better.
- **Cohesion**: whether all logic in a module serves one purpose.
- **Cyclomatic complexity**: branches per POU, where a high value signals a need to split.
- **Worst-case scan time and utilization**: measured per task on target hardware.

**Review checklist:**

- Is every physical address referenced in exactly one place?
- Does every module have a documented contract (command, status, configuration)?
- Does every state machine define fault and abort paths?
- Can every device block run in simulation without hardware?
- Are tasks, priorities, and watchdogs documented and measured?
- Are safety functions isolated and communicated to standard logic as read-only status?
- Is initialization behavior defined and tested for cold start, warm start, and download?

---

### Worked Example: Packaging Cell Project Structure

A representative project organization for a three-unit packaging cell:

```plaintext
PackagingCell/
├── Libraries/                 (versioned, shared)
│   ├── DeviceLib/
│   │   ├── FB_Motor
│   │   ├── FB_Valve
│   │   ├── FB_PidLoop
│   │   └── Types (ST_*, E_*)
│   ├── PackML/
│   │   └── FB_PackMLStateModel
│   └── Util/
│       └── F_ScaleLinear, FB_AlarmManager
├── Application/
│   ├── Hardware/
│   │   └── PRG_IoMap, GVL_Hw, GVL_Sim
│   ├── Units/
│   │   ├── FB_InfeedUnit
│   │   ├── FB_FillerUnit
│   │   └── FB_OutfeedUnit
│   ├── Line/
│   │   └── FB_LineCoordinator
│   ├── Interface/
│   │   └── GVL_Hmi, GVL_Scada   (boundary structs)
│   └── Safety/
│       └── PRG_Safety           (separate program/task)
└── Tasks/
    ├── Task_Main   10 ms: PRG_IoMap -> PRG_Line -> PRG_Outputs
    └── Task_BG    100 ms: FB_AlarmManager, recipes, comms adapters
```

**Top-level program in the main task:**

```iecst
PROGRAM PRG_Line
VAR
    fbInfeed  : FB_ConveyorUnit;
    stCfgConv : ST_MotorCfg;
END_VAR

// 1. Inputs already mapped by PRG_IoMap earlier in the task
// 2. Line coordination decides commands for units
fbInfeed(eMode       := GVL_Machine.eMode,
         eCmd        := GVL_Line.eInfeedCmd,
         bEnergyOk   := GVL_Safety.bEnergyOk,
         bMotorRunFb := GVL_Process.bConv1RunFb,
         stMotorCfg  := stCfgConv,
         stMotorHmi  := GVL_Hmi.stConv1);

// 3. Outputs staged to the mapping layer
GVL_Process.bConv1Cmd := fbInfeed.bMotorOut;
```

The call order in the task (input mapping, then logic, then output staging) gives a clear, predictable data flow in each scan.

---

**Key Points**

- A PLC program is a cyclic, deterministic system, so architecture must account for scan order, task timing, and non-blocking logic.
- Layer the software (I/O abstraction, control modules, equipment modules, units, line) with strict one-directional command flow and upward status flow.
- Decompose by equipment and responsibility (ISA-88 style) rather than by instruction type, and build reusable, versioned function-block libraries.
- Standardize module contracts as command, status, configuration, and HMI structures, and separate transition logic from output logic in state machines.
- Isolate hardware access, protocols, and safety logic behind dedicated layers so they can be changed, simulated, or certified independently.
- Define tasks, priorities, and data-exchange rules deliberately, and measure scan time on target hardware.
- Treat PLC code as software: apply naming standards, static analysis, unit and simulation testing, version control, and library governance.
- Behavior of retentive memory, OOP features, task scheduling, and tooling varies by vendor and firmware, so verify against your platform's documentation.

**Conclusion**

Effective PLC architecture applies software engineering discipline within the constraints of real-time, hardware-coupled control. Layered structure, equipment-oriented modularization, explicit interfaces, and state-machine-based sequencing yield systems that are easier to commission, diagnose, extend, and reuse, while separation of safety and hardware concerns limits the blast radius of change. These practices scale from a single machine to multi-line plants and underpin modern approaches such as virtual commissioning and continuous integration for automation code.

**Related Topics**

- IEC 61131-3 Object-Oriented Programming (methods, inheritance, interfaces)
- ISA-88 Batch Control and Physical/Procedural Models
- PackML State Model and Machine Mode Standards
- PLCopen Motion Control and Safety Function Block Libraries
- Hardware Abstraction and Simulation Layers
- Alarm Management (ISA-18.2 / IEC 62682)
- Unit Testing and CI/CD for PLC Code (TcUnit, CODESYS Test Manager)
- Virtual Commissioning and Digital Twins
- OPC UA for Machinery and Vertical Integration
- Functional Safety Programming (IEC 61508, ISO 13849-1)
- Real-Time Task Scheduling and Scan-Time Analysis
- Recipe and Parameter Management