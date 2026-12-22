## Encapsulation and Abstraction


### Overview

**Encapsulation** bundles data (state) and the logic that operates on it into one unit, and exposes only a deliberately narrow, well-defined interface. Everything else stays private. **Abstraction** hides *how* something is done behind a simplified model of *what* it does, so callers reason about intent ("open the valve") rather than mechanism ("energize output `%Q4.2`, wait for limit switch `%I8.1`, raise an alarm after 5 s").

In PLC programming, the two principles work together:

| Aspect | Encapsulation | Abstraction |
| --- | --- | --- |
| Core question | "Who is allowed to touch this data and logic?" | "What does the caller need to know?" |
| Mechanism | Function blocks, instance data, private variables, access specifiers, Add-On Instructions | Interfaces, UDTs/structures, layered architecture, hardware abstraction, equipment/control modules |
| Protects against | Unintended side effects, double writes, hidden dependencies | Complexity, vendor/hardware lock-in, duplicated logic |
| Main benefit | Reliability and local reasoning | Reusability and scalability |

### Why These Principles Matter in PLC Programs

Traditional ladder programs often grow into large collections of global tags, where any rung can write any bit. Typical consequences:

- **Multiple writers** to the same output or flag, causing intermittent, scan-order-dependent faults.
- **Copy-paste logic** for every motor, valve, or pump, so one bug fix must be applied dozens of times.
- **Hardware coupling**: logic references physical addresses directly, so replacing an I/O card or changing wiring forces edits throughout the program.
- **Hard commissioning and troubleshooting**, because no unit has a clear boundary or a documented contract.

Encapsulation and abstraction address these by giving each device or function a single owner, one place where its logic lives, and a small contract for interacting with it.

### Encapsulation

#### Function Block Instance Data as Private State

A **function block (FB)** is the primary encapsulation unit defined by IEC 61131-3. Each instance owns its own memory, which persists between scan cycles. A **function (FUNCTION)** has no persistent memory, so it cannot hold state on its own.

IEC 61131-3 defines the FB interface through variable sections:

| Section | Direction | Passing semantics | Encapsulation role |
| --- | --- | --- | --- |
| `VAR_INPUT` | Caller → FB | By value (copy) | Public command/config contract |
| `VAR_OUTPUT` | FB → Caller | By value (copy) | Public status contract |
| `VAR_IN_OUT` | Both | By reference | Shared structure; weakens isolation, use sparingly |
| `VAR` (Siemens: `Static`) | Internal | Retained per instance | Private state |
| `VAR_TEMP` | Internal | Recreated each call | Private scratch values |

Per the standard, plain `VAR` members are local to the FB. Some platforms still let you reach instance data through diagnostic tools, HMI symbol access, or the instance data block, so in practice encapsulation relies partly on tool configuration and team convention. Behavior varies by vendor and version.

#### Example: Encapsulated Motor Controller

The enumeration defines a private state vocabulary:

```iecst
TYPE E_MotorState :
(
    Stopped  := 0,
    Starting := 1,
    Running  := 2,
    Faulted  := 3
);
END_TYPE
```

The function block hides its state machine, timers, and edge detection. The caller sees only commands, feedback, and status:

