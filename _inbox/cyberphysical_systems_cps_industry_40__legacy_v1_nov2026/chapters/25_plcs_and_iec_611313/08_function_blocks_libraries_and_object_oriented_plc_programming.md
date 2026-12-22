## Function Blocks, Libraries, and Object Oriented PLC Programming


### Overview

A **Function Block (FB)** is the central reuse mechanism of IEC 61131-3. It packages **data** (internal state) and **behavior** (an algorithm) into a unit that is instantiated once per use. A timer, a counter, a PID controller, a motor-control module, and a valve template are all function blocks. Where a **Function (FC)** is stateless and returns a value from its inputs alone, an FB instance remembers its state between calls, which is what makes it suitable for equipment modules, sequencing, and signal processing.

Edition 3 of IEC 61131-3 (2013) extended function blocks with **object-oriented programming (OOP)** features: methods, properties, inheritance, interfaces, access specifiers, and polymorphism. These features let control engineers model equipment as classes, define contracts independent of implementation, and build reusable **libraries**. In Cyber-Physical Systems (CPS) and Industry 4.0, this supports modular plant design, device abstraction, and the mapping of equipment types to information models such as OPC UA companion specifications.

FBs execute inside the PLC **scan cycle**: inputs are copied to an input image, FB instances execute when called, and results are copied to the output image. An FB that is not called in a scan does not execute, so its timers, edge detectors, and state do not advance.

**Key Points**

- An FB has **inputs, outputs, internal variables, and a body**, and each logical use needs its **own instance**.
- Instance data persists between calls, while a function's locals do not.
- OOP features (Edition 3) include `METHOD`, `PROPERTY`, `EXTENDS`, `INTERFACE`, `IMPLEMENTS`, access specifiers, and polymorphism. Support varies by vendor and engineering tool.
- **Libraries** package tested FBs, functions, and types for reuse, with versioning and interface stability as the main design concerns.
- IEC 61131-3 standardizes the language semantics, while library formats, OOP support, memory handling, and call semantics vary by vendor. Verify against the target platform documentation.

---

### Function Block Fundamentals

#### Functions vs. Function Blocks vs. Programs

| Aspect | **Function (FC)** | **Function Block (FB)** | **Program** |
| --- | --- | --- | --- |
| **State** | None. Locals are not retained | Per-instance state retained | Single instance, state retained |
| **Instantiation** | Called directly | Declared as an instance variable | Assigned to a task in the configuration |
| **Outputs** | Return value (plus optional extra outputs) | Multiple outputs, read as `Instance.Output` | Variables, and global access |
| **Typical use** | Scaling, limits, conversions | Motors, valves, PID, state machines, timers | Top-level application organization |
| **Reuse risk** | Safe to call from anywhere | Sharing one instance between uses corrupts state | Not reused |

#### Anatomy of a Function Block

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 360" width="760" height="360" font-family="Helvetica, Arial, sans-serif" font-size="12">
<title>Function Block Anatomy and Instances (svg_diagram)</title>
<text x="380" y="22" text-anchor="middle" font-size="15" font-weight="bold">Function Block Anatomy and Instances (svg_diagram)</text>
<rect x="40" y="50" width="300" height="260" rx="6" fill="#f5f7fa" stroke="#34495e" stroke-width="2" />
<text x="190" y="72" text-anchor="middle" font-weight="bold">FUNCTION_BLOCK FB_Motor (type)</text>
<rect x="55" y="85" width="130" height="70" rx="4" fill="#abebc6" stroke="#145a32" />
<text x="120" y="105" text-anchor="middle" font-weight="bold" font-size="11">VAR_INPUT</text>
<text x="120" y="123" text-anchor="middle" font-size="11">Start, Stop_OK</text>
<text x="120" y="139" text-anchor="middle" font-size="11">Fault_OK, Feedback</text>
<rect x="195" y="85" width="130" height="70" rx="4" fill="#f5cba7" stroke="#6e2c00" />
<text x="260" y="105" text-anchor="middle" font-weight="bold" font-size="11">VAR_OUTPUT</text>
<text x="260" y="123" text-anchor="middle" font-size="11">Run, Fail</text>
<rect x="55" y="170" width="270" height="55" rx="4" fill="#f9e79f" stroke="#7d6608" />
<text x="190" y="190" text-anchor="middle" font-weight="bold" font-size="11">VAR (internal state)</text>
<text x="190" y="208" text-anchor="middle" font-size="11">StartEdge : R_TRIG, FbTimer : TON</text>
<rect x="55" y="240" width="270" height="55" rx="4" fill="#aed6f1" stroke="#1b4f72" />
<text x="190" y="262" text-anchor="middle" font-weight="bold" font-size="11">Body (algorithm) and optional METHODs</text>
<text x="190" y="280" text-anchor="middle" font-size="11">executed on each call of an instance</text>
<rect x="440" y="70" width="280" height="55" rx="4" fill="#ffffff" stroke="#34495e" />
<text x="580" y="92" text-anchor="middle" font-weight="bold" font-size="11">Conv1 : FB_Motor</text>
<text x="580" y="110" text-anchor="middle" font-size="11">own copy of state data</text>
<rect x="440" y="150" width="280" height="55" rx="4" fill="#ffffff" stroke="#34495e" />
<text x="580" y="172" text-anchor="middle" font-weight="bold" font-size="11">Conv2 : FB_Motor</text>
<text x="580" y="190" text-anchor="middle" font-size="11">own copy of state data</text>
<rect x="440" y="230" width="280" height="55" rx="4" fill="#ffffff" stroke="#34495e" />
<text x="580" y="252" text-anchor="middle" font-weight="bold" font-size="11">Pump1 : FB_Motor</text>
<text x="580" y="270" text-anchor="middle" font-size="11">own copy of state data</text>
<line x1="340" y1="170" x2="440" y2="97" stroke="#555" stroke-dasharray="4,3" />
<line x1="340" y1="180" x2="440" y2="177" stroke="#555" stroke-dasharray="4,3" />
<line x1="340" y1="190" x2="440" y2="257" stroke="#555" stroke-dasharray="4,3" />
<text x="380" y="335" text-anchor="middle" font-size="11" fill="#555">One type definition, many instances, each with independent internal state</text>
</svg>

