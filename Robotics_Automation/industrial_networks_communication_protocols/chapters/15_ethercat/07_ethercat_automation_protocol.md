## EtherCAT Automation Protocol


### Overview

EtherCAT Automation Protocol (EAP) is a specification defined by the EtherCAT Technology Group (ETG) that extends EtherCAT's high-performance communication model beyond a single master-slave segment into inter-master, inter-controller, and factory-wide network communication. Where standard EtherCAT (defined largely in ETG.1000 / IEC 61158) governs cyclic real-time communication between one master and its subordinate slave devices on a single fieldbus segment, EAP addresses **controller-to-controller** and **controller-to-IT** communication — enabling multiple autonomous EtherCAT masters (and non-EtherCAT systems) to exchange data over standard Ethernet infrastructure, including switches, routers, and existing plant networks.

### Key Points

- **Layered on standard Ethernet**: EAP uses standard, routable Ethernet frames (unlike standard EtherCAT's raw Ethernet frames, which are not routable across IP networks in their native cyclic form).
- **Publisher/Subscriber and Client/Server models**: EAP defines both a cyclic **Publisher-Subscriber** mechanism for real-time-ish data exchange between masters, and non-cyclic **Client-Server** (message-based) communication for configuration, diagnostics, and acyclic data.
- **Coexistence with TCP/IP**: Because EAP frames are standard, routable Ethernet/IP-capable frames, they can coexist with conventional TCP/IP-based protocols (HTTP, FTP, OPC UA) on the same physical network infrastructure.
- **Use case focus**: Synchronizing multiple independent EtherCAT segments/machines (e.g., multiple machine cells on a line), master-to-master handshaking, and bridging automation-level data to higher-level MES/SCADA/IT systems.

### Architectural Position

EAP sits conceptually "above" or "alongside" standard EtherCAT master-slave segments. Each EtherCAT master governs its own local segment of slave devices using standard EtherCAT's cyclic process data exchange; EAP then interconnects these masters (and other network participants) at the plant or cell level.

```mermaid
flowchart TB
    subgraph Plant["Plant / Factory Network Level"]
        SCADA["SCADA / MES System"]
        HMI["HMI Station"]
    end
    subgraph EAPLayer["EAP Layer (Standard Routable Ethernet)"]
        M1["EtherCAT Master 1 (Cell A)"]
        M2["EtherCAT Master 2 (Cell B)"]
        M3["EtherCAT Master 3 (Cell C)"]
    end
    subgraph Seg1["EtherCAT Segment A"]
        S1["Slave"] --- S2["Slave"] --- S3["Slave"]
    end
    subgraph Seg2["EtherCAT Segment B"]
        S4["Slave"] --- S5["Slave"]
    end

    SCADA <-->|"EAP Client/Server or OPC UA"| M1
    M1 <-->|"EAP Publisher/Subscriber"| M2
    M2 <-->|"EAP Publisher/Subscriber"| M3
    M1 --> Seg1
    M2 --> Seg2
    HMI <--> SCADA
```

### Communication Models

**1. Publisher-Subscriber (Cyclic)**

Used for periodic, real-time-ish exchange of process data between EtherCAT masters. One master publishes a defined data set; one or more other masters subscribe to and consume it. This allows, for example, synchronizing a conveyor's position data across two independently-mastered machine cells without merging them into a single EtherCAT segment.

- Data is broadcast or multicast over standard Ethernet using UDP.
- Cycle times are typically coarser than intra-segment EtherCAT cycles (which can run at 100 µs to 1 ms), since EAP traffic competes with standard switched-Ethernet behavior (store-and-forward, potential collision domains, jitter from routing).
- [Inference] Actual achievable cycle times and jitter depend heavily on network topology, switch quality, and traffic load, since EAP does not have the same deterministic hardware-level processing that standard EtherCAT slave controllers (ESCs) provide.

**2. Client-Server (Acyclic)**

Used for on-demand or configuration-type communication: parameter read/write, diagnostics, alarms, and file transfer between masters or between a master and higher-level systems. This model is connection-oriented and behaves similarly to conventional request/response Ethernet-based protocols.

```mermaid
sequenceDiagram
    participant M1 as EtherCAT Master 1
    participant M2 as EtherCAT Master 2 (svg_diagram)
    M1->>M2: EAP Publish (cyclic process data, UDP)
    M2->>M2: Update local subscribed values
    M2->>M1: EAP Client Request (acyclic, e.g. read diagnostic)
    M1->>M2: EAP Server Response (requested data)
```

### Relationship to Standard EtherCAT and Other Protocols

| Aspect | Standard EtherCAT (Master-Slave) | EAP (Master-Master / Controller-Level) |
| --- | --- | --- |
| Scope | Single fieldbus segment | Inter-segment, plant/cell level |
| Frame type | Raw Ethernet (Type 0x88A4), non-routable | Standard IP-based Ethernet, routable |
| Determinism | Sub-millisecond, hardware-processed (on-the-fly) | Coarser, software/switch-dependent |
| Typical infrastructure | Dedicated EtherCAT cabling, daisy-chain/line/tree topology | Standard switched Ethernet, can share IT infrastructure |
| Primary standard | IEC 61158 / IEC 61784 (EtherCAT), ETG.1000 | ETG.5001 (EAP specification) |
| Use case | Real-time I/O, drive control, distributed clocks | Multi-master sync, SCADA/MES bridging, plant-wide data |

EAP is functionally comparable in intent to how other fieldbus ecosystems bridge cell-level determinism to plant-level IT: e.g., PROFINET's interaction with standard TCP/IP services, or how Modbus TCP coexists with plant Ethernet. EAP's differentiator is that it originates from the same technology group and conceptual framework as EtherCAT itself, making master-to-master synchronization semantics more directly aligned with EtherCAT's own data model (process data objects, slave information conventions) rather than requiring a translation gateway.

### Typical Application Scenarios

- **Multi-cell machine synchronization**: Several independently controlled machine modules on a packaging or assembly line need to share position, status, or handshake signals without being wired into one large EtherCAT segment (which would create a single point of failure and complicate maintenance/commissioning of individual cells).
- **Redundant/backup master data exchange**: Sharing state between a primary and standby EtherCAT master for hot-standby architectures.
- **Bridging to plant IT systems**: Publishing production counters, alarms, or OEE (Overall Equipment Effectiveness) data from the automation layer to MES/SCADA without requiring a separate gateway protocol.
- **Camera/vision or robot cell coordination**: Coordinating a robot cell's EtherCAT-based motion controller with a separate vision system's own EtherCAT master.

### Example: Conceptual EAP Publisher Configuration

```text
Master A (Publisher) Configuration:
  - Publisher Frame ID: 1001
  - Cycle Time: 4 ms
  - Data Set: 
      - Conveyor_Position (INT32)
      - Cell_Status (UINT8)
      - Part_Present (BOOL)
  - Transport: UDP Multicast, Group 239.192.x.x

Master B (Subscriber) Configuration:
  - Subscribed Frame ID: 1001
  - Expected Source: Master A (IP or MAC-based identification)
  - Timeout/Watchdog: 3x cycle time (12 ms) before flagging stale data
  - Mapped Variables: 
      - Local_Upstream_Position <- Conveyor_Position
      - Local_Upstream_Status <- Cell_Status
```

[Inference] Exact configuration parameter names, frame ID conventions, and timeout multipliers vary by EtherCAT master vendor implementation (e.g., Beckhoff TwinCAT, Acontis, KPA, CODESYS-based masters), since EAP defines the protocol-level behavior but vendor tooling determines the specific configuration interface.

### Distinguishing EAP from Common Misconceptions

- EAP is **not** a competing real-time fieldbus meant to replace standard EtherCAT — it operates at a different layer, addressing inter-controller communication rather than device-level I/O.
- EAP is **not** the same as EtherCAT-over-TCP/IP tunneling for slave devices; standard EtherCAT slaves still require a dedicated EtherCAT master and cannot participate directly in EAP.
- EAP coexists with, and is often deployed alongside, **OPC UA** for the plant-level "vertical" data path — a common architecture uses EAP for horizontal (master-to-master) synchronization and OPC UA for vertical (automation-to-IT/cloud) data reporting.

### Conclusion

EtherCAT Automation Protocol extends EtherCAT's ecosystem beyond the deterministic single-master fieldbus segment, providing standardized publisher-subscriber and client-server mechanisms over routable Ethernet to synchronize multiple EtherCAT masters and bridge automation-level data to broader plant IT infrastructure. It complements, rather than replaces, standard EtherCAT's high-speed cyclic master-slave communication, filling the architectural gap between deterministic cell-level control and plant-wide data integration.

**Related Topics**

- EtherCAT Distributed Clocks and multi-master time synchronization
- OPC UA integration with EtherCAT-based control systems
- EtherCAT network topology design (line, tree, ring redundancy)
- Master redundancy and hot-standby architectures in EtherCAT
- EtherCAT Slave Controller (ESC) architecture and process data mapping
- Comparison of EAP with PROFINET's TCP/IP coexistence model