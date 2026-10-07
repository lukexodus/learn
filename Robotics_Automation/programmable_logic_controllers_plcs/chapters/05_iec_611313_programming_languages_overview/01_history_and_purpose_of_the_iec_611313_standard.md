## History and Purpose of the IEC 61131-3 Standard


### Overview

**IEC 61131-3** is the third part of the international **IEC 61131** standard series for Programmable Logic Controllers (PLCs). It defines the **programming languages**, **software model**, and **program organization units** used to write control software for PLCs and related industrial automation devices. Its central purpose is to give the industry a common, vendor-neutral way to structure and express control programs, so that skills, code, and tools are portable and reusable across platforms.

The standard is published by the **International Electrotechnical Commission (IEC)**, developed by IEC Technical Committee 65 (Industrial-process measurement, control and automation), Subcommittee 65B, and its working group responsible for PLC languages. It has also been adopted as a European standard (EN 61131-3) and by many national standards bodies. The standard is the basis for the **PLCopen** organization's certification and XML exchange work.

**Key Points**

- IEC 61131-3 standardizes **five programming languages** (LD, FBD, ST, IL, SFC), a **type system**, and a **software model** for PLC programs.
- It emerged in response to a fragmented market in which every vendor had a proprietary language, instruction set, and toolchain.
- The first edition was published in 1993; later editions were published in 2003 and 2013.
- It standardizes the **language and software model**, not the hardware, so conformance is partial and vendor-specific extensions are common.
- Vendor implementations differ in supported features, syntax details, and tooling; always verify against the target platform's documentation.

---

### The Problem Before Standardization

Before the 1990s, PLC programming was dominated by manufacturer-specific environments.

| Characteristic | Pre-standard situation |
| --- | --- |
| Languages | Each vendor defined its own ladder dialect, mnemonic list, and function set |
| Instruction sets | Same function (for example, a timer) named and behaving differently across brands |
| Data addressing | Fixed, hardware-oriented addresses (for example, input words and numbered data files) rather than named, typed variables |
| Program structure | Little support for modular, reusable code; large flat programs were common |
| Tools | Proprietary programming terminals, later proprietary PC software |
| Portability | Programs could not be moved between brands without a manual rewrite |
| Training | Engineers relearned each vendor's environment |

**Consequences for industry:**

1. **High training and maintenance cost.** Plants using multiple brands needed several sets of skills and tools.
2. **Vendor lock-in.** Migration to another platform meant rewriting the entire application.
3. **Limited software engineering practice.** Absent structured data types and reusable blocks, code quality and reuse were difficult.
4. **Poor interoperability.** Exchanging program logic between tools or organizations was impractical.

---

### Historical Timeline

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 300" width="720" height="300" font-family="sans-serif" font-size="12">
<text x="360" y="22" text-anchor="middle" font-weight="bold">IEC 61131-3 Timeline (svg_diagram)</text>
<line x1="40" y1="150" x2="680" y2="150" stroke="#333" stroke-width="3" />
<circle cx="70" cy="150" r="7" fill="#b6d4f4" stroke="#333" />
<text x="70" y="130" text-anchor="middle" font-weight="bold">1968</text>
<text x="70" y="180" text-anchor="middle">First PLC</text>
<text x="70" y="195" text-anchor="middle">concept (GM)</text>
<circle cx="190" cy="150" r="7" fill="#b6d4f4" stroke="#333" />
<text x="190" y="130" text-anchor="middle" font-weight="bold">1979</text>
<text x="190" y="180" text-anchor="middle">IEC SC 65A</text>
<text x="190" y="195" text-anchor="middle">PLC work begins</text>
<circle cx="310" cy="150" r="7" fill="#b6f4c6" stroke="#333" />
<text x="310" y="130" text-anchor="middle" font-weight="bold">1993</text>
<text x="310" y="180" text-anchor="middle">IEC 1131-3</text>
<text x="310" y="195" text-anchor="middle">1st edition</text>
<circle cx="430" cy="150" r="7" fill="#f4e0b6" stroke="#333" />
<text x="430" y="130" text-anchor="middle" font-weight="bold">1992-2003</text>
<text x="430" y="180" text-anchor="middle">Renumbered</text>
<text x="430" y="195" text-anchor="middle">61131; 2nd ed. 2003</text>
<circle cx="560" cy="150" r="7" fill="#f4b6b6" stroke="#333" />
<text x="560" y="130" text-anchor="middle" font-weight="bold">2013</text>
<text x="560" y="180" text-anchor="middle">3rd edition</text>
<text x="560" y="195" text-anchor="middle">OOP, namespaces</text>

