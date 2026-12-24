## EtherNet/IP Encapsulation and Transport


### Introduction

EtherNet/IP carries the **Common Industrial Protocol (CIP)** over standard Ethernet, IP, TCP, and UDP. The layer that makes this possible is the **encapsulation protocol**, which wraps CIP messages so they can be exchanged over sockets, together with the **Common Packet Format (CPF)**, which describes the address and data items inside each message. The transport layer then maps encapsulated messages onto TCP and UDP ports.

**Refresher: Common Industrial Protocol (CIP).** CIP is an object-oriented, media-independent application protocol defining objects, services, and device profiles. It distinguishes **explicit messaging** (request/response, used for configuration and diagnostics) from **implicit messaging** (cyclic producer/consumer I/O data).

**Refresher: Forward_Open.** Forward_Open (service code 0x54) is a Connection Manager service that establishes a CIP connection, negotiating connection IDs, timing (RPI), and data paths.

### Key Points

- Encapsulation uses a fixed **24-byte header** and all multi-byte fields are **little-endian**
- **TCP port 44818** carries sessions and explicit messages; **UDP port 44818** carries discovery and unconnected messaging; **UDP port 2222** carries implicit I/O
- A **session** is established with RegisterSession and identified by a 32-bit **Session Handle** assigned by the target
- **SendRRData** carries unconnected request/reply data; **SendUnitData** carries connected data over TCP
- The **Common Packet Format** structures payloads as an item count followed by type/length/value items
- Implicit I/O over UDP does not use the 24-byte encapsulation header; it uses only CPF items (address item plus data item)
- Multicast is used for T→O I/O data, with addresses derived from the device IP address by a CIP allocation algorithm

### Layered Architecture

```mermaid
flowchart TB
    subgraph CIP["CIP Layer"]
        A1["Message Router / Objects"]
        A2["Connection Manager"]
    end
    subgraph ENC["Encapsulation Layer"]
        B1["Encapsulation Header - 24 bytes"]
        B2["Common Packet Format Items"]
    end
    subgraph TRANS["Transport"]
        C1["TCP 44818 - sessions and explicit"]
        C2["UDP 44818 - discovery"]
        C3["UDP 2222 - implicit I/O"]
    end
    subgraph LOW["IP and Ethernet"]
        D1["IPv4 / unicast and multicast"]
        D2["IEEE 802.3"]
    end
    CIP --> ENC
    ENC --> TRANS
    TRANS --> LOW
```

### Port and Transport Mapping

| Port | Protocol | Purpose | Uses Encapsulation Header |
| --- | --- | --- | --- |
| 44818 | TCP | Session registration, unconnected and connected explicit messaging | Yes |
| 44818 | UDP | ListIdentity, ListServices, ListInterfaces, and other unconnected commands | Yes |
| 2222 | UDP | Implicit (Class 0/1) I/O data | No (CPF items only) |
| 44818 | UDP (multicast/broadcast) | Discovery broadcast to a subnet | Yes |

Note that some commands (for example RegisterSession, SendRRData, SendUnitData) are only valid over TCP, while ListIdentity may be sent over UDP or TCP.

### Encapsulation Header

Every encapsulation packet begins with a 24-byte header, followed by up to 65511 bytes of command-specific data (the Length field is 16 bits).

| Offset | Field | Size (bytes) | Description |
| --- | --- | --- | --- |
| 0 | Command | 2 | Encapsulation command code |
| 2 | Length | 2 | Number of bytes in the data portion after the header |
| 4 | Session Handle | 4 | Session identifier assigned by the target |
| 8 | Status | 4 | 0 indicates success; non-zero indicates an error |
| 12 | Sender Context | 8 | Opaque value chosen by the sender, echoed unchanged in the reply |
| 20 | Options | 4 | Reserved; must be 0 |

$$\text{Total packet size} = 24 + \text{Length}$$

#### Encapsulation Commands

