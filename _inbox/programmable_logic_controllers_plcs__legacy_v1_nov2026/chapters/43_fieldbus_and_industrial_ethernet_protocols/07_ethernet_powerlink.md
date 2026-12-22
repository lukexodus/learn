## Ethernet POWERLINK

<syllabot_broad_topic/>

### Learning Path and Prerequisites

Ethernet POWERLINK (EPL) takes ordinary Ethernet hardware and makes it deterministic by adding a strict scheduling rule on top. Four ideas are needed first, because each one explains a design decision in the protocol.

**Prerequisite 1: Shared Ethernet and collisions.** In classic shared Ethernet (a hub, or a bus), every device hears every frame. If two devices transmit at once, the frames collide, both are destroyed, and each device waits a random time before retrying (CSMA/CD). Random waiting makes delivery time unpredictable. Modern full-duplex switched Ethernet avoids collisions, but a switch buffers and queues frames, so delay can still vary.

**Prerequisite 2: Polling and time-slot scheduling.** If one device decides who may transmit and when, no collisions can occur and timing becomes predictable. This is like a classroom where the teacher calls each student by name, and nobody speaks unless called.

**Prerequisite 3: Process data versus service data.**

- **Process data** is small, time-critical I/O exchanged every cycle, such as sensor bits and drive setpoints.
- **Service data** is on-demand configuration and diagnostics, such as setting a parameter or reading a serial number.

**Prerequisite 4: CANopen object dictionary.** CANopen is a higher-layer protocol originally designed for CAN networks. Every device exposes a table called the **object dictionary**, where each entry has a 16-bit **index** and an 8-bit **subindex**, a data type, and access rights. A **PDO (Process Data Object)** is a cyclic message carrying mapped dictionary entries. An **SDO (Service Data Object)** is an acyclic request/response used to read or write any dictionary entry. POWERLINK reuses this model.

**We need prerequisite 2 first** because POWERLINK's central idea is exactly the "teacher calling on students" rule applied to Ethernet. **We need prerequisite 4** because POWERLINK's configuration, PDO mapping, and state machine all come from CANopen.

**Checkpoint 1.** Answer before moving on:

1. Why does a collision make shared Ethernet timing unpredictable?
2. In a polling scheme, who decides when a device may transmit?
3. What is the difference between a PDO and an SDO?

*Answers:* (1) Colliding frames are destroyed and each sender waits a random time before retrying, so the delivery time varies. (2) A single central device (the master or manager). (3) A PDO is cyclic process data with a pre-agreed mapping, while an SDO is an acyclic read/write of any dictionary entry.

### Overview, Standards, and Governance

Ethernet POWERLINK is a real-time Ethernet protocol introduced by the Austrian company B&R (Bernecker + Rainer Industrie-Elektronik) around 2001. The **Ethernet POWERLINK Standardization Group (EPSG)**, formed in 2003 as a user organization, maintains the specification. The protocol runs on standard IEEE 802.3 hardware and uses its own EtherType.

**Key Points**

- It is standardized as Communication Profile Family 13 (CPF 13) in IEC 61784-2 and as Type 13 in IEC 61158.
- The core specification is the EPSG Draft Standard 301 (DS 301, Communication Profile Specification). Additional EPSG documents cover topics such as redundancy, device description files, and application profiles. [Unverified] The exact numbering and edition of these additional documents should be confirmed on the EPSG website.
- It uses EtherType `0x88AB`.
- The open-source **openPOWERLINK** stack (BSD-style license) provides both a managing node and controlled node implementation.
- Slaves need no special ASIC. A standard Ethernet controller plus the protocol stack is enough, although FPGA-based implementations are common when the shortest cycle times are needed.
- The ownership and activity level of the EPSG and of the openPOWERLINK project may have changed over time. [Unverified] Confirm the current status before basing a product decision on it.

### Core Principle: Slot Communication Network Management

**Refresher:** a medium access control (MAC) method is the rule that decides which device may transmit on a shared medium and when. CSMA/CD lets devices try and recover from collisions. A scheduled method grants permission explicitly.

POWERLINK replaces CSMA/CD with **Slot Communication Network Management (SCNM)**. One node, the **Managing Node (MN)**, owns the schedule. Every other node, a **Controlled Node (CN)**, transmits only after the MN has invited it. The consequences are:

1. **No collisions.** Only one device is ever permitted to transmit.
2. **Predictable timing.** The MN repeats a fixed cycle, so each CN is polled at the same point in every cycle.
3. **Coexistence with ordinary Ethernet traffic.** Standard frames (IP, HTTP, and so on) may be sent, but only inside a reserved window called the asynchronous phase.
4. **Central point of control.** Failure of the MN stops the cycle, which is why MN redundancy is defined in the standard.

### Node Types and Addressing

| Node Type | Node ID | Role |
| --- | --- | --- |
| Invalid | 0 | Not allowed as a node address |
| Controlled Node (CN) | 1 to 239 | Responds when polled; produces and consumes process data |
| Managing Node (MN) | 240 | Controls the cycle; usually the PLC or motion controller |
| Diagnostic device | 253 | Passive monitor that receives frames but does not take part in scheduling |
| POWERLINK-to-legacy router | 254 | Connects the network to other Ethernet segments |
| Broadcast | 255 | Address meaning all nodes |

Node ID values follow the commonly published scheme. Confirm them against DS 301.

**IP addressing.** POWERLINK nodes also carry an IP address so that the asynchronous phase can carry UDP/IP traffic. The default scheme is the class C network `192.168.100.0/24`, with the last octet equal to the Node ID. For example, CN 5 becomes `192.168.100.5` and the MN becomes `192.168.100.240`.

**MAC addressing.** POWERLINK uses reserved multicast MAC addresses for several frame types (see the Frame Structure section), so the cycle can be addressed to all nodes at once.

### Physical Layer and Topology