```iecst
FUNCTION_BLOCK FB_Motor
VAR_INPUT
    bStart        : BOOL;   // Start request
    bStop         : BOOL;   // Stop request (TRUE = stop)
    bReset        : BOOL;   // Fault reset (rising edge used)
    bRunFeedback  : BOOL;   // Contactor auxiliary contact
    bOverloadOK   : BOOL;   // TRUE = thermal overload healthy
END_VAR
VAR_OUTPUT
    bRunCmd       : BOOL;   // Command to contactor coil
    bFault        : BOOL;   // Latched fault indication
    eState        : E_MotorState;
END_VAR
VAR
    fbStartTimer     : TON;
    fbResetTrig      : R_TRIG;
    tFeedbackTimeout : TIME := T#3S;
END_VAR

// ---- Private logic ----
fbResetTrig(CLK := bReset);
fbStartTimer(IN := (eState = E_MotorState.Starting), PT := tFeedbackTimeout);

CASE eState OF

    E_MotorState.Stopped:
        bRunCmd := FALSE;
        IF bStart AND NOT bStop AND bOverloadOK THEN
            eState := E_MotorState.Starting;
        END_IF

    E_MotorState.Starting:
        bRunCmd := TRUE;
        IF bStop THEN
            eState := E_MotorState.Stopped;
        ELSIF NOT bOverloadOK THEN
            eState := E_MotorState.Faulted;
        ELSIF bRunFeedback THEN
            eState := E_MotorState.Running;
        ELSIF fbStartTimer.Q THEN          // No feedback within timeout
            eState := E_MotorState.Faulted;
        END_IF

    E_MotorState.Running:
        bRunCmd := TRUE;
        IF bStop THEN
            eState := E_MotorState.Stopped;
        ELSIF NOT bOverloadOK OR NOT bRunFeedback THEN
            eState := E_MotorState.Faulted;
        END_IF

    E_MotorState.Faulted:
        bRunCmd := FALSE;
        IF fbResetTrig.Q AND bOverloadOK THEN
            eState := E_MotorState.Stopped;
        END_IF

END_CASE

bFault := (eState = E_MotorState.Faulted);
```

Usage in a calling program creates independent instances, each with its own private state:

```iecst
PROGRAM PRG_Conveyors
VAR
    fbConvA : FB_Motor;
    fbConvB : FB_Motor;
END_VAR

fbConvA(bStart := HMI_ConvA_Start, bStop := HMI_ConvA_Stop, bReset := HMI_Reset,
        bRunFeedback := Map_ConvA_Aux, bOverloadOK := Map_ConvA_OL_OK);

fbConvB(bStart := fbConvA.eState = E_MotorState.Running, bStop := HMI_ConvB_Stop,
        bReset := HMI_Reset, bRunFeedback := Map_ConvB_Aux, bOverloadOK := Map_ConvB_OL_OK);

Map_ConvA_Contactor := fbConvA.bRunCmd;
Map_ConvB_Contactor := fbConvB.bRunCmd;
```

**Output** (illustrative scan-by-scan trace for one instance, assuming feedback arrives on the third scan after start):

| Scan | bStart | bRunFeedback | eState (end of scan) | bRunCmd | bFault |
| --- | --- | --- | --- | --- | --- |
| 1 | FALSE | FALSE | Stopped | FALSE | FALSE |
| 2 | TRUE | FALSE | Starting | FALSE* | FALSE |
| 3 | TRUE | FALSE | Starting | TRUE | FALSE |
| 4 | TRUE | TRUE | Running | TRUE | FALSE |

*`bRunCmd` is written inside the `Stopped` branch on the scan where the transition occurs, so it is still FALSE at the end of that scan and becomes TRUE once the `Starting` branch executes on the next scan.

#### Access Specifiers (IEC 61131-3 Edition 3 Object-Oriented Features)

Edition 3 of the standard, and platforms such as CODESYS-based systems that implement its object-oriented extensions, add methods, properties, and access specifiers to FBs:

| Specifier | Visible to |
| --- | --- |
| `PUBLIC` | Any caller |
| `PROTECTED` | The FB and its derived (extending) FBs |
| `PRIVATE` | The declaring FB only |
| `INTERNAL` | Code within the same namespace/library |

Support and exact syntax vary by vendor, so consult your platform's documentation. A common pattern is a public method for the allowed operation, with the validation and mutation logic in a private method:

