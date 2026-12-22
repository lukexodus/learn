## Architecture Frameworks and Viewpoints


### Overview

A **Cyber-Physical System (CPS)** integrates computation, networking, and physical processes. In Industry 4.0 (smart factories, robotic cells, AGVs, predictive-maintenance platforms, digital-twin-driven lines), a single system involves mechanical, electrical, control, software, network, safety, security, and human-factors concerns, each owned by different stakeholders and expressed in different notations. No single diagram or model can serve them all.

Architecture description practice addresses this with a small set of shared concepts, standardized in **ISO/IEC/IEEE 42010** (Systems and software engineering, Architecture description):

- **Architecture:** the fundamental concepts or properties of a system in its environment, embodied in its elements, their relationships, and the principles of its design and evolution.
- **Architecture Description (AD):** the work product used to express an architecture.
- **Stakeholder:** an individual, team, organization, or class thereof having an interest in the system.
- **Concern:** an interest in a system relevant to one or more stakeholders (e.g., latency, safety, maintainability, cost, interoperability).
- **Viewpoint:** a convention for constructing, interpreting, and analyzing one kind of view. It names the concerns it frames, the model kinds it uses, and the rules it applies.
- **View:** a work product expressing the architecture of the system from the perspective of specific concerns, governed by a viewpoint.
- **Model Kind:** a type of model (e.g., state machine, block diagram, deployment diagram) used within a viewpoint.
- **Architecture Framework:** a set of conventions, principles, and practices for architecture description within a domain or stakeholder community, typically defining viewpoints, correspondence rules, and sometimes a method.
- **Correspondence and Correspondence Rule:** a relation between AD elements (across views) and a rule that governs it, used to keep views consistent.
- **Architecture Rationale:** the reasoning behind architectural decisions.

**Key Points**

- A **view** answers concerns of specific stakeholders; a **viewpoint** is the reusable template that defines how to build such a view.
- An **architecture framework** packages viewpoints, model kinds, and correspondence rules for a domain (enterprise, defense, automotive, industrial IoT, smart manufacturing).
- CPS architectures require viewpoints that expose **physical, timing, safety, and security** properties, which classic software-only frameworks underemphasize.
- Views must be **consistent**: correspondence rules and traceability prevent contradictions between views.
- Frameworks are tools for thinking and communication; they are tailored to project needs rather than applied wholesale.

---

### Why Frameworks and Viewpoints Matter for CPS

| Challenge in CPS | How Frameworks/Viewpoints Help |
| --- | --- |
| Multi-disciplinary teams (mechanical, electrical, control, software, network) | Provide a shared vocabulary and structured views per discipline |
| Diverse stakeholders (operators, safety officers, IT/OT security, regulators) | Map each stakeholder class to the concerns they care about |
| Cross-cutting qualities (timing, safety, security, energy) | Dedicated viewpoints make these analyzable rather than implicit |
| Long lifecycles (10-30 years) | Documented rationale and structure support evolution and maintenance |
| Legacy integration (brownfield plants) | Views of as-is vs. to-be architectures support migration planning |
| Regulatory and certification demands | Views serve as evidence structure for assurance cases |
| Cyber and physical coupling | Viewpoints tie computation to physical dynamics and environments |
| Vendor interoperability | Reference architectures and standardized views reduce lock-in |

---

### The ISO/IEC/IEEE 42010 Conceptual Model

```mermaid
classDiagram
    class System {
        +name
    }
    class Environment
    class Stakeholder
    class Concern
    class ArchitectureDescription
    class ArchitectureFramework
    class Viewpoint {
        +concerns
        +modelKinds
        +conventions
    }
    class View
    class ModelKind
    class ArchitectureModel
    class CorrespondenceRule
    class Rationale

    System "1" --> "1" Environment : exists in
    System "1" --> "*" Stakeholder : has
    Stakeholder "*" --> "*" Concern : holds
    ArchitectureDescription "1" --> "1" System : describes
    ArchitectureDescription "1" --> "*" View : contains
    View "*" --> "1" Viewpoint : governed by
    Viewpoint "*" --> "*" Concern : frames
    Viewpoint "1" --> "*" ModelKind : defines
    View "1" --> "*" ArchitectureModel : composed of
    ArchitectureModel "*" --> "1" ModelKind : instance of
    ArchitectureFramework "1" --> "*" Viewpoint : establishes
    ArchitectureDescription "1" --> "*" CorrespondenceRule : applies
    ArchitectureDescription "1" --> "*" Rationale : records
```

#### Requirements on an Architecture Description (summary)

An AD conforming to ISO/IEC/IEEE 42010 typically includes:

1. Identification of the system, its environment, and the AD's purpose and scope.
2. Identified stakeholders and their concerns.
3. Selected viewpoints, with the reason for their selection and the concerns each frames.
4. One or more views per viewpoint, with each concern addressed.
5. Documented correspondences and inconsistencies between views.
6. Architecture rationale, including decisions and their justification.

The standard is a meta-framework: it does not prescribe specific viewpoints but defines how any framework should be specified. Exact clause wording depends on the standard edition.

---

### Views Versus Viewpoints: A Worked Illustration

| Element | Example |
| --- | --- |
| Stakeholder | Safety officer |
| Concern | Can the robot cell reach a safe state within the required time after a fault? |
| Viewpoint | "Safety viewpoint": model kinds are hazard-to-function allocation table, fault tree, safe-state machine; conventions define safety-integrity annotations |
| View | "Safety view of Pick Cell 3": the actual fault tree, allocation table, and state machine for that cell |

The same viewpoint is reused for Pick Cell 4; only the view content changes.

---

### Categories of Architecture Frameworks

| Category | Focus | Examples |
| --- | --- | --- |
| Software architecture view models | Structure and behavior of software | 4+1 View Model, Views and Beyond (SEI), C4 model, arc42 |
| Enterprise architecture frameworks | Business, information, application, technology alignment | TOGAF, Zachman Framework |
| Defense/government frameworks | Capability and mission-oriented architectures | DoDAF, MODAF, NAF (NATO), UAF |
| Systems engineering frameworks | System-of-systems and MBSE structures | Arcadia/Capella, UAF, SysML-based viewpoints |
| Reference architectures for Industry 4.0 | Layers, life cycles, and hierarchies of industrial assets | RAMI 4.0, IIRA, IIoT reference models, ISA-95, Purdue model |
| Domain-specific | Automotive, avionics, healthcare | AUTOSAR views, ARP4754A/AADL practice, EAST-ADL |
| Security architecture frameworks | Zones, conduits, threat models | IEC 62443 zones-and-conduits, SABSA, NIST SP 800-82 reference architectures |
| Data/interoperability | Semantic and information architecture | Asset Administration Shell (AAS), OPC UA information models |
| Digital twin | Twin structure and lifecycle | ISO 23247 (digital twin framework for manufacturing) |

Framework names and their editions evolve; verify against current publications.

---

### Software and System View Models Relevant to CPS

#### Kruchten 4+1 View Model

| View | Concern | CPS Example |
| --- | --- | --- |
| Logical | Functionality and structure | Classes/components of a motion-control stack |
| Process | Concurrency, synchronization, performance | Real-time task set, communication threads |
| Development | Software organization and modules | PLC project structure, repositories, layers |
| Physical | Deployment on hardware | Mapping to edge nodes, PLCs, gateways |
| Scenarios (+1) | Use-case-driven integration of the other views | "Emergency stop during pick" scenario |

#### SEI Views and Beyond

Groups views into three **styles**:

- **Module views:** decomposition, uses, layers, generalization.
- **Component-and-connector (C&C) views:** runtime elements such as processes, services, data stores, and their interactions (client-server, pub-sub, pipe-filter).
- **Allocation views:** mapping software to environments (deployment, implementation, work assignment).

For CPS, **allocation** views extend naturally to physical resources: software-to-hardware, function-to-actuator, data-to-network.

#### C4 Model and arc42

- **C4:** hierarchical diagrams (Context, Containers, Components, Code) that give a lightweight, communication-friendly view for software-intensive parts of a CPS, such as an edge analytics platform.
- **arc42:** a pragmatic documentation template (context, building blocks, runtime, deployment, cross-cutting concepts, decisions, quality requirements, risks).

---

### Industry 4.0 and Industrial Reference Architectures

#### RAMI 4.0 (Reference Architectural Model Industrie 4.0)

A three-dimensional model (documented in DIN SPEC 91345) combining:

1. **Layers (vertical axis):** Business, Functional, Information, Communication, Integration, Asset.
2. **Life Cycle and Value Stream (horizontal axis):** Type vs. Instance, Development vs. Maintenance/Usage, aligned with IEC 62890.
3. **Hierarchy Levels (horizontal axis):** Product, Field Device, Control Device, Station, Work Centers, Enterprise, Connected World (drawing on IEC 62264 and IEC 61512).

RAMI 4.0 acts as a **classification and mapping scheme**: any Industry 4.0 asset or component can be positioned in the 3D space, which supports coordination of standards and interoperability discussions.

