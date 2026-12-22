## CANopen and DeviceNet


### Introduction

**CANopen** and **DeviceNet** are two higher-layer protocols that run on top of the **Controller Area Network (CAN)** data link layer. CAN itself (ISO 11898) defines only the physical and data link layers: bit timing, framing, arbitration (lowest identifier wins), error detection, and fault confinement. It does not define identifier allocation, node states, data types, or configuration. Both protocols fill that gap, but with very different philosophies and ecosystems.

- **CANopen** (CiA 301, maintained by CAN in Automation, CiA) is an open application layer and profile framework. It is widely used for servo drives, motion controllers, I/O modules, encoders, medical devices, and mobile robot subsystems. It is built around an **object dictionary**, **PDO** (process data) and **SDO** (configuration) services, and **NMT** (network management).
- **DeviceNet** is an application layer based on the **Common Industrial Protocol (CIP)**, specified and managed by ODVA. It is used for device-level networking in North American factory automation (sensors, push-button stations, drives, valve manifolds, barcode readers). It is built around a **CIP object model**, **connections** (explicit and I/O messaging), and a **predefined master/slave connection set**.

> Parameters, identifiers, timing values, object indices, and library behavior described here vary by specification edition, vendor implementation, and tool version. DeviceNet specifications are published by ODVA and CANopen specifications by CiA, and both should be consulted for normative detail. Validate configurations on real hardware. Nothing here replaces a safety assessment.

**Key Points**

- Both protocols use CAN as the transport, but they are **not interoperable** with each other on one bus. They define different identifier schemes, state machines, and semantics. Mixing them on one physical segment is not a supported practice.
- CANopen is **object-dictionary centric** and uses a 4-bit function code plus a 7-bit node ID in the 11-bit identifier. DeviceNet is **CIP-object centric** and uses a partitioned 11-bit identifier divided into message groups, with a 6-bit MAC ID.
- DeviceNet is limited to 64 nodes and three fixed data rates (125, 250, 500 kbit/s). CANopen supports up to 127 nodes and a wider range of bit rates (10 kbit/s to 1 Mbit/s).
- DeviceNet is closely associated with the CIP family (EtherNet/IP, ControlNet, CompoNet). CANopen is associated with device profiles (CiA 401 I/O, CiA 402 drives and motion control, CiA 417 lifts, CiA 418/419 batteries and chargers) and is also extended to CAN FD (CANopen FD, CiA 1301).

---

### CAN Foundations Relevant to Both Protocols

A short refresher on **Controller Area Network (CAN)**: a multi-master broadcast bus in which every frame carries an identifier that names the *content* and sets its *priority* (lower numeric identifier means higher priority). Arbitration is non-destructive and bitwise, using a wired-AND bus with dominant (0) and recessive (1) levels. Classical CAN frames carry 0 to 8 data bytes. Both protocols exploit this by encoding message type and sender into the identifier.

| CAN Property | Consequence for the Application Layer |
| --- | --- |
| Identifier-based priority | Protocol must allocate identifier ranges so urgent traffic gets low identifiers |
| 8-byte payload limit (classical CAN) | Larger transfers need segmentation (SDO segmented/block transfer, DeviceNet fragmentation) |
| Broadcast bus | Producer/consumer models fit naturally (PDO, DeviceNet I/O connections) |
| No source address in the frame | Sender identity is embedded in the identifier (node ID, MAC ID) |
| Automatic retransmission, error confinement | Network layer must handle bus-off and node recovery policy |
| Bit rate vs. length trade-off | Both protocols specify rate/length tables for installation |

---

### CANopen

#### Architecture Overview

CANopen standardizes how nodes describe themselves, communicate process data, exchange configuration data, and manage their lifecycle.

```mermaid
flowchart TD
    APP[Application and device profile, CiA 401, 402 and others] --> OD[Object dictionary]
    OD --> PDO[PDO: real-time process data]
    OD --> SDO[SDO: confirmed parameter access]
    OD --> SVC[Special services: SYNC, EMCY, TIME]
    NMT[NMT: node states and commands] --> PDO
    NMT --> SDO
    HB[Heartbeat and node guarding] --> NMT
    PDO --> CAN[CAN data link: ISO 11898-1]
    SDO --> CAN
    SVC --> CAN
    NMT --> CAN
    HB --> CAN
    CAN --> PHY[Physical layer: ISO 11898-2, 120 ohm terminated linear bus]
```

CANopen defines:

- **Communication profile** (CiA 301): object dictionary structure, communication objects, NMT, error control.
- **Application layer and framework** extensions (CiA 302 for programmable devices, network management, and configuration manager; CiA 303 for cabling, connectors, and indicator specification).
- **Device profiles** (CiA 4xx) that standardize the application objects of a device class.

#### Object Dictionary

Every node contains an **object dictionary (OD)**, a table of parameters addressed by a **16-bit index** and an **8-bit sub-index**. The OD is the single abstraction through which all configuration and process data is accessed.

| Index Range (hex) | Content |
| --- | --- |
| 0000 | Not used |
| 0001 to 001F | Static data types (BOOLEAN, INTEGER8, UNSIGNED32, and so on) |
| 0020 to 003F | Complex data types |
| 0040 to 005F | Manufacturer-specific complex data types |
| 0060 to 007F | Device-profile-specific static data types |
| 0080 to 009F | Device-profile-specific complex data types |
| 1000 to 1FFF | **Communication profile area** (CiA 301) |
| 2000 to 5FFF | **Manufacturer-specific area** |
| 6000 to 9FFF | **Standardized device profile area** (for example CiA 402 at 6000+) |
| A000 to AFFF | Standardized interface profile area |
| B000 to BFFF | Standardized gateway/network variables |
| C000 to FFFF | Reserved |

Selected mandatory and common communication-profile entries:

| Index | Object | Purpose |
| --- | --- | --- |
| 1000h | Device type | Identifies the device profile and type |
| 1001h | Error register | Bitfield summarizing active error classes |
| 1003h | Pre-defined error field | Error history |
| 1005h | COB-ID SYNC | Identifier and generate flag of the SYNC message |
| 1008h to 100Ah | Manufacturer device name, hardware version, software version | Identification strings |
| 1010h | Store parameters | Persist parameters to non-volatile memory (write signature) |
| 1011h | Restore default parameters | Restore factory settings |
| 1014h | COB-ID EMCY | Emergency message identifier |
| 1017h | Producer heartbeat time | Heartbeat period in milliseconds (0 disables) |
| 1018h | Identity object | Vendor ID, product code, revision number, serial number |
| 1200h to 127Fh | SDO server/client parameters | SDO channel identifiers |
| 1400h to 15FFh | RPDO communication parameters | Receive PDO identifier and transmission type |
| 1600h to 17FFh | RPDO mapping parameters | Which OD entries go into each receive PDO |
| 1800h to 19FFh | TPDO communication parameters | Transmit PDO identifier, transmission type, inhibit time, event timer |
| 1A00h to 1BFFh | TPDO mapping parameters | Which OD entries go into each transmit PDO |

An entry is typically written as `index:subindex`, for example `1017:00` for the producer heartbeat time.

**Electronic Data Sheet (EDS) and Device Configuration File (DCF).** An **EDS** is an INI-style text file (CiA 306) that describes a device type's object dictionary (supported objects, data types, access rights, default values). A **DCF** is an EDS with specific configured values for a particular node in a particular network. Configuration tools use EDS files to build the network and generate DCFs. [Unverified: file extensions and exact tool workflows differ between vendors.]

```ini
; Fragment of an EDS file (illustrative)
[DeviceInfo]
VendorName=Example Robotics
ProductName=Joint Drive 48V
BaudRate_500=1
SimpleBootUpSlave=1

[1017]
ParameterName=Producer heartbeat time
ObjectType=0x7
DataType=0x0006
AccessType=rw
DefaultValue=1000
PDOMapping=0

[6040]
ParameterName=Controlword
ObjectType=0x7
DataType=0x0006
AccessType=rww
PDOMapping=1
```

#### Identifier Allocation: Predefined Connection Set

The 11-bit identifier (COB-ID, communication object identifier) is divided into a **4-bit function code** (bits 10 to 7) and a **7-bit node ID** (bits 6 to 0). The function code determines both the object type and the priority, because lower function codes yield lower identifiers.

