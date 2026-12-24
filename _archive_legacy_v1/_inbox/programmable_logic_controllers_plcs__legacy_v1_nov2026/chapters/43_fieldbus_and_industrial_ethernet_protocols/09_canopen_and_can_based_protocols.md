## CANopen and CAN Based Protocols

<syllabot_broad_topic/>

### Overview and Scope

**Controller Area Network (CAN)** is a serial, multi-master, message-oriented bus originally developed by Bosch for automotive use. It is defined in **ISO 11898**, which covers the data link layer (ISO 11898-1) and the physical layer (ISO 11898-2 high-speed, ISO 11898-3 fault-tolerant low-speed). CAN itself defines only layers 1 and 2 of the OSI model: frame formats, bus arbitration, error detection and error confinement. It does not define how a message is interpreted, who sends what, or how devices are configured.

**Higher-layer protocols** fill that gap by defining addressing, data semantics, configuration, startup and supervision. The main CAN-based protocols seen with PLCs and industrial automation are:

| Protocol | Governing body | Typical domain | Key characteristic |
| --- | --- | --- | --- |
| **CANopen** (CiA 301) | CAN in Automation (CiA) | Machine control, motion, medical, general automation | Object dictionary, PDO/SDO, NMT, device profiles |
| **DeviceNet** | ODVA | Discrete manufacturing, I/O | CIP over CAN, predefined master/slave connection set |
| **SAE J1939** | SAE | Heavy vehicles, engines, generators | 29-bit identifiers, parameter group numbers (PGN) |
| **CANaerospace / ARINC 825** | Various | Aerospace | Standardized message definitions |
| **NMEA 2000** | NMEA | Marine | Based on J1939 concepts |
| **ISOBUS (ISO 11783)** | ISO | Agriculture | Based on J1939 |
| **CAN FD based profiles** (CiA 1301) | CiA | Newer CANopen FD | Larger payload, faster data phase |
| **Proprietary CAN protocols** | Vendors | Drives, sensors, I/O modules | Custom identifier and data layout |

**Key Points**

- CAN gives deterministic arbitration and strong error handling, but it has an 8-byte payload in classical CAN and limited bus length at high bit rates.
- CANopen adds an **Object Dictionary (OD)**, **PDO** for cyclic data, **SDO** for configuration, **NMT** for state control and supervision mechanisms.
- A PLC normally appears on a CANopen network as the **NMT master** (through a CAN interface module or gateway), and I/O, drives and sensors appear as **NMT slaves**.
- Device behavior is standardized through **CiA device profiles**, such as CiA 401 (generic I/O) and CiA 402 (drives and motion control).
- Figures in this material are commonly published values. Always confirm limits against the CiA specification and the vendor manual for the module in use.

### CAN Fundamentals

#### Physical Layer (ISO 11898-2)

CAN uses a **differential two-wire bus** (CAN_H and CAN_L) with a ground reference. The bus has two logical states:

| State | Bus level | Differential voltage (typical) |
| --- | --- | --- |
| **Dominant** (logical 0) | CAN_H about 3.5 V, CAN_L about 1.5 V | about 2 V |
| **Recessive** (logical 1) | Both about 2.5 V | about 0 V |

A dominant bit overwrites a recessive bit when two nodes transmit simultaneously. This is the basis of bitwise arbitration.

**Topology and termination.** The bus is a linear trunk (daisy chain) with a **120 Ω** terminating resistor at each end. With both terminators in place, a powered-off bus measured between CAN_H and CAN_L should read about 60 Ω. Stub (drop) lines should be as short as possible, and the allowed stub length falls as bit rate rises.

**Bit rate versus length.** Because a bit must propagate to the farthest node and back within the bit time, maximum bus length falls as bit rate rises:

| Bit rate | Typical maximum trunk length |
| --- | --- |
| 1 Mbit/s | about 25 m |
| 500 kbit/s | about 100 m |
| 250 kbit/s | about 250 m |
| 125 kbit/s | about 500 m |
| 50 kbit/s | about 1000 m |
| 20 kbit/s | about 2500 m |
| 10 kbit/s | about 5000 m |

These values come from CiA recommendations and depend on cable quality, node count and transceiver propagation delay. [Unverified: exact limits for a specific installation.]

**Connectors and wiring.** Common connectors are 9-pin D-sub (CiA 303-1 pinout: pin 2 CAN_L, pin 7 CAN_H, pin 3 GND), M12 5-pin (DeviceNet and CANopen variants), and screw terminals. Use shielded twisted-pair cable with about 120 Ω characteristic impedance and keep it away from power cabling.

#### Bit Timing

One bit is divided into **time quanta (tq)** and four segments:

| Segment | Purpose |
| --- | --- |
| **Sync_Seg** | Always 1 tq, edges are expected here |
| **Prop_Seg** | Compensates for physical propagation delays |
| **Phase_Seg1** | Can be lengthened during resynchronization |
| **Phase_Seg2** | Can be shortened during resynchronization |

The nominal bit time and bit rate are:

$$t_{bit} = t_q \times (1 + N_{Prop} + N_{PS1} + N_{PS2})$$



$$f_{bit} = \frac{1}{t_{bit}}$$

The **sample point** sits at the end of Phase_Seg1 and is usually set to about 75 to 87.5 percent of the bit time. CiA recommends 87.5 percent for CANopen at most bit rates. [Unverified: the recommended value can vary by bit rate and specification revision.]

**Example**

A controller with an 8 MHz clock, a prescaler of 1 and a bit time of 16 tq gives $t_q = 125\ \text{ns}$ and:

$$t_{bit} = 125\ \text{ns} \times 16 = 2\ \mu s \Rightarrow f_{bit} = 500\ \text{kbit/s}$$

With Sync_Seg = 1, Prop_Seg = 7, Phase_Seg1 = 7 and Phase_Seg2 = 1... the sample point is at $(1+7+7)/16 = 93.75\%$. A common alternative is Prop_Seg = 5, Phase_Seg1 = 8 and Phase_Seg2 = 2, which gives $(1+5+8)/16 = 87.5\%$.

All nodes on a bus must use the same bit rate and compatible sample points.

#### Frame Formats

Classical CAN defines four frame types:

| Frame | Purpose |
| --- | --- |
| **Data frame** | Carries 0 to 8 bytes of data |
| **Remote frame** | Requests a data frame with the same identifier (RTR bit set) |
| **Error frame** | Sent by any node that detects an error |
| **Overload frame** | Requests an additional delay between frames |

**Standard (base) data frame, 11-bit identifier:**

| Field | Size (bits) | Notes |
| --- | --- | --- |
| SOF | 1 | Start of frame, dominant |
| Identifier | 11 | Also defines priority (lower value wins) |
| RTR | 1 | 0 for data frame, 1 for remote frame |
| IDE | 1 | 0 for standard, 1 for extended |
| r0 | 1 | Reserved |
| DLC | 4 | Number of data bytes (0 to 8 in classical CAN) |
| Data | 0 to 64 | 0 to 8 bytes |
| CRC | 15 | CRC-15 sequence |
| CRC delimiter | 1 | Recessive |
| ACK slot | 1 | Transmitter sends recessive, any receiver that got a valid frame drives dominant |
| ACK delimiter | 1 | Recessive |
| EOF | 7 | Recessive |
| IFS | 3 | Intermission |

**Extended frame** uses a 29-bit identifier (11-bit base ID, SRR and IDE bits set recessive, then 18 additional ID bits). SAE J1939 and some proprietary protocols use 29-bit identifiers. CANopen uses 11-bit identifiers.

**Bit stuffing.** After five consecutive bits of the same polarity, the transmitter inserts a bit of the opposite polarity. Receivers remove it. Stuffing keeps enough edges on the bus for resynchronization, and it makes the actual frame length variable.

**Worst-case frame length** for a standard frame with $n$ data bytes (including stuffing and intermission) is:

