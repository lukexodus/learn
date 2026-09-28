## Device Level Ring and Parallel Redundancy Protocol


### Overview

Device Level Ring (DLR) and Parallel Redundancy Protocol (PRP) represent two distinct approaches to network redundancy at opposite ends of the recovery-time spectrum. DLR, developed by ODVA for EtherNet/IP networks, is a ring-based protocol similar in principle to Media Redundancy Protocol but tailored specifically to EtherNet/IP's Common Industrial Protocol (CIP) architecture. PRP, standardized under IEC 62439-3, takes a fundamentally different approach—rather than detecting and recovering from a failure, it duplicates every frame across two entirely independent parallel networks, achieving zero-time failover because there is no failover to perform. Understanding both illustrates two philosophically different answers to the same reliability problem: fast recovery versus no-recovery-needed redundancy.

### Device Level Ring (DLR)

**Key Points**

- DLR is defined by ODVA as part of the EtherNet/IP specification, designed to provide ring topology redundancy specifically for CIP-based device networks (drives, I/O, motion control) without requiring external managed switches for every node.
- A key architectural distinction from MRP: DLR is designed to be implemented directly within end-device network interfaces (embedded switch silicon inside drives, I/O blocks, etc.), not solely within dedicated managed switches, enabling ring topology at the device level rather than only at the switch/backbone level.
- DLR uses a **Ring Supervisor** role, analogous to MRP's Media Redundancy Manager, which sends periodic Beacon frames around the ring in both directions to monitor ring health and blocks one port under normal conditions to prevent a loop.

**DLR Roles**

| Role | Function |
| --- | --- |
| Ring Supervisor | Monitors ring health via Beacon frames, blocks a port under normal operation, unblocks upon fault detection |
| Ring Node | Participating device (drive, I/O adapter, switch) that forwards traffic and reports link state changes |
| Backup Ring Supervisor | Optional standby supervisor that becomes active if the primary supervisor fails |

**Failure Detection and Recovery**

- Under normal operation, the Ring Supervisor blocks one of its ring ports; Beacon frames circulate continuously in both directions to confirm ring integrity.
- Upon a break, nodes adjacent to the fault detect loss of signal and immediately send Link_Status/Neighbor_Check frames, and the Ring Supervisor unblocks its blocked port upon confirming the fault.
- DLR is commonly cited as achieving sub-3-millisecond to low tens-of-milliseconds recovery times depending on ring size and vendor implementation—among the faster recovery times of standard industrial ring protocols, since node-level DLR support allows fault detection closer to the point of failure. [Inference] Exact recovery time is implementation- and topology-dependent.

```mermaid
flowchart LR
    RS[Ring Supervisor<br/>Blocks one port] --- N1[Ring Node - Drive]
    N1 --- N2[Ring Node - I/O Block]
    N2 --- N3[Ring Node - I/O Block]
    N3 -.->|Blocked under normal operation| RS
```

**Design Considerations**

- Only one active Ring Supervisor should exist per DLR ring; a Backup Ring Supervisor can be configured to take over automatically if the primary fails, improving resilience of the redundancy mechanism itself.
- DLR rings are commonly used at the "device level" closest to the machine or skid (motor drives, I/O adapters on a single machine), often connecting upward into a larger plant network via a redundant uplink switch, rather than as the plant-wide backbone topology.
- Because DLR can be implemented in embedded device silicon, it allows ring redundancy for compact machine-level networks without necessarily requiring a dedicated managed switch at every node—though many installations still use a mix of embedded DLR-capable devices and managed switches.

### Parallel Redundancy Protocol (PRP)

**Key Points**

- PRP, defined in IEC 62439-3, achieves redundancy by duplicating every Ethernet frame and transmitting it simultaneously over two entirely separate, independent network infrastructures referred to as LAN A and LAN B.
- Each PRP-capable end node has a **Doubly Attached Node (DANP)** interface with two ports, one connected to each LAN; it transmits identical frames on both simultaneously and, on receipt, accepts the first copy to arrive while discarding the duplicate.
- Because both LANs operate continuously and in parallel rather than one being a standby, PRP achieves what is often described as "zero recovery time"—there is no failover event to detect or execute, since the receiving node was already receiving (or capable of receiving) from both paths at all times.

