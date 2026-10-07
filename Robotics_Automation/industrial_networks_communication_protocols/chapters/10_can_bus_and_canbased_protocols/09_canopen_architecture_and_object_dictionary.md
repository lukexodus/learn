## CANopen Architecture and Object Dictionary


### Overview

CANopen is a higher-layer protocol and device-profile framework built on top of CAN (Controller Area Network). It is maintained by CAN in Automation (CiA) and specified primarily in CiA 301 (application layer and communication profile), which is also published as EN 50325-4. CAN itself only defines the physical layer and the data link layer (frame format, arbitration, error handling). CANopen adds the services that a real automation system needs: standardized communication objects, network management, device configuration, process data exchange, and interoperable device behavior.

The central concept of CANopen is the **Object Dictionary (OD)**: a structured, indexed table that describes every parameter, variable, and function of a device that can be accessed over the network. All CANopen communication services either read/write entries in the OD or transport data mapped from it.

**Key Points**

- CANopen uses a **producer/consumer** and **client/server** model on top of CAN's broadcast, priority-based bus.
- Every CANopen device has a **node-ID** (1 to 127) and an **Object Dictionary** addressed by a 16-bit **index** and an 8-bit **sub-index**.
- Communication is organized into **communication objects (COBs)**: NMT, SYNC, EMCY, TIME, PDO, SDO, and Heartbeat/Node Guarding.
- Each COB is identified by an 11-bit **COB-ID** in the CAN identifier, which also sets its bus priority.
- The **Electronic Data Sheet (EDS)** and **Device Configuration File (DCF)** describe an OD in a machine-readable format (INI-style, defined in CiA 306).
- Device behavior is standardized through **device profiles** (for example CiA 401 for I/O, CiA 402 for drives and motion control, CiA 404 for measuring devices).

---

### Refresher: CAN Data Link Concepts Used by CANopen

CANopen relies on three CAN properties:

- **Bitwise arbitration**: when several nodes transmit at once, the frame with the numerically lowest identifier wins the bus without corruption. CANopen therefore assigns priority through the COB-ID.
- **Broadcast messaging**: every CAN frame is received by all nodes, and acceptance filters decide which frames each node processes. This enables the producer/consumer model.
- **Classical CAN payload**: at most 8 data bytes per frame, at bit rates from 10 kbit/s to 1 Mbit/s. CANopen FD (CiA 1301) extends the concepts to CAN FD with larger payloads.

---

### The CANopen Reference Model

CANopen defines a layered architecture on top of the CAN data link layer.

| Layer | Content |
| --- | --- |
| **Application** | Device profile (for example CiA 401/402), application logic, mapped OD variables |
| **Object Dictionary** | Indexed database of all device parameters and data |
| **Communication (CiA 301)** | NMT, SDO, PDO, SYNC, TIME, EMCY, Heartbeat services |
| **CAN data link layer** | ISO 11898-1 framing, arbitration, error handling |
| **CAN physical layer** | ISO 11898-2 high-speed transceiver, bus cabling, connectors |

**CANopen architecture (svg_diagram)**

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 340" width="720" height="340" font-family="monospace" font-size="12">
<title>CANopen Layered Architecture (svg_diagram)</title>
<text x="360" y="22" text-anchor="middle" font-weight="bold">CANopen Layered Architecture (svg_diagram)</text>
<rect x="180" y="40" width="360" height="45" fill="#fdebd0" stroke="#b9770e" />
<text x="360" y="68" text-anchor="middle">Application / Device Profile (CiA 40x)</text>
<rect x="180" y="85" width="360" height="45" fill="#d5f5e3" stroke="#1e8449" />
<text x="360" y="113" text-anchor="middle">Object Dictionary (index / sub-index)</text>
<rect x="180" y="130" width="360" height="70" fill="#d6eaf8" stroke="#1f4e9c" />
<text x="360" y="152" text-anchor="middle">Communication Profile (CiA 301)</text>
<text x="360" y="172" text-anchor="middle">NMT | SDO | PDO | SYNC | EMCY | HB</text>
<rect x="180" y="200" width="360" height="45" fill="#e8daef" stroke="#6c3483" />
<text x="360" y="228" text-anchor="middle">CAN Data Link Layer (ISO 11898-1)</text>
<rect x="180" y="245" width="360" height="45" fill="#fadbd8" stroke="#c0392b" />
<text x="360" y="273" text-anchor="middle">CAN Physical Layer (ISO 11898-2)</text>
<text x="360" y="320" text-anchor="middle">Application access to the network always passes through the OD</text>
</svg>

