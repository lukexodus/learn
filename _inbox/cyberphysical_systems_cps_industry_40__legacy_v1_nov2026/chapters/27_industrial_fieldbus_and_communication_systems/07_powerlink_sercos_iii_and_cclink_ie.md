## POWERLINK, SERCOS III, and CC-Link IE


### Overview and Context

POWERLINK, SERCOS III, and CC-Link IE are three Industrial Ethernet protocols for hard and firm real-time communication. They are used in motion control, robotics, CNC machines, packaging lines, and Industry 4.0 cell-level automation. All three run on Ethernet-class hardware (IEEE 802.3 physical layers), but each replaces or constrains standard Ethernet's non-deterministic medium access to guarantee bounded latency and low jitter.

**Refresher: Industrial Ethernet determinism.** Standard Ethernet uses CSMA/CD (Carrier Sense Multiple Access with Collision Detection) in shared media and store-and-forward switching in switched networks. Both give variable delay. Real-time Industrial Ethernet protocols control who transmits and when, using one of these mechanisms:

- Master-driven polling or time slots (POWERLINK).
- On-the-fly telegram processing in a ring or line (SERCOS III).
- Token passing or scheduled traffic with Time-Sensitive Networking (CC-Link IE).

**Key Points**

- **POWERLINK** is an open, software-implementable protocol with a managing node polling controlled nodes, using Slot Communication Network Management (SCNM). It is based on the CANopen object model and standardized in IEC 61158 Type 13.
- **SERCOS III** is a motion-centric protocol that uses a master-driven telegram cycle (MDT and AT) over a ring or line, with hardware slave controllers that process frames on the fly. It is standardized in IEC 61158 Type 19.
- **CC-Link IE** is a family of protocols from the CC-Link Partner Association (CLPA), with Mitsubishi Electric as the key originator. It comprises Control, Field, Field Basic, and TSN variants. Control and Field use token-passing, while TSN uses IEEE 802.1 TSN mechanisms.
- All three support deterministic cyclic process data plus a non-real-time channel for acyclic and standard IP traffic, and all have functional-safety extensions.
- Cycle times range from tens of microseconds (SERCOS III, CC-Link IE TSN) to a few hundred microseconds (POWERLINK) and up to milliseconds (CC-Link IE Field and Field Basic, depending on station count and link points).

### Real-Time Timing Fundamentals

Before comparing the protocols, a few quantities are needed.

**Frame wire time.** For an Ethernet frame of $L$ bytes (destination MAC through FCS), the time on the wire at line rate $R$ includes 8 bytes of preamble/SFD and 12 bytes of inter-frame gap:

$$T_{frame} = \frac{(L + 20)\cdot 8}{R}$$

At $R = 100\ \text{Mbit/s}$ this becomes $(L+20)\cdot 80\ \text{ns}$:

- Minimum frame ($L=64$): $84 \cdot 80\ \text{ns} = 6.72\ \mu s$.
- Maximum frame ($L=1518$): $1538 \cdot 80\ \text{ns} = 123.04\ \mu s$.

**Cycle bandwidth budget.** The data volume that fits in one cycle of length $T_{cycle}$ is bounded by

$$B_{cycle} = \frac{T_{cycle}\cdot R}{8}\ \text{bytes}$$

For $T_{cycle}=31.25\ \mu s$ at 100 Mbit/s, $B_{cycle} \approx 390$ bytes, including all framing overhead. This explains why very short cycles limit axis and I/O counts.

**Propagation.** Signal speed in copper is about $2\times10^8$ m/s, which is roughly 5 ns/m, so a 100 m segment adds about 500 ns.

**Jitter.** Cycle jitter is the deviation of the actual cycle start from its nominal time:

$$J_{cycle} = \max_k \left| t_k - (t_0 + k\,T_{cycle}) \right|$$

Motion control typically requires sub-microsecond synchronization jitter.

**Real-time utilization.**

$$U_{RT} = \frac{T_{RT}}{T_{cycle}}$$

where $T_{RT}$ is the time consumed by cyclic real-time traffic. The remainder is available for non-real-time traffic.

### POWERLINK

#### Origins and Standardization

