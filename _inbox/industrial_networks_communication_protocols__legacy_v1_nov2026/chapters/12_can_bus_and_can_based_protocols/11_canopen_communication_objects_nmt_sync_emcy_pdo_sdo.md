## CANopen Communication Objects: NMT, SYNC, EMCY, PDO, SDO


CANopen (CiA 301, also published as EN 50325-4) builds its application layer on CAN from a small set of **communication objects**. Each object is a defined message type with its own CAN identifier, data format, and behavior. Together they cover node control (**NMT**), time-based coordination (**SYNC**), fault reporting (**EMCY**), real-time process data exchange (**PDO**), and confirmed parameter access (**SDO**). This reference covers each object's frame format, Object Dictionary (OD) parameters, state dependencies, timing, and practical use.

> Index numbers, COB-IDs, and bit layouts follow CiA 301 (commonly version 4.2.0) and CiA 302. Behavior varies with specification version, device profile, and vendor implementation, so confirm details against the device's EDS and manual.

---

### Foundations

#### Object Dictionary Refresher

The **Object Dictionary (OD)** is an indexed table that exposes every parameter of a CANopen device. Entries are addressed by a 16-bit **index** and an 8-bit **sub-index**. The communication parameters for all objects in this reference live in the communication profile area (indices 0x1000–0x1FFF).

#### COB-ID Structure

A **COB-ID** (Communication Object Identifier) is the 11-bit CAN identifier used by a communication object. In the predefined connection set it is built from a 4-bit function code and a 7-bit Node-ID (1–127):

$$\text{COB-ID}=(\text{function code}\ll 7)+\text{Node-ID}$$

Because CAN arbitration favors the lowest identifier, the function code also fixes message priority.

| Object | Function code | Default COB-ID | Direction |
| --- | --- | --- | --- |
| NMT command | 0x0 | 0x000 | NMT master → nodes |
| SYNC | 0x1 | 0x080 | Producer → all |
| EMCY | 0x1 | 0x080 + Node-ID | Node → all |
| TIME | 0x2 | 0x100 | Producer → all |
| TPDO1 / RPDO1 | 0x3 / 0x4 | 0x180 / 0x200 + Node-ID | Node → network / network → node |
| TPDO2 / RPDO2 | 0x5 / 0x6 | 0x280 / 0x300 + Node-ID |  |
| TPDO3 / RPDO3 | 0x7 / 0x8 | 0x380 / 0x400 + Node-ID |  |
| TPDO4 / RPDO4 | 0x9 / 0xA | 0x480 / 0x500 + Node-ID |  |
| SDO response (server → client) | 0xB | 0x580 + Node-ID | Server → client |
| SDO request (client → server) | 0xC | 0x600 + Node-ID | Client → server |
| Heartbeat, boot-up, node guarding | 0xE | 0x700 + Node-ID | Node → master |
| LSS | 0xF | 0x7E4 (slave → master), 0x7E5 (master → slave) |  |

PDO direction is named from the **device's** viewpoint: a **TPDO** is transmitted by the device and an **RPDO** is received by it.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 400" width="780" height="400" role="img">
<title>CANopen Default COB-ID Priority Ladder (svg_diagram)</title>
<rect x="0" y="0" width="780" height="400" fill="#ffffff" stroke="#999999" />
<text x="390" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">CANopen Default COB-ID Priority Ladder (svg_diagram)</text>
<rect x="40" y="50" width="700" height="32" fill="#f5b7b1" stroke="#333333" stroke-width="1.5" />
<text x="55" y="71" font-family="Arial, sans-serif" font-size="13" fill="#111111">NMT module control</text>
<text x="725" y="71" text-anchor="end" font-family="Arial, sans-serif" font-size="13" fill="#111111">0x000</text>
<rect x="40" y="88" width="700" height="32" fill="#f8c471" stroke="#333333" stroke-width="1.5" />
<text x="55" y="109" font-family="Arial, sans-serif" font-size="13" fill="#111111">SYNC</text>
<text x="725" y="109" text-anchor="end" font-family="Arial, sans-serif" font-size="13" fill="#111111">0x080</text>
<rect x="40" y="126" width="700" height="32" fill="#f8c471" stroke="#333333" stroke-width="1.5" />
<text x="55" y="147" font-family="Arial, sans-serif" font-size="13" fill="#111111">EMCY (0x080 + Node-ID)</text>
<text x="725" y="147" text-anchor="end" font-family="Arial, sans-serif" font-size="13" fill="#111111">0x081 - 0x0FF</text>
<rect x="40" y="164" width="700" height="32" fill="#f9e79f" stroke="#333333" stroke-width="1.5" />
<text x="55" y="185" font-family="Arial, sans-serif" font-size="13" fill="#111111">TIME</text>
<text x="725" y="185" text-anchor="end" font-family="Arial, sans-serif" font-size="13" fill="#111111">0x100</text>
<rect x="40" y="202" width="700" height="32" fill="#abebc6" stroke="#333333" stroke-width="1.5" />
<text x="55" y="223" font-family="Arial, sans-serif" font-size="13" fill="#111111">PDO 1-4 (TPDO and RPDO)</text>
<text x="725" y="223" text-anchor="end" font-family="Arial, sans-serif" font-size="13" fill="#111111">0x181 - 0x57F</text>
<rect x="40" y="240" width="700" height="32" fill="#aed6f1" stroke="#333333" stroke-width="1.5" />
<text x="55" y="261" font-family="Arial, sans-serif" font-size="13" fill="#111111">SDO (response 0x580 + ID, request 0x600 + ID)</text>
<text x="725" y="261" text-anchor="end" font-family="Arial, sans-serif" font-size="13" fill="#111111">0x581 - 0x67F</text>
<rect x="40" y="278" width="700" height="32" fill="#d7bde2" stroke="#333333" stroke-width="1.5" />
<text x="55" y="299" font-family="Arial, sans-serif" font-size="13" fill="#111111">Heartbeat / boot-up / node guarding (0x700 + Node-ID)</text>
<text x="725" y="299" text-anchor="end" font-family="Arial, sans-serif" font-size="13" fill="#111111">0x701 - 0x77F</text>
<rect x="40" y="316" width="700" height="32" fill="#d5d8dc" stroke="#333333" stroke-width="1.5" />
<text x="55" y="337" font-family="Arial, sans-serif" font-size="13" fill="#111111">LSS (slave to master / master to slave)</text>
<text x="725" y="337" text-anchor="end" font-family="Arial, sans-serif" font-size="13" fill="#111111">0x7E4 / 0x7E5</text>
<text x="390" y="378" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Lower CAN-ID wins arbitration: priority decreases from top to bottom</text>
</svg>

#### Summary of Communication Objects