$$L_{max} = 8n + 44 + \left\lfloor \frac{34 + 8n - 1}{4} \right\rfloor \text{ bits}$$

**Example**

For $n = 8$:

$$L_{max} = 64 + 44 + \left\lfloor \frac{97}{4} \right\rfloor = 108 + 24 = 132\ \text{bits}$$

At 500 kbit/s a bit lasts 2 µs, so the worst-case frame takes $132 \times 2\ \mu s = 264\ \mu s$. An unstuffed 8-byte frame is about 111 bits (including intermission).

#### Arbitration and Priority

When several nodes start transmitting together, each node monitors the bus while sending its identifier. A node that sends a recessive bit but reads a dominant bit has lost arbitration and stops transmitting immediately, then retries after the bus is free. The lowest identifier wins and no bandwidth is lost, so the highest-priority message is never delayed by a collision.

```mermaid
sequenceDiagram
    participant A as Node A (ID 0x100)
    participant B as Node B (ID 0x180)
    participant Bus as CAN Bus
    A->>Bus: SOF, ID bits 0 0 1 0 0 0 0 0 0 0 0
    B->>Bus: SOF, ID bits 0 0 1 1 0 0 0 0 0 0 0
    Note over A,B: At the 4th ID bit, A sends 0 (dominant), B sends 1 (recessive)
    Bus-->>B: Reads 0, B has lost arbitration
    B--xBus: B stops transmitting, becomes receiver
    A->>Bus: Continues with the rest of its frame
    B->>Bus: Retries after bus becomes idle
```

#### Error Detection and Confinement

CAN uses five error detection mechanisms:

| Mechanism | What it detects |
| --- | --- |
| Bit monitoring | Transmitter reads back a different bit than it sent (outside arbitration and ACK) |
| Bit stuffing check | Six consecutive equal bits |
| Frame check | Fixed-format fields (delimiters, EOF) with illegal values |
| ACK check | No receiver acknowledged the frame |
| CRC check | Calculated CRC differs from the received CRC |

Each node keeps a **Transmit Error Counter (TEC)** and **Receive Error Counter (REC)**:

| State | Condition | Behavior |
| --- | --- | --- |
| **Error Active** | TEC and REC below 128 | Sends active error flags (6 dominant bits) |
| **Error Passive** | TEC or REC at 128 or more | Sends passive error flags (6 recessive bits), waits 8 extra bit times after transmitting |
| **Bus Off** | TEC above 255 | Stops participating until it recovers (128 occurrences of 11 recessive bits, or a software restart, depending on the controller) |

Bus-off is a protective fail-silent behavior that stops a faulty node from blocking the bus. In CANopen, a controller entering bus-off is a common cause of "node vanishes" faults, so applications should monitor and handle it.

#### CAN FD Overview

**CAN FD (Flexible Data-rate)**, standardized in ISO 11898-1:2015, extends classical CAN:

| Feature | Classical CAN | CAN FD |
| --- | --- | --- |
| Max data bytes | 8 | 64 |
| Arbitration phase rate | up to 1 Mbit/s | up to 1 Mbit/s |
| Data phase rate | same as arbitration | Faster, commonly up to 5 Mbit/s or higher with suitable transceivers |
| CRC | 15 bit | 17 bit (up to 16 data bytes) or 21 bit (above 16 bytes) |
| Control bits | IDE, RTR | FDF, BRS, ESI |

The **BRS** (Bit Rate Switch) bit makes the controller switch to the faster rate after arbitration. CAN FD and classical CAN nodes cannot share a bus unless the classical nodes are CAN FD tolerant. **CAN XL** (CiA 610 series, ISO 11898-1:2024) extends payloads to 2048 bytes. [Unverified: availability of CAN XL in PLC-class products is limited and changing.]

### CANopen Architecture

CANopen is defined primarily by **CiA 301** (application layer and communication profile), standardized as **EN 50325-4**. It builds on CAN and adds a structured model.