- Developed by B&R (Bernecker + Rainer) in 2001 and managed by the Ethernet POWERLINK Standardization Group (EPSG), now associated with the B&R/ABB ecosystem.
- Standardized as IEC 61158 Type 13 (data link and application layer) and IEC 61784-2 CPF 13 (communication profile family).
- Its safety layer, openSAFETY, is standardized as IEC 61784-3-13.
- An open-source stack (openPOWERLINK, BSD-licensed) exists, so a node can be implemented in software on standard Ethernet controllers, or with FPGA/ASIC support for higher performance.

#### Architecture: Managing Node and Controlled Nodes

POWERLINK uses a strict master-slave model:

- **Managing Node (MN):** exactly one active node per network (plus optional redundant MNs). It runs the cycle schedule and polls nodes.
- **Controlled Nodes (CN):** respond only when addressed. Because no CN may transmit unsolicited during the isochronous phase, no collisions occur. This is **Slot Communication Network Management (SCNM)**.

**Key Points**

- Collision-free access is achieved by scheduling instead of by changing the Ethernet physical layer.
- Real-time domains traditionally use **hubs** (Class B repeaters) instead of switches. A hub adds only a fixed, small, deterministic delay of a few hundred nanoseconds, whereas a store-and-forward switch adds a frame-length-dependent delay.
- Standard Ethernet traffic from outside the real-time domain is isolated through a gateway or router, which keeps it from interfering with SCNM timing.

#### Cycle Structure

A POWERLINK cycle has three phases:

1. **Isochronous phase:** the MN sends a Start of Cycle (SoC) frame to all nodes. It then sends a Poll Request (PReq) to each CN in turn, and each addressed CN answers with a Poll Response (PRes).
2. **Asynchronous phase:** introduced by the Start of Asynchronous (SoA) frame. One node is granted the slot to send either an ASnd frame (POWERLINK-specific asynchronous data, e.g., SDO) or a standard UDP/IP frame.
3. **Idle phase:** the remaining time until the next SoC, which absorbs jitter and keeps the cycle period fixed.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 210" width="800" height="210" role="img" font-family="sans-serif">
<title>POWERLINK Cycle Timing (svg_diagram)</title>
<rect width="800" height="210" fill="#ffffff" />
<text x="400" y="22" text-anchor="middle" font-size="15" font-weight="bold">POWERLINK Cycle Timing (svg_diagram)</text>
<rect x="20" y="60" width="50" height="50" fill="#4e79a7" stroke="#222" />
<text x="45" y="90" text-anchor="middle" font-size="12" fill="#fff">SoC</text>
<rect x="74" y="60" width="40" height="50" fill="#f28e2b" stroke="#222" />
<text x="94" y="90" text-anchor="middle" font-size="11">PReq1</text>
<rect x="118" y="60" width="40" height="50" fill="#59a14f" stroke="#222" />
<text x="138" y="90" text-anchor="middle" font-size="11" fill="#fff">PRes1</text>
<rect x="162" y="60" width="40" height="50" fill="#f28e2b" stroke="#222" />
<text x="182" y="90" text-anchor="middle" font-size="11">PReq2</text>
<rect x="206" y="60" width="40" height="50" fill="#59a14f" stroke="#222" />
<text x="226" y="90" text-anchor="middle" font-size="11" fill="#fff">PRes2</text>
<text x="282" y="90" text-anchor="middle" font-size="18">. . .</text>
<rect x="318" y="60" width="40" height="50" fill="#f28e2b" stroke="#222" />
<text x="338" y="90" text-anchor="middle" font-size="11">PReqN</text>
<rect x="362" y="60" width="40" height="50" fill="#59a14f" stroke="#222" />
<text x="382" y="90" text-anchor="middle" font-size="11" fill="#fff">PResN</text>
<rect x="406" y="60" width="40" height="50" fill="#b07aa1" stroke="#222" />
<text x="426" y="90" text-anchor="middle" font-size="12" fill="#fff">SoA</text>
<rect x="450" y="60" width="140" height="50" fill="#edc948" stroke="#222" />
<text x="520" y="90" text-anchor="middle" font-size="12">ASnd / UDP-IP</text>
<rect x="594" y="60" width="186" height="50" fill="#d9d9d9" stroke="#222" />
<text x="687" y="90" text-anchor="middle" font-size="12">Idle period</text>
<line x1="74" y1="130" x2="402" y2="130" stroke="#222" />
<text x="238" y="148" text-anchor="middle" font-size="12">Isochronous phase</text>
<line x1="406" y1="130" x2="590" y2="130" stroke="#222" />
<text x="498" y="148" text-anchor="middle" font-size="12">Asynchronous phase</text>
<line x1="20" y1="170" x2="780" y2="170" stroke="#222" stroke-width="2" />
<text x="400" y="190" text-anchor="middle" font-size="12">One cycle: T_cycle (SoC to next SoC)</text>
</svg>

