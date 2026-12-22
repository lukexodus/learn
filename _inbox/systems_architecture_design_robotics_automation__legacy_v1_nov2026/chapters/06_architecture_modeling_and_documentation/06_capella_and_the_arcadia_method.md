## Capella and the Arcadia Method


### Overview

**Arcadia** (Architecture Analysis & Design Integrated Approach) is a model-based systems engineering (MBSE) method originally developed by Thales. **Capella** is the open-source modeling workbench that implements Arcadia. Capella is hosted by the Eclipse Foundation, and its ecosystem is maintained by Thales, the Eclipse community, and commercial partners. Together they provide a structured way to define **needs, functions, logical structure, physical structure, and allocation** for complex systems, with a strong emphasis on separating problem-space concerns from solution-space concerns.

The method is well suited to robotics and automation systems, where operational needs, functional behavior, computing hardware, and safety constraints must be traced consistently from stakeholder needs down to implementable architecture.

**Key Points**

- Arcadia is a **method** (process plus modeling concepts). Capella is a **tool** (editor, diagrams, validation, tooling) that supports it.
- Arcadia structures a model into **perimeter-based engineering levels** called *architectural layers*, each with its own viewpoint and set of diagrams.
- Capella uses its own semantics, inspired by but not identical to SysML. It is not a UML/SysML profile.
- *[Unverified: exact current Capella release number, Eclipse project status details, and the list of officially supported add-ons. Verify against the Eclipse Capella site and release notes.]*

---

### Design Philosophy of Arcadia

1. **Need before solution.** Operational and system needs are formalized before any solution structure is chosen.
2. **Function-driven and structure-driven co-design.** Functions are defined first and then allocated to components, but component decisions may feed back into functional refinement.
3. **Multiple viewpoints on one model.** Functional, structural, behavioral, data, and physical viewpoints reference the same underlying model elements.
4. **Traceability by construction.** Elements in a lower layer trace to elements in the layer above, so intent and rationale remain navigable.
5. **Explicit trade-off support.** Architectural alternatives are evaluated against viewpoints (performance, safety, cost, integration, and others) with justifiable choices.

---

### The Arcadia Engineering Layers

Arcadia defines four principal architectural layers, plus supporting engineering activities.

| Layer | Abbreviation | Question answered | Focus |
| --- | --- | --- | --- |
| Operational Analysis | OA | *What do users and stakeholders need to accomplish?* | Actors, entities, operational capabilities, activities, and interactions in the operational context |
| System Analysis | SA | *What must the system do for its users?* | System boundary, system functions, external actors, functional exchanges, system capabilities and missions |
| Logical Architecture | LA | *How will the system work at a technology-independent level?* | Logical components, logical functions, interfaces, and refined behavior |
| Physical Architecture | PA | *How will the system be built?* | Physical components (behavior and implementation nodes), deployment, and technology choices |

A fifth activity, **End-Product Breakdown Structure (EPBS)**, defines configuration items and component integration contracts for development and procurement.

```mermaid
flowchart TD
    OA["Operational Analysis (OA)<br/>What do users need to accomplish?"]
    SA["System Analysis (SA)<br/>What must the system do?"]
    LA["Logical Architecture (LA)<br/>How will it work, technology-independent?"]
    PA["Physical Architecture (PA)<br/>How will it be built?"]
    EPBS["EPBS<br/>Configuration items and contracts"]

    OA -->|"derive needs"| SA
    SA -->|"define solution structure"| LA
    LA -->|"map to technology"| PA
    PA -->|"define items"| EPBS

    SA -.->|"feedback on feasibility"| OA
    LA -.->|"feedback on scope"| SA
    PA -.->|"feedback on constraints"| LA
```

The dashed arrows indicate that Arcadia is not a strict waterfall. Constraints discovered at lower layers routinely feed back to upper layers.

---

### Core Modeling Concepts by Layer

#### Operational Analysis (OA)

Purpose: understand the operational context **independently of the system**, so requirements come from real stakeholder activity and not from assumed solutions.

| Concept | Meaning |
| --- | --- |
| Operational Entity | An organization or role in the operational context (for example, Warehouse Operator, Facility Safety Officer) |
| Operational Actor | An individual role interacting in the operational environment |
| Operational Activity | Something performed by an entity or actor to achieve a goal |
| Operational Interaction | An exchange between activities |
| Operational Capability | A high-level ability an entity needs, realized by activities |
| Operational Process | A sequence of activities realizing a capability |
| Operational Scenario | An interaction sequence for a capability |

