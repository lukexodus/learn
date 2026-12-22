## Object Oriented Programming in TwinCAT and CODESYS


### Overview

**Object-oriented programming (OOP)** in IEC 61131-3 means structuring PLC software around function blocks that bundle data and behavior, can be extended, and can be used through abstract contracts. TwinCAT 3 (Beckhoff) and CODESYS V3.5 both implement the object-oriented extensions of the third edition of the IEC 61131-3 standard. They add **methods, properties, inheritance, interfaces, access modifiers, and initialization hooks** to the classic function block (FB).

TwinCAT 3 follows the third edition of IEC 61131-3 for these constructs, and TwinCAT 2 is limited to the classic procedural model without them. Treat the same boundary as applying to older CODESYS V2.3 projects. [Inference] [industrialmonitordirect](https://industrialmonitordirect.com/blogs/knowledgebase/twincat-oop-solid-principles-design-patterns-and-code-smells)

**Key Points**

- A function block plays the role of a **class**. A declared FB instance is an **object**.
- Behavior lives in **methods**, which are called on demand. The FB body still runs once per call of the instance.
- **Interfaces** define contracts and enable polymorphism without sharing implementation.
- **Inheritance** (`EXTENDS`) is single for function blocks. A function block may implement many interfaces.
- Both platforms share the core syntax, but differ in tooling, attributes, runtime features (dynamic memory, online change), and library ecosystems.
- OOP does not guarantee better code. Use it where it removes duplication, isolates hardware, or enables testing. A plain FB with a clear interface is often the correct choice.
- Behavior and supported keywords vary by product version, so confirm in the platform documentation for your release.

---

### Mapping OOP Concepts to IEC 61131-3

| OOP concept | IEC 61131-3 element | Notes |
| --- | --- | --- |
| Class | `FUNCTION_BLOCK` | Data in `VAR` sections, behavior in methods and the FB body |
| Object | FB instance | Declared as a variable, for example `fbPump : FB_Pump;` |
| Method | `METHOD` | Child of an FB, with its own parameters, locals, and return type |
| Property | `PROPERTY` with Get and Set accessors | Looks like a variable and runs code on access |
| Inheritance | `EXTENDS` | Single inheritance for FBs |
| Interface | `INTERFACE`, `IMPLEMENTS` | Method and property signatures only |
| Abstract class and method | `ABSTRACT` | An abstract FB cannot be instantiated |
| Sealed class | `FINAL` | Prevents further extension |
| Constructor | `FB_init` method | Runs at initialization, can take parameters |
| Destructor | `FB_exit` method | Runs on release or shutdown |
| `this` and `super` | `THIS^`, `SUPER^` | Current instance and base-class implementation |
| Encapsulation | `PUBLIC`, `PRIVATE`, `PROTECTED`, `INTERNAL` | Access modifiers on methods and properties |
| Dynamic cast | `__QUERYINTERFACE` | Converts one interface reference to another at runtime |

---

### Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 440" width="820" height="440" font-family="Arial, Helvetica, sans-serif" font-size="13">
<title>Interface, Abstract Base, and Implementations (svg_diagram)</title>
<text x="410" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">Interface, Abstract Base, and Implementations (svg_diagram)</text>
<rect x="300" y="50" width="220" height="80" rx="8" fill="#fef3c7" stroke="#92400e" stroke-width="2" />
<text x="410" y="76" text-anchor="middle" font-weight="bold" fill="#000000">INTERFACE I_Drive</text>
<text x="410" y="98" text-anchor="middle" fill="#000000">Start, Stop, SetSpeed</text>
<text x="410" y="116" text-anchor="middle" fill="#000000">IsRunning, SpeedSetpoint</text>
<rect x="590" y="50" width="200" height="80" rx="8" fill="#dcfce7" stroke="#14532d" stroke-width="2" />
<text x="690" y="76" text-anchor="middle" font-weight="bold" fill="#000000">FB_Conveyor</text>
<text x="690" y="98" text-anchor="middle" fill="#000000">holds _ipDrive : I_Drive</text>
<text x="690" y="116" text-anchor="middle" fill="#000000">Cyclic(bRunCmd, rSpeedCmd)</text>
<rect x="300" y="190" width="220" height="90" rx="8" fill="#dbeafe" stroke="#1e3a8a" stroke-width="2" />
<text x="410" y="216" text-anchor="middle" font-weight="bold" fill="#000000">ABSTRACT FB_DriveBase</text>
<text x="410" y="238" text-anchor="middle" fill="#000000">Implements I_Drive</text>
<text x="410" y="258" text-anchor="middle" fill="#000000">Hooks: OnStart, OnStop, OnApplySpeed</text>
<rect x="130" y="340" width="220" height="80" rx="8" fill="#f3e8ff" stroke="#581c87" stroke-width="2" />
<text x="240" y="366" text-anchor="middle" font-weight="bold" fill="#000000">FB_VfdDrive</text>
<text x="240" y="388" text-anchor="middle" fill="#000000">Writes control word and</text>
<text x="240" y="406" text-anchor="middle" fill="#000000">speed reference to the VFD</text>
<rect x="470" y="340" width="220" height="80" rx="8" fill="#f3e8ff" stroke="#581c87" stroke-width="2" />
<text x="580" y="366" text-anchor="middle" font-weight="bold" fill="#000000">FB_MockDrive</text>
<text x="580" y="388" text-anchor="middle" fill="#000000">Counts calls, no hardware,</text>
<text x="580" y="406" text-anchor="middle" fill="#000000">used for testing</text>
<line x1="410" y1="190" x2="410" y2="132" stroke="#1f2937" stroke-width="2.5" stroke-dasharray="6,4" marker-end="url(#oarrow)" />
<text x="420" y="165" fill="currentColor">IMPLEMENTS</text>
<line x1="240" y1="340" x2="360" y2="282" stroke="#1f2937" stroke-width="2.5" marker-end="url(#oarrow)" />
<line x1="580" y1="340" x2="460" y2="282" stroke="#1f2937" stroke-width="2.5" marker-end="url(#oarrow)" />
<text x="250" y="320" fill="currentColor">EXTENDS</text>
<text x="520" y="320" fill="currentColor">EXTENDS</text>
<line x1="590" y1="90" x2="522" y2="90" stroke="#1f2937" stroke-width="2.5" stroke-dasharray="6,4" marker-end="url(#oarrow)" />
<text x="556" y="82" text-anchor="middle" font-size="11" fill="currentColor">uses</text>
</svg>

```mermaid
classDiagram
    class I_Drive {
        \<\<interface\>\>
        +Start() BOOL
        +Stop() BOOL
        +SetSpeed(rSpeed REAL) BOOL
        +IsRunning BOOL
        +SpeedSetpoint REAL
    }
    class FB_DriveBase {
        \<\<abstract\>\>
        -_bRunning BOOL
        -_rSetpoint REAL
        #OnStart() BOOL
        #OnStop() BOOL
        #OnApplySpeed(rSpeed REAL) BOOL
    }
    class FB_VfdDrive {
        +nControlWord WORD
        +nSpeedRef INT
    }
    class FB_MockDrive {
        +nStartCalls UDINT
        +nStopCalls UDINT
    }
    class FB_Conveyor {
        -_ipDrive I_Drive
        +Cyclic(bRunCmd BOOL, rSpeedCmd REAL)
    }
    I_Drive <|.. FB_DriveBase
    FB_DriveBase <|-- FB_VfdDrive
    FB_DriveBase <|-- FB_MockDrive
    FB_Conveyor o--> I_Drive : _ipDrive
```

---

### Function Blocks as Classes

#### Instance Data and Methods

An FB instance owns its `VAR`, `VAR_INPUT`, and `VAR_OUTPUT` data. Methods operate on that instance data directly. Each method call has its own temporary variables.

| Variable section in a method | Lifetime |
| --- | --- |
| `VAR` | Re-initialized on each call. Not retained between calls. |
| `VAR_INPUT`, `VAR_OUTPUT` | Method parameters and outputs, per call |
| `VAR_INST` | Retained between calls of that method on the same instance |
| `VAR CONSTANT` | Constant values |

`VAR_INST` in methods keeps per-instance state local to one method, such as an edge-detection memory. Both platforms support it, but check your version.

#### The FB Body vs. Methods

The code in the FB body runs each time the instance is called like `fbPump();`. Methods run only when invoked. Two common styles are:

- **Body-driven:** the body implements the cyclic logic, and methods provide commands and queries.
- **Method-driven:** the body is empty, and a dedicated `Cyclic()` method is called each scan. This style makes the calling contract explicit and suits interface-based designs, since an interface cannot declare an FB body.

#### Access Modifiers

| Modifier | Visible to |
| --- | --- |
| `PUBLIC` | Any caller |
| `PROTECTED` | The FB itself and FBs derived from it |
| `PRIVATE` | The declaring FB only |
| `INTERNAL` | Code within the same library or namespace, as defined by the platform |

Keep the public surface small. Variables in `VAR` sections are not visible outside the FB, but variables in `VAR_INPUT` and `VAR_OUTPUT` are part of its public surface.

#### Methods

A method has a name, an optional return type, and its own variable sections. In the IDE, each method is a child object of its FB. The following listing is flattened for readability.

```text
METHOD PUBLIC SetSpeed : BOOL
VAR_INPUT
    rSpeed : REAL;
END_VAR
VAR
    rLimited : REAL;
END_VAR

rLimited := LIMIT(0.0, rSpeed, _rMaxSpeed);
_rSetpoint := rLimited;
SetSpeed := TRUE;
```

Calling a method uses dot notation, with parameters passed by name or position:

```text
bOk := fbDrive.SetSpeed(rSpeed := 40.0);
```

#### Properties

A **property** exposes state through Get and Set accessors, each a separate piece of code. Reading it executes the Get code, and writing to it executes the Set code. Properties can validate input, derive values, and expose read-only state.

```text
PROPERTY PUBLIC MaxSpeed : REAL

// Get accessor
MaxSpeed := _rMaxSpeed;

// Set accessor (validates the new value)
IF MaxSpeed > 0.0 AND MaxSpeed <= 100.0 THEN
    _rMaxSpeed := MaxSpeed;
END_IF;
```

Guidelines for properties:

- Keep Get accessors free of side effects.
- Avoid expensive code, because a property looks like a cheap variable access.
- Expose read-only state by implementing only the Get accessor.
- In the online view, properties are not shown as variables by default. Platform attributes such as `{attribute 'monitoring' := 'call'}` make them watchable, at the cost of running the accessor for monitoring. Verify the attribute behavior for your version.

---

### Inheritance

#### Extending a Function Block

```text
FUNCTION_BLOCK FB_ValveDevice EXTENDS FB_BaseDevice
VAR
    _rStrokeTime : REAL;
END_VAR
```

The derived FB contains all the data of the base FB and can use its `PUBLIC` and `PROTECTED` members. It can be used wherever the base type is expected, including as an actual parameter of the base FB type. [Inference] Check your platform for the exact rules on assignment and `VAR_IN_OUT`.

#### Overriding and `SUPER^`

A derived FB can define a method with the same name and signature as an inherited method to replace the base behavior. Use `SUPER^` to call the base implementation:

```text
METHOD PUBLIC Reset : BOOL
SUPER^.Reset();      // run the base-class reset first
_rStrokeTime := 0.0; // then the derived-specific reset
Reset := TRUE;
```

IEC 61131-3 third edition defines an `OVERRIDE` keyword for explicit overriding, and some products add compiler checks for it. [Unverified] Confirm whether your platform version accepts or requires it.

#### `ABSTRACT` and `FINAL`

| Keyword | Applied to | Effect |
| --- | --- | --- |
| `ABSTRACT` | FB, method, property | An abstract FB cannot be instantiated. An abstract method has no body, and derived FBs must implement it. |
| `FINAL` | FB, method, property | Prevents further extension or overriding |

In TwinCAT, function blocks have single inheritance and can implement multiple interfaces, and the `ABSTRACT` and `FINAL` modifiers apply to FBs, methods, and properties. [githubusercontent](https://raw.githubusercontent.com/Rouben94/code-twin/fdc62160ef0a6c2a782ef7cd87974db67197acb4/plugins/twincat/skills/twincat-oop/SKILL.md)

#### `THIS^`

`THIS^` is a pointer-style reference to the current instance. It is used to call the FB's own methods explicitly, to pass the instance to other code, or to disambiguate names:

```text
fbRegistry.Register(THIS^);   // pass this instance to another object
```

---

### Interfaces

#### Declaring and Implementing

An **interface** lists method and property signatures with no implementation. An interface contains only method and property signatures and no variables. A function block that declares `IMPLEMENTS` must provide every member of the interface. [githubusercontent](https://raw.githubusercontent.com/Rouben94/code-twin/fdc62160ef0a6c2a782ef7cd87974db67197acb4/plugins/twincat/skills/twincat-oop/SKILL.md)

```text
INTERFACE I_Drive EXTENDS __System.IQueryInterface
// Methods
METHOD Start : BOOL
METHOD Stop : BOOL
METHOD SetSpeed : BOOL
VAR_INPUT
    rSpeed : REAL;
END_VAR
// Properties (Get only)
PROPERTY IsRunning : BOOL
PROPERTY SpeedSetpoint : REAL
```

```text
FUNCTION_BLOCK FB_Pump IMPLEMENTS I_Drive, I_Diagnosable
```

Interfaces may extend other interfaces, and an FB may implement several interfaces at once.

#### Interface Variables and Polymorphism

A variable of an interface type holds a reference to any FB instance that implements the interface:

```text
VAR
    fbVfd    : FB_VfdDrive;
    fbMock   : FB_MockDrive;
    ipDrive  : I_Drive;
END_VAR

ipDrive := fbVfd;       // refers to the VFD instance
ipDrive.Start();        // calls FB_VfdDrive behavior

ipDrive := fbMock;
ipDrive.Start();        // same call, now calls the mock
```

Rules and cautions:

- Initialize interface variables to `0` and check them before use. Calling a method through an unassigned interface variable triggers a runtime exception (for example, a page fault) on the controller.
- An interface variable references an instance. It does not copy it.
- Do not store interface references in retain or persistent memory. They are runtime addresses and are not meaningful after a restart. [Inference]
- Interface variables are not shown in the online view as plain values. Use diagnostic properties or helper outputs for visibility.

#### `__QUERYINTERFACE`

Sometimes code holds a general interface reference and needs to test whether the object supports a more specific one. The `__QUERYINTERFACE` operator is a vendor extension to IEC 61131-3. At runtime it converts one interface reference to another, and it returns a BOOL that is TRUE when the conversion succeeds. In CODESYS, both the source and destination interfaces must derive from `__System.IQueryInterface`, which is implicitly available and needs no library. [beckhoff](https://infosys.beckhoff.com/content/1033/tc3_plc_intro/9007201783917451.html)[helpme-codesys](https://content.helpme-codesys.com/es/CODESYS%20Development%20System/_cds_operator_queryinterface.html)

```text
VAR
    ipDiag : I_Diagnosable := 0;
END_VAR

IF __QUERYINTERFACE(ipDrive, ipDiag) THEN
    sText := ipDiag.GetDiagText();
END_IF;
```

If the conversion fails, the destination variable remains `0`. Use it to add optional capabilities without forcing every implementation to provide them.

---

### Initialization and Cleanup

#### `FB_init`, `FB_reinit`, `FB_exit`

| Method | Purpose |
| --- | --- |
| `FB_init` | Runs when an instance is initialized. It can take extra inputs, which are supplied in the declaration. |
| `FB_reinit` | Runs when an instance is re-initialized (for example, a reset of initial values) |
| `FB_exit` | Runs when an instance is released, such as on stop or when it is removed |

`FB_init` has fixed leading parameters and may add more:

```text
METHOD FB_init : BOOL
VAR_INPUT
    bInitRetains : BOOL;   // TRUE when retain variables are being initialized
    bInCopyCode  : BOOL;   // TRUE when the instance is copied during an online change
    ipDrive      : I_Drive; // dependency supplied at declaration
END_VAR

_ipDrive := ipDrive;
FB_init := TRUE;
```

The extra parameter is supplied where the instance is declared:

```text
fbConv1 : FB_Conveyor(ipDrive := fbVfd);
```

Notes:

- Keep `FB_init` short and free of hardware access. I/O, tasks, and other instances may not be ready yet. [Inference]
- Call methods of other FBs from `FB_init` with caution, because their own initialization order is not guaranteed.
- In an inheritance chain, call `SUPER^.FB_init(bInitRetains := bInitRetains, bInCopyCode := bInCopyCode)` from the derived `FB_init`, and declare the base inputs in the derived method as well as its own. Whether the base `FB_init` also runs implicitly depends on the platform and version. [Unverified]
- Use `FB_exit` to release anything the FB acquired, such as dynamically allocated memory.

#### Dynamic Memory (`__NEW`, `__DELETE`)

Both platforms offer operators for runtime allocation of FB instances, with platform-specific enabling, limits, and library support. If dynamic memory is needed, allocate it during initialization, test the pointer against 0, and release it in `FB_exit`. Avoid allocating and freeing during cyclic execution, because it can fragment memory and make execution time less predictable on a real-time controller. Prefer statically declared instances where possible. [githubusercontent](https://raw.githubusercontent.com/Rouben94/code-twin/fdc62160ef0a6c2a782ef7cd87974db67197acb4/plugins/twincat/skills/twincat-oop/SKILL.md)

---

### Complete Example

**Scenario:** A conveyor controller must work with a real variable frequency drive (VFD) and also with a simulated drive for testing. The conveyor depends only on the `I_Drive` interface. An abstract base FB holds common drive logic (speed limiting and state), and concrete FBs supply device-specific behavior using the **template method** pattern.

#### Supporting Types

```text
{attribute 'qualified_only'}
TYPE E_ConveyorState :
(
    Idle := 0,
    Running,
    Fault
);
END_TYPE

INTERFACE I_Diagnosable EXTENDS __System.IQueryInterface
METHOD GetDiagText : STRING
```

#### Abstract Base: `FB_DriveBase`

```text
FUNCTION_BLOCK ABSTRACT FB_DriveBase IMPLEMENTS I_Drive
VAR
    _bRunning   : BOOL;
    _rSetpoint  : REAL;
    _rMaxSpeed  : REAL := 100.0;
END_VAR

// ---- Public contract (implements I_Drive) ----
METHOD PUBLIC Start : BOOL
IF NOT _bRunning THEN
    _bRunning := THIS^.OnStart();
END_IF;
Start := _bRunning;

METHOD PUBLIC Stop : BOOL
IF _bRunning THEN
    IF THIS^.OnStop() THEN
        _bRunning  := FALSE;
        _rSetpoint := 0.0;
    END_IF;
END_IF;
Stop := NOT _bRunning;

METHOD PUBLIC SetSpeed : BOOL
VAR_INPUT
    rSpeed : REAL;
END_VAR
VAR
    rLimited : REAL;
END_VAR
rLimited := LIMIT(0.0, rSpeed, _rMaxSpeed);
IF THIS^.OnApplySpeed(rSpeed := rLimited) THEN
    _rSetpoint := rLimited;
    SetSpeed := TRUE;
ELSE
    SetSpeed := FALSE;
END_IF;

PROPERTY PUBLIC IsRunning : BOOL
// Get: IsRunning := _bRunning;

PROPERTY PUBLIC SpeedSetpoint : REAL
// Get: SpeedSetpoint := _rSetpoint;

// ---- Hooks implemented by derived FBs ----
METHOD PROTECTED ABSTRACT OnStart : BOOL
METHOD PROTECTED ABSTRACT OnStop : BOOL
METHOD PROTECTED ABSTRACT OnApplySpeed : BOOL
VAR_INPUT
    rSpeed : REAL;
END_VAR
```

#### Concrete Implementation: `FB_VfdDrive`

The speed reference of this illustrative drive profile is scaled so that 0 to 100 percent maps to 0 to 16384:

$$N_{ref} = \operatorname{round}\left(\frac{r}{100} \cdot 16384\right)$$

The control word and scaling below are illustrative. Use the values from the drive's own communication profile.

```text
FUNCTION_BLOCK FB_VfdDrive EXTENDS FB_DriveBase IMPLEMENTS I_Diagnosable
VAR_OUTPUT
    nControlWord : WORD;   // mapped to the drive's control word
    nSpeedRef    : INT;    // mapped to the drive's speed reference
END_VAR
VAR CONSTANT
    cRefFullScale : REAL := 16384.0;
END_VAR

METHOD PROTECTED OnStart : BOOL
nControlWord := 16#047F;   // illustrative "enable" word
OnStart := TRUE;

METHOD PROTECTED OnStop : BOOL
nControlWord := 16#0000;
nSpeedRef    := 0;
OnStop := TRUE;

METHOD PROTECTED OnApplySpeed : BOOL
VAR_INPUT
    rSpeed : REAL;
END_VAR
nSpeedRef := REAL_TO_INT((rSpeed / 100.0) * cRefFullScale);
OnApplySpeed := TRUE;

METHOD PUBLIC GetDiagText : STRING
GetDiagText := 'VFD: control word and speed reference mapped';
```

#### Test Double: `FB_MockDrive`

```text
FUNCTION_BLOCK FB_MockDrive EXTENDS FB_DriveBase
VAR_OUTPUT
    nStartCalls : UDINT;
    nStopCalls  : UDINT;
    rLastSpeed  : REAL;
END_VAR

METHOD PROTECTED OnStart : BOOL
nStartCalls := nStartCalls + 1;
OnStart := TRUE;

METHOD PROTECTED OnStop : BOOL
nStopCalls := nStopCalls + 1;
OnStop := TRUE;

METHOD PROTECTED OnApplySpeed : BOOL
VAR_INPUT
    rSpeed : REAL;
END_VAR
rLastSpeed := rSpeed;
OnApplySpeed := TRUE;
```

#### Consumer: `FB_Conveyor`

```text
FUNCTION_BLOCK FB_Conveyor
VAR
    _ipDrive : I_Drive;
    _eState  : E_ConveyorState := E_ConveyorState.Idle;
END_VAR

METHOD FB_init : BOOL
VAR_INPUT
    bInitRetains : BOOL;
    bInCopyCode  : BOOL;
    ipDrive      : I_Drive;
END_VAR
_ipDrive := ipDrive;
FB_init  := TRUE;

METHOD PUBLIC Cyclic
VAR_INPUT
    bRunCmd   : BOOL;
    rSpeedCmd : REAL;
END_VAR

// Guard against a missing dependency
IF _ipDrive = 0 THEN
    _eState := E_ConveyorState.Fault;
    RETURN;
END_IF;

IF bRunCmd THEN
    _ipDrive.SetSpeed(rSpeed := rSpeedCmd);
    _ipDrive.Start();
    IF _ipDrive.IsRunning THEN
        _eState := E_ConveyorState.Running;
    END_IF;
ELSE
    _ipDrive.Stop();
    _eState := E_ConveyorState.Idle;
END_IF;

PROPERTY PUBLIC State : E_ConveyorState
// Get: State := _eState;
```

#### Wiring in `MAIN`

```text
PROGRAM MAIN
VAR
    // Real hardware path
    fbVfd     : FB_VfdDrive;
    fbConv1   : FB_Conveyor(ipDrive := fbVfd);
    nCtrlWord AT %Q* : WORD;
    nSpeedRef AT %Q* : INT;

    // Simulated path (no hardware)
    fbMock    : FB_MockDrive;
    fbConvSim : FB_Conveyor(ipDrive := fbMock);

    // Commands
    bRunCmd   : BOOL;
    rSpeedCmd : REAL := 60.0;

    // Polymorphic collection
    aDrives   : ARRAY[1..2] OF I_Drive;
    i         : INT;
    bEStop    : BOOL;
    bInit     : BOOL;
END_VAR

IF NOT bInit THEN
    aDrives[1] := fbVfd;
    aDrives[2] := fbMock;
    bInit := TRUE;
END_IF;

fbConv1.Cyclic(bRunCmd := bRunCmd, rSpeedCmd := rSpeedCmd);
fbConvSim.Cyclic(bRunCmd := bRunCmd, rSpeedCmd := rSpeedCmd);

// Map the drive outputs to the process image
nCtrlWord := fbVfd.nControlWord;
nSpeedRef := fbVfd.nSpeedRef;

// Stop every drive through the common interface
IF bEStop THEN
    FOR i := 1 TO 2 DO
        IF aDrives[i] <> 0 THEN
            aDrives[i].Stop();
        END_IF;
    END_FOR;
END_IF;
```

Because `MAIN` assigns the `aDrives` references at run time, it uses a one-shot initialization flag. Alternatively, interface array elements can be initialized in the declaration where the platform supports it. [Unverified]

#### Method Dispatch

```mermaid
sequenceDiagram
    participant M as MAIN
    participant C as FB_Conveyor
    participant I as ipDrive (I_Drive reference)
    participant B as FB_DriveBase.SetSpeed
    participant V as FB_VfdDrive.OnApplySpeed
    M->>C: Cyclic(bRunCmd, rSpeedCmd)
    C->>I: SetSpeed(rSpeed)
    I->>B: dispatched to the implementing instance
    B->>B: LIMIT(0, rSpeed, _rMaxSpeed)
    B->>V: OnApplySpeed(rLimited) via THIS^
    V-->>B: TRUE (nSpeedRef updated)
    B-->>C: TRUE
    C->>I: Start()
```

**Output**

With `bRunCmd = TRUE` and `rSpeedCmd = 60.0`:

| Item | Result |
| --- | --- |
| `fbVfd.nControlWord` | `16#047F` after `Start` |
| `fbVfd.nSpeedRef` | $0.6 \cdot 16384 = 9830.4$, rounded to `9830` |
| `fbConv1.State` | `Running` after the first scan in which `IsRunning` is TRUE |
| `fbMock.nStartCalls` | Increments once, because `Start` only invokes `OnStart` while not running |
| `fbMock.rLastSpeed` | `60.0`, so a test can verify the conveyor requested the right speed without hardware |
| `rSpeedCmd = 150.0` | `LIMIT` clamps to `_rMaxSpeed` (100.0), giving `nSpeedRef = 16384` |
| A conveyor built with no drive reference (`ipDrive` left at `0`) | `State` becomes `Fault`, with no call through a null interface |

---

### Common Design Patterns

| Pattern | How it is realized | Typical use in PLC code |
| --- | --- | --- |
| Strategy | An interface with interchangeable implementations | Switching between control algorithms or drive types at run time |
| Template Method | A base FB defines the sequence and calls abstract or protected hooks | Device or equipment-module base classes (start, stop, fault handling) |
| Dependency Injection | Dependencies passed through `FB_init` or a property | Mock hardware in tests, reuse of logic across machines |
| State | One FB per state behind a common interface | Complex sequences, replacing large `CASE` statements |
| Composite | A module FB holds child objects behind a common interface | Machine trees: line, station, device |
| Observer / Callback | A listener interface is registered with a publisher | Event notification, alarm distribution |
| Adapter | An FB wraps a vendor library behind a project interface | Hardware abstraction layer, portability across platforms |
| Facade | One FB hides several collaborating FBs | Simplifying use of motion or communication stacks |

Prefer **composition over inheritance**. A deep class hierarchy in a PLC project often becomes harder to understand than a few small collaborating FBs.

---

### TwinCAT and CODESYS Compared

| Aspect | TwinCAT 3 | CODESYS V3.5 |
| --- | --- | --- |
| Core OOP syntax | `EXTENDS`, `IMPLEMENTS`, `METHOD`, `PROPERTY`, `INTERFACE`, `ABSTRACT`, `FINAL`, `THIS^`, `SUPER^` | The same core syntax |
| IDE objects | Methods, properties, and interfaces added as child objects in a PLC project inside Visual Studio or the XAE shell | Added as child objects in the CODESYS application tree |
| Interface conversion | `__QUERYINTERFACE`, with the interfaces extending `__System.IQueryInterface` | The same operator and base interface, both implicitly available |
| Initialization hooks | `FB_init`, `FB_reinit`, `FB_exit` | `FB_init`, `FB_reinit`, `FB_exit` |
| Dynamic memory | `__NEW` and `__DELETE` available, subject to version and settings | Available, subject to runtime support and version |
| Attributes | Pragmas such as `{attribute 'monitoring' := 'call'}` and ADS-related attributes such as `TcRpcEnable` for exposing methods through ADS | Pragmas such as `{attribute 'monitoring' := ...}` and others specific to CODESYS |
| Hardware abstraction | Beckhoff I/O mapping and ADS | Device-specific I/O mapping per runtime |
| Unit testing | Community frameworks such as TcUnit | CODESYS Test Manager and other tools |
| Runtime portability | Runs on the TwinCAT runtime only | Runs on many vendors' devices, each with its own supported feature set |

Pragmas, attributes, library names, and menu paths differ and change across versions. Verify them for the exact product and release.

**Portability tip:** keep the core OOP code to the shared syntax, and isolate vendor-specific parts (I/O mapping, ADS or fieldbus access, system libraries) behind interfaces implemented in adapter FBs. The business logic then ports with fewer changes.

---

### Real-Time and Runtime Considerations

- **Execution context.** A method runs in the task of its caller. Calling methods of one instance from two tasks can produce data races, because a method does not lock the instance. Keep one instance's calls in one task, or protect shared data explicitly.
- **Call overhead.** Interface calls use indirection at run time, so they cost slightly more than direct calls. [Inference] The difference is normally negligible, but measure in very fast tasks.
- **Predictable cycle time.** Avoid dynamic allocation and unbounded loops in cyclic code, and use fixed-size containers.
- **Online change.** Adding or removing FB members, changing interfaces, or changing a base FB changes instance data layout. Some changes can be applied by an online change, while others need a full download and re-initialization, so behavior varies by product and version. [Unverified] Test your update procedure on a non-production system.
- **Interface references.** Treat them as runtime pointers: guard against `0`, and re-establish them after re-initialization.
- **Persistence.** Persistent and retain data should hold plain data types (structures of values), not objects or interface references.

---

### Testing Object-Oriented Code

OOP improves testability when dependencies are injected through interfaces.

1. Write a **mock** FB (such as `FB_MockDrive`) that implements the interface and records calls and parameters.
2. Construct the object under test with the mock through `FB_init`.
3. Drive the object under test with inputs, and **assert** on the mock's recorded values and the object's outputs.
4. Use a unit-test framework (for example, TcUnit for TwinCAT, or the test tooling for CODESYS) to run tests automatically and report results.
5. Run the same tests on every change as a regression suite.

Test pure logic in the simulator or on a development PC first, then run integration tests with the real I/O and drives.

---

### Common Pitfalls and Troubleshooting

| Symptom | Likely cause | Resolution |
| --- | --- | --- |
| Compile error: interface method not implemented | The FB declares `IMPLEMENTS` but lacks a method or property of the interface, or its signature differs | Implement every member with an identical name, parameters, and return type |
| Cannot declare an instance | The FB is `ABSTRACT` | Declare an instance of a concrete derived FB instead |
| Runtime exception when calling through an interface | The interface variable is `0` | Initialize it, check `<> 0` before use, and validate in `FB_init` |
| `__QUERYINTERFACE` always returns FALSE | The object does not implement the target interface, or the interfaces do not derive from `__System.IQueryInterface` | Check the `IMPLEMENTS` list and the interface base |
| `FB_init` parameters rejected | The signature differs from what the compiler expects, or the base inputs are missing in a derived `FB_init` | Keep `bInitRetains` and `bInCopyCode` first, and re-declare the base inputs in a derived `FB_init` |
| Property value not visible online | Properties are not monitored by default | Add a monitoring attribute, or expose a helper variable |
| Unexpected state after a download | Initialization order or `FB_init` assumptions | Keep `FB_init` free of dependencies on other instances |
| A variable resets on every method call | It was declared in a method's `VAR` section | Use `VAR_INST`, or move the data to the FB's `VAR` |
| Intermittent data corruption | One instance is called from multiple tasks | Restrict access to a single task, or add synchronization |
| Online change rejected or unexpected | The change altered instance layout | Plan a full download, or limit changes to method bodies |

---

### Best Practices

- Start with **plain FBs**, then introduce interfaces where multiple implementations or testing demand it.
- **Program to an interface.** Pass `I_Drive` instead of `FB_VfdDrive` to consumers.
- Keep inheritance hierarchies shallow, typically no more than two or three levels.
- Use `PROTECTED` hooks for variation points and `PRIVATE` for implementation details. Mark extension-closed classes `FINAL`.
- Provide a **cyclic entry point** (a `Cyclic()` method or the FB body) with a clear contract about who calls it and how often.
- Validate dependencies in `FB_init` or on first use, and fail safely when a reference is missing.
- Prefer **static instances** over dynamic allocation in cyclic control code.
- Keep property Get accessors **cheap and free of side effects**.
- Follow a **naming convention** consistently, for example `FB_` for function blocks, `I_` for interfaces, `E_` for enumerations, `ST_` for structures, verbs for methods, and nouns for properties.
- Document each interface's **contract**: preconditions, units, return values, and whether a call may block.
- Separate **device-specific code** (I/O mapping, vendor libraries) from logic, so the logic ports and tests without hardware.
- Define an **update and online-change policy** for projects that use inheritance and interface references.
- Do not use OOP features for safety-rated logic unless the safety platform and its certification allow it. Follow the safety manual of your runtime.

---

### Comparison with Procedural IEC 61131-3

| Aspect | Procedural (FBs and functions only) | Object-oriented |
| --- | --- | --- |
| Code reuse | Copying, libraries of functions and FBs | Inheritance, interfaces, composition |
| Variation between devices | `CASE` statements and flags | Polymorphism through interfaces |
| Encapsulation | Limited, since outputs and inputs are public | Access modifiers and properties |
| Hardware independence | Hard, because logic references I/O directly | Interfaces and adapters isolate hardware |
| Testability | Often needs real or simulated I/O | Mocks through dependency injection |
| Learning curve | Low | Higher, and requires design discipline |
| Risk | Duplication and sprawl | Over-abstraction, deep hierarchies |
| Tool and runtime support | Universal across IEC 61131-3 platforms | Third-edition-capable platforms only |

---

**Conclusion**

TwinCAT 3 and CODESYS bring mainstream object-oriented concepts to IEC 61131-3 through methods, properties, inheritance, interfaces, and initialization hooks. Used with discipline, they let teams define stable contracts (interfaces), share behavior through small abstract bases, swap hardware for simulation, and test logic automatically. The main costs are a steeper learning curve, extra design effort, and careful attention to real-time behavior, memory use, online changes, and runtime differences between platforms. Start from simple function blocks, and introduce interfaces and inheritance where they remove real duplication or enable testing.

**Next Steps**

- Refactor one repetitive `CASE`-based device-handling block into an interface with two implementations.
- Add a mock implementation and a unit-test project for an existing FB that currently depends on I/O.
- Build an abstract equipment-module base FB (initialization, fault handling, status reporting) and derive two devices from it.
- Document the online-change and download policy for projects that use inheritance and interface references.
- Compare the same example in a TwinCAT project and in a CODESYS project, and note the syntax, attribute, and runtime differences you encounter.

**Related Topics**

- IEC 61131-3 Third Edition Language Extensions
- Function Block Design and Instance Management
- Interfaces and Dependency Injection for PLC Code
- Design Patterns for Machine Control (State, Strategy, Template Method)
- Unit Testing PLC Code (TcUnit and CODESYS Test Manager)
- Hardware Abstraction Layers in PLC Projects
- Dynamic Memory and Pointers in Real-Time PLC Runtimes
- Online Change and Version Management in TwinCAT and CODESYS
- ADS Method Calls and Remote Procedure Access
- Library Design and Packaging in TwinCAT and CODESYS
- Structured Text Coding Standards and Naming Conventions