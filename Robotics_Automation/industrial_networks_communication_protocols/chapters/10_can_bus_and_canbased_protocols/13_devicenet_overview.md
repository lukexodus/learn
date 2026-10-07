## DeviceNet Overview


### Overview

**DeviceNet** is an industrial device-level network that uses CAN (ISO 11898) for its data link layer and the **Common Industrial Protocol (CIP)** for its application layer. It was developed by Allen-Bradley (Rockwell Automation) in the early 1990s and is now managed by **ODVA** (Open DeviceNet Vendors Association), which publishes the specification (Volume 1: CIP Common Specification, Volume 3: DeviceNet Adaptation of CIP). DeviceNet is also standardized as IEC 61158 Type 2 (CIP) and IEC 62026-3.

Its purpose is to connect low-cost industrial devices (sensors, push-button stations, motor starters, drives, barcode readers, valve manifolds, and simple I/O blocks) directly to controllers such as PLCs, without hardwiring every device to an I/O card. A single trunk cable carries both **data and 24 V DC power** to devices.

**Key Points**

- Physical and data link layers are based on **classical CAN** (not CAN FD), with only three fixed bit rates: **125, 250, and 500 kbit/s**.
- The application layer is **CIP**, an object-oriented model shared with EtherNet/IP and ControlNet.
- Supports up to **64 nodes** (MAC IDs 0 to 63) per network.
- Uses an **11-bit identifier** subdivided into four **message groups** that define priority and function.
- Communication is mainly **master/slave (predefined connection set)**, with alternatives such as peer-to-peer, polled, bit-strobed, change-of-state, and cyclic I/O connections.
- One cable carries signals and power: a 5-conductor cable with CAN_H, CAN_L, V+, V-, and shield.
- Maximum trunk length depends on bit rate and cable type (from about 100 m to 500 m).
- Values noted below are typical; confirm against the current ODVA specification.

---

### Refresher: CAN Fundamentals Used by DeviceNet

- **Bitwise arbitration**: when several nodes transmit at once, the frame with the numerically lowest identifier wins without corruption. DeviceNet assigns identifiers so that message priority follows message group and MAC ID.
- **Dominant/recessive signaling**: a wired-AND bus where dominant (0) overrides recessive (1), the basis for arbitration.
- **Classical CAN payload**: at most 8 data bytes per frame. DeviceNet therefore defines **fragmentation** for larger messages.
- **Error handling**: standard CAN error detection and fault confinement (TEC/REC counters, error-active, error-passive, bus-off) apply.

---

### Protocol Stack

| Layer | DeviceNet Content |
| --- | --- |
| Application | CIP object model, device profiles (Identity, Message Router, DeviceNet, Assembly, Connection objects, and others) |
| Transport / Connection | Connection-based messaging (I/O and explicit), fragmentation |
| Data link | CAN (ISO 11898-1) with DeviceNet identifier allocation |
| Physical | ISO 11898-2 based transceivers, DeviceNet trunk/drop cable, connectors, and power |

**DeviceNet layered model (svg_diagram)**

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 300" width="720" height="300" font-family="monospace" font-size="12">
<title>DeviceNet Layered Model (svg_diagram)</title>
<text x="360" y="22" text-anchor="middle" font-weight="bold">DeviceNet Layered Model (svg_diagram)</text>
<rect x="180" y="40" width="360" height="45" fill="#fdebd0" stroke="#b9770e" />
<text x="360" y="68" text-anchor="middle">Device Profiles / Application Objects</text>
<rect x="180" y="85" width="360" height="45" fill="#d5f5e3" stroke="#1e8449" />
<text x="360" y="113" text-anchor="middle">CIP (objects, services, connections)</text>
<rect x="180" y="130" width="360" height="45" fill="#d6eaf8" stroke="#1f4e9c" />
<text x="360" y="158" text-anchor="middle">DeviceNet Adaptation (message groups, fragmentation)</text>
<rect x="180" y="175" width="360" height="45" fill="#e8daef" stroke="#6c3483" />
<text x="360" y="203" text-anchor="middle">CAN Data Link (ISO 11898-1)</text>
<rect x="180" y="220" width="360" height="45" fill="#fadbd8" stroke="#c0392b" />
<text x="360" y="248" text-anchor="middle">Physical: Trunk/Drop Cable with 24 V Power</text>
</svg>

