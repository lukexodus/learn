## Object Oriented PLC Programming


### Overview

Object oriented (OO) PLC programming applies encapsulation, inheritance, interfaces, and polymorphism to IEC 61131-3 control software. Instead of one large program that shares global tags, the application becomes a set of collaborating **objects**, each owning its state and exposing a small set of **methods**. The IEC 61131-3 *function block* (FB) already behaves like a class whose instances are objects. Edition 3 of the standard (2013) extended it with methods, interfaces, inheritance, and access control.

**Key Points**

- An FB instance is the natural object: its internal variables persist between scans, and methods operate on that state.
- **Interfaces** define a contract (method signatures only). Client code depends on the interface, not on the concrete device, so a pneumatic gripper, an electric gripper, and a simulated gripper become interchangeable.
- **Inheritance** (`EXTENDS`) is single inheritance for FBs. **`IMPLEMENTS`** allows one FB to satisfy several interfaces.
- Memory is normally **statically allocated** at compile time. This keeps scan-time behavior predictable and is a deliberate difference from desktop OO languages.
- Scan-cycle execution still applies. Methods run to completion inside the calling task, so long operations must be written as non-blocking state machines.
- Vendor support differs. CODESYS-based environments and Beckhoff TwinCAT 3 implement most OO features, while many other PLC ecosystems implement few or none. Verify keyword and feature support against the target runtime's current documentation.
- OO is a structuring tool. Used on simple discrete logic or on safety-certified code paths, it can add cost without benefit [Inference].

### Background and Standardization

| Topic | Summary |
| --- | --- |
| IEC 61131-3 Edition 1 / 2 (1993 / 2003) | Function blocks as data-plus-algorithm units. No methods, interfaces, or inheritance. |
| IEC 61131-3 Edition 3 (2013) | Adds `CLASS`, `METHOD`, `INTERFACE`, `EXTENDS`, `IMPLEMENTS`, access specifiers, `ABSTRACT`/`FINAL`/`OVERRIDE`, `THIS`/`SUPER`, namespaces, and references. |
| Vendor extensions | Properties, constructor-like `FB_init`, destructor-like `FB_exit`, dynamic allocation operators, and interface query operators are commonly vendor-specific. Whether a given item appears in the standard text should be checked per feature [Unverified]. |
| PLCopen coding guidelines | Naming and structuring recommendations that apply to both procedural and OO code. |

Indicative platform support (check current vendor documentation for each release):

| Environment | OO support |
| --- | --- |
| CODESYS V3 and OEM runtimes built on it | FBs with methods, interfaces, inheritance, properties, `ABSTRACT`/`FINAL`; exact keywords depend on version [Unverified] |
| Beckhoff TwinCAT 3 | FBs with methods, properties, interfaces, inheritance, `FB_init`/`FB_exit`; no separate `CLASS` keyword in common use [Unverified for the newest builds] |
| Rockwell Studio 5000, classic Siemens TIA Portal FBs | Reuse is typically through Add-On Instructions or parameterized FBs rather than interfaces and inheritance [Unverified for newest releases] |

Examples below use IEC 61131-3 Structured Text in a single-file textual notation for readability. CODESYS and TwinCAT split the declaration and the body of every object into separate editors, and some use vendor-specific enum access syntax. Treat the listings as portable in structure, not as copy-paste for one IDE.

### Concept Mapping

| OO concept | PLC construct | Notes |
| --- | --- | --- |
| Class | `FUNCTION_BLOCK` with methods (or `CLASS` where supported) | An FB also has a body that can run cyclically. A Edition 3 `CLASS` has no body. |
| Object | FB instance | Declared in a `VAR` section, so allocated statically. |
| Method | `METHOD ... END_METHOD` | Locals are temporary per call. Persistent state lives in instance variables. |
| Constructor | `FB_init` (vendor feature) | Runs at initialization. Additional input parameters are allowed in some tools. |
| Destructor | `FB_exit` (vendor feature) | Called on teardown or download. |
| Interface | `INTERFACE` | Method signatures only. |
| Inheritance | `EXTENDS` | Single inheritance for FBs. |
| Interface implementation | `IMPLEMENTS I_A, I_B` | Multiple interfaces allowed. |
| Polymorphism | Interface-typed variables and overridden methods | Call dispatch resolved at run time. |
| Encapsulation | `PUBLIC`, `PRIVATE`, `PROTECTED`, `INTERNAL` | `INTERNAL` limits access to the namespace or library. |
| Abstract member | `ABSTRACT` on FB and method | Version-dependent in some tools [Unverified]. |
| Sealing | `FINAL` | Prevents further extension or override. |
| Self reference | `THIS^` | Pointer-style self reference. |
| Base reference | `SUPER^` | Forces call of the base implementation. |
| Property | `PROPERTY` with get/set accessors | Vendor-provided in CODESYS and TwinCAT. |
| Namespace | `NAMESPACE` | Avoids name collisions in libraries. |

