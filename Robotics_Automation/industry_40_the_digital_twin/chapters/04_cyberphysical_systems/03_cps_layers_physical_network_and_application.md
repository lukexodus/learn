## CPS Layers: Physical, Network, and Application


### Overview

While the "Overview of the Enabling Technology Stack" item presented a seven-layer view of the broader Industry 4.0 technology stack, cyber-physical systems specifically are frequently described through a more condensed three-layer architectural model: the **physical layer**, the **network layer**, and the **application layer**. This three-layer framing is widely used in CPS academic and engineering literature as a simplified structural lens for reasoning about individual CPS design, complementing the more granular seven-layer stack used for describing full Industry 4.0 system architecture. This item examines each of the three layers and their interrelation in depth.

```mermaid
flowchart BT
    Phys["Physical Layer (svg_diagram): Sensors, Actuators, Physical Process"]
    Net["Network Layer: Communication, Data Transmission, Processing"]
    App["Application Layer: Decision Logic, Services, User Interfaces"]

    Phys --> Net
    Net --> App
    App -.->|Control Commands| Net
    Net -.->|Actuation Signals| Phys
```

### The Physical Layer

**Definition:** The physical layer encompasses the tangible components of a CPS: the physical process being monitored or controlled, and the sensors and actuators that interface directly with that process.

**Key Points**

- **Physical process:** The underlying real-world system whose state the CPS monitors and/or influences — a machine, an assembly line, an environmental condition, or a broader industrial process.
- **Sensing elements:** As detailed in the "Sensing, Computation, and Actuation Loops" item, sensors at this layer perform the transducer function of converting physical phenomena into digital signals, forming the CPS's primary input channel from the physical world.
- **Actuation elements:** Actuators at this layer convert computational decisions into physical effects, forming the CPS's primary output channel back into the physical world.
- **Physical constraints:** This layer is subject to real-world physical constraints — mechanical wear, environmental conditions (temperature, humidity, vibration exposure), power availability, and physical space limitations — that do not directly apply to the more abstract network and application layers, and which must be accounted for in overall CPS reliability and maintenance planning.

### The Network Layer

**Definition:** The network layer encompasses the communication infrastructure and protocols through which data generated at the physical layer is transmitted to computational/analytical systems, and through which control commands are transmitted back toward physical-layer actuators.

**Key Points**

- **Communication protocols:** As detailed in the "Interoperability" and "Overview of the Enabling Technology Stack" items, this layer implements protocols such as OPC UA, MQTT, Modbus TCP, and deterministic industrial networking standards (PROFINET, EtherCAT), selected based on the specific latency, reliability, and interoperability requirements of the CPS application.
- **Data transmission and aggregation:** Beyond raw transport, the network layer often performs intermediate processing functions — protocol translation via gateways, data filtering and aggregation at edge nodes, and routing between local and cloud-based processing tiers — corresponding to the connectivity and edge layers of the broader seven-layer technology stack.
- **Network topology considerations:** CPS network layer design must account for the specific topology of connected devices (star, mesh, or hybrid configurations), redundancy requirements for critical control loops, and bandwidth constraints, particularly in facilities with a high density of IIoT-connected devices.
- **Security at the network layer:** Given the expanded attack surface introduced by networked connectivity, this layer is a primary focus of the cybersecurity considerations described in the "Key Terminology" item's IT/OT convergence discussion and the "Nine Foundational Technology Pillars" item's cybersecurity pillar, commonly addressed through network segmentation and encrypted communication consistent with standards such as IEC 62443.

### The Application Layer

**Definition:** The application layer encompasses the computational logic, analytical models, decision-making processes, and user-facing interfaces through which sensed data is interpreted and acted upon, corresponding broadly to the analytics/intelligence and application layers of the seven-layer technology stack.

**Key Points**