```mermaid
flowchart TD
    A["Device Profile - CiA 401, 402, 404 and others"] --> B["Application Layer and Communication Profile - CiA 301"]
    B --> C["Object Dictionary"]
    B --> D["Communication Objects: NMT, SYNC, EMCY, TIME, PDO, SDO, Heartbeat"]
    D --> E["CAN Data Link Layer - ISO 11898-1"]
    E --> F["CAN Physical Layer - ISO 11898-2"]
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 400" width="760" height="400" role="img">
<title>CANopen Layered Model (svg_diagram)</title>
<rect x="0" y="0" width="760" height="400" fill="#ffffff" stroke="#888888" />
<text x="380" y="30" font-family="sans-serif" font-size="18" font-weight="bold" text-anchor="middle" fill="#111111">CANopen Layered Model (svg_diagram)</text>
<rect x="40" y="55" width="680" height="60" fill="#cfe8ff" stroke="#555555" />
<text x="380" y="80" font-family="sans-serif" font-size="14" font-weight="bold" text-anchor="middle" fill="#111111">Device Profiles</text>
<text x="380" y="100" font-family="sans-serif" font-size="13" text-anchor="middle" fill="#111111">CiA 401 I/O | CiA 402 Drives | CiA 404 Measuring | CiA 406 Encoders</text>
<rect x="40" y="125" width="680" height="95" fill="#d8f0d0" stroke="#555555" />
<text x="380" y="148" font-family="sans-serif" font-size="14" font-weight="bold" text-anchor="middle" fill="#111111">CiA 301 Application Layer and Communication Profile</text>
<rect x="55" y="160" width="130" height="48" fill="#ffffff" stroke="#555555" />
<text x="120" y="182" font-family="sans-serif" font-size="12" text-anchor="middle" fill="#111111">Object Dictionary</text>
<text x="120" y="198" font-family="sans-serif" font-size="11" text-anchor="middle" fill="#111111">index / sub-index</text>
<rect x="195" y="160" width="100" height="48" fill="#ffffff" stroke="#555555" />
<text x="245" y="188" font-family="sans-serif" font-size="12" text-anchor="middle" fill="#111111">SDO</text>
<rect x="305" y="160" width="100" height="48" fill="#ffffff" stroke="#555555" />
<text x="355" y="188" font-family="sans-serif" font-size="12" text-anchor="middle" fill="#111111">PDO</text>
<rect x="415" y="160" width="100" height="48" fill="#ffffff" stroke="#555555" />
<text x="465" y="188" font-family="sans-serif" font-size="12" text-anchor="middle" fill="#111111">NMT / Heartbeat</text>
<rect x="525" y="160" width="180" height="48" fill="#ffffff" stroke="#555555" />
<text x="615" y="188" font-family="sans-serif" font-size="12" text-anchor="middle" fill="#111111">SYNC / EMCY / TIME</text>
<rect x="40" y="230" width="680" height="60" fill="#ffe9b8" stroke="#555555" />
<text x="380" y="255" font-family="sans-serif" font-size="14" font-weight="bold" text-anchor="middle" fill="#111111">CAN Data Link Layer (ISO 11898-1)</text>
<text x="380" y="275" font-family="sans-serif" font-size="13" text-anchor="middle" fill="#111111">Frames, arbitration, CRC, error confinement</text>
<rect x="40" y="300" width="680" height="60" fill="#f5d8d8" stroke="#555555" />
<text x="380" y="325" font-family="sans-serif" font-size="14" font-weight="bold" text-anchor="middle" fill="#111111">CAN Physical Layer (ISO 11898-2)</text>
<text x="380" y="345" font-family="sans-serif" font-size="13" text-anchor="middle" fill="#111111">Differential bus, 120 ohm termination, 10 kbit/s to 1 Mbit/s</text>
</svg>

#### Key Concepts

- **Node-ID**: each device has a unique Node-ID from **1 to 127** (set by DIP switches, software or LSS). Node-ID 0 is reserved for broadcast.
- **Object Dictionary (OD)**: a table of all data, parameters and configuration items in a device, addressed by a 16-bit **index** and an 8-bit **sub-index**.
- **Communication objects**: each uses a predefined **COB-ID** (Communication Object Identifier), which is the CAN identifier.
- **Electronic Data Sheet (EDS)** and **Device Configuration File (DCF)**: text files (INI format, specified in CiA 306) that describe a device's OD, and a configured instance of it.

### Object Dictionary

The OD is the central data structure of every CANopen device. Each entry has an index, sub-index, name, data type, access rights and default value.

| Index range | Contents |
| --- | --- |
| 0x0000 | Not used |
| 0x0001 – 0x001F | Static data types (BOOLEAN, INTEGER8, UNSIGNED16, ...) |
| 0x0020 – 0x003F | Complex data types |
| 0x0040 – 0x005F | Manufacturer-specific complex data types |
| 0x0060 – 0x007F | Device profile specific static data types |
| 0x0080 – 0x009F | Device profile specific complex data types |
| 0x1000 – 0x1FFF | **Communication profile area** (CiA 301) |
| 0x2000 – 0x5FFF | **Manufacturer-specific area** |
| 0x6000 – 0x9FFF | **Standardized device profile area** (CiA 401, 402, ...) |
| 0xA000 – 0xAFFF | Standardized network variables (CiA 302) |
| 0xB000 – 0xBFFF | Standardized system variables |
| 0xC000 – 0xFFFF | Reserved |

#### Mandatory and Common Communication Entries

| Index | Name | Notes |
| --- | --- | --- |
| 0x1000 | Device type | UNSIGNED32, lower 16 bits give profile number (for example 402) |
| 0x1001 | Error register | UNSIGNED8, bit field (generic, current, voltage, temperature, communication, device profile, manufacturer) |
| 0x1002 | Manufacturer status register | Optional |
| 0x1003 | Pre-defined error field | Error history array |
| 0x1005 | COB-ID SYNC | Enables SYNC producer or consumer behavior |
| 0x1008 | Manufacturer device name | Optional string |
| 0x1009 | Manufacturer hardware version | Optional |
| 0x100A | Manufacturer software version | Optional |
| 0x1010 | Store parameters | Writing signature `0x65766173` ("save", little-endian ASCII) to a sub-index saves parameters |
| 0x1011 | Restore default parameters | Writing signature `0x64616F6C` ("load") restores defaults |
| 0x1014 | COB-ID EMCY | Emergency message identifier |
| 0x1017 | Producer heartbeat time | UNSIGNED16, in milliseconds (0 disables) |
| 0x1018 | Identity object | Vendor ID, product code, revision, serial number |
| 0x1200 – 0x127F | SDO server parameters |  |
| 0x1280 – 0x12FF | SDO client parameters |  |
| 0x1400 – 0x15FF | RPDO communication parameters |  |
| 0x1600 – 0x17FF | RPDO mapping parameters |  |
| 0x1800 – 0x19FF | TPDO communication parameters |  |
| 0x1A00 – 0x1BFF | TPDO mapping parameters |  |

Devices must implement 0x1000, 0x1001 and 0x1018 (the latter is required in current versions of CiA 301). Other entries are optional or conditional depending on the device.

#### Data Types

Common CANopen data types and their sizes:

| Type | Size | Code (index) |
| --- | --- | --- |
| BOOLEAN | 1 bit (1 byte in transfer) | 0x0001 |
| INTEGER8 / UNSIGNED8 | 1 byte | 0x0002 / 0x0005 |
| INTEGER16 / UNSIGNED16 | 2 bytes | 0x0003 / 0x0006 |
| INTEGER32 / UNSIGNED32 | 4 bytes | 0x0004 / 0x0007 |
| REAL32 | 4 bytes | 0x0008 |
| VISIBLE_STRING | variable | 0x0009 |
| OCTET_STRING | variable | 0x000A |
| DOMAIN | variable | 0x000F |
| REAL64 | 8 bytes | 0x0011 |
| INTEGER64 / UNSIGNED64 | 8 bytes | 0x0015 / 0x001B |

All multi-byte CANopen values are transmitted **little-endian** (least significant byte first).

#### Access Types

| Access | Meaning |
| --- | --- |
| `ro` | Read only |
| `wo` | Write only |
| `rw` | Read and write |
| `const` | Read only, value never changes |
| `rwr` / `rww` | Read/write, mappable to TPDO / RPDO |

### Predefined Connection Set and COB-IDs

CANopen defines a **predefined connection set** that assigns default COB-IDs from the Node-ID. An 11-bit COB-ID is formed from a 4-bit **function code** and the 7-bit Node-ID:

$$COB\text{-}ID = (FunctionCode \ll 7) + NodeID$$

| Object | Function code (binary) | COB-ID (hex) | Direction |
| --- | --- | --- | --- |
| NMT | 0000 | 0x000 | Master to slaves |
| SYNC | 0001 | 0x080 | Producer to consumers |
| EMCY | 0001 | 0x080 + NodeID | Slave to network |
| TIME | 0010 | 0x100 | Producer to consumers |
| TPDO1 | 0011 | 0x180 + NodeID | Slave to master |
| RPDO1 | 0100 | 0x200 + NodeID | Master to slave |
| TPDO2 | 0101 | 0x280 + NodeID | Slave to master |
| RPDO2 | 0110 | 0x300 + NodeID | Master to slave |
| TPDO3 | 0111 | 0x380 + NodeID | Slave to master |
| RPDO3 | 1000 | 0x400 + NodeID | Master to slave |
| TPDO4 | 1001 | 0x480 + NodeID | Slave to master |
| RPDO4 | 1010 | 0x500 + NodeID | Master to slave |
| SDO response (TSDO) | 1011 | 0x580 + NodeID | Server to client |
| SDO request (RSDO) | 1100 | 0x600 + NodeID | Client to server |
| NMT error control (heartbeat / node guarding) | 1110 | 0x700 + NodeID | Slave to network |
| LSS | n/a | 0x7E4 (slave response), 0x7E5 (master request) | LSS master / slave |

PDO direction naming is from the **device's** point of view: a TPDO is transmitted by the device, an RPDO is received by it.

Because lower identifiers win arbitration, the default priorities are: NMT highest, then SYNC and EMCY, then TIME, then PDOs (ordered by function code), then SDOs, then heartbeat. Note that SDO traffic therefore does not delay PDO traffic.

**Example**

For a node with Node-ID 5:

| Object | COB-ID |
| --- | --- |
| TPDO1 | 0x185 |
| RPDO1 | 0x205 |
| SDO request | 0x605 |
| SDO response | 0x585 |
| Heartbeat | 0x705 |
| EMCY | 0x085 |

The same **identifier space** of 11 bits yields 2048 identifiers, but CANopen reserves some ranges, and the predefined set only covers Node-IDs 1 to 127.

### Network Management (NMT)

#### NMT State Machine

Every CANopen slave has an NMT state machine:

| State | Description |
| --- | --- |
| **Initialisation** | Entered at power-on or reset, sub-states: Initialising, Reset Application, Reset Communication |
| **Pre-operational** | Communication via SDO, NMT, SYNC, EMCY, TIME and heartbeat is allowed. PDOs are **not** active |
| **Operational** | All communication objects including PDOs are active |
| **Stopped** | Only NMT and heartbeat (node guarding) are active |

```mermaid
stateDiagram-v2
    [*] --> Initialisation: Power on
    Initialisation --> PreOperational: Automatic, boot-up message 0x700 + NodeID
    PreOperational --> Operational: NMT Start (0x01)
    Operational --> PreOperational: NMT Enter Pre-operational (0x80)
    PreOperational --> Stopped: NMT Stop (0x02)
    Operational --> Stopped: NMT Stop (0x02)
    Stopped --> Operational: NMT Start (0x01)
    Stopped --> PreOperational: NMT Enter Pre-operational (0x80)
    Operational --> Initialisation: Reset Node (0x81) or Reset Communication (0x82)
    PreOperational --> Initialisation: Reset Node (0x81) or Reset Communication (0x82)
    Stopped --> Initialisation: Reset Node (0x81) or Reset Communication (0x82)