| Object | Function Code | COB-ID (hex) | Direction | Notes |
| --- | --- | --- | --- | --- |
| NMT | 0000 | 000 | Master to all | Network management commands |
| SYNC | 0001 | 080 | Producer to all | Synchronization trigger |
| EMCY | 0001 | 080 + node ID | Node to all | Emergency message |
| TIME | 0010 | 100 | Producer to all | Time stamp |
| TPDO1 | 0011 | 180 + node ID | Node to consumers | Default transmit PDO 1 |
| RPDO1 | 0100 | 200 + node ID | Producer to node | Default receive PDO 1 |
| TPDO2 | 0101 | 280 + node ID | Node to consumers |  |
| RPDO2 | 0110 | 300 + node ID | Producer to node |  |
| TPDO3 | 0111 | 380 + node ID | Node to consumers |  |
| RPDO3 | 1000 | 400 + node ID | Producer to node |  |
| TPDO4 | 1001 | 480 + node ID | Node to consumers |  |
| RPDO4 | 1010 | 500 + node ID | Producer to node |  |
| SDO (tx, server to client) | 1011 | 580 + node ID | Server to client | SDO response |
| SDO (rx, client to server) | 1100 | 600 + node ID | Client to server | SDO request |
| NMT error control | 1110 | 700 + node ID | Node to all | Heartbeat, boot-up, node guarding |
| LSS (CiA 305) | 1111 | 7E4 (slave), 7E5 (master) | Both | Layer setting services |

Naming convention: "TPDO" and "RPDO" are named from the **node's** point of view (transmit/receive). Node IDs 1 to 127 are valid. After the predefined connection set, PDO and other identifiers can be reconfigured in the OD for non-default allocation. The 29-bit extended identifier is not part of the standard CANopen specification. [Unverified: some vendors use it for proprietary extensions.]

The interplay of priorities is deliberate: NMT (000) and SYNC (080) win arbitration over everything else, PDOs carry process data at middle priority, SDOs (configuration traffic) have lower priority, and heartbeat has the lowest.

#### Network Management (NMT)

The **NMT** service controls node state. A single **NMT master** typically manages the network, and each node implements an **NMT slave** state machine.

```mermaid
stateDiagram-v2
    [*] --> Initialisation: power on or reset
    Initialisation --> PreOperational: boot-up message sent
    PreOperational --> Operational: NMT start
    Operational --> PreOperational: NMT enter pre-operational
    PreOperational --> Stopped: NMT stop
    Operational --> Stopped: NMT stop
    Stopped --> PreOperational: NMT enter pre-operational
    Stopped --> Operational: NMT start
    Operational --> Initialisation: NMT reset node or reset communication
    PreOperational --> Initialisation: NMT reset node or reset communication
    Stopped --> Initialisation: NMT reset node or reset communication
```

| State | SDO | PDO | NMT | Heartbeat | SYNC / EMCY / TIME |
| --- | --- | --- | --- | --- | --- |
| Initialisation | No | No | No | No | No |
| Pre-operational | Yes | No | Yes | Yes | Yes |
| Operational | Yes | **Yes** | Yes | Yes | Yes |
| Stopped | No | No | Yes | Yes | No |

[Unverified: in Stopped, some details of what may be sent vary by edition. Consult CiA 301 for the normative state table.]

**NMT command message.** COB-ID `000h`, 2 data bytes: command specifier and target node ID (0 means all nodes).

| Command Specifier (hex) | Meaning |
| --- | --- |
| 01 | Start remote node (go to Operational) |
| 02 | Stop remote node (go to Stopped) |
| 80 | Enter pre-operational |
| 81 | Reset node (full application reset) |
| 82 | Reset communication |



```
ID=000  DLC=2  data: 01 05     -> start node 5
ID=000  DLC=2  data: 01 00     -> start all nodes
ID=000  DLC=2  data: 81 05     -> reset node 5
```

**Boot-up message.** After initialization a node sends a one-byte message with value `00` on `700h + node ID`.

#### Error Control: Heartbeat and Node Guarding

Two mechanisms detect failed nodes:

| Mechanism | Operation | Notes |
| --- | --- | --- |
| **Heartbeat** (preferred) | A producer sends its NMT state periodically on `700h + node ID`. Consumers monitor and declare a timeout if no heartbeat arrives within their configured consumer time | Push-based, no remote frames, lower bus load |
| **Node guarding** (legacy) | Master polls each node with a remote frame, and the node answers with its state and a toggle bit. Both sides use a guard time and a life time factor | Uses remote transmission requests, more traffic, a single master supervises |

Heartbeat state byte values: `00` boot-up, `04` Stopped, `05` Operational, `7F` Pre-operational.

Configuration objects: producer heartbeat time at `1017:00` (UNSIGNED16 in milliseconds), consumer heartbeat times at `1016h`. A node should not use both heartbeat and node guarding at the same time.

A common timeout design rule is a consumer time of at least 2 to 3 times the producer period, so a single lost frame does not trigger a false failure. [Inference: this is a heuristic, not a requirement in the standard.]

#### Process Data Objects (PDO)

**PDOs** are the real-time process data channel. They are **unconfirmed**, use a **producer/consumer** model, and transport up to 8 bytes (classical CAN) mapped from OD entries. A PDO message carries only data, with no index/sub-index overhead, which makes it highly efficient.

**Communication parameters** (per PDO, at 1400h+ for RPDO and 1800h+ for TPDO):

| Sub-index | Field | Description |
| --- | --- | --- |
| 01 | COB-ID | Identifier plus control bits (bit 31: PDO invalid, bit 30: RTR not allowed) |
| 02 | Transmission type | When the PDO is sent or acted upon |
| 03 | Inhibit time | Minimum time between consecutive transmissions of a TPDO (units of 100 µs) |
| 05 | Event timer | Maximum time between transmissions in event-driven mode (milliseconds) |
| 06 | SYNC start value | For synchronous PDOs with a start offset |

**Transmission types**

| Type Value | Mode | Behavior |
| --- | --- | --- |
| 0 | Synchronous, acyclic | Sent on the next SYNC only if the data changed |
| 1 to 240 | Synchronous, cyclic | Sent every n-th SYNC |
| 252 | Synchronous, RTR only | Data sampled on SYNC, sent on remote request |
| 253 | Asynchronous, RTR only | Sent on remote request |
| 254 | Asynchronous, manufacturer-specific event | Sent on a device-internal event |
| 255 | Asynchronous, device-profile-specific event | Sent on a profile-defined event (for example, value change) |

[Unverified: RTR-based types are deprecated in newer editions. Prefer event-driven or SYNC-driven types in new designs.]

**PDO mapping** (at 1600h+ for RPDO and 1A00h+ for TPDO): sub-index 00 holds the **number of mapped objects**, and sub-index 01 and following each hold a 32-bit entry with this layout:

| Bits 31 to 16 | Bits 15 to 8 | Bits 7 to 0 |
| --- | --- | --- |
| Object index | Sub-index | Length in bits |

Example mapping of the CiA 402 Controlword (6040:00, 16 bits) and Target velocity (60FF:00, 32 bits) into RPDO1, which fills 6 bytes of the 8-byte frame:

| Mapping Entry | Value (hex) |
| --- | --- |
| 1600:00 (count) | 02 |
| 1600:01 | 6040 00 10 → `60400010` |
| 1600:02 | 60FF 00 20 → `60FF0020` |

**Reconfiguration order.** Mapping and communication parameters are typically changed with this procedure:

1. Put the node in Pre-operational (PDOs disabled).
2. Disable the PDO by setting bit 31 of the COB-ID entry.
3. Set mapping count (sub-index 00) to 0.
4. Write the new mapping entries.
5. Set mapping count to the new number of entries.
6. Re-enable the PDO by clearing bit 31 of the COB-ID.
7. Start the node (Operational).

Multi-byte values are transmitted **little-endian** (least significant byte first). A mapped 32-bit value `0x00001000` appears as bytes `00 10 00 00`.