#### Declaration and Invocation

```iecst
FUNCTION_BLOCK FB_Motor
VAR_INPUT
    Start    : BOOL;
    Stop_OK  : BOOL;      // TRUE when stop circuit healthy
    Fault_OK : BOOL;      // TRUE when drive healthy
    Feedback : BOOL;      // Contactor auxiliary feedback
END_VAR
VAR_OUTPUT
    Run      : BOOL;
    Fail     : BOOL;
END_VAR
VAR
    StartEdge : R_TRIG;
    FbTimer   : TON;
END_VAR

StartEdge(CLK := Start);

Run := (StartEdge.Q OR Run) AND Stop_OK AND Fault_OK AND NOT Fail;

FbTimer(IN := Run AND NOT Feedback, PT := T#1s);
Fail := FbTimer.Q;
END_FUNCTION_BLOCK
```

```iecst
PROGRAM Plant
VAR
    Conv1 : FB_Motor;
    Conv2 : FB_Motor;
END_VAR

Conv1(Start := Start1, Stop_OK := EStop_OK, Fault_OK := Drv1_OK, Feedback := K1_Aux);
Conv2(Start := Start2, Stop_OK := EStop_OK, Fault_OK := Drv2_OK, Feedback := K2_Aux);

Motor1 := Conv1.Run;
Motor2 := Conv2.Run;
END_PROGRAM
```

**Key Points**

- Outputs are read as `Instance.Output` after the call.
- Nested FB instances (`StartEdge`, `FbTimer`) are part of the parent's instance data, so each `FB_Motor` instance owns its own edge detector and timer.
- Call FBs **unconditionally every scan** when they contain timers, counters, or edge detectors. Skipping calls freezes their internal state.

#### Variable Sections in Function Blocks

| Section | Passing mechanism | Typical use |
| --- | --- | --- |
| `VAR_INPUT` | By value | Commands, setpoints, permissives |
| `VAR_OUTPUT` | Value read from the instance after the call | Status, results, alarms |
| `VAR_IN_OUT` | By reference | Large structures, shared data modified by the block |
| `VAR` | Instance-internal | State, nested FB instances |
| `VAR_TEMP` | Reinitialized on each call | Intermediate calculations |
| `VAR_EXTERNAL` | Reference to a global | Access to `VAR_GLOBAL` data |
| `VAR CONSTANT` | Read-only | Limits, sizes |
| `VAR RETAIN` | Preserved across power cycles | Totals, parameters (semantics vary by vendor) |

**VAR_IN_OUT rules.** The caller must supply a variable (not a literal or expression), and the block reads and writes it directly. This avoids copying large structures, but it creates a coupling that should be documented. Do not use it for data the block should only read when a plain `VAR_INPUT` suffices.

#### Execution and Instance Memory

```mermaid
flowchart TD
    A[Program calls Conv1 with inputs] --> B[Inputs copied into Conv1 instance data]
    B --> C[FB body executes using instance state]
    C --> D[Instance state updated: edge memory, timer, latch]
    D --> E[Outputs available as Conv1.Run and Conv1.Fail]
    E --> F[Caller reads outputs and continues]
    F --> G[State persists until next call of the same instance]
```

The memory used by an instance is approximately:

$$M_{instance} = M_{inputs} + M_{outputs} + M_{internal} + \sum_{k} M_{nested,k}$$

where $M_{nested,k}$ is the instance size of each nested FB (timer, counter, edge detector). Actual sizes depend on the compiler's alignment and layout rules [Unverified for any given toolchain], so check the target's memory report when instantiating hundreds of blocks.

For $N$ instances of a block with per-instance footprint $M_{instance}$, instance memory scales as:

$$M_{total} \approx N \cdot M_{instance}$$

Code memory is typically shared across instances, though some platforms duplicate parts of the code [Unverified for any given toolchain].

---

### Standard Function Blocks