Typical diagrams: **Operational Entity Blank (OEB)**, **Operational Architecture Blank (OAB)**, **Operational Capabilities Blank (OCB)**, **Operational Activity Interaction Blank (OAIB)**, and Operational Process descriptions.

#### System Analysis (SA)

Purpose: define the **system boundary** and what the system must provide, treating the system as a black box.

| Concept | Meaning |
| --- | --- |
| System | The system of interest as a single component |
| Actor (system-level) | External entities (human or system) that interact with it |
| System Function | A function the system performs |
| Functional Exchange | Data, energy, or material flow between functions |
| Capability | A system ability to support one or more missions |
| Mission | An overarching objective of the system for its users |
| Scenario | A time-ordered interaction between the system and actors |
| Functional Chain | A path through functions across a capability (basis for latency and performance viewpoints) |

Typical diagrams: **System Architecture Blank (SAB)**, **System Data Flow Blank (SDFB)**, **Mission Capability Blank (MCB)**, **Contextual Component Detailed Interfaces (CC-DI)**, and scenario/sequence views.

#### Logical Architecture (LA)

Purpose: define a **technology-independent** decomposition into logical components, deciding *how* the system is organized to satisfy the functions.

| Concept | Meaning |
| --- | --- |
| Logical Component | A structural unit (for example, Perception, Navigation, Motion Control, Safety Supervisor) |
| Logical Function | A function allocated to logical components |
| Component Exchange | A link between components carrying functional exchanges |
| Interface | Grouped exchange items for a component boundary |
| Port | A component connection point |
| State Machine / Mode | Behavior descriptions of components |
| Exchange Item | Data, event, or physical flow definition |

Typical diagrams: **Logical Architecture Blank (LAB)**, **Logical Data Flow Blank (LDFB)**, **Logical Component Detailed Interfaces (CC-DI)**, and modes-and-states diagrams.

#### Physical Architecture (PA)

Purpose: define the **implementable** structure with technology choices.

| Concept | Meaning |
| --- | --- |
| Behavior Physical Component | Component that realizes behavior (for example, a software application) |
| Node Physical Component | Component that hosts behavior (for example, a processor, ECU, or PLC) |
| Deployment Link | Allocation of behavior components to nodes |
| Physical Link / Path | Physical connections (Ethernet, CAN, EtherCAT) and their routing |
| Physical Port | Physical interface on a node |

Typical diagrams: **Physical Architecture Blank (PAB)**, **Physical Data Flow Blank (PDFB)**, and deployment views.

---

### Cross-Layer Mechanisms

| Mechanism | Description |
| --- | --- |
| **Realization (trace) links** | Elements in a lower layer realize elements in the layer above (for example, a logical function realizes a system function) |
| **Allocation** | Functions are allocated to components, and behavior components are deployed to nodes |
| **Functional Chains** | Sequences of functions tracing a path across functions (used for end-to-end analysis) |
| **Capability realization** | Capabilities are refined across layers into detailed scenarios |
| **Requirements linkage** | Requirements can be imported and linked to model elements *(typically via add-ons or integrations; verify your toolchain)* |
| **Configuration items** | EPBS items derive from physical components |

**Key Points**

- The **trace (realization) chain** OA → SA → LA → PA is what enables impact analysis, since a change to a need or a function can be followed downward to affected components.
- The same function can appear at multiple layers, refined at each. The model records the refinement relationships instead of duplicating unrelated copies.

---

### Capella Workbench

#### Main Capabilities

| Capability | Description |
| --- | --- |
| **Model editor** | Project Explorer plus semantic browser, with properties editing |
| **Diagram editors** | Layer-specific diagrams generated as views over the semantic model |
| **Model validation** | Rule-based checks (for example, unallocated functions, missing links) |
| **Transition tooling** | Semi-automated propagation of elements between layers (for example, OA to SA, SA to LA) |
| **Model queries and filters** | Search and filter elements and diagrams by criteria |
| **Documentation export** | Reports and document generation (for example, via Publication or add-on tooling) |
| **Extensibility** | Eclipse-based plugin architecture and viewpoint/add-on mechanisms |
| **Team collaboration** | Multi-user work through model-repository add-ons, or via file-based version control *(see caveats below)* |