| Object | Model | Data length | Confirmed | NMT states in which active | Main OD entries |
| --- | --- | --- | --- | --- | --- |
| NMT command | Master/slave | 2 bytes | No | Pre-operational, Operational, Stopped | none (state machine) |
| Heartbeat / boot-up | Producer/consumer | 1 byte | No | Boot-up at end of Initialisation; heartbeat in Pre-operational, Operational, Stopped | 0x1016, 0x1017 |
| Node guarding | Master/slave (RTR) | 1-byte reply | Yes | Pre-operational, Operational, Stopped | 0x100C, 0x100D |
| SYNC | Producer/consumer | 0 or 1 byte | No | Pre-operational, Operational | 0x1005, 0x1006, 0x1007, 0x1019 |
| EMCY | Producer/consumer | 8 bytes | No | Pre-operational, Operational | 0x1001, 0x1003, 0x1014, 0x1015, 0x1028, 0x1029 |
| PDO | Producer/consumer | 0–8 bytes | No | Operational only | 0x1400–0x15FF, 0x1600–0x17FF, 0x1800–0x19FF, 0x1A00–0x1BFF |
| SDO | Client/server | Always 8 bytes | Yes | Pre-operational, Operational | 0x1200–0x12FF |

```mermaid
flowchart TD
    OD["Object Dictionary"]
    NMT["NMT: controls node state"]
    HB["Heartbeat and node guarding: supervision"]
    SYNC["SYNC: common time base"]
    EMCY["EMCY: error event message"]
    PDO["PDO: unconfirmed process data"]
    SDO["SDO: confirmed OD access"]
    NMT -->|"Operational enables"| PDO
    NMT -->|"Pre-operational or Operational enables"| SDO
    SYNC -->|"triggers synchronous"| PDO
    SDO -->|"configures parameters of"| PDO
    SDO -->|"configures parameters of"| HB
    SDO -->|"reads and writes"| OD
    PDO -->|"reads and writes mapped entries"| OD
    EMCY -->|"mirrors error register and history in"| OD
    HB -->|"missed heartbeat can raise"| EMCY
    NMT -->|"state reported by"| HB
```

---

### Network Management (NMT)

#### Purpose and Model

NMT controls the **state** of each node and supervises node presence. It has two parts:

1. **Module control:** an NMT master sends commands that move nodes between states. This is a master/slave service with no confirmation.
2. **Error control:** **heartbeat** (producer/consumer) or **node guarding** (master polls with RTR frames) detects failed or missing nodes.

#### NMT State Machine

| State | SDO | PDO | SYNC / EMCY / TIME | NMT commands | Heartbeat / guarding |
| --- | --- | --- | --- | --- | --- |
| Initialisation | No | No | No | No | No (boot-up message sent when it ends) |
| Pre-operational | Yes | No | Yes | Yes | Yes |
| Operational | Yes | Yes | Yes | Yes | Yes |
| Stopped | No | No | No | Yes | Yes |

```mermaid
stateDiagram-v2
    [*] --> Initialisation: Power on or hardware reset
    Initialisation --> PreOperational: Automatic, boot-up message sent
    PreOperational --> Operational: Start remote node 0x01
    Operational --> PreOperational: Enter pre-operational 0x80
    PreOperational --> Stopped: Stop remote node 0x02
    Operational --> Stopped: Stop remote node 0x02
    Stopped --> Operational: Start remote node 0x01
    Stopped --> PreOperational: Enter pre-operational 0x80
    PreOperational --> Initialisation: Reset node 0x81 or reset communication 0x82
    Operational --> Initialisation: Reset node 0x81 or reset communication 0x82
    Stopped --> Initialisation: Reset node 0x81 or reset communication 0x82
```

During Initialisation the node passes through sub-states: reset application, reset communication, then initialising. It then sends the **boot-up message** and enters Pre-operational on its own. Pre-operational is the state in which configuration by SDO normally happens.

#### NMT Command Frame

| Field | Value |
| --- | --- |
| COB-ID | 0x000 |
| DLC | 2 |
| Byte 0 | Command specifier (CS) |
| Byte 1 | Target Node-ID (0 = all nodes) |

| CS | Command | Effect |
| --- | --- | --- |
| 0x01 | Start remote node | Target enters Operational |
| 0x02 | Stop remote node | Target enters Stopped |
| 0x80 | Enter pre-operational | Target enters Pre-operational |
| 0x81 | Reset node | Application and communication parameters return to power-on values, then boot-up |
| 0x82 | Reset communication | Communication parameters (0x1000–0x1FFF area) return to power-on values, then boot-up |

"Power-on values" are the defaults or the values last saved with the Store parameters object (0x1010). NMT commands are **unconfirmed**, so a master should confirm the result by watching the node's heartbeat or boot-up message.

**Example**

```text
ID: 0x000  DLC: 2  Data: 01 00    Start all nodes (broadcast)
ID: 0x000  DLC: 2  Data: 01 05    Start node 5
ID: 0x000  DLC: 2  Data: 80 05    Node 5 to Pre-operational
ID: 0x000  DLC: 2  Data: 82 05    Reset communication of node 5
```

#### Boot-Up Message

At the end of Initialisation the node transmits one frame on 0x700 + Node-ID with DLC 1 and data byte 0x00. It tells the master that the node is alive and awaiting configuration.

#### Heartbeat

A heartbeat producer sends a one-byte frame on 0x700 + Node-ID periodically. The byte holds the node's NMT state.

| Byte value | State |
| --- | --- |
| 0x00 | Boot-up |
| 0x04 | Stopped |
| 0x05 | Operational |
| 0x7F | Pre-operational |

| OD entry | Name | Meaning |
| --- | --- | --- |
| 0x1017:00 | Producer heartbeat time | Period in ms (UNSIGNED16); 0 disables the heartbeat |
| 0x1016:01–n | Consumer heartbeat time | UNSIGNED32: bits 23–16 = monitored Node-ID, bits 15–0 = timeout in ms; 0 disables that entry |

A consumer raises a **heartbeat event** if no heartbeat from the monitored node arrives within its configured time. The usual reaction is an application-level alarm or an NMT change of the monitored node, depending on the master's logic. A typical practice is to set the consumer time to 1.5–2 times the producer time so that one delayed frame does not trigger a false alarm [Inference].

**Example**

Producer on node 5 sends a heartbeat every 1000 ms, and a master monitors node 5 with a 1500 ms timeout:

```text
Node 5:  0x1017:00 = 1000                  (0x03E8)
Master:  0x1016:01 = 0x000505DC            (Node-ID 5 in bits 23-16, 1500 ms = 0x05DC)
```

#### Node Guarding (Legacy)

The NMT master sends a remote transmission request (RTR) on 0x700 + Node-ID. The node answers with a one-byte frame: **bit 7 is a toggle** that alternates on each reply, and bits 6–0 carry the NMT state value.

| State | Reply, toggle = 0 | Reply, toggle = 1 |
| --- | --- | --- |
| Stopped | 0x04 | 0x84 |
| Operational | 0x05 | 0x85 |
| Pre-operational | 0x7F | 0xFF |

The node-side supervision time is the **life time**:

$$T_{life}=T_{guard}\cdot k_{life}$$

where $T_{guard}$ is the guard time in 0x100C (ms, UNSIGNED16) and $k_{life}$ is the life time factor in 0x100D (UNSIGNED8). If the node receives no guarding request within $T_{life}$, it reports a life guarding error. If both guard time and life time factor are 0, node guarding is off.

Heartbeat is preferred for new designs. If a node has a non-zero producer heartbeat time (0x1017), the heartbeat protocol takes precedence over node guarding. CAN FD has no remote frames, so RTR-based guarding cannot be used there.