```mermaid
flowchart TB
    subgraph Layers[RAMI 4.0 Layers - vertical axis]
        L6[Business]
        L5[Functional]
        L4[Information]
        L3[Communication]
        L2[Integration]
        L1[Asset]
    end
    subgraph Hier[Hierarchy Levels]
        H1[Product] --> H2[Field Device] --> H3[Control Device] --> H4[Station] --> H5[Work Centers] --> H6[Enterprise] --> H7[Connected World]
    end
    subgraph Life[Life Cycle and Value Stream]
        V1[Type: Development] --> V2[Type: Maintenance/Usage]
        V3[Instance: Production] --> V4[Instance: Maintenance/Usage]
    end
    L1 --- H2
    L4 --- V1
```

#### Industrial Internet Reference Architecture (IIRA)

Published by the Industry IoT Consortium (formerly Industrial Internet Consortium). IIRA defines four **viewpoints**:

| Viewpoint | Concern |
| --- | --- |
| Business | Business vision, values, objectives, regulatory context |
| Usage | Expected system usage, tasks, activities, actors |
| Functional | Functional decomposition into domains (control, operations, information, application, business) and cross-cutting functions |
| Implementation | Technologies, architectural patterns (e.g., three-tier, gateway-mediated edge, layered databus), deployment |

IIRA also defines **cross-cutting functions and system characteristics** (safety, security, resilience, reliability, privacy, connectivity, interoperability, composability, data management, analytics), which map well to CPS NFRs.

#### ISA-95 / Purdue Model

A hierarchical functional model for manufacturing systems, commonly drawn as levels:

| Level | Name | Typical Content |
| --- | --- | --- |
| 0 | Physical process | Sensors, actuators, machines |
| 1 | Basic control | PLCs, drives, safety controllers |
| 2 | Area supervisory control | SCADA, HMI |
| 3 | Site operations | MES, historians |
| 3.5 | DMZ | Boundary between OT and IT |
| 4 | Business planning | ERP |
| 5 | Enterprise/cloud | Corporate services |

The Purdue model is widely used as a **security zoning reference** (mapped to IEC 62443 zones-and-conduits). Modern architectures (edge, cloud, IIoT, 5G) blur the strict level boundaries, so treat it as a conceptual guide rather than a rigid topology.

#### ISO 23247 Digital Twin Framework for Manufacturing

Defines a reference architecture with entities such as the Observable Manufacturing Element (OME), device communication, digital twin entity, and user entity, plus functional views. Use it to structure digital twin viewpoints (fidelity, synchronization, lifecycle).

#### IEC 62443 Zones and Conduits

A security architecture viewpoint: partition the system into **zones** (groups of assets with common security requirements and target security levels SL-T) connected by **conduits** (controlled communication paths). Views show zone diagrams, conduit specifications, and the mapping of security controls.

---

### Systems Engineering and Enterprise Frameworks

#### Arcadia / Capella

Arcadia is a model-based method with a structured set of perspectives (each with its own model kinds):

| Perspective | Purpose |
| --- | --- |
| Operational Analysis | Stakeholder activities, operational entities, capabilities |
| System Need Analysis | What the system must do, system boundary, functions, actors |
| Logical Architecture | How the system is organized logically (components, functions, interfaces) |
| Physical Architecture | How it is realized (nodes, deployment, hardware/software allocation) |
| EPBS | End-Product Breakdown Structure for development contracts |

Capella is the open-source tool implementing Arcadia; it supports viewpoint extensions for safety, performance, and other analyses.

#### UAF (Unified Architecture Framework)

Built on SysML and UPDM heritage, UAF defines a matrix of viewpoints (rows for domains, columns for aspects) such as Strategic, Operational, Services, Personnel, Resources, Security, Projects, Standards, Actual Resources. It supports system-of-systems and mission-oriented analysis; it is more common in defense than in factory automation but applicable to complex multi-site industrial systems.

#### DoDAF / MODAF / NAF

Government frameworks defining numbered views (e.g., All Viewpoint, Capability, Operational, Services, Systems, Standards). Good models for enterprise-scale stakeholders; typically heavier than needed for a single production line.

#### TOGAF ADM and Zachman

- **TOGAF** provides an Architecture Development Method (ADM) cycle and Content Framework across Business, Data, Application, and Technology architecture domains.
- **Zachman** organizes descriptions as a 6x6 taxonomy of interrogatives (What, How, Where, Who, When, Why) against perspectives (Planner, Owner, Designer, Builder, etc.).

Both are more relevant to enterprise IT/OT integration (MES/ERP alignment) than to embedded control design.

#### SysML and SysML v2 as a Viewpoint Vehicle

