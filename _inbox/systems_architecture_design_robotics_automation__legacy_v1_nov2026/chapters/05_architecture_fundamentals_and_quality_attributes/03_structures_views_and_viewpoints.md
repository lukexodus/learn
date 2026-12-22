## Structures, Views and Viewpoints


### Overview

A system's architecture is too rich to be captured in a single diagram. It comprises several distinct **structures**, each of which is a set of elements and the relations among them. To communicate architecture to stakeholders who care about different things, architects document it through **views**, and they define in advance which kinds of views to produce using **viewpoints**.

The three terms are related but distinct:

| Term | Meaning | Analogy |
| --- | --- | --- |
| **Structure** | The actual set of elements and relations that exist in the system (or its design) | The building itself: its walls, wiring, and plumbing |
| **View** | A representation of one or more structures, addressing specific stakeholder concerns | A floor plan, an electrical diagram, a plumbing diagram |
| **Viewpoint** | A specification of the conventions for constructing and using a view: its purpose, audience, concerns, notation, and modeling rules | The drafting standard that says how electrical diagrams are drawn and who reads them |

The vocabulary follows the ISO/IEC/IEEE 42010 standard (viewpoints, views, concerns, stakeholders, architecture description) and the "Views and Beyond" approach of Clements et al. (structures, styles, and views). Terminology differs slightly between sources, so teams should define their terms explicitly in their architecture documentation.

In robotics and automation, the need for multiple views is acute because a single system spans mechanical layout, electrical and power distribution, real-time software, perception and planning software, networks, safety functions, and human interaction. No single representation serves a safety assessor, a control engineer, an electrician, and a software developer equally well.

**Key Points**

- A **structure** is a property of the system; a **view** is a documentation artifact; a **viewpoint** is a template or convention for producing views.
- Each view addresses a defined set of **stakeholder concerns**. A view with no identified audience or concern is usually not worth producing.
- Views must be **consistent** with each other because they describe the same underlying system.
- Different structures support reasoning about different **quality attributes**.
- Documentation should include the **mapping between views** and the **rationale** behind key decisions, not only the diagrams.

### Structures

The Software Engineering Institute (SEI) commonly groups architectural structures into three categories, based on the kind of elements and relations involved. This grouping extends naturally to systems that include hardware.

#### 1. Module Structures

Elements are **implementation units** (packages, libraries, source modules, ROS packages, firmware components). Relations describe static organization and dependency.

- **Decomposition:** "is a submodule of."
- **Uses:** "depends on the correct presence of."
- **Layers:** a constrained form of uses in which upper layers may use lower layers only.
- **Generalization:** "is a kind of" (inheritance or specialization).
- **Data model:** entities and relationships among persistent data.

Module structures support reasoning about **modifiability, portability, work assignment, and build dependencies**.

#### 2. Component-and-Connector (C&C) Structures

Elements are **runtime entities** (processes, threads, nodes, services, controllers, data stores) and **connectors** (topics, services, shared memory, fieldbus links, message queues, RPC). Relations describe **attachment**, that is, which components use which connectors.

- **Service-oriented** and **client-server** structures.
- **Publish-subscribe** structures.
- **Pipe-and-filter** and **data-flow** structures.
- **Shared-data** (blackboard, world model) structures.
- **Process (concurrency)** structures, including tasks and scheduling.

C&C structures support reasoning about **performance, real-time behavior, availability, security, and runtime behavior**.

#### 3. Allocation Structures

Elements are **software elements and environmental elements** (hardware, networks, people, teams, file systems). Relations describe **mapping** between them.

- **Deployment:** software to compute hardware and networks.
- **Implementation:** modules to files and repositories.
- **Work assignment:** modules to teams or organizations.
- **Physical/installation:** components to physical locations, cabinets, and cabling.

Allocation structures support reasoning about **performance, availability, safety separation, installation, and organizational planning**.

```mermaid
flowchart LR
    subgraph Module Structure
        M1[perception package] --> M2[common_msgs package]
        M3[planning package] --> M2
        M4[control package] --> M2
    end
    subgraph C&C Structure
        C1[Perception Node] -- topic: objects --> C2[Planner Node]
        C2 -- topic: trajectory --> C3[Controller Process]
    end
    subgraph Allocation Structure
        H1[Edge GPU Computer]
        H2[Real-Time Controller]
    end
    M1 -.implemented as.-> C1
    M3 -.implemented as.-> C2
    M4 -.implemented as.-> C3
    C1 -.deployed on.-> H1
    C2 -.deployed on.-> H1
    C3 -.deployed on.-> H2
```

