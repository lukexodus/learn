## DeviceNet and ControlNet


### Overview and Context

DeviceNet and ControlNet are two industrial networks that share one application layer, the **Common Industrial Protocol (CIP)**, but use different data link and physical layers. DeviceNet places CIP on top of the CAN protocol and is aimed at device-level networking of sensors, actuators, drives, and simple I/O blocks. ControlNet places CIP on a dedicated deterministic medium access scheme running at 5 Mbit/s over coaxial or fiber media and is aimed at cell-level, controller-to-controller, and scheduled I/O communication. Both are maintained by **ODVA** (ControlNet through the former ControlNet International organization, now integrated into ODVA). Both appear in IEC 61784-1 communication profile family CPF 2 (CIP), alongside EtherNet/IP.

**Refresher: Producer/consumer model.** In classical master/slave fieldbuses, every data exchange is a request answered by a response. In the producer/consumer model, a data source (producer) sends a message once, labeled with an identifier rather than a destination address, and any number of consumers can accept it. This saves bandwidth, enables multicast, and synchronizes consumers to the same data instant.

**Key Points**

- **DeviceNet** is CIP over CAN, with an 11-bit identifier, up to 64 nodes (MAC IDs 0 to 63), 125, 250, or 500 kbit/s, and trunk-drop cabling that also carries 24 V DC power.
- **ControlNet** is CIP over CTDMA (Concurrent Time Domain Multiple Access), with 5 Mbit/s, up to 99 nodes (MAC IDs 1 to 99), a cyclic Network Update Time (NUT), and guaranteed scheduled plus best-effort unscheduled traffic.
- Both support **implicit (I/O) messaging** for cyclic process data and **explicit messaging** for configuration and diagnostics.
- Both use **EDS (Electronic Data Sheet)** files, the same **Identity object**, **Connection Manager**, and **Assembly object** concepts, and the same device profile approach.
- Both can carry **CIP Safety** for safety-rated communication using the black-channel principle.
- [Inference] Both are mature technologies, and new installations increasingly use EtherNet/IP. Large installed bases keep them relevant in brownfield CPS and maintenance contexts.

### Common Foundation: CIP

#### CIP Object Model

CIP models every device as a collection of **objects**. Each object belongs to a **class**, has numbered **instances**, and exposes **attributes** (data) and **services** (operations). Any attribute is addressed by the triple *class, instance, attribute*.

| Class ID | Object | Purpose |
| --- | --- | --- |
| 0x01 | Identity | Vendor ID, device type, product code, revision, status, serial number, product name |
| 0x02 | Message Router | Routes explicit messages to the target object |
| 0x03 | DeviceNet | MAC ID, baud rate, connection allocation (DeviceNet only) |
| 0x04 | Assembly | Groups attributes from several objects into one I/O data block |
| 0x05 | Connection | Run-time connection endpoint |
| 0x06 | Connection Manager | Opens and closes connections (Forward_Open, Forward_Close) |
| 0x08 / 0x09 | Discrete Input / Output Point | Single digital I/O points |
| 0x0F | Parameter | Self-describing configurable parameters |
| 0xF0 | ControlNet | Network configuration attributes (ControlNet only) |

Class IDs and attribute numbers should be verified against the current CIP specification volume for the product revision in use.

**Identity object (class 0x01, instance 1) attributes:**

| Attribute | Name | Type |
| --- | --- | --- |
| 1 | Vendor ID | UINT |
| 2 | Device Type | UINT |
| 3 | Product Code | UINT |
| 4 | Revision (major, minor) | 2 × USINT |
| 5 | Status | WORD |
| 6 | Serial Number | UDINT |
| 7 | Product Name | SHORT_STRING |

#### Common Services

| Service code | Name | Use |
| --- | --- | --- |
| 0x01 | Get_Attributes_All | Read all attributes of an object |
| 0x05 | Reset | Reset a device or object |
| 0x0E | Get_Attribute_Single | Read one attribute |
| 0x10 | Set_Attribute_Single | Write one attribute |
| 0x4B / 0x4C | Allocate / Release Connection Set | DeviceNet predefined connection set management |
| 0x4E | Forward_Close | Close a connection |
| 0x52 | Unconnected_Send | Route an unconnected message across networks |
| 0x54 | Forward_Open | Open a connection |
| 0x94 | Error Response | Reply code indicating a failed service |

A response carries the request service code with bit 7 set, so a response to `0x0E` is `0x8E`.

**Common general status codes:**

