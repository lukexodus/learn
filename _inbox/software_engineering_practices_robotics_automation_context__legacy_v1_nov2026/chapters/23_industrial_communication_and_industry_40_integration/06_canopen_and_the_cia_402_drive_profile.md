## CANopen and the CiA 402 Drive Profile


### Overview and Context

CANopen is a higher-layer protocol and profile framework for embedded networks built on **CAN (Controller Area Network)**. Refresher: CAN (ISO 11898) is a multi-master, broadcast, differential-pair bus. Every frame carries an identifier (11-bit in classic "base" format) and 0–8 data bytes. Bus access is decided by **bitwise arbitration** on the identifier, where a dominant `0` beats a recessive `1`, so the **lowest identifier wins** without destroying the frame. CAN defines only the physical and data-link layers. CANopen supplies the application layer, the device model, and standardized device profiles. It was developed within the CAN in Automation (CiA) user group, and CiA 301 is standardized as EN 50325-4.

**CiA 402** is the device profile for drives and motion control (servo drives, frequency inverters, stepper drives). It defines a common **power state machine**, a set of **operating modes** (position, velocity, torque, homing, cyclic synchronous), and a standard set of object-dictionary entries. A robot controller can command drives from different vendors with the same code. The profile content corresponds to IEC 61800-7-201, and its mapping to CANopen is covered by IEC 61800-7-301. The same CiA 402 object model is reused by other transports, notably CANopen over EtherCAT (CoE).

| Specification | Scope |
| --- | --- |
| CiA 301 | Application layer and communication profile (object dictionary, NMT, SDO, PDO, SYNC, TIME, EMCY, heartbeat) |
| CiA 302 | Additional application-layer functions (boot-up, configuration manager, flying master) |
| CiA 303 | Recommendations: cabling and connectors, indicator (LED) behavior |
| CiA 304 | CANopen Safety framework for safety-relevant data objects (SRDO) |
| CiA 305 | Layer Setting Services (LSS): node-ID and bit-rate configuration |
| CiA 306 / 311 | Device description formats: EDS/DCF (INI-style) and XDD (XML) |
| CiA 401 | Generic I/O modules |
| CiA 402 | Drives and motion control |
| CiA 1301 | CANopen FD (CAN FD based application layer) |

**Key Points**

- CANopen is **producer/consumer and client/server**. SDOs are client/server, PDOs are producer/consumer, and NMT is master/slave.
- Everything is expressed through the **Object Dictionary (OD)**, a table of typed variables addressed by a 16-bit index and an 8-bit subindex.
- Multi-byte data fields are **little-endian**. This differs from big-endian protocols such as Modbus.
- Node IDs range from 1 to 127, and the COB-ID (CAN identifier) is derived from the node ID. The CANopen CAN identifier layout is the **priority scheme**.
- CiA 402 drives are controlled with two 16-bit words, the **Controlword** `0x6040` and the **Statusword** `0x6041`, plus mode-specific target and actual values.
- CAN has no authentication or encryption, and CiA 402 control is not a functional-safety mechanism.

```mermaid
flowchart TB
    APP["Application: CiA 402 drive profile, CiA 401 I/O"]
    OD["Object Dictionary: 16-bit index, 8-bit subindex"]
    subgraph CO["CANopen CiA 301 services"]
        NMT["NMT and error control"]
        SDO["SDO: configuration access"]
        PDO["PDO: real-time process data"]
        SPECIAL["SYNC, TIME, EMCY"]
    end
    DL["CAN data link: ISO 11898-1, identifiers and arbitration"]
    PHY["CAN physical layer: ISO 11898-2, differential pair, 120 ohm termination"]
    APP --> OD
    OD --> NMT
    OD --> SDO
    OD --> PDO
    OD --> SPECIAL
    NMT --> DL
    SDO --> DL
    PDO --> DL
    SPECIAL --> DL
    DL --> PHY
```

### Physical Layer and Bit Timing

| Bit rate | Typical maximum bus length (guideline) |
| --- | --- |
| 1 Mbit/s | about 25 m |
| 500 kbit/s | about 100 m |
| 250 kbit/s | about 250 m |
| 125 kbit/s | about 500 m |
| 50 kbit/s | about 1000 m |

[Unverified] These lengths are guideline figures. Real limits depend on transceivers, stub lengths, cable quality, and the sample point.

- Use a **linear (daisy-chain) topology** with **120 Ω termination at both physical ends**. With the bus unpowered, the resistance between CAN_H and CAN_L should measure about 60 Ω.
- Use shielded twisted pair, keep stubs short, and share a common reference or ground path as the transceivers require. CiA 303-1 recommends the common DB9 pinout (pin 2 CAN_L, pin 7 CAN_H, pin 3 GND).
- All nodes must use the same bit rate. CiA 301 recommends a sample point around 87.5 %.
- A node in error-passive or bus-off state cannot communicate normally. Persistent errors are usually caused by termination, wiring, or bit-rate mismatch.

### Frame Cost and Bus Load

A classic CAN data frame with an 11-bit identifier and $s$ data bytes has a nominal length of $44 + 8s$ bits, plus 3 bits of intermission. Bit stuffing inserts an extra bit after five identical consecutive bits. The worst-case frame length in bits is:

$$C_m = g + 8s + 13 + \left\lfloor \frac{g + 8s - 1}{4} \right\rfloor, \qquad g = 34$$

For $s = 8$ this gives 135 bits, so one frame takes up to 135 µs at 1 Mbit/s. For $s = 6$ it is 115 bits, and for $s = 0$ (SYNC) it is 55 bits. Bus utilization is:

$$U = \sum_{i} \frac{C_i}{T_i}$$

**Example**

Four drive axes on a 1 Mbit/s bus, each with one 6-byte RPDO (controlword and target position) and one 6-byte TPDO (statusword and actual position) per 2 ms cycle, plus one SYNC per cycle:

$$U \approx \frac{4 \cdot 2 \cdot 115 + 55}{2000} = \frac{975}{2000} \approx 48.8\%$$

Leave headroom for emergency frames, heartbeats, and SDO traffic. Many designers keep worst-case utilization well below the arbitration-limited maximum.

### The Object Dictionary

Each OD entry is identified by `index:subindex`, and each has a data type, an access type, an optional default value, and a PDO-mappability flag.

| Index range | Content |
| --- | --- |
| `0x0001`–`0x0FFF` | Data type definitions |
| `0x1000`–`0x1FFF` | Communication profile area (CiA 301) |
| `0x2000`–`0x5FFF` | Manufacturer-specific area |
| `0x6000`–`0x9FFF` | Standardized device profile area (CiA 402 lives here for the first drive) |
| `0xA000`–`0xBFFF` | Interface profile and network variable areas |

**Data types (EDS codes):** `0x0001` BOOLEAN, `0x0002` INTEGER8, `0x0003` INTEGER16, `0x0004` INTEGER32, `0x0005` UNSIGNED8, `0x0006` UNSIGNED16, `0x0007` UNSIGNED32, `0x0008` REAL32, `0x0009` VISIBLE_STRING.

**Access types:** `ro`, `wo`, `rw`, `const`, plus `rwr` (read/write, mappable to a TPDO) and `rww` (read/write, mappable to an RPDO).

**Important communication-profile objects**

