## SysML v1 and SysML v2


### Overview

The **Systems Modeling Language (SysML)** is the Object Management Group (OMG) standard modeling language for **Model-Based Systems Engineering (MBSE)**, the practice of using interconnected models, rather than disconnected documents, as the authoritative description of a system's requirements, structure, behavior, and verification. SysML exists in two technically distinct generations:

- **SysML v1.x**: a **UML 2 profile** (a UML extension using stereotypes) first adopted in 2006-2007, with 1.6 the most widely deployed revision.
- **SysML v2**: a **new language** with its own metamodel, built on the **Kernel Modeling Language (KerML)**, with a textual notation, a graphical notation, and a standardized API. OMG adopted it in 2025, but the exact revision and tool support should be verified against the current specification.

For **Cyber-Physical Systems (CPS)** and **Industry 4.0**, SysML describes systems in which mechanical, electrical, software, network, and human elements interact. Examples include robotic cells, smart conveyors, and production lines that report to a Manufacturing Execution System (MES).

**Key Points**

- SysML v1 is a UML profile. SysML v2 is not UML-based and has a formal, self-contained semantic foundation.
- SysML v1 is primarily diagram-driven. SysML v2 is defined with both a **textual** and a **graphical** concrete syntax over one shared abstract syntax.
- SysML v2 introduces a standardized **Systems Modeling API and Services** (REST/HTTP), addressing the tool-interoperability limits of XMI exchange in v1.
- SysML v2 is not backward compatible with v1. Migration is a re-expression of models, not a version upgrade.
- Both versions support the four classical pillars: **structure, behavior, requirements, and parametrics** (v2 additionally treats verification, analysis, and variability as first-class concepts).

### Historical Context

| Period | Milestone |
| --- | --- |
| Early 2000s | UML 2 released. Systems engineers find it software-centric for hardware/system modeling. |
| 2003-2006 | The OMG/INCOSE effort produces the SysML requirements and the initial specification. |
| 2007 | SysML 1.0 adopted as a UML 2 profile. |
| 2008-2019 | Incremental v1.x revisions (1.1 through 1.6) clarify semantics and fix defects. |
| 2017-2023 | The SysML v2 initiative defines requirements, then submits KerML and SysML v2 specifications. |
| 2025 | SysML v2, KerML, and the Systems Modeling API and Services are formally adopted by OMG. |

The dates above reflect the general public record. Consult the OMG specification catalog for exact revision numbers and status.

### SysML v1

#### Architecture: A UML Profile

SysML v1 reuses a subset of UML 2 and extends it. A **profile** adds **stereotypes**, **tagged values**, and **constraints** to existing UML metaclasses. For example, the SysML `Block` is a stereotype applied to the UML `Class` metaclass.

```mermaid
flowchart TD
    MOF[MOF Meta-Object Facility] --> UML[UML 2 Metamodel]
    UML --> UMLSUB[UML Subset Reused by SysML]
    UML --> PROF[SysML Profile: Stereotypes, Tagged Values, Constraints]
    UMLSUB --> SYSML1[SysML v1 Language]
    PROF --> SYSML1
    SYSML1 --> XMI[XMI Model Interchange]
    SYSML1 --> DIAG[Nine Diagram Types]
```

#### The Nine Diagram Types

| Pillar | Diagram | Purpose |
| --- | --- | --- |
| Structure | **Block Definition Diagram (BDD)** | Block types, composition, generalization, value properties |
| Structure | **Internal Block Diagram (IBD)** | Parts, ports, connectors, and flows inside a block |
| Structure | **Package Diagram** | Model organization and namespaces |
| Behavior | **Activity Diagram** | Control and object flow, actions |
| Behavior | **Sequence Diagram** | Time-ordered message exchange between lifelines |
| Behavior | **State Machine Diagram** | Modes, states, transitions, events |
| Behavior | **Use Case Diagram** | Actors and system-level services |
| Requirements | **Requirement Diagram** | Requirements and trace relationships |
| Parametrics | **Parametric Diagram** | Constraint equations bound to block properties |

#### Core Concepts

- **Block**: the fundamental unit of structure. It can represent hardware, software, a person, a facility, or a conceptual entity.
- **Part property**: a usage of a block inside another block (composition).
- **Reference property**: a non-owning association.
- **Value property**: a typed quantity such as `beltSpeed : Real` with a unit.
- **Port**: an interaction point. It can be a **standard port** (service-oriented, typed by interfaces) or a **flow port** (item/energy/signal flows, often used with `FlowSpecification`).
- **Constraint block**: a reusable mathematical relationship with parameters, used in parametric diagrams.
- **Allocation**: a relationship mapping elements across structure, behavior, or hardware/software.
- **Requirement relationships**: `deriveReqt`, `satisfy`, `verify`, `refine`, `copy`, `trace`.
- **Views and viewpoints**: mechanisms for stakeholder-specific projections of the model.