| Code | Meaning |
| --- | --- |
| 0x00 | Success |
| 0x05 | Path destination unknown |
| 0x08 | Service not supported |
| 0x09 | Invalid attribute value |
| 0x0E | Attribute not settable |
| 0x14 | Attribute not supported |
| 0x16 | Object does not exist |

#### Messaging Types

- **Explicit messaging:** request/response, connection-oriented or unconnected, used for configuration, diagnostics, and parameter access. Content includes the service code and the class/instance/attribute path.
- **Implicit (I/O) messaging:** connection-oriented, no addressing overhead in the payload. The meaning of the data is fixed when the connection is opened, usually by mapping an Assembly instance. This gives low latency and small frames.

#### EDS Files

An **EDS (Electronic Data Sheet)** is a text file that describes device identity, supported connections, I/O sizes, and parameters so that configuration tools can set up a device without hand-coding. An abbreviated, illustrative DeviceNet EDS:

```plaintext
[File]
    DescText = "Illustrative 8-point I/O block";
    EDSRevision = 1.1;

[Device]
    VendCode = 1234;
    VendName = "Example Corp";
    ProdType = 7;          $ General-purpose discrete I/O
    ProdTypeStr = "Generic Discrete I/O";
    ProdCode = 42;
    MajRev = 1;
    MinRev = 1;
    ProdName = "IO-8";

[IO_Info]
    Default = 0x0001;
    PollInfo = 0x0001, 1, 1;   $ Poll connection, input and output assembly index
    Input1  = 1, 0, 0x0001, "Inputs", 6, "20 04 24 64 30 03", "Input data";
    Output1 = 1, 0, 0x0001, "Outputs", 6, "20 04 24 96 30 03", "Output data";
```

[Unverified] The exact keyword layout, the comment syntax, and field order in the EDS specification depend on the specification revision. Treat this as a structural illustration, not a validated file.

### DeviceNet

#### Origins and Standards

- Introduced in the mid-1990s by Allen-Bradley (Rockwell Automation) and handed to ODVA.
- Standardized in IEC 61784-1 (CP 2/3) and published as IEC 62026-3 and EN 50325-2.
- Because it reuses an unmodified CAN controller, it is inexpensive to implement on microcontrollers.

#### Physical Layer

| Parameter | Value |
| --- | --- |
| Medium | Round cable (thick or thin) with 5 conductors: V+ (red), CAN_H (white), drain/shield (bare), CAN_L (blue), V- (black) |
| Bit rates | 125, 250, 500 kbit/s |
| Topology | Trunk-drop (also daisy chain from tap or T-tap) |
| Max nodes | 64 (MAC ID 0 to 63) |
| Network power | 24 V DC, 11 to 25 V at the device |
| Termination | 121 Ω, 1% resistor between CAN_H and CAN_L at each trunk end |
| Drop length | Up to 6 m per drop |

**Maximum trunk length (guideline values):**

| Bit rate | Thick cable trunk | Thin cable trunk | Cumulative drop length |
| --- | --- | --- | --- |
| 125 kbit/s | 500 m | 100 m | 156 m |
| 250 kbit/s | 250 m | 100 m | 78 m |
| 500 kbit/s | 100 m | 100 m | 39 m |

These are widely quoted ODVA planning values. [Unverified] Confirm them against the DeviceNet Planning and Installation Manual for the cable and connector family used.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 300" width="800" height="300" role="img" font-family="sans-serif">
<title>DeviceNet Trunk-Drop Topology (svg_diagram)</title>
<rect width="800" height="300" fill="#ffffff" />
<text x="400" y="22" text-anchor="middle" font-size="15" font-weight="bold">DeviceNet Trunk-Drop Topology (svg_diagram)</text>
<line x1="60" y1="130" x2="740" y2="130" stroke="#222" stroke-width="5" />
<rect x="30" y="115" width="30" height="30" fill="#e15759" stroke="#222" />
<text x="45" y="135" text-anchor="middle" font-size="10" fill="#fff">121Ω</text>
<rect x="740" y="115" width="30" height="30" fill="#e15759" stroke="#222" />
<text x="755" y="135" text-anchor="middle" font-size="10" fill="#fff">121Ω</text>
<text x="400" y="116" text-anchor="middle" font-size="12">Trunk (CAN_H, CAN_L, V+, V-, shield)</text>
<rect x="120" y="40" width="130" height="40" fill="#edc948" stroke="#222" />
<text x="185" y="64" text-anchor="middle" font-size="12">24 V DC supply</text>
<line x1="185" y1="80" x2="185" y2="130" stroke="#222" stroke-width="2" />
<rect x="320" y="200" width="100" height="40" fill="#4e79a7" stroke="#222" />
<text x="370" y="224" text-anchor="middle" font-size="12" fill="#fff">Scanner (MAC 0)</text>
<line x1="370" y1="130" x2="370" y2="200" stroke="#222" stroke-width="2" />
<rect x="450" y="200" width="90" height="40" fill="#59a14f" stroke="#222" />
<text x="495" y="224" text-anchor="middle" font-size="12" fill="#fff">Drive (MAC 5)</text>
<line x1="495" y1="130" x2="495" y2="200" stroke="#222" stroke-width="2" />
<rect x="570" y="200" width="90" height="40" fill="#59a14f" stroke="#222" />
<text x="615" y="224" text-anchor="middle" font-size="12" fill="#fff">I/O (MAC 9)</text>
<line x1="615" y1="130" x2="615" y2="200" stroke="#222" stroke-width="2" />
<rect x="680" y="200" width="90" height="40" fill="#59a14f" stroke="#222" />
<text x="725" y="224" text-anchor="middle" font-size="12" fill="#fff">Sensor (MAC 12)</text>
<line x1="725" y1="130" x2="725" y2="200" stroke="#222" stroke-width="2" />
<text x="400" y="275" text-anchor="middle" font-size="12">Drops are at most 6 m each; the sum of all drop lengths is limited by bit rate</text>
</svg>