This diagram shows how one system has several structures related by mappings: modules are implemented as runtime components, which are deployed onto hardware.

### Views

A **view** represents a set of related structures from the perspective of a set of stakeholders and their concerns. Views are the documents architects actually produce and review.

Every view should state:

1. **Primary presentation:** the diagram or table, with a legend for notation.
2. **Element catalog:** definitions of elements, their properties, and interfaces.
3. **Context:** how the view relates to the system's environment.
4. **Variability guide:** where and how the view can vary (for product lines or configurations).
5. **Rationale:** why the structure was chosen, including alternatives considered.

#### Common Views for Robotic and Automation Systems

| View | Structure Type | Primary Concerns | Typical Consumers |
| --- | --- | --- | --- |
| Module/layered view | Module | Modifiability, dependency control, portability | Developers, maintainers |
| Runtime (C&C) view | C&C | Data flow, message rates, coupling, failure propagation | Software architects, integrators |
| Timing/concurrency view | C&C | Latency, jitter, scheduling, priority | Control and real-time engineers |
| Deployment view | Allocation | Compute placement, network load, redundancy | Integrators, IT/OT staff |
| Safety/fault-containment view | C&C and Allocation | Hazard isolation, safe states, independence of safety functions | Safety assessors |
| Physical/electrical view | Allocation | Wiring, power, cabinet layout, sensor placement | Electrical and mechanical engineers |
| Data view | Module | Data schemas, persistence, logging, traceability | Developers, auditors |
| Security view | C&C and Allocation | Trust boundaries, authentication, network segmentation | Security engineers |
| Behavioral/mode view | Behavior overlay | Operating modes, state transitions, fault handling | Operators, safety and test engineers |

Standards commonly relevant to robotics and automation, such as ISO 10218, IEC 61508, and ISO 13849, often demand evidence that maps naturally onto safety and deployment views. Applicability depends on the product and jurisdiction and should be confirmed for each project.

#### Behavior and Supplementary Documentation

Structures show what exists, not how elements behave over time. Views are typically supplemented by **behavior descriptions**, such as sequence diagrams, state machines, and activity or data-flow diagrams, to explain interactions and modes.

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> Automatic: start command and safety OK
    Automatic --> ProtectiveStop: protective field violated
    ProtectiveStop --> Automatic: field clear and reset acknowledged
    Automatic --> Idle: cycle complete
    ProtectiveStop --> Fault: stop timing exceeded
    Fault --> Idle: maintenance reset
```

**Explanation**

This state machine belongs to a behavioral/mode view. It shows operating modes and transitions that no structural diagram captures on its own.

### Viewpoints

A **viewpoint** is a reusable specification for a kind of view. ISO/IEC/IEEE 42010 describes a viewpoint as establishing the conventions for constructing, interpreting, and analyzing a view. A viewpoint definition typically includes:

| Element | Description |
| --- | --- |
| Name | Identifier for the viewpoint |
| Stakeholders | Who the resulting views are for |
| Concerns | The concerns the viewpoint frames |
| Model kinds | The notations and modeling languages used |
| Correspondence rules | Rules relating this viewpoint's models to others |
| Analysis methods | How views can be checked or evaluated |
| Conventions | Naming, symbols, level of detail, and constraints |

Defining viewpoints up front makes architecture documentation **consistent, reviewable, and reusable** across projects and teams.

**Example**

```markdown
# Viewpoint: Timing and Concurrency

## Stakeholders
Control engineers, real-time software developers, safety assessors

## Concerns
- Does each control loop meet its deadline?
- Where can priority inversion or unbounded blocking occur?
- What is the end-to-end latency from sensor input to actuator output?

## Model Kinds
- Task/thread table (period, priority, worst-case execution time, core)
- End-to-end latency chain diagram
- Scheduling analysis worksheet

## Correspondence Rules
- Every task must map to a component in the Runtime (C&C) view.
- Every task must be assigned to a node in the Deployment view.

## Analysis Methods
- Rate-monotonic or response-time analysis
- Measured worst-case latency on target hardware

