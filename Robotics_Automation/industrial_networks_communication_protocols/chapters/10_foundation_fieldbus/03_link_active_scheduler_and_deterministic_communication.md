## Link Active Scheduler and Deterministic Communication

### Overview

The Link Active Scheduler (LAS) is the media access controller for a Foundation Fieldbus H1 segment, responsible for guaranteeing that scheduled control-critical data is delivered with precise, repeatable timing while also accommodating unscheduled configuration and diagnostic traffic. This reference examines the LAS's internal operation in depth: how it maintains the Live List, how scheduled and token-based unscheduled communication are interleaved within the Macrocycle, and how LAS redundancy is achieved through Backup LAS failover.

### Why H1 Requires an Explicit Scheduler

Unlike CAN-based networks, which resolve bus contention through bitwise arbitration at the physical layer, Foundation Fieldbus H1's Manchester-encoded signaling provides no native collision-resolution mechanism — if two devices transmitted simultaneously without coordination, the result would be an unrecoverable data collision rather than a deterministic priority resolution. The LAS exists specifically to prevent this by explicitly granting transmission permission to exactly one device at a time, making H1's media access fundamentally a centralized, schedule-driven model rather than a distributed, contention-based one.

```mermaid
flowchart TD
    A["Without LAS:<br/>Multiple devices could transmit simultaneously,<br/>causing unrecoverable Manchester signal collision"] --> B["With LAS:<br/>Exactly one device transmits at any moment,<br/>per explicit LAS-issued permission"]
```

### The Live List

The LAS continuously maintains a **Live List** — the set of device addresses currently recognized as active, responsive participants on the segment. The Live List is built and maintained through a **Probe Node** mechanism:

```mermaid
sequenceDiagram
    participant LAS as Link Active Scheduler
    participant New as New/Unlisted Device
    participant Existing as Existing Devices (on Live List)
    LAS->>New: Probe Node (periodic probe to un-added addresses)
    New-->>LAS: Probe Response (device present and responsive)
    LAS->>LAS: Add device address to Live List
    LAS->>Existing: Pass Token (per normal schedule)
    Note over LAS: LAS periodically re-probes non-live addresses<br/>to detect newly connected devices
```

Should a device on the Live List fail to respond to scheduled communication over a configured interval, the LAS removes it from the Live List, and the host system is typically notified of this change so that operators can be alerted to a potential field device or wiring fault. Conversely, a physically connected device that was previously powered off or disconnected is automatically discovered and added to the Live List via the ongoing Probe Node process, without requiring a manual host-initiated rescan.

### Compel Data: Scheduled Communication

For scheduled, cyclic communication (the publication of Function Block outputs required for control loop execution), the LAS issues a **Compel Data (CD)** message to a specific device at a precisely defined, repeating point in the Macrocycle:

```mermaid
sequenceDiagram
    participant LAS as Link Active Scheduler
    participant Pub as Publishing Device
    participant Sub1 as Subscriber 1
    participant Sub2 as Subscriber 2
    LAS->>Pub: Compel Data (at scheduled Macrocycle offset)
    Pub->>Pub: Retrieve current Function Block output value
    Pub-->>Sub1: Multicast Publish (single transmission)
    Pub-->>Sub2: (same transmission received by all subscribers)
    Note over LAS,Sub2: LAS advances internal schedule to next Compel Data event
```

Because the publishing device transmits once and all subscribing devices receive that same transmission directly (a multicast-style delivery), this scheduled mechanism achieves the same network-efficiency benefit as the producer-consumer patterns seen in CIP-based networks and CANopen's PDO mechanism — a single transmission serves any number of consumers without additional bus load per subscriber, even though H1 achieves this delivery via LAS-scheduled timing rather than native bus broadcast-and-filter semantics.

### Token Passing: Unscheduled Communication

Between scheduled Compel Data events, the LAS grants **Data Link (Pass Token / PT)** messages to devices in sequence, permitting temporary access for unscheduled, non-time-critical communication:

| Unscheduled Communication Use | Description |
| --- | --- |
| Alarm and event reporting | A device reports an abnormal condition requiring operator attention |
| Trend data retrieval | A host retrieves historized data samples from a device's internal trend buffers |
| Configuration and parameter access | Reading or writing device/Function Block parameters not part of the cyclic scheduled data |
| Device commissioning | Address assignment, tag configuration for newly joining devices |

```mermaid
sequenceDiagram
    participant LAS as Link Active Scheduler
    participant D1 as Device 1
    participant D2 as Device 2
    Note over LAS: Between scheduled Compel Data events
    LAS->>D1: Pass Token
    D1->>D1: Sends unscheduled message if any pending<br/>(e.g., alarm report) within token hold time
    D1-->>LAS: Releases token back (or lets it time out)
    LAS->>D2: Pass Token
    D2->>D2: Similarly uses or declines the token
```

A device holding the token may transmit only for a bounded, configured duration before the LAS reclaims control and moves to the next scheduled event or token recipient, ensuring unscheduled traffic cannot indefinitely delay upcoming scheduled Compel Data transmissions.

### The Macrocycle Structure in Detail

The Macrocycle is the LAS's complete repeating schedule template, interleaving every segment's required scheduled Compel Data events with allocated windows for token-based unscheduled communication:

```mermaid
flowchart LR
    A["Macrocycle Start"] --> B["Scheduled CD: AI Block (Device 1)"]
    B --> C["Scheduled CD: PID Block (Device 2)"]
    C --> D["Unscheduled Window:<br/>Token passed for alarm/config traffic"]
    D --> E["Scheduled CD: AO Status (Device 2)"]
    E --> F["Unscheduled Window:<br/>Token passed for trend retrieval"]
    F --> G["Macrocycle repeats"]
```

The LAS's schedule configuration (which devices/blocks are compelled at which offsets, and how much time is reserved for unscheduled windows) is established during segment commissioning using host engineering tools, based on the control strategy's Function Block interconnections and required update rates. [Inference: specific scheduling algorithms and optimization approaches for allocating unscheduled time windows within a Macrocycle are host/engineering-tool-vendor-specific implementation details, governed by the Foundation Fieldbus specification's scheduling rules but not fully prescribed by it.]

### Determinism Guarantee and Its Scope

The LAS's scheduling mechanism guarantees that scheduled Compel Data events occur at precisely repeatable times within each Macrocycle, giving control loop data delivery a bounded, predictable latency — the core determinism property control-in-the-field depends on. This guarantee applies specifically to scheduled communication; unscheduled token-based communication is, by design, best-effort within its allocated windows and does not carry the same hard timing guarantee, since its purpose (alarms, configuration, diagnostics) generally tolerates more timing variability than closed-loop control data.

| Communication Category | Timing Guarantee |
| --- | --- |
| Scheduled (Compel Data) | Deterministic, repeatable timing per Macrocycle — this is the guarantee control loops depend on |
| Unscheduled (Token-based) | Best-effort within allocated windows; not guaranteed to occur at a fixed time, though bounded in maximum delay by the Macrocycle's structure |

### Backup Link Active Scheduler

To prevent the LAS itself from being a single point of failure for the entire segment's scheduled communication, any device capable of LAS operation can be configured as a **Backup Link Active Scheduler**, passively monitoring the active LAS's Compel Data and token-passing activity:

```mermaid
sequenceDiagram
    participant Primary as Primary LAS
    participant Backup as Backup LAS
    participant Devices as Segment Devices
    Primary->>Devices: Normal scheduled/unscheduled operation
    Backup->>Backup: Passively monitors Primary's activity,<br/>maintains synchronized copy of schedule and Live List
    Note over Primary: Primary LAS fails (device fault, power loss)
    Backup->>Backup: Detects absence of expected LAS activity<br/>within a configured timeout
    Backup->>Devices: Backup LAS assumes active role,<br/>resumes scheduled Compel Data using synchronized schedule
```

Because the Backup LAS maintains a continuously synchronized copy of both the Live List and the communication schedule while passively observing the Primary's activity, failover can occur without requiring the schedule to be reconstructed from scratch, minimizing the disruption to scheduled control loop communication during the transition. [Inference: specific failover detection timeout values and the resulting worst-case gap in scheduled communication during failover are configurable parameters that depend on the specific host/device vendor's Foundation Fieldbus stack implementation, and should be verified against vendor documentation for a given segment's redundancy configuration.]

### Comparison with Other Scheduled-Access Mechanisms

| Property | Foundation Fieldbus LAS | ControlNet CTDMA (Moderator) | WirelessHART (Network Manager) |
| --- | --- | --- | --- |
| Central coordinator role | Link Active Scheduler | Moderator | Network Manager |
| Redundancy mechanism | Backup LAS (passive monitoring, synchronized state) | Backup-capable Moderator nodes | Typically redundant Network Manager/Gateway configurations |
| Scheduled traffic mechanism | Compel Data at precise Macrocycle offsets | Pre-allocated time slots within the Network Update Time | TDMA slots within Superframes |
| Unscheduled traffic mechanism | Token passing during allocated windows | Unscheduled portion of the Network Update Time | Shared/management links within the schedule |

This structural similarity across three independently developed industrial networking technologies — a designated coordinator device managing a repeating scheduled/unscheduled cycle, with a backup-capable redundancy mechanism — reflects a convergent architectural solution to the same underlying problem: guaranteeing deterministic timing for control-critical data while still accommodating necessary but less time-critical communication on the same shared medium.

**Key Points**

- The LAS exists because H1's physical layer has no native collision-resolution mechanism, making explicit, centralized scheduling mandatory rather than optional.
- Compel Data provides the deterministic timing guarantee control-in-the-field depends on; token-passed unscheduled communication is intentionally best-effort by comparison.
- The Live List, maintained via ongoing Probe Node activity, allows devices to join or be detected as failed without requiring manual host intervention for basic presence detection.
- Backup LAS failover relies on continuous passive synchronization of schedule and Live List state, minimizing disruption when the Primary LAS fails.

### Related Topics

- Foundation Fieldbus H1 Architecture
- Function Blocks and Distributed Control Concepts
- Foundation Fieldbus HSE (High Speed Ethernet) Architecture
- ControlNet Architecture and Deterministic Scheduling
- WirelessHART Security and TDMA Scheduling
- Comparison of HART, Foundation Fieldbus, and Profibus PA