### Language Element Reference

**Interface declaration**

```pascal
INTERFACE I_Gripper
    METHOD Close : BOOL
        VAR_INPUT
            TargetForce : REAL;
        END_VAR
    END_METHOD
    METHOD Open : BOOL
    END_METHOD
    METHOD Cycle
    END_METHOD
    METHOD IsHolding : BOOL
    END_METHOD
    METHOD IsFaulted : BOOL
    END_METHOD
    METHOD IsIdle : BOOL
    END_METHOD
END_INTERFACE
```

**Inheritance and implementation**

```pascal
FUNCTION_BLOCK ABSTRACT FB_GripperBase IMPLEMENTS I_Gripper
FUNCTION_BLOCK FB_PneumaticGripper EXTENDS FB_GripperBase
FUNCTION_BLOCK FB_Hybrid EXTENDS FB_Base IMPLEMENTS I_A, I_B
```

**Constructor-like initialization** (vendor feature, TwinCAT and CODESYS style):

```pascal
METHOD FB_init : BOOL
VAR_INPUT
    bInitRetains : BOOL;   (* TRUE: retain variables are initialized *)
    bInCopyCode  : BOOL;   (* TRUE: instance is being copied (online change) *)
    MaxForce     : REAL;   (* additional "constructor" parameter *)
END_VAR
    _maxForce := MaxForce;
```

Instantiation passes the extra parameter in the declaration:

```pascal
VAR
    pneumatic : FB_PneumaticGripper(MaxForce := 60.0);
END_VAR
```

In TwinCAT 3, a derived FB's `FB_init` is generally expected to repeat the base `FB_init` parameters and call `SUPER^.FB_init(bInitRetains, bInCopyCode, ...)`. The exact rules differ between tools and versions [Unverified].

**Property** (vendor feature). Accessors are separate editors in the IDE and are shown here in one block:

```pascal
PROPERTY PUBLIC MaxForce : REAL
(* GET accessor *)
    MaxForce := _maxForce;
(* SET accessor *)
    IF (MaxForce > 0.0) AND (MaxForce <= HW_FORCE_LIMIT) THEN
        _maxForce := MaxForce;
    END_IF
```

**Interface reference safety.** An interface variable that has never been assigned is a null reference. Calling a method through it commonly raises a runtime exception that can stop the PLC task. Guard the call:

```pascal
IF _gripper <> 0 THEN
    _gripper.Cycle();
END_IF
```

### Worked Example: Gripper Abstraction for a Pick Station

**Scenario:** a robotic pick station can be fitted with either a pneumatic or an electric gripper. The station sequence must not change when the gripper type changes. The design uses an interface for the contract, an abstract base class for shared safety logic, and one derived class per hardware type.

```mermaid
classDiagram
    class I_Gripper {
        \<\<interface\>\>
        +Close(TargetForce REAL) BOOL
        +Open() BOOL
        +Cycle()
        +IsHolding() BOOL
        +IsFaulted() BOOL
        +IsIdle() BOOL
    }
    class FB_GripperBase {
        \<\<abstract\>\>
        #_state E_GripperState
        #_maxForce REAL
        #_targetForce REAL
        +Close(TargetForce REAL) BOOL
        +Open() BOOL
        +Cycle()
        #DriveClose(Force REAL) BOOL*
        #DriveOpen() BOOL*
        #MeasuredForce() REAL*
        #IsOpenConfirmed() BOOL*
    }
    class FB_PneumaticGripper {
        +ForceFeedback REAL
        +OpenSensor BOOL
        +CloseValve BOOL
        +OpenValve BOOL
        +RegulatorSetpoint REAL
    }
    class FB_ElectricGripper {
        +MotorCurrent REAL
        +ActPosition REAL
        +TorqueCmd REAL
    }
    class FB_MockGripper {
        +CloseCalls UINT
        +LastForce REAL
    }
    class FB_PickStation {
        -_gripper I_Gripper
        -_step INT
        +Attach(Gripper I_Gripper) BOOL
        +Run()
    }
    I_Gripper <|.. FB_GripperBase
    I_Gripper <|.. FB_MockGripper
    FB_GripperBase <|-- FB_PneumaticGripper
    FB_GripperBase <|-- FB_ElectricGripper
    FB_PickStation o-- I_Gripper : uses
```

**Step 1: enumeration**

```pascal
{attribute 'qualified_only'}
TYPE E_GripperState :
(
    Idle := 0,
    Closing,
    Holding,
    Opening,
    Fault
);
END_TYPE
```

**Step 2: abstract base class (Template Method pattern).** `Close`, `Open`, and `Cycle` implement the fixed algorithm and safety checks. The four hardware-specific steps are abstract hooks.