<text x="360" y="260" text-anchor="middle" font-size="11">Dates approximate for the early phase; verify edition details against IEC publications</text>

</svg>

#### Phase 1: Origins of the PLC (late 1960s to 1970s)

The PLC originated from a 1968 specification by General Motors' Hydra-Matic division, seeking a solid-state, reprogrammable replacement for hard-wired relay panels. Early products (for example, the Modicon 084 and Allen-Bradley PDQ-II) were programmed in **relay ladder logic**, deliberately resembling electrical schematics so electricians could adopt them. This lineage explains why Ladder Diagram remains the most recognized PLC language.

#### Phase 2: Fragmentation (1970s to 1980s)

As PLCs gained microprocessors, memory, and arithmetic capability, each vendor extended its language differently. Function blocks, statement lists, and high-level text languages appeared, but with no common definition.

#### Phase 3: Standardization Effort (1979 to 1993)

The IEC began work on PLC standardization in 1979 in the subcommittee that later became SC 65B. The resulting series was originally numbered **IEC 1131** and later renumbered **IEC 61131** as part of an IEC-wide numbering change (the 60000 offset). The standard was developed in parts:

| Part | Title (summary) | Scope |
| --- | --- | --- |
| 61131-1 | General information | Definitions, terminology, basic concepts |
| 61131-2 | Equipment requirements and tests | Hardware, environmental and electrical requirements |
| 61131-3 | Programming languages | Languages, data types, software model |
| 61131-4 | User guidelines | Application and selection guidance |
| 61131-5 | Communications | Messaging services for PLC communications |
| 61131-6 | Functional safety | PLCs used in safety-related functions |
| 61131-7 | Fuzzy control programming | Fuzzy logic function blocks |
| 61131-8 | Guidelines for language implementation | Implementer advice for Part 3 |
| 61131-9 | Single-drop digital communication interface for small sensors and actuators (IO-Link) | Point-to-point sensor/actuator communication |
| 61131-10 | PLC open XML exchange format | XML-based program exchange (in more recent publications) |

Part list and titles are summarized from general knowledge of the series; part numbering and availability should be verified against the current IEC catalog.

Part 3 was the first to be finalized in usable form. **IEC 1131-3 was published in 1993** and drew on the best-established practices of several major vendors, as well as on existing standards such as IEC 848 (Grafcet-based function charts) for sequential control.

#### Phase 4: Adoption and Second Edition (1993 to 2003)

Uptake grew slowly at first, then accelerated as PC-based development tools and soft-PC runtimes made standards-based platforms commercially attractive. Vendors such as those behind CODESYS, ISaGRAF, and others built IEC-based environments and often licensed them to many controller manufacturers, spreading the languages widely.

**PLCopen**, an independent, vendor-neutral association founded in 1992, promoted the standard, defined **conformance levels** (base level, reusability level, conversion level, and later portability), and produced supplementary specifications.

The **second edition (2003)** refined and clarified the first:

- Added the `REAL`-related and other data-type clarifications, including `LREAL` and additional integer types (`SINT`, `LINT`, unsigned variants, and others).
- Added **references** (`REF_TO`) in later revisions and clarified structured data handling.
- Clarified function block semantics, including improved edge-detection and function block input/output handling.
- Enhanced `FUNCTION` and `FUNCTION_BLOCK` behavior definitions and extensibility of standard functions.
- Introduced the concept of standard function overloads (generic functions) more fully.

