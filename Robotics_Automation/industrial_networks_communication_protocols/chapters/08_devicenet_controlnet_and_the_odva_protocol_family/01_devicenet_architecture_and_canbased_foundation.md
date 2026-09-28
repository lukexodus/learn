## DeviceNet Architecture and CAN-Based Foundation

### Overview

DeviceNet is an industrial network protocol developed by Allen-Bradley (now Rockwell Automation) and maintained by the Open DeviceNet Vendor Association (ODVA), built directly on the CAN data link layer (ISO 11898-1). Like CANopen, DeviceNet inherits CAN's bitwise arbitration and frame formats unchanged, but layers a distinct application-layer model on top: the Common Industrial Protocol (CIP), an object-oriented device data model shared across the entire ODVA protocol family (DeviceNet, ControlNet, and EtherNet/IP). Understanding DeviceNet requires separating what it inherits from CAN versus what CIP adds as its own application-layer abstraction.

### Position in the ODVA Protocol Family

```mermaid
flowchart TD
    A["Common Industrial Protocol (CIP)<br/>Object-Oriented Application Layer"] --> B["DeviceNet<br/>CIP over CAN"]
    A --> C["ControlNet<br/>CIP over a deterministic TDMA-based network"]
    A --> D["EtherNet/IP<br/>CIP over standard Ethernet"]
    B --> E["CAN Data Link Layer<br/>(ISO 11898-1: Arbitration, Frame Format, Fault Confinement)"]
```

CIP provides a single, consistent object model for device configuration, I/O data exchange, and diagnostics regardless of which physical/data-link network carries it — meaning a device's CIP object structure is conceptually portable across DeviceNet, ControlNet, and EtherNet/IP, even though the underlying transport mechanics differ substantially between a CAN-based network and an Ethernet-based one.

### CAN Foundation Reused by DeviceNet

DeviceNet uses Standard (11-bit) CAN identifiers exclusively and relies on the same bitwise, non-destructive arbitration mechanism described in the CAN data link layer: nodes contend for the bus by transmitting identifier bits, and any node that reads back a dominant bit while transmitting recessive immediately withdraws, ceding priority to the lower-valued identifier. DeviceNet's identifier structure encodes a Message Group and Media Access Control ID (MAC ID) directly into these 11 bits, meaning message priority is architected into the identifier allocation exactly as in CANopen, just with a different bit-field layout.

DeviceNet also inherits, unmodified, CAN's:

- Frame formats (SOF, arbitration field, control field, data field, CRC, ACK, EOF)
- Bit stuffing rules
- Five-check error detection (bit, stuff, CRC, form, ACK errors)
- Three-state fault confinement model (Error Active, Error Passive, Bus Off)

### DeviceNet Identifier Structure (11-bit CAN ID)

DeviceNet partitions the 11-bit CAN identifier into a Message Group indicator and a MAC ID (node address, 0-63), with the split point depending on the message group:

| Message Group | Identifier Bit Allocation | Typical Use |
| --- | --- | --- |
| Group 1 | 4 bits Message ID + 6 bits Source MAC ID (highest priority range) | Polled, cyclic, and strobed I/O messages |
| Group 2 | 6 bits Source MAC ID + 3 bits Message ID (mid priority range) | Explicit messaging responses, additional I/O |
| Group 3 | 6 bits Source MAC ID + 3 bits Message ID (lower priority range) | Explicit messaging requests |
| Group 4 | Fixed identifiers | Network management (Duplicate MAC ID detection, offline ownership) |

Because Group 1 occupies the numerically lowest identifier values, real-time I/O data automatically wins bitwise arbitration over explicit (configuration/diagnostic) messaging, ensuring time-critical control data is never delayed behind less urgent traffic — a direct, practical consequence of CAN arbitration mechanics applied to DeviceNet's message classification scheme.

### MAC ID and Node Addressing

Each DeviceNet node is assigned a MAC ID (0-63) at commissioning, typically via physical DIP switches, rotary switches, or software configuration tools. Before a node begins normal operation, it executes a **Duplicate MAC ID Check**: the node transmits a claim message using its intended MAC ID and listens for a challenge response from any existing node already using that address, preventing two devices from silently sharing an identifier and corrupting arbitration priority assignment.

