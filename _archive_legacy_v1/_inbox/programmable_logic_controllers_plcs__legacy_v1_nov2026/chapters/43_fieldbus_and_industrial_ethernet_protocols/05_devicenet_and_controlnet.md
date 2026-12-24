## DeviceNet and ControlNet


### Learning Path and Prerequisites

DeviceNet and ControlNet are two networks that carry the same application-layer protocol (the Common Industrial Protocol) over very different lower layers. To understand why they differ, four foundational ideas are needed first.

**Prerequisite 1: Fieldbus.** A fieldbus is a digital multi-drop network that replaces one-wire-per-signal hardwiring. Instead of running 40 separate wire pairs from a panel to 40 sensors, one cable passes all 40 devices and carries all their data.

**Prerequisite 2: Communication models.**

- **Master/slave (polling):** one device (the master or scanner) asks each device in turn for data. This is like a teacher calling on students one at a time.
- **Producer/consumer:** a device *produces* data labeled with a connection identifier rather than a destination address, and any number of devices can *consume* it. This is like a radio station broadcasting to anyone tuned in, as opposed to a phone call.
- **Implicit (I/O) messaging:** small, time-critical, cyclic data whose meaning is fixed when the connection is set up, such as a conveyor's sensor bits.
- **Explicit messaging:** request/response messages that carry their own meaning (class, instance, attribute), used for configuration and diagnostics. This is like asking "what is your serial number?"

**Prerequisite 3: Medium access control (MAC).** A shared cable needs a rule for who may transmit when. Two rule families matter here:

- **Contention with arbitration:** devices may start transmitting, and a priority rule resolves collisions. This is like a meeting where the most urgent speaker wins. DeviceNet uses this via CAN.
- **Time-division scheduling:** time is divided into slots and each device transmits in its assigned slot. This is like a meeting with a strict speaking schedule. ControlNet uses this via CTDMA.