#### Frame Types

| Frame | Message type ID | Direction / addressing | Purpose |
| --- | --- | --- | --- |
| SoC | 0x01 | MN → all (multicast) | Cycle start, synchronization reference |
| PReq | 0x03 | MN → one CN (unicast) | Carries output data, triggers CN's reply |
| PRes | 0x04 | CN (or MN) → all (multicast) | Carries input data, readable by all nodes (enables cross-traffic) |
| SoA | 0x05 | MN → all (multicast) | Starts asynchronous phase and assigns the async slot |
| ASnd | 0x06 | Any node (as granted) | Asynchronous data, e.g., SDO, NMT commands, identification |

**Key Points**

- POWERLINK frames use EtherType `0x88AB`.
- Because PRes is multicast, every node can consume any other node's input data. This gives CN-to-CN communication without MN relaying (produce/consume behavior).
- The MN also sends its own PRes, so it behaves as a data producer as well.

#### Node ID Space

| Node ID | Meaning |
| --- | --- |
| 1–239 | Controlled Nodes |
| 240 | Managing Node |
| 253 | Diagnostic device |
| 254 | Dummy node |
| 255 | Broadcast |

#### Multiplexing and Cycle Timing

- **PRes multiplexing:** slow-changing devices are polled only every $n$-th cycle, assigned in multiplexed slots. This saves bandwidth for fast devices.
- **Cycle length:** commonly down to about 200 µs. Jitter is typically below 1 µs. [Inference: exact achievable values depend on node count, payload sizes, and hardware.]

The isochronous time budget is approximately:

$$T_{cycle} \ge T_{SoC} + \sum_{i=1}^{N}\left(T_{PReq,i} + T_{PRes,i} + T_{gap,i}\right) + T_{SoA} + T_{async} + T_{idle}$$

where $T_{gap,i}$ includes the CN response latency plus cable and hub propagation delays.

**Example (illustrative assumptions):** a network with $N=10$ CNs, each exchanging at most 46 bytes of payload, so PReq and PRes are minimum-size frames of 6.72 µs each. Assume 2 µs per CN for response latency and propagation (an assumed value):

- Isochronous phase: $10 \cdot (6.72 + 6.72 + 2) = 154.4\ \mu s$
- SoC and SoA: $2 \cdot 6.72 = 13.44\ \mu s$
- Asynchronous slot sized for a full 1518-byte frame: 123.04 µs
- Subtotal: about 290.9 µs, so a practical cycle time is 300–350 µs including idle margin.

**Conclusion:** shrinking the maximum asynchronous frame size is one of the most effective ways to shorten the cycle, since it can dominate the budget.

#### NMT State Machine

POWERLINK reuses the CANopen concept of Network Management (NMT) states to bring nodes from power-up to operation.

```mermaid
flowchart TD
    A["NMT_GS_OFF"] --> B["NMT_GS_INITIALISING"]
    B --> C["NMT_GS_RESET_APPLICATION"]
    C --> D["NMT_GS_RESET_COMMUNICATION"]
    D --> E["NMT_GS_RESET_CONFIGURATION"]
    E --> F["NMT_CS_NOT_ACTIVE"]
    F -->|"MN detected"| G["NMT_CS_PRE_OPERATIONAL_1"]
    F -->|"No MN, timeout"| H["NMT_CS_BASIC_ETHERNET"]
    G --> I["NMT_CS_PRE_OPERATIONAL_2"]
    I -->|"Configuration complete"| J["NMT_CS_READY_TO_OPERATE"]
    J -->|"MN enables"| K["NMT_CS_OPERATIONAL"]
    K -->|"Stop command"| L["NMT_CS_STOPPED"]
    L -->|"Start command"| K
```

**Key Points**

- In **PRE_OPERATIONAL_1**, only the SoA/ASnd mechanisms are active, so the MN can configure nodes (identification, SDO downloads).
- In **PRE_OPERATIONAL_2**, cyclic PReq/PRes frames start without valid process data while mapping is configured.
- In **OPERATIONAL**, process data are valid and exchanged.
- **BASIC_ETHERNET** lets a node behave as ordinary Ethernet when no MN is present.

