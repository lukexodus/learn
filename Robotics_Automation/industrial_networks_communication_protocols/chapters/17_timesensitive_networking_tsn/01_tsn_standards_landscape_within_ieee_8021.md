## TSN Standards Landscape within IEEE 802.1


### Overview

Time-Sensitive Networking (TSN) is a collection of IEEE 802.1 sub-standards that extend standard Ethernet switching with deterministic timing, bounded latency, and reliability mechanisms, enabling real-time and non-real-time traffic to coexist on the same converged network infrastructure. Rather than being a single monolithic specification, TSN is a **toolbox** of individually standardized amendments, each addressing a specific aspect of deterministic networking: time synchronization, scheduled traffic, frame preemption, redundancy, and stream reservation. Industrial automation protocols (PROFINET over TSN, CC-Link IE TSN, and emerging EtherCAT/OPC UA TSN profiles) selectively adopt subsets of these standards to achieve convergence between OT (operational technology) real-time traffic and standard IT Ethernet traffic on shared switches.

### Key Points

- **TSN is a working group and standards family**, not a single protocol — originally the "Audio Video Bridging" (AVB) Task Group, renamed to TSN Task Group in 2012 as scope expanded beyond audio/video to general industrial and automotive use cases.
- **Standard, unmodified Ethernet frames**: TSN operates at Layer 2, adding scheduling, filtering, and synchronization behavior to standard switches rather than replacing the Ethernet frame format itself.
- **Modular adoption**: Implementers select the specific TSN standards relevant to their application (e.g., time sync only, or time sync plus scheduled traffic plus redundancy) rather than being required to implement the entire TSN portfolio.
- **Convergence goal**: TSN's core industrial value proposition is enabling deterministic OT traffic and standard IT/TCP-IP traffic to share the same physical switches and cabling, reducing the need for separate, parallel network infrastructures.

### TSN Standards Map

```mermaid
flowchart TD
    A["IEEE 802.1 TSN Standards Family"] --> B["Time Synchronization"]
    A --> C["Scheduling & Traffic Shaping"]
    A --> D["Frame Preemption"]
    A --> E["Reliability & Redundancy"]
    A --> F["Stream Reservation & Configuration"]
    B --> B1["802.1AS / 802.1AS-Rev - generalized PTP"]
    C --> C1["802.1Qbv - Time-Aware Shaper (scheduled traffic)"]
    C --> C2["802.1Qav - Credit-Based Shaper"]
    C --> C3["802.1Qcr - Asynchronous Traffic Shaping"]
    D --> D1["802.1Qbu - Frame Preemption (MAC layer)"]
    D --> D2["802.3br - Interspersing Express Traffic (PHY layer)"]
    E --> E1["802.1CB - Frame Replication and Elimination (FRER)"]
    F --> F1["802.1Qcc - Stream Reservation Protocol enhancements"]
    F --> F2["802.1Qci - Per-Stream Filtering and Policing"]
```

### Core Standards Detail

**IEEE 802.1AS (Timing and Synchronization)**

A profile of the Precision Time Protocol (IEEE 1588) tailored for bridged local area networks, providing a common time reference across all TSN-capable devices on the network. Sub-microsecond synchronization accuracy is the typical design target, forming the timing foundation that scheduled-traffic mechanisms depend on — without a shared time base, time-slot scheduling (802.1Qbv) cannot function correctly across multiple switches. 802.1AS-Rev is the updated revision addressing redundancy and additional use cases beyond the original AVB-focused scope.

**IEEE 802.1Qbv (Time-Aware Shaper / Scheduled Traffic)**

Defines a gate-based mechanism at each switch egress port: traffic queues are associated with **gate control lists** that open and close at scheduled times within a repeating cycle, reserving guaranteed transmission windows for time-critical traffic and blocking lower-priority traffic during those windows. This is the mechanism most directly analogous in purpose to industrial protocols' own cyclic scheduling (e.g., PROFINET IRT's time-scheduled switching), and is frequently the core standard industrial TSN profiles build upon.

```mermaid
flowchart LR
    A["Cycle Start"] --> B["Gate Open: Scheduled/Critical Traffic Window"]
    B --> C["Gate Closed: Critical Traffic Blocked"]
    C --> D["Gate Open: Best-Effort/IT Traffic Window"]
    D --> A
```

**IEEE 802.1Qbu (Frame Preemption) and IEEE 802.3br (Interspersing Express Traffic)**

These paired standards (802.1Qbu at the MAC layer, 802.3br at the physical layer) allow a high-priority "express" frame to interrupt the transmission of a lower-priority "preemptable" frame already in progress, reducing the worst-case latency that a time-critical frame might otherwise wait behind a large, already-transmitting standard Ethernet frame. This addresses a specific latency source: without preemption, a scheduled gate opening can still be delayed by an in-flight large frame that started just before the gate was due to open.

**IEEE 802.1CB (Frame Replication and Elimination for Reliability, FRER)**

Provides seamless redundancy by duplicating critical frames across multiple disjoint network paths and eliminating duplicates at the receiving end, allowing zero-recovery-time failover if one path fails — relevant for safety-critical or high-availability industrial applications where even brief communication loss during redundancy failover is unacceptable.

