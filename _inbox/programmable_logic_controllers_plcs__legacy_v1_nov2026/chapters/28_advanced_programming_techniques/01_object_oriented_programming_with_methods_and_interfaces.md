## Object Oriented Programming with Methods and Interfaces


### Overview

Object Oriented Programming (OOP) for PLCs is the use of class-like constructs from the IEC 61131-3 standard, 3rd edition (published 2013). These let a Function Block carry both **state** (data) and **behavior** (methods), expose a controlled public surface, and be substituted through **interfaces**.

A **Function Block (FB)** is a Program Organization Unit (POU) whose instance data persists between calls. Each declared instance keeps its own copy of internal variables. Under OOP, an FB is the *class* and a declared instance is the *object*.

The practical motivations are:

- **Encapsulation:** hide internal state behind a small set of methods and properties.
- **Reuse:** write device behavior once and instantiate it many times.
- **Substitutability:** control logic depends on an interface, not on a specific drive, valve, or vendor device.
- **Testability:** replace real hardware wrappers with simulated or mock objects.
- **Maintainability:** localize changes, so that adding a new device type does not modify existing control logic.

**Key Points**

- IEC 61131-3 Edition 3 adds `METHOD`, `PROPERTY`, `INTERFACE`, `EXTENDS`, `IMPLEMENTS`, `ABSTRACT`, `FINAL`, `THIS^`, and `SUPER^`.
- OOP in PLCs remains **statically allocated and cyclically scanned**. Objects are normally declared as instances at compile time, not created dynamically at runtime.
- Behavioral and syntax details differ between vendors and runtime versions, so verify them against the target engineering tool.

---

### Concept Mapping

| IEC 61131-3 Construct | General OOP Equivalent | Purpose |
| --- | --- | --- |
| `FUNCTION_BLOCK` | class | Bundle of data and behavior |
| FB instance | object | Concrete runtime entity with its own state |
| `METHOD` | method | Callable behavior bound to an instance |
| `PROPERTY` (Get/Set) | property / accessor | Controlled read/write access to state |
| `INTERFACE` | interface | Contract of methods and properties with no implementation |
| `IMPLEMENTS` | implements | FB promises to fulfil an interface |
| `EXTENDS` | extends / inherits | Reuse and specialize another FB (or interface) |
| `ABSTRACT` | abstract | Not directly instantiable, or method without a body |
| `FINAL` | final / sealed | Prevent further extension or overriding |
| `THIS^` | this | Reference to the current instance |
| `SUPER^` | super / base | Reference to the base FB part of the current instance |
| `FB_init` | constructor | Initialization hook called by the runtime |
| `FB_exit` | destructor | Cleanup hook |
| `PUBLIC` / `PRIVATE` / `PROTECTED` / `INTERNAL` | access specifiers | Visibility control |

---

### Standards Background and Vendor Support

The IEC 61131-3 Edition 3 standard defines the object-oriented extensions. Support in real tools varies:

- **CODESYS V3.5 and CODESYS-based platforms:** broad support for methods, properties, interfaces, inheritance, and abstract/final modifiers. Platforms built on CODESYS (for example, Schneider Electric EcoStruxure Machine Expert) generally inherit support depending on the runtime and compiler version [Inference].
- **Beckhoff TwinCAT 3:** comprehensive support, including methods, properties, interfaces, inheritance, `FB_init`/`FB_exit`, and interface querying.
- **Rockwell Studio 5000 Logix Designer:** no IEC Edition 3 class constructs. Reuse is typically built with Add-On Instructions (AOIs) and User-Defined Types (UDTs).
- **Siemens TIA Portal (S7-1200/1500):** classic FBs and instance data blocks have long been the reuse mechanism. Newer TIA Portal versions may add class-like SCL constructs for S7-1500 [Unverified]. Check the release notes for the installed version.
- **Other vendors:** support ranges from none to full. Always consult the specific compiler documentation.

> The code in this reference follows CODESYS/TwinCAT-style syntax. Keywords are case-insensitive in IEC 61131-3, so `FB_init` and `FB_Init` refer to the same name. Identifier styles and minor syntax details may differ between tools.

---

### Function Blocks as Classes

#### Procedural Function Block Versus Object-Oriented Function Block

A traditional FB commonly exposes a command-style interface: the caller sets inputs and the FB body interprets them.

```pascal
FUNCTION_BLOCK FB_MotorProcedural
VAR_INPUT
    nCommand : INT;   // 0 = none, 1 = start, 2 = stop, 3 = reset
END_VAR
VAR_OUTPUT
    bRunning : BOOL;
    bFaulted : BOOL;
END_VAR

// Body
CASE nCommand OF
    1: IF NOT bFaulted THEN bRunning := TRUE; END_IF
    2: bRunning := FALSE;
    3: bFaulted := FALSE;
END_CASE
nCommand := 0;
```

Problems with this style are ambiguous command codes, difficulty extending the command set without breaking callers, and no compile-time contract for what a "start" means.

The object-oriented equivalent exposes named methods with typed parameters and return values:

```pascal
FUNCTION_BLOCK FB_Motor
VAR_OUTPUT
    bRunning : BOOL;
    bFaulted : BOOL;
END_VAR

// Methods: Start() : BOOL, Stop() : BOOL, Reset()
```

**Key Points**

- State remains in the FB (`VAR`, `VAR_OUTPUT`).
- Behavior is invoked through named methods, giving callers a compile-time-checked API.
- The FB body can still run cyclically, typically for time-based logic, output mapping, and monitoring.