**SYNC-driven operation.** The SYNC producer broadcasts a high-priority, data-free message (COB-ID 080h by default) at a fixed period (communication cycle period, `1006h`). Nodes sample inputs at SYNC and apply received outputs at SYNC, giving coordinated, time-coherent behavior across all nodes, such as the joints of an arm. Jitter in SYNC reception limits the achievable coherence, and a software SYNC producer on a general-purpose OS has timing jitter, so a hardware timer or a real-time task is preferred. [Inference: adequate jitter depends on the application.]

#### Service Data Objects (SDO)

**SDOs** provide **confirmed** access to any OD entry. Each transaction is a client request and a server response, so the client knows whether a read or write succeeded. SDOs are used for configuration, parameter upload and download, and diagnostics, not for real-time data.

Default SDO channel: client to server on `600h + node ID`, server to client on `580h + node ID`.

**Expedited transfer** (up to 4 bytes of data): one request/response pair.

Request byte 0 (command specifier) for downloads:

| Bits 7 to 5 (ccs) | Bit 4 | Bits 3 to 2 (n) | Bit 1 (e) | Bit 0 (s) |
| --- | --- | --- | --- | --- |
| 001 (initiate download) | reserved | number of unused bytes in data | expedited | size indicated |

Frame layout: byte 0 command, bytes 1 to 2 index (little-endian), byte 3 sub-index, bytes 4 to 7 data.

**Worked example: write the heartbeat time of node 5 to 1000 ms** (`1017:00`, UNSIGNED16, value `0x03E8`):

| Direction | CAN ID | Data (hex) | Meaning |
| --- | --- | --- | --- |
| Request | 605 | `2B 17 10 00 E8 03 00 00` | Download, expedited, 2 bytes (n=2), index 1017h, sub 00, value E8 03 |
| Response | 585 | `60 17 10 00 00 00 00 00` | Download confirmed |

Command byte `2B` = `0010 1011`: ccs=001, n=2 (so 2 bytes are valid), e=1, s=1.

**Worked example: read the device type (`1000:00`) of node 5:**

| Direction | CAN ID | Data (hex) | Meaning |
| --- | --- | --- | --- |
| Request | 605 | `40 00 10 00 00 00 00 00` | Initiate upload, index 1000h, sub 00 |
| Response | 585 | `43 00 10 00 92 01 02 00` | Expedited, 4 bytes, value `0x00020192` |

Response command `43` = `0100 0011`: scs=010 (initiate upload response), n=0, e=1, s=1. The device type `0x00020192` splits into additional information (upper 16 bits, 0002) and device profile number (lower 16 bits, 0x0192 = 402, the CiA 402 drive profile).

**Segmented transfer** is used for objects larger than 4 bytes: an initiate message is followed by repeated segment messages of up to 7 data bytes each, with a toggle bit that alternates per segment. **Block transfer** is an optional, more efficient mode for large data (for example firmware or configuration blocks), using sequence numbers and a CRC.

**SDO abort.** If a transfer fails, either side sends an abort frame (command specifier 4, `80h`) with a 32-bit abort code.

| Abort Code (hex) | Meaning |
| --- | --- |
| 0503 0000 | Toggle bit not alternated |
| 0504 0000 | SDO protocol timed out |
| 0601 0000 | Unsupported access to an object |
| 0601 0001 | Attempt to read a write-only object |
| 0601 0002 | Attempt to write a read-only object |
| 0602 0000 | Object does not exist in the object dictionary |
| 0604 0041 | Object cannot be mapped to the PDO |
| 0607 0010 | Data type does not match, length of service parameter does not match |
| 0609 0011 | Sub-index does not exist |
| 0609 0030 | Value range of parameter exceeded |
| 0800 0000 | General error |
| 0800 0020 | Data cannot be transferred or stored to the application |
| 0800 0022 | Data cannot be transferred because of the present device state |

**SDO throughput.** Each expedited SDO exchange takes two CAN frames for 4 bytes of payload, so SDO is far less efficient than PDO. Large parameter sets should be written during commissioning, not during motion.

#### SYNC, EMCY, and TIME

- **SYNC** (COB-ID default `080h`): a trigger without data for coordinated sampling and actuation (optionally with a counter byte in newer editions).
- **EMCY** (COB-ID `080h + node ID`, 8 bytes): sent once when an error occurs. Bytes 0 to 1 carry the **emergency error code**, byte 2 the **error register** (mirror of `1001h`), and bytes 3 to 7 manufacturer-specific information. A message with error code `0000` signals that the error condition was cleared. Error codes group by category (for example `1xxx` generic, `2xxx` current, `3xxx` voltage, `4xxx` temperature, `5xxx` device hardware, `6xxx` device software, `8xxx` monitoring including communication, `FFxx` device-specific). [Unverified: consult CiA 301 and the device manual for the full code list.]
- **TIME** (COB-ID default `100h`): broadcasts a time-of-day stamp (milliseconds since midnight and days since 1 January 1984), which is useful for coarse log correlation but not a substitute for precise clock synchronization.

#### Layer Setting Services (LSS, CiA 305)

**LSS** addresses a practical problem: how to assign node ID and bit rate to a device that has none yet, without DIP switches. A single LSS master communicates with LSS slaves on identifiers `7E5h` (master to slave) and `7E4h` (slave to master). Slaves are selected by their **identity object** (vendor ID, product code, revision, serial number), either **globally** (switch all nodes into configuration state) or **individually** (select a specific slave by identity, or **fast scan** to discover unconfigured nodes). After configuration the node ID and bit rate are stored and applied after reset.

#### CANopen Bit Rates and Cabling

CiA 301 specifies the standard bit rates and recommended maximum lengths (guidelines, since the actual limit depends on cable and topology):

| Bit Rate | Typical Maximum Length |
| --- | --- |
| 1 Mbit/s | about 25 m |
| 800 kbit/s | about 50 m |
| 500 kbit/s | about 100 m |
| 250 kbit/s | about 250 m |
| 125 kbit/s | about 500 m |
| 50 kbit/s | about 1000 m |
| 20 kbit/s | about 2500 m |
| 10 kbit/s | about 5000 m |

[Unverified: exact limits depend on stubs, transceivers, and sample point. Confirm per installation.] The physical layer is a terminated linear CAN bus with 120 Ω resistors at both ends and short stubs. The recommended connector and pin-out are specified in CiA 303-1 (for example, 9-pin D-sub and 5-pin open-style connectors). [Unverified: product-specific connectors differ.]

#### CANopen Device Profiles

| Profile | Domain |
| --- | --- |
| CiA 401 | Generic I/O modules (digital and analog inputs and outputs) |
| CiA 402 | **Drives and motion control** (servo drives, stepper drives, frequency inverters) |
| CiA 403 | Human machine interfaces |
| CiA 404 | Measuring devices and closed-loop controllers |
| CiA 406 | Encoders |
| CiA 408 | Hydraulic proportional valves and pumps |
| CiA 410 | Inclinometers |
| CiA 417 | Lift control systems |
| CiA 418, 419 | Battery modules and battery chargers |
| CiA 444, 445 | Sensor and IO profiles for specific domains [Unverified: confirm current numbers and titles] |

#### CiA 402 Drive Profile

CiA 402 is the most relevant profile for robotics. It defines a **device control state machine** driven by the **Controlword** (`6040h`), reported through the **Statusword** (`6041h`), and a set of **modes of operation** (`6060h` set, `6061h` read).

```mermaid
stateDiagram-v2
    [*] --> NotReadyToSwitchOn
    NotReadyToSwitchOn --> SwitchOnDisabled: automatic
    SwitchOnDisabled --> ReadyToSwitchOn: Shutdown
    ReadyToSwitchOn --> SwitchedOn: Switch on
    SwitchedOn --> OperationEnabled: Enable operation
    OperationEnabled --> SwitchedOn: Disable operation
    SwitchedOn --> ReadyToSwitchOn: Shutdown
    ReadyToSwitchOn --> SwitchOnDisabled: Disable voltage
    SwitchedOn --> SwitchOnDisabled: Disable voltage
    OperationEnabled --> SwitchOnDisabled: Disable voltage
    OperationEnabled --> QuickStopActive: Quick stop
    QuickStopActive --> SwitchOnDisabled: Disable voltage
    OperationEnabled --> FaultReactionActive: fault detected
    FaultReactionActive --> Fault: reaction complete
    Fault --> SwitchOnDisabled: Fault reset
```

