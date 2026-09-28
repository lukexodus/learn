## CANopen Communication Objects: PDO, SDO, and NMT

### Overview

CANopen's application-layer functionality is delivered through a fixed set of communication object classes, each mapped onto standard CAN identifiers via a predefined Function Code and Node-ID scheme. Process Data Objects (PDOs), Service Data Objects (SDOs), and Network Management (NMT) messages together form the operational core of a CANopen network: PDOs move real-time process data, SDOs provide confirmed indexed access to configuration and diagnostic data, and NMT controls each device's participation state on the bus. This reference concentrates on their message structure, addressing, and transfer mechanics.

### CAN Identifier Allocation (Predefined Connection Set)

CANopen's default identifier scheme (the "Predefined Connection Set") assigns each communication object a Function Code occupying the high bits of the 11-bit Standard identifier, combined with the device's Node-ID (1–127) in the low 7 bits:

| Object | Function Code (bits 10-7) | Resulting COB-ID (Node-ID = n) |
| --- | --- | --- |
| NMT | 0000 | 0x000 (broadcast, no Node-ID) |
| SYNC | 0001 | 0x080 |
| EMCY | 0001 | 0x080 + n |
| Time Stamp | 0010 | 0x100 |
| TPDO1 | 0011 | 0x180 + n |
| RPDO1 | 0100 | 0x200 + n |
| TPDO2 | 0101 | 0x280 + n |
| RPDO2 | 0110 | 0x300 + n |
| TPDO3 | 0111 | 0x380 + n |
| RPDO3 | 1000 | 0x400 + n |
| TPDO4 | 1001 | 0x480 + n |
| RPDO4 | 1010 | 0x500 + n |
| SDO (Tx, server-to-client) | 1011 | 0x580 + n |
| SDO (Rx, client-to-server) | 1100 | 0x600 + n |
| Heartbeat | 1110 | 0x700 + n |

Since bitwise arbitration always favors the numerically lowest identifier, this allocation inherently prioritizes NMT and SYNC above PDOs, and PDOs above SDOs — matching each object class's real-time sensitivity. All of these COB-IDs remain reconfigurable through the Object Dictionary's communication parameter entries, so the Predefined Connection Set is a default starting point rather than a fixed requirement.

### NMT: Network Management

NMT is a master-driven, connectionless protocol using a single fixed identifier (0x000) for all state-control commands, broadcast to all nodes or addressed to a specific Node-ID within the payload.

**NMT message format:**

| Byte | Content |
| --- | --- |
| 0 | Command Specifier (cs) — the requested state transition |
| 1 | Target Node-ID (0 = broadcast to all nodes) |

**Command Specifier values:**

| cs Value | Command | Resulting State |
| --- | --- | --- |
| 0x01 | Start Remote Node | Operational |
| 0x02 | Stop Remote Node | Stopped |
| 0x80 | Enter Pre-Operational | Pre-Operational |
| 0x81 | Reset Node | Initialization (full reset, including application) |
| 0x82 | Reset Communication | Initialization (communication parameters only) |

NMT messages carry no confirmation; the master issues the command and relies on Heartbeat or Node Guarding to verify the resulting state was actually reached.

### PDO: Process Data Object Mechanics

A PDO frame carries up to 8 bytes of raw process data with no index/sub-index in the payload; the mapping from COB-ID to Object Dictionary entries is established beforehand via the PDO Communication Parameter and Mapping Parameter entries.

**PDO Communication Parameter (example: RPDO1, index 0x1400):**

| Sub-index | Field | Purpose |
| --- | --- | --- |
| 0x00 | Number of entries | How many sub-indices are valid |
| 0x01 | COB-ID | The CAN identifier this PDO listens on/transmits with |
| 0x02 | Transmission Type | Synchronous, event-driven, or RTR-based |
| 0x03 | Inhibit Time | Minimum time between transmissions (TPDO only) |
| 0x05 | Event Timer | Maximum time between transmissions if no event triggers sooner |

**PDO Mapping Parameter (example: RPDO1, index 0x1600):**

| Sub-index | Field | Purpose |
| --- | --- | --- |
| 0x00 | Number of mapped objects | How many OD entries are packed into this PDO |
| 0x01–0x08 | Mapping entry | Encodes (Index, Sub-index, Bit Length) of a mapped OD object, packed into a single 32-bit value |