| FB | Purpose | Key pins |
| --- | --- | --- |
| `TON`, `TOF`, `TP` | On-delay, off-delay, pulse timers | `IN`, `PT`, `Q`, `ET` |
| `CTU`, `CTD`, `CTUD` | Counters | `CU`/`CD`, `R`/`LD`, `PV`, `Q`, `CV` |
| `R_TRIG`, `F_TRIG` | Rising and falling edge detection | `CLK`, `Q` |
| `SR`, `RS` | Set-dominant and reset-dominant bistables | `SET1`/`SET`, `RESET`/`RESET1`, `Q1` |

Timer resolution is bounded by the execution period of the task that calls the block, because elapsed time is evaluated at call time:

$$\Delta t_{actual} \in [\,T_{set},\; T_{set} + T_{task}\,)$$

**Key Points**

- A single `R_TRIG` instance cannot serve two different signals, because the stored previous value is per instance.
- Calling a timer inside an `IF` that is sometimes false prevents it from seeing `IN` fall, which breaks reset behavior.

---

### Designing Good Function Blocks

#### Interface Design Principles

| Principle | Guidance |
| --- | --- |
| **Single responsibility** | One block models one piece of equipment or one behavior |
| **Minimal, stable interface** | Fewer pins mean fewer breaking changes. Group related pins in structures |
| **Explicit permissives** | Pass healthy-state signals (`Stop_OK`) rather than raw field polarity assumptions |
| **No hidden globals** | Avoid reading or writing global variables inside the block, since it breaks reuse and testing |
| **Defined safe state** | Document outputs when disabled, faulted, or on first call |
| **Single writer per output** | Assign each output variable in exactly one place inside the block |
| **Guarded math** | Check divisors, ranges, and indices inside the block |
| **No blocking behavior** | Never wait in a loop for an external event. Use state machines across scans |

#### Command, Status, and Configuration Structures

Grouping pins into structures keeps interfaces stable as features grow.

```iecst
TYPE
    ST_MotorCmd :
    STRUCT
        Start    : BOOL;
        Stop     : BOOL;
        Reset    : BOOL;
        Manual   : BOOL;
    END_STRUCT;

    ST_MotorSts :
    STRUCT
        Running  : BOOL;
        Faulted  : BOOL;
        AlarmWord: WORD;
        State    : E_MotorState;
    END_STRUCT;

    ST_MotorCfg :
    STRUCT
        StartTimeout : TIME := T#5s;
        FbTimeout    : TIME := T#1s;
        HasFeedback  : BOOL := TRUE;
    END_STRUCT;
END_TYPE

FUNCTION_BLOCK FB_MotorEx
VAR_INPUT
    Cmd      : ST_MotorCmd;
    Cfg      : ST_MotorCfg;
    Stop_OK  : BOOL;
    Feedback : BOOL;
END_VAR
VAR_OUTPUT
    Sts      : ST_MotorSts;
END_VAR
// body omitted
END_FUNCTION_BLOCK
```

Adding a field to `ST_MotorCmd` does not change the FB's pin list, so existing call sites keep compiling. Re-downloading may still be required, and online-change behavior with modified structures varies by vendor [Unverified for any given toolchain].

#### State Machines Inside Function Blocks

Equipment blocks usually implement their behavior as an enumerated state machine with one transition per scan.

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> Starting: Start AND Permissive
    Starting --> Running: Feedback confirmed
    Starting --> Faulted: Start timeout
    Running --> Stopping: Stop
    Running --> Faulted: Feedback lost
    Stopping --> Idle: Feedback off
    Faulted --> Idle: Reset AND NOT FaultActive
```

```iecst
TYPE E_MotorState : (M_IDLE, M_STARTING, M_RUNNING, M_STOPPING, M_FAULT); END_TYPE

FUNCTION_BLOCK FB_MotorSM
VAR_INPUT
    Start, Stop, Reset, Permissive, Feedback : BOOL;
END_VAR
VAR_OUTPUT
    Cmd_Out : BOOL;
    State   : E_MotorState := M_IDLE;
END_VAR
VAR
    StartTmr : TON;
END_VAR