#### Application Layer: Object Dictionary, PDO, and SDO

POWERLINK adopts the CANopen application model:

- **Object Dictionary (OD):** every device parameter is addressed by a 16-bit index and an 8-bit sub-index.
- **PDO (Process Data Object):** cyclic process data are mapped from OD entries into PReq/PRes payloads.
- **SDO (Service Data Object):** acyclic read/write access to OD entries, carried in ASnd frames or UDP/IP.
- **Device description:** XML files in XDD/XDC format (XML Device Description / Configuration), based on ISO 15745, describe the OD and capabilities of each device for engineering tools.

Commonly used OD entries (verify against the EPSG specification of the version in use):

| Index | Name | Purpose |
| --- | --- | --- |
| 0x1006 | NMT_CycleLen_U32 | Cycle length in µs |
| 0x1F81 | NMT_NodeAssignment_AU32 | MN's node assignment list |
| 0x1F8A | NMT_MNCycleTiming_REC | MN timing (e.g., SoC-to-PReq wait, async slot timeout) |
| 0x1F98 | NMT_CycleTiming_REC | Payload limits, async MTU, multiplexing, prescaler |
| 0x1F9B | NMT_MultiplCycleAssign_AU8 | Multiplexed-cycle slot assignment |
| 0x1400 / 0x1600 | RPDO comm / mapping | Receive PDO configuration |
| 0x1800 / 0x1A00 | TPDO comm / mapping | Transmit PDO configuration |

**PDO mapping entry format (64 bits):**

| Bits | Field |
| --- | --- |
| 0–15 | Index of mapped object |
| 16–23 | Sub-index |
| 24–31 | Reserved |
| 32–47 | Offset in the PDO payload (bits) |
| 48–63 | Length (bits) |

**Example:** mapping an 8-bit digital input object at index `0x6000`, sub-index `0x01`, at payload offset 0 yields the entry `0x0008_0000_0001_6000`.

#### Illustrative Stack Configuration

```c
/* Illustrative sketch only: API names and structures differ between
   openPOWERLINK versions and platforms. */
tOplkApiInitParam initParam;
memset(&initParam, 0, sizeof(initParam));

initParam.nodeId      = 240;      /* MN node ID */
initParam.cycleLen    = 400;      /* cycle length in microseconds */
initParam.asyncMtu    = 300;      /* shrink async slot to shorten cycle */
initParam.ipAddress   = 0xC0A86400 | 240;   /* 192.168.100.240 */
initParam.subnetMask  = 0xFFFFFF00;

oplk_init(&initParam);            /* initialize stack */
oplk_create();                    /* create modules */
oplk_execNmtCommand(kNmtEventSwReset); /* start NMT state machine */
```

#### Topology, Redundancy, and Safety

- **Topology:** line, tree, star, or ring (with media redundancy variants), implemented with hubs or with CNs that have built-in two-port hubs for daisy-chaining. Machine builders favor daisy-chain topologies because they reduce cabling.
- **Redundancy:** the specification supports MN redundancy (a standby MN monitors the active MN) and cable redundancy. [Unverified: availability of redundancy features depends on the stack and product.]
- **Safety:** openSAFETY runs as a black-channel protocol on top of POWERLINK, encapsulating safety data in the process data payload. It can also run on other fieldbuses.
- **Synchronization:** nodes synchronize on the SoC frame. An optional relative-time field in SoC gives a time base without requiring IEEE 1588.

### SERCOS III

#### Origins and Standardization

SERCOS stands for SErial Realtime COmmunication System. Its generations are:

- **SERCOS I (1980s):** fiber-optic ring, 2 and 4 Mbit/s, for digital drive interfaces.
- **SERCOS II:** up to 16 Mbit/s.
- **SERCOS III:** Ethernet-based at 100 Mbit/s, standardized as IEC 61158 Type 19 and IEC 61784-2 CPF 16.

The protocol is maintained by SERCOS International e.V. It is a de facto standard for high-end motion control such as printing machines, machine tools, and packaging.

#### Topology and Hardware

