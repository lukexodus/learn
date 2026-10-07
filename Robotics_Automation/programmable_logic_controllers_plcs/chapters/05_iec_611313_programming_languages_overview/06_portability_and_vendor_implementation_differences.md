## Portability and Vendor Implementation Differences


### Overview

IEC 61131-3 defines a common set of programming languages, data types, and **Program Organization Units (POUs)** for Programmable Logic Controllers (PLCs). A POU is the standard's reusable code container: a Program, Function, or Function Block, each with a declaration part and a body written in one of the five languages: Ladder Diagram (LD), Function Block Diagram (FBD), Structured Text (ST), Instruction List (IL), or Sequential Function Chart (SFC). The standard's stated aim is a common vocabulary and mental model across vendors, but it does not guarantee that a project written for one platform will compile or behave identically on another.

**Portability** is the degree to which code, libraries, and engineering knowledge can move between controllers and development environments with limited rework. In practice, portability is layered: skills transfer easily, source text transfers partially, and complete projects (hardware configuration, I/O, motion, safety, visualization) transfer poorly.

**Key Points**

- The standard defines a language and a software model, not a complete runtime, hardware, or engineering tool. Areas it leaves unspecified are filled by vendors.
- Vendors declare compliance to a subset of the standard, often with extensions. Compliance claims are typically documented in an implementation-dependent "compliance table" or similar vendor document. [Unverified: format and completeness of these declarations vary by vendor.]
- Portability is highest for pure logic (functions, algorithms in ST, standard function blocks) and lowest for anything touching hardware, communications, motion, safety, or the vendor's project structure.
- Behavior and syntax may vary by vendor, product, firmware, and tool version. Always consult the target platform's documentation.

### Why Differences Exist

| Source of Difference | Explanation |
| --- | --- |
| Subset compliance | The standard allows implementations to support only some languages, features, and data types, provided they document what is supported |
| Implementation-dependent parameters | The standard explicitly defers certain details (limits, ranges, precision, memory behavior) to the implementer |
| Extensions | Vendors add keywords, data types, instructions, and libraries beyond the standard |
| Legacy heritage | Products predating the standard retain their own conventions (for example, tag-based addressing, proprietary instruction sets) |
| Hardware architecture | Memory maps, I/O models, and task scheduling reflect the controller design |
| Edition adoption | Edition 2 (2003) and Edition 3 (2013) features are adopted at different paces |
| Tooling model | Each IDE has its own project structure, import/export formats, and code generation |

### Portability Layers

```mermaid
flowchart TD
    A[Engineer skills and concepts] -->|Highest portability| B[Language syntax and semantics]
    B --> C[Standard data types and standard library]
    C --> D[User function blocks and functions]
    D --> E[Program structure, tasks, and configuration]
    E --> F[I/O mapping and hardware configuration]
    F --> G[Communications, motion, safety, HMI integration]
    G -->|Lowest portability| H[Complete project and runtime behavior]
```

| Layer | Typical Portability | Notes |
| --- | --- | --- |
| Skills and design patterns | High | Knowledge of POUs, scan cycle, and state machines transfers directly |
| ST algorithm code | Medium to high | Syntax largely shared, with dialect differences |
| Standard function blocks (`TON`, `CTU`, `R_TRIG`) | High | Behavior is defined by the standard, with minor implementation notes |
| Graphical language content | Medium | Depends on editor, import format, and layout handling |
| Tasks and configuration | Low to medium | Some tools hide or restructure configuration syntax |
| I/O and hardware configuration | Low | Vendor-specific |
| Motion, safety, networking | Very low | Typically vendor libraries or dedicated toolchains |

### Language-Level Differences

#### Structured Text

ST is the most portable language because it is plain text, but dialects exist.

