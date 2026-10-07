## Digital twin reference architectures


### Overview

A digital twin reference architecture defines the standardized structural components, layers, and connections that constitute a digital twin system, independent of any specific domain implementation. Reference architectures serve two purposes: they provide a common conceptual vocabulary for practitioners across industries (manufacturing, robotics, energy, healthcare) to communicate about digital twin design, and they establish a template that can be specialized into concrete system architectures for particular applications. Several competing and complementary reference architectures have emerged since the concept's formalization, ranging from simple three-category classifications to detailed five-component models and formal multi-view software architectures.

### Digital Twin vs. Digital Model vs. Digital Shadow

Before any component-level architecture, it is necessary to classify a system by its **degree of data integration** between the physical asset and its virtual counterpart. This foundational categorization, proposed by Kritzinger et al., distinguishes three levels based on the direction and automation of data flow:

```mermaid
flowchart LR
    subgraph DM["Digital Model"]
        A1[Physical Asset] -.manual.-> B1[Virtual Model]
        B1 -.manual.-> A1
    end
    subgraph DS["Digital Shadow"]
        A2[Physical Asset] -->|automated| B2[Virtual Model]
        B2 -.manual.-> A2
    end
    subgraph DT["Digital Twin"]
        A3[Physical Asset] -->|automated| B3[Virtual Model]
        B3 -->|automated| A3
    end
```