| Index | Name | Purpose |
| --- | --- | --- |
| `0x1000` | Device type | Low word is the profile number (402 = `0x0192`), high word is additional information |
| `0x1001` | Error register | Bit field: generic, current, voltage, temperature, communication, profile-specific, manufacturer |
| `0x1003` | Pre-defined error field | History of recent emergency codes |
| `0x1005` / `0x1006` | SYNC COB-ID / cycle period | Period in µs |
| `0x1008`–`0x100A` | Name, hardware version, software version | Identification strings |
| `0x1010` / `0x1011` | Store / restore parameters | Write signature `save` (`0x65766173`) or `load` (`0x64616F6C`) |
| `0x1014` | EMCY COB-ID | Emergency identifier |
| `0x1016` / `0x1017` | Consumer / producer heartbeat time | Milliseconds |
| `0x1018` | Identity object | Vendor ID, product code, revision, serial number |
| `0x1029` | Error behavior | Reaction to communication errors (pre-operational, no change, stopped) |
| `0x1200`+ | SDO server parameters | SDO COB-IDs |
| `0x1400`–`0x15FF` / `0x1600`–`0x17FF` | RPDO communication / mapping parameters | Receive PDOs |
| `0x1800`–`0x19FF` / `0x1A00`–`0x1BFF` | TPDO communication / mapping parameters | Transmit PDOs |

**Device description files:** An **EDS** (Electronic Data Sheet, INI-style text) describes the OD of a device type. A **DCF** (Device Configuration File) is an EDS with configured values for a specific node. **XDD** is the XML successor. Tools generate application code, PDO mapping, and diagnostics from these files.

```ini
[1000]
ParameterName=Device type
ObjectType=0x7
DataType=0x0007
AccessType=ro
DefaultValue=0x00020192
PDOMapping=0

[6040]
ParameterName=Controlword
ObjectType=0x7
DataType=0x0006
AccessType=rww
PDOMapping=1
```

`0x00020192` is a commonly seen device type for a servo drive: profile 402 (`0x0192`) with an additional-information word marking the drive type. [Unverified] The exact additional-information bit assignments should be confirmed in the CiA 402 version in use.

### Communication Objects and COB-IDs

An 11-bit CAN identifier is split into a 4-bit **function code** and a 7-bit **node ID**:

$$\text{COB-ID} = (\text{function code} \ll 7) + \text{node ID}$$

Because the lowest identifier wins arbitration, the function-code ordering defines message priority.

| Object | COB-ID | Direction / Notes |
| --- | --- | --- |
| NMT command | `0x000` | Master to all, 2 bytes |
| SYNC | `0x080` | Producer to all, 0 bytes (optional counter) |
| EMCY | `0x080 + ID` | Node to all, 8 bytes |
| TIME | `0x100` | Producer to all, 6 bytes |
| TPDO1 / RPDO1 | `0x180 + ID` / `0x200 + ID` | PDOs are named from the **device's** point of view |
| TPDO2 / RPDO2 | `0x280 + ID` / `0x300 + ID` |  |
| TPDO3 / RPDO3 | `0x380 + ID` / `0x400 + ID` |  |
| TPDO4 / RPDO4 | `0x480 + ID` / `0x500 + ID` |  |
| SDO response (server to client) | `0x580 + ID` |  |
| SDO request (client to server) | `0x600 + ID` |  |
| Heartbeat / boot-up / node guarding | `0x700 + ID` | 1 byte |
| LSS | `0x7E4` (slave to master) / `0x7E5` (master to slave) | Commissioning only |

These are the **pre-defined connection set** identifiers. PDO identifiers beyond the first four per node, or other assignments, are configured through the OD. Priority from highest to lowest is NMT, SYNC, EMCY, TIME, PDOs, SDOs, then heartbeat. Time-critical process data therefore wins arbitration over configuration traffic.

### Network Management (NMT)

Each node implements an NMT state machine.

```mermaid
stateDiagram-v2
    [*] --> Initialisation : power on or reset
    Initialisation --> PreOperational : boot-up message 0x700 plus ID
    PreOperational --> Operational : NMT Start 0x01
    Operational --> PreOperational : NMT Enter Pre-operational 0x80
    PreOperational --> Stopped : NMT Stop 0x02
    Operational --> Stopped : NMT Stop 0x02
    Stopped --> Operational : NMT Start 0x01
    Stopped --> PreOperational : NMT Enter Pre-operational 0x80
    Operational --> Initialisation : NMT Reset node 0x81 or Reset communication 0x82
    PreOperational --> Initialisation : NMT Reset node 0x81 or Reset communication 0x82
    Stopped --> Initialisation : NMT Reset node 0x81 or Reset communication 0x82
```

| State | SDO | PDO | SYNC / TIME / EMCY | NMT / heartbeat |
| --- | --- | --- | --- | --- |
| Pre-operational | Yes | No | Yes | Yes |
| Operational | Yes | Yes | Yes | Yes |
| Stopped | No | No | No | Yes |

**NMT command frame:** COB-ID `0x000`, two data bytes: `[command, target node ID]`. Node ID `0` addresses all nodes.

| Command byte | Meaning |
| --- | --- |
| `0x01` | Start (go to Operational) |
| `0x02` | Stop |
| `0x80` | Enter Pre-operational |
| `0x81` | Reset node (full application reset) |
| `0x82` | Reset communication (reinitialize communication parameters) |

**Error control**

- **Boot-up message:** after initialization, a node sends one byte `0x00` on `0x700 + ID`.
- **Heartbeat (preferred):** a node periodically sends its NMT state on `0x700 + ID`. The data byte is `0x04` Stopped, `0x05` Operational, or `0x7F` Pre-operational. The producer period is set in `0x1017`. A consumer (for example the robot controller) configures `0x1016` sub-entries as a 32-bit value with the monitored node ID in bits 23–16 and the timeout in milliseconds in bits 15–0. A common design rule is to set the consumer timeout to two to three producer periods.
- **Node guarding (legacy):** the master polls a node with a remote-transmission-request frame and the node answers with a toggling bit plus state. Remote frames are discouraged in modern designs. CAN FD has no remote frames at all.

### Service Data Objects (SDO)

SDOs give access to any OD entry. They are used for **configuration, diagnostics, and non-time-critical parameters**. An SDO transfer is a confirmed request/response exchange: the client sends on `0x600 + ID`, the server answers on `0x580 + ID`.

**Expedited transfer (up to 4 bytes) frame layout**

| Byte | Content |
| --- | --- |
| 0 | Command specifier |
| 1–2 | Object index (little-endian) |
| 3 | Subindex |
| 4–7 | Data (little-endian), unused bytes are padding |

**Expedited download (write) request command byte:** $0x20 \mid (n \ll 2) \mid 0x02 \mid 0x01$, where $n = 4 - \text{size}$ is the number of unused bytes. This gives `0x2F` (1 byte), `0x2B` (2 bytes), `0x27` (3 bytes), and `0x23` (4 bytes). A successful write is acknowledged with `0x60`.

**Upload (read):** the request command byte is `0x40`. An expedited response uses `0x4F` (1 byte), `0x4B` (2 bytes), `0x47` (3 bytes), or `0x43` (4 bytes).

**Abort:** the server answers `0x80` followed by a 32-bit abort code.

| Abort code | Meaning |
| --- | --- |
| `0x05040000` | SDO protocol timed out |
| `0x05040001` | Command specifier invalid or unknown |
| `0x06010001` | Attempt to read a write-only object |
| `0x06010002` | Attempt to write a read-only object |
| `0x06020000` | Object does not exist |
| `0x06040041` | Object cannot be mapped to the PDO |
| `0x06040042` | Mapped objects would exceed PDO length |
| `0x06070010` | Data type or length mismatch |
| `0x06090011` | Subindex does not exist |
| `0x06090030` | Invalid value for parameter |
| `0x08000022` | Data cannot be transferred because of the present device state |