#### Power Budget

Network power runs on the same cable as the signal. The voltage at a node is the supply voltage minus the drop across the loop resistance of the V+ and V- conductors:

$$V_{node} = V_{supply} - \sum_{k} I_k \, R_{loop,k}$$

where $I_k$ is the current flowing through trunk section $k$ and $R_{loop,k}$ is the combined V+ and V- resistance of that section.

**Example (assumed values):** loop resistance $R_{loop} = 0.02\ \Omega/\text{m}$, a single 1 A load at the end of a 100 m trunk, and a 24 V supply:

$$V_{drop} = 1 \cdot 0.02 \cdot 100 = 2\ \text{V} \Rightarrow V_{node} = 22\ \text{V}$$

This is above the 11 V minimum, so the budget is satisfied for this one load. A real design sums the current of all devices downstream of each trunk section. [Inference] ODVA's current-versus-distance tables for the specific cable should be used for final design, as the figures above are illustrative.

#### Bit Timing

DeviceNet inherits the CAN bit-time scheme. The bit time is $T_{bit} = 1/f_{bit}$.

| Bit rate | Bit time |
| --- | --- |
| 125 kbit/s | 8 µs |
| 250 kbit/s | 4 µs |
| 500 kbit/s | 2 µs |

#### Identifier Structure and Message Groups

DeviceNet uses the 11-bit CAN identifier and partitions the identifier space into four **message groups**. A numerically lower identifier wins arbitration, so Group 1 has the highest priority.

| Group | Identifier layout (bit 10 down to bit 0) | Range | Typical use |
| --- | --- | --- | --- |
| Group 1 | `0` + Message ID (4 bits) + Source MAC ID (6 bits) | 0x000 to 0x3FF | Slave I/O responses (poll, strobe, change-of-state) |
| Group 2 | `10` + MAC ID (6 bits) + Message ID (3 bits) | 0x400 to 0x5FF | Master I/O commands, explicit request/response |
| Group 3 | `11` + Message ID (3 bits) + Source MAC ID (6 bits) | 0x600 to 0x7BF | Unconnected explicit messaging (UCMM) |
| Group 4 | `11111` + service (6 bits) | 0x7C0 to 0x7EF | Offline connection set (reserved for network management) |

Values 0x7F0 to 0x7FF are invalid identifiers.

**Group 1 message IDs (selected):**

| Message ID | Meaning |
| --- | --- |
| 0xD | Slave I/O change-of-state or cyclic message |
| 0xE | Slave I/O bit-strobe response |
| 0xF | Slave I/O poll response or change-of-state/cyclic acknowledge |

**Group 2 message IDs:**

| Message ID | Meaning |
| --- | --- |
| 0 | Master I/O bit-strobe command |
| 2 | Master change-of-state or cyclic acknowledge |
| 3 | Slave explicit/unconnected response |
| 4 | Master explicit request |
| 5 | Master I/O poll command or change-of-state/cyclic message |
| 6 | Group 2 only unconnected explicit request |
| 7 | Duplicate MAC ID check |

[Unverified] Confirm message ID assignments in DeviceNet Specification volume 3 (the DeviceNet adaptation of CIP) before implementing a stack, since this table lists only commonly used entries.

**Identifier calculations:**

$$ID_{G1} = (MsgID \ll 6) + MAC_{src}$$