---

### Methods

A **method** is a callable routine owned by an FB (or, in some tools, a program or structure-like POU). It has access to the instance's own variables and can have its own parameters, local variables, and return value.

#### Declaration and Call Syntax

```pascal
// Declaration part
METHOD PUBLIC SetSpeed : BOOL
VAR_INPUT
    rSpeed : REAL;
END_VAR
VAR
    rClamped : REAL;
END_VAR
```

```pascal
// Implementation part
rClamped := LIMIT(0.0, rSpeed, rMaxSpeed);   // rMaxSpeed is an FB member
rSpeedSetpoint := rClamped;                  // FB member, persists between calls
SetSpeed := (rClamped = rSpeed);             // TRUE if the request was not modified
```

Calling the method on an instance:

```pascal
bAccepted := fbDrive.SetSpeed(rSpeed := 1200.0);
```

Methods can also declare `VAR_OUTPUT` parameters:

```pascal
fbDrive.GetDiagnostics(nCode => nDiagCode, sText => sDiagText);
```

> Compilers following Edition 3 generally allow the return value of a method to be discarded (for example, `fbDrive.Stop();`). Some tools may emit a warning. When the result matters, assign it to a variable.

#### Access Modifiers

| Modifier | Accessible From |
| --- | --- |
| `PUBLIC` | Any code with access to the instance |
| `PRIVATE` | Only the FB that declares it |
| `PROTECTED` | The declaring FB and FBs that extend it |
| `INTERNAL` | Code within the same namespace or library |

If no modifier is specified, the tool default applies (commonly `PUBLIC`) [Inference]. State the modifier explicitly to avoid surprises. Plain `VAR` members are intended as internal state. Do not rely on external access to them, even where a tool permits it.

#### Local Variable Lifetime

Variables declared in a method's own `VAR` block are **temporary**. They are initialized on every call and do not retain values afterward. State that must persist belongs in the FB's `VAR` section.

A common error is declaring a timer or edge detector as a method-local variable:

```pascal
METHOD CheckDelay : BOOL
VAR
    tonDelay : TON;     // WRONG: re-initialized on every call, will never time out
END_VAR
```

Timers, edge detectors, and counters that are meant to retain state must be declared as FB members and called from a context that executes every scan.

#### Method Versus Function Block Body

| Aspect | FB Body | Method |
| --- | --- | --- |
| Executes when | Instance is called, for example `fbMotor();` | Method is called explicitly |
| Local state | Uses FB variables | Uses FB variables plus temporary locals |
| Typical use | Cyclic monitoring, output mapping, timers | Commands, queries, configuration, steps of a process |
| Called automatically | No. The caller must invoke the instance | No. The caller must invoke the method |

**Key Points**

- Logic placed in methods does not run unless something calls it. An FB whose cyclic work lives in a method such as `Update()` must have that method invoked once per scan.
- Methods may be written in any IEC language the engineering tool supports (commonly ST, and often LD, FBD, or SFC), although calls through interface references are most convenient in ST [Unverified for specific tools].

#### Initialization Methods: FB_init and FB_exit

`FB_init` is a special method the runtime calls during initialization of each instance, analogous to a constructor.

```pascal
METHOD FB_init : BOOL
VAR_INPUT
    bInitRetains : BOOL;   // required by the runtime signature
    bInCopyCode  : BOOL;   // required by the runtime signature
    nMaxStartsInit : UDINT; // additional, user-defined parameter
END_VAR

nMaxStarts := nMaxStartsInit;
```

Instance declaration passes the extra parameter:

```pascal
fbMotor : FB_Motor(nMaxStartsInit := 3);
```

Considerations:

- When an FB extends a base FB whose `FB_init` has additional parameters, the derived FB's `FB_init` typically must declare compatible parameters and call `SUPER^.FB_init(bInitRetains, bInCopyCode, ...)`.
- `FB_exit` runs cleanup logic when an instance is removed, for example during certain online-change operations. Its availability and call timing vary by runtime.
- Keep initialization simple: assign defaults and wire configuration values. Avoid hardware access or lengthy operations.

---

### Properties

A **property** exposes state through `Get` and `Set` accessors. Callers use field-like syntax, while the FB controls validation and visibility.

```pascal
// Declaration
PROPERTY PUBLIC SpeedSetpoint : REAL
```

```pascal
// Get accessor
SpeedSetpoint := rSpeedSetpoint;
```

```pascal
// Set accessor: the property name holds the incoming value
rSpeedSetpoint := LIMIT(0.0, SpeedSetpoint, rMaxSpeed);
```

Usage:

```pascal
fbDrive.SpeedSetpoint := 1500.0;     // invokes Set accessor (value clamped)
rActual := fbDrive.SpeedSetpoint;    // invokes Get accessor
```

**Key Points**

- A property with only `Get` is effectively read-only. A property with only `Set` is write-only.
- Accessors execute synchronously in the calling task, so keep them short and deterministic.
- Avoid side effects in `Get` accessors. A watch window or debugger may evaluate them unexpectedly [Inference].
- Interfaces can declare properties as part of their contract.

---

### Interfaces

An **interface** declares *what* an object can do without specifying *how*. It contains method signatures and property declarations, but no variables and no implementation code.

#### Defining an Interface

```pascal
{attribute 'qualified_only'}
{attribute 'strict'}
TYPE E_ActuatorState :
(
    Stopped := 0,
    Running := 1,
    Faulted := 2
);
END_TYPE
```

