## EtherNet/IP Implicit I/O Messaging over UDP


### Introduction

Implicit I/O messaging is the mechanism EtherNet/IP uses to exchange cyclic, time-sensitive process and control data between devices, such as a PLC scanner and a remote I/O adapter or drive. Data is sent as connected UDP datagrams, identified by connection ID rather than by a service and path in each packet, and is delivered on a producer/consumer basis. The term "implicit" reflects that the meaning of the data is defined in advance when the connection is established, so the packets carry no per-message addressing of objects or attributes.

**Refresher: Common Industrial Protocol (CIP).** CIP is an object-oriented, media-independent application protocol defining objects, services, and device profiles. It distinguishes explicit messaging (request/response) from implicit messaging (cyclic I/O).

**Refresher: Forward_Open.** Forward_Open (service code 0x54) is a Connection Manager service, sent to Class 0x06, Instance 1, that establishes a CIP connection by negotiating connection IDs, packet intervals, data sizes, and the assembly paths involved.

**Refresher: Common Packet Format (CPF).** CPF is the EtherNet/IP structure that organizes a payload as a 16-bit item count followed by type/length/data items. All multi-byte fields in EtherNet/IP encapsulation and CPF are little-endian.

### Key Points

- Implicit I/O uses **UDP port 2222** and carries **no 24-byte encapsulation header**, only CPF items
- Connections are created by **Forward_Open** over an explicit TCP session (or UDP unconnected messaging) and torn down with **Forward_Close** or by timeout
- Each connection is **unidirectional per direction**: an **O→T** (originator to target) connection and a **T→O** (target to originator) connection, each with its own connection ID, RPI, and size
- Data is exchanged as **Assembly Object** instances (input, output, and configuration assemblies)
- **Transport Class 0** (no sequence count) and **Class 1** (16-bit sequence count) are the implicit classes
- Trigger types are **cyclic**, **change of state (COS)**, and **application-triggered**
- T→O data may be **unicast** or **multicast**; O→T data is typically unicast
- Loss detection relies on the **Connection Timeout Multiplier** applied to the RPI, not on retransmission

### Architecture Overview

```mermaid
flowchart LR
    subgraph ORIG["Originator - Scanner / PLC"]
        OA["Output Image"]
        IA["Input Image"]
    end
    subgraph TGT["Target - Adapter / Drive"]
        CA["Consuming Assembly - O to T"]
        PA["Producing Assembly - T to O"]
    end
    OA -- "UDP 2222 - unicast - O to T" --> CA
    PA -- "UDP 2222 - multicast or unicast - T to O" --> IA
```

Naming convention used in EtherNet/IP:

| Term | Meaning |
| --- | --- |
| Originator (O) | Device that initiates the connection (usually a scanner or controller) |
| Target (T) | Device that receives the Forward_Open (usually an adapter, drive, or I/O block) |
| O→T | Data flowing from originator to target (typically outputs) |
| T→O | Data flowing from target to originator (typically inputs and status) |
| Producer | Device sending data identified by a connection ID |
| Consumer | Device(s) receiving data for that connection ID |

### Connection Establishment

Implicit connections are set up through the following steps:

1. The originator opens a TCP connection to the target on port 44818 and issues **RegisterSession**.
2. The originator sends **Forward_Open** inside SendRRData, addressed to the Connection Manager.
3. The Forward_Open request includes the desired parameters for both directions, the transport class/trigger, and a connection path.
4. The target validates the request (electronic key, assembly instances, sizes, resources) and replies with the actual connection IDs and the actual packet intervals (APIs).
5. Both sides begin producing and consuming UDP datagrams on port 2222.
6. The TCP session may remain open for explicit messaging or be closed; the implicit connection persists independently of it.

