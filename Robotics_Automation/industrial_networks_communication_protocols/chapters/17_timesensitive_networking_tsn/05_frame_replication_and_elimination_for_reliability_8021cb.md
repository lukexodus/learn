## Frame Replication and Elimination for Reliability (802.1CB)

### Overview

IEEE 802.1CB, "Frame Replication and Elimination for Reliability" (commonly abbreviated **FRER**), defines a mechanism within Time-Sensitive Networking that provides seamless, zero-recovery-time redundancy by duplicating critical frames across multiple disjoint network paths and eliminating the resulting duplicate frames at or before the receiving end. Unlike traditional network redundancy mechanisms that detect a failure and then reconfigure (introducing a recovery time during which communication is interrupted), FRER's replicated-path approach means a single path failure causes no interruption at all, since a duplicate frame is already traveling — and arriving — via the alternate path.

### Key Points

- **Seamless redundancy, not failover redundancy**: FRER does not detect-and-switch; it transmits duplicates continuously across multiple paths simultaneously, so path failure causes zero data loss and zero recovery time, as opposed to mechanisms like Media Redundancy Protocol (MRP) or Rapid Spanning Tree Protocol (RSTP) that have a nonzero (though often fast) reconfiguration time.
- **Sequence numbering and elimination**: Each frame is tagged with a sequence number before replication; downstream elimination points use this sequence number to discard duplicates and forward only the first-arriving copy.
- **Path diversity requirement**: FRER's reliability benefit depends entirely on the replicated paths being genuinely disjoint (no shared single point of failure); replicating across paths that still share a common link or switch does not protect against a failure at that shared point.
- **Relevant to safety-critical and high-availability applications**: Applications where even a brief communication gap during redundancy failover is unacceptable (e.g., certain safety-related, though not itself a safety-rated, mechanisms; high-availability process control) are the primary motivation for FRER's seamless approach over traditional reconfiguration-based redundancy.

### Core Mechanism: Replication and Elimination

FRER operates through three conceptual functions distributed across the network:

**1. Sequence Generation**

At the point where FRER protection begins (the **Sequence Encode/Decode Function**), each frame belonging to a protected stream is tagged with a sequence number, typically carried in a Redundancy Tag (R-TAG) inserted into the frame.

**2. Replication**

At a **Replication Function** (typically at or near the traffic source, or at a network ingress point), the sequence-tagged frame is duplicated and sent out across two or more disjoint paths toward the destination.

**3. Elimination**

At each **Elimination Function** (typically at or near the traffic destination, or at points where redundant paths converge), incoming frames are checked against a history of recently seen sequence numbers for that stream. The first copy to arrive is forwarded; any subsequent duplicate copies bearing the same sequence number are discarded.

```mermaid
flowchart TD
    A["Source Talker"] --> B["Sequence Generation - R-TAG inserted"]
    B --> C["Replication Function"]
    C --> D["Path 1 (svg_diagram)"]
    C --> E["Path 2 (disjoint route)"]
    D --> F["Elimination Function"]
    E --> F
    F --> G["Single forwarded copy to Destination Listener"]
```

### Path Diversity and Network Topology

FRER's protection is only as strong as the physical/logical diversity of the paths it replicates across. A network engineered for FRER protection typically uses a topology with genuinely independent redundant paths — for example, a ring topology where the two directions around the ring constitute disjoint paths, or a mesh topology with multiple physically separate cable routes between critical points.

```mermaid
flowchart LR
    S["Source (svg_diagram)"] --> R1["Replication Point"]
    R1 -->|"Path A - clockwise"| SW1["Switch"] --> SW2["Switch"] --> E1["Elimination Point"]
    R1 -->|"Path B - counter-clockwise"| SW3["Switch"] --> SW4["Switch"] --> E1
    E1 --> D["Destination"]
```

If a single link or switch fails on one of the two paths, the frame replicated onto the surviving path continues to arrive without interruption, and the elimination function simply forwards that surviving copy while the failed path's copies never arrive (and are implicitly absent, requiring no special handling beyond the normal sequence-number-based deduplication logic already in place).

### Sequence Number Recovery and History Management

Because network paths may have different propagation delays, duplicate frames do not necessarily arrive in strict order at the elimination point. The elimination function maintains a **sequence number history** (a sliding window of recently seen sequence numbers per stream) to correctly identify and discard duplicates even when they arrive out of order relative to each other, while still correctly recognizing genuinely new (non-duplicate) frames as the sequence progresses. [Inference] The specific window size and history management algorithm parameters are implementation-dependent within the bounds defined by the standard, and should be verified against the specific TSN switch vendor's implementation for behavior under significant path delay asymmetry.

### Relationship to Traditional Network Redundancy Mechanisms