| Code | Command | Transport | Purpose |
| --- | --- | --- | --- |
| 0x0000 | NOP | TCP | No reply; may be used to test the connection |
| 0x0004 | ListServices | TCP/UDP | Query supported encapsulation services |
| 0x0063 | ListIdentity | TCP/UDP | Discover devices and read identity information |
| 0x0064 | ListInterfaces | TCP/UDP | Enumerate non-CIP communication interfaces (optional) |
| 0x0065 | RegisterSession | TCP | Establish an encapsulation session |
| 0x0066 | UnRegisterSession | TCP | Terminate a session |
| 0x006F | SendRRData | TCP/UDP | Send an unconnected request and receive a reply |
| 0x0070 | SendUnitData | TCP | Send connected data (no reply at the encapsulation level) |

#### Encapsulation Status Codes

| Code | Meaning |
| --- | --- |
| 0x0000 | Success |
| 0x0001 | Invalid or unsupported encapsulation command |
| 0x0002 | Insufficient memory in the receiver |
| 0x0003 | Poorly formed or incorrect data in the data portion |
| 0x0064 | Invalid session handle |
| 0x0065 | Invalid length |
| 0x0069 | Unsupported encapsulation protocol revision |

### Session Management

An encapsulation session is a TCP-scoped context. The originator must register before sending SendRRData or SendUnitData.

**RegisterSession request data (4 bytes):**

| Field | Size (bytes) | Value |
| --- | --- | --- |
| Protocol Version | 2 | 1 |
| Option Flags | 2 | 0 |

The target replies with the same data and places the assigned **Session Handle** in the reply header. The originator must then place that handle in every subsequent header on the same session. Closing the TCP connection ends the session implicitly, and UnRegisterSession ends it explicitly (no reply is sent).

```mermaid
sequenceDiagram
    participant C as Client
    participant S as Server
    C->>S: TCP SYN to port 44818
    S-->>C: TCP SYN-ACK / ACK
    C->>S: RegisterSession (0x0065)
    S-->>C: Reply with Session Handle
    C->>S: SendRRData (0x006F) with Session Handle
    S-->>C: SendRRData reply
    C->>S: UnRegisterSession (0x0066)
    C->>S: TCP FIN
```

### Common Packet Format (CPF)

The data portion of SendRRData and SendUnitData begins with an **Interface Handle** (4 bytes, 0 for CIP) and a **Timeout** (2 bytes), followed by the CPF. Implicit UDP I/O packets contain only the CPF.

**CPF layout:**

| Field | Size (bytes) | Description |
| --- | --- | --- |
| Item Count | 2 | Number of items that follow |
| Item Type ID | 2 | Identifies the item (repeated per item) |
| Item Length | 2 | Length of the item data (repeated per item) |
| Item Data | variable | Contents of the item (repeated per item) |

**Standard item type IDs:**

| Type ID | Item | Use |
| --- | --- | --- |
| 0x0000 | Null Address | Unconnected messages (no address needed) |
| 0x000C | ListIdentity response | Identity data in discovery replies |
| 0x00A1 | Connected Address | Carries the 32-bit connection ID |
| 0x00B1 | Connected Data | Payload of a connected message (with 16-bit sequence count for Class 1/3) |
| 0x00B2 | Unconnected Data | Payload of an unconnected message |
| 0x0100 | ListServices response | Service capability data |
| 0x8000 | Sockaddr Info O→T | Multicast or unicast destination for originator-to-target data |
| 0x8001 | Sockaddr Info T→O | Multicast or unicast destination for target-to-originator data |
| 0x8002 | Sequenced Address | Connection ID plus 32-bit sequence number, used for implicit I/O |

#### Typical CPF Combinations

| Message Type | Address Item | Data Item |
| --- | --- | --- |
| Unconnected explicit (SendRRData) | Null Address (0x0000) | Unconnected Data (0x00B2) |
| Connected explicit over TCP (SendUnitData) | Connected Address (0x00A1) | Connected Data (0x00B1) |
| Implicit I/O over UDP 2222 | Sequenced Address (0x8002) | Connected Data (0x00B1) |

### Message Flow Types

#### Unconnected Messaging (SendRRData)

Used for one-off request/reply exchanges, including the Forward_Open that establishes I/O connections. The CIP request is placed in an Unconnected Data Item. If the target is not directly reachable, the request may be wrapped in **Unconnected_Send** (service 0x52) to be routed through the Connection Manager to another network or backplane slot.

#### Connected Explicit Messaging (SendUnitData)