**Transfer modes**

- **Expedited:** 1–4 bytes in a single request/response pair.
- **Segmented:** larger objects, 7 data bytes per segment with a toggle bit. Each segment is its own request/response pair.
- **Block:** large transfers with CRC and acknowledgement of blocks, which is more efficient for firmware or recipe download.

**Throughput estimate:** a 1 KiB object over segmented SDO needs $\lceil 1024/7 \rceil = 147$ segments, each a request/response pair, so about 294 frames. At worst-case 135 µs per frame (1 Mbit/s) this is about $294 \times 135\ \mu s \approx 40$ ms of wire time, before node processing delays. SDO is therefore unsuitable for cyclic control data.

**Example: read device type, write controlword on node 5**

| Action | CAN ID | Data |
| --- | --- | --- |
| Read `0x1000:00` request | `0x605` | `40 00 10 00 00 00 00 00` |
| Response (4 bytes, `0x00020192`) | `0x585` | `43 00 10 00 92 01 02 00` |
| Write `0x6040:00` = `0x0006` (2 bytes) | `0x605` | `2B 40 60 00 06 00 00 00` |
| Response | `0x585` | `60 40 60 00 00 00 00 00` |

### Process Data Objects (PDO)

PDOs carry real-time process data with no protocol overhead: up to **8 data bytes** in one CAN frame, no addressing information inside the payload. The meaning of the bytes is defined by the **mapping**.

**Transmit PDO (TPDO)** is produced by a device, and a **Receive PDO (RPDO)** is consumed by a device. A TPDO of one node can be received by any number of consumers because CAN is broadcast.

**PDO communication parameter (`0x1400+n` / `0x1800+n`)**

| Sub | Content |
| --- | --- |
| 1 | COB-ID. Bit 31 set means the PDO is **invalid/disabled**, bit 30 set means RTR not allowed, bit 29 selects 29-bit identifiers |
| 2 | Transmission type |
| 3 | Inhibit time in units of 100 µs (minimum spacing for event-driven TPDOs) |
| 5 | Event timer in ms (maximum time between transmissions) |
| 6 | SYNC start value |

**Transmission types**

| Value | Behavior |
| --- | --- |
| 0 | Synchronous, acyclic: sent on SYNC only if the data has changed |
| 1–240 | Synchronous, cyclic: sent on every n-th SYNC |
| 252 / 253 | RTR-only (synchronous / asynchronous), legacy |
| 254 | Asynchronous, manufacturer-specific event |
| 255 | Asynchronous, device-profile-specific event |

For an **RPDO** with a synchronous type, received data is buffered and applied at the next SYNC. For an asynchronous type it is applied immediately.

**PDO mapping parameter (`0x1600+n` / `0x1A00+n`):** subindex 0 holds the number of mapped objects, and subindexes 1…n each hold a 32-bit mapping entry:

$$\text{entry} = (\text{index} \ll 16) \mid (\text{subindex} \ll 8) \mid \text{length in bits}$$

For example, `0x60400010` maps the Controlword (16 bits) and `0x607A0020` maps the Target position (32 bits).

**Reconfiguration procedure** (only while the PDO is disabled, typically in Pre-operational):

1. Set bit 31 of the PDO COB-ID (disable).
2. Write `0` to mapping subindex 0.
3. Write the new mapping entries to subindexes 1…n.
4. Write the entry count `n` to subindex 0.
5. Set the transmission type (and event timer or inhibit time as required).
6. Clear bit 31 of the COB-ID (enable).

**Worked example (node 5, TPDO1 carrying Statusword and Position actual value)**

| Step | SDO write | Value |
| --- | --- | --- |
| Disable | `0x1800:01` | `0x80000185` |
| Clear mapping | `0x1A00:00` | `0` |
| Entry 1 | `0x1A00:01` | `0x60410010` |
| Entry 2 | `0x1A00:02` | `0x60640020` |
| Set count | `0x1A00:00` | `2` |
| Transmission type | `0x1800:02` | `1` |
| Enable | `0x1800:01` | `0x00000185` |

The payload is 6 bytes: Statusword (2 bytes, little-endian) followed by Position actual value (4 bytes, little-endian). A mapping whose total length exceeds 64 bits is rejected with abort code `0x06040042`. Many drives provide a default PDO mapping from the vendor. [Unverified] The default contents differ by vendor and firmware, so check the EDS or manual instead of assuming one.

### SYNC, TIME, and Emergency (EMCY)

**SYNC** (`0x080`) is a broadcast trigger used to align actions across nodes: TPDOs sample and transmit, and synchronous RPDOs are applied. The producer period is configured in `0x1006` in µs. SYNC has the highest priority of the cyclic messages. The residual jitter on the producer side is bounded by blocking from a frame already in progress, up to one maximum frame time (about 135 µs at 1 Mbit/s). All consumers receive the same SYNC edge at nearly the same instant, so node-to-node skew is small compared with producer-side jitter. [Inference] The achievable synchronization quality in practice also depends on each node's internal timer and interrupt latency.

**TIME** (`0x100`) distributes a 6-byte timestamp: milliseconds after midnight (28 bits) and days since 1 January 1984 (16 bits). It gives coarse time-of-day, not nanosecond-level clock distribution.

**EMCY** (`0x080 + ID`) is an event-driven 8-byte frame sent when a node detects an error:

| Bytes | Content |
| --- | --- |
| 0–1 | Emergency error code (little-endian) |
| 2 | Error register (copy of `0x1001`) |
| 3–7 | Manufacturer-specific |

Error code classes: `0x1000` generic, `0x2000` current, `0x3000` voltage, `0x4000` temperature, `0x5000` device hardware, `0x6000` device software, `0x8100` communication, `0x8130` heartbeat error, `0xFF00` device-specific. An error-reset frame with code `0x0000` is sent when the error clears. CiA 402 drives additionally expose the last error through object `0x603F` (Error code).

### CiA 402 Drive Profile

#### Scope and Key Objects

CiA 402 standardizes how a host commands a drive and reads back its state. Most objects live in the `0x6000` area. The principal ones:

| Index | Name | Type | Access |
| --- | --- | --- | --- |
| `0x603F` | Error code | UNSIGNED16 | ro |
| `0x6040` | Controlword | UNSIGNED16 | rww |
| `0x6041` | Statusword | UNSIGNED16 | ro |
| `0x605A`–`0x605E` | Quick stop, shutdown, disable operation, halt, fault reaction option codes | INTEGER16 | rw |
| `0x6060` / `0x6061` | Modes of operation / display | INTEGER8 | rw / ro |
| `0x6064` | Position actual value | INTEGER32 | ro |
| `0x6065` / `0x6066` | Following error window / time-out | UNSIGNED32 / UNSIGNED16 | rw |
| `0x6067` / `0x6068` | Position window / time | UNSIGNED32 / UNSIGNED16 | rw |
| `0x606C` | Velocity actual value | INTEGER32 | ro |
| `0x6071` | Target torque | INTEGER16 | rww |
| `0x6072` | Max torque | UNSIGNED16 | rw |
| `0x6077` | Torque actual value | INTEGER16 | ro |
| `0x607A` | Target position | INTEGER32 | rww |
| `0x607C` | Home offset | INTEGER32 | rw |
| `0x607D` | Software position limit (sub 1 min, sub 2 max) | INTEGER32 | rw |
| `0x607F` / `0x6081` | Max profile velocity / Profile velocity | UNSIGNED32 | rw |
| `0x6083` / `0x6084` / `0x6085` | Profile acceleration / deceleration / Quick stop deceleration | UNSIGNED32 | rw |
| `0x6098` / `0x6099` / `0x609A` | Homing method / speeds / acceleration | INTEGER8 / UNSIGNED32 | rw |
| `0x60B1` / `0x60B2` | Velocity offset / Torque offset | INTEGER32 / INTEGER16 | rww |
| `0x60C1` / `0x60C2` | Interpolation data record / time period | mixed | rw |
| `0x60F4` | Following error actual value | INTEGER32 | ro |
| `0x60FD` / `0x60FE` | Digital inputs / outputs | UNSIGNED32 | ro / rw |
| `0x60FF` | Target velocity | INTEGER32 | rww |
| `0x6502` | Supported drive modes | UNSIGNED32 | ro |