```mermaid
flowchart LR
    subgraph LAN_A [LAN A - Independent Network]
        SWA1[Switch A1] --- SWA2[Switch A2]
    end
    subgraph LAN_B [LAN B - Independent Network]
        SWB1[Switch B1] --- SWB2[Switch B2]
    end
    DAN1[DANP Node 1] --> SWA1
    DAN1 --> SWB1
    DAN2[DANP Node 2] --> SWA2
    DAN2 --> SWB2
```

**PRP Components**

- **DANP (Doubly Attached Node implementing PRP)**: an end device with two network interfaces, one per LAN, that duplicates and de-duplicates frames.
- **SAN (Singly Attached Node)**: a conventional single-interface device connected to only one of the two LANs; SANs do not benefit from PRP redundancy unless connected through a RedBox.
- **RedBox (Redundancy Box)**: a proxy device that provides PRP duplication/de-duplication on behalf of one or more SANs, allowing legacy single-interface devices to participate in a PRP-protected network without native PRP support.
- **LRE (Link Redundancy Entity)**: the functional sublayer within a DANP or RedBox responsible for the actual duplication, sequencing, and discard logic; it is largely transparent to upper-layer protocols, which is one of PRP's key architectural advantages—applications above the network layer are generally unaware redundancy is occurring.

**Typical Use Cases**

- PRP is most associated with applications demanding extremely high availability where even brief (millisecond-scale) communication loss is unacceptable—historically prominent in electrical substation automation under IEC 61850, and increasingly considered for other mission-critical industrial applications with similarly strict continuity requirements.
- The cost of PRP's zero-recovery-time guarantee is doubled infrastructure: two complete, independent physical networks (cabling, switches) must be built and maintained, roughly doubling network hardware and installation cost compared to a single-network ring solution. [Inference] Actual cost impact depends on the specific network scale and existing infrastructure reuse opportunities.

### High-availability Seamless Redundancy (HSR) — Related Standard

**Key Points**

- HSR, also defined in IEC 62439-3, achieves a similar zero-recovery-time goal to PRP but using a ring topology instead of two parallel networks, reducing cabling cost relative to PRP while retaining near-instantaneous failover.
- HSR nodes (DANH) forward frames in both directions around the ring simultaneously, with receiving nodes taking the first copy and discarding the duplicate—conceptually similar to PRP's duplicate-and-discard mechanism, but implemented as a single ring rather than two parallel LANs.
- HSR and PRP can interoperate via a "QuadBox" or "RedBox" bridging device where an installation needs to connect an HSR ring to a PRP dual-LAN segment, common in substation architectures combining both approaches across different parts of a facility.

### Comparison: DLR vs. PRP vs. HSR

| Protocol | Standard | Mechanism | Typical Recovery | Infrastructure Cost |
| --- | --- | --- | --- | --- |
| DLR | ODVA (EtherNet/IP) | Ring with supervisor, fault detect + failover | Milliseconds | Single ring cabling |
| PRP | IEC 62439-3 | Parallel duplicate networks, no failover needed | Effectively zero | Doubled (two independent LANs) |
| HSR | IEC 62439-3 | Ring with duplicate frames in both directions | Effectively zero | Single ring cabling (higher bandwidth usage) |

### Common Pitfalls

- Deploying DLR without a configured Backup Ring Supervisor, leaving the ring vulnerable to a single point of failure at the supervisor itself.
- Underestimating PRP's infrastructure cost and complexity, since it requires genuinely independent LAN A/B infrastructure (separate switches, separate power where practical) to deliver its availability benefit—sharing a switch chassis between the two LANs undermines the independence PRP relies on.
- Connecting Singly Attached Nodes directly to a PRP network without a RedBox, which prevents them from receiving the intended redundancy benefit and can create asymmetric traffic handling.
- Assuming DLR and MRP are interoperable or interchangeable since both are ring protocols; they are distinct standards with different frame formats and are not natively compatible without a bridging device supporting both.
- Mixing PRP/HSR deployments without proper RedBox/QuadBox bridging, resulting in duplicate frame handling errors at the boundary between the two redundancy domains.

**Related Topics**

- Media Redundancy Protocol (MRP) for Ring Topologies
- EtherNet/IP and Common Industrial Protocol (CIP) Architecture
- IEC 61850 Substation Automation Communication Standards
- Spanning Tree Protocol and Rapid Spanning Tree in Industrial Networks
- Network Resilience Testing and Failover Validation Methods
- High Availability Design Patterns for Critical Control Systems