After a Class 3 connection is established via Forward_Open, both sides exchange messages identified by connection ID. The receiver acknowledges at the CIP level using the 16-bit sequence count. SendUnitData has no encapsulation-level reply.

#### Implicit I/O Messaging (UDP 2222)

Class 0 and Class 1 connections send I/O data directly in UDP datagrams to port 2222. There is no encapsulation header, so overhead is minimal. A Class 1 packet carries:

1. CPF item count (2 bytes)
2. Sequenced Address Item: connection ID (4 bytes) plus sequence number (4 bytes)
3. Connected Data Item: 16-bit CIP sequence count plus the I/O data (Class 1 only) or just the I/O data (Class 0)

```mermaid
flowchart LR
    subgraph EXP["Explicit path - TCP 44818"]
        E1["Encapsulation Header 24 B"] --> E2["Interface Handle + Timeout"] --> E3["CPF Items"] --> E4["CIP Request/Response"]
    end
    subgraph IMP["Implicit path - UDP 2222"]
        I1["CPF Item Count"] --> I2["Sequenced Address Item"] --> I3["Connected Data Item"] --> I4["I/O Payload"]
    end
```

### Example

**Example: Byte-level RegisterSession request**

A client sends a RegisterSession over TCP to port 44818:

```plaintext
65 00                    Command = 0x0065 (RegisterSession)
04 00                    Length = 4
00 00 00 00              Session Handle = 0 (not yet assigned)
00 00 00 00              Status = 0
00 00 00 00 00 00 00 00  Sender Context
00 00 00 00              Options = 0
01 00                    Protocol Version = 1
00 00                    Option Flags = 0
```

The target's reply carries the same command, a non-zero Session Handle (for example 0x0001A2B3), and Status 0.

**Example: Python implementation of session registration and identity read**

```python
import socket
import struct

ENIP_PORT = 44818

def enip_header(command, length, session=0, context=b"\x00" * 8):
    # Little-endian: command, length, session handle, status, context, options
    return struct.pack("<HHII8sI", command, length, session, 0, context, 0)

def register_session(sock):
    payload = struct.pack("<HH", 1, 0)  # protocol version 1, option flags 0
    sock.sendall(enip_header(0x0065, len(payload)) + payload)
    reply = sock.recv(1024)
    cmd, length, session, status = struct.unpack("<HHII", reply[:12])
    if status != 0:
        raise RuntimeError(f"RegisterSession failed, status=0x{status:08X}")
    return session

def get_attribute_single(sock, session, class_id, instance, attribute):
    # CIP request: service 0x0E, path size in words, then 8-bit segments
    cip = struct.pack("<BBBBBBBB", 0x0E, 3, 0x20, class_id, 0x24, instance, 0x30, attribute)
    # CPF: item count 2; Null Address (0x0000, len 0); Unconnected Data (0x00B2)
    cpf = struct.pack("<HHHHH", 2, 0x0000, 0, 0x00B2, len(cip)) + cip
    # SendRRData: interface handle (4) + timeout (2) + CPF
    data = struct.pack("<IH", 0, 10) + cpf
    sock.sendall(enip_header(0x006F, len(data), session) + data)
    return sock.recv(1024)

with socket.create_connection(("192.168.1.10", ENIP_PORT), timeout=3) as s:
    handle = register_session(s)
    resp = get_attribute_single(s, handle, class_id=0x01, instance=1, attribute=1)
    print("Session handle:", hex(handle))
    print("Raw reply:", resp.hex())
```

**Output**

```plaintext
Session handle: 0x1a2b3
Raw reply: 6f001600b3a201000000000000000000000000000000000000000000000000000200000000...
```

The reply contains the encapsulation header (command 0x006F echoed), followed by the CPF with a Null Address item and an Unconnected Data item holding the CIP reply (service 0x8E, general status 0x00, then the attribute value). Exact byte values will vary by device, and a robust implementation should read the full length announced in the header rather than assuming one `recv` call returns the whole packet.

### Multicast Address Allocation

For multicast T→O connections, the target derives its multicast address from its IP address using the CIP algorithm, based on the TCP/IP Interface Object's multicast configuration attributes:

$$\text{Multicast Address} = \text{Start Multicast Address} + \big(\text{HostID} - 1\big) \bmod \text{Num Mcast}$$