| Aspect | Detail |
| --- | --- |
| Speed | 100 Mbit/s (100BASE-TX) as the standard case. [Unverified] A Gigabit variant has been discussed or implemented by some vendors, so confirm availability with the specific vendor. |
| Medium | Shielded twisted pair (Cat5e or better), up to 100 m per segment. Fiber is possible with media converters. |
| Connectors | RJ-45 or M12 (D-coded) |
| Nodes | Up to 240 per network (239 CNs plus the MN) |
| Switching | Hubs are the classic choice because they add small, nearly constant delay. Switches can be used but add store-and-forward delay and jitter. |

**Topologies.** Because POWERLINK is collision-free by design, it does not need a ring or a special switch fabric.

- **Line (daisy chain):** common because many POWERLINK devices include a two-port integrated hub.
- **Star and tree:** built using external hubs.
- **Ring:** used together with the redundancy mechanisms described later.
- **Hub chain limit:** repeated hubs add propagation delay. [Unverified] A limit of around 10 hubs in series is commonly cited, but confirm the exact limit and the per-hub delay in vendor data.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 300" width="760" height="300" role="img">
<title>POWERLINK Line and Star Topology (svg_diagram)</title>
<rect width="760" height="300" fill="#ffffff" />
<text x="380" y="24" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#111111">POWERLINK Line and Star Topology (svg_diagram)</text>
<rect x="30" y="100" width="110" height="60" fill="#dbe9f9" stroke="#334455" />
<text x="85" y="127" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">MN (240)</text>
<text x="85" y="146" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">standard NIC</text>
<rect x="210" y="100" width="100" height="60" fill="#e9f5e1" stroke="#334455" />
<text x="260" y="127" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">CN 1</text>
<text x="260" y="146" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">2-port hub</text>
<rect x="380" y="100" width="100" height="60" fill="#e9f5e1" stroke="#334455" />
<text x="430" y="127" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">CN 2</text>
<text x="430" y="146" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">2-port hub</text>
<rect x="550" y="100" width="100" height="60" fill="#e9f5e1" stroke="#334455" />
<text x="600" y="127" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">CN 3</text>
<text x="600" y="146" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">end of line</text>
<line x1="140" y1="130" x2="210" y2="130" stroke="#222222" stroke-width="2" />
<line x1="310" y1="130" x2="380" y2="130" stroke="#222222" stroke-width="2" />
<line x1="480" y1="130" x2="550" y2="130" stroke="#222222" stroke-width="2" />
<rect x="380" y="210" width="100" height="40" fill="#fdf0d5" stroke="#334455" />
<text x="430" y="235" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">External hub</text>
<line x1="430" y1="160" x2="430" y2="210" stroke="#222222" stroke-width="2" />
<rect x="300" y="262" width="70" height="30" fill="#e9f5e1" stroke="#334455" />
<text x="335" y="282" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">CN 4</text>
<rect x="390" y="262" width="70" height="30" fill="#e9f5e1" stroke="#334455" />
<text x="425" y="282" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">CN 5</text>
<rect x="480" y="262" width="70" height="30" fill="#e9f5e1" stroke="#334455" />
<text x="515" y="282" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">CN 6</text>
<line x1="410" y1="250" x2="335" y2="262" stroke="#222222" stroke-width="2" />
<line x1="430" y1="250" x2="425" y2="262" stroke="#222222" stroke-width="2" />
<line x1="450" y1="250" x2="515" y2="262" stroke="#222222" stroke-width="2" />
<text x="100" y="230" font-family="sans-serif" font-size="11" fill="#111111">Every frame reaches every node (hub behavior).</text>
<text x="100" y="248" font-family="sans-serif" font-size="11" fill="#111111">The MN's schedule prevents collisions.</text>
</svg>

### The POWERLINK Cycle

**Refresher:** a cycle is a fixed time interval that repeats indefinitely. In an isochronous system, the same sequence of actions is performed in every cycle.

Each POWERLINK cycle contains four phases:

1. **Start of Cyclic (SoC):** the MN broadcasts one frame that marks the start of the cycle and synchronizes all nodes.
2. **Isochronous phase:** the MN sends a **Poll Request (PReq)** to each CN in turn. Each CN answers immediately with a **Poll Response (PRes)**.
3. **Asynchronous phase:** the MN sends a **Start of Asynchronous (SoA)** frame. It grants the right to send one asynchronous message to one node. That message is either a POWERLINK **ASnd** frame (for example, an SDO or NMT message) or a standard Ethernet frame (for example, UDP/IP).
4. **Idle phase:** the remaining time until the next SoC. It absorbs jitter and lets the cycle length stay constant.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 300" width="800" height="300" role="img">
<title>POWERLINK Cycle Timeline (svg_diagram)</title>
<rect width="800" height="300" fill="#ffffff" />
<text x="400" y="24" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#111111">POWERLINK Cycle Timeline (svg_diagram)</text>
<rect x="20" y="70" width="50" height="60" fill="#dbe9f9" stroke="#334455" />
<text x="45" y="105" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">SoC</text>
<rect x="75" y="70" width="45" height="60" fill="#fdf0d5" stroke="#334455" />
<text x="97" y="105" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#111111">PReq1</text>
<rect x="120" y="70" width="45" height="60" fill="#e9f5e1" stroke="#334455" />
<text x="142" y="105" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#111111">PRes1</text>
<rect x="170" y="70" width="45" height="60" fill="#fdf0d5" stroke="#334455" />
<text x="192" y="105" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#111111">PReq2</text>
<rect x="215" y="70" width="45" height="60" fill="#e9f5e1" stroke="#334455" />
<text x="237" y="105" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#111111">PRes2</text>
<text x="285" y="105" text-anchor="middle" font-family="sans-serif" font-size="16" fill="#111111">...</text>
<rect x="310" y="70" width="50" height="60" fill="#fdf0d5" stroke="#334455" />
<text x="335" y="105" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#111111">PReqN</text>
<rect x="360" y="70" width="50" height="60" fill="#e9f5e1" stroke="#334455" />
<text x="385" y="105" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#111111">PResN</text>
<rect x="415" y="70" width="50" height="60" fill="#dbe9f9" stroke="#334455" />
<text x="440" y="105" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">SoA</text>
<rect x="465" y="70" width="190" height="60" fill="#f3e3f3" stroke="#334455" />
<text x="560" y="105" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">ASnd or standard Ethernet</text>
<rect x="655" y="70" width="125" height="60" fill="#eeeeee" stroke="#334455" />
<text x="717" y="105" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Idle</text>
<line x1="20" y1="150" x2="410" y2="150" stroke="#222222" stroke-width="2" />
<text x="215" y="170" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Isochronous phase</text>
<line x1="415" y1="150" x2="655" y2="150" stroke="#222222" stroke-width="2" />
<text x="535" y="170" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Asynchronous phase</text>
<line x1="20" y1="205" x2="780" y2="205" stroke="#222222" stroke-width="2" />
<text x="400" y="225" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">One cycle (fixed length, for example 400 microseconds); the next SoC starts the following cycle</text>
<text x="400" y="255" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">PReq is sent by the MN to one CN. PRes is the CN's reply, sent as a multicast so every node may read it.</text>
<text x="400" y="275" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Block widths are illustrative and not drawn to scale.</text>
</svg>