#### Model vs. Diagram

An important concept: in Capella the **model** is the source of truth, and **diagrams are views**. Deleting an element from a diagram removes it only from that view, while deleting it from the model removes it everywhere. This distinction is the most common source of confusion for new users.

#### Extensibility and Ecosystem

Capella is extensible through Eclipse plugins and the **Capella Add-ons** mechanism. Commonly referenced add-ons and integrations include:

- **Requirements** import/linking add-ons
- **Publication / documentation generation**
- **Model-collaboration** (server-based repositories for concurrent editing)
- **Simulation and co-simulation** connectors
- **Python-based scripting** (for example, via community bridges such as *py4j*-based tools or pyCapella-style libraries)
- **Viewpoints** for specific analyses (for example, safety, performance, or cost)

*[Unverified: exact add-on names, maintenance status, compatibility with the current Capella release, and licensing. Verify against the Capella add-on catalog and the Eclipse project pages.]*

---

### Worked Example: Autonomous Mobile Robot (AMR)

This section walks through a compact, illustrative Arcadia model of a warehouse AMR. *[Inference: this is a pedagogical model, and all names and values are illustrative.]*

#### OA: Operational Analysis

- **Operational entities**: Warehouse Operations, Safety Office, Maintenance Team
- **Operational actors**: Operator, Safety Officer, Technician
- **Operational capability**: *Transport goods within the facility safely*
- **Operational activities**: Request Transport, Assign Priority, Monitor Safety Zones, Perform Maintenance

The OA layer intentionally says nothing about a robot. It records what the organization needs to accomplish.

#### SA: System Analysis

- **System of interest**: AMR System
- **Actors**: Operator, Fleet Management System, Human Bystander, Facility Infrastructure
- **Missions**: *Deliver payloads autonomously*
- **Capabilities**: *Navigate to goal*, *Avoid obstacles*, *Stop safely on hazard*
- **System functions**: Accept Task, Plan Route, Sense Environment, Follow Path, Detect Hazard, Execute Safe Stop, Report Status
- **Functional chain (example)**: `Sense Environment → Detect Hazard → Execute Safe Stop`, with an end-to-end latency constraint attached as a property or constraint element

#### LA: Logical Architecture

Logical components and their function allocation:

| Logical Component | Allocated Functions |
| --- | --- |
| Task Manager | Accept Task, Report Status |
| Perception | Sense Environment |
| Navigation | Plan Route |
| Motion Control | Follow Path |
| Safety Supervisor | Detect Hazard, Execute Safe Stop |

#### PA: Physical Architecture

| Physical Component | Kind | Hosts / Realizes |
| --- | --- | --- |
| Edge Computer | Node | Perception, Navigation, Task Manager (as behavior components) |
| Motion Controller MCU | Node | Motion Control |
| Safety PLC | Node | Safety Supervisor |
| LiDAR Sensor | Node (device) | Sensing interface |
| CAN Bus, Ethernet | Physical links | Component exchanges between nodes |

```mermaid
flowchart LR
    subgraph OA["OA"]
        OC["Operational Capability:<br/>Transport goods safely"]
    end
    subgraph SA["SA"]
        SF1["Sense Environment"]
        SF2["Detect Hazard"]
        SF3["Execute Safe Stop"]
        SF1 --> SF2 --> SF3
    end
    subgraph LA["LA"]
        LC1["Perception"]
        LC2["Safety Supervisor"]
        LC3["Motion Control"]
    end
    subgraph PA["PA"]
        N1["Node: Edge Computer"]
        N2["Node: Safety PLC"]
        N3["Node: Motion MCU"]
    end

    OC -->|"drives needs"| SF1
    SF1 -.->|"realized by"| LC1
    SF2 -.->|"realized by"| LC2
    SF3 -.->|"realized by"| LC2
    LC1 -.->|"deployed on"| N1
    LC2 -.->|"deployed on"| N2
    LC3 -.->|"deployed on"| N3
```

This condensed view shows traceability: an operational need drives system functions, which are realized by logical components, which are deployed on physical nodes. In Capella, each of these relationships is stored in the model and viewable through layer-specific diagrams.

---

### Arcadia Method Activities and Workflow