---

### Physical Layer

#### Cable and Topology

DeviceNet uses a **trunk-line/drop-line** topology: a main trunk cable terminated at both ends, with devices attached through short drop lines or directly on the trunk.

| Element | Description |
| --- | --- |
| **Trunk** | Main bus; terminated with 121 Ω (1%, 1/4 W) resistors between CAN_H and CAN_L at both ends |
| **Drop** | Short branch to a device (up to 6 m each) |
| **Cable** | Thick (round, about 12 mm) or thin (round, about 7 mm) 5-conductor shielded cable, or flat cable |
| **Conductors** | CAN_H (white), CAN_L (blue), V+ (red), V- (black), drain/shield (bare) |
| **Power** | 24 V DC on V+/V-, up to 8 A on thick trunk (application dependent) |

Colors follow ODVA convention: white = CAN_H, blue = CAN_L, red = V+, black = V-.

**Cable segment topology (svg_diagram)**

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 240" width="760" height="240" font-family="monospace" font-size="12">
<title>DeviceNet Trunk and Drop Topology (svg_diagram)</title>
<text x="380" y="20" text-anchor="middle" font-weight="bold">DeviceNet Trunk and Drop Topology (svg_diagram)</text>
<line x1="60" y1="110" x2="700" y2="110" stroke="#000" stroke-width="3" />
<rect x="30" y="98" width="30" height="24" fill="#fadbd8" stroke="#c0392b" />
<text x="45" y="140" text-anchor="middle">121 Ω</text>
<rect x="700" y="98" width="30" height="24" fill="#fadbd8" stroke="#c0392b" />
<text x="715" y="140" text-anchor="middle">121 Ω</text>
<line x1="180" y1="110" x2="180" y2="170" stroke="#000" stroke-width="2" />
<rect x="150" y="170" width="60" height="30" fill="#d6eaf8" stroke="#1f4e9c" />
<text x="180" y="190" text-anchor="middle">Node</text>
<line x1="340" y1="110" x2="340" y2="170" stroke="#000" stroke-width="2" />
<rect x="310" y="170" width="60" height="30" fill="#d6eaf8" stroke="#1f4e9c" />
<text x="340" y="190" text-anchor="middle">Node</text>
<line x1="500" y1="110" x2="500" y2="50" stroke="#000" stroke-width="2" />
<rect x="470" y="30" width="60" height="30" fill="#d5f5e3" stroke="#1e8449" />
<text x="500" y="50" text-anchor="middle">Scanner</text>
<line x1="620" y1="110" x2="620" y2="170" stroke="#000" stroke-width="2" />
<rect x="590" y="170" width="60" height="30" fill="#d6eaf8" stroke="#1f4e9c" />
<text x="620" y="190" text-anchor="middle">Node</text>
<text x="380" y="225" text-anchor="middle">Power supply taps onto trunk V+ / V-</text>
</svg>

#### Bit Rate, Trunk Length, and Drop Limits

| Bit rate | Thick trunk | Thin trunk | Flat trunk | Max cumulative drop length |
| --- | --- | --- | --- | --- |
| 125 kbit/s | 500 m | 100 m | 420 m | 156 m |
| 250 kbit/s | 250 m | 100 m | 200 m | 78 m |
| 500 kbit/s | 100 m | 100 m | 75 m | 39 m |

Figures are typical ODVA values. The maximum length for a given network also depends on the number of nodes, the drop configuration, and the power distribution, so use the specification's design rules.