```mermaid
sequenceDiagram
    participant O as Originator
    participant T as Target
    O->>T: TCP 44818 - RegisterSession
    T-->>O: Session Handle
    O->>T: SendRRData - Forward_Open (Class 0x06, Inst 1)
    T-->>O: Forward_Open Reply (O to T ID, T to O ID, APIs)
    Note over O,T: Implicit connection is now active
    loop Every RPI
        O->>T: UDP 2222 - output data (Sequenced Address + Connected Data)
        T->>O: UDP 2222 - input data (Sequenced Address + Connected Data)
    end
    O->>T: SendRRData - Forward_Close
    T-->>O: Forward_Close Reply
```

#### Forward_Open Request Fields

| Field | Size (bytes) | Description |
| --- | --- | --- |
| Priority/Time_tick | 1 | Timing for the unconnected message |
| Time-out_ticks | 1 | Timeout for the unconnected message |
| O→T Network Connection ID | 4 | Connection ID the originator proposes for O→T (target may assign) |
| T→O Network Connection ID | 4 | Connection ID the originator proposes for T→O |
| Connection Serial Number | 2 | Unique number per connection from this originator |
| Originator Vendor ID | 2 | Vendor ID of the originator |
| Originator Serial Number | 4 | Serial number of the originator |
| Connection Timeout Multiplier | 1 | Encoded multiplier applied to the RPI |
| Reserved | 3 | Must be 0 |
| O→T RPI | 4 | Requested Packet Interval in microseconds |
| O→T Network Connection Parameters | 2 (or 4 for Large Forward_Open) | Type, priority, size, fixed/variable |
| T→O RPI | 4 | Requested Packet Interval in microseconds |
| T→O Network Connection Parameters | 2 (or 4) | Type, priority, size, fixed/variable |
| Transport Class/Trigger | 1 | Direction, production trigger, transport class |
| Connection Path Size | 1 | Size in 16-bit words |
| Connection Path | variable | Electronic key, configuration, and I/O assembly paths |

The combination of **Connection Serial Number, Originator Vendor ID, and Originator Serial Number** forms the **connection triad**, which uniquely identifies the connection.

#### Network Connection Parameters

The 16-bit parameter word (standard Forward_Open, service 0x54) is laid out as follows:

| Bits | Field | Values |
| --- | --- | --- |
| 0-8 | Connection Size | Maximum size in bytes of the data (up to 511; larger sizes use Large Forward_Open, service 0x5B, with a 32-bit parameter word) |
| 9 | Fixed/Variable | 0 = fixed size, 1 = variable size |
| 10-11 | Priority | 0 = Low, 1 = High, 2 = Scheduled, 3 = Urgent |
| 13-14 | Connection Type | 0 = Null, 1 = Multicast, 2 = Point-to-point |
| 15 | Redundant Owner | Indicates a redundant-owner connection |

#### Transport Class/Trigger Byte

| Bits | Field | Meaning |
| --- | --- | --- |
| 0-3 | Transport Class | 0 = Class 0, 1 = Class 1, 2 and 3 = explicit connected classes |
| 4-6 | Production Trigger | 0 = Cyclic, 1 = Change of State, 2 = Application-triggered |
| 7 | Direction | 0 = Client (originator produces), 1 = Server |

#### Connection Path

The path typically has this structure:

| Segment | Encoding Example | Purpose |
| --- | --- | --- |
| Electronic Key (optional but recommended) | `34 04 <VendorID> <DeviceType> <ProductCode> <Major/Minor Rev>` | Ensures the target matches the expected identity |
| Configuration Assembly | `20 04 24 <cfg>` | Class 0x04, instance for configuration data |
| Consuming (O→T) Assembly | `2C <out>` (connection point) | Assembly the target consumes |
| Producing (T→O) Assembly | `2C <in>` (connection point) | Assembly the target produces |

Class 0x04 is the Assembly Object. Connection point segments (0x2C) reference the assembly instance directly. The exact ordering and use of segments follow the target's EDS file and specification requirements.

### Implicit I/O Packet Format (UDP 2222)

Each UDP datagram to port 2222 contains a CPF structure without an encapsulation header:

| Field | Size (bytes) | Description |
| --- | --- | --- |
| Item Count | 2 | Normally 2 |
| Address Item Type ID | 2 | 0x8002 (Sequenced Address Item) |
| Address Item Length | 2 | 8 |
| Connection ID | 4 | Network connection ID for this direction |
| Encapsulation Sequence Number | 4 | Incremented per packet by the producer |
| Data Item Type ID | 2 | 0x00B1 (Connected Data Item) |
| Data Item Length | 2 | Length of the data that follows |
| CIP Sequence Count | 2 | Present only for Class 1 |
| I/O Data | variable | Assembly data (may begin with a 32-bit Run/Idle header) |

```mermaid
flowchart LR
    A["Item Count 2 B"] --> B["Type 0x8002 2 B"] --> C["Length 8 - 2 B"] --> D["Connection ID 4 B"] --> E["Seq Number 4 B"] --> F["Type 0x00B1 2 B"] --> G["Length 2 B"] --> H["CIP Seq Count 2 B - Class 1 only"] --> I["Run/Idle Header 4 B - O to T"] --> J["I/O Data"]
```

Two distinct sequence numbers exist and should not be confused:

| Sequence | Scope | Purpose |
| --- | --- | --- |
| Encapsulation (Sequenced Address) sequence number | 32-bit, in the address item | Ordering at the encapsulation/transport level |
| CIP sequence count | 16-bit, in the data item (Class 1 only) | Application-level duplicate and order detection |

#### Run/Idle Header