```mermaid
sequenceDiagram
    participant New as New Node (joining)
    participant Bus as DeviceNet Bus
    participant Existing as Existing Node (same MAC ID)
    New->>Bus: Duplicate MAC ID Check message (claims MAC ID = n)
    Existing->>Bus: Response (MAC ID n already in use)
    New->>New: Detects conflict, refuses to go operational, flags error
    Note over New: If no response received within timeout, New Node proceeds to Operational state
```

### CIP Object Model

DeviceNet devices expose their functionality through CIP Objects, each identified by a Class ID, Instance ID, and Attribute ID — conceptually parallel to CANopen's Index/Sub-index addressing, but organized around an object-oriented class hierarchy rather than a flat indexed table.

| CIP Object Category | Example | Purpose |
| --- | --- | --- |
| Required Objects | Identity Object, Message Router Object | Present in every CIP device; provide vendor/product identification and message routing |
| Application Objects | AC/DC Drive Object, Discrete Input/Output Object | Standardized per device class, analogous to CANopen device profiles |
| DeviceNet-specific Objects | DeviceNet Object, Connection Object | Manage the device's network-layer configuration and active I/O/explicit connections |

### I/O Messaging (Implicit Messaging)

DeviceNet's real-time data exchange, called **Implicit Messaging**, uses pre-established Connection Objects that map directly onto Group 1/2 CAN identifiers, delivering cyclic or event-driven I/O data with minimal per-frame overhead — functionally analogous to CANopen's PDO mechanism, though configured through CIP Connection Objects rather than PDO Communication/Mapping Parameters.

**I/O connection production triggers** mirror CANopen's PDO transmission types:

| Trigger Type | Behavior |
| --- | --- |
| Cyclic | Data transmitted at a fixed configured interval |
| Change of State (COS) | Data transmitted only when the underlying value changes |
| Polled | Master explicitly requests data each scan; device responds |
| Strobed | Master broadcasts a single strobe message; all devices respond in sequence |

### Explicit Messaging

**Explicit Messaging** provides confirmed, addressable request/response access to any CIP object's attributes — used for configuration, diagnostics, and one-time parameter access, functionally analogous to CANopen's SDO mechanism. Explicit messages use Group 2/3 identifiers, deliberately lower priority than Group 1 I/O data, reflecting that configuration traffic is less time-critical than active control data.

### Network Management Objects (Group 4)

Group 4 messages use fixed, reserved identifiers for network-wide functions independent of any specific node's MAC ID:

- **Duplicate MAC ID Check** — described above.
- **Offline Ownership** — allows a configuration tool to claim exclusive configuration rights over a device before it goes operational.

### Physical Layer

DeviceNet specifies a thick/thin trunk-and-drop cable topology with a standardized connector (typically 5-pin sealed micro or mini connectors, similar in intent to CANopen's M12 usage), supporting bus lengths and bit rates that trade off against each other:

| Bit Rate | Maximum Trunk Length (approximate) |
| --- | --- |
| 125 kbit/s | 500 m |
| 250 kbit/s | 250 m |
| 500 kbit/s | 100 m |

[Inference: exact maximum lengths depend on cable type (thick vs. thin), drop line lengths, and cumulative drop length per the DeviceNet physical layer specification; figures above are representative rather than exhaustive of every configuration case.] DeviceNet also supports bus-powered nodes, delivering both signal and DC power (typically 24V) over the same trunk cable — a physical-layer capability not present in the base CANopen/CiA 303-1 wiring specification, which generally assumes separately powered devices.

**Key Points**

- DeviceNet reuses CAN's data link layer unchanged; every priority, error-detection, and fault-confinement behavior described for raw CAN applies directly to DeviceNet traffic.
- CIP is the application-layer abstraction DeviceNet shares with ControlNet and EtherNet/IP, making device object models conceptually portable across the ODVA family despite differing transport layers.
- Message Group allocation within the 11-bit identifier is DeviceNet's mechanism for ensuring real-time I/O data outprioritizes configuration traffic via ordinary CAN bitwise arbitration.
- Duplicate MAC ID checking is DeviceNet's node-commissioning safeguard, conceptually parallel to CANopen's Node-ID uniqueness requirement but implemented as an active bus challenge rather than passive configuration.

### Related Topics

- Common Industrial Protocol (CIP) Object Model in Depth
- ControlNet Architecture and Deterministic Time-Slot Access
- EtherNet/IP and CIP over Standard Ethernet
- CAN Frame Formats and Bitwise Arbitration
- Error Handling and Fault Confinement in CAN
- DeviceNet Physical Layer: Trunk/Drop Cabling and Bus Power Distribution