- Every slave has two Ethernet ports (P1 and P2) and a hardware **Sercos slave controller** with an integrated two-port switch. This gives deterministic forwarding delays in the tens-of-nanoseconds to sub-microsecond range per hop. [Inference: exact delay is hardware-dependent.]
- **Ring topology:** the master sends telegrams out of both ports. A **primary channel** travels one direction and a **secondary channel** the other. Every slave receives the same information from both directions, so a single cable break does not interrupt communication, and the ring behaves as two lines.
- **Line topology:** the master uses one port, and the last slave loops telegrams back automatically when it detects no link on its second port.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 270" width="800" height="270" role="img" font-family="sans-serif">
<title>SERCOS III Ring Topology (svg_diagram)</title>
<rect width="800" height="270" fill="#ffffff" />
<text x="400" y="22" text-anchor="middle" font-size="15" font-weight="bold">SERCOS III Ring Topology (svg_diagram)</text>
<rect x="330" y="40" width="140" height="50" fill="#4e79a7" stroke="#222" />
<text x="400" y="70" text-anchor="middle" font-size="13" fill="#fff">Master</text>
<text x="345" y="105" font-size="11">P1</text>
<text x="445" y="105" font-size="11">P2</text>
<rect x="100" y="180" width="140" height="50" fill="#59a14f" stroke="#222" />
<text x="170" y="210" text-anchor="middle" font-size="13" fill="#fff">Slave 1</text>
<rect x="330" y="180" width="140" height="50" fill="#59a14f" stroke="#222" />
<text x="400" y="210" text-anchor="middle" font-size="13" fill="#fff">Slave 2</text>
<rect x="560" y="180" width="140" height="50" fill="#59a14f" stroke="#222" />
<text x="630" y="210" text-anchor="middle" font-size="13" fill="#fff">Slave 3</text>
<path d="M350,90 V130 H170 V180" fill="none" stroke="#222" stroke-width="2" marker-end="url(#arr)" />
<path d="M450,90 V130 H630 V180" fill="none" stroke="#e15759" stroke-width="2" marker-end="url(#arr)" />
<line x1="240" y1="205" x2="330" y2="205" stroke="#222" stroke-width="2" marker-start="url(#arr)" marker-end="url(#arr)" />
<line x1="470" y1="205" x2="560" y2="205" stroke="#222" stroke-width="2" marker-start="url(#arr)" marker-end="url(#arr)" />
<text x="200" y="125" font-size="11">Primary channel</text>
<text x="500" y="125" font-size="11" fill="#e15759">Secondary channel</text>
<text x="400" y="255" text-anchor="middle" font-size="12">Identical telegrams circulate in both directions; a single break leaves two working lines</text>
</svg>

#### Cycle and Telegram Structure

Each communication cycle contains:

1. **MDT telegrams (Master Data Telegrams, MDT0–MDT3):** the master sends command values, control words, and service-channel data to the slaves. Each slave extracts its data on the fly.
2. **AT telegrams (Acknowledge Telegrams, AT0–AT3):** the master sends the AT with pre-allocated empty payload. Each slave writes its feedback, status, and service-channel data into its reserved position on the fly.
3. **UC channel (Unified Communication Channel):** the remaining time carries standard Ethernet traffic such as TCP/IP, so engineering tools and web servers coexist with real-time traffic.

**Key Points**

- The **Master Synchronization Telegram (MST)** marks the cycle start. Slaves derive their local timing from it, giving synchronization jitter below 1 µs. [Inference: exact figure depends on hardware and cable topology.]
- SERCOS III frames use EtherType `0x88CD`.
- Because slaves process frames on the fly in hardware, no frame is stored and forwarded in full. This is why very short cycles are possible.
- Slave-to-slave data exchange is possible through **cross communication (CC)** without master involvement, and controller-to-controller (C2C) communication links multiple masters.

**Cycle times:** 31.25 µs, 62.5 µs, 125 µs, 250 µs, and then multiples of 250 µs up to 65 ms. The maximum slave count per ring is up to 511. [Unverified: exact limits per implementation.]

#### Data Capacity Example

At the shortest cycle of 31.25 µs and 100 Mbit/s, $B_{cycle} \approx 390$ bytes covers MDT, AT, and gaps. If each axis needs 12 bytes in MDT and 12 bytes in AT, framing and overhead leave room for only a small number of axes, so engineers typically choose 125 µs or 250 µs when many axes are present. [Inference: practical axis counts depend on the telegram layout configured in the engineering tool.]

#### Communication Phases