```mermaid
sequenceDiagram
    participant MN as Managing Node (240)
    participant CN1 as CN 1
    participant CN2 as CN 2
    participant CN3 as CN 3
    MN->>CN1: SoC (multicast, cycle start)
    MN->>CN1: PReq (unicast, outputs for CN 1)
    CN1-->>MN: PRes (multicast, inputs of CN 1)
    MN->>CN2: PReq (unicast, outputs for CN 2)
    CN2-->>MN: PRes (multicast, inputs of CN 2)
    Note over CN3: CN 3 may also read the PRes of CN 1 and CN 2 (cross traffic)
    MN->>CN3: PReq (unicast, outputs for CN 3)
    CN3-->>MN: PRes (multicast, inputs of CN 3)
    MN->>CN1: SoA (invites one node to send asynchronously)
    CN2-->>MN: ASnd (for example an SDO), or a standard Ethernet frame
    Note over MN,CN3: Idle time, then the next SoC
```

**Key behaviors**

- **PRes is multicast.** Because every node hears every PRes, a CN can consume data produced by another CN directly (**cross traffic**) without routing it through the MN. This is the producer/consumer model.
- **The MN also produces.** The MN may send its own **PRes (PResMN)** so that all CNs can consume its outputs in a single frame.
- **Timeouts.** If a CN does not answer within the expected response time, the MN continues the cycle and records a missing response. The timeout is configurable per CN.
- **Isochronous and asynchronous phase length.** The isochronous phase length depends on the number of CNs and their payload sizes. The asynchronous phase length is configurable and bounded by the largest asynchronous message that may be sent.

### Frame Structure

Every POWERLINK frame has a standard Ethernet header, a 3-byte common POWERLINK header, message-specific fields, a payload, and the Ethernet FCS.

| Field | Size | Meaning |
| --- | --- | --- |
| Destination MAC | 6 B | Multicast or unicast, depending on message type |
| Source MAC | 6 B | Sender's MAC |
| EtherType | 2 B | `0x88AB` |
| Message Type | 1 B (bit 7 reserved) | Frame kind (see the next table) |
| Destination Node ID | 1 B | Target node, or 255 for all |
| Source Node ID | 1 B | Sender's node ID |
| Message-specific data | varies | Fields and payload depending on message type |
| FCS | 4 B | Ethernet frame check sequence |

| Message Type Value | Frame | Sender | Destination MAC (typical) |
| --- | --- | --- | --- |
| `0x01` | SoC | MN | `01:11:1E:00:00:01` |
| `0x03` | PReq | MN | Unicast MAC of the polled CN |
| `0x04` | PRes | CN (or MN) | `01:11:1E:00:00:02` |
| `0x05` | SoA | MN | `01:11:1E:00:00:03` |
| `0x06` | ASnd | Any node (when invited) | `01:11:1E:00:00:04` or unicast |
| `0x07` | AMNI (Active Managing Node Indication, used in MN redundancy) | Redundant MN | Defined in the redundancy specification |

The values in these tables are recalled from the commonly published specification. Confirm them in DS 301 before using them as capture filters.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 240" width="800" height="240" role="img">
<title>POWERLINK PReq or PRes Frame Layout (svg_diagram)</title>
<rect width="800" height="240" fill="#ffffff" />
<text x="400" y="24" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#111111">POWERLINK PReq or PRes Frame Layout (svg_diagram)</text>
<rect x="20" y="60" width="150" height="60" fill="#dbe9f9" stroke="#334455" />
<text x="95" y="86" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Ethernet header</text>
<text x="95" y="104" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">14 B (EtherType 88AB)</text>
<rect x="170" y="60" width="100" height="60" fill="#fdf0d5" stroke="#334455" />
<text x="220" y="86" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Common hdr</text>
<text x="220" y="104" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">MT, Dst, Src</text>
<rect x="270" y="60" width="130" height="60" fill="#fdf0d5" stroke="#334455" />
<text x="335" y="86" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Flags, PDOVersion,</text>
<text x="335" y="104" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Size (header total 10 B)</text>
<rect x="400" y="60" width="290" height="60" fill="#e9f5e1" stroke="#334455" />
<text x="545" y="86" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Payload (mapped PDO data)</text>
<text x="545" y="104" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">36 to 1490 B</text>
<rect x="690" y="60" width="90" height="60" fill="#f3e3f3" stroke="#334455" />
<text x="735" y="86" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">FCS</text>
<text x="735" y="104" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">4 B</text>
<text x="400" y="160" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Payloads shorter than 36 bytes are padded so the Ethernet frame reaches its 64-byte minimum.</text>
<text x="400" y="182" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Flags include MS (multiplexed slot), EN (exception new), RD (ready) and, in PRes, PR and RS (priority and request to send).</text>
<text x="400" y="210" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Exact field offsets differ between PReq and PRes. Consult DS 301 for the byte-level layout.</text>
</svg>

