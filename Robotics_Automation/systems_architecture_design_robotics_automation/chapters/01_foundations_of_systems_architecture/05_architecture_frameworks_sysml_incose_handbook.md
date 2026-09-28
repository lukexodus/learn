## Architecture Frameworks (SysML, INCOSE Handbook)


### Definition and Scope

Architecture frameworks are standardized sets of conventions, viewpoints, modeling languages, and processes used to describe, develop, and communicate system architectures consistently across an organization or program. In robotics and automation systems architecture, two of the most influential reference points are **SysML (Systems Modeling Language)**, a formal graphical modeling language for Model-Based Systems Engineering (MBSE), and the **INCOSE (International Council on Systems Engineering) Systems Engineering Handbook**, a process-oriented reference describing systems engineering lifecycle practices including requirements engineering, the V-model, and architecture definition activities covered earlier in this chapter.

**Key Points**

- SysML is a **modeling language** (notation and semantics); it defines how to represent system elements, not the process for developing them.
- The INCOSE Handbook is a **process framework**; it describes what activities to perform and in what sequence, largely independent of any specific notation.
- Architecture frameworks in general separate a system description into multiple **viewpoints** (e.g., structural, behavioral, requirements), each addressing different stakeholder concerns.
- SysML and the INCOSE Handbook are complementary: the Handbook describes the systems engineering process (requirements, architecture, V&V), while SysML provides the modeling artifacts used to execute that process formally.

### SysML Overview

SysML is a graphical modeling language, defined as a profile/extension of UML (Unified Modeling Language), maintained by the Object Management Group (OMG). It provides nine standard diagram types organized into four categories, allowing a single, internally consistent model to capture structure, behavior, requirements, and parametric constraints.

```mermaid
flowchart TD
    SysML["SysML Diagram Taxonomy"]
    Struct["Structure Diagrams"]
    Behav["Behavior Diagrams"]
    Req["Requirement Diagram"]
    Param["Parametric Diagram"]

    SysML --> Struct
    SysML --> Behav
    SysML --> Req
    SysML --> Param

    Struct --> BDD["Block Definition Diagram (BDD)"]
    Struct --> IBD["Internal Block Diagram (IBD)"]
    Struct --> PKG["Package Diagram"]

    Behav --> ACT["Activity Diagram"]
    Behav --> SEQ["Sequence Diagram"]
    Behav --> STM["State Machine Diagram"]
    Behav --> UC["Use Case Diagram"]
```

