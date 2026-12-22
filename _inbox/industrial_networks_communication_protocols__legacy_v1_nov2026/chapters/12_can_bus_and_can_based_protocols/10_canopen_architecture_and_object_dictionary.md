## CANopen Architecture and Object Dictionary


CANopen is a higher-layer protocol and device-profile framework built on top of CAN. It is standardized as **CiA 301** (application layer and communication profile, also published as EN 50325-4) and maintained by CAN in Automation (CiA). CAN itself defines only the physical layer and the data link layer (ISO 11898-1 and ISO 11898-2). CANopen adds addressing, process data exchange, configuration, network management, synchronization, and error supervision, so devices from different vendors can interoperate. The central abstraction that ties all of this together is the **Object Dictionary (OD)**: a structured, indexed table that describes everything a device exposes to the network.

> Index ranges, COB-ID defaults, and protocol details below follow CiA 301 (version 4.2.0 is commonly cited) and related CiA specifications. Behavior varies with the specification version, the device profile, and the vendor implementation, so always consult the device's EDS/DCF and manual.

---

### Position in the OSI Model

CANopen occupies the application layer (layer 7) above the CAN data link and physical layers.

| OSI layer | CANopen stack element |
| --- | --- |
| Application (7) | CANopen application layer and communication profile (CiA 301), device profiles (CiA 4xx), application profiles |
| Data link (2) | CAN data link layer (ISO 11898-1): framing, arbitration, error detection |
| Physical (1) | ISO 11898-2 high-speed transceiver; CiA 303-1 recommends cabling and connector pinouts |

```mermaid
flowchart TD
    subgraph APP[Application Layer]
        DP[Device Profile - CiA 401 / 402 / 404 / 406 ...]
        OD[Object Dictionary]
    end
    subgraph COMM[Communication Profile - CiA 301]
        SDO[SDO Service]
        PDO[PDO Service]
        NMT[NMT Service]
        SYNC[SYNC / TIME / EMCY]
        HB[Heartbeat / Node Guarding]
    end
    subgraph DLL[CAN Data Link Layer - ISO 11898-1]
        FRAME[11-bit CAN-ID framing, arbitration, CRC, ACK]
    end
    subgraph PHY[Physical Layer - ISO 11898-2]
        BUS[CAN_H / CAN_L differential bus]
    end
    DP --> OD
    OD --> SDO
    OD --> PDO
    OD --> NMT
    OD --> SYNC
    OD --> HB
    SDO --> FRAME
    PDO --> FRAME
    NMT --> FRAME
    SYNC --> FRAME
    HB --> FRAME
    FRAME --> BUS
```

---

### Architectural Concepts

#### Communication Model

CANopen supports two communication models:

- **Master/slave:** used by NMT (network management), where one NMT master controls the state of slave nodes. SDO transfers are also client/server in nature.
- **Producer/consumer:** used by PDO, SYNC, EMCY, TIME, and Heartbeat. A producer broadcasts a message and any number of consumers may receive it, so no explicit request is required.

#### Device Model

A CANopen device is logically divided into three parts:

1. **Communication** (the communication interface): implements the CAN services (SDO, PDO, NMT, SYNC, EMCY, HB) and moves data between the bus and the OD.
2. **Object Dictionary:** the interface between communication and application. Every externally visible parameter and data item is an OD entry.
3. **Application:** the device function itself (motor control, I/O, sensing), which reads and writes OD entries.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 420" width="800" height="420" role="img">
<title>CANopen Device Model (svg_diagram)</title>
<rect x="0" y="0" width="800" height="420" fill="#ffffff" stroke="#999999" />
<text x="400" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">CANopen Device Model (svg_diagram)</text>
<rect x="40" y="60" width="720" height="320" fill="#f8f9fa" stroke="#333333" stroke-width="2" />
<text x="400" y="82" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">CANopen Device</text>
<rect x="70" y="110" width="200" height="230" fill="#eaf2f8" stroke="#333333" stroke-width="2" />
<text x="170" y="135" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Communication</text>
<text x="170" y="165" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">SDO server/client</text>
<text x="170" y="190" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">PDO (TPDO / RPDO)</text>
<text x="170" y="215" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">NMT slave state machine</text>
<text x="170" y="240" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">SYNC / TIME / EMCY</text>
<text x="170" y="265" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Heartbeat / Guarding</text>
<rect x="300" y="110" width="200" height="230" fill="#fef5e7" stroke="#333333" stroke-width="2" />
<text x="400" y="135" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Object Dictionary</text>
<text x="400" y="165" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">0x1000-0x1FFF Communication</text>
<text x="400" y="190" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">0x2000-0x5FFF Manufacturer</text>
<text x="400" y="215" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">0x6000-0x9FFF Device profile</text>
<text x="400" y="240" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Index / Sub-index addressing</text>
<text x="400" y="265" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Type, access, mapping</text>
<rect x="530" y="110" width="200" height="230" fill="#eafaf1" stroke="#333333" stroke-width="2" />
<text x="630" y="135" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Application</text>
<text x="630" y="165" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Drive control / I/O</text>
<text x="630" y="190" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Sensor processing</text>
<text x="630" y="215" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Device profile logic</text>
<line x1="270" y1="225" x2="300" y2="225" stroke="#333333" stroke-width="2" />
<line x1="500" y1="225" x2="530" y2="225" stroke="#333333" stroke-width="2" />
<line x1="170" y1="340" x2="170" y2="375" stroke="#333333" stroke-width="2" />
<text x="170" y="395" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">CAN bus</text>
<line x1="70" y1="375" x2="270" y2="375" stroke="#333333" stroke-width="3" />
</svg>