SERCOS III uses a phase-based startup (CP stands for Communication Phase):

```mermaid
flowchart LR
    N["NRT mode (standard Ethernet only)"] --> P0["CP0: Link detection, MST only"]
    P0 --> P1["CP1: Topology and address detection"]
    P1 --> P2["CP2: Non-real-time parameterization"]
    P2 --> P3["CP3: Real-time parameterization and verification"]
    P3 --> P4["CP4: Operation (cyclic real-time data valid)"]
```

**Key Points**

- **NRT mode:** the network behaves as standard Ethernet, which is useful for commissioning.
- **CP0:** the master sends only MST frames to detect links.
- **CP1:** topology is detected and addresses are assigned.
- **CP2:** non-real-time parameters are exchanged through the service channel.
- **CP3:** real-time connections are configured and verified.
- **CP4:** cyclic operation, with hot-plug capability for adding slaves while the system runs.

#### Parameters, Profiles, and Safety

- **IDN (Identification Number):** all parameters and diagnostic values are accessed as IDNs. Standardized IDNs use the `S-0-xxxx` namespace and manufacturer-specific IDNs use `P-0-xxxx`. For example, `S-0-1002` carries the communication cycle time (tScyc) and `S-0-1003` the allowed MST losses. [Unverified: confirm IDN numbers against the current Sercos parameter specification.]
- **Service Channel (SVC):** a small field in each MDT and AT supports acyclic IDN access without a separate protocol.
- **Connections:** real-time data are configured as producer-consumer connections, which enables both master-slave and cross communication.
- **Profiles:** function-specific profiles (FSP) cover drives, I/O, and encoders. The drive profile is aligned with IEC 61800-7-204.
- **Safety:** CIP Safety on Sercos is available, and CIP Sercos allows CIP-based devices to run over SERCOS III. Both are collaborations with ODVA.

### CC-Link IE

#### Origins, Family, and Standardization

CC-Link IE is promoted by the **CC-Link Partner Association (CLPA)**, founded in 2000 and driven by Mitsubishi Electric. It builds on the earlier serial CC-Link fieldbus and extends it to Ethernet-based media. The CC-Link family belongs to CPF 8 in IEC 61784, with CC-Link IE documented under IEC 61158 Type 23. [Unverified: the exact Type and edition assignment per variant.]

```mermaid
flowchart TD
    A["CC-Link IE family"] --> B["CC-Link IE Control"]
    A --> C["CC-Link IE Field"]
    A --> D["CC-Link IE Field Basic"]
    A --> E["CC-Link IE TSN"]
    B --> B1["1 Gbit/s optical ring, controller-to-controller, token passing"]
    C --> C1["1 Gbit/s twisted pair, device-level, token passing"]
    D --> D1["100 Mbit/s standard Ethernet, master-slave, UDP/IP cyclic"]
    E --> E1["1 Gbit/s, IEEE 802.1 TSN, time-synchronized scheduling"]
```

#### Variants

| Variant | Speed | Medium | Topology | Access method | Typical use |
| --- | --- | --- | --- | --- | --- |
| IE Control | 1 Gbit/s | Optical fiber | Dual-loop ring | Token passing | Backbone between controllers, shared memory |
| IE Field | 1 Gbit/s | Cat5e twisted pair | Line, star, ring, mixed | Token passing | Device-level I/O and motion |
| IE Field Basic | 100 Mbit/s | Standard Ethernet | Star/line with standard switches | Master polls slaves, UDP/IP cyclic | Cost-sensitive devices, standard Ethernet hardware |
| IE TSN | 1 Gbit/s (100 Mbit/s for some devices) | Twisted pair | Line, star, ring | Scheduled TSN traffic | Motion control plus IT/OT convergence |

#### Cyclic Data Model

CC-Link IE uses a **link device** model, where cyclic data are mapped into shared register areas:

- **RX / RY:** bit-level remote input and output.
- **RWr / RWw:** word-level remote register read and write.
- **LB / LW:** link relay (bit) and link register (word) areas shared across controller stations.

Each station owns a fixed, configured region of these areas. Cyclic refresh then keeps every station's local copy of the network-shared data coherent, similar to a distributed shared memory.

**Key Points**