| Area | Typical Variation |
| --- | --- |
| Keywords | Extra reserved words or additional statements beyond the standard |
| Operators | Vendor-specific operators, bit access syntax, or compound assignment |
| Comments | Line comments (`//`) are common extensions alongside `(* ... *)` |
| Data types | Support for 64-bit types, `WSTRING`, `LTIME`, and similar varies by edition and product |
| Pointers and references | `POINTER TO`, `REF_TO`, and `ADR()` styles differ, and some platforms lack them |
| String handling | Maximum length, encoding, and function names differ |
| Case and identifier rules | The standard defines case-insensitive identifiers, but vendors add or relax limits |

**Example: Same Intent, Different Dialects**

Standard-style ST:

```iecst
IF Level >= HighLimit THEN
    PumpRun := FALSE;
END_IF;
```

Siemens SCL (a Pascal-like ST implementation) and CODESYS both accept this form, while some environments require explicit type conversion or different data-type names in surrounding declarations. [Unverified: exact acceptance depends on tool version and project settings.]

#### Ladder Diagram

| Area | Typical Variation |
| --- | --- |
| Instruction set | Vendor-specific instructions (for example, proprietary compare, move, or file instructions) |
| Rung structure | Some environments allow multiple output coils or nested branches differently |
| Evaluation order | Rung ordering, and whether output coils may be parallel, differs |
| Set/reset coil naming | Latch and unlatch instruction names differ |
| Edge instructions | Implemented as coils, contacts, or function blocks depending on platform |

#### Function Block Diagram

| Area | Typical Variation |
| --- | --- |
| Execution order | Determined by data flow and, in ambiguous cases, by tool-specific network ordering or manual execution numbers |
| Feedback loops | Handling differs, and some tools require explicit feedback variables |
| Block limits | Maximum blocks or connections per network vary |

#### Sequential Function Chart

| Area | Typical Variation |
| --- | --- |
| Action qualifiers | Some tools support only a subset (`N`, `S`, `R`) |
| Step flags and timers | Naming and access (for example, step active flags, elapsed time) differ |
| Branch evaluation | Priority of selection branches and simultaneous-branch handling differ |
| Language for actions and transitions | Which languages are allowed inside actions varies |

#### Instruction List

IL is deprecated in Edition 3 of the standard, and some vendors have removed or de-emphasized it. Others keep it for legacy compatibility, and some map it to a proprietary statement list. Behavior varies.

### Data Type and Memory Differences

| Topic | Variation |
| --- | --- |
| Integer widths | `LINT`, `ULINT`, and `LWORD` may be missing on smaller controllers |
| Floating point | `LREAL` support and hardware acceleration vary |
| `TIME` resolution | Ranges and resolution (for example, milliseconds versus microseconds) differ |
| Bit access | Syntax such as `Var.0` or `Var.%X0` differs |
| Default initialization | Retained values at cold and warm restart depend on the runtime |
| `RETAIN` and `PERSISTENT` | Storage capacity, restart semantics, and download behavior differ |
| Arrays | Maximum dimensions, indexing rules, and dynamic array support vary |
| Structures and alignment | Memory layout and padding may differ, which matters for communications and data exchange |
| Endianness | Byte order in raw memory maps can differ between platforms |

**Key Points**