```pascal
FUNCTION_BLOCK ABSTRACT FB_GripperBase IMPLEMENTS I_Gripper
VAR PROTECTED
    _state       : E_GripperState := E_GripperState.Idle;
    _maxForce    : REAL := 80.0;
    _targetForce : REAL;
END_VAR

(* ---- Public contract ---- *)
METHOD PUBLIC Close : BOOL
VAR_INPUT
    TargetForce : REAL;
END_VAR
    Close := FALSE;
    IF _state <> E_GripperState.Idle THEN
        RETURN;                                   (* precondition: must be idle *)
    END_IF
    IF (TargetForce <= 0.0) OR (TargetForce > _maxForce) THEN
        _state := E_GripperState.Fault;           (* invalid request *)
        RETURN;
    END_IF
    _targetForce := TargetForce;
    IF THIS^.DriveClose(Force := TargetForce) THEN
        _state := E_GripperState.Closing;
        Close := TRUE;
    ELSE
        _state := E_GripperState.Fault;
    END_IF
END_METHOD

METHOD PUBLIC Open : BOOL
    Open := FALSE;
    IF _state = E_GripperState.Opening THEN
        RETURN;                                   (* already opening *)
    END_IF
    IF THIS^.DriveOpen() THEN
        _state := E_GripperState.Opening;         (* also recovers from Fault *)
        Open := TRUE;
    END_IF
END_METHOD

METHOD PUBLIC Cycle
VAR
    force : REAL;
END_VAR
    force := THIS^.MeasuredForce();
    CASE _state OF
        E_GripperState.Closing:
            IF force > _maxForce THEN
                THIS^.DriveOpen();
                _state := E_GripperState.Fault;
            ELSIF force >= _targetForce THEN
                _state := E_GripperState.Holding;
            END_IF
        E_GripperState.Opening:
            IF THIS^.IsOpenConfirmed() THEN
                _state := E_GripperState.Idle;
            END_IF
    END_CASE
END_METHOD

METHOD PUBLIC IsHolding : BOOL
    IsHolding := (_state = E_GripperState.Holding);
END_METHOD

METHOD PUBLIC IsFaulted : BOOL
    IsFaulted := (_state = E_GripperState.Fault);
END_METHOD

METHOD PUBLIC IsIdle : BOOL
    IsIdle := (_state = E_GripperState.Idle);
END_METHOD

(* ---- Hooks implemented by derived classes ---- *)
METHOD PROTECTED ABSTRACT DriveClose : BOOL
VAR_INPUT
    Force : REAL;
END_VAR
END_METHOD

METHOD PROTECTED ABSTRACT DriveOpen : BOOL
END_METHOD

METHOD PROTECTED ABSTRACT MeasuredForce : REAL
END_METHOD

METHOD PROTECTED ABSTRACT IsOpenConfirmed : BOOL
END_METHOD
```

**Step 3: pneumatic implementation**

```pascal
FUNCTION_BLOCK FB_PneumaticGripper EXTENDS FB_GripperBase
VAR_INPUT
    ForceFeedback : REAL;     (* N, scaled from a pressure transducer *)
    OpenSensor    : BOOL;     (* end-position switch: fully open *)
END_VAR
VAR_OUTPUT
    CloseValve        : BOOL;
    OpenValve         : BOOL;
    RegulatorSetpoint : REAL; (* bar *)
END_VAR
VAR CONSTANT
    N_PER_BAR : REAL := 25.0; (* illustrative scaling factor *)
END_VAR

METHOD PROTECTED OVERRIDE DriveClose : BOOL
VAR_INPUT
    Force : REAL;
END_VAR
    RegulatorSetpoint := Force / N_PER_BAR;
    OpenValve  := FALSE;
    CloseValve := TRUE;
    DriveClose := TRUE;
END_METHOD

METHOD PROTECTED OVERRIDE DriveOpen : BOOL
    CloseValve := FALSE;
    OpenValve  := TRUE;
    DriveOpen  := TRUE;
END_METHOD

METHOD PROTECTED OVERRIDE MeasuredForce : REAL
    MeasuredForce := ForceFeedback;
END_METHOD

METHOD PROTECTED OVERRIDE IsOpenConfirmed : BOOL
    IsOpenConfirmed := OpenSensor;
END_METHOD
```

The `OVERRIDE` keyword is optional or unsupported in some tools. Where available it makes the compiler verify that a base method with the same signature exists [Unverified per vendor].

**Step 4: electric implementation (differences only).** The class uses motor current as a force estimate and a position tolerance to confirm opening.

