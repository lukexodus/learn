## Inheritance and Polymorphism in Control Code


### Overview

**Inheritance** and **polymorphism** are two core object-oriented mechanisms defined for PLC programming by the IEC 61131-3 standard, 3rd edition (2013). Together they let control engineers build families of related Function Blocks (FBs), share common behavior once, and drive many different devices through one uniform call pattern.

- **Function Block (FB):** a Program Organization Unit (POU) whose instance data persists between calls. Under OOP, an FB acts as a *class* and a declared instance acts as an *object*.
- **Inheritance:** a derived FB (declared with `EXTENDS`) automatically contains the data and methods of a base FB and can add to or replace that behavior.
- **Polymorphism:** a single call, such as `device.Update()`, executes different code depending on the actual FB type behind the reference.
- **Interface:** a contract of method and property signatures with no data and no implementation. An FB promises to honor it with `IMPLEMENTS`.

The practical goals in control code are:

- **Eliminate duplicated logic:** fault latching, enable handling, and diagnostics are written once in a base FB.
- **Uniform handling of heterogeneous devices:** one loop can command valves, motors, and conveyors.
- **Extensibility without modification:** adding a new device type does not require editing existing control logic (open/closed principle).
- **Predictable execution order:** a base FB can enforce a standard sequence, while derived FBs only customize specific steps.

**Key Points**

- Inheritance expresses an **"is a"** relationship. Polymorphism is the **runtime selection** of behavior based on the actual object.
- PLC OOP stays **statically allocated and cyclically scanned**. Hierarchies are normally fixed at compile time.
- Syntax and runtime behavior differ among vendors. Code here follows CODESYS/TwinCAT-style syntax. Verify details against the target engineering tool.

---

### Vendor and Standard Support

| Platform | Inheritance (`EXTENDS`) | Interfaces | Abstract/Final | Notes |
| --- | --- | --- | --- | --- |
| CODESYS V3.5 and derived tools | Yes | Yes | Yes | Broad Edition 3 support. Derived platforms depend on runtime and compiler version [Inference] |
| Beckhoff TwinCAT 3 | Yes | Yes | Yes | Includes `FB_init`, `__QUERYINTERFACE`, `THIS^`, `SUPER^` |
| Rockwell Studio 5000 | No | No | No | Reuse via Add-On Instructions and UDTs |
| Siemens TIA Portal | Limited or tool-version dependent | Limited or tool-version dependent | Limited or tool-version dependent | Classic reuse relies on FBs and instance data blocks [Unverified for newer versions] |

Keywords are case-insensitive in IEC 61131-3, so `FB_init` and `FB_Init` are the same name. Where a platform lacks these constructs, equivalent patterns (CASE-based dispatch on a type code, parameterized FBs, UDT-driven configuration) are used instead and are described later.

---

### Inheritance Fundamentals

#### The `EXTENDS` Keyword

```pascal
FUNCTION_BLOCK FB_DeviceBase
VAR_INPUT
    bEnable : BOOL;
END_VAR
VAR_OUTPUT
    bFault : BOOL;
END_VAR
VAR
    nFaultCode : UDINT;
END_VAR
```

```pascal
FUNCTION_BLOCK FB_Valve EXTENDS FB_DeviceBase
VAR_OUTPUT
    bCoil : BOOL;
END_VAR
```

`FB_Valve` now contains `bEnable`, `bFault`, and `nFaultCode` from the base plus its own `bCoil`. An instance of `FB_Valve` can be used wherever an `FB_DeviceBase` is expected.

#### What Is Inherited