```pascal
INTERFACE I_Actuator
// Methods (signature only):
//   METHOD Start : BOOL
//   METHOD Stop  : BOOL
//   METHOD Reset
// Property (Get only):
//   PROPERTY State : E_ActuatorState
```

Interface methods and properties are defined as child objects of the interface. Each contains a declaration but no code.

#### Implementing an Interface

An FB declares `IMPLEMENTS` and provides a method or property with a matching name and signature for every member of the interface:

```pascal
FUNCTION_BLOCK FB_Valve IMPLEMENTS I_Actuator
VAR_INPUT
    bInterlockOK : BOOL := TRUE;
END_VAR
VAR_OUTPUT
    bCoil : BOOL;
END_VAR
VAR
    eState : E_ActuatorState := E_ActuatorState.Stopped;
END_VAR
```

An FB can implement several interfaces: `IMPLEMENTS I_Actuator, I_Diagnosable`.

#### Interface References

A variable whose type is an interface holds a **reference to an instance** of some FB that implements it. It does not copy the instance.

```pascal
VAR
    fbValve  : FB_Valve;
    fbMotor  : FB_Motor;
    ipDevice : I_Actuator;   // interface reference
END_VAR

ipDevice := fbValve;         // reference to fbValve
ipDevice.Start();            // runs FB_Valve.Start
ipDevice := fbMotor;         // retarget to fbMotor
ipDevice.Start();            // runs FB_Motor.Start
```

**Null checking.** An unassigned interface reference is invalid. Calling a method through it typically causes a runtime exception, and on many runtimes this halts the PLC task (for example, as a page fault or access violation) [behavior varies by runtime]. Validate references before use:

```pascal
IF ipDevice <> 0 THEN
    ipDevice.Start();
END_IF
```

#### Interface Inheritance

Interfaces can extend other interfaces:

```pascal
INTERFACE I_SpeedActuator EXTENDS I_Actuator
// Adds:
//   PROPERTY SpeedSetpoint : REAL
```

An FB implementing `I_SpeedActuator` must implement every member from both `I_SpeedActuator` and `I_Actuator`. Extending several interfaces at once (`EXTENDS I_A, I_B`) is supported in major CODESYS-based tools [verify per tool].

#### Querying for Additional Interfaces

`__QUERYINTERFACE` tests whether the object behind one interface reference also implements another:

```pascal
VAR
    ipActuator : I_Actuator;
    ipDiag     : I_Diagnosable;
END_VAR

IF __QUERYINTERFACE(ipActuator, ipDiag) THEN
    ipDiag.DumpState();      // object supports diagnostics
END_IF
```

This supports optional capabilities without widening a single interface.

**Key Points**

- Interfaces carry **no data**. State is held only by implementing FBs.
- Interface references are the primary mechanism for **loose coupling**. Callers depend on the contract, not the concrete FB.
- Keep interfaces small and focused (the interface segregation principle). Prefer several small interfaces to one large interface.

---

### Inheritance

**Inheritance** lets an FB reuse and specialize another FB with `EXTENDS`. The derived FB contains all members of the base FB, plus its own.

#### Abstract Base Function Block with Template Method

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

`I_Device` declares `Update()`, `Reset()`, and a read-only `FaultCode : UDINT` property.

```pascal
// METHOD PUBLIC Update  (template method: fixed algorithm, customizable steps)
nCycleCount := nCycleCount + 1;
IF NOT bEnable THEN
    THIS^.OnDisabled();
    RETURN;
END_IF
THIS^.OnCyclic();                // customization point
bFault := (nFaultCode <> 0);
```

```pascal
// METHOD PROTECTED ABSTRACT OnCyclic
// (no implementation body: derived FBs must provide one)
```

```pascal
// METHOD PROTECTED OnDisabled
// Default behavior: do nothing. Derived FBs may override.
```

```pascal
// METHOD PUBLIC Reset
nFaultCode := 0;
bFault := FALSE;
```

```pascal
// PROPERTY PUBLIC FaultCode : UDINT  (Get)
FaultCode := nFaultCode;
```

#### Derived Function Block

```pascal
FUNCTION_BLOCK FB_ConveyorMotor EXTENDS FB_DeviceBase
VAR_INPUT
    bJamSensor : BOOL;
END_VAR
VAR_OUTPUT
    bRun : BOOL;
END_VAR
VAR
    tonJam : TON;     // FB member: retains timing state between scans
END_VAR
```

```pascal
// METHOD PROTECTED OnCyclic   (implements the abstract method)
tonJam(IN := bJamSensor, PT := T#2S);
IF tonJam.Q THEN
    nFaultCode := 16#0101;     // jam detected
END_IF
bRun := (nFaultCode = 0);
```

```pascal
// METHOD PROTECTED OnDisabled   (overrides the base implementation)
bRun := FALSE;
tonJam(IN := FALSE);
```

```pascal
// METHOD PUBLIC Reset   (overrides and extends the base implementation)
SUPER^.Reset();               // run base reset first
tonJam(IN := FALSE);          // then reset conveyor-specific state
```

Calling pattern:

```pascal
fbConveyor(bEnable := bRunRequest, bJamSensor := xJamSensor);   // sets inputs
fbConveyor.Update();                                            // runs template method
```

#### Inheritance Keywords

| Keyword | Meaning |
| --- | --- |
| `EXTENDS` | Derive from a base FB (or extend an interface) |
| `ABSTRACT` (FB) | Cannot be instantiated directly. Intended as a base |
| `ABSTRACT` (method) | Declares a method with no body that derived FBs must implement |
| `FINAL` | Prevents further extension (FB) or overriding (method) |
| `THIS^` | Current instance. Useful for explicit calls and passing self |
| `SUPER^` | Base-part of the current instance. Used to call base methods or `FB_init` |