**Message-specific fields (summary)**

| Frame | Main Fields |
| --- | --- |
| SoC | Flags (MC: multiplexed cycle completed, PS: prescaled slot), NetTime (optional absolute time), RelativeTime (microseconds since start of the sequence) |
| PReq | Flags (MS, EA exception acknowledge, RD), PDOVersion, payload size, payload |
| PRes | NMT status of the sender, Flags (MS, EN, RD), PR/RS (priority and number of pending asynchronous requests), PDOVersion, payload size, payload |
| SoA | NMT status of the MN, Flags (EA, ER), RequestedServiceID, RequestedServiceTarget, EPLVersion |
| ASnd | ServiceID, then service data |

**SoA service IDs and ASnd service IDs**

| SoA RequestedServiceID | Meaning |
| --- | --- |
| 0 | No service |
| 1 | Ident request (ask a node to identify itself) |
| 2 | Status request |
| 3 | NMT request invite (allow a node to send an NMT request) |
| 4 | Unspecified invite (allow a node to send any asynchronous frame, including standard Ethernet) |

| ASnd ServiceID | Meaning |
| --- | --- |
| 1 | IdentResponse |
| 2 | StatusResponse |
| 3 | NMTRequest |
| 4 | NMTCommand |
| 5 | SDO |

**Example: start of an SoC frame**

The source MAC is an illustrative placeholder.

| Bytes (hex) | Meaning |
| --- | --- |
| `01 11 1E 00 00 01` | Destination MAC, the SoC multicast address |
| `00 11 22 33 44 55` | Source MAC of the MN (placeholder) |
| `88 AB` | EtherType for POWERLINK |
| `01` | Message type: SoC |
| `FF` | Destination node: all |
| `F0` | Source node: 240, the MN |
| (flags, NetTime, RelativeTime, padding) | Remaining SoC fields up to the minimum frame size |

### Isochronous Phase Mechanics

#### Producer/Consumer and Cross Traffic

A PRes is multicast, so any CN that has been configured to consume the data of another CN can read its PRes without an extra transmission. The MN controls this by configuring the PDO mapping of each CN (see the PDO Mapping section).

#### Multiplexing

**Refresher:** a slow signal does not need to be sampled in every cycle. Sending it every cycle wastes bandwidth.

POWERLINK supports **multiplexed slots**. Several CNs share one slot in the cycle, and each of them is polled only once every $n$ cycles. The MS flag marks a multiplexed frame, and the **multiplexed cycle count** (object `0x1F98` subindex 7) sets $n$. A CN's slot assignment is held in `0x1F9B`.

#### Prescaling

A **prescaled slot** (flag PS in the SoC, and the prescaler in `0x1F98` subindex 9) sends the PRes of the MN at a reduced rate, which reduces load for slowly changing data.

#### Poll Response Chaining

**Poll Response Chaining (PRC)** removes the MN's separate PReq for most nodes. After the MN polls one CN, each following CN transmits its PRes directly after hearing the previous PRes, without waiting for its own PReq. This saves the PReq frames and the delay between them, and shortens the isochronous phase. [Unverified] PRC is defined in an additional EPSG specification, and its availability depends on the MN and CN implementations, so confirm support in each device's documentation.

### Asynchronous Phase

**Refresher:** service data and non-real-time traffic must never delay the next SoC. POWERLINK therefore limits asynchronous traffic to a reserved window.

1. The MN sends an SoA that names the target node and the service.
2. If the service is an **Unspecified invite**, the invited node may send one ASnd frame or one standard Ethernet frame (for example UDP/IP carrying an SDO).
3. The MN knows how long to wait because the maximum asynchronous message size is configured (object `0x1F98`, subindex 8, with a minimum and default of 300 bytes).
4. Nodes with pending asynchronous traffic signal it in the RS field of their PRes. The MN schedules these requests by priority, with NMT messages receiving the highest priority.

**SDO transport.** An SDO can be carried in two ways:

- **SDO over ASnd:** the SDO is carried in a POWERLINK ASnd frame.
- **SDO over UDP/IP:** the SDO is carried in a UDP datagram. The well-known UDP port is 3819.

**Legacy Ethernet traffic.** Standard protocols such as web servers, FTP, or a laptop running a configuration tool can share the wire only during the asynchronous phase. A router (Node ID 254) may connect the network to a standard Ethernet segment.

### NMT State Machine

**Refresher:** a state machine is a set of states and permitted transitions. Network Management (NMT) in POWERLINK is borrowed from CANopen and controls the life cycle of every node.

| State | Applies To | Meaning | Value (hex) |
| --- | --- | --- | --- |
| NMT_GS_INITIALISING | All | Generic start-up after power-on | `0x19` |
| NMT_GS_RESET_APPLICATION | All | Application reset | `0x29` |
| NMT_GS_RESET_COMMUNICATION | All | Communication parameters reset | `0x39` |
| NMT_GS_RESET_CONFIGURATION | All | Configuration applied | `0x79` |
| NMT_CS_NOT_ACTIVE (and NMT_MS_NOT_ACTIVE) | CN / MN | Listens for network activity | `0x1C` |
| NMT_CS_PRE_OPERATIONAL_1 | CN / MN | Asynchronous communication only | `0x1D` |
| NMT_CS_PRE_OPERATIONAL_2 | CN / MN | Isochronous cycle running, CNs configured | `0x5D` |
| NMT_CS_READY_TO_OPERATE | CN / MN | Configured and waiting for the start command | `0x6D` |
| NMT_CS_OPERATIONAL | CN / MN | Full process data exchange | `0xFD` |
| NMT_CS_STOPPED | CN | Stopped by the MN | `0x4D` |
| NMT_CS_BASIC_ETHERNET | CN / MN | Behaves like standard Ethernet (no POWERLINK scheduling) | `0x1E` |