```pascal
FUNCTION_BLOCK FB_ElectricGripper EXTENDS FB_GripperBase
VAR_INPUT
    MotorCurrent : REAL;      (* A *)
    ActPosition  : REAL;      (* mm *)
END_VAR
VAR_OUTPUT
    TorqueCmd   : REAL;       (* N·m *)
    PositionCmd : REAL;       (* mm *)
END_VAR
VAR CONSTANT
    N_PER_A      : REAL := 12.0;   (* illustrative *)
    NM_PER_N     : REAL := 0.01;   (* illustrative *)
    OPEN_POS     : REAL := 0.0;
    POS_TOL      : REAL := 0.5;
END_VAR

METHOD PROTECTED OVERRIDE DriveClose : BOOL
VAR_INPUT
    Force : REAL;
END_VAR
    TorqueCmd  := Force * NM_PER_N;
    DriveClose := TRUE;
END_METHOD

METHOD PROTECTED OVERRIDE DriveOpen : BOOL
    TorqueCmd   := 0.0;
    PositionCmd := OPEN_POS;
    DriveOpen   := TRUE;
END_METHOD

METHOD PROTECTED OVERRIDE MeasuredForce : REAL
    MeasuredForce := MotorCurrent * N_PER_A;
END_METHOD

METHOD PROTECTED OVERRIDE IsOpenConfirmed : BOOL
    IsOpenConfirmed := ABS(ActPosition - OPEN_POS) <= POS_TOL;
END_METHOD
```

**Step 5: client class depending only on the interface**

```pascal
FUNCTION_BLOCK FB_PickStation
VAR_INPUT
    StartCmd   : BOOL;
    ReleaseCmd : BOOL;
    GripForce  : REAL := 40.0;
END_VAR
VAR_OUTPUT
    PartsHandled : UDINT;
    FaultCode    : INT;
END_VAR
VAR
    _gripper : I_Gripper;
    _step    : INT := 0;
END_VAR

METHOD PUBLIC Attach : BOOL
VAR_INPUT
    Gripper : I_Gripper;
END_VAR
    _gripper := Gripper;
    Attach   := (_gripper <> 0);
END_METHOD

METHOD PUBLIC Run
    IF _gripper = 0 THEN
        FaultCode := 1;                 (* no gripper attached *)
        RETURN;
    END_IF

    _gripper.Cycle();
    IF _gripper.IsFaulted() AND (_step <> 90) THEN
        _step := 90;
    END_IF

    CASE _step OF
        0:  IF StartCmd THEN
                IF _gripper.Close(TargetForce := GripForce) THEN
                    _step := 10;
                END_IF
            END_IF
        10: IF _gripper.IsHolding() THEN
                _step := 20;
            END_IF
        20: IF ReleaseCmd THEN
                IF _gripper.Open() THEN
                    _step := 30;
                END_IF
            END_IF
        30: IF _gripper.IsIdle() THEN
                PartsHandled := PartsHandled + 1;
                _step := 0;
            END_IF
        90: IF _gripper.Open() THEN     (* recovery path *)
                _step := 30;
            END_IF
    END_CASE
END_METHOD
```

**Step 6: wiring in the program.** Only this layer knows the concrete types.

```pascal
PROGRAM MAIN
VAR
    pneumatic   : FB_PneumaticGripper;
    electric    : FB_ElectricGripper;
    station     : FB_PickStation;
    useElectric : BOOL := FALSE;
    initDone    : BOOL;
END_VAR

IF NOT initDone THEN
    IF useElectric THEN
        station.Attach(Gripper := electric);
    ELSE
        station.Attach(Gripper := pneumatic);
    END_IF
    initDone := TRUE;
END_IF

station.Run();
```

**Output**

The trace below was derived by hand from the listings above for the pneumatic variant (`_maxForce` = 80, `GripForce` = 40), assuming hardware inputs are mapped before `Run`. It is not a captured run.

| Scan | Inputs | Station step | Gripper state | Notes |
| --- | --- | --- | --- | --- |
| 1 | `StartCmd` = TRUE | 0 → 10 | Idle → Closing | `Close(40)` returns TRUE, `CloseValve` = TRUE, `RegulatorSetpoint` = 1.6 |
| 2 | `ForceFeedback` = 12 | 10 | Closing | 12 < 40, so waiting |
| 3 | `ForceFeedback` = 41 | 10 → 20 | Closing → Holding | `Cycle` runs before the `CASE`, so both transitions occur in this scan |
| 4 | `ReleaseCmd` = TRUE | 20 → 30 | Holding → Opening | `OpenValve` = TRUE |
| 5 | `OpenSensor` = TRUE | 30 → 0 | Opening → Idle | `PartsHandled` = 1 |
| Alt. 3 | `ForceFeedback` = 95 | 10 → 90 | Closing → Fault | `DriveOpen` called by `Cycle`, `IsFaulted()` triggers recovery |
| Alt. 4 | none | 90 → 30 | Fault → Opening | `Open()` permitted from `Fault` |

**Sequence of a polymorphic call**