```

After initialisation, a node automatically enters Pre-operational and sends a **boot-up message**: a single-byte frame with data `0x00` on COB-ID `0x700 + NodeID`.

#### NMT Command Frame

The NMT master sends a 2-byte frame on COB-ID `0x000`:

| Byte | Content |
| --- | --- |
| 0 | Command specifier (CS) |
| 1 | Target Node-ID (0 means all nodes) |

| CS | Command |
| --- | --- |
| 0x01 | Start remote node (go to Operational) |
| 0x02 | Stop remote node (go to Stopped) |
| 0x80 | Enter pre-operational |
| 0x81 | Reset node (full device reset) |
| 0x82 | Reset communication (OD communication area reset to defaults, then re-initialise) |

**Example**

Start all nodes:



```
COB-ID 0x000, DLC 2, Data: 01 00
```

Start only Node 5:



```
COB-ID 0x000, DLC 2, Data: 01 05
```

Reset Node 5:



```
COB-ID 0x000, DLC 2, Data: 81 05
```

#### Error Control: Heartbeat and Node Guarding

Two supervision mechanisms exist. Heartbeat is preferred, and a device uses one or the other, not both at once.

**Heartbeat.** A producer sends its NMT state periodically on COB-ID `0x700 + NodeID`. One data byte carries the state:

| Value | State |
| --- | --- |
| 0x00 | Boot-up |
| 0x04 | Stopped |
| 0x05 | Operational |
| 0x7F | Pre-operational |

The producer interval is set in OD 0x1017 (milliseconds). Consumers are configured in OD 0x1016, where each entry holds the monitored Node-ID (bits 16 to 23) and the consumer time (bits 0 to 15, in ms). If no heartbeat arrives within the consumer time, the consumer raises a heartbeat error, and the application decides the response (for example, stop the machine).

**Node guarding.** The master polls each slave with a remote frame (RTR) on `0x700 + NodeID`. The slave answers with one data byte, whose bit 7 toggles on every response and whose bits 0 to 6 hold the NMT state. Node guarding is configured through OD 0x100C (guard time) and 0x100D (life time factor); the node life time is guard time multiplied by life time factor. Node guarding relies on remote frames, which are deprecated in newer CAN specifications, and it loads the bus more than heartbeat.

### Service Data Objects (SDO)

SDOs provide **acyclic, confirmed** access to any OD entry. They are used for configuration, diagnostics and reading or writing parameters. An SDO transfer is a **client/server** exchange: the client (typically the PLC or master) sends a request on COB-ID `0x600 + NodeID`, and the server (the slave) answers on `0x580 + NodeID`.

#### SDO Transfer Types

| Type | Used for | Frames |
| --- | --- | --- |
| **Expedited** | Up to 4 data bytes | One request, one response |
| **Segmented** | More than 4 bytes | Initiate, then alternating segment request/response, each carrying up to 7 data bytes |
| **Block** | Large data | Initiate, then blocks of up to 127 segments, with one acknowledgement per block |

#### Expedited SDO Frame Layout

| Byte | Content |
| --- | --- |
| 0 | Command specifier and flags |
| 1 – 2 | OD index (little-endian) |
| 3 | OD sub-index |
| 4 – 7 | Data (little-endian, unused bytes ignored or zero) |

**Client request command bytes (expedited, size indicated):**

| Operation | Data size | Command byte |
| --- | --- | --- |
| Download (write) | 1 byte | 0x2F |
| Download (write) | 2 bytes | 0x2B |
| Download (write) | 3 bytes | 0x27 |
| Download (write) | 4 bytes | 0x23 |
| Upload (read) request | n/a | 0x40 |

**Server response command bytes:**

| Response | Command byte |
| --- | --- |
| Download confirmed | 0x60 |
| Upload response, 1 byte | 0x4F |
| Upload response, 2 bytes | 0x4B |
| Upload response, 3 bytes | 0x47 |
| Upload response, 4 bytes | 0x43 |
| Abort | 0x80 |

For expedited download, the command byte is built as $(1 \ll 5) \;|\; ((4-n) \ll 2) \;|\; (1 \ll 1) \;|\; 1$ for $n$ data bytes, where bit 1 (e) flags expedited and bit 0 (s) flags that the size is indicated.

**Example**

Read the device type (index 0x1000, sub-index 0) from Node 5:



```
Request:  COB-ID 0x605, DLC 8, Data: 40 00 10 00 00 00 00 00
Response: COB-ID 0x585, DLC 8, Data: 43 00 10 00 92 01 02 00
```

The response data `92 01 02 00` is little-endian for 0x00020192. The lower 16 bits (0x0192 = 402) indicate a CiA 402 drive profile, and the upper 16 bits carry additional device information.

Write the heartbeat producer time (index 0x1017, sub-index 0, UNSIGNED16) to 1000 ms (0x03E8) on Node 5:



```
Request:  COB-ID 0x605, DLC 8, Data: 2B 17 10 00 E8 03 00 00
Response: COB-ID 0x585, DLC 8, Data: 60 17 10 00 00 00 00 00
```

Store all parameters (index 0x1010, sub-index 1) with signature "save" (0x65766173):



```
Request:  COB-ID 0x605, DLC 8, Data: 23 10 10 01 73 61 76 65
Response: COB-ID 0x585, DLC 8, Data: 60 10 10 01 00 00 00 00
```

#### SDO Abort Codes

An abort frame uses command byte 0x80, the index and sub-index, and a 4-byte abort code:

| Abort code | Meaning |
| --- | --- |
| 0x05030000 | Toggle bit not alternated |
| 0x05040000 | SDO protocol timed out |
| 0x05040001 | Command specifier not valid or unknown |
| 0x06010000 | Unsupported access to an object |
| 0x06010001 | Attempt to read a write-only object |
| 0x06010002 | Attempt to write a read-only object |
| 0x06020000 | Object does not exist in the object dictionary |
| 0x06040041 | Object cannot be mapped to the PDO |
| 0x06040042 | Number and length of mapped objects exceeds PDO length |
| 0x06070010 | Data type does not match, length of service parameter does not match |
| 0x06090011 | Sub-index does not exist |
| 0x06090030 | Value range of parameter exceeded (write access) |
| 0x08000000 | General error |
| 0x08000020 | Data cannot be transferred or stored to the application |
| 0x08000022 | Data cannot be transferred because of the present device state |

Segmented and block transfers are more involved. The client initiates, then each segment carries a toggle bit that alternates and a "last segment" flag, and a timeout results in an abort with 0x05040000.

### Process Data Objects (PDO)

PDOs carry **real-time process data**. They are unconfirmed, use the full 8 bytes of a CAN frame for data (no protocol overhead), and use a **producer/consumer** model. PDOs only work in the **Operational** NMT state.

#### PDO Communication Parameters

Each PDO has a communication parameter record (index 0x1400 + n for RPDOs and 0x1800 + n for TPDOs) with these sub-indices:

| Sub-index | Name | Notes |
| --- | --- | --- |
| 0 | Highest sub-index supported | Typically 5 or 6 |
| 1 | COB-ID | Bit 31 = 1 means the PDO is **invalid** (disabled), bit 30 = 1 means RTR not allowed |
| 2 | Transmission type | See table below |
| 3 | Inhibit time | Units of 100 µs, minimum time between two transmissions |
| 4 | Reserved |  |
| 5 | Event timer | Milliseconds, forces a transmission when no event has occurred |
| 6 | SYNC start value | Optional |

#### Transmission Types

| Value | Type | Behavior |
| --- | --- | --- |
| 0 | Synchronous, acyclic | Sent on the next SYNC only if the mapped data changed |
| 1 – 240 | Synchronous, cyclic | Sent every n-th SYNC (1 = every SYNC) |
| 241 – 251 | Reserved |  |
| 252 | Synchronous, RTR only | Data sampled on SYNC, sent on remote request |
| 253 | Asynchronous, RTR only | Sent on remote request (deprecated in recent specification versions) |
| 254 | Asynchronous, manufacturer specific | Event-driven, defined by the manufacturer |
| 255 | Asynchronous, device profile specific | Event-driven, defined by the device profile |

For RPDOs, values 0 to 240 mean the received data is applied on the next SYNC, while 254 and 255 mean it is applied immediately on arrival.

#### PDO Mapping

The **mapping record** (index 0x1600 + n for RPDOs, 0x1A00 + n for TPDOs) defines which OD objects are packed into the PDO data bytes. Sub-index 0 holds the number of mapped objects, and sub-indices 1 to 8 hold the entries. Each entry is an UNSIGNED32:

| Bits | Content |
| --- | --- |
| 31 – 16 | OD index of the mapped object |
| 15 – 8 | Sub-index of the mapped object |
| 7 – 0 | Length in bits |

$$Entry = (Index \ll 16) \;|\; (SubIndex \ll 8) \;|\; Length_{bits}$$

The total of all mapped lengths must not exceed 64 bits (8 bytes) for classical CAN.

**Example**

To map the CiA 402 **Statusword** (0x6041, sub 0, 16 bit) and **Position actual value** (0x6064, sub 0, 32 bit) into TPDO1 of a drive at Node 3:

| Step | SDO write (Node 3, target 0x603) | Purpose |
| --- | --- | --- |
| 1 | 0x1800 sub 1 = `0x80000183` | Invalidate TPDO1 (set bit 31) |
| 2 | 0x1A00 sub 0 = 0 | Clear mapping count |
| 3 | 0x1A00 sub 1 = `0x60410010` | Map Statusword, 16 bit |
| 4 | 0x1A00 sub 2 = `0x60640020` | Map Position actual value, 32 bit |
| 5 | 0x1A00 sub 0 = 2 | Set mapping count |
| 6 | 0x1800 sub 2 = 1 | Transmit every SYNC |
| 7 | 0x1800 sub 1 = `0x00000183` | Re-enable TPDO1 with COB-ID 0x183 |

Resulting TPDO1 layout, 6 bytes on COB-ID 0x183:

| Byte | 0 | 1 | 2 | 3 | 4 | 5 |
| --- | --- | --- | --- | --- | --- | --- |
| Content | Statusword LSB | Statusword MSB | Position byte 0 | Position byte 1 | Position byte 2 | Position byte 3 |

The invalidate, remap, revalidate order is mandatory: a device rejects mapping changes while the PDO is valid or while the device is Operational (for example with abort code 0x06010000 or 0x08000022).

For a device with Statusword = 0x0237 and Position = 100000 (0x000186A0), the frame is:



```
COB-ID 0x183, DLC 6, Data: 37 02 A0 86 01 00
```

**Dynamic versus static mapping.** Devices that support dynamic mapping allow the steps above. Simple devices have fixed mapping that can only be inspected.

**Bus load of cyclic PDOs.** For $k$ PDOs each of worst-case length $L_i$ bits and period $T_i$, the utilization of a bus with bit rate $f_{bit}$ is:

$$U = \sum_{i=1}^{k} \frac{L_i}{T_i \cdot f_{bit}}$$

**Example**

Ten 8-byte PDOs, each sent every 10 ms, at 500 kbit/s using the worst case of 132 bits including stuffing:

$$U = \frac{10 \times 132}{0.010 \times 500{,}000} = \frac{1320}{5000} = 0.264 = 26.4\%$$

A common design guideline is to keep sustained bus load under about 30 to 50 percent to leave headroom for event traffic and error recovery. [Inference: the exact threshold depends on latency requirements.]

### SYNC, EMCY and TIME

#### SYNC

SYNC is a periodic broadcast on COB-ID `0x080` (default, configurable at OD 0x1005) with usually zero data bytes. It triggers synchronous PDOs, so inputs are sampled at the same instant and outputs are applied together. The period is set in OD 0x1006 (communication cycle period, in µs). The SYNC producer is commonly the PLC master or a dedicated node.

#### EMCY (Emergency)

A device that detects a fault sends an **EMCY** message once per error event on COB-ID `0x080 + NodeID`. It always has 8 data bytes:

| Byte | Content |
| --- | --- |
| 0 – 1 | Emergency error code (little-endian) |
| 2 | Error register (copy of OD 0x1001) |
| 3 – 7 | Manufacturer-specific data |

| Error code (high byte) | Category |
| --- | --- |
| 0x00xx | Error reset or no error |
| 0x10xx | Generic error |
| 0x20xx | Current |
| 0x30xx | Voltage |
| 0x40xx | Temperature |
| 0x50xx | Device hardware |
| 0x60xx | Device software |
| 0x70xx | Additional modules |
| 0x80xx | Monitoring (for example 0x8130 = life guard or heartbeat error, 0x8100 = communication) |
| 0x90xx | External error |
| 0xF0xx | Additional functions |
| 0xFFxx | Device specific |

Error history is stored in OD 0x1003.

**Example**

An EMCY from Node 5 reporting a temperature error (0x4210) with error register 0x08 (temperature bit):



```
COB-ID 0x085, DLC 8, Data: 10 42 08 00 00 00 00 00
```

#### TIME

TIME (COB-ID `0x100`) distributes a time-of-day value as 6 bytes: milliseconds after midnight (28 bits, the rest reserved) and the number of days since 1 January 1984.

### Layer Setting Services (LSS) and Bootup

**LSS** (CiA 305) lets a master assign Node-ID and bit rate to devices that have no hardware switches, using their unique identity (vendor ID, product code, revision, serial number from OD 0x1018). The LSS master uses COB-ID `0x7E5` and LSS slaves respond on `0x7E4`.

| Mode | Description |
| --- | --- |
| **Switch mode global** | All LSS slaves enter configuration or waiting state |
| **Switch mode selective** | Four-message sequence selects one slave by its identity |
| **Fastscan** | Finds unconfigured devices on the bus without knowing their identity |

After setting Node-ID or bit rate, the master issues "store configuration" to keep it across power cycles and "activate bit timing" to switch the network to the new rate.

#### Typical Startup Sequence (CiA 302 Boot-up)

```mermaid
sequenceDiagram
    participant M as NMT Master (PLC)
    participant S as Slave Node
    S->>M: Boot-up message (0x700 + NodeID, data 0x00)
    M->>S: SDO read 0x1000, 0x1018 (identity check)
    M->>S: SDO writes: heartbeat time, PDO COB-IDs, PDO mapping
    M->>S: SDO writes: application parameters
    M->>S: Optional SDO write to 0x1010 (store parameters)
    M->>S: NMT Start Node (0x000: 01 NodeID)
    S-->>M: Heartbeat Operational (0x05)
    loop Every SYNC cycle
        M->>S: SYNC (0x080)
        S-->>M: TPDOs
        M->>S: RPDOs
    end