$$ID_{G2} = 0x400 + (MAC \ll 3) + MsgID$$

**Example:** slave at MAC ID 5 answering a poll (Group 1 message ID 0xF): $ID = (0xF \ll 6) + 5 = 0x3C5$. The master's poll command to the same slave (Group 2 message ID 5): $ID = 0x400 + (5 \ll 3) + 5 = 0x42D$.

#### I/O Connection Types

The **Predefined Master/Slave Connection Set** lets a master open I/O connections to a slave using a short sequence of explicit messages, without a full Forward_Open. The master allocates a set with service 0x4B on the DeviceNet object, then the slave starts to respond to the allocated I/O types.

| Type | Behavior | Typical payload |
| --- | --- | --- |
| **Poll** | Master sends output data to each slave in turn, and each slave replies with input data | Up to 8 bytes per direction in a single frame (more with fragmentation) |
| **Bit-strobe** | Master broadcasts one 8-byte message, where each bit position corresponds to one MAC ID. Each strobed slave replies with up to 8 bytes | 64 bit commands, up to 8 bytes reply |
| **Change of state (COS)** | A device sends data when its value changes, plus a heartbeat | Application-defined |
| **Cyclic** | A device sends data at a configured interval | Application-defined |

**Key Points**

- Poll is the most common, and its scan time grows linearly with the number of polled slaves.
- COS and cyclic reduce bus load when the process data change rarely.
- Because slave responses are in Group 1 and master commands are in Group 2, a slave's data frame wins arbitration against a master command when both are pending.

#### Explicit Message Format

An explicit message uses the CAN data field as follows (non-fragmented):

| Byte | Content |
| --- | --- |
| 0 | Header: Fragment bit (1 bit), XID (1 bit, transaction ID), MAC ID (6 bits) |
| 1 | Request/Response bit (1 bit) and Service code (7 bits) |
| 2 | Class ID (8-bit form) |
| 3 | Instance ID (8-bit form) |
| 4 | Attribute ID, followed by any service data |

For messages beyond 8 bytes, the **fragmentation protocol** sets the fragment bit and adds a fragment header byte (fragment type: first, middle, last, or acknowledge, plus a 6-bit count).

**Example (illustrative):** read the Vendor ID (Identity object, class 0x01, instance 1, attribute 1) from the slave at MAC ID 5.

```plaintext
Request  : CAN ID 0x42C   DATA 05 0E 01 01 01
Response : CAN ID 0x42B   DATA 05 8E D2 04
```

The request identifier is a Group 2 master explicit request (message ID 4 for MAC ID 5: $0x400 + (5 \ll 3) + 4 = 0x42C$). The response uses message ID 3 ($0x42B$). Service `0x0E` is Get_Attribute_Single, and the response service `0x8E` has the response bit set. The two data bytes `D2 04` are the little-endian UINT `0x04D2`, which is Vendor ID 1234 in this constructed example. [Unverified] The meaning of the MAC ID field in the header byte (source versus destination) depends on the message type, so confirm the byte layout in the DeviceNet specification before relying on this frame.

#### Network Access and Start-up

1. **MAC ID and baud rate** are set by DIP switches, rotary switches, software, or auto-baud detection. A common factory default for an unconfigured device is MAC ID 63.
2. **Duplicate MAC ID check:** at power-up a node sends the Duplicate MAC ID check message (Group 2 message ID 7) twice with a delay between the two. If another node answers, the new node does not go online. [Inference] The delay is on the order of one second, but confirm it in the specification.
3. The scanner allocates the predefined connection set to each slave and begins the I/O exchange.
4. Slaves that stop responding trigger an I/O connection timeout, flagged on the scanner and on the slave status LEDs.

#### Scan Time Estimation

For a poll-only network, the scan time approximates the sum of command and response frames for all slaves. Using the worst-case stuffed length of a base-format CAN frame with $s$ data bytes:

$$C_{bits}(s) = 8s + 47 + \left\lfloor \frac{34 + 8s - 1}{4} \right\rfloor$$



$$T_{scan} \approx \sum_{i=1}^{N} \frac{C_{bits}(s_{out,i}) + C_{bits}(s_{in,i})}{f_{bit}}$$

**Example:** $N = 20$ slaves, each with 2 bytes out and 2 bytes in, 500 kbit/s.

- $C_{bits}(2) = 16 + 47 + \lfloor 49/4 \rfloor = 75$ bits worst-case, 63 bits unstuffed.
- Per slave: $2 \cdot 75 \cdot 2\ \mu s = 300\ \mu s$ worst-case.
- Whole scan: $20 \cdot 300\ \mu s = 6\ \text{ms}$ worst-case, about 5 ms without stuffing.
- The same network at 125 kbit/s takes about 24 ms worst-case, since all times scale by 4.