```mermaid
sequenceDiagram
    participant Main as MAIN
    participant St as FB_PickStation
    participant Itf as I_Gripper reference
    participant Impl as FB_PneumaticGripper
    Main->>St: Attach(Gripper := pneumatic)
    Main->>St: Run()
    St->>Itf: Close(TargetForce := 40.0)
    Itf->>Impl: dispatch to Close (inherited from FB_GripperBase)
    Impl->>Impl: validate preconditions
    Impl->>Impl: THIS^.DriveClose(40.0) resolves to overridden method
    Impl-->>St: TRUE
```

### Polymorphism Internals and Cost

Runtimes typically implement an interface reference as a pair: a pointer to the instance and a pointer to a table of method entry points. The exact representation is runtime-specific [Unverified].

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 402" width="760" height="402" role="img" font-family="monospace" font-size="11">
<title>Interface call dispatch, conceptual (svg_diagram)</title>
<text x="380" y="20" text-anchor="middle" font-size="14" font-weight="bold" fill="currentColor">Interface Call Dispatch, conceptual (svg_diagram)</text>
<text x="105" y="52" text-anchor="middle" font-weight="bold" fill="currentColor">_gripper : I_Gripper</text>
<rect x="20" y="60" width="170" height="80" fill="none" stroke="currentColor" stroke-width="2" />
<line x1="20" y1="100" x2="190" y2="100" stroke="currentColor" />
<text x="105" y="85" text-anchor="middle" fill="currentColor">instance pointer</text>
<text x="105" y="125" text-anchor="middle" fill="currentColor">itable pointer</text>
<text x="395" y="52" text-anchor="middle" font-weight="bold" fill="currentColor">pneumatic : FB_PneumaticGripper</text>
<rect x="290" y="60" width="210" height="120" fill="none" stroke="currentColor" stroke-width="2" />
<line x1="290" y1="100" x2="500" y2="100" stroke="currentColor" />
<line x1="290" y1="140" x2="500" y2="140" stroke="currentColor" />
<text x="395" y="84" text-anchor="middle" fill="currentColor">base data: _state, _maxForce</text>
<text x="395" y="124" text-anchor="middle" fill="currentColor">derived data: valves, inputs</text>
<text x="395" y="164" text-anchor="middle" fill="currentColor">method table pointer</text>
<text x="645" y="52" text-anchor="middle" font-weight="bold" fill="currentColor">itable for I_Gripper</text>
<rect x="550" y="60" width="190" height="144" fill="none" stroke="currentColor" stroke-width="2" />
<line x1="550" y1="84" x2="740" y2="84" stroke="currentColor" />
<line x1="550" y1="108" x2="740" y2="108" stroke="currentColor" />
<line x1="550" y1="132" x2="740" y2="132" stroke="currentColor" />
<line x1="550" y1="156" x2="740" y2="156" stroke="currentColor" />
<line x1="550" y1="180" x2="740" y2="180" stroke="currentColor" />
<text x="558" y="76" fill="currentColor">Close -&gt; Base.Close</text>
<text x="558" y="100" fill="currentColor">Open -&gt; Base.Open</text>
<text x="558" y="124" fill="currentColor">Cycle -&gt; Base.Cycle</text>
<text x="558" y="148" fill="currentColor">IsHolding -&gt; Base.IsHolding</text>
<text x="558" y="172" fill="currentColor">IsFaulted -&gt; Base.IsFaulted</text>
<text x="558" y="196" fill="currentColor">IsIdle -&gt; Base.IsIdle</text>
<rect x="265" y="240" width="260" height="120" fill="none" stroke="currentColor" stroke-width="2" />
<line x1="265" y1="264" x2="525" y2="264" stroke="currentColor" />
<line x1="265" y1="288" x2="525" y2="288" stroke="currentColor" />
<line x1="265" y1="312" x2="525" y2="312" stroke="currentColor" />
<line x1="265" y1="336" x2="525" y2="336" stroke="currentColor" />
<text x="395" y="256" text-anchor="middle" font-weight="bold" fill="currentColor">method table (virtual)</text>
<text x="273" y="280" fill="currentColor">DriveClose -&gt; Pneu.DriveClose</text>
<text x="273" y="304" fill="currentColor">DriveOpen -&gt; Pneu.DriveOpen</text>
<text x="273" y="328" fill="currentColor">MeasuredForce -&gt; Pneu.MeasuredForce</text>
<text x="273" y="352" fill="currentColor">IsOpenConf -&gt; Pneu.IsOpenConf</text>
<line x1="190" y1="80" x2="290" y2="80" stroke="currentColor" stroke-width="1.5" marker-end="url(#arr)" />
<polyline points="190,120 210,120 210,222 530,222 530,80 550,80" fill="none" stroke="currentColor" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="395" y1="180" x2="395" y2="240" stroke="currentColor" stroke-width="1.5" marker-end="url(#arr)" />
<text x="380" y="380" text-anchor="middle" opacity="0.8" fill="currentColor">Pneu = FB_PneumaticGripper, Base = FB_GripperBase.</text>
<text x="380" y="394" text-anchor="middle" opacity="0.8" fill="currentColor">Conceptual layout only; the real representation is runtime-specific [Unverified].</text>
</svg>