- **Digital Model**: No automated data flow in either direction between the physical asset and its virtual representation; changes to one must be manually re-entered into the other.
- **Digital Shadow**: An automated data flow exists from the physical object to the virtual model (the virtual model updates automatically based on sensor data), but any flow back to the physical object remains manual.
- **Digital Twin**: Automated data flow exists in both directions — changes in the physical asset automatically update the virtual model, and (within the system's defined operational scope) changes computed in the virtual model can automatically feed back to influence the physical asset.

A complementary concept, the **Digital Generator**, has been proposed as the dual of the Digital Shadow: an automated flow exists from the virtual model to the physical asset, but not the reverse — relevant for systems that primarily generate control commands from simulation without full closed-loop sensing.

### The 5D (Five-Dimension) Architecture Model

The most widely cited component-level reference architecture, originally proposed by Tao and Zhang and now serving as a reference for the broader digital twin research community, describes a digital twin as composed of five interconnected elements:

```mermaid
flowchart TD
    PE[1. Physical Entity<br/>The real asset/shop-floor/robot] <-->|Connections| VM[2. Virtual Model<br/>Digital replica: geometry,<br/>physics, behavior]
    PE <-->|Connections| DTD[3. Digital Twin Data<br/>Sensor data, model outputs,<br/>domain knowledge, fused data]
    VM <-->|Connections| DTD
    DTD <-->|Connections| SVC[4. Services<br/>Simulation, monitoring,<br/>optimization, diagnosis, prediction]
    SVC <-->|Connections| PE
    SVC <-->|Connections| VM
    CN[5. Connections<br/>Links enabling collaboration<br/>among all four components]
```

The five components are:

1. **Physical Entity**: The real-world asset — a shop floor, a robot cell, a production line — that exists in the physical world and serves as the underlying basis for the digital twin.
2. **Virtual Model**: The digital replica that mirrors the physical entity's properties and behaviors, typically incorporating geometric, physical, behavioral, and rule-based sub-models.
3. **Digital Twin Data**: Data originating from the physical entity, from simulation/services, from domain-expert knowledge, or from a fusion of these sources — this fused, multi-source data pool is a distinguishing feature separating the 5D model from simpler two-entity (physical/virtual) conceptions.
4. **Services**: The value-added functions the digital twin provides, including simulation, verification, monitoring, optimization, diagnosis, and prediction — the layer through which the digital twin actually delivers business or engineering value.
5. **Connections**: The links that enable collaboration and data/control flow among the other four components, spanning physical-to-virtual, virtual-to-data, data-to-service, and service-to-physical pathways.

This model has served as a foundational reference for the scientific community and has guided the development of increasingly sophisticated architectures across manufacturing and other domains.

### Evolution and Extension of Reference Architectures

Subsequent work has both extended and reorganized the 5D model:

- **Third-component extensions**: Earlier extensions to the basic physical/virtual two-component architecture argued that a third explicit component is required for actual realization of digital twins — one that partially handles communication and objective observation between the physical and virtual components, foreshadowing the "Connections" and "Data" elements formalized in the 5D model.
- **Four-axis characterization**: A systematic review approach distinguishes four orthogonal axes for characterizing any digital twin architecture: physical entities, virtual models, twin data, and applications/services — closely paralleling the 5D model's components while treating "connections" as a cross-cutting property rather than a fifth standalone element.
- **Symmetrical five-layer architecture (Asset, Synchronization, Data, Application, Integration)**: A more recent proposal treats the physical and digital twins as architectural *peers* rather than a physical-primary/virtual-secondary relationship, explicitly separating a **Synchronization** layer (governing bidirectional consistency between physical and virtual state) from a general **Data** layer, and adding an explicit **Integration** layer for connecting the digital twin to external systems. This symmetrical framing is intended to improve reusability and maintainability compared to architectures that implicitly treat the virtual model as subordinate to the physical asset.
- **TwinArch**: A domain-independent, multi-view reference architecture developed via a design-science methodology across multiple research cycles, explicitly intended to address limitations observed in prior domain-specific digital twin architectures — namely, that many existing architectures lack multi-view documentation, mix structural and dynamic elements together without separation, and are difficult for practitioners to apply directly to new systems. TwinArch has been compared against the ISO 23247 digital twin manufacturing standard and is reported to address certain omissions in that standard, including more complete treatment of data management and advanced service-oriented architectural elements.

### Layered Technical Architecture View

Independent of the component/element-based reference models above, digital twins are also commonly described using a **layered technical architecture**, emphasizing the data-value pipeline from physical sensing through to delivered outcomes:

```mermaid
flowchart TD
    L1[Sensing / Data Acquisition Layer<br/>Sensors, IoT devices, PLCs] --> L2[Connectivity / Transmission Layer<br/>Networking protocols, edge gateways]
    L2 --> L3[Data Aggregation & Storage Layer<br/>Time-series DBs, data lakes]
    L3 --> L4[Modeling & Simulation Layer<br/>Physics models, ML models,<br/>behavioral models]
    L4 --> L5[Analytics & Application Layer<br/>Optimization, prediction,<br/>anomaly detection]
    L5 --> L6[Visualization & Decision Layer<br/>Dashboards, control interfaces,<br/>decision support]
    L6 -.->|Feedback / Control| L1
```

This layered view emphasizes that a digital twin architecture serves as the diagram-based representation of the functions and technologies required to advance data through the full information value chain, from raw sensing through to the valuable outcomes ultimately delivered to end users or organizations. A key design goal of this layered framing is that, while all layers allow data to flow between them, the architecture is intended to support independent implementation of each layer, promoting modularity and facilitating service delivery across layer boundaries while maintaining traceability of data as it flows through the pipeline. This layered decomposition also has a market/ecosystem implication: it enables the mapping of technology and service providers to specific layers, easing communication with organizations that specialize in a particular layer, function, or enabling technology, and helping identify gaps or areas of concentrated dependency within a digital twin technology stack.

### Digital Twin System of Systems and Multi-Twin Architectures

As digital twin deployments scale beyond a single asset to entire facilities or fleets, reference architectures increasingly address **composition** — how multiple individual digital twins interconnect:

- **Layered system-of-systems architecture**: Recent proposals extend single-asset digital twin reference architectures to explicitly address systems composed of multiple interacting digital twins, relevant when, for example, individual robot-level twins must be composed into a facility-level or fleet-level digital twin.
- **Massive twinning / cooperating ecosystems**: As digital twin adoption matures, research increasingly addresses ecosystems of many cooperating digital twins rather than isolated single-asset instances, introducing architectural challenges around relationship complexity between twins and cross-twin data management that single-twin reference architectures do not address.
- **Trust and dependability across layers**: Extending reference architectures with an explicit trust taxonomy maps specific trust concerns — model accuracy, data latency, application usability — to specific architectural layers and to behavioral attributes such as conformance and dependability, reflecting a growing recognition that architectural layering alone does not guarantee trustworthy digital twin behavior.

### Standards Landscape

- **ISO 23247**: An international standard specifically addressing digital twin framework for manufacturing, providing a structured reference for digital twin architecture in industrial/production contexts; newer academic reference architectures (such as TwinArch) explicitly position themselves relative to this standard, noting specific gaps such as underspecified data management and service-oriented elements that they aim to address.

### Evolutionary Phases of Digital Twin Architecture (Historical Context)

The development of digital twin reference architectures can be traced through roughly four phases:

1. **Emergence phase (~2014–2017)**: Dominated by aerospace applications and academic prototypes, establishing the initial conceptual framing of a digital twin as a physical-virtual pairing.
2. **Manufacturing expansion phase (~2017–2020)**: Marked by expansion into manufacturing industry applications, including seminal work defining the "digital workshop" paradigm and the formalization of the 5D architecture model.
3. **Application diversification phase (~2020–2023)**: Characterized by diversification into energy, healthcare, agriculture, and smart city applications, alongside growing integration of artificial intelligence techniques into digital twin services.
4. **Architectural decentralization phase (current)**: Marked by decentralization of digital twin architecture, deployment of intelligence at the network edge, and convergence with multi-agent systems (MAS) to meet emerging Industry 5.0 requirements — relevant to distributed robot fleets where a single centralized digital twin architecture may not scale.

### Applying Reference Architectures to Robotics and Automation

For a robotic work cell or automated facility, the 5D model's components map naturally onto familiar robotics system elements:

| 5D Component | Robotics/Automation Instantiation |
| --- | --- |
| Physical Entity | The physical robot, work cell, or facility |
| Virtual Model | CAD/URDF-based kinematic model, physics simulation, learned dynamics model |
| Digital Twin Data | Joint encoder data, force/torque sensor data, camera feeds, simulation outputs |
| Services | Motion planning validation, predictive maintenance, throughput/bottleneck analysis, safety verification |
| Connections | Real-time communication middleware (e.g., ROS topics/services), OPC-UA, MQTT |

**Key Points**:

- A robotic digital twin only qualifies as a true "Digital Twin" (rather than a Digital Model or Digital Shadow) under the Kritzinger classification if control/optimization outputs computed in simulation are automatically fed back to influence the physical robot's behavior, not merely used for offline human-reviewed analysis.
- The "Services" component is where most of a robotic digital twin's practical value is realized (throughput analysis, predictive maintenance, safety verification), making it the layer most directly relevant to a robotics engineer's day-to-day use of the twin, even though the "Virtual Model" and "Data" components often receive the most implementation attention.
- [Inference] Given the ongoing architectural decentralization trend noted in recent literature, robotic fleet digital twins are increasingly likely to require edge-deployed, per-robot twin instances composed into a facility-level system-of-systems architecture rather than a single centralized twin, though the specific architectural pattern best suited to a given deployment depends heavily on latency, bandwidth, and fleet-size requirements.

### Common Pitfalls

- **Conflating a Digital Shadow with a true Digital Twin**: Many deployed systems marketed as "digital twins" only implement one-directional automated data flow (physical-to-virtual) and therefore meet the formal definition of a Digital Shadow rather than a Digital Twin; this distinction matters for setting accurate expectations about closed-loop control capability.
- **Treating the reference architecture as a fixed, literal implementation blueprint**: Reference architectures like the 5D model describe conceptual components and their relationships, not a specific technology stack or software design — directly implementing "five modules" without adapting the pattern to domain-specific needs can produce an unnecessarily rigid system.
- **Underspecifying the Data component**: Some simplified two- or three-component architectures fold "Digital Twin Data" implicitly into the Virtual Model or Connections components, which can obscure important design decisions about data fusion, provenance, and multi-source integration that the explicit 5D Data component is meant to surface.
- **Ignoring multi-twin composition from the outset**: Designing a single-asset digital twin architecture without considering how it will later compose into a fleet-level or facility-level system-of-systems can require costly architectural rework as deployment scales.
- **Assuming architectural layering alone ensures trustworthiness**: A well-layered architecture does not automatically guarantee data accuracy, low latency, or usable applications; trust-focused architectural extensions explicitly treat these as separate concerns requiring dedicated attention across layers.

### Related Topics

- Digital twin data pipelines and synchronization mechanisms
- ISO 23247 digital twin manufacturing framework
- Hybrid discrete-continuous simulation for cyber-physical systems
- Edge computing and decentralized digital twin deployment
- Multi-agent systems for digital twin ecosystems
- Predictive maintenance using digital twin services
- Digital twin trust, security, and dependability
- ROS-based middleware for physical-virtual synchronization