The scanner adds its own processing time, so measured scan times are longer. [Inference] Practical scanner scan times are often reported by the scanner configuration tool and should be checked there.

#### Example: Reading an Attribute from Linux (SocketCAN)

```bash
# 500 kbit/s DeviceNet network on can0
sudo ip link set can0 type can bitrate 500000
sudo ip link set up can0

# Explicit Get_Attribute_Single: Identity (0x01), instance 1, attribute 1, to MAC ID 5
cansend can0 42C#050E010101

# Watch the response (ID 0x42B)
candump can0,42B:7FF
```

```python
import can

SLAVE_MAC = 5
MASTER_MAC_ID = 0x42C   # Group 2: 0x400 + (MAC << 3) + message ID 4 (explicit request)

bus = can.Bus(interface="socketcan", channel="can0", bitrate=500000)

# Header byte: fragment=0, XID=0, MAC ID = slave (see the note on header semantics above)
request = can.Message(
    arbitration_id=0x400 + (SLAVE_MAC << 3) + 4,
    data=[SLAVE_MAC, 0x0E, 0x01, 0x01, 0x01],   # Get_Attribute_Single, class 1, inst 1, attr 1
    is_extended_id=False,
)
bus.send(request)

response_id = 0x400 + (SLAVE_MAC << 3) + 3
while True:
    msg = bus.recv(timeout=1.0)
    if msg is None:
        print("Timeout: no response")
        break
    if msg.arbitration_id == response_id:
        service = msg.data[1]
        if service == 0x8E:
            vendor_id = int.from_bytes(msg.data[2:4], "little")
            print(f"Vendor ID: {vendor_id}")
        elif service == 0x94:
            print(f"Error response, general status 0x{msg.data[2]:02X}")
        break
```

**Output** (illustrative): `Vendor ID: 1234`

#### Device Profiles

DeviceNet device profiles define the mandatory objects and behavior for classes of devices, so equivalent products from different vendors are interchangeable. Examples include generic device (0x00), AC drive (0x02), general-purpose discrete I/O (0x07), and communications adapter (0x0C). [Unverified] Verify device type codes in the CIP device profile library.

#### CIP Safety on DeviceNet

**CIP Safety** adds a safety layer, using the black-channel approach, so that safety data pass through standard CAN hardware without trusting it. The safety layer contributes:

- Redundant CRCs on safety data.
- Time stamps and time expectation (a consumer expects a message within a defined window).
- Unique identification of the connection by a **Safety Network Number (SNN)** plus node address.
- Connection-level monitoring with a safe state reaction on failure.

It supports safety functions up to SIL 3 (IEC 61508) and PL e / Category 4 (ISO 13849-1), subject to correct device certification and system design.

#### Diagnostics

**Typical DeviceNet device LEDs:**

| LED | Indication |
| --- | --- |
| Module Status (MS) | Device health: off (no power), green (operational), flashing green (standby), flashing red (recoverable fault), solid red (unrecoverable fault) |
| Network Status (NS) | Off (not online or no power), flashing green (online, no connection), solid green (online and connected), flashing red (connection timeout), solid red (critical link failure, such as a duplicate MAC ID or bus-off) |

**Physical checks with the network powered off:**

| Measurement | Expected |
| --- | --- |
| CAN_H to CAN_L | About 60 Ω (two 121 Ω terminators in parallel) |
| Shield/drain to V- | Connected at a single point only |

**Powered measurements:** V+ to V- should read about 24 V at the supply and at least 11 V at the farthest node. [Inference] Typical CAN_H and CAN_L idle levels near 2.5 V relative to V- indicate a healthy bus, but confirm expected values for the transceivers in use.

### ControlNet

#### Origins and Standards

- Introduced by Allen-Bradley (Rockwell Automation) in the 1990s as a deterministic, high-bandwidth control network above the device level, and later managed by ControlNet International, now part of ODVA.
- Standardized in IEC 61158 (Type 2) and IEC 61784-1 (CP 2/1), and published in EN 50170 and EN 50325-4. [Unverified] Confirm the exact part numbers and editions of these standards.
- Its main characteristics are determinism, repeatability, and support for redundant media.

#### Physical Layer