**Execution cost model.** Each interface or virtual call adds an indirect jump compared with a direct call. For a task with cycle period $T_{cycle}$:

$$C_{scan} = C_{direct} + n_{itf}\,\delta_{itf}, \qquad U = \frac{C_{scan}}{T_{cycle}} \le U_{max}$$

Here $C_{direct}$ is the execution time of the logic itself and $n_{itf}$ is the number of interface or virtual calls per scan. The per-call overhead $\delta_{itf}$ is platform-dependent and should be measured on the target hardware.

**Example (assumed illustrative values):** $C_{direct} = 350\,\mu s$, $n_{itf} = 120$, $\delta_{itf} = 0.4\,\mu s$. Then $C_{scan} = 350 + 48 = 398\,\mu s$. For $T_{cycle} = 1\,ms$, $U = 0.398$. In this assumed case the dispatch overhead is about 12% of the scan cost. [Inference] In most designs the structure of the logic dominates the cost of dispatch, but this should be benchmarked on the target runtime.

### Design Principles in a PLC Context

| Principle | Application to PLC code |
| --- | --- |
| Single responsibility | One FB per device or concept (gripper, axis, interlock). Separate device logic from sequencing. |
| Open/closed | Add a new gripper type by adding a derived FB, without editing the station. |
| Liskov substitution | Any `I_Gripper` implementation must be usable wherever the interface is expected. |
| Interface segregation | Prefer small interfaces (`I_Gripper`, `I_Homeable`) over one large device interface. |
| Dependency inversion | Sequences depend on interfaces; hardware FBs depend on those same interfaces. |
| Composition over inheritance | Use `EXTENDS` only for true "is-a" relationships. Prefer holding an interface reference for "has-a". |

**Liskov substitution as contracts.** For a subtype $S$ of a type $T$ and any method $m$:

$$\text{Pre}_{T.m} \Rightarrow \text{Pre}_{S.m} \qquad \text{Post}_{S.m} \Rightarrow \text{Post}_{T.m} \qquad \text{Inv}_{S} \Rightarrow \text{Inv}_{T}$$

A derived class may accept at least what the base accepts and must guarantee at least what the base guarantees. In the example, the contract of `Close` says it returns FALSE when the gripper is not ready. A derived electric gripper that additionally requires homing must express that by returning FALSE, never by raising a new failure mode the contract does not describe.

### Design Patterns for Automation

| Pattern | PLC use | Mechanism |
| --- | --- | --- |
| Template Method | Shared safety and sequencing in a base FB, hardware steps in derived FBs | `ABSTRACT` methods (as in the gripper) |
| Strategy | Swappable algorithms (trajectory, filter, controller) | Interface reference assigned at startup |
| State | Machine states as objects | One FB per state implementing a common interface |
| Command / Skill | Robot skills such as pick, place, inspect, executed by a sequencer | `I_Skill` interface plus an array of references |
| Hardware abstraction layer | Same logic on simulator and real I/O | Interface per device class, mock and real implementations |
| Adapter | Wrap a vendor drive library behind a house interface | Wrapper FB that implements the house interface |
| Observer | Notify listeners of events | Possible with fixed-size arrays of interface references. Avoid dynamic subscribe/unsubscribe in hard real-time code. |

**State pattern with statically allocated state objects**

```pascal
INTERFACE I_ConveyorState
    METHOD Step : INT                 (* returns index of next state *)
        VAR_INPUT
            StartCmd  : BOOL;
            PartAtEnd : BOOL;
            Fault     : BOOL;
        END_VAR
    END_METHOD
END_INTERFACE

FUNCTION_BLOCK FB_Conveyor
VAR
    _stopped : FB_StateStopped;       (* each implements I_ConveyorState *)
    _running : FB_StateRunning;
    _faulted : FB_StateFaulted;
    _states  : ARRAY[0..2] OF I_ConveyorState;
    _current : INT := 0;
    _ready   : BOOL;
END_VAR

METHOD PUBLIC Run
VAR_INPUT
    StartCmd  : BOOL;
    PartAtEnd : BOOL;
    Fault     : BOOL;
END_VAR
    IF NOT _ready THEN
        _states[0] := _stopped;
        _states[1] := _running;
        _states[2] := _faulted;
        _ready := TRUE;
    END_IF
    _current := _states[_current].Step(StartCmd := StartCmd,
                                       PartAtEnd := PartAtEnd,
                                       Fault := Fault);
END_METHOD
```

All state objects exist for the lifetime of the program, so no allocation happens at run time and the state table is bounded and inspectable.

