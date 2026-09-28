## High-Availability Seamless Redundancy (HSR)


### Overview

High-availability Seamless Redundancy (HSR) is a Layer 2 redundancy protocol defined in IEC 62439-3 that achieves zero-recovery-time failover using a ring (or more generally, a doubly connected) topology. HSR applies the same core principle as Parallel Redundancy Protocol (PRP)—duplicate every frame and let the receiver discard the redundant copy—but implements it over a single physical ring rather than two entirely separate parallel networks. This makes HSR attractive where PRP's near-instant failover is required but the cost and cabling complexity of building two independent LANs is undesirable.

### Core Mechanism

**Key Points**

- Every HSR-capable node, called a **DANH (Doubly Attached Node implementing HSR)**, has two ports connected to its two ring neighbors, forming a closed loop.
- When a DANH transmits a frame, it sends identical copies simultaneously in both directions around the ring—clockwise and counter-clockwise.
- Because the frame travels both ways around the ring, it reaches every other node via two independent paths; the receiving DANH accepts whichever copy arrives first and discards the duplicate based on a sequence number embedded in the frame.
- Since both paths are always active and carrying traffic under normal conditions (unlike a blocking-based ring protocol such as MRP or DLR), a single link or node failure does not require any detection-and-failover sequence—the surviving path was already delivering a copy of every frame, so there is no interruption to recover from.

```mermaid
flowchart LR
    N1[DANH Node 1] -->|Copy A - Clockwise| N2[DANH Node 2]
    N2 -->|Copy A continues| N3[DANH Node 3]
    N1 -->|Copy B - Counter-clockwise| N4[DANH Node 4]
    N4 -->|Copy B continues| N3
    N3[DANH Node 3 - receives both copies, keeps first, discards duplicate]
```

### HSR Tag and Frame Handling

**Key Points**

- HSR inserts a special HSR tag into the Ethernet frame, containing a sequence number and path identifier, immediately after the source MAC address field.
- This tag allows each receiving DANH to identify duplicate frames (same sequence number, different path) and discard the second copy, while also enabling the node to determine which direction a frame arrived from for forwarding decisions.
- Because every frame is duplicated and traverses the entire ring in both directions until consumed, HSR inherently uses roughly double the ring's raw bandwidth for a given payload of traffic compared to a non-duplicating protocol—an important capacity planning consideration for high-traffic HSR rings. [Inference] The practical bandwidth impact depends on the ring's overall traffic load relative to link capacity.

### HSR Network Roles

| Role | Description |
| --- | --- |
| DANH | Doubly Attached Node implementing HSR; has two ring ports, natively duplicates/discards frames |
| SAN | Singly Attached Node; a conventional single-interface device that cannot natively join an HSR ring |
| RedBox (QuadBox in mixed PRP/HSR contexts) | A proxy device providing HSR duplication/discard on behalf of one or more SANs, allowing non-HSR-native devices to be connected to the ring |

**Key Points**

- A RedBox effectively "translates" between a standard single-attached device and the HSR ring, performing the duplication and discard logic that the SAN itself cannot.
- Multiple SANs can often be connected to a single RedBox via a conventional (non-redundant) switch, with the RedBox providing the HSR-facing redundancy for that entire group of devices—recognizing that not every attached SAN needs its own dedicated ring connection to benefit from the ring's protection.

### HSR vs. MRP vs. PRP

**Key Points**

- **HSR vs. MRP**: MRP uses a blocking-port approach (one link deliberately unused under normal conditions) and requires active fault detection and port unblocking upon failure, typically achieving tens-of-milliseconds recovery; HSR keeps both ring directions continuously active, achieving effectively zero recovery time at the cost of roughly doubled ring bandwidth usage.
- **HSR vs. PRP**: both use the same duplicate-and-discard principle and can share underlying LRE (Link Redundancy Entity) logic in device implementations, but HSR operates over a single physical ring while PRP requires two entirely independent parallel network infrastructures; HSR is generally more cabling-efficient, while PRP provides stronger fault isolation since the two LANs can be physically and electrically independent (e.g., powered from separate sources, routed through separate pathways).
- HSR and PRP interoperate via a bridging device (commonly termed a **QuadBox**), which allows an HSR ring segment to connect to a PRP dual-LAN segment—a pattern seen in some substation automation architectures where different parts of the system use different redundancy schemes.

```mermaid
flowchart LR
    subgraph HSR_Ring [HSR Ring Segment]
        H1[DANH] --- H2[DANH]
        H2 --- H3[DANH]
    end
    subgraph PRP_LANs [PRP Dual-LAN Segment]
        LA[LAN A] 
        LB[LAN B]
    end
    H3 --> QB[QuadBox]
    QB --> LA
    QB --> LB
```

### Typical Applications

**Key Points**

- HSR is prominently associated with electrical substation automation under IEC 61850, where process bus communication (sampled values, GOOSE messages for protection relays) demands extremely low and predictable latency with zero tolerance for communication gaps.
- Beyond substations, HSR is applicable to any industrial context requiring the highest achievable availability class—continuous process safety systems, critical infrastructure monitoring—where the cost of doubled bandwidth usage on a single ring is preferable to the doubled infrastructure cost PRP would require.
- HSR is less commonly seen in general-purpose factory automation networks, where MRP or DLR's lower bandwidth overhead and adequate (millisecond-scale) recovery time are typically considered sufficient for the application's actual tolerance for brief disruption. [Inference] Protocol selection in practice depends on the specific availability requirements and existing vendor ecosystem of the application.

### Design and Deployment Considerations

**Key Points**

- **Ring size and bandwidth planning**: because every frame traverses the entire ring in both directions, larger rings or higher-traffic applications require careful bandwidth headroom planning to avoid congestion, particularly as the ring's total device count and traffic volume grow.
- **Latency characteristics**: since a node receives two copies of each frame via different physical path lengths (unless the ring is perfectly symmetric), the two copies do not necessarily arrive at exactly the same time; the receiving node's discard logic must tolerate this timing variation. [Inference] Actual timing skew depends on the specific ring's physical layout and node processing latency.
- **Mixed HSR/non-HSR environments**: legacy single-interface devices require a RedBox to participate; this adds a component to plan for, configure, and maintain as a value-added node within the ring architecture.
- **Testing and validation**: as with any redundancy protocol, actual failover behavior (or in HSR's case, the absence of any measurable disruption) should be validated through deliberate fault injection testing during commissioning rather than assumed from the protocol's specification alone.

### Common Pitfalls

- Underestimating the bandwidth overhead HSR introduces on the ring, leading to congestion on high-traffic segments that were sized as though only single-copy traffic would be present.
- Connecting a Singly Attached Node directly into an HSR ring without a RedBox, which is not a supported configuration and will disrupt the ring's duplicate-frame handling.
- Assuming HSR and PRP devices can be mixed directly on the same physical segment without a QuadBox/RedBox bridging device, given their differing physical topologies (ring vs. dual-LAN).
- Failing to plan for RedBox placement and capacity when integrating a significant number of legacy SAN devices into an HSR ring, as each RedBox has a practical limit on the number of SANs it can adequately service.

**Related Topics**

- Parallel Redundancy Protocol (PRP) and Device Level Ring (DLR)
- Media Redundancy Protocol (MRP) for Ring Topologies
- IEC 61850 Substation Automation Communication Standards
- Network Resilience Testing and Failover Validation Methods
- Bandwidth Planning and Traffic Engineering for Industrial Ethernet
- Time Synchronization Protocols (PTP/IEEE 1588) for Industrial Networks