| Parameter | Value |
| --- | --- |
| Bit rate | 5 Mbit/s |
| Encoding | Manchester |
| Medium | RG-6 quad-shield 75 Ω coaxial cable with BNC connectors via taps; fiber via repeaters |
| Topology | Bus, tree, star (with repeaters) |
| Max nodes | 99 (MAC ID 1 to 99) |
| Node 0 | Reserved for temporary access by a configuration tool |
| Max data per message | 0 to 510 bytes per Lpacket [Unverified] |
| Network access | RJ-45 Network Access Port (NAP) on modules, giving a temporary connection for a tool |
| Redundancy | Optional dual media (channel A and channel B) |

**Segment length versus tap count (guideline values):**

| Taps on segment | Max coax segment length |
| --- | --- |
| 2 | About 1000 m |
| 48 | About 250 m |

The maximum is 48 taps per coax segment. Repeaters can extend the network up to about 5 km with coax and farther with fiber. [Unverified] Verify limits for the repeater and media products used, since they depend on the vendor implementation.

#### CTDMA Medium Access

**Concurrent Time Domain Multiple Access (CTDMA)** divides time into fixed-length **Network Update Time (NUT)** intervals. Every NUT contains three parts:

1. **Scheduled time:** nodes with scheduled (time-critical) data transmit in ascending MAC ID order, each in its own slot. Slots are guaranteed, so scheduled traffic is deterministic and unaffected by other traffic.
2. **Unscheduled time:** nodes transmit best-effort traffic, such as explicit messages, programming traffic, and non-critical data, in a rotating sequence, until the unscheduled time is used up.
3. **Guardband:** a final interval containing the **moderator frame**, sent by the node with the lowest MAC ID (the moderator). It carries network timing and the current NUT, so all nodes stay synchronized.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 230" width="800" height="230" role="img" font-family="sans-serif">
<title>ControlNet Network Update Time (svg_diagram)</title>
<rect width="800" height="230" fill="#ffffff" />
<text x="400" y="22" text-anchor="middle" font-size="15" font-weight="bold">ControlNet Network Update Time (svg_diagram)</text>
<rect x="20" y="60" width="60" height="50" fill="#4e79a7" stroke="#222" />
<text x="50" y="90" text-anchor="middle" font-size="11" fill="#fff">MAC 2</text>
<rect x="84" y="60" width="60" height="50" fill="#4e79a7" stroke="#222" />
<text x="114" y="90" text-anchor="middle" font-size="11" fill="#fff">MAC 5</text>
<rect x="148" y="60" width="60" height="50" fill="#4e79a7" stroke="#222" />
<text x="178" y="90" text-anchor="middle" font-size="11" fill="#fff">MAC 9</text>
<rect x="212" y="60" width="60" height="50" fill="#4e79a7" stroke="#222" />
<text x="242" y="90" text-anchor="middle" font-size="11" fill="#fff">MAC 14</text>
<rect x="276" y="60" width="270" height="50" fill="#f28e2b" stroke="#222" />
<text x="411" y="90" text-anchor="middle" font-size="12">Unscheduled traffic (rotating start MAC ID)</text>
<rect x="550" y="60" width="230" height="50" fill="#d9d9d9" stroke="#222" />
<text x="665" y="82" text-anchor="middle" font-size="12">Guardband</text>
<text x="665" y="98" text-anchor="middle" font-size="11">(moderator frame)</text>
<line x1="20" y1="130" x2="272" y2="130" stroke="#222" />
<text x="146" y="148" text-anchor="middle" font-size="12">Scheduled time (guaranteed)</text>
<line x1="276" y1="130" x2="546" y2="130" stroke="#222" />
<text x="411" y="148" text-anchor="middle" font-size="12">Unscheduled time (best effort)</text>
<line x1="550" y1="130" x2="780" y2="130" stroke="#222" />
<text x="665" y="148" text-anchor="middle" font-size="12">Synchronization</text>
<line x1="20" y1="175" x2="780" y2="175" stroke="#222" stroke-width="2" />
<text x="400" y="196" text-anchor="middle" font-size="12">One Network Update Time (NUT), repeated cyclically</text>
</svg>

**Implicit token behavior:** there is no explicit token frame. Each node counts the MAC IDs it hears on the network. When the node with the previous MAC ID has finished, the next node knows its turn is due and transmits. A node with no data sends a short **silent slot** that is counted as one slot time, so the network progresses.

**Key Points**

- Scheduled traffic is guaranteed in every NUT, so its latency does not depend on unscheduled load.
- The unscheduled start position rotates each NUT, so no node is starved over time.
- **SMAX** (maximum scheduled node address) and **UMAX** (maximum unscheduled node address) bound how far the node counting goes. Keeping them as close as possible to the highest MAC ID that actually transmits shortens the NUT.
- Because every node derives its timing from the moderator frame, the **moderator** role is automatically taken over by the next-lowest MAC ID if the moderator fails.