**Skill sequencer (Command / Composite flavor)**

```pascal
INTERFACE I_Skill
    METHOD Start : BOOL     END_METHOD
    METHOD Cycle            END_METHOD
    METHOD IsDone : BOOL    END_METHOD
    METHOD IsError : BOOL   END_METHOD
END_INTERFACE

FUNCTION_BLOCK FB_SkillSequencer
VAR CONSTANT
    MAX_SKILLS : INT := 16;
END_VAR
VAR_OUTPUT
    Error : BOOL;
END_VAR
VAR
    _skills  : ARRAY[1..MAX_SKILLS] OF I_Skill;
    _count   : INT;
    _idx     : INT := 1;
    _started : BOOL;
    _running : BOOL;
END_VAR

METHOD PUBLIC Add : BOOL
VAR_INPUT
    Skill : I_Skill;
END_VAR
    IF (_count < MAX_SKILLS) AND (Skill <> 0) THEN
        _count := _count + 1;
        _skills[_count] := Skill;
        Add := TRUE;
    END_IF
END_METHOD

METHOD PUBLIC Cycle
    IF NOT _running OR (_idx > _count) THEN
        RETURN;
    END_IF
    IF NOT _started THEN
        IF _skills[_idx].Start() THEN
            _started := TRUE;
        END_IF
    ELSE
        _skills[_idx].Cycle();
        IF _skills[_idx].IsError() THEN
            _running := FALSE;
            Error := TRUE;
        ELSIF _skills[_idx].IsDone() THEN
            _idx := _idx + 1;
            _started := FALSE;
        END_IF
    END_IF
END_METHOD
```

**Non-blocking handshake convention.** Skills and device methods return immediately. A common convention is `Start()` to request, `Cycle()` to advance once per scan, and `IsBusy()`, `IsDone()`, `IsError()` to report status. This keeps scan time bounded regardless of how long the physical action takes.

### Memory, Determinism, and Runtime Behavior

- **Static allocation:** FB instances are allocated at compile or download time. This gives fixed memory use and no fragmentation.
- **Dynamic allocation:** some runtimes offer operators such as `__NEW` and `__DELETE` [Unverified for specific versions]. Heap allocation time is generally not bounded and fragmentation can accumulate, so avoid it in hard real-time tasks and, where used, allocate only during initialization.
- **Method locals are temporary:** variables declared in a method's `VAR` block do not persist between calls. Persistent state must live in instance variables, or in `VAR_STAT` where the tool provides it.
- **Task ownership:** an FB instance is not thread-safe. Call its methods from a single task, or exchange data through a defined handshake when several tasks must interact.
- **Online change:** adding or removing instance variables, or changing an interface, can change the memory layout of existing instances. Many tools then cannot apply an online change and require a download that resets state. Behavior varies by tool and version.
- **Persistent and retain data:** initialization of retained data in inherited FBs depends on `FB_init` handling of `bInitRetains`. Test power-cycle behavior explicitly.
- **References and pointers:** an address stored in a pointer or reference can become invalid after a download or an online change in some runtimes [Unverified]. Re-establish references in an initialization step rather than assuming they persist.
- **Initialization order:** do not rely on the relative order in which separate instances run `FB_init`. Keep cross-instance dependencies out of constructors and resolve them in an explicit startup sequence.

### Testing

OO structure makes dependencies replaceable, which is the main enabler for automated testing on a PLC project.

**Mock implementation of the interface**

```pascal
FUNCTION_BLOCK FB_MockGripper IMPLEMENTS I_Gripper
VAR PUBLIC
    CloseCalls  : UINT;
    LastForce   : REAL;
    FailClose   : BOOL;
    HoldingResp : BOOL;
    FaultResp   : BOOL;
    IdleResp    : BOOL := TRUE;
END_VAR

METHOD Close : BOOL
VAR_INPUT
    TargetForce : REAL;
END_VAR
    CloseCalls := CloseCalls + 1;
    LastForce  := TargetForce;
    Close      := NOT FailClose;
END_METHOD

METHOD Open : BOOL
    Open := TRUE;
END_METHOD

METHOD Cycle
END_METHOD

METHOD IsHolding : BOOL
    IsHolding := HoldingResp;
END_METHOD

METHOD IsFaulted : BOOL
    IsFaulted := FaultResp;
END_METHOD

METHOD IsIdle : BOOL
    IsIdle := IdleResp;
END_METHOD
```

**Station tests using the mock**