```

The master typically verifies the Identity object against the expected values stored in the configuration, so a wrong device on a given Node-ID is detected before operation begins.

### Device Profiles

Device profiles define the OD entries, PDO defaults and behavior for a device class, so that devices from different vendors are interchangeable.

| Profile | Device class |
| --- | --- |
| CiA 401 | Generic I/O modules |
| CiA 402 | Drives and motion control |
| CiA 404 | Measuring devices and closed-loop controllers |
| CiA 406 | Encoders |
| CiA 408 | Hydraulic proportional valves and pumps |
| CiA 410 | Inclinometers |
| CiA 413 | Truck gateways |
| CiA 416 | Building door control |
| CiA 417 | Lift control |
| CiA 418 / 419 | Battery modules and chargers |
| CiA 425 | Medical (for example breathing devices) |
| CiA 443 | Subsea instrumentation |

The parameter area 0x6000 to 0x9FFF is organized per profile. For multi-device modules, each logical device gets an offset of 0x800 (profile-defined).

#### CiA 401 Generic I/O (Selected Objects)

| Index | Name |
| --- | --- |
| 0x6000 | Read digital input, 8 bit (array) |
| 0x6002 | Polarity input |
| 0x6003 | Filter constant input |
| 0x6005 | Global interrupt enable |
| 0x6006 – 0x6008 | Interrupt masks (any change, low to high, high to low) |
| 0x6200 | Write digital output, 8 bit (array) |
| 0x6202 | Polarity output |
| 0x6206 | Error mode output |
| 0x6207 | Error value output |
| 0x6401 | Read analog input, 16 bit |
| 0x6411 | Write analog output, 16 bit |

#### CiA 402 Drives

CiA 402 (also standardized as IEC 61800-7-201 and 7-301) defines a **control state machine** driven by the **Controlword** (0x6040) and reported through the **Statusword** (0x6041), plus operation modes.

| Index | Name |
| --- | --- |
| 0x6040 | Controlword |
| 0x6041 | Statusword |
| 0x6060 | Modes of operation |
| 0x6061 | Modes of operation display |
| 0x6064 | Position actual value |
| 0x606C | Velocity actual value |
| 0x6071 | Target torque |
| 0x6077 | Torque actual value |
| 0x607A | Target position |
| 0x60FF | Target velocity |

| Mode value | Operation mode |
| --- | --- |
| 1 | Profile position (PP) |
| 3 | Profile velocity (PV) |
| 4 | Torque profile (TQ) |
| 6 | Homing (HM) |
| 7 | Interpolated position (IP) |
| 8 | Cyclic synchronous position (CSP) |
| 9 | Cyclic synchronous velocity (CSV) |
| 10 | Cyclic synchronous torque (CST) |

**Power state machine states:**

| State | Meaning |
| --- | --- |
| Not ready to switch on | Initialising |
| Switch on disabled | Drive initialised, power stage off |
| Ready to switch on | Waiting for switch on |
| Switched on | Power stage ready, no motion |
| Operation enabled | Drive follows the setpoint |
| Quick stop active | Controlled stop in progress |
| Fault reaction active / Fault | Error handling |

```mermaid
stateDiagram-v2
    [*] --> NotReadyToSwitchOn
    NotReadyToSwitchOn --> SwitchOnDisabled: Automatic
    SwitchOnDisabled --> ReadyToSwitchOn: Shutdown (0x06)
    ReadyToSwitchOn --> SwitchedOn: Switch on (0x07)
    SwitchedOn --> OperationEnabled: Enable operation (0x0F)
    OperationEnabled --> SwitchedOn: Disable operation (0x07)
    OperationEnabled --> QuickStopActive: Quick stop (0x02)
    SwitchedOn --> ReadyToSwitchOn: Shutdown (0x06)
    ReadyToSwitchOn --> SwitchOnDisabled: Disable voltage (0x00)
    OperationEnabled --> Fault: Fault detected
    Fault --> SwitchOnDisabled: Fault reset (bit 7 rising edge, 0x80)
