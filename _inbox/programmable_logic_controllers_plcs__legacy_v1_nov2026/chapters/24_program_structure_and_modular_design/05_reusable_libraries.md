## Reusable Libraries


### Introduction

A **reusable library** is a packaged, versioned collection of Program Organization Units (POUs), data types, constants, and supporting documentation that can be shared across many PLC projects. Instead of copying and pasting logic from one project into another, a team builds the logic once, tests it, publishes it as a library, and references it wherever it is needed.

A **Program Organization Unit (POU)** is the IEC 61131-3 term for a Program, Function, or Function Block. A **Function Block (FB)** is a POU that combines an algorithm with per-instance persistent data. A **Function** is a stateless POU that returns a result computed from its inputs. A **user-defined data type (UDT)** is a custom structure, enumeration, or array type. A **parameter interface** is the set of inputs, outputs, and in-out variables through which a POU exchanges data with its caller. These are the building blocks that a library packages.

Libraries deliver:

| Benefit | Description |
| --- | --- |
| Consistency | Every project uses the same, proven implementation of a motor, valve, or PID loop |
| Productivity | New projects start from tested building blocks |
| Quality | Defects are fixed once and the fix is distributed |
| Standardization | Operator interfaces, alarm behavior, and naming follow one convention |
| Maintainability | A change in one place updates every consumer that adopts the new version |
| Knowledge capture | Expertise is encoded in a documented, reusable form |

This topic covers library contents, platform mechanisms, interface design, versioning, dependency management, packaging, documentation, testing, deployment, governance, and common pitfalls.

### Library Contents

| Element | Typical examples |
| --- | --- |
| Function Blocks | Motor control, valve control, PID loops, sequencers, alarm handlers, communication handlers |
| Functions | Scaling, unit conversion, checksums (CRC), string utilities, limit checks |
| User-defined data types | Device status structures, alarm records, recipe structures |
| Enumerations | Operating modes, device states, error codes |
| Global constants | Limits, buffer sizes, version identifiers |
| Interfaces and methods | Object-oriented abstractions (where supported) |
| Visualization elements | Faceplates, popups, and symbols for HMI (platform dependent) |
| Documentation | Interface descriptions, usage notes, change history, examples |
| Test assets | Unit tests, simulation harnesses |

#### Categories of Libraries

| Category | Scope | Example |
| --- | --- | --- |
| **Vendor system libraries** | Supplied with the platform | Standard timers, counters, system information, networking |
| **Third-party libraries** | Supplied by a vendor or integrator | Motion control, protocol stacks, drive profiles |
| **Standards-based libraries** | Follow an industry specification | PLCopen motion control, OPC UA companion types |
| **Corporate libraries** | Built and owned by one organization | Company motor, valve, and alarm standard blocks |
| **Project or machine libraries** | Shared within one project family | Blocks for a specific machine series |

### Platform Mechanisms

The packaging mechanism and its name differ by vendor. The following table is approximate, and details depend on the product and software version.

| Platform | Library mechanism | Notes |
| --- | --- | --- |
| CODESYS and CODESYS-based runtimes | **Library project** (`.library`, `.compiled-library`), managed through the **Library Manager** | Supports namespaces, versions, placeholders, and protected (compiled) libraries |
| Beckhoff TwinCAT 3 | Library (`.library`, `.compiled-library`) with the **References** node; also the **PLC Library Repository** | CODESYS-based; supports namespaces and placeholders |
| Siemens TIA Portal | **Project library** and **Global libraries**, with **Types** and **Master copies** | Library **types** are versioned; instances in projects update to a chosen version |
| Rockwell Studio 5000 Logix Designer | **Add-On Instructions** (exportable `.L5X`), **user-defined data types**, **Application Code Manager** and library tooling, **Logix Designer Library** | AOIs can be exported and imported; signed or source-protected AOIs are available |
| Schneider Control Expert | **Libraries** of DFBs, EFBs, and DDTs (Derived Data Types) managed through the **Library Manager** | Families and versions are managed per library |
| Schneider Machine Expert | CODESYS-based libraries | Similar to CODESYS |
| Mitsubishi GX Works3 | **User libraries** of FBs, functions, and labels | Libraries are registered and referenced |
| Omron Sysmac Studio | **Library files** (`.slr`) containing POUs and data types | Referenced by projects |

**Key Points**

