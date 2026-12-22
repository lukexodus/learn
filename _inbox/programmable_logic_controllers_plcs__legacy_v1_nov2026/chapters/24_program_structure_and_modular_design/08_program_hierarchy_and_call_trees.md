## Program Hierarchy and Call Trees

A PLC program is rarely one large block of logic. It is a structured set of Program Organization Units (POUs) that call one another. The relationships between them form a **program hierarchy** (how the project is organized and scheduled) and a **call tree** (which unit invokes which, and in what order). Understanding both is essential for predictable scan time, maintainability, reuse, testing, and diagnostics.

### Foundational Concepts

**Program Organization Unit (POU):** the smallest independently declarable, reusable unit of PLC code under IEC 61131-3. There are three classic kinds:

- **PROGRAM:** the top-level unit, bound to a task. It has its own persistent data and can instantiate function blocks.
- **FUNCTION_BLOCK (FB):** a reusable unit with internal state. Each instance keeps its own memory between scans.
- **FUNCTION (FC):** a stateless unit. Outputs depend only on current inputs, and it has no instance memory.

**Program hierarchy:** the structural containment and scheduling relationship. Under IEC 61131-3 the top-down structure is:

$$\text{Configuration} \rightarrow \text{Resource} \rightarrow \text{Task} \rightarrow \text{Program} \rightarrow \text{FB / FC} \rightarrow \text{Action / Method}$$

**Call tree:** a directed graph $G = (V, E)$ in which each node $v \in V$ is a POU and each edge $(a, b) \in E$ means "POU $a$ invokes POU $b$". The root is the entry point scheduled by a task, and the leaves are POUs that call nothing.

**Call tree vs. instance tree:**

- The *call tree* is defined over POU **types**: FB_ConveyorCM calls FB_MotorDriver.
- The *instance tree* is defined over **instances**: `fbInfeedConv` and `fbAccumConv` are two separate instances of FB_ConveyorCM, each with its own `fbDrive` instance and memory.
- Memory allocation follows the instance tree. Code reuse and static analysis follow the call tree.

**Key Points**

- The call tree must be acyclic. IEC 61131-3 does not provide for recursive POU invocation, and most runtimes either reject it at compile time or leave it unsupported (behavior varies by vendor and version).
- Every call tree has at least one root per task, and a project usually has several roots (cyclic task, startup task, interrupt or event tasks).
- The call tree determines execution order, data latency, scan-time cost, and stack usage.

### IEC 61131-3 Project Hierarchy

```mermaid
flowchart TD
    CFG["Configuration"]
    RES["Resource (CPU)"]
    T1["Task: Fast Cyclic 10 ms"]
    T2["Task: Slow Cyclic 100 ms"]
    T3["Task: Event / Interrupt"]
    P1["PROGRAM Motion_Main"]
    P2["PROGRAM Line_Main"]
    P3["PROGRAM Diagnostics_Main"]
    P4["PROGRAM Fault_Handler"]
    F1["FB_AxisControl"]
    F2["FB_LineCoordinator"]
    F3["FB_AlarmManager"]
    FC1["FC_ScaleAnalog"]

    CFG --> RES
    RES --> T1
    RES --> T2
    RES --> T3
    T1 --> P1
    T2 --> P2
    T2 --> P3
    T3 --> P4
    P1 --> F1
    P2 --> F2
    P3 --> F3
    F2 --> FC1
    F1 --> FC1
```

**Explanation:**

- A **configuration** represents the whole PLC system. A **resource** typically maps to one CPU.
- **Tasks** define *when* programs execute (periodically, on an event, or free-running).
- A **program** is bound to a task. The runtime calls it, and it is *not* called by other programs under the IEC model.
- Below the program, FBs and FCs form the actual call tree through explicit invocations.

### Vendor Terminology Mapping