[Inference: the exact set of additions per edition is summarized from general knowledge; consult the published edition texts for authoritative lists.]

#### Phase 5: Third Edition (2013)

The **third edition (2013)** modernized the standard, notably by adding:

| Addition | Description |
| --- | --- |
| **Object-oriented programming (OOP)** | Classes, methods, interfaces, inheritance, and polymorphism as extensions to function blocks |
| **Namespaces** | Grouping of types and POUs to prevent name collisions in large projects and libraries |
| **Additional data types** | Types such as `LTIME`, `LDATE`, `LTOD`, `LDT`, and `WSTRING`/`WCHAR` handling for wide characters |
| **References and pointers** | `REF_TO`-style typed references (a safer alternative to raw pointers) |
| **Type-generic features** | Improved overloading, generic functions, and conversion rules |
| **Refined variable and initialization handling** | Clarified `VAR` sections and constant/initial value rules |
| **Improved textual and graphical syntax** | Clarifications of ST, LD, FBD, and SFC syntax and semantics |

Compliance with the third edition is uneven across vendors: many products support some OOP or namespace features and omit others.

---

### Purpose and Goals of the Standard

| Goal | Description |
| --- | --- |
| **Common language set** | A defined family of five languages so engineers can move between platforms |
| **Portability** | Programs written to the standard can, in principle, be moved between compliant systems with limited changes |
| **Reusability** | Reusable **Program Organization Units (POUs)** and libraries reduce duplicated effort |
| **Modularity and structure** | Functions, function blocks, and programs support hierarchical, decomposed design |
| **Strong typing and named variables** | Symbolic, typed variables replace raw hardware addresses, reducing errors |
| **Language interoperability** | Different languages can be combined in one project (for example, ST inside an SFC step) |
| **Reduced training cost** | A common model lowers the barrier to switching vendors |
| **Foundation for tooling** | Enables consistent editors, simulators, testing, and code-exchange formats |
| **Support for modern engineering** | Version control, libraries, and increasingly object-oriented design |

**Important limitation:** The standard defines *languages and semantics*, not a complete execution or hardware environment. Real portability is limited by vendor-specific I/O configuration, task and scheduling models, communications libraries, and proprietary extensions.

---

### Scope of Part 3: What It Defines

IEC 61131-3 defines the following:

1. **Common elements**
   - Data types (elementary and derived)
   - Variables, scope, and declarations
   - Program Organization Units (POUs)
   - The **configuration model** (configuration, resource, task, program)
2. **Textual languages**
   - **Structured Text (ST)**
   - **Instruction List (IL)** (deprecated in the third edition)
3. **Graphical languages**
   - **Ladder Diagram (LD)**
   - **Function Block Diagram (FBD)**
4. **Sequencing**
   - **Sequential Function Chart (SFC)**, an organizational element rather than a purely stand-alone language, that structures actions and transitions

Instruction List was marked **deprecated** in the third edition, meaning that it remains documented but is not recommended for new work and may be removed in future editions. Many vendors still support it.

---

### The Five Languages at a Glance

| Language | Type | Origin / lineage | Typical use |
| --- | --- | --- | --- |
| **Ladder Diagram (LD)** | Graphical | Relay ladder schematics | Discrete logic, interlocks, maintenance-friendly rungs |
| **Function Block Diagram (FBD)** | Graphical | Signal-flow and process-control block diagrams | Analog processing, continuous control, signal chains |
| **Structured Text (ST)** | Textual | Pascal-like high-level language | Algorithms, math, loops, data handling, complex logic |
| **Instruction List (IL)** | Textual | Assembly-like mnemonics | Legacy, compact code (deprecated) |
| **Sequential Function Chart (SFC)** | Graphical / structural | Grafcet (IEC 60848), Petri-net concepts | Sequential processes, state machines, batch |