- The IEC 61131-3 standard defines the POUs but not a library file format. Library packaging, namespaces, and versioning are **vendor features**, so a library is generally not portable between platforms without rework.
- Where the platform supports a **namespace**, referencing a library under a namespace prevents name collisions with project code.
- Protected or compiled libraries hide source code but also limit debugging. Whether source is distributed depends on the licensing and support model.

#### Referencing Styles

| Style | Description | Effect |
| --- | --- | --- |
| **Referenced library** | The project holds a reference to the library, not a copy of it | Updating the library version changes behavior for the project when it is rebuilt |
| **Embedded (copied) content** | The block is imported into the project | The project owns its copy; later library updates do not flow automatically |
| **Type-linked instances** | Siemens library types linked to instances | Updating the type can propagate to all linked instances after review |

```mermaid
flowchart TD
    LIB["Corporate library v2.1.0"] --> P1["Project A references v2.1.0"]
    LIB --> P2["Project B references v2.0.3"]
    LIB --> P3["Project C embeds a copy of v1.8.0"]
    P1 --> U1["Receives updates when version is changed"]
    P2 --> U2["Held at v2.0.3 until upgrade is planned"]
    P3 --> U3["No automatic updates; manual merge required"]
```

### Library Architecture

#### Layered Structure

A library family is easier to maintain when it is organized in layers, where each layer depends only on layers below it.

```mermaid
flowchart TD
    L4["Layer 4: Application and machine modules (sequencers, area logic)"] --> L3
    L3["Layer 3: Equipment modules (motor, valve, drive, PID, dosing)"] --> L2
    L2["Layer 2: Utilities (alarm handling, scaling, filters, timers, logging)"] --> L1
    L1["Layer 1: Foundation (data types, enumerations, constants, error codes)"]
```

| Layer | Contents | Rule |
| --- | --- | --- |
| Foundation | UDTs, enumerations, constants, error codes | No dependencies on other layers |
| Utilities | Pure Functions and small Function Blocks | Depend only on the foundation |
| Equipment modules | Device-level blocks such as motor and valve | Depend on utilities and foundation |
| Application modules | Machine or area logic | Depend on equipment modules |

A **dependency** that points upward (a lower layer using a higher layer) creates cycles and makes the library hard to version and test.

#### Splitting Libraries

| Approach | Advantage | Disadvantage |
| --- | --- | --- |
| **One large library** | Simple to reference | Every project pulls in unneeded code; any change affects all consumers |
| **Several focused libraries** | Consumers adopt only what they need; smaller change impact | More version relationships to manage |

A common compromise is a small foundation library plus separate libraries by domain (for example drives, process control, communication).

### Interface Design for Reuse

The interface is the contract between the library and every project that uses it. Changes to it are the main source of breakage.

#### Principles

| Principle | Guidance |
| --- | --- |
| Single responsibility | Each block does one well-defined job |
| Explicit parameters | Pass all external data through `VAR_INPUT`, `VAR_OUTPUT`, and `VAR_IN_OUT`, with no hidden global variables |
| No direct I/O addressing | Do not use `AT %I...` or fixed physical addresses inside blocks; the program maps I/O and passes signals by parameter |
| Fail-safe defaults | Defaults for enable and permissive inputs must not start or energize equipment unintentionally |
| Input validation | Tolerate out-of-range, zero, or invalid values and report a diagnostic |
| Standard status interface | Use a common status structure or error code across all blocks |
| Configuration separated from runtime data | Group tunable settings (limits, timeouts) in a configuration structure |
| Predictable scan behavior | Bound loops, avoid blocking operations, and document the execution time class |
| No hidden state outside the instance | Keep persistent data inside the instance so that multiple instances remain independent |

#### Standard Status and Diagnostic Interface

Using the same diagnostic pattern in every block lets one alarm or diagnostics system consume them all.

```pascal
TYPE E_LibError :
(
    NoError       := 0,
    InvalidInput  := 1,
    Timeout       := 2,
    Feedback      := 3,
    Interlock     := 4,
    InternalError := 99
);
END_TYPE

TYPE ST_Status :
STRUCT
    busy      : BOOL;
    done      : BOOL;
    error     : BOOL;
    errorId   : E_LibError;
    warning   : BOOL;
END_STRUCT
END_TYPE
```