| Phase | Activities | Outputs |
| --- | --- | --- |
| **Operational analysis** | Identify entities and actors, capture operational activities and capabilities | Operational needs and scenarios |
| **System needs analysis** | Define system boundary, functions, missions, capabilities | System requirements basis, functional chains |
| **Logical architecture** | Identify candidate components, allocate functions, define interfaces and behavior | Logical architecture, interface definitions |
| **Physical architecture** | Choose technologies, define nodes and deployment, refine interfaces | Physical architecture, deployment plan |
| **EPBS** | Define configuration items, derive component requirements | Integration and procurement contracts |
| **Viewpoint analysis** (continuous) | Evaluate performance, safety, cost, integration, interfaces | Justified architectural decisions |

```mermaid
flowchart TD
    A["Capture stakeholder needs (OA)"] --> B["Define system boundary and functions (SA)"]
    B --> C["Build logical decomposition (LA)"]
    C --> D["Allocate to technology (PA)"]
    D --> E["Define configuration items (EPBS)"]
    B --> V{"Viewpoint analysis"}
    C --> V
    D --> V
    V -->|"Constraints violated"| C
    V -->|"Accepted"| E
    E --> F["Verify traceability and export documentation"]
```

**Key Points**

- **Viewpoints** are the mechanism for architectural justification: performance (latency, throughput), safety (hazard coverage), integration (interface completeness), cost, and others.
- Iterating between layers is expected and encouraged.

---

### Functional Chains and Performance Reasoning

A functional chain represents an end-to-end path through system functions. It supports latency and performance reasoning. For a chain of $k$ functions, an additive latency budget can be written as:

$$L_{chain} = \sum_{j=1}^{k} \left( L_{exec,j} + L_{comm,j} \right)$$

where $L_{exec,j}$ is the execution time of function $j$ on its allocated node and $L_{comm,j}$ is the communication delay of the exchange feeding it. Arcadia and Capella let you attach such properties to functions and exchanges and compare the aggregated result to a requirement, typically through a viewpoint or a custom analysis. *[Inference: Capella provides the model structure and property carriers. Automatic latency computation typically requires an add-on or an external script, so verify what your toolchain supports.]*

A related node-level utilization check can be expressed as:

$$U_{node} = \sum_{i \in node} \frac{C_i}{T_i}$$

where $C_i$ is the estimated execution time and $T_i$ is the period of function $i$ allocated to that node. Values below 1 are necessary but not sufficient for schedulability. Real-time schedulability analysis needs a scheduling model beyond the architecture model itself.

---

### Behavior Modeling in Capella

| Behavior view | Use |
| --- | --- |
| **Scenarios** (sequence-like) | Time-ordered exchanges between actors and components |
| **Modes and States** | State machines describing operating modes (for example, Nominal, Degraded, SafeStop) |
| **Functional chains** | Data-flow paths with optional involvement/sequence semantics |
| **Function and component exchanges** | Data, energy, or material flows |
| **Exchange items** | Typed definitions of what flows (data, event, operation, or physical items) |

Robotics-specific tips:

- Model **operating modes** (manual, autonomous, maintenance, emergency stop) as states at the SA or LA level and tie functions and components to the modes in which they are active.
- Express **safety-related timing** as constraints on functional chains, and reference the resulting requirements in the safety analysis.

---

### Data and Interface Modeling

- **Exchange Items** define what is exchanged, and can carry structured data definitions through **Classes**, **Data Types**, and **Enumerations** in the *Data* package of each layer.
- **Interfaces** group exchange items and are provided or required by component ports.
- **Component exchanges** carry one or more functional exchanges and can be allocated to physical links in PA.

For robotics middleware such as ROS 2 or DDS, one common convention is to model each topic, service, or action as an **exchange item** and map the interface definition (for example `.msg`, `.srv`, `.action`) to a Capella data type. *[Inference: this mapping is a modeling convention. There is no official Capella–ROS 2 standard, and any automation for it would be custom or third-party.]*

---

### Collaboration, Versioning, and Model Management

| Approach | Notes |
| --- | --- |
| **Version control on the model files** | The Capella project is stored as XML-based files. Textual merge of concurrent edits can be difficult, so many teams restrict parallel edits or split the model into fragments |
| **Model fragmentation and libraries** | Large models can be split into referenced fragments and reusable libraries |
| **Server-based collaboration add-ons** | Provide concurrent editing with locking or merging *(availability, licensing, and maturity vary; verify)* |
| **Model comparison/merge tooling** | Semantic compare and merge tools exist in the Eclipse ecosystem *(verify support for your Capella version)* |