StartTmr(IN := (State = M_STARTING), PT := T#5s);

CASE State OF
    M_IDLE:
        Cmd_Out := FALSE;
        IF Start AND Permissive THEN State := M_STARTING; END_IF;
    M_STARTING:
        Cmd_Out := TRUE;
        IF Feedback THEN
            State := M_RUNNING;
        ELSIF StartTmr.Q THEN
            State := M_FAULT;
        END_IF;
    M_RUNNING:
        IF Stop THEN
            State := M_STOPPING;
        ELSIF NOT Feedback THEN
            State := M_FAULT;
        END_IF;
    M_STOPPING:
        Cmd_Out := FALSE;
        IF NOT Feedback THEN State := M_IDLE; END_IF;
    M_FAULT:
        Cmd_Out := FALSE;
        IF Reset THEN State := M_IDLE; END_IF;
END_CASE;
END_FUNCTION_BLOCK
```

The timer is called **outside** the `CASE`, every scan, so it sees `IN` fall when the state changes.

---

### Calling Conventions and Pitfalls

#### Formal vs. Informal Calls

```iecst
// Formal call (named parameters): preferred
Conv1(Start := Start1, Stop_OK := EStop_OK, Fault_OK := Drv1_OK, Feedback := K1_Aux);

// Informal call (assign inputs, then call): used in some tools and in IL
Conv1.Start := Start1;
Conv1.Stop_OK := EStop_OK;
Conv1();
```

Formal calls document intent at the call site and are robust against pin reordering.

#### Arrays and Collections of Instances

```iecst
VAR
    Motors : ARRAY[1..8] OF FB_Motor;
    i      : INT;
END_VAR

FOR i := 1 TO 8 DO
    Motors[i](Start := StartCmd[i], Stop_OK := EStop_OK,
              Fault_OK := DrvOK[i], Feedback := Aux[i]);
    RunOut[i] := Motors[i].Run;
END_FOR;
```

Arrays of FB instances are convenient for repeated equipment. Whether FB instances may be array elements, and how they initialize, depends on the tool [Unverified for any given toolchain].

#### Common Call-Related Mistakes

| Mistake | Effect | Remedy |
| --- | --- | --- |
| One instance reused for two devices | State collisions | One instance per device |
| FB call placed inside a conditional | State freezes, timers fail to reset | Call every scan, gate the inputs |
| Reading outputs before calling | Previous scan's values (one-scan delay) | Call first, then read outputs |
| Unconnected input assumed FALSE | Takes the declared default or initial value | Initialize explicitly |
| Large structures passed by `VAR_INPUT` | Copy overhead each scan | Use `VAR_IN_OUT` where reference semantics are acceptable |

---

### Object-Oriented Extensions (IEC 61131-3 Edition 3)

Edition 3 adds OOP to function blocks. Tool support differs. Some tools implement the full set, while others implement a subset or vendor-specific equivalents [Unverified for any given toolchain].

| Feature | Keyword | Purpose |
| --- | --- | --- |
| **Method** | `METHOD` | A function attached to an FB with access to its instance data |
| **Property** | `PROPERTY` | Getter and setter accessors that look like variables |
| **Inheritance** | `EXTENDS` | Derive an FB from a base FB |
| **Interface** | `INTERFACE`, `IMPLEMENTS` | Contract of methods and properties without implementation |
| **Abstract** | `ABSTRACT` | Base FB or method that must be overridden |
| **Final** | `FINAL` | Prevent further extension or override |
| **Override** | `OVERRIDE` | Explicitly redefine a base method |
| **Access specifiers** | `PUBLIC`, `PRIVATE`, `PROTECTED`, `INTERNAL` | Control visibility |
| **Self reference** | `THIS`, `SUPER` | Refer to the current instance and the base FB |

#### Methods

```iecst
FUNCTION_BLOCK FB_Valve
VAR
    IsOpen : BOOL;
END_VAR

METHOD PUBLIC Open : BOOL
    IsOpen := TRUE;
    Open   := TRUE;
END_METHOD

METHOD PUBLIC Close : BOOL
    IsOpen := FALSE;
    Close  := TRUE;
END_METHOD
END_FUNCTION_BLOCK
```

```iecst
VAR
    V1     : FB_Valve;
    Result : BOOL;
END_VAR

Result := V1.Open();
```

Methods have their own local variables and can access the FB's instance data. Whether a method call executes in the same scan context as the FB body is straightforward in most tools, though the main body is typically still invoked separately.

#### Properties

```iecst
FUNCTION_BLOCK FB_Tank
VAR
    _Level : REAL;
END_VAR

PROPERTY PUBLIC Level : REAL
    GET
        Level := _Level;
    END_GET
    SET
        IF Level >= 0.0 AND Level <= 100.0 THEN
            _Level := Level;
        END_IF;
    END_SET
END_PROPERTY
END_FUNCTION_BLOCK
```

Properties add validation and encapsulation: the caller writes `Tank1.Level := 50.0`, and the setter enforces the range. Property syntax differs between tools [Unverified for any given toolchain]. Use properties for configuration and diagnostics, and avoid heavy computation inside getters, since they may execute frequently.

#### Inheritance

```iecst
FUNCTION_BLOCK FB_Device
VAR_INPUT
    Enable : BOOL;
END_VAR
VAR_OUTPUT
    Fault  : BOOL;
END_VAR
VAR
    RunHours : UDINT;
END_VAR
END_FUNCTION_BLOCK

FUNCTION_BLOCK FB_Pump EXTENDS FB_Device
VAR_INPUT
    Speed_Ref : REAL;
END_VAR
VAR_OUTPUT
    Running   : BOOL;
END_VAR

Running := Enable AND NOT Fault;     // Inherits Enable, Fault, RunHours
END_FUNCTION_BLOCK
```

`FB_Pump` inherits the inputs, outputs, and internal data of `FB_Device` and adds its own. In most tools the base FB body must be invoked explicitly through `SUPER^()` if both bodies are needed, and call order matters [Unverified for any given toolchain].

```mermaid
classDiagram
    class FB_Device {
        +BOOL Enable
        +BOOL Fault
        -UDINT RunHours
    }
    class FB_Pump {
        +REAL Speed_Ref
        +BOOL Running
    }
    class FB_Valve {
        +BOOL Open_Cmd
        +BOOL Position_OK
    }
    FB_Device <|-- FB_Pump
    FB_Device <|-- FB_Valve
```

**Inheritance cautions**

- Deep hierarchies make behavior hard to follow and raise the cost of changing a base block, because every derived block is affected. Prefer shallow hierarchies, typically one to two levels.
- A change to a base block's interface can force recompilation and re-download of every derived block.
- Prefer **composition** (an FB containing instances of other FBs) over inheritance when the relationship is "has a" rather than "is a".

#### Interfaces and Polymorphism

An **interface** defines what an FB can do, independent of how it does it.

```iecst
INTERFACE I_Actuator
    METHOD Activate : BOOL
    END_METHOD
    METHOD Deactivate : BOOL
    END_METHOD
    PROPERTY IsActive : BOOL
        GET
        END_GET
    END_PROPERTY
END_INTERFACE

FUNCTION_BLOCK FB_ValveA IMPLEMENTS I_Actuator
VAR _Active : BOOL; END_VAR
METHOD Activate : BOOL _Active := TRUE; Activate := TRUE; END_METHOD
METHOD Deactivate : BOOL _Active := FALSE; Deactivate := TRUE; END_METHOD
PROPERTY IsActive : BOOL GET IsActive := _Active; END_GET END_PROPERTY
END_FUNCTION_BLOCK

FUNCTION_BLOCK FB_MotorA IMPLEMENTS I_Actuator
VAR _Active : BOOL; END_VAR
METHOD Activate : BOOL _Active := TRUE; Activate := TRUE; END_METHOD
METHOD Deactivate : BOOL _Active := FALSE; Deactivate := TRUE; END_METHOD
PROPERTY IsActive : BOOL GET IsActive := _Active; END_GET END_PROPERTY
END_FUNCTION_BLOCK
```

```iecst
FUNCTION_BLOCK FB_Sequencer
VAR
    Valve1 : FB_ValveA;
    Motor1 : FB_MotorA;
    Devices : ARRAY[1..2] OF I_Actuator;
    i : INT;
END_VAR

Devices[1] := Valve1;
Devices[2] := Motor1;

FOR i := 1 TO 2 DO
    Devices[i].Activate();      // Dispatch to the actual implementation
END_FOR;
END_FUNCTION_BLOCK
```

Polymorphism lets the sequencer treat valves and motors uniformly. Interface-typed variables are references, and a call through an unassigned (null) interface reference can fault the CPU on some platforms, so **validate assignment before calling** (for example `IF Devices[i] <> 0 THEN`; the syntax for null checks is tool-specific) [Unverified for any given toolchain].

**Key Points**

- Dynamic dispatch (calls through an interface) may add small, platform-dependent overhead and can complicate **WCET** analysis. Validate timing on the target CPU.
- Interfaces decouple the **what** from the **how**, which supports swapping a real device for a simulation stub in testing.
- Many vendors prohibit or restrict dynamic features in **safety** programs. Check the safety-library rules of the platform.

#### Access Specifiers and Encapsulation

| Specifier | Visibility |
| --- | --- |
| `PUBLIC` | Accessible from anywhere |
| `PRIVATE` | Accessible only within the declaring FB |
| `PROTECTED` | Accessible within the FB and derived FBs |
| `INTERNAL` | Accessible within the same namespace or library |

Hide internal state behind methods and properties so that the implementation can change without breaking callers. Treat a public pin or method as a **contract**.

#### Abstract Blocks, Override, and Final

```iecst
FUNCTION_BLOCK ABSTRACT FB_Controller
METHOD PUBLIC ABSTRACT Calculate : REAL
    VAR_INPUT SP, PV : REAL; END_VAR
END_METHOD
END_FUNCTION_BLOCK

FUNCTION_BLOCK FB_P EXTENDS FB_Controller
VAR_INPUT Kp : REAL; END_VAR
METHOD PUBLIC OVERRIDE Calculate : REAL
    VAR_INPUT SP, PV : REAL; END_VAR
    Calculate := Kp * (SP - PV);
END_METHOD
END_FUNCTION_BLOCK
```

An abstract block cannot be instantiated. Derived blocks must implement the abstract methods, which enforces a consistent interface across a family of controllers.

---

### Function Block Libraries

#### What a Library Contains

| Content | Examples |
| --- | --- |
| **Function blocks** | Motor, valve, PID, alarm handler, sequencer |
| **Functions** | Scaling, filtering, conversions, string utilities |
| **Data types** | Structures and enumerations for commands, status, recipes |
| **Constants and global definitions** | Limits, error codes |
| **Interfaces** | Device contracts |
| **Documentation and examples** | Interface description, usage, change log |

#### Library Categories

| Category | Source | Typical examples |
| --- | --- | --- |
| **Standard library** | IEC 61131-3 | `TON`, `CTU`, `R_TRIG`, `SR`, string and math functions |
| **Vendor libraries** | PLC and drive manufacturers | Motion, PID, communication (Modbus, OPC UA, MQTT), drive profiles |
| **Community and standard-body libraries** | PLCopen and other groups | PLCopen motion control blocks |
| **In-house libraries** | Company or project | Equipment modules, alarm and logging frameworks |
| **Third-party commercial libraries** | Integrators and software vendors | Specialized algorithms, protocol stacks |

PLCopen motion control function blocks (for example `MC_Power`, `MC_MoveAbsolute`, `MC_Stop`) are a widely adopted standardized block set for motion. Specific block availability and behavior depend on the vendor implementation.

#### Library Architecture

```mermaid
flowchart TD
    A[Application programs] --> B[Equipment module library: FB_Motor, FB_Valve, FB_PID]
    B --> C[Utility library: scaling, filters, alarms, logging]
    C --> D[Standard IEC library: timers, counters, edge detection]
    B --> E[Vendor libraries: motion, communication, drive profiles]
    A --> F[Project configuration: tasks, I/O mapping]
```

Layering rules:

- **Dependencies point downward only.** Application code uses equipment modules, which use utilities, which use the standard library. Avoid circular dependencies.
- Keep **I/O mapping** in the project, never inside library blocks, so libraries remain hardware-independent.
- Keep libraries free of **global variable dependencies**.

#### Library Versioning and Compatibility

A common scheme is **semantic versioning**, written $\text{MAJOR}.\text{MINOR}.\text{PATCH}$:

| Change | Version increment | Example |
| --- | --- | --- |
| Incompatible interface change (removed or renamed pins, changed semantics) | MAJOR | 2.0.0 |
| Backward-compatible new feature | MINOR | 1.3.0 |
| Bug fix with no interface change | PATCH | 1.2.1 |

| Practice | Rationale |
| --- | --- |
| Pin each project to a **specific library version** | Prevents silent behavior changes on rebuild |
| Keep a **change log** with behavioral differences | Allows risk assessment before upgrading |
| Retain **deprecated** blocks for a transition period | Avoids forcing simultaneous changes everywhere |
| Test upgrades in **simulation** before deployment | Detects semantic differences that compile cleanly |
| Archive the **engineering tool version** with the project | Libraries often depend on the tool version |

Library packaging formats (compiled and protected libraries, source libraries, and package managers) are vendor-specific. Some are cross-platform through **PLCopen XML**, though vendor-specific blocks and pragmas may not transfer [Unverified for any given toolchain].

#### Source vs. Protected Libraries

| Option | Advantages | Disadvantages |
| --- | --- | --- |
| **Open source** | Transparent, debuggable, adaptable | Users can modify it, and version control becomes harder |
| **Know-how protected (compiled)** | Protects intellectual property, prevents tampering | Harder to debug, and dependent on tool support |

Know-how protection mechanisms are vendor-specific. Do not treat them as a security boundary [Inference: protection schemes of this kind are generally intended for IP protection, not for strong security guarantees].

---

### Worked Example: Reusable Equipment Module Library

**Example**

**Requirements**

- Build a small library with a motor block, a valve block, and a shared interface.
- Use a common base block for alarm handling and run-hour counting.
- Instantiate devices in an array, and drive them through the interface.
- Keep I/O mapping outside the library.

```iecst
(* Library: EquipLib v1.0.0 *)

TYPE
    E_DevState : (D_IDLE, D_ACTIVE, D_FAULT);
END_TYPE

INTERFACE I_Device
    METHOD Command : BOOL
        VAR_INPUT Activate : BOOL; END_VAR
    END_METHOD
    PROPERTY State : E_DevState
        GET
        END_GET
    END_PROPERTY
END_INTERFACE

FUNCTION_BLOCK FB_DeviceBase IMPLEMENTS I_Device
VAR_INPUT
    Reset      : BOOL;
    Permissive : BOOL;
END_VAR
VAR_OUTPUT
    Out        : BOOL;
    Fault      : BOOL;
END_VAR
VAR PROTECTED
    _State     : E_DevState := D_IDLE;
    _Request   : BOOL;
    HoursTmr   : TON;
END_VAR

METHOD PUBLIC Command : BOOL
    VAR_INPUT Activate : BOOL; END_VAR
    _Request := Activate;
    Command  := TRUE;
END_METHOD

PROPERTY PUBLIC State : E_DevState
    GET State := _State; END_GET
END_PROPERTY

// Common behavior in the body
CASE _State OF
    D_IDLE:
        Out := FALSE;
        IF _Request AND Permissive AND NOT Fault THEN _State := D_ACTIVE; END_IF;
    D_ACTIVE:
        Out := TRUE;
        IF NOT _Request OR NOT Permissive THEN _State := D_IDLE; END_IF;
    D_FAULT:
        Out := FALSE;
        IF Reset AND NOT Fault THEN _State := D_IDLE; END_IF;
END_CASE;
IF Fault AND _State <> D_FAULT THEN _State := D_FAULT; END_IF;
END_FUNCTION_BLOCK

FUNCTION_BLOCK FB_Motor2 EXTENDS FB_DeviceBase
VAR_INPUT
    Feedback : BOOL;
END_VAR
VAR
    FbTmr : TON;
END_VAR

FbTmr(IN := Out AND NOT Feedback, PT := T#1s);
Fault := FbTmr.Q;
SUPER^();                            // Run the base behavior after fault evaluation
END_FUNCTION_BLOCK

FUNCTION_BLOCK FB_Valve2 EXTENDS FB_DeviceBase
VAR_INPUT
    PosOpen : BOOL;
END_VAR
VAR
    PosTmr : TON;
END_VAR

PosTmr(IN := Out AND NOT PosOpen, PT := T#3s);
Fault := PosTmr.Q;
SUPER^();
END_FUNCTION_BLOCK
```

```iecst
(* Project: application and I/O mapping, outside the library *)
PROGRAM Plant
VAR
    Pump1  : FB_Motor2;
    Valve1 : FB_Valve2;
    Devices: ARRAY[1..2] OF I_Device;
    i      : INT;
    Dummy  : BOOL;
END_VAR

Devices[1] := Pump1;
Devices[2] := Valve1;

// Evaluate fault sources from field I/O (mapped globals, symbolic)
Pump1(Reset := Reset_PB, Permissive := EStop_OK, Feedback := DI_Pump1_Fbk);
Valve1(Reset := Reset_PB, Permissive := EStop_OK, PosOpen := DI_Valve1_Open);

// Uniform command through the interface
FOR i := 1 TO 2 DO
    Dummy := Devices[i].Command(Activate := Sequence_Req[i]);
END_FOR;

DO_Pump1_Run  := Pump1.Out;
DO_Valve1_Open:= Valve1.Out;
END_PROGRAM
```

**Output / behavior**

1. `FB_DeviceBase` implements the common state machine once, so motors and valves share consistent command, permissive, and fault handling.
2. `FB_Motor2` and `FB_Valve2` add only their device-specific feedback supervision and set `Fault`.
3. The sequencer drives both devices through `I_Device` without knowing their concrete types.
4. I/O mapping (`DI_`, `DO_` variables) lives in the project, so the library has no hardware dependencies.
5. Adding a new device type requires only a new derived FB that implements the same interface.

**Conclusion**: this structure shows the value of inheritance for shared behavior, interfaces for uniform control, and library layering for reuse. The exact syntax for `SUPER^()`, protected sections, interface arrays, and method call semantics varies between engineering tools, so adapt the code to the target environment and verify behavior on the target firmware. The scan-order dependency (feedback evaluated before the base body) should be confirmed by test.

---

### Testing and Quality Assurance for Function Blocks

#### Unit Testing

Each FB is testable in isolation because its inputs, outputs, and state are explicit.

```iecst
(* Test fixture for FB_Motor *)
PROGRAM Test_FB_Motor
VAR
    DUT        : FB_Motor;          // Device under test
    Step       : INT := 0;
    TestTmr    : TON;
    Passed     : BOOL;
END_VAR

CASE Step OF
    0:  // Initial: all permissives healthy, no start
        DUT(Start := FALSE, Stop_OK := TRUE, Fault_OK := TRUE, Feedback := FALSE);
        IF NOT DUT.Run THEN Step := 1; END_IF;
    1:  // Start pulse: expect Run TRUE
        DUT(Start := TRUE, Stop_OK := TRUE, Fault_OK := TRUE, Feedback := TRUE);
        IF DUT.Run THEN Step := 2; END_IF;
    2:  // Release start: seal-in must hold Run
        DUT(Start := FALSE, Stop_OK := TRUE, Fault_OK := TRUE, Feedback := TRUE);
        IF DUT.Run THEN Step := 3; END_IF;
    3:  // Open stop circuit: expect Run FALSE
        DUT(Start := FALSE, Stop_OK := FALSE, Fault_OK := TRUE, Feedback := TRUE);
        Passed := NOT DUT.Run;
END_CASE;
END_PROGRAM
```

Dedicated frameworks exist in several engineering ecosystems for automated PLC unit testing, and their capabilities differ [Unverified for any given toolchain].

| Test type | Focus |
| --- | --- |
| **Unit tests** | Individual FB behavior against its interface |
| **Boundary tests** | Limits, zero divisors, saturation, array bounds |
| **State-machine coverage** | Every state and every transition exercised |
| **Timing tests** | Behavior across different task periods |
| **Regression tests** | Library upgrades produce unchanged results where expected |
| **Simulation or virtual commissioning** | Integration with a plant model before hardware |

#### Static Analysis and Review

- Check naming conventions, unused variables, uninitialized variables, and unreachable code.
- Enforce rules such as "no global access inside library FBs" and "single writer per output".
- Apply coding standards such as PLCopen coding guidelines or an in-house standard.
- Perform peer review of interface changes, since they affect all callers.

---

### Online Change, Re-Initialization, and Instance Data

| Scenario | Typical behavior |
| --- | --- |
| **Changing the FB body only** | Often accepted by online change, with instance data preserved |
| **Adding or removing variables** | May re-initialize the instance or require a full download, depending on the tool |
| **Changing a structure used as FB input** | Often forces a full download, and may reset retained data |
| **Renaming or moving instances** | May cause data loss for retained values |

Behavior is highly vendor- and version-specific [Unverified for any given toolchain], so rehearse online changes in simulation. For retained instance data, define explicit **migration logic** on startup, for example a version field in the retained structure that triggers reinitialization when the layout changes.

---

### Exposing Function Blocks to Industry 4.0 Layers

| Mechanism | Application |
| --- | --- |
| **OPC UA information models** | FB instances and structures map to OPC UA objects and types, so equipment appears as typed objects with methods and properties |
| **Companion specifications** | Standardized models for machine types (for example PackML, EUROMAP, and PLCopen-based models) align FB interfaces with an agreed semantic model |
| **Standardized state models** | PackML state machines, implemented as a library FB, give consistent machine states for MES and OEE reporting |
| **Asset Administration Shell concepts** | Equipment data and capabilities described in a vendor-neutral digital representation |
| **Digital twins and simulation** | Interface-based FBs allow substitution of simulated devices for real ones |

Design considerations:

- Publish **structures** (for example `ST_MotorSts`) for consistent snapshots, rather than many scattered tags.
- Restrict **write access** to commands, and apply the principle of least privilege (see IEC 62443).
- Document **engineering units, ranges, and semantics** in the type definitions.
- Methods exposed over OPC UA execute asynchronously relative to the scan, so design them to **set a request** that the cyclic code evaluates, rather than directly manipulating outputs.

---

### Common Pitfalls and Troubleshooting

| Issue | Cause | Remedy |
| --- | --- | --- |
| Timer or edge detector misbehaves | Shared instance or conditional call | One instance per use, call every scan |
| Device logic "freezes" | FB not called in some scans | Call unconditionally, gate with inputs |
| Behavior changes after library upgrade | Semantic change with a compatible interface | Pin versions, read the change log, run regression tests |
| One-scan delay between blocks | Consumer called before producer | Order calls producer first, or document the delay |
| Hidden coupling | FB reads or writes globals | Pass data through inputs and outputs |
| Large structure copy overhead | Passing by `VAR_INPUT` | Use `VAR_IN_OUT` where acceptable |
| Retained data lost after online change | Instance layout changed | Plan downloads, version retained structures |
| CPU fault from interface call | Unassigned interface reference | Validate before calling |
| Derived block misbehaves | Base body not called, or called in the wrong order | Review `SUPER^()` usage and ordering |
| Deep inheritance becomes unmaintainable | Overuse of `EXTENDS` | Prefer composition and shallow hierarchies |
| Cannot reuse on another PLC | Vendor-specific blocks or OOP syntax | Isolate vendor-specific code behind an adapter layer |
| Scan time grows with instance count | Many heavy instances in one task | Split into tasks, optimize algorithms, profile |
| Library cannot be opened | Missing tool version or dependency | Archive tool and dependency versions with the project |

**Debugging tools**: online monitoring of instance variables, breakpoints and single-cycle stepping (where supported), watch lists on instance members, cross-reference lists, trace and logging features, and forcing (use with extreme caution because it bypasses logic and can create hazards).

---

### Best Practices

- Model **one piece of equipment or one behavior** per function block, with a small, stable, documented interface.
- Declare **one instance per use**, call every instance **unconditionally every scan**, and read outputs after the call.
- Use **structures** for grouped commands, status, and configuration to keep interfaces stable.
- Keep library FBs **free of direct addresses and global variables**, and place I/O mapping in the project.
- Assign each output **in exactly one place**, and define a documented **safe state** for faults and disabled operation.
- Use **interfaces** to decouple callers from implementations, and **composition** before inheritance.
- Keep inheritance hierarchies **shallow**, and treat public pins, methods, and properties as contracts.
- Validate **interface references, array indices, and divisors** before use, and avoid pointers in safety-related code.
- Apply **semantic versioning**, pin library versions per project, keep change logs, and run **regression tests** before upgrades.
- Write **unit tests** for every library FB, covering each state and transition, and test across realistic task periods.
- Verify **timing and WCET** on the target CPU when using dynamic dispatch or many instances.
- Isolate vendor-specific features behind an **adapter layer** to ease portability.
- Do not implement **personnel-safety functions** (emergency stop, light curtains, guard interlocks) in standard function blocks alone. Use safety-rated hardware and certified safety libraries per applicable standards (for example IEC 62061 and ISO 13849).
- Apply least privilege to FB data exposed through OPC UA or other networks (see IEC 62443).
- Keep programs and libraries under **version control**, and archive the engineering tool version.
- Test on the **target hardware and firmware**, since OOP support, instance memory layout, online-change behavior, and call semantics may vary by platform and firmware version.

**Key Points**

- Function blocks combine **state and behavior** into reusable, testable units, and **instances** keep each use independent.
- OOP features (**methods, properties, inheritance, interfaces, polymorphism**) support modular equipment design, but they add complexity and tool dependency, so apply them where they clearly reduce duplication or decouple components.
- **Libraries** succeed through stable interfaces, layered dependencies, versioning discipline, and regression testing.
- Vendor implementations differ in OOP support, library formats, memory layout, online change, and dynamic-feature restrictions, even though IEC 61131-3 provides the common foundation.

---

**Related Topics**

- Structured Text programming
- Sequential Function Chart programming
- Data types, variables, and memory addressing
- Program Organization Units and task configuration
- IEC 61131-3 Edition 3 object-oriented extensions in depth
- PLCopen motion control function blocks
- PLCopen XML exchange and library portability
- PackML and ISA-88 state models
- OPC UA information modeling and companion specifications
- Unit testing, simulation, and virtual commissioning for PLC code
- Coding standards and static analysis for PLC projects
- Industrial cybersecurity for exposed variables and methods (IEC 62443)
- Functional safety libraries and restrictions (IEC 61508, IEC 62061, ISO 13849)