#### Illustrative Example: Packaging Cell (v1 Concepts)

A packaging cell contains a conveyor, a vision station, a pick-and-place robot, and a supervisory controller. The following is a **conceptual textual sketch**, not valid input for any SysML v1 tool, because v1 has no standardized textual notation.

```plaintext
«block» PackagingCell
  parts:
    conveyor : Conveyor
    vision   : VisionStation
    robot    : PickPlaceRobot
    plc      : SupervisoryController
  ports:
    mesLink  : MESInterface        «standard port»
    eStopIn  : SafetySignal        «flow port»

«block» Conveyor
  values:
    beltSpeed : Real  {unit = m/s}
    pitch     : Real  {unit = m}

«block» PickPlaceRobot
  values:
    cycleTime   : Real {unit = s}
    stopLatency : Real {unit = s}

«requirement» REQ-001
  text = "The cell shall process at least 60 items per minute."

«satisfy»  PickPlaceRobot  ->  REQ-001
«verify»   ThroughputTest  ->  REQ-001
```

In a real v1 tool, this information is built from diagrams (BDD, IBD, Requirement Diagram) and stored in the tool's repository, exportable as **XMI**.

#### Strengths and Limitations of v1

| Strengths | Limitations |
| --- | --- |
| Mature, with a large installed base of tools, training, and practitioners | UML heritage creates semantic imprecision (e.g., loosely defined port and flow semantics) |
| Broad industry and standards adoption | No standard textual notation, so diffing, code review, and scripting are tool-specific |
| Established methods (OOSEM, Harmony-SE, MagicGrid) | XMI interchange is often lossy between vendors |
| Extensive integration ecosystem | Weak support for precise semantics needed by simulation and formal analysis |
| Rich commercial tooling | Limited first-class support for variability, analysis cases, and verification cases |

### SysML v2

#### Design Goals

The SysML v2 effort was driven by requirements to:

- Increase **precision, expressiveness, and consistency** of the language.
- Provide a **formal semantic foundation** (via KerML) that supports analysis and execution.
- Offer **both textual and graphical** notations over a single model.
- Enable **interoperability** through a standardized, tool-independent API.
- Improve **usability** and reduce the learning curve associated with UML idioms.
- Support **variability, analysis, and verification** as native concepts.

#### Layered Language Architecture

SysML v2 is defined as a layered set of specifications:

```mermaid
flowchart TD
    KERML[KerML: Kernel Modeling Language<br/>Core semantics, syntax, kernel data types]
    KSL[Kernel Semantic Library<br/>Base classes, behaviors, functions]
    SYSML[SysML v2 Language<br/>Systems engineering constructs]
    SSL[Systems Library<br/>Parts, ports, actions, states, requirements]
    DL[Domain Libraries<br/>Quantities and Units ISQ SI, Geometry, Analysis]
    API[Systems Modeling API and Services<br/>REST/HTTP, JSON]
    TXT[Textual Notation]
    GRA[Graphical Notation]

    KERML --> KSL
    KERML --> SYSML
    KSL --> SYSML
    SYSML --> SSL
    SSL --> DL
    SYSML --> TXT
    SYSML --> GRA
    SYSML --> API
```

- **KerML**: a foundation language providing classification, features, connectors, behaviors, and expressions, with formal semantics grounded in logic.
- **SysML v2 language**: specializes KerML with systems-engineering concepts such as parts, ports, actions, states, and requirements.
- **Systems Modeling API and Services**: a standard HTTP/REST interface to query, create, and version model elements as projects, commits, and branches (conceptually similar to a version-control model).

#### Definition and Usage Pattern

A defining feature of SysML v2 is the systematic **definition/usage** pattern:

- A **definition** (`part def`, `action def`, `state def`, `port def`, `requirement def`) describes a reusable type.
- A **usage** (`part`, `action`, `state`, `port`, `requirement`) is an occurrence or role of a definition within a context.

This replaces the v1 mixture of blocks, part properties, and UML-specific constructs with one consistent mechanism applied to every element kind.