| Mechanism | Redundancy Type | Recovery Time | Typical Use Context |
| --- | --- | --- | --- |
| IEEE 802.1CB (FRER) | Seamless (simultaneous replicated transmission) | Zero (no interruption on single-path failure) | TSN networks, high-availability/critical streams |
| Media Redundancy Protocol (MRP) | Detect-and-reconfigure (ring) | Typically sub-second, deterministic bound (e.g., PROFINET MRP commonly cites <200 ms) | PROFINET and other industrial ring topologies |
| Rapid Spanning Tree Protocol (RSTP) | Detect-and-reconfigure (general topology) | Variable, generally slower than MRP in typical industrial configurations | General-purpose Ethernet redundancy |
| EtherCAT/SERCOS III ring redundancy | Automatic reroute around break (protocol-native) | Very fast, protocol-specific mechanism, but still involves a reconfiguration step | EtherCAT, SERCOS III native ring topologies |

FRER's zero-recovery-time property is its key differentiator: traditional mechanisms, even fast ones like MRP, involve some nonzero period during which the network detects the failure and reconfigures forwarding paths, during which data in transit may be lost. FRER avoids this entirely by never relying on detection-triggered reconfiguration for the protected stream — both paths are always active simultaneously.

### Trade-offs and Considerations

- **Bandwidth cost**: FRER inherently consumes at least double the bandwidth for any protected stream, since every frame is transmitted redundantly across at least two paths. This is a direct trade-off against the zero-recovery-time benefit and must be accounted for in network capacity planning.
- **Configuration complexity**: Establishing genuinely disjoint paths, correctly placing replication and elimination functions, and managing sequence number history requires careful network engineering and, typically, centralized network configuration tooling (aligned with 802.1Qcc's centralized configuration model) rather than ad-hoc manual configuration.
- **Selective application**: FRER is typically applied selectively to the specific streams that genuinely require zero-recovery-time protection (e.g., safety-relevant or highest-criticality control streams), rather than universally across all network traffic, given its bandwidth overhead.
- **Not itself a safety certification**: FRER improves communication reliability and availability, but it is a network reliability mechanism, not a certified functional safety protocol in itself — safety-rated communication still requires an appropriate safety protocol (FSoE, PROFIsafe, CC-Link Safety, openSAFETY) layered on top of, or independent of, the underlying network reliability mechanism.

### Relationship to Industrial TSN Profiles

FRER is one of the TSN toolbox standards that industrial protocol TSN profiles may selectively adopt where high availability is a design requirement. Its use is more commonly associated with critical infrastructure and process-control-adjacent applications where any communication gap has significant operational consequence, compared to general discrete manufacturing I/O where traditional ring redundancy (MRP-class recovery times) may be considered adequate. [Inference] The specific extent to which current industrial TSN profiles (PROFINET over TSN, CC-Link IE TSN) have standardized FRER usage patterns should be verified against each profile's current specification, as adoption maturity varies across the industrial TSN ecosystem.

### Example: Simplified FRER Stream Configuration

```text
Protected Stream: Safety_Critical_Sensor_Data
Sequence Generation Point: Source device (Talker)
Replication Point: Source device egress (2 disjoint egress paths configured)
Path A: Talker -> Switch1 -> Switch3 -> Listener
Path B: Talker -> Switch2 -> Switch4 -> Listener
Elimination Point: Listener ingress
Sequence History Window: Configured per switch vendor's recommended 
                          setting for expected path delay asymmetry
```

[Inference] This configuration is illustrative of the general FRER deployment pattern; actual path selection, replication/elimination point placement, and history window sizing require network topology analysis and vendor-specific configuration tooling appropriate to the deployment.

### Conclusion

IEEE 802.1CB's Frame Replication and Elimination for Reliability mechanism provides Time-Sensitive Networking with a seamless, zero-recovery-time redundancy capability by simultaneously transmitting duplicate frames across genuinely disjoint network paths and eliminating duplicates at the receiving end using sequence number tracking. This distinguishes it fundamentally from traditional detect-and-reconfigure redundancy mechanisms like MRP or RSTP, making it particularly relevant for high-availability and critical-stream applications where even brief communication interruption during failover is unacceptable, at the cost of doubled bandwidth consumption and increased network engineering complexity for the protected streams.

**Related Topics**

- Media Redundancy Protocol (MRP) and comparison of recovery-time-based redundancy
- Centralized TSN network configuration (IEEE 802.1Qcc) for FRER path planning
- Bandwidth capacity planning for redundant TSN streams
- Ring topology redundancy across EtherCAT, SERCOS III, and CC-Link IE Field Network
- Functional safety protocol layering over network reliability mechanisms
- High-availability network architecture for critical process control