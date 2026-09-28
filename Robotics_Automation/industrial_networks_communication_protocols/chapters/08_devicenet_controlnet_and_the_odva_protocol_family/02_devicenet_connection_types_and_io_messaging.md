## DeviceNet Connection Types and I/O Messaging

### Overview

DeviceNet organizes all data exchange between devices through **Connections** — logical pathways established between a producing and consuming CIP object before any actual I/O or explicit data is exchanged. A Connection defines the message's timing behavior, its underlying CAN identifier, and which CIP object attributes are being exchanged. This reference details the connection establishment process, the specific I/O messaging patterns DeviceNet supports, and how each pattern maps onto CAN's identifier and arbitration mechanics.

### Connection Object Model

Every active data exchange on a DeviceNet network is backed by a **Connection Object**, a CIP object instance that stores the connection's configuration: its type, production trigger, expected packet rate, and the CAN identifiers used for transmission and reception. Connections are established via **Explicit Messaging** exchanges (typically using the Unconnected Message Manager, UCMM, or a pre-defined Master/Slave connection set) before any Implicit (I/O) data begins flowing.

```mermaid
flowchart TD
    A["Master issues Explicit Message:<br/>Allocate/Configure Connection"] --> B["Slave creates Connection Object instance"]
    B --> C["Connection Object stores:<br/>Type, Trigger, COB-ID, Expected Packet Rate"]
    C --> D["Implicit (I/O) Messaging begins<br/>using the established Connection"]
```

### I/O Connection Types

DeviceNet defines four production trigger mechanisms governing when I/O data is transmitted, each suited to different application timing needs:

| Connection Type | Trigger Mechanism | Typical Use Case |
| --- | --- | --- |
| Polled | Master sends a poll command to a specific slave; slave responds immediately with current data | Devices requiring guaranteed, scheduled data refresh (e.g., discrete I/O blocks) |
| Bit-Strobed | Master broadcasts a single 8-byte strobe message (bit-mapped by MAC ID); addressed slaves respond in MAC-ID order | Simple discrete devices needing minimal bus overhead per scan |
| Change-of-State (COS) | Slave transmits only when its data value changes, optionally with a heartbeat/background poll for verification | Devices with infrequent, event-driven data changes (reducing unnecessary bus traffic) |
| Cyclic | Slave transmits at a fixed, configured time interval regardless of whether data changed | Devices requiring predictable periodic updates independent of value changes (e.g., analog sensors) |

### Polled I/O Sequence

```mermaid
sequenceDiagram
    participant M as Master (Scanner)
    participant S as Slave Device
    M->>S: Poll Command (Group 2, COB-ID targets Slave MAC ID)
    S->>M: Poll Response (Group 2, current I/O data)
    Note over M,S: Repeats every scan cycle, guaranteeing fresh data each poll
```

Polled connections guarantee data freshness at the cost of bus bandwidth proportional to the number of polled devices, since the master must individually address each one every scan cycle.

### Bit-Strobe I/O Sequence

```mermaid
sequenceDiagram
    participant M as Master
    participant S1 as Slave (MAC ID 3)
    participant S2 as Slave (MAC ID 7)
    M->>S1: Strobe message (single broadcast, 8-byte bitmap, bit 3 set)
    M->>S2: (same broadcast frame received by all)
    S1->>M: Strobe Response (Group 2, COB-ID = MAC ID 3)
    S2->>M: Strobe Response (Group 2, COB-ID = MAC ID 7)
    Note over M,S2: All addressed slaves respond sequentially per CAN arbitration ordering
```

A single strobe broadcast can trigger many slaves at once, each represented by one bit position in the 8-byte bitmap (supporting up to 64 devices, matching the MAC ID range), making this the most bandwidth-efficient polling method for large numbers of simple discrete devices. Because each slave's response uses its own MAC-ID-derived identifier, bitwise arbitration naturally orders the responses without any additional scheduling logic.

### Change-of-State and Cyclic I/O

Both COS and Cyclic connections are slave-initiated (unsolicited), meaning the slave transmits without waiting for a master-issued command:

- **Change-of-State** minimizes bus load for devices whose values change infrequently, but includes a configurable heartbeat rate as a safeguard, ensuring the master detects a still-alive-but-unchanged device rather than mistaking silence for a fault.
- **Cyclic** guarantees a data refresh at a fixed interval, useful when the consuming application logic (e.g., a PID control loop) requires deterministic input timing regardless of whether the underlying process value actually changed.

Both mechanisms reduce bus utilization compared to Polled connections when device data changes infrequently relative to the poll rate, since the bus is not consumed by redundant polling of unchanged values. [Inference: the actual bandwidth savings depend heavily on the specific application's data change frequency relative to configured poll/cyclic rates, and cannot be generalized to a fixed percentage.]

### Fragmentation for Larger I/O Data

Because a single CAN frame carries at most 8 data bytes, DeviceNet defines a **Fragmentation Protocol** for I/O or explicit messages exceeding this limit, using a leading byte within the data field to indicate fragment sequencing:

| Fragment Type | First Data Byte Pattern | Purpose |
| --- | --- | --- |
| First Fragment | 0x1x (fragment count/type + sequence bits) | Begins a multi-frame transfer, includes total byte count context |
| Middle Fragment | 0x3x | Continues a multi-frame transfer |
| Last Fragment | 0x2x | Terminates a multi-frame transfer |
| Acknowledge Fragment | Used in acknowledged fragmentation mode | Confirms receipt of a fragment before the next is sent |

[Inference: exact bit-field encoding of the fragmentation protocol byte varies by connection type (I/O vs. explicit) and DeviceNet specification revision; the table above summarizes the general fragment-sequencing concept rather than a byte-exact universal encoding.]

### Explicit Messaging Connections

Distinct from I/O (Implicit) connections, **Explicit Messaging Connections** carry confirmed request/response traffic addressed to specific CIP object Class/Instance/Attribute combinations, used for:

- Initial connection configuration (establishing I/O connections themselves)
- Reading/writing configuration parameters not part of the cyclic I/O data
- Diagnostic queries (e.g., reading an Identity Object's status attribute)

Explicit connections use Group 2/3 CAN identifiers, intentionally lower priority than Group 1 I/O traffic, ensuring configuration and diagnostic exchanges never delay real-time I/O data during bitwise arbitration.

### Predefined Master/Slave Connection Set

To simplify the common case of a single master (PLC scanner) coordinating multiple simple slave devices, DeviceNet defines a **Predefined Master/Slave Connection Set** — a fixed set of connection object configurations and corresponding CAN identifiers that can be established without needing the full generic UCMM explicit-connection negotiation, reducing commissioning complexity for straightforward polled/strobed/COS/cyclic slave devices.

### Connection Timing Supervision

Each active connection maintains an **Expected Packet Rate (EPR)**, configured during connection establishment, representing the maximum allowable time between successive messages on that connection. If a producer fails to transmit within this window, the consumer flags a connection timeout, which the master's scanner logic typically surfaces as a device fault — functionally analogous to CANopen's Heartbeat consumer timeout mechanism, though implemented at the individual connection level rather than a single network-wide liveness message.

**Key Points**

- All DeviceNet I/O connection types (Polled, Strobed, COS, Cyclic) reuse Group 1/2 CAN identifiers, ensuring real-time data always outprioritizes Explicit Messaging via ordinary CAN bitwise arbitration.
- Connection establishment itself happens over Explicit Messaging before any Implicit I/O data begins flowing.
- Fragmentation extends any connection type beyond the single-frame 8-byte limit at the cost of additional frames and sequencing overhead.
- The Predefined Master/Slave Connection Set trades configuration flexibility for commissioning simplicity in common single-master topologies.

### Related Topics

- DeviceNet Architecture and CAN-Based Foundation
- Common Industrial Protocol (CIP) Object Model in Depth
- CAN Frame Formats and Bitwise Arbitration
- ControlNet Architecture and Deterministic Time-Slot Access
- EtherNet/IP and CIP over Standard Ethernet
- DeviceNet Network Commissioning and Duplicate MAC ID Detection