## Edge Computing and Fog Architectures in Industrial Networks


### Overview

Edge and fog computing distribute processing intelligence away from centralized cloud/data-center locations toward the physical process. Edge computing places compute at or very near the data source (on-machine or on-cell controllers, gateways); fog computing inserts an intermediate compute-and-networking layer between the edge and the cloud, aggregating and pre-processing data from many edge nodes before it traverses the plant/enterprise boundary. Both architectures exist to reduce latency, limit backhaul bandwidth consumption, and preserve process control determinism that a round trip to a remote cloud cannot guarantee.

### Key Points

- **Latency reduction**: local processing avoids the round-trip time to cloud infrastructure, which is decisive for control loops with millisecond-scale tolerances.
- **Bandwidth conservation**: raw sensor/vibration/vision data is filtered, aggregated, or pre-analyzed locally so only relevant events or summarized data cross the plant/enterprise network boundary.
- **Autonomy under disconnection**: edge/fog nodes continue local control and buffering if the upstream WAN or cloud link fails, a requirement absent from most pure-cloud IT architectures.
- **Placement tiering**: edge = at the machine/cell; fog = at the line/area/plant level; cloud = enterprise or multi-site level. Each tier trades off latency for scope of analysis (e.g., single-machine anomaly detection at edge vs. cross-plant trend analysis in cloud).

### Reference Architecture

```mermaid
flowchart BT
    subgraph Edge Tier - Machine or Cell
        S1[Sensors / Actuators]
        E1[Edge Gateway / Edge PLC]
    end
    subgraph Fog Tier - Line or Plant
        F1[Fog Node - Aggregation and Analytics]
        F2[Local Historian / MES Interface]
    end
    subgraph Cloud Tier - Enterprise
        C1[Cloud Analytics / ERP]
        C2[Long-term Storage]
    end
    S1 --> E1
    E1 -->|filtered/local-control data| F1
    F1 --> F2
    F1 -->|aggregated events| C1
    F1 -->|summarized data| C2
```

### Edge Layer Characteristics

- Runs on industrial PCs, edge PLCs, or ruggedized gateways collocated with machinery.
- Executes deterministic control tasks, local closed-loop logic, and lightweight inference (e.g., vibration threshold detection) that must not depend on network availability.
- Typically interfaces upstream using OPC UA, MQTT, or vendor-specific protocols; downstream to field devices using fieldbus or industrial Ethernet protocols (PROFINET, EtherNet/IP, Modbus TCP).
- Constrained by compute, power, and often environmental hardening requirements (temperature, vibration, ingress protection) not present in data-center hardware.

### Fog Layer Characteristics

- Positioned at the line, cell, or plant level; aggregates data from many edge nodes.
- Performs functions too compute-intensive for edge devices but still latency-sensitive enough to avoid cloud round-trips: cross-machine correlation, local machine-learning inference, batch-level quality analytics.
- Commonly implements protocol translation/normalization (e.g., converting multiple fieldbus dialects into a unified OPC UA information model) before forwarding to IT/cloud systems.
- Often hosts a local MQTT broker or OPC UA aggregation server acting as the boundary between OT and IT network segments.

### Example: Predictive Maintenance Pipeline

1. Vibration and temperature sensors stream raw data to an edge gateway at 1 kHz.
2. Edge gateway computes rolling statistical features (RMS, kurtosis) locally and applies a lightweight threshold model — flags a deviation in real time without waiting on cloud round-trip.
3. Fog node at the line level aggregates flags from multiple machines, correlates against production schedule data, and runs a heavier ML model to distinguish a transient anomaly from a genuine bearing-wear trend.
4. Only the aggregated maintenance recommendation — not the raw 1 kHz stream — is forwarded to the cloud-based CMMS (Computerized Maintenance Management System) for work-order generation.

This tiering keeps the deterministic detection local while reserving cloud resources for cross-site trend analysis and long-term storage.

### Network Segmentation Implications

Edge/fog architectures directly interact with the Purdue Model / IEC 62443 zone structure: edge nodes typically sit within Level 1–2 (control/supervisory), fog nodes bridge Level 2–3 (site operations), and cloud connectivity crosses into Level 4–5 (enterprise/external). Placing fog nodes at this boundary lets them serve as the enforced conduit and protocol-translation point, reducing the attack surface that would otherwise exist if every edge device connected directly outward.

### Protocol and Data Considerations

- **MQTT/Sparkplug B** is widely used at the edge-to-fog and fog-to-cloud hops due to its lightweight publish/subscribe model and tolerance for intermittent connectivity.
- **OPC UA PubSub** is used where a standardized, semantically rich information model is required across heterogeneous vendor equipment.
- **Time synchronization** (PTP/IEEE 1588) is needed when correlating timestamped data across multiple edge nodes feeding a shared fog aggregation layer, since clock drift between machines can corrupt cross-machine correlation.

### Limitations and Tradeoffs

- Distributing compute increases the number of devices requiring patching, monitoring, and lifecycle management compared to a centralized cloud model.
- Edge/fog nodes require local resilience (redundant power, local storage buffering) to avoid becoming single points of failure for the functions they now own.
- Model/logic consistency across many distributed edge nodes requires a deployment and version-control discipline (often OTA update pipelines) that is more complex than updating a single cloud service.

### Related Topics

- Time-Sensitive Networking (TSN) for deterministic edge-to-controller communication
- OPC UA PubSub and Sparkplug B for edge/fog data modeling
- IEC 62443 zones and conduits as applied to edge/fog network segmentation
- Industrial IoT (IIoT) gateway architectures
- Digital Twins and Network Simulation as a validation tool for edge/fog deployments