#### Communication Error Behavior (0x1029)

The **Error behavior** object defines what a node does after a communication error such as a heartbeat or life guarding failure or a bus-off recovery.

| Sub-index | Meaning | Values |
| --- | --- | --- |
| 0x01 | Communication error | 0 = change to Pre-operational (only if currently Operational), 1 = no state change, 2 = change to Stopped |
| 0x02+ | Further error classes (profile- or manufacturer-defined) | As defined by the profile |

#### NMT Master Responsibilities

CiA 302 defines the NMT master's boot-up procedure and the objects it uses (for example 0x1F80 NMT startup, 0x1F81 NMT slave assignment, and 0x1F82–0x1F84 related objects). A typical master:

1. Waits for boot-up messages or sends NMT reset commands.
2. Identifies each node by reading 0x1000 and 0x1018.
3. Configures heartbeat, PDO, and parameters by SDO.
4. Starts the nodes (broadcast or one by one).
5. Supervises nodes with heartbeat consumers and reacts to events.

Optional "flying master" schemes (CiA 302-2) let several devices compete for the NMT master role. Their details depend on the profile and implementation.

---

### Synchronization Object (SYNC)

#### Purpose

SYNC is a periodic broadcast that gives all nodes a **common time reference**. It carries no process data. Nodes use it to sample inputs and apply outputs at the same instant, which matters for coordinated motion and consistent measurements.

| Property | Value |
| --- | --- |
| Default COB-ID | 0x080 |
| DLC | 0, or 1 if a SYNC counter is used |
| Model | Producer/consumer (one producer, many consumers) |
| Allowed states | Pre-operational and Operational |

#### SYNC OD Entries

| Index | Name | Type | Description |
| --- | --- | --- | --- |
| 0x1005 | COB-ID SYNC message | UNSIGNED32 | Bit 30 = 1: this node generates SYNC. Bit 29 = 1: 29-bit identifier. Bits 10–0: 11-bit COB-ID. Default 0x00000080 for consumers, 0x40000080 for the producer |
| 0x1006 | Communication cycle period | UNSIGNED32 | SYNC period in µs; 0 means no SYNC is generated |
| 0x1007 | Synchronous window length | UNSIGNED32 | Time in µs after SYNC within which synchronous PDOs must be sent; 0 disables the window |
| 0x1019 | Synchronous counter overflow value | UNSIGNED8 | 0 or 1: no counter. 2–240: SYNC carries a 1-byte counter running from 1 up to this value, then wrapping to 1 |

Exactly one SYNC producer should exist in a network. A second producer produces colliding or irregular SYNC traffic.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 300" width="820" height="300" role="img">
<title>SYNC Cycle and Synchronous Window (svg_diagram)</title>
<rect x="0" y="0" width="820" height="300" fill="#ffffff" stroke="#999999" />
<text x="410" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">SYNC Cycle and Synchronous Window (svg_diagram)</text>
<line x1="40" y1="200" x2="775" y2="200" stroke="#333333" stroke-width="2" />
<polygon points="775,194 787,200 775,206" fill="#333333" />
<text x="780" y="222" text-anchor="end" font-family="Arial, sans-serif" font-size="11" fill="#111111">time</text>
<line x1="100" y1="200" x2="100" y2="112" stroke="#c0392b" stroke-width="3" />
<polygon points="94,122 106,122 100,106" fill="#c0392b" />
<text x="100" y="98" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">SYNC</text>
<rect x="100" y="140" width="170" height="60" fill="#eaf2f8" stroke="#333333" stroke-width="1.5" />
<text x="185" y="134" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">synchronous window (0x1007)</text>
<rect x="112" y="160" width="28" height="30" fill="#aed6f1" stroke="#333333" />
<rect x="146" y="160" width="28" height="30" fill="#aed6f1" stroke="#333333" />
<rect x="180" y="160" width="28" height="30" fill="#aed6f1" stroke="#333333" />
<rect x="214" y="160" width="28" height="30" fill="#aed6f1" stroke="#333333" />
<text x="185" y="217" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">sync TPDOs</text>
<rect x="300" y="172" width="26" height="28" fill="#fdebd0" stroke="#333333" />
<rect x="340" y="172" width="26" height="28" fill="#fdebd0" stroke="#333333" />
<text x="335" y="217" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">event PDO / SDO / EMCY</text>
<line x1="400" y1="200" x2="400" y2="112" stroke="#c0392b" stroke-width="3" />
<polygon points="394,122 406,122 400,106" fill="#c0392b" />
<text x="400" y="98" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">SYNC</text>
<rect x="400" y="140" width="170" height="60" fill="#eaf2f8" stroke="#333333" stroke-width="1.5" />
<text x="485" y="134" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">synchronous window (0x1007)</text>
<rect x="412" y="160" width="28" height="30" fill="#aed6f1" stroke="#333333" />
<rect x="446" y="160" width="28" height="30" fill="#aed6f1" stroke="#333333" />
<rect x="480" y="160" width="28" height="30" fill="#aed6f1" stroke="#333333" />
<rect x="514" y="160" width="28" height="30" fill="#aed6f1" stroke="#333333" />
<text x="485" y="217" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">sync TPDOs</text>
<line x1="700" y1="200" x2="700" y2="112" stroke="#c0392b" stroke-width="3" />
<polygon points="694,122 706,122 700,106" fill="#c0392b" />
<text x="700" y="98" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">SYNC</text>
<line x1="100" y1="250" x2="400" y2="250" stroke="#333333" stroke-width="1.5" />
<line x1="100" y1="243" x2="100" y2="257" stroke="#333333" stroke-width="1.5" />
<line x1="400" y1="243" x2="400" y2="257" stroke="#333333" stroke-width="1.5" />
<text x="250" y="274" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">T = communication cycle period (0x1006)</text>
</svg>

#### Behavior of Synchronous PDOs

| Direction | Transmission type | Behavior |
| --- | --- | --- |
| TPDO | 1–240 | Inputs are sampled when SYNC arrives and sent within the synchronous window, every n-th SYNC |
| TPDO | 0 | Sampled at SYNC, but transmitted only if the mapped data changed since the previous SYNC |
| RPDO | 0–240 | Received data are held and **applied at the next SYNC** |
| RPDO | 254, 255 | Received data are applied immediately (asynchronous) |

Because outputs are applied at SYNC, all nodes change outputs in the same instant regardless of the arrival times of their individual RPDOs.

#### Sizing the SYNC Period

All synchronous traffic must fit in one cycle. The period must satisfy:

$$T_{SYNC}\ge t_{SYNC}+\sum_{i\in\text{sync}}t_{frame,i}+t_{margin}$$

with frame time $t_{frame}=N_{bits}/f_{bit}$. At 1 Mbit/s a worst-case 8-byte standard frame occupies about 135 µs. A 1 ms SYNC period therefore carries at most about seven such frames, which leaves little room for asynchronous traffic. See the bus load section for the bit-count formula.

---

### Emergency Object (EMCY)

#### Purpose

An EMCY message reports an **internal device error** (overcurrent, sensor fault, communication fault, and similar). It is event-driven. A node sends it once when an error occurs, not periodically. Any device may consume it, and an NMT master or HMI usually does.

