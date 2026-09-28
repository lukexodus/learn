## ControlNet Architecture and Deterministic Scheduling

### Overview

ControlNet is an industrial network protocol within the ODVA family, designed specifically to guarantee deterministic, repeatable data delivery timing for time-critical control applications such as coordinated motion control and closed-loop process control. Unlike DeviceNet, which relies on CAN's bitwise arbitration to resolve bus contention statistically (lower identifiers always win, but timing is not pre-scheduled), ControlNet abandons arbitration-based contention entirely in favor of a fixed, pre-allocated time-slot access scheme, trading DeviceNet's simplicity and low node cost for hard-guaranteed message delivery timing independent of network loading.

### Position Within the ODVA / CIP Family

```mermaid
flowchart TD
    A["Common Industrial Protocol (CIP)<br/>Object-Oriented Application Layer"] --> B["DeviceNet<br/>CIP over CAN (arbitration-based)"]
    A --> C["ControlNet<br/>CIP over Concurrent Time Domain Multiple Access"]
    A --> D["EtherNet/IP<br/>CIP over standard Ethernet"]
```

ControlNet shares CIP's object-oriented device model (Class ID/Instance ID/Attribute ID addressing, Identity Objects, Connection Objects) with DeviceNet and EtherNet/IP, but its data link and media access control layers are entirely distinct from CAN — this is the key architectural divergence from DeviceNet within the same protocol family.

### Concurrent Time Domain Multiple Access (CTDMA)

ControlNet's core innovation is **CTDMA**, a media access scheme in which network time is divided into a repeating, fixed-length interval called the **Network Update Time (NUT)**, itself subdivided into scheduled time slots that nodes are pre-assigned to transmit within.

```mermaid
flowchart LR
    A["NUT begins"] --> B["Scheduled Time Slots<br/>(pre-assigned per node, deterministic data)"]
    B --> C["Unscheduled Time Slots<br/>(contention-based, best-effort data)"]
    C --> D["Guard Band / Network Maintenance"]
    D --> E["NUT ends / repeats"]
```

| NUT Segment | Purpose |
| --- | --- |
| Scheduled | Reserved time slots for time-critical, periodic data with guaranteed delivery within the NUT |
| Unscheduled | Best-effort time for non-time-critical or sporadic messages (e.g., configuration, diagnostics) |
| Guard Band / Maintenance | Reserved interval for network administration, including the Moderator function described below |