| Concept | Definition Element | Usage Element |
| --- | --- | --- |
| Structure | `part def` | `part` |
| Attribute type | `attribute def` | `attribute` |
| Interaction point | `port def` | `port` |
| Behavior | `action def` | `action` |
| Modes | `state def` | `state` |
| Need/constraint | `requirement def` | `requirement` |
| Test | `verification def` | `verification` |
| Analysis | `analysis def` | `analysis` |
| Physical or logical link | `connection def` | `connection` |
| Interface | `interface def` | `interface` |
| Calculation | `calc def` | `calc` |

#### Textual Notation Example: Packaging Cell

The following is illustrative SysML v2 textual notation. Exact library names, imports, and unit types depend on the specification version and tool, so treat it as a representative sketch.

```plaintext
package PackagingCellModel {
    import ISQ::*;
    import SI::*;

    // ----- Requirements -----
    requirement def ThroughputRequirement {
        doc /* The cell shall process at least 60 items per minute. */
        attribute requiredRate : Real;
    }

    requirement def StopTimeRequirement {
        doc /* The cell shall stop robot motion within 200 ms of an emergency-stop signal. */
    }

    // ----- Interfaces -----
    port def MESInterface {
        out attribute itemCount : Integer;
    }

    port def SafetySignalPort {
        in attribute eStopActive : Boolean;
    }

    // ----- Structure -----
    part def Conveyor {
        attribute beltSpeed : SpeedValue;
        attribute pitch     : LengthValue;
    }

    part def VisionStation {
        attribute inspectionTime : DurationValue;
        attribute detectionRate  : Real;
    }

    part def PickPlaceRobot {
        attribute cycleTime   : DurationValue;
        attribute stopLatency : DurationValue;
        port eStopIn : SafetySignalPort;
    }

    part def SupervisoryController {
        port mesLink : MESInterface;
    }

    part def PackagingCell {
        part conveyor : Conveyor;
        part vision   : VisionStation;
        part robot    : PickPlaceRobot;
        part plc      : SupervisoryController;

        // Requirement usages
        requirement throughput : ThroughputRequirement {
            attribute :>> requiredRate = 1.0;   // items per second
        }
        requirement stopTime : StopTimeRequirement;

        // Trace: the robot satisfies the stop-time requirement
        satisfy stopTime by robot;
    }
}
```

#### Behavior: Actions and States

```plaintext
action def ProcessItem {
    action inspect;
    then action pick;
    then action place;
    then action reportCount;
}

state def CellModes {
    entry action initialize;
    then state idle;

    state idle;
    state running;
    state emergencyStopped;

    transition idleToRunning
        first idle
        accept StartCommand
        then running;

    transition runningToStopped
        first running
        accept EStopEvent
        then emergencyStopped;
}
```

Actions in SysML v2 have formal execution semantics grounded in KerML, so control flow (`then`, `if`, `loop`, `fork`, `join`, `merge`, `decide`) is expressed in the language rather than only drawn.

#### Calculations and Constraints (Parametrics)

Where v1 used constraint blocks and parametric diagrams, SysML v2 uses **constraint definitions** and **calculation definitions** expressed in the language:

```plaintext
calc def RobotRate {
    in cycleTimeSeconds : Real;
    return rate : Real = 1.0 / cycleTimeSeconds;   // items per second
}

constraint def MeetsThroughput {
    in robotRate : Real;
    in requiredRate : Real;
    robotRate >= requiredRate
}
```

The throughput relationship for the packaging cell, where $R_c$, $R_v$, and $R_r$ are the conveyor, vision, and robot item rates in items per second, is:

$$R_{cell} = \min(R_c,\ R_v,\ R_r)$$

with

$$R_c = \frac{v}{p}, \qquad R_r = \frac{1}{T_{cycle}}, \qquad R_v = \frac{1}{T_{insp}}$$

**Example**

Given belt speed $v = 0.5\ \text{m/s}$, slot pitch $p = 0.4\ \text{m}$, robot cycle time $T_{cycle} = 0.9\ \text{s}$, and inspection time $T_{insp} = 0.7\ \text{s}$:

**Output**

$$R_c = 1.25,\quad R_r \approx 1.11,\quad R_v \approx 1.43$$



$$R_{cell} = \min(1.25,\ 1.11,\ 1.43) \approx 1.11\ \text{items/s} \approx 66.7\ \text{items/min}$$

The robot is the bottleneck, and the model satisfies the 60 items/min requirement under these idealized assumptions. The result ignores buffering, jams, and changeover time.

#### Verification and Analysis as First-Class Concepts

SysML v2 provides dedicated constructs so that verification evidence is part of the model:

- **`verification def` / `verification`**: a test or check that verifies a requirement, including its objective and subject.
- **`analysis def` / `analysis`**: a reusable analysis case (for example, a trade study or a simulation run) with inputs, results, and an objective.
- **`satisfy`**, **`verify`**, and **`allocate`** relationships link design, tests, and requirements.

#### Variability

SysML v2 supports product-line modeling directly through **variation** and **variant** constructs, so a modular production line can capture optional stations and alternatives.

```plaintext
part def InspectionOption {
    variation part station : InspectionStation {
        variant part cameraBased : CameraStation;
        variant part xrayBased   : XRayStation;
    }
}
```

#### Graphical Notation

SysML v2 defines standard graphical views over the same model, including general views, interconnection views, action flow views, state transition views, sequence views, and case views. In v2, the diagrams are **projections** of the underlying model, and the textual and graphical forms represent the same abstract syntax.

#### Systems Modeling API and Services

The API standardizes how tools and automation access a model repository:

| Concept | Description |
| --- | --- |
| **Project** | Top-level container of model data |
| **Commit** | Immutable snapshot of a set of element changes |
| **Branch / Tag** | Named pointers into commit history |
| **Element** | An individual model element addressable by identifier |
| **Query** | Retrieve elements by type or property constraints |

A typical interaction pattern (endpoint paths and payload details vary by implementation and specification version; verify against the tooling in use):

```plaintext
GET  /projects
GET  /projects/{projectId}/commits/{commitId}/elements
POST /projects/{projectId}/commits          # create a commit with element changes
```

This gives CI/CD-style automation over models: automated consistency checks, generated documents, and synchronization with PLM, requirements, and test-management systems.

### Detailed Comparison

| Dimension | SysML v1.x | SysML v2 |
| --- | --- | --- |
| Foundation | UML 2 profile | KerML-based independent language |
| Metamodel | Stereotypes on UML metaclasses | Native SysML/KerML metamodel |
| Notation | Graphical (nine diagram types) | Textual and graphical over one model |
| Structural pattern | Blocks, part/reference/value properties | Definition/usage for all element kinds |
| Semantics | Informal and partly ambiguous | Formal foundation intended for execution and analysis |
| Interchange | XMI (often lossy between tools) | Standard API plus textual and JSON serialization |
| Parametrics | Constraint blocks and parametric diagrams | `constraint def`, `calc def`, expressions in language |
| Requirements | Requirement stereotype with text | `requirement def` with constraints, subject, and attributes |
| Verification | Verify relationship, test cases via UML | `verification def`, verification cases as model elements |
| Variability | Limited, via profiles and conventions | Native variation/variant constructs |
| Version control | Tool-specific | Commit/branch model exposed by API |
| Tool ecosystem | Very mature | Growing, with pilot and commercial implementations |
| Learning curve | Requires UML familiarity | Designed to be more uniform, but new for existing v1 users |

### Migration and Coexistence

Organizations with existing v1 models face a decision. Typical strategies:

1. **Stay on v1** for in-flight programs, and start new programs in v2.
2. **Pilot v2** on a bounded subsystem to evaluate tooling and training needs.
3. **Selective conversion** of reusable libraries (interfaces, unit definitions, requirement patterns).
4. **Coexistence** through the API and transformation tooling, keeping model-to-model mappings explicit.

Since v2 is not a superset of v1, a one-to-one automated translation is not guaranteed to preserve every modeling intent. Some constructs map cleanly (blocks to part definitions, part properties to part usages, value properties to attributes), while others (for example, diagram-centric conventions and profile-specific stereotypes) need manual rework. [Unverified: the completeness of vendor-provided automatic converters varies by tool and version.]

```mermaid
flowchart LR
    A[Assess v1 Model Inventory] --> B[Classify: Retire, Keep, Convert]
    B --> C[Define v2 Modeling Conventions and Libraries]
    C --> D[Pilot Conversion on One Subsystem]
    D --> E{Semantics and Traceability Preserved?}
    E -->|No| F[Refine Mapping Rules and Manual Rework]
    F --> D
    E -->|Yes| G[Expand to Additional Subsystems]
    G --> H[Integrate via Systems Modeling API]
    H --> I[Retire v1 Repositories]
```

### Tooling Landscape

