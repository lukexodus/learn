## CANopen Application Layer and Object Dictionary


### Overview

CANopen is a higher-layer protocol built on top of the CAN data link layer (standardized as CiA 301 by CAN in Automation) that defines a device- and application-level communication profile. Where raw CAN only specifies frame formats and bitwise arbitration, CANopen adds a standardized way to represent device data, exchange it in real time, configure devices remotely, and manage network-wide states. Its central organizing structure is the Object Dictionary, a standardized addressable memory map present in every CANopen device that exposes configuration parameters, process data, and diagnostic information through a uniform indexing scheme.

### CANopen Protocol Stack Position

```mermaid
flowchart TD
    A["Application Layer - CiA 301/401/402 Device Profiles"] --> B["CANopen Communication Objects - PDO, SDO, NMT, SYNC, EMCY, Heartbeat"]
    B --> C["Object Dictionary - Indexed Parameter Map"]
    C --> D["CAN Data Link Layer - Frame Formats, Arbitration, Error Handling"]
    D --> E["CAN Physical Layer - ISO 11898-2 Transceivers"]
```

CANopen occupies the application layer, using the 11-bit Standard CAN identifier space to encode both a Function Code and a Node-ID, giving each communication object a priority-ordered identifier consistent with standard CAN bitwise arbitration.

### Object Dictionary Structure

The Object Dictionary (OD) is a table of entries addressed by a 16-bit index (0x0000–0xFFFF) and, for compound entries, an 8-bit sub-index. Each index range is reserved for a specific category of data:

| Index Range | Category | Purpose |
| --- | --- | --- |
| 0x0000 | Not used | Reserved |
| 0x0001–0x025F | Data Types | Standard and complex data type definitions |
| 0x0260–0x0FFF | Reserved | Reserved for future use |
| 0x1000–0x1FFF | Communication Profile Area | Device identity, PDO/SDO configuration, heartbeat/SYNC parameters (defined by CiA 301) |
| 0x2000–0x5FFF | Manufacturer-Specific Area | Vendor-defined parameters unique to a given device |
| 0x6000–0x9FFF | Standardized Device Profile Area | Device-class-specific parameters (e.g., CiA 402 drive parameters, CiA 401 I/O parameters) |
| 0xA000–0xFFFF | Reserved | Reserved for future profile families |

### Object Dictionary Entry Anatomy

Each OD entry is described by a fixed set of attributes:

- **Index** — the 16-bit primary address.
- **Sub-index** — an 8-bit secondary address used when an index contains an array or a structured record (sub-index 0 typically holds the number of valid sub-entries for arrays).
- **Object Code** — indicates whether the entry is a VAR (single value), ARRAY (indexed list of same-typed values), or RECORD (structure of mixed-typed fields).
- **Data Type** — the standardized type (e.g., UNSIGNED8, INTEGER16, VISIBLE_STRING) referenced from the Data Types index range.
- **Access Type** — read-only (ro), write-only (wo), read-write (rw), or constant (const).
- **PDO Mapping Flag** — whether the entry may be mapped into a Process Data Object for cyclic transmission.

**Example entry** — Index `0x1017`, the Producer Heartbeat Time:

| Attribute | Value |
| --- | --- |
| Index | 0x1017 |
| Sub-index | 0x00 |
| Object Code | VAR |
| Data Type | UNSIGNED16 |
| Access Type | rw |
| Description | Heartbeat interval in milliseconds; 0 disables heartbeat production |

### Communication Object Types

CANopen defines several categories of communication objects, each using a distinct identifier scheme derived from a Function Code and Node-ID:

| Object | Function Code (binary) | Purpose |
| --- | --- | --- |
| NMT (Network Management) | 0000 | Controls device state (start, stop, reset) across the network |
| SYNC | 0001 | Distributes a network-wide synchronization pulse for synchronous PDOs |
| EMCY (Emergency) | 0001 (with device-specific bit) | Signals fault conditions from a device |
| Time Stamp | 0010 | Distributes a network-wide time reference |
| PDO (Process Data Object) | 0011–0101 | Transmits real-time process data (up to 8 bytes, no protocol overhead) |
| SDO (Service Data Object) | 1011–1100 | Provides confirmed, indexed access to any Object Dictionary entry |
| Heartbeat/Node Guarding | 1110 | Monitors device presence/liveness on the network |

### SDO: Service Data Objects

SDOs provide a confirmed (request/response), addressable read/write mechanism into any OD entry, primarily used for device configuration rather than real-time control. An SDO transfer specifies the target index and sub-index directly in the message payload, and the responding node returns either the requested data (upload) or a confirmation/abort code (download).

**SDO Download (write) sequence:**

```mermaid
sequenceDiagram
    participant Master as SDO Client (Master)
    participant Node as SDO Server (Device)
    Master->>Node: Download Request (Index, Sub-index, Data)
    Node->>Node: Validate index/sub-index, data type, access rights
    Node-->>Master: Download Response (confirmation) OR Abort (error code)
```