---

### Network Model and Node Roles

A CANopen network is a multi-master bus in terms of CAN access, but it defines logical roles for management and configuration:

| Role | Function |
| --- | --- |
| **NMT Master** | Controls the state of all other nodes (start, stop, reset); typically one per network |
| **NMT Slave** | Every other node; changes state on NMT commands |
| **Heartbeat producer / consumer** | Monitors node presence and state |
| **SDO client** | Reads or writes another node's OD (typically a configuration tool or master) |
| **SDO server** | The node whose OD is accessed; every CANopen device has at least one SDO server |
| **PDO producer / consumer** | Sends or receives process data without protocol overhead |
| **SYNC producer** | Generates the periodic SYNC message that triggers synchronous PDOs |
| **Configuration manager** (optional) | Configures nodes at boot (CiA 302) |

**Node-ID and addressing**

- Node-IDs range from **1 to 127**. Node-ID 0 is reserved for broadcast (used in NMT commands).
- The node-ID is set by DIP switches, non-volatile storage, or the Layer Setting Services (LSS, CiA 305), which configures node-ID and bit rate over the bus using the device's LSS address (vendor-ID, product code, revision, serial number).
- A single network supports up to 127 nodes, subject to electrical limits of the physical layer.

---

### Object Dictionary

#### Structure

The OD is a table of **objects**, each addressed by a 16-bit **index** (0x0000 to 0xFFFF). Objects that hold multiple values (arrays and records) use an 8-bit **sub-index** (0x00 to 0xFF). Sub-index 0x00 of an array or record commonly holds the number of the highest sub-index supported.

| Index range | Contents |
| --- | --- |
| 0x0000 | Not used |
| 0x0001 to 0x001F | Static data types (BOOLEAN, INTEGER8, UNSIGNED32, and others) |
| 0x0020 to 0x003F | Complex data types (predefined structures) |
| 0x0040 to 0x005F | Manufacturer-specific complex data types |
| 0x0060 to 0x007F | Device-profile-specific static data types |
| 0x0080 to 0x009F | Device-profile-specific complex data types |
| 0x00A0 to 0x0FFF | Reserved |
| 0x1000 to 0x1FFF | **Communication profile area** (CiA 301) |
| 0x2000 to 0x5FFF | **Manufacturer-specific profile area** |
| 0x6000 to 0x9FFF | **Standardized device profile area** (CiA 40x); for example CiA 401 I/O, CiA 402 drives |
| 0xA000 to 0xAFFF | Standardized interface profile area (CiA 302-x) |
| 0xB000 to 0xBFFF | Standardized gateway area (CiA 309) |
| 0xC000 to 0xFFFF | Reserved |

The ranges above follow CiA 301 conventions; consult the current specification revision for exact boundaries, since some range allocations have been refined over time.

#### Object Codes

Each OD entry has an **object code** that defines its structure:

| Object code | Meaning |
| --- | --- |
| VAR | A single value (one sub-index, 0x00) |
| ARRAY | Multiple values of the same data type; sub-index 0 holds the count |
| RECORD | Multiple values of possibly different types; sub-index 0 holds the highest sub-index |
| DOMAIN | Large block of data with application-defined structure (for example firmware image) |
| DEFTYPE / DEFSTRUCT | Type definitions |

#### Object Attributes

Each entry carries metadata that controls how the network may access it:

| Attribute | Values | Meaning |
| --- | --- | --- |
| **Access** | `ro`, `wo`, `rw`, `rwr`, `rww`, `const` | Read-only, write-only, read-write, read/write on process input, read/write on process output, or constant |
| **PDO mapping** | yes / no | Whether the object may be mapped into a PDO |
| **Data type** | INTEGER8/16/32/64, UNSIGNED8/16/32/64, REAL32/64, VISIBLE_STRING, OCTET_STRING, DOMAIN, and others | Encoding of the value |
| **Default value / limits** | Numeric | Value after reset; allowed range |
| **Storage** | Persistent / volatile | Whether the value survives power cycles (see object 0x1010) |

#### Key Communication Profile Objects (0x1000 to 0x1FFF)

| Index | Name | Description |
| --- | --- | --- |
| 0x1000 | Device type | 32-bit value: lower 16 bits give the device profile number (for example 402), upper 16 bits give additional information |
| 0x1001 | Error register | 8-bit bit field of active error categories (generic, current, voltage, temperature, communication, device-profile-specific, manufacturer-specific) |
| 0x1002 | Manufacturer status register | Vendor-defined status |
| 0x1003 | Pre-defined error field | Error history array; sub-index 0 = number of stored errors |
| 0x1005 | COB-ID SYNC | COB-ID of the SYNC message and flag to make the node a SYNC producer |
| 0x1006 | Communication cycle period | SYNC period in microseconds |
| 0x1008 | Manufacturer device name | String |
| 0x1009 | Manufacturer hardware version | String |
| 0x100A | Manufacturer software version | String |
| 0x100C / 0x100D | Guard time / Life time factor | Node guarding parameters (legacy) |
| 0x1010 | Store parameters | Writing the signature `save` (0x65766173) to a sub-index stores parameters to non-volatile memory |
| 0x1011 | Restore default parameters | Writing the signature `load` (0x64616F6C) restores defaults |
| 0x1014 | COB-ID EMCY | COB-ID used for emergency messages |
| 0x1015 | Inhibit time EMCY | Minimum time between emergency messages |
| 0x1016 | Consumer heartbeat time | Array: node-ID and timeout of monitored producers |
| 0x1017 | Producer heartbeat time | Heartbeat period in milliseconds (0 = disabled) |
| 0x1018 | Identity object | Record: vendor-ID, product code, revision number, serial number |
| 0x1200 to 0x127F | SDO server parameters | Record with COB-IDs of SDO request and response channels |
| 0x1280 to 0x12FF | SDO client parameters | Record for client-side SDO channels |
| 0x1400 to 0x15FF | RPDO communication parameters | COB-ID, transmission type, inhibit time, event timer for each Receive PDO |
| 0x1600 to 0x17FF | RPDO mapping parameters | List of OD objects mapped into each Receive PDO |
| 0x1800 to 0x19FF | TPDO communication parameters | Same structure for Transmit PDOs |
| 0x1A00 to 0x1BFF | TPDO mapping parameters | List of OD objects mapped into each Transmit PDO |

The naming direction is always from the **device's** point of view: a Transmit PDO (TPDO) is sent by the device, and a Receive PDO (RPDO) is received by it.

**Example: Reading the Identity object (0x1018)**

| Sub-index | Name | Type | Access |
| --- | --- | --- | --- |
| 0x00 | Number of entries | UNSIGNED8 | ro (value 4) |
| 0x01 | Vendor-ID | UNSIGNED32 | ro (assigned by CiA) |
| 0x02 | Product code | UNSIGNED32 | ro |
| 0x03 | Revision number | UNSIGNED32 | ro |
| 0x04 | Serial number | UNSIGNED32 | ro |

---

### Communication Objects and COB-IDs

Every CANopen message travels in a CAN frame whose 11-bit identifier is the **COB-ID**. The **predefined connection set** (default allocation) divides the identifier into a 4-bit **function code** and the 7-bit **node-ID**:

$$\text{COB-ID} = \text{function code} \times 128 + \text{node-ID}$$

Because the function code occupies the most significant bits, it dominates arbitration priority: lower function codes win.