SysML diagram types map onto view content:

| SysML Diagram | Typical CPS View |
| --- | --- |
| Requirement | Requirements and traceability |
| Block Definition / Internal Block | Structural / logical / physical decomposition |
| Activity, Sequence, State Machine | Behavioral views |
| Parametric | Constraint and analysis views (timing budgets, energy) |
| Package | Model organization |
| Allocation tables | Function-to-component and software-to-hardware views |

**SysML v2** introduces a textual notation, a standardized API, and native `viewpoint` and `view` constructs, allowing viewpoints to be formalized in the language. Tool support and details vary by release.

---

### CPS-Oriented Viewpoints

Classic frameworks are often software- or enterprise-centered. CPS engineering typically adds or emphasizes the following viewpoints.

| Viewpoint | Key Concerns | Typical Model Kinds |
| --- | --- | --- |
| **Operational / Context** | Mission, environment, actors, scenarios | Context diagram, use cases, operational scenarios |
| **Functional** | What the system does, function decomposition | Function hierarchy, activity diagrams, data-flow |
| **Logical / Structural** | Components and interfaces | Block diagrams, component diagrams |
| **Physical / Platform** | Hardware, mechanical layout, sensors and actuators | Physical block diagrams, wiring, P&ID, CAD references |
| **Deployment / Allocation** | Mapping software and functions to nodes and networks | Deployment diagrams, allocation tables |
| **Behavior / Mode** | Modes, states, transitions | State machines, hybrid automata |
| **Control** | Control loops, dynamics, stability | Block diagrams, Simulink/Modelica models, transfer functions |
| **Timing / Real-time** | Latency, jitter, schedulability, end-to-end deadlines | Timing diagrams, task models, AADL, timing budgets |
| **Communication / Network** | Protocols, topology, bandwidth, determinism | Network diagrams, TSN schedules, OPC UA information model |
| **Information / Data** | Data models, semantics, provenance | AAS submodels, OPC UA nodesets, entity-relationship diagrams |
| **Safety** | Hazards, safety functions, integrity levels | HARA tables, fault trees, FMEA, STPA control structures |
| **Security** | Assets, threats, zones and conduits | Threat models, zone diagrams, attack trees |
| **Reliability / Availability** | Redundancy, failure modes | Reliability block diagrams, Markov models |
| **Human / Operator** | HMI, workload, procedures | Task analysis, HMI mockups |
| **Energy / Resource** | Power, thermal, computing budgets | Parametric models, budgets |
| **Digital Twin / Simulation** | Model fidelity, synchronization | Co-simulation architectures (FMI/FMU), twin data flows |
| **Lifecycle / Evolution** | Updates, variants, obsolescence | Variant models, OTA update flows, roadmaps |
| **Compliance / Standards** | Regulatory mapping | Standards matrix, compliance traceability |

#### Selecting Viewpoints

Choose viewpoints by walking through stakeholders and concerns:

1. List stakeholders and their concerns.
2. Group concerns into themes.
3. Assign each concern to at least one viewpoint (a concern with no home is a gap).
4. Avoid viewpoints that serve no identified concern (documentation bloat).
5. Decide the required rigor per viewpoint based on risk (e.g., safety-critical concerns receive formal models).

Stakeholder-concern-viewpoint matrix (illustrative):

| Stakeholder | Concern | Viewpoint(s) |
| --- | --- | --- |
| Plant operator | Clear alarms, safe intervention | Human/Operator, Behavior/Mode |
| Safety officer | Safe stop time, hazard coverage | Safety, Timing, Behavior/Mode |
| Controls engineer | Loop stability, latency | Control, Timing |
| IT/OT security | Segmentation, patching | Security, Communication/Network |
| Maintenance engineer | Diagnosability, spare parts | Physical, Reliability, Lifecycle |
| Integrator | Interface compatibility | Logical, Information, Communication |
| Regulator | Compliance evidence | Compliance, Safety, Security |
| Data scientist | Data availability and quality | Information/Data, Digital Twin |
| Plant manager | Throughput, OEE, cost | Operational, Functional, Energy/Resource |

---

### Defining a Custom Viewpoint

ISO/IEC/IEEE 42010 suggests a viewpoint specification including:

| Field | Content |
| --- | --- |
| Name | Timing Viewpoint |
| Overview | Analyze end-to-end latency and schedulability |
| Stakeholders | Controls engineer, safety officer, software architect |
| Concerns framed | Control loop latency, jitter, deadline satisfaction, bus load |
| Model kinds | Task model, message model, timing diagram, latency budget table |
| Conventions | Times in microseconds; WCET measured or bounded with stated method; periods and deadlines annotated |
| Correspondence rules | Every task maps to a software component in the logical view and to a processor in the deployment view |
| Analysis techniques | Response-time analysis, utilization bounds, simulation |
| Operations | Construct, interpret, analyze, evaluate consistency |
| Sources | AADL/MARTE/AUTOSAR timing guidance, real-time scheduling literature |

Example YAML capturing a viewpoint definition for tooling or documentation pipelines:

```yaml
viewpoint:
  name: Timing
  stakeholders: [controls-engineer, safety-officer, software-architect]
  concerns:
    - end-to-end-latency
    - jitter
    - schedulability
    - network-load
  model_kinds:
    - task-model
    - message-model
    - latency-budget-table
  conventions:
    time_unit: us
    wcet_method: measurement-plus-margin
  correspondence_rules:
    - each task -> exactly one logical component
    - each task -> exactly one processor in deployment view
    - each latency budget -> one requirement in requirements set
  analyses:
    - rate-monotonic-utilization
    - response-time-analysis
```

---

### Consistency Across Views: Correspondence and Traceability

Views describe one system; they must not contradict each other. Typical inconsistencies in CPS:

- A software component appears in the logical view but is missing from the deployment view.
- A timing budget assumes a network latency that the network view cannot deliver.
- A safety function is allocated to a non-safety-rated controller.
- A security zone diagram omits a maintenance laptop connection shown in the physical view.

**Correspondence rule examples**

| Rule | Type |
| --- | --- |
| Every logical component is deployed on at least one node | Completeness |
| Every safety function is allocated to a component whose integrity level is at least the function's SIL/PL | Consistency |
| Every message in the timing view exists as a connector in the communication view | Consistency |
| Every conduit in the security view corresponds to a physical or logical link in the network view | Consistency |
| Every requirement is satisfied by at least one design element | Coverage |

In model-based practice, these rules become **model validation queries** or **automated checks** over a single underlying model, with views generated as projections.

```mermaid
flowchart TD
    M[Single Underlying System Model]
    M --> V1[Functional View]
    M --> V2[Logical View]
    M --> V3[Deployment View]
    M --> V4[Timing View]
    M --> V5[Safety View]
    M --> V6[Security View]
    V1 <-. correspondence .-> V2
    V2 <-. correspondence .-> V3
    V3 <-. correspondence .-> V4
    V5 <-. correspondence .-> V3
    V6 <-. correspondence .-> V3
    R[Correspondence Rules and Validation Checks] --> M
```

**Model-based versus document-based views:** in a document-based approach each view is authored separately and consistency is enforced by review; in a model-based approach views are **projections** of a shared model, reducing (not eliminating) drift.

---

### Automating Consistency Checks

The following Python sketch represents a simplified architecture model and validates two correspondence rules: every software component has a deployment target, and every safety function is allocated to a sufficiently rated node.

```python
from dataclasses import dataclass, field

@dataclass
class Node:
    name: str
    max_sil: int  # highest SIL the node's hardware/software is qualified for (0 = non-safety)

@dataclass
class Component:
    name: str
    deployed_on: str | None = None

@dataclass
class SafetyFunction:
    name: str
    required_sil: int
    allocated_to: str | None = None

@dataclass
class Architecture:
    nodes: dict = field(default_factory=dict)
    components: dict = field(default_factory=dict)
    safety_functions: dict = field(default_factory=dict)

def check(arch: Architecture):
    issues = []
    # Rule 1: completeness of deployment
    for c in arch.components.values():
        if c.deployed_on is None or c.deployed_on not in arch.nodes:
            issues.append(f"[Deployment] Component '{c.name}' has no valid deployment node.")
    # Rule 2: safety function allocation integrity
    for sf in arch.safety_functions.values():
        if sf.allocated_to is None or sf.allocated_to not in arch.nodes:
            issues.append(f"[Safety] Function '{sf.name}' is not allocated to a valid node.")
            continue
        node = arch.nodes[sf.allocated_to]
        if node.max_sil < sf.required_sil:
            issues.append(
                f"[Safety] Function '{sf.name}' requires SIL {sf.required_sil} "
                f"but node '{node.name}' is qualified only to SIL {node.max_sil}."
            )
    return issues

arch = Architecture()
arch.nodes = {
    "safety_plc": Node("safety_plc", max_sil=3),
    "edge_gw": Node("edge_gw", max_sil=0),
}
arch.components = {
    "estop_logic": Component("estop_logic", deployed_on="safety_plc"),
    "anomaly_detector": Component("anomaly_detector", deployed_on="edge_gw"),
    "hmi_server": Component("hmi_server"),
}
arch.safety_functions = {
    "safe_stop": SafetyFunction("safe_stop", required_sil=2, allocated_to="safety_plc"),
    "speed_limit": SafetyFunction("speed_limit", required_sil=2, allocated_to="edge_gw"),
}

for issue in check(arch):
    print(issue)
```