An overriding method must match the base method's name, parameters, and return type. The standard defines an `OVERRIDE` keyword, while major tools commonly treat a same-named, same-signature method as an override implicitly [Inference; verify per tool]. Add `FINAL` where behavior must not be redefined.

---

### Polymorphism

**Polymorphism** means calling the same method name on different objects and getting object-specific behavior. In PLC programming it is achieved primarily through:

1. **Interface references:** `I_Actuator` can refer to a valve, a motor, or a simulated device.
2. **Base-type references:** a pointer or reference to a base FB can refer to any derived FB instance. In major CODESYS-based runtimes, calls through such a reference are dispatched to the derived override [verify per tool and version].

Base-type pointer example:

```pascal
VAR
    fbConv1 : FB_ConveyorMotor;
    fbGate1 : FB_DiverterGate;
    apDevices : ARRAY[1..2] OF POINTER TO FB_DeviceBase;
    i : INT;
END_VAR

apDevices[1] := ADR(fbConv1);
apDevices[2] := ADR(fbGate1);

FOR i := 1 TO 2 DO
    IF apDevices[i] <> 0 THEN
        apDevices[i]^.Update();
    END_IF
END_FOR
```

Interfaces are generally preferred over raw pointers because they avoid pointer arithmetic, communicate intent, and allow unrelated FB hierarchies to share a contract.

---

### Visual Models

Interface-based polymorphism class diagram:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 480" width="800" height="480" role="img" aria-labelledby="svgTitle1">
<title id="svgTitle1">UML Class Diagram: Interface-Based Polymorphism (svg_diagram)</title>
<rect x="0" y="0" width="800" height="480" fill="#ffffff" />
<text x="20" y="30" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#0f172a">UML Class Diagram: Interface-Based Polymorphism (svg_diagram)</text>
<rect x="290" y="55" width="220" height="80" fill="#e0f2fe" stroke="#334155" stroke-width="1.5" />
<text x="400" y="78" text-anchor="middle" font-family="Consolas, monospace" font-size="14" font-weight="bold" fill="#0f172a">FB_ActuatorManager</text>
<line x1="290" y1="86" x2="510" y2="86" stroke="#334155" />
<text x="302" y="104" font-family="Consolas, monospace" font-size="12" fill="#0f172a">- aActuators : ARRAY OF I_Actuator</text>
<text x="302" y="124" font-family="Consolas, monospace" font-size="12" fill="#0f172a">+ Register() / StartAll() / StopAll()</text>
<rect x="290" y="175" width="220" height="140" fill="#fef9c3" stroke="#334155" stroke-width="1.5" />
<text x="400" y="197" text-anchor="middle" font-family="Consolas, monospace" font-size="12" font-style="italic" fill="#0f172a">&lt;&lt;interface&gt;&gt;</text>
<text x="400" y="217" text-anchor="middle" font-family="Consolas, monospace" font-size="14" font-weight="bold" fill="#0f172a">I_Actuator</text>
<line x1="290" y1="227" x2="510" y2="227" stroke="#334155" />
<text x="302" y="247" font-family="Consolas, monospace" font-size="12" fill="#0f172a">+ Start() : BOOL</text>
<text x="302" y="265" font-family="Consolas, monospace" font-size="12" fill="#0f172a">+ Stop() : BOOL</text>
<text x="302" y="283" font-family="Consolas, monospace" font-size="12" fill="#0f172a">+ Reset()</text>
<text x="302" y="301" font-family="Consolas, monospace" font-size="12" fill="#0f172a">+ State : E_ActuatorState</text>
<rect x="30" y="380" width="220" height="70" fill="#dcfce7" stroke="#334155" stroke-width="1.5" />
<text x="140" y="402" text-anchor="middle" font-family="Consolas, monospace" font-size="14" font-weight="bold" fill="#0f172a">FB_Valve</text>
<line x1="30" y1="410" x2="250" y2="410" stroke="#334155" />
<text x="42" y="430" font-family="Consolas, monospace" font-size="12" fill="#0f172a">- eState : E_ActuatorState</text>
<text x="42" y="444" font-family="Consolas, monospace" font-size="12" fill="#0f172a">+ Start() / Stop() / Reset()</text>
<rect x="290" y="380" width="220" height="70" fill="#dcfce7" stroke="#334155" stroke-width="1.5" />
<text x="400" y="402" text-anchor="middle" font-family="Consolas, monospace" font-size="14" font-weight="bold" fill="#0f172a">FB_Motor</text>
<line x1="290" y1="410" x2="510" y2="410" stroke="#334155" />
<text x="302" y="430" font-family="Consolas, monospace" font-size="12" fill="#0f172a">- nStartCount, nMaxStarts</text>
<text x="302" y="444" font-family="Consolas, monospace" font-size="12" fill="#0f172a">+ Start() / Stop() / Reset()</text>
<rect x="550" y="380" width="220" height="70" fill="#dcfce7" stroke="#334155" stroke-width="1.5" />
<text x="660" y="402" text-anchor="middle" font-family="Consolas, monospace" font-size="14" font-weight="bold" fill="#0f172a">FB_MockActuator</text>
<line x1="550" y1="410" x2="770" y2="410" stroke="#334155" />
<text x="562" y="430" font-family="Consolas, monospace" font-size="12" fill="#0f172a">- nStartCalls, nStopCalls</text>
<text x="562" y="444" font-family="Consolas, monospace" font-size="12" fill="#0f172a">+ Start() / Stop() / Reset()</text>
<line x1="400" y1="135" x2="400" y2="175" stroke="#334155" stroke-width="1.5" stroke-dasharray="6,4" marker-end="url(#openArrow)" />
<text x="410" y="160" font-family="Arial, sans-serif" font-size="12" fill="#334155">uses</text>
<line x1="140" y1="380" x2="330" y2="315" stroke="#334155" stroke-width="1.5" stroke-dasharray="6,4" marker-end="url(#hollowTriangle)" />
<line x1="400" y1="380" x2="400" y2="315" stroke="#334155" stroke-width="1.5" stroke-dasharray="6,4" marker-end="url(#hollowTriangle)" />
<line x1="660" y1="380" x2="470" y2="315" stroke="#334155" stroke-width="1.5" stroke-dasharray="6,4" marker-end="url(#hollowTriangle)" />
<text x="410" y="352" font-family="Arial, sans-serif" font-size="12" fill="#334155">implements</text>