#### Power Distribution

- Nominal supply is **24 V DC** with a tolerance range at the device of about 11 to 25 V.
- Devices draw power from V+/V- and use an isolated transceiver supply, so the CAN signaling is referenced separately from the load.
- Voltage drop along the trunk must be calculated: the far-end device must still receive the minimum operating voltage.

**Example: Voltage drop estimate**

For a thick trunk with about 5.7 mΩ/m per conductor (loop resistance about 11.4 mΩ/m) and a total current of 3 A at the far end of 100 m:

$$\Delta V = I \times R_{loop} \times L = 3\ \text{A} \times 0.0114\ \Omega/\text{m} \times 100\ \text{m} \approx 3.4\ \text{V}$$

**Output**: about 3.4 V drop, so a 24 V source gives roughly 20.6 V at the far end, still above the minimum. Actual cable resistance varies with cable type, so use the manufacturer's data.

#### Bit Timing

DeviceNet fixes sample points and bit timing recommendations to guarantee interoperability. Nodes must use one of the three rates and the standardized bit-timing segment values (a sample point in the range of roughly 75% to 87.5%, depending on the rate and implementation). The rate is set by DIP switches, rotary switches, software, or **autobaud** (see below).

---

### Identifier Allocation: Message Groups

The 11-bit CAN identifier is split into fields based on **message groups**. The group determines priority: Group 1 has the highest priority, Group 4 the lowest.

| Group | Identifier bits (10 to 0) | Use |
| --- | --- | --- |
| **Group 1** | `0 xxxx` + MAC ID (6 bits) | High-priority I/O messages: message ID in bits 10 to 6 (values 0x0 to 0xF), MAC ID in bits 5 to 0 |
| **Group 2** | `10` + MAC ID (6 bits) + message ID (3 bits) | I/O connection setup and predefined master/slave I/O messages, explicit response |
| **Group 3** | `110` + message ID (3 bits) + MAC ID (6 bits) | Lower-priority messages, explicit messaging, unconnected messaging |
| **Group 4** | `11111` + message ID (6 bits) | Network management: offline connection set, duplicate MAC ID check, communication faulted responses |

Approximate identifier ranges:

| Group | CAN identifier range |
| --- | --- |
| Group 1 | 0x000 to 0x3FF |
| Group 2 | 0x400 to 0x5FF |
| Group 3 | 0x600 to 0x7BF |
| Group 4 | 0x7C0 to 0x7EF |
| Invalid | 0x7F0 to 0x7FF |

**Predefined master/slave connection set (typical)**

| Message | Group | Identifier field pattern | Direction |
| --- | --- | --- | --- |
| Slave I/O change-of-state or cyclic | 1 | 0x000 + ... (msg ID 0xD or 0xE in some sets) + slave MAC ID | Slave to master |
| Slave I/O poll response | 1 | Group 1 message ID 0xF + slave MAC ID | Slave to master |
| Master I/O bit-strobe command | 2 | Group 2 message ID 0x0 + master MAC ID | Master to all slaves |
| Master I/O poll command / change-of-state or cyclic acknowledge | 2 | Group 2 message ID 0x5 + slave MAC ID | Master to slave |
| Group 2 explicit response | 2 | Group 2 message ID 0x3 + slave MAC ID | Slave to master |
| Group 2 explicit request | 2 | Group 2 message ID 0x4 + slave MAC ID | Master to slave |
| Unconnected explicit request | 2 | Group 2 message ID 0x6 | Any |
| Duplicate MAC ID check | 2 | Group 2 message ID 0x7 | Any |

The exact bit patterns and message ID values are defined in the ODVA specification, so use it when implementing an identifier mapper.

Because the MAC ID sits in the least significant bits in some groups and in the more significant position in others, arbitration priority between nodes and message types is set jointly by group, message ID, and MAC ID. Lower MAC IDs win within a message type.