```iecst
// Conceptual textual representation (layout of methods varies by IDE)
FUNCTION_BLOCK FB_Pump
VAR
    nRunHours : UDINT;     // private state
END_VAR

METHOD PUBLIC Start : BOOL
    // Validates permissives, then calls the private actuator routine
    IF CheckPermissives() THEN
        EnergizeContactor();
        Start := TRUE;
    END_IF
END_METHOD

METHOD PRIVATE CheckPermissives : BOOL
    // Not reachable from outside the FB
END_METHOD

METHOD PRIVATE EnergizeContactor
    // Not reachable from outside the FB
END_METHOD

PROPERTY PUBLIC RunHours : UDINT   // Read-only property exposing private state
```

#### Vendor Mechanisms for Encapsulation

| Platform | Encapsulation unit | Private data | Notes (behavior may vary by version) |
| --- | --- | --- | --- |
| IEC 61131-3 / CODESYS-style | FUNCTION_BLOCK, methods, properties | `VAR`, `PRIVATE` members | Interfaces and inheritance available where the OO extensions are supported |
| Siemens TIA Portal | FB with instance DB, multi-instance | `Static`, `Temp` sections | Multi-instance FBs nest child instance data inside the parent's instance DB; know-how protection can hide block code |
| Rockwell Studio 5000 Logix | Add-On Instruction (AOI) | Local tags | Parameters have usage (Input, Output, InOut) plus `Required` and `Visible` flags; source protection can restrict viewing logic |

#### Encapsulation Anti-Patterns

- **Reaching into internals**: an external routine writes directly to an FB's state variable (for example forcing `eState := Running`), bypassing validation.
- **Multiple writers**: two programs assign the same output bit; the last writer in scan order wins and the behavior depends on execution order.
- **Overusing `VAR_IN_OUT` or global structures**: a by-reference shared structure that many blocks modify negates the ownership principle.
- **Conditional FB calls**: if an FB instance is not called on a scan, its timers and outputs do not update (platform-dependent), which can leave stale state. Call FBs unconditionally and gate behavior through inputs such as an enable flag.

### Abstraction

#### Levels of Abstraction

Well-structured PLC software layers abstraction from hardware upward:

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 380" width="640" height="380" role="img">
<title>Layered Abstraction Architecture (svg_diagram)</title>
<rect x="0" y="0" width="640" height="380" fill="#ffffff" />
<text x="320" y="24" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Layered Abstraction Architecture (svg_diagram)</text>
<rect x="60" y="45" width="520" height="55" rx="6" fill="#dbeafe" stroke="#1e3a8a" />
<text x="320" y="68" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Layer 4: Process / Sequence Control</text>
<text x="320" y="88" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">"Fill tank to 80%, then heat to 60 C"</text>
<rect x="60" y="115" width="520" height="55" rx="6" fill="#dcfce7" stroke="#166534" />
<text x="320" y="138" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Layer 3: Unit / Equipment Module</text>
<text x="320" y="158" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Tank, Mixer, Conveyor Line (coordinates devices)</text>
<rect x="60" y="185" width="520" height="55" rx="6" fill="#fef9c3" stroke="#854d0e" />
<text x="320" y="208" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Layer 2: Device / Control Module</text>
<text x="320" y="228" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">FB_Motor, FB_Valve, FB_PID (encapsulated logic)</text>
<rect x="60" y="255" width="520" height="55" rx="6" fill="#fee2e2" stroke="#991b1b" />
<text x="320" y="278" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Layer 1: Hardware Abstraction (I/O Mapping)</text>
<text x="320" y="298" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Physical addresses to logical signals, scaling, simulation</text>
<rect x="60" y="325" width="520" height="40" rx="6" fill="#e5e7eb" stroke="#374151" />
<text x="320" y="350" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Physical I/O, Field Devices, Fieldbus</text>
<line x1="30" y1="330" x2="30" y2="60" stroke="#374151" stroke-width="2" />
<polygon points="30,52 24,66 36,66" fill="#374151" />
<text x="14" y="200" font-family="Arial, sans-serif" font-size="11" fill="#374151" transform="rotate(-90 14 200)" text-anchor="middle">Increasing abstraction</text>
</svg>