**Same logic in three languages** (motor seal-in with stop):

*Structured Text:*

```pascal
bMotor := (bStart OR bMotor) AND NOT bStop;
```

*Instruction List (deprecated):*



```
LD    bStart
OR    bMotor
ANDN  bStop
ST    bMotor
```

*Ladder Diagram (description):* A normally open `bStart` contact in parallel with a normally open `bMotor` contact, in series with a normally closed `bStop` contact, driving the `bMotor` coil.

*Function Block Diagram (description):* An `OR` block taking `bStart` and `bMotor`, feeding an `AND` block whose second input is `bStop` negated, with the output assigned to `bMotor`.

---

### The Software Model

One of the standard's most influential contributions is a hierarchical **software model** that organizes control software.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 680 320" width="680" height="320" font-family="sans-serif" font-size="12">
<text x="340" y="22" text-anchor="middle" font-weight="bold">IEC 61131-3 Software Model (svg_diagram)</text>
<rect x="30" y="40" width="620" height="260" rx="8" fill="#f2f2f2" stroke="#333" />
<text x="50" y="60" font-weight="bold">Configuration (whole controller / system)</text>
<rect x="50" y="75" width="580" height="210" rx="8" fill="#e4eefb" stroke="#333" />
<text x="70" y="95" font-weight="bold">Resource (processing unit / CPU)</text>
<rect x="70" y="110" width="250" height="60" rx="6" fill="#b6f4c6" stroke="#333" />
<text x="195" y="135" text-anchor="middle" font-weight="bold">Task (cyclic / event)</text>
<text x="195" y="153" text-anchor="middle">interval, priority</text>
<rect x="360" y="110" width="250" height="60" rx="6" fill="#f4e0b6" stroke="#333" />
<text x="485" y="135" text-anchor="middle" font-weight="bold">Global variables</text>
<text x="485" y="153" text-anchor="middle">shared data, I/O mapping</text>
<rect x="70" y="190" width="160" height="80" rx="6" fill="#f4b6b6" stroke="#333" />
<text x="150" y="215" text-anchor="middle" font-weight="bold">Program</text>
<text x="150" y="233" text-anchor="middle">(POU, main logic)</text>
<rect x="250" y="190" width="160" height="80" rx="6" fill="#f4b6b6" stroke="#333" />
<text x="330" y="215" text-anchor="middle" font-weight="bold">Function Block</text>
<text x="330" y="233" text-anchor="middle">(state + behavior)</text>
<rect x="430" y="190" width="180" height="80" rx="6" fill="#f4b6b6" stroke="#333" />
<text x="520" y="215" text-anchor="middle" font-weight="bold">Function</text>
<text x="520" y="233" text-anchor="middle">(stateless, one result)</text>
</svg>

| Element | Role |
| --- | --- |
| **Configuration** | The complete control system, including all resources and global data |
| **Resource** | A processing unit (typically one CPU) capable of executing programs |
| **Task** | Defines *when* programs run: cyclically at an interval, on an event, or continuously, with a priority |
| **Program** | The top-level POU assigned to a task |
| **Function Block (FB)** | A POU with internal state (instances retain data between calls), such as timers, counters, PID |
| **Function (FUN)** | A stateless POU that returns a result from its inputs (for example, `ABS`, `SQRT`) |
| **Global variables** | Data visible across programs within a configuration or resource |

This model separates **what** the logic does (POUs) from **when** it executes (tasks) and **where** it runs (resources).

**Structured Text example of a configuration** (syntax as defined by IEC 61131-3; vendors often replace this with an IDE-based configuration UI):

```pascal
CONFIGURATION PlantController
    RESOURCE Cpu1 ON PLC
        TASK FastTask (INTERVAL := T#10ms, PRIORITY := 1);
        TASK SlowTask (INTERVAL := T#100ms, PRIORITY := 5);
        PROGRAM Motion  WITH FastTask : MotionControl;
        PROGRAM Process WITH SlowTask : ProcessControl;
    END_RESOURCE
END_CONFIGURATION
```