---

### CIP Object Model

DeviceNet is object-oriented. Every device is a collection of **objects**, each with **attributes**, **services**, and **behavior**. Objects are addressed by **Class ID**, **Instance ID**, and **Attribute ID**.

#### Required Objects

| Class ID | Object | Purpose |
| --- | --- | --- |
| 0x01 | **Identity** | Vendor ID, device type, product code, revision, status, serial number, product name |
| 0x02 | **Message Router** | Routes explicit messages to the correct object |
| 0x03 | **DeviceNet** | MAC ID, baud rate, bus-off behavior, allocation information |
| 0x04 | **Assembly** | Groups attributes from several objects into a single data block for I/O messaging |
| 0x05 | **Connection** | Manages I/O and explicit connections |
| 0x08 to 0x0B | Discrete/Analog I/O points | Application data points (varies by profile) |
| 0x0F | Parameter | Configurable parameters and metadata |
| 0x2B | Acknowledge Handler | Handles acknowledgments for I/O connections that require them |

Class IDs are standard CIP values; devices implement the subset required by their device profile.

#### Assembly Object

The **Assembly Object** is the key to efficient I/O: it collects attribute values (for example several discrete inputs and an analog value) into one contiguous byte array that is sent as one I/O message. The assembly instances that a device supports, and their layouts, are defined by the device profile or the manufacturer's EDS file.

**Example: Input assembly for a simple sensor block**

| Byte | Content |
| --- | --- |
| 0 | Discrete inputs 0 to 7 |
| 1 | Discrete inputs 8 to 15 |
| 2 to 3 | Analog input 0 (16-bit, little endian) |

#### Device Profiles

Device profiles define the required objects, assemblies, and behavior for a device class, allowing interoperability among vendors.

| Device type code | Profile |
| --- | --- |
| 0x00 | Generic device |
| 0x02 | AC drive |
| 0x03 | Motor overload |
| 0x04 | Limit switch |
| 0x05 | Inductive proximity switch |
| 0x06 | Photoelectric sensor |
| 0x07 | General purpose discrete I/O |
| 0x09 | Resolver |
| 0x0C | Communications adapter |
| 0x10 | Position controller |
| 0x13 | DC drive |
| 0x15 | Contactor |
| 0x16 | Motor starter |
| 0x18 | Human-machine interface |
| 0x1A | Mass flow controller |
| 0x1B | Pneumatic valve |
| 0x1C | Vacuum pressure gauge |

The list is representative. Consult ODVA for the complete device profile registry.

---

### Communication Model

#### Messaging Types

| Type | Use | Characteristics |
| --- | --- | --- |
| **I/O (implicit) messaging** | Time-critical process data | Connection-based, no protocol overhead in the data field, meaning defined by the mapped assembly |
| **Explicit messaging** | Configuration, diagnostics, parameter access | Request/response with Class/Instance/Attribute addressing, includes service codes |

#### I/O Connection Types

| Connection type | Behavior |
| --- | --- |
| **Polled** | Master sends a poll command (with output data) to each slave in turn, and each slave replies with its input data |
| **Bit-strobed** | Master sends a single 8-byte broadcast with one bit per node (addressed by MAC ID); each addressed slave replies with up to 8 bytes of input data |
| **Change-of-state (COS)** | Slave sends data when inputs change (with a heartbeat), and the master may acknowledge |
| **Cyclic** | Slave sends data at a fixed, configured interval |
| **Strobe/poll combinations** | Slaves may support multiple connection types simultaneously |

**Polled I/O exchange**

```mermaid
sequenceDiagram
    participant M as Master (Scanner)
    participant S1 as Slave 1
    participant S2 as Slave 2
    M->>S1: Poll command (outputs, Group 2)
    S1-->>M: Poll response (inputs, Group 1)
    M->>S2: Poll command (outputs, Group 2)
    S2-->>M: Poll response (inputs, Group 1)
    Note over M,S2: Scan cycle repeats
```