For O→T connections, the data typically begins with a **32-bit Run/Idle header** where bit 0 indicates run mode (1) or idle mode (0). In Idle mode, the target commonly forces outputs to a configured idle state. The T→O direction generally omits the Run/Idle header unless the connection is configured to include it [Inference: behavior is device- and connection-type-dependent; confirm in the target's EDS and manual].

### Transport Classes for Implicit I/O

| Feature | Class 0 | Class 1 |
| --- | --- | --- |
| Sequence count in data item | No | Yes (16-bit) |
| Acknowledgment | None | None |
| Duplicate detection | No | Yes |
| Typical use | Simple, tolerant data streams and multicast where duplicates are harmless | Standard I/O connections in most scanners |

Neither class uses acknowledgments or retransmissions. A lost datagram is simply replaced by the next scheduled one.

### Trigger Types

| Trigger | Behavior |
| --- | --- |
| Cyclic | Producer sends every RPI, regardless of data change |
| Change of State (COS) | Producer sends on data change, plus a periodic heartbeat; the RPI acts as a minimum production inhibit interval [Inference: exact semantics depend on the inhibit time and implementation] |
| Application-triggered | The application decides when to produce; a maximum interval still applies |

### Timing: RPI, API, and Timeout

**Requested Packet Interval (RPI)** is the update period the originator asks for. The target replies with the **Actual Packet Interval (API)**, the period it can achieve, which may differ from the RPI depending on the device's capability.

The consumer's inactivity watchdog is derived as:

$$T_{timeout} = \text{API} \times 2^{\text{Timeout Multiplier Code}+2}$$

where the encoded multiplier code 0 to 7 corresponds to multipliers of 4, 8, 16, 32, 64, 128, 256, and 512. If no valid packet arrives for the connection within this window, the connection is considered timed out, and the consumer closes it and typically triggers a fault or fail-safe output state.

**Worked example.** With an API of 10 ms and a multiplier code of 0 (multiplier 4):

$$T_{timeout} = 10\ \text{ms} \times 4 = 40\ \text{ms}$$

This means roughly three consecutive lost or delayed packets are tolerated before the connection times out.

Design guidance:

- Choose the RPI to meet the process response requirement, not simply the fastest value supported
- Aggregate bandwidth grows with the number of connections and shorter RPIs; verify that both the network and the device connection limits are respected
- Setting the multiplier too low makes the connection sensitive to jitter; setting it too high delays fault detection

### Bandwidth Estimation

For a single I/O connection producing $n$ bytes of payload every RPI:

$$\text{Frame size} \approx 14 + 20 + 8 + 2 + 2 + 2 + 4 + 4 + 2 + 2 + 2 + n + 4$$

where the terms represent Ethernet header, IP header, UDP header, CPF item count, sequenced address type and length, connection ID, sequence number, data item type and length, CIP sequence count, and Ethernet FCS (with the run/idle header adding 4 more bytes for O→T). Simplifying, the fixed overhead is about 60 bytes per packet, before preamble and inter-frame gap.

$$\text{Bandwidth (bit/s)} = \frac{8 \times (\text{Frame size} + 20)}{\text{RPI (s)}}$$

The extra 20 bytes account for the preamble, start-of-frame delimiter, and inter-frame gap.

**Worked example.** A 32-byte input image at an RPI of 10 ms in one direction:

$$\text{Frame size} \approx 60 + 32 = 92\ \text{bytes}$$



$$\text{Bandwidth} = \frac{8 \times 112}{0.010} = 89{,}600\ \text{bit/s} \approx 90\ \text{kbit/s}$$

This is an estimate; it excludes the reverse-direction traffic, explicit messages, and any VLAN tag (4 bytes) [Inference: exact overhead depends on options in use].

### Unicast and Multicast Delivery

| Mode | Description | Considerations |
| --- | --- | --- |
| Point-to-point (unicast) | Packet sent directly to the consumer's IP | Simple; one packet per consumer |
| Multicast | Packet sent to a multicast group address; multiple consumers may join | Efficient for one producer to many consumers; requires IGMP handling |

**Multicast address selection.** The target derives the T→O multicast address from its TCP/IP Interface Object multicast configuration. By default, addresses are drawn from the range beginning at 239.192.1.0. The address is returned to the originator in the Forward_Open reply using a **Sockaddr Info item (0x8001)**, and the originator joins the group with an IGMP membership report.

**Switch behavior.** Without **IGMP snooping**, a managed or unmanaged switch floods multicast to every port. With snooping, an **IGMP querier** must be active on the segment, or group memberships age out and traffic may stop [Inference: exact aging behavior varies by switch vendor and firmware].

Multiple originators may listen to one T→O multicast stream (**listen-only** or **input-only** connections). A listen-only connection depends on another **owner** connection for the same producer to exist; if the owner closes, the listen-only connection typically closes as well.

| Connection Ownership | Description |
| --- | --- |
| Exclusive Owner | Sole originator of outputs; its connection defines the outputs and configuration |
| Input Only | Consumes inputs without controlling outputs; does not send a meaningful output payload (heartbeat assembly) |
| Listen Only | Joins an existing multicast T→O stream owned by another originator |

### Example

**Example: Byte-level Class 1 output packet (O→T)**

Assume connection ID 0x11223344, encapsulation sequence 5, CIP sequence 5, and a 4-byte output payload `0xAA 0xBB 0xCC 0xDD`, with a Run/Idle header indicating Run:

```plaintext
02 00                    Item Count = 2
02 80                    Type ID = 0x8002 (Sequenced Address)
08 00                    Length = 8
44 33 22 11              Connection ID = 0x11223344
05 00 00 00              Encapsulation Sequence Number = 5
B1 00                    Type ID = 0x00B1 (Connected Data)
0E 00                    Length = 14 (2 CIP seq + 4 run/idle + 4 data ... see note)
05 00                    CIP Sequence Count = 5
01 00 00 00              Run/Idle Header (bit 0 = Run)
AA BB CC DD              Output data
```

For the payload above, the data item contains 2 (CIP sequence) + 4 (Run/Idle) + 4 (data) = 10 bytes, so the correct length field is `0A 00`. The value shown in the annotated listing should be read with that correction; when constructing packets, compute the Length from the actual data item contents.

**Example: Python UDP consumer that parses implicit I/O packets**

```python
import socket
import struct

IO_PORT = 2222

def parse_implicit(datagram, class1=True):
    """Parse an EtherNet/IP implicit I/O datagram (no encapsulation header)."""
    off = 0
    (item_count,) = struct.unpack_from("<H", datagram, off)
    off += 2
    result = {"items": item_count}
    for _ in range(item_count):
        type_id, length = struct.unpack_from("<HH", datagram, off)
        off += 4
        item = datagram[off:off + length]
        off += length
        if type_id == 0x8002:                      # Sequenced Address Item
            conn_id, enc_seq = struct.unpack("<II", item)
            result["connection_id"] = conn_id
            result["enc_seq"] = enc_seq
        elif type_id == 0x00B1:                    # Connected Data Item
            if class1:
                (result["cip_seq"],) = struct.unpack_from("<H", item, 0)
                result["data"] = item[2:]
            else:
                result["data"] = item
    return result

sock = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
sock.bind(("0.0.0.0", IO_PORT))
sock.settimeout(1.0)

last_seq = None
while True:
    try:
        pkt, addr = sock.recvfrom(1500)
    except socket.timeout:
        print("No I/O packets within the watchdog window")
        continue
    info = parse_implicit(pkt)
    # 16-bit sequence comparison with wraparound
    if last_seq is not None and ((info["cip_seq"] - last_seq) & 0xFFFF) == 0:
        continue  # duplicate, discard
    last_seq = info["cip_seq"]
    print(addr[0], hex(info["connection_id"]), info["cip_seq"], info["data"].hex())
```

**Output**

```plaintext
192.168.1.10 0x55667788 41 0100ff00
192.168.1.10 0x55667788 42 0100ff00
192.168.1.10 0x55667788 43 0100fe00
```

Output values are illustrative; actual connection IDs, sequence counts, and data depend on the device and connection. This sketch does not perform Forward_Open itself and assumes the connection was established by another originator (for example, a listen-only capture on a multicast T→O stream). On a real network, the receiving host must also join the multicast group and permit inbound UDP 2222 through its firewall.

### Assembly Objects and Data Mapping

The **Assembly Object (Class 0x04)** collects attributes from other objects into a single block for efficient transfer.

| Assembly Role | Direction | Typical Content |
| --- | --- | --- |
| Output (consuming) assembly | O→T | Commands, setpoints, digital outputs |
| Input (producing) assembly | T→O | Status, feedback, digital inputs, analog values |
| Configuration assembly | Sent once in Forward_Open data segment | Device parameters applied at connection time |
| Heartbeat assembly | O→T (Input Only / Listen Only) | Zero-length or minimal data used to keep a connection valid |

Assembly layouts, sizes, and instance numbers are device-specific and are documented in the device manual and **EDS file**. Mismatched sizes are a common cause of Forward_Open rejection.

### Connection Failure and Recovery

| Event | Typical Result |
| --- | --- |
| Consumer receives no packet within the timeout window | Connection timed out; consumer flags a fault |
| Producer detects consumer loss (O→T timeout at target) | Target moves outputs to the configured fault or idle state and closes the connection |
| Originator reconnect | Originator repeats Forward_Open (often after a retry delay) |
| Forward_Open rejected | Reply contains a general status of 0x01 with an extended status code identifying the cause |

Common Forward_Open extended status codes for connection failures:

| General Status | Extended Status | Meaning |
| --- | --- | --- |
| 0x01 | 0x0100 | Connection in use or duplicate Forward_Open |
| 0x01 | 0x0103 | Transport class and trigger combination not supported |
| 0x01 | 0x0106 | Ownership conflict (another exclusive owner exists) |
| 0x01 | 0x0107 | Target connection not found (on Forward_Close) |
| 0x01 | 0x0111 | RPI not supported |
| 0x01 | 0x0113 | Out of connections |
| 0x01 | 0x0114 | Vendor ID or product code mismatch |
| 0x01 | 0x0115 | Product type mismatch |
| 0x01 | 0x0116 | Revision mismatch |
| 0x01 | 0x0117 | Invalid produced or consumed application path |
| 0x01 | 0x0118 | Invalid or inconsistent configuration application path |
| 0x01 | 0x0315 | Invalid segment type in path |

Code meanings are drawn from common ODVA extended status assignments; confirm against the current CIP specification and the target's documentation, as vendors may report additional codes.

### Quality of Service and Network Design

| Practice | Rationale |
| --- | --- |
| Use full-duplex switched Ethernet | Eliminates collisions and contention |
| Mark I/O with DSCP (Scheduled 47, High 43 by default in the CIP QoS Object) and 802.1p | Prioritizes implicit traffic over explicit and background traffic |
| Enable IGMP snooping with a querier | Constrains multicast |
| Limit devices per VLAN or segment | Reduces broadcast and multicast load |
| Avoid unmanaged switches in multicast-heavy systems | Unmanaged switches flood multicast |
| Set RPI conservatively | Prevents adapter CPU and network overload |
| Use DLR or PRP for redundancy where required | Maintains I/O during single link failures |

QoS behavior depends on switch configuration and whether the network honors DSCP or 802.1p marking.

### Security Considerations

- Standard implicit I/O is **unauthenticated and unencrypted**; an attacker on the same network can inject or spoof UDP 2222 packets if the connection ID and sequence values can be observed or guessed
- **CIP Security** protects implicit I/O with **DTLS** over UDP; establishment of the secure connection occurs alongside Forward_Open protected by TLS on the explicit channel
- Restrict UDP 2222 to known scanner and adapter IP addresses through firewalls or access control lists, and segment I/O networks from enterprise networks
- Use passive monitoring or industrial intrusion detection to detect unexpected connection IDs or sources
- UDP source addresses can be spoofed, so network-layer controls should not be treated as authentication

### Troubleshooting with Wireshark

| Goal | Filter |
| --- | --- |
| Implicit I/O traffic | `udp.port == 2222` |
| Forward_Open requests and replies | `cip.service == 0x54 |
| Specific connection ID | `cip.cm.conn_id == 0x11223344` [Unverified: field name may differ across Wireshark versions] |
| Multicast group membership | `igmp` |
| Encapsulation-level traffic | `enip` |

Typical investigation steps:

1. Confirm that a Forward_Open reply returned general status 0x00 and record the connection IDs and APIs.
2. Verify that packets flow in both directions on UDP 2222 at the expected interval.
3. Check the sequence counters for gaps (loss) and repeats (duplicates).
4. Measure inter-arrival jitter against the connection timeout window.
5. For multicast, verify IGMP joins and the presence of a querier.

Common symptoms:

| Symptom | Probable Cause |
| --- | --- |
| Connection times out intermittently | RPI too short, jitter, congestion, low timeout multiplier |
| Forward_Open extended status 0x0117 | Wrong assembly instance in the connection path |
| Forward_Open extended status 0x0109 | Connection size mismatch |
| Inputs appear but outputs do not | Connection in Idle mode, or O→T direction blocked by firewall |
| All ports flooded with I/O | Multicast without IGMP snooping |
| Packets stop after a few minutes | IGMP membership aging without a querier |

### Conclusion

Implicit I/O messaging is the real-time data path of EtherNet/IP. After an explicit Forward_Open sets up the connection, devices exchange compact UDP datagrams on port 2222 using a Sequenced Address item and a Connected Data item, with timing governed by the RPI and supervised by the connection timeout multiplier. Its reliability comes from cyclic replacement of lost data rather than retransmission. Correct assembly mapping, RPI selection, multicast management, and QoS configuration are the principal factors determining stable operation, and CIP Security is the mechanism for adding authentication and encryption where required.

### Related Topics

- Assembly Object structure and EDS-defined I/O mapping
- Forward_Open and Large Forward_Open parameter encoding
- Electronic keying and compatibility checking
- Exclusive Owner, Input Only, and Listen Only connections
- RPI, API, and connection timeout tuning
- IGMP snooping, querier configuration, and multicast address allocation
- CIP Sync and time-stamped I/O
- CIP Safety and its use of implicit connections
- CIP Security with DTLS for implicit I/O
- Wireshark analysis of implicit I/O sequences and jitter