Many libraries follow the PLCopen convention of `Execute`, `Done`, `Busy`, `Error`, and `ErrorID` for action-style blocks. The convention is described in the PLCopen specifications, and adopting it makes blocks familiar to other engineers.

#### Example: A Reusable Block With a Stable Interface

```pascal
FUNCTION_BLOCK FB_Valve
VAR_INPUT
    cmdOpen      : BOOL;                 (* open request *)
    permissive   : BOOL := FALSE;        (* fail-safe default: interlock not satisfied *)
    fbOpen       : BOOL;                 (* open limit feedback *)
    fbClosed     : BOOL;                 (* closed limit feedback *)
    faultReset   : BOOL;
END_VAR
VAR_INPUT CONSTANT
    travelTime   : TIME := T#5s;         (* configuration: maximum travel time *)
END_VAR
VAR_OUTPUT
    openCmd      : BOOL;                 (* command to the actuator *)
    isOpen       : BOOL;
    isClosed     : BOOL;
    status       : ST_Status;
END_VAR
VAR
    rtReset      : R_TRIG;
    tonTravel    : TON;
END_VAR

rtReset(CLK := faultReset);
IF rtReset.Q THEN
    status.error   := FALSE;
    status.errorId := E_LibError.NoError;
END_IF;

(* Command is removed if the permissive is lost or an error is latched *)
openCmd := cmdOpen AND permissive AND NOT status.error;

isOpen   := fbOpen  AND NOT fbClosed;
isClosed := fbClosed AND NOT fbOpen;

(* Travel supervision: commanded position must be reached within travelTime *)
tonTravel(IN := (openCmd AND NOT isOpen) OR (NOT openCmd AND NOT isClosed),
          PT := travelTime);
IF tonTravel.Q THEN
    status.error   := TRUE;
    status.errorId := E_LibError.Timeout;
END_IF;

status.busy := tonTravel.IN;
status.done := (openCmd AND isOpen) OR (NOT openCmd AND isClosed);
END_FUNCTION_BLOCK
```

Support for `VAR_INPUT CONSTANT` differs by platform. Where it is unavailable, use an ordinary input or a configuration structure passed as an in-out.

#### Configuration Structures

When a block has many tunable settings, group them to keep the interface stable. Adding a member to the structure does not change the block's parameter list.

```pascal
TYPE ST_ValveCfg :
STRUCT
    travelTime  : TIME := T#5s;
    useFeedback : BOOL := TRUE;
    failSafeOpen: BOOL := FALSE;
END_STRUCT
END_TYPE
```

```pascal
FUNCTION_BLOCK FB_ValveCfgd
VAR_IN_OUT CONSTANT
    cfg : ST_ValveCfg;         (* read-only reference where the platform supports CONSTANT in-outs *)
END_VAR
```

### Versioning and Change Management

#### Semantic Versioning

A common scheme is **MAJOR.MINOR.PATCH**:

| Part | Increase when | Consumer impact |
| --- | --- | --- |
| **MAJOR** | The interface changes in an incompatible way (removed, retyped, or reordered parameters; changed behavior of an existing output) | Consumers must review and adapt before upgrading |
| **MINOR** | Backward-compatible functionality is added (new block, new optional parameter at the end) | Consumers can upgrade, though they should still test |
| **PATCH** | Backward-compatible fixes with no interface change | Consumers can upgrade after regression tests |

Semantic versioning is a convention. The PLC platform does not enforce it, so the team must apply it consistently.

#### What Counts as a Breaking Change

| Change | Breaking? | Reason |
| --- | --- | --- |
| Removing or renaming a parameter | Yes | Formal calls reference the name |
| Changing a parameter's data type | Yes | Type mismatch at the call site |
| Reordering parameters | Yes for non-formal calls; possibly for graphical blocks | Positional wiring changes |
| Adding a new input with a safe default | Usually no | Existing calls keep working, but the FB input retains its previous value when omitted |
| Adding a new input whose default changes behavior | Yes in effect | Existing projects change behavior silently |
| Adding or removing a member of a structure used by instances | Often yes | Instance memory layout changes; retained data may be lost |
| Changing an output's meaning, scaling, or timing | Yes | Consumers depend on the behavior |
| Fixing a defect | Possibly | Consumers may rely on the previous (incorrect) behavior |
| Changing scan-time cost significantly | Possibly | Can affect task timing |

**Key Points**