#### Explicit Messaging Format

An explicit message begins with a header and contains a service code and path:

| Field | Description |
| --- | --- |
| Header byte | Fragmentation flag, XID (transaction ID), MAC ID of source |
| Service code | For example 0x0E = Get_Attribute_Single, 0x10 = Set_Attribute_Single, 0x4B = Allocate_Master/Slave_Connection_Set |
| Class ID | Target class |
| Instance ID | Target instance |
| Attribute ID | Target attribute (for attribute services) |
| Data | Payload (for set/request) |

Response frames use the service code with bit 7 set (for example 0x8E for a Get_Attribute_Single response). Error responses use service 0x94 with a general status and additional status code.

**Example: Read the Identity object vendor ID (Class 0x01, Instance 1, Attribute 1) from MAC ID 5**



```
Request  (Group 2 explicit request, MAC 5):   XID/MAC 00 | 0E 01 01 01
Response (Group 2 explicit response, MAC 5):  XID/MAC 00 | 8E 01 00
```

The exact header byte layout and the identifier bit pattern follow the ODVA specification, so the representation above is simplified. A response with service 0x8E carries the attribute value, in this illustration a 16-bit vendor ID (low byte first).

#### Fragmentation

Because CAN carries at most 8 bytes, messages longer than 8 bytes are **fragmented**. In DeviceNet, the first data byte of each fragment is a fragmentation header; the remaining 7 bytes carry payload. Fragment types are first, middle, last, and acknowledge, and a fragment counter detects loss. Explicit messages use this scheme for large payloads, and I/O connections can use it for long assemblies.

```mermaid
flowchart TD
    A[Message longer than 7 bytes] --> B[Split into 7-byte fragments]
    B --> C[First fragment: type = first, count = 0]
    C --> D[Middle fragments: type = middle, count increments]
    D --> E[Last fragment: type = last]
    E --> F[Receiver reassembles and checks counter]
    F --> G{Acknowledge required?}
    G -- Yes --> H[Send fragment acknowledge]
    G -- No --> I[Message complete]
    H --> I
```

---

### Network Startup and Connection Establishment

#### Power-Up and Duplicate MAC ID Detection

1. Node powers up and determines its **MAC ID** (switches or software) and baud rate.
2. The node sends a **Duplicate MAC ID Check** message (Group 2, message ID 0x7), two times.
3. If another node responds (it already uses that MAC ID), the new node enters the **communication-faulted** state and does not join the network.
4. If no response is received, the node goes **online** and is available for connections.

This protocol ensures no two nodes operate with the same MAC ID, which would otherwise cause data collisions.

#### Establishing Master/Slave Connections (Predefined Connection Set)

1. The master (scanner) sends an **Allocate** request (service 0x4B) to the slave's DeviceNet Object through the **Unconnected Message Manager (UCMM)** or the Group 2 unconnected port.
2. The request specifies which I/O connection types (explicit, polled, bit-strobed, COS/cyclic) the master wants to use.
3. The slave configures its Connection Object instances and replies with a success response.
4. I/O data exchange begins. Timeouts are supervised through the connection's **Expected Packet Rate (EPR)**: if no message arrives within the timeout period (EPR multiplied by the timeout multiplier), the connection times out and the slave falls back to a safe or configured state.

#### Autobaud

Some devices support **autobaud detection**: the device listens (without transmitting) at each supported baud rate until it receives valid CAN traffic, then adopts that rate. Because it must not disturb a live network by transmitting at the wrong rate, autobaud must remain in listen-only behavior until a valid frame is observed. At least one node on the network must have a fixed baud rate.

---

### Configuration Files

#### EDS (Electronic Data Sheet)

An **EDS** file is an ASCII, INI-style description of a device's identity, parameters, supported I/O connections, and assembly layouts. Network configuration tools (for example RSNetWorx for DeviceNet) use EDS files to configure the scanner's scan list and map data.