## Conventions
- Times in microseconds; priorities as integers, higher value = higher priority
```

For a simple periodic task set, a classical sufficient (not necessary) schedulability check under rate-monotonic scheduling is the Liu and Layland utilization bound:

$$U = \sum_{i=1}^{n} \frac{C_i}{T_i} \le n\left(2^{1/n} - 1\right)$$

where $C_i$ is the worst-case execution time and $T_i$ is the period of task $i$. This test assumes independent, preemptible periodic tasks with deadlines equal to periods, so real systems with shared resources, jitter, or non-preemptible sections require more detailed analysis.

### Stakeholders, Concerns, and Views

The relationship among stakeholders, concerns, viewpoints, and views is central to the ISO/IEC/IEEE 42010 model:

```mermaid
flowchart LR
    SH[Stakeholder] -- has --> CN[Concern]
    VP[Viewpoint] -- frames --> CN
    VW[View] -- governed by --> VP
    VW -- part of --> AD[Architecture Description]
    AD -- describes --> SYS[System of Interest]
    VW -- addresses --> CN
```

A useful practice is to build a **concern-to-view matrix**, confirming that every stakeholder concern is addressed by at least one view and that no view exists without a purpose.

| Concern | Runtime View | Timing View | Deployment View | Safety View | Physical View |
| --- | --- | --- | --- | --- | --- |
| Control loop meets deadline |  | X | X |  |  |
| Safety function independent of planner | X |  | X | X |  |
| Camera replaced without planner changes | X |  |  |  |  |
| Cabinet fits power and cooling budget |  |  | X |  | X |
| Failure of perception node contained | X |  | X | X |  |

### Consistency and Correspondence Between Views

Because views describe one system, they can contradict each other. Typical inconsistencies include a runtime view showing a component that the deployment view never allocates, or a timing view assuming a core that does not exist in the hardware.

Approaches to maintaining consistency:

- **Correspondence rules:** explicit statements linking elements across views (for example, "each runtime process appears in the deployment view exactly once").
- **Single source of truth:** generate views from a shared model rather than drawing each by hand, using model-based tools such as SysML or the C4 model where appropriate.
- **Mapping tables:** record how module, runtime, and hardware elements correspond.
- **Automated checks:** validate configuration files, launch files, or deployment manifests against the documented architecture.
- **Review checklists:** include cross-view consistency as an explicit review item.

**Example: mapping table**

| Module (Implementation) | Runtime Component | Deployed On | Owner Team |
| --- | --- | --- | --- |
| `perception_pkg` | Perception Node | Edge GPU computer | Perception |
| `planner_pkg` | Planner Node | Edge GPU computer | Autonomy |
| `motion_ctrl_fw` | Real-Time Controller | Safety-rated controller | Controls |
| `safety_monitor_fw` | Safety Monitor | Safety-rated controller | Safety |

### Frameworks and Notations

Several established frameworks organize views and viewpoints. The following are widely referenced:

| Framework | Idea |
| --- | --- |
| **ISO/IEC/IEEE 42010** | Conceptual model and requirements for architecture descriptions: stakeholders, concerns, viewpoints, views, correspondences, rationale |
| **Kruchten 4+1** | Logical, process, development, and physical views tied together by scenarios (use cases) |
| **SEI Views and Beyond** | Module, C&C, and allocation styles documented as views with supporting documentation |
| **Rozanski and Woods** | Viewpoints and perspectives (cross-cutting quality concerns such as performance, security, availability) |
| **C4 model** | Hierarchical diagrams: context, containers, components, code |
| **SysML / MBSE** | Model-based systems engineering with block definition, internal block, requirement, and activity diagrams for hardware-software systems |
| **ISO/IEC/IEEE 42020 and 42030** | Architecture processes and evaluation (see the standards for scope) |

**Perspectives versus views:** Rozanski and Woods distinguish views (which describe structure) from perspectives (which are cross-cutting quality lenses, such as security or performance, applied to several views). This is a helpful complement when a quality attribute cannot be localized to one diagram.

### Selecting Which Views to Produce

Producing every possible view is costly and rarely useful. A practical selection process:

1. **List stakeholders** and their concerns.
2. **Map concerns to candidate viewpoints.**
3. **Prioritize by risk and architectural significance:** views that address the highest-risk concerns and architecturally significant requirements come first.
4. **Choose a minimum viable set**, typically a module view, a runtime view, and a deployment view, adding timing, safety, security, and physical views as risk and standards demand.
5. **Define each viewpoint briefly** so views are consistent.
6. **Review and iterate** as concerns and risks evolve.

**Example: minimal view set by system type**

| System | Suggested Minimum Views |
| --- | --- |
| Cloud-connected fleet management platform | Module, runtime, deployment, security, data |
| Collaborative robot cell | Module, runtime, timing, deployment, safety, physical/electrical |
| Autonomous mobile robot | Module, runtime, timing, deployment, safety, behavior/mode |
| Robotic learning pipeline (offline) | Module, data, runtime, deployment |

### Worked Example: Documenting a Pick-and-Place Cell

**Example**

**System:** a robot cell that picks parts from a conveyor using vision and places them into trays, with a light curtain protecting the operator station.

**Stakeholders and concerns**

| Stakeholder | Concern |
| --- | --- |
| Safety assessor | Is the light curtain path independent of the vision and planning software? |
| Control engineer | Is the trajectory controller deadline met at the target cycle rate? |
| Integrator | Which hardware runs which software, and how is it wired? |
| Software developer | How can the vision algorithm be replaced without touching motion control? |
| Operator | What does the cell do when a fault occurs? |

**Views produced**

1. **Module view (layered):** application logic above vision and motion services, above a hardware abstraction layer.
2. **Runtime view (C&C):** vision service, pick planner, motion controller, safety controller, and the connectors between them.
3. **Timing view:** task table and end-to-end latency chain from camera trigger to gripper actuation.
4. **Deployment view:** vision and planner on an industrial PC, motion control on the robot controller, and the light curtain wired to a safety relay or safety PLC.
5. **Safety view:** the safety function boundary and the independence argument.
6. **Mode view:** operating modes and transitions, including protective stop and recovery.

```mermaid
flowchart LR
    CAM[Camera] --> VIS[Vision Service]
    VIS -- part poses --> PLN[Pick Planner]
    PLN -- trajectory --> MC[Motion Controller]
    MC --> ROB[Robot Arm]
    LC[Light Curtain] --> SP[Safety PLC]
    SP -- safe stop signal --> ROB
    SP -. status .-> PLN