Commonly used Controlword (`6040h`) values for state transitions:

| Command | Controlword (typical, hex) | Target State |
| --- | --- | --- |
| Shutdown | 0006 | Ready to switch on |
| Switch on | 0007 | Switched on |
| Enable operation | 000F | Operation enabled |
| Disable voltage | 0000 | Switch on disabled |
| Quick stop | 0002 | Quick stop active |
| Fault reset | 0080 (rising edge on bit 7) | Switch on disabled |

The **Statusword** (`6041h`) bits encode the state: for example, with the masked value `xxxx xxxx x01x 0111` meaning *operation enabled* (typically a low byte of `37h` with quick stop bit set). [Unverified: decode using the mask table in CiA 402 for your edition, since status bits include warning, remote, target reached, and internal limit flags.]

| Mode of Operation (`6060h`) | Value | Description |
| --- | --- | --- |
| Profile position | 1 | Point-to-point moves with drive-generated profile |
| Velocity | 2 | Velocity mode (vl) |
| Profile velocity | 3 | Velocity with profile |
| Profile torque | 4 | Torque with profile |
| Homing | 6 | Homing methods |
| Interpolated position | 7 | Streamed, interpolated target positions |
| Cyclic synchronous position (CSP) | 8 | Controller sends position setpoints each cycle |
| Cyclic synchronous velocity (CSV) | 9 | Controller sends velocity setpoints each cycle |
| Cyclic synchronous torque (CST) | 10 | Controller sends torque setpoints each cycle |

Key objects: Target position `607A`, Target velocity `60FF`, Target torque `6071`, Position actual value `6064`, Velocity actual value `606C`, Torque actual value `6077`, Profile velocity `6081`, Profile acceleration `6083`, Profile deceleration `6084`, Max profile velocity `607F`, Software position limit `607D`, Following error window `6065`.

**Typical PDO mapping for cyclic synchronous position (CSP):**

| PDO | Direction | Mapped objects | Frame bytes |
| --- | --- | --- | --- |
| RPDO1 | Master to drive | Controlword `6040:00` (16 bit), Target position `607A:00` (32 bit) | 6 |
| TPDO1 | Drive to master | Statusword `6041:00` (16 bit), Position actual `6064:00` (32 bit) | 6 |
| TPDO2 (optional) | Drive to master | Velocity actual `606C:00` (32 bit), Torque actual `6077:00` (16 bit) | 6 |

With SYNC-triggered PDOs, the master sends SYNC every cycle, drives apply the new target and report actual values, and a single bus can serve a limited number of axes depending on cycle time and bit rate (see the capacity calculation below).

#### CANopen Bus Capacity Calculation

For a CAN frame with $s$ data bytes (standard identifier), the nominal length without stuffing is $L = 34 + 8s + 13 = 47 + 8s$ bits, and the worst case with maximum stuffing is $L_{worst} = 47 + 8s + \lfloor (33 + 8s)/4 \rfloor$.

For a cyclic synchronous system with $N$ axes, each using one RPDO (6 bytes) and one TPDO (6 bytes) plus one SYNC (0 bytes), at 1 Mbit/s the worst-case cycle load is:

$$T_{cycle,min} = \frac{L_{SYNC,worst} + N\,(L_{RPDO,worst} + L_{TPDO,worst})}{f_{bit}}$$

For $s=6$: $L_{worst} = 47 + 48 + \lfloor 81/4 \rfloor = 95 + 20 = 115$ bits. For SYNC ($s=0$): $L_{worst} = 47 + \lfloor 33/4 \rfloor = 47 + 8 = 55$ bits.

```python
def can_bits_worst(data_bytes: int, extended: bool = False) -> int:
    g = 54 if extended else 34
    return g + 8 * data_bytes + 13 + (g + 8 * data_bytes - 1) // 4

def cycle_time_us(n_axes: int, bitrate: int, rpdo_bytes=6, tpdo_bytes=6) -> float:
    bits = can_bits_worst(0)                                   # SYNC
    bits += n_axes * (can_bits_worst(rpdo_bytes) + can_bits_worst(tpdo_bytes))
    return bits / bitrate * 1e6

for n in (2, 4, 6, 8):
    t = cycle_time_us(n, 1_000_000)
    print(f"{n} axes @ 1 Mbit/s: min cycle {t:7.1f} us  (max {1e6 / t:6.0f} Hz at 100% load)")
```

**Output**



```
2 axes @ 1 Mbit/s: min cycle   515.0 us  (max   1942 Hz at 100% load)
4 axes @ 1 Mbit/s: min cycle   975.0 us  (max   1026 Hz at 100% load)
6 axes @ 1 Mbit/s: min cycle  1435.0 us  (max    697 Hz at 100% load)
8 axes @ 1 Mbit/s: min cycle  1895.0 us  (max    522 Hz at 100% load)
```

These figures are theoretical limits at 100 percent load. Realistic designs leave substantial margin for EMCY, heartbeat, SDO, and retransmissions, so a 6-axis arm at a 1 kHz cycle on one classical CAN bus is infeasible, and splitting axes across buses, reducing cycle rate, or moving to CAN FD (CANopen FD) is common.

#### CANopen FD (CiA 1301)

CANopen FD adapts CANopen to CAN FD frames. Main differences: payloads up to 64 bytes (PDOs can carry many more mapped objects), a faster data phase, a new SDO format that supports larger transfers in one frame, and updated bit-rate and frame handling. Classical-only CAN controllers cannot coexist on a bus carrying FD frames. [Unverified: feature details and product availability are edition and vendor dependent.]

#### CANopen Software Examples

**Linux SocketCAN setup and raw access**

```bash
sudo ip link set can0 down
sudo ip link set can0 up type can bitrate 500000 restart-ms 100
candump -td can0

# Start node 5 (NMT start)
cansend can0 000#0105

# Expedited SDO write of heartbeat time 1000 ms (0x03E8) to node 5, object 1017:00
cansend can0 605#2B17100 0E8030000
```

The last frame must be written without a space in the payload:

```bash
cansend can0 605#2B171000E8030000
```

**Python with the `canopen` library**

```python
# pip install canopen
# API shown for canopen 2.x, check the installed version.
import canopen

network = canopen.Network()
network.connect(interface="socketcan", channel="can0", bitrate=500000)

node = network.add_node(5, "joint_drive.eds")     # EDS file describes the object dictionary

# NMT: bring node to pre-operational before configuration
node.nmt.state = "PRE-OPERATIONAL"

# SDO access by name or by index
print("device type :", hex(node.sdo[0x1000].raw))
node.sdo[0x1017].raw = 1000                       # producer heartbeat time, 1000 ms

# Configure TPDO1: mapped Statusword and Position actual value
node.tpdo.read()                                   # read current mapping from the node
node.tpdo[1].clear()
node.tpdo[1].add_variable(0x6041, 0)               # Statusword
node.tpdo[1].add_variable(0x6064, 0)               # Position actual value
node.tpdo[1].trans_type = 254                      # asynchronous, event driven
node.tpdo[1].event_timer = 10                      # at most every 10 ms
node.tpdo[1].enabled = True
node.tpdo.save()                                   # write the mapping to the node via SDO

# Start the node
node.nmt.state = "OPERATIONAL"

# Receive PDO updates
node.tpdo[1].wait_for_reception(timeout=1.0)
print("position:", node.tpdo[1]["Position actual value"].raw)

network.disconnect()
```

**Output** (illustrative)



```
device type : 0x20192
position: 183204
```

Names such as `"Position actual value"` come from the EDS file, and varying the EDS changes the available names. Mapping changes require the device to be in a state where PDO reconfiguration is allowed.

**CiA 402 enable sequence over SDO (conceptual, using the `canopen` library)**