**Example: EDS excerpt**

```ini
[File]
DescText = "Discrete I/O Block";
CreateDate = 01-15-2024;
EDSRevision = 1.1;

[Device]
VendCode = 1234;
VendName = "Example Vendor";
ProdType = 7;
ProdTypeStr = "General Purpose Discrete I/O";
ProdCode = 42;
MajRev = 1;
MinRev = 1;
ProdName = "Example 16-In Block";

[IO_Info]
Default = 0x0001;
PollInfo = 0x0001, 1, 1;
Input1 = 3, 0, 0x0001, "Inputs and Analog", 6, "20 04 24 64 30 03", 0x0001;
```

Field values here are illustrative. The exact EDS keywords and formats are defined in the CIP specification.

#### Scanner Scan List

The master's **scan list** defines, per slave: MAC ID, connection type (polled, strobed, COS, cyclic), input and output sizes (bytes), the expected packet rate, and the mapping of data into the controller's memory. This must match the slave's assembly configuration, and a mismatch is a leading cause of connection failures.

---

### Error Handling and Diagnostics

DeviceNet uses standard CAN error detection plus application-level supervision:

| Mechanism | Behavior |
| --- | --- |
| CAN error frames | CRC, form, stuff, ACK, bit errors detected by the CAN controller |
| Bus-off handling | Configured through the DeviceNet Object's bus-off interrupt (BOI) attribute: either hold in bus-off, or reset the CAN controller automatically |
| Connection timeout | I/O connection times out when no message arrives within the EPR-based timeout |
| Duplicate MAC ID | Node stays offline (communication-faulted) |
| Identity/Status | Identity Object status bits (owned, configured, minor/major recoverable and unrecoverable faults) |
| Module and network status LEDs | Standardized LED indications |

**Standard status LEDs**

| LED | State | Meaning |
| --- | --- | --- |
| **Module status (MS)** | Off | No power |
|  | Green | Device operational |
|  | Flashing green | Device in standby |
|  | Flashing red | Minor recoverable fault |
|  | Red | Unrecoverable fault |
| **Network status (NS)** | Off | Not online, or no power |
|  | Flashing green | Online, no connections established |
|  | Green | Online, connections established |
|  | Flashing red | One or more I/O connections timed out |
|  | Red | Critical link failure (duplicate MAC ID or bus-off) |

Behavior varies slightly by vendor, so check the device manual.

---

### Performance and Scan Time

DeviceNet's determinism depends on the connection type and the number of nodes. For polled I/O, the scan time grows with the number of slaves:

$$T_{scan} \approx \sum_{i=1}^{n} \left( t_{poll,i} + t_{resp,i} + t_{gap} \right)$$

where $t_{poll,i}$ and $t_{resp,i}$ are the frame times of the poll command and response for slave $i$, and $t_{gap}$ is the inter-frame overhead and controller processing.

**Example: 20 polled slaves, 8 bytes each way, 500 kbit/s**

A base-format CAN frame with 8 data bytes has a worst-case length of about 135 bit times (270 µs at 500 kbit/s), and typically fewer bits without worst-case stuffing (around 110 bits, roughly 220 µs). Using the worst-case value for the estimate:

$$T_{scan} \approx 20 \times (270 + 270)\ \mu s = 10.8\ ms$$

**Output**: about 10.8 ms per poll cycle, excluding scanner processing overhead. At 125 kbit/s the same exchange takes four times longer, about 43 ms. Real scanner cycles are longer because of processing and explicit messaging, so measure with a network analyzer.

**Guidance**

- Use **change-of-state** for sparse, event-driven inputs to save bandwidth.
- Use **cyclic** connections for regular analog data.
- Use **bit-strobe** for many simple sensors that only need a few bits each.
- Keep bus load moderate and reserve headroom for explicit messaging and error recovery.