| Test | Setup | Stimulus | Expected |
| --- | --- | --- | --- |
| Starts a grip | Mock idle, `GripForce` = 40 | `StartCmd` = TRUE, one scan | `CloseCalls` = 1, `LastForce` = 40 |
| Advances on hold | `HoldingResp` = TRUE | Scan from step 10 | Station moves to step 20 |
| Waits while not holding | `HoldingResp` = FALSE | Several scans | Station stays at step 10 |
| Refused close | `FailClose` = TRUE | `StartCmd` = TRUE | Station remains at step 0 |
| Fault recovery | `FaultResp` = TRUE | One scan | Station enters step 90 |
| Missing gripper | No `Attach` call | One scan | `FaultCode` = 1, no exception |
| Part counting | Full cycle with mock responses | Run to step 0 | `PartsHandled` incremented once |

**Contract tests for real implementations.** Run the same test suite against `FB_PneumaticGripper` and `FB_ElectricGripper` (with simulated inputs) to check that each satisfies the `I_Gripper` contract, including the Liskov conditions above.

**Tooling.** Unit-test frameworks exist for both major ecosystems (TcUnit for TwinCAT, and CODESYS Test Manager or community frameworks for CODESYS) [Unverified for current versions]. Hardware-in-the-loop and simulation runtimes complement them for timing and I/O behavior.

### Project Structure and Conventions

```plaintext
Application/
├── Interfaces/        I_Gripper, I_Skill, I_ConveyorState
├── Types/             E_GripperState, ST_StationConfig
├── Devices/
│   ├── Base/          FB_GripperBase (abstract)
│   ├── Pneumatic/     FB_PneumaticGripper
│   └── Electric/      FB_ElectricGripper
├── Skills/            FB_SkillPick, FB_SkillPlace
├── Sequences/         FB_PickStation, FB_SkillSequencer
├── Mocks/             FB_MockGripper
├── Tests/             test suites
└── Main/              MAIN (wiring only)
```

| Item | Common convention |
| --- | --- |
| Interfaces | Prefix `I_` (some Beckhoff-style projects use `ITF_`) |
| Function blocks | Prefix `FB_` |
| Enumerations | Prefix `E_` |
| Structures | Prefix `ST_` |
| Private members | Leading underscore on instance variables |
| Wiring layer | `MAIN` creates and connects objects and contains no business logic |

### Migrating from Procedural FBs

1. Identify FBs that repeat the same structure with small differences (several drive or gripper variants).
2. Extract the common behavior into an abstract base FB and the variation points into abstract methods.
3. Define an interface covering only what clients actually call.
4. Convert each variant to a derived FB that implements the hooks.
5. Change client code to hold interface references and move construction to a wiring layer.
6. Write contract tests, then add mocks for sequence-level tests.
7. Remove global tags that were used to share device state between modules.

### Pitfalls and Anti-Patterns

- **Calling through an unassigned interface:** causes a null-reference fault. Check `<> 0` or attach during a defined initialization phase.
- **Inheritance for code reuse only:** produces brittle hierarchies. A depth of about three levels is a common upper guideline [Inference].
- **Blocking methods:** loops waiting for hardware inside a method stall the whole task. Use `Start`/`Cycle`/`IsDone` handshakes.
- **Assuming method locals persist:** state kept in a method `VAR` block is lost after each call.
- **Violating the base contract:** a derived class that tightens preconditions breaks substitutability.
- **Base body not executed:** in some tools a derived FB's body does not call the base FB body unless `SUPER^()` is invoked explicitly. Use methods such as `Cycle` instead of relying on FB bodies.
- **Cross-task sharing:** invoking methods on one instance from two tasks creates data races.
- **Online-change surprises:** layout changes may force a download that resets machine state.
- **Over-abstraction:** an interface with a single implementation and no test seam may add indirection without benefit.
- **Safety code:** safety-rated runtimes commonly restrict the available language subset, often excluding OO features [Inference]. Confirm with the vendor and certifier before using OO in safety functions.
- **Debugging difficulty:** call chains through interfaces are harder to follow. Provide diagnostic properties (state, last error) on each device FB.

**Conclusion**

Object oriented PLC programming reuses the function block as a class and adds methods, interfaces, and inheritance to build hardware-independent, testable control software. The strongest benefits in robotics and automation are interchangeable devices behind interfaces, shared safety logic in abstract base classes, and mock-based testing without hardware. The constraints of the PLC world still apply: static allocation, scan-based execution, non-blocking methods, and vendor-specific feature support. Applied with those constraints in mind, OO structure reduces duplication and makes machine variants cheaper to maintain.

**Related Topics**

- IEC 61131-3 Edition 3 language reference (namespaces, references, generic types)
- Design patterns for industrial control (State, Strategy, Command, Template Method)
- Unit testing frameworks for PLC code (TcUnit, CODESYS Test Manager)
- Hardware abstraction layers and device profiles
- PLCopen Motion Control function blocks and handshake conventions
- Coding standards and static analysis for PLC projects
- IEC 61499 function block architecture as an event-driven alternative
- Simulation, digital twins, and hardware-in-the-loop testing
- Version control and library management for PLC projects
- Functional safety constraints on programming languages (IEC 61508, ISO 13849)