```

Typical Controlword values: `0x06` Shutdown, `0x07` Switch on, `0x0F` Enable operation, `0x80` Fault reset. Statusword bits 0 to 6 encode the state: for example, `xxxx xxxx x01x 0111` (masked) means Operation enabled, which is commonly read as `0x0237` or `0x1237` depending on additional flag bits. Always mask the Statusword before comparing states, and check the drive manual for vendor-specific bits.

**Example**

Bringing a drive at Node 3 to Operation enabled in Cyclic Synchronous Position mode:

| Step | Action | Data |
| --- | --- | --- |
| 1 | SDO write 0x6060 sub 0 = 8 | Select CSP mode |
| 2 | PDO or SDO write Controlword = 0x06 | Shutdown, expect Ready to switch on |
| 3 | Controlword = 0x07 | Switch on, expect Switched on |
| 4 | Controlword = 0x0F | Enable operation, expect Operation enabled |
| 5 | Cyclic RPDO with Target position (0x607A) each SYNC | Motion commands |

Each step should wait until the Statusword confirms the expected state before moving on.

### PLC Integration

#### Typical Architectures

| Architecture | Description |
| --- | --- |
| **Native CAN interface** | PLC with an on-board or plug-in CANopen master module (CODESYS-based controllers, many compact PLCs) |
| **Gateway** | CANopen network bridged to EtherNet/IP, PROFINET, Modbus TCP or EtherCAT through a gateway; the gateway exposes PDO data as I/O |
| **Embedded slave** | The PLC is a CANopen slave on a machine's internal bus (less common) |

CANopen for **EtherCAT** (CoE) reuses the same object dictionary, SDO and PDO model over EtherCAT, so CiA 402 drives are programmed the same way on both networks.

#### Configuration Flow with EDS/DCF Files

1. Import each device's **EDS** into the engineering tool.
2. Add devices to the network with their Node-IDs and set the bit rate.
3. Configure PDO mapping and transmission types, and set the heartbeat times.
4. Set SYNC cycle (when synchronous PDOs are used).
5. Map PDO objects to PLC variables (for example `%IW` and `%QW` in IEC 61131-3 addressing).
6. Download. The master performs the boot-up sequence and writes the configuration to each slave.

**Example**

A vendor-neutral Structured Text sketch for a CiA 402 drive, where `Drive_Statusword`, `Drive_Controlword` and `Drive_TargetPosition` are mapped to PDO data:



```
(* Mask Statusword bits 0-3, 5, 6 for state decoding *)
StatusMasked := Drive_Statusword AND 16#006F;