Because every scheduled node's transmission window is fixed in advance and known network-wide, a scheduled message's worst-case delivery latency is bounded and computable directly from the NUT configuration — a determinism guarantee that CAN-based arbitration alone cannot provide, since arbitration only guarantees relative priority ordering, not an absolute worst-case delay bound under arbitrary bus loading. [Inference: the exact latency bound for a given ControlNet configuration depends on the number of scheduled nodes, their assigned slot sizes, and the configured NUT length, and requires configuration-specific calculation using ControlNet's network scheduling tools.]

### Redundant Media and Physical Layer

ControlNet is specified to run over RG-6 coaxial cable (historically) or fiber optic media, and explicitly supports **dual redundant physical media** — two independent cable paths carrying identical traffic simultaneously, with receiving nodes selecting the first valid signal received on either path. This redundancy is a physical-layer capability not present in DeviceNet's single-trunk CAN wiring model, reflecting ControlNet's design emphasis on high availability for critical control applications.

| Physical Layer Aspect | ControlNet Characteristic |
| --- | --- |
| Media | RG-6 coaxial (legacy) or fiber optic |
| Redundancy | Optional dual, fully redundant cable paths |
| Node connection | Tap-based connection to a trunk cable via passive taps |
| Maximum nodes per segment | 99 (limited by repeater configuration) |
| Segment extension | Repeaters extend a segment; bridges/routers connect multiple ControlNet networks or link to other CIP networks |

[Inference: exact maximum cable-run distances vary substantially with repeater count, tap count, and coax vs. fiber media selection per the ControlNet physical layer specification; figures are configuration-dependent rather than a single fixed number.]

### The Moderator Function

Because CTDMA requires a shared, network-wide time reference and coordinated schedule, one node on the network is designated the **Moderator** (sometimes multiple nodes hold backup Moderator capability for redundancy), responsible for:

- Maintaining and broadcasting the network-wide time reference that all nodes synchronize their NUT boundaries against
- Distributing the active transmission schedule (which node transmits in which scheduled slot)
- Coordinating recovery if the active Moderator fails, via a deterministic failover process to a backup-capable node

```mermaid
sequenceDiagram
    participant Mod as Moderator Node
    participant N1 as Scheduled Node 1
    participant N2 as Scheduled Node 2
    Mod->>N1: NUT sync + schedule (Node 1 slot start)
    N1->>Mod: Scheduled data transmission (within assigned slot)
    Mod->>N2: (same NUT cycle, Node 2 slot start)
    N2->>Mod: Scheduled data transmission (within assigned slot)
    Note over Mod,N2: Cycle repeats every NUT; unscheduled slots follow after all scheduled slots complete
```

### Scheduled vs. Unscheduled Connections

ControlNet Connection Objects (shared conceptually with DeviceNet's connection model via CIP) are configured as either:

| Connection Category | Timing Guarantee | Typical Use |
| --- | --- | --- |
| Scheduled | Delivered within a guaranteed, pre-allocated slot every NUT | Closed-loop control data, coordinated motion, safety-relevant I/O |
| Unscheduled | Best-effort, transmitted during the unscheduled portion of the NUT when bandwidth is available | Configuration, program uploads/downloads, diagnostic messages, HMI data |

This scheduled/unscheduled split is architecturally analogous in intent to DeviceNet's Group 1 (I/O) vs. Group 2/3 (explicit messaging) identifier prioritization — both mechanisms exist to ensure time-critical data is never starved by less urgent traffic — but ControlNet achieves the guarantee through pre-allocated time slots rather than CAN's statistical priority arbitration.

### Network Configuration and Scheduling Tools

Because ControlNet's determinism depends entirely on correct schedule configuration, deploying a ControlNet network requires offline configuration using a network scheduling tool (historically Rockwell's RSNetWorx for ControlNet) that calculates slot allocation, validates that all scheduled connections fit within the configured NUT, and downloads the resulting schedule to the Moderator-capable node(s) before the network goes operational. [Inference: specific current tooling and configuration workflow details should be verified against Rockwell Automation's current ControlNet documentation, as tooling has evolved since ControlNet's original introduction.]

### Comparison with DeviceNet's Access Method

| Property | DeviceNet (CAN-based) | ControlNet (CTDMA-based) |
| --- | --- | --- |
| Media access method | Bitwise arbitration (contention-based, priority by identifier) | Pre-scheduled time slots (contention-free for scheduled data) |
| Determinism guarantee | Relative priority ordering; worst-case latency depends on total bus load | Absolute, calculable worst-case latency for scheduled connections |
| Physical redundancy | Not inherent to base DeviceNet wiring spec | Native dual-media redundancy supported |
| Configuration complexity | Lower (MAC ID assignment, connection setup) | Higher (requires offline schedule calculation and Moderator management) |
| Typical application fit | Simple discrete I/O, sensor/actuator networks | Coordinated motion control, redundant/high-availability control loops |

**Key Points**

- ControlNet's CTDMA scheme replaces CAN's bitwise arbitration entirely; the two protocols share CIP's application layer but diverge completely at the media access layer.
- The Network Update Time (NUT) is the fundamental scheduling unit; all scheduled connections are guaranteed delivery once per NUT.
- The Moderator function provides the network-wide time reference CTDMA requires, with backup-capable nodes supporting failover.
- Dual redundant media is a native ControlNet physical-layer capability, reflecting its design focus on high-availability control applications.

### Related Topics

- DeviceNet Architecture and CAN-Based Foundation
- DeviceNet Connection Types and I/O Messaging
- Common Industrial Protocol (CIP) Object Model in Depth
- EtherNet/IP and CIP over Standard Ethernet
- CAN Frame Formats and Bitwise Arbitration
- Time-Sensitive Networking (TSN) and Deterministic Ethernet Scheduling