- **Token passing (Control and Field):** a token circulates among stations. A station transmits its cyclic data when it holds the token, and transient (acyclic) data are sent in the time left over. The link scan time grows with station count and the number of link points. [Inference: approximately $T_{LS} \approx \sum_{i=1}^{N}\left(T_{frame,i} + T_{token}\right)$, ignoring transient transmission; the exact sequence is defined in the CLPA specification.]
- **Station types:** control (master) station, normal (local) stations, remote I/O stations, remote device stations, and intelligent device stations.
- **Scale:** up to 120 stations per network and up to 239 networks can be linked. [Unverified: limits vary by variant and product.]
- **Cabling (Field):** Cat5e or better Ethernet cable with up to 100 m between stations.

#### SLMP: Seamless Message Protocol

SLMP is the transient messaging protocol used across CC-Link IE and ordinary Ethernet. It allows a PC, SCADA system, or MES client to read and write controller devices, and it works across network boundaries. SLMP frames come in 3E (binary) and 4E (binary with serial number) formats.

**Example: SLMP 3E binary request to read 10 words from D100**

| Field | Bytes (hex) | Meaning |
| --- | --- | --- |
| Subheader | `50 00` | Request |
| Network number | `00` | Local network |
| PC number | `FF` | Own station |
| Destination module I/O number | `FF 03` | `0x03FF`, own station CPU |
| Destination station number | `00` | Own station |
| Request data length | `0C 00` | 12 bytes follow |
| Monitoring timer | `10 00` | 4 s (250 ms units) |
| Command | `01 04` | `0x0401`, batch read |
| Subcommand | `00 00` | Word units |
| Head device number | `64 00 00` | Device 100 |
| Device code | `A8` | D register |
| Number of points | `0A 00` | 10 points |

```python
import socket

# Frame from the table above; fields are little-endian
request = bytes.fromhex(
    "50 00 00 FF FF 03 00 0C 00 10 00 01 04 00 00 64 00 00 A8 0A 00"
)

HOST, PORT = "192.168.0.10", 5007   # PORT is configured on the target device
with socket.socket(socket.AF_INET, socket.SOCK_DGRAM) as s:
    s.settimeout(2.0)
    s.sendto(request, (HOST, PORT))
    response, _ = s.recvfrom(1024)

# Response: subheader D0 00, then routing fields, end code (0x0000 = OK), then data
end_code = int.from_bytes(response[9:11], "little")
words = [int.from_bytes(response[11 + 2*i : 13 + 2*i], "little") for i in range(10)]
print(hex(end_code), words)
```

**Output** (illustrative): `0x0 [0, 0, 0, 0, 0, 0, 0, 0, 0, 0]` for an end code of success and ten zeroed registers. Real values depend on the controller. [Unverified: response offsets assume the standard 3E binary response layout; confirm against the SLMP reference manual of the target device.]

#### CC-Link IE TSN

CC-Link IE TSN (specification published in 2018) brings the CC-Link IE application layer onto standard IEEE 802.1 TSN mechanisms:

- **Time synchronization:** based on IEEE 802.1AS (generalized Precision Time Protocol, gPTP), which gives all devices a common time base.
- **Scheduled traffic:** IEEE 802.1Qbv time-aware shaping opens and closes egress gates by schedule. Cyclic real-time frames are guaranteed their time window, and other traffic uses the remaining windows.
- **Coexistence:** real-time cyclic traffic and non-real-time traffic share one network, which supports IT/OT convergence.
- **Motion:** a dedicated motion profile supports synchronous multi-axis control. Cycle times as short as 31.25 µs have been cited for motion applications. [Unverified: confirm against the current CLPA specification and the device class.]

The central idea of the time-aware shaper can be written as a gate schedule that repeats every cycle:

$$G_p(t) = \begin{cases} \text{open} & t \bmod T_{cycle} \in W_p \\ \text{closed} & \text{otherwise} \end{cases}$$

where $W_p$ is the set of time windows allocated to traffic class $p$.

#### Safety

CC-Link IE Safety provides a safety communication layer (aligned with the IEC 61784-3 series) that runs over CC-Link IE using the black-channel principle. [Unverified: profile-specific IEC part numbers.]

### Comparison