- Changing a Function Block interface affects the **memory layout of every instance**. Depending on the platform, instance data may be re-initialized after download or online change, and retained values may be lost. Test this procedure before applying it to a running plant.
- Keep the **old interface** available, marked deprecated, for at least one release when practical, and provide a replacement.
- Never reuse a parameter name with a new meaning.

#### Deprecation Pattern

```pascal
(* DEPRECATED since 2.3.0: use FB_ValveCfgd. Scheduled for removal in 3.0.0. *)
FUNCTION_BLOCK FB_Valve_Old
```

Some platforms provide an attribute that raises a compiler warning on use of a deprecated element. For example, CODESYS supports `{attribute 'obsolete' := '...'}`. Availability depends on the platform and version.

#### Change Log

Maintain a change log in the library for each release:

```text
Version 2.1.0 (2026-03-12)
  Added:    FB_Valve.travelTime configuration input
  Changed:  none
  Fixed:    FB_Motor feedback timer restarted incorrectly after a fault reset
  Removed:  none
  Impact:   Backward compatible. Re-test motor feedback supervision.
```

### Dependency Management

A library often depends on other libraries. Unmanaged dependencies cause version conflicts.

#### Dependency Graph

```mermaid
flowchart TD
    APP["Project"] --> EQ["Equipment library 3.2.0"]
    APP --> COM["Communication library 1.4.1"]
    EQ --> UTIL["Utility library 2.0.0"]
    COM --> UTIL
    UTIL --> FND["Foundation library 1.1.0"]
```

In this graph both the equipment library and the communication library depend on the utility library. The project must resolve a **single** version of the utility library. If the two libraries require different major versions, a conflict exists.

#### Rules

| Rule | Reason |
| --- | --- |
| Declare each dependency with an explicit version or a version range | Builds are reproducible |
| Avoid floating references (for example "latest") in released projects | A silent upgrade can change behavior |
| Keep the dependency graph acyclic and shallow | Easier to reason about and test |
| Minimize the number of dependencies per library | Fewer upgrade conflicts |
| Check for a diamond dependency (two paths to one library) before upgrading | The version must satisfy both paths |
| Record the exact resolved versions in the project documentation or build record | Supports traceability and rollback |

**Placeholders (CODESYS family).** A **library placeholder** is a reference that resolves to a specific installed library version through the Library Manager. Using a placeholder lets the project select a version without editing every call site. The resolution rules and the "newest version" option are platform features, so floating resolution should be disabled in released projects.

### Documentation

A library is only reusable if engineers can understand it without reading its source.

| Document element | Content |
| --- | --- |
| **Overview** | Purpose, scope, supported platforms, and required software versions |
| **Block reference** | For each block: purpose, parameter table (name, direction, type, default, range, units, meaning), behavior description, state diagram if applicable |
| **Timing and execution** | Call requirements (for example "call once per scan from a single task"), approximate execution time class, and memory use per instance |
| **Usage example** | A minimal, tested code example |
| **Error codes** | List with meanings and recommended actions |
| **Restart behavior** | What is retained, initialized, or resumed after power cycles and downloads |
| **Change log** | Version history with impact notes |
| **Known limitations** | Unsupported conditions, hardware or firmware restrictions |

#### In-Code Documentation

Most IDEs display comments on parameters as tooltips or in an object browser.

```pascal
(*
  FB_Motor
  Purpose : Direct-on-line motor control with feedback supervision.
  Call    : Once per scan, from a single task, one instance per motor.
  Version : 2.1.0
*)
FUNCTION_BLOCK FB_Motor
VAR_INPUT
    cmdStart        : BOOL;          (* Start request. Rising edge. *)
    stopHealthy     : BOOL;          (* TRUE while the stop circuit is healthy. *)
    feedbackTimeout : TIME := T#3s;  (* Range 0.5 s to 30 s. *)
END_VAR
```

Documentation tools that generate reference pages from comments are available on several platforms. Their capabilities vary, so confirm what the target IDE provides.

### Naming Conventions and Standards

Consistent naming makes a library recognizable and prevents collisions.