**Units:** position, velocity, and acceleration are expressed in **user units** defined by the drive's scaling (often encoder increments, increments per second, increments per second squared). Target and actual torque are typically expressed in **per-mille of the rated motor torque**. [Unverified] The way scaling is configured (factor group objects or vendor-specific objects) differs between drives and profile versions, so verify against the drive manual before commissioning motion.

#### Power State Machine

The drive's power stage is controlled by a Finite State Automaton (FSA). The host moves between states by writing command patterns into the Controlword and observes the result in the Statusword.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 410" width="100%" role="img" aria-label="CiA 402 power state machine">
<title>CiA 402 Power State Machine (svg_diagram)</title>
<circle cx="80" cy="20" r="5" fill="#888" />
<path d="M80,25 V50" stroke="#888" stroke-width="1.5" fill="none" marker-end="url(#arr)" />
<text x="90" y="40" font-family="sans-serif" font-size="11" fill="#888">0</text>
<rect x="15" y="50" width="130" height="60" rx="6" fill="#cfe8ff" stroke="#1f4e79" />
<text x="80" y="76" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Not ready to</text>
<text x="80" y="92" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">switch on</text>
<rect x="200" y="50" width="130" height="60" rx="6" fill="#cfe8ff" stroke="#1f4e79" />
<text x="265" y="76" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Switch on</text>
<text x="265" y="92" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">disabled</text>
<rect x="385" y="50" width="130" height="60" rx="6" fill="#cfe8ff" stroke="#1f4e79" />
<text x="450" y="76" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Ready to</text>
<text x="450" y="92" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">switch on</text>
<rect x="570" y="50" width="130" height="60" rx="6" fill="#cfe8ff" stroke="#1f4e79" />
<text x="635" y="84" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Switched on</text>
<rect x="755" y="50" width="130" height="60" rx="6" fill="#d9f2d0" stroke="#1f4e79" />
<text x="820" y="76" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Operation</text>
<text x="820" y="92" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">enabled</text>
<rect x="15" y="270" width="130" height="60" rx="6" fill="#ffd6d6" stroke="#7a1f1f" />
<text x="80" y="304" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Fault</text>
<rect x="385" y="270" width="130" height="60" rx="6" fill="#ffd6d6" stroke="#7a1f1f" />
<text x="450" y="296" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Fault reaction</text>
<text x="450" y="312" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">active</text>
<rect x="755" y="270" width="130" height="60" rx="6" fill="#ffe3b3" stroke="#8a5a00" />
<text x="820" y="296" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Quick stop</text>
<text x="820" y="312" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">active</text>
<line x1="145" y1="72" x2="200" y2="72" stroke="#888" stroke-width="1.5" marker-end="url(#arr)" />
<text x="172" y="66" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#888">1</text>
<line x1="330" y1="72" x2="385" y2="72" stroke="#888" stroke-width="1.5" marker-end="url(#arr)" />
<text x="357" y="66" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#888">2</text>
<line x1="515" y1="72" x2="570" y2="72" stroke="#888" stroke-width="1.5" marker-end="url(#arr)" />
<text x="542" y="66" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#888">3</text>
<line x1="700" y1="72" x2="755" y2="72" stroke="#888" stroke-width="1.5" marker-end="url(#arr)" />
<text x="727" y="66" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#888">4</text>
<line x1="385" y1="94" x2="330" y2="94" stroke="#888" stroke-width="1.5" marker-end="url(#arr)" />
<text x="357" y="107" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#888">7</text>
<line x1="570" y1="94" x2="515" y2="94" stroke="#888" stroke-width="1.5" marker-end="url(#arr)" />
<text x="542" y="107" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#888">6</text>
<line x1="755" y1="94" x2="700" y2="94" stroke="#888" stroke-width="1.5" marker-end="url(#arr)" />
<text x="727" y="107" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#888">5</text>
<path d="M800,50 V25 H450 V50" stroke="#888" stroke-width="1.5" fill="none" stroke-linejoin="round" marker-end="url(#arr)" />
<text x="625" y="19" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#888">8</text>
<path d="M600,110 V135 H292 V110" stroke="#888" stroke-width="1.5" fill="none" stroke-linejoin="round" marker-end="url(#arr)" />
<text x="446" y="130" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#888">10</text>
<path d="M775,110 V160 H258 V110" stroke="#888" stroke-width="1.5" fill="none" stroke-linejoin="round" marker-end="url(#arr)" />
<text x="520" y="155" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#888">9</text>
<path d="M820,110 V270" stroke="#888" stroke-width="1.5" fill="none" marker-end="url(#arr)" />
<text x="814" y="200" text-anchor="end" font-family="sans-serif" font-size="11" fill="#888">11</text>
<path d="M860,270 V110" stroke="#888" stroke-width="1.5" fill="none" marker-end="url(#arr)" />
<text x="868" y="200" font-family="sans-serif" font-size="11" fill="#888">16</text>
<path d="M790,330 V370 H232 V110" stroke="#888" stroke-width="1.5" fill="none" stroke-linejoin="round" marker-end="url(#arr)" />
<text x="520" y="364" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#888">12</text>
<path d="M80,270 V190 H208 V110" stroke="#888" stroke-width="1.5" fill="none" stroke-linejoin="round" marker-end="url(#arr)" />
<text x="120" y="184" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#888">15</text>
<path d="M385,300 H145" stroke="#888" stroke-width="1.5" fill="none" marker-end="url(#arr)" />
<text x="310" y="294" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#888">14</text>
<text x="450" y="190" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#888">fault in any state</text>
<path d="M450,198 V270" stroke="#888" stroke-width="1.5" stroke-dasharray="5,4" fill="none" marker-end="url(#arr)" />
<text x="462" y="240" font-family="sans-serif" font-size="11" fill="#888">13</text>
<text x="450" y="398" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#888">CiA 402 Power State Machine (svg_diagram)</text>
</svg>

| # | Transition | Trigger |
| --- | --- | --- |
| 0 | Start → Not ready to switch on | Power on or reset (automatic) |
| 1 | Not ready to switch on → Switch on disabled | Initialization complete (automatic) |
| 2 | Switch on disabled → Ready to switch on | **Shutdown** command |
| 3 | Ready to switch on → Switched on | **Switch on** command |
| 4 | Switched on → Operation enabled | **Enable operation** command |
| 5 | Operation enabled → Switched on | **Disable operation** command |
| 6 | Switched on → Ready to switch on | **Shutdown** command |
| 7 | Ready to switch on → Switch on disabled | **Quick stop** or **Disable voltage** |
| 8 | Operation enabled → Ready to switch on | **Shutdown** command |
| 9 | Operation enabled → Switch on disabled | **Disable voltage** command |
| 10 | Switched on → Switch on disabled | **Disable voltage** or **Quick stop** |
| 11 | Operation enabled → Quick stop active | **Quick stop** command |
| 12 | Quick stop active → Switch on disabled | Quick stop completed (depending on option code) or **Disable voltage** |
| 13 | Active state → Fault reaction active | Fault detected (automatic) |
| 14 | Fault reaction active → Fault | Fault reaction completed (automatic) |
| 15 | Fault → Switch on disabled | **Fault reset** (rising edge on bit 7, only if the cause is cleared) |
| 16 | Quick stop active → Operation enabled | **Enable operation** (only for option codes that remain in Quick stop active) |