The state values above are recalled from the commonly published specification. Confirm them in DS 301 before relying on them in diagnostics software.

```mermaid
flowchart TD
    A["Power on: GS_INITIALISING"] --> B["Reset application, communication, configuration"]
    B --> C["CS_NOT_ACTIVE: listen for SoC, PReq, PRes, SoA"]
    C -->|"Hears POWERLINK frames"| D["CS_PRE_OPERATIONAL_1: asynchronous only"]
    C -->|"Timeout, no POWERLINK traffic"| E["CS_BASIC_ETHERNET: standard Ethernet behavior"]
    D -->|"SoC received, isochronous cycle begins"| F["CS_PRE_OPERATIONAL_2: configure via SDO"]
    F -->|"NMTEnableReadyToOperate"| G["CS_READY_TO_OPERATE"]
    G -->|"NMTStartNode"| H["CS_OPERATIONAL: process data active"]
    H -->|"NMTStopNode"| I["CS_STOPPED"]
    H -->|"Cycle loss or reset command"| B
    I -->|"NMTStartNode"| H
```

**NMT commands** (carried in ASnd frames, recalled values; confirm in DS 301):

| Command | Code (hex) | Effect |
| --- | --- | --- |
| NMTStartNode | `0x21` | CN to Operational |
| NMTStopNode | `0x22` | CN to Stopped |
| NMTEnterPreOperational2 | `0x23` | CN to Pre-Operational 2 |
| NMTEnableReadyToOperate | `0x24` | CN to Ready to Operate |
| NMTResetNode | `0x28` | Full node reset |
| NMTResetCommunication | `0x29` | Communication reset |
| NMTResetConfiguration | `0x2A` | Configuration reset |
| NMTSwReset | `0x2B` | Software reset |

### Network Boot-Up Sequence

The MN guides each CN through the states. The exact behavior is controlled by object `0x1F80` (NMT_StartUp_U32) and the node assignment list `0x1F81`. The following is a summary of the typical sequence.

```mermaid
flowchart TD
    A["MN boots, enters MS_NOT_ACTIVE, listens for a foreign MN"] --> B{"Other MN or POWERLINK traffic heard?"}
    B -->|"Yes"| C["Remain passive, behave as a CN or redundant MN"]
    B -->|"No"| D["MS_PRE_OPERATIONAL_1: send SoC and SoA only"]
    D --> E["IdentRequest to each configured CN, read IdentResponse"]
    E --> F{"Identity matches configuration (vendor, product, revision)?"}
    F -->|"No"| G["Flag error, CN not started if mandatory"]
    F -->|"Yes"| H["MS_PRE_OPERATIONAL_2: begin isochronous cycles with PReq and PRes"]
    H --> I["Download configuration to each CN by SDO"]
    I --> J["Send NMTEnableReadyToOperate, MN to MS_READY_TO_OPERATE"]
    J --> K["MN to MS_OPERATIONAL, send NMTStartNode to CNs"]
    K --> L["Process data exchanged every cycle"]
```

**Verification of identity.** The MN compares the identity values read from each CN (device type, vendor ID, product code, revision, serial number) with the lists it holds in objects `0x1F84` to `0x1F88`. This avoids starting a network with a wrong or replaced device.

### Object Dictionary, PDO Mapping, and SDO

#### Important Objects

| Index | Name | Purpose |
| --- | --- | --- |
| `0x1000` | Device type | Profile and device type |
| `0x1018` | Identity | Vendor ID, product code, revision, serial number |
| `0x1006` | NMT_CycleLen_U32 | Cycle time in microseconds (MN) |
| `0x1400` to `0x15FF` | Receive PDO communication parameters | Which node's data each receive PDO reads |
| `0x1600` to `0x17FF` | Receive PDO mapping | What is read from received frames |
| `0x1800` to `0x19FF` | Transmit PDO communication parameters | Parameters for transmit PDOs |
| `0x1A00` to `0x1BFF` | Transmit PDO mapping | What is placed in sent frames |
| `0x1C00` to `0x1CFF` | Diagnostics (error counters, loss of SoC, CRC errors) | Network diagnostics |
| `0x1F80` | NMT_StartUp_U32 | MN start-up behavior flags |
| `0x1F81` | NMT_NodeAssignment_AU32 | Per-node configuration flags |
| `0x1F83` | NMT_EPLVersion_U8 | Supported protocol version |
| `0x1F84` to `0x1F88` | Expected device identity lists | Used to verify each CN |
| `0x1F8B` | NMT_MNPReqPayloadLimitList_AU16 | Payload limit of each PReq |
| `0x1F8C` | NMT_CurrNMTState_U8 | Current NMT state |
| `0x1F8D` | NMT_PResPayloadLimitList_AU16 | Payload limit of each PRes |
| `0x1F8E` | NMT_MNNodeCurrState_AU8 | Current state of each CN as seen by the MN |
| `0x1F92` | NMT_MNPResTimeOut_AU32 | Timeout for each CN's PRes |
| `0x1F93` | NMT_EPLNodeID_REC | Node ID, node ID by software flag |
| `0x1F98` | NMT_CycleTiming_REC | Max payloads, response latencies, async MTU, multiplexing, prescaler |
| `0x1F9B` | NMT_MultiplCycleAssign_AU8 | Multiplexed cycle assignment per node |
| `0x1F9C` | NMT_IsochrSlotAssign_AU8 | Slot order of nodes in the isochronous phase |

The index list follows the commonly published specification. Confirm each index and subindex in DS 301 and in the device's XDD file before use.

#### PDO Mapping

A **PDO mapping entry** in POWERLINK is a 64-bit value that identifies a source or destination object and where it sits in the frame payload. The fields are the object index, the subindex, the **bit offset** inside the payload, and the **bit length**. [Unverified] The exact order and width of the fields should be checked in DS 301, because the layout differs from CANopen's 32-bit mapping entry.

**Worked example: a CN with one 16-bit input word and one 32-bit counter in its PRes**