**Output**

```plaintext
[Deployment] Component 'hmi_server' has no valid deployment node.
[Safety] Function 'speed_limit' requires SIL 2 but node 'edge_gw' is qualified only to SIL 0.
```

This demonstrates how a correspondence rule becomes an executable check. Real projects implement such rules in model query languages (e.g., OCL, Capella viewpoints, SysML v2 queries) or in CI pipelines over exported model data.

---

### Quality Attributes and Architecture Evaluation

Views must be evaluated against concerns. Common approaches:

| Method | Use |
| --- | --- |
| **ATAM** (Architecture Tradeoff Analysis Method) | Scenario-based evaluation of trade-offs among quality attributes |
| **Quality attribute scenarios** | Stimulus, source, environment, artifact, response, response measure |
| **Schedulability analysis** | Timing view: response-time analysis, utilization bounds |
| **FTA / FMEA / STPA** | Safety view analysis |
| **Threat modeling (STRIDE, attack trees, IEC 62443 risk assessment)** | Security view analysis |
| **Simulation and co-simulation** | Control and physical behavior (Simulink, Modelica, FMI) |
| **Reliability block diagrams / Markov models** | Availability analysis |
| **Design structure matrix (DSM)** | Coupling and modularity analysis |
| **Hardware-in-the-loop (HIL)** | Validation against real controllers |

For a periodic task set scheduled with rate-monotonic priorities, the timing viewpoint can use the Liu and Layland sufficient bound:

$$U = \sum_{i=1}^{n} \frac{C_i}{T_i} \le n\left(2^{1/n} - 1\right)$$

where $C_i$ is the worst-case execution time and $T_i$ the period of task $i$. The bound is sufficient, not necessary; exact response-time analysis can accept higher utilization.

For end-to-end latency across a sensing-compute-network-actuation chain, the timing view budgets:

$$L_{e2e} = L_{sense} + L_{compute} + L_{network} + L_{actuate} \le D$$

where $D$ is the end-to-end deadline. Each term must be justified by measurement or analysis, and the budget must appear consistently in the timing, communication, and deployment views.

---

### Architectural Patterns and Tactics Documented in Views

| Pattern / Tactic | Concern | View(s) Where It Appears |
| --- | --- | --- |
| Layered control hierarchy (field, control, supervisory) | Separation of concerns | Logical, Deployment |
| Edge-cloud continuum | Latency, bandwidth, privacy | Deployment, Communication |
| Publish-subscribe (MQTT, OPC UA PubSub, DDS) | Decoupling, scalability | C&C, Communication |
| Redundancy (dual-channel, hot standby, voting 2oo3) | Availability, safety | Safety, Reliability, Deployment |
| Watchdog and heartbeat | Fault detection | Behavior/Mode, Safety |
| Safety controller separated from standard controller | Safety integrity | Logical, Safety |
| Zones and conduits with DMZ | Security | Security, Network |
| Digital twin as synchronized mirror | Monitoring, prediction | Digital Twin, Information |
| Plug-and-produce with capability descriptions | Reconfigurability | Information (AAS), Communication |
| Time-sensitive networking (TSN) | Determinism | Communication, Timing |
| Monitor-and-supervisor (runtime assurance / simplex architecture) | Safe use of complex or ML components | Logical, Safety, Behavior/Mode |

---

### Worked Example: Viewpoint Set for a Robotic Pick-and-Place Cell with Predictive Maintenance

**System context.** A conveyor and robot cell with vision inspection, a safety PLC (light curtain, e-stop), an edge node running vibration-based anomaly detection, an OPC UA server, and links to a plant MES and cloud analytics.

#### Step 1: Stakeholders and Concerns

| Stakeholder | Concerns |
| --- | --- |
| Operator | Clear alarms, safe access to cell |
| Safety officer | Stop within 20 ms of light curtain event |
| Controls engineer | Robot and conveyor loop performance |
| Security engineer | Segmentation between control network and enterprise network |
| Maintenance | Early failure detection, easy replacement |
| MES integrator | Standardized data exposure |
| Plant manager | Throughput of 120 parts per minute, availability |

#### Step 2: Selected Viewpoints