**Transmission Type values (selected):**

| Value | Meaning |
| --- | --- |
| 0 | Synchronous, acyclic — transmitted on next SYNC only if data changed |
| 1–240 | Synchronous, cyclic — transmitted every Nth SYNC |
| 254 | Event-driven, manufacturer-specific |
| 255 | Event-driven, device-profile-specific |

**PDO flow (synchronous TPDO):**

```mermaid
sequenceDiagram
    participant Sync as SYNC Producer (Master)
    participant Dev as Device (TPDO Producer)
    participant Cons as Consumer Node (RPDO)
    Sync->>Dev: SYNC object (COB-ID 0x080)
    Dev->>Dev: Sample mapped OD entries per 0x1A00 mapping
    Dev->>Cons: TPDOn (COB-ID 0x180+n, up to 8 bytes raw data)
    Cons->>Cons: Unpack bytes into local OD entries per 0x1600 mapping
```

Because PDOs carry no confirmation, reliability depends entirely on correct upfront configuration and, where needed, application-layer timeout monitoring (e.g., via Heartbeat) to detect a missing producer.

### SDO: Service Data Object Mechanics

SDOs implement a confirmed client/server exchange addressed by explicit Index and Sub-index fields inside the payload, enabling access to any Object Dictionary entry regardless of PDO mapping.

**SDO expedited download request (8-byte CAN payload, ≤4 data bytes):**

| Byte | Content |
| --- | --- |
| 0 | Command byte (encodes expedited flag, data size, command specifier) |
| 1–2 | Index (little-endian) |
| 3 | Sub-index |
| 4–7 | Data (up to 4 bytes, unused bytes typically zero-padded) |

**SDO command specifiers (byte 0, high nibble region):**

| Value (hex) | Meaning |
| --- | --- |
| 0x22 | Initiate Domain/Segment Download request |
| 0x23/0x2B/0x2F | Expedited download, varying data-length encoding |
| 0x40 | Initiate Upload request |
| 0x60 | Download response (success) |
| 0x80 | Abort transfer |

**SDO segmented transfer (payloads > 4 bytes):**

```mermaid
sequenceDiagram
    participant C as SDO Client
    participant S as SDO Server
    C->>S: Initiate Download Request (Index, Sub-index, total size)
    S-->>C: Initiate Download Response (ack)
    loop Segments until complete
        C->>S: Download Segment (toggle bit, up to 7 data bytes)
        S-->>C: Segment Response (toggle bit ack)
    end
    Note over C,S: Toggle bit alternates each segment to detect lost/duplicated frames
```

For very large transfers (e.g., firmware blocks), CANopen also defines an optional **SDO Block Transfer** mode that sends multiple segments before requiring acknowledgment, reducing per-segment round-trip overhead compared to standard segmented transfer.

**SDO Abort Codes** — when a request cannot be completed, the server returns a 4-byte standardized abort code instead of data, indicating conditions such as "Object does not exist," "Access denied (write-only object)," or "Value range exceeded."

### Comparative Summary

| Property | PDO | SDO | NMT |
| --- | --- | --- | --- |
| Confirmation | None | Confirmed (request/response) | None |
| Payload content | Raw mapped data (no addressing) | Index/Sub-index + data | Command + target Node-ID |
| Typical use | Real-time process data | Configuration, diagnostics, large transfers | State control |
| Overhead | Minimal | Higher (addressing + handshake) | Minimal |
| Legal in Pre-Operational state | No | Yes | Yes |

**Key Points**

- PDOs trade confirmation for speed; SDOs trade speed for guaranteed, addressable access.
- All COB-IDs derive from a Function Code plus Node-ID, so arbitration priority is architected directly into the object class hierarchy.
- NMT state gates which of PDO/SDO traffic is legal at any given time; SDOs remain available in Pre-Operational specifically to allow configuration before enabling real-time PDO exchange.

### Related Topics

- CANopen Application Layer and Object Dictionary
- Error Handling and Fault Confinement in CAN
- CANopen Layer Setting Services (LSS) for Node-ID/Baud Rate Configuration
- CiA 402 Drive Profile and Motion Control State Machine
- SDO Block Transfer Protocol Detail
- CAN Frame Formats and Bitwise Arbitration