| Mapping Entry | Source Object | Bit Offset | Bit Length | Meaning |
| --- | --- | --- | --- | --- |
| `0x1A00:01` | `0x6000:01` | 0 | 16 | Input word |
| `0x1A00:02` | `0x6000:02` | 16 | 32 | Heartbeat counter |

**Output:** the CN's PRes payload uses 6 bytes of real data. The frame is still padded up to the 36-byte minimum payload, so these 6 bytes cost the same wire time as 36.

The MN's receive mapping in `0x1600` points at the CN's data by node ID, so the PLC sees the input word and counter as ordinary variables.

#### SDO Access

An SDO addresses an object by index and subindex. The transfer runs over a small sequence layer (for reliability) and a command layer (read or write, expedited or segmented). A transfer that fails returns an abort code.

**Example: reading the Vendor ID of CN 5 (conceptual)**

| Step | Content |
| --- | --- |
| Target | Node 5, UDP port 3819 or an ASnd frame with ServiceID 5 |
| Command | Read by index |
| Object | Index `0x1018`, subindex `0x01` |
| Response | 32-bit Vendor ID, or an abort code if the object does not exist |

### Cycle Time and Performance

At 100 Mbit/s one byte takes 80 ns. A POWERLINK frame carrying $L$ bytes of application payload occupies, on the wire:

$$B_{wire} = \max(14 + 10 + L,\ 60) + 4 + 8 + 12$$

The terms are Ethernet header (14), POWERLINK header (10), payload $L$, padding to a 60-byte minimum before the FCS, FCS (4), preamble (8), and interframe gap (12). The time on the wire is:

$$t_{frame} = 80\ \text{ns} \times B_{wire}$$

For $L \le 36$ the wire size is fixed at 84 bytes, giving $t_{frame} = 6.72\ \mu s$. For $L \ge 36$ the efficiency is:

$$\eta = \frac{L}{L + 48}$$

At $L = 36$ this is about 42.9%, and at $L = 1490$ it is about 96.9%.

The isochronous phase length for $N$ polled CNs is approximately:

$$T_{iso} = t_{SoC} + \sum_{i=1}^{N}\left(t_{PReq,i} + t_{PRes,i}\right) + (2N + 1)\,t_{ta}$$

where $t_{ta}$ is the turnaround time after each frame (node reaction time, cable delay, and hub delay). The full cycle must satisfy:

$$T_{cycle} \ge T_{iso} + T_{SoA} + T_{async} + T_{idle}$$

**Worked example 1: 10 CNs, small payloads**

Assumptions (illustrative, not vendor-specified): every payload is 36 bytes or less, $t_{ta} = 3\ \mu s$ after every frame, a reserved asynchronous slot of 100 µs, and one SoA frame with the same $t_{ta}$.

- Frames in the isochronous phase: 1 SoC plus 10 PReq plus 10 PRes = 21 frames.
- Wire time: $21 \times 6.72\ \mu s = 141.12\ \mu s$.
- Turnaround: $21 \times 3\ \mu s = 63\ \mu s$.
- $T_{iso} = 141.12 + 63 = 204.12\ \mu s$.
- SoA: $6.72 + 3 = 9.72\ \mu s$.
- $T_{iso} + T_{SoA} + T_{async} = 204.12 + 9.72 + 100 = 313.84\ \mu s$.

**Output:** a cycle of 400 µs fits with about 86 µs of idle time. The isochronous phase uses about 51% of the cycle.

**Worked example 2: 10 CNs, 100-byte payloads in both directions**

For $L = 100$: $B_{wire} = 124 + 24 = 148$ bytes, so $t_{frame} = 11.84\ \mu s$.

- 20 data frames: $20 \times 11.84 = 236.8\ \mu s$.
- SoC: $6.72\ \mu s$.
- Turnaround: $21 \times 3 = 63\ \mu s$.
- $T_{iso} = 236.8 + 6.72 + 63 = 306.52\ \mu s$.

**Output:** adding the same SoA and 100 µs asynchronous slot gives a minimum near 416 µs, so a 500 µs cycle is a realistic choice. Payload size, not node count alone, drives the cycle time.

[Inference] Published cycle times for POWERLINK systems are commonly in the range of a few hundred microseconds for a modest number of nodes, and figures near 100 µs are cited for small configurations. The achievable value depends on the number of nodes, the payload sizes, the hub delays, and the MN implementation. Measure the actual system rather than relying on a catalog value.

[Unverified] Cycle jitter on the order of 1 µs or less is commonly cited for hardware-assisted implementations. A software-only master on a general-purpose operating system will typically show larger jitter, so measure under realistic load.

### Network Configuration Workflow

**Configuration files**

- **XDD (XML Device Description):** a file from the device vendor that describes the device's object dictionary, PDO capabilities, and timing limits. It is based on the ISO 15745 family. The configuration tool imports XDD files.
- **XDC (XML Device Configuration):** an XDD file that also contains the chosen settings for one specific node in one specific project.
- **CDC (Concise Device Configuration):** a compact binary file generated from the project. In openPOWERLINK, the MN loads a file commonly named `mnobd.cdc` at start-up to obtain the object dictionary values for itself and for all CNs.

**Typical engineering steps**

