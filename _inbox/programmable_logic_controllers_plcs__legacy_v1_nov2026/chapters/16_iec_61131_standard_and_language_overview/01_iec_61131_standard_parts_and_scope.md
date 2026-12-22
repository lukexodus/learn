## IEC 61131 Standard Parts and Scope


### Overview

**IEC 61131** is the international standard series for **programmable controllers** (PLCs), published by the International Electrotechnical Commission (IEC) and maintained by TC 65/SC 65B (Measurement and control devices). The series covers the PLC as a complete engineering product. It addresses general terminology, hardware requirements and tests, programming languages, communications, functional safety, fuzzy control, sensor and actuator interfaces, and tool interoperability.

The series pursues three goals:

- **Common vocabulary and functional model:** users, integrators, and vendors describe a PLC system the same way.
- **Predictable equipment behavior:** electrical, environmental, and EMC requirements and verification tests give comparable hardware.
- **Portable engineering skills and code:** a common programming model reduces dependence on any single vendor's notation.

IEC 61131 is a **multi-part series**. Each part has its own scope, edition, publication year, and document type (International Standard or Technical Report). A project may need several parts, and the parts are revised independently. "IEC 61131" is therefore an umbrella name, and a specific requirement must always be cited as a part plus an edition, such as "IEC 61131-3:2025".

**Disclaimer:** Edition years, part titles, and technical details below reflect catalog listings and published summaries available at the time of writing. Editions, corrigenda, amendments, and regional adoptions (such as EN versions) change over time. Normative requirements must be confirmed against the current edition purchased from the IEC or a national standards body. Vendor implementations of the standard vary by product and firmware.

### Series at a Glance