| Property | Value |
| --- | --- |
| Default COB-ID | 0x080 + Node-ID (configurable in 0x1014) |
| DLC | 8 |
| Model | Producer/consumer, unconfirmed |
| Allowed states | Pre-operational and Operational |

#### EMCY Frame Layout

| Byte | Content |
| --- | --- |
| 0–1 | Emergency error code (little-endian) |
| 2 | Error register (copy of 0x1001) |
| 3–7 | Manufacturer-specific error field |

**Example**

```text
ID: 0x085  DLC: 8  Data: 10 81 11 00 00 00 00 00
  Error code     : 0x8110  (CAN overrun, objects lost)
  Error register : 0x11    (generic + communication)
```

When all errors have cleared, the node sends an EMCY with error code 0x0000 and error register 0x00 (**error reset**).

#### EMCY OD Entries

| Index | Name | Type | Description |
| --- | --- | --- | --- |
| 0x1001 | Error register | UNSIGNED8 | Bit field of active error classes (table below) |
| 0x1003 | Pre-defined error field | ARRAY of UNSIGNED32 | Error history; sub 0 = number of errors; sub 1 = latest. Bits 15–0 = error code, bits 31–16 = additional information. Writing 0 to sub 0 clears the history |
| 0x1014 | COB-ID EMCY | UNSIGNED32 | Bit 31 = 1: EMCY not valid (disabled). Default 0x80 + Node-ID |
| 0x1015 | Inhibit time EMCY | UNSIGNED16 | Minimum time between two EMCY messages, in multiples of 100 µs |
| 0x1028 | Emergency consumer object | ARRAY of UNSIGNED32 | COB-IDs of EMCY messages a node monitors (bit 31 = 1 disables an entry) |
| 0x1029 | Error behavior | ARRAY of UNSIGNED8 | NMT reaction on communication errors (see the NMT section) |

#### Error Register (0x1001) Bits

| Bit | Meaning |
| --- | --- |
| 0 | Generic error |
| 1 | Current |
| 2 | Voltage |
| 3 | Temperature |
| 4 | Communication error (overrun, error state) |
| 5 | Device-profile-specific |
| 6 | Reserved (always 0) |
| 7 | Manufacturer-specific |

Bit 0 is set whenever any error is active.

#### Emergency Error Code Classes

| Code range | Meaning |
| --- | --- |
| 0x0000 | Error reset or no error |
| 0x1000 | Generic error |
| 0x2000–0x2FFF | Current |
| 0x3000–0x3FFF | Voltage |
| 0x4000–0x4FFF | Temperature |
| 0x5000–0x5FFF | Device hardware |
| 0x6000–0x6FFF | Device software |
| 0x7000–0x7FFF | Additional modules |
| 0x8000–0x8FFF | Monitoring |
| 0x8110 | CAN overrun (objects lost) |
| 0x8120 | CAN in error passive mode |
| 0x8130 | Life guard or heartbeat error |
| 0x8140 | Recovered from bus-off |
| 0x8150 | Transmit COB-ID collision |
| 0x8210 | PDO not processed due to length error |
| 0x8220 | PDO length exceeded |
| 0x8240 | Unexpected SYNC data length |
| 0x8250 | RPDO timeout |
| 0x9000 | External error |
| 0xF000 | Additional functions |
| 0xFF00–0xFFFF | Device-specific |

Device profiles (for example CiA 402 for drives) add their own codes, so always consult the profile and the device manual.

#### Design Notes

- An EMCY message is sent per **new error event**, not repeated while the error persists. Consumers must also track the latest error reset.
- Use the inhibit time (0x1015) to keep an error storm from flooding the bus.
- EMCY does not replace heartbeat supervision. A node that has failed completely cannot send EMCY, so heartbeat remains necessary.

---

### Process Data Objects (PDO)

#### Purpose and Characteristics

A PDO transports **real-time process data**. It uses one CAN frame (up to 8 bytes in classic CAN) with **no protocol overhead**: the meaning of each data byte is defined in advance by **PDO mapping** in the OD. PDOs follow the producer/consumer model and are unconfirmed, and they are active only in the Operational state.

#### PDO Parameter Objects

| Direction | Communication parameter | Mapping parameter | Count |
| --- | --- | --- | --- |
| RPDO (received by the device) | 0x1400–0x15FF | 0x1600–0x17FF | up to 512 |
| TPDO (transmitted by the device) | 0x1800–0x19FF | 0x1A00–0x1BFF | up to 512 |

The first four PDOs of each direction have default COB-IDs from the predefined connection set. Additional PDOs need COB-IDs assigned by configuration.

#### PDO Communication Parameter Record

| Sub-index | Name | Description |
| --- | --- | --- |
| 0x00 | Highest sub-index supported | 5 or 6 |
| 0x01 | COB-ID used by PDO | Bit 31 = 1: PDO invalid (not used). Bit 30 = 1: RTR not allowed (TPDO). Bit 29 = 1: 29-bit identifier. Bits 10–0: COB-ID |
| 0x02 | Transmission type | See the table below |
| 0x03 | Inhibit time | TPDO: minimum interval between transmissions, in multiples of 100 µs |
| 0x04 | Reserved |  |
| 0x05 | Event timer | TPDO: maximum interval between transmissions, in ms. RPDO: deadline for reception monitoring, in ms |
| 0x06 | SYNC start value | TPDO: SYNC counter value on which synchronous transmission starts (0 = not used) |

#### Transmission Types (Sub-Index 0x02)

| Value | Class | Behavior |
| --- | --- | --- |
| 0 | Synchronous, acyclic | At SYNC, sent only if the mapped data changed since the previous SYNC |
| 1–240 | Synchronous, cyclic | Sent at every n-th SYNC |
| 241–251 | Reserved |  |
| 252 | Synchronous, RTR-only | Data sampled at SYNC, sent only on remote request |
| 253 | Asynchronous, RTR-only | Sent only on remote request |
| 254 | Asynchronous | Event defined by the manufacturer |
| 255 | Asynchronous | Event defined by the device profile |

For asynchronous TPDOs, the inhibit time sets a lower limit and the event timer an upper limit on the transmission interval. While mapped data keep changing, the PDO is sent at most once per inhibit time. If nothing changes, the event timer forces transmission at its expiry.

$$T_{inhibit}\le \Delta t_{TPDO}\le T_{event}$$

```mermaid
flowchart TD
    A["TPDO transmission type 0x1800 sub 2"] --> B{"Value"}
    B -->|"0"| C["On SYNC: send only if mapped data changed"]
    B -->|"1 to 240"| D["Send at every n-th SYNC"]
    B -->|"252"| E["Sample at SYNC, send on RTR"]
    B -->|"253"| F["Send on RTR only"]
    B -->|"254 or 255"| G{"Event or event timer expired?"}
    G -->|"Yes"| H{"Inhibit time elapsed?"}
    H -->|"Yes"| I["Transmit TPDO"]
    H -->|"No"| J["Wait for inhibit time, then transmit"]
    G -->|"No"| K["Do nothing"]
```

#### PDO Mapping Parameters

Sub-index 0 holds the **number of mapped objects**. Each following sub-index is a 32-bit mapping entry:

| Bits 31–16 | Bits 15–8 | Bits 7–0 |
| --- | --- | --- |
| Index of the mapped object | Sub-index of the mapped object | Length in bits |

$$\text{entry}=(\text{index}\ll 16)\;|\;(\text{sub-index}\ll 8)\;|\;\text{bit length}$$

The total mapped length must not exceed 64 bits in classic CAN. Data are packed in mapping order, starting at byte 0, and each value is little-endian. Many devices support only byte-aligned mapping and a limited number of entries, so check the EDS. Entries must be marked "mappable" in the OD, and the object's access type must match the PDO direction (readable for TPDO, writable for RPDO).

An RPDO can **skip** data with *dummy mapping*: mapping a static data type index (for example 0x0005 for UNSIGNED8) reserves its bits without writing them to an object.

#### Standard Remapping Procedure

Most devices require the PDO to be invalid and the mapping count to be zero while entries change:

1. Set the PDO invalid: write 0x1800:01 with bit 31 = 1.
2. Write 0 to the mapping sub-index 0 (for example 0x1A00:00).
3. Write each mapping entry (sub-index 1, 2, ...).
4. Write the number of entries to sub-index 0.
5. Set the transmission type (and optionally inhibit time and event timer).
6. Set the PDO valid again: write 0x1800:01 with bit 31 = 0.

Violations produce SDO aborts such as 0x06040041 (object cannot be mapped), 0x06040042 (mapped length exceeds PDO length), or 0x08000022 (device state does not permit the access). Changing a PDO's COB-ID while it is valid is normally rejected, and the exact abort code is implementation-dependent.

**Example**

Configure TPDO1 of node 5 to send Statusword (0x6041:00, 16 bits) and Position actual value (0x6064:00, 32 bits) on every SYNC:

```bash
cansend can0 605#2300180185010080   # 0x1800:01 = 0x80000185  (invalidate TPDO1)
cansend can0 605#2F001A0000000000   # 0x1A00:00 = 0           (clear mapping)
cansend can0 605#23001A0110004160   # 0x1A00:01 = 0x60410010  (Statusword, 16 bit)
cansend can0 605#23001A0220006460   # 0x1A00:02 = 0x60640020  (Position actual, 32 bit)
cansend can0 605#2F001A0002000000   # 0x1A00:00 = 2           (two entries)
cansend can0 605#2F00180201000000   # 0x1800:02 = 1           (every SYNC)
cansend can0 605#2300180185010000   # 0x1800:01 = 0x00000185  (validate TPDO1)
```

Resulting process data frame, with Statusword = 0x0237 and Position = 2980 (0x00000BA4):

```text
ID: 0x185  DLC: 6  Data: 37 02 A4 0B 00 00
```

For the receiving direction, an RPDO1 on node 5 (COB-ID 0x205) mapped as Controlword (0x6040:00, 16 bits) plus Target position (0x607A:00, 32 bits) uses mapping entries 0x60400010 and 0x607A0020:

```text
ID: 0x205  DLC: 6  Data: 0F 00 B8 0B 00 00     (Controlword 0x000F, Target position 3000)
```

#### Additional PDO Features

- **RTR use:** TPDOs can be requested by a remote frame when bit 30 of the COB-ID allows it (transmission types 252 and 253). RTR use is discouraged on newer designs and is unavailable in CAN FD.
- **RPDO timeout monitoring:** if the event timer (sub-index 0x05) of an RPDO is non-zero, a missing PDO within that time triggers a reaction, commonly an EMCY with code 0x8250 [Inference: reaction details vary by device].
- **Multiplexed PDO (MPDO):** CiA 301 also defines source- and destination-addressing MPDOs, which carry an object address inside the frame. They are less common, and support is device-specific.
- **COB-ID assignment:** PDO COB-IDs must not collide with reserved identifiers (NMT 0x000, SYNC 0x080, TIME 0x100, SDO 0x580–0x67F, heartbeat 0x700–0x77F, LSS 0x7E4–0x7E5). Check the exact reserved ranges in CiA 301.

---

### Service Data Objects (SDO)

#### Purpose

An SDO gives a **client** confirmed read and write access to any OD entry of a **server** node. It is intended for configuration, parameter exchange, diagnostics, and bulk data (firmware, files). The protocol is confirmed: every request gets a response or an **abort** message. An SDO frame always uses 8 data bytes.

#### SDO Parameter Objects

| Index | Name | Content |
| --- | --- | --- |
| 0x1200 | SDO server parameter (default server) | Sub 1: COB-ID client → server (default 0x600 + Node-ID); sub 2: COB-ID server → client (default 0x580 + Node-ID). The default server need not appear in the OD |
| 0x1201–0x127F | Additional SDO server parameters | Configurable COB-IDs, bit 31 = 1 marks an entry invalid |
| 0x1280–0x12FF | SDO client parameters | Sub 1: COB-ID client → server; sub 2: COB-ID server → client; sub 3: Node-ID of the server |

#### Transfer Types

| Type | Payload | Frames | Notes |
| --- | --- | --- | --- |
| Expedited | 1–4 bytes | 1 request + 1 response | Data fit in bytes 4–7 of the initiate frame |
| Segmented | More than 4 bytes | Initiate pair, then one request/response pair per 7-byte segment | A toggle bit alternates per segment |
| Block | Large | Initiate pair, sub-blocks of up to 127 segments acknowledged together, end pair | Optional CRC; higher throughput |

#### Command Byte Reference (Segmented and Expedited Services)

| Service | Request (client) | Response (server) |
| --- | --- | --- |
| Download initiate, expedited, 1 byte | 0x2F | 0x60 |
| Download initiate, expedited, 2 bytes | 0x2B | 0x60 |
| Download initiate, expedited, 3 bytes | 0x27 | 0x60 |
| Download initiate, expedited, 4 bytes | 0x23 | 0x60 |
| Download initiate, segmented (size in bytes 4–7) | 0x21 | 0x60 |
| Download segment | 0b000 t nnn c: toggle t (bit 4), n = unused bytes in segment (bits 3–1), c = last segment (bit 0) | 0x20 (t = 0) or 0x30 (t = 1) |
| Upload initiate | 0x40 | Expedited: 0x4F / 0x4B / 0x47 / 0x43 for 1/2/3/4 bytes. Segmented: 0x41 with size in bytes 4–7 |
| Upload segment | 0x60 (t = 0) or 0x70 (t = 1) | 0b000 t nnn c with up to 7 data bytes |
| Abort (either direction) | 0x80 | 0x80 |

In initiate frames, bytes 1–2 hold the index (little-endian), byte 3 the sub-index, and bytes 4–7 the data or size.

#### Expedited Transfer Example

```text
Read 0x1000:00 from node 5:
  Request : ID 0x605  Data: 40 00 10 00 00 00 00 00
  Response: ID 0x585  Data: 43 00 10 00 92 01 02 00      (device type 0x00020192)

Write 0x1017:00 = 1000 ms:
  Request : ID 0x605  Data: 2B 17 10 00 E8 03 00 00
  Response: ID 0x585  Data: 60 17 10 00 00 00 00 00
```

#### Segmented Upload Example (Read a 13-Byte String)