| Element | Inherited by Derived FB? |
| --- | --- |
| `VAR_INPUT`, `VAR_OUTPUT`, `VAR_IN_OUT` | Yes (part of the derived instance's interface) |
| Internal `VAR` | Yes in memory. Accessible to derived code only if the tool exposes it as `PROTECTED`, otherwise treat as private [verify per tool] |
| Methods and properties | Yes, subject to access modifiers |
| Base FB body (cyclic code) | Yes. Executes when the derived instance is called, unless the derived body overrides it, with `SUPER^()` available to call the base body explicitly |
| `PRIVATE` members | Present in memory, not accessible by name from the derived FB |

#### Access Modifiers in a Hierarchy

| Modifier | Accessible From |
| --- | --- |
| `PUBLIC` | Any code with access to the instance |
| `PROTECTED` | The declaring FB and all FBs that extend it |
| `PRIVATE` | Only the declaring FB |
| `INTERNAL` | Code in the same namespace or library |

Use `PROTECTED` for customization points that derived FBs must see, and `PRIVATE` for implementation details that must remain free to change.

#### Memory Layout and Instance Composition

A derived instance contains the base part followed by the derived part. This layout is what makes it valid to treat a derived instance as its base type.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 360" width="760" height="360" role="img" aria-labelledby="svgTitleMem">
<title id="svgTitleMem">Derived Instance Memory Composition (svg_diagram)</title>
<rect x="0" y="0" width="760" height="360" fill="#ffffff" />
<text x="20" y="30" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#0f172a">Derived Instance Memory Composition (svg_diagram)</text>
<rect x="60" y="60" width="300" height="250" fill="#f1f5f9" stroke="#334155" stroke-width="1.5" />
<text x="210" y="84" text-anchor="middle" font-family="Consolas, monospace" font-size="14" font-weight="bold" fill="#0f172a">fbConveyor : FB_ConveyorMotor</text>
<rect x="80" y="100" width="260" height="90" fill="#e0f2fe" stroke="#334155" stroke-width="1.5" />
<text x="210" y="124" text-anchor="middle" font-family="Consolas, monospace" font-size="13" font-weight="bold" fill="#0f172a">Base part (FB_DeviceBase)</text>
<text x="95" y="148" font-family="Consolas, monospace" font-size="12" fill="#0f172a">bEnable : BOOL</text>
<text x="95" y="166" font-family="Consolas, monospace" font-size="12" fill="#0f172a">bFault : BOOL, nFaultCode : UDINT</text>
<rect x="80" y="205" width="260" height="90" fill="#dcfce7" stroke="#334155" stroke-width="1.5" />
<text x="210" y="229" text-anchor="middle" font-family="Consolas, monospace" font-size="13" font-weight="bold" fill="#0f172a">Derived part (FB_ConveyorMotor)</text>
<text x="95" y="253" font-family="Consolas, monospace" font-size="12" fill="#0f172a">bJamSensor : BOOL, bRun : BOOL</text>
<text x="95" y="271" font-family="Consolas, monospace" font-size="12" fill="#0f172a">tonJam : TON</text>
<rect x="430" y="100" width="280" height="90" fill="#fef9c3" stroke="#334155" stroke-width="1.5" />
<text x="570" y="124" text-anchor="middle" font-family="Consolas, monospace" font-size="13" font-weight="bold" fill="#0f172a">View as FB_DeviceBase</text>
<text x="445" y="150" font-family="Arial, sans-serif" font-size="12" fill="#0f172a">Only the base part is visible,</text>
<text x="445" y="168" font-family="Arial, sans-serif" font-size="12" fill="#0f172a">but overrides still dispatch to derived code.</text>
<line x1="340" y1="145" x2="430" y2="145" stroke="#334155" stroke-width="1.5" stroke-dasharray="6,4" />
<text x="60" y="340" font-family="Arial, sans-serif" font-size="11" fill="#475569">Base part is laid out first, so a derived instance can be addressed as its base type.</text>
</svg>

---

### Abstract and Final Constructs

#### `ABSTRACT` Function Blocks and Methods

An **abstract FB** cannot be instantiated directly. It exists as a base. An **abstract method** declares a signature with no body, forcing every concrete derived FB to supply one.

```pascal
FUNCTION_BLOCK ABSTRACT FB_DeviceBase
```

```pascal
// METHOD PROTECTED ABSTRACT OnCyclic
// (declaration only, no implementation code)
```

If a derived FB fails to implement all inherited abstract methods, the compiler typically rejects it unless it is itself declared `ABSTRACT`.

#### `FINAL` Function Blocks and Methods

`FINAL` prevents further extension (on an FB) or further overriding (on a method). Use it to lock down behavior that must not change, such as a safety-relevant interlock check.

```pascal
FUNCTION_BLOCK FINAL FB_InterlockChecker EXTENDS FB_DeviceBase
```

```pascal
// METHOD PUBLIC FINAL CheckInterlocks : BOOL
```

---

### Method Overriding

**Overriding** replaces the base implementation of a method in a derived FB. The overriding method must match the base method's name, parameter list, and return type.

```pascal
// FB_DeviceBase.Reset  (base)
nFaultCode := 0;
bFault := FALSE;
```

```pascal
// FB_ConveyorMotor.Reset  (override that extends)
SUPER^.Reset();             // run base reset first
tonJam(IN := FALSE);        // then reset conveyor-specific state
```

#### Override Styles

| Style | Description | Typical Use |
| --- | --- | --- |
| **Extend** | Calls `SUPER^.Method()` and adds behavior | Reset, initialization, diagnostics |
| **Replace** | Does not call the base. Fully new behavior | Device-specific algorithms |
| **Wrap** | Adds pre/post logic around `SUPER^` call | Logging, timing, validation |
| **Disable** | Empty or stub body | Feature not applicable to this device |

#### Call Order Matters

Whether `SUPER^` is called first, last, or conditionally changes behavior:

```pascal
// Wrap style
THIS^.LogEntry('Reset requested');   // pre-step
SUPER^.Reset();                       // base behavior
THIS^.LogEntry('Reset complete');    // post-step
```

The standard defines an `OVERRIDE` keyword. Major tools commonly treat a same-named, same-signature method as an override implicitly [Inference; verify per tool]. If the signature differs even slightly, the compiler may report an error or treat the method as a distinct member depending on the tool.

#### `THIS^` and `SUPER^`

| Pointer | Meaning | Example |
| --- | --- | --- |
| `THIS^` | The current instance, resolved at runtime | `THIS^.OnCyclic();` invokes the most-derived override |
| `SUPER^` | The base-FB part of the current instance, bound statically | `SUPER^.Reset();` invokes the base implementation |

A call through `THIS^` is **polymorphic**: if a derived FB overrides the method, the override runs even though the call is written in base code. A call through `SUPER^` always goes to the base implementation.

---

### Constructors, Initialization, and the Hierarchy

`FB_init` is a special method the runtime calls to initialize an instance, analogous to a constructor.

```pascal
// FB_DeviceBase.FB_init
// VAR_INPUT: bInitRetains : BOOL; bInCopyCode : BOOL;
nFaultCode := 0;
```

When a base FB's `FB_init` declares **additional parameters**, the derived FB's `FB_init` typically must declare compatible parameters and forward them:

```pascal
// FB_ConveyorMotor.FB_init
// VAR_INPUT: bInitRetains : BOOL; bInCopyCode : BOOL; nDeviceID : UINT;
VAR_INPUT
    bInitRetains : BOOL;
    bInCopyCode  : BOOL;
    nDeviceID    : UINT;
END_VAR

FB_init := SUPER^.FB_init(bInitRetains := bInitRetains,
                          bInCopyCode  := bInCopyCode,
                          nDeviceID    := nDeviceID);
// derived initialization follows
```

```pascal
fbConveyor1 : FB_ConveyorMotor(nDeviceID := 101);
```

**Key Points**

- Initialize the base part first by calling `SUPER^.FB_init(...)`.
- Keep initialization simple: assign defaults and configuration. Avoid hardware access or lengthy work.
- Exact calling order and behavior during online change are runtime-specific [Unverified; test on target].

---

### The Template Method Pattern

The **template method pattern** is the most useful inheritance pattern in PLC code. A public method in the base FB fixes the algorithm skeleton. It delegates variable steps to protected abstract or overridable methods.

```pascal
FUNCTION_BLOCK ABSTRACT FB_DeviceBase IMPLEMENTS I_Device
VAR_INPUT
    bEnable : BOOL;
END_VAR
VAR_OUTPUT
    bFault : BOOL;
END_VAR
VAR
    nFaultCode  : UDINT;
    nCycleCount : ULINT;
END_VAR
```

```pascal
// METHOD PUBLIC FINAL Update   (template method: order cannot be changed by derived FBs)
nCycleCount := nCycleCount + 1;

THIS^.OnReadInputs();             // step 1: overridable, default empty

IF NOT bEnable THEN
    THIS^.OnDisabled();           // step 2a: overridable
ELSE
    THIS^.OnCyclic();             // step 2b: abstract, mandatory
END_IF

THIS^.OnEvaluateFaults();         // step 3: overridable
bFault := (nFaultCode <> 0);      // step 4: fixed behavior
THIS^.OnWriteOutputs();           // step 5: overridable, default empty
```

```pascal
// METHOD PROTECTED OnReadInputs         (default: empty)
// METHOD PROTECTED OnDisabled           (default: empty)
// METHOD PROTECTED ABSTRACT OnCyclic    (no body)
// METHOD PROTECTED OnEvaluateFaults     (default: empty)
// METHOD PROTECTED OnWriteOutputs       (default: empty)
```

Execution sequence for one scan:

```mermaid
flowchart TD
    A[Update called] --> B[Increment cycle counter]
    B --> C[OnReadInputs]
    C --> D{bEnable?}
    D -- No --> E[OnDisabled]
    D -- Yes --> F[OnCyclic - abstract]
    E --> G[OnEvaluateFaults]
    F --> G
    G --> H[Set bFault from nFaultCode]
    H --> I[OnWriteOutputs]
    I --> J[Return to caller]
```

**Benefits in control code**

- Every device executes the same ordered phases, which simplifies troubleshooting.
- `Update` is `FINAL`, so a derived FB cannot reorder phases or skip fault evaluation.
- New device types add only the customization points they need.

---

### Polymorphism Mechanisms

#### Dynamic Dispatch Through the Base Type

Methods called on a base-type reference are resolved to the derived override at runtime. In major CODESYS-based runtimes this is implemented using a virtual function table (VFT) per FB type [Inference; verify per tool and version]. Each instance holds a hidden pointer to its type's table, and the call looks up the target method through it.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 340" width="800" height="340" role="img" aria-labelledby="svgTitleVft">
<title id="svgTitleVft">Virtual Dispatch Conceptual Model (svg_diagram)</title>
<rect x="0" y="0" width="800" height="340" fill="#ffffff" />
<text x="20" y="30" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#0f172a">Virtual Dispatch Conceptual Model (svg_diagram)</text>
<rect x="30" y="70" width="190" height="60" fill="#fef9c3" stroke="#334155" stroke-width="1.5" />
<text x="125" y="95" text-anchor="middle" font-family="Consolas, monospace" font-size="13" font-weight="bold" fill="#0f172a">apDevices[i]</text>
<text x="125" y="115" text-anchor="middle" font-family="Consolas, monospace" font-size="12" fill="#0f172a">reference to base type</text>
<rect x="290" y="70" width="200" height="60" fill="#e0f2fe" stroke="#334155" stroke-width="1.5" />
<text x="390" y="95" text-anchor="middle" font-family="Consolas, monospace" font-size="13" font-weight="bold" fill="#0f172a">Instance fbConveyor</text>
<text x="390" y="115" text-anchor="middle" font-family="Consolas, monospace" font-size="12" fill="#0f172a">hidden table pointer</text>
<rect x="560" y="50" width="220" height="100" fill="#dcfce7" stroke="#334155" stroke-width="1.5" />
<text x="670" y="72" text-anchor="middle" font-family="Consolas, monospace" font-size="13" font-weight="bold" fill="#0f172a">Method table: FB_ConveyorMotor</text>
<text x="575" y="96" font-family="Consolas, monospace" font-size="12" fill="#0f172a">Update → FB_DeviceBase.Update</text>
<text x="575" y="114" font-family="Consolas, monospace" font-size="12" fill="#0f172a">OnCyclic → FB_ConveyorMotor.OnCyclic</text>
<text x="575" y="132" font-family="Consolas, monospace" font-size="12" fill="#0f172a">Reset → FB_ConveyorMotor.Reset</text>
<line x1="220" y1="100" x2="290" y2="100" stroke="#334155" stroke-width="1.5" marker-end="url(#arrowVft)" />
<line x1="490" y1="100" x2="560" y2="100" stroke="#334155" stroke-width="1.5" marker-end="url(#arrowVft)" />

<text x="30" y="200" font-family="Arial, sans-serif" font-size="13" fill="`#0f172a`">1. The caller holds a reference typed as the base FB.</text>

<text x="30" y="224" font-family="Arial, sans-serif" font-size="13" fill="`#0f172a`">2. At call time, the runtime follows the instance to its type's method table.</text>

<text x="30" y="248" font-family="Arial, sans-serif" font-size="13" fill="`#0f172a`">3. The table entry points to the most-derived implementation of the method.</text>

<text x="30" y="290" font-family="Arial, sans-serif" font-size="11" fill="`#475569`">Conceptual only: actual layout and mechanism are implementation-specific.</text>

</svg>

#### Polymorphism via Pointer to Base Type

```pascal
VAR
    fbConv1   : FB_ConveyorMotor;
    fbGate1   : FB_DiverterGate;
    fbValve1  : FB_Valve;
    apDevices : ARRAY[1..3] OF POINTER TO FB_DeviceBase;
    i         : INT;
END_VAR

apDevices[1] := ADR(fbConv1);
apDevices[2] := ADR(fbGate1);
apDevices[3] := ADR(fbValve1);

FOR i := 1 TO 3 DO
    IF apDevices[i] <> 0 THEN
        apDevices[i]^.Update();      // dispatches to each derived type's override
    END_IF
END_FOR
```

#### Polymorphism via Interface Reference

```pascal
VAR
    fbConv1  : FB_ConveyorMotor;
    fbValve1 : FB_Valve;
    aDevices : ARRAY[1..2] OF I_Device;
    i        : INT;
END_VAR

aDevices[1] := fbConv1;
aDevices[2] := fbValve1;

FOR i := 1 TO 2 DO
    IF aDevices[i] <> 0 THEN
        aDevices[i].Update();
    END_IF
END_FOR
```

#### Pointer Versus Interface Reference

| Criterion | `POINTER TO FB_Base` | Interface variable (`I_Device`) |
| --- | --- | --- |
| Type safety | Weaker (pointer arithmetic is possible) | Stronger |
| Allowed targets | Only FBs in the base's inheritance tree | Any FB implementing the interface, in any hierarchy |
| Intent clarity | Lower | Higher |
| Typical recommendation | Use where interfaces are unavailable | Preferred in new code |

**Key Points**

- A null or never-assigned pointer or interface reference is dangerous. A call through it typically raises a runtime exception that can stop the PLC task [behavior varies by runtime]. Check for `0` before every dispatch.
- Interface references are references, not copies. They are valid only while the referenced instance exists.

---

### Polymorphism Through Interfaces Without Inheritance

Inheritance ties types into one hierarchy. Interfaces allow **unrelated** FBs to be polymorphic with each other, which is common when devices come from different libraries or vendors.

```pascal
INTERFACE I_Actuator
// METHOD Start : BOOL
// METHOD Stop  : BOOL
// METHOD Reset
// PROPERTY State : E_ActuatorState  (Get)
```

```pascal
FUNCTION_BLOCK FB_VendorADrive IMPLEMENTS I_Actuator
FUNCTION_BLOCK FB_VendorBValve IMPLEMENTS I_Actuator
FUNCTION_BLOCK FB_SimulatedActuator IMPLEMENTS I_Actuator
```

A single FB can combine both mechanisms:

```pascal
FUNCTION_BLOCK FB_ConveyorMotor EXTENDS FB_DeviceBase IMPLEMENTS I_Actuator, I_Diagnosable
```

Interface inheritance is also supported:

```pascal
INTERFACE I_SpeedActuator EXTENDS I_Actuator
// Adds: PROPERTY SpeedSetpoint : REAL
```

Querying whether an object supports an additional interface:

```pascal
VAR
    ipActuator : I_Actuator;
    ipDiag     : I_Diagnosable;
END_VAR

IF __QUERYINTERFACE(ipActuator, ipDiag) THEN
    ipDiag.DumpState();
END_IF
```

---

### Complete Worked Example: Device Framework

The example builds a small device hierarchy with a shared template method, two derived devices, and a manager that polymorphically drives them.

**Example**

Interface and base FB:

```pascal
INTERFACE I_Device
// METHOD Update
// METHOD Reset
// PROPERTY FaultCode : UDINT  (Get)
```

```pascal
FUNCTION_BLOCK ABSTRACT FB_DeviceBase IMPLEMENTS I_Device
VAR_INPUT
    bEnable : BOOL;
END_VAR
VAR_OUTPUT
    bFault : BOOL;
END_VAR
VAR
    nFaultCode : UDINT;
END_VAR
```

```pascal
// FB_DeviceBase.Update  (PUBLIC FINAL)
IF NOT bEnable THEN
    THIS^.OnDisabled();
ELSE
    THIS^.OnCyclic();
END_IF
bFault := (nFaultCode <> 0);
```

```pascal
// FB_DeviceBase.OnDisabled  (PROTECTED, default empty)
// FB_DeviceBase.OnCyclic    (PROTECTED ABSTRACT)
```

```pascal
// FB_DeviceBase.Reset
nFaultCode := 0;
bFault := FALSE;
```

```pascal
// FB_DeviceBase.FaultCode  (property Get)
FaultCode := nFaultCode;
```

Derived device 1, a conveyor with jam detection:

```pascal
FUNCTION_BLOCK FB_ConveyorMotor EXTENDS FB_DeviceBase
VAR_INPUT
    bJamSensor : BOOL;
END_VAR
VAR_OUTPUT
    bRun : BOOL;
END_VAR
VAR
    tonJam : TON;
END_VAR
```

```pascal
// FB_ConveyorMotor.OnCyclic
tonJam(IN := bJamSensor, PT := T#2S);
IF tonJam.Q THEN
    nFaultCode := 16#0101;     // jam detected
END_IF
bRun := (nFaultCode = 0);
```

```pascal
// FB_ConveyorMotor.OnDisabled
bRun := FALSE;
tonJam(IN := FALSE);
```

```pascal
// FB_ConveyorMotor.Reset
SUPER^.Reset();
tonJam(IN := FALSE);
```

Derived device 2, a diverter gate with position feedback timeout:

```pascal
FUNCTION_BLOCK FB_DiverterGate EXTENDS FB_DeviceBase
VAR_INPUT
    bCmdOpen      : BOOL;
    bFeedbackOpen : BOOL;
END_VAR
VAR_OUTPUT
    bSolenoid : BOOL;
END_VAR
VAR
    tonTravel : TON;
END_VAR
```

```pascal
// FB_DiverterGate.OnCyclic
bSolenoid := bCmdOpen;
tonTravel(IN := bCmdOpen AND NOT bFeedbackOpen, PT := T#3S);
IF tonTravel.Q THEN
    nFaultCode := 16#0201;     // gate failed to reach open position
END_IF
```

```pascal
// FB_DiverterGate.OnDisabled
bSolenoid := FALSE;
tonTravel(IN := FALSE);
```

```pascal
// FB_DiverterGate.Reset
SUPER^.Reset();
tonTravel(IN := FALSE);
```

Manager and application:

```pascal
FUNCTION_BLOCK FB_DeviceManager
VAR CONSTANT
    MAX_DEVICES : UINT := 16;
END_VAR
VAR
    aDevices : ARRAY[1..16] OF I_Device;
    nCount   : UINT;
END_VAR
```

```pascal
// METHOD Register : BOOL     (VAR_INPUT: ipDevice : I_Device)
IF ipDevice = 0 OR nCount >= MAX_DEVICES THEN
    Register := FALSE;
    RETURN;
END_IF
nCount := nCount + 1;
aDevices[nCount] := ipDevice;
Register := TRUE;
```

```pascal
// METHOD UpdateAll     (VAR: i : UINT)
FOR i := 1 TO nCount DO
    aDevices[i].Update();
END_FOR
```

```pascal
// METHOD ResetAll      (VAR: i : UINT)
FOR i := 1 TO nCount DO
    aDevices[i].Reset();
END_FOR
```

```pascal
// METHOD CountFaults : UINT     (VAR: i : UINT)
CountFaults := 0;
FOR i := 1 TO nCount DO
    IF aDevices[i].FaultCode <> 0 THEN
        CountFaults := CountFaults + 1;
    END_IF
END_FOR
```

```pascal
PROGRAM MAIN
VAR
    fbConveyor : FB_ConveyorMotor;
    fbGate     : FB_DiverterGate;
    fbManager  : FB_DeviceManager;
    bInit      : BOOL;
    bOk        : BOOL;
    bResetCmd  : BOOL;
    rtReset    : R_TRIG;
    nFaults    : UINT;
END_VAR
```

```pascal
IF NOT bInit THEN
    bOk := fbManager.Register(ipDevice := fbConveyor);
    bOk := fbManager.Register(ipDevice := fbGate);
    bInit := TRUE;
END_IF

// Set instance inputs (bEnable, bJamSensor, bCmdOpen, bFeedbackOpen) from I/O mapping here

rtReset(CLK := bResetCmd);
IF rtReset.Q THEN
    fbManager.ResetAll();
END_IF

fbManager.UpdateAll();
nFaults := fbManager.CountFaults();
```

**Output**

Expected behavior with `bEnable` TRUE on both devices:

| Condition | `fbConveyor.bRun` | `fbConveyor.FaultCode` | `fbGate.bSolenoid` | `fbGate.FaultCode` | `nFaults` |
| --- | --- | --- | --- | --- | --- |
| Normal operation | TRUE | 0 | follows `bCmdOpen` | 0 | 0 |
| Jam sensor TRUE for more than 2 s | FALSE | 16#0101 | follows `bCmdOpen` | 0 | 1 |
| Gate commanded open, no feedback for more than 3 s | FALSE (still faulted) | 16#0101 | follows `bCmdOpen` | 16#0201 | 2 |
| Reset pulse after the conditions clear | TRUE | 0 | follows `bCmdOpen` | 0 | 0 |

`FB_DeviceManager` never references `FB_ConveyorMotor` or `FB_DiverterGate`. Adding a third device type requires only a new derived FB and one `Register` call.

---

### Design Principles Applied to Control Code

| Principle | Meaning | PLC Application |
| --- | --- | --- |
| **Liskov Substitution** | Any derived FB must be usable wherever its base is expected, without breaking caller assumptions | A derived device must not throw away base fault handling or change the meaning of `Reset` |
| **Open/Closed** | Open for extension, closed for modification | Add new device FBs without editing the manager |
| **Interface Segregation** | Many small interfaces beat one large one | Separate `I_Actuator`, `I_Diagnosable`, `I_Calibratable` |
| **Dependency Inversion** | Depend on abstractions, not concrete devices | Process logic holds `I_Actuator` references, not `FB_VendorADrive` |
| **Single Responsibility** | One reason to change per FB | Separate device behavior, sequencing, and I/O mapping |

#### Liskov Substitution Checklist for Derived FBs

- Does not strengthen preconditions (does not reject inputs the base accepts).
- Does not weaken postconditions (still delivers what callers expect, such as a latched fault after a failure).
- Preserves invariants such as "`bFault` is TRUE whenever `nFaultCode <> 0`".
- Does not add blocking behavior or large scan-time cost that callers cannot anticipate.

---

### Composition Versus Inheritance

| Criterion | Inheritance (`EXTENDS`) | Composition (instances as members) |
| --- | --- | --- |
| Relationship | "is a" | "has a" |
| Coupling | Tight: derived FB depends on base internals | Looser: depends on public API or interface |
| Reuse granularity | Entire base FB | Individual collaborators |
| Change risk | Base-FB edits ripple to all derived FBs | Changes are localized behind interfaces |
| Typical use | Shared skeleton, common fault handling | Assembling a machine module from valves, axes, and sensors |

Composition example (a pump station *has a* pump and *has a* valve, rather than *being* one):

```pascal
FUNCTION_BLOCK FB_PumpStation
VAR
    fbPump  : FB_ConveyorMotor;     // illustrative; any I_Actuator implementation works
    ipValve : I_Actuator;
END_VAR
```

Guideline: prefer composition plus interfaces by default. Use inheritance for a **shallow** hierarchy (generally one or two levels) where a base FB supplies a stable, well-understood skeleton.

---

### Patterns That Rely on Inheritance and Polymorphism

#### Strategy

Interchangeable algorithms behind an interface:

```pascal
INTERFACE I_ControlAlgorithm
// METHOD Calculate : REAL    (VAR_INPUT: rSetpoint : REAL; rActual : REAL)
```

```pascal
FUNCTION_BLOCK FB_PIDStrategy      IMPLEMENTS I_ControlAlgorithm
FUNCTION_BLOCK FB_BangBangStrategy IMPLEMENTS I_ControlAlgorithm
```

```pascal
FUNCTION_BLOCK FB_LoopController
VAR
    ipAlgorithm : I_ControlAlgorithm;
    rOutput     : REAL;
END_VAR
```

```pascal
// METHOD Run
IF ipAlgorithm <> 0 THEN
    rOutput := ipAlgorithm.Calculate(rSetpoint := rSp, rActual := rPv);
END_IF
```

#### State Pattern for Sequencing

Each state is an object implementing a common interface. A context FB holds a reference to the current state and delegates to it. State transitions replace the reference.

```pascal
INTERFACE I_State
// METHOD Execute : I_State    (returns the next state, or itself to stay)
```

Because returning a reference to a different state changes behavior without CASE statements, adding a state does not modify existing states [verify support for interface return types in the target tool].

#### Factory-Style Selection at Startup

Static instances are created at compile time, and a selection step chooses which one is bound:

```pascal
CASE nMachineVariant OF
    1: ipDrive := fbDriveVariantA;
    2: ipDrive := fbDriveVariantB;
    ELSE ipDrive := fbDriveSimulated;
END_CASE
```

This allows one application to serve several machine configurations without dynamic memory allocation.

#### Null Object

A do-nothing implementation avoids null checks and accidental runtime exceptions:

```pascal
FUNCTION_BLOCK FB_NullActuator IMPLEMENTS I_Actuator
// Start / Stop return FALSE, Reset does nothing, State returns Stopped
```

Initialize interface references to a shared null-object instance so a call is always valid.

#### Observer-Style Notification

A device holds an `I_FaultListener` reference and calls `OnFault(nCode)` when a fault is first latched, decoupling devices from alarm handling.

---

### Inheritance Hierarchy Diagram

```mermaid
classDiagram
    direction TB
    class I_Device {
        \<\<interface\>\>
        +Update()
        +Reset()
        +FaultCode UDINT
    }
    class I_Actuator {
        \<\<interface\>\>
        +Start() BOOL
        +Stop() BOOL
        +Reset()
        +State E_ActuatorState
    }
    class FB_DeviceBase {
        \<\<abstract\>\>
        #nFaultCode UDINT
        +Update()
        +Reset()
        #OnCyclic()*
        #OnDisabled()
    }
    class FB_ConveyorMotor {
        -tonJam TON
        #OnCyclic()
        #OnDisabled()
        +Reset()
    }
    class FB_DiverterGate {
        -tonTravel TON
        #OnCyclic()
        #OnDisabled()
        +Reset()
    }
    class FB_DeviceManager {
        -aDevices ARRAY OF I_Device
        +Register() BOOL
        +UpdateAll()
        +ResetAll()
        +CountFaults() UINT
    }
    I_Device <|.. FB_DeviceBase : implements
    FB_DeviceBase <|-- FB_ConveyorMotor : extends
    FB_DeviceBase <|-- FB_DiverterGate : extends
    I_Actuator <|.. FB_ConveyorMotor : implements
    FB_DeviceManager o-- I_Device : holds references
```

---

### Emulating Polymorphism Without OOP Support

On platforms lacking `EXTENDS` and interfaces, the same design intent can be approximated.

#### Type-Code Dispatch

```pascal
FUNCTION_BLOCK FB_GenericDevice
VAR_INPUT
    eDeviceType : INT;        // 1 = valve, 2 = motor, 3 = gate
    bEnable     : BOOL;
END_VAR
VAR_OUTPUT
    bFault : BOOL;
END_VAR

CASE eDeviceType OF
    1: // valve logic
    2: // motor logic
    3: // gate logic
END_CASE
```

Drawbacks: every new type edits this FB (violating open/closed), the FB grows, and unrelated device data accumulates in one place.

#### Parameter-Driven Reuse

A single FB handles variation through configuration data (for example, a UDT of timeouts, feedback usage flags, and fault codes). This is often sufficient when devices differ only in parameters, not in structure.

#### Add-On Instruction Pattern (Rockwell)

Reusable logic is packaged as Add-On Instructions with UDT-based interfaces. Polymorphism is replaced by a standard UDT layout that every device AOI follows, with a supervisor routine iterating over arrays of that UDT [Inference; implementation details vary by project].

---

### Execution Model Considerations

#### Scan-Cycle Cost

Each polymorphic call adds a small indirection. A task's scan time can be budgeted as:

$$T_{scan} = T_{input} + \sum_{i=1}^{n} T_{FB,i} + T_{output}$$

where each device contributes its body plus the methods it runs per scan:

$$T_{FB,i} = T_{body,i} + \sum_{j} k_j \, T_{method,j}$$

and $k_j$ is the number of calls to method $j$ per cycle. In a template method hierarchy, $k_j$ includes the nested overridable steps (`OnReadInputs`, `OnCyclic`, and so on). Dispatch overhead is usually small compared with the logic itself [Inference; benchmark on the target controller].

#### Determinism

- Hierarchies and instances are fixed at compile time, so memory and scan-time behavior are predictable.
- Avoid dynamic allocation operators such as `__NEW` and `__DELETE` in cyclic code. If used at all, restrict them to initialization.

#### Multitasking

- Do not call methods on one instance from multiple tasks without explicit synchronization. Method calls are not atomic.
- Assign each object a single owning task.

#### Retentive and Persistent Data

- Do not store interface references or pointers in `RETAIN` or `PERSISTENT` storage. Addresses may differ after download or restart.
- Keep retentive state (counters, totals) in plain data members.

#### Online Change

- Adding or removing members from a base FB changes the layout of every derived FB. How the runtime handles live instances, interface references, and pointers during online change is vendor- and version-specific [Unverified]. Plan for a full download in some cases and test on the target.

#### Safety Code

- Safety-rated application code is commonly restricted to a vendor-defined language subset, and OOP features may be limited or unavailable there. Consult the safety manual for the specific controller [Unverified for specific products].

---

### Testing Inheritance Hierarchies

#### Substitution Test

Write a single test routine that accepts the base type or interface, and run it against **every** derived FB. If any derived FB fails an assertion the base type promises, the hierarchy violates Liskov substitution.

```pascal
// Contract: after Reset, FaultCode must be 0 and a faulted device must clear its fault flag
METHOD VerifyResetContract : BOOL
VAR_INPUT
    ipDevice : I_Device;
END_VAR

ipDevice.Reset();
VerifyResetContract := (ipDevice.FaultCode = 0);
```

#### Mock and Stub Devices

A mock implementing `I_Device` or `I_Actuator` records calls so that managers and sequencers can be tested with no hardware:

```pascal
FUNCTION_BLOCK FB_MockDevice IMPLEMENTS I_Device
VAR
    nUpdateCalls : UDINT;
    nResetCalls  : UDINT;
    nFaultCodeValue : UDINT;
END_VAR
```

```pascal
// FB_MockDevice.Update
nUpdateCalls := nUpdateCalls + 1;
```

```pascal
// FB_MockDevice.Reset
nResetCalls := nResetCalls + 1;
nFaultCodeValue := 0;
```

#### Test Checklist

- Each concrete FB passes the shared contract test.
- Every abstract method is implemented by all concrete FBs.
- `SUPER^` calls occur where required (initialization and reset).
- Override order is verified, for example base reset before derived reset.
- Null references are handled gracefully.
- Scan-time impact of the full hierarchy is measured on target hardware.

Frameworks such as TcUnit (TwinCAT 3) and the CODESYS Test Manager add-on support automated runs [verify availability for the installed tool version].

---

### Common Pitfalls

**Common Pitfalls**

- **Timers in method locals:** a `TON` declared in a method's `VAR` block is re-initialized every call and never accumulates time. Declare timers as FB members.
- **Missing `SUPER^` calls:** forgetting `SUPER^.FB_init(...)` or `SUPER^.Reset()` skips base initialization or cleanup.
- **Signature mismatch on override:** a different parameter list or return type may produce a compile error or a separate member instead of an override [tool-dependent].
- **Unassigned references:** calling through a null pointer or interface reference can halt the controller. Validate before dispatch.
- **Deep hierarchies:** each additional level raises coupling and makes behavior harder to trace.
- **Fat base FBs:** a base FB that accumulates optional features forces every derived FB to carry unused data.
- **Breaking substitutability:** an override that silently ignores fault latching or changes the meaning of `Reset` violates caller assumptions.
- **Calling overridable methods from `FB_init`:** the derived part may not be initialized yet, so overrides can see uninitialized data [Inference; verify per runtime].
- **Uncalled cyclic methods:** logic placed in `Update()` does nothing unless it is called each scan.
- **Multi-task access:** calling one instance from two tasks risks inconsistent state.
- **Interface references in retentive memory:** addresses may be invalid after restart or download.
- **Assuming online-change safety:** base-FB layout changes may force a full download [vendor-specific].

---

### Best Practices

**Best Practices**

- Design the interface or abstract base first. Define what callers need, then implement.
- Keep hierarchies shallow (one or two levels). Prefer composition plus interfaces for variation.
- Use the template method pattern with a `FINAL` public method so the execution order cannot be altered.
- Mark customization points `PROTECTED` and internals `PRIVATE`.
- Use `ABSTRACT` for mandatory steps and `FINAL` for behavior that must never change.
- Always call `SUPER^` deliberately in overrides of `FB_init` and `Reset`, and document whether it is called first, last, or conditionally.
- Run a shared contract test against every derived FB to confirm substitutability.
- Initialize interface references to a null-object instance, or validate for `0`, before every dispatch.
- Keep methods short and deterministic, and return explicit status values (`BOOL` or an enumerated result) because ST has no exceptions.
- Use a consistent naming scheme: `FB_` for function blocks, `I_` for interfaces, `E_` for enumerations, and verbs for methods.
- Keep hardware mapping at the edges (device FBs or a dedicated I/O layer), not in shared base logic.
- Verify behavior on the actual target runtime, including initialization order, online change, and task assignment.

---

**Conclusion**

Inheritance lets PLC engineers write shared behavior once in a base Function Block and specialize it in derived blocks. Polymorphism, achieved through base-type references and, more flexibly, through interfaces, lets one piece of control code drive many device types uniformly. Combined with the template method pattern, abstract and final modifiers, and a disciplined preference for shallow hierarchies and composition, these tools yield control software that is easier to extend, test, and maintain. They operate within PLC constraints of static allocation, cyclic execution, task ownership, and explicit error handling. Support and exact semantics vary by vendor and runtime version, so confirm details in the target engineering environment.

**Related Topics**

- Interfaces and Interface Inheritance
- Abstract Function Blocks and the Template Method Pattern
- Composition and Dependency Injection for Machine Modules
- Strategy and State Patterns for Sequencing and Control Algorithms
- Pointers, References, and Null Object Handling
- Unit Testing and Mocking Frameworks for TwinCAT and CODESYS
- Online Change Behavior of Object-Oriented Projects
- Multitasking, Task Ownership, and Data Consistency
- Reusable Libraries and Library Versioning
- Equipment Modules and Control Modules (ISA-88 and PackML Alignment)
- Add-On Instruction and UDT Design on Platforms Without Inheritance