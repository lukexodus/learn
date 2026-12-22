## Third Edition Features and Object Orientation


### Purpose and Scope

The third edition of IEC 61131-3, published in 2013, was the largest functional extension of the standard since the second edition. It is described as a compatible extension of the second edition, with the main additions being new data types and conversion functions, references, namespaces, and the object-oriented features of classes and function blocks. [afnor](https://www.boutique.afnor.org/en-gb/standard/iec-6113132013/programmable-controllers-part-3-programming-languages/xs125233/245595)

Two terms need a definition before going further:

- A **Function Block (FB)** is a Program Organization Unit (POU) that bundles inputs, outputs, and internal state. Each declared **instance** keeps its own data between calls.
- **Object orientation (OO)** is a design approach that groups data and the operations on that data into **objects**, and lets code work with objects through shared **interfaces** and **inheritance** instead of through copy-and-modify.

This reference covers:

- The full set of third-edition additions, with practical impact for each
- Object-oriented features: classes, methods, interfaces, inheritance, polymorphism, and access control
- References, namespaces, and the new data types and conversions
- Worked examples in Structured Text
- Design patterns, trade-offs, and when OO is and is not appropriate
- Vendor support, portability, and compliance considerations
- Pitfalls and a checklist

### Edition Context

| Edition | Year | Relevance |
| --- | --- | --- |
| Second | 2003 | Baseline for the function block and POU model used by most legacy code |
| **Third** | 2013 | Added OO features, references, namespaces, new data types, and conversion functions. Instruction List was deprecated. |
| Fourth | 2025 | Current edition. It adds UTF-8 string support, and an annex lists features added, removed, or deprecated relative to the 2013 edition. [iteh](https://standards.iteh.ai/catalog/standards/iec/6f671165-562c-4943-bdc7-92b9acf0c495/iec-61131-3-2025) |

The third edition's table of contents shows the new structure: separate sections for classes, interfaces, object-oriented features for function blocks, and namespaces. The 2013 edition has since been replaced by the 2025 edition. Many installed systems and tools still follow the third edition or a subset of it, so third-edition knowledge remains practically necessary. Always check which edition and which parts a specific product claims. [iteh](https://standards.iteh.ai/catalog/standards/iec/d44024f3-d345-4126-a5f8-21442d41d3bc/iec-61131-3-2013)[afnor](https://www.boutique.afnor.org/en-gb/standard/iec-6113132013/programmable-controllers-part-3-programming-languages/xs125233/245595)

### Third Edition Feature Inventory

| Area | Feature | Practical value |
| --- | --- | --- |
| Object orientation | Classes, methods, interfaces, inheritance, polymorphism, access specifiers, `THIS` and `SUPER` | Reusable, substitutable device and algorithm components |
| Object orientation for FBs | Function blocks can have methods, extend other function blocks, and implement interfaces | Existing FB-based code can adopt OO gradually |
| References | `REF_TO` types, `REF()` operator, dereference `^`, and `NULL` | Indirect access without vendor-specific pointers |
| Namespaces | `NAMESPACE`, `END_NAMESPACE`, and `USING` | Name-collision avoidance in large libraries |
| Data types | Character types and long time and date types | Text processing and high-resolution timing |
| Conversions | Redefined explicit conversion functions with specified behavior | More predictable cross-type arithmetic |
| Typed standard blocks | Type-specific timers and counters | Use of wider counters and long time presets |
| Arrays | Variable-length arrays for `VAR_IN_OUT` parameters and richer initialization | Generic array-handling functions |
| Statements | `CONTINUE` in loops and the `=>` output assignment in calls | Cleaner loop control and output capture |
| Comments | Additional comment forms | Convenience and readability |
| Variables | `VAR_INST` in methods, access specifiers on variable sections | Per-instance method state and encapsulation |
| Language set | Instruction List deprecated | Move away from low-level text |

[Unverified] Exact keyword names, syntax details, and the complete list of typed block names should be checked in the standard text and in each tool's compliance statement, since these are the areas where tools differ most.

### Object Orientation Fundamentals

#### Mapping OO Terms to IEC 61131-3

| OO term | IEC 61131-3 meaning |
| --- | --- |
| Class | A POU that defines data and methods, with no cyclic body of its own |
| Object | An instance of a class or function block, declared like any other variable |
| Method | A POU-like routine owned by a class or function block, with its own parameters, local variables, and optional return value |
| Interface | A named set of method prototypes with no implementation and no data |
| Inheritance | A class or FB extends one base, gaining its data and methods (`EXTENDS`) |
| Implementation | A class or FB promises to provide every method of an interface (`IMPLEMENTS`) |
| Polymorphism | Calling a method through an interface or base type, with the actual instance deciding which code runs |
| Encapsulation | Hiding data behind access specifiers and methods |
| Overriding | A derived type replaces the base implementation of a method (`OVERRIDE`) |

#### Class Versus Function Block

| Aspect | Class | Function block |
| --- | --- | --- |
| Cyclic body | None. Behavior lives in methods | Yes, a body that runs when the instance is called |
| Methods | Yes | Yes, in the third edition |
| Inheritance | `EXTENDS` another class | `EXTENDS` another function block |
| Interfaces | `IMPLEMENTS` | `IMPLEMENTS` |
| Instance declaration | Declared as a variable of the class type | Declared as a variable of the FB type |
| Typical use | Pure behavior and data holders called on demand | Components that need a per-scan body (timers, state machines, drivers) |

Neither classes nor FBs are created dynamically in the standard. Instances are declared statically, which suits the fixed memory model of PLCs. [Unverified] Some tools add dynamic allocation as an extension, with vendor-specific syntax and restrictions.

#### Methods Versus Actions Versus Functions

| Item | Parameters | Return value | Access to instance data | Retains local data |
| --- | --- | --- | --- | --- |
| Function | Yes | Yes | No instance data | No |
| Action (older FB feature) | No | No | Yes, shares the FB's variables | Uses the FB's variables |
| **Method** | **Yes, own inputs, outputs, in-outs** | **Optional** | **Yes** | Locals are temporary, while `VAR_INST` variables persist per instance |

A method gives a function-like call with arguments and a result, but with direct access to its instance's internal data. This combination makes methods the natural way to expose operations such as `Open`, `Start`, or `Reset`.

#### Access Specifiers

| Specifier | Visibility |
| --- | --- |
| `PUBLIC` | Callable or accessible from anywhere |
| `PRIVATE` | Only within the declaring class or function block |
| `PROTECTED` | Within the declaring type and types derived from it |
| `INTERNAL` | Within the same namespace |

Access specifiers apply to methods and to variable sections, which is how data is hidden. Keep data `PRIVATE` or `PROTECTED` and expose it through methods, so internal representations can change without changing callers.

#### Modifiers

| Modifier | Effect |
| --- | --- |
| `ABSTRACT` | The type or method has no complete implementation and cannot be instantiated or called directly. Derived types must supply the implementation |
| `FINAL` | The type cannot be extended, or the method cannot be overridden |
| `OVERRIDE` | The method replaces an inherited method with the same signature |

#### Keywords `THIS` and `SUPER`

- `THIS` refers to the current instance. It is useful when a name is shadowed or when the instance must be passed to another routine.
- `SUPER` refers to the base type, so an overriding method can call the inherited version before or after adding its own behavior.

[Unverified] Dereference syntax around these keywords differs between tools. For example, some environments write them with a trailing caret. Check the tool's documentation.

### Class Relationships

```mermaid
classDiagram
    class IValve {
        \<\<interface\>\>
        +Open() BOOL
        +Close() BOOL
    }
    class Device {
        \<\<abstract\>\>
        #Enabled BOOL
        +Enable()
        +Start() BOOL
    }
    class SolenoidValve {
        +Coil BOOL
        +Open() BOOL
        +Close() BOOL
    }
    class MotorizedValve {
        +Motor_Fwd BOOL
        +Motor_Rev BOOL
        +Open() BOOL
        +Close() BOOL
    }
    class Pump {
        -Running BOOL
        +Start() BOOL
    }
    IValve <|.. SolenoidValve : implements
    IValve <|.. MotorizedValve : implements
    Device <|-- Pump : extends
```

The diagram shows two independent relationships. `SolenoidValve` and `MotorizedValve` are unrelated implementations that share an interface, while `Pump` inherits data and behavior from the abstract `Device`.

### Polymorphic Call Through an Interface

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 370" width="640" height="370" font-family="Arial, Helvetica, sans-serif" font-size="13">
<rect x="0" y="0" width="640" height="370" fill="#ffffff" />
<text x="20" y="28" font-size="16" font-weight="bold" fill="#222">Interface-Based Polymorphism (svg_diagram)</text>
<rect x="210" y="50" width="220" height="55" fill="#e8f0fe" stroke="#222" stroke-width="2" />
<text x="320" y="73" text-anchor="middle" font-weight="bold" fill="#222">Controller program</text>
<text x="320" y="92" text-anchor="middle" fill="#222">Valves[i].Open()</text>
<line x1="320" y1="105" x2="320" y2="150" stroke="#222" stroke-width="2" marker-end="url(#arrcall)" />
<text x="332" y="132" fill="#222">calls through the interface</text>
<rect x="210" y="155" width="220" height="75" fill="#fff4d6" stroke="#222" stroke-width="2" />
<text x="320" y="178" text-anchor="middle" fill="#222">&lt;&lt;interface&gt;&gt;</text>
<text x="320" y="198" text-anchor="middle" font-weight="bold" fill="#222">IValve</text>
<text x="320" y="218" text-anchor="middle" fill="#222">Open(), Close()</text>
<rect x="50" y="285" width="220" height="60" fill="#e6f4ea" stroke="#222" stroke-width="2" />
<text x="160" y="310" text-anchor="middle" font-weight="bold" fill="#222">SolenoidValve</text>
<text x="160" y="330" text-anchor="middle" fill="#222">sets Coil</text>
<rect x="370" y="285" width="220" height="60" fill="#e6f4ea" stroke="#222" stroke-width="2" />
<text x="480" y="310" text-anchor="middle" font-weight="bold" fill="#222">MotorizedValve</text>
<text x="480" y="330" text-anchor="middle" fill="#222">drives motor to limit</text>
<line x1="160" y1="285" x2="260" y2="230" stroke="#222" stroke-width="2" stroke-dasharray="6,4" marker-end="url(#trimp)" />
<line x1="480" y1="285" x2="380" y2="230" stroke="#222" stroke-width="2" stroke-dasharray="6,4" marker-end="url(#trimp)" />
<text x="110" y="250" fill="#222">implements</text>
<text x="450" y="250" fill="#222">implements</text>
</svg>

The calling program knows only the interface. Adding a third valve type requires no change to the controller, as long as the new function block implements `IValve`.

### Worked Examples

**Example**

#### Example 1: Interface with Two Implementations

Intent: command a set of valves uniformly, whether each one is a simple solenoid or a motor-driven valve with limit switches. Syntax follows the standard's style. Keyword support and exact declaration forms vary between tools, so verify against the target platform.

```iecst
INTERFACE IValve
    METHOD Open : BOOL
    END_METHOD
    METHOD Close : BOOL
    END_METHOD
END_INTERFACE
```

```iecst
FUNCTION_BLOCK SolenoidValve IMPLEMENTS IValve
VAR_OUTPUT
    Coil : BOOL;
END_VAR

METHOD PUBLIC Open : BOOL
    Coil := TRUE;
    Open := TRUE;
END_METHOD

METHOD PUBLIC Close : BOOL
    Coil := FALSE;
    Close := TRUE;
END_METHOD
END_FUNCTION_BLOCK
```

```iecst
FUNCTION_BLOCK MotorizedValve IMPLEMENTS IValve
VAR_INPUT
    LS_Open   : BOOL;
    LS_Closed : BOOL;
END_VAR
VAR_OUTPUT
    Motor_Fwd : BOOL;
    Motor_Rev : BOOL;
END_VAR
VAR
    Target : INT := 0;       // 1 = open, 0 = closed
END_VAR

// Body: runs once per call and drives the motor toward the target
Motor_Fwd := (Target = 1) AND NOT LS_Open;
Motor_Rev := (Target = 0) AND NOT LS_Closed;

METHOD PUBLIC Open : BOOL
    Target := 1;
    Open := TRUE;
END_METHOD

METHOD PUBLIC Close : BOOL
    Target := 0;
    Close := TRUE;
END_METHOD
END_FUNCTION_BLOCK
```

```iecst
PROGRAM ValveManifold
VAR_INPUT
    CmdOpen    : BOOL;
    Sig_LSO    : BOOL;
    Sig_LSC    : BOOL;
END_VAR
VAR
    V1     : SolenoidValve;
    V2     : MotorizedValve;
    Valves : ARRAY[1..2] OF IValve;
    Bound  : BOOL := FALSE;
    i      : INT;
    Ack    : BOOL;
END_VAR

// Bind interface references once
IF NOT Bound THEN
    Valves[1] := V1;
    Valves[2] := V2;
    Bound := TRUE;
END_IF;

// Command every valve through the interface
FOR i := 1 TO 2 DO
    IF CmdOpen THEN
        Ack := Valves[i].Open();
    ELSE
        Ack := Valves[i].Close();
    END_IF;
END_FOR;

// Function block bodies must still be called every scan
V1();
V2(LS_Open := Sig_LSO, LS_Closed := Sig_LSC);
END_PROGRAM
```

**Output**

| `CmdOpen` | `Sig_LSO` | `Sig_LSC` | `V1.Coil` | `V2.Motor_Fwd` | `V2.Motor_Rev` |
| --- | --- | --- | --- | --- | --- |
| TRUE | FALSE | TRUE | TRUE | TRUE | FALSE |
| TRUE | TRUE | FALSE | TRUE | FALSE | FALSE |
| FALSE | TRUE | FALSE | FALSE | FALSE | TRUE |
| FALSE | FALSE | TRUE | FALSE | FALSE | FALSE |

Key observations:

- `Valves[i].Open()` runs different code depending on which instance the array element refers to.
- Setting the target in a method has no physical effect until the instance body runs, which is why `V2` must be called every scan.
- An interface-typed variable holds a reference to an instance, not a copy. One tool's documentation states that variables of an interface type are always treated as references. [abb](https://en.help.plc.abb.com/_cds_obj_interface.html)

#### Example 2: Abstract Base Class with Overriding

Intent: define a common contract and shared data for devices, with each concrete device supplying its own start behavior.

```iecst
CLASS ABSTRACT Device
VAR PROTECTED
    Enabled : BOOL;
END_VAR

METHOD PUBLIC Enable
    Enabled := TRUE;
END_METHOD

METHOD PUBLIC ABSTRACT Start : BOOL
END_METHOD
END_CLASS

CLASS Pump EXTENDS Device
VAR PRIVATE
    Running : BOOL;
END_VAR

METHOD PUBLIC OVERRIDE Start : BOOL
    IF Enabled THEN
        Running := TRUE;
    END_IF;
    Start := Running;
END_METHOD
END_CLASS
```

```iecst
PROGRAM UsePump
VAR
    P1    : Pump;
    Ok    : BOOL;
END_VAR

Ok := P1.Start();      // FALSE: not enabled yet
P1.Enable();
Ok := P1.Start();      // TRUE: enabled, now running
END_PROGRAM
```

**Output**

| Call sequence | `Enabled` | `Running` | Returned value |
| --- | --- | --- | --- |
| `P1.Start()` before `Enable` | FALSE | FALSE | FALSE |
| `P1.Enable()` | TRUE | FALSE | none |
| `P1.Start()` after `Enable` | TRUE | TRUE | TRUE |

`Enabled` is `PROTECTED`, so `Pump` can read it but outside code cannot. `Running` is `PRIVATE` to `Pump`. A caller sees only the public methods.

#### Example 3: References and Variable-Length Arrays

```iecst
FUNCTION SumArray : REAL
VAR_IN_OUT
    Data : ARRAY[*] OF REAL;       // variable-length array parameter
END_VAR
VAR
    i   : DINT;
    acc : REAL := 0.0;
END_VAR

FOR i := LOWER_BOUND(Data, 1) TO UPPER_BOUND(Data, 1) DO
    acc := acc + Data[i];
END_FOR;
SumArray := acc;
END_FUNCTION
```

```iecst
PROGRAM RefDemo
VAR
    Samples1 : ARRAY[1..4]  OF REAL := [1.0, 2.0, 3.0, 4.0];
    Samples2 : ARRAY[0..2]  OF REAL := [10.0, 20.0, 30.0];
    Total1, Total2 : REAL;
    Level    : REAL;
    pLevel   : REF_TO REAL;
END_VAR

Total1 := SumArray(Data := Samples1);     // 10.0
Total2 := SumArray(Data := Samples2);     // 60.0

pLevel := REF(Level);
IF pLevel <> NULL THEN
    pLevel^ := 12.5;                       // writes Level indirectly
END_IF;
END_PROGRAM
```

**Output**

| Variable | Value |
| --- | --- |
| `Total1` | 10.0 |
| `Total2` | 60.0 |
| `Level` | 12.5 |

One function now handles arrays of any length and index range. The `NULL` check before dereference is the minimum safeguard against a runtime fault on an unassigned reference. Reference syntax and the details of what is allowed (for example, references to local variables or to function block instances) differ between tools.

#### Example 4: Namespaces

```iecst
NAMESPACE Plant
    NAMESPACE Utilities
        FUNCTION Clamp : REAL
        VAR_INPUT
            x  : REAL;
            lo : REAL;
            hi : REAL;
        END_VAR
        Clamp := MAX(lo, MIN(x, hi));
        END_FUNCTION
    END_NAMESPACE
END_NAMESPACE
```

```iecst
PROGRAM UseClamp
USING Plant.Utilities;
VAR
    y1, y2 : REAL;
END_VAR

y1 := Plant.Utilities.Clamp(x := 120.0, lo := 0.0, hi := 100.0);   // qualified call
y2 := Clamp(x := -5.0, lo := 0.0, hi := 100.0);                    // via USING
END_PROGRAM
```

**Output**

| Variable | Value |
| --- | --- |
| `y1` | 100.0 |
| `y2` | 0.0 |

Namespaces let two libraries each define a `Clamp` or a `Timer` without conflict. Where the declaration location of `USING` is allowed, and how namespace elements are exported, depends on the tool.

#### Example 5: Typed Standard Blocks and Long Types

```iecst
PROGRAM TypedBlocks
VAR_INPUT
    Pulse : BOOL;
    Reset : BOOL;
END_VAR
VAR
    BigCount : CTU_DINT;                 // counter with a 32-bit counter value
    Delay    : TON_LTIME;                // on-delay with a long time preset
    Done     : BOOL;
END_VAR

BigCount(CU := Pulse, RESET := Reset, PV := 100000);

Delay(IN := BigCount.Q, PT := LTIME#1s250ms, Q => Done);
END_PROGRAM
```

Notes:

- Type-specific blocks let the counter value and time preset use wider types without a separate library.
- The `=>` form in the call captures an output at the call site.
- Block names, availability of the long types, and the exact preset range vary by tool. [Unverified]

### Execution Semantics of Methods and Instances

| Item | Behavior |
| --- | --- |
| Instance data | Persists between calls, as for any function block instance |
| Method call | Explicit. It runs when called, in the caller's task and context |
| FB body | Runs only when the instance itself is called. A method call does not run the body |
| Method local variables | Temporary and reinitialized at each call |
| `VAR_INST` in a method | Persists per instance, so a method can remember a value between calls |
| Interface call | The actual instance decides which implementation runs. [Unverified] Cost and lookup mechanism are implementation dependent |
| Overridden method | The derived version runs for derived instances. The base version can be reached through `SUPER` |
| Execution context | A method executes in the context of the task that calls it, so two tasks calling methods on the same instance share its data |

The last point is a practical hazard. Instances are not protected against concurrent access from multiple tasks, so share an instance across tasks only with explicit coordination.

### Design Patterns for PLC Code

| Pattern | OO mechanism | PLC application |
| --- | --- | --- |
| **Strategy** | Interface with swappable implementations | Choose between control algorithms, filters, or recipes at run time |
| **Template method** | Abstract base class with `ABSTRACT` steps | A common start-up, run, and shutdown skeleton for devices |
| **Adapter** | A class implementing a standard interface and wrapping a vendor-specific API | Hide vendor or fieldbus details behind `IDrive` or `IValve` |
| **State** | Interface per state, one implementation per state | Replace large `CASE` state machines with state objects |
| **Composite** | A group implementing the same interface as its members | A valve group that opens as one valve |
| **Facade** | One class exposing a simplified interface to a complex subsystem | A positioning wrapper around motion blocks |
| **Mock for testing** | An interface implemented by a test double | Unit tests without real hardware |

**Example**

A device adapter lets application logic depend on an interface instead of a specific drive.

```iecst
INTERFACE IAxis
    METHOD MoveTo : BOOL
    VAR_INPUT
        Position : REAL;
    END_VAR
    END_METHOD
    METHOD IsDone : BOOL
    END_METHOD
END_INTERFACE
```

One function block implements `IAxis` using a vendor drive library, and a second implements it as a simulator for offline testing. The application receives an `IAxis` reference and works identically with either one. This is the main route to **hardware-independent application code**.

### When to Use Object Orientation

```mermaid
flowchart TD
    A["Need to reuse or substitute behavior?"] --> B{"Do all target platforms and tools support the OO features?"}
    B -- "No" --> C["Use plain function blocks, functions, and structures"]
    B -- "Yes" --> D{"Several implementations behind one contract?"}
    D -- "Yes" --> E["Define an interface and implement it per variant"]
    D -- "No" --> F{"Shared data and behavior across a family of devices?"}
    F -- "Yes" --> G["Use a base type with limited inheritance depth"]
    F -- "No" --> H["A plain function block is usually sufficient"]
    E --> I{"Is the code on a safety or certified path?"}
    G --> I
    I -- "Yes" --> J["Check the safety manual for permitted language features"]
    I -- "No" --> K["Add tests and document the interface contract"]
```

#### Benefits

- **Substitutability.** Different implementations can be swapped without changing callers.
- **Encapsulation.** Internal data can be hidden, so callers cannot put the object in an inconsistent state.
- **Reduced duplication.** Shared behavior lives in a base type.
- **Testability.** Interfaces allow test doubles and offline simulation.
- **Library clarity.** Methods group operations with their data.

#### Costs and Risks

| Cost or risk | Notes |
| --- | --- |
| **Portability** | One tool's static analysis includes a rule that flags OO features such as extension, interface implementation, and property declarations, because not every system supports OO and code is more portable without it. |
| **Team skills** | Technicians who maintain ladder logic may find class hierarchies harder to follow |
| **Online change** | Changing the data layout of an instance can force the runtime to move it, and references must be updated. One vendor's documentation warns that this requires extra code and time and can cause jitter, depending on how many objects are affected. |
| **Debugging** | Stepping through dynamic calls is harder than through straight-line code |
| **Memory** | Each instance carries its own data, which adds up in large applications |
| **Certification** | Safety platforms can restrict or prohibit some language features. [Unverified] Details depend on product and safety manual |
| **Over-engineering** | Deep hierarchies or interfaces for one implementation add complexity without benefit [helpme-codesys](https://content.helpme-codesys.com/it/CODESYS%20Static%20Analysis/_san_rule_sa0119.html)[abb](https://help.plc.abb.com/_cds_obj_interface.html) |

A simple estimate of instance memory helps judge scale:

$$M_{inst} = \sum_{k=1}^{K} n_k \, s_k$$

Here $n_k$ is the number of instances of type $k$ and $s_k$ is the data size of each. For example, 200 valve instances of 48 bytes each use $200 \times 48 = 9600$ bytes. Compare this with the controller's available data memory, remembering that platform overhead per instance, such as method tables or reference storage, is implementation dependent.

### Vendor Support and Portability

Behavior varies by vendor, firmware, and version. Verify against current documentation and compliance statements.

| Platform family | OO and third-edition support notes |
| --- | --- |
| CODESYS and derivatives | The function block declaration supports extending another function block and implementing a list of interfaces, as additions on top of the IEC functionality. The OO functionality is optional, so users can choose classic or object-oriented programming or combine both, and methods can be created in all the IEC editors. Interfaces contain only method prototypes with input, output, and in-out variables, and no variables or implementation. Multiple inheritance is supported for interfaces. Other controller brands built on the same runtime inherit these features with their own limits. |
| Beckhoff TwinCAT 3 | Provides OO features with extensions. [Unverified] for specific keywords and version coverage |
| Siemens TIA Portal | One industry source reports that the object-oriented tables of the third edition are not implemented, and describes them as optional additions rather than mandatory compliance items. [Unverified] Re-check for the current software and CPU version, since support can change |
| Rockwell Studio 5000 | Uses add-on instructions and structures for reuse, and does not provide the class and interface model. [Unverified] for current versions |
| Other tools | Support ranges from none to full. Consult the compliance statement for the OO feature tables [cds obj function block +4](https://content.helpme-codesys.com/en/CODESYS%20Development%20System/_cds_obj_function_block.html) |

Because the standard allows partial compliance, **OO features are exactly where portability breaks first**. Techniques to manage this:

- Confine OO code to modules with a clear boundary, and keep the portable core in plain function blocks and functions.
- Use a static analysis rule or code review checklist to flag OO constructs where portability matters.
- Keep interface definitions small and stable, so an alternative implementation using plain function blocks can be written if a platform lacks OO.
- Record OO dependencies in a deviation register.

### Third Edition Features Beyond OO

#### Data Types and Conversions

- **Character types** (`CHAR`, `WCHAR`) allow single-character handling, and string functions can work on them.
- **Long date and time types** (`LTIME`, `LDATE`, `LTOD`, `LDT`) offer wider ranges and finer resolution than the original time types. The standard defines a 64-bit representation with nanosecond-level resolution. [Unverified] Actual support and resolution differ per platform.
- **Explicit conversion functions** have specified behavior for range and rounding, such as a truncation function for real-to-integer conversion, and conversions between numeric, bit-string, character, string, and time types.

Conversion hazards remain: out-of-range narrowing conversions, rounding differences between tools, and implicit conversions that some tools still allow.

#### Arrays, Initialization, and Enumerations

- Variable-length array parameters, together with `LOWER_BOUND` and `UPPER_BOUND`, enable generic array functions.
- Richer initialization forms for arrays and structures reduce repetitive setup code.
- Enumerated types can carry a base type and explicit values, and values can be qualified by type name to avoid ambiguity. [Unverified] Syntax details and tool support differ.

#### Statements and Calls

- `CONTINUE` skips to the next loop iteration, complementing `EXIT`.
- The `=>` operator captures an output in a formal call.
- Additional comment forms improve usability. A published compliance document, for example, lists support for single-line comments with two slashes and for block comments with slash-asterisk, alongside the original parenthesis-asterisk form. [scribd](https://www.scribd.com/document/544621607/1756-Controllers-IEC-en-p)

```iecst
FOR i := 1 TO 100 DO
    IF Data[i] < 0 THEN
        CONTINUE;                 // skip invalid samples
    END_IF;
    Sum := Sum + Data[i];
END_FOR;
```

#### Instruction List Deprecation

The third edition deprecated Instruction List. New code should use Structured Text, Ladder Diagram, Function Block Diagram, or Sequential Function Chart.

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Calling a method but never calling the instance body | Per-scan logic such as outputs or timers never runs | Call every instance every scan, in addition to any method calls |
| Using an interface variable before assigning it | Runtime fault on a null reference | Bind references at start-up and check against `NULL` or use the vendor's validity check |
| Assuming a method's local variables persist | Values reset at each call | Use instance variables or `VAR_INST` for state |
| Sharing an instance between tasks | Race conditions and corrupted state | Keep instance ownership to one task, or serialize access |
| Deep inheritance trees | Hard to read and maintain | Prefer shallow hierarchies and composition |
| Overriding with a different signature | Compile error or unintended new method | Keep parameters and return types identical and use `OVERRIDE` |
| Exposing data as `PUBLIC` | Callers can break invariants | Keep data `PRIVATE` or `PROTECTED` and use methods |
| Using vendor-only extensions as if standard | Lock-in discovered during porting | Separate extensions and document them |
| Online change on large OO structures without testing | Jitter or failed change | Test online changes in simulation and limit the number of affected objects |
| Using OO where a function block suffices | Unneeded complexity | Apply OO only where substitution or shared behavior pays off |
| Ignoring edition and tool support | Code that does not compile on the target | Check the compliance statement for each target |
| Using OO in a certified safety program without checking rules | Non-compliant safety code | Follow the safety manual's permitted language subset |

### Adoption Checklist

1. Which edition and which parts does each target platform claim? Are the OO tables implemented?
2. Is there a real need for substitution, shared behavior, or hardware independence?
3. Can interfaces stay small and stable, with a documented contract for each method?
4. Is data encapsulated, with `PRIVATE` or `PROTECTED` by default?
5. Is inheritance depth limited, and is composition considered first?
6. Are instance bodies called every scan, and are interface references bound and validated?
7. Are tasks and instance ownership clearly defined?
8. Has the effect of online change on instance layout been tested?
9. Are OO and vendor-extension dependencies recorded and isolated?
10. Do maintainers have the skills and documentation to support the design?

**Key Points**

- The **third edition (2013)** is a compatible extension of the second. Its main additions are new data types and conversions, references, namespaces, and object orientation.
- **OO features**: classes, methods, interfaces, inheritance (`EXTENDS`), interface implementation (`IMPLEMENTS`), `ABSTRACT`, `FINAL`, `OVERRIDE`, access specifiers, and `THIS` and `SUPER`.
- A **class** has methods and no cyclic body. A **function block** has both a body and, in the third edition, methods.
- **Methods** have their own parameters and optional return value, and access instance data. Local variables are temporary, while `VAR_INST` persists per instance.
- **Interfaces** define method prototypes only. Interface-typed variables hold references to instances, which enables polymorphism.
- Instance bodies must still be called every scan, and method calls do not replace that.
- **References** (`REF_TO`, `REF()`, `^`, `NULL`) and **namespaces** (`NAMESPACE`, `USING`) support generic code and large libraries.
- **Variable-length arrays**, typed timers and counters, character and long time types, `CONTINUE`, and `=>` improve everyday programming.
- **Support is partial across vendors.** OO is optional in practice, so portability requires isolating and documenting OO use.
- OO has real costs, including skills, debugging effort, online change behavior, and certification limits. Use it where substitution or shared behavior clearly pays off.

**Conclusion**

The third edition brought software-engineering tools into PLC programming: encapsulated types, interfaces that decouple application logic from device specifics, namespaces for large libraries, and cleaner generic code through references and variable-length arrays. Used with discipline, these features reduce duplication, make hardware-independent libraries practical, and allow offline testing with interface-based test doubles. They also introduce new failure modes and dependencies on tool support. The most robust approach is to adopt OO selectively, behind small stable interfaces, with a portable function-block fallback, explicit documentation of every dependency on tool-specific behavior, and testing on every target platform.

**Related Topics**

- Function block design, instance data, and call-order semantics
- Interface design and contract documentation for device abstraction
- Design patterns in automation: strategy, state, adapter, and composite
- References and pointer safety in PLC programs
- Namespaces and library structuring
- Data types: character, long time, and long date types
- Conversion function behavior across platforms
- Variable-length arrays and generic function design
- Unit testing with interfaces and test doubles
- Online change behavior with object-oriented code
- Vendor deviations from the standard and compliance statements
- Safety programming constraints on language features

**Next Steps**

- List the object-oriented features your target PLC platforms claim to support, using their compliance statements.
- Rewrite a family of similar device function blocks behind a single interface, and write a test double for it.
- Convert a large `CASE` state machine into state objects and compare readability and test effort.
- Build a small namespaced utility library and use `USING` from a program.
- Add a static analysis or review rule that flags OO constructs in modules that must remain portable.