Reading the Manufacturer device name (0x1008:00), the string "MotorDrive-01":

```text
Request  : ID 0x605  Data: 40 08 10 00 00 00 00 00
Response : ID 0x585  Data: 41 08 10 00 0D 00 00 00      (segmented, size = 13)
Seg req 1: ID 0x605  Data: 60 00 00 00 00 00 00 00      (toggle 0)
Seg resp1: ID 0x585  Data: 00 4D 6F 74 6F 72 44 72      ("MotorDr", more to come)
Seg req 2: ID 0x605  Data: 70 00 00 00 00 00 00 00      (toggle 1)
Seg resp2: ID 0x585  Data: 13 69 76 65 2D 30 31 00      ("ive-01", n = 1, last)
```

```mermaid
sequenceDiagram
    participant C as SDO Client
    participant S as SDO Server node 5
    C->>S: 0x605 initiate upload 0x1008 sub 0
    S-->>C: 0x585 segmented, size 13 bytes
    C->>S: 0x605 upload segment request, toggle 0
    S-->>C: 0x585 segment 1, 7 bytes, toggle 0
    C->>S: 0x605 upload segment request, toggle 1
    S-->>C: 0x585 segment 2, 6 bytes, toggle 1, last segment
```

#### Segmented Download Example (Write 10 Bytes to 0x2100:00)

```text
Initiate : ID 0x605  Data: 21 00 21 00 0A 00 00 00      (size = 10)
Response : ID 0x585  Data: 60 00 21 00 00 00 00 00
Segment 1: ID 0x605  Data: 00 41 42 43 44 45 46 47      ("ABCDEFG", t = 0)
Response : ID 0x585  Data: 20 00 00 00 00 00 00 00
Segment 2: ID 0x605  Data: 19 48 49 4A 00 00 00 00      ("HIJ", t = 1, n = 4, c = 1)
Response : ID 0x585  Data: 30 00 00 00 00 00 00 00
```

#### Block Transfer

Block transfer reduces the per-segment handshake cost. The client and server agree on a **block size** (up to 127 segments) and optionally a CRC-16 over the data.

| Step | Download (client writes) | Upload (client reads) |
| --- | --- | --- |
| Initiate | Client ccs = 6 (0xC2 with size indicated, bit 2 = client CRC support) → server scs = 5 with block size in byte 4 | Client ccs = 5 with block size in byte 4 and protocol switch threshold in byte 5 → server scs = 6 |
| Data sub-block | Byte 0 = (c \<\< 7) | sequence number (1–127), then 7 data bytes; no per-segment reply | Same segment format from the server; client starts with 0xA3 |
| Sub-block acknowledgement | Server 0xA2 + last good sequence number + new block size | Client 0xA2 + same fields |
| End | Client ccs = 6 with cs = 1, n in bits 4–2, CRC in bytes 1–2 → server 0xA1 | Server scs = 6 with cs = 1 → client 0xA1 |

The sequence number lets the receiver tell the sender which segments were lost, so only the missing part of a sub-block is retransmitted. A client may fall back to segmented or expedited transfer if the data are short (the protocol switch threshold supports this). Exact bit assignments and rules are in CiA 301; the table above summarizes the command byte structure.

#### SDO Abort Codes

An abort frame carries command byte 0x80, the index and sub-index, and a 32-bit abort code in bytes 4–7 (little-endian).

| Code | Meaning |
| --- | --- |
| 0x05030000 | Toggle bit not alternated |
| 0x05040000 | SDO protocol timed out |
| 0x05040001 | Command specifier not valid or unknown |
| 0x05040002 | Invalid block size |
| 0x05040003 | Invalid sequence number |
| 0x05040004 | CRC error |
| 0x05040005 | Out of memory |
| 0x06010000 | Unsupported access to an object |
| 0x06010001 | Attempt to read a write-only object |
| 0x06010002 | Attempt to write a read-only object |
| 0x06020000 | Object does not exist in the OD |
| 0x06040041 | Object cannot be mapped to the PDO |
| 0x06040042 | Number and length of mapped objects exceed PDO length |
| 0x06040043 | General parameter incompatibility |
| 0x06070010 | Data type or length of service parameter does not match |
| 0x06070012 | Length of service parameter too high |
| 0x06070013 | Length of service parameter too low |
| 0x06090011 | Sub-index does not exist |
| 0x06090030 | Value range of parameter exceeded |
| 0x06090031 | Value of parameter written too high |
| 0x06090032 | Value of parameter written too low |
| 0x08000000 | General error |
| 0x08000020 | Data cannot be transferred or stored to the application |
| 0x08000021 | Data cannot be transferred because of local control |
| 0x08000022 | Data cannot be transferred because of the present device state |

#### SDO Throughput

At classic CAN with 8-byte frames, a segmented transfer needs two frames (request and response) per 7 data bytes, and a block transfer needs about one frame per 7 data bytes plus small acknowledgements. The theoretical ceiling at 500 kbit/s using nominal 111-bit frames ($t_{frame}\approx 222\ \mu s$) is:

$$\text{segmented}\approx\frac{7\ \text{B}}{2\cdot 222\ \mu s}\approx 15.8\ \text{kB/s},\qquad \text{block}\approx\frac{7\ \text{B}}{222\ \mu s}\approx 31.5\ \text{kB/s}$$

Real throughput is lower because of node processing latency and shared bus traffic.

---

### Startup and Run-Time Sequence

```mermaid
sequenceDiagram
    participant N as Node 5
    participant M as NMT Master and SDO Client
    participant P as SYNC Producer
    N-\>\>M: Boot-up 0x705 data 00
    Note over N: Pre-operational
    M->>N: SDO read 0x1000 and 0x1018
    M->>N: SDO write 0x1017 producer heartbeat time
    M->>N: SDO write PDO communication and mapping parameters
    M->>N: SDO write 0x1010 save parameters
    M->>N: NMT Start 0x000 data 01 05
    Note over N: Operational
    N-->>M: Heartbeat 0x705 data 05 periodically
    P->>N: SYNC 0x080
    N-->>M: TPDO1 0x185 sampled at SYNC
    M->>N: RPDO1 0x205 applied at next SYNC
    N-->>M: EMCY 0x085 on error event
```

Illustrative candump trace of such a session:

```text
can0  705   [1]  00                         boot-up, node 5
can0  000   [2]  01 05                      NMT start node 5
can0  705   [1]  05                         heartbeat: Operational
can0  080   [0]                             SYNC
can0  185   [6]  37 02 A4 0B 00 00          TPDO1 (Statusword, Position)
can0  205   [6]  0F 00 B8 0B 00 00          RPDO1 (Controlword, Target position)
can0  085   [8]  10 81 11 00 00 00 00 00    EMCY 0x8110, error register 0x11
can0  085   [8]  00 00 00 00 00 00 00 00    EMCY error reset
```

---

### Bus Load and Timing

For a standard 11-bit data frame with $s$ data bytes, the nominal length including the 3-bit interframe space and the worst-case bit stuffing are:

$$N_{bits}=8s+47,\qquad N_{bits,max}=8s+47+\left\lfloor\frac{34+8s-1}{4}\right\rfloor$$