#### NUT Budget

The NUT is the sum of its three parts:

$$T_{NUT} = T_{sched} + T_{unsched} + T_{guard}$$

with the scheduled part

$$T_{sched} = \sum_{i=1}^{SMAX} T_{slot,i}$$

where $T_{slot,i}$ is the frame time of node $i$ if it sends scheduled data, or a short silent slot time otherwise. Because the bit rate is 5 Mbit/s, one byte takes $1.6\ \mu s$, so a payload of $n$ bytes takes roughly

$$T_{frame}(n) \approx 1.6\,(n + O)\ \mu s$$

where $O$ is the framing overhead in bytes (preamble, delimiters, MAC ID, headers, CRC). [Unverified] The exact value of $O$ and the silent slot time depend on the ControlNet specification and the hardware, so the configuration tool's NUT calculation is authoritative.

**Example (assumed values):** 20 nodes each send 32 bytes of scheduled data, with an assumed per-frame overhead of $O = 20$ bytes:

$$T_{frame}(32) \approx 1.6 \cdot 52 = 83.2\ \mu s, \qquad T_{sched} \approx 20 \cdot 83.2 = 1.66\ \text{ms}$$

Adding a few hundred microseconds of unscheduled time and the guardband gives a NUT of a few milliseconds, so a configured NUT of 5 ms is plausible for this example. The configurable NUT range is 2 to 100 ms.

#### Scheduled and Unscheduled Connections

- **Scheduled connections** carry cyclic I/O between controllers, drives, and I/O adapters. The Requested Packet Interval (RPI) is chosen as the NUT multiplied by a power of two, so all producers' slots align with the NUT grid. [Unverified] The exact set of allowed multipliers should be checked in the configuration tool.
- **Unscheduled connections** carry explicit messages and non-critical data in the unscheduled window, with no timing guarantee beyond best effort.

$$RPI = NUT \cdot 2^{k}, \quad k \in \{0, 1, 2, \ldots\}$$

#### Keeper and Network Configuration

- The **Keeper** is a node that stores the network's configuration parameters, including NUT, SMAX, UMAX, and the scheduled connection table (the **connection origination schedule**). It distributes them so that all nodes use the same parameters.
- Redundant Keepers are supported, and the Keeper with the lowest MAC ID becomes the active (master) Keeper.
- Configuration is performed with a tool such as RSNetWorx for ControlNet. The tool computes a schedule, checks that the NUT is sufficient, and downloads the result to the Keeper. [Inference] The tool's schedule must be saved and re-applied after replacing a Keeper without a stored copy.

#### Media Redundancy

ControlNet supports dual media. Every node transmits the same frame on both channels and receives on both. For each frame, the node uses the better copy, and a failure on one channel is signaled in the node's status while communication continues on the other. This offers protection against a single cable or tap fault, but not against a fault common to both channels, such as a node failure.

#### Establishing a Connection

Connections are opened with the Connection Manager's **Forward_Open** service (0x54), which carries the connection parameters and the path to the target Assembly instances.

```mermaid
sequenceDiagram
    participant O as Originator (controller)
    participant T as Target (I/O adapter)
    O->>T: Forward_Open (Connection Manager, class 0x06, instance 1)
    Note over O,T: Includes RPI, connection sizes, transport class, and path to Assembly instances
    T-->>O: Forward_Open response (connection IDs, actual packet intervals)
    loop Every RPI
        O->>T: Output assembly data (producer: originator)
        T->>O: Input assembly data (producer: target)
    end
    O->>T: Forward_Close
    T-->>O: Forward_Close response
```

**Key parameters carried in Forward_Open:** priority and tick time, connection timeout multiplier, originator-to-target and target-to-originator RPI, connection sizes, transport class and trigger, and the connection path (for example, class 0x04 Assembly, instance numbers for configuration, output, and input data).

#### Routing Across Networks

CIP messages can cross from one network to another through routers, such as a controller chassis with both a ControlNet and an EtherNet/IP module. A **CIP route path** names, hop by hop, the port and link address to use.

**Example (conceptual):** reaching a device at ControlNet MAC ID 12 from a controller in chassis slot 2 that has a ControlNet module in slot 4 could use the path: port 1 (backplane) to slot 4, then port 2 (the ControlNet network port) to link address 12. In byte form this path is conceptually `01 04 02 0C`. [Inference] Port numbering and segment encoding follow the CIP routing rules, so confirm the encoding for the products involved.

#### Diagnostics

**Typical ControlNet module indicators:**