| Concept | IEC 61131-3 | Siemens (TIA Portal / STEP 7) | Rockwell (Studio 5000 Logix) | CODESYS / TwinCAT |
| --- | --- | --- | --- | --- |
| Scheduled entry point | PROGRAM bound to a task | Organization Block (OB1, cyclic-interrupt OBs, startup OBs) | Task → Program → Main routine | PLC_PRG / MAIN assigned in task configuration |
| Stateless reusable unit | FUNCTION | Function (FC) | Routine called via `JSR` with parameters | FUNCTION |
| Stateful reusable unit | FUNCTION_BLOCK | Function Block (FB) with instance data block | Add-On Instruction (AOI) | FUNCTION_BLOCK |
| Shared data | VAR_GLOBAL | Global Data Block | Controller-scoped tags | Global Variable List (GVL) |
| Scheduling mechanism | Task (cyclic, event, free-running) | OB types by priority | Continuous, periodic, or event task | Task (cyclic, free-running, event, external) |

**Important structural differences (verify against your platform's documentation):**

- **Rockwell Logix:** programs are scheduled by tasks and *cannot be called by other programs*. Only routines inside a program call each other via `JSR`, so the hierarchy is Task → Program → Routine, plus AOIs.
- **Siemens:** OBs are invoked by the operating system. FCs and FBs are called from OBs or from other FCs and FBs. Maximum call nesting depth and local-stack size are CPU-specific.
- **CODESYS-based systems:** a PROGRAM may also be called from another POU in many implementations. Treat this as a vendor extension rather than a portable pattern.

### Layered Hierarchy Architecture

A well-structured PLC project organizes POUs into layers. Each layer calls only the layer beneath it.

| Layer | Typical Role | Typical POU Kind | Example |
| --- | --- | --- | --- |
| 0 – Entry | Orchestration, call ordering | PROGRAM / OB / Main routine | `Main` |
| 1 – Area / Unit | Coordinates equipment for a process stage | FB | `FB_InfeedUnit`, `FB_FillerUnit` |
| 2 – Equipment / Control Module | Controls one device group or device | FB | `FB_ConveyorCM`, `FB_ValveCM` |
| 3 – Driver / Utility | Low-level, highly reusable logic | FB / FC | `FB_MotorDriver`, `FC_ScaleAnalog` |
| I/O mapping | Binds physical I/O to structured data | Program section or FB | `GVL_IO` mapping |

This layering corresponds loosely to the ISA-88 physical model (area, unit, equipment module, control module). The ISA-88 terms are a design vocabulary, not a requirement of IEC 61131-3.

**Layering rules:**

1. **Downward calls only.** A lower layer never invokes a higher layer.
2. **No peer cycles.** Two POUs must never call each other, directly or transitively.
3. **Data through interfaces.** Pass information via declared inputs, outputs, and in-out parameters, not via hidden global variables.
4. **Single responsibility.** Each node does one clearly nameable job.
5. **Thin orchestrators.** Upper layers sequence calls and route data. Detailed logic belongs below.

### Call Tree Structure and Metrics

**Basic terms:**

| Term | Definition |
| --- | --- |
| **Root** | Entry POU scheduled by a task |
| **Leaf** | POU that calls no other POU |
| **Depth** | Number of edges on the longest root-to-node path |
| **Fan-out** | Number of distinct POUs a node calls |
| **Fan-in** | Number of distinct POUs that call a node |
| **Call multiplicity** | Number of times a caller invokes the same callee per scan |

**Interpreting fan-in and fan-out:**

- **High fan-in:** a shared utility (a motor driver, scaling function, or debouncer). A defect there propagates widely, so these POUs deserve the strictest testing and change control.
- **High fan-out:** an orchestrator, or a "god block" that does too much. It is acceptable at the entry layer and a design smell deep in the tree.
- A commonly cited software-engineering structural complexity measure (Henry and Kafura) is $(\text{fan-in} \times \text{fan-out})^2$ per module. Its usefulness for PLC code is [Inference]. It is best used for relative comparison within one project.

**Worst-case execution time along the tree.** For a node $n$ with self-execution time $T_{self}(n)$ and callees $c$ called $k_c$ times each:

$$T_{wc}(n) = T_{self}(n) + \sum_{c \in \text{callees}(n)} k_c \cdot T_{wc}(c)$$

**Scan-time budget:**

$$T_{scan} = T_{in} + \sum_{i=1}^{m} T_{wc}(r_i) + T_{out} + T_{ovh}$$

where $r_i$ are the root POUs executed in the cycle, $T_{in}$ and $T_{out}$ are input and output processing times, and $T_{ovh}$ covers communications and system overhead.

**Stack usage along the deepest path.** For a root-to-leaf path $p$:

$$S_{max} = \max_{p} \sum_{v \in p} S_{local}(v)$$

where $S_{local}(v)$ is the temporary (stack or local) memory required by POU $v$. Whether instance data lives on the stack or in static instance memory depends on the runtime.

### Execution Semantics of the Call Tree

**Depth-first, sequential traversal.** Within one task execution, the runtime enters the root POU. At each call statement, execution transfers to the callee, runs it to completion, and returns. The tree is therefore traversed depth-first in the order the calls are written.

```mermaid
sequenceDiagram
    participant Task as Task Scheduler
    participant Main as Main
    participant Infeed as FB_InfeedUnit
    participant Conv as FB_ConveyorCM
    participant Drv as FB_MotorDriver

    Task->>Main: Start cycle (inputs latched)
    Main->>Infeed: Call fbInfeed
    Infeed->>Conv: Call fbInfeedConv
    Conv->>Drv: Call fbDrive
    Drv-->>Conv: Return xOutput, xFault
    Conv-->>Infeed: Return xMotorCmd, xFault
    Infeed-->>Main: Return xFault, xBottlePresent
    Main-->>Task: Cycle complete (outputs written)
```

**Consequences of this model:**

1. **Execution order defines data latency.** If POU A (called first) produces a value that POU B (called later) reads in the same scan, B sees the *current* value. If B is called *before* A, B sees A's value from the *previous* scan, which adds one scan of delay.
2. **Instance state is persistent.** An FB instance retains its internal variables (timers, edge detectors, state machines) between scans. A FUNCTION does not.
3. **A POU that is not called does not execute.** Timers and edge-detection inside an FB instance that is skipped by a conditional call stop updating. Treat conditional invocation carefully (see the pitfalls below).
4. **Calls are synchronous.** Control returns to the caller only after the callee finishes. Parallelism comes from multiple tasks, not from calls.
5. **EN/ENO (graphical languages).** In Ladder and Function Block Diagram, a callee box can be enabled by `EN`, and `ENO` signals successful execution. The exact skip semantics for a disabled FB differ between implementations, so check your platform.

**Tasks, priorities, and multiple trees.** A real project holds a *forest* of call trees, one per root:

| Root Type | Typical Trigger | Typical Use |
| --- | --- | --- |
| Cyclic fast task | Fixed period (e.g., 1–10 ms) | Motion, high-speed I/O, interlocks |
| Cyclic slow task | Fixed period (e.g., 50–500 ms) | Sequencing, process control, diagnostics |
| Startup / initialization | CPU start or mode change | Parameter initialization, reset of state |
| Event / interrupt | Hardware or software event | Time-critical response, fault capture |
| Free-running / continuous | Re-executes as soon as it finishes | Background tasks, low-priority work |

Higher-priority tasks can preempt lower-priority ones. Data shared between call trees in different tasks requires consistency protection (e.g., copying through a defined buffer or using atomic-safe data sizes), and preemption behavior varies by platform.

### Worked Example: Packaging Line

**Example**

Consider a packaging line with an infeed unit, a filler unit, a safety manager, a line coordinator, and an alarm manager. The call tree is shown below as a raw SVG illustration.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 520" width="100%" role="img" aria-label="Packaging line call tree">
<rect x="0" y="0" width="900" height="520" fill="#f9fafb" stroke="#d1d5db" />
<rect x="10" y="10" width="880" height="32" rx="4" fill="#1f2937" />
<text x="450" y="32" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="700" fill="#ffffff">Packaging Line Call Tree (svg_diagram)</text>
<g stroke="#6b7280" stroke-width="1.6" fill="none" marker-end="url(#arr)">
<line x1="450" y1="106" x2="110" y2="160" />
<line x1="450" y1="106" x2="280" y2="160" />
<line x1="450" y1="106" x2="450" y2="160" />
<line x1="450" y1="106" x2="640" y2="160" />
<line x1="450" y1="106" x2="810" y2="160" />
<line x1="450" y1="204" x2="330" y2="270" />
<line x1="450" y1="204" x2="470" y2="270" />
<line x1="640" y1="204" x2="620" y2="270" />
<line x1="640" y1="204" x2="760" y2="270" />
<line x1="330" y1="314" x2="545" y2="380" />
<line x1="760" y1="314" x2="545" y2="380" />
</g>
<rect x="370" y="62" width="160" height="44" rx="6" fill="#fde68a" stroke="#92400e" stroke-width="1.5" />
<text x="450" y="82" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="700" fill="#111827">PROGRAM Main</text>
<text x="450" y="98" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#111827">depth 0 / orchestrator</text>
<rect x="40" y="160" width="140" height="44" rx="6" fill="#bfdbfe" stroke="#1e40af" stroke-width="1.5" />
<text x="110" y="180" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="700" fill="#111827">FB_SafetyManager</text>
<text x="110" y="196" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#111827">unit FB</text>
<rect x="210" y="160" width="140" height="44" rx="6" fill="#bfdbfe" stroke="#1e40af" stroke-width="1.5" />
<text x="280" y="180" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="700" fill="#111827">FB_LineCoordinator</text>
<text x="280" y="196" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#111827">unit FB</text>
<rect x="380" y="160" width="140" height="44" rx="6" fill="#bfdbfe" stroke="#1e40af" stroke-width="1.5" />
<text x="450" y="180" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="700" fill="#111827">FB_InfeedUnit</text>
<text x="450" y="196" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#111827">unit FB</text>
<rect x="570" y="160" width="140" height="44" rx="6" fill="#bfdbfe" stroke="#1e40af" stroke-width="1.5" />
<text x="640" y="180" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="700" fill="#111827">FB_FillerUnit</text>
<text x="640" y="196" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#111827">unit FB</text>
<rect x="740" y="160" width="140" height="44" rx="6" fill="#bfdbfe" stroke="#1e40af" stroke-width="1.5" />
<text x="810" y="180" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="700" fill="#111827">FB_AlarmManager</text>
<text x="810" y="196" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#111827">unit FB</text>
<rect x="270" y="270" width="120" height="44" rx="6" fill="#bbf7d0" stroke="#166534" stroke-width="1.5" />
<text x="330" y="290" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="700" fill="#111827">FB_ConveyorCM</text>
<text x="330" y="306" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#111827">control module</text>
<rect x="410" y="270" width="120" height="44" rx="6" fill="#bbf7d0" stroke="#166534" stroke-width="1.5" />
<text x="470" y="290" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="700" fill="#111827">FB_SensorFilter</text>
<text x="470" y="306" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#111827">control module</text>
<rect x="560" y="270" width="120" height="44" rx="6" fill="#bbf7d0" stroke="#166534" stroke-width="1.5" />
<text x="620" y="290" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="700" fill="#111827">FB_ValveCM</text>
<text x="620" y="306" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#111827">control module</text>
<rect x="700" y="270" width="120" height="44" rx="6" fill="#bbf7d0" stroke="#166534" stroke-width="1.5" />
<text x="760" y="290" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="700" fill="#111827">FB_PumpCM</text>
<text x="760" y="306" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#111827">control module</text>
<rect x="485" y="380" width="120" height="44" rx="6" fill="#fecaca" stroke="#991b1b" stroke-width="1.5" />
<text x="545" y="400" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="700" fill="#111827">FB_MotorDriver</text>
<text x="545" y="416" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#111827">driver FB (fan-in 2)</text>
<text x="368" y="248" text-anchor="end" font-family="sans-serif" font-size="11" font-weight="700" fill="#374151">x2</text>
<text x="618" y="248" text-anchor="end" font-family="sans-serif" font-size="11" font-weight="700" fill="#374151">x4</text>
<rect x="40" y="450" width="820" height="56" rx="4" fill="#ffffff" stroke="#d1d5db" />
<text x="52" y="472" font-family="sans-serif" font-size="12" fill="#111827">Depth 0 = Program | Depth 1 = Unit FBs | Depth 2 = Control-module FBs | Depth 3 = Driver FB</text>
<text x="52" y="492" font-family="sans-serif" font-size="12" fill="#111827">Edge labels = instances called per scan. Safety, Line, and Alarm subtrees are collapsed for brevity.</text>
</svg>

**Textual call tree** (equivalent representation):

```text
Main                                  (PROGRAM, depth 0)
├── FB_SafetyManager                  (depth 1)
├── FB_LineCoordinator                (depth 1)
├── FB_InfeedUnit                     (depth 1)
│   ├── FB_ConveyorCM  x2             (depth 2)
│   │   └── FB_MotorDriver            (depth 3)
│   └── FB_SensorFilter  x1           (depth 2)
├── FB_FillerUnit                     (depth 1)
│   ├── FB_ValveCM  x4                (depth 2)
│   └── FB_PumpCM  x1                 (depth 2)
│       └── FB_MotorDriver            (depth 3)
└── FB_AlarmManager                   (depth 1)
```

#### Structured Text Implementation

**Layer 0: the orchestrator program**

```iecst
PROGRAM Main
VAR
    fbSafety   : FB_SafetyManager;
    fbLine     : FB_LineCoordinator;
    fbInfeed   : FB_InfeedUnit;
    fbFiller   : FB_FillerUnit;
    fbAlarms   : FB_AlarmManager;

    stCmd      : ST_LineCmd;     // start, stop, reset, mode requests
    stSts      : ST_LineSts;     // state, permissives, faults, counters
    xSafeToRun : BOOL;
END_VAR

// 1. Safety evaluation first: downstream units depend on its result in this scan
fbSafety(
    xEStopOk      := GVL_IO.xEStopOk,
    xGuardsClosed := GVL_IO.xGuardsClosed,
    xResetPb      := stCmd.xReset,
    xSafeToRun    => xSafeToRun);

// 2. Line coordination decides which units are permitted to run
fbLine(
    xSafeToRun := xSafeToRun,
    stCmd      := stCmd,
    stSts      => stSts);

// 3. Units execute under coordinator permission
fbInfeed(xEnable := stSts.xInfeedEnable, stIO := GVL_IO.stInfeed);
fbFiller(xEnable := stSts.xFillerEnable, stIO := GVL_IO.stFiller);

// 4. Alarm aggregation last: sees this scan's fault states
fbAlarms(stSts := stSts);
```

**Layer 1: a unit-level function block**

```iecst
FUNCTION_BLOCK FB_InfeedUnit
VAR_INPUT
    xEnable        : BOOL;
END_VAR
VAR_IN_OUT
    stIO           : ST_InfeedIO;
END_VAR
VAR_OUTPUT
    xFault         : BOOL;
    xBottlePresent : BOOL;
END_VAR
VAR
    fbInfeedConv   : FB_ConveyorCM;
    fbAccumConv    : FB_ConveyorCM;
    fbBottleSens   : FB_SensorFilter;
    xConvFault1    : BOOL;
    xConvFault2    : BOOL;
END_VAR

fbBottleSens(
    xRaw     := stIO.xBottleSensor,
    tOnDelay := T#20MS,
    xOut     => xBottlePresent);

fbInfeedConv(
    xEnable   := xEnable,
    xRunReq   := xEnable AND NOT stIO.xAccumulationFull,
    xFeedback := stIO.xInfeedMotorRunning,
    xMotorCmd => stIO.xInfeedMotorCmd,
    xFault    => xConvFault1);

fbAccumConv(
    xEnable   := xEnable,
    xRunReq   := xEnable AND xBottlePresent,
    xFeedback := stIO.xAccumMotorRunning,
    xMotorCmd => stIO.xAccumMotorCmd,
    xFault    => xConvFault2);

xFault := xConvFault1 OR xConvFault2;
```

**Layer 2: a control-module function block**

```iecst
FUNCTION_BLOCK FB_ConveyorCM
VAR_INPUT
    xEnable   : BOOL;
    xRunReq   : BOOL;
    xFeedback : BOOL;
END_VAR
VAR_OUTPUT
    xMotorCmd : BOOL;
    xFault    : BOOL;
END_VAR
VAR
    fbDrive   : FB_MotorDriver;
END_VAR

fbDrive(
    xEnable          := xEnable,
    xRunReq          := xRunReq,
    xRunFeedback     := xFeedback,
    tFeedbackTimeout := T#3S,
    xOutput          => xMotorCmd,
    xFault           => xFault);
```

**Notes on the example:**

- Each FB declares the instances of the FBs it calls. This is how the *instance tree* is built, and each instance owns its own state.
- `Main` calls only layer-1 FBs. It never reaches directly into layer-2 or layer-3 POUs.
- `fbInfeedConv` and `fbAccumConv` share one *type* (one call-tree node) but are two *instances* (two memory areas).

#### Equivalent Calls on Other Platforms

**Siemens SCL (illustrative, inside OB1):**

```scl
// OB1 "Main": cyclic organization block
"FB_SafetyManager_DB"(EStopOk := "xEStopOk",
                      GuardsClosed := "xGuardsClosed",
                      ResetPb := "stCmd".Reset,
                      SafeToRun => "xSafeToRun");

"FB_InfeedUnit_DB"(Enable := "stSts".InfeedEnable,
                   IO := "stInfeedIO");
```

Each FB call references an instance data block, here `FB_InfeedUnit_DB`. Names are illustrative.

**Rockwell Logix (conceptual call structure):**

```text
Task: MainTask (periodic or continuous)
└── Program: LineControl
    └── Routine: MainRoutine (ladder)
        ├── JSR R10_Safety
        ├── JSR R20_LineCoordinator
        ├── JSR R30_Infeed
        │   └── JSR R31_ConveyorCM  (inside R30_Infeed)
        ├── JSR R40_Filler
        └── JSR R90_Alarms
```

Parameters can be passed to `JSR` as input and output parameters. Reusable stateful logic is typically packaged as an Add-On Instruction.

**Output**

For the worked example, the depth-first execution order within one scan is:

```text
Main
  1.  FB_SafetyManager
  2.  FB_LineCoordinator
  3.  FB_InfeedUnit
  3.1   FB_SensorFilter
  3.2   FB_ConveyorCM (fbInfeedConv)
  3.2.1   FB_MotorDriver
  3.3   FB_ConveyorCM (fbAccumConv)
  3.3.1   FB_MotorDriver
  4.  FB_FillerUnit
  4.1   FB_ValveCM  (x4 instances)
  4.2   FB_PumpCM
  4.2.1   FB_MotorDriver
  5.  FB_AlarmManager
```

#### Structural Metrics for the Example

| POU | Layer | Fan-out | Fan-in | Notes |
| --- | --- | --- | --- | --- |
| Main | 0 | 5 | 0 | Orchestrator, root |
| FB_InfeedUnit | 1 | 2 | 1 | Calls ConveyorCM (x2) and SensorFilter |
| FB_FillerUnit | 1 | 2 | 1 | Calls ValveCM (x4) and PumpCM |
| FB_ConveyorCM | 2 | 1 | 1 | Wrapper adding conveyor-specific logic |
| FB_PumpCM | 2 | 1 | 1 | Shares the driver with ConveyorCM |
| FB_SensorFilter | 2 | 0 | 1 | Leaf |
| FB_ValveCM | 2 | 0 | 1 | Leaf |
| FB_MotorDriver | 3 | 0 | 2 | Shared leaf, so highest change risk |

(Safety, Line, and Alarm are treated as leaves in this simplified tree.)

#### Worst-Case Timing Example

The following execution times are **illustrative values, not measurements**:

| POU | $T_{self}$ (ms) |
| --- | --- |
| FB_MotorDriver | 0.02 |
| FB_ConveyorCM | 0.03 |
| FB_PumpCM | 0.03 |
| FB_ValveCM | 0.03 |
| FB_SensorFilter | 0.04 |
| FB_InfeedUnit | 0.05 |
| FB_FillerUnit | 0.08 |
| FB_SafetyManager | 0.06 |
| FB_LineCoordinator | 0.10 |
| FB_AlarmManager | 0.15 |
| Main | 0.02 |

Applying $T_{wc}(n) = T_{self}(n) + \sum k_c \cdot T_{wc}(c)$ bottom-up:

$$T_{wc}(\text{ConveyorCM}) = 0.03 + 1 \times 0.02 = 0.05 \text{ ms}$$



$$T_{wc}(\text{PumpCM}) = 0.03 + 1 \times 0.02 = 0.05 \text{ ms}$$



$$T_{wc}(\text{InfeedUnit}) = 0.05 + 2 \times 0.05 + 1 \times 0.04 = 0.19 \text{ ms}$$



$$T_{wc}(\text{FillerUnit}) = 0.08 + 4 \times 0.03 + 1 \times 0.05 = 0.25 \text{ ms}$$



$$T_{wc}(\text{Main}) = 0.02 + 0.06 + 0.10 + 0.19 + 0.25 + 0.15 = 0.77 \text{ ms}$$

Real execution times depend on CPU, compiler, data types, instruction mix, and load, so measure on the target hardware.

### Designing a Clean Hierarchy

**Design rules of thumb:**

1. **One entry per task.** Each task has a single, clearly named root.
2. **Keep depth moderate.** Very deep trees are hard to trace and cost stack. A practical target is a handful of levels [Inference: a rule of thumb, not a standard].
3. **Keep fan-out bounded below the entry layer.** If a mid-level FB calls many different FBs, split it.
4. **Place reuse at the leaves.** Drivers, filters, scalers, and timers sit at the bottom with high fan-in and stable interfaces.
5. **Explicit interfaces.** Use `VAR_INPUT`, `VAR_OUTPUT`, and `VAR_IN_OUT` with user-defined structured types (e.g., `ST_InfeedIO`) so that a call tells the whole story of the data exchanged.
6. **Order calls by data dependency:** safety and permissives, then coordination, then equipment, then alarms and diagnostics, so each stage reads fresh data.
7. **Use naming conventions that encode layer and role:** prefixes such as `FB_`, `FC_`, `ST_`, and suffixes such as `CM` for control modules and `Unit` for units.
8. **Separate I/O mapping from logic.** Map raw I/O to structured data in one place, and keep logic POUs hardware-independent.

**Top-down vs. bottom-up development:**

| Approach | Description | Strength |
| --- | --- | --- |
| Top-down decomposition | Start from process and equipment hierarchy, define the tree, then fill in leaves | Clear structure and responsibilities |
| Bottom-up construction | Build and test reusable leaves first, then compose them | Early, isolated testing of shared logic |
| Typical practice | Design top-down, implement and test bottom-up | Combines both strengths |

### Visualizing and Analyzing the Call Tree

Most engineering environments provide a way to inspect the hierarchy (names and availability vary by vendor and version):

- **Call structure or call hierarchy views:** show which blocks call which, often with nesting.
- **Cross-reference tools:** list every location where a POU, tag, or instance is used.
- **Online monitoring and trace:** confirm which POUs actually execute and in what order.
- **Task and scan-time diagnostics:** report per-task cycle time and, on some platforms, per-block execution time.

**Using the tree for analysis:**

- **Impact analysis:** before changing a leaf with high fan-in, list all its callers.
- **Dead code detection:** a POU with fan-in 0 that is not a root is never called.
- **Cycle detection:** a path that returns to a node indicates an illegal recursive structure.
- **Resource estimation:** summing $T_{wc}$ and $S_{max}$ along paths gives early scan-time and stack estimates.

### Testing Along the Hierarchy

1. **Leaf-first unit tests:** exercise each leaf FB (e.g., FB_MotorDriver) with scripted inputs, especially timing behavior such as timeouts and edge detection.
2. **Stub or mock callees:** to test a mid-level FB in isolation, replace its callees with simplified test doubles that have the same interface.
3. **Integration upward:** combine tested children under their parent and verify interface contracts.
4. **Scan-order tests:** deliberately reorder calls in a simulation to confirm that the intended one-scan-latency behavior is understood.
5. **Worst-case timing tests:** drive all instances to their longest-running states and verify that $T_{scan}$ stays inside the task period with margin.

### Common Pitfalls

- **Conditional FB calls:** wrapping an FB call in an `IF` means the instance is not updated when the condition is false. Internal timers stop and edge detectors miss transitions. Prefer calling the FB every scan and using an enable input.
- **Hidden coupling through globals:** reading or writing global variables deep in the tree makes behavior depend on call order and defeats reuse.
- **Calling order inversions:** consuming an output before the producing FB runs introduces unintended one-scan delay.
- **God blocks:** a single FB that handles safety, sequencing, and drive logic has huge fan-out and cannot be tested or reused.
- **Excessive nesting:** consumes stack or local memory and may hit CPU-specific nesting limits (verify the limit for your CPU and platform).
- **Sharing one FB instance between callers:** an instance has one memory area. Calling the same instance from two places in one scan, or from different tasks, produces unpredictable state.
- **Multi-task data races:** call trees in different tasks that exchange data without a defined handoff can read inconsistent values when preemption occurs.
- **Duplicated logic instead of reuse:** copy-pasted leaf logic lowers fan-in and multiplies maintenance effort.

### Key Points

- The **program hierarchy** describes containment and scheduling (Configuration → Resource → Task → Program → FB/FC). The **call tree** describes invocation (which POU calls which, in what order).
- A call tree is a directed acyclic graph rooted at task-scheduled entry points. A project is a forest of such trees.
- Execution is synchronous and depth-first, and call order determines data latency within a scan.
- The call tree (of types) and the instance tree (of memory) are distinct. Many instances can share one type.
- Layered design with downward-only calls, thin orchestrators, and reusable leaves makes the structure maintainable and analyzable.
- Fan-in, fan-out, depth, and call multiplicity support quantitative estimates of scan time and stack use.
- Vendors differ in how entry points, nesting limits, and program-to-program calls work, so verify against the target platform.

### Conclusion

A deliberately designed program hierarchy and call tree turns a PLC project from an ordered pile of rungs and statements into a layered, testable architecture. Clear task-to-program mapping, acyclic downward calls, bounded depth, shared leaf-level drivers, and explicit interfaces give predictable scan-time behavior and make changes safer. Analyzing the tree with the metrics above allows timing and memory risks to be identified before commissioning rather than after.

**Related Topics**

- Function, Function Block, and Program POU Selection Criteria
- Instance Data, Multi-Instances, and Memory Allocation of Function Blocks
- Task Configuration, Priorities, and Scheduling Models
- Scan Cycle Timing and Watchdog Management
- ISA-88 Physical Model Mapping to PLC Code Structure
- User-Defined Data Types and Interface Design
- Object-Oriented Extensions: Methods, Interfaces, and Inheritance
- Cross-Task Data Exchange and Consistency
- Library Management and Reusable Block Versioning
- Unit Testing and Simulation of Hierarchical PLC Code
- Static Analysis, Cross-Reference, and Call Structure Tools
- Startup, Shutdown, and Fault-Handling Call Trees