The 2026 "all parts" catalog bundle lists IEC 61131-1:2003, IEC 61131-2:2017, IEC 61131-3:2025, IEC TR 61131-4:2004, IEC TR 61131-8:2017, IEC 61131-9:2022, IEC 61131-10:2019, and IEC 61131-7:2000. A second catalog listing of the same bundle also names IEC 61131-5:2000 and IEC 61131-6:2012, which completes all ten parts. [iec](https://webstore.iec.ch/en/publication/62427)[vde-verlag](https://www.vde-verlag.de/iec-standards/225319/iec-61131-2026-ser.html)

| Part | Title (short form) | Document type | Latest edition year in catalog | Primary audience |
| --- | --- | --- | --- | --- |
| 1 | General information | International Standard | 2003 | Everyone: users, integrators, vendors |
| 2 | Equipment requirements and tests | International Standard | 2017 | Hardware designers, panel builders, test labs, specifiers |
| 3 | Programming languages | International Standard | 2025 | Programmers, tool vendors, runtime vendors |
| 4 | User guidelines | Technical Report (TR) | 2004 | System designers, purchasers |
| 5 | Communications | International Standard | 2000 | Network and protocol implementers |
| 6 | Functional safety | International Standard | 2012 | Safety engineers, safety PLC vendors |
| 7 | Fuzzy control programming | International Standard | 2000 | Control engineers using fuzzy logic |
| 8 | Guidelines for the application and implementation of programming languages | Technical Report (TR) | 2017 | Tool and runtime implementers, programmers |
| 9 | Single-drop digital communication interface for small sensors and actuators (SDCI) | International Standard | 2022 | Sensor, actuator, and I/O master vendors |
| 10 | PLC open XML exchange format | International Standard | 2019 | Tool vendors, integrators moving projects between tools |

**Key Points**

- A **Technical Report** (Parts 4 and 8) is informative guidance. An **International Standard** contains normative requirements against which conformity can be claimed.
- Edition years differ widely. Part 3 is the most recently revised part, and several parts date from the early 2000s. Age does not make a part invalid. It may only mean the topic has been stable or has been taken up elsewhere (for example, modern industrial networking is governed largely by other standard families).
- Part numbers are fixed. Part 3 is always the programming languages part, even when other parts are revised.

### Structure and Relationships Between Parts

```mermaid
flowchart TD
    P1["Part 1: General information - terminology and functional model"]
    P2["Part 2: Equipment requirements and tests"]
    P3["Part 3: Programming languages"]
    P5["Part 5: Communications"]
    P9["Part 9: SDCI for small sensors and actuators"]
    P6["Part 6: Functional safety"]
    P7["Part 7: Fuzzy control programming"]
    P10["Part 10: PLC open XML exchange format"]
    P4["Part 4: User guidelines - Technical Report"]
    P8["Part 8: Language implementation guidelines - Technical Report"]

    P1 --> P2
    P1 --> P3
    P1 --> P5
    P1 --> P9
    P1 --> P6
    P3 --> P7
    P3 --> P10
    P3 --> P8
    P1 --> P4
    P2 -. "hardware basis for" .-> P6
    P5 -. "network basis for" .-> P6
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 440" width="900" height="440" role="img" aria-label="Scope map of the IEC 61131 series by layer">
<title>IEC 61131 Scope Map (svg_diagram)</title>
<rect width="900" height="440" fill="#ffffff" />
<text x="20" y="28" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">IEC 61131 Scope Map (svg_diagram)</text>
<rect x="250" y="50" width="400" height="50" fill="#eeeeee" stroke="#555555" stroke-width="2" />
<text x="450" y="70" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Part 1: General information</text>
<text x="450" y="88" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">terms, functional model, PLC-system concept</text>
<line x1="450" y1="100" x2="450" y2="115" stroke="#111111" stroke-width="1.5" />
<line x1="120" y1="115" x2="780" y2="115" stroke="#111111" stroke-width="1.5" />
<line x1="120" y1="115" x2="120" y2="130" stroke="#111111" stroke-width="1.5" />
<line x1="340" y1="115" x2="340" y2="130" stroke="#111111" stroke-width="1.5" />
<line x1="560" y1="115" x2="560" y2="130" stroke="#111111" stroke-width="1.5" />
<line x1="780" y1="115" x2="780" y2="130" stroke="#111111" stroke-width="1.5" />
<rect x="20" y="130" width="200" height="70" fill="#cfe8ff" stroke="#1f5fa8" stroke-width="2" />
<text x="120" y="155" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Part 2: Equipment</text>
<text x="120" y="175" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">electrical, environmental,</text>
<text x="120" y="190" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">EMC, I/O, type tests</text>
<rect x="240" y="130" width="200" height="70" fill="#d9f2d9" stroke="#2e7d32" stroke-width="2" />
<text x="340" y="155" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Part 3: Languages</text>
<text x="340" y="175" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">software model, LD, FBD,</text>
<text x="340" y="190" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">ST, SFC, data types</text>
<rect x="460" y="130" width="200" height="70" fill="#fff3cd" stroke="#b58900" stroke-width="2" />
<text x="560" y="155" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Part 5: Communications</text>
<text x="560" y="175" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">communication function</text>
<text x="560" y="190" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">blocks and services</text>
<rect x="680" y="130" width="200" height="70" fill="#f8d7da" stroke="#a94442" stroke-width="2" />
<text x="780" y="155" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Part 9: SDCI</text>
<text x="780" y="175" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">point-to-point digital link</text>
<text x="780" y="190" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">to small sensors/actuators</text>
<rect x="20" y="230" width="280" height="70" fill="#e8dcf5" stroke="#6a3d9a" stroke-width="2" />
<text x="160" y="255" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Part 6: Functional safety</text>
<text x="160" y="275" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">PLCs performing or supporting</text>
<text x="160" y="290" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">safety functions</text>
<rect x="320" y="230" width="280" height="70" fill="#e8dcf5" stroke="#6a3d9a" stroke-width="2" />
<text x="460" y="255" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Part 7: Fuzzy control</text>
<text x="460" y="275" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">Fuzzy Control Language,</text>
<text x="460" y="290" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">built on Part 3 function blocks</text>
<rect x="620" y="230" width="260" height="70" fill="#e8dcf5" stroke="#6a3d9a" stroke-width="2" />
<text x="750" y="255" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Part 10: XML exchange</text>
<text x="750" y="275" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">move Part 3 projects between</text>
<text x="750" y="290" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">engineering tools</text>
<rect x="20" y="330" width="430" height="60" fill="#ffffff" stroke="#888888" stroke-width="2" stroke-dasharray="6,4" />
<text x="235" y="355" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Part 4: User guidelines (Technical Report)</text>
<text x="235" y="375" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">selection, installation, use of PLC systems</text>
<rect x="470" y="330" width="410" height="60" fill="#ffffff" stroke="#888888" stroke-width="2" stroke-dasharray="6,4" />
<text x="675" y="355" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Part 8: Language guidelines (Technical Report)</text>
<text x="675" y="375" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">applying and implementing Part 3 languages</text>

<text x="20" y="420" font-family="Arial, sans-serif" font-size="11" fill="`#333333`">Solid boxes: International Standards. Dashed boxes: Technical Reports (informative).</text>

</svg>

### Part-by-Part Scope

#### Part 1: General Information

Part 1 is the **foundation**. It does not specify programming syntax or test limits. It provides:

- **Definitions of terms** (PLC, PLC-system, programming and debugging tool, and related concepts) used by every other part.
- A **functional model** of a programmable controller system that identifies the main functional blocks: processing function, memory, I/O interfaces, communication interface, power supply, programming/debugging tool, and human-machine interface.
- The principal **functional characteristics** that a user should understand when selecting and applying a PLC.

**Key Points**

- A **PLC-system** in the standard's vocabulary is wider than the CPU. It includes the controller, its peripherals, and the programming and debugging tools.
- Part 1 is the reference for what the word "PLC" means in contracts, procurement specifications, and compliance statements.

#### Part 2: Equipment Requirements and Tests

Part 2 states the **hardware requirements** a PLC and its peripherals must meet and the **verification tests** that demonstrate those requirements. Its topics include:

- **Functional requirements** such as power supply behavior, digital and analog I/O characteristics, and memory and communication interface behavior.
- **Environmental requirements**: operating and storage temperature, humidity, altitude, vibration, and shock.
- **Electromagnetic compatibility (EMC)**: immunity and emission requirements and the corresponding tests.
- **Electrical and mechanical requirements**: insulation, dielectric strength, clearances, protection against ingress, and mechanical robustness.
- **Information to be supplied by the manufacturer**: data sheets and user documentation so that equipment is comparable.
- **Type tests and verification** procedures.

One widely used feature of Part 2 is the **standardized digital input characteristics** for 24 V DC inputs, which let engineers predict whether a given sensor output (a switch, a proximity sensor, a two-wire sensor with leakage current) is compatible with a given input module.

| Input type | Typical intended use | Relative on-state current demand | Relative tolerance to sensor leakage current |
| --- | --- | --- | --- |
| Type 1 | General switching contacts and three-wire sensors | Moderate | Lower |
| Type 2 | Contacts needing wetting current, and cases needing stronger noise immunity | Higher | Moderate |
| Type 3 | Two-wire proximity sensors with leakage current | Lower | Higher |

[Inference: the qualitative comparison above reflects the general intent of the types. Exact voltage thresholds and current limits for each type are defined in the standard and must be taken from the current edition of Part 2.]

**Example**

A specifier compares a 24 V DC input module with a two-wire proximity sensor that leaks a small current in its off state. If the module's off-state threshold is not designed to tolerate that leakage, the input may appear permanently ON. Referencing the Part 2 input type declared in the module's data sheet (rather than guessing from the voltage rating alone) lets the specifier choose a compatible pairing.

**Key Points**

- Part 2 concerns **equipment**. It says nothing about how the logic is written.
- Compliance claims of the form "meets IEC 61131-2" should be supported by test reports and the manufacturer's declared conditions. Partial claims (for example, "EMC to IEC 61131-2") are common and should be read precisely.
- Product-safety requirements for control equipment have been placed in other standards in recent decades, so a complete product approval often references additional standards. [Inference: check the current Part 2 edition and the regional product-safety rules to see how the boundary is drawn.]

#### Part 3: Programming Languages

Part 3 is the part most programmers refer to when they say "IEC 61131". It specifies the **syntax and semantics** of the programming languages and the **software model** that organizes a PLC program. The current edition defines three graphical languages and one textual language. That description matches Ladder Diagram (LD), Function Block Diagram (FBD), and Sequential Function Chart (SFC) as the graphical languages and Structured Text (ST) as the textual language. Earlier editions also included additional languages. Instruction List (IL) is the language generally associated with those earlier editions. [Unverified: whether IL is formally removed or only deprecated in the current edition. Consult Annex B of the standard for the exact status.] [krisyotam](https://wiki.krisyotam.com/content/wikipedia_en_all_nopic_2026-03/IEC-61131-3)[krisyotam](https://wiki.krisyotam.com/content/wikipedia_en_all_nopic_2026-03/IEC-61131-3)

##### Edition History

Part 3 was first published in December 1993, and the fourth edition appeared in May 2025. Part 3 has therefore been revised several times. The 2003 and 2013 editions are the other major milestones, with the 2013 edition associated with object-oriented extensions. [Wikipedia](https://en.wikipedia.org/wiki/IEC_61131-3)

| Edition | Year | Notable characteristics |
| --- | --- | --- |
| 1 | 1993 | Original definition of the software model and five languages (LD, FBD, ST, SFC, IL) |
| 2 | 2003 | Refinements and additions to the model (for example, references to Technical Report guidance and later extensions) [Inference: consult the 2003 text for the exact list] |
| 3 | 2013 | Object-oriented features (classes, methods, interfaces), namespaces, references, and additional data types |
| 4 | 2025 | Adds UTF-8 strings with associated functions and includes Annex B, which lists features added, removed, or deprecated compared with the 2013 edition [dps](https://dps.gov.al/sq/project/show/iec:proj:105169) |

The 2013 edition (edition 3) is now listed as withdrawn, replaced by the 2025 edition. In Europe, the EN IEC 61131-3:2025 adoption lists 31 July 2026 as the date for national publication of an identical standard and 31 July 2028 as the date by which conflicting national standards must be withdrawn. Projects specified against the 2013 edition, and development tools certified against it, can remain valid for a transition period, so contract wording should name the edition explicitly. [dps](https://dps.gov.al/sq/project/show/iec:proj:105169)[gov](https://normy.normoff.gov.sk/norma/141236/nahlad)

##### The Software Model

Part 3 defines a layered software model that separates the **physical resources**, the **execution scheduling**, and the **program organization units**.

```mermaid
flowchart TD
    CFG["CONFIGURATION: the whole control system software"]
    RES["RESOURCE: processing facility, typically one CPU"]
    GV["Global variables and access paths"]
    TSK["TASK: periodic or event-driven scheduling"]
    PRG["PROGRAM instance: associated with a task"]
    FB["FUNCTION BLOCK instances: data plus behavior"]
    FUN["FUNCTIONS: no internal state"]
    CFG --> RES
    CFG --> GV
    RES --> TSK
    TSK --> PRG
    PRG --> FB
    PRG --> FUN
    FB --> FUN
```

| Element | Role |
| --- | --- |
| **Configuration** | The complete software for one controller system. It may span several resources |
| **Resource** | A processing facility able to execute programs (typically one CPU or a core) |
| **Task** | Controls when program instances execute (periodic with an interval, or triggered by an event) and at what priority |
| **Program Organization Unit (POU)** | The building blocks: **function** (no persistent state), **function block** (instance data retained between calls), and **program** (top-level unit assigned to a task) |
| **Variables** | Declared with scope and usage keywords such as local, input, output, in-out, global, and external. Retention and constant qualifiers are also available |
| **Data types** | Elementary types (Boolean, integers of several widths, REAL and LREAL, TIME, DATE, strings), derived types (structures, arrays, enumerations, subranges), and generic types used in function signatures |

**Example**

```pascal
(* A function block: state is kept inside each instance *)
FUNCTION_BLOCK MotorCtrl
VAR_INPUT
    Start   : BOOL;
    Stop    : BOOL;
END_VAR
VAR_OUTPUT
    Run     : BOOL;
END_VAR

Run := (Start OR Run) AND NOT Stop;
END_FUNCTION_BLOCK

(* A program that uses the function block *)
PROGRAM Main
VAR
    Pump1 : MotorCtrl;           (* an instance of the function block *)
    Pump1_Start_PB : BOOL;
    Pump1_Stop_PB  : BOOL;
    Pump1_Contactor : BOOL;
END_VAR

Pump1(Start := Pump1_Start_PB, Stop := Pump1_Stop_PB);
Pump1_Contactor := Pump1.Run;
END_PROGRAM

(* Configuration: where and when the program runs *)
CONFIGURATION PlantA
    RESOURCE CPU1 ON PLC
        TASK Slow(INTERVAL := T#100ms, PRIORITY := 5);
        PROGRAM Main_Inst WITH Slow : Main;
    END_RESOURCE
END_CONFIGURATION
```

**Output**

When `Pump1_Start_PB` goes TRUE for at least one task execution, `Pump1_Contactor` becomes TRUE and stays TRUE through the self-holding term `Run`. It returns to FALSE only after `Pump1_Stop_PB` is TRUE. Execution occurs every 100 ms because the `Slow` task interval governs when `Main_Inst` is evaluated. [Inference: the interval setting depends on the runtime's scheduler and may be subject to jitter.]

##### The Four Languages in the Current Edition

| Language | Type | Typical use | Characteristics |
| --- | --- | --- | --- |
| **Ladder Diagram (LD)** | Graphical | Discrete interlocks, relay-style logic | Power-flow model with contacts and coils, familiar to electricians |
| **Function Block Diagram (FBD)** | Graphical | Signal processing, continuous control, data-flow logic | Blocks connected by signal lines, execution follows data dependencies |
| **Sequential Function Chart (SFC)** | Graphical | Sequences and state-based procedures | Steps, transitions, actions, and parallel/alternative branches |
| **Structured Text (ST)** | Textual | Math, algorithms, data handling, complex logic | Pascal-like syntax with IF, CASE, FOR, WHILE, REPEAT |

A single project can mix languages, because every POU is written in one language but POUs call each other freely.

##### Other Features Standardized by Part 3

- **Common elements:** identifiers, literals (including time and date literals such as `T#5s`), comments, pragmas.
- **Standard functions and function blocks:** type conversion, numeric, string, selection, comparison, bistables (SR, RS), edge detectors (R_TRIG, F_TRIG), counters (CTU, CTD, CTUD), and timers (TON, TOF, TP).
- **Object-oriented extensions** (introduced with the 2013 edition): classes, methods, interfaces, inheritance, and polymorphism.
- **Namespaces and references**, for structuring large libraries and sharing data.
- **UTF-8 strings** (new in the 2025 edition), with associated functions.
- **Compliance rules:** an implementation states which features it supports and which implementer-specific parameters it chooses, using tables defined in the standard.

**Key Points**

- Part 3 defines a **language model**, not a complete product. Items the standard leaves to the implementer (such as execution order details in some constructs, memory layout, and limits) differ between vendors.
- Real-world "IEC 61131-3 compliant" tools typically support a **subset** and add **vendor extensions**, so code portability between platforms is partial.
- Part 3 does not define a scan cycle in the way relay-ladder PLCs historically behaved. It defines tasks and program execution semantics, and the runtime determines how I/O is updated.

#### Part 4: User Guidelines (Technical Report)

Part 4 is a **guidance document** that supports the use of PLC systems across their lifecycle. It addresses selection, specification, system design, installation, commissioning, operation, and maintenance considerations from the user's point of view. Because it is a Technical Report, it carries no normative requirements. It is useful for structuring a procurement checklist or a design review.

#### Part 5: Communications

Part 5 specifies **communication services** by which a PLC can exchange data with other devices. It defines a set of **communication function blocks** with standardized names, inputs, and outputs so that PLC programs can invoke communication services in a vendor-neutral way, such as device status, read, write, and alarm-type services between controllers or between a controller and another system.

[Inference: in current practice, most communication is implemented using vendor libraries, fieldbus and Ethernet protocols, and OPC UA, rather than by the Part 5 function blocks as published. Part 5 still matters conceptually, because it frames communication as callable program elements within the Part 3 model.]

#### Part 6: Functional Safety

Part 6 concerns **PLCs and their peripherals that are used to perform safety functions**. It builds on the **IEC 61508** functional safety framework (a generic standard for electrical, electronic, and programmable electronic safety-related systems, including the concept of Safety Integrity Level, SIL). Part 6 translates those requirements into the context of programmable controllers. It addresses how a PLC system can be designed, documented, and verified so that its contribution to a safety function can be claimed at a stated integrity level.

**Key Points**

- Part 6 does not by itself make a standard PLC a "safety PLC". A safety claim needs a product that has been assessed for the target integrity level, plus correct application, programming, and validation.
- Machinery projects usually combine this part with sector or machine standards (for example, machine functional safety standards that define performance levels or SIL requirements). The relevant standards depend on the application.

#### Part 7: Fuzzy Control Programming

Part 7 standardizes a way to express **fuzzy control** within the PLC programming model. It defines the **Fuzzy Control Language (FCL)** and the way an FCL program maps onto a Part 3 function block, so that fuzzy controllers can be exchanged between tools and embedded in standard PLC programs.

Typical FCL elements:

- **Fuzzification:** input variables mapped to linguistic terms (for example, "cold", "warm", "hot") through membership functions.
- **Rule blocks:** IF-THEN rules over linguistic terms.
- **Defuzzification:** conversion of the fuzzy result back to a crisp output value (for example, center of gravity).

**Example**

```text
FUNCTION_BLOCK FanControl
VAR_INPUT  temp  : REAL; END_VAR
VAR_OUTPUT speed : REAL; END_VAR

FUZZIFY temp
    TERM cold := (0, 1) (15, 0);
    TERM warm := (10, 0) (20, 1) (30, 0);
    TERM hot  := (25, 0) (40, 1);
END_FUZZIFY

DEFUZZIFY speed
    TERM low  := (0, 1) (50, 0);
    TERM high := (40, 0) (100, 1);
    METHOD : COG;
END_DEFUZZIFY

RULEBLOCK Rules
    RULE 1 : IF temp IS cold THEN speed IS low;
    RULE 2 : IF temp IS hot  THEN speed IS high;
END_RULEBLOCK
END_FUNCTION_BLOCK
```

The listing illustrates the structure of FCL (fuzzify, rules, defuzzify). Exact keywords and permitted shapes should be checked in the standard and in the implementing tool.

#### Part 8: Guidelines for the Application and Implementation of Programming Languages (Technical Report)

Part 8 is a **companion guide to Part 3**. It helps programmers apply the languages consistently and helps implementers interpret and implement Part 3 features. Typical subjects are style and structuring advice, interpretation notes for ambiguous constructs, and implementation guidance. Because it is informative, it cannot be used to claim conformity, but it is valuable for resolving interpretation questions.

#### Part 9: Single-Drop Digital Communication Interface for Small Sensors and Actuators (SDCI)

Part 9 standardizes **SDCI**, the technology commonly known as **IO-Link**. It defines a **point-to-point** digital interface between a master port (in an I/O module or gateway) and a single small device such as a sensor, valve terminal, or indicator. Main characteristics:

- Standard three- or more-wire connectors and **unshielded cable** in a short-distance point-to-point topology.
- **Backward compatibility** with ordinary switching (SIO mode), so a port can behave like a normal digital I/O channel when no communication is established.
- **Cyclic process data** plus **acyclic parameter, diagnostic, and event data**.
- Device description files that let engineering tools configure devices.
- Multiple transmission rates (commonly cited as 4.8, 38.4, and 230.4 kbaud).

[Inference: the transmission rates and cable length limits are widely published for IO-Link. Confirm them in the standard and in the IO-Link Consortium specification, since Part 9 adopts the same technology.]

**Key Points**

- SDCI connects **to the lowest level of the machine**. It is not a plant-wide fieldbus. An IO-Link master is usually itself connected to a controller over a fieldbus or industrial Ethernet.
- Its inclusion in IEC 61131 reflects its role as a PLC peripheral interface standard.

#### Part 10: PLC Open XML Exchange Format

Part 10 defines an **XML-based exchange format** for PLC projects. It originates from the PLCopen organization's work. The format represents the contents of a Part 3 project (data types, POUs in the supported languages, configuration and resource structure, and graphical layout information) in a tool-independent file.

**Typical uses**

- Moving program organization units from one vendor's engineering tool to another.
- Generating PLC code from external engineering tools (for example, plant engineering or model-based design tools) and importing it into the PLC environment.
- Archiving and version-controlling PLC code in a text-based, diff-friendly form.

**Key Points**

- The format preserves **what the standard defines**. Vendor-specific hardware configuration, libraries, and extensions typically do not transfer, so migrations still need manual work.
- A tool "supporting" Part 10 may implement only import, only export, or a subset of language elements.

### What Is In Scope and Out of Scope

| Topic | Within IEC 61131? | Where it is addressed |
| --- | --- | --- |
| PLC terminology and functional model | Yes | Part 1 |
| PLC hardware electrical and environmental requirements, EMC | Yes | Part 2 |
| Programming language syntax and semantics (LD, FBD, ST, SFC) | Yes | Part 3 |
| Communication services as PLC function blocks | Yes | Part 5 |
| Functional safety of PLC systems | Yes (PLC-specific view) | Part 6, building on IEC 61508 |
| Fuzzy control programming | Yes | Part 7 |
| IO-Link / SDCI sensor interface | Yes | Part 9 |
| Project exchange between tools | Yes | Part 10 |
| Distributed control function block model for event-driven systems | No | IEC 61499 |
| Fieldbus and industrial Ethernet protocol specifications | No (only a conceptual interface in Part 5) | IEC 61158 and IEC 61784 families, plus others |
| OPC UA information modeling and transport | No | IEC 62541 |
| Machine-level safety performance requirements | No (PLC-specific functional safety only) | ISO 13849-1, IEC 62061, and others |
| Process industry safety instrumented systems | No | IEC 61511 |
| Electrical equipment of machines | No | IEC 60204-1 |
| Industrial cybersecurity | No | IEC 62443 family |
| Proprietary programming features and vendor libraries | No | Vendor documentation |
| Scan cycle timing, I/O update behavior, and memory model of a given product | Largely no | Vendor documentation |

### Using the Parts Across a Project Lifecycle

| Activity | Parts typically consulted | Purpose |
| --- | --- | --- |
| Specifying a PLC system in a tender | 1, 2, 4 | Common vocabulary, minimum equipment characteristics, selection checklist |
| Choosing digital input and output modules for field devices | 2 | Check input type, voltage ranges, and compatibility with sensor outputs |
| Environmental and EMC suitability review | 2 | Compare declared test levels with the installation environment |
| Defining coding standards and selecting languages | 3, 8 | Language selection, style rules, conformity expectations |
| Choosing and evaluating a programming tool | 3, 10 | Compliance statement, feature support, XML import and export |
| Integrating IO-Link devices | 9 | Master/device concepts, device descriptions |
| Designing safety functions with a PLC | 6, plus IEC 61508 and application standards | Integrity level claims and lifecycle activities |
| Migrating a project between vendors | 3, 10 | Identify portable elements and vendor-specific gaps |

### Conformity and Compliance Claims

"IEC 61131-3 compliant" is not a single yes/no state. The standard sets up a mechanism for **feature-based claims**.

1. The implementer states which **language features** of Part 3 are supported, using the standard's feature tables.
2. The implementer documents **implementer-specific parameters**, such as value ranges, maximum sizes, and execution details left open by the standard.
3. The implementer lists **extensions** beyond the standard.
4. An independent evaluation scheme may check these claims. For example, PLCopen has historically offered conformity levels for IEC 61131-3 features. [Inference: confirm current certification schemes and levels with the issuing organization.]

**Key Points**

- Always request the **compliance statement** and the **edition** being claimed.
- A claim to a later edition does not automatically imply a claim to every feature of earlier editions, because Annex B of the 2025 edition lists items added, removed, or deprecated relative to 2013.
- Code that uses only common, widely supported features is the most portable.

### Common Misconceptions

| Misconception | Correction |
| --- | --- |
| "IEC 61131-3 is the PLC standard" | It is one part of ten. Hardware requirements are in Part 2, communications in Part 5, safety in Part 6, and so on |
| "A product claiming IEC 61131-3 can run any other vendor's code unchanged" | Differences in supported features, extensions, libraries, hardware configuration, and runtime behavior prevent direct portability |
| "IEC 61131-2 compliance means the PLC is safe for safety functions" | Part 2 covers general equipment requirements. Safety functions require functional safety evaluation (Part 6, IEC 61508, and application standards) |
| "The standard defines the scan cycle exactly" | Part 3 defines tasks and execution semantics. Scan behavior, I/O update points, and timing are largely implementation matters |
| "Technical Reports are mandatory" | Parts 4 and 8 are informative guidance |
| "All parts share the same edition year" | Each part is revised independently, and editions range from 2000 to 2025 |
| "IL is part of the current language set" | The current edition is described as defining LD, FBD, SFC, and ST. Verify IL's status in Annex B of the edition in use |
| "IEC 61131 and IEC 61499 are the same" | IEC 61499 is a separate standard with an event-driven function block architecture for distributed systems |
| "SDCI/IO-Link replaces the fieldbus" | It is a device-level point-to-point link that usually sits below a fieldbus or Ethernet network |

### Related Standards Ecosystem

| Standard or family | Relationship to IEC 61131 |
| --- | --- |
| IEC 61499 | Function block architecture for distributed, event-driven automation. An alternative or complement to Part 3 |
| IEC 61508 | Generic functional safety standard, the basis for Part 6 |
| ISO 13849-1, IEC 62061 | Machinery safety control system performance requirements |
| IEC 61511 | Functional safety for process industry safety instrumented systems |
| IEC 60204-1 | Electrical equipment of machines, which affects PLC panel and wiring design |
| IEC 61158, IEC 61784 | Industrial communication networks (fieldbus profiles) |
| IEC 62541 | OPC Unified Architecture |
| IEC 62443 | Industrial automation and control system cybersecurity |
| IEC 61000 series | EMC basic and generic standards referenced for immunity and emission |
| PLCopen specifications | Industry association work on function blocks (such as motion control), XML exchange, and conformity |

### Study Summary and Quick Reference

**Key Points**

- The series has **ten parts**. Parts 1, 2, 3, 5, 6, 7, 9, and 10 are International Standards. Parts 4 and 8 are Technical Reports.
- **Part 1** gives vocabulary and the functional model. **Part 2** covers hardware requirements and tests. **Part 3** covers languages and the software model. **Part 5** covers communications. **Part 6** covers functional safety. **Part 7** covers fuzzy control. **Part 9** covers SDCI (IO-Link). **Part 10** covers the XML exchange format.
- The current Part 3 edition is the fourth, published in 2025. It adds UTF-8 string support and documents feature changes since 2013 in Annex B.
- Programming-language portability depends on the **edition**, the **feature subset**, and **vendor extensions**. Hardware compatibility depends on the **Part 2 characteristics**. Safety claims depend on **Part 6 plus IEC 61508 and application standards**.
- Cite requirements as "IEC 61131-X:YYYY" with the exact part and year, and verify the current status before relying on it in contracts or compliance documents.

**Conclusion**

IEC 61131 is best understood as a coordinated family of standards that covers the PLC as equipment (Parts 1, 2, and 9), as a programmable system (Parts 3, 7, 8, and 10), as a communicating device (Part 5), and as a component of safety-related systems (Part 6), with Part 4 providing user guidance. Each part has a different role, edition, and status, so technical and contractual references need to name the specific part and edition. Many practical questions about PLCs, including scan behavior, vendor libraries, networking, and product safety approvals, are answered by vendor documentation or by other standards that sit beside IEC 61131 rather than inside it.

**Related Topics**

- IEC 61131-3 Software Model: Configurations, Resources, Tasks, and POUs
- IEC 61131-3 Data Types, Variables, and Literals
- Ladder Diagram, Function Block Diagram, Structured Text, and Sequential Function Chart Overview
- Object-Oriented Features in IEC 61131-3
- Differences Between IEC 61131-3 Editions and Migration Planning
- IEC 61131-2 Input and Output Characteristics and Module Selection
- PLC EMC and Environmental Requirements
- IEC 61508 and Safety PLC Fundamentals
- IO-Link (SDCI) Architecture and Device Integration
- PLCopen XML Import and Export Workflows
- IEC 61499 Compared with IEC 61131-3
- Vendor Dialects and Code Portability Between PLC Platforms