#### Profile Hierarchy

| Level | Specification | Purpose |
| --- | --- | --- |
| Application layer and communication profile | CiA 301 | Defines services, protocols, and the OD structure common to all devices |
| Framework / extensions | CiA 302 (programmable devices, network management), CiA 305 (layer setting services, LSS), CiA 306 (electronic data sheet specification), CiA 309 (TCP/IP gateway) | Network-level features and tooling |
| Recommendations | CiA 303 (cabling, connectors, LED indicators, SI units) | Physical and indication conventions |
| Device profiles | CiA 401 (generic I/O), CiA 402 (drives and motion control), CiA 404 (measuring devices and closed-loop controllers), CiA 406 (encoders), CiA 408 (hydraulic drives), and others | Standardized OD contents and behavior per device class |
| Application profiles | CiA 4xx families such as lift, building door, and so on | Behavior for a whole application area |

---

### Object Dictionary Fundamentals

#### Concept

The OD is an ordered grouping of **objects** that can be accessed through a network in a predefined manner. Each object is addressed by a 16-bit **index** (hexadecimal 0x0000 to 0xFFFF) and, for structured objects, an 8-bit **sub-index** (0x00 to 0xFF). A given (index, sub-index) pair identifies exactly one data element within a node.

Every node has its own OD, so the same index on two different nodes refers to two independent entries. The OD is the contract between a device and the rest of the network: it defines what exists, what type it has, whether it can be read or written, and whether it can be mapped into a PDO.

#### Object Dictionary Index Map

| Index range | Contents |
| --- | --- |
| 0x0000 | Not used |
| 0x0001–0x001F | Static data types (for example BOOLEAN, INTEGER8–64, UNSIGNED8–64, REAL32/64, VISIBLE_STRING, OCTET_STRING, DOMAIN) |
| 0x0020–0x003F | Complex data types (for example PDO_COMMUNICATION_PARAMETER, PDO_MAPPING, SDO_PARAMETER, IDENTITY) |
| 0x0040–0x005F | Manufacturer-specific complex data types |
| 0x0060–0x007F | Device-profile-specific static data types |
| 0x0080–0x009F | Device-profile-specific complex data types |
| 0x00A0–0x0FFF | Reserved |
| 0x1000–0x1FFF | **Communication profile area** (CiA 301) |
| 0x2000–0x5FFF | **Manufacturer-specific profile area** |
| 0x6000–0x9FFF | **Standardized device profile area** (first logical device) |
| 0xA000–0xAFFF | Standardized interface profile area (CiA 4xx) |
| 0xB000–0xBFFF | Standardized gateway profile area (CiA 309 and related) |
| 0xC000–0xFFFF | Reserved |

