## Converging OT and IT Traffic on Shared Infrastructure


### Overview

Converging Operational Technology (OT) and Information Technology (IT) traffic on shared network infrastructure refers to the architectural practice of running deterministic, time-critical industrial control traffic and standard, best-effort enterprise/IT traffic (email, web, file transfer, database, video surveillance, MES/ERP communication) over the same physical switches and cabling, rather than maintaining two entirely separate, parallel network infrastructures. Time-Sensitive Networking (TSN) is the primary technical enabler of this convergence, providing the standardized mechanisms — time synchronization, scheduled traffic, frame preemption, and redundancy — needed to guarantee that OT traffic's strict timing requirements are preserved even while sharing bandwidth and switch fabric with unpredictable, bursty IT traffic.

### Key Points

- **Historical separation rationale**: OT and IT networks have traditionally been physically or logically separated because OT traffic requires deterministic, bounded-latency delivery that standard, unscheduled Ethernet switching cannot guarantee once IT traffic patterns (bursty, best-effort) are introduced onto the same links.
- **TSN as the convergence enabler**: By providing standardized scheduling (802.1Qbv), synchronization (802.1AS), and preemption (802.1Qbu/802.3br), TSN allows time-critical OT traffic to receive guaranteed transmission windows even on switches simultaneously carrying substantial IT traffic volume.
- **Not purely a technical problem**: Successful convergence also requires organizational, security, and operational changes — network segmentation strategy, security policy alignment between OT and IT teams, and change-management processes that respect OT's stricter uptime/safety requirements.
- **Partial convergence is common**: Many real deployments converge at specific network layers (e.g., cell/area zone uplinks, plant-wide backbone) while retaining protocol-specific, non-TSN real-time segments (EtherCAT, PROFINET IRT) at the most demanding machine/cell level, rather than converging the entire network end-to-end.

### Why Convergence Has Historically Been Difficult

Standard Ethernet switching uses **store-and-forward** behavior with **best-effort, first-come-first-served** (or simple priority-queue-based) transmission scheduling. Without additional mechanisms, a large IT frame (e.g., a file transfer or backup job) queued ahead of a time-critical OT frame can delay that OT frame by the full transmission time of the IT frame, and switch queuing behavior under variable IT traffic load introduces unpredictable jitter that industrial control loops cannot tolerate.

```mermaid
flowchart TD
    A["Shared Switch, No TSN"] --> B["IT frame (large, bursty) queued"]
    A --> C["OT frame (time-critical) queued"]
    B --> D["Standard switch: first-in-first-out or simple priority"]
    C --> D
    D --> E["OT frame delayed behind IT frame - unbounded worst case"]
```

This is the fundamental reason industrial automation historically deployed **air-gapped or physically separate** OT networks: without a mechanism to guarantee OT traffic's timing regardless of concurrent IT traffic load, the only reliable way to protect determinism was physical isolation.

### How TSN Enables Convergence

```mermaid
flowchart TD
    A["Shared Switch, With TSN"] --> B["802.1AS: Common time base across all devices"]
    A --> C["802.1Qbv: Scheduled windows reserved for OT traffic"]
    A --> D["802.1Qbu/802.3br: Preemption limits IT frame interference"]
    A --> E["802.1CB: Redundant paths for critical OT streams"]
    B --> F["OT traffic receives guaranteed, bounded-latency delivery"]
    C --> F
    D --> F
    E --> F
    F --> G["IT traffic fills remaining bandwidth in best-effort windows"]
```

The combination of these mechanisms allows the same physical switch to simultaneously guarantee OT traffic's deterministic delivery within scheduled windows while still carrying substantial IT traffic volume in the remaining, unscheduled portions of each cycle — converting what was previously an either/or infrastructure decision into a genuinely shared-infrastructure capability.

### Convergence Architecture Patterns

**1. Full End-to-End Convergence**

OT and IT traffic share the same physical switches from the plant floor device level up through the enterprise network backbone, with TSN mechanisms applied consistently across all hops. This represents the most complete realization of convergence but requires TSN-capable switch hardware throughout the entire path and careful, typically centralized, schedule computation across the full topology.