Context, Functional, Logical, Physical/Deployment, Behavior/Mode, Timing, Safety, Security, Information, and Reliability viewpoints, with a lightweight Human viewpoint.

#### Step 3: Representative Views

**Deployment / Physical view (Mermaid, unrendered raw text):**

```mermaid
flowchart LR
    subgraph Cell[Pick Cell Zone]
        LC[Light Curtain] --> SPLC[Safety PLC]
        ES[E-Stop] --> SPLC
        SPLC --> DRV[Robot and Conveyor Drives]
        ENC[Conveyor Encoder] --> PLC[Standard PLC]
        CAM[Vision Camera] --> VPC[Vision Controller]
        VPC --> PLC
        PLC --> DRV
        ACC[Spindle Accelerometers] --> EDGE[Edge Node]
    end
    subgraph Ops[Operations Zone]
        SCADA[SCADA / HMI]
        OPC[OPC UA Server]
    end
    subgraph Ent[Enterprise Zone]
        MES[MES]
        CLOUD[Cloud Analytics]
    end
    PLC --- OPC
    EDGE --- OPC
    OPC --- SCADA
    FW1{{Firewall / Conduit A}}
    OPC --- FW1
    FW1 --- MES
    FW2{{Firewall / Conduit B}}
    EDGE --- FW2
    FW2 --- CLOUD
```

**Behavior / Mode view:**

```mermaid
stateDiagram-v2
    [*] --> Off
    Off --> Initializing: power_on
    Initializing --> Standby: self_test_ok
    Initializing --> Fault: self_test_fail
    Standby --> Running: start_cmd
    Running --> Standby: stop_cmd
    Running --> Degraded: vision_fault
    Degraded --> Running: fault_cleared
    Degraded --> SafeStop: fault_persists
    Running --> SafeStop: light_curtain_or_estop
    Standby --> SafeStop: estop
    SafeStop --> Standby: reset_ack
    Fault --> Off: power_cycle
```

**Timing view (latency budget for the safety function):**

| Stage | Budget (ms) |
| --- | --- |
| Light curtain response | 3 |
| Safety PLC cycle and logic | 4 |
| Safety fieldbus | 5 |
| Drive safe torque off | 5 |
| Margin | 3 |
| **Total** | **20** |

[Inference] These allocations are illustrative; actual figures must come from vendor datasheets and measurement.

**Safety view (excerpt):**

| Hazard | Safety Function | Allocation | Target |
| --- | --- | --- | --- |
| Crushing at pick zone | Safe stop on guard event | Safety PLC + drive STO | PL d / SIL 2 (from project risk assessment) |
| Unexpected restart | Restart interlock | Safety PLC | PL d |

**Security view (excerpt):**

| Zone | Assets | Target Security Level | Conduits |
| --- | --- | --- | --- |
| Pick Cell | PLCs, drives, edge node | SL 2 | A (to Operations), B (edge to cloud, mutually authenticated TLS) |
| Operations | SCADA, OPC UA | SL 2 | A |
| Enterprise | MES, cloud | Per corporate policy | A, B |

Target levels are project decisions derived from risk assessment.

#### Step 4: Correspondence Rules Applied

- Every task in the timing view maps to a component in the logical view and a node in the deployment view.
- The safety function "safe stop" is allocated only to the safety PLC, which is qualified for the required integrity level.
- Every conduit in the security view exists as a link in the deployment view.
- The 20 ms latency requirement in the requirements set traces to the timing budget, the safety view, and the verification test.

#### Step 5: Evaluation

Run a timing measurement on the hardware-in-the-loop rig, a fault tree analysis for the safe-stop function, a threat model for the edge-to-cloud conduit, and an ATAM-style session for the security-versus-latency trade-off on the safety fieldbus.

---

### Architecture Decision Records and Rationale

Views show *what*; rationale explains *why*. ISO/IEC/IEEE 42010 expects rationale to be recorded. A lightweight format is the **Architecture Decision Record (ADR)**:

```markdown
### ADR-007: Separate safety controller from standard PLC

- **Status:** Accepted
- **Context:** Safety functions require SIL 2 / PL d; standard PLC is not qualified.
- **Decision:** Implement guard-event handling on a dedicated safety PLC with hardwired STO to drives.
- **Alternatives considered:** Software safety on standard PLC (rejected: certification cost and risk); integrated safety-capable PLC (deferred: higher unit cost).
- **Consequences:** Additional hardware and integration effort; simplified certification argument; timing budget must include safety fieldbus.
- **Related views:** Logical, Deployment, Safety, Timing
- **Related requirements:** SR-010, NW-REQ-007
```

---

### Tailoring and Adopting Frameworks