**IEEE 802.1Qcc (Stream Reservation Protocol Enhancements)**

Extends the original Stream Reservation Protocol (SRP, from the AVB era) with enhanced configuration models, including centralized network configuration options where a central controller computes and distributes the gate control schedules and stream reservations across all switches, rather than relying purely on distributed peer-to-peer negotiation.

**IEEE 802.1Qci (Per-Stream Filtering and Policing)**

Provides ingress filtering and policing per traffic stream, helping protect scheduled time slots from being disrupted by malfunctioning or misbehaving devices that might otherwise flood traffic outside their allocated window — a robustness/fault-containment mechanism relevant to safety and reliability in industrial deployments.

### Configuration Models

TSN networks can be configured using different models depending on scale and centralization preference, as defined primarily under the 802.1Qcc umbrella:

| Model | Description | Typical Use Case |
| --- | --- | --- |
| Fully Distributed | Each device negotiates its own reservations via SRP-based signaling | Smaller, dynamic networks (AVB heritage) |
| Centralized Network / Distributed User | A central Network Configuration entity computes schedules; end devices still signal their own stream requirements | Medium-scale industrial networks |
| Fully Centralized | A central controller has full network topology knowledge and computes all schedules and configurations | Large, statically-configured industrial networks (common in factory automation) |

[Inference] The fully centralized model is commonly favored in industrial automation deployments because factory network topologies are typically well-known and relatively static at commissioning time, making centralized offline schedule computation practical; this reflects common industry practice rather than a strict requirement of the standard.

### Relationship to Industrial Protocols

TSN standards are **infrastructure-level** building blocks; industrial automation protocols define **profiles** that select and configure specific TSN standards for their application:

- **PROFINET over TSN**: Uses 802.1AS for synchronization and 802.1Qbv-style scheduling concepts (via PROFINET's own scheduling profile) to carry PROFINET IRT-equivalent determinism over standard TSN-capable switches, aiming to converge PROFINET real-time traffic with standard IT traffic on shared infrastructure.
- **CC-Link IE TSN**: Layers CC-Link IE's cyclic/transient communication model over TSN-standardized time synchronization and scheduled traffic mechanisms.
- **OPC UA TSN / OPC UA FLC (Field Level Communication)**: An initiative to define OPC UA's own real-time publisher-subscriber communication running directly over TSN infrastructure, positioned as a potential longer-term convergence layer across multiple vendor ecosystems. [Inference] As an evolving initiative, its practical maturity and multi-vendor interoperability status should be verified against current OPC Foundation Field Level Communication documentation rather than assumed to be fully mature.

```mermaid
flowchart TD
    subgraph Infra["IEEE 802.1 TSN Infrastructure Layer"]
        T1["802.1AS - Sync"]
        T2["802.1Qbv - Scheduling"]
        T3["802.1CB - Redundancy"]
        T4["802.1Qcc - Configuration"]
    end
    subgraph Profiles["Industrial Protocol TSN Profiles"]
        P1["PROFINET over TSN"]
        P2["CC-Link IE TSN"]
        P3["OPC UA FLC"]
    end
    Infra --> P1
    Infra --> P2
    Infra --> P3
```

### Example: Simplified Gate Control List (802.1Qbv) Configuration

```text
Cycle Time: 1000 µs
Gate Control List (per egress port):
  [0 - 200 µs]:   Gate State = {Queue0: OPEN, Queue1-7: CLOSED}   
                  (Time-critical scheduled traffic window)
  [200 - 250 µs]: Gate State = {All Queues: CLOSED}                
                  (Guard band, absorbing worst-case frame-in-flight delay)
  [250 - 1000 µs]:Gate State = {Queue0: CLOSED, Queue1-7: OPEN}   
                  (Best-effort / standard IT traffic window)
```

[Inference] This gate control list is a simplified illustrative example of the general 802.1Qbv mechanism; actual gate control list values in a real deployment are computed by network configuration tooling based on the specific traffic streams, switch hop count, and worst-case frame sizes involved, and must be validated for the target hardware.

### Conclusion

The IEEE 802.1 TSN standards landscape comprises a modular toolbox of amendments — time synchronization (802.1AS), scheduled traffic shaping (802.1Qbv), frame preemption (802.1Qbu/802.3br), redundancy (802.1CB), and stream configuration (802.1Qcc/802.1Qci) — that together enable deterministic, low-jitter communication to coexist with standard Ethernet/IP traffic on shared switch infrastructure. Industrial automation protocols build TSN profiles by selecting the relevant subset of these standards, positioning TSN as the underlying convergence layer for next-generation OT/IT network architectures rather than a replacement for existing fieldbus-specific protocols.

**Related Topics**

- IEEE 1588 Precision Time Protocol (PTP) fundamentals
- PROFINET over TSN architecture and configuration
- CC-Link IE TSN implementation details
- OPC UA Field Level Communication (FLC) initiative
- Centralized vs. distributed TSN network configuration models
- Frame Replication and Elimination for Reliability (802.1CB) in safety-critical networks