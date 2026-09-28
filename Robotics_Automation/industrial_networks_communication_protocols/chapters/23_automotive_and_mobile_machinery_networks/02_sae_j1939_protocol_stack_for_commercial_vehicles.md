## SAE J1939 Protocol Stack for Commercial Vehicles

### Overview

SAE J1939 is a standardized application-layer protocol suite built atop CAN, purpose-designed for heavy-duty and commercial vehicle networks — trucks, buses, agricultural machinery, construction equipment, and marine/stationary engine applications. Unlike passenger-vehicle CAN implementations that are largely OEM-proprietary, J1939 defines an open, standardized message set (PGNs and SPNs), enabling interoperability between ECUs, engines, transmissions, and telematics devices from different manufacturers on a shared bus.

The standard is maintained by SAE International and structured as a family of sub-documents (J1939-01 through J1939-8x and beyond), each addressing a distinct layer of the stack.

### Document Structure of the J1939 Family

**Key Points**

- **J1939-11/-15**: physical layer specifications (twisted shielded pair, unshielded twisted pair variants, connector and cabling requirements)
- **J1939-21**: data link layer, defining frame formats and the Transport Protocol (TP) for multi-packet messages
- **J1939-71**: application layer, defining vehicle-level parameter groups (the bulk of the PGN/SPN definitions)
- **J1939-73**: diagnostics layer, defining Diagnostic Trouble Codes (DTCs) and diagnostic message formats
- **J1939-81**: network management, defining the address claiming procedure
- **J1939-31**: network layer (used specifically for interconnecting multiple physical CAN segments/subnets)
- This layered document structure loosely maps to OSI layers 1, 2, 3/4 (transport), and 7 (application), though J1939 does not implement a full seven-layer OSI stack in a strict sense

### The Extended CAN Identifier as the Addressing Scheme

J1939 uses the 29-bit extended CAN identifier to embed protocol semantics directly into every frame:

```mermaid
flowchart LR
    A["Priority (3 bits)"] --> B["Reserved/EDP (1 bit)"]
    B --> C["Data Page (1 bit)"]
    C --> D["PDU Format - PF (8 bits)"]
    D --> E["PDU Specific - PS (8 bits)"]
    E --> F["Source Address (8 bits)"]
```

**Key Points**

- **Priority**: 3-bit field (0-7, lower value = higher priority), allowing critical control messages to win bus arbitration over lower-priority informational broadcasts
- **PDU Format (PF)**: determines whether the message is PDU1 (peer-to-peer, PF less than 240, where PS becomes a Destination Address) or PDU2 (broadcast, PF 240-255, where PS extends the PGN)
- **Source Address (SA)**: an 8-bit dynamically-claimed address identifying the transmitting ECU
- **PGN (Parameter Group Number)**: derived from Data Page + PF + PS, identifying the specific set of parameters (signals) carried in the message

### Parameter Groups (PGNs) and Suspect Parameter Numbers (SPNs)

**Key Points**

- A **PGN** identifies a group of related parameters transmitted together in a single message (e.g., PGN 61444, Electronic Engine Controller 1, carrying engine speed and torque together)
- An **SPN** identifies an individual signal/parameter within a PGN's payload (e.g., SPN 190, Engine Speed, is one field within PGN 61444's 8-byte data payload)
- The relationship is one-to-many: one PGN groups several SPNs into a single CAN frame's payload, reducing bus overhead compared to transmitting each parameter as an independent message
- The **J1939 Digital Annex** (a maintained spreadsheet/database published by SAE) is the authoritative source mapping every standard PGN to its constituent SPNs, including bit positions, scaling factors, offsets, and valid ranges — functionally serving the same role a DBC file serves for a custom CAN network

**Example: PGN 61444 (EEC1) Signal Layout**

| Byte | SPN | Parameter | Scale/Range |
| --- | --- | --- | --- |
| 1 | 899 | Engine Torque Mode | Enumerated |
| 2 | 512 | Driver's Demand Engine % Torque | 1%/bit, -125 to 125 |
| 3 | 513 | Actual Engine % Torque | 1%/bit, -125 to 125 |
| 4-5 | 190 | Engine Speed | 0.125 rpm/bit, 0-8031.875 |
| 6 | 1483 | Source Address of Controlling Device | — |
| 7 | 1675 | Engine Starter Mode | Enumerated |
| 8 | 1899 | Engine Demand % Torque | 1%/bit, -125 to 125 |

### Address Claiming (Network Management, J1939-81)

```mermaid
sequenceDiagram
    participant ECU as New ECU
    participant Bus
    participant Existing as Existing ECU
    ECU->>Bus: Address Claimed message (proposed SA, NAME)
    Existing->>Bus: Compares received NAME to own NAME
    alt New ECU has higher-priority NAME (lower value)
        Existing->>Bus: Existing ECU relinquishes or moves to different address
    else Existing ECU has higher-priority NAME
        Existing->>Bus: Re-transmits its own Address Claimed message
        ECU->>ECU: Must select alternate address or go silent
    end
```

**Key Points**

- Every ECU has a unique 64-bit **NAME** encoding manufacturer identity, function, instance, and other identity fields, used as the tiebreaker when two nodes contend for the same source address
- The address claiming procedure runs at power-up and allows plug-and-play-style dynamic addressing, important in off-highway contexts where implements (e.g., a trailer or attached farm implement) are connected and disconnected from the bus routinely
- ECUs unable to claim any address (all preferred addresses already taken by higher-priority NAMEs) enter a "Cannot Claim Address" state and typically cease transmitting application messages until the conflict resolves
- This dynamic addressing scheme is a key structural difference from typical passenger-vehicle CAN networks, which usually rely on static, OEM-fixed addressing

### Transport Protocol (TP) for Multi-Packet Messages

Since a single CAN frame carries only 8 data bytes, J1939 defines a transport layer (J1939-21) to fragment and reassemble larger messages:

**Key Points**

- **BAM (Broadcast Announce Message)**: used for broadcast (unacknowledged) multi-packet transfers; the sender announces total message length and frame count, then sends data packets without receiver flow control, and any node can passively receive
- **RTS/CTS (Request to Send / Clear to Send)**: used for peer-to-peer (acknowledged) multi-packet transfers; the receiver can pace the transfer by controlling how many packets the sender transmits before requiring another CTS, providing basic flow control absent in BAM
- Multi-packet messages support payloads up to 1785 bytes (classical CAN TP) using a sequence-numbered data frame format, reassembled at the receiver based on the sequence numbers embedded in each fragment
- **CAN FD-based Transport Protocol** extensions exist to leverage CAN FD's larger native frame size, reducing fragmentation overhead for larger diagnostic or configuration payloads on ECUs supporting CAN FD

### Diagnostics (J1939-73)

**Key Points**

- Diagnostic Trouble Codes (DTCs) in J1939 combine an SPN (identifying which parameter faulted) with an FMI (Failure Mode Identifier, a standardized code for the type of failure — e.g., "data valid but above normal range," "voltage below normal," "mechanical system not responding")
- **DM1 (Active Diagnostic Trouble Codes)** and **DM2 (Previously Active DTCs)** are the primary standardized broadcast messages carrying current and historical fault information, widely used by telematics gateways and diagnostic tools for fleet health monitoring
- Occurrence Count tracks how many times a given SPN/FMI combination has been detected, useful for distinguishing transient from persistent faults
- This standardized DTC structure is a major reason third-party fleet telematics and diagnostic tools can interpret fault codes across engines and chassis from different manufacturers without manufacturer-specific decoding logic

### Related and Derivative Standards

- **ISO 11783 (ISOBUS)**: extends J1939 concepts specifically for agricultural and forestry machinery, standardizing tractor-implement communication (task controllers, virtual terminals, GPS/section control) atop the same physical and data-link foundation
- **NMEA 2000**: a marine electronics standard that is largely a J1939-derived physical/data-link/transport layer with marine-specific PGNs, illustrating J1939's influence beyond road vehicles
- **FMS (Fleet Management System) Standard**: a subset specification defining a limited, standardized set of J1939 PGNs (vehicle speed, fuel level, odometer, etc.) that truck OEMs expose on a dedicated connector specifically for third-party telematics devices, without requiring access to the full proprietary vehicle bus

### Example: Reading J1939 Data with python-can and cantools

```python
import can
import cantools

# Load a J1939 digital-annex-derived DBC file
db = cantools.database.load_file('j1939.dbc')

bus = can.interface.Bus(channel='can0', bustype='socketcan')

for msg in bus:
    try:
        decoded = db.decode_message(msg.arbitration_id, msg.data)
        print(decoded)
    except KeyError:
        # PGN not present in loaded database
        continue
```

**Key Points**

- Tools such as `cantools` and `python-can` are commonly used in prototyping and diagnostic scripting to decode J1939 traffic once a DBC-formatted (or converted digital annex) database is available
- Production telematics gateways typically implement dedicated, certified J1939 stacks (often as part of an AUTOSAR or vendor-supplied embedded stack) rather than general-purpose scripting tools, which are primarily suited to development, diagnostics, and offline analysis

### Design and Integration Considerations

- Bus loading must be budgeted carefully: broadcast-heavy PGNs at short repetition rates (e.g., 10-50 ms cyclic messages from engine/transmission controllers) can consume significant bus bandwidth at 250 kbps, a consideration when adding aftermarket telematics or auxiliary ECUs to an existing bus
- Address conflicts from aftermarket or retrofitted devices are a common field issue; devices should implement correct NAME-based arbitration rather than assuming a fixed, hardcoded address is always available
- Multiple physical CAN segments (e.g., a chassis bus and a separate cab/body bus) are common in complex vehicles, bridged via a gateway ECU per J1939-31 network layer provisions, and telematics/diagnostic tools must be aware of which physical segment carries the PGNs of interest

**Related Topics**

- ISOBUS (ISO 11783) Task Controller and Virtual Terminal Architecture
- J1939 Diagnostic Trouble Code (DTC) Structures and FMI Codes in Depth
- CAN FD Migration for J1939 Networks
- NMEA 2000 Marine Networking as a J1939 Derivative
- Fleet Management System (FMS) Standard Interface
- UDS (ISO 14229) versus J1939 Diagnostics: Protocol Comparison