| Aspect | POWERLINK | SERCOS III | CC-Link IE (Field / TSN) |
| --- | --- | --- | --- |
| Organization | EPSG | SERCOS International | CLPA |
| IEC standard | 61158 Type 13, CPF 13 | 61158 Type 19, CPF 16 | CPF 8 family (Type 23) |
| Speed | 100 Mbit/s (a Gigabit variant exists) | 100 Mbit/s | 1 Gbit/s (Field, TSN); 100 Mbit/s (Field Basic) |
| Access method | Master polling (SCNM) | Master-driven MDT/AT cycle | Token passing (Field); TSN scheduling (TSN) |
| Topology | Line, tree, star, ring (hubs) | Ring or line, two-port slaves | Line, star, ring, mixed |
| Typical cycle time | From about 200 µs | 31.25 µs to 65 ms | Depends on link points (Field); down to tens of µs (TSN) |
| Sync jitter | Below 1 µs [Inference] | Below 1 µs [Inference] | Sub-microsecond with 802.1AS [Unverified] |
| Slave hardware | Software or FPGA/ASIC | Dedicated slave controller required | Dedicated or TSN-capable controller |
| Application model | CANopen-based OD, PDO, SDO | IDNs, connections, service channel | Link devices (RX/RY/RWr/RWw/LB/LW), SLMP |
| Cross communication | Via multicast PRes | Via CC connections | Via shared link devices |
| Safety | openSAFETY | CIP Safety on Sercos | CC-Link IE Safety |
| Open source | openPOWERLINK | Limited (open specification, commercial IP) | Specification open to CLPA members |

### Selection Guidance

**Key Points**

- **POWERLINK** fits when open-source availability, software-only master implementations, or CANopen continuity matter, and when cycle times of a few hundred microseconds suffice.
- **SERCOS III** fits high-axis-count, high-precision motion with very short cycles and ring redundancy.
- **CC-Link IE Field** fits large installations with many I/O points, especially in Mitsubishi-centric plants. **CC-Link IE TSN** fits sites that want one converged network for motion, I/O, and IT traffic.
- Ecosystem and vendor support (drives, PLCs, I/O) often decide the choice more than raw protocol performance.

### Commissioning and Diagnostics

- **Cable and port checks:** verify link speed and duplex on every port. A single mis-negotiated 10 Mbit/s link can break the timing of an entire POWERLINK or SERCOS III segment.
- **Wireshark:** has dissectors for POWERLINK (EPL) and SERCOS III. Capturing at a mirrored port or an inline tap lets you inspect cycle timing, missed frames, and phase transitions without disturbing the network.
- **Cycle-time budget:** recompute the budget with the frame-time formula whenever nodes or process-data lengths change.
- **Time synchronization (TSN):** verify gPTP grandmaster selection and path delay before checking schedules.
- **Isolation:** keep non-real-time IT traffic in the designated asynchronous, UC, or transient channel, and do not attach office switches directly into the real-time domain.

### Security Considerations

- These protocols were designed for real-time determinism, not confidentiality. [Inference: none of the base specifications mandates authentication or encryption of cyclic frames.]
- Defense relies on network segmentation, controlled gateways (such as the router between a POWERLINK segment and the plant network), physical access control, and monitoring.
- Gateways to IT networks (UDP/IP, SLMP, TCP/IP in the UC channel) are the main attack surface. Firewall them, restrict SLMP access to authorized hosts, and follow IEC 62443 zone and conduit principles.

**Conclusion:** POWERLINK, SERCOS III, and CC-Link IE take three different routes to the same goal. They offer deterministic cyclic data exchange with a coexisting non-real-time channel. POWERLINK relies on collision-free polling over standard hardware. SERCOS III relies on hardware on-the-fly telegram processing in a ring. CC-Link IE relies on token passing, and in its TSN generation on IEEE 802.1 scheduling. Understanding the cycle budget, the frame mechanics, and the application object model of each lets engineers size networks, predict jitter, and choose the right protocol for a given CPS or Industry 4.0 use case.

**Related Topics**

- PROFINET IRT and EtherCAT (alternative real-time Industrial Ethernet mechanisms)
- Time-Sensitive Networking (IEEE 802.1AS, 802.1Qbv, 802.1CB) and OPC UA over TSN
- CANopen and CiA 402 drive profile
- Precision Time Protocol (IEEE 1588) and clock synchronization in distributed control
- Functional safety over fieldbus (openSAFETY, CIP Safety, PROFIsafe, black-channel principle)
- Industrial network security (IEC 62443, zones and conduits)
- Real-time performance measurement: jitter analysis, packet capture, and network diagnostics