- **Decision logic and analytics:** This layer implements the computation stage described in the "Sensing, Computation, and Actuation Loops" item — ranging from simple rule-based logic through sophisticated machine learning models and digital twin simulations, depending on the CPS maturity level (per the "Definition and Core Characteristics" item's maturity spectrum).
- **Business system integration:** The application layer is where CPS data and insights connect to broader enterprise systems (MES, ERP), enabling the vertical integration described in the "Interoperability" item.
- **User interfaces and decision support:** This layer also encompasses the human-facing components described in the "Technical Assistance and Decision Support" item — dashboards, AR interfaces, and prescriptive recommendation systems — through which humans interact with and oversee CPS behavior.
- **Application-layer intelligence placement:** Consistent with the decentralized decision-making principle covered earlier in this curriculum, application-layer logic may be distributed (running partly at the edge, close to the physical layer) or centralized (running in cloud infrastructure), depending on the real-time and computational requirements of the specific decision being made.

```mermaid
flowchart TB
    subgraph PhysDetail["Physical Layer Components (svg_diagram)"]
        P1[Sensors]
        P2[Actuators]
        P3[Physical Process]
    end
    subgraph NetDetail["Network Layer Components"]
        N1[Communication Protocols]
        N2[Gateways / Protocol Translation]
        N3[Edge Aggregation]
        N4[Security -- Segmentation, Encryption]
    end
    subgraph AppDetail["Application Layer Components"]
        A1[Analytics / ML Models]
        A2[Digital Twin / Simulation]
        A3[MES / ERP Integration]
        A4[Dashboards / AR Interfaces]
    end
    PhysDetail --> NetDetail --> AppDetail
```

### Relationship to the Seven-Layer Enabling Technology Stack

The three-layer CPS model and the seven-layer Industry 4.0 technology stack (introduced in the "Overview of the Enabling Technology Stack" item) are complementary levels of architectural granularity rather than competing or contradictory frameworks: the three-layer model provides a simplified, high-level lens commonly used for reasoning about individual CPS design, while the seven-layer stack provides more granular detail suited to full system architecture planning across an entire facility or enterprise.

| Three-Layer CPS Model | Corresponding Seven-Layer Stack Tiers |
| --- | --- |
| Physical Layer | Layer 1: Physical/Field Layer |
| Network Layer | Layer 2: Connectivity Layer, Layer 3: Edge Layer (partial) |
| Application Layer | Layer 3: Edge Layer (partial), Layer 4: Platform/Cloud Layer, Layer 5: Analytics/Intelligence Layer, Layer 6: Application Layer |
| *(Cross-cutting in both models)* | Layer 7: Security Layer |

The edge layer's position spanning both the network and application layers in this mapping reflects its dual role: performing network-layer functions (data aggregation, filtering) while also hosting lightweight application-layer computation (local anomaly detection models), consistent with the edge computing discussion in the "Real-Time Capability" item.

### Layer Interdependency and Failure Propagation

**Key Points**

- **Bottom-up data dependency:** Each layer depends on correct functioning of the layer below it — the application layer's analytics are only as reliable as the network layer's data transmission integrity, which in turn depends on the physical layer's sensing accuracy; a fault at a lower layer can propagate and degrade the reliability of decisions made at higher layers.
- **Top-down control dependency:** Conversely, actuation commands flow from the application layer down through the network layer to the physical layer; a network layer failure (connectivity loss) can prevent application-layer decisions from being executed, motivating the decentralized decision-making design principle's emphasis on local autonomy for time-critical or safety-critical actions that should not depend on network layer reliability.
- **Layered fault isolation:** Well-designed CPS architectures aim to contain failures within their originating layer where possible — for example, a network layer connectivity disruption should ideally trigger a defined local fallback behavior at the physical/application boundary (e.g., a machine entering a safe default state) rather than an undefined or unsafe behavior.

### Example: Three-Layer Model Applied to a Predictive Maintenance CPS

Consider a predictive maintenance system for an industrial pump, mapped across the three CPS layers:

- **Physical layer:** Vibration and temperature sensors mounted on the pump continuously measure mechanical condition; a control valve serves as the actuator capable of adjusting pump operating parameters.
- **Network layer:** Sensor data is transmitted via MQTT to a local edge gateway, which performs initial filtering and aggregation before forwarding relevant data to a cloud-based analytics platform via a secured, encrypted connection.
- **Application layer:** A machine learning model hosted on the cloud platform analyzes the aggregated sensor trends against historical failure patterns, generating a remaining-useful-life prediction; this prediction is presented on a maintenance dashboard (per the "Technical Assistance" item) and, for high-confidence predictions within defined safety parameters, may trigger an automated adjustment to pump operating parameters via the network layer back to the physical-layer actuator.

### Common Misconceptions

- **Misconception:** The three-layer CPS model and the seven-layer technology stack are inconsistent or competing frameworks.

  **Clarification:** The two models operate at different levels of granularity and are best understood as complementary: the three-layer model is a simplified conceptual lens frequently used in CPS-specific academic and engineering discussion, while the seven-layer stack provides the more detailed architectural breakdown appropriate for full Industry 4.0 system design.
- **Misconception:** The network layer's sole function is data transmission.

  **Clarification:** While transmission is its primary function, the network layer in practice also commonly performs meaningful processing functions — protocol translation, data filtering, and edge-level aggregation — blurring a strict boundary between "pure" network layer and application layer functionality, particularly as edge computing capability has matured.

### Related Topics

- Overview of the enabling technology stack (seven-layer model) in depth
- Sensing, computation, and actuation loops
- Definition and core characteristics of cyber-physical systems
- IEC 62443 industrial cybersecurity and network segmentation
- Edge computing architecture and placement decisions
- Digital twin platforms as application-layer implementation