| Category | Examples | Notes |
| --- | --- | --- |
| Commercial v1 tools | Cameo Systems Modeler (Dassault Systèmes), IBM Rhapsody, Sparx Enterprise Architect | Long-established; v2 support in each varies and evolves |
| Open-source v1 | Eclipse Papyrus | UML/SysML tooling on Eclipse |
| v2 reference implementation | OMG-affiliated **SysML v2 Pilot Implementation** (Eclipse-based, Jupyter kernel, API server) | Used to validate the specification; not a production-grade environment |
| Emerging v2 tools | Vendor and open-source offerings, including textual editors and IDE plugins | Rapidly changing; verify feature coverage before adoption |

Specific product capabilities and version numbers change frequently, so confirm current support directly with the vendor or project.

### Application to CPS and Industry 4.0

| CPS / Industry 4.0 Need | SysML v1 Approach | SysML v2 Approach |
| --- | --- | --- |
| Machine-to-MES interface definition | Port + interface block on IBD | `port def` and `interface def` with typed attributes |
| Control-mode modeling (auto/manual/e-stop) | State machine diagram | `state def` with formal transition semantics |
| Timing budget analysis (e.g., 200 ms stop) | Constraint block + parametric diagram | `calc def` + `constraint def` + `analysis def` |
| Simulation coupling | Tool-specific bridges, often via FMI | Library-based; FMI still a common co-simulation route |
| Product-line variants (modular stations) | Profile conventions | Native `variation`/`variant` |
| Asset description alignment | Manual mapping to AAS / OPC UA | Attribute and port definitions mapped through API-driven automation [Inference: practical maturity depends on tooling] |
| Model-in-the-loop automation | XMI export scripts | REST API with commits and queries |

Related standards commonly used together with SysML in this domain:

- **OPC UA** information models for machine interfaces
- **Asset Administration Shell (AAS)** for digital representations of assets
- **AutomationML** for engineering data exchange
- **Functional Mock-up Interface (FMI)** for co-simulation
- **IEC 61131-3 / IEC 61499** for PLC and function-block implementation
- **IEC 62443** for industrial security zones and conduits
- **IEC 61508 / ISO 13849** for functional safety

### Best Practices

- **Define the modeling purpose first**. Choose the questions the model must answer before choosing notation detail.
- **Apply a method** (for example, Arcadia, OOSEM, Harmony-SE, or MagicGrid); a language alone is not a method.
- **Standardize conventions**: naming, packaging, unit usage, and a documented modeling guide.
- **Preserve traceability**: connect needs, requirements, design elements, and verification cases with explicit relationships.
- **Use version control**: baseline models, and for v2 use text serialization and API commits to support review.
- **Model to the needed fidelity**: excessive detail increases cost and staleness.
- **Treat diagrams as views**, not as the model itself.
- **Model safety and security explicitly**, linking hazards, threats, and mitigations to requirements and design elements.

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Assuming v2 is a "v1.8" | Failed migration plans | Treat v2 as a new language with a mapping effort |
| Adopting a tool without a method | Diagram collections with no engineering value | Define method and governance first |
| Ignoring units and quantity types | Inconsistent or unverifiable analyses | Use standard quantity and unit libraries |
| Over-relying on diagrams | Lost semantics and poor diffability | Maintain model content as the primary artifact |
| Premature v2 tool commitment | Tooling gaps discovered late | Pilot with explicit acceptance criteria |
| Skipping requirements-to-verification links | Unverified requirements go unnoticed | Enforce coverage checks via queries or automation |

### Conclusion

SysML v1 is a mature, UML-based, diagram-oriented language with broad industry adoption but known limits in semantic precision, textual representation, and interchange. SysML v2 addresses these limits with a KerML-based foundation, a consistent definition/usage pattern, dual textual and graphical notation, native support for analysis, verification, and variability, and a standard API for tool integration. For CPS and Industry 4.0 programs, where heterogeneous mechanical, electrical, and software elements must be specified, analyzed, and traced across the life cycle, v2's precision and automation-friendliness are attractive, while v1 remains relevant for existing programs and mature toolchains. A practical adoption path is staged: pilot v2, define conventions and libraries, and migrate selectively, verifying tool capabilities at each step.

### Related Topics

- Kernel Modeling Language (KerML) concepts and semantic library
- SysML v2 textual notation syntax in depth
- SysML v2 graphical views and standard view definitions
- Systems Modeling API and Services (REST endpoints, projects, commits, branches)
- UML profiles, stereotypes, and metamodeling with MOF
- MBSE methods: Arcadia/Capella, OOSEM, Harmony-SE, MagicGrid
- Requirements modeling and verification traceability
- Parametric analysis and trade studies
- FMI co-simulation with SysML models
- Asset Administration Shell, OPC UA, and AutomationML integration
- Variability and product-line modeling
- Safety and security modeling for industrial CPS