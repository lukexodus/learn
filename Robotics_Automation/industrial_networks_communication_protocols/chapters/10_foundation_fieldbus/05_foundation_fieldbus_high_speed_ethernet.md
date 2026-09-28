## Foundation Fieldbus High Speed Ethernet

### Overview

Foundation Fieldbus High Speed Ethernet (HSE) is the backbone-level network within the Foundation Fieldbus architecture, operating over standard Ethernet (100 Mbit/s or faster) to interconnect multiple H1 segments, host systems, and Linking Devices into a plant-wide control network. Where H1 handles device-level, control-in-the-field communication at 31.25 kbit/s, HSE provides the higher-bandwidth aggregation layer that ties together potentially many H1 segments and presents their combined data to host systems, historians, and asset management applications over conventional networking infrastructure.

### HSE's Position in the Foundation Fieldbus Architecture

```mermaid
flowchart TD
    A["Host System / DCS / Asset Management"] --> B["HSE Backbone<br/>(100 Mbit/s+ standard Ethernet)"]
    B --> C["Linking Device 1"]
    B --> D["Linking Device 2"]
    B --> E["HSE Field Device<br/>(native HSE, no H1 segment)"]
    C --> F["H1 Segment 1<br/>31.25 kbit/s"]
    D --> G["H1 Segment 2<br/>31.25 kbit/s"]
    F --> H["Field Devices<br/>(AI, PID, AO blocks)"]
    G --> I["Field Devices<br/>(AI, PID, AO blocks)"]
```

This layered structure — slow, deterministic H1 at the device level; fast, Ethernet-based HSE at the backbone level — allows a plant to scale control-in-the-field architecture across many segments and a large device population without requiring every device to individually support Ethernet-speed communication, since H1's lower bandwidth and simpler physical layer remain well-suited to the device-level environment (intrinsic safety zones, bus-powered instruments, twisted-pair wiring runs) where HSE's Ethernet requirements would be impractical.

### The Linking Device

A **Linking Device** is the component bridging an H1 segment to the HSE backbone, performing several distinct functions:

| Linking Device Function | Description |
| --- | --- |
| Protocol translation | Converts between H1's scheduled/token-based data link protocol and HSE's Ethernet-based transport |
| H1 segment LAS hosting | Frequently, though not universally, the Linking Device itself hosts the Link Active Scheduler function for its attached H1 segment(s) |
| Data buffering/publishing | Republishes H1 segment data (Function Block outputs) onto the HSE backbone using HSE's own Publisher/Subscriber mechanism |
| Multiple segment support | A single Linking Device may bridge more than one H1 segment onto the same HSE backbone connection |

```mermaid
sequenceDiagram
    participant H1Dev as H1 Field Device
    participant LD as Linking Device
    participant HSE as HSE Backbone
    participant Host as Host System
    H1Dev->>LD: Scheduled publish (H1 Compel Data mechanism)
    LD->>LD: Receive H1 data, translate to HSE format
    LD-->>HSE: Publish on HSE (Ethernet Publisher/Subscriber)
    HSE-->>Host: Host subscribes, receives republished data
```

### HSE Publisher/Subscriber Mechanism

HSE implements its own Publisher/Subscriber data exchange model over standard IP networking, conceptually consistent with H1's Publisher/Subscriber approach but adapted to Ethernet's native multicast capabilities rather than H1's LAS-scheduled Compel Data mechanism:

| Property | H1 Publisher/Subscriber | HSE Publisher/Subscriber |
| --- | --- | --- |
| Underlying mechanism | LAS-scheduled Compel Data at precise time offsets | UDP/IP multicast over standard Ethernet |
| Timing control | Centralized (LAS-managed schedule) | Distributed (devices publish per configured rate, using Ethernet's inherent higher bandwidth to accommodate less rigid scheduling) |
| Typical consumers | Other H1 devices on the same segment | Host systems, other Linking Devices, HSE-native field devices |

Because HSE's underlying Ethernet infrastructure provides substantially more bandwidth than H1's 31.25 kbit/s, HSE's Publisher/Subscriber implementation does not require the same degree of tightly centralized, microsecond-precision scheduling that H1's LAS provides — Ethernet's higher throughput accommodates less rigidly scheduled data exchange while still meeting the timing needs of backbone-level data aggregation and host communication. [Inference: specific HSE timing/determinism guarantees, and whether time-sensitive HSE traffic uses any additional scheduling mechanism beyond standard Ethernet/IP multicast, depend on the current Fieldbus Foundation HSE specification revision and should be verified directly for precise technical claims.]

### HSE Redundancy

Because HSE typically serves as the aggregation point for multiple H1 segments' worth of process data reaching the host system, HSE networks commonly incorporate redundancy at multiple levels:

| Redundancy Level | Mechanism |
| --- | --- |
| Physical media redundancy | Dual, independent Ethernet cable paths, with automatic failover between them |
| Linking Device redundancy | Redundant Linking Devices for a given H1 segment, ensuring the segment remains bridged to HSE even if one Linking Device fails |
| Host connection redundancy | Redundant host system connections to the HSE backbone, avoiding a single host network interface as a point of failure |

[Inference: specific redundancy protocols and failover mechanisms used at the HSE Ethernet layer are generally standard Ethernet/IP networking redundancy techniques (such as redundant switches, RSTP, or vendor-specific media redundancy protocols) rather than a Foundation-Fieldbus-specific redundancy scheme, and exact implementation should be verified against the specific HSE equipment vendor's documentation.]

### HSE-Native Field Devices

While HSE's most common role is aggregating H1 segment traffic, the HSE specification also supports **HSE-native field devices** — instruments or I/O modules that communicate directly over HSE/Ethernet without any underlying H1 segment, functioning conceptually similar to HART-IP-native field devices in the HART ecosystem, or Ethernet-based CIP devices in the ODVA family. [Inference: the practical prevalence of purely HSE-native field devices, as opposed to the more common Linking-Device-bridged H1 deployment pattern, is deployment- and vendor-specific and not something verifiable as a general industry-wide statistic from protocol specification documents alone.]

### Function Block Execution on HSE

HSE, like H1, supports Function Block-based control, meaning control strategies can, in principle, span both H1 segments and the HSE backbone — for example, a PID block could execute on an HSE-resident controller consuming an AI block's output published from an H1 segment via a Linking Device, and returning a control output back down to an H1-resident AO block:

```mermaid
flowchart LR
    A["AI Block<br/>(H1 Field Device)"] -->|"Via Linking Device"| B["HSE Backbone"]
    B --> C["PID Block<br/>(HSE-resident Controller)"]
    C -->|"Via Linking Device"| D["AO Block<br/>(H1 Field Device)"]
```

This capability extends control-in-the-field's flexibility beyond a single H1 segment's boundary, allowing control strategies to incorporate data or computation from HSE-level resources (including cross-segment data) while still leveraging H1's device-level Function Block execution where appropriate — though such cross-backbone control loops introduce additional latency and dependency on HSE/Linking Device availability compared to a control loop fully contained within a single H1 segment.

### System Management and Time Synchronization on HSE

HSE devices, like H1 devices, implement a System Management function, but HSE's version additionally coordinates time synchronization across the broader HSE network (important for consistent time-stamping of published data and coordinated scheduling of any HSE-level Function Block execution), and manages device/Linking Device discovery across the Ethernet backbone rather than within a single physical segment's Live List.

### Comparison Summary: H1 versus HSE

| Property | H1 | HSE |
| --- | --- | --- |
| Bit rate | 31.25 kbit/s | 100 Mbit/s+ (standard Ethernet) |
| Media access | LAS-scheduled Compel Data + token passing | UDP/IP multicast Publisher/Subscriber over Ethernet |
| Typical role | Device-level, control-in-the-field execution | Backbone aggregation, host connectivity, cross-segment integration |
| Redundancy | Backup LAS | Redundant media, Linking Devices, host connections |
| Device power | Commonly bus-powered | Typically separately powered (standard Ethernet infrastructure) |

**Key Points**

- HSE serves as the Ethernet-based backbone tying together multiple H1 segments, using Linking Devices to bridge H1's scheduled/token-based protocol onto standard Ethernet.
- HSE's Publisher/Subscriber mechanism uses UDP/IP multicast rather than H1's LAS-scheduled Compel Data, leveraging Ethernet's higher bandwidth rather than requiring the same degree of centralized micro-scheduling.
- Redundancy at the physical media, Linking Device, and host connection levels is a common HSE architectural feature, reflecting its role as a critical aggregation point for potentially many H1 segments' data.
- Control strategies can, in principle, span H1 and HSE, though cross-backbone loops introduce latency and availability dependencies not present in a control loop contained entirely within one H1 segment.

### Related Topics

- Foundation Fieldbus H1 Architecture
- Function Blocks and Distributed Control Concepts
- Link Active Scheduler and Deterministic Communication
- Device Description and Capability Files
- EtherNet/IP and CIP over Standard Ethernet
- HART-IP and Ethernet Integration