---

### Comparison with Related Networks

| Aspect | DeviceNet | CANopen | J1939 | EtherNet/IP |
| --- | --- | --- | --- | --- |
| Data link | CAN (11-bit) | CAN (11-bit) | CAN (29-bit) | Ethernet |
| Application layer | CIP | CiA 301 | SAE J1939 | CIP |
| Bit rates | 125, 250, 500 kbit/s | 10 kbit/s to 1 Mbit/s | 250 or 500 kbit/s | 10 Mbit/s to 1 Gbit/s |
| Max nodes | 64 | 127 | 254 addresses | Practically unlimited |
| Power on cable | Yes (24 V DC) | No (standard) | Vehicle power, separate | Optional (PoE variants) |
| Configuration files | EDS | EDS / DCF | None standard | EDS |
| Governing body | ODVA | CiA | SAE | ODVA |

Figures are typical for orientation.

---

### Implementation Examples

#### Linux SocketCAN: Observing DeviceNet Traffic

```bash
sudo ip link set can0 type can bitrate 500000
sudo ip link set can0 up
candump can0
```

**Output** (illustrative):



```
  can0  3C5   [2]  01 02
  can0  405   [2]  00 00
  can0  3C5   [2]  01 03
```

Group 1 identifiers in the 0x3xx region often carry slave I/O responses, while Group 2 identifiers (0x4xx to 0x5xx) carry master commands, but the mapping depends on the message ID and MAC ID, so decode identifiers using the field definitions above.

#### C: Decoding a DeviceNet CAN Identifier

```c
#include <stdint.h>
#include <stdio.h>

void decode_devicenet_id(uint16_t id)
{
    if (id <= 0x3FF) {                       /* Group 1 */
        uint8_t msg_id = (id >> 6) & 0x0F;
        uint8_t mac    = id & 0x3F;
        printf("Group 1: msg_id=0x%X mac=%u\n", msg_id, mac);
    } else if (id <= 0x5FF) {                /* Group 2 */
        uint8_t mac    = (id >> 3) & 0x3F;
        uint8_t msg_id = id & 0x07;
        printf("Group 2: mac=%u msg_id=%u\n", mac, msg_id);
    } else if (id <= 0x7BF) {                /* Group 3 */
        uint8_t msg_id = (id >> 6) & 0x07;
        uint8_t mac    = id & 0x3F;
        printf("Group 3: msg_id=%u mac=%u\n", msg_id, mac);
    } else if (id <= 0x7EF) {                /* Group 4 */
        uint8_t msg_id = id & 0x3F;
        printf("Group 4: msg_id=0x%02X\n", msg_id);
    } else {
        printf("Invalid identifier\n");
    }
}

int main(void)
{
    decode_devicenet_id(0x3C5);   /* Group 1 */
    decode_devicenet_id(0x405);   /* Group 2 */
    return 0;
}
```

**Output**



```
Group 1: msg_id=0xF mac=5
Group 2: mac=0 msg_id=5
```

The bit positions follow the four-group layout in the identifier table above. Confirm against the specification before using this in a product.

#### Python: Simple Identifier Classifier

```python
def group_of(can_id: int) -> str:
    if can_id <= 0x3FF: return "Group 1 (high-priority I/O)"
    if can_id <= 0x5FF: return "Group 2 (master I/O, explicit)"
    if can_id <= 0x7BF: return "Group 3 (explicit, unconnected)"
    if can_id <= 0x7EF: return "Group 4 (network management)"
    return "Invalid"

for cid in (0x3C5, 0x405, 0x685, 0x7C5):
    print(hex(cid), "->", group_of(cid))
```

**Output**



```
0x3c5 -> Group 1 (high-priority I/O)
0x405 -> Group 2 (master I/O, explicit)
0x685 -> Group 3 (explicit, unconnected)
0x7c5 -> Group 4 (network management)
```