```

**Explanation**

This runtime view makes an architectural argument visible: the light curtain drives the robot stop through a separate safety path, so a failure in the vision or planning software cannot disable the protective function. The independence claim itself must still be supported by analysis and evidence appropriate to the applicable safety standard.

### Documenting Rationale and Decisions

Views should be paired with **rationale**: the reasons decisions were made and the alternatives rejected. Architectural Decision Records (ADRs) are a lightweight way to capture this. Each significant structural decision (for example, "use a publish-subscribe runtime structure for perception data") should link to the views it affects and the quality attributes it serves.

### Evaluating Views and Structures

Views support analysis when they are precise enough to reason over. Examples of analyses tied to specific structures:

| Structure | Analysis Enabled |
| --- | --- |
| Module (uses/layers) | Dependency cycle detection, change impact analysis |
| C&C (data flow) | Latency chain estimation, bottleneck identification, failure propagation analysis |
| C&C (concurrency) | Schedulability and priority-inversion analysis |
| Allocation (deployment) | Network load estimation, single-point-of-failure identification |
| Allocation (physical) | Power, thermal, and cable-length budgets |

Estimates from views are only as reliable as the underlying assumptions, so results should be validated by measurement, simulation, or testing on target hardware.

### Common Pitfalls

- Producing one large "everything" diagram that serves no stakeholder well.
- Drawing boxes and arrows without defined element and relation types, so the meaning of a line is ambiguous.
- Mixing structures within a single diagram (for example, showing modules, processes, and hardware together without a legend).
- Creating views with no identified stakeholder or concern.
- Letting views drift out of sync with each other or with the implemented system.
- Omitting rationale, mappings, and interface definitions.
- Neglecting non-software views (physical, electrical, safety) in systems where hardware and safety dominate.
- Treating documentation as a one-time deliverable rather than a living artifact updated as the system evolves.
- Defining viewpoints so heavily that documentation cost outweighs its value.

### Conclusion

Architecture is documented and reasoned about through **structures** (the elements and relations that exist), **views** (representations of those structures for particular stakeholders and concerns), and **viewpoints** (the conventions that govern how views are built and used). Module, component-and-connector, and allocation structures give complementary lenses on a system, and each supports reasoning about different quality attributes. In robotics and automation, where mechanical, electrical, real-time, safety, and software concerns intersect, a deliberately chosen set of consistent, stakeholder-driven views, supported by correspondence rules and recorded rationale, allows teams to communicate, analyze, verify, and evolve the architecture with confidence.

**Related Topics**

- ISO/IEC/IEEE 42010 architecture descriptions and architecture frameworks
- Kruchten 4+1 view model and scenario-driven documentation
- Module, component-and-connector, and allocation architectural styles
- Architectural perspectives for cross-cutting quality attributes
- Model-based systems engineering with SysML
- C4 model and lightweight architecture diagramming
- Architectural decision records and rationale capture
- Architecture consistency checking and traceability
- Quality attribute scenarios and architecture evaluation