The bus load for frames $i$ with length $N_i$ and period $T_i$ at bit rate $f_{bit}$ is:

$$U=\frac{1}{f_{bit}}\sum_i\frac{N_i}{T_i}$$

CAN arbitration is non-preemptive. A newly queued high-priority frame can be delayed by at most one lower-priority frame already on the bus (about 135 bit times for an 8-byte frame at worst), plus higher-priority traffic queued ahead of it. [Inference] This is why time-critical PDOs should use low COB-IDs and why large SDO or block transfers should not share a busy bus with tight control loops.

**Example**

```python
def frame_bits(data_bytes: int, worst_case: bool = False) -> int:
    nominal = 8 * data_bytes + 47          # includes the 3-bit interframe space
    if not worst_case:
        return nominal
    return nominal + (34 + 8 * data_bytes - 1) // 4   # worst-case stuff bits

BITRATE = 500_000

# (label, data bytes, frames per second)
traffic = [
    ("SYNC", 0, 100),                      # 10 ms period
    ("TPDO1 (6 B) x10 nodes", 6, 1000),    # each node sends once per SYNC
    ("RPDO1 (4 B) x10 nodes", 4, 1000),
    ("Heartbeat x10 nodes", 1, 10),        # 1 s period per node
]

nominal_total = 0
worst_total = 0
for name, size, rate in traffic:
    nom = frame_bits(size)
    wst = frame_bits(size, worst_case=True)
    nominal_total += nom * rate
    worst_total += wst * rate
    print(f"{name}: {nom} / {wst} bits, {rate} frames/s")

print(f"Nominal load : {nominal_total} bit/s = {100 * nominal_total / BITRATE:.2f} % of 500 kbit/s")
print(f"Worst-case   : {worst_total} bit/s = {100 * worst_total / BITRATE:.2f} % of 500 kbit/s")
```

**Output**

```text
SYNC: 47 / 55 bits, 100 frames/s
TPDO1 (6 B) x10 nodes: 95 / 115 bits, 1000 frames/s
RPDO1 (4 B) x10 nodes: 79 / 95 bits, 1000 frames/s
Heartbeat x10 nodes: 55 / 65 bits, 10 frames/s
Nominal load : 179250 bit/s = 35.85 % of 500 kbit/s
Worst-case   : 216150 bit/s = 43.23 % of 500 kbit/s
```