| Element | Example convention |
| --- | --- |
| Function Block | `FB_Motor`, `FB_Valve` |
| Function | `FC_ScaleLinear` |
| Data type | `ST_MotorStatus` (structure), `E_DeviceState` (enumeration) |
| Library or namespace | `ACME_Equipment`, `ACME_Utils` |
| Inputs and outputs | Descriptive nouns with units: `flowRate_m3h`, `setpointDegC` |
| Instances | Prefix by device type: `mtrFeed`, `valBypass` |
| Constants | Upper case with underscores: `MAX_RETRIES` |

The specific scheme matters less than applying one scheme everywhere. A **namespace or company prefix** reduces the risk that a library element has the same name as an element in a project or another library.

### Testing Libraries

A library is tested more rigorously than project code, because defects propagate to every consumer.

| Test level | Purpose | Method |
| --- | --- | --- |
| **Unit tests** | Verify each block in isolation | Scripted input sequences and expected outputs, including boundary values |
| **Scan-sequence tests** | Verify behavior over time | Drive inputs scan by scan; check outputs and internal state |
| **Multi-instance tests** | Confirm instance independence | Run several instances with different inputs simultaneously |
| **Restart tests** | Confirm cold and warm restart behavior | Cycle power, download, and online change; inspect retained data |
| **Interface compatibility tests** | Detect breaking changes | Compile a reference project against the new library version |
| **Performance tests** | Measure execution time and memory | Record per-instance cost on the target controller |
| **Integration tests** | Verify blocks working together | Simulate a full equipment module with I/O |
| **Hardware tests** | Confirm behavior on real controllers | Run on every supported controller family and firmware level |

#### Unit Test Pattern

```pascal
(* Test harness for FC_ScaleLinear, driven by a table of cases *)
PROGRAM PRG_Test_Scale
VAR
    cases : ARRAY[1..4] OF ST_ScaleCase :=
    [ (raw := 0,     expect := 0.0),
      (raw := 13824, expect := 50.0),
      (raw := 27648, expect := 100.0),
      (raw := -100,  expect := 0.0) ];    (* clamped by the function *)
    i      : INT;
    result : REAL;
    passed : BOOL := TRUE;
END_VAR

FOR i := 1 TO 4 DO
    result := FC_ScaleLinear(rawValue := cases[i].raw);
    IF ABS(result - cases[i].expect) > 0.01 THEN
        passed := FALSE;
    END_IF;
END_FOR;
END_PROGRAM
```

The array-of-structure initializer syntax shown above varies between platforms. Adapt it to the target compiler. Some environments provide unit-testing frameworks (for example, CODESYS Test Manager and third-party frameworks). Their availability and licensing depend on the platform.

**Key Points**

- Test with **time-dependent logic** by driving the scan count or a simulated clock, not by waiting in real time.
- Keep tests with the library so they run automatically for each release.
- A passing test suite shows the tested cases pass. It does not prove the absence of defects.

### Release and Deployment Process

```mermaid
flowchart LR
    DEV["Develop in a working branch"] --> REV["Peer review"]
    REV --> TST["Run automated and manual tests"]
    TST --> VER["Set version, update change log and docs"]
    VER --> REL["Build and sign or protect the library"]
    REL --> PUB["Publish to the library repository"]
    PUB --> ADOPT["Projects adopt the version through a controlled upgrade"]
```

| Stage | Activity |
| --- | --- |
| Develop | Work in a branch or a development copy, never directly in the released library |
| Review | Check interface, naming, defaults, restart behavior, and documentation |
| Test | Run the full test suite on simulation and target hardware |
| Version | Apply the version number, update the change log, and tag the source |
| Build | Produce the distributable library file; apply protection or signing if used |
| Publish | Place the file in a controlled repository with restricted write access |
| Adopt | Each project upgrades deliberately, retests, and records the version |

#### Source Control

Store library source in a version control system. PLC source formats vary:

| Format | Version-control friendliness |
| --- | --- |
| Plain-text export (PLCopen XML, `.L5X`, `.st`, SCL source files) | Good: diffs are readable, though XML noise can be heavy |
| Proprietary binary project or library files | Poor: diffs and merges are limited |

Many platforms offer a text-based export or an integrated version-control feature. Use what the platform provides, and tag every release so that the exact source of any deployed version can be recovered.

#### Upgrading a Project to a New Library Version

1. Read the change log and identify breaking changes.
2. Create a backup or branch of the project, including retained data.
3. Switch the reference (or import the new version) in an offline copy.
4. Rebuild and resolve compile errors and warnings.
5. Run the regression tests and simulation.
6. Review the effect on instance data, retained variables, and scan time.
7. Download to a test controller and verify behavior.
8. Schedule the plant change with a rollback plan, and record the new version.