**Key Points**

- Treat the model as a **shared engineering asset** with defined ownership per layer or subsystem.
- Establish naming and modeling conventions early, since they are hard to retrofit.

---

### Comparison with Related Approaches

| Aspect | Capella / Arcadia | SysML (v1 / v2) | UML | AADL |
| --- | --- | --- | --- | --- |
| Nature | Method plus tool | Language (tool-independent) | Language | Language |
| Primary focus | System and architecture engineering across OA to PA | General systems engineering | Software design | Embedded real-time architecture with analysis semantics |
| Built-in methodology | Yes (Arcadia) | No (methodology-neutral) | No | Partial (workflow guidance, no full method) |
| Layered engineering levels | Yes (OA/SA/LA/PA) | Not prescribed | Not prescribed | Not prescribed |
| Native timing analysis | Limited (model support, external analysis) | Requires extensions | Requires extensions | Strong (schedulability, latency, error model) |
| Tooling | Capella (Eclipse) | Many vendors | Many vendors | OSATE and others |

Capella and AADL are complementary. Capella captures needs, functions, and architecture decisions, while AADL can then be used for detailed timing and fault analysis of the embedded architecture. Bridges and model transformations between them are discussed in the literature. *[Unverified: maturity and availability of Capella-to-AADL or Capella-to-SysML transformations. Verify current tooling before planning around them.]*

---

### Best Practices

1. **Do not skip OA and SA.** Jumping directly to components produces architectures that are hard to justify against real needs.
2. **Keep layer discipline.** Avoid leaking technology choices into LA. Technology belongs in PA.
3. **Allocate every function.** Use validation rules to detect unallocated functions and orphan components.
4. **Use functional chains for key scenarios.** Especially safety-critical and timing-critical paths.
5. **Define exchange items and interfaces early.** Interface completeness is a leading cause of integration problems.
6. **Use viewpoints to record trade-off rationale.** Alternatives considered and criteria applied should be traceable.
7. **Model modes and states** for systems with safe-stop, degraded, or maintenance behavior.
8. **Agree on conventions** for naming, package structure, and diagram layout before large-scale modeling.
9. **Run validation regularly** and treat findings as work items.
10. **Export documentation from the model** instead of maintaining parallel documents.

---

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Treating Capella as a drawing tool | Diagrams diverge from a consistent semantic model | Build in the model, and use diagrams as views |
| Deleting elements from diagrams only | Model retains orphaned elements | Distinguish "delete from diagram" from "delete from model" |
| Mixing abstraction levels in one layer | Confusing, unreviewable architecture | Keep OA/SA/LA/PA scope disciplined |
| Skipping transitions or manual copying between layers | Broken traceability | Use transition tooling and realization links |
| Over-modeling detail early | Slow progress and heavy rework | Refine iteratively, starting with critical scenarios |
| No ownership or fragmentation strategy for large models | Merge conflicts and inconsistent edits | Split into fragments and define ownership |
| Treating architecture-level timing values as verified | False confidence in schedulability | Validate with measurement and dedicated real-time analysis |
| Assuming an add-on exists for every workflow | Late discovery of tooling gaps | Confirm add-on availability and compatibility early |

---

### Conclusion

Arcadia provides a disciplined, layered method for moving from operational needs to implementable architecture, and Capella provides the open-source workbench that keeps all viewpoints consistent within one semantic model. Its main strengths are traceability from need to physical solution, explicit separation of problem and solution spaces, and viewpoint-based architectural justification. For robotics and automation, it offers a structured way to relate operational scenarios, safety-related functions, logical decomposition, and hardware allocation. Detailed timing and fault analysis generally require complementary techniques or tools, and add-on availability and version compatibility should be confirmed for your specific toolchain.

**Related Topics**

- Capella diagram types in depth (OAB, SAB, LAB, PAB, and data flow blanks)
- Arcadia viewpoints (safety, performance, cost, integration, interface)
- Capella add-ons: requirements, publication, collaboration, and scripting
- Capella model validation rules and custom rule authoring
- Functional chain modeling and end-to-end latency budgeting
- Modes and states modeling for robotic operating modes
- Model-based safety analysis with Capella (FMEA and fault tree integration)
- Capella and SysML v2 interoperability
- Capella-to-AADL transformation for timing and fault analysis
- Model versioning, fragmentation, and collaboration strategies
- MBSE adoption strategy and model governance