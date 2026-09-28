## Network Topology Design for Industrial Environments


### Overview

Network topology design for industrial environments governs the physical and logical arrangement of devices, switches, and links across a Cyber-Physical System's communication infrastructure. Unlike typical enterprise IT network design, industrial topology decisions must simultaneously satisfy real-time determinism requirements, physical/environmental durability constraints, high-availability expectations (unplanned downtime in a production environment carries direct throughput cost), and security segmentation requirements — often within the same physical network.

### Fundamental Topology Types

**Star topology**

All devices connect to a central switch/hub; no direct device-to-device links exist except through the central point.

```mermaid
flowchart TD
    SW[Central Switch] --- D1[Device 1]
    SW --- D2[Device 2]
    SW --- D3[Device 3]
    SW --- D4[Device 4]
```

- **Characteristics**: simple to design and troubleshoot (a fault on one device's link does not affect others), but the central switch is a single point of failure for the entire star, and cabling cost/complexity scales with the number of devices and their distance from the central switch — often impractical for large facilities where devices are physically distributed across long production lines.

**Line/Daisy-Chain topology**

Devices are connected sequentially, each device linked to the next in a chain.

```mermaid
flowchart LR
    D1[Device 1] --- D2[Device 2]
    D2 --- D3[Device 3]
    D3 --- D4[Device 4]
```

- **Characteristics**: minimizes total cabling for physically linear installations (e.g., a conveyor line with sensors/actuators distributed along its length), the native topology for protocols like EtherCAT; but a single link or device failure partway along the chain disrupts communication to all downstream devices unless the specific protocol/hardware provides bypass or redundancy capability.

**Ring topology**

Devices are connected in a closed loop, with each device having exactly two neighbors, and the loop providing an alternate path if any single link fails.

```mermaid
flowchart LR
    D1[Device 1] --- D2[Device 2]
    D2 --- D3[Device 3]
    D3 --- D4[Device 4]
    D4 --- D1
```

- **Characteristics**: provides single-fault tolerance (a break in any one link still allows communication via the alternate path around the ring), a common choice for industrial networks requiring higher availability than a simple line topology, implemented via protocols such as PROFINET's Media Redundancy Protocol (MRP) or proprietary ring-redundancy schemes in EtherCAT and other industrial Ethernet variants; requires ring-aware switch/device support to detect faults and reconverge traffic flow around the break within an application-appropriate time window.

**Tree/Hierarchical topology**

Multiple star topologies connected via a hierarchy of switches, typically reflecting a layered plant architecture (device level, cell/area level, plant level).

```mermaid
flowchart TB
    Core[Core/Plant-Level Switch] --- Dist1[Distribution Switch - Area 1]
    Core --- Dist2[Distribution Switch - Area 2]
    Dist1 --- D1[Device]
    Dist1 --- D2[Device]
    Dist2 --- D3[Device]
    Dist2 --- D4[Device]
```

- **Characteristics**: scales well to large facilities with naturally hierarchical physical/functional organization, aligns naturally with the hierarchy levels concept found in reference architectures such as RAMI 4.0 and the ISA-95 enterprise-control integration model; failure of a higher-level distribution switch affects all devices beneath it in the hierarchy, making redundancy at higher tiers of the hierarchy disproportionately important relative to redundancy at leaf-device connections.

**Mesh topology**

Devices have multiple redundant paths to each other, either fully meshed (every device connects to every other) or partially meshed (selective redundant links added where most valuable).

- **Characteristics**: highest resilience among the basic topologies (multiple simultaneous failures can often be tolerated depending on mesh density), but highest cabling/infrastructure cost and most complex to design/manage; wireless mesh (as in Zigbee) achieves similar topological resilience without the proportional cabling cost penalty, since additional wireless links do not require physical cable runs.

### The ISA-95 / Purdue Model as a Topology Design Framework

Industrial network topology design is frequently structured around the **Purdue Enterprise Reference Architecture (PERA)**, widely referenced in conjunction with ISA-95, which segments the industrial network into hierarchical levels — a structure that directly informs both physical topology design and, critically, security zone segmentation.

```mermaid
flowchart TB
    L5[Level 5: Enterprise Network - ERP, business systems]
    L4[Level 4: Site Business Network - MES, plant IT]
    L35[Level 3.5: Industrial DMZ]
    L3[Level 3: Operations/Manufacturing Execution]
    L2[Level 2: Supervisory Control - SCADA/HMI]
    L1[Level 1: Basic Control - PLCs, controllers]
    L0[Level 0: Physical Process - sensors, actuators]
    L5 --> L4 --> L35 --> L3 --> L2 --> L1 --> L0
```

**Level 3.5 (Industrial DMZ)** is a particularly consequential design element: a dedicated buffer network segment between the enterprise (Level 4-5, IT-managed) and operational (Level 0-3, OT-managed) domains, containing intermediary servers (historians, patch management relay servers, remote access jump hosts) so that no direct traffic flow is permitted between the enterprise network and the control network — a foundational pattern in industrial cybersecurity architecture, directly informing the IEC 62443 zone and conduit model.

### Redundancy Protocols for Industrial Availability

**Spanning Tree Protocol (STP) and Rapid Spanning Tree Protocol (RSTP)**

Standard Ethernet loop-prevention protocols that also provide path redundancy by maintaining alternate paths in a blocked state, activated upon failure of the primary path.

- **Characteristics**: RSTP (IEEE 802.1w) significantly improves reconvergence time over classical STP, but even RSTP's reconvergence time (commonly cited in the range of under a second under favorable conditions, though this is topology- and implementation-dependent) can be too slow for applications with strict continuous-availability requirements, motivating industrial-specific alternatives.

**Media Redundancy Protocol (MRP, IEC 62439-2)**

An industrial-specific ring-redundancy protocol (used in PROFINET and other industrial Ethernet contexts) designed for substantially faster reconvergence than standard RSTP, since industrial ring topologies with dedicated redundancy protocols can typically be engineered for sub-200-millisecond (and in some optimized configurations, sub-50-millisecond) reconvergence — figures that should be verified against the specific vendor/protocol implementation and ring size under consideration, since reconvergence time generally scales with the number of devices in the ring.

**Parallel Redundancy Protocol (PRP) and High-availability Seamless Redundancy (HSR), IEC 62439-3**

Provide **zero-recovery-time** redundancy by transmitting duplicate frames simultaneously over two independent, fully parallel network paths (PRP) or around a ring in both directions (HSR); the receiving device simply discards the duplicate, meaning there is no reconvergence delay at all in the event of a single-path failure, since the redundant frame was already in transit via the alternate path — a fundamentally different resilience strategy from STP/MRP's detect-and-reconverge approach, conceptually analogous to the frame-replication principle underlying TSN's IEEE 802.1CB FRER standard.

```mermaid
flowchart TB
    SRC[Source Device with dual network interfaces] --> NetA[Network A - fully independent path]
    SRC --> NetB[Network B - fully independent path]
    NetA --> DST[Destination Device]
    NetB --> DST
    DST -.discards duplicate.-> DST
```

### Comparative Redundancy Protocol Summary

| Protocol | Recovery Time | Mechanism | Typical Application |
| --- | --- | --- | --- |
| STP | Seconds (slow, largely superseded) | Detect failure, reconverge blocked path | Legacy/non-critical segments |
| RSTP | Sub-second (topology-dependent) | Faster detect-and-reconverge | General industrial Ethernet where brief interruption is tolerable |
| MRP | Tens to low hundreds of milliseconds (ring-size-dependent) | Ring-specific fast reconvergence | Industrial Ethernet rings (PROFINET and others) |
| PRP/HSR | Zero (no reconvergence needed) | Simultaneous duplicate transmission, discard at receiver | Highest-availability applications tolerating no interruption |

### Network Segmentation for Security and Performance

Beyond the Purdue Model's broad enterprise/OT segmentation, finer-grained **VLAN (Virtual LAN)** segmentation is commonly applied within the OT domain itself to:

- Isolate different functional cells/production lines from each other, limiting the blast radius of a fault or security incident to a single segment rather than the entire plant network
- Separate real-time control traffic from non-time-critical traffic (diagnostics, engineering access) sharing the same physical infrastructure, often combined with QoS prioritization (IEEE 802.1p) to protect time-critical traffic from congestion caused by lower-priority flows
- Implement the IEC 62443 **zone and conduit model**, where each zone represents a logical grouping of assets with similar security requirements, and **conduits** are the explicitly defined, controlled communication paths between zones (typically enforced via firewalls or managed switch ACLs)

```mermaid
flowchart TB
    subgraph ZoneA["Zone: Production Cell A"]
        PLC1[PLC] --- HMI1[HMI]
    end
    subgraph ZoneB["Zone: Production Cell B"]
        PLC2[PLC] --- HMI2[HMI]
    end
    ZoneA -.Conduit: Firewall-controlled.-> ZoneB
    ZoneA -.Conduit: Firewall-controlled.-> DMZ[Industrial DMZ]
    ZoneB -.Conduit: Firewall-controlled.-> DMZ
```

### Wired vs. Wireless Topology Considerations

Industrial topology design increasingly incorporates hybrid wired/wireless segments: fixed infrastructure (PLCs, drives, most sensors) typically remains wired given the maturity, bandwidth, and determinism advantages discussed in prior industrial Ethernet and fieldbus material, while mobile assets (AGVs, mobile robots, handheld devices) and hard-to-cable locations (remote/distributed sensors) increasingly leverage wireless technologies (industrial Wi-Fi, private 5G, or LPWAN depending on requirements) as an overlay or extension to the wired backbone topology, rather than a wholesale wireless replacement of core infrastructure.

### Topology Design Decision Flow

```mermaid
flowchart TD
    A[Map physical device locations and functional groupings] --> B{Availability requirement}
    B -- Standard, brief interruption tolerable --> C{Physical layout}
    C -- Linear line/conveyor --> D[Line topology, or Ring with MRP if availability matters]
    C -- Distributed across facility --> E[Tree/hierarchical topology]
    B -- Zero-tolerance for interruption --> F[PRP/HSR redundant parallel paths]
    A --> G[Apply Purdue Model segmentation: Enterprise / DMZ / Operations / Control]
    G --> H[Define VLAN segmentation and IEC 62443 zones/conduits within OT domain]
```

### Common Pitfalls in Industrial Network Topology Design

- **Flat, unsegmented network architecture**: connecting enterprise IT and OT/control networks without an industrial DMZ or equivalent segmentation, creating direct exposure of control-level assets to enterprise-network-originating threats or disruptions — a foundational anti-pattern the Purdue Model's Level 3.5 DMZ concept specifically addresses.
- **Underestimating reconvergence time requirements**: deploying standard RSTP in an application whose actual availability requirement demands MRP- or PRP/HSR-class recovery performance, resulting in production interruptions during otherwise-recoverable single-link failures that the deployed protocol's reconvergence time cannot meet.
- **Single point of failure at hierarchy chokepoints**: in tree/hierarchical topologies, failing to provide redundancy at higher-tier distribution/core switches, where a single failure has disproportionate impact (affecting every device beneath that point in the hierarchy) compared to a failure at a leaf-device connection.
- **Ignoring physical/environmental durability requirements in topology planning**: specifying standard commercial-grade networking hardware and cabling for an environment with extreme temperature, vibration, dust, or electromagnetic interference conditions, when industrially-rated (DIN-rail mounted, extended temperature range, appropriately shielded) equipment is warranted for reliable long-term operation.
- **Mixing real-time and non-real-time traffic without adequate QoS/VLAN segmentation**: allowing engineering workstation traffic, diagnostic tools, or general data transfer to compete unmanaged with time-critical control traffic on the same network segment, risking jitter/latency degradation for the time-critical traffic during periods of non-critical traffic congestion.

**Related Topics**

- IEC 62443 zone and conduit security architecture in depth
- ISA-95 / Purdue Enterprise Reference Architecture and enterprise-control integration
- Industrial Ethernet: PROFINET, EtherCAT, EtherNet/IP (protocol-specific redundancy mechanisms)
- Time-Sensitive Networking (TSN) fundamentals (802.1CB FRER as a modern redundancy alternative)
- VLAN and Quality of Service (QoS) configuration for converged industrial networks
- Industrial DMZ design patterns and jump-host/historian placement