### Libraries for Specific Platforms: Further Notes

#### CODESYS and TwinCAT

- A library project is saved as a `.library` file and can be compiled into a `.compiled-library` file that hides implementation.
- Elements are accessed through the **namespace** (`ACME_Equipment.FB_Motor`). Within a library, elements can be given access scope using properties or visibility rules, where supported.
- **Object-oriented features** (methods, interfaces, inheritance) allow libraries to define abstract device interfaces that projects implement or extend, subject to platform support.
- The **Library Manager** lists referenced libraries, versions, and placeholders.

#### Siemens TIA Portal

- **Types** in a library are versioned. A project instance of a type can be updated to a newer version, with the tool reporting conflicts.
- **Master copies** are unversioned copies of blocks, tags, or devices that are inserted as independent copies.
- A **global library** can be shared between projects. A **project library** is stored within one project.
- Know-how protection can hide block source. The protection model and its limitations are described in the platform documentation.

#### Rockwell Studio 5000

- **Add-On Instructions** encapsulate logic with parameters and local tags, and can carry a revision number, revision note, and vendor information.
- AOIs can be exported and imported as `.L5X` files, and can be **source protected**. Changing a protected AOI requires its source key.
- **User-defined data types** are exported and imported with the project components that use them.
- Importing a newer AOI over an existing one with a different interface can change the data type of the instance tags, which has the memory-layout consequences described under versioning.

### Governance and Organization

| Topic | Practice |
| --- | --- |
| **Ownership** | Assign a named owner or team to each library |
| **Change control** | Require review and approval for every released change |
| **Contribution model** | Define how engineers propose new blocks or fixes |
| **Support policy** | State which versions receive fixes and how long each is supported |
| **Access control** | Restrict write access to the released library repository |
| **Traceability** | Record which library versions are installed on which machines |
| **Validation** | In regulated industries, retain test evidence and approvals for each release |
| **Intellectual property and licensing** | Define license terms for internal and external distribution |
| **Cybersecurity** | Distribute libraries from trusted sources and verify integrity (for example through signatures or checksums where the platform supports them) |

A library with no clear owner tends to fork: each project makes local changes, and the shared version is no longer the real standard.

### Worked Example: A Corporate Motor Library

**Example**

A company builds conveyor lines. Each line has many direct-on-line motors that need identical start, stop, feedback supervision, and run-hour counting. The team creates a library named `ACME_Equipment`, version 1.0.0, with a foundation type, one Function, and one Function Block.

Foundation data types:

```pascal
TYPE E_MotorState :
(
    Stopped  := 0,
    Starting := 1,
    Running  := 2,
    Faulted  := 3
);
END_TYPE

TYPE ST_MotorStatus :
STRUCT
    state    : E_MotorState;
    fault    : BOOL;
    errorId  : INT;
    runSecs  : UDINT;
END_STRUCT
END_TYPE
```

Utility Function:

```pascal
FUNCTION FC_SecsToHours : REAL
VAR_INPUT
    secs : UDINT;
END_VAR

FC_SecsToHours := UDINT_TO_REAL(secs) / 3600.0;
END_FUNCTION
```

The conversion is:

$$H = \frac{t_{s}}{3600}$$

where $t_s$ is the accumulated run time in seconds and $H$ is the run time in hours. For example, $t_s = 54000$ gives $H = 15.0$.

Equipment Function Block:

```pascal
FUNCTION_BLOCK FB_Motor
VAR_INPUT
    cmdStart        : BOOL;
    stopHealthy     : BOOL;
    permissive      : BOOL := FALSE;       (* fail-safe default *)
    feedbackRun     : BOOL;
    faultReset      : BOOL;
    feedbackTimeout : TIME := T#3s;
END_VAR
VAR_OUTPUT
    runCmd : BOOL;
    status : ST_MotorStatus;
END_VAR
VAR
    rtStart  : R_TRIG;
    rtReset  : R_TRIG;
    tonFb    : TON;
    tonTick  : TON;
    runLatch : BOOL;
END_VAR

rtStart(CLK := cmdStart);
rtReset(CLK := faultReset);

IF rtReset.Q AND status.fault THEN
    status.fault   := FALSE;
    status.errorId := 0;
END_IF;

IF NOT stopHealthy OR NOT permissive OR status.fault THEN
    runLatch := FALSE;
ELSIF rtStart.Q THEN
    runLatch := TRUE;
END_IF;

tonFb(IN := runLatch AND NOT feedbackRun, PT := feedbackTimeout);
IF tonFb.Q THEN
    status.fault   := TRUE;
    status.errorId := 3;                   (* feedback failure *)
    runLatch       := FALSE;
END_IF;

runCmd := runLatch;

(* Run-time accumulation: one count per second of confirmed running *)
tonTick(IN := runLatch AND feedbackRun AND NOT tonTick.Q, PT := T#1s);
IF tonTick.Q THEN
    status.runSecs := status.runSecs + 1;
END_IF;

(* State reporting *)
IF status.fault THEN
    status.state := E_MotorState.Faulted;
ELSIF runLatch AND feedbackRun THEN
    status.state := E_MotorState.Running;
ELSIF runLatch THEN
    status.state := E_MotorState.Starting;
ELSE
    status.state := E_MotorState.Stopped;
END_IF;
END_FUNCTION_BLOCK
```

Consumer project referencing the library under the namespace:

```pascal
PROGRAM PRG_Line1
VAR
    mtrInfeed : ACME_Equipment.FB_Motor;
    mtrBelt   : ACME_Equipment.FB_Motor;
END_VAR
VAR_EXTERNAL
    iStartInfeed, iStopInfeedOk, iFbInfeed : BOOL;
    iStartBelt,   iStopBeltOk,   iFbBelt   : BOOL;
    iReset                                 : BOOL;
    qInfeed, qBelt                         : BOOL;
END_VAR

mtrBelt(cmdStart := iStartBelt, stopHealthy := iStopBeltOk,
        permissive := TRUE, feedbackRun := iFbBelt,
        faultReset := iReset, feedbackTimeout := T#5s);

mtrInfeed(cmdStart := iStartInfeed, stopHealthy := iStopInfeedOk,
          permissive := mtrBelt.status.state = ACME_Equipment.E_MotorState.Running,
          feedbackRun := iFbInfeed, faultReset := iReset);

qBelt   := mtrBelt.runCmd;
qInfeed := mtrInfeed.runCmd;
END_PROGRAM
```

Release history:

| Version | Change | Type |
| --- | --- | --- |
| 1.0.0 | Initial release: `FB_Motor`, `FC_SecsToHours`, status types | Major |
| 1.1.0 | Added optional `FB_Motor` input `feedbackTimeout` default review and new `FB_MotorVfd` block | Minor |
| 1.1.1 | Fixed run-hour tick restarting after a fault reset | Patch |
| 2.0.0 | Replaced `errorId` integer with the `E_LibError` enumeration | Major (type change) |

**Output**

Behavior of the consumer project for a scripted sequence, with a 20 ms task. Timeout events can lag by up to one scan.

| Time (s) | Event | `mtrBelt.status.state` | `qBelt` | `mtrInfeed.status.state` | `qInfeed` |
| --- | --- | --- | --- | --- | --- |
| 0.0 | Idle, stop circuits healthy | Stopped | FALSE | Stopped | FALSE |
| 1.0 | Infeed start pulse (belt not running) | Stopped | FALSE | Stopped | FALSE |
| 2.0 | Belt start pulse | Starting | TRUE | Stopped | FALSE |
| 2.4 | Belt feedback arrives | Running | TRUE | Stopped | FALSE |
| 3.0 | Infeed start pulse | Running | TRUE | Starting | TRUE |
| 3.3 | Infeed feedback arrives | Running | TRUE | Running | TRUE |
| 6.0 | Belt stop circuit opens | Stopped | FALSE | Starting | FALSE |

At 6.0 s the infeed loses its permissive one scan after the belt, because the belt block is called first and the infeed reads the belt's already updated state in the same scan. The infeed's run latch drops to FALSE, so its command goes FALSE, while its reported state is `Starting` for that scan only when feedback is already absent. The exact one-scan transient depends on call order, and the intermediate state label is a consequence of the state-reporting logic above. [Inference] The state shown for that scan assumes `feedbackRun` has already fallen for the infeed. Confirm the transient on the target runtime.