<text x="20" y="472" font-family="Arial, sans-serif" font-size="11" fill="`#475569`">Dashed arrow with hollow triangle = IMPLEMENTS. Dashed open arrow = uses (dependency).</text>

</svg>

Inheritance and interface hierarchy (Mermaid source):

```mermaid
classDiagram
    direction TB
    class I_Device {
        \<\<interface\>\>
        +Update()
        +Reset()
        +FaultCode UDINT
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
        #OnCyclic()
    }
    I_Device <|.. FB_DeviceBase : implements
    FB_DeviceBase <|-- FB_ConveyorMotor : extends
    FB_DeviceBase <|-- FB_DiverterGate : extends
```

Runtime call flow for an interface method call (Mermaid source):

```mermaid
sequenceDiagram
    participant Task as PLC Task (cyclic)
    participant Mgr as FB_ActuatorManager
    participant Itf as I_Actuator reference
    participant Obj as FB_Motor instance
    Task->>Mgr: StartAll()
    loop for each registered actuator
        Mgr->>Itf: Start()
        Itf->>Obj: dispatch to concrete Start()
        Obj-->>Itf: BOOL result
        Itf-->>Mgr: BOOL result
    end
    Mgr-->>Task: return
```

---

### Complete Worked Example

The example builds a small device layer with a shared interface, two real implementations, and a manager that drives them without knowing their concrete types.

**Example**

Interface `I_Actuator` (members: `Start : BOOL`, `Stop : BOOL`, `Reset`, and read-only property `State : E_ActuatorState`) was defined earlier in this reference.

`FB_Valve` implementation:

```pascal
// FB_Valve body: enforce interlock each scan
IF NOT bInterlockOK AND eState = E_ActuatorState.Running THEN
    eState := E_ActuatorState.Faulted;
END_IF
bCoil := (eState = E_ActuatorState.Running);
```

```pascal
// FB_Valve.Start : BOOL
IF bInterlockOK AND eState <> E_ActuatorState.Faulted THEN
    eState := E_ActuatorState.Running;
END_IF
Start := (eState = E_ActuatorState.Running);
```

```pascal
// FB_Valve.Stop : BOOL
IF eState <> E_ActuatorState.Faulted THEN
    eState := E_ActuatorState.Stopped;
END_IF
Stop := (eState = E_ActuatorState.Stopped);
```

```pascal
// FB_Valve.Reset
IF eState = E_ActuatorState.Faulted THEN
    eState := E_ActuatorState.Stopped;
END_IF
```

```pascal
// FB_Valve.State (property Get)
State := eState;
```

`FB_Motor` implementation, with a configurable start limit:

```pascal
FUNCTION_BLOCK FB_Motor IMPLEMENTS I_Actuator
VAR_OUTPUT
    bContactor : BOOL;
END_VAR
VAR
    eState      : E_ActuatorState := E_ActuatorState.Stopped;
    nStartCount : UDINT;
    nMaxStarts  : UDINT := 100;
END_VAR
```

```pascal
// FB_Motor.FB_init
// VAR_INPUT: bInitRetains : BOOL; bInCopyCode : BOOL; nMaxStartsInit : UDINT;
nMaxStarts := nMaxStartsInit;
```

```pascal
// FB_Motor body
bContactor := (eState = E_ActuatorState.Running);
```

```pascal
// FB_Motor.Start : BOOL
IF eState = E_ActuatorState.Faulted THEN
    Start := FALSE;
    RETURN;
END_IF
IF eState <> E_ActuatorState.Running THEN
    nStartCount := nStartCount + 1;
    IF nStartCount > nMaxStarts THEN
        eState := E_ActuatorState.Faulted;   // too many starts
        Start := FALSE;
        RETURN;
    END_IF
    eState := E_ActuatorState.Running;
END_IF
Start := TRUE;
```

```pascal
// FB_Motor.Stop : BOOL
IF eState <> E_ActuatorState.Faulted THEN
    eState := E_ActuatorState.Stopped;
END_IF
Stop := (eState = E_ActuatorState.Stopped);
```

```pascal
// FB_Motor.Reset
IF eState = E_ActuatorState.Faulted THEN
    eState := E_ActuatorState.Stopped;
    nStartCount := 0;
END_IF
```

```pascal
// FB_Motor.State (property Get)
State := eState;
```

`FB_ActuatorManager`:

```pascal
FUNCTION_BLOCK FB_ActuatorManager
VAR CONSTANT
    MAX_ACTUATORS : UINT := 8;
END_VAR
VAR
    aActuators : ARRAY[1..8] OF I_Actuator;
    nCount     : UINT;
END_VAR
```

```pascal
// METHOD Register : BOOL
// VAR_INPUT: ipActuator : I_Actuator;
IF ipActuator = 0 OR nCount >= MAX_ACTUATORS THEN
    Register := FALSE;
    RETURN;
END_IF
nCount := nCount + 1;
aActuators[nCount] := ipActuator;
Register := TRUE;
```

```pascal
// METHOD StartAll   (VAR: i : UINT)
FOR i := 1 TO nCount DO
    aActuators[i].Start();
END_FOR
```

```pascal
// METHOD StopAll   (VAR: i : UINT)
FOR i := 1 TO nCount DO
    aActuators[i].Stop();
END_FOR
```

```pascal
// METHOD ResetAll   (VAR: i : UINT)
FOR i := 1 TO nCount DO
    aActuators[i].Reset();
END_FOR
```

```pascal
// METHOD CountFaulted : UINT   (VAR: i : UINT)
CountFaulted := 0;
FOR i := 1 TO nCount DO
    IF aActuators[i].State = E_ActuatorState.Faulted THEN
        CountFaulted := CountFaulted + 1;
    END_IF
END_FOR
```

Application program:

```pascal
PROGRAM MAIN
VAR
    fbValve   : FB_Valve;
    fbMotor   : FB_Motor(nMaxStartsInit := 2);
    fbManager : FB_ActuatorManager;
    bInit     : BOOL;
    bOk       : BOOL;
    bCmdStart : BOOL;
    bCmdStop  : BOOL;
    bCmdReset : BOOL;
    rtStart   : R_TRIG;
    rtStop    : R_TRIG;
    rtReset   : R_TRIG;
    nFaulted  : UINT;
END_VAR
```

```pascal
IF NOT bInit THEN
    bOk := fbManager.Register(ipActuator := fbValve);
    bOk := fbManager.Register(ipActuator := fbMotor);
    bInit := TRUE;
END_IF

rtStart(CLK := bCmdStart);
rtStop(CLK := bCmdStop);
rtReset(CLK := bCmdReset);

IF rtStart.Q THEN fbManager.StartAll(); END_IF
IF rtStop.Q  THEN fbManager.StopAll();  END_IF
IF rtReset.Q THEN fbManager.ResetAll(); END_IF

fbValve();
fbMotor();
nFaulted := fbManager.CountFaulted();
```

**Output**

Expected behavior for a sequence of command pulses (the motor limit is 2 starts):

| Step | Command Pulse | `fbValve.State` | `fbMotor.State` | Motor `nStartCount` | `nFaulted` |
| --- | --- | --- | --- | --- | --- |
| 1 | (initialization) | Stopped | Stopped | 0 | 0 |
| 2 | Start | Running | Running | 1 | 0 |
| 3 | Stop | Stopped | Stopped | 1 | 0 |
| 4 | Start | Running | Running | 2 | 0 |
| 5 | Stop | Stopped | Stopped | 2 | 0 |
| 6 | Start | Running | Faulted (count 3 exceeds limit 2) | 3 | 1 |
| 7 | Reset | Running | Stopped | 0 | 0 |

In step 7, `Reset` leaves the valve in `Running` because it was never faulted. The manager never references `FB_Valve` or `FB_Motor` directly, so adding a third actuator type requires no change to the manager.

---

### Design Patterns for PLC Applications

#### Device Abstraction (Hardware Abstraction Layer)

Define interfaces such as `I_Actuator`, `I_AnalogSensor`, or `I_Axis`. Concrete FBs map them onto specific hardware, and higher-level logic depends only on the interface. Swapping vendors then changes the concrete FB, not the process logic.

#### Strategy

Inject interchangeable algorithms through an interface, for example `I_ControlAlgorithm` with `Calculate(rSetpoint, rActual) : REAL`, implemented by `FB_PIDStrategy`, `FB_BangBangStrategy`, and `FB_FeedForwardStrategy`. A controller FB holds one reference and delegates to it.

#### Template Method

An abstract base FB (see `FB_DeviceBase`) fixes the skeleton of an algorithm in a public method and delegates variable steps to protected abstract or overridable methods. This enforces a consistent execution order such as enable check, execute, fault evaluation.

#### Sequencer with Step Objects (State Pattern)

Each process step becomes an object that implements one interface:

```pascal
INTERFACE I_SequenceStep
// METHOD OnEnter
// METHOD Execute : BOOL    (TRUE when the step is complete)
// METHOD OnExit
```

A sequencer FB iterates through an array of steps:

```pascal
FUNCTION_BLOCK FB_Sequencer
VAR
    aSteps     : ARRAY[1..10] OF I_SequenceStep;
    nStepCount : UINT;
    nCurrent   : UINT := 1;
    bEntered   : BOOL;
END_VAR
```

```pascal
// METHOD Run
IF nCurrent < 1 OR nCurrent > nStepCount THEN
    RETURN;
END_IF

IF NOT bEntered THEN
    aSteps[nCurrent].OnEnter();
    bEntered := TRUE;
END_IF

IF aSteps[nCurrent].Execute() THEN
    aSteps[nCurrent].OnExit();
    nCurrent := nCurrent + 1;
    bEntered := FALSE;
END_IF
```