- **Block Definition Diagram (BDD)** — defines system blocks (components/subsystems), their properties, and hierarchical/compositional relationships; the primary artifact for representing the hierarchy of systems in formal notation.
- **Internal Block Diagram (IBD)** — shows the internal structure of a block, including its parts and the connectors/ports between them; the primary artifact for representing physical architecture interfaces.
- **Activity Diagram** — models functional/behavioral flows of control and data; commonly used to represent functional architecture and Functional Flow Block Diagram-equivalent content.
- **State Machine Diagram** — models discrete states and transitions of a block (e.g., a robot's operational modes: Idle, Homing, Executing, Fault).
- **Sequence Diagram** — models time-ordered interactions between blocks, useful for capturing interface protocol exchanges (e.g., a CAN bus handshake sequence).
- **Use Case Diagram** — models system functions from an external actor's perspective, typically used early during stakeholder needs elicitation.
- **Requirement Diagram** — represents requirements as first-class model elements, with explicit `«satisfy»`, `«verify»`, and `«derive»` relationships that directly implement requirements traceability within the model itself rather than a separate spreadsheet-based RTM.
- **Parametric Diagram** — captures constraint relationships (equations) between block properties, useful for engineering analyses such as mass, power, or thermal budgets.
- **Package Diagram** — organizes model elements into namespaces for large-scale model management.

### SysML Requirement Traceability Example

**Example**

A system requirement "SYS-REQ-014: velocity reduction near personnel" can be modeled as a `Requirement` block element. A `Block` representing the Safety Subsystem is connected to it via a `«satisfy»` relationship, and a `TestCase` element representing the corresponding verification test is connected via a `«verify»` relationship. Because these relationships are native model elements rather than external spreadsheet rows, querying the model directly produces a live, always-current Requirements Traceability Matrix, addressing the traceability-decay pitfall associated with manually maintained RTMs.

```mermaid
flowchart LR
    R["«requirement»<br/>SYS-REQ-014"] -->|"«satisfy»"| B["«block»<br/>Safety Subsystem"]
    R -->|"«verify»"| T["«testCase»<br/>TC-014: Velocity Reduction Test"]
    R -->|"«derive»"| R2["«requirement»<br/>SYS-REQ-014.1<br/>(Detection latency)"]
```

### BDD vs IBD: Structural Modeling of Hierarchy

A BDD captures the **taxonomy** of a system (what block types exist and how they compose), directly formalizing the hierarchy of systems: a top-level block (e.g., Mobile Manipulator Robot) is decomposed via composition (`part` relationships) into subsystem blocks (Locomotion, Manipulation, Perception, Power), each further decomposed into component blocks. An IBD, by contrast, captures the **internal wiring** of a specific block instance — showing the actual parts and the ports/connectors linking them, corresponding to the physical architecture's interface definitions and directly usable as an electronic Interface Control Document.

| Diagram | Primary Question Answered | Corresponds To |
| --- | --- | --- |
| BDD | What types of blocks exist and how do they compose? | Hierarchy of systems, functional/physical decomposition |
| IBD | How are the parts of this specific block connected? | Interfaces, ICDs, physical architecture wiring |
| Activity Diagram | What is the functional flow of this behavior? | Functional architecture |
| Requirement Diagram | What requirements exist and what satisfies/verifies them? | Requirements engineering, RTM |
| Parametric Diagram | What quantitative constraints relate these properties? | Engineering budgets (mass, power, thermal) |

### INCOSE Systems Engineering Handbook Overview

The INCOSE Systems Engineering Handbook is a process-oriented reference aligned with ISO/IEC/IEEE 15288, organizing systems engineering into technical processes, technical management processes, and agreement/organizational processes. Its core technical processes map directly onto the concepts covered in this chapter:

- **Business or Mission Analysis** and **Stakeholder Needs and Requirements Definition** — correspond to the stakeholder needs elicitation activities in requirements engineering.
- **System Requirements Definition** — corresponds to formal requirement specification (e.g., EARS-pattern "shall" statements) at the system level.
- **Architecture Definition** — corresponds to the development of functional and physical architecture views, typically expressed using SysML BDDs, IBDs, and activity diagrams.
- **Design Definition** — corresponds to detailed component design at the bottom of the V-model's left leg.
- **System Analysis** — cross-cutting trade studies and analyses (e.g., budget closure analyses) supporting architecture and design decisions.
- **Implementation, Integration, Verification, Transition, Validation** — correspond directly to the V-model's right leg and implementation point.

```mermaid
flowchart TD
    P1["Business/Mission Analysis"] --> P2["Stakeholder Needs & Requirements Definition"]
    P2 --> P3["System Requirements Definition"]
    P3 --> P4["Architecture Definition"]
    P4 --> P5["Design Definition"]
    P5 --> P6["Implementation"]
    P6 --> P7["Integration"]
    P7 --> P8["Verification"]
    P8 --> P9["Transition"]
    P9 --> P10["Validation"]
```

The Handbook explicitly treats these processes as iterative and recursive across the hierarchy of systems, rather than strictly sequential — the same process set is applied at the system, subsystem, and component levels, consistent with the nested V-model structure.

### Complementary Relationship

$$\text{Architecture Description} = \text{Process (INCOSE Handbook)} \times \text{Notation (SysML)}$$

The INCOSE Handbook prescribes *when* and *why* architecture definition activities occur within the systems engineering lifecycle, while SysML prescribes *how* to formally represent the resulting artifacts (functions, blocks, requirements, constraints). A program can, in principle, follow the INCOSE process without using SysML (e.g., using informal diagrams and spreadsheets), or use SysML tooling without strictly following the INCOSE process structure — but the two are most effective when used together, since SysML's `«satisfy»`/`«verify»`/`«derive»` relationships directly operationalize the traceability discipline the Handbook's processes require.

### Other Architecture Framework References

- **DoDAF (Department of Defense Architecture Framework)** and **MODAF (UK Ministry of Defence Architecture Framework)** — viewpoint-based frameworks common in defense-sector robotics/automation programs, organizing architecture description into operational, systems, and technical viewpoints.
- **ISO/IEC/IEEE 42010** — the international standard defining the general concepts of "architecture description," "viewpoint," and "stakeholder concern" that underlie both SysML-based and DoDAF-style frameworks.
- **UAF (Unified Architecture Framework)** — an OMG standard that unifies DoDAF/MODAF-style viewpoints with SysML-based modeling, increasingly relevant for large multi-domain robotics/automation programs spanning system-of-systems scope.

### Common Pitfalls

- **Notation without process discipline**: adopting SysML tooling without an underlying systems engineering process (e.g., no defined requirements baselining or change control), producing models that are internally consistent but disconnected from actual program governance.
- **Process without formal notation**: following INCOSE Handbook process guidance using only informal diagrams and documents, which tends to reintroduce the traceability-decay and RTM desynchronization risks discussed under requirements engineering.
- **Diagram-type misuse**: using a BDD where an IBD is required (or vice versa) — for example, attempting to show physical wiring in a BDD, which does not capture port/connector-level detail and misrepresents the physical architecture.
- **Over-modeling**: modeling excessive low-value detail in SysML (e.g., component-level parametric constraints for non-critical properties) before higher-priority architecture views are stable, consuming modeling effort without proportional traceability or analysis benefit.

**Next Steps**

- SysML tooling landscape (Cameo Systems Modeler, Rhapsody, open-source SysML v2 tools)
- Model-Based Systems Engineering (MBSE) methodology (e.g., OOSEM)
- DoDAF/MODAF and UAF viewpoint frameworks
- ISO/IEC/IEEE 42010 architecture description concepts
- Parametric diagrams for engineering budget analysis (mass, power, thermal)
- SysML v2 and its relationship to SysML v1
- Digital thread and digital twin integration with MBSE models