The behavior during transitions 5, 8, 11, and 14 (free-wheel, ramp, or current-limited stop) is selected by the option-code objects `0x605C`, `0x605B`, `0x605A`, and `0x605E`. [Unverified] The set of supported option-code values is drive-dependent. Typically `0` disables the drive immediately, `1` or `2` decelerate on a ramp and then leave the Quick stop state, and `5` or `6` decelerate and remain in Quick stop active.

#### Controlword (`0x6040`)

| Bit | Name |
| --- | --- |
| 0 | Switch on |
| 1 | Enable voltage |
| 2 | Quick stop (active low) |
| 3 | Enable operation |
| 4–6 | Operation-mode specific |
| 7 | Fault reset (rising edge) |
| 8 | Halt |
| 9 | Operation-mode specific |
| 10 | Reserved |
| 11–15 | Manufacturer-specific |

**Command patterns** (bits 7, 3, 2, 1, 0; `x` means don't care)

| Command | Bit pattern | Typical value |
| --- | --- | --- |
| Shutdown | `0xxx x110` | `0x0006` |
| Switch on | `0xxx 0111` | `0x0007` |
| Switch on + Enable operation | `0xxx 1111` | `0x000F` |
| Disable voltage | `0xxx xx0x` | `0x0000` |
| Quick stop | `0xxx x01x` | `0x0002` |
| Disable operation | `0xxx 0111` | `0x0007` |
| Enable operation | `0xxx 1111` | `0x000F` |
| Fault reset | rising edge on bit 7 | `0x0080` (after writing `0x0000`) |

#### Statusword (`0x6041`)

| Bit | Name |
| --- | --- |
| 0 | Ready to switch on |
| 1 | Switched on |
| 2 | Operation enabled |
| 3 | Fault |
| 4 | Voltage enabled |
| 5 | Quick stop (0 = quick stop active) |
| 6 | Switch on disabled |
| 7 | Warning |
| 8 | Manufacturer-specific |
| 9 | Remote (1 = Controlword is being processed) |
| 10 | Target reached |
| 11 | Internal limit active |
| 12–13 | Operation-mode specific |
| 14–15 | Manufacturer-specific |

**Decoding the state** from the Statusword uses a mask and a compare value:

| State | Mask | Value |
| --- | --- | --- |
| Not ready to switch on | `0x004F` | `0x0000` |
| Switch on disabled | `0x004F` | `0x0040` |
| Ready to switch on | `0x006F` | `0x0021` |
| Switched on | `0x006F` | `0x0023` |
| Operation enabled | `0x006F` | `0x0027` |
| Quick stop active | `0x006F` | `0x0007` |
| Fault reaction active | `0x004F` | `0x000F` |
| Fault | `0x004F` | `0x0008` |

#### Modes of Operation

The host selects a mode by writing `0x6060`, and confirms it by reading `0x6061`. The mode value $m$ corresponds to bit $m-1$ in the **Supported drive modes** object `0x6502`. Change modes while the drive is not producing motion, and always verify `0x6061` before enabling.

| Value | Mode | Main objects |
| --- | --- | --- |
| 1 | Profile Position (pp) | `0x607A`, `0x6081`, `0x6083`, `0x6084` |
| 2 | Velocity (vl), legacy | Vendor and profile-version dependent |
| 3 | Profile Velocity (pv) | `0x60FF`, `0x6083`, `0x6084` |
| 4 | Profile Torque (tq) | `0x6071`, `0x6087`, `0x6077` |
| 6 | Homing (hm) | `0x6098`, `0x6099`, `0x609A`, `0x607C` |
| 7 | Interpolated Position (ip) | `0x60C1`, `0x60C2` |
| 8 | Cyclic Synchronous Position (csp) | `0x607A`, plus `0x60B1` and `0x60B2` feed-forward offsets |
| 9 | Cyclic Synchronous Velocity (csv) | `0x60FF`, plus `0x60B2` offset |
| 10 | Cyclic Synchronous Torque (cst) | `0x6071`, plus offset |
| 11 | Cyclic Synchronous Torque with Commutation Angle (cstca) | Torque plus commutation angle |

**Mode-specific Controlword and Statusword bits**

| Mode | Controlword bits | Statusword bits |
| --- | --- | --- |
| Profile Position | 4: new set-point, 5: change set immediately, 6: absolute (0) / relative (1), 8: halt, 9: change on set-point | 10: target reached, 12: set-point acknowledge, 13: following error |
| Profile Velocity | 8: halt | 10: target reached, 12: speed is zero, 13: max slippage error |
| Homing | 4: homing operation start, 8: halt | 10: target reached, 12: homing attained, 13: homing error |
| Interpolated Position | 4: enable interpolation | 12: interpolation active |
| csp / csv / cst | Bits 4–6 typically unused | 12: drive follows the command value, 13: following error (csp) |

**Profile Position handshake:** write `0x607A` (target), `0x6081` (profile velocity), and acceleration and deceleration. Then write Controlword `0x001F` (bit 4 set). The drive sets Statusword bit 12 to acknowledge. The host then clears bit 4 by writing `0x000F`. The drive clears bit 12 and later sets bit 10 when the target is reached. An absolute move uses bit 6 = 0.

**Homing methods** (`0x6098`): method `1`/`2` use a limit switch plus index pulse, `3`–`14` use home switch (and limit) plus index, `17`–`30` are the same without index, `33`/`34` use the index pulse only, and `35` sets the current position as the home position. Method numbers and behavior must be verified against the drive documentation. [Unverified] Some older drives use method `37` for "current position".

#### Cyclic Synchronous Modes for Robot Joints

In **csp**, the host's trajectory generator runs the position loop's outer part and the drive runs the inner velocity and current loops. The host sends a new Target position every cycle in an RPDO, and the drive interpolates between samples. Optional velocity-offset (`0x60B1`) and torque-offset (`0x60B2`) feed-forward values improve tracking. The host should send a position only a small step from the previous one, because the per-cycle increment is effectively a velocity command:

$$v \approx \frac{\Delta p}{T_{cycle}}$$

A smooth start-and-stop move of amplitude $A$ over duration $T$ can use a raised-cosine profile:

$$p(t) = p_0 + \frac{A}{2}\left(1 - \cos\frac{\pi t}{T}\right)$$

with peak velocity $v_{max} = \dfrac{\pi A}{2T}$ and peak acceleration $a_{max} = \dfrac{\pi^2 A}{2T^2}$. For $A = 20000$ counts and $T = 2$ s, $v_{max} \approx 15708$ counts/s and $a_{max} \approx 24674$ counts/s².

**Safety rule for csp:** before enabling operation, copy the Position actual value `0x6064` into Target position `0x607A`. Otherwise the drive may attempt to jump to a stale target the moment it is enabled.

#### Typical PDO Layout for CiA 402

| PDO | Content | Size |
| --- | --- | --- |
| RPDO1 (`0x200 + ID`) | Controlword (`0x6040`, 16 bit) + Target position (`0x607A`, 32 bit) | 6 bytes |
| TPDO1 (`0x180 + ID`) | Statusword (`0x6041`, 16 bit) + Position actual value (`0x6064`, 32 bit) | 6 bytes |
| RPDO2 (`0x300 + ID`) | Controlword + Target velocity (`0x60FF`) or Target torque (`0x6071`) | 6 or 4 bytes |
| TPDO2 (`0x280 + ID`) | Statusword + Velocity actual (`0x606C`) or Torque actual (`0x6077`) | 6 or 4 bytes |

Always include the Controlword in an RPDO that commands motion, so that a fault reset, quick stop, or halt can be commanded on the same frame. Always include the Statusword in a TPDO so the host sees state changes without extra traffic.

### Commissioning and Bring-up Sequence

```mermaid
sequenceDiagram
    participant M as Master
    participant D as Drive node 5
    D-->>M: Boot-up 0x705 data 0x00
    M->>D: NMT 0x80 enter pre-operational (optional)
    M->>D: SDO write 0x6060 = 8 (CSP)
    D-->>M: SDO response 0x60
    M->>D: SDO configure TPDO1 and RPDO1 mapping
    M->>D: SDO write 0x607A = actual position
    M->>D: SDO controlword 0x0006 then 0x0007 then 0x000F
    D-->>M: Statusword 0x0237 operation enabled
    M->>D: NMT 0x01 start node
    loop every 2 ms
        M->>D: RPDO1 0x205 controlword and target position
        M->>D: SYNC 0x080
        D-->>M: TPDO1 0x185 statusword and actual position
    end
```

**Example: raw frames with SocketCAN tools**

SocketCAN is the Linux CAN subsystem. A virtual interface lets you test without hardware.

```bash
# Real interface at 1 Mbit/s
sudo ip link set can0 up type can bitrate 1000000

# Or a virtual interface for simulation
sudo ip link add dev vcan0 type vcan
sudo ip link set up vcan0

candump can0                       # monitor all traffic
cansend can0 000#0105              # NMT start node 5
cansend can0 605#4041600000000000  # SDO read 0x6041:00
cansend can0 605#2F60600008000000  # SDO write 0x6060:00 = 8
cansend can0 605#2B40600006000000  # SDO write 0x6040:00 = 0x0006
cansend can0 205#0F0000100000      # RPDO1: controlword 0x000F, target 4096
cansend can0 080#                  # SYNC
```

| Frame | Meaning |
| --- | --- |
| `585#4B41600037020000` | SDO response: Statusword `0x0237`, operation enabled |
| `185#3702FA0F0000` | TPDO1: Statusword `0x0237`, position 4090 |
| `705#05` | Heartbeat, node in Operational |
| `085#1023030000000000` | EMCY: code `0x2310` (current class), error register `0x03` |

### Implementation Examples

**Frame classifier and EMCY decoder**

```python
import struct

PDO_BASES = {
    0x180: "TPDO1", 0x200: "RPDO1", 0x280: "TPDO2", 0x300: "RPDO2",
    0x380: "TPDO3", 0x400: "RPDO3", 0x480: "TPDO4", 0x500: "RPDO4",
}

def classify(cob_id):
    if cob_id == 0x000: return ("NMT", None)
    if cob_id == 0x080: return ("SYNC", None)
    if cob_id == 0x100: return ("TIME", None)
    if cob_id == 0x7E4: return ("LSS_SLAVE_TO_MASTER", None)
    if cob_id == 0x7E5: return ("LSS_MASTER_TO_SLAVE", None)
    base, node = cob_id & 0x780, cob_id & 0x7F
    if not 1 <= node <= 127:
        return ("UNKNOWN", None)
    if base == 0x080: return ("EMCY", node)
    if base in PDO_BASES: return (PDO_BASES[base], node)
    if base == 0x580: return ("SDO_TX", node)
    if base == 0x600: return ("SDO_RX", node)
    if base == 0x700: return ("HEARTBEAT", node)
    return ("UNKNOWN", None)

def decode_emcy(data: bytes):
    code, reg = struct.unpack_from("<HB", data, 0)
    return {"error_code": f"0x{code:04X}",
            "error_register": f"0x{reg:02X}",
            "manufacturer": data[3:8].hex(" ")}

for cid in (0x000, 0x080, 0x085, 0x185, 0x605, 0x585, 0x705):
    print(f"0x{cid:03X}", classify(cid))
print(decode_emcy(bytes.fromhex("1023030000000000")))
```

**Output**



```
0x000 ('NMT', None)
0x080 ('SYNC', None)
0x085 ('EMCY', 5)
0x185 ('TPDO1', 5)
0x605 ('SDO_RX', 5)
0x585 ('SDO_TX', 5)
0x705 ('HEARTBEAT', 5)
{'error_code': '0x2310', 'error_register': '0x03', 'manufacturer': '00 00 00 00 00'}
```

**Minimal SDO client, CiA 402 state machine, and csp move (python-can)**

This example uses only `python-can`. It implements expedited SDO transfers by hand so the frame format is explicit. It is a teaching sketch: a production robot controller needs real-time scheduling (for example a PREEMPT_RT kernel and a compiled implementation), full SDO segmented/block support, and proper error handling.

```python
import math
import struct
import time
import can

NODE = 5


class SdoAbort(Exception):
    def __init__(self, index, sub, code):
        super().__init__(f"SDO abort 0x{index:04X}:{sub:02X} code=0x{code:08X}")
        self.code = code


class SdoClient:
    """Expedited SDO only (1 to 4 bytes)."""

    def __init__(self, bus, node_id, timeout=0.5):
        self.bus, self.timeout = bus, timeout
        self.tx_id = 0x600 + node_id
        self.rx_id = 0x580 + node_id

    def _exchange(self, payload):
        self.bus.send(can.Message(arbitration_id=self.tx_id, data=payload,
                                  is_extended_id=False))
        deadline = time.monotonic() + self.timeout
        while True:
            remaining = deadline - time.monotonic()
            if remaining <= 0:
                raise TimeoutError("SDO timeout")
            msg = self.bus.recv(remaining)
            if msg and msg.arbitration_id == self.rx_id and len(msg.data) == 8:
                return bytes(msg.data)  # other traffic is ignored here

    def download(self, index, sub, value, size):
        cmd = 0x20 | ((4 - size) \<\< 2) | 0x02 | 0x01
        data = value.to_bytes(size, "little", signed=value < 0).ljust(4, b"\x00")
        resp = self._exchange(struct.pack("<BHB", cmd, index, sub) + data)
        if resp[0] == 0x80:
            raise SdoAbort(index, sub, struct.unpack_from("<I", resp, 4)[0])
        if resp[0] != 0x60:
            raise ConnectionError(f"Unexpected SDO response 0x{resp[0]:02X}")

    def upload(self, index, sub, signed=False):
        resp = self._exchange(struct.pack("<BHB", 0x40, index, sub) + bytes(4))
        if resp[0] == 0x80:
            raise SdoAbort(index, sub, struct.unpack_from("<I", resp, 4)[0])
        if resp[0] \>\> 5 != 2 or not resp[0] & 0x02:
            raise NotImplementedError("segmented upload not supported")
        n = 4 - ((resp[0] >> 2) & 0x03) if resp[0] & 0x01 else 4
        return int.from_bytes(resp[4:4 + n], "little", signed=signed)


def decode_state(sw):
    if sw & 0x4F == 0x00: return "NOT_READY_TO_SWITCH_ON"
    if sw & 0x4F == 0x40: return "SWITCH_ON_DISABLED"
    if sw & 0x6F == 0x21: return "READY_TO_SWITCH_ON"
    if sw & 0x6F == 0x23: return "SWITCHED_ON"
    if sw & 0x6F == 0x27: return "OPERATION_ENABLED"
    if sw & 0x6F == 0x07: return "QUICK_STOP_ACTIVE"
    if sw & 0x4F == 0x0F: return "FAULT_REACTION_ACTIVE"
    if sw & 0x4F == 0x08: return "FAULT"
    return "UNKNOWN"


def enable_drive(sdo, timeout=5.0):
    deadline = time.monotonic() + timeout
    while time.monotonic() < deadline:
        sw = sdo.upload(0x6041, 0)
        state = decode_state(sw)
        print(f"0x{sw:04X} {state}")
        if state == "OPERATION_ENABLED":
            return
        if state == "FAULT":
            err = sdo.upload(0x603F, 0)
            print(f"fault, error code 0x{err:04X}")
            sdo.download(0x6040, 0, 0x0000, 2)
            sdo.download(0x6040, 0, 0x0080, 2)      # rising edge on bit 7
        elif state == "SWITCH_ON_DISABLED":
            sdo.download(0x6040, 0, 0x0006, 2)      # shutdown
        elif state == "READY_TO_SWITCH_ON":
            sdo.download(0x6040, 0, 0x0007, 2)      # switch on
        elif state == "SWITCHED_ON":
            sdo.download(0x6040, 0, 0x000F, 2)      # enable operation
        elif state == "QUICK_STOP_ACTIVE":
            sdo.download(0x6040, 0, 0x0000, 2)      # disable voltage
        time.sleep(0.02)
    raise TimeoutError("drive did not reach OPERATION_ENABLED")


def map_pdo(sdo, comm_idx, map_idx, cob_id, trans_type, entries):
    sdo.download(comm_idx, 1, 0x80000000 | cob_id, 4)    # invalidate
    sdo.download(map_idx, 0, 0, 1)                       # clear mapping
    for i, (index, sub, bits) in enumerate(entries, start=1):
        sdo.download(map_idx, i, (index << 16) | (sub << 8) | bits, 4)
    sdo.download(map_idx, 0, len(entries), 1)
    sdo.download(comm_idx, 2, trans_type, 1)
    sdo.download(comm_idx, 1, cob_id, 4)                 # validate


def csp_ramp(bus, node_id, p0, amplitude, duration, cycle=0.002):
    rpdo_id, tpdo_id = 0x200 + node_id, 0x180 + node_id
    sync = can.Message(arbitration_id=0x080, data=[], is_extended_id=False)
    steps = int(duration / cycle)
    next_t = time.monotonic()
    status = None
    for k in range(steps + 1):
        s = 0.5 * (1 - math.cos(math.pi * k / steps))
        target = p0 + int(round(amplitude * s))
        bus.send(can.Message(arbitration_id=rpdo_id,
                             data=struct.pack("<Hi", 0x000F, target),
                             is_extended_id=False))
        bus.send(sync)
        deadline = next_t + cycle
        while (remaining := deadline - time.monotonic()) > 0:
            msg = bus.recv(remaining)
            if msg and msg.arbitration_id == tpdo_id and len(msg.data) == 6:
                status = struct.unpack("<Hi", msg.data)
        next_t += cycle
        if status and status[0] & 0x08:
            raise RuntimeError("drive fault during motion")
    return status


def main():
    with can.Bus(interface="socketcan", channel="can0") as bus:
        sdo = SdoClient(bus, NODE)
        bus.send(can.Message(arbitration_id=0x000, data=[0x80, NODE],
                             is_extended_id=False))     # pre-operational
        time.sleep(0.1)

        sdo.download(0x1017, 0, 100, 2)                 # heartbeat every 100 ms
        sdo.download(0x6060, 0, 8, 1)                   # csp
        if sdo.upload(0x6061, 0, signed=True) != 8:
            raise RuntimeError("drive did not accept csp mode")

        map_pdo(sdo, 0x1800, 0x1A00, 0x180 + NODE, 1,
                [(0x6041, 0, 16), (0x6064, 0, 32)])
        map_pdo(sdo, 0x1400, 0x1600, 0x200 + NODE, 1,
                [(0x6040, 0, 16), (0x607A, 0, 32)])

        p0 = sdo.upload(0x6064, 0, signed=True)
        sdo.download(0x607A, 0, p0, 4)                  # target = actual, no jump
        enable_drive(sdo)

        bus.send(can.Message(arbitration_id=0x000, data=[0x01, NODE],
                             is_extended_id=False))     # operational
        print(csp_ramp(bus, NODE, p0, amplitude=20000, duration=2.0))

        sdo.download(0x6040, 0, 0x0007, 2)              # disable operation
        sdo.download(0x6040, 0, 0x0006, 2)              # shutdown


if __name__ == "__main__":
    main()
```

**Output** (illustrative, statusword values vary by drive)



```
0x0250 SWITCH_ON_DISABLED
0x0231 READY_TO_SWITCH_ON
0x0233 SWITCHED_ON
0x0237 OPERATION_ENABLED
```

Behavior may vary by library version: [Unverified] in `python-can` releases older than 4.2 the keyword `interface=` was named `bustype=`, so check the installed version. Note also that the user-space Python loop above has non-deterministic timing. For a real robot, run the cyclic part in a real-time process, or let the kernel send SYNC periodically (for example with SocketCAN's broadcast manager through `bus.send_periodic`).

### Performance and Timing Design

- **Cycle time versus bus load:** choose the PDO cycle from the control loop requirement, then verify worst-case utilization with the frame-cost formula. Add margin for EMCY, heartbeat, and occasional SDO traffic.
- **Keep PDOs short:** fewer bytes mean shorter frames. A 6-byte PDO costs 115 worst-case bits against 135 for an 8-byte PDO.
- **Use SYNC for multi-axis coordination:** with synchronous RPDOs, all axes apply their new targets at the same SYNC edge, and TPDOs sample at the same instant. This is important for coordinated robot joints.
- **Separate fast and slow data:** put position and status in synchronous PDOs, and slow data (temperature, diagnostics) in lower-rate event-timer PDOs or SDO polling.
- **Latency budget:** end-to-end delay is roughly the host cycle, plus the SYNC-to-application delay at the drive, plus the drive's internal interpolation delay. [Inference] A node's internal processing delay often exceeds the bus transmission time, so measure it on the real drive.
- **Multiple buses:** high axis counts or high rates are commonly split over several CAN channels instead of overloading one bus.
- **CAN FD option:** CANopen FD (CiA 1301) uses CAN FD frames with larger payloads and a faster data phase, which relaxes the 8-byte PDO limit. [Unverified] Supported features and device availability depend on the CiA 1301 version and the specific products.

### Reliability Engineering

**Key Points**

- **Heartbeat on both sides:** the drive should produce a heartbeat (`0x1017`), and the controller should consume it. Many drives can also monitor the controller's heartbeat (`0x1016`) and react through the error-behavior object (`0x1029`) and the CiA 402 option codes.
- **Controlword stream as a watchdog:** a drive in csp mode that stops receiving fresh targets should be configured to stop, hold, or fault. Verify this behavior on the specific drive.
- **Monitor the Statusword every cycle:** fault bit 3, warning bit 7, and following-error bit 13 must be checked by the control loop, not just logged.
- **Respect state dependencies:** a Controlword write that is invalid for the present state is ignored or leads to an unexpected state. The host should read back the Statusword instead of assuming a transition happened.
- **SDO retries:** retry reads. Retry writes only if they are idempotent. Expedited writes of absolute values are idempotent, but a "start" bit or counter-style command is not.
- **Store parameters deliberately:** writing `save` to `0x1010` writes non-volatile memory, which has limited endurance. Do not store on every start-up or cyclically.
- **Diagnostics:** count CAN error frames, bus-off events, EMCY messages, and heartbeat timeouts per node. Rising counts usually indicate wiring, termination, grounding, or bit-rate problems.
- **Log the cause of a fault:** read `0x603F`, `0x1001`, and `0x1003` when the Statusword reports a fault, before resetting it.

### Security and Safety Considerations

- **No built-in security:** CAN frames are broadcast, unauthenticated, and unencrypted. Any device on the bus can send NMT commands, write SDOs, or impersonate a node. Treat the CAN bus as a trusted, physically protected segment, and place gateways with filtering and authentication between it and IT networks.
- **NMT and SDO are powerful:** a rogue NMT reset or an SDO write to `0x6040`, `0x6060`, or a limit object can cause unexpected motion. Restrict physical access, and limit which gateway functions are exposed.
- **CiA 402 is not a safety function:** the Controlword commands `Disable voltage` and `Quick stop` are ordinary control commands. Safety functions such as **Safe Torque Off (STO)** must use certified safety hardware or a safety protocol (for example CANopen Safety, CiA 304, or separate safety wiring), designed to a standard such as ISO 13849 or IEC 61508. [Inference] In practice, STO is almost always a separate hardware channel on the drive.
- **Protect configuration:** software position limits (`0x607D`), max velocity (`0x607F`), max torque (`0x6072`), and following-error window (`0x6065`) are the last line of defense against runaway motion from a bad command. Set them during commissioning and lock them down.

### Testing and Tooling

- **Virtual bus:** use `vcan0` plus a software node (for example a simulated drive that answers SDOs and runs a state machine) to develop host logic before touching hardware.
- **Analyzers:** `candump`, `cansniffer`, and Wireshark (which has a CANopen dissector for SocketCAN captures) show NMT, SDO, PDO, and EMCY traffic in decoded form. Hardware tools from Vector, PEAK, and others add timestamping and error-frame capture.
- **Stacks and libraries:** open-source options include CANopenNode (C, embedded), Lely core (C/C++), and python-canopen (Python, scripting). The ros2_canopen project integrates CANopen and CiA 402 drives with ROS 2 through the Lely stack. [Unverified] Feature coverage and maintenance status vary across these projects, so check each repository before committing to one.
- **EDS-driven design:** generate register definitions and PDO configuration from the drive's EDS, so index and scaling mistakes live in one place.
- **Automated tests:** cover every state transition, fault injection and fault reset, heartbeat loss, mode changes, boundary SDO values, abort codes, PDO remapping with invalid entries, bus-off recovery, and power-cycle behavior.

### Robotics and Industry 4.0 Integration

- **Joint-level control:** each joint drive of a robot arm, an AGV, or a gantry is a CANopen node. The motion controller runs the trajectory generator and sends csp targets (or csv and cst for torque-controlled or compliant control) with SYNC alignment.
- **Gripper, tool changer, and peripheral devices:** many electric grippers and I/O modules expose CiA 402 or CiA 401 interfaces, so one master stack covers the whole cell.
- **Multi-vendor interchangeability:** the standardized state machine, Controlword, and Statusword mean a drive can be replaced by another vendor's CiA 402 drive with only scaling and tuning changes. Vendor-specific objects (tuning, brake control, extended modes) still need drive-specific code.
- **Gateway pattern:** an edge computer reads actual values, status, and diagnostics from the drives and publishes them as named tags with units and quality over OPC UA or MQTT. The CANopen object dictionary provides the register-to-tag map, and the CAN segment stays inside the machine. [Inference] Condition-monitoring data (motor current, temperature, following error, EMCY history) is the typical payload for predictive-maintenance analytics.
- **CANopen over EtherCAT:** the same OD and CiA 402 state machine run over EtherCAT (CoE), where SDOs and PDOs are carried in EtherCAT frames. This lets software written for the CiA 402 object model be reused when a machine moves from CAN to EtherCAT for higher cycle rates and tighter synchronization.
- **When to prefer another bus:** CAN is deterministic through priority arbitration, but its bandwidth (1 Mbit/s classic) and the lack of a distributed clock limit very high axis counts and sub-millisecond synchronization. Real-time Ethernet fieldbuses are the usual choice for large multi-axis systems.

### Common Pitfalls

| Pitfall | Symptom | Remedy |
| --- | --- | --- |
| Missing or extra 120 Ω termination | Intermittent errors, bus-off at high bit rate | Terminate both physical ends only, check about 60 Ω across CAN_H and CAN_L |
| Bit-rate mismatch or wrong node ID | Node silent or conflicting identifiers | Verify bit rate and unique node IDs, use LSS when needed |
| Writing mapping while the PDO is valid | SDO abort or ignored mapping | Disable the PDO (bit 31), remap, then re-enable |
| Mapping too many bits | Abort `0x06040042` | Keep total mapping within 64 bits (classic CAN) |
| Forgetting NMT Start | No PDO traffic even though the drive responds to SDOs | Send NMT Start (`0x01`) after configuration |
| Ignoring little-endian order | Wrong values in manual frame decoding | Decode multi-byte fields low byte first |
| Wrong Controlword sequence | Drive stuck in Switch on disabled or Ready to switch on | Step through Shutdown, Switch on, Enable operation, reading the Statusword each time |
| Fault reset without a rising edge | Fault does not clear | Write `0x0000` then `0x0080`, and clear the fault cause first |
| csp enable with stale target | Jump or following-error fault on enable | Copy actual position to target before enabling |
| Changing mode while enabled | Rejected mode change or unexpected motion | Change the mode with the drive disabled, verify `0x6061` |
| Assuming default PDO mapping | Misinterpreted PDO bytes | Read and set the mapping explicitly at start-up |
| Unit mismatch | Motion much faster or slower than commanded | Confirm scaling, position/velocity/acceleration units, and torque per-mille meaning |
| Polling with SDO in the control loop | Latency and bus overload | Move cyclic data into PDOs |
| Storing parameters repeatedly | Premature flash wear | Save only on deliberate configuration changes |
| No heartbeat monitoring | Dead node goes unnoticed | Configure producer and consumer heartbeat, and react to timeouts |

**Conclusion**

CANopen builds a complete device model on top of CAN: an object dictionary for every variable, SDOs for confirmed configuration access, PDOs for compact real-time process data, NMT and heartbeat for node supervision, and SYNC, TIME, and EMCY for coordination and diagnostics. CiA 402 adds a standard power state machine, the Controlword and Statusword pair, and a family of position, velocity, torque, homing, and cyclic synchronous modes. Together they let a motion controller drive heterogeneous axes through one interface. A robust integration depends on correct PDO mapping, careful state-machine sequencing, bus-load budgeting, heartbeat and fault handling, and a clear separation between ordinary control and certified safety functions.

**Related Topics**

- CANopen FD (CiA 1301) and CAN FD frame formats
- CANopen over EtherCAT (CoE) and EtherCAT distributed clocks
- Layer Setting Services (CiA 305) for node-ID and bit-rate commissioning
- CANopen Safety (CiA 304) and Safe Torque Off integration
- Motion control theory: servo loops, feed-forward, and trajectory generation
- ros2_canopen and ROS 2 hardware interfaces for CiA 402 drives
- EDS/DCF/XDD tooling and code generation from device descriptions
- CAN bus diagnostics, bus-load analysis, and fault confinement
- Gateways from CANopen to OPC UA and MQTT for Industry 4.0 data models