```python
import time
import canopen

def enable_drive(node: canopen.RemoteNode, timeout: float = 2.0):
    cw, sw = node.sdo[0x6040], node.sdo[0x6041]

    def state_masked(mask, value):
        return (sw.raw & mask) == value

    def wait(mask, value):
        t_end = time.monotonic() + timeout
        while time.monotonic() < t_end:
            if state_masked(mask, value):
                return
            time.sleep(0.01)
        raise TimeoutError(f"state not reached, statusword=0x{sw.raw:04X}")

    if state_masked(0x004F, 0x0008):              # Fault
        cw.raw = 0x0080                           # fault reset
        time.sleep(0.05)
        cw.raw = 0x0000
    wait(0x004F, 0x0040)                          # Switch on disabled
    cw.raw = 0x0006                               # Shutdown
    wait(0x006F, 0x0021)                          # Ready to switch on
    cw.raw = 0x0007                               # Switch on
    wait(0x006F, 0x0023)                          # Switched on
    cw.raw = 0x000F                               # Enable operation
    wait(0x006F, 0x0027)                          # Operation enabled
```

Mask and value pairs above follow the commonly quoted statusword decoding, but confirm them with the CiA 402 edition and the drive manual. Always command a defined safe state (quick stop or disable) on communication loss.

**ROS 2 integration.** The `ros2_canopen` stack provides CANopen master functionality, device drivers (including CiA 402 proxy drivers), and lifecycle-managed nodes configured from a bus configuration file (`bus.yml`) that references EDS/DCF files. The `ros2_control` hardware interface layer is often used on top so that drives appear as joints. [Unverified: package structure and parameters differ across ROS 2 distributions and releases.]

---

### DeviceNet

#### Architecture Overview

**DeviceNet** adapts the **Common Industrial Protocol (CIP)**, an object-oriented protocol shared by EtherNet/IP, ControlNet, and CompoNet, to the CAN data link layer. CIP models every device as a collection of **objects**, each identified by class, instance, and attribute, and defines **services** (get, set, reset, and so on) that act on them. DeviceNet adds a physical layer that integrates **network power** into the cable, plus a connection model suited to master/slave I/O.

```mermaid
flowchart TD
    APP[Device profile: AC drive, discrete I/O, photoelectric sensor, and others] --> OBJ[CIP object model: Identity, Message Router, DeviceNet, Assembly, Connection, Parameter]
    OBJ --> MSG[Messaging: explicit and I/O connections]
    MSG --> CS[Predefined master/slave connection set and UCMM]
    CS --> CAN[CAN data link: ISO 11898-1, 11-bit identifiers]
    CAN --> PHY[Physical layer: trunk and drop cable, 24 V network power, 121 ohm termination]
```

#### Key Characteristics

| Property | DeviceNet |
| --- | --- |
| Specification owner | ODVA |
| Application layer | CIP |
| Maximum nodes | 64 (MAC IDs 0 to 63) |
| Data rates | 125, 250, 500 kbit/s |
| Data per I/O message | Up to 8 bytes per CAN frame, with fragmentation for larger data |
| Topology | Trunk and drop line (multi-drop, with limited T-taps), linear bus with branches |
| Cabling | Dedicated 5-wire cable: one twisted pair for signal (CAN_H, CAN_L), one pair for 24 V DC power and return, plus shield |
| Network power | 24 V DC (supply rated for the node loads, with bus current limits per cable type) |
| Termination | 121 Ω (1 percent tolerance) at both ends of the trunk |
| Addressing | 6-bit MAC ID (0 to 63) |
| Messaging | Explicit (request/response) and I/O (producer/consumer) |

DeviceNet supports **up to 64 nodes** including the master/scanner, which is a hard limit from the 6-bit MAC ID. DeviceNet does not use the CANopen function-code scheme. Instead, it partitions the 11-bit identifier into **message groups**.

#### Cabling and Physical Layer

| Parameter | Thick Cable | Thin Cable | Flat Cable |
| --- | --- | --- | --- |
| Typical use | Trunk line | Drop lines, short trunks | Trunk (flat media), special installations |
| Trunk length at 125 kbit/s | about 500 m | about 100 m | about 420 m |
| Trunk length at 250 kbit/s | about 250 m | about 100 m | about 200 m |
| Trunk length at 500 kbit/s | about 100 m | about 100 m | about 75 m |
| Maximum drop length | 6 m | 6 m | 6 m |
| Cumulative drop length at 125 kbit/s | 156 m | 156 m | 156 m |
| Cumulative drop length at 250 kbit/s | 78 m | 78 m | 78 m |
| Cumulative drop length at 500 kbit/s | 39 m | 39 m | 39 m |