The version history shows why release discipline matters. Version 2.0.0 changes `errorId` from an integer to an enumeration, which is a structure member type change. Projects using 1.x that compare `errorId` to integers would fail to compile, and instance data layout changes, so a controlled upgrade is required.

### Common Pitfalls

| Pitfall | Consequence | Remedy |
| --- | --- | --- |
| Copy and paste instead of a library | Fixes and improvements are never shared; copies drift apart | Publish a library and reference it |
| No versioning discipline | Nobody knows which behavior a project depends on | Semantic versions, change log, tagged releases |
| Silent breaking changes | Projects fail or misbehave after an upgrade | Classify changes, keep deprecated elements, major version for breaks |
| Floating or "latest" references in released projects | Rebuilds pick up untested changes | Pin explicit versions |
| Hidden global variables in library blocks | Blocks are not reusable or testable | Pass everything through parameters |
| Direct I/O addresses inside blocks | Block cannot be reused in another hardware layout | Map I/O in the program |
| Unsafe default values on enable inputs | Equipment may start unexpectedly | Fail-safe defaults |
| Changing a block's instance layout without a plan | Retained data lost or instances re-initialized | Plan, back up, test the change procedure |
| Overly large "kitchen-sink" blocks | Hard to test, hard to understand | Single responsibility; compose from smaller blocks |
| Circular library dependencies | Version conflicts, build failures | Layered structure with one-directional dependencies |
| Diamond dependency conflicts | Two libraries require incompatible versions of a third | Align versions; minimize dependencies |
| Weak documentation | Misuse, duplicated effort | Parameter tables, examples, restart notes |
| Untested library releases | Defects propagate to every project | Automated regression suite before release |
| No owner | Library forks and decays | Name an owner and a contribution process |
| Assuming portability across vendors | Rework when migrating | Isolate vendor-specific parts; document supported platforms |
| Ignoring scan-time cost | Many instances overrun the task period | Measure per-instance cost; budget by instance count |
| Protected libraries without a support plan | Cannot debug or recover when the vendor or key holder is unavailable | Escrow the source and keys per policy |

### Design Guidelines

- Design the **interface first**, review it with the intended consumers, and then implement.
- Keep each block **small, cohesive, and instance-safe**: one instance per device, all persistent data inside the instance.
- Make every block **self-documenting** with parameter comments, units, and ranges.
- Use a **common status and error convention** across the whole library.
- Treat the **interface as a public contract** and manage change with versions and deprecation.
- Provide **configuration structures** so that adding a setting does not change the parameter list.
- Include **tests and an example** with every block.
- Keep **vendor-specific code** behind a thin layer so that the portable logic stays portable.
- Measure and publish **resource cost** (memory per instance and execution time class).
- Define the **restart behavior** of each block and document it.
- Automate **build, test, and release** where the toolchain allows.

### Conclusion

Reusable libraries turn proven PLC logic into a shared, controlled asset. A library packages Function Blocks, Functions, data types, and documentation behind stable parameter interfaces, so that every project gets the same tested behavior. Its value depends on disciplined engineering: a layered architecture with one-directional dependencies, interfaces with no hidden globals and fail-safe defaults, semantic versioning with a clear definition of breaking change, explicit dependency management, thorough documentation, a regression test suite, a controlled release and upgrade process, and a named owner. Platforms differ in how they package, version, and reference libraries (CODESYS libraries and placeholders, Siemens versioned types and global libraries, Rockwell Add-On Instructions and exports, and others), and the IEC 61131-3 standard does not define the library format itself, so confirm the mechanisms and limits in the target platform's documentation.

**Related Topics**

- Programs, Functions, and Function Blocks (IEC 61131-3 POU types)
- Input, Output, and In Out Parameters
- Instance Data and Reentrancy
- User-Defined Data Types, Enumerations, and Structures
- Add-On Instructions and Derived Function Blocks
- Siemens Library Types, Master Copies, and Global Libraries
- CODESYS Library Manager, Namespaces, and Placeholders
- PLCopen Standards and Function Block Conventions
- Semantic Versioning and Release Management for PLC Code
- Source Control and Text-Based Export of PLC Projects
- Unit Testing and Simulation Frameworks for PLC Code
- Object-Oriented Programming in IEC 61131-3 (Methods, Interfaces, Inheritance)
- Naming Conventions and Coding Standards
- Online Change, Retained Data, and Library Upgrades