Because SDO transfers are confirmed and may involve segmented or block transfer for payloads exceeding 4 bytes, they carry more protocol overhead and lower throughput than PDOs, making them suitable for configuration-time parameter access rather than cyclic control data.

### PDO: Process Data Objects

PDOs carry actual process data (sensor readings, actuator commands) with minimal overhead: an 8-byte-maximum payload transmitted with no confirmation and no explicit index/sub-index in the frame itself. Instead, the mapping between a PDO's CAN identifier and the OD entries it represents is configured in advance via dedicated OD mapping entries (indices 0x1400–0x15FF for RPDO communication parameters, 0x1600–0x17FF for RPDO mapping; 0x1800–0x19FF and 0x1A00–0x1BFF for TPDOs).

- **TPDO (Transmit PDO)** — sent by a device to broadcast its process data.
- **RPDO (Receive PDO)** — received by a device to update its process data from another node.

PDOs may be transmitted in several modes:

- **Synchronous** — triggered by receipt of a SYNC object, ensuring coordinated sampling/actuation across multiple devices.
- **Asynchronous (event-driven)** — transmitted when the underlying data changes or on a configurable timer, without waiting for SYNC.
- **Remotely requested (RTR-based)** — legacy mode using CAN Remote Frames, now largely deprecated.

### NMT State Machine

Every CANopen device implements a standardized Network Management state machine controlling its overall communication behavior:

```mermaid
stateDiagram-v2
    [*] --> Initialization
    Initialization --> PreOperational
    PreOperational --> Operational: NMT Start Remote Node
    Operational --> PreOperational: NMT Enter Pre-Operational
    PreOperational --> Stopped: NMT Stop Remote Node
    Operational --> Stopped: NMT Stop Remote Node
    Stopped --> PreOperational: NMT Enter Pre-Operational
    PreOperational --> Initialization: NMT Reset Node / Reset Communication
    Operational --> Initialization: NMT Reset Node / Reset Communication
    Stopped --> Initialization: NMT Reset Node / Reset Communication
```

- **Initialization** — device boots and loads default/stored OD parameters; automatically transitions to Pre-Operational.
- **Pre-Operational** — SDO communication is available (device is configurable), but PDOs are not yet exchanged.
- **Operational** — full communication enabled, including PDOs; the device participates in real-time process data exchange.
- **Stopped** — only NMT and Heartbeat/Node Guarding messages are processed; all other communication is suspended.

### Device Monitoring: Heartbeat and Node Guarding

- **Heartbeat** — a device (the "producer") periodically transmits its current NMT state at an interval defined by OD index 0x1017; one or more "consumer" nodes monitor this and flag a fault if the heartbeat is missed within a configured timeout (0x1016).
- **Node Guarding** — an older, RTR-based polling mechanism where a master explicitly requests each node's state; largely superseded by Heartbeat in modern designs due to lower bus overhead and simpler master-less operation. [Inference: while CiA 301 still defines Node Guarding for backward compatibility, most contemporary CANopen stacks default to and recommend Heartbeat.]

### Emergency (EMCY) Messages

When a device detects an internal error condition, it transmits a single, high-priority EMCY message containing a standardized Emergency Error Code, an Error Register byte (mirroring OD index 0x1001), and up to 5 bytes of manufacturer-specific diagnostic data. EMCY messages are event-driven (sent once per fault transition, not cyclically) and are typically assigned a high-priority CAN identifier to ensure timely delivery via bitwise arbitration.

### Standardized Device Profiles

Built atop the base CiA 301 application layer, device-class-specific profiles standardize the 0x6000–0x9FFF Object Dictionary range for particular device types, enabling interoperability between vendors:

| Profile | Device Class |
| --- | --- |
| CiA 401 | Generic I/O modules (digital/analog inputs and outputs) |
| CiA 402 | Drives and motion control (velocity, position, torque control modes) |
| CiA 404 | Measuring devices and closed-loop controllers |
| CiA 406 | Encoders |
| CiA 418/419 | Battery modules and charging devices |

**Key Points**

- The Object Dictionary is the single addressable source of truth for every configurable and observable value in a CANopen device.
- SDOs favor completeness and confirmation over speed; PDOs favor speed and low overhead over confirmation.
- The 11-bit CAN identifier used by each CANopen communication object encodes priority via its Function Code, meaning bitwise arbitration on the underlying CAN bus continues to govern message priority end-to-end.
- NMT state governs which communication objects are legal to exchange at any given moment.

### Related Topics

- CiA 402 Drive Profile and Motion Control State Machine
- CAN Frame Formats and Bitwise Arbitration
- Error Handling and Fault Confinement in CAN
- PDO Mapping Configuration and Dynamic Remapping
- CANopen Layer Setting Services (LSS) for Node-ID/Baud Rate Configuration
- SDO Segmented and Block Transfer Protocols