- Never assume the in-memory layout of a structure is identical across platforms. Serialize data explicitly when exchanging it with other systems.
- Integer overflow, division, and conversion behavior for out-of-range values may be implementation dependent. [Unverified: check the target platform's documented behavior for overflow and implicit conversion.]

### Addressing, I/O, and Tag Models

The standard defines direct addresses (`%IX0.0`, `%QW4`, `%MD20`) and the `AT` keyword to bind variables to them. Vendors diverge in how they handle hardware access.

| Vendor Style | Description |
| --- | --- |
| Address-centric | Programs use direct addresses or symbolic aliases mapped to them, as in traditional Siemens-style absolute addressing |
| Tag-centric | Variables are the primary abstraction, with I/O modules exposing tags, as in Rockwell-style controllers |
| Hybrid | Symbolic variables mapped to hardware via a configuration editor, as in CODESYS-based platforms |

```mermaid
flowchart LR
    S[Standard: %IX0.0 with AT keyword] --> V1[Address-centric platform: absolute or symbolic address tables]
    S --> V2[Tag-centric platform: module tags and controller-scoped tags]
    S --> V3[Hybrid platform: I/O mapping editor binds variables to channels]
```

**Best Practice:** confine hardware-specific addressing to a thin top-level layer, and keep reusable function blocks free of direct addresses so they remain portable.

### Program Structure and Terminology Mapping

Vendors often use different names for the same standard concept. The mapping below is approximate, and equivalence is not exact.

| IEC 61131-3 Concept | Siemens (TIA Portal) | Rockwell (Studio 5000) | CODESYS-Based |
| --- | --- | --- | --- |
| Program | Organization Block (OB) | Program in a Task | Program (PRG) |
| Function | Function (FC) | No exact equivalent; user logic is typically routines or add-on instructions | Function (FUN) |
| Function Block | Function Block (FB) with instance data block | Add-On Instruction (AOI) | Function Block (FB) |
| Task | OB with cyclic interrupt or main cycle | Task (continuous, periodic, event) | Task (cyclic, event, freewheeling) |
| Global variables | Global data block (DB) or PLC tags | Controller-scoped tags | Global Variable List (GVL) |
| Structure | UDT or PLC data type | User-defined data type | STRUCT |

[Unverified: mappings are simplifications, and product families and versions within one vendor may differ.]

### Language Support by Vendor Family (Illustrative)

| Vendor Family | LD | FBD | ST | IL | SFC |
| --- | --- | --- | --- | --- | --- |
| CODESYS-based | Yes | Yes | Yes | Yes (legacy) | Yes |
| Siemens TIA Portal | LAD | FBD | SCL | STL (product dependent) | GRAPH (product dependent) |
| Rockwell Studio 5000 | Ladder | FBD | Structured Text | No | SFC |
| Beckhoff TwinCAT 3 | Yes | Yes | Yes | Yes (legacy) | Yes |

[Unverified: language availability depends on controller model, license, and software version. Confirm against current vendor documentation.]

### Standard Library Differences

Standard function blocks and functions are the most reliably portable parts of the standard, but variations exist.

| Item | Typical Variation |
| --- | --- |
| Timers (`TON`, `TOF`, `TP`) | Parameter and output naming matches the standard in most tools, but timing resolution, maximum time, and behavior on very short presets vary |
| Counters (`CTU`, `CTD`, `CTUD`) | Counter data type (`INT` versus `DINT`) and count limits differ |
| Edge detection (`R_TRIG`, `F_TRIG`) | Implemented as function blocks, coil types, or instructions |
| String functions | Names, index base, and maximum lengths differ |
| Math functions | Some environments omit or rename functions such as `TRUNC`, `EXPT`, or `LIMIT` |
| Date and time functions | Availability and naming differ |

A standard timer call is written the same in many tools:

```iecst
TonInst(IN := Enable, PT := T#5s);
Done := TonInst.Q;
```

Even so, verify timer accuracy, task-cycle dependence, and behavior when the call is skipped. Timers are evaluated each time they are executed, so accuracy is bounded by the task cycle time.

### Vendor Extensions Beyond the Standard

| Extension Area | Examples |
| --- | --- |
| Object-oriented features | Methods, interfaces, inheritance, properties (Edition 3), supported to varying degrees |
| Pointers and dynamic memory | Address-of operators, dereferencing, dynamic allocation in some runtimes |
| Namespaces and libraries | Library managers with versioning and placeholders |
| Motion and drives | PLCopen Motion Control function blocks or proprietary motion libraries |
| Safety programming | Certified safety languages and libraries with restricted subsets |
| Communications | Vendor libraries for fieldbus, OPC UA, MQTT, or proprietary protocols |
| Visualization | Integrated HMI or visualization editors |
| Version control | Text-based project formats or binary project files |

**Key Points**

- Extensions improve productivity but tie a project to a vendor. Wrap extension use behind interfaces to contain lock-in.
- Safety-related code often has to meet a restricted language subset and toolchain certification, which limits portability further. [Unverified: certification requirements depend on the standard applied and the certifying body.]

### Exchange Formats and Migration Tools

| Mechanism | Purpose | Limitations |
| --- | --- | --- |
| **PLCopen XML** (IEC 61131-3 XML schema) | Vendor-neutral export and import of POUs, data types, and some project elements | Support and completeness vary by tool, and vendor extensions may be lost |
| Plain text export of ST | Move algorithms between tools | Requires manual adaptation of declarations and library calls |
| Library packaging | Distribute reusable function blocks | Library formats are usually vendor specific |
| AutomationML and similar engineering exchange | Exchange plant and engineering data | Focus is on engineering models, not executable logic |
| Vendor conversion utilities | Assist migration from legacy platforms | Often incomplete, and results need review and retesting |

```mermaid
flowchart TD
    A[Source project on Vendor A] --> B[Export POUs and types as PLCopen XML or ST text]
    B --> C[Import into Vendor B tool]
    C --> D{Compile clean?}
    D -- No --> E[Replace unsupported instructions and types, adapt declarations]
    E --> C
    D -- Yes --> F[Rebuild I/O mapping, tasks, and configuration]
    F --> G[Re-verify timing, retention, and edge behavior]
    G --> H[Full functional testing and commissioning]
```

### Behavioral Differences That Cause Bugs After Porting

| Behavior | Risk |
| --- | --- |
| Scan and task model | Task priorities, cycle times, and I/O update timing differ, altering when values change |
| I/O image handling | Inputs may be latched at scan start, or accessed directly, depending on platform |
| Rung and network evaluation order | Values read before or after being written change results |
| Initialization at startup | Cold versus warm start values differ, and `RETAIN` behavior differs |
| Timer and counter semantics | Edge cases at zero presets, reset priority, and overflow |
| Arithmetic | Integer overflow, saturation, division by zero, and floating point special values |
| String truncation | Behavior when a string exceeds its declared length |
| Array bounds | Runtime bounds checking may be on, off, or optional |
| Online change | Whether and how logic can be modified while running, and effect on variable values |
| Watchdog and fault handling | Which faults stop the CPU, and which are recoverable |

### Portability Strategies

**Design Practices**

- Program to the standard subset that the target platforms share, and record the assumptions.
- Keep business logic in **functions and function blocks** with clear typed interfaces, and keep I/O, communications, and hardware access in a thin adapter layer.
- Prefer ST for algorithms and reusable libraries, since text is easiest to transfer and review.
- Avoid direct addresses and vendor-specific instructions inside reusable function blocks.
- Use explicit type conversions rather than relying on implicit conversion.
- Do not rely on structure memory layout or byte order. Serialize data for external exchange.
- Wrap vendor extensions (pointers, proprietary libraries, motion) behind your own interface function blocks.
- Initialize every variable explicitly, and avoid depending on default or retained values.
- Define project-wide naming and coding conventions, for example PLCopen coding guidelines.

**Architecture Pattern**

```mermaid
flowchart TD
    A[Portable application layer: standard-only function blocks and functions] --> B[Abstraction interface: device and hardware function blocks]
    B --> C1[Vendor A adapter: I/O, comms, motion]
    B --> C2[Vendor B adapter: I/O, comms, motion]
    C1 --> D1[Vendor A hardware]
    C2 --> D2[Vendor B hardware]
```

**Example: Portable Function Block with Adapter Separation**

Portable core (no addresses, no vendor calls):

```iecst
FUNCTION_BLOCK ValveCtrl
VAR_INPUT
    OpenReq   : BOOL;
    CloseReq  : BOOL;
    OpenFbk   : BOOL;
    CloseFbk  : BOOL;
    TravelTmo : TIME := T#10s;
END_VAR
VAR_OUTPUT
    OpenCmd   : BOOL;
    CloseCmd  : BOOL;
    Fault     : BOOL;
END_VAR
VAR
    TravelTmr : TON;
END_VAR

OpenCmd  := OpenReq AND NOT CloseReq AND NOT Fault;
CloseCmd := CloseReq AND NOT OpenReq AND NOT Fault;

TravelTmr(IN := (OpenCmd AND NOT OpenFbk) OR (CloseCmd AND NOT CloseFbk), PT := TravelTmo);
IF TravelTmr.Q THEN
    Fault := TRUE;
END_IF;
IF NOT OpenReq AND NOT CloseReq THEN
    Fault := FALSE;
END_IF;
END_FUNCTION_BLOCK
```

Platform-specific mapping (kept in the top-level program of each project):

```iecst
PROGRAM Main
VAR
    V101 : ValveCtrl;
    V101_OpenCmd_Out AT %QX0.0 : BOOL;
    V101_CloseCmd_Out AT %QX0.1 : BOOL;
    V101_OpenFbk_In  AT %IX0.0 : BOOL;
    V101_CloseFbk_In AT %IX0.1 : BOOL;
END_VAR

V101(OpenReq := HMI_Open, CloseReq := HMI_Close,
     OpenFbk := V101_OpenFbk_In, CloseFbk := V101_CloseFbk_In);
V101_OpenCmd_Out  := V101.OpenCmd;
V101_CloseCmd_Out := V101.CloseCmd;
END_PROGRAM
```

Only the `Main` program changes when the hardware changes. The `ValveCtrl` block moves unchanged, subject to verifying timer behavior on the new platform.

### Portability Assessment Checklist

| Check | Question |
| --- | --- |
| Language coverage | Are all languages and edition features used supported on the target? |
| Data types | Are all types (for example, `LINT`, `LREAL`, `WSTRING`, `LTIME`) available? |
| Library dependencies | Which vendor libraries and instructions must be replaced? |
| Addressing | Is hardware access isolated from reusable code? |
| Timing | Do task cycle times and timer resolution meet requirements? |
| Retention | How much retentive memory is available, and how does it behave on download and restart? |
| Initialization | Does startup behavior match assumptions? |
| Safety | Do safety functions require a certified toolchain and restricted language subset? |
| Communications | Are protocol libraries and drivers available? |
| Testing | Is there a regression test plan (simulation, unit tests, factory acceptance test)? |

### Common Pitfalls

- Assuming "IEC 61131-3 compliant" means a project can be recompiled on another vendor's tool without changes.
- Embedding vendor-specific instructions, addresses, and libraries throughout the application logic.
- Trusting automatic conversion or import tools without complete retesting.
- Ignoring differences in scan model, I/O update timing, and rung or network evaluation order.
- Relying on default initialization, retained values, or structure layout.
- Overlooking that safety, motion, and communications code rarely port at all.
- Migrating logic without migrating the documentation, naming standards, and test evidence.
- Assuming that Edition 3 features (object orientation, `REF_TO`, `PERSISTENT`) exist on every target.

**Conclusion**

IEC 61131-3 delivers real portability of concepts, skills, and well-isolated logic, but it does not deliver plug-and-play portability of whole projects. Differences in subset compliance, data types, addressing, task models, libraries, and tooling mean that porting is an engineering activity requiring assessment, adaptation, and full retesting. The most effective approach is to isolate portable logic in standard-only functions and function blocks, confine hardware and vendor extensions to thin adapter layers, and use exchange formats such as PLCopen XML where supported.

**Related Topics**

- PLCopen XML schema and import/export workflows
- PLCopen coding guidelines and portability rules
- Edition 3 object-oriented extensions and vendor support
- Scan cycle, task configuration, and I/O update models across platforms
- Vendor terminology mapping (Siemens FC/FB/DB/OB, Rockwell AOI and routines, CODESYS POUs)
- Migration planning from legacy PLCs (assessment, conversion, testing)
- PLCopen Motion Control function blocks
- Safety PLC programming restrictions and certification
- Unit testing and simulation for PLC code