| Indicator | Meaning (general) |
| --- | --- |
| Channel A / B LEDs | Per-channel status: off, steady green (normal), flashing patterns for self-test, temporary network errors, or media faults |
| Module status | Device health |
| NAP | Connection point for a laptop at MAC ID 0 |

[Unverified] The exact blink patterns differ between module families, so refer to the vendor's manual.

**Common troubleshooting points:**

- Verify coax tap spacing, terminators on the segment ends, and a consistent cable type, since impedance mismatches generate reflections at 5 Mbit/s.
- Verify that the SMAX and UMAX settings cover the highest scheduled and unscheduled MAC IDs.
- If a NUT cannot be met, reduce the scheduled payload, raise the NUT, or reduce SMAX and UMAX.
- Check that all nodes run compatible firmware and that the Keeper holds the intended schedule.

### Comparison

| Aspect | DeviceNet | ControlNet |
| --- | --- | --- |
| Layer 1/2 basis | CAN (ISO 11898) | CTDMA, Manchester coding, 5 Mbit/s |
| Application layer | CIP | CIP |
| IEC 61784-1 profile | CP 2/3 | CP 2/1 |
| Bit rate | 125, 250, 500 kbit/s | 5 Mbit/s |
| Max nodes | 64 (MAC ID 0 to 63) | 99 (MAC ID 1 to 99) |
| Medium | 5-wire cable with network power | RG-6 coax (fiber via repeaters) |
| Topology | Trunk-drop | Bus, tree, star |
| Bus power | Yes (24 V DC, up to 8 A on thick trunk) [Unverified] | No |
| Medium access | CAN arbitration (priority) | Time-slotted, implicit token |
| Determinism | Priority-based, bounded under load analysis | Scheduled slots are deterministic and repeatable |
| Max payload per frame | 8 bytes (fragmentation above) | Up to 510 bytes [Unverified] |
| Redundancy | Not specified at the base level | Dual media |
| Typical roles | Device-level sensors, drives, I/O blocks | Controller-to-controller, high-volume scheduled I/O |
| Configuration | EDS plus scanner tool | EDS plus network scheduling tool and Keeper |
| Safety | CIP Safety | CIP Safety |

### Selection and Migration

**Key Points**

- **DeviceNet** fits device-level networks that benefit from combined power and signal wiring, low per-node cost, and small, frequent messages.
- **ControlNet** fits deterministic cell-level control with larger data volumes, controller interlocking, and redundant media.
- Both share CIP, so device configuration concepts, EDS files, and Assembly-based I/O map directly to EtherNet/IP. This makes migration of the application layer comparatively straightforward. [Inference] The physical network, scanner hardware, and schedule or scan configuration still need to be redesigned.
- Gateways and bridges between DeviceNet or ControlNet and EtherNet/IP allow staged migration.

### Security Considerations

- Neither DeviceNet nor ControlNet provides authentication or encryption of messages. Any node able to transmit can read and write objects it can address, including via Set_Attribute_Single and Reset. [Inference] This holds for the base protocols and most deployments.
- Mitigation relies on physical access control, restricting access to configuration ports such as the ControlNet NAP and the DeviceNet connector, segmentation behind gateways, and monitoring of unexpected explicit messages.
- **CIP Security** is specified for EtherNet/IP, not for DeviceNet or ControlNet, so protection typically sits at the gateway between the plant IT network and the device network. [Unverified] Confirm current scope in ODVA publications.
- Follow IEC 62443 zone and conduit principles when connecting legacy networks to enterprise or cloud systems.

**Conclusion:** DeviceNet and ControlNet apply one shared application model, CIP, to two different transport technologies. DeviceNet uses CAN priority arbitration, compact frames, and bus power to serve the device level at low cost. ControlNet uses CTDMA, a fixed NUT, and guaranteed scheduled slots to serve cell-level control with deterministic timing and optional media redundancy. Engineers who understand identifier or MAC ID assignment, scan time and NUT budgeting, connection setup through the Connection Manager, and EDS-based configuration can design, commission, and troubleshoot both networks and plan their migration toward EtherNet/IP.

**Related Topics**

- EtherNet/IP and CIP Sync (CIP over TCP/UDP, time synchronization)
- CIP Safety and functional safety standards (IEC 61508, ISO 13849)
- CAN, CANopen, and J1939 (the CAN foundation underlying DeviceNet)
- Producer/consumer messaging and Requested Packet Interval tuning
- EDS file authoring and device profile conformance testing
- Network scheduling tools and NUT optimization for ControlNet
- Migration strategies from legacy fieldbuses to Industrial Ethernet
- Industrial network security (IEC 62443, zones and conduits)