---

### Program Organization Units (POUs) in Practice

**Function example:**

```pascal
FUNCTION Clamp : REAL
VAR_INPUT
    rValue : REAL;
    rMin   : REAL;
    rMax   : REAL;
END_VAR

IF rValue < rMin THEN
    Clamp := rMin;
ELSIF rValue > rMax THEN
    Clamp := rMax;
ELSE
    Clamp := rValue;
END_IF;
END_FUNCTION
```

**Function block example:**

```pascal
FUNCTION_BLOCK FB_Counter
VAR_INPUT
    bPulse : BOOL;
    bReset : BOOL;
END_VAR
VAR_OUTPUT
    iCount : INT;
END_VAR
VAR
    bPrev : BOOL;   // Internal state retained between calls
END_VAR

IF bReset THEN
    iCount := 0;
ELSIF bPulse AND NOT bPrev THEN
    iCount := iCount + 1;
END_IF;
bPrev := bPulse;
END_FUNCTION_BLOCK
```

Each instance of `FB_Counter` keeps its own `bPrev` and `iCount`, illustrating the key difference from stateless functions.

---

### Key Concepts Introduced or Standardized

| Concept | Benefit |
| --- | --- |
| **Named, typed variables** | Readable code; the compiler catches type mismatches |
| **Variable scope sections** | `VAR_INPUT`, `VAR_OUTPUT`, `VAR_IN_OUT`, `VAR`, `VAR_GLOBAL`, `VAR_EXTERNAL`, `VAR_CONSTANT` clarify data flow |
| **Standard function blocks** | Timers (`TON`, `TOF`, `TP`), counters (`CTU`, `CTD`, `CTUD`), edge detectors (`R_TRIG`, `F_TRIG`), bistables (`SR`, `RS`) have consistent behavior |
| **Derived data types** | Arrays, structures, enumerations, and subranges enable modeling of equipment |
| **Direct addressing syntax** | `%IX0.0`, `%QW4`, `%MD10` for I/O and memory locations, mapped to symbols |
| **Language mixing** | SFC steps and actions can be written in ST, LD, or FBD |
| **Task-based execution** | Cyclic and event-driven scheduling defined at the software-model level |

**Direct address notation example:**

| Address | Meaning |
| --- | --- |
| `%IX0.0` | Input, bit, byte 0, bit 0 |
| `%QX1.3` | Output, bit, byte 1, bit 3 |
| `%IW2` | Input word at byte offset 2 |
| `%QD8` | Output double word at byte offset 8 |
| `%MW10` | Memory word at byte offset 10 |

Symbolic variable names are preferred in modern practice, with direct addresses confined to I/O mapping.

---

### PLCopen and the Ecosystem

**PLCopen**, an independent vendor- and product-neutral association, complements the standard.

| Contribution | Description |
| --- | --- |
| **Conformance levels** | Defined levels such as Base Level, Reusability Level, Conversion Level, and Portability Level that describe how much of the standard a product supports |
| **PLCopen XML** | A vendor-neutral XML schema (TC6) for exchanging IEC 61131-3 programs between tools |
| **Motion Control function blocks** | Standardized blocks (for example, `MC_MoveAbsolute`, `MC_Power`) for servo and drive control |
| **Safety function blocks** | Standardized blocks for safety-related functions (for example, emergency stop, two-hand control) |
| **Coding guidelines** | Recommendations for naming, structure, and quality |

**Major implementation ecosystems** (representative, not exhaustive):

| Ecosystem | Notes |
| --- | --- |
| CODESYS-based runtimes | A widely licensed IEC 61131-3 development system used by many controller vendors |
| Beckhoff TwinCAT 3 | PC-based control with IEC 61131-3 and OOP extensions |
| Siemens TIA Portal | LAD, FBD, SCL (ST-like), STL (IL-like), and GRAPH (SFC-like), with Siemens-specific extensions |
| Rockwell Studio 5000 | Ladder, FBD, ST, and SFC, with vendor-specific tag and instruction models |
| Schneider Electric (EcoStruxure Control Expert, Machine Expert) | IEC 61131-3 languages with vendor extensions |
| Open-source and portable runtimes | Projects such as OpenPLC and 4diac (which relates to the related IEC 61499 standard) |