---

### Design and Installation Guidelines

1. **Plan the topology**: one trunk, terminated with 121 Ω at both ends only, and keep drops within their length limits.
2. **Select the baud rate from the required trunk length**: 125 kbit/s for long runs, 500 kbit/s for short, fast networks.
3. **Calculate the power budget** and voltage drop for the whole trunk, and add supplies (with proper diode isolation or taps) where needed.
4. **Assign MAC IDs deliberately**: lower MAC IDs have higher arbitration priority within a message type, and the scanner is often set to MAC ID 0.
5. **Use the shielding and grounding scheme** in the specification, grounding the shield at a single point to avoid ground loops.
6. **Register EDS files** in the configuration tool and verify that the scan list matches each slave's assembly sizes.
7. **Choose connection types by traffic pattern**: COS or cyclic for efficiency, polled for deterministic scans.
8. **Configure timeouts and fail-safe states** so outputs go to a defined state on connection loss.
9. **Monitor bus health**: check error counters, LEDs, and scan times during commissioning, and keep spare capacity.
10. **Consider migration**: modern designs often use EtherNet/IP with the same CIP objects, and gateways or linking devices connect DeviceNet segments to it.

---

### Troubleshooting

| Symptom | Likely cause | Action |
| --- | --- | --- |
| NS LED solid red | Duplicate MAC ID or bus-off | Change the MAC ID; check wiring, termination, and baud rate |
| NS LED flashing red | I/O connection timeout | Check cabling, scan list, and EPR/timeout settings |
| Nodes not seen by scanner | Wrong baud rate or MAC ID, or missing termination | Verify baud rate on all nodes; measure about 60 Ω between CAN_H and CAN_L with power off |
| Scanner reports size mismatch | Scan list input/output sizes do not match the slave's assembly | Correct the sizes from the EDS or manual |
| Intermittent dropouts | Voltage drop, noise, or excessive drop length | Recalculate power, improve shielding, shorten drops |
| Bus-off events | Physical-layer fault or baud-rate mismatch | Inspect cabling; check transceivers and bit timing |
| Slow scan time | Too many polled slaves or low baud rate | Use COS/cyclic connections; raise baud rate if the trunk length allows |
| Device not responding to explicit messages | Wrong service, class, instance, or attribute | Verify the addressing against the EDS and CIP objects |

**Diagnostic techniques**

1. Measure DC resistance between CAN_H and CAN_L (about 60 Ω with both terminators).
2. Measure V+ to V- at each device to detect voltage drop.
3. Capture traffic with a DeviceNet-aware analyzer and inspect MAC IDs, message groups, and error frames.
4. Use the Identity and DeviceNet objects to read the device status, baud rate, and MAC ID.
5. Review scanner diagnostics for per-slave status and connection state.

---

**Conclusion**

DeviceNet combines classical CAN signaling, a trunk/drop cable that also carries 24 V power, and the object-oriented CIP application layer to network low-cost industrial devices. Its four message groups set arbitration priority, its predefined master/slave connection set simplifies startup, and its polled, strobed, change-of-state, and cyclic I/O connections let designers match communication to traffic patterns. Interoperability rests on EDS files, standard device profiles, and the Assembly object. Although newer installations often prefer Ethernet-based CIP networks, DeviceNet remains widely deployed and is supported by gateways and scanners that bridge it into modern control systems.

**Related Topics**

- Common Industrial Protocol (CIP) object model and services
- EtherNet/IP and CIP over Ethernet
- ControlNet and CIP Sync
- CIP Safety and DeviceNet Safety
- DeviceNet physical layer: cabling, connectors, and power design
- CAN arbitration and bit stuffing
- CAN bit timing and baud rate configuration
- EDS files and network configuration tools
- DeviceNet gateways and linking devices to EtherNet/IP
- CANopen architecture and Object Dictionary
- SAE J1939 and NMEA 2000