**Prerequisite 4: Object model.** Devices are described as *classes* (a template, such as "Motor"), *instances* (motor #1), and *attributes* (its speed or serial number). A *service* (such as "Get Attribute Single") is an operation performed on those objects.

We need these four ideas first because DeviceNet's behavior follows from prerequisite 3 (arbitration) and ControlNet's follows from prerequisite 3 (scheduling), while both share prerequisites 2 and 4.

**Checkpoint 1.** Answer before moving on:

1. What is the difference between implicit and explicit messaging?
2. Which MAC approach gives *guaranteed, repeatable* timing, arbitration or scheduling?
3. What does a producer/consumer device put in its message instead of a destination address?

*Answers:* (1) Implicit messages carry cyclic I/O data whose meaning is fixed at connection setup, while explicit messages carry their own address and service and are used for configuration and diagnostics. (2) Scheduling. (3) A connection identifier.

### The Common Industrial Protocol Family

**Refresher:** the Common Industrial Protocol (CIP) is a vendor-neutral, object-oriented application-layer protocol maintained by ODVA. It defines the object model, services, device profiles, and connection management, and it is carried over several different network types. Because the application layer is identical, a device profile (for example an AC drive) behaves the same whether it sits on DeviceNet, ControlNet, or EtherNet/IP.

| CIP Adaptation | Lower-Layer Technology | Access Method | Typical Speed |
| --- | --- | --- | --- |
| DeviceNet | CAN (ISO 11898) | Bitwise arbitration | 125 / 250 / 500 kbps |
| ControlNet | Proprietary coax/fiber physical layer | CTDMA (time-scheduled) | 5 Mbps |
| EtherNet/IP | IEEE 802.3 Ethernet + TCP/UDP/IP | Switched Ethernet | 10 / 100 / 1000 Mbps |
| CompoNet | Flat-cable sensor-level network | Time-slot based | up to 4 Mbps |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 340" width="720" height="340" role="img">
<title>CIP Network Adaptations (svg_diagram)</title>
<rect width="720" height="340" fill="#ffffff" />
<text x="360" y="22" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#111111">CIP Network Adaptations (svg_diagram)</text>
<rect x="20" y="40" width="680" height="60" fill="#dbe9f9" stroke="#334455" />
<text x="360" y="64" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Common Industrial Protocol (CIP)</text>
<text x="360" y="84" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Object model, services, device profiles, EDS, connection management</text>
<rect x="20" y="115" width="215" height="55" fill="#e9f5e1" stroke="#334455" />
<text x="127" y="138" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">DeviceNet adaptation</text>
<text x="127" y="156" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">MAC-ID based connection set</text>
<rect x="252" y="115" width="215" height="55" fill="#e9f5e1" stroke="#334455" />
<text x="360" y="138" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">ControlNet adaptation</text>
<text x="360" y="156" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Lpackets, scheduled connections</text>
<rect x="485" y="115" width="215" height="55" fill="#e9f5e1" stroke="#334455" />
<text x="592" y="138" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">EtherNet/IP adaptation</text>
<text x="592" y="156" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Encapsulation over TCP/UDP</text>
<rect x="20" y="185" width="215" height="55" fill="#fdf0d5" stroke="#334455" />
<text x="127" y="208" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Data link: CAN</text>
<text x="127" y="226" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">11-bit ID, arbitration</text>
<rect x="252" y="185" width="215" height="55" fill="#fdf0d5" stroke="#334455" />
<text x="360" y="208" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Data link: CTDMA</text>
<text x="360" y="226" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Network Update Time cycle</text>
<rect x="485" y="185" width="215" height="55" fill="#fdf0d5" stroke="#334455" />
<text x="592" y="208" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Data link: Ethernet</text>
<text x="592" y="226" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">IEEE 802.3, IP</text>
<rect x="20" y="255" width="215" height="55" fill="#f3e3f3" stroke="#334455" />
<text x="127" y="278" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Physical</text>
<text x="127" y="296" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">5-wire cable, 24 VDC on bus</text>
<rect x="252" y="255" width="215" height="55" fill="#f3e3f3" stroke="#334455" />
<text x="360" y="278" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Physical</text>
<text x="360" y="296" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">RG-6 coax or fiber, 5 Mbps</text>
<rect x="485" y="255" width="215" height="55" fill="#f3e3f3" stroke="#334455" />
<text x="592" y="278" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Physical</text>
<text x="592" y="296" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Twisted pair or fiber</text>
</svg>

**Key Points**

- The three networks share the application layer and differ below it.
- ControlNet is standardized in IEC 61158 (Type 2) and IEC 61784-1 (CPF 2). DeviceNet is standardized in IEC 62026-3 and EN 50325-2, and also belongs to CPF 2 in IEC 61784-1.
- The standard numbers are cited from general knowledge of the standards families. Confirm the exact edition and clause numbers against the current documents before citing them in a deliverable.

### CIP Essentials Used by Both Networks

#### Object Addressing

Every piece of data or behavior in a CIP device is reached by a path of **Class ID → Instance ID → Attribute ID**, plus a **service code** describing the action.

| Class Code (hex) | Object | Purpose |
| --- | --- | --- |
| 0x01 | Identity | Vendor ID, device type, product code, revision, serial number |
| 0x02 | Message Router | Routes explicit messages to the right object |
| 0x03 | DeviceNet | MAC ID, baud rate, connection-set allocation (DeviceNet only) |
| 0x04 | Assembly | Groups attributes into one block of I/O data |
| 0x05 | Connection | Holds the state of one connection |
| 0x06 | Connection Manager | Opens and closes connections (Forward_Open) |
| 0x0F | Parameter | Self-describing configuration parameters |
| 0x2B | Acknowledge Handler | Manages acknowledgments for COS/cyclic data (DeviceNet) |
| 0xF0 / 0xF1 / 0xF2 | ControlNet / Keeper / Scheduling | ControlNet link parameters and schedule (ControlNet only) |

| Service Code (hex) | Name |
| --- | --- |
| 0x01 | Get_Attributes_All |
| 0x05 | Reset |
| 0x0E | Get_Attribute_Single |
| 0x10 | Set_Attribute_Single |
| 0x52 | Unconnected_Send |
| 0x54 | Forward_Open |
| 0x4E | Forward_Close |

#### Assembly Objects and EDS Files

An **Assembly object** packs many attributes (for example, eight discrete input bits plus a 16-bit analog value) into one contiguous byte array. I/O connections move assemblies, not individual attributes. An **Electronic Data Sheet (EDS)** is a text file supplied by the device vendor that describes the device's identity, assemblies, parameters, and supported connection types, so a configuration tool can set up a device without hand-coding its data layout.

### DeviceNet

#### Origins and Role

DeviceNet is a CIP-over-CAN network designed for the *device level*: connecting sensors, push-button stations, valve manifolds, drives, and small I/O blocks to a PLC. Allen-Bradley (Rockwell) developed it in the mid-1990s, and ODVA now maintains it. Its defining feature is a single cable that carries both 24 VDC power and CAN data, so simple devices can be powered and networked through one connector.

#### Physical Layer

DeviceNet uses a **trunk-drop topology**: a main trunk cable runs the length of the installation, and devices attach either directly or through short drop cables.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 300" width="720" height="300" role="img">
<title>DeviceNet Trunk-Drop Topology (svg_diagram)</title>
<rect width="720" height="300" fill="#ffffff" />
<text x="360" y="22" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#111111">DeviceNet Trunk-Drop Topology (svg_diagram)</text>
<line x1="70" y1="130" x2="650" y2="130" stroke="#222222" stroke-width="4" />
<rect x="30" y="118" width="40" height="24" fill="#f8d7d7" stroke="#334455" />
<text x="50" y="134" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#111111">121 ohm</text>
<rect x="650" y="118" width="40" height="24" fill="#f8d7d7" stroke="#334455" />
<text x="670" y="134" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#111111">121 ohm</text>
<rect x="110" y="50" width="120" height="40" fill="#fdf0d5" stroke="#334455" />
<text x="170" y="68" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">24 VDC supply</text>
<text x="170" y="82" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#111111">(power tap)</text>
<line x1="170" y1="90" x2="170" y2="130" stroke="#222222" stroke-width="2" />
<rect x="290" y="50" width="120" height="40" fill="#dbe9f9" stroke="#334455" />
<text x="350" y="68" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">PLC scanner</text>
<text x="350" y="82" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#111111">(MAC ID 0)</text>
<line x1="350" y1="90" x2="350" y2="130" stroke="#222222" stroke-width="2" />
<line x1="140" y1="130" x2="140" y2="200" stroke="#222222" stroke-width="2" />
<rect x="95" y="200" width="90" height="40" fill="#e9f5e1" stroke="#334455" />
<text x="140" y="224" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Drive (MAC 2)</text>
<line x1="260" y1="130" x2="260" y2="200" stroke="#222222" stroke-width="2" />
<rect x="215" y="200" width="90" height="40" fill="#e9f5e1" stroke="#334455" />
<text x="260" y="224" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">I/O (MAC 5)</text>
<line x1="470" y1="130" x2="470" y2="200" stroke="#222222" stroke-width="2" />
<rect x="425" y="200" width="90" height="40" fill="#e9f5e1" stroke="#334455" />
<text x="470" y="224" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Valves (MAC 9)</text>
<line x1="580" y1="130" x2="580" y2="200" stroke="#222222" stroke-width="2" />
<rect x="535" y="200" width="90" height="40" fill="#e9f5e1" stroke="#334455" />
<text x="580" y="224" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Sensor (MAC 12)</text>
<text x="200" y="175" font-family="sans-serif" font-size="10" fill="#111111">drop, 6 m max</text>
<text x="360" y="270" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Trunk carries CAN_H, CAN_L, V+, V-, shield. Terminators sit only at the two trunk ends.</text>
</svg>

**Conductors (5-wire cable):**

| Wire | Color | Function |
| --- | --- | --- |
| V+ | Red | +24 VDC power |
| CAN_H | White | CAN data high |
| Drain/shield | Bare | Shield |
| CAN_L | Blue | CAN data low |
| V- | Black | Power return |

**Key limits** (figures follow the ODVA specification as commonly published; confirm against the current specification and cable vendor data):

| Parameter | 125 kbps | 250 kbps | 500 kbps |
| --- | --- | --- | --- |
| Trunk length, thick (round) cable | 500 m | 250 m | 100 m |
| Trunk length, thin (round) cable | 100 m | 100 m | 100 m |
| Trunk length, flat cable | 420 m | 200 m | 75 m |
| Max single drop | 6 m | 6 m | 6 m |
| Cumulative drop length | 156 m | 78 m | 39 m |

- **Maximum nodes:** 64 (MAC IDs 0 to 63), including the scanner.
- **Bus power:** 24 VDC nominal, with devices typically specified to operate between 11 and 25 V. Typical current ratings are about 8 A for thick cable and 3 A for thin cable.
- **Termination:** a 121 Ω resistor (1%, 1/4 W) between CAN_H and CAN_L at *each end* of the trunk only.
- **Connectors:** open-style (screw terminal), mini-style (7/8 in), and micro-style (M12).

**Termination check.** With bus power off, two 121 Ω terminators in parallel should measure approximately:

$$R_{bus} = \frac{121 \times 121}{121 + 121} = 60.5\ \Omega$$

between CAN_H and CAN_L. A reading near 121 Ω suggests one terminator is missing. A reading near 40 Ω suggests an extra terminator was added.

#### Data Link: CAN Basics

**Refresher:** a CAN frame carries an identifier, up to 8 data bytes, and a CRC. DeviceNet uses the 11-bit identifier format (CAN 2.0A). When two nodes begin transmitting simultaneously, the node sending the *lower numeric identifier* wins arbitration without destroying the frame (non-destructive bitwise arbitration), and the loser retries automatically. In other words, a lower identifier means higher priority.

DeviceNet divides the 11-bit identifier space into four **message groups**:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 290" width="720" height="290" role="img">
<title>DeviceNet CAN Identifier Groups (svg_diagram)</title>
<rect width="720" height="290" fill="#ffffff" />
<text x="360" y="22" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#111111">DeviceNet CAN Identifier Groups, bits 10 down to 0 (svg_diagram)</text>
<text x="20" y="62" font-family="sans-serif" font-size="12" fill="#111111">Group 1</text>
<rect x="100" y="45" width="50" height="30" fill="#f8d7d7" stroke="#334455" />
<text x="125" y="65" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">0</text>
<rect x="150" y="45" width="200" height="30" fill="#dbe9f9" stroke="#334455" />
<text x="250" y="65" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Message ID (4 bits)</text>
<rect x="350" y="45" width="300" height="30" fill="#e9f5e1" stroke="#334455" />
<text x="500" y="65" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Source MAC ID (6 bits)</text>
<text x="20" y="127" font-family="sans-serif" font-size="12" fill="#111111">Group 2</text>
<rect x="100" y="110" width="100" height="30" fill="#f8d7d7" stroke="#334455" />
<text x="150" y="130" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">1 0</text>
<rect x="200" y="110" width="300" height="30" fill="#e9f5e1" stroke="#334455" />
<text x="350" y="130" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">MAC ID (6 bits)</text>
<rect x="500" y="110" width="150" height="30" fill="#dbe9f9" stroke="#334455" />
<text x="575" y="130" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Message ID (3 bits)</text>
<text x="20" y="192" font-family="sans-serif" font-size="12" fill="#111111">Group 3</text>
<rect x="100" y="175" width="100" height="30" fill="#f8d7d7" stroke="#334455" />
<text x="150" y="195" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">1 1</text>
<rect x="200" y="175" width="150" height="30" fill="#dbe9f9" stroke="#334455" />
<text x="275" y="195" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Message ID (3 bits)</text>
<rect x="350" y="175" width="300" height="30" fill="#e9f5e1" stroke="#334455" />
<text x="500" y="195" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Source MAC ID (6 bits)</text>
<text x="20" y="257" font-family="sans-serif" font-size="12" fill="#111111">Group 4</text>
<text x="100" y="257" font-family="sans-serif" font-size="11" fill="#111111">Top of the range: offline connection set and invalid identifiers</text>
</svg>

The group structure has an important consequence for priority:

- **Group 1** has the highest priority because its leading bit is 0 and its message ID comes before the MAC ID. It carries slave I/O responses.
- **Group 2** comes next. Its MAC ID comes *before* the message ID, so lower MAC IDs win within the group. It carries master I/O commands and the predefined explicit request/response messages.
- **Group 3** has lower priority and carries other explicit and unconnected messaging.
- **Group 4** is reserved for the offline connection set and invalid identifiers.

#### Predefined Master/Slave Connection Set

DeviceNet defines a ready-made set of connections between a master (scanner) and each slave, so a simple slave needs very little protocol logic. The identifiers below follow the identifier layout above. Verify them against the current ODVA specification before using them as bus-analyzer filters.

| Group | Message Type | CAN Identifier (hex) | Example for Slave MAC 5 |
| --- | --- | --- | --- |
| 1 | Slave COS/Cyclic message | 0x340 + MAC | 0x345 |
| 1 | Slave Bit-Strobe response | 0x380 + MAC | 0x385 |
| 1 | Slave Poll response (or COS/Cyclic ack) | 0x3C0 + MAC | 0x3C5 |
| 2 | Master Bit-Strobe command | 0x400 + (master MAC × 8) + 0 | 0x400 (master MAC 0) |
| 2 | Master Explicit request | 0x400 + (slave MAC × 8) + 4 | 0x42C |
| 2 | Master Poll command | 0x400 + (slave MAC × 8) + 5 | 0x42D |
| 2 | Slave Explicit response | 0x400 + (slave MAC × 8) + 3 | 0x42B |
| 2 | Duplicate MAC ID check | 0x400 + (MAC × 8) + 7 | 0x42F |

**I/O messaging types:**

| Type | How It Works | Best For |
| --- | --- | --- |
| **Poll** | The scanner sends a separate command to each slave, and the slave replies with its data. | Drives, analog blocks, anything needing data both ways every scan |
| **Bit-Strobe** | The scanner broadcasts one 8-byte message (one bit per MAC ID, 64 bits total). Each addressed slave replies with up to 8 bytes. | Many small sensors needing simultaneous sampling |
| **Change of State (COS)** | A slave sends data only when its inputs change, plus a periodic heartbeat. | Low-traffic discrete devices |
| **Cyclic** | A slave sends data at a fixed timer interval regardless of change. | Slowly varying analog data |

**Explicit messaging and fragmentation.** The first byte of an explicit message holds a fragment flag, a transaction ID (XID), and a MAC ID field. The second byte holds the Request/Response flag plus the service code. The class, instance, and attribute follow. Because a CAN frame carries at most 8 bytes, longer explicit messages are *fragmented* across frames with a fragmentation header.

**Example: reading a slave's Vendor ID by explicit message**

Goal: master at MAC 0 reads Identity object Vendor ID (class 0x01, instance 1, attribute 1) from slave MAC 5.

| Step | CAN ID | Data Bytes | Meaning |
| --- | --- | --- | --- |
| Request | 0x42C | `00 0E 01 01 01` | Header byte (Frag=0, XID=0), service 0x0E, class 0x01, instance 0x01, attribute 0x01 |
| Response | 0x42B | `00 8E 01 00` | Header byte, 0x8E (service 0x0E with the response bit set), Vendor ID = 0x0001 (little-endian) |

[Unverified] The meaning of the MAC ID field inside the header byte (source versus destination) depends on the message type, and the header byte shown here assumes a master at MAC 0. Check the ODVA specification for the exact rule per message type. Vendor ID 1 identifies Rockwell Automation/Allen-Bradley. The values shown are illustrative.

#### Device Start-Up Sequence

<br>

```mermaid
flowchart TD
    A["Power-up: read MAC ID and baud rate"] --> B["Send Duplicate MAC ID Check request twice"]
    B --> C{"Reply from node with same MAC ID?"}
    C -- "Yes" --> D["Link failure: remain offline, red network LED"]
    C -- "No" --> E["Online, not connected: flashing green LED"]
    E --> F["Master sends Allocate Master/Slave Connection Set to DeviceNet Object"]
    F --> G["Slave creates Poll, Strobe, COS or Cyclic connections"]
    G --> H["I/O data flows: solid green network LED"]
    H --> I{"Expected packet rate timeout?"}
    I -- "Yes" --> J["Connection timed out: flashing red LED"]
    I -- "No" --> H
```

The **Allocate_Master/Slave_Connection_Set** service (code 0x4B on the DeviceNet object) hands a slave its predefined connections, and **Release** (0x4C) returns them. A unique MAC ID is verified before a device may go online.

#### Configuration Workflow

1. **Assign MAC IDs** using rotary switches, DIP switches, or software commissioning. Many devices ship at MAC 63 and must be changed.
2. **Set the baud rate.** Every device must match the network, though some devices support autobaud.
3. **Load EDS files** into the configuration software.
4. **Build the scanlist:** add each node to the scanner and choose the I/O type (poll, strobe, COS, cyclic).
5. **Map data** from each node's inputs and outputs into the scanner's input/output image, which the PLC program reads and writes as tags.

**Example: scanlist plan**

| MAC ID | Device | I/O Type | Output Bytes | Input Bytes |
| --- | --- | --- | --- | --- |
| 2 | AC drive | Poll | 4 | 4 |
| 5 | 16-point I/O block | COS | 2 | 2 |
| 9 | Valve manifold | Poll | 3 | 1 |
| 12 | Sensor bank | Strobe | 0 | 1 |

#### Throughput Estimate

The worst-case time on the wire for one CAN frame carrying $n$ data bytes (including bit stuffing and interframe space) at baud rate $f$ is:

$$t_{frame} = \frac{47 + 8n + \left\lfloor \frac{34 + 8n - 1}{4} \right\rfloor}{f}$$

For $n = 8$, this is 135 bits, or 270 µs at 500 kbps and 1.08 ms at 125 kbps.

**Example: polled scan time for 20 slaves**

Assumptions: 8-byte poll command and 8-byte poll response per slave, worst-case stuffing, no explicit traffic, scanner processing time ignored.

$$t_{scan} \approx 20 \times (270\ \mu s + 270\ \mu s) = 10.8\ ms \quad (500\ kbps)$$

**Output:** about 10.8 ms at 500 kbps and about 43.2 ms at 125 kbps. Real scan times are usually shorter because average frames contain fewer stuff bits, but scanner processing and explicit messages add time. Treat the figures above as a conservative planning bound.

#### Status LEDs and Troubleshooting

Network status LED patterns (common CIP convention; confirm in each device manual):

| LED State | Typical Meaning |
| --- | --- |
| Off | Device not powered or not online |
| Flashing green | Online, no connections established |
| Solid green | Online with an established connection |
| Flashing red | One or more connection timeouts |
| Solid red | Critical link failure, such as duplicate MAC ID or bus-off |

| Symptom | Likely Cause | What to Check |
| --- | --- | --- |
| All nodes drop intermittently | Missing or extra terminator, noise | 60 Ω check with power off, shield grounded at one point only |
| One node never appears | Wrong baud or duplicate MAC ID | Switch settings, scanner node list |
| Nodes at cable end fail | Low bus voltage | Measure V+ to V- at the farthest device (above about 11 V) |
| Bus-off faults | Wiring short or reversed CAN_H/CAN_L | Continuity test, wire color order |
| Slow I/O updates | Too many polled nodes at low baud rate | Increase baud, move slow devices to COS or cyclic |

#### Strengths and Limits

- **Strengths:** cheap device-level connection, power and data in one cable, built-in priority, simple devices, an open specification, and a safety variant (CIP Safety) specified for it.
- **Limits:** 8-byte frames, 64 nodes, relatively low speed, and distance that falls as speed rises.

### ControlNet

#### Origins and Role

ControlNet is a CIP network built for the *controller level*. It connects PLCs to each other (peer-to-peer) and to larger I/O and drive populations, and it provides **deterministic, repeatable** timing. Its defining features are 5 Mbps speed, a time-scheduled MAC, and optional redundant media.

#### Physical Layer

- **Medium:** RG-6 quad-shield 75 Ω coaxial cable with BNC connectors, or fiber through fiber repeaters. Signals use Manchester encoding at 5 Mbps.
- **Nodes:** up to 99 (MAC IDs 1 to 99).
- **Taps:** every device attaches through a purpose-made **tap** with a short integral drop cable. Direct BNC T-connectors must not be used, because they cause reflections.
- **Termination:** a 75 Ω terminator at each physical end of a segment.
- **Redundant media:** two independent cables (channel A and channel B). Each node transmits on both and receives the better signal, so one broken cable does not stop communication.
- **Network access port (NAP):** an RJ-45-style port on each device for connecting a laptop without disturbing the coax bus.

**Segment length depends on tap count.** A commonly published planning formula for coax segments is:

$$L_{max} \approx 1000 - 16.3\,(N_{taps} - 2)\ \text{metres}$$

| Taps in Segment | Approximate Maximum Length |
| --- | --- |
| 2 | 1000 m |
| 32 | about 510 m |
| 48 | about 250 m |

Repeaters extend a network beyond one segment and can form star or tree layouts. The permitted number of repeaters in series is limited, so use the vendor's current planning guide for exact limits.

#### CTDMA and the Network Update Time

**Refresher:** a MAC protocol decides who may transmit when. ControlNet uses **Concurrent Time Domain Multiple Access (CTDMA)**. All nodes share a synchronized view of a repeating cycle called the **Network Update Time (NUT)**, adjustable from 2 ms to 100 ms. Each NUT is divided into three parts:

$$NUT = T_{scheduled} + T_{unscheduled} + T_{guardband}$$

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 260" width="720" height="260" role="img">
<title>ControlNet Network Update Time Cycle (svg_diagram)</title>
<rect width="720" height="260" fill="#ffffff" />
<text x="360" y="22" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#111111">ControlNet Network Update Time (NUT) Cycle (svg_diagram)</text>
<rect x="20" y="60" width="90" height="50" fill="#dbe9f9" stroke="#334455" />
<text x="65" y="90" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Node 1</text>
<rect x="110" y="60" width="90" height="50" fill="#dbe9f9" stroke="#334455" />
<text x="155" y="90" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Node 3</text>
<rect x="200" y="60" width="90" height="50" fill="#dbe9f9" stroke="#334455" />
<text x="245" y="90" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Node 4</text>
<rect x="290" y="60" width="90" height="50" fill="#dbe9f9" stroke="#334455" />
<text x="335" y="90" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Node 7</text>
<rect x="380" y="60" width="200" height="50" fill="#e9f5e1" stroke="#334455" />
<text x="480" y="90" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Unscheduled (shared)</text>
<rect x="580" y="60" width="120" height="50" fill="#fdf0d5" stroke="#334455" />
<text x="640" y="90" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Guardband</text>
<line x1="20" y1="125" x2="380" y2="125" stroke="#222222" stroke-width="2" />
<text x="200" y="145" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Scheduled: nodes in ascending MAC ID order</text>
<line x1="380" y1="125" x2="580" y2="125" stroke="#222222" stroke-width="2" />
<text x="480" y="145" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Round-robin start node</text>
<line x1="580" y1="125" x2="700" y2="125" stroke="#222222" stroke-width="2" />
<text x="640" y="145" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Moderator frame</text>
<text x="360" y="190" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">The whole cycle repeats every NUT (2 to 100 ms). Network time is shared by all nodes.</text>
<text x="360" y="215" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Example shows scheduled nodes 1, 3, 4 and 7 only. Other MAC IDs are idle for scheduled traffic.</text>
</svg>

- **Scheduled time:** reserved for time-critical I/O and peer-to-peer data. Nodes transmit in ascending MAC ID order up to **SMAX** (the highest scheduled node address). Each node knows its turn by observing the previous node's transmission, which acts as an implicit token. Scheduled data is sent as a producer/consumer multicast, so one transmission serves every consumer.
- **Unscheduled time:** the remainder of the NUT, shared by nodes up to **UMAX** (the highest unscheduled node address). It carries explicit messaging, program upload/download, and HMI traffic. The node allowed to transmit first rotates each NUT so all nodes get a fair share.
- **Guardband:** reserved time at the end of the NUT that allows the **moderator frame** (the lowest-addressed node's timing-synchronization frame) to be sent. This keeps all nodes' clocks aligned.
- **Keeper:** a node that stores the network schedule and timing parameters (NUT, SMAX, UMAX, slot time) and distributes them so all nodes agree.

A ControlNet frame can carry up to 510 bytes of application data, far larger than a CAN frame's 8 bytes.

#### Scheduled Connections and RPI

I/O connections are opened with the Connection Manager's **Forward_Open** service. A connection's **Requested Packet Interval (RPI)** must be a power-of-two multiple of the NUT:

$$RPI = NUT \times 2^{n}, \quad n = 0, 1, 2, \dots$$

For a 5 ms NUT, valid RPIs are 5, 10, 20, 40, 80 ms, and so on. This restriction exists so that every connection's transmission slots line up with the repeating NUT cycle.

**Example: bandwidth budget for one NUT**

Assumptions (illustrative, not vendor-specified): NUT = 5 ms at 5 Mbps; 20 scheduled nodes each sending 100 data bytes; each frame costs 1,000 bits including overhead and gaps; the guardband and moderator frame together cost 1,000 bits.

- Bits available per NUT: $5\ ms \times 5\ Mbps = 25{,}000$ bits.
- Scheduled: $20 \times 1{,}000 = 20{,}000$ bits (4.0 ms).
- Guardband and moderator: 1,000 bits (0.2 ms).
- Remaining for unscheduled traffic: $25{,}000 - 20{,}000 - 1{,}000 = 4{,}000$ bits, or 0.8 ms (16% of the NUT).

**Output:** the design fits, but only 16% remains for explicit messaging, which may make program uploads and HMI browsing sluggish. Options are a larger NUT, fewer or smaller scheduled frames, or slower RPIs for non-critical connections.

#### Design and Scheduling Workflow

```mermaid
flowchart TD
    A["Define nodes and I/O in configuration software"] --> B["Choose NUT, SMAX, UMAX"]
    B --> C["Add scheduled connections with RPI = NUT x 2^n"]
    C --> D{"Scheduled bandwidth fits inside NUT?"}
    D -- "No" --> E["Increase NUT, reduce data size, or slow RPI"]
    E --> C
    D -- "Yes" --> F["Save schedule to the keeper"]
    F --> G["Keeper distributes timing parameters to all nodes"]
    G --> H["Nodes transmit in assigned scheduled slots each NUT"]
```

Rockwell tooling that has historically been used for this task includes RSNetWorx for ControlNet, with the schedule stored in a keeper-capable device such as a ControlLogix ControlNet module (for example 1756-CNB or 1756-CNBR). Product names and software versions change, so confirm current tooling with the vendor.

#### Status and Troubleshooting

| Symptom | Likely Cause | What to Check |
| --- | --- | --- |
| Node will not go online | Missing terminator, bad tap, node above UMAX/SMAX | Terminators, tap connections, node address versus configured limits |
| Intermittent errors on one channel | Damaged coax, loose BNC | Inspect connectors and cable, then compare channel A versus B |
| Schedule fails to save | Insufficient bandwidth or unreachable keeper | NUT and RPI choices, keeper node status |
| Slow HMI or program upload | Too little unscheduled time | Reduce scheduled load, raise NUT |
| Redundancy alarm | One of the two cables degraded | Test each cable independently |

Channel status LEDs commonly use these states (typical convention; confirm in each device manual):

- **Steady green:** normal operation.
- **Flashing green/off:** temporary errors, or node not yet configured to go online.
- **Flashing red/off:** media fault or no other nodes detected.
- **Alternating red/green:** self-test in progress.
- **Steady red:** fault.

#### Strengths and Limits

- **Strengths:** deterministic and repeatable timing, 5 Mbps speed, large frames, peer-to-peer messaging between controllers, optional redundant media, and strong noise immunity on coax.
- **Limits:** special coax, taps, and terminators; mandatory scheduling effort; a bandwidth budget that must be planned; and no power on the bus.

### Side-by-Side Comparison

| Feature | DeviceNet | ControlNet | EtherNet/IP |
| --- | --- | --- | --- |
| Typical level | Device (sensors, drives) | Controller and I/O | Plant-wide, all levels |
| Speed | 125 / 250 / 500 kbps | 5 Mbps | 10 / 100 / 1000 Mbps |
| Max nodes | 64 | 99 | Limited by IP infrastructure |
| MAC method | CAN arbitration | CTDMA schedule | Switched Ethernet |
| Determinism | Priority-based, not time-scheduled | Scheduled, repeatable | Depends on network design |
| Payload per frame | 8 bytes | Up to 510 bytes | Up to about 1500 bytes per Ethernet frame |
| Bus power | Yes (24 VDC) | No | No (PoE is possible on some devices) |
| Redundant media | Not defined by the base specification | Yes (dual channel) | Ring and other schemes (device-level) |
| Cable | 5-wire trunk cable | RG-6 coax or fiber | Cat5e/6 or fiber |

### Practical Examples

**Example: explicit read of a DeviceNet node from a Logix controller (CIP Generic MSG)**

| MSG Field | Value |
| --- | --- |
| Message Type | CIP Generic |
| Service Type | Custom |
| Service Code (hex) | e |
| Class (hex) | 1 |
| Instance | 1 |
| Attribute (hex) | 1 |
| Path | `1, 3, 2, 5` (backplane port 1, scanner in slot 3, DeviceNet port 2, node 5) |

The slot number and node are illustrative. This reads the Identity object's Vendor ID attribute from node 5.

**Example: node-health watchdog in Structured Text**

The tag names are user-defined for this example. The scanner-mapped input `Node05_InBits` and a status bit `Node05_Online` would come from the specific scanner's data mapping.



```
(* Illustrative watchdog: latch a fault if a DeviceNet node's data stops updating *)
HeartbeatTimer(IN := NOT Node05_Online, PT := T#2s);

IF HeartbeatTimer.Q THEN
    Node05_Fault := TRUE;        (* alarm and safe-state logic goes here *)
END_IF;

IF Node05_Online AND Reset_PB THEN
    Node05_Fault := FALSE;
END_IF;
```

### Common Pitfalls

- **DeviceNet:** terminating in the middle of a trunk, grounding the shield at several points (which creates ground loops), exceeding cumulative drop length at higher baud rates, mixing baud rates, duplicate MAC IDs, and powering a long trunk from one end without checking voltage drop.
- **ControlNet:** using BNC T-connectors instead of taps, omitting terminators, setting an NUT too small for the scheduled load, setting SMAX/UMAX below the highest node address actually used, and forgetting to save the schedule to the keeper after changing connections.
- **Both:** treating the device EDS as optional (a wrong EDS leads to wrong I/O mapping), and testing only in the lab without stressing the bus with explicit traffic.

### Verification Checkpoints

**Checkpoint 2.** Answer before moving on:

1. Why does a lower CAN identifier win arbitration, and how does that make Group 1 messages the highest priority?
2. A DeviceNet trunk is 150 m of thick cable. Which baud rates are allowed?
3. For a ControlNet NUT of 4 ms, list the first four valid RPIs.
4. What two things does the guardband accomplish?
5. Why must every ControlNet device attach through a tap?

*Answers:* (1) In bitwise arbitration, a 0 bit overrides a 1 bit on the bus, so the node sending the numerically lower identifier keeps transmitting while others back off, and Group 1 identifiers begin with a 0 bit in the most significant position. (2) 125 kbps (500 m limit) and 250 kbps (250 m limit); 500 kbps allows only 100 m. (3) 4, 8, 16, and 32 ms. (4) It reserves time for the moderator frame, which synchronizes node clocks, and it keeps the cycle boundary predictable. (5) Taps preserve the 75 Ω impedance of the trunk, whereas BNC T-connectors introduce reflections.

**Conclusion**

DeviceNet and ControlNet apply the same CIP object model to two different problems. DeviceNet puts power and low-cost CAN communication on one cable for device-level networking, using priority arbitration and a predefined master/slave connection set. ControlNet trades simplicity for determinism, using a repeating Network Update Time with scheduled and unscheduled phases, large frames, and optional redundant media. Selecting between them (or migrating away from them) comes down to timing requirements, node count, device availability, and installed base. [Inference] Based on observed industry patterns, new installations increasingly favor EtherNet/IP, while DeviceNet and ControlNet remain common in existing plants, so confirm current product lifecycle status with the vendor before specifying either for new work.

**Next Steps**

- EtherNet/IP and CIP over TCP/UDP, including implicit I/O over UDP multicast
- CIP Safety and safety networking concepts
- CAN bus fundamentals and bit timing
- Producer/consumer connection management and the Forward_Open parameters
- Network migration strategies from DeviceNet/ControlNet to EtherNet/IP gateways
- Bus analyzer tools and packet-level diagnostics for CAN and CIP

**Related Topics**

- Common Industrial Protocol object model and EDS authoring
- PROFIBUS and PROFINET
- Modbus RTU and Modbus TCP
- IO-Link and sensor-level networks
- Industrial network redundancy (DLR, PRP, ring topologies)