Conformance and naming differ across vendors. For example, Siemens uses **SCL** for a Structured Text-compatible language and **STL** for a statement-list language.

---

### Relationship to Other Standards

| Standard | Relationship |
| --- | --- |
| **IEC 61131-1, -2** | General information and hardware/equipment requirements for PLCs |
| **IEC 61131-6** | Functional safety requirements for PLCs |
| **IEC 60848 (Grafcet)** | Basis for the SFC language's step-transition model |
| **IEC 61499** | Event-driven function block architecture for distributed control; a separate, complementary standard, not a revision of 61131-3 |
| **IEC 61508 / IEC 62061 / ISO 13849** | Functional safety frameworks that influence how safety logic is programmed and validated |
| **IEC 62443** | Industrial cybersecurity, increasingly relevant to programmable controllers |
| **IEC 61511** | Functional safety for process-industry safety instrumented systems |
| **OPC UA (IEC 62541)** | Information-modeling and communications standard commonly used to expose PLC data |

---

### Benefits Realized and Limitations

| Benefits | Limitations |
| --- | --- |
| Common concepts reduce retraining across brands | Full portability is rare because of vendor extensions |
| Structured, modular design supports large projects | Conformance is partial; each vendor implements a subset |
| Libraries and reusable blocks improve productivity | I/O configuration, hardware, and communications remain proprietary |
| Multi-language support matches each task to a suitable language | Behavioral differences (task scheduling, initialization, overflow) still vary |
| Foundation for modern tooling (version control, unit testing, XML exchange) | Legacy code bases may predate or partially follow the standard |
| Alignment with software-engineering practice (OOP in 3rd edition) | Adoption of newer features (OOP, namespaces) is uneven |

**Practical guidance:**

1. Treat IEC 61131-3 as a **common foundation**, and plan for platform-specific adaptation during any migration.
2. Prefer standard functions and function blocks where portability matters, isolating vendor-specific code in wrapper layers.
3. Verify supported languages, data types, and third-edition features for each target controller.

---

### Evolution Summary

```mermaid
flowchart LR
    A[1960s-70s: Relay ladder PLCs] --> B[1980s: Vendor-specific languages]
    B --> C[1979-1993: IEC standardization effort]
    C --> D[1993: 1st edition]
    D --> E[2003: 2nd edition]
    E --> F[2013: 3rd edition: OOP, namespaces]
    F --> G[Ongoing: PLCopen XML, IEC 61499 convergence, IT and cloud integration]
```

**Comparison of editions:**

| Aspect | 1st edition (1993) | 2nd edition (2003) | 3rd edition (2013) |
| --- | --- | --- | --- |
| Core languages | LD, FBD, ST, IL, SFC | Same, with clarifications | Same; IL deprecated |
| Data types | Elementary and derived | Expanded integer and real types | Long time/date types, wide-character support, references |
| Program structure | Functions, FBs, programs | Refined semantics | Adds classes, methods, interfaces, namespaces |
| Object orientation | None | None | Introduced |
| Emphasis | Establish common model | Clarify and extend | Modernize toward software-engineering practice |

Edition contents are summarized at a high level; consult the published standard texts for authoritative detail.

---

### Modern Context and Trends

- **PC-based and soft PLCs:** IEC 61131-3 runtimes run on industrial PCs and embedded Linux, blurring the line between PLCs and general-purpose computers.
- **Object-oriented and component-based design:** Third-edition OOP features support reusable machine modules.
- **Text-centric development:** Growing use of Structured Text with version control, code review, and automated testing.
- **IT/OT convergence:** Integration with OPC UA, MQTT, and cloud services extends the controller's role beyond local control.
- **IEC 61499:** An event-driven, distributed function block standard, frequently discussed alongside IEC 61131-3 for distributed automation.
- **Virtual PLCs and containerization:** Emerging approaches host IEC 61131-3 runtimes in virtualized or containerized environments [Speculation: maturity and adoption vary widely across vendors and industries].