Here the host ID is the host portion of the device IP address after masking with the netmask, and the defaults use a starting address of 239.192.1.0 with a configurable count. The resulting range can be customized through the object's attributes. Implementations may vary in how they apply these attributes [Inference: based on the general structure of the CIP multicast allocation description; consult the current ODVA specification for exact formulas].

### Timeouts and Connection Supervision

| Mechanism | Layer | Description |
| --- | --- | --- |
| TCP keepalive / session timeout | Transport/Encapsulation | Idle sessions may be closed by the target; the duration is vendor-dependent |
| Encapsulation Timeout field (SendRRData) | Encapsulation | Time in seconds the target should wait for a response; 0 means rely on CIP-level timeouts |
| Connection Timeout Multiplier | CIP | Multiplies RPI to set the inactivity watchdog for implicit connections |
| Sequence count | CIP | Detects duplicate or out-of-order Class 1 packets |

### Performance and Design Considerations

- **Small frames dominate I/O**: an implicit I/O packet incurs Ethernet (14 B plus FCS), IP (20 B), and UDP (8 B) overhead, then CPF items, so payload efficiency improves with larger I/O images
- **TCP for explicit traffic** introduces head-of-line blocking and retransmission delay; explicit traffic is therefore not appropriate for time-critical control
- **UDP for I/O** avoids retransmission delays, so lost packets are simply superseded by the next cycle
- **QoS marking** (DSCP and 802.1p) should be applied so implicit traffic is prioritized over explicit traffic
- **IGMP snooping and querier** are required on managed switches to contain multicast T→O traffic
- Behavior under congestion, buffering, and multicast handling varies by switch model and firmware

### Security Considerations

- The base encapsulation layer has no authentication or encryption; any host reaching port 44818 can register a session
- **CIP Security** secures EtherNet/IP with **TLS** over TCP for explicit messaging and **DTLS** over UDP for implicit I/O, using X.509 certificates or pre-shared keys
- Firewalls should restrict TCP/UDP 44818 and UDP 2222 to authorized hosts, and CIP-aware deep packet inspection can filter by service and object
- Session handle values are not secrets; they should not be treated as authentication tokens

### Troubleshooting with Wireshark

| Goal | Display Filter |
| --- | --- |
| All encapsulation traffic | `enip` |
| Registered sessions | `enip.command == 0x0065` |
| Unconnected data | `enip.command == 0x006f` |
| Connected data | `enip.command == 0x0070` |
| Implicit I/O | `udp.port == 2222` |
| Encapsulation errors | `enip.status != 0` |
| CIP payload only | `cip` |

Common findings:

| Symptom | Likely Cause |
| --- | --- |
| Status 0x0064 in a reply | Session handle not registered, or the session expired or was closed |
| Status 0x0065 | Header Length does not match the data actually sent |
| TCP resets after idle time | Target closed an idle session; the client should reconnect and re-register |
| No I/O packets on UDP 2222 | Forward_Open failed, wrong destination, or multicast blocked |
| I/O flooding all switch ports | IGMP snooping disabled or querier missing |

### Conclusion

The EtherNet/IP encapsulation and transport layers adapt CIP to standard IP networking through a compact 24-byte header, a session model, and the Common Packet Format. Explicit messaging rides on TCP with sessions and reliable delivery, while implicit I/O uses lightweight UDP datagrams with minimal overhead and multicast support. Understanding the header fields, command set, CPF item types, and port assignments is essential for implementing, analyzing, and securing EtherNet/IP communications.

### Related Topics

- Common Packet Format items and Sockaddr Info in Forward_Open
- Forward_Open, Forward_Close, and Unconnected_Send parameter structures
- CIP transport classes (Class 0, 1, 2, 3) and sequence count handling
- ListIdentity, ListServices, and device discovery techniques
- TCP/IP Interface Object and Ethernet Link Object attributes
- Multicast allocation, IGMP snooping, and querier configuration
- QoS Object and DSCP marking for industrial traffic
- CIP Security with TLS and DTLS for EtherNet/IP
- Writing EtherNet/IP clients and servers with pycomm3, cpppo, and OpenER
- Packet analysis of EtherNet/IP with Wireshark