A common design guideline is to keep worst-case load well below 50–70 % on a bus carrying hard real-time traffic [Inference: the limit depends on the application's latency requirements].

---

### Implementation Examples

#### Frame Encoding and Decoding Helpers

**Example**

```python
ABORT = {
    0x05040000: "SDO protocol timed out",
    0x06010002: "Attempt to write a read-only object",
    0x06020000: "Object does not exist in the object dictionary",
    0x06090011: "Sub-index does not exist",
}
ERROR_REGISTER_BITS = ["generic", "current", "voltage", "temperature",
                       "communication", "device profile", "reserved", "manufacturer"]
EMCY_CODES = {
    0x0000: "error reset / no error",
    0x8110: "CAN overrun (objects lost)",
    0x8120: "CAN in error passive mode",
    0x8130: "life guard or heartbeat error",
    0x8140: "recovered from bus-off",
    0x8250: "RPDO timeout",
}

def fmt(cob_id: int, data: bytes) -> str:
    return f"ID 0x{cob_id:03X} Data: {data.hex(' ').upper()}"

def sdo_write(node_id: int, index: int, sub: int, value: int, size: int):
    cmd = 0x23 | ((4 - size) << 2)                       # expedited download, n = unused bytes
    payload = value.to_bytes(size, "little").ljust(4, b"\x00")
    return 0x600 + node_id, bytes([cmd]) + index.to_bytes(2, "little") + bytes([sub]) + payload

def sdo_read(node_id: int, index: int, sub: int):
    return 0x600 + node_id, bytes([0x40]) + index.to_bytes(2, "little") + bytes([sub]) + bytes(4)

def mapping_entry(index: int, sub: int, bits: int) -> int:
    return (index << 16) | (sub << 8) | bits

def decode_sdo_response(data: bytes) -> str:
    cs = data[0]
    index = int.from_bytes(data[1:3], "little")
    sub = data[3]
    if cs == 0x80:
        code = int.from_bytes(data[4:8], "little")
        return f"ABORT 0x{index:04X}:{sub:02X} code 0x{code:08X} ({ABORT.get(code, 'see CiA 301')})"
    if cs == 0x60:
        return f"Write confirmed for 0x{index:04X}:{sub:02X}"
    if (cs & 0xE0) == 0x40 and (cs & 0x02):             # expedited upload response
        n = (cs >> 2) & 0x03 if (cs & 0x01) else 0
        size = 4 - n
        value = int.from_bytes(data[4:4 + size], "little")
        return f"Read 0x{index:04X}:{sub:02X} = 0x{value:X} ({size} byte(s))"
    return f"Other response 0x{cs:02X}"

def decode_emcy(data: bytes) -> str:
    code = int.from_bytes(data[0:2], "little")
    reg = data[2]
    bits = [name for i, name in enumerate(ERROR_REGISTER_BITS) if reg & (1 << i)]
    desc = EMCY_CODES.get(code, "see CiA 301 / device profile")
    return f"EMCY 0x{code:04X} ({desc}), error register 0x{reg:02X} {bits}, manufacturer field {data[3:8].hex(' ').upper()}"

print(fmt(*sdo_write(5, 0x1017, 0, 1000, 2)))
print(fmt(*sdo_read(5, 0x1000, 0)))
print(f"0x{mapping_entry(0x6041, 0x00, 16):08X}")
print(f"0x{mapping_entry(0x6064, 0x00, 32):08X}")
print(decode_sdo_response(bytes.fromhex("43 00 10 00 92 01 02 00")))
print(decode_sdo_response(bytes.fromhex("60 17 10 00 00 00 00 00")))
print(decode_sdo_response(bytes.fromhex("80 00 20 00 00 00 02 06")))
print(decode_emcy(bytes.fromhex("10 81 11 00 00 00 00 00")))
```

**Output**

```text
ID 0x605 Data: 2B 17 10 00 E8 03 00 00
ID 0x605 Data: 40 00 10 00 00 00 00 00
0x60410010
0x60640020
Read 0x1000:00 = 0x20192 (4 byte(s))
Write confirmed for 0x1017:00
ABORT 0x2000:00 code 0x06020000 (Object does not exist in the object dictionary)
EMCY 0x8110 (CAN overrun (objects lost)), error register 0x11 ['generic', 'communication'], manufacturer field 00 00 00 00 00
```

#### SocketCAN Command-Line Checks

**Example**

```bash
sudo ip link set can0 type can bitrate 500000
sudo ip link set can0 up

cansend can0 000#0105               # NMT: start node 5
cansend can0 605#4000100000000000   # SDO: read 0x1000:00 from node 5
cansend can0 605#2B171000E8030000   # SDO: write 0x1017:00 = 1000 ms
cansend can0 605#2310100173617665   # SDO: write "save" (0x65766173) to 0x1010:01
cangen can0 -I 080 -L 0 -g 10       # crude SYNC generator, 10 ms gap (software jitter applies)

candump can0,705:7FF                # heartbeat of node 5 only
candump can0,080:780                # SYNC and EMCY frames (0x080-0x0FF)
```

Software SYNC generation through a general-purpose OS has timing jitter. For tight synchronization use a real-time stack, hardware timers, or a dedicated master.

#### Python with python-canopen

**Example**

```python
import canopen

network = canopen.Network()
network.connect(channel="can0", interface="socketcan", bitrate=500000)  # older releases use bustype=
node = network.add_node(5, "device.eds")

# --- NMT ---
node.nmt.state = "PRE-OPERATIONAL"
node.nmt.wait_for_heartbeat(timeout=5)

# --- SDO ---
node.sdo[0x1017].raw = 1000                       # producer heartbeat time (ms)
name = node.sdo.upload(0x1008, 0)                 # segmented upload of the device name
node.sdo.download(0x2100, 0, b"ABCDEFGHIJ")       # segmented download
try:
    node.sdo[0x1000].raw = 0                      # 0x1000 is read-only
except canopen.SdoAbortedError as err:
    print(f"SDO abort 0x{err.code:08X}")

# --- EMCY ---
def on_emcy(error):
    print(f"EMCY code=0x{error.code:04X} register=0x{error.register:02X}")
node.emcy.add_callback(on_emcy)

# --- PDO configuration (TPDO1: Statusword + Position actual, every SYNC) ---
node.tpdo.read()
node.tpdo[1].clear()
node.tpdo[1].add_variable(0x6041, 0)
node.tpdo[1].add_variable(0x6064, 0)
node.tpdo[1].trans_type = 1
node.tpdo[1].enabled = True
node.tpdo.save()

# --- SYNC producer (10 ms) and NMT start ---
network.sync.start(0.01)
node.nmt.state = "OPERATIONAL"

node.tpdo[1].wait_for_reception(timeout=1.0)
print(node.tpdo[1][0x6064].raw)

network.sync.stop()
network.disconnect()
```

[Unverified] Attribute and method names vary between python-canopen releases and depend on the EDS, so check the installed version's documentation.

---

### Design Guidelines

1. **One master role per function:** exactly one SYNC producer and one NMT master (or a defined flying-master scheme).
2. **Use heartbeat, not node guarding,** for error control. Match consumer timeouts to producer periods with margin.
3. **Configure in Pre-operational,** then start nodes with NMT. Save settings with 0x1010 so a power cycle reproduces the configuration.
4. **Prefer synchronous PDOs** for coordinated data and event-driven PDOs with inhibit time and event timer for sporadic data.
5. **Keep PDO payloads short and byte-aligned,** and put time-critical data in low-numbered PDOs with low COB-IDs.
6. **Reserve SDO for configuration and diagnostics.** Avoid bulk SDO transfers during motion control or at high bus load.
7. **Set EMCY inhibit times** and log the pre-defined error field (0x1003) for field diagnostics.
8. **Verify** bus load (nominal and worst case) against the planned SYNC period.

---

### Troubleshooting

| Symptom | Probable cause | Check or remedy |
| --- | --- | --- |
| No PDO traffic | Node is not Operational, PDO invalid (bit 31 = 1), or wrong COB-ID | Read the heartbeat state, send NMT Start, read 0x1800:01 / 0x1400:01 |
| SDO timeout (0x05040000) | Wrong Node-ID, node Stopped or in Initialisation, bit rate mismatch | Check boot-up/heartbeat, bit rate, Node-ID uniqueness |
| SDO abort 0x06010002 | Write to a read-only object | Check access type in the EDS |
| SDO abort 0x06020000 / 0x06090011 | Index or sub-index not implemented | Verify against the EDS and device profile |
| Abort 0x06040041 / 0x06040042 on mapping | Object not mappable, or mapped length over 64 bits | Check "PDOMapping" in the EDS and the total bit length |
| Heartbeat missing | Producer time = 0 in 0x1017, or consumer time shorter than producer period | Set 0x1017, raise consumer time |
| Repeated EMCY 0x8130 | Heartbeat or guarding timeouts, congested bus | Check bus load and error counters |
| EMCY 0x8250 (RPDO timeout) | RPDO event timer shorter than the sender's period | Align timers, check sender |
| EMCY 0x8140 | Bus-off recovery | Check termination, wiring, bit rate, and error counters |
| Outputs not synchronous | RPDOs use asynchronous types, or SYNC jitter is high | Use transmission types 0–240, use a better SYNC source |
| SYNC window violated or late PDOs | SYNC period shorter than the synchronous traffic needs | Recompute $T_{SYNC}$, reduce PDO count or payload |
| Configuration lost after reset | Parameters not stored | Write "save" to 0x1010 |
| Two nodes behave identically or collide | Duplicate Node-ID | Assign unique IDs or use LSS |

---

**Key Points**

- CANopen communication objects are defined message types: **NMT**, **SYNC**, **EMCY**, **PDO**, and **SDO**, with Heartbeat for supervision. They are identified by COB-IDs built from a function code and Node-ID, so lower IDs have higher priority.
- **NMT** commands (0x000, two bytes) control the node state machine. PDOs run only in Operational, and SDOs in Pre-operational and Operational.
- **Heartbeat** (0x700 + Node-ID, configured by 0x1017 and 0x1016) is the recommended error control. Node guarding depends on RTR frames and is legacy.
- **SYNC** (0x080, 0x1005–0x1007, 0x1019) gives a common time base. Synchronous TPDOs are sent within the window, and synchronous RPDO data are applied at the next SYNC.
- **EMCY** frames (0x080 + Node-ID) carry an error code, the error register (0x1001), and manufacturer data. The error history is kept in 0x1003, and a code of 0x0000 signals error reset.
- **PDO** frames carry mapped process data with no overhead. The transmission type, inhibit time, event timer, and mapping entries are set through the communication and mapping parameter records and changed only with the PDO invalid.
- **SDO** is confirmed client/server access to any OD entry: expedited (1–4 bytes), segmented, or block transfer, with 32-bit abort codes on failure.
- Bus load, SYNC period, and arbitration priority must be designed together, with worst-case bit-stuffing accounted for.

**Conclusion**

The five communication objects divide the work cleanly. NMT governs which services are active, SYNC aligns the nodes in time, PDOs move process data at minimal cost, SDOs handle configuration and bulk access with confirmation, and EMCY and heartbeat provide fault visibility. Correct COB-ID assignment, disciplined PDO mapping, a realistic SYNC period, and heartbeat supervision are the practical foundations of a reliable CANopen network.

**Related Topics**

- PDO mapping design for CiA 402 drives and CiA 401 I/O modules
- SDO block transfer implementation and CRC handling
- CiA 302 NMT master boot-up procedure and flying-master schemes
- Layer Setting Services (LSS) for Node-ID and bit-rate assignment
- TIME stamp object and clock synchronization
- Electronic Data Sheets (EDS, DCF, XDD) and configuration tools
- CANopen FD (CiA 1301): changes to PDO payload size and SDO transfers
- CANopen Safety (EN 50325-5) and safety-related communication
- Worst-case response-time analysis for CAN message sets
- CANopen conformance testing and diagnostic tooling