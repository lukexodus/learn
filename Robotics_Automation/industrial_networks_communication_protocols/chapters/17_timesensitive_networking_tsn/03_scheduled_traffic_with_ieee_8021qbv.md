## Scheduled Traffic with IEEE 802.1Qbv

### Overview

IEEE 802.1Qbv, formally titled "Enhancements for Scheduled Traffic," defines the **Time-Aware Shaper (TAS)** mechanism within Time-Sensitive Networking — a gate-based traffic control scheme at each Ethernet switch egress port that reserves guaranteed, collision-free transmission windows for time-critical traffic within a repeating cycle. It is the TSN standard most directly responsible for achieving deterministic, bounded-latency communication over standard, otherwise-unscheduled Ethernet switch fabric, and is the mechanism most industrial TSN profiles (PROFINET over TSN, CC-Link IE TSN) build their real-time guarantees upon. 802.1Qbv has since been incorporated into the consolidated IEEE 802.1Q-2018 (and later) base standard rather than remaining a standalone amendment.

### Key Points

- **Gate Control Lists (GCLs)**: Each egress port maintains a schedule of gate open/closed states per traffic queue, repeating on a fixed cycle time.
- **Depends on 802.1AS**: Scheduled traffic only functions correctly network-wide if all switches share a common, accurate time base (provided by IEEE 802.1AS/gPTP), since gate transitions must align precisely across multiple hops.
- **Coexistence with best-effort traffic**: Time-critical traffic gets protected transmission windows; standard IT/best-effort traffic is confined to the remaining windows, enabling both traffic classes to share the same physical switch fabric.
- **Guard bands**: A defined period before a scheduled gate opening during which no new frame transmission is permitted to start, preventing an already-in-flight lower-priority frame from delaying the critical window's start.

### Time-Aware Shaper Mechanism

Each switch egress port in an 802.1Qbv-enabled network has up to eight traffic queues (matching the standard 802.1Q priority code point scheme), each associated with a gate that can be independently open or closed at any point in the cycle. The **Gate Control List** defines a sequence of time intervals, each specifying which gates are open and which are closed during that interval, repeating every **cycle time**.

```mermaid
flowchart TD
    A["Egress Port Queues (0-7)"] --> B["Queue 0: Time-Critical Traffic"]
    A --> C["Queue 1-6: Various Priority Traffic"]
    A --> D["Queue 7: Best-Effort / IT Traffic"]
    B --> E["Gate Control List determines OPEN-CLOSED per queue per time slot"]
    C --> E
    D --> E
    E --> F["Scheduled transmission per cycle"]
```

**Example Gate State Sequence (Single Port, Simplified)**

```mermaid
flowchart LR
    A["t=0: Critical Queue OPEN, Others CLOSED"] --> B["t=100us: Guard Band - All CLOSED"]
    B --> C["t=150us: Best-Effort Queue OPEN"]
    C --> D["t=1000us: Cycle repeats"]
```

### Guard Bands

A **guard band** is a deliberately reserved period immediately preceding a scheduled gate opening during which the transmission of new frames on lower-priority queues is prevented, even though their gates may technically still show as open in a simplified model. This addresses a fundamental problem: standard Ethernet transmission is non-preemptive by default (absent 802.1Qbu/802.3br frame preemption), meaning once a large frame begins transmission, it cannot be interrupted. Without a guard band, a large best-effort frame that begins transmission just before a critical window is scheduled to open could delay that critical traffic's actual transmission, violating the deterministic guarantee.