**2. Zone-Based / Partial Convergence**

Convergence is applied at specific network layers — commonly the **cell/area zone** level (per the Purdue Model's zone concept) or the plant-wide **backbone** — while the most demanding, tightest-cycle-time machine-level segments retain dedicated, protocol-native real-time networks (e.g., an EtherCAT segment within a single machine) that connect to the converged backbone via a controller/gateway.

```mermaid
flowchart TD
    subgraph Enterprise["Enterprise/IT Level"]
        ERP["ERP/MES Systems"]
    end
    subgraph Backbone["Converged Plant Backbone (TSN)"]
        SW1["TSN Switch"]
        SW2["TSN Switch"]
    end
    subgraph Cell1["Machine Cell 1"]
        EC["EtherCAT Master"] --> S1["Servo Drive"]
        EC --> S2["I/O Terminal"]
    end
    subgraph Cell2["Machine Cell 2"]
        PN["PROFINET Controller"] --> S3["I/O Device"]
    end
    ERP <--> SW1
    SW1 <--> SW2
    SW1 <--> EC
    SW2 <--> PN
```

This pattern is common because the most extreme determinism requirements (sub-100-µs cycle times for high-dynamic-response servo control) may still be most practically and cost-effectively met by dedicated, protocol-native fieldbus segments, while convergence value is realized at the layer where OT and IT data genuinely need to interact — supervisory data collection, MES integration, remote diagnostics, and plant-wide monitoring.

### Traffic Classification and Prioritization

A foundational step in any convergence architecture is classifying and prioritizing the different traffic types that will share the infrastructure, typically informed by the kind of traffic-type taxonomy addressed in profile standards such as IEC/IEEE 60802:

| Traffic Class | Example | Typical Treatment |
| --- | --- | --- |
| Time-critical cyclic control | Servo position/velocity commands | Scheduled window (802.1Qbv), highest priority, express queue (802.1Qbu) |
| Safety-relevant | E-stop, safety interlocks | Scheduled window + safety protocol (FSoE/PROFIsafe) layered on top |
| Alarm/event | Fault notifications, diagnostics | Reserved but less strict than cyclic control; may use CBS-style shaping |
| Configuration/engineering | Parameter downloads, firmware updates | Best-effort or lower-priority scheduled window |
| Video/monitoring | Machine vision, security cameras | Streaming-style, potentially CBS-shaped reserved bandwidth |
| Standard IT | Email, file transfer, ERP/MES sync, web | Best-effort, fills remaining unscheduled bandwidth |

### Security Considerations in Converged Networks

Converging OT and IT traffic onto shared infrastructure has significant security implications that must be addressed alongside the technical timing mechanisms:

- **Attack surface expansion**: OT devices, historically protected by physical/network isolation, become reachable from a larger, shared network if segmentation and access control are not carefully maintained even within a converged physical infrastructure.
- **VLAN and logical segmentation**: Even on shared physical switches, VLANs and access control lists are typically used to maintain logical separation between OT and IT traffic domains, preserving security boundaries despite physical convergence.
- **IEC 62443 alignment**: Industrial communication network security practices, including zone and conduit models, remain relevant and are commonly referenced alongside TSN convergence architecture as a complementary security framework rather than being superseded by convergence.
- **Stream authentication and integrity**: Ensuring that scheduled time windows and stream reservations cannot be exploited or disrupted by a compromised device on the shared network is a relevant design consideration, particularly relevant to per-stream filtering and policing mechanisms (802.1Qci) within the TSN toolbox.

[Inference] The specific security architecture appropriate for a given converged network depends heavily on the organization's risk profile, regulatory requirements, and existing security posture; this overview describes general considerations rather than a complete security design methodology.

### Practical Benefits of Convergence

- **Reduced cabling and infrastructure cost**: Eliminating the need for entirely parallel OT and IT cable plants and switch infrastructure reduces both capital and ongoing maintenance costs.
- **Simplified data flow to enterprise systems**: Direct, standardized access to shop-floor data from MES/ERP/analytics systems without requiring dedicated OT-to-IT gateway hardware at every integration point.
- **Unified network management**: A single network management framework (potentially leveraging IT's more mature network monitoring and management tooling) can oversee both OT and IT segments, though this requires OT-aware extensions to typical IT network management practices given OT's different failure-mode tolerances.
- **Support for Industry 4.0 initiatives**: Real-time data availability at the enterprise level, enabled by converged infrastructure, is commonly cited as a foundational enabler for broader digital transformation and analytics initiatives in manufacturing.

### Practical Challenges

- **Mixed hardware generations**: Brownfield deployments with a mix of TSN-capable and legacy, non-TSN switches require careful topology planning, since legacy switches in the path can break the deterministic guarantees TSN otherwise provides.
- **Schedule computation complexity**: As network scale and the number of coexisting critical streams grows, computing valid, conflict-free schedules (particularly under a fully centralized 802.1Qcc configuration model) becomes a more complex engineering task requiring capable network configuration tooling.
- **Organizational alignment**: OT and IT teams historically operate with different change-management cultures (OT favoring infrequent, carefully validated changes given safety/uptime stakes; IT favoring more frequent, agile updates), and converged infrastructure requires these teams to coordinate on shared infrastructure changes in ways that can create organizational friction if not deliberately managed.
- **Protocol-level convergence still maturing**: While the underlying TSN infrastructure enables convergence, individual industrial protocols' TSN profiles (PROFINET over TSN, CC-Link IE TSN, OPC UA FLC) and the overarching IEC/IEEE 60802 industrial profile are still maturing, meaning multi-vendor, multi-protocol convergence at full production scale remains an area of active industry development rather than a fully settled, universally deployed practice. [Inference] The pace of this maturation and current real-world deployment scale should be verified against current vendor and standards-body sources, as this is an actively evolving area.

### Example: Simplified Zone-Based Convergence Plan

```text
Level 0-1 (Field/Cell Devices): Protocol-native real-time fieldbus 
  (e.g., EtherCAT, PROFINET IRT) retained within individual machine cells
  - Rationale: tightest cycle time requirements, mature protocol-specific tooling

Level 2 (Cell/Area Zone): TSN-capable switches begin
  - Aggregates traffic from multiple machine cell controllers
  - Carries cyclic supervisory data + machine-to-machine coordination + 
    local IT services (local HMI, engineering workstation access)
  - 802.1AS + 802.1Qbv applied for cross-cell synchronization needs

Level 3 (Plant/Site Backbone): Full TSN convergence
  - OT supervisory traffic + IT traffic (MES, historian, remote access) 
    share backbone switches
  - VLAN segmentation + 802.1Qci filtering maintain logical OT/IT separation
  - Centralized (802.1Qcc) schedule configuration across backbone

Level 4-5 (Enterprise): Standard IT network
  - Connects to converged backbone via secured gateway/firewall boundary
```

[Inference] This zone-based plan reflects a commonly discussed general pattern (informed by the Purdue Model's layered zone concept) rather than a prescriptive standard; actual convergence architecture for a specific plant depends on its existing infrastructure, risk tolerance, and the specific real-time performance requirements of its machine-level control.

### Conclusion

Converging OT and IT traffic on shared infrastructure replaces the traditional practice of physically or logically separate industrial and enterprise networks with a unified infrastructure made possible by Time-Sensitive Networking's deterministic scheduling, synchronization, and preemption mechanisms, which guarantee time-critical OT traffic's bounded-latency delivery even while sharing switch fabric with best-effort IT traffic. While full end-to-end convergence is technically achievable, many real deployments adopt partial, zone-based convergence patterns that retain dedicated protocol-native real-time segments at the most demanding machine level while converging at the cell/area and plant backbone layers — balancing the infrastructure cost and data-integration benefits of convergence against the organizational, security, and schedule-complexity challenges it introduces.

**Related Topics**

- IEC/IEEE 60802 TSN Profile for Industrial Automation traffic classification
- IEC 62443 industrial network security zone and conduit models
- Purdue Model reference architecture for industrial network layering
- Centralized TSN network configuration and schedule computation at scale
- PROFINET over TSN, CC-Link IE TSN, and OPC UA FLC protocol-level convergence
- VLAN segmentation and per-stream filtering (802.1Qci) for logical OT/IT separation