This arrangement mirrors the physical model in the ISA-88 batch control standard (Process Cell, Unit, Equipment Module, Control Module), which is widely used as a vocabulary for structuring PLC code even outside batch processes.

#### Hardware Abstraction

A **hardware abstraction layer** isolates every physical address in one place. Application logic references logical signals only.

```iecst
PROGRAM PRG_IO_Map
VAR_EXTERNAL
    // Physical process image (names defined by hardware configuration)
    Rack1_DI_00 : BOOL;
    Rack1_DI_01 : BOOL;
    Rack1_AI_00 : INT;       // Raw 0..27648 counts (example scaling)
    Rack1_DQ_00 : BOOL;
END_VAR
VAR_EXTERNAL
    // Logical signals used by application code
    Map_TankHighLevel   : BOOL;
    Map_Pump1_Aux       : BOOL;
    Map_TankTemp_degC   : REAL;
    Map_Pump1_Contactor : BOOL;
END_VAR

// Inputs
Map_TankHighLevel := Rack1_DI_00;
Map_Pump1_Aux     := Rack1_DI_01;
Map_TankTemp_degC := INT_TO_REAL(Rack1_AI_00) * 100.0 / 27648.0;  // Engineering units

// Outputs
Rack1_DQ_00 := Map_Pump1_Contactor;
```

Benefits:

- Replacing a card or rewiring requires editing one program.
- A simulation mode can substitute simulated values for the mapped inputs without touching application code.
- Engineering-unit scaling is performed once and consistently.

The scaling expression above, using example counts, follows a linear relationship:

$$y = y_{min} + \frac{x - x_{min}}{x_{max} - x_{min}} \left(y_{max} - y_{min}\right)$$

where $x$ is the raw count and $y$ is the engineering value. Actual raw ranges depend on the analog module and its configuration.

#### Data Abstraction with User-Defined Types

A **user-defined type (UDT/STRUCT)** groups related signals into a single named concept and standardizes the interface across all devices of a kind.

```iecst
TYPE ST_ValveCmd :
STRUCT
    bOpenReq  : BOOL;
    bCloseReq : BOOL;
    bAuto     : BOOL;
END_STRUCT
END_TYPE

TYPE ST_ValveSts :
STRUCT
    bOpen    : BOOL;
    bClosed  : BOOL;
    bFault   : BOOL;
    bMoving  : BOOL;
END_STRUCT
END_TYPE
```

A caller passes one command structure and reads one status structure instead of wiring a dozen individual tags.

#### Interface Abstraction and Polymorphism

Where the platform supports IEC 61131-3 Edition 3 object-oriented features (for example CODESYS-based runtimes), an **INTERFACE** declares *what* an object can do without specifying *how*. Different FBs implement the same interface, so calling code is independent of the concrete device.

```iecst
// Interface: a contract only (no implementation)
INTERFACE I_Valve
    METHOD Open  : BOOL END_METHOD
    METHOD Close : BOOL END_METHOD
    PROPERTY IsOpen : BOOL
END_INTERFACE

// Implementation 1: simple solenoid valve (spring return)
FUNCTION_BLOCK FB_SolenoidValve IMPLEMENTS I_Valve
VAR_OUTPUT
    bSolenoid : BOOL;
END_VAR
// Open: bSolenoid := TRUE;  Close: bSolenoid := FALSE;

// Implementation 2: motorized valve with two limit switches
FUNCTION_BLOCK FB_MotorizedValve IMPLEMENTS I_Valve
VAR_OUTPUT
    bDriveOpen  : BOOL;
    bDriveClose : BOOL;
END_VAR
VAR_INPUT
    bLimitOpen  : BOOL;
    bLimitClosed: BOOL;
END_VAR
// Open: drive toward open limit; Close: drive toward closed limit

// Consumer depends only on the interface
FUNCTION_BLOCK FB_Tank
VAR_INPUT
    iInletValve : I_Valve;   // Any valve type can be assigned
END_VAR
// Logic calls iInletValve.Open() / iInletValve.Close() with no knowledge of valve type
```

The textual layout above is conceptual; in many IDEs each method and property is a separate object beneath its FB or interface, and exact syntax varies by vendor. Interface references must be assigned (for example during initialization) before they are called, otherwise a null-reference runtime error can occur.

For platforms without interfaces, such as classic Logix AOIs or basic Siemens FBs, the same effect is approximated by **standardizing the parameter set** (identical `Cmd`/`Sts` UDTs) across device variants, so that replacing one device FB with another does not change the caller.

```mermaid
classDiagram
    class I_Valve {
        \<\<interface\>\>
        +Open() BOOL
        +Close() BOOL
        +IsOpen BOOL
    }
    class FB_SolenoidValve {
        -bSolenoid BOOL
        +Open() BOOL
        +Close() BOOL
    }
    class FB_MotorizedValve {
        -eMoveState E_MoveState
        -fbTravelTimer TON
        +Open() BOOL
        +Close() BOOL
    }
    class FB_Tank {
        +iInletValve I_Valve
        -nLevelState INT
    }
    I_Valve <|.. FB_SolenoidValve
    I_Valve <|.. FB_MotorizedValve
    FB_Tank --> I_Valve : uses
```

```mermaid
sequenceDiagram
    participant P as PRG_Main
    participant T as FB_Tank
    participant V as I_Valve (interface)
    participant M as FB_MotorizedValve
    P->>T: Execute each scan (inputs: level, start)
    T->>V: Open()
    V->>M: Dispatch to implementation
    M->>M: Private: drive output, start travel timer
    M-->>T: IsOpen = FALSE (moving)
    Note over T,M: Tank logic never references limit switches or drive outputs
```

#### Abstraction Through Equipment Modules

An equipment module coordinates several devices into one capability and presents a simple command set:

```iecst
FUNCTION_BLOCK FB_FillModule
VAR_INPUT
    bStartFill    : BOOL;
    rTargetLevel  : REAL;     // % of tank
    rActualLevel  : REAL;
    bAbort        : BOOL;
END_VAR
VAR_OUTPUT
    bFilling      : BOOL;
    bDone         : BOOL;
    bFault        : BOOL;
END_VAR
VAR
    fbInletValve  : FB_MotorizedValve;
    fbTransferPump: FB_Motor;
    eStep         : INT;
END_VAR
// Internal sequencing: open valve, start pump, monitor level, stop and close
// Callers only issue "StartFill(target)" and read "Done" or "Fault"
```

The sequence layer can now say "fill to 80%" without knowing the number of valves, pumps, or interlocks involved.

### Interaction Between the Two Principles

Encapsulation draws the boundary; abstraction decides what to put on the boundary. A well-designed FB has:

1. **A narrow public interface**, which is abstraction (express intent, not mechanism).
2. **Private implementation**, which is encapsulation (callers cannot depend on internals).

The following flowchart shows how a command crosses the layers while each layer keeps its own internals private:

```mermaid
flowchart TD
    A[Sequence: Fill to 80 percent] --> B[Equipment Module: FB_FillModule]
    B --> C[Device: FB_MotorizedValve Open]
    B --> D[Device: FB_Motor Start]
    C --> E[I/O Mapping: Drive output logical signal]
    D --> F[I/O Mapping: Contactor logical signal]
    E --> G[Physical output module]
    F --> G
    C -. private state machine .-> C
    D -. private state machine .-> D
```

### Design Guidelines

**Interface design**

- Keep the public interface minimal. As a heuristic [Inference], if a device FB needs far more than roughly a dozen public parameters, consider grouping them into UDTs or splitting responsibilities.
- Prefer commands and status over exposing internal variables.
- Use consistent naming and ordering across all FBs of the same type.
- Use enumerations (not magic numbers) for states and modes.

**Ownership**

- Every output and state variable has exactly one writer, the FB that owns it.
- Route all external requests (HMI, sequences) through the FB's inputs or methods.

**Layering**

- Only the mapping layer touches physical addresses.
- Higher layers call lower layers; avoid upward or sideways dependencies.

**Documentation**

- Document each FB's contract: inputs, outputs, preconditions, behavior on fault, and scan-cycle assumptions (such as "must be called every scan").

**Versioning**

- Treat the public interface as a stable contract. Changing it affects every caller, so extend carefully (for example by adding optional parameters) and maintain library version numbers.

### Testing and Maintenance Implications

- **Unit testing**: an encapsulated FB can be exercised in isolation with scripted inputs against expected outputs (for example, drive `bStart` and `bRunFeedback` and assert `eState`).
- **Simulation**: because hardware is abstracted, simulated I/O can replace the mapping layer without touching application code.
- **Change impact**: a bug fix in `FB_Motor` propagates to every instance when the library is updated, subject to the platform's library or AOI update workflow.
- **Memory footprint**: each instance consumes its own memory, so total instance memory scales with the number of instances: $M_{total} = \sum_{i=1}^{N} M_i$. Verify the actual footprint against your controller's memory specifications.

### Common Pitfalls

| Pitfall | Symptom | Remedy |
| --- | --- | --- |
| Leaky abstraction | Callers must know device internals (limit switch behavior) to use it correctly | Move that knowledge into the FB and expose a status |
| Over-abstraction | Many layers for trivial logic, slower troubleshooting | Abstract where variation or reuse exists |
| Boolean parameter explosion | Dozens of mode flags on one FB | Replace with an enumeration or a configuration UDT |
| Hidden timing assumptions | FB works only if called every scan, undocumented | State call requirements in the contract |
| Shared mutable globals | Order-dependent behavior | Pass data through interfaces; one owner per variable |
| Unprotected internals | Technicians force internal bits during troubleshooting | Use access restrictions and protection features where available |

### Exercises

1. Convert a ladder rung set that starts a pump with scattered global bits into an `FB_Pump` with `VAR_INPUT`, `VAR_OUTPUT`, and private state. List which former globals become inputs, outputs, or private variables.
2. Design an `I_Actuator` interface (or a standardized `Cmd`/`Sts` UDT pair for platforms without interfaces) that works for both a motor and a valve. Identify which operations are common and which are not.
3. Create an I/O mapping program for a machine with eight digital inputs and two analog inputs, including scaling of the analog values to engineering units.

**Key Points**

- Encapsulation combines state and logic in an FB/AOI and restricts access to a defined interface; abstraction hides implementation details behind simplified models.
- FB instance data gives each device its own private, retained state; functions cannot hold state.
- Single-writer ownership of outputs and state prevents scan-order-dependent bugs.
- A hardware abstraction layer isolates physical addresses in one location and enables simulation and hardware replacement.
- UDTs standardize interfaces; interfaces (where supported) enable polymorphic, hardware-independent calling code.
- Layer the design (I/O mapping, device, equipment module, sequence) and keep dependencies pointing downward.
- Vendor mechanisms (access specifiers, AOI local tags, know-how protection, instance DBs) differ; verify behavior in your platform's documentation.

**Conclusion**

Encapsulation and abstraction turn a PLC program from a flat collection of addresses and rungs into a set of self-contained, reusable, testable units with clear contracts. The practical result is fewer unintended interactions, faster commissioning, easier hardware changes, and logic that can be read at the level of intent rather than wiring detail.

**Related Topics**

- Function Blocks vs Functions: state, instantiation, and call semantics
- Multi-instance (nested) function blocks and instance data
- User-Defined Types and data structure design
- IEC 61131-3 Edition 3 object-oriented extensions: inheritance, interfaces, methods, properties
- Add-On Instructions (Rockwell) and library management (Siemens, CODESYS)
- ISA-88 physical model and equipment/control module design
- Hardware abstraction layers and I/O mapping strategies
- Unit testing and simulation of PLC function blocks
- Library versioning and change management
- Cohesion and coupling in control software