The guard band duration must be sized to accommodate the worst-case frame transmission time on that link (e.g., a maximum-size 1522-byte Ethernet frame at the link's operating speed), which represents a bandwidth efficiency trade-off: larger guard bands provide more robust protection against jitter from in-flight frames but consume cycle time that could otherwise carry best-effort traffic. This trade-off is one of the primary motivations for pairing 802.1Qbv with frame preemption (802.1Qbu/802.3br), which can reduce or eliminate the need for a full worst-case-frame-sized guard band by allowing in-flight low-priority frames to be interrupted rather than waited out.

```mermaid
sequenceDiagram
    participant Q1 as Best-Effort Queue
    participant Port as Egress Port (svg_diagram)
    participant Q0 as Critical Queue
    Note over Port: Guard band begins before scheduled critical window
    Q1->>Port: Attempt to transmit large frame
    Port->>Port: Blocked - guard band active, gate effectively closed
    Note over Port: Scheduled critical window opens
    Q0->>Port: Critical frame transmitted, bounded latency guaranteed
```

### Gate Control List Configuration Elements

| Element | Description |
| --- | --- |
| Cycle Time | The repeating period over which the entire gate schedule executes (e.g., 1000 µs) |
| Base Time | The absolute reference time at which the cycle schedule begins (aligned to the network's shared 802.1AS time base) |
| Gate States | Per-interval bitmask indicating which of the up to 8 queues are open/closed |
| Interval Duration | Length of each scheduled interval within the cycle |
| Guard Band | Reserved pre-window period preventing lower-priority frame starts |

### Schedule Computation

Computing a valid, conflict-free Gate Control List across an entire multi-hop, multi-switch network is a non-trivial scheduling problem, particularly as the number of time-critical streams and hops increases. Two general approaches are used in practice:

**1. Offline/Centralized Computation**

A central network configuration tool (aligned with the 802.1Qcc centralized configuration model) computes schedules for the entire network in advance, based on known traffic stream requirements (period, deadline, size, source/destination path). This is the dominant approach in industrial automation deployments, where network topology and traffic patterns are typically well-known and relatively static at commissioning time.

**2. Online/Distributed Negotiation**

Devices signal their stream reservation requirements to the network using protocols aligned with the Stream Reservation Protocol lineage (802.1Qcc's distributed model), with schedules computed more dynamically. [Inference] This approach is less commonly the primary mechanism in industrial automation contexts specifically because static, well-characterized traffic patterns make offline computation both feasible and preferable for guaranteeing worst-case determinism, though exact prevalence varies by vendor and application domain.

### Relationship to Industrial Protocol Cyclic Communication

802.1Qbv's scheduled window concept is architecturally analogous to (though standardized independently of) the cyclic/deterministic mechanisms used natively by non-TSN real-time industrial Ethernet protocols:

| Protocol/Standard | Mechanism | Scope |
| --- | --- | --- |
| IEEE 802.1Qbv | Gate Control List, per-switch-port scheduling | Generic Layer 2 switch infrastructure, protocol-agnostic |
| PROFINET IRT | Time-scheduled switching (proprietary, pre-TSN) | PROFINET-specific switches |
| EtherCAT | On-the-fly processing (no switch scheduling needed in line topology) | EtherCAT segment |
| POWERLINK SCNM | Explicit poll/response time-slot allocation | POWERLINK segment |

PROFINET over TSN essentially re-implements PROFINET's deterministic cyclic communication using standardized 802.1Qbv scheduling rather than PROFINET's earlier proprietary IRT switch-scheduling mechanism, gaining the benefit of using standard, multi-vendor TSN-certified switch silicon rather than requiring PROFINET-specific IRT switch ASICs.

### Practical Deployment Considerations

- **Switch hardware support required**: 802.1Qbv requires TSN-capable switch silicon implementing gate control list processing; standard, unmodified Ethernet switches cannot provide this scheduling behavior.
- **Time synchronization dependency**: Since gate schedules are defined relative to a shared time base, any loss of 802.1AS synchronization accuracy directly degrades the reliability of scheduled traffic guarantees.
- **Schedule recomputation on topology change**: Adding, removing, or relocating devices/streams on a centrally-scheduled network typically requires recomputing and redistributing the Gate Control Lists, which has operational implications for network changes during commissioning or maintenance.
- **Bandwidth allocation trade-off**: Cycle time allocated to scheduled/critical traffic windows is unavailable to best-effort traffic during that portion of the cycle; network engineers must balance the size and frequency of critical windows against the bandwidth needs of coexisting IT traffic.

### Example: Simplified Gate Control List for a Single Industrial Switch Port

```text
Port: Switch1_Port3 (downstream to I/O device)
Cycle Time: 1000 µs
Base Time: Aligned to network gPTP epoch, 0 offset

Gate Control List:
  Entry 1: [0 - 50 µs]     Gate State: Queue0=OPEN, Queue1-7=CLOSED
                            (Scheduled critical traffic window)
  Entry 2: [50 - 100 µs]   Gate State: All Queues=CLOSED
                            (Guard band, sized for max frame @ link speed)
  Entry 3: [100 - 1000 µs] Gate State: Queue0=CLOSED, Queue1-7=OPEN
                            (Best-effort / IT traffic window)
```

[Inference] This example reflects the general structural pattern of a Gate Control List entry; actual interval durations, guard band sizing, and queue assignments are computed by network scheduling tools based on the specific streams, topology, and worst-case frame sizes present in a given deployment, and must be validated against that deployment's requirements rather than used as fixed values.

### Conclusion

IEEE 802.1Qbv's Time-Aware Shaper provides the core scheduling mechanism that allows Time-Sensitive Networking to guarantee bounded-latency delivery for time-critical traffic on standard, shared Ethernet switch infrastructure, using per-port Gate Control Lists synchronized to a common network time base and protected by guard bands against interference from in-flight lower-priority frames. As the scheduling foundation beneath industrial TSN profiles such as PROFINET over TSN, it enables the convergence of deterministic OT traffic and standard IT traffic on the same physical network — a central value proposition distinguishing TSN-based approaches from earlier, protocol-specific proprietary scheduling mechanisms.

**Related Topics**

- IEEE 802.1AS time synchronization as a prerequisite for scheduled traffic
- IEEE 802.1Qbu frame preemption and its interaction with guard bands
- Centralized vs. distributed network configuration under IEEE 802.1Qcc
- PROFINET over TSN architecture and migration from proprietary IRT
- Gate Control List computation and scheduling algorithms
- TSN switch silicon requirements and conformance certification