CASE DriveStep OF
    0: (* Request shutdown *)
        Drive_Controlword := 16#0006;
        IF StatusMasked = 16#0021 THEN DriveStep := 1; END_IF;   (* Ready to switch on *)
    1: (* Switch on *)
        Drive_Controlword := 16#0007;
        IF StatusMasked = 16#0023 THEN DriveStep := 2; END_IF;   (* Switched on *)
    2: (* Enable operation *)
        Drive_Controlword := 16#000F;
        IF StatusMasked = 16#0027 THEN DriveStep := 3; END_IF;   (* Operation enabled *)
    3: (* Running *)
        Drive_TargetPosition := Cmd_Position;
        IF (Drive_Statusword AND 16#0008) <> 0 THEN DriveStep := 9; END_IF;  (* Fault bit *)
    9: (* Fault handling *)
        Drive_Controlword := 16#0080;                            (* Fault reset *)
        IF (Drive_Statusword AND 16#0008) = 0 THEN DriveStep := 0; END_IF;
END_CASE;
```

The Controlword fault-reset bit must produce a rising edge, so the program should return the Controlword to a non-reset value after the fault clears.

#### Interlocking on Network Health

Never act on remote I/O data without confirming the node is present and Operational. Typical checks:

- Heartbeat consumer status for each critical node
- NMT state of the node reported by the master module
- Master module status bits (bus-off, error passive, SYNC cycle overrun)

**Fail-safe design.** Define what each output does on a heartbeat loss. Many modules have a configurable error mode (CiA 401 objects 0x6206 and 0x6207) that sets outputs to a safe value when communication fails.

### Python Example: Reading and Writing SDOs

The `python-can` library provides a portable CAN interface. This example sends a raw expedited SDO upload and download to a node. It requires a CAN adapter and the `python-can` package; interface names and arguments depend on the adapter and OS.

```python
import struct
import can

NODE_ID = 5
BITRATE = 500000


def sdo_read_u32(bus, node, index, sub, timeout=1.0):
    request = can.Message(
        arbitration_id=0x600 + node,
        data=struct.pack("<BHB4x", 0x40, index, sub),
        is_extended_id=False,
    )
    bus.send(request)
    deadline = timeout
    while True:
        msg = bus.recv(timeout=deadline)
        if msg is None:
            raise TimeoutError("No SDO response")
        if msg.arbitration_id != 0x580 + node:
            continue
        cs, r_index, r_sub = struct.unpack_from("<BHB", msg.data, 0)
        if cs == 0x80:
            abort = struct.unpack_from("<I", msg.data, 4)[0]
            raise RuntimeError(f"SDO abort 0x{abort:08X}")
        if r_index != index or r_sub != sub:
            continue
        # expedited upload response: bits 1 and 0 flag expedited and size indicated
        size = 4 - ((cs >> 2) & 0x03) if (cs & 0x01) else 4
        raw = bytes(msg.data[4:4 + size]).ljust(4, b"\x00")
        return struct.unpack("<I", raw)[0]


def sdo_write(bus, node, index, sub, value, size, timeout=1.0):
    cs = 0x23 | ((4 - size) << 2)           # 0x2F, 0x2B, 0x27 or 0x23
    payload = struct.pack("<BHB", cs, index, sub) + value.to_bytes(4, "little")
    bus.send(can.Message(arbitration_id=0x600 + node, data=payload, is_extended_id=False))
    msg = bus.recv(timeout=timeout)
    while msg is not None and msg.arbitration_id != 0x580 + node:
        msg = bus.recv(timeout=timeout)
    if msg is None:
        raise TimeoutError("No SDO response")
    if msg.data[0] == 0x80:
        abort = struct.unpack_from("<I", msg.data, 4)[0]
        raise RuntimeError(f"SDO abort 0x{abort:08X}")
    if msg.data[0] != 0x60:
        raise RuntimeError(f"Unexpected response 0x{msg.data[0]:02X}")


with can.Bus(interface="socketcan", channel="can0", bitrate=BITRATE) as bus:
    device_type = sdo_read_u32(bus, NODE_ID, 0x1000, 0)
    print(f"Device type: 0x{device_type:08X} (profile {device_type & 0xFFFF})")

    sdo_write(bus, NODE_ID, 0x1017, 0, 1000, size=2)       # heartbeat 1000 ms
    print("Heartbeat producer time set to 1000 ms")

    # Send NMT Start to the node
    bus.send(can.Message(arbitration_id=0x000, data=[0x01, NODE_ID], is_extended_id=False))
```

**Output**

Illustrative only. Actual values depend on the device:



```
Device type: 0x00020192 (profile 402)
Heartbeat producer time set to 1000 ms
```

The open-source `canopen` Python package provides a higher-level API (nodes, OD access from EDS, PDO and NMT objects), with details varying by version. For Linux, `can-utils` provides `candump`, `cansend` and `cangen`, and the CANopen stack in Linux **SocketCAN** is a common base for gateways and test benches.

### SAE J1939

SAE J1939 is the dominant CAN-based protocol for engines, generators, hydraulic power units and heavy vehicles. It uses **29-bit extended identifiers**, usually at **250 kbit/s** (500 kbit/s in J1939-14), and a different model from CANopen: data is organized as **Parameter Groups (PG)** broadcast on the bus, with source addresses embedded in the identifier.

#### 29-Bit Identifier Layout

| Bits | Field | Size |
| --- | --- | --- |
| 28 – 26 | Priority (0 highest, default 3 for control, 6 for information) | 3 |
| 25 | Reserved (extended data page) | 1 |
| 24 | Data page | 1 |
| 23 – 16 | PDU Format (PF) | 8 |
| 15 – 8 | PDU Specific (PS): destination address (PDU1) or group extension (PDU2) | 8 |
| 7 – 0 | Source address (SA) | 8 |

- **PDU1** (PF 0 to 239): peer-to-peer, PS is the destination address (255 = global).
- **PDU2** (PF 240 to 255): broadcast, PS is a group extension.

The **Parameter Group Number (PGN)** is formed from reserved, data page, PF and PS (PS is set to 0 in the PGN for PDU1 messages):

$$PGN = (EDP \ll 17) + (DP \ll 16) + (PF \ll 8) + PS$$

#### Common Parameter Groups

| PGN (decimal) | PGN (hex) | Name |
| --- | --- | --- |
| 61444 | 0xF004 | Electronic Engine Controller 1 (EEC1): engine speed, torque |
| 65262 | 0xFEEE | Engine Temperature 1 |
| 65263 | 0xFEEF | Engine Fluid Level/Pressure 1 |
| 65265 | 0xFEF1 | Cruise Control / Vehicle Speed |
| 65270 | 0xFEF6 | Intake/Exhaust Conditions 1 |
| 65226 | 0xFECA | Active Diagnostic Trouble Codes (DM1) |
| 60416 | 0xEC00 | Transport Protocol, Connection Management (TP.CM) |
| 60160 | 0xEB00 | Transport Protocol, Data Transfer (TP.DT) |
| 59904 | 0xEA00 | Request for a PGN |
| 60928 | 0xEE00 | Address Claimed |

**Example**

EEC1 (PGN 61444 = 0xF004) at priority 3 from source address 0 has the identifier:

$$ID = (3 \ll 26) + (0xF0 \ll 16) + (0x04 \ll 8) + 0x00 = 0x0CF00400$$

Engine speed in EEC1 occupies bytes 4 and 5 (SPN 190) with a resolution of 0.125 rpm per bit. A raw value of 12000 corresponds to $12000 \times 0.125 = 1500\ \text{rpm}$. Signals are described by **Suspect Parameter Numbers (SPN)** with scaling, offset and range.

#### Transport Protocol and Address Claiming

- **Transport Protocol (TP)** moves payloads of 9 to 1785 bytes in 7-byte segments, in two forms: **BAM** (Broadcast Announce Message, no flow control) and **RTS/CTS** (connection-oriented, peer-to-peer). **ETP** (Extended Transport Protocol) handles larger transfers.
- **Address Claiming (PGN 60928)** lets nodes negotiate source addresses at startup using a 64-bit **NAME**, and the node with the lower NAME wins a conflict.
- **Diagnostics (J1939-73)**: DM1 broadcasts active faults using SPN, FMI (Failure Mode Identifier), occurrence count and lamp status.

PLCs interact with J1939 mainly through gateway modules or CODESYS J1939 libraries, for engine-driven equipment such as generator sets and mobile hydraulics.

### DeviceNet

**DeviceNet** is the CAN-based member of the CIP family (see the ODVA specifications). It uses CAN identifiers with 11 bits, four message groups, and speeds of **125, 250 and 500 kbit/s** with a trunk-and-drop topology using a dedicated 5-wire cable (CAN_H, CAN_L, V+, V-, shield) that carries both signals and 24 V power.

| Item | Typical value |
| --- | --- |
| Max nodes (MAC IDs) | 64 (0 to 63) |
| Trunk length at 125 kbit/s | up to 500 m (thick cable) |
| Trunk length at 250 kbit/s | up to 250 m (thick cable) |
| Trunk length at 500 kbit/s | up to 100 m (thick cable) |
| Drop length | up to 6 m |

The **predefined master/slave connection set** gives a scanner several I/O connection types: Explicit Messaging, Polled, Bit-Strobe, Change-of-State and Cyclic. The **Group 2 Only** device model lets simple slaves be supported by a single master. Device behavior is described by EDS files and objects such as Identity, DeviceNet, Connection and Assembly, as in other CIP networks. DeviceNet is a mature technology, and new designs often choose EtherNet/IP instead. [Unverified: market trends for new installations.]

### Other CAN-Based Protocols

| Protocol | Notes |
| --- | --- |
| **CANopen FD** (CiA 1301) | CANopen over CAN FD: larger PDOs (up to 64 bytes), SDO transfers with larger segments, same OD concepts |
| **CANopen Safety / EN 50325-5 (SRDO)** | Safety-Relevant Data Objects: redundant transmission of data plus inverted copy, for SIL 3 / PL e capable devices |
| **CANopen Lift / CiA 417** | Elevator controls |
| **SAE J1939-71** | Application layer signal definitions |
| **ISOBUS (ISO 11783)** | Agricultural implements, virtual terminal and task controller |
| **NMEA 2000** | Marine electronics, J1939-derived, with a fixed plug-and-play connector system |
| **CANaerospace** | Aerospace with defined data types and node services |
| **UAVCAN / DroneCAN / OpenCyphal** | Open protocols for UAVs and robotics; **Cyphal** supports CAN FD and other transports |
| **Proprietary protocols** | Many drive, sensor and BMS vendors define their own identifiers and payloads |

**Raw CAN in PLCs.** Many PLCs (especially CODESYS-based) offer a "CAN raw" or "layer 2" function block library that sends and receives frames with a user-defined identifier and payload. Such custom protocols require a documented identifier plan and a clear owner for each identifier.

### Network Design Guidelines

**Physical design**

- Use a linear trunk with a **120 Ω** terminator at each end, and no terminators elsewhere.
- Keep drop lines short, and respect the maximum stub length for the chosen bit rate (CiA and vendor guides give figures).
- Use shielded twisted-pair cable with correct impedance, and ground the shield per the manual, usually at one point to avoid ground loops, or at multiple points with equalization where recommended.
- Choose the bit rate from the total length (see the table above) with margin, and use **repeaters** or **bridges** to extend networks or to create segments.
- Provide galvanic isolation (isolated CAN transceivers) between devices at different ground potentials. Drives and long cable runs are typical risk points.
- Maintain separation from power and motor cables, and cross them at right angles.

**Logical design**

- Assign Node-IDs from a documented plan, and avoid duplicates, since a duplicate Node-ID causes colliding COB-IDs and unpredictable behavior.
- Keep critical PDO identifiers low for higher priority, and keep SDO traffic away from time-critical windows.
- Choose transmission types and **inhibit times** to limit bus load. Event-driven PDOs without inhibit times can saturate the bus during a fault cascade.
- Use **heartbeat** for supervision with consumer times about 2 to 3 times the producer time.
- Keep sustained bus load moderate (see the load formula above).
- Plan the response to **bus-off**, with automatic recovery and a diagnostic counter.

**Latency estimate.** The worst-case response time of a CAN message with identifier priority $i$ includes blocking by one lower-priority frame already on the bus and interference from all higher-priority traffic. A basic form of the analysis is:

$$R_i = J_i + w_i + C_i, \qquad w_i = B_i + \sum_{j \in hp(i)} \left\lceil \frac{w_i + J_j + \tau_{bit}}{T_j} \right\rceil C_j$$

where $C$ is the transmission time, $B_i$ the blocking time (longest lower-priority frame), $J$ the queuing jitter and $hp(i)$ the set of higher-priority messages. The equation is solved iteratively, starting with $w_i = B_i$. [Inference: this is a simplified formulation of the classic CAN response-time analysis, and real systems also need allowance for controller buffering and software delays.]

### Troubleshooting

#### Tools

| Tool | Use |
| --- | --- |
| Multimeter | Check about 60 Ω across CAN_H and CAN_L with power off, check resting voltages (about 2.5 V each) |
| CAN analyzer / USB-CAN adapter | Monitor, decode and send frames (for example with `candump`, vendor software or a commercial tool) |
| Oscilloscope | Inspect differential waveform, ringing, reflections and dominant levels |
| EDS / DCF viewer | Check OD content against the device |

#### Common Faults

| Symptom | Likely causes | Checks |
| --- | --- | --- |
| No traffic at all | Wrong bit rate, missing termination, CAN_H and CAN_L swapped, no power | Measure resistance and voltages, confirm bit rate on all nodes |
| Resistance not near 60 Ω | Missing or extra terminator, cable break | Measure with power off, check each terminator |
| Many error frames, node goes Bus Off | Bit timing mismatch, noise, bad cabling, faulty transceiver | Compare sample points, inspect waveform, check shielding and grounds |
| Node does not boot up | Wrong Node-ID, device not powered, LSS state | Watch for `0x700 + NodeID` frame, check switches |
| Node stays Pre-operational | NMT Start not sent, or PLC master not in run mode | Send NMT Start, check master configuration |
| SDO timeout | Node absent, wrong Node-ID, node in reset | Verify heartbeat and COB-IDs |
| SDO abort 0x06020000 / 0x06090011 | Index or sub-index not in the device OD | Compare with EDS |
| PDO not received | Node not Operational, PDO invalid (bit 31 set), COB-ID mismatch, mapping error | Check 0x1400 / 0x1800 and mapping records |
| Heartbeat errors intermittently | Consumer time too short, bus overload, noise | Increase consumer time, check bus load |
| Intermittent errors after adding a node | Stub too long, extra terminator, bus length at limit | Re-check topology, lower bit rate |
| Same COB-ID from two nodes | Duplicate Node-ID or overlapping custom IDs | Scan with LSS or check each switch setting |

**Example**

A `candump` capture showing a healthy node start (Node 5):



```
can0  705   [1]  00                         # boot-up
can0  000   [2]  01 05                      # NMT start (master)
can0  705   [1]  05                         # heartbeat: operational
can0  080   [0]                              # SYNC
can0  185   [8]  12 34 00 00 00 00 00 00    # TPDO1 from Node 5
```

### Safety and Security

**Safety.** CANopen Safety (EN 50325-5) uses **SRDO** messages, each sent as a pair (original data and an inverted copy) with a validation time. It is intended for SIL 3 / PL e systems. Other approaches layer a safety protocol on top of CAN using the black-channel principle, such as CIP Safety over DeviceNet. Certification applies per device, and application validation remains the integrator's responsibility.

**Security.** CAN and CANopen have no built-in authentication or encryption. Any node on the bus can send any identifier, including NMT commands, so physical access equals full control. Practical measures include:

- Restrict physical access to the bus and to gateways
- Place gateways behind firewalls, and limit which Ethernet-side clients can write to CAN
- Disable or protect SDO write access for critical parameters where the device supports it
- Treat remote diagnostic or service ports as attack surfaces

Behavior varies by device and firmware.

### Conclusion

CAN provides a robust, arbitration-based serial bus with strong error handling, and higher-layer protocols turn it into a complete automation network. CANopen adds the object dictionary, SDO for acyclic configuration, PDO for efficient cyclic process data, NMT for lifecycle control and heartbeat for supervision, plus standardized device profiles such as CiA 401 and CiA 402. SAE J1939 and DeviceNet address other domains with different identifier and connection models. Reliable systems depend on correct termination and cabling, consistent bit timing, a documented Node-ID and COB-ID plan, controlled bus load, sound PDO mapping, defined fail-safe behavior on communication loss, and the ability to read raw frames during troubleshooting.

**Related Topics**

- CAN FD and CAN XL: data-phase bit timing, transceiver requirements and migration from classical CAN
- CANopen over EtherCAT (CoE): shared object dictionary concepts on Ethernet-based networks
- CiA 402 drive profile in depth: homing methods, interpolated position mode and cyclic synchronous modes
- CANopen EDS and DCF file authoring (CiA 306) and network configuration tools
- CANopen Safety (SRDO) and safety network design
- SAE J1939 diagnostics (DM messages), transport protocol and address claiming
- DeviceNet configuration: scanner setup, connection types and power budgeting
- CAN bus analysis: oscilloscope decoding, bus load measurement and error counter diagnostics
- Gateways between CANopen and PROFINET, EtherNet/IP, Modbus TCP and OPC UA
- CAN physical layer design: transceivers, isolation, EMC and cable selection
- IEC 61131-3 libraries for CANopen and J1939 in CODESYS-based controllers