| Guideline | Rationale |
| --- | --- |
| Start from stakeholders and concerns, not from the framework | Prevents box-ticking documentation |
| Select the smallest viewpoint set that covers all concerns | Limits maintenance burden |
| Combine frameworks where they complement each other (e.g., RAMI 4.0 for classification, IIRA for viewpoints, Capella/SysML for modeling, IEC 62443 for security) | No single framework covers CPS fully |
| Define correspondence rules early | Consistency is cheaper to preserve than to restore |
| Prefer a single source model with generated views | Reduces drift |
| Keep views executable or analyzable where risk is high | Enables verification, not just communication |
| Version and baseline views with requirements | Supports traceability and change management |
| Revisit viewpoint choice at major lifecycle milestones | Concerns evolve |

---

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Choosing a framework first and forcing content into it | Irrelevant artifacts, missed concerns | Derive viewpoints from concerns |
| Only software views | Physical, timing, and safety issues discovered late | Add CPS-specific viewpoints |
| Views drawn independently | Contradictions between diagrams | Correspondence rules, shared model |
| No rationale recorded | Decisions re-litigated, lost knowledge | ADRs, decision logs |
| Mapping RAMI 4.0 or Purdue as a rigid network design | Misfit with edge/cloud realities | Use as classification and zoning guides |
| Excessive diagram volume | Unmaintained, ignored documentation | Trace views to concerns; retire unused ones |
| Ignoring the environment | Missing interfaces and disturbances | Include context and operational viewpoints |
| Treating security and safety views separately | Interaction gaps | Cross-reference views; joint analysis |
| Framework version drift | Non-conformance with current standards | Confirm current editions |
| Diagrams without semantics | Cannot be validated automatically | Use formal or semi-formal model kinds |

---

### Checklist for an Architecture Description of a CPS

- [ ] System, environment, purpose, and scope are identified.
- [ ] Stakeholders and concerns are enumerated.
- [ ] Every concern is assigned to at least one viewpoint.
- [ ] Each viewpoint is specified (concerns, model kinds, conventions, correspondence rules).
- [ ] Views exist for functional, logical, physical/deployment, behavior, timing, safety, and security concerns at minimum, where applicable.
- [ ] Correspondence rules are defined and checked; known inconsistencies are recorded.
- [ ] Timing, reliability, and resource budgets are documented and traced to requirements.
- [ ] Safety and security allocations are consistent with integrity and security level targets.
- [ ] Architecture decisions and rationale are recorded.
- [ ] Views are versioned, baselined, and traceable to requirements and verification evidence.
- [ ] Evaluation results (analysis, simulation, HIL, ATAM) are linked to the relevant views.

---

**Key Points**

- ISO/IEC/IEEE 42010 provides the meta-model: stakeholders have concerns, viewpoints frame concerns, views conform to viewpoints, and frameworks package viewpoints for a domain.
- CPS architecture descriptions need viewpoints beyond software structure: physical, timing, control, safety, security, network, information, and digital twin.
- Industry 4.0 reference architectures (RAMI 4.0, IIRA, ISA-95/Purdue, ISO 23247, IEC 62443 zones and conduits) supply classification schemes and reusable viewpoints; MBSE frameworks (Arcadia/Capella, SysML, UAF) supply modeling machinery.
- Consistency across views is enforced by correspondence rules, ideally automated over a single underlying model.
- Frameworks should be tailored: derive viewpoints from concerns, keep the set minimal, and record rationale.

**Conclusion**

Architecture frameworks and viewpoints turn the complexity of a cyber-physical system into manageable, stakeholder-relevant perspectives without losing the coherence of the whole. By selecting viewpoints from real concerns, combining industrial reference architectures with model-based methods, defining correspondence rules, and evaluating views against quality attributes, engineers can reason about timing, safety, and security before hardware is built and maintain that reasoning through the system's lifetime. Standards, framework editions, and tool capabilities change over time and differ by domain, so verify against current publications before adoption.

**Related Topics**

- Model-Based Systems Engineering with SysML v2 and Capella
- RAMI 4.0 and Asset Administration Shell Modeling
- IEC 62443 Zones, Conduits, and Security Levels
- Architecture Trade-off Analysis Method (ATAM) and Quality Attribute Scenarios
- Real-Time Scheduling, AADL, and Timing Analysis
- Safety Architecture Patterns (Redundancy, Voting, Simplex)
- Digital Twin Reference Architectures (ISO 23247)
- Co-Simulation with FMI and Modelica
- Architecture Decision Records and Rationale Management
- Edge-Cloud Continuum Design for Industrial Systems