For multi-axis or multi-function devices, the 0x6000–0x9FFF area is repeated at fixed offsets (commonly 0x800 per additional logical device, as in CiA 402's multi-axis addressing). Exact offsets are defined per profile.

#### Object Codes

Each OD entry has an **object code** describing its structure:

| Object code | Name | Description |
| --- | --- | --- |
| 0x02 | DOMAIN | Large block of variable-length data (for example firmware images) |
| 0x05 | DEFTYPE | A simple data type definition |
| 0x06 | DEFSTRUCT | A complex data type definition (record structure) |
| 0x07 | VAR | A single value of a defined type |
| 0x08 | ARRAY | Multiple data fields of the same type, where sub-index 0 holds the number of entries |
| 0x09 | RECORD | Multiple data fields of different types, where sub-index 0 holds the highest sub-index supported |

#### Attributes of an Entry

Every OD entry (each sub-index) carries a set of attributes:

| Attribute | Meaning |
| --- | --- |
| Index / Sub-index | Address of the entry |
| Name | Human-readable parameter name |
| Object code | VAR, ARRAY, or RECORD |
| Data type | For example UNSIGNED16, INTEGER32, REAL32, VISIBLE_STRING |
| Access type | `ro` (read-only), `wo` (write-only), `rw` (read/write), `rwr` (read/write on process input), `rww` (read/write on process output), `const` (constant) |
| PDO mapping | Whether the entry may be mapped into a PDO (yes/no, optionally restricted) |
| Default value | Value after reset or power-up unless a stored value overrides it |
| Value range | Allowed minimum and maximum |
| Storage / persistence | Whether the value is saved to non-volatile memory (see Store/Restore parameters) |

#### Addressing Notation

An entry is written as `index:sub-index` or `index sub`. For example, `0x1017:00` refers to the Producer Heartbeat Time, and `0x1018:01` refers to the Vendor-ID inside the Identity Object.

---

### Communication Profile Area (0x1000–0x1FFF)

This region contains objects defined by CiA 301 that every conforming node implements (mandatory entries) or may implement (optional entries).

#### Key Entries

| Index | Name | Object code | Data type | Typical access | Notes |
| --- | --- | --- | --- | --- | --- |
| 0x1000 | Device type | VAR | UNSIGNED32 | ro | Low 16 bits = device profile number (for example 402); high 16 bits = additional info |
| 0x1001 | Error register | VAR | UNSIGNED8 | ro | Bit field: generic, current, voltage, temperature, communication, device-profile-specific, reserved, manufacturer-specific |
| 0x1002 | Manufacturer status register | VAR | UNSIGNED32 | ro | Optional |
| 0x1003 | Pre-defined error field | ARRAY | UNSIGNED32 | ro (sub 0 rw) | Error history; sub 0 holds count, writing 0 clears |
| 0x1005 | COB-ID SYNC message | VAR | UNSIGNED32 | rw | Defaults to 0x80; bit 30 selects whether the node generates SYNC |
| 0x1006 | Communication cycle period | VAR | UNSIGNED32 | rw | SYNC period in µs |
| 0x1008 | Manufacturer device name | VAR | VISIBLE_STRING | const | Optional |
| 0x1009 | Manufacturer hardware version | VAR | VISIBLE_STRING | const | Optional |
| 0x100A | Manufacturer software version | VAR | VISIBLE_STRING | const | Optional |
| 0x100C | Guard time | VAR | UNSIGNED16 | rw | Node guarding, in ms |
| 0x100D | Life time factor | VAR | UNSIGNED8 | rw | Node guarding multiplier |
| 0x1010 | Store parameters | ARRAY | UNSIGNED32 | rw | Write signature `save` (0x65766173) to a sub-index to store |
| 0x1011 | Restore default parameters | ARRAY | UNSIGNED32 | rw | Write signature `load` (0x64616F6C) to restore defaults |
| 0x1012 | COB-ID time stamp object | VAR | UNSIGNED32 | rw | TIME message |
| 0x1014 | COB-ID EMCY | VAR | UNSIGNED32 | rw | Defaults to 0x80 + Node-ID |
| 0x1015 | Inhibit time EMCY | VAR | UNSIGNED16 | rw | In multiples of 100 µs |
| 0x1016 | Consumer heartbeat time | ARRAY | UNSIGNED32 | rw | Each sub-index monitors one node: bits 23–16 = Node-ID, bits 15–0 = time in ms |
| 0x1017 | Producer heartbeat time | VAR | UNSIGNED16 | rw | In ms; 0 disables the heartbeat |
| 0x1018 | Identity object | RECORD | IDENTITY | ro | Sub 1 Vendor-ID, sub 2 Product code, sub 3 Revision number, sub 4 Serial number |
| 0x1019 | Synchronous counter overflow value | VAR | UNSIGNED8 | rw | Optional SYNC counter |
| 0x1020 | Verify configuration | ARRAY | UNSIGNED32 | rw | Configuration date/time |
| 0x1029 | Error behavior | ARRAY | UNSIGNED8 | rw | Defines the NMT state reached on communication errors |
| 0x1200–0x127F | SDO server parameter | RECORD | SDO_PARAMETER | ro/rw | Index 0x1200 is the default SDO server |
| 0x1280–0x12FF | SDO client parameter | RECORD | SDO_PARAMETER | rw | One per remote server |
| 0x1400–0x15FF | RPDO communication parameter | RECORD | PDO_COMM_PARAM | rw | Up to 512 RPDOs |
| 0x1600–0x17FF | RPDO mapping parameter | RECORD | PDO_MAPPING | rw | Mapped entries for each RPDO |
| 0x1800–0x19FF | TPDO communication parameter | RECORD | PDO_COMM_PARAM | rw | Up to 512 TPDOs |
| 0x1A00–0x1BFF | TPDO mapping parameter | RECORD | PDO_MAPPING | rw | Mapped entries for each TPDO |

#### Mandatory Entries

CiA 301 specifies a minimal set that every compliant device must provide: **0x1000 (Device type)**, **0x1001 (Error register)**, and **0x1018 (Identity object)** in current versions, along with the SDO server parameters implicitly through default behavior and a heartbeat or guarding mechanism. Older versions treated 0x1000, 0x1001, and 0x1018 together with guard time/life time (0x100C, 0x100D) as mandatory. [Inference] Exact mandatory sets depend on the specification version, so confirm against the version a given device claims to follow.

#### The Identity Object (0x1018)

```text
0x1018:00  Number of entries            UNSIGNED8   ro   (4)
0x1018:01  Vendor-ID                    UNSIGNED32  ro   (assigned by CiA)
0x1018:02  Product code                 UNSIGNED32  ro
0x1018:03  Revision number              UNSIGNED32  ro
0x1018:04  Serial number                UNSIGNED32  ro
```

The Vendor-ID is assigned by CAN in Automation, so no two companies share one. The combination of vendor, product, revision, and serial is used by layer setting services (LSS) to address unconfigured nodes.

---

### Manufacturer-Specific and Device Profile Areas

#### Manufacturer-Specific Area (0x2000–0x5FFF)

Vendors place proprietary configuration, tuning, and diagnostic parameters here. Contents are entirely vendor-defined, so documentation (EDS) is essential. Examples include PID gains, calibration constants, and internal status words.

#### Standardized Device Profile Area (0x6000–0x9FFF)

Device profiles standardize this area so that equivalent devices from different vendors are interchangeable. Examples:

| Profile | Index | Name |
| --- | --- | --- |
| CiA 401 (generic I/O) | 0x6000 | Read digital input 8-bit |
| CiA 401 | 0x6200 | Write digital output 8-bit |
| CiA 401 | 0x6401 | Read analog input 16-bit |
| CiA 401 | 0x6411 | Write analog output 16-bit |
| CiA 402 (drives) | 0x6040 | Controlword |
| CiA 402 | 0x6041 | Statusword |
| CiA 402 | 0x6060 | Modes of operation |
| CiA 402 | 0x6061 | Modes of operation display |
| CiA 402 | 0x6064 | Position actual value |
| CiA 402 | 0x607A | Target position |
| CiA 402 | 0x606C | Velocity actual value |
| CiA 402 | 0x60FF | Target velocity |

---

### Predefined Connection Set and COB-IDs

#### COB-ID Structure

CANopen uses the standard 11-bit CAN identifier (CAN 2.0A) by default. The identifier is called a **COB-ID** (Communication Object Identifier). It is divided into a 4-bit **function code** and a 7-bit **Node-ID**, which supports Node-IDs 1 to 127.

$$\text{COB-ID}=(\text{function code}\ll 7)+\text{Node-ID}$$

| Bits 10–7 | Bits 6–0 |
| --- | --- |
| Function code | Node-ID (1–127) |

Because CAN arbitration gives priority to lower identifiers, the function code also sets message priority. NMT, SYNC, and EMCY messages win arbitration over PDO and SDO traffic.

#### Default COB-IDs

| Object | Function code | COB-ID (hex) | Direction | Notes |
| --- | --- | --- | --- | --- |
| NMT | 0000 | 0x000 | Master → all | Node control commands |
| SYNC | 0001 | 0x080 | Producer → all | Same default COB-ID as EMCY base |
| EMCY | 0001 | 0x080 + Node-ID | Node → all | Emergency message |
| TIME | 0010 | 0x100 | Producer → all | Time-of-day stamp |
| TPDO1 | 0011 | 0x180 + Node-ID | Node → master |  |
| RPDO1 | 0100 | 0x200 + Node-ID | Master → node |  |
| TPDO2 | 0101 | 0x280 + Node-ID | Node → master |  |
| RPDO2 | 0110 | 0x300 + Node-ID | Master → node |  |
| TPDO3 | 0111 | 0x380 + Node-ID | Node → master |  |
| RPDO3 | 1000 | 0x400 + Node-ID | Master → node |  |
| TPDO4 | 1001 | 0x480 + Node-ID | Node → master |  |
| RPDO4 | 1010 | 0x500 + Node-ID | Master → node |  |
| SDO (tx, server → client) | 1011 | 0x580 + Node-ID | Server → client | Response |
| SDO (rx, client → server) | 1100 | 0x600 + Node-ID | Client → server | Request |
| NMT error control | 1110 | 0x700 + Node-ID | Node → master | Heartbeat or node-guarding reply |
| LSS | 1111 | 0x7E4 (slave → master), 0x7E5 (master → slave) |  | Layer setting services |

PDO direction naming is from the **device's** point of view: a **TPDO** is transmitted by the device, and an **RPDO** is received by the device. Only the first four PDOs of each direction have predefined COB-IDs, and further PDOs must be assigned in the OD (via 0x1400/0x1800 communication parameters).

**Example**

For a node with Node-ID 5:

```text
Heartbeat      : 0x700 + 5 = 0x705
SDO request    : 0x600 + 5 = 0x605
SDO response   : 0x580 + 5 = 0x585
TPDO1          : 0x180 + 5 = 0x185
RPDO1          : 0x200 + 5 = 0x205
EMCY           : 0x080 + 5 = 0x085
```

---

### Network Management (NMT)

#### NMT State Machine

Each node implements an NMT state machine that determines which communication services are active.

| State | SDO | PDO | NMT commands | Heartbeat / boot-up | EMCY / SYNC / TIME |
| --- | --- | --- | --- | --- | --- |
| Initialisation | No | No | No | Boot-up message sent at end | No |
| Pre-operational | Yes | No | Yes | Yes | Yes |
| Operational | Yes | Yes | Yes | Yes | Yes |
| Stopped | No | No | Yes | Yes (heartbeat/guarding only) | No |

```mermaid
stateDiagram-v2
    [*] --> Initialisation: Power on / hardware reset
    Initialisation --> PreOperational: Automatic after init, boot-up message sent
    PreOperational --> Operational: NMT Start (0x01)
    Operational --> PreOperational: NMT Enter Pre-operational (0x80)
    PreOperational --> Stopped: NMT Stop (0x02)
    Operational --> Stopped: NMT Stop (0x02)
    Stopped --> Operational: NMT Start (0x01)
    Stopped --> PreOperational: NMT Enter Pre-operational (0x80)
    Operational --> Initialisation: Reset node (0x81) / Reset communication (0x82)
    PreOperational --> Initialisation: Reset node (0x81) / Reset communication (0x82)
    Stopped --> Initialisation: Reset node (0x81) / Reset communication (0x82)
```

After power-up, the node passes through initialisation, sends a **boot-up message** (COB-ID 0x700 + Node-ID, one data byte of 0x00), and enters Pre-operational automatically. The NMT master (or a configuration tool) then moves nodes to Operational, which enables PDO exchange.

#### NMT Command Frame

An NMT command is sent with COB-ID 0x000 and two data bytes:

| Byte | Content |
| --- | --- |
| 0 | Command specifier (CS) |
| 1 | Target Node-ID (0 = all nodes) |

| CS | Command |
| --- | --- |
| 0x01 | Start remote node |
| 0x02 | Stop remote node |
| 0x80 | Enter pre-operational |
| 0x81 | Reset node (application and communication parameters reset) |
| 0x82 | Reset communication (communication parameters reset) |

**Example**

Start all nodes, then start only node 5:

```text
ID: 0x000  DLC: 2  Data: 01 00       (Start all nodes)
ID: 0x000  DLC: 2  Data: 01 05       (Start node 5)
```

#### Error Control: Heartbeat and Node Guarding

**Heartbeat** (preferred): each node periodically sends a one-byte message on 0x700 + Node-ID whose byte 0 holds its NMT state. The interval is set in 0x1017. Consumers configure 0x1016 to monitor producers and raise an error if a heartbeat is missed.

| Byte value | NMT state |
| --- | --- |
| 0x00 | Boot-up |
| 0x04 | Stopped |
| 0x05 | Operational |
| 0x7F | Pre-operational |

**Node guarding** (legacy): the NMT master polls a node with a remote transmission request (RTR) on 0x700 + Node-ID, and the node replies with its state plus a toggle bit (bit 7) that alternates on every reply. Guard time (0x100C) and life time factor (0x100D) define the timeout. Because it depends on RTR frames, heartbeat is recommended in modern designs, and CAN FD does not support RTR frames in the same way. [Inference] Use of RTR-based guarding is therefore discouraged for new designs.

---

### Service Data Objects (SDO)

#### Purpose

SDOs provide **client/server access to any OD entry** of a remote node. They are used for configuration, parameterization, and non-time-critical data transfer. An SDO transfer uses two CAN identifiers (request and response), and the protocol is confirmed: every request elicits a response, or an abort message.

#### Transfer Types

| Transfer type | Data size | Description |
| --- | --- | --- |
| Expedited | 1–4 bytes | Data fit in the initiate message itself, requiring one request and one response |
| Segmented | More than 4 bytes | Initiate message announces the transfer, then data are sent in 7-byte segments with a toggle bit |
| Block | Large (for example firmware) | Groups of up to 127 segments are acknowledged together for efficiency |

#### Expedited SDO Frames

An expedited frame has this 8-byte structure:

| Byte | Content |
| --- | --- |
| 0 | Command byte (CCS/SCS + flags) |
| 1–2 | Object index (little-endian) |
| 3 | Sub-index |
| 4–7 | Data (little-endian), unused bytes ignored |

**Command byte for expedited download (write) request:**

| Bits 7–5 | Bit 4 | Bits 3–2 (n) | Bit 1 (e) | Bit 0 (s) |
| --- | --- | --- | --- | --- |
| ccs = 1 | reserved | Number of bytes without data | e = 1 (expedited) | s = 1 (size indicated) |

Common write command bytes:

| Data size | Command byte |
| --- | --- |
| 1 byte | 0x2F |
| 2 bytes | 0x2B |
| 3 bytes | 0x27 |
| 4 bytes | 0x23 |

Read (upload) request: command byte `0x40`, with index and sub-index and zero data.

Server responses:

| Response | Command byte |
| --- | --- |
| Download (write) confirmed | 0x60 |
| Upload (read) expedited, 1 byte | 0x4F |
| Upload (read) expedited, 2 bytes | 0x4B |
| Upload (read) expedited, 3 bytes | 0x47 |
| Upload (read) expedited, 4 bytes | 0x43 |
| Abort | 0x80 |

**Example**

Read the Device type (0x1000:00) from node 5, then write the Producer heartbeat time (0x1017:00) to 1000 ms (0x03E8):

```text
Read request   : ID 0x605  DLC 8  Data: 40 00 10 00 00 00 00 00
Read response  : ID 0x585  DLC 8  Data: 43 00 10 00 92 01 02 00   (device type 0x00020192)

Write request  : ID 0x605  DLC 8  Data: 2B 17 10 00 E8 03 00 00
Write response : ID 0x585  DLC 8  Data: 60 17 10 00 00 00 00 00
```

The index 0x1017 appears as bytes `17 10` and the value 0x03E8 as `E8 03`, because multi-byte fields are little-endian.

#### SDO Abort Codes

When a request fails, the server answers with an abort frame (command byte 0x80) whose data bytes 4–7 contain a 32-bit abort code. Frequently seen codes:

| Abort code | Meaning |
| --- | --- |
| 0x05030000 | Toggle bit not alternated |
| 0x05040000 | SDO protocol timed out |
| 0x05040001 | Client/server command specifier not valid or unknown |
| 0x06010000 | Unsupported access to an object |
| 0x06010001 | Attempt to read a write-only object |
| 0x06010002 | Attempt to write a read-only object |
| 0x06020000 | Object does not exist in the object dictionary |
| 0x06040041 | Object cannot be mapped to the PDO |
| 0x06040042 | Number and length of mapped objects exceed PDO length |
| 0x06070010 | Data type does not match, length of service parameter does not match |
| 0x06090011 | Sub-index does not exist |
| 0x06090030 | Value range of parameter exceeded (write access) |
| 0x08000000 | General error |
| 0x08000020 | Data cannot be transferred or stored to the application |
| 0x08000022 | Data cannot be transferred because of the present device state |

---

### Process Data Objects (PDO)

#### Purpose

PDOs carry **real-time process data** with minimal overhead. A PDO uses one CAN frame with up to 8 data bytes and has no protocol overhead: the meaning of every byte is fixed in advance by **PDO mapping** in the OD. PDOs use the producer/consumer model and are unconfirmed.

#### PDO Communication Parameters (0x1400+ for RPDO, 0x1800+ for TPDO)

| Sub-index | Name | Description |
| --- | --- | --- |
| 0x00 | Highest sub-index supported | Typically 5 (or 6) |
| 0x01 | COB-ID | Bit 31 = PDO invalid (1) or valid (0); bit 30 = RTR not allowed; remainder = COB-ID |
| 0x02 | Transmission type | See table below |
| 0x03 | Inhibit time | Minimum time between transmissions, in multiples of 100 µs (TPDO) |
| 0x04 | Reserved |  |
| 0x05 | Event timer | Maximum time between transmissions, in ms (TPDO), or deadline monitor (RPDO) |
| 0x06 | SYNC start value | Optional |

#### Transmission Types (sub-index 0x02)

| Value | Behavior |
| --- | --- |
| 0 | Synchronous, acyclic: sent on the next SYNC only if the data changed (event-triggered) |
| 1–240 | Synchronous, cyclic: sent on every n-th SYNC |
| 241–251 | Reserved |
| 252 | Synchronous, RTR-only: data sampled on SYNC, sent on request |
| 253 | Asynchronous, RTR-only: sent on request |
| 254 | Asynchronous, manufacturer-specific event |
| 255 | Asynchronous, device-profile-specific event |

The SYNC message (COB-ID 0x080, usually no data) lets several nodes sample inputs and apply outputs at the same instant, which is important for coordinated motion.

#### PDO Mapping Parameters (0x1600+ for RPDO, 0x1A00+ for TPDO)

Sub-index 0 holds the **number of mapped objects** (0 to 8 in classic CAN, depending on sizes). Each following sub-index is a 32-bit mapping entry:

| Bits 31–16 | Bits 15–8 | Bits 7–0 |
| --- | --- | --- |
| OD index of the mapped object | OD sub-index of the mapped object | Length in bits |

$$\text{Mapping entry}=(\text{index}\ll 16)\;|\;(\text{sub-index}\ll 8)\;|\;\text{length in bits}$$

The sum of the mapped lengths must not exceed 64 bits (the classic CAN frame payload). Mapping is typically changed only in Pre-operational state and, for PDOs, requires the following sequence.

**Example**

Map the CiA 402 Statusword (0x6041:00, 16 bits) and Position actual value (0x6064:00, 32 bits) into TPDO1 of node 5, transmitting on every SYNC:

```text
1. Disable the PDO:       write 0x1800:01 = 0x80000185       (bit 31 set)
2. Clear mapping:         write 0x1A00:00 = 0
3. Map entry 1:           write 0x1A00:01 = 0x60410010       (index 6041, sub 00, 16 bits)
4. Map entry 2:           write 0x1A00:02 = 0x60640020       (index 6064, sub 00, 32 bits)
5. Set mapped count:      write 0x1A00:00 = 2
6. Set transmission type: write 0x1800:02 = 1                (every SYNC)
7. Re-enable the PDO:     write 0x1800:01 = 0x00000185       (bit 31 cleared)
```

The resulting TPDO1 frame has COB-ID 0x185 and a 6-byte payload:

```text
ID: 0x185  DLC: 6  Data: [SW_lo SW_hi POS_b0 POS_b1 POS_b2 POS_b3]
```

#### Dynamic and Static Mapping

- **Static mapping:** the mapping is fixed by the manufacturer and cannot be changed (sub-index 0 of the mapping object is read-only).
- **Variable mapping:** the integrator can change which objects are mapped, within the rules above and subject to each object's "mappable" attribute.

---

### Other Communication Objects

#### SYNC

SYNC is a producer/consumer broadcast with COB-ID 0x080 (configurable in 0x1005). The producer period is set in 0x1006 (in µs). An optional counter (0x1019) lets PDOs trigger every n-th SYNC. SYNC enables deterministic, simultaneous sampling and actuation across nodes.

#### Emergency (EMCY)

When an internal error occurs, a node sends an EMCY message on 0x080 + Node-ID with 8 bytes:

| Bytes | Content |
| --- | --- |
| 0–1 | Emergency error code (little-endian) |
| 2 | Error register (copy of 0x1001) |
| 3–7 | Manufacturer-specific error field |

Some commonly used error code classes:

| Code range | Meaning |
| --- | --- |
| 0x0000 | Error reset or no error |
| 0x1000 | Generic error |
| 0x2000–0x2FFF | Current |
| 0x3000–0x3FFF | Voltage |
| 0x4000–0x4FFF | Temperature |
| 0x5000–0x5FFF | Device hardware |
| 0x6000–0x6FFF | Device software |
| 0x8100–0x81FF | Communication (for example 0x8110 CAN overrun, 0x8120 error passive, 0x8130 life guard/heartbeat error, 0x8140 recovered from bus-off) |
| 0x8200–0x82FF | Protocol error |
| 0xFF00–0xFFFF | Device-specific |

The error is also stored in the pre-defined error field (0x1003).

#### TIME Stamp

The TIME object (default COB-ID 0x100) distributes the time of day as a 6-byte value: milliseconds after midnight (28 bits) and days since 1 January 1984 (16 bits). Consumers use it to align local clocks.

#### Layer Setting Services (LSS)

LSS (CiA 305) lets a master assign **Node-ID** and **bit rate** to nodes that do not yet have one, using the Identity object (vendor, product, revision, serial) to select a unique node. This is useful when many identical devices share a bus.

---

### Electronic Data Sheets: EDS, DCF, and XDD

Configuration tools depend on machine-readable descriptions of a device's OD (CiA 306).

| File | Meaning | Content |
| --- | --- | --- |
| **EDS** (Electronic Data Sheet) | Generic description of a device type | Entries, defaults, data types, mappability |
| **DCF** (Device Configuration File) | Configured instance of a device | EDS content plus actual Node-ID, bit rate, and parameter values |
| **XDD** (XML Device Description) | XML-based equivalent (CiA 311, ISO 15745-based) | Same information in XML |

**Example**

A fragment of an EDS file (INI format):

```text
[1017]
ParameterName=Producer heartbeat time
ObjectType=0x7
DataType=0x0006
AccessType=rw
DefaultValue=0
PDOMapping=0

[1018]
ParameterName=Identity object
ObjectType=0x9
SubNumber=5

[1018sub0]
ParameterName=Number of entries
ObjectType=0x7
DataType=0x0005
AccessType=ro
DefaultValue=4
PDOMapping=0

[1018sub1]
ParameterName=Vendor-ID
ObjectType=0x7
DataType=0x0007
AccessType=ro
DefaultValue=0x00000000
PDOMapping=0
```

Data type codes in an EDS are the OD data-type indices: 0x0001 BOOLEAN, 0x0002 INTEGER8, 0x0003 INTEGER16, 0x0004 INTEGER32, 0x0005 UNSIGNED8, 0x0006 UNSIGNED16, 0x0007 UNSIGNED32, 0x0008 REAL32, 0x0009 VISIBLE_STRING, 0x000F DOMAIN.

---

### Storing and Restoring Parameters

Parameters changed over the network normally live in RAM. To make them persistent:

1. Write the ASCII signature `save` (0x65766173) to the appropriate sub-index of **0x1010**:
   - Sub 1: save all parameters
   - Sub 2: save communication parameters
   - Sub 3: save application parameters
   - Sub 4–127: manufacturer-specific groups
2. The node writes the values to non-volatile memory and applies them at the next reset.

To restore factory settings, write `load` (0x64616F6C) to **0x1011**, then reset the node (NMT command 0x81 or power cycle). Without the exact signature, the node returns SDO abort code 0x08000020 or similar, which protects against accidental writes.

**Example**

```text
Save all parameters on node 5:
  Request : ID 0x605  Data: 23 10 10 01 73 61 76 65     (writes 0x65766173 to 0x1010:01)
  Response: ID 0x585  Data: 60 10 10 01 00 00 00 00
```

---

### Typical Startup Sequence (Boot-Up Procedure)

```mermaid
sequenceDiagram
    participant N as Node (ID 5)
    participant M as NMT Master
    N->>M: Boot-up message (0x705, data 0x00)
    Note over N: Pre-operational
    M->>N: SDO read 0x1000 / 0x1018 (identify device)
    M->>N: SDO write 0x1017 (producer heartbeat time)
    M->>N: SDO write PDO communication and mapping parameters
    M->>N: SDO write 0x1010 (optional: store parameters)
    M->>N: NMT Start remote node (0x000: 01 05)
    Note over N: Operational
    N-->>M: Heartbeat (0x705, 0x05) periodically
    N-->>M: TPDOs (0x185 ...) per transmission type
    M-->>N: RPDOs (0x205 ...)
```

---

### Practical Implementation Examples

#### Linux SocketCAN and can-utils

**Example**

```bash
# Bring up the interface at 500 kbit/s
sudo ip link set can0 type can bitrate 500000
sudo ip link set can0 up

# Start all nodes (NMT command)
cansend can0 000#0100

# SDO read of 0x1000:00 from node 5
cansend can0 605#4000100000000000

# SDO write of 1000 ms to heartbeat producer time (0x1017:00)
cansend can0 605#2B1710 00E80300

# Monitor traffic
candump can0
```

The `cansend` byte string must not contain spaces, so the heartbeat write is entered as `605#2B171000E8030000`.

#### Python with python-canopen

```python
import canopen

network = canopen.Network()
network.connect(channel="can0", interface="socketcan", bitrate=500000)

# Add a node using its EDS (the EDS defines names and data types)
node = network.add_node(5, "device.eds")

# Read via SDO using index/sub-index
device_type = node.sdo[0x1000].raw
vendor_id = node.sdo[0x1018][1].raw
print(f"Device type: 0x{device_type:08X}, vendor: 0x{vendor_id:08X}")

# Write the heartbeat producer time (ms)
node.sdo[0x1017].raw = 1000

# Configure TPDO1 mapping
node.tpdo.read()  # load current configuration from the node
node.tpdo[1].clear()
node.tpdo[1].add_variable(0x6041, 0)  # Statusword
node.tpdo[1].add_variable(0x6064, 0)  # Position actual value
node.tpdo[1].trans_type = 1           # every SYNC
node.tpdo[1].enabled = True
node.tpdo.save()                      # write configuration to the node

# Start the node
node.nmt.state = "OPERATIONAL"

# Read mapped values received in the TPDO
node.tpdo[1].wait_for_reception(timeout=1.0)
print(node.tpdo[1]["Statusword"].raw)

network.disconnect()
```

[Unverified] Method names and keyword arguments can differ between python-canopen releases, so check the installed version's documentation.

---

### Designing an Object Dictionary

A practical procedure for building the OD of a new device:

1. **Choose the profile.** Start from the relevant CiA device profile (for example 401 for I/O, 402 for drives) so standard entries are present with standard indices.
2. **Include mandatory communication objects.** Provide 0x1000, 0x1001, 0x1018, heartbeat (0x1017), and SDO server support.
3. **Add application data.** Place standardized parameters in 0x6000+ and vendor extras in 0x2000–0x5FFF.
4. **Set attributes carefully.** Mark access type, mappability, and ranges. Only genuinely real-time values should be mappable.
5. **Define default PDO mappings.** Provide sensible defaults so the device works with few SDO writes.
6. **Add persistence.** Support 0x1010/0x1011 for parameters that must survive power cycles.
7. **Produce an EDS.** Generate it with a tool (for example CANopen Editor, libedssharp, or vendor tooling) and validate it.
8. **Test.** Check each entry with SDO reads and writes, verify abort codes for invalid accesses, and run conformance tests.

#### Open-Source Stacks

| Stack | Language | Notes |
| --- | --- | --- |
| CANopenNode | C | Portable, widely used on microcontrollers; OD generated from EDS |
| CANopen Linux (CANopenNode port) | C | Runs over SocketCAN |
| python-canopen | Python | Master and tooling oriented |
| Lely CANopen | C / C++ | Master and slave, EDS/DCF support |
| CANfestival | C | Older stack, historically popular |

Stack features and maintenance status change over time, so check each project's repository for current status.

---

### Comparison with Related Protocols

| Feature | CANopen | SAE J1939 | DeviceNet |
| --- | --- | --- | --- |
| Identifier | 11-bit COB-ID (function code + Node-ID) | 29-bit (priority, PGN, source address) | 11-bit with MAC-ID |
| Data model | Object Dictionary (index/sub-index) | Parameter Group Numbers and SPNs | Object model (class, instance, attribute) |
| Configuration | SDO, EDS/DCF | Mostly fixed by PGN definitions; address claiming | Explicit messaging, EDS |
| Typical use | Machine automation, drives, medical, lifts | Heavy vehicles and engines | Factory-floor devices (ODVA) |
| Governing body | CAN in Automation | SAE | ODVA |

---

### Common Pitfalls

- **Duplicate Node-IDs:** two nodes with the same ID produce colliding COB-IDs and corrupted behavior. Use unique IDs or LSS.
- **PDOs in the wrong state:** PDOs are only exchanged in Operational. Check the NMT state if no process data appear.
- **Mapping errors:** mapped lengths exceeding 64 bits, mapping non-mappable objects, or changing mapping while the PDO is valid cause SDO abort codes 0x06040041/0x06040042 or 0x06010002.
- **Little-endian mistakes:** both indexes and data in SDO frames are little-endian, so 0x1017 appears as `17 10`.
- **Forgetting to enable heartbeat:** a producer time of 0 in 0x1017 means no heartbeat, so supervision silently does nothing.
- **Unsaved configuration:** parameters written by SDO are lost at reset unless stored via 0x1010.
- **Bus load from PDOs:** unmanaged event-driven PDOs can flood the bus. Use inhibit time and event timer parameters.
- **Using node guarding with CAN FD or newer designs:** prefer heartbeat.

---

**Key Points**

- CANopen (CiA 301, EN 50325-4) is an application layer and communication profile above CAN, using the producer/consumer and client/server models.
- The **Object Dictionary** is the core abstraction: a 16-bit index and 8-bit sub-index address every parameter, with defined type, access rights, default value, and PDO mappability.
- Index ranges partition the OD: 0x1000–0x1FFF communication profile, 0x2000–0x5FFF manufacturer-specific, 0x6000–0x9FFF standardized device profile.
- The predefined connection set derives COB-IDs from a function code and a Node-ID (1–127), and the identifier also sets priority.
- **NMT** controls node states (Initialisation, Pre-operational, Operational, Stopped), and heartbeat (0x1017/0x1016) provides error control.
- **SDO** gives confirmed access to any OD entry for configuration, while **PDO** gives fast, unconfirmed, pre-mapped process data transfer with configurable transmission types.
- **EDS/DCF/XDD** files describe the OD in machine-readable form so tools can configure devices without hand-coded knowledge.

**Conclusion**

CANopen turns a raw CAN bus into a structured, interoperable automation network. The Object Dictionary provides a uniform, self-describing interface to every device, while the communication objects (NMT, SDO, PDO, SYNC, EMCY, heartbeat) supply the services needed for configuration, real-time exchange, synchronization, and supervision. Mastering OD indexing, COB-ID assignment, and PDO mapping is the key to commissioning and troubleshooting CANopen systems efficiently.

**Related Topics**

- CANopen PDO mapping and transmission types in depth
- SDO segmented and block transfer protocols
- CANopen NMT master design and boot-up procedures (CiA 302)
- CiA 402 drive profile state machine and operating modes
- CiA 401 generic I/O profile
- EDS, DCF, and XDD file authoring and tooling
- Layer Setting Services (LSS) for Node-ID and bit-rate assignment
- CANopen FD (CiA 1301) and its changes to PDO and SDO handling
- CANopen safety (EN 50325-5, CANopen Safety)
- CANopen conformance testing and diagnostic tools
- Comparison of CANopen, SAE J1939, and DeviceNet