---

### Practical Exercise

**Task:** Identify how the standard's goals appear in a small project.

A packaging line has a conveyor motor, a jam sensor, and an alarm horn. Design the software using the standard's concepts.

**Step 1 — Model the data (typed, named variables and a derived type).**

```pascal
TYPE ST_Conveyor :
STRUCT
    bRunCmd  : BOOL;
    bJam     : BOOL;
    bFault   : BOOL;
END_STRUCT
END_TYPE
```

**Step 2 — Write a reusable function block (modularity, reusability).**

```pascal
FUNCTION_BLOCK FB_ConveyorControl
VAR_INPUT
    bStart   : BOOL;
    bStop    : BOOL;
    bJamSens : BOOL;
END_VAR
VAR_OUTPUT
    bMotor   : BOOL;
    bHorn    : BOOL;
END_VAR

bHorn  := bJamSens;
bMotor := (bStart OR bMotor) AND NOT bStop AND NOT bJamSens;
END_FUNCTION_BLOCK
```

**Step 3 — Instantiate and schedule (software model).**

```pascal
PROGRAM PackagingMain
VAR
    Conv1 : FB_ConveyorControl;
    Conv2 : FB_ConveyorControl;
END_VAR

Conv1(bStart := bStart1, bStop := bStop1, bJamSens := bJam1);
Conv2(bStart := bStart2, bStop := bStop2, bJamSens := bJam2);
END_PROGRAM
```

The program is assigned to a cyclic task (for example, 20 ms) in the configuration.

**Output:** Two conveyors share one tested function block. This demonstrates named typed variables, reuse of a POU, and task-based execution, all of which trace back to the standard's design goals.

---

### Common Misconceptions

| Misconception | Reality |
| --- | --- |
| "IEC 61131-3 code is fully portable between vendors." | The standard enables *high* portability of logic; I/O, tasks, libraries, and extensions usually require adaptation |
| "All five languages are equally supported everywhere." | Support varies; IL is deprecated and SFC is not offered in every product |
| "The standard defines PLC hardware." | Hardware is covered in IEC 61131-2, not Part 3 |
| "Ladder logic is the standard." | Ladder is one of several languages defined by the standard |
| "A vendor claiming compliance supports everything." | Conformance is usually partial; check the vendor's conformance statement |
| "IEC 61499 replaces IEC 61131-3." | They are complementary standards with different execution models |

---

**Conclusion**

IEC 61131-3 was created to end the fragmentation of proprietary PLC programming environments by defining a common set of languages, a strongly typed data model, and a hierarchical software model. From its first edition in 1993 through the object-oriented third edition of 2013, it has shaped how control software is written, structured, and reused, and it underpins many modern development environments. Its practical value lies in shared concepts, transferable skills, and reusable libraries, while real-world portability remains bounded by vendor-specific implementations. Edition details, conformance levels, and supported features vary by product, so consult the standard and the target vendor's documentation when planning projects or migrations.

**Related Topics**

- Ladder Diagram (LD) fundamentals
- Function Block Diagram (FBD) fundamentals
- Structured Text (ST) syntax and control statements
- Instruction List (IL) and its deprecation
- Sequential Function Chart (SFC) and Grafcet
- Program Organization Units: programs, functions, and function blocks
- Tasks, resources, and configurations
- IEC 61131-3 data types and variable declarations
- Object-oriented extensions: classes, methods, interfaces
- PLCopen conformance levels and PLCopen XML
- IEC 61499 and event-driven distributed control
- Vendor implementations (CODESYS, TwinCAT, TIA Portal, Studio 5000)