[Unverified: the figures above reflect commonly published DeviceNet guidelines, and the exact limits depend on cable type and ODVA's current planning guide, so verify before installation.] Trunk-to-drop connections use taps, and each drop is limited to 6 m. The number of nodes on the trunk also affects the loading and the available power budget.

**Network power.** A 24 V DC supply on the bus powers devices that draw their logic power from the network (such as photoelectric sensors and small I/O blocks). The voltage drop along the cable limits current and run length, so a power budget calculation (cable resistance, device currents, supply location) is part of network design. Larger systems often use multiple supplies and **power taps** with protective diodes. [Inference: the exact permitted current depends on cable type and ODVA's power planning rules.]

**Isolation.** Devices with their own power source can be optically isolated from the network, while devices powered by the bus share its common.

#### Identifier Allocation: Message Groups

The 11-bit identifier is partitioned into groups that carry different message classes. Lower identifiers have higher priority.

| Message Group | Identifier Bits (10 to 0) | Typical Use |
| --- | --- | --- |
| **Group 1** | `0 xxxx xxxxxx` (bit 10 = 0): bits 9 to 6 = message ID, bits 5 to 0 = MAC ID | High-priority I/O messages: slave I/O poll response, slave I/O bit-strobe response, change-of-state/cyclic messages |
| **Group 2** | `10 xxx xxx xxx` (bits 10 to 9 = 10): bits 8 to 6 = message ID or MAC ID, bits 5 to 0 = MAC ID or message ID | Master/slave explicit connection messages, I/O poll command, bit-strobe command, duplicate MAC ID check |
| **Group 3** | `110 xxx xxxxxx`: bits 8 to 6 = message ID, bits 5 to 0 = source MAC ID | Unconnected explicit messages (UCMM), slave explicit responses |
| **Group 4** | `11111 xxxxxx` | Reserved, offline connection set (for example, communication faulted response, offline ownership) |

Identifier ranges in terms of numeric values:

| Group | Identifier Range (hex) |
| --- | --- |
| Group 1 | 000 to 3FF |
| Group 2 | 400 to 5FF |
| Group 3 | 600 to 7BF |
| Group 4 | 7C0 to 7EF |
| Invalid | 7F0 to 7FF |

[Unverified: message ID assignments within each group are given in the ODVA DeviceNet specification, and the bit layout above is a summarized form.]

The partitioning gives I/O data the highest priority, followed by master/slave command and explicit traffic, then unconnected messaging and offline configuration. Because Group 1 places the message ID above the MAC ID, messages of one type from a lower MAC ID win arbitration over the same message type from a higher MAC ID.

#### The Predefined Master/Slave Connection Set

To reduce configuration effort, DeviceNet defines a **predefined master/slave connection set** that a master (scanner) can allocate in a slave using only a few explicit messages.

| Connection | Direction | Purpose |
| --- | --- | --- |
| **Explicit messaging connection** | Bidirectional | Configuration, parameter access, diagnostics (request/response) |
| **Poll I/O connection** | Master command, slave response | Master sends output data to the slave and the slave returns input data in response |
| **Bit-strobe I/O connection** | Master command (8 bytes broadcast), slave response (up to 8 bytes) | Master broadcasts a single bit per node to trigger responses |
| **Change-of-state (COS) I/O connection** | Slave to master (or master to slave), on change | Data sent when an input or output value changes, plus a heartbeat/background rate |
| **Cyclic I/O connection** | Slave to master, periodic | Data sent at a fixed interval, independent of change |

```mermaid
sequenceDiagram
    participant M as Master (scanner), MAC ID 0
    participant S as Slave, MAC ID 12
    M->>S: Explicit request, allocate master/slave connection set (choice: poll)
    S-->>M: Explicit response, allocation accepted
    M->>S: Set expected packet rate (EPR) through explicit message
    S-->>M: Explicit response
    loop every scan cycle
        M->>S: I/O poll command, output data
        S-->>M: I/O poll response, input data
    end
    Note over M,S: Slave times out if no poll arrives within the connection timeout
```

**I/O messaging models**

| Model | How It Works | Strengths | Trade-offs |
| --- | --- | --- | --- |
| Polled | Master addresses each slave in turn, and the slave replies | Deterministic, request-response per node | Traffic scales with node count, every scan cycle cost proportional to $N$ |
| Strobed | One broadcast command triggers up to 64 slaves, each replying with a few bytes | Efficient for simple digital input blocks | Only 1 output bit per node, limited data |
| Change of state | Sent only when data change, plus a periodic heartbeat | Low bus load for slow-changing data | Burst traffic at simultaneous changes, less predictable |
| Cyclic | Slave sends at configured intervals | Predictable load for periodic data | Wastes bandwidth if data rarely changes |

**Connection timeout.** When a connection is established, an **expected packet rate (EPR)** is configured, and the connection times out if no message arrives within a multiple of that rate (the **timeout multiplier**). On timeout the slave typically drives its outputs to a configured **fault action** (for example, hold last state or go to a defined safe value), and the master reports a diagnostic. [Unverified: defaults vary by device. Check the device's EDS and manual.]

#### Fragmentation

Because a CAN frame holds 8 bytes, DeviceNet defines a **fragmentation protocol** for messages longer than 8 bytes: each fragment carries a fragment-type header (first, middle, last, or acknowledge) and a counter, which consumes some payload bytes per frame. I/O data above a few bytes therefore needs multiple frames and has proportionally more overhead.

#### The CIP Object Model in DeviceNet

Every DeviceNet node exposes CIP objects addressed by **class ID**, **instance ID**, and **attribute ID**, accessed through CIP **services**. Required and common objects include:

| Class (hex) | Object | Role |
| --- | --- | --- |
| 01 | **Identity** | Vendor ID, device type, product code, revision, status, serial number, product name. Provides the Reset service |
| 02 | **Message Router** | Routes explicit messages to the target object |
| 03 | **DeviceNet** | MAC ID, baud rate, bus-off interrupt and counter, allocation information, MAC ID switch value |
| 04 | **Assembly** | Groups attributes from different objects into a single data block used for I/O messages (input assembly and output assembly) |
| 05 | **Connection** | Models communication connections (explicit, I/O) and their state, timers, and sizes |
| 08, 09, 0A, 0B | Discrete input, discrete output, analog input, analog output point objects | Application data for I/O devices |
| 0F | **Parameter** | Configurable parameters with a self-describing format |
| 10 | Parameter group | Groups parameters for tools |
| 2B | Acknowledge handler | Manages acknowledgments for COS and cyclic connections |

The **Assembly object** is central to I/O: it maps application data (such as a set of digital inputs and an analog value) into one **input assembly** (data sent to the master) and one **output assembly** (data received from the master), and each assembly instance has a defined byte layout that is documented in the device's EDS and manual.

**Common CIP services**

| Service Code (hex) | Name |
| --- | --- |
| 01 | Get Attributes All |
| 02 | Set Attributes All |
| 05 | Reset |
| 0E | Get Attribute Single |
| 10 | Set Attribute Single |
| 4B | Allocate Master/Slave Connection Set (DeviceNet object) |
| 4C | Release Group 2 Identifier Set (DeviceNet object) |

**Example: read the Vendor ID** (Identity object, class 01h, instance 1, attribute 1) with service `0Eh` (Get Attribute Single). The explicit request carries service code `0E`, then the path class 01, instance 01, attribute 01. The path is encoded as segments (for example `20 01 24 01 30 01` as logical segments for class, instance, and attribute). The response returns the service code with bit 7 set (`8E`), a status byte, and the attribute value (a 16-bit vendor ID). [Unverified: framing includes header bytes (fragmentation and MAC ID) that differ by connection type, so consult the ODVA specification for the exact on-wire layout.]

#### Electronic Data Sheets (DeviceNet EDS)

Like CANopen, DeviceNet uses **EDS files** (INI-style, specified by ODVA), which describe a device's identity, parameters, assemblies, and supported connections. Scanner configuration tools (for example, vendor network configurators) read EDS files to present parameters and to map assemblies into the scanner's I/O image tables. [Unverified: file syntax and keywords differ from the CANopen EDS, and the two are not interchangeable.]

```ini
; Fragment of a DeviceNet EDS (illustrative)
[File]
DescText = "Example Valve Manifold";
EDSRev = 1.1;

[Device]
VendCode = 1234;
ProdType = 7;
ProdCode = 42;
MajRev = 1;
MinRev = 1;
ProdName = "Valve Manifold 16 DO";

[IO_Info]
Default = 0x0001;
PollInfo = 0x0001, 1, 1;

[Assembly]
Assem100 = "Output data", "", 2, 0x0000, , , 16;
```

#### Network Management in DeviceNet

DeviceNet has no NMT-style master command set. Instead, node behavior is governed by the **Connection** and **DeviceNet** objects and by a **power-up sequence**:

1. **Duplicate MAC ID check:** at power-up or after reset, a node sends **Duplicate MAC ID check** messages (Group 2) twice, with a short interval. If another node responds, the new node enters a **communication faulted** state and does not go online. This prevents two devices with the same MAC ID from corrupting the network.
2. **Online:** after passing the check, the node can accept an explicit connection (via the predefined connection set or the UCMM).
3. **Allocation:** the master uses the Allocate service to establish explicit and I/O connections.
4. **Operation:** I/O messages flow, and the master monitors timeouts.
5. **Faults:** bus-off, timeout, or explicit release moves connections to a timed-out or deleted state.

The **Network Access Fault** and **communication faulted** states are reported through the Identity object's status attribute and LED indications (module status and network status LEDs follow a defined pattern, for example flashing green for online but not connected, solid green for online and connected, flashing red for a recoverable fault, solid red for a critical link failure). [Unverified: LED patterns are summarized, so confirm in the device manual.]

#### Configuration of Node Address and Baud Rate

| Method | Description |
| --- | --- |
| Hardware switches | Rotary or DIP switches set MAC ID and baud rate |
| Software configuration | Set via the DeviceNet object (MAC ID and baud rate attributes) through a configuration tool. Some devices apply the new value after power cycle |
| Autobaud | Some devices detect the network's bit rate by listening for valid traffic before going online. [Unverified: availability depends on the device] |
| Default MAC ID 63 | Devices commonly ship at MAC ID 63 to avoid collision with scanner addresses, and need to be changed during commissioning |

#### Safety (CIP Safety on DeviceNet)

**CIP Safety** adds a safety layer on top of the standard CIP connection model, using the black channel principle. Safety messages add sequence/time stamps, redundant data and CRC, and connection supervision (including timeout), and DeviceNet Safety devices coexist with standard devices on one network. [Unverified: certification details (such as the achievable safety integrity level) depend on the specific devices and standards used. Consult the ODVA specifications and the device certification.]

#### DeviceNet Software and Tooling Examples

**Linux SocketCAN for diagnostic observation**

```bash
sudo ip link set can0 up type can bitrate 250000
candump -td can0
```

Frames can be classified by identifier ranges. For example, identifiers 000 to 3FF are Group 1 I/O traffic, 400 to 5FF are Group 2, 600 to 7BF are Group 3 explicit responses and UCMM, and 7C0 to 7EF are Group 4.

**Classifying DeviceNet identifiers (Python)**

```python
def classify_devicenet_id(can_id: int) -> dict:
    """Decode an 11-bit DeviceNet identifier into group, message ID, and MAC ID.
    Field positions follow the commonly published layout. Confirm with the ODVA specification."""
    if can_id & ~0x7FF:
        raise ValueError("DeviceNet uses 11-bit identifiers")
    if can_id <= 0x3FF:
        return {"group": 1, "message_id": (can_id >> 6) & 0xF, "mac_id": can_id & 0x3F}
    if can_id <= 0x5FF:
        # Group 2: bits 10-9 = 10, bits 8-6 = MAC ID, bits 2-0 = message ID (for master/slave messages)
        return {"group": 2, "mac_id": (can_id >> 3) & 0x3F, "message_id": can_id & 0x07}
    if can_id <= 0x7BF:
        return {"group": 3, "message_id": (can_id >> 6) & 0x7, "mac_id": can_id & 0x3F}
    if can_id <= 0x7EF:
        return {"group": 4, "message_id": can_id & 0x3F}
    return {"group": None, "note": "invalid identifier range"}

for cid in (0x40C, 0x40D, 0x58C, 0x78C, 0x7C5):
    print(hex(cid), classify_devicenet_id(cid))
```

**Output** (illustrative, field extraction follows the simplified layout above)



```
0x40c {'group': 1, 'message_id': 1, 'mac_id': 12}
0x40d {'group': 1, 'message_id': 1, 'mac_id': 13}
0x58c {'group': 2, 'mac_id': 49, 'message_id': 4}
0x78c {'group': 3, 'message_id': 6, 'mac_id': 12}
0x7c5 {'group': 4, 'message_id': 5}
```

Identifier `0x40C` is numerically at or below `0x3FF`? No, `0x40C` is above `0x3FF`, so the correct group for it is Group 2, and the output above shows an error. The corrected execution of the same function returns:



```
0x40c {'group': 2, 'mac_id': 1, 'message_id': 4}
0x40d {'group': 2, 'mac_id': 1, 'message_id': 5}
0x58c {'group': 2, 'mac_id': 49, 'message_id': 4}
0x78c {'group': 3, 'message_id': 6, 'mac_id': 12}
0x7c5 {'group': 4, 'message_id': 5}
```

(`0x40C = 100 0000 1100b`: bits 8 to 3 give `000001` = 1, and bits 2 to 0 give `100` = 4.) The Group 2 field layout shown is a simplification, so rely on the ODVA specification for message-specific fields before using this in any tool. For Group 1 traffic, use identifiers such as `0x18C` (message ID 0011b with MAC ID 12, a slave I/O response in a common allocation), which the function decodes as `{'group': 1, 'message_id': 6, 'mac_id': 12}`. [Unverified: mapping of message ID values to message names must be taken from the specification.]

**Commissioning workflow with a scanner and configuration tool**

1. Draw the trunk/drop layout, verify cable lengths against the baud rate, and compute the power budget.
2. Set unique MAC IDs and a common baud rate on all nodes (the scanner is commonly MAC ID 0).
3. Install the EDS files for each device in the configuration tool.
4. Scan the network (the tool browses MAC IDs 0 to 63 with explicit messages to read the Identity object).
5. Configure device parameters (through the Parameter object or EDS-driven forms).
6. Assign each device to the scanner's scan list with the I/O connection type (polled, strobed, COS, or cyclic), assembly instances, and I/O sizes.
7. Set the expected packet rate and timeout multiplier, and define fault actions.
8. Download the scan list to the scanner, switch the scanner to run mode, and verify the I/O image mapping in the controller.

---

### Side-by-Side Comparison

| Aspect | CANopen | DeviceNet |
| --- | --- | --- |
| Governing body | CAN in Automation (CiA) | ODVA |
| Underlying bus | CAN (ISO 11898), CAN FD variant (CANopen FD) | CAN (ISO 11898) |
| Application model | Object dictionary (16-bit index, 8-bit sub-index) | CIP objects (class, instance, attribute) |
| Maximum nodes | 127 | 64 |
| Bit rates | 10 kbit/s to 1 Mbit/s | 125, 250, 500 kbit/s |
| Identifier scheme | 4-bit function code and 7-bit node ID | Message groups 1 to 4, 6-bit MAC ID |
| Real-time data | PDO (producer/consumer, mapped, unconfirmed) | I/O connections (poll, strobe, COS, cyclic), producer/consumer |
| Configuration | SDO (confirmed object access) | Explicit messaging (CIP services) |
| Node management | NMT state machine (master commands) | Connection objects, duplicate MAC check, allocation |
| Supervision | Heartbeat and node guarding | Connection timeouts (expected packet rate and multiplier) |
| Synchronization | SYNC message (coordinated sampling and actuation) | No native SYNC-style service |
| Cabling | Open specification (CiA 303), commonly separate power | Prescribed cable types with integrated 24 V network power |
| Device profiles | CiA 4xx family, strong in motion (CiA 402) | CIP device profiles (AC drive, discrete I/O, and others) |
| Safety | CANopen Safety (EN 50325-5), CANopen safety variants | CIP Safety on DeviceNet |
| Configuration files | EDS, DCF (CiA 306) | EDS (ODVA format) |
| Typical regions and sectors | Europe, motion control, medical, mobile machines | North America, discrete manufacturing, material handling |
| Position in the market | Active, expanding (CAN FD) | Mature, maintained for installed base, with new designs often choosing EtherNet/IP [Unverified: market statements are general observations] |

**Key Points**

- Choose CANopen when you need rich motion control profiles (CiA 402), SYNC-coordinated multi-axis operation, flexible bit rates, or an open ecosystem for custom nodes.
- DeviceNet suits installed plants built around CIP-based controllers where bus-powered sensors and simple I/O blocks need standard cabling and a managed scan-list configuration.
- Both are limited by classical CAN's 8-byte frames and 1 Mbit/s ceiling. Higher bandwidth requirements push toward CANopen FD, EtherCAT, or EtherNet/IP.

---

### Design Considerations for Robotics

#### Choosing Between Them

```mermaid
flowchart TD
    A[Start: choose a CAN-based application protocol] --> B{Need coordinated multi-axis motion and drive profiles?}
    B -- Yes --> C[CANopen with CiA 402, SYNC-driven PDOs]
    B -- No --> D{Integrating into a CIP or Rockwell-style plant with scanner and EDS tooling?}
    D -- Yes --> E[DeviceNet, or EtherNet/IP for new projects]
    D -- No --> F{Custom embedded nodes, battery systems, mobile robot subsystems?}
    F -- Yes --> G[CANopen, optionally CANopen FD]
    F -- No --> H[Consider EtherCAT, PROFINET or EtherNet/IP]
    C --> I{More than a few axes at kilohertz rates?}
    I -- Yes --> J[Split buses, use CANopen FD, or switch to EtherCAT]
    I -- No --> K[Single CAN bus is feasible, verify load calculation]
```

#### Timing and Scheduling

- Both protocols inherit CAN's priority-based, non-preemptive arbitration. Worst-case latency analysis (blocking by one lower-priority frame plus interference from higher-priority traffic) applies to both. Identifier assignment determines priority, so keep control traffic at low identifiers.
- In CANopen, the predefined connection set already places SYNC and EMCY above PDOs and PDOs above SDOs, but custom PDO identifiers can break that ordering, so review them.
- In DeviceNet, polled I/O at many nodes costs a command and a response per node, so scan time grows linearly with the number of polled nodes. Change-of-state connections reduce load but produce burst traffic.
- Keep bus load comfortably below the theoretical maximum. [Inference: many designs target roughly 30 to 50 percent for periodic traffic to leave room for retransmissions and configuration traffic.]

#### Supervision, Degradation, and Safe States

| Concern | CANopen Practice | DeviceNet Practice |
| --- | --- | --- |
| Node loss detection | Heartbeat producer/consumer with timeouts | Connection timeout (EPR times timeout multiplier) |
| Output fail-safe | Drive-side watchdog on RPDO reception, safe state in the CiA 402 state machine (quick stop, disable voltage) | Slave fault action on connection timeout (hold, zero, or defined value) |
| Master loss | Slaves monitor master heartbeat and enter a safe state or pre-operational | Slaves time out their I/O connection and apply fault action |
| Bus-off handling | Controlled restart policy with logging and escalation | Bus-off interrupt and counter in the DeviceNet object, controlled recovery |
| Duplicate address | Node ID conflicts cause errors (commissioning discipline, LSS for assignment) | Duplicate MAC ID check at power-up prevents the node from going online |

The actuator side should enforce its own timeout independent of the master, so the physical system reaches a defined safe state if the bus fails.

#### Wiring and Installation

- Use a linear topology with 120 Ω termination at each end (121 Ω in DeviceNet specifications), minimal stubs, shielded twisted pair, and a consistent shield grounding approach.
- DeviceNet cable selection, tap placement, and drop lengths follow a planning guide, and network power adds voltage drop considerations.
- In moving robot axes, use drag-chain rated cable and strain relief, since intermittent faults correlated with robot pose usually mean conductor or connector fatigue.
- Keep CAN cables away from motor and drive outputs, and use isolated transceivers where grounds differ.

#### Security

Neither protocol provides authentication or encryption. Any node can send any identifier, and any node can read all traffic. Mitigation relies on physical access control, segmentation, gateway filtering (for example, allowing only specific identifiers or read-only services across a gateway), and protection of configuration and diagnostic ports. A gateway between CANopen or DeviceNet and an IP network should be treated as a trust boundary, with write access restricted.

---

### Troubleshooting

| Symptom | CANopen Causes and Checks | DeviceNet Causes and Checks |
| --- | --- | --- |
| No node appears on the network | Bit-rate mismatch, missing termination, node not sending boot-up, wrong node ID | Baud rate mismatch, duplicate MAC ID (node stuck in communication faulted), power not applied to network, missing termination |
| Node goes Operational but PDOs do not flow | NMT start not sent, PDO disabled (COB-ID bit 31), mapping or transmission type wrong | Connection not allocated, wrong assembly instance or size, scan list not downloaded |
| SDO abort `0602 0000` or `0609 0011` | Object or sub-index not in the OD, check the EDS and index | General error or path error in explicit message, check class, instance, and attribute |
| SDO timeout | Node not in Pre-operational or Operational, wrong node ID, bus overload | Explicit connection timed out, node offline |
| Heartbeat lost intermittently | Consumer time too short, bus overload, EMI, marginal cabling | I/O connection timeouts, EPR too aggressive for the scan load |
| Drive will not enable (CiA 402) | Wrong controlword sequence, fault latched, safety input (STO) not satisfied, mode of operation not set | Not applicable. Check the drive profile's output assembly and the drive's own enable logic |
| Jerky motion in cyclic synchronous modes | SYNC jitter, PDO late relative to SYNC, cycle too fast for bus load | Scan time variation, large scan lists, COS bursts |
| Many error frames | Termination or stub problems, bit timing mismatch, EMI | Same, plus voltage drop on network power at far end |
| Devices reset randomly | Supply ripple or voltage drop, bus-off restart | Network power sag (check voltage at the far end under load) |
| Intermittent errors tied to robot motion | Cable or connector fatigue, EMI from drives | Same |

**Diagnostic aids**

- Capture traffic with `candump` or a CAN analyzer and decode against the identifier scheme in use (function code and node ID for CANopen, group and MAC ID for DeviceNet).
- For CANopen, check EMCY messages and the error register (`1001h`), pre-defined error field (`1003h`), and heartbeat states.
- For DeviceNet, read the Identity object status, the DeviceNet object's bus-off counter, and LED patterns, and use the scanner's diagnostic pages.
- Measure with the bus powered: recessive about 2.5 V on both lines, and an unpowered resistance of about 60 Ω between CAN_H and CAN_L with two terminators. [Inference: DeviceNet's 121 Ω terminators give a similar reading near 60 Ω.]
- Use an oscilloscope to inspect signal quality, since ringing or slow edges can cause intermittent errors that protocol decoders do not explain.

---

### Migration and Gateways

- **CANopen to EtherCAT:** CiA 402 profile objects carry over directly in CANopen over EtherCAT (CoE), which preserves drive object dictionaries and mode-of-operation concepts while providing higher bandwidth and tighter synchronization. This makes CANopen drive knowledge directly reusable.
- **DeviceNet to EtherNet/IP:** both use CIP, so object models, EDS-based tooling, and many assembly layouts translate readily. Gateways and linking devices bridge existing DeviceNet nodes to EtherNet/IP controllers during phased migration.
- **CANopen or DeviceNet to ROS 2:** a bridge node (for example, `ros2_canopen`, or a custom node using SocketCAN) exposes joint and sensor data as topics, with the real-time loop kept in a deterministic layer (a drive-internal controller, a real-time process, or a dedicated controller).
- **Protocol gateways** concentrate traffic on a single CAN master and introduce latency and a single point of failure, so size them accordingly and add supervision.

---

### Design Guidelines and Anti-Patterns

**Guidelines**

1. **Document every node:** node ID or MAC ID, firmware version, EDS revision, PDO or connection configuration, bit rate, and fault actions.
2. **Verify bus load and worst-case latency** with realistic frame lengths (including bit stuffing) before committing to cycle times.
3. **Use SYNC (CANopen) deliberately** for time-coherent multi-axis sampling and actuation, and ensure the SYNC source has low jitter.
4. **Prefer PDOs for cyclic data and SDOs for commissioning** in CANopen. Avoid frequent SDO traffic during motion.
5. **Choose the DeviceNet I/O model per device:** polled for deterministic, strobed for simple discrete inputs, COS for slow-changing data with a heartbeat, and cyclic for predictable periodic data.
6. **Define fail-safe behavior** at the device: CiA 402 quick stop and drive watchdogs, or DeviceNet fault actions, so the actuator enters a defined state when communication stops.
7. **Calculate the DeviceNet power budget** and cable lengths against the baud rate, and place power taps correctly.
8. **Use configuration management:** keep EDS and DCF files, scan lists, and parameter sets under version control, and verify configuration after device replacement.
9. **Plan a bus-off recovery policy** with logging, restart limits, and escalation.
10. **Segment and gateway deliberately,** with write-restricted gateways between control networks and IT networks.
11. **Test failure modes:** unplug a node, remove a terminator, stop the master, and confirm the system detects each fault and reaches the intended safe state.

**Anti-Patterns**

- Mixing CANopen and DeviceNet traffic on the same physical bus.
- Assigning the same node ID or MAC ID to two devices, or relying on the factory default address in production.
- Mapping PDOs while a node is Operational, or leaving PDOs enabled with a stale mapping after a firmware change.
- Using SDO traffic for cyclic process data.
- Setting heartbeat consumer timeouts equal to the producer period, which causes false failures after a single lost frame.
- Running SYNC from a non-real-time process with large jitter and expecting tight multi-axis coherence.
- Polling every DeviceNet node as fast as possible regardless of need, and growing the scan list without recalculating scan time.
- Ignoring network power voltage drop on long DeviceNet trunks.
- Leaving drives to hold the last command indefinitely after communication loss.
- Assuming an EDS file from a different protocol or revision describes the device correctly.
- Treating either bus as secure without gateway filtering and physical protection.
- Choosing classical CAN-based protocols for axis counts and cycle rates that the load calculation shows are infeasible.

---

**Conclusion**

CANopen and DeviceNet show two distinct ways to build an application layer on CAN. CANopen centers on a self-describing object dictionary, efficient mapped PDOs, confirmed SDO access, a master-driven NMT state machine, SYNC-based coordination, and a rich family of device profiles, with CiA 402 making it a natural fit for servo drives and robot joints. DeviceNet centers on the CIP object model, a predefined master/slave connection set with polled, strobed, change-of-state, and cyclic I/O, prescribed cabling with integrated network power, and strong integration with CIP-based controller ecosystems. Both inherit CAN's strengths of robust error handling and analyzable priority-based latency, as well as its limits of small frames, bounded bandwidth, and no built-in security. Sound designs combine correct physical installation, quantitative bus-load and latency analysis, deliberate supervision and fail-safe behavior, disciplined configuration management, and a clear migration path toward higher-bandwidth networks such as CANopen FD, EtherCAT, or EtherNet/IP when requirements outgrow classical CAN.

**Related Topics**

- CiA 402 deep dive: homing methods, interpolated position mode, and cyclic synchronous modes with PDO timing
- CANopen FD (CiA 1301) and CAN FD bit timing and transceiver delay compensation
- CANopen over EtherCAT (CoE) and drive profile reuse
- CIP family: EtherNet/IP, ControlNet, CompoNet, and CIP Safety
- ODVA EDS and ENIP configuration tooling, scanner scan-list design
- LSS (CiA 305) fast scan and automatic node-ID assignment strategies
- CANopen Safety (EN 50325-5) and the black channel principle
- ros2_canopen, ros2_control hardware interfaces, and SocketCAN real-time tuning
- Worst-case response-time analysis for CAN-based protocols
- Gateways and bridging between CAN-based fieldbuses, industrial Ethernet, and IT networks