1. Import the XDD file of every device into the configuration tool (for example openCONFIGURATOR, or the vendor's integrated environment).
2. Add one MN and the required CNs, assigning each a unique Node ID between 1 and 239.
3. Choose the cycle time and the asynchronous slot size.
4. Choose which PDO entries each node transmits and receives. Map only what is needed, because every extra byte adds wire time.
5. Decide which nodes are multiplexed or prescaled, and which are mandatory.
6. Generate the configuration (XDC and CDC files) and download it to the MN.
7. Go online, verify that every CN reaches the Operational state, and check the error counters.

**Example: MN configuration for a small network**

Assumptions are illustrative.

| Setting | Object | Value |
| --- | --- | --- |
| Cycle length | `0x1006:00` | 400 (microseconds) |
| Asynchronous MTU | `0x1F98:08` | 300 (bytes) |
| CN 1 PReq payload limit | `0x1F8B:01` | 36 (bytes) |
| CN 1 PRes timeout | `0x1F92:01` | 25000 (nanoseconds) |
| Node assignment flags | `0x1F81:xx` | Node exists, mandatory, MN starts the node (flag bit positions to be checked in DS 301) |

### Stacks and Implementations

- **openPOWERLINK:** the open-source stack. It supports a managing node and a controlled node, and several operating systems and hardware targets (the supported list changes over time).
- **Commercial stacks and products:** vendors including B&R, CODESYS-based controllers, and several drive and I/O manufacturers provide POWERLINK MN or CN functionality. [Unverified] Product availability and support levels change, so confirm them with the vendor before specifying a device.
- **Hardware assistance:** an FPGA or a microcontroller with a dedicated MAC and timer block can generate the SoC with low jitter and respond to a PReq within a few microseconds. A purely software slave on a general-purpose operating system will meet only longer cycle times.

### Redundancy and Hot Plugging

- **MN redundancy:** one or more redundant MNs stay in a passive state, listening to the active MN's traffic. If the active MN's SoC stops, a redundant MN takes over after a timeout and announces itself with an AMNI frame.
- **Cable and media redundancy:** a ring topology combined with the redundancy mechanisms defined in the specification keeps communication running after a single cable break. [Unverified] The exact mechanisms (for example a dual-channel design or a ring with a managing function) should be confirmed in the EPSG redundancy specification and in each device's documentation.
- **Hot plugging:** a CN that was not present at start-up can be added during operation. The MN detects it by sending IdentRequests to nodes that are marked as optional, then moves it through the NMT states.

### Safety: openSAFETY

**Refresher:** in a **black channel** safety approach, the communication network is treated as unreliable. Safety is achieved by end-to-end protection added inside the safety devices, so the underlying network needs no safety certification of its own.

**openSAFETY** is an open, network-independent safety protocol. It was developed by B&R and made available through an open user organization. It carries safety frames inside the normal process data of the host network, using CRCs, sequence and time stamps, and watchdog timers to detect corruption, loss, delay, repetition, insertion, and addressing errors. It is standardized in IEC 61784-3-13 and is designed for applications up to SIL 3 under IEC 61508. [Inference] The safety integrity of a real system depends on the certified safety devices and the safety function design, not on the protocol alone.

### PLC Integration

In an IEC 61131-3 environment, the POWERLINK master is configured as a device tree, and each mapped PDO entry becomes a variable the PLC program reads or writes in its cyclic task. The configuration tool differs between vendors, so the following examples are illustrative.

**Example: application heartbeat supervision of a CN in Structured Text**

The CN increments a counter in its mapped PRes payload every cycle. The PLC checks that the counter keeps changing. This detects a stalled CN application even when the network itself is healthy. The variable names are user-defined, and `Cn5_Heartbeat` is linked to the mapped counter.



```
(* Illustrative supervision of a controlled node. Called every PLC cycle. *)
IF Cn5_Heartbeat <> LastHeartbeat THEN
    LastHeartbeat := Cn5_Heartbeat;
    HeartbeatTimer(IN := FALSE);                 (* reset the timeout *)
ELSE
    HeartbeatTimer(IN := TRUE, PT := T#10MS);    (* counter did not change *)
END_IF;

IF HeartbeatTimer.Q OR NOT Cn5_Operational THEN
    Cn5_Fault := TRUE;           (* alarm and safe-state logic goes here *)
END_IF;

IF Cn5_Fault AND Reset_PB AND Cn5_Operational THEN
    Cn5_Fault := FALSE;
END_IF;
```

**Example: starting a managing node with openPOWERLINK (C, skeleton)**

The function and field names below are recalled from the openPOWERLINK 2.x API and vary between versions, so verify them against the headers of the stack version in use. Error handling and the event callbacks are omitted.

```c
#include <oplk/oplk.h>

static tOplkApiInitParam initParam;

int startMn(void)
{
    UINT8 macAddr[6] = {0x00, 0x11, 0x22, 0x33, 0x44, 0x55}; /* placeholder */

    oplk_initialize();                              /* prepare the API layer */

    OPLK_MEMSET(&initParam, 0, sizeof(initParam));
    initParam.sizeOfInitParam = sizeof(initParam);
    initParam.nodeId          = 240;                /* MN */
    initParam.ipAddress       = 0xC0A864F0;         /* 192.168.100.240 */
    initParam.subnetMask      = 0xFFFFFF00;
    OPLK_MEMCPY(initParam.aMacAddress, macAddr, 6);
    initParam.pfnCbEvent      = appCbEvent;         /* NMT, error and SDO events */
    initParam.pfnCbSync       = appCbSync;          /* called once per cycle */

    oplk_create(&initParam);                        /* create the stack instance */
    oplk_setupProcessImage();                       /* link PDO mapping to buffers */
    oplk_execNmtCommand(kNmtEventSwReset);          /* start the NMT state machine */

    return 0;
}

/* Inside the synchronous callback, once per cycle:
   oplk_exchangeProcessImageIn();   copy received PDO data into the input image
   ... run the application logic ...
   oplk_exchangeProcessImageOut();  copy the output image into PDO frames        */
```

### Diagnostics and Troubleshooting

| Symptom | Likely Cause | What to Check |
| --- | --- | --- |
| CN never leaves Not Active | MN not running, wrong cable, CN hears no POWERLINK frames | MN state, link LEDs, cable and hub |
| CN stuck in Pre-Operational 1 | No isochronous cycle started, or identity check failed | Cycle time setting, `0x1F84` to `0x1F88` lists, MN error log |
| CN stuck in Pre-Operational 2 | SDO configuration failed, or the PDO mapping is invalid | SDO abort codes, mapping against the XDD file, payload limits |
| CN drops from Operational | PRes timeout, cable fault, CN overloaded | Error counters in `0x1C00` range, PRes timeout (`0x1F92`), cycle load |
| Intermittent PRes loss | Loose connector, noise, too many hubs in series | Cable and shield, hub count, hub delay budget |
| Cycle time violation | Payloads too large, async slot too long, MN too slow | Phase budget (see Cycle Time and Performance), MN processing time |
| Standard Ethernet devices disturb the cycle | Legacy traffic outside the asynchronous phase | Network separation, a router at Node ID 254, no unmanaged traffic on the wire |
| Wrong data in the PLC | PDO mapping mismatch or an out-of-date XDD file | Mapping entries, PDOVersion, XDD file revision |

A protocol analyzer helps. Wireshark includes a decoder for EtherType `0x88AB`, which shows the SoC, PReq, PRes, SoA, and ASnd frames with their timestamps. Capture from a mirror port or an in-line tap, because a normal switch port will not show all frames.

### Comparison with Other Industrial Ethernet Approaches

| Feature | POWERLINK | EtherCAT | PROFINET IRT | EtherNet/IP |
| --- | --- | --- | --- | --- |
| Access method | Managing node polls each CN in a fixed cycle (SCNM) | One frame passes through all slaves, processed on the fly | Time-slotted cycle with hardware-assisted switches | Standard switched Ethernet with UDP and TCP |
| Slave hardware | Standard Ethernet controller plus stack | Dedicated slave controller required | Dedicated ASIC for IRT | Standard Ethernet controller |
| Infrastructure | Hubs, or switches with care | No standard switches inside the segment | IRT-capable switches (usually inside devices) | Standard managed switches |
| Application layer | CANopen-based (CiA 301, CiA 402) | CANopen over EtherCAT and others | PROFINET IO | CIP |
| Open source stack | Yes (openPOWERLINK) | Several (for example SOEM, IgH master) | Limited | Several |
| Cross traffic between slaves | Yes, by multicast PRes | Via the master | Supported | Supported by multicast |

[Inference] The choice between these technologies usually depends on the vendor ecosystem and on the available devices as much as on raw performance. Confirm real cycle times and node limits with the vendors of the devices you plan to use.

### Common Pitfalls

- **Treating the MN as optional.** The cycle stops if the MN fails, so plan MN redundancy where availability matters.
- **Oversized payloads.** Mapping every available object inflates the frames and the cycle. Map only what is required.
- **Ignoring the minimum frame size.** A payload of 6 bytes costs the same wire time as one of 36 bytes. Group small signals into fewer, fuller frames.
- **Too many hubs or switches in series.** Added delay and jitter can break timing. Stay within the vendor's limits.
- **Unmanaged Ethernet traffic.** Plugging a standard device into the wire without a router can send frames outside the asynchronous phase and disturb the cycle.
- **Duplicate Node IDs.** Two nodes with the same ID corrupt the schedule. Check the address switches before commissioning.
- **Mismatched XDD and device revision.** A hardware or firmware revision can change PDO layout. Import the matching XDD file.
- **Cycle time chosen without a budget.** Calculate the isochronous, asynchronous, and idle phases before choosing the cycle.
- **Skipping the PRes timeout setting.** A timeout that is too short causes false CN loss, and one that is too long delays recovery.
- **Using a software-only slave for fast cycles.** Jitter on a general-purpose operating system can exceed what a short cycle tolerates.

### Verification Checkpoints

**Checkpoint 2.** Answer before moving on:

1. What does a CN need to wait for before it may transmit in the isochronous phase?
2. Why can any CN read the data produced by another CN, without the MN forwarding it?
3. A PReq carries 12 bytes of payload. How many bytes does it occupy on the wire, and how long does it take at 100 Mbit/s?
4. A network has 8 CNs, each with a PReq and PRes of 36 bytes or less, and a turnaround of 3 µs after each frame. What is the isochronous phase length?
5. Which NMT state is the first one in which the isochronous cycle is running, and what is happening to the CNs there?

*Answers:* (1) A PReq addressed to it by the MN. (2) The PRes is sent as a multicast, so every node on the wire hears it and can be configured to consume it. (3) The payload is padded to 36 bytes, so the frame is 84 bytes on the wire, and $84 \times 80\ ns = 6.72\ \mu s$. (4) The frame count is $1 + 8 + 8 = 17$, so wire time is $17 \times 6.72 = 114.24\ \mu s$ and turnaround is $17 \times 3 = 51\ \mu s$, giving $T_{iso} = 165.24\ \mu s$. (5) Pre-Operational 2, where the CNs are polled and configured through SDO transfers.

**Conclusion**

Ethernet POWERLINK makes standard Ethernet deterministic by giving one Managing Node control of the schedule. Each cycle consists of an SoC, an isochronous phase of PReq and PRes pairs, an asynchronous phase for service data and legacy Ethernet traffic, and an idle phase. Its CANopen heritage supplies the object dictionary, PDO mapping, SDO access, and NMT state machine, while XDD and XDC files provide the standard configuration workflow. Redundancy and openSAFETY extend it to higher-availability and safety-related systems. The costs are a single point of control that must be duplicated when availability matters, a cycle budget that must be calculated with care, and strict separation of non-real-time traffic. [Inference] Based on observed industry patterns, POWERLINK is used mainly in machine automation and motion control, and the suitability of any specific system should be confirmed by measurement on that system.

**Next Steps**

- CANopen object dictionary and the CiA 402 drive profile in depth
- Building a POWERLINK network with openPOWERLINK and openCONFIGURATOR
- Measuring cycle jitter and tuning the asynchronous phase
- PLCopen Motion Control mapped onto POWERLINK drives
- openSAFETY frame structure and safety function design
- Wireshark capture and analysis of POWERLINK traffic

**Related Topics**

- EtherCAT
- PROFINET RT and IRT
- EtherNet/IP and CIP
- Sercos III
- CANopen and CAN bus fundamentals
- Functional safety networking (openSAFETY, FSoE, CIP Safety, PROFIsafe)
- Industrial network redundancy and time synchronization (IEEE 1588)