Individual steps (`FB_StepHome`, `FB_StepFill`, `FB_StepWaitTimer`) encapsulate their own timers and conditions, which keeps the sequencer small and extendable.

#### Dependency Injection and Test Doubles

A controller receives its collaborators through a binding method rather than creating or hard-wiring them:

```pascal
FUNCTION_BLOCK FB_FillController
VAR
    ipPump     : I_Actuator;
    ipValve    : I_Actuator;
    bBound     : BOOL;
    rLowLevel  : REAL := 20.0;
    rHighLevel : REAL := 80.0;
END_VAR
```

```pascal
// METHOD Bind : BOOL
// VAR_INPUT: ipPumpDevice : I_Actuator; ipValveDevice : I_Actuator;
IF ipPumpDevice = 0 OR ipValveDevice = 0 THEN
    bBound := FALSE;
    Bind := FALSE;
    RETURN;
END_IF
ipPump  := ipPumpDevice;
ipValve := ipValveDevice;
bBound  := TRUE;
Bind := TRUE;
```

```pascal
// METHOD Run : BOOL
// VAR_INPUT: rLevel : REAL;
IF NOT bBound THEN
    Run := FALSE;
    RETURN;
END_IF

IF rLevel < rLowLevel THEN
    ipValve.Start();
    ipPump.Start();
ELSIF rLevel >= rHighLevel THEN
    ipPump.Stop();
    ipValve.Stop();
END_IF
Run := TRUE;
```

A test double records calls instead of switching hardware:

```pascal
FUNCTION_BLOCK FB_MockActuator IMPLEMENTS I_Actuator
VAR
    eState      : E_ActuatorState := E_ActuatorState.Stopped;
    nStartCalls : UDINT;
    nStopCalls  : UDINT;
END_VAR
```

```pascal
// FB_MockActuator.Start : BOOL
nStartCalls := nStartCalls + 1;
eState := E_ActuatorState.Running;
Start := TRUE;
```

```pascal
// FB_MockActuator.Stop : BOOL
nStopCalls := nStopCalls + 1;
eState := E_ActuatorState.Stopped;
Stop := TRUE;
```

`Reset` sets `eState` to `Stopped`, and the `State` property returns `eState`.

A hand-written check without any framework:

```pascal
PROGRAM TEST_FillController
VAR
    fbController : FB_FillController;
    fbMockPump   : FB_MockActuator;
    fbMockValve  : FB_MockActuator;
    bOk          : BOOL;
    bTestPassed  : BOOL;
END_VAR

bOk := fbController.Bind(ipPumpDevice := fbMockPump, ipValveDevice := fbMockValve);
bOk := fbController.Run(rLevel := 10.0);        // below low level: should start
bTestPassed := (fbMockPump.nStartCalls = 1) AND (fbMockValve.nStartCalls = 1);
```

**Output**

`bTestPassed` evaluates to `TRUE` after one scan with `rLevel` below the low threshold, confirming that the controller logic runs correctly with no physical devices attached.

---

### Execution Model Considerations

#### Scan Cycle Cost

Each method call, property access, and interface dispatch consumes scan time. A rough budget for one task is:

$$T_{scan} = T_{input} + \sum_{i=1}^{n} T_{FB,i} + T_{output}$$

where each FB contributes its body time plus all methods called in that scan:

$$T_{FB} = T_{body} + \sum_{j} k_j \, T_{method,j}$$

and $k_j$ is the number of times method $j$ is called per cycle. Interface dispatch typically adds a small indirection cost compared with a direct call [Inference; benchmark on the target controller].

#### Memory and Allocation

- Declare instances statically. This gives predictable memory use and avoids fragmentation.
- Some runtimes provide dynamic allocation operators such as `__NEW` and `__DELETE`. Avoid them in cyclic code because allocation time and failure modes are non-deterministic. If used at all, restrict them to initialization.
- Interface references are not copies, so a reference to an instance is only valid while that instance exists.

#### Multitasking and Reentrancy

- Do not call methods on the same instance from multiple tasks unless access is explicitly synchronized. Method calls are not atomic, and shared instance data can be corrupted or read inconsistently.
- Assign one owning task per object.

#### Retentive and Persistent Data

- Never keep interface references or pointers in `RETAIN` or `PERSISTENT` storage. Addresses may differ after a download, restart, or reload.
- Retentive state such as counters should live in plain data members and be restored by `FB_init` logic or the retain mechanism, per vendor guidance.

#### Online Change

- Adding or removing members changes the memory layout of an FB. How a runtime treats existing instances, interface references, and `FB_init` during online change is vendor- and version-specific [Unverified]. Test online change behavior on the actual target before relying on it in production.

#### Safety Code

- Safety-rated application code is commonly restricted to a vendor-defined language subset, and OOP features may be limited or unavailable there. Consult the safety manual of the specific controller [Unverified for specific products].

---

### Error Handling and Diagnostics

IEC 61131-3 Structured Text has no exception mechanism, so OOP code reports errors explicitly:

- **Return values:** methods return `BOOL` for success or failure, or an enumerated result such as `E_Result` (`Ok`, `Busy`, `InvalidArgument`, `NotInitialized`).
- **Status properties:** expose `State`, `FaultCode`, and `Busy` through read-only properties.
- **Guard clauses:** validate parameters and references at the top of each method and return early.
- **Fault latching:** store the first fault code in the instance and expose a `Reset` method.

Sample enumerated result and usage:

```pascal
{attribute 'qualified_only'}
{attribute 'strict'}
TYPE E_Result :
(
    Ok := 0,
    Busy := 1,
    InvalidArgument := 2,
    NotInitialized := 3
);
END_TYPE
```

```pascal
eResult := fbController.Configure(rLow := 20.0, rHigh := 10.0);
IF eResult <> E_Result.Ok THEN
    // e.g. InvalidArgument: low threshold must be below high threshold
END_IF
```

Defensive reminder: a method call through an invalid interface reference can stop the controller, so check references for `0` before dispatch, particularly after initialization or reconfiguration.

---

### Testing Object-Oriented PLC Code

- **Mock objects:** implement the same interface as production devices and record calls, as in `FB_MockActuator`.
- **Frameworks:** TcUnit is an open-source xUnit-style framework for TwinCAT 3, and CODESYS offers a Test Manager add-on. Other frameworks exist for different tools.
- **Simulation targets:** run application logic against simulated devices on a soft PLC before commissioning.
- **Test design:** write tests per method with an explicit arrange step (bind mocks), act step (call the method for N scans), and assert step (check state and call counts).

Because objects depend on interfaces rather than concrete hardware, whole sequences can be verified without I/O.

---

### Composition Versus Inheritance

| Criterion | Inheritance (`EXTENDS`) | Composition (instances as members) |
| --- | --- | --- |
| Relationship | "is a" | "has a" |
| Coupling | Tight: derived FB depends on base internals | Looser: depends on public API or interface |
| Reuse granularity | Entire base FB | Individual collaborators |
| Risk | Deep hierarchies, fragile base-FB changes | More wiring code |
| Typical use | Shared skeleton (template method), common fault handling | Assemble a machine module from valves, axes, and sensors |

Recommended rule of thumb: prefer composition plus interfaces, and use inheritance for a shallow hierarchy (generally one or two levels) where a base FB provides a stable skeleton.

---

### Naming and Structuring Conventions

- `FB_` for function blocks, `I_` for interfaces, `E_` for enumerations, `ST_` for structures, `GVL_` for global variable lists.
- Prefix instance and variable names by type (for example, `fbMotor`, `ipActuator`, `eState`, `nCount`, `rSpeed`, `b`/`x` for BOOL). Follow the project convention consistently.
- Group related POUs in folders or namespaces such as `Devices`, `Interfaces`, `Sequences`, and `Tests`.
- Name methods as verbs (`Start`, `Reset`, `Configure`) and properties as nouns (`State`, `FaultCode`).

---

### Common Pitfalls

**Common Pitfalls**

- **Timers in method locals:** a `TON` declared as a method `VAR` is re-initialized on every call and never accumulates time. Declare timers as FB members.
- **Unassigned interface references:** calling through a reference that was never assigned can halt the controller. Initialize and validate references.
- **Uncalled cyclic methods:** logic that lives in `Update()` or `Run()` does nothing unless it is called each scan.
- **Multi-task access:** calling one instance from two tasks risks inconsistent state.
- **Heavy accessors:** loops, communication, or long computations inside `Get`/`Set` accessors can inflate scan time and surprise debugger evaluation.
- **Signature mismatch on override:** if the parameter list or return type differs, the method may be a separate overload or a compile error rather than an override [tool-dependent].
- **Missing `SUPER^` calls:** forgetting to call `SUPER^.FB_init(...)` or `SUPER^.Reset()` skips base initialization or cleanup.
- **Deep inheritance trees:** they increase coupling and make behavior hard to trace.
- **Fat interfaces:** large interfaces force every implementer to provide irrelevant members.
- **Interface references in retentive memory:** addresses may be invalid after restart or download.
- **Dynamic allocation in cyclic code:** it introduces non-determinism and potential memory exhaustion.
- **Assuming online-change safety:** layout changes on objects with interface references may require a full download [vendor-specific].

---

### Best Practices

**Best Practices**

- Design interfaces first. Define what callers need, then implement.
- Keep each FB focused on a single responsibility (device, sequence step, or algorithm).
- Make state private or protected and expose it through properties and methods.
- Initialize all interface references during startup and validate them before use.
- Keep methods short and deterministic with explicit return values.
- Use `ABSTRACT` for template skeletons and `FINAL` for behavior that must not change.
- Keep hardware mapping at the edges: concrete device FBs or a dedicated I/O mapping layer, not process logic.
- Document each interface with expected behavior, preconditions, and result semantics.
- Verify behavior on the actual target runtime, including online change, initialization order, and task assignment.

---

**Conclusion**

Object-oriented programming in IEC 61131-3 Edition 3 turns Function Blocks into cohesive classes with methods, properties, inheritance, and interfaces. Methods give callers a typed, named API. Properties provide controlled access to state. Interfaces decouple process logic from concrete devices and make mock-based testing practical. Applied within PLC constraints (static allocation, cyclic execution, task ownership, explicit error handling), these tools produce reusable, testable, and maintainable control software. Support and exact semantics vary by vendor and runtime version, so confirm details in the target engineering environment.

**Related Topics**

- Function Block Design Patterns for Machine Control
- Abstract Function Blocks and Template Method
- State Machines with Interfaces
- Dependency Injection and Mocking for PLC Unit Testing
- Unit Testing Frameworks for TwinCAT and CODESYS
- Pointers, References, and Interface Variables
- Namespaces, Libraries, and Library Versioning
- Online Change Behavior of Object-Oriented Projects
- Multitasking, Task Ownership, and Data Consistency
- Structured Text Coding Standards and Naming Conventions
- Hardware Abstraction Layers and Equipment Modules (ISA-88 / PackML Alignment)