| Object | Function code | COB-ID (hex) | Direction | Notes |
| --- | --- | --- | --- | --- |
| NMT | 0000 | 0x000 | Master to slaves | Highest priority; 2-byte payload |
| SYNC | 0001 | 0x080 | Producer to consumers | Empty or 1 byte in newer revisions |
| EMCY | 0001 | 0x080 + node-ID | Device to network | 8-byte emergency message |
| TIME | 0010 | 0x100 | Producer to consumers | 6-byte time-of-day |
| TPDO1 | 0011 | 0x180 + node-ID | Device to network |  |
| RPDO1 | 0100 | 0x200 + node-ID | Network to device |  |
| TPDO2 | 0101 | 0x280 + node-ID | Device to network |  |
| RPDO2 | 0110 | 0x300 + node-ID | Network to device |  |
| TPDO3 | 0111 | 0x380 + node-ID | Device to network |  |
| RPDO3 | 1000 | 0x400 + node-ID | Network to device |  |
| TPDO4 | 1001 | 0x480 + node-ID | Device to network |  |
| RPDO4 | 1010 | 0x500 + node-ID | Network to device |  |
| SDO response (server to client) | 1011 | 0x580 + node-ID | Device to client |  |
| SDO request (client to server) | 1100 | 0x600 + node-ID | Client to device |  |
| NMT error control (Heartbeat / Node Guarding) | 1110 | 0x700 + node-ID | Device to network | 1-byte state |
| LSS | 0x7E4 / 0x7E5 | Slave to master / master to slave |  | Layer Setting Services |

The predefined connection set provides four PDOs per direction and one SDO channel per node. Extra PDOs require dynamic COB-ID assignment through the PDO communication parameters.

---

### Network Management (NMT)

NMT controls the lifecycle of each node through a state machine.

**NMT state machine**

```mermaid
stateDiagram-v2
    [*] --> Initialisation: Power on / reset
    Initialisation --> PreOperational: Boot-up message sent (COB-ID 0x700 + node-ID, 1 byte 0x00)
    PreOperational --> Operational: NMT Start (0x01)
    Operational --> PreOperational: NMT Enter Pre-operational (0x80)
    PreOperational --> Stopped: NMT Stop (0x02)
    Operational --> Stopped: NMT Stop (0x02)
    Stopped --> PreOperational: NMT Enter Pre-operational (0x80)
    Stopped --> Operational: NMT Start (0x01)
    Operational --> Initialisation: Reset node / reset communication
    PreOperational --> Initialisation: Reset node / reset communication
    Stopped --> Initialisation: Reset node / reset communication
```

**Services available per state**

| Service | Initialisation | Pre-operational | Operational | Stopped |
| --- | --- | --- | --- | --- |
| NMT |  | Yes | Yes | Yes |
| Heartbeat / boot-up | Boot-up only | Yes | Yes | Yes |
| SDO |  | Yes | Yes |  |
| PDO |  |  | Yes |  |
| SYNC / TIME / EMCY |  | Yes | Yes |  |

**NMT command frame**

The NMT command is sent with COB-ID 0x000 and two data bytes:

| Byte | Content |
| --- | --- |
| 0 | Command specifier |
| 1 | Target node-ID (0 = all nodes) |

| Command specifier | Meaning |
| --- | --- |
| 0x01 | Start remote node (go to Operational) |
| 0x02 | Stop remote node |
| 0x80 | Enter Pre-operational |
| 0x81 | Reset node (full application reset) |
| 0x82 | Reset communication (reinitialize communication parameters) |

**Example: Start all nodes**



```
COB-ID 0x000, DLC 2, data: 01 00
```

**Output**: every node on the bus transitions to Operational and may now send and receive PDOs.

**Error control: heartbeat versus node guarding**

- **Heartbeat** (preferred): each node periodically sends a 1-byte state message on 0x700 + node-ID at the interval in object 0x1017. Consumers monitor with timeouts configured in 0x1016. It works without polling and produces less bus load.
- **Node guarding** (legacy): the NMT master polls each node with a remote frame (RTR); the node replies with its state and a toggle bit. Because CAN FD has no remote frames, node guarding is not available there, so heartbeat is used.

State values in heartbeat and guarding messages: 0x00 boot-up, 0x04 stopped, 0x05 operational, 0x7F pre-operational.

---

### Service Data Objects (SDO)

SDOs provide **client/server** access to any OD entry. They are used for configuration and diagnostic data, not for time-critical process data.

- Each SDO transfer is confirmed: the client sends a request on 0x600 + node-ID and the server replies on 0x580 + node-ID.
- The request addresses the target entry with the 16-bit index and 8-bit sub-index.
- Data of any size can be transferred, using several transfer types.

| Transfer type | Data size | Description |
| --- | --- | --- |
| **Expedited** | up to 4 bytes | Data fits in the request/response frame itself (one request, one response) |
| **Segmented** | more than 4 bytes | Initiate frame, then a series of 7-byte segments with toggle bit, each acknowledged |
| **Block** | large blocks | Optional; groups of up to 127 segments are sent with a single acknowledgement, with optional CRC, for higher throughput |

Each frame is 8 bytes. The first byte (the command specifier) encodes the transfer type and the number of valid bytes.

**Expedited upload/download frame layout (client request)**

| Byte | 0 | 1 | 2 | 3 | 4 to 7 |
| --- | --- | --- | --- | --- | --- |
| Content | Command specifier | Index low | Index high | Sub-index | Data (little endian) |

For an expedited **download** (client writes to server), the command specifier is `0x2F`, `0x2B`, `0x27`, or `0x23` for 1, 2, 3, or 4 data bytes; the server confirms with `0x60`. For an expedited **upload** (client reads), the client sends `0x40` and the server replies with `0x4F`, `0x4B`, `0x47`, or `0x43` for 1, 2, 3, or 4 bytes. An error is reported with the abort command specifier `0x80` and a 32-bit abort code.

**Example: Read the device type (0x1000, sub-index 0) from node 5**

Request:



```
COB-ID 0x605, DLC 8: 40 00 10 00 00 00 00 00
```

Response (device profile 402, drive, with additional info 0x0002):



```
COB-ID 0x585, DLC 8: 43 00 10 00 92 01 02 00
```

The data bytes `92 01 02 00` are little endian, giving 0x00020192 (profile number 0x0192 = 402 in the lower 16 bits, additional information 0x0002 in the upper 16 bits).

**Example: Set the producer heartbeat time (0x1017) to 1000 ms on node 5**



```
COB-ID 0x605, DLC 8: 2B 17 10 00 E8 03 00 00
```

The command specifier 0x2B means an expedited download of 2 bytes, and `E8 03` is 0x03E8 = 1000. The server acknowledges with:



```
COB-ID 0x585, DLC 8: 60 17 10 00 00 00 00 00
```

**SDO abort codes** (examples)

| Abort code | Meaning |
| --- | --- |
| 0x05030000 | Toggle bit not alternated |
| 0x05040001 | Command specifier not valid or unknown |
| 0x06010000 | Unsupported access to an object |
| 0x06010001 | Attempt to read a write-only object |
| 0x06010002 | Attempt to write a read-only object |
| 0x06020000 | Object does not exist in the object dictionary |
| 0x06040041 | Object cannot be mapped to the PDO |
| 0x06090011 | Sub-index does not exist |
| 0x08000000 | General error |

---

### Process Data Objects (PDO)

PDOs carry real-time process data with **no protocol overhead**: the CAN frame data field carries only mapped data, and the meaning of the bytes is fixed by the mapping configuration. PDOs use the **producer/consumer** model and are unconfirmed.

#### PDO Mapping

Each PDO has up to 8 bytes of data (classical CAN). The **mapping parameter** objects (0x1600+ for RPDOs, 0x1A00+ for TPDOs) list which OD objects occupy which bit positions.

Each mapping entry is a 32-bit value:

| Bits 31 to 16 | Bits 15 to 8 | Bits 7 to 0 |
| --- | --- | --- |
| Index | Sub-index | Length in bits |

**Example: TPDO1 mapping for a drive**

Map the statusword (0x6041, 16 bits) and actual position (0x6064, 32 bits) into TPDO1 (mapping object 0x1A00):

| Sub-index | Value | Meaning |
| --- | --- | --- |
| 0x00 | 2 | Two mapped objects |
| 0x01 | 0x60410010 | Index 0x6041, sub-index 0x00, 16 bits |
| 0x02 | 0x60640020 | Index 0x6064, sub-index 0x00, 32 bits |

The resulting TPDO data field is 6 bytes: bytes 0 to 1 = statusword, bytes 2 to 5 = actual position, both little endian.

**Reconfiguring a PDO mapping (required order)**

1. Set the PDO to invalid: write bit 31 of the COB-ID in the communication parameter (for example 0x1800 sub-index 1) to 1.
2. Set sub-index 0 of the mapping object to 0.
3. Write each mapping entry to sub-indices 1 to n.
4. Set sub-index 0 of the mapping object to n.
5. Set the PDO valid by clearing bit 31 of the COB-ID.

The node should be in Pre-operational when remapping. It cannot be remapped in Operational in most implementations.

#### PDO Communication Parameters

The communication parameter record (for example 0x1800 for TPDO1) contains:

| Sub-index | Name | Description |
| --- | --- | --- |
| 0x01 | COB-ID | CAN identifier; bit 31 = PDO invalid, bit 30 = RTR not allowed |
| 0x02 | Transmission type | Trigger behavior (see below) |
| 0x03 | Inhibit time | Minimum interval between consecutive transmissions, in units of 100 µs |
| 0x05 | Event timer | Maximum interval for event-driven transmission, in ms |
| 0x06 | SYNC start value | Optional delay counter for synchronous PDOs |

#### Transmission Types

| Value | Behavior |
| --- | --- |
| 0 | Synchronous, acyclic: sent on SYNC only if the mapped data changed |
| 1 to 240 | Synchronous, cyclic: sent every n-th SYNC |
| 241 to 251 | Reserved |
| 252 | Synchronous, RTR only: data sampled on SYNC, sent on request |
| 253 | Asynchronous, RTR only: sent on remote request |
| 254 | Asynchronous, manufacturer-specific event |
| 255 | Asynchronous, device-profile-specific event |

**Example: Synchronous PDO exchange**

```mermaid
sequenceDiagram
    participant M as SYNC Producer / Master
    participant N1 as Node 1 (TPDO type 1)
    participant N2 as Node 2 (TPDO type 1)
    participant C as Controller (RPDO consumer)
    M->>N1: SYNC (0x080)
    M->>N2: SYNC (0x080)
    Note over N1,N2: Sample inputs at the SYNC instant
    N1->>C: TPDO1 (0x181)
    N2->>C: TPDO1 (0x182)
    Note over C: Data from both nodes represents the same time instant
```

Synchronous PDOs give a coherent snapshot across nodes (useful for multi-axis motion control), while asynchronous, event-driven PDOs minimize bus load and latency for sporadic data.

---

### Emergency (EMCY) Messages

An emergency message is sent by a device when an internal error occurs. It uses COB-ID 0x080 + node-ID (configurable in 0x1014) and has 8 bytes:

| Byte | Content |
| --- | --- |
| 0 to 1 | Emergency error code (EEC), for example 0x2310 for a current fault |
| 2 | Error register (copy of object 0x1001) |
| 3 to 7 | Manufacturer-specific error information |

Common emergency error code groups:

| EEC range | Category |
| --- | --- |
| 0x0000 | Error reset / no error |
| 0x1000 | Generic error |
| 0x2000 to 0x2FFF | Current |
| 0x3000 to 0x3FFF | Voltage |
| 0x4000 to 0x4FFF | Temperature |
| 0x5000 to 0x5FFF | Device hardware |
| 0x6000 to 0x6FFF | Device software |
| 0x8000 to 0x8FFF | Monitoring / communication (for example 0x8130 heartbeat/life guard error) |
| 0xFF00 to 0xFFFF | Device-specific |

Emergencies are sent once per error event, not repeatedly; when all errors clear, the device sends an emergency with error code 0x0000. The history is stored in object 0x1003.

---

### Electronic Data Sheet (EDS), DCF, and Tooling

CiA 306 defines an INI-style text format that describes an OD.

| File type | Purpose |
| --- | --- |
| **EDS** (Electronic Data Sheet) | Describes the capabilities and default OD of a device type; supplied by the manufacturer |
| **DCF** (Device Configuration File) | An EDS extended with the configured values of a specific device instance (node-ID, PDO mapping, bit rate) |
| **XDD** (XML Device Description) | XML-based successor defined in CiA 311 |

**Example: EDS excerpt for object 0x1017**

```ini
[1017]
ParameterName=Producer heartbeat time
ObjectType=0x7
DataType=0x0006
AccessType=rw
DefaultValue=0
PDOMapping=0
```

Here `DataType=0x0006` denotes UNSIGNED16 and `ObjectType=0x7` denotes a VAR object. The EDS lets configuration tools display, validate, and set parameters without hardcoded device knowledge.

---

### Boot-Up Sequence

The minimal CANopen boot-up sequence:

1. The node powers up and initializes hardware, communication, and the OD.
2. It sends the **boot-up message** (COB-ID 0x700 + node-ID, one data byte 0x00) and enters Pre-operational.
3. A configuration master (or the node itself, if pre-configured) uses **SDO** to configure PDO mapping, heartbeat, and application parameters.
4. The NMT master sends **Start remote node** (0x000: 01 nn).
5. The node enters Operational; PDO exchange begins, and the heartbeat continues.

CiA 302 defines a more detailed **network boot-up** procedure with a configuration manager that verifies identity objects (0x1018), downloads firmware, and applies stored configurations.

---

### Implementation Examples

#### Linux SocketCAN Traffic with can-utils

```bash
# Bring up the interface at 500 kbit/s
sudo ip link set can0 type can bitrate 500000
sudo ip link set can0 up

# Start all nodes (NMT command)
cansend can0 000#0100

# Read device type of node 5 (SDO expedited upload)
cansend can0 605#4000100000000000

# Monitor traffic
candump can0
```

**Output** (example):



```
  can0  705   [1]  00               # boot-up message from node 5
  can0  605   [8]  40 00 10 00 00 00 00 00
  can0  585   [8]  43 00 10 00 92 01 02 00
  can0  185   [6]  37 02 10 27 00 00  # TPDO1 from node 5
  can0  705   [1]  05               # heartbeat, Operational
```

#### Python with python-canopen

```python
import canopen

network = canopen.Network()
network.connect(channel="can0", interface="socketcan", bitrate=500000)

# Load OD from an EDS file
node = network.add_node(5, "device.eds")

# SDO access by name and by index
print("Device type:", hex(node.sdo[0x1000].raw))
node.sdo["Producer heartbeat time"].raw = 1000

# Configure TPDO1 mapping
node.nmt.state = "PRE-OPERATIONAL"
node.tpdo.read()
node.tpdo[1].clear()
node.tpdo[1].add_variable("Statusword")
node.tpdo[1].add_variable("Position actual value")
node.tpdo[1].trans_type = 254
node.tpdo[1].event_timer = 100
node.tpdo[1].enabled = True
node.tpdo.save()

node.nmt.state = "OPERATIONAL"
network.disconnect()
```

**Output** (example):



```
Device type: 0x20192
```

The library API (`python-canopen`) and object names depend on the EDS file and library version.

#### C Structure Sketch of an Object Dictionary Entry

```c
#include <stdint.h>

typedef struct {
    uint16_t index;
    uint8_t  subindex;
    uint8_t  attr;       /* bit flags: read, write, PDO-mappable, persistent */
    uint8_t  type;       /* CANopen data type code */
    uint16_t length;     /* size in bytes */
    void    *data;       /* pointer to backing variable */
} od_entry_t;

static uint16_t heartbeat_ms = 1000;

static const od_entry_t od[] = {
    { 0x1017, 0x00, 0x03 /* rw */, 0x06 /* UNSIGNED16 */, 2, &heartbeat_ms },
    /* additional entries sorted by index for binary search */
};
```

Open-source stacks such as CANopenNode, Lely CANopen, and CANfestival use generated OD tables of this form. The exact API varies by stack.

---

### Design Guidelines

1. **Keep node-IDs unique** and documented; duplicate node-IDs cause COB-ID collisions and bus errors.
2. **Use heartbeat rather than node guarding**, particularly in new designs.
3. **Prefer PDOs for cyclic process data and SDOs for configuration**; SDO traffic on a busy network competes with PDO priority (SDO COB-IDs are numerically higher than PDO COB-IDs, so PDOs win arbitration).
4. **Plan COB-ID allocation** for time-critical data by assigning lower IDs to more urgent objects, given that the priority is set by the identifier.
5. **Budget bus load** using worst-case stuffed frame length, and limit periodic traffic. Use inhibit times and event timers to prevent PDO flooding.
6. **Use SYNC-triggered PDOs** where multiple values must be sampled at the same instant.
7. **Store configuration persistently** using object 0x1010 and verify with 0x1018 identity checks at boot.
8. **Ship an accurate EDS** with every device so integrators can configure it without vendor-specific tools.
9. **Follow the applicable device profile** (for example CiA 402 for drives) to keep devices interchangeable.
10. **Set the bit rate and sample point per CiA guidance** (commonly 87.5% sample point) and use the same values network-wide.

---

### Troubleshooting

| Symptom | Likely cause | Action |
| --- | --- | --- |
| No boot-up message | Wrong bit rate, missing termination, or node not powered | Check bit rate on all nodes, verify 120 Ω termination at both bus ends |
| Node stays Pre-operational | No NMT Start command | Send NMT Start (0x000: 01 nn) or configure auto-start |
| PDO not received | Node not Operational; COB-ID or mapping mismatch between TPDO and RPDO | Check NMT state and matching COB-IDs and mapping |
| SDO abort 0x06020000 | Index does not exist | Check the EDS and the device's actual OD |
| SDO abort 0x06010002 | Writing a read-only object | Check the attribute in the EDS |
| SDO abort 0x06040041 | Object not PDO-mappable | Choose a mappable object or a different design |
| SDO timeout | Wrong node-ID, node not in Pre-operational or Operational, or bus overloaded | Verify node-ID and NMT state; reduce load |
| Heartbeat error (EMCY 0x8130) | Producer stopped or consumer timeout too short | Check the producer state and 0x1016 timeout values |
| Bus flooded | PDO inhibit time or event timer not set | Configure inhibit time or lengthen the event timer |
| Values changing after power cycle | Parameters not stored | Write `save` to object 0x1010 |

**Diagnostic techniques**

1. Capture traffic with `candump` or a CAN analyzer that decodes CANopen COB-IDs.
2. Check the heartbeat of each node to identify silent or reset nodes.
3. Read object 0x1001 and 0x1003 for the error register and history.
4. Inspect TEC/REC to detect physical-layer problems separately from protocol problems.

---

**Conclusion**

CANopen builds a standardized application layer on CAN around the Object Dictionary, a uniform index and sub-index addressed database that defines everything a device exposes. Communication services follow from that model: NMT manages node states, SDOs provide confirmed access to any OD entry for configuration, PDOs deliver mapped process data without overhead, SYNC coordinates sampling, EMCY reports faults, and Heartbeat monitors node presence. The predefined connection set derives priority from the function code in each COB-ID, while EDS and DCF files make devices self-describing for tools. Device profiles such as CiA 402 add standardized behavior on top, giving multi-vendor interoperability.

**Related Topics**

- CANopen SDO protocol details (segmented and block transfer)
- CANopen PDO mapping and communication parameters
- CANopen NMT, heartbeat, and node guarding
- CANopen device profiles: CiA 401, CiA 402, CiA 404
- CANopen network boot-up and configuration manager (CiA 302)
- Layer Setting Services (CiA 305)
- EDS, DCF, and XDD device description files (CiA 306, CiA 311)
- CANopen FD (CiA 1301)
- CANopen open-source stacks: CANopenNode, Lely CANopen, CANfestival
- CAN physical layer and bit timing for CANopen networks
- CAN FD protocol and CAN XL overview