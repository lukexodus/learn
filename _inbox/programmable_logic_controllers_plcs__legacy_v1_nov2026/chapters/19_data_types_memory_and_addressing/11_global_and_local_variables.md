## Global and Local Variables


### Overview

A **variable** is a named storage location holding a value that program logic can read and, usually, write. The **scope** of a variable defines where in the program its name is visible and usable. The **lifetime** (or storage duration) defines how long its value persists in memory.

Two broad categories dominate PLC programming:

- **Global variables** are declared at project or controller level and are visible to many or all programs, function blocks, and tasks.
- **Local variables** are declared inside a single organizational unit, such as a program, function block, function, or routine, and are visible only within it.

IEC 61131-3 organizes variables into **variable classes** (`VAR`, `VAR_INPUT`, `VAR_OUTPUT`, `VAR_IN_OUT`, `VAR_TEMP`, `VAR_GLOBAL`, `VAR_EXTERNAL`, `VAR_CONSTANT`, and so on). Vendors add their own terminology, for example "controller-scoped tags" and "program-scoped tags" in Rockwell Studio 5000 Logix Designer, or "global data blocks" and "instance data blocks" in Siemens TIA Portal.

**Key Points**

- Scope controls visibility. Lifetime controls how long the value persists. The two are related but not identical.
- Global variables share data across the project but create coupling, because any code may modify them.
- Local variables encapsulate data, which supports reuse, testing, and fewer unintended interactions.
- Function block instance variables persist between calls. Function and temporary variables typically do not.
- Class names, keywords, and exact scoping rules vary between vendors and software versions. Verify against the target platform's documentation.

---

### Scope and Lifetime

| Concept | Definition | Example |
| --- | --- | --- |
| Scope | The region of code where a name can be referenced | A variable declared in `PROGRAM Main` is not visible in `PROGRAM Line2` |
| Lifetime | The period during which the storage exists and holds a value | An FB instance variable keeps its value between scans; a temporary variable does not |
| Visibility (shadowing) | A local name may hide a global name of the same identifier | Local `Count` hides global `Count` inside the POU in some implementations |
| Initialization | When the variable receives its starting value | At cold start, warm start, download, or each call |

A variable's scope and its lifetime can differ. A global variable normally lives for the entire runtime. A local variable inside a function block instance lives as long as that instance exists, even when the function block is not currently executing.

---

### Variable Scope Hierarchy



```
(svg_diagram) Variable Scope Hierarchy
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 340" width="700" height="340" font-family="monospace" font-size="13">
<title>(svg_diagram) Variable Scope Hierarchy</title>
<rect x="0" y="0" width="700" height="340" fill="#ffffff" stroke="#999999" />
<text x="350" y="24" text-anchor="middle" font-size="15" font-weight="bold">(svg_diagram) Variable Scope Hierarchy</text>
<rect x="20" y="44" width="660" height="280" fill="#e8f0fe" stroke="#333333" />
<text x="34" y="64" font-weight="bold">Global / Controller scope (VAR_GLOBAL, controller tags)</text>
<rect x="40" y="80" width="300" height="230" fill="#e8fee8" stroke="#333333" />
<text x="54" y="100" font-weight="bold">Program A (program scope)</text>
<text x="54" y="120">VAR: local program variables</text>
<rect x="60" y="134" width="260" height="80" fill="#fff3e0" stroke="#333333" />
<text x="72" y="154" font-weight="bold">FB instance (fbMotor1)</text>
<text x="72" y="174">VAR_INPUT / VAR_OUTPUT</text>
<text x="72" y="194">VAR (retained between calls)</text>
<rect x="60" y="226" width="260" height="70" fill="#fde8e8" stroke="#333333" />
<text x="72" y="246" font-weight="bold">Function F_Scale</text>
<text x="72" y="266">VAR_INPUT, VAR_TEMP</text>
<text x="72" y="284">(not kept after return)</text>
<rect x="360" y="80" width="300" height="230" fill="#e8fee8" stroke="#333333" />
<text x="374" y="100" font-weight="bold">Program B (program scope)</text>
<text x="374" y="120">VAR: separate local variables</text>
<text x="374" y="150">Same names as Program A are</text>
<text x="374" y="170">independent variables here.</text>
<text x="374" y="210">Global names are visible in both</text>
<text x="374" y="230">programs (subject to declaration</text>
<text x="374" y="250">rules such as VAR_EXTERNAL).</text>
</svg>

---

### Global Variables

#### Definition and Declaration

In IEC 61131-3 Structured Text, globals are declared in a `VAR_GLOBAL` block, in many environments inside a **Global Variable List (GVL)**.

```iecst
VAR_GLOBAL
    g_bEmergencyStop : BOOL;
    g_nProductCount  : DINT;
    g_rLineSpeed     : REAL := 1.5;
END_VAR
```

Programs that reference a global may need to redeclare it as `VAR_EXTERNAL` in strict IEC implementations:

```iecst
PROGRAM Main
VAR_EXTERNAL
    g_nProductCount : DINT;
END_VAR

g_nProductCount := g_nProductCount + 1;
END_PROGRAM
```

Many modern environments (CODESYS, TwinCAT) make global variable lists visible project-wide without redeclaration and may support a namespace prefix such as `GVL_Line.nCount`. Syntax and requirements differ between tools.

#### Global Scope in Other Platforms

| Platform | Global Concept | Notes |
| --- | --- | --- |
| IEC 61131-3 | `VAR_GLOBAL` (resource or configuration level) | Can be declared at configuration, resource, or program level; accessed via `VAR_EXTERNAL` |
| CODESYS / TwinCAT | Global Variable Lists (GVLs) | Optional qualified-only access via attribute `qualified_only` |
| Rockwell Studio 5000 | Controller-scoped tags | Visible to every program and routine in the controller |
| Siemens TIA Portal | PLC tags (tag table), global data blocks (DBs) | Global DBs accessible from all blocks; optimized or standard access |
| Siemens classic (S7-300/400) | Bit memory (`M`), global DBs | Absolute addresses or symbolic names |
| Mitsubishi GX Works3 | Global labels | Local labels belong to a single program |
| Omron Sysmac Studio | Global variables | Local variables belong to a POU |

#### Typical Uses

- Physical I/O bindings (inputs and outputs wired to hardware)
- Data shared between multiple programs or tasks
- HMI, SCADA, and OPC UA exposed values
- Recipe and setpoint data blocks
- Global status such as emergency stop, machine mode, or system alarms
- Produced/consumed or network-shared data (platform-specific)

#### Advantages

- Simple to share data between programs without passing parameters
- Direct mapping to I/O and external communication
- Single definition point for system-wide values
- Easy to inspect in monitoring tools

#### Disadvantages

- **Hidden coupling:** any code can read or modify them, which makes dependencies hard to trace.
- **Reduced reusability:** a function block that references globals directly cannot be moved to another project without them.
- **Multi-writer conflicts:** two routines writing the same global produce order-dependent behavior.
- **Task and concurrency hazards:** variables accessed from tasks with different priorities may change mid-operation. [Inference] Whether a multi-word access is atomic depends on the CPU and data type.
- **Namespace crowding:** large flat global lists invite name collisions.

---

### Local Variables

#### Definition

Local variables are declared inside a POU (program, function block, or function) or a routine, and are visible only there. The variable class determines both visibility direction and lifetime.

#### IEC 61131-3 Variable Classes

| Class | Direction / Meaning | Lifetime | Typical Use |
| --- | --- | --- | --- |
| `VAR` | Internal (local) | Program: persists; FB: persists with instance; Function: does not persist between calls | Working data |
| `VAR_INPUT` | Passed in by value from caller | Instance lifetime for FB; call duration for function | Commands and measurements |
| `VAR_OUTPUT` | Returned to caller | Instance lifetime for FB; call duration for function | Status and results |
| `VAR_IN_OUT` | Passed by reference, read and write | Refers to caller's variable | Large structures and arrays |
| `VAR_TEMP` | Temporary within one invocation | Initialized each call; lost on exit (vendor-dependent) | Intermediate calculations |
| `VAR CONSTANT` | Read-only | Constant | Limits and fixed parameters |
| `VAR RETAIN` / `VAR PERSISTENT` | Retained across power cycles (qualifier) | Survives warm start (retain) or download (persistent), per platform | Counters, recipes, setpoints |

`VAR_TEMP` is defined in the standard for programs and function blocks. Some vendors implement it as the stack-based temporary class, and others treat it differently. Verify for the target.

#### Declaration Examples

```iecst
FUNCTION_BLOCK FB_Motor
VAR_INPUT
    bStart   : BOOL;
    bStop    : BOOL;
    bFeedback : BOOL;
END_VAR
VAR_OUTPUT
    bContactor : BOOL;
    bFault     : BOOL;
END_VAR
VAR
    tStartTimeout : TON;      // persists between calls
    bLatched      : BOOL;     // persists between calls
END_VAR
VAR_TEMP
    bStartPermit : BOOL;      // recalculated every call
END_VAR

bStartPermit := bStart AND NOT bStop AND NOT bFault;

IF bStartPermit THEN
    bLatched := TRUE;
END_IF
IF bStop THEN
    bLatched := FALSE;
END_IF

bContactor := bLatched;

tStartTimeout(IN := bLatched AND NOT bFeedback, PT := T#5S);
bFault := tStartTimeout.Q;
END_FUNCTION_BLOCK
```

#### Local Variables in Functions

A function has no persistent memory. Variables inside it are initialized on each call and discarded afterward, unless the platform gives special treatment to `STATIC` variables (vendor extension).

```iecst
FUNCTION F_Scale : REAL
VAR_INPUT
    iRaw    : INT;
    rEngMin : REAL;
    rEngMax : REAL;
END_VAR
VAR
    rSpan : REAL;
END_VAR

rSpan := rEngMax - rEngMin;
F_Scale := rEngMin + (INT_TO_REAL(iRaw) / 27648.0) * rSpan;
END_FUNCTION
```

Because `rSpan` is recreated each call, two calls cannot interfere with one another.

#### Local Scope in Other Platforms

| Platform | Local Concept | Notes |
| --- | --- | --- |
| Rockwell Studio 5000 | Program-scoped tags | Visible only within one program (all its routines); add-on instruction local tags are private to the instruction |
| Siemens TIA Portal | Block interface: Input, Output, InOut, Static, Temp, Constant | Static variables live in the instance data block; Temp variables live on the local stack for one execution |
| Mitsubishi GX Works3 | Local labels | Scoped to a program or function block |
| Omron Sysmac Studio | Local variables of a POU | Declared in the POU's variable table |
| CODESYS / TwinCAT | `VAR`, `VAR_INPUT`, `VAR_OUTPUT`, `VAR_TEMP`, `VAR_STAT` | `VAR_STAT` shares storage across all instances of the same function block |

---

### Lifetime Behavior by Variable Kind

| Variable Kind | Created | Destroyed | Value Between Calls |
| --- | --- | --- | --- |
| Global | At download or start | Project unload or reset | Retained during runtime |
| Program-level `VAR` | At download or start | Project unload or reset | Retained |
| FB instance `VAR` | When the instance is created | When the instance is removed or reset | Retained per instance |
| Function `VAR` | On call (logical) | On return | Not retained |
| `VAR_TEMP` | On each call | On exit | Not retained |
| `VAR_STAT` | At download or start | Project unload | Shared by all instances of the type (vendor extension) |
| `RETAIN` / `PERSISTENT` | At download or start | Depends on qualifier | Preserved across power cycles per the qualifier |

```mermaid
flowchart TD
    A[Variable declared] --> B{Where?}
    B -- Global list --> C[Lives for runtime, shared by all POUs]
    B -- Program VAR --> D[Lives for runtime, private to program]
    B -- FB VAR --> E[Lives with instance, private per instance]
    B -- Function VAR or VAR_TEMP --> F[Exists only during one call]
    C --> G{RETAIN or PERSISTENT?}
    D --> G
    E --> G
    G -- Yes --> H[Value survives power cycle per platform rules]
    G -- No --> I[Reinitialized on cold start or download]
```

---

### Initialization

| Event | Typical Effect on Variables |
| --- | --- |
| Download of new program | All variables take their declared initial values, unless declared persistent or platform preserves them |
| Cold start | Non-retentive and retentive variables are reset to initial values, per platform |
| Warm start | Retentive variables keep their values; non-retentive are reset |
| Hot start / resume | Values continue from the stopped state |
| First scan | A user flag (such as `bFirstScan`) can be used to run one-time initialization |

Declared initial values are applied at the events above. Treat variables without explicit initial values as zero or default, but verify platform behavior, because some platforms leave unspecified content in certain classes (for example Siemens temporary variables).

```iecst
VAR
    nRecipeID  : INT := 1;            // explicit initial value
    rSetpoint  : REAL := 50.0;
    bInitDone  : BOOL := FALSE;
END_VAR

IF NOT bInitDone THEN
    // one-time initialization logic
    bInitDone := TRUE;
END_IF
```

Behavior may vary by vendor, firmware, and software version.

---

### Practical Example: Reusable Motor Control with Local State

**Example**

Two conveyors use one function block. Each instance has its own local state. A global is used only for the shared emergency stop and for I/O bindings.

Global declarations:

```iecst
VAR_GLOBAL
    g_bEmergencyOK : BOOL;                    // shared safety status
    PB_Start1      AT %IX0.0 : BOOL;
    PB_Stop1       AT %IX0.1 : BOOL;
    Aux_Conv1      AT %IX0.2 : BOOL;
    Cont_Conv1     AT %QX0.0 : BOOL;
    PB_Start2      AT %IX0.3 : BOOL;
    PB_Stop2       AT %IX0.4 : BOOL;
    Aux_Conv2      AT %IX0.5 : BOOL;
    Cont_Conv2     AT %QX0.1 : BOOL;
END_VAR
```

Function block with local state:

```iecst
FUNCTION_BLOCK FB_Conveyor
VAR_INPUT
    bStart    : BOOL;
    bStop     : BOOL;
    bAux      : BOOL;
    bEnable   : BOOL;     // e.g. emergency stop OK
END_VAR
VAR_OUTPUT
    bContactor : BOOL;
    bFault     : BOOL;
END_VAR
VAR
    bRun        : BOOL;
    tStart      : TON;
    rtStart     : R_TRIG;
END_VAR

rtStart(CLK := bStart);

IF rtStart.Q AND bEnable AND NOT bFault THEN
    bRun := TRUE;
END_IF
IF bStop OR NOT bEnable THEN
    bRun := FALSE;
END_IF

tStart(IN := bRun AND NOT bAux, PT := T#3S);
IF tStart.Q THEN
    bFault := TRUE;
    bRun   := FALSE;
END_IF

bContactor := bRun;
END_FUNCTION_BLOCK
```

Program using two instances:

```iecst
PROGRAM Main
VAR
    fbConv1 : FB_Conveyor;
    fbConv2 : FB_Conveyor;
END_VAR

fbConv1(bStart := PB_Start1, bStop := PB_Stop1, bAux := Aux_Conv1,
        bEnable := g_bEmergencyOK, bContactor => Cont_Conv1);

fbConv2(bStart := PB_Start2, bStop := PB_Stop2, bAux := Aux_Conv2,
        bEnable := g_bEmergencyOK, bContactor => Cont_Conv2);
END_PROGRAM
```

**Output**

| Event | `fbConv1.bRun` | `fbConv2.bRun` | Reason |
| --- | --- | --- | --- |
| Start 1 pressed, aux feedback arrives | TRUE | FALSE | Instance 1 has its own `bRun`, `tStart`, and `rtStart` |
| Start 2 pressed, aux feedback missing for 3 s | TRUE then FALSE | n/a | Instance 2 faults independently |
| `g_bEmergencyOK` goes FALSE | FALSE | FALSE | Shared global input drives both instances |

Instances do not interfere with one another because their state is local to each instance. Actual timing depends on the scan time and task configuration.

---

### Global Versus Local: Comparison

| Criterion | Global Variables | Local Variables |
| --- | --- | --- |
| Visibility | Wide (project, controller, or resource) | Narrow (one POU or routine) |
| Coupling | High | Low |
| Reusability of code | Low if the code depends on globals | High |
| Risk of unintended modification | High | Low |
| Name collisions | More likely | Unlikely, since names are private |
| Memory | Allocated for the entire runtime | Depends on class (instance, stack, static) |
| External access (HMI, OPC UA) | Direct | Indirect, through outputs or published globals (platform-dependent) |
| Testing | Harder (state is shared) | Easier (isolated state) |
| Debugging | Easy to find in monitor lists | Visible within the POU context |
| Typical content | I/O bindings, shared status, recipes | Working data, state, timers, intermediate values |

---

### Data Passing Alternatives

Rather than sharing a global, pass data explicitly.

| Method | Mechanism | When To Use |
| --- | --- | --- |
| `VAR_INPUT` | Value copy into the block | Commands, measurements, enables |
| `VAR_OUTPUT` | Value copy out of the block | Status, results |
| `VAR_IN_OUT` | Reference to caller's variable | Large structures, arrays, or shared working data |
| Structure instance | Group related data in a user-defined type, pass one instance | Equipment data with many members |
| Interface or method call (object-oriented extensions) | Call by name | Platform-specific; encapsulates data |
| Global | Direct name access | Hardware I/O, truly system-wide data |

```iecst
FUNCTION_BLOCK FB_ProcessRecipe
VAR_IN_OUT
    stRecipe : ST_Recipe;   // reference to caller's structure, avoids copying
END_VAR
VAR_INPUT
    bApply : BOOL;
END_VAR
```

`VAR_IN_OUT` avoids duplicating large data and lets the block modify the caller's variable deliberately. It requires a variable (not a literal or expression) to be connected in IEC-compliant tools.

---

### Memory Considerations

| Aspect | Global Variables | Local Variables |
| --- | --- | --- |
| Allocation | Static, fixed at compile or download time | Instance data, stack, or static depending on class |
| Memory area | Global data area, tag database, or global data block | Instance data block, local stack, or program data area |
| Size limits | Controller-specific data memory limits | Block-specific limits, and stack size limits for temporary data |
| Retention | Configured per variable or area | Per variable via qualifier, depending on class |

Large local temporary arrays can exhaust the stack on some controllers, causing a runtime fault. [Inference] Keep temporary data small and allocate large buffers as instance or global variables. Verify stack limits for the target.

Each function block instance allocates its own copy of the block's `VAR`, `VAR_INPUT`, and `VAR_OUTPUT` data. Two hundred instances of a block with 100 bytes of state use roughly 20 KB for that state, not counting padding or system overhead.

---

### Concurrency and Multi-Task Access

Multi-task controllers run tasks at different priorities and intervals. A higher-priority task can interrupt a lower-priority one.

| Hazard | Description | Mitigation |
| --- | --- | --- |
| Torn read or write | A multi-word value (for example `LREAL`, structure) is partly updated when read | Use single-word values, or copy under a defined handshake or interlock |
| Race condition | Two tasks write the same global | Assign one writer per variable |
| Stale data | Slow task reads values a fast task updates | Design explicit data exchange points |
| Inconsistent snapshot | Related variables sampled at different times | Group them in a structure and transfer as a unit using a handshake |

Single-writer rule: each global is written by exactly one task or POU. Other consumers read it. Platform-provided mechanisms, such as consistent-data areas or synchronized access, may be available. Check the platform's documentation.

---

### Naming Conventions

| Element | Convention Example |
| --- | --- |
| Global variable | `g_` prefix or GVL name as qualifier: `g_bEmergencyOK`, `GVL_Line.bReady` |
| Local variable | No scope prefix, or `l_` in some standards: `bRun`, `tStart` |
| Function block instance | `fb` prefix: `fbConv1` |
| Input / output parameters | Optional `i` / `o` prefix, or none: `bStart`, `bContactor` |
| Constants | `c_` prefix or upper case: `c_MaxLevel`, `MAX_LEVEL` |
| Retained variable | Suffix or comment marker, for example `_Ret` (optional) |
| Type prefix | `b` BOOL, `n`/`i` INT, `d` DINT, `r` REAL, `s` STRING, `t` timer, `e` enumeration |

Use a naming standard consistently across the entire project. Check vendor limits on length and permitted characters.

---

### Best Practices

**Scope Selection**

- Default to the narrowest scope that works. Promote to global only when multiple unrelated POUs truly need the data.
- Group necessary globals into structured types or named lists. Avoid one large flat list.
- Prefer qualified access (`GVL_Line.nCount`) where available so readers see where a name originates.
- Do not reference globals inside reusable function blocks. Pass data through the interface.

**Safe Use of Globals**

- Enforce a single writer for every global that logic can modify.
- Mark values that logic should not write as read-only for external clients where the platform allows.
- Keep hardware-bound variables in one dedicated list and map them to role-based names for logic.
- Limit retentive globals to values that truly need to survive power loss, because retentive memory is limited and slower or wear-sensitive on some platforms.

**Local Variables**

- Use `VAR_TEMP` or function locals for intermediate results that need not persist.
- Use FB instance variables for state machines, timers, and edge detectors.
- Initialize explicitly. Do not rely on an unspecified initial value of temporary variables.
- Keep functions free of hidden state so identical inputs give identical outputs.

**Maintenance**

- Review cross-references to see where each global is read and written.
- Remove unused variables regularly.
- Document variables with descriptions, units, and valid ranges.
- Test reusable blocks in isolation to confirm that they do not depend on globals.

---

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Name shadowing (local hides global of same name) | Logic modifies the local copy while the author intended the global | Use distinct names or qualified global access |
| Assuming function locals persist between calls | State is lost, edge detection and timers fail | Use a function block with instance variables for stateful logic |
| Using `VAR_STAT` or equivalent unintentionally | All instances share one variable | Use only when shared storage is deliberate; document it |
| Multiple writers to one global | Order-dependent, intermittent faults | Enforce single-writer design; use cross-references |
| Overusing globals for convenience | Tight coupling; block reuse becomes impractical | Pass data via inputs, outputs, and `VAR_IN_OUT` |
| Uninitialized temporary variables | Unpredictable values on first use | Assign before reading in every execution path |
| Large temporary arrays | Stack overflow or runtime fault on some controllers | Use instance or global storage for large buffers |
| Forgetting retention on state that must survive power loss | Process data reset after restart | Declare `RETAIN` / `PERSISTENT` deliberately and validate on startup |
| Over-retaining variables | Stale or invalid values restored after a program change | Limit retention and validate restored values |
| Changing a global's data type in a deployed system | Value reinterpretation, HMI mismatch, lost retained data | Version interfaces; reinitialize and revalidate affected data |
| Cross-task access without synchronization | Torn or inconsistent values | Single writer, handshake, or platform-provided consistent-data mechanism |
| Treating scope as a security boundary | A "local" variable may still be reachable by online tools or external access depending on the platform | Use proper access controls |

---

### Testing and Diagnostics

- **Cross-reference reports:** list every read and write of a global variable to identify unintended writers.
- **Watch and trace tools:** monitor locals within the POU context and globals in watch tables. Trace recorders can reveal order-dependent changes.
- **Isolated block tests:** call a function block with a test harness, supplying inputs and checking outputs, to confirm it has no hidden dependency on globals.
- **Restart tests:** exercise cold start, warm start, and download to confirm initial and retained values behave as designed.
- **Multi-instance tests:** create two or more instances of a block and confirm their states remain independent.
- **Multi-task checks:** verify that globals shared between tasks follow the single-writer and consistency rules.

**Conclusion**

Global and local variables define the visibility and lifetime of PLC data. Globals provide shared access and are the natural home for I/O bindings and system-wide status, but their breadth invites coupling and multi-writer defects. Local variables confine data to a program, function block instance, or function call, supporting encapsulation, reuse, and isolated testing. Sound design keeps scope as narrow as practical, passes data through explicit interfaces, enforces single writers for shared values, and treats initialization and retention as deliberate decisions. Variable class names, lifetime rules, and initialization behavior differ among vendors and versions, so confirm them against the documentation of the target controller.

**Related Topics**

- IEC 61131-3 variable classes and qualifiers (`VAR`, `VAR_INPUT`, `VAR_OUTPUT`, `VAR_IN_OUT`, `VAR_TEMP`, `VAR_GLOBAL`, `VAR_EXTERNAL`)
- Retentive and persistent memory configuration
- Function blocks, instances, and instance data blocks
- Functions versus function blocks: stateless and stateful design
- Tag-based and address-based memory models
- Symbolic addressing and aliases
- Constants and `VAR CONSTANT`
- Structures, arrays, and user-defined types
- Task configuration, priorities, and data consistency between tasks
- Variable initialization, cold start, and warm start behavior
- Naming conventions and PLC coding standards
- Cross-reference and variable usage analysis