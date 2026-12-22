## EtherNet/IP and CIP


### Overview and Context

**EtherNet/IP** (Ethernet Industrial Protocol; the "IP" stands for *Industrial Protocol*, not Internet Protocol) is an industrial Ethernet network that carries the **Common Industrial Protocol (CIP)** over standard Ethernet, TCP and UDP. Both are managed by **ODVA**, a standards organization that publishes the specifications, runs conformance testing and assigns vendor IDs. EtherNet/IP is specified in IEC 61158 (Type 2) and IEC 61784-1 (communication profile family CPF 2), and is widely deployed in North America and in discrete manufacturing.

**CIP** is an object-oriented application-layer protocol. It defines how devices are modeled (objects with attributes and services), how messages are addressed and routed, and how connections between devices are established. CIP is network-independent: the same object model and services run over several networks, which is why a device description, device profile or configuration tool can often be reused across them.

**Refresher on the terms used here.**

- **Explicit messaging** is request/response communication for configuration, diagnostics and on-demand data.
- **Implicit (I/O) messaging** is periodic, connection-based, time-critical exchange of process data using a **producer/consumer** model. The data is "implicit" because the meaning of each packet is fixed when the connection is set up, so packets carry no per-message addressing.
- **TCP** is the reliable, connection-oriented IP transport. **UDP** is the unreliable, connectionless one and supports multicast.

**Key Points**

- EtherNet/IP = standard Ethernet + TCP/IP (and UDP) + the **encapsulation protocol** + CIP.
- Explicit messages use TCP port **44818**. Implicit I/O uses UDP port **2222**. Discovery uses UDP port 44818.
- CIP addresses everything with **Class / Instance / Attribute** and invokes **Services** on those objects.
- I/O data is exchanged over **connections** opened with the **Forward_Open** service, with a configured **Requested Packet Interval (RPI)**.
- Extensions on the same object model cover time synchronization (**CIP Sync**), motion (**CIP Motion**), safety (**CIP Safety**) and security (**CIP Security**).
- All CIP and encapsulation multi-byte fields are **little-endian** (the opposite of Modbus and most network protocols).

### The CIP Family

```mermaid
flowchart TD
    EXT["CIP Extensions<br/>CIP Sync, CIP Motion, CIP Safety, CIP Security"] --> APP
    APP["CIP Application Layer<br/>Object library, device profiles, EDS"] --> SVC["CIP Services and Messaging<br/>Message Router, Connection Manager"]
    SVC --> TRN["CIP Transport<br/>Connections, producer/consumer, transport classes"]
    TRN --> ENIP["EtherNet/IP<br/>Encapsulation, TCP 44818, UDP 2222"]
    TRN --> DNET["DeviceNet<br/>CAN-based"]
    TRN --> CNET["ControlNet<br/>time-slotted CTDMA"]
    TRN --> COMP["CompoNet"]
    ENIP --> ETH["Ethernet (IEEE 802.3), IP, TCP, UDP"]
```

| CIP Network | Data Link | Notes |
| --- | --- | --- |
| EtherNet/IP | Ethernet / IP | Standard Ethernet, up to 1 Gbit/s and beyond; most widely used today |
| DeviceNet | CAN (125/250/500 kbit/s) | Up to 64 nodes per network; power and data on the same cable |
| ControlNet | Coaxial, CTDMA (5 Mbit/s) | Time-slotted scheduled access; legacy installations |
| CompoNet | Dedicated bit-level network | Simple I/O at the sensor/actuator level |

### Protocol Stack and Ports

| Layer | Content |
| --- | --- |
| Application | CIP objects, services, device profiles |
| Encapsulation | 24-byte header plus Common Packet Format (CPF) |
| Transport | TCP 44818 (explicit sessions), UDP 44818 (discovery), UDP 2222 (implicit I/O) |
| Network | IPv4 (IPv6 support exists in newer specification versions) |
| Data Link / Physical | Ethernet (IEEE 802.3) copper, fiber; Advanced Physical Layer (APL) for process |

### Encapsulation Protocol

Because CIP is transport-independent, EtherNet/IP wraps CIP messages in an **encapsulation protocol**. Every TCP message, and every UDP discovery message, begins with a fixed **24-byte encapsulation header**:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 250" width="780" height="250" role="img" font-family="Arial, Helvetica, sans-serif">
<title>EtherNet/IP Encapsulation Header Layout (svg_diagram)</title>
<rect x="0" y="0" width="780" height="250" fill="#ffffff" />
<text x="390" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">EtherNet/IP Encapsulation Header Layout (svg_diagram)</text>
<path d="M20,60 L20,54 L740,54 L740,60" fill="none" stroke="#1e3a8a" stroke-width="2" />
<text x="380" y="46" text-anchor="middle" font-size="13" fill="#1e3a8a">Encapsulation Header (24 bytes, little-endian)</text>
<rect x="20" y="64" width="60" height="56" fill="#dbeafe" stroke="#1e3a8a" stroke-width="2" />
<text x="50" y="88" text-anchor="middle" font-size="11" fill="#111111">Command</text>
<text x="50" y="106" text-anchor="middle" font-size="11" fill="#333333">2 B</text>
<rect x="80" y="64" width="60" height="56" fill="#dbeafe" stroke="#1e3a8a" stroke-width="2" />
<text x="110" y="88" text-anchor="middle" font-size="11" fill="#111111">Length</text>
<text x="110" y="106" text-anchor="middle" font-size="11" fill="#333333">2 B</text>
<rect x="140" y="64" width="120" height="56" fill="#dbeafe" stroke="#1e3a8a" stroke-width="2" />
<text x="200" y="88" text-anchor="middle" font-size="12" fill="#111111">Session Handle</text>
<text x="200" y="106" text-anchor="middle" font-size="11" fill="#333333">4 B</text>
<rect x="260" y="64" width="120" height="56" fill="#dbeafe" stroke="#1e3a8a" stroke-width="2" />
<text x="320" y="88" text-anchor="middle" font-size="12" fill="#111111">Status</text>
<text x="320" y="106" text-anchor="middle" font-size="11" fill="#333333">4 B</text>
<rect x="380" y="64" width="240" height="56" fill="#dbeafe" stroke="#1e3a8a" stroke-width="2" />
<text x="500" y="88" text-anchor="middle" font-size="12" fill="#111111">Sender Context</text>
<text x="500" y="106" text-anchor="middle" font-size="11" fill="#333333">8 B (echoed by the receiver)</text>
<rect x="620" y="64" width="120" height="56" fill="#dbeafe" stroke="#1e3a8a" stroke-width="2" />
<text x="680" y="88" text-anchor="middle" font-size="12" fill="#111111">Options</text>
<text x="680" y="106" text-anchor="middle" font-size="11" fill="#333333">4 B (zero)</text>
<text x="20" y="136" font-size="11" fill="#444444">byte 0</text>
<text x="80" y="136" font-size="11" fill="#444444">2</text>
<text x="140" y="136" font-size="11" fill="#444444">4</text>
<text x="260" y="136" font-size="11" fill="#444444">8</text>
<text x="380" y="136" font-size="11" fill="#444444">12</text>
<text x="620" y="136" font-size="11" fill="#444444">20</text>
<rect x="20" y="148" width="720" height="44" fill="#dcfce7" stroke="#166534" stroke-width="2" />
<text x="380" y="168" text-anchor="middle" font-size="13" fill="#111111">Command-specific data (number of bytes given by Length)</text>
<text x="380" y="184" text-anchor="middle" font-size="11" fill="#333333">e.g. SendRRData: Interface Handle (4) + Timeout (2) + Common Packet Format items</text>
<text x="390" y="216" text-anchor="middle" font-size="12" fill="#111111">Length counts only the bytes after the 24-byte header</text>
<text x="390" y="236" text-anchor="middle" font-size="12" fill="#111111">Session Handle is assigned by the target in the RegisterSession reply</text>
</svg>

**Encapsulation commands**

| Code | Command | Purpose |
| --- | --- | --- |
| 0x0000 | NOP | Keep-alive without reply |
| 0x0004 | ListServices | Discover supported encapsulation services |
| 0x0063 | ListIdentity | Discover devices (Identity information), usually broadcast on UDP 44818 |
| 0x0064 | ListInterfaces | Optional interface listing |
| 0x0065 | RegisterSession | Open a session, receive a Session Handle |
| 0x0066 | UnRegisterSession | Close the session |
| 0x006F | SendRRData | Request/reply for **unconnected** explicit messages |
| 0x0070 | SendUnitData | Send **connected** explicit messages (Class 3) |

**Common Packet Format (CPF).** Inside SendRRData, SendUnitData and I/O packets, data is carried in a list of typed items: a 2-byte item count followed by items, each with a 2-byte type, a 2-byte length and data.

| Item Type | Name | Used For |
| --- | --- | --- |
| 0x0000 | Null Address | Unconnected messages (no address needed) |
| 0x000C | ListIdentity response item | Device identity in discovery replies |
| 0x00A1 | Connected Address | Connection ID of a connected explicit message |
| 0x00B1 | Connected Data | Connected message or I/O data (sequence count + payload) |
| 0x00B2 | Unconnected Data | An unconnected CIP request or reply |
| 0x8000 / 0x8001 | Sockaddr Info (O→T / T→O) | Multicast or unicast socket address in Forward_Open replies |
| 0x8002 | Sequenced Address | Connection ID and sequence number of I/O packets |

### CIP Object Model

CIP describes every device as a collection of **objects**:

- An **object class** groups objects of the same kind.
- Each member of a class is an **instance**, which has its own **attributes** (data values).
- Objects offer **services** (operations). Instance 0 of a class is the class object itself, and holds class-level attributes (for example, revision and number of instances).

Every addressable item is identified by the path **Class ID / Instance ID / Attribute ID**.

**Data types** include BOOL, SINT, INT, DINT, LINT (signed 8/16/32/64-bit), USINT, UINT, UDINT, ULINT (unsigned), REAL, LREAL, STRING, and SHORT_STRING (a 1-byte length followed by characters). All multi-byte values are little-endian.

**Commonly used object classes**

| Class ID | Object | Role |
| --- | --- | --- |
| 0x01 | Identity | Vendor ID, device type, product code, revision, status, serial number, product name |
| 0x02 | Message Router | Routes explicit requests to the target object |
| 0x04 | Assembly | Groups attributes from several objects into one block for I/O exchange |
| 0x05 | Connection | Represents a connection endpoint |
| 0x06 | Connection Manager | Opens and closes connections (Forward_Open, Forward_Close) |
| 0x0F | Parameter | Configurable device parameters |
| 0x37 | File | File transfer (for example EDS, firmware, configuration) |
| 0x39 / 0x3A | Safety Supervisor / Safety Validator | CIP Safety |
| 0x43 | Time Sync | CIP Sync / IEEE 1588 |
| 0x47 | Device Level Ring (DLR) | Ring redundancy configuration and status |
| 0x48 | QoS | DSCP and 802.1Q priority settings |
| 0xF4 | Port | Describes the ports of the device |
| 0xF5 | TCP/IP Interface | IP address, mask, gateway, DHCP/static, host name, TTL |
| 0xF6 | Ethernet Link | MAC address, speed, duplex, interface and media counters |

**Identity Object attributes (class 0x01, instance 1):** 1 Vendor ID (UINT), 2 Device Type (UINT), 3 Product Code (UINT), 4 Revision (major and minor USINT), 5 Status (WORD), 6 Serial Number (UDINT), 7 Product Name (SHORT_STRING).

**Device profiles** define the minimum objects, behavior and I/O assemblies a device type must support. A selection of device type codes:

| Device Type | Code |
| --- | --- |
| Generic Device | 0x00 |
| AC Drive | 0x02 |
| General Purpose Discrete I/O | 0x07 |
| Communications Adapter | 0x0C |
| Programmable Logic Controller | 0x0E |
| Safety Discrete I/O Device | 0x26 |
| CIP Motion Drive | 0x28 |
| Managed Ethernet Switch | 0x2F |

### CIP Messages, Services and Paths

**Request format** (Message Router): `Service (1 byte) | Request Path Size (1 byte, in 16-bit words) | Request Path | Request Data`.

**Response format:** `Reply Service (1) | Reserved (1) | General Status (1) | Additional Status Size (1, words) | Additional Status | Response Data`. The reply service code is the request service code OR'ed with `0x80`.

**Common services**

| Code | Service | Description |
| --- | --- | --- |
| 0x01 | Get_Attributes_All | Read all attributes of an instance |
| 0x02 | Set_Attributes_All | Write all attributes of an instance |
| 0x05 | Reset | Reset the object or device |
| 0x0A | Multiple_Service_Packet | Several requests in one message |
| 0x0E | Get_Attribute_Single | Read one attribute |
| 0x10 | Set_Attribute_Single | Write one attribute |
| 0x4E | Forward_Close | Close a connection |
| 0x52 | Unconnected_Send | Send an unconnected request, with routing |
| 0x54 | Forward_Open | Open a connection (small, up to 511 bytes per direction) |
| 0x5B | Large_Forward_Open | Open a connection with larger data sizes |

**EPATH encoding.** A path is a sequence of **segments**. The most common are logical segments:

| Segment | 8-bit Format | 16-bit Format |
| --- | --- | --- |
| Class | `0x20 <id>` | `0x21 0x00 <id lo> <id hi>` |
| Instance | `0x24 <id>` | `0x25 0x00 <id lo> <id hi>` |
| Attribute | `0x30 <id>` | `0x31 0x00 <id lo> <id hi>` |
| Connection Point | `0x2C <id>` | `0x2D 0x00 <id lo> <id hi>` |

A **port segment** selects the next hop when routing (see the routing section). A **symbolic segment** (`0x91`, ANSI extended symbol) addresses a controller tag by name.

**Example path:** `20 01 24 01 30 07` means Class 0x01 (Identity), Instance 1, Attribute 7 (Product Name). Its size is 3 words.

**General status codes (selection)**

| Code | Meaning |
| --- | --- |
| 0x00 | Success |
| 0x01 | Connection failure (extended status gives the detail) |
| 0x02 | Resource unavailable |
| 0x03 | Invalid parameter value |
| 0x04 | Path segment error |
| 0x05 | Path destination unknown |
| 0x08 | Service not supported |
| 0x09 | Invalid attribute value |
| 0x0E | Attribute not settable |
| 0x0F | Privilege violation |
| 0x10 | Device state conflict |
| 0x13 | Not enough data |
| 0x14 | Attribute not supported |
| 0x15 | Too much data |
| 0x16 | Object does not exist |
| 0x1F | Vendor-specific error |
| 0x20 | Invalid parameter |
| 0x26 | Path size invalid |

### Explicit Messaging: Byte-Level Example

A typical session has three steps: open a TCP connection to port 44818, register a session, then send requests wrapped in SendRRData.

**RegisterSession request (28 bytes):**

```plaintext
65 00 04 00               Command 0x0065, Length 4
00 00 00 00               Session Handle = 0 (assigned by the target)
00 00 00 00               Status
00 00 00 00 00 00 00 00   Sender Context
00 00 00 00               Options
01 00 00 00               Protocol version 1, option flags 0
```

**Get_Attribute_Single: Identity Product Name via SendRRData** (`S1..S4` is the Session Handle from the reply):

```plaintext
6F 00 18 00               Command 0x006F, Length 24
S1 S2 S3 S4               Session Handle
00 00 00 00               Status
00 00 00 00 00 00 00 00   Sender Context
00 00 00 00               Options
00 00 00 00               Interface Handle (0 = CIP)
0A 00                     Timeout (10 s)
02 00                     CPF item count = 2
00 00 00 00               Item 0: Null Address, length 0
B2 00 08 00               Item 1: Unconnected Data, length 8
0E                        Service: Get_Attribute_Single
03                        Path size = 3 words
20 01 24 01 30 07         Path: Class 1, Instance 1, Attribute 7
```

The reply carries `8E 00 00 00` (reply service, reserved, status 0, no additional status) followed by the SHORT_STRING product name.

**Raw-socket Python client** (version-independent, no third-party library):

```python
import socket
import struct


def encap(cmd, session, data=b"", context=b"\x00" * 8):
    # Command, Length, Session Handle, Status, Sender Context, Options
    return struct.pack("<HHII8sI", cmd, len(data), session, 0, context, 0) + data


def logical_seg(kind, value):
    # kind: 0x20 class, 0x24 instance, 0x30 attribute, 0x2C connection point
    if value <= 0xFF:
        return bytes([kind, value])
    return bytes([kind | 0x01, 0x00]) + struct.pack("<H", value)


def parse_cpf(buf):
    count, = struct.unpack_from("<H", buf, 0)
    off, items = 2, {}
    for _ in range(count):
        item_type, item_len = struct.unpack_from("<HH", buf, off)
        off += 4
        items[item_type] = buf[off:off + item_len]
        off += item_len
    return items


class CipError(Exception):
    def __init__(self, status, extended=b""):
        super().__init__("CIP general status 0x%02X, extended %s" % (status, extended.hex()))
        self.status = status


class EnipClient:
    def __init__(self, host, port=44818, timeout=2.0):
        self.sock = socket.create_connection((host, port), timeout=timeout)
        self.session = 0
        _, self.session, _ = self._exchange(encap(0x65, 0, struct.pack("<HH", 1, 0)))

    def _recv_exact(self, n):
        buf = bytearray()
        while len(buf) < n:
            chunk = self.sock.recv(n - len(buf))
            if not chunk:
                raise ConnectionError("peer closed connection")
            buf.extend(chunk)
        return bytes(buf)

    def _exchange(self, packet):
        self.sock.sendall(packet)
        hdr = self._recv_exact(24)
        cmd, length, session, status, _ctx, _opt = struct.unpack("<HHII8sI", hdr)
        data = self._recv_exact(length)
        if status != 0:
            raise RuntimeError("encapsulation status 0x%08X" % status)
        return cmd, session, data

    def cip_request(self, request):
        """Send an unconnected CIP request, return the reply data."""
        cpf = struct.pack("<HHHHH", 2, 0x0000, 0, 0x00B2, len(request)) + request
        payload = struct.pack("<IH", 0, 10) + cpf          # interface handle, timeout
        _, _, body = self._exchange(encap(0x6F, self.session, payload))
        reply = parse_cpf(body[6:])[0x00B2]
        status, add_size = reply[2], reply[3]
        ext = reply[4:4 + 2 * add_size]
        if status != 0:
            raise CipError(status, ext)
        return reply[4 + 2 * add_size:]

    def get_attribute_single(self, cls, inst, attr):
        path = logical_seg(0x20, cls) + logical_seg(0x24, inst) + logical_seg(0x30, attr)
        return self.cip_request(bytes([0x0E, len(path) // 2]) + path)

    def close(self):
        try:
            self.sock.sendall(encap(0x66, self.session))
        finally:
            self.sock.close()


if __name__ == "__main__":
    c = EnipClient("192.168.1.20")
    vendor, = struct.unpack("<H", c.get_attribute_single(0x01, 1, 1))
    name = c.get_attribute_single(0x01, 1, 7)
    print("vendor_id    :", vendor)
    print("product_name :", name[1:1 + name[0]].decode())
    c.close()
```

**Output**

```plaintext
vendor_id    : 1234
product_name : Example I/O Adapter
```

For tag-based access to Logix-style controllers, the high-level Python library `pycomm3` offers (API details vary by version):

```python
from pycomm3 import LogixDriver

with LogixDriver("192.168.1.10/0") as plc:   # IP address / backplane slot
    result = plc.read("MyTag")
    print(result.value, result.type, result.error)
```

Controller tag reads and writes (service codes `0x4C` and `0x4D` with a symbolic path) are **vendor-specific** extensions to CIP. For example, a Read Tag request for a tag named `MyTag` is `4C 04 91 05 4D 79 54 61 67 00 01 00`: service, path size of 4 words, a symbolic segment with a pad byte, then an element count of 1.

### Device Discovery with ListIdentity

A client broadcasts a ListIdentity request (a bare 24-byte header with command `0x0063`) to UDP port 44818, and every device answers with its Identity information.

```python
import socket
import struct

ENIP_PORT = 44818
req = struct.pack("<HHII8sI", 0x0063, 0, 0, 0, b"\x00" * 8, 0)   # 24-byte header only

s = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
s.setsockopt(socket.SOL_SOCKET, socket.SO_BROADCAST, 1)
s.settimeout(2.0)
s.sendto(req, ("255.255.255.255", ENIP_PORT))      # use the directed broadcast address if needed

try:
    while True:
        pkt, addr = s.recvfrom(1500)
        cmd, length = struct.unpack_from("<HH", pkt, 0)
        if cmd != 0x0063:
            continue
        body = pkt[24:24 + length]
        count, = struct.unpack_from("<H", body, 0)
        item_type, item_len = struct.unpack_from("<HH", body, 2)
        if count < 1 or item_type != 0x000C:
            continue
        d = body[6:6 + item_len]
        off = 2                                     # skip encapsulation protocol version
        off += 16                                   # socket address (big-endian sockaddr_in)
        vendor, devtype, prod, rev_maj, rev_min, status, serial = struct.unpack_from("<HHHBBHI", d, off)
        off += 14
        nlen = d[off]
        name = d[off + 1:off + 1 + nlen].decode(errors="replace")
        print({"ip": addr[0], "vendor_id": vendor, "device_type": devtype,
               "product_code": prod, "revision": "%d.%d" % (rev_maj, rev_min),
               "serial": "0x%08x" % serial, "name": name})
except socket.timeout:
    pass
```

**Output**

```plaintext
{'ip': '192.168.1.20', 'vendor_id': 1234, 'device_type': 12, 'product_code': 100, 'revision': '1.1', 'serial': '0x1a2b3c4d', 'name': 'Example I/O Adapter'}
```

On a host with several network interfaces, the broadcast leaves only through the interface selected by the operating system's routing table, so bind the socket to the right interface or send to that subnet's directed broadcast address.

### Implicit (I/O) Messaging and Connections

#### Connection Setup with Forward_Open

I/O data flows over **connections**. An **originator** (typically a PLC, also called a scanner) sends a **Forward_Open** request to the **Connection Manager** object (class 0x06, instance 1) of the **target** (typically an I/O adapter). The request defines both directions:

- **O→T** (originator to target): outputs consumed by the target.
- **T→O** (target to originator): inputs produced by the target.

```mermaid
sequenceDiagram
    participant O as Originator (PLC or scanner)
    participant T as Target (I/O adapter)
    O->>T: TCP connect to port 44818
    O->>T: RegisterSession
    T-->>O: Session Handle
    O->>T: SendRRData with Forward_Open (Connection Manager)
    T-->>O: Forward_Open reply (connection IDs, actual packet intervals)
    loop every RPI
        O->>T: UDP 2222 O to T data (outputs)
        T-->>O: UDP 2222 T to O data (inputs)
    end
    O->>T: SendRRData with Forward_Close
    T-->>O: Forward_Close reply
    O->>T: UnRegisterSession and TCP close
```

**Forward_Open request** (service `0x54`, path `20 06 24 01`). Fields, in order:

| Field | Size | Meaning |
| --- | --- | --- |
| Priority / Time_tick | 1 | Timeout tick size for the request itself |
| Time-out_ticks | 1 | Number of ticks until the request times out |
| O→T Network Connection ID | 4 | Proposed connection ID (the target may assign its own) |
| T→O Network Connection ID | 4 | Proposed connection ID |
| Connection Serial Number | 2 | Chosen by the originator, unique per originator |
| Originator Vendor ID | 2 | Vendor ID of the originator |
| Originator Serial Number | 4 | Serial number of the originator |
| Connection Timeout Multiplier | 1 | See the timeout formula below |
| Reserved | 3 | Zero |
| O→T RPI | 4 | Requested Packet Interval in microseconds |
| O→T Network Connection Parameters | 2 | Type, priority, fixed/variable, size |
| T→O RPI | 4 | Requested Packet Interval in microseconds |
| T→O Network Connection Parameters | 2 | Type, priority, fixed/variable, size |
| Transport Class and Trigger | 1 | Class 1 cyclic client is typically `0x01` |
| Connection Path Size | 1 | In 16-bit words |
| Connection Path | variable | Assembly instances (and optional electronic key) |

**Network Connection Parameters** (16 bits, bit 0 is the least significant):

| Bits | Field | Values |
| --- | --- | --- |
| 0–8 | Connection size | Bytes, up to 511 |
| 9 | Fixed / Variable | 0 = fixed, 1 = variable size |
| 10–11 | Priority | 00 low, 01 high, 10 scheduled, 11 urgent |
| 13–14 | Connection type | 01 multicast, 10 point-to-point |
| 15 | Redundant owner | 1 = redundant owner |

**Annotated example:** a Class 1 cyclic connection with 8 bytes of output data and 8 bytes of input data, a 10 ms RPI, a point-to-point O→T and a multicast T→O. The connection size counts everything in the connected data item: the 2-byte sequence count (Class 1), the 4-byte run/idle header (O→T only) and the application data. Always verify the exact size convention against the target's EDS file.

```plaintext
54 02 20 06 24 01         Service Forward_Open, path to Connection Manager instance 1
0A 0E                     Priority/Time_tick and Time-out_ticks
00 00 00 00               O to T connection ID (target assigns)
34 12 00 00               T to O connection ID (proposed)
01 00                     Connection serial number
D2 04                     Originator vendor ID (1234)
78 56 34 12               Originator serial number
02                        Timeout multiplier code 2 (x16)
00 00 00                  Reserved
10 27 00 00               O to T RPI = 10000 us
0E 48                     O to T parameters 0x480E: point-to-point, scheduled, 14 bytes
10 27 00 00               T to O RPI = 10000 us
0A 28                     T to O parameters 0x280A: multicast, scheduled, 10 bytes
01                        Transport class 1, cyclic, client
04                        Connection path size = 4 words
20 04 24 66 2C 96 2C 64   Assembly class, config instance 0x66, O to T 0x96, T to O 0x64
```

The **connection path** names the Assembly object (class `0x04`), the configuration assembly instance (`0x24`), then two **connection points** (`0x2C`): the first is the O→T (output) assembly and the second is the T→O (input) assembly. An optional **electronic key** segment can require that vendor ID, device type, product code and revision match, so a wrong replacement device is rejected.

A successful reply (service `0xD4`, status 0) returns the final connection IDs, the **actual packet intervals** (APIs) chosen by the target, and Sockaddr Info items with the multicast or unicast address and port to use.

#### Connection Types, Transport Classes and Triggers

**Transport classes**

| Class | Use |
| --- | --- |
| Class 0 | Unidirectional data without sequence count |
| Class 1 | I/O data with a 16-bit sequence count (typical for EtherNet/IP I/O) |
| Class 3 | Connected explicit messaging over TCP |

**Production triggers:** *cyclic* (every RPI), *change-of-state* (on change, with a heartbeat at the RPI), or *application object triggered*.

**Typical I/O connection types**

| Type | Description |
| --- | --- |
| Exclusive Owner | One originator owns the outputs and receives inputs; only it can send outputs |
| Input Only | Receives inputs without controlling outputs |
| Listen Only | Piggybacks on an existing multicast input connection; closes when the owner connection closes |

#### I/O Packet Format (UDP 2222)

Implicit I/O packets have no encapsulation header. They contain a CPF directly. Example of an O→T packet carrying 12 bytes of output data in Run mode:

```plaintext
02 00                     CPF item count = 2
02 80 08 00               Sequenced Address Item (0x8002), length 8
34 12 00 00               Connection ID 0x00001234
01 00 00 00               Encapsulation sequence number = 1
B1 00 12 00               Connected Data Item (0x00B1), length 18
01 00                     CIP sequence count = 1
01 00 00 00               32-bit real-time header: bit 0 = 1 means Run (0 = Idle)
00 01 02 03 04 05 06 07 08 09 0A 0B   Application output data (12 bytes)
```

The 32-bit **run/idle header** is present only in the O→T direction of typical connections, and tells the target whether the originator is in Run or Idle (program) mode. In Idle, the target applies its configured idle-state behavior (for example hold last state, or outputs off).

#### Timing Parameters

The **RPI** is the requested production period. The connection's **timeout** is derived from the RPI and the **timeout multiplier code** $m$:

$$T_{conn}=RPI\cdot 4\cdot 2^{m}$$

For $RPI=10$ ms and $m=2$ (the codes 0 to 7 give multipliers x4 to x512):

$$T_{conn}=10\ \text{ms}\cdot 4\cdot 2^{2}=160\ \text{ms}$$

If no valid packet arrives within $T_{conn}$, the consumer closes the connection and the target moves its outputs to the configured safe state.

**Wire load.** The example packet above is 36 bytes of UDP payload. With Ethernet (14 B header + 4 B FCS), IP (20 B), UDP (8 B) and 20 B of preamble and inter-frame gap, the wire size is $L_{wire}=36+14+20+8+4+20=102$ bytes, which is 816 bits. For $N$ connections each sending one such packet per direction every RPI, on a link of rate $R$, the load per direction is:

$$U=\frac{8\cdot N\cdot L_{wire}}{RPI\cdot R}$$

For $N=100$, $RPI=10$ ms and $R=100$ Mbit/s, $U=\frac{8\cdot100\cdot102}{0.01\cdot100\times10^{6}}\approx 0.082$, or about 8.2 % per direction on the controller port.

**Worst-case control loop** from an input change to the corresponding output reaction:

$$t_{loop}\lesssim RPI_{T\to O}+T_{scan}+RPI_{O\to T}+t_{net}+t_{dev}$$

Here $T_{scan}$ is the controller program scan time, $t_{net}$ is the network delay and $t_{dev}$ is the device update time. For example, with 5 ms RPIs in both directions and a 10 ms scan, the bound is about 20 ms plus network and device delays [typical worst case, depends on the controller and devices].

### Assemblies and Device Description (EDS)

An **Assembly object** (class 0x04) maps a set of attributes from different objects into a single contiguous byte block, which is what I/O connections transfer. Each assembly instance has an instance number, size and data layout. **Input assemblies** (produced by the device) and **output assemblies** (consumed by the device) are distinguished by their roles.

An **Electronic Data Sheet (EDS)** is a text file from the vendor that lets configuration tools describe a device without special code. It lists identity (vendor, product type and code, revision), supported connections and their allowed sizes and RPIs, assemblies and their members, and configurable parameters. The excerpt is abbreviated and illustrative, and real EDS files contain many more sections:

```plaintext
[File]
        DescText = "Example I/O Adapter";
        CreateDate = 01-15-2026;
        EDSRev = 1.0;

[Device]
        VendCode = 1234;
        VendName = "Example Corp";
        ProdType = 12;
        ProdTypeStr = "Communications Adapter";
        ProdCode = 100;
        MajRev = 1;
        MinRev = 1;
        ProdName = "Example I/O Adapter";

[Device Classification]
        Class1 = EtherNetIP;

[Assembly]
        ...   $ input assembly 100, output assembly 150, configuration assembly 102

[Connection Manager]
        ...   $ supported transport class triggers, sizes and RPI limits
```

### Routing and Unconnected_Send

CIP routes messages between networks and backplanes using **port segments** in the path. A port segment names a port number and the link address on that port. For example, the route `01 00` means "port 1 (backplane), slot 0", which is how a message reaches a controller in a chassis behind a communication module.

When a request must travel through one or more intermediate devices, it is wrapped in an **Unconnected_Send** (service `0x52`, sent to Connection Manager `20 06 24 01`). The structure is: priority/time tick (1), timeout ticks (1), message request size (2), the embedded request (padded to an even length), route path size (1, in words), reserved (1), and the route path. Each router along the path removes its hop and forwards the rest.

### Network Services

**TCP/IP Interface Object (0xF5).** Holds the IP configuration (address, mask, gateway, DNS, domain name), the configuration control (static, BOOTP or DHCP), the host name, the multicast TTL value and settings for IP address conflict detection.

**Multicast and IGMP.** T→O data is commonly multicast so several consumers can receive the same inputs. Multicast group addresses are allocated algorithmically starting from 239.192.1.0 by default and are configurable through the TCP/IP Interface Object. By default the IP **TTL of CIP multicast is 1**, so I/O multicast is not routed between subnets unless the TTL is raised.

On a switched network, multicast frames are flooded to every port unless the switches use **IGMP snooping** with an **IGMP querier** on the network. Without them, a few high-rate multicast producers can overload slow devices.

**Quality of Service (QoS Object 0x48).** CIP marks traffic with DSCP values and optionally 802.1Q priority tags. The default DSCP values in the QoS object are:

| Traffic | Default DSCP |
| --- | --- |
| Urgent I/O | 55 |
| Scheduled I/O | 47 |
| High priority I/O | 43 |
| Low priority I/O | 31 |
| Explicit messaging | 27 |
| PTP event messages | 59 |
| PTP general messages | 47 |

Switches must be configured to honor these markings for the prioritization to take effect.

**Device Level Ring (DLR).** DLR is a Layer 2 ring protocol for devices with embedded two-port switches (EtherType `0x80E1`). One **ring supervisor** blocks the ring on one port in normal operation and sends **beacon frames** in both directions (the default beacon interval is 400 µs). When the beacons stop arriving, a link or node fault is detected, the supervisor unblocks the ring and the network reconverges. Recovery times are typically a few milliseconds [typical value, depends on node count and settings]. Parallel redundancy (PRP) and other redundancy options also exist.

**CIP Sync (IEEE 1588 PTP).** CIP Sync distributes a common time base using IEEE 1588-2008 (PTPv2) with clock roles such as grandmaster, boundary clock and transparent clock. PTP uses UDP ports 319 (event) and 320 (general). With hardware time stamping, accuracy better than a microsecond is achievable [device-dependent]. Uses include time-stamped inputs, scheduled outputs, and sequence-of-events recording.

**CIP Motion.** CIP Motion runs real-time motion control over EtherNet/IP. The controller sends time-stamped axis commands (position, velocity, torque) at a fixed update period to drives that share the CIP Sync time base. The drives interpolate the commands between updates, which makes the control insensitive to network jitter.

### CIP Safety

**CIP Safety** carries safety-related data between safety controllers and safety I/O over the same network, following the **black channel** principle: the network, switches and standard communication stack are not trusted, and the safety layers in the end devices detect every possible communication error. It is specified in IEC 61784-3-2 and can support applications up to **SIL 3** (IEC 61508) and PLe / Category 4 (ISO 13849-1).

The safety measures include:

- **Redundant CRCs** and complemented data over the safety payload, to detect corruption.
- **Time stamps** and a time-coordination mechanism between producer and consumer, to detect delay, repetition and out-of-sequence delivery.
- **Unique node identification:** a 6-byte **Safety Network Number (SNN)** plus the node address uniquely identify each safety device on a network, to detect misrouted messages and wrong configuration.
- A **Safety Supervisor** and **Safety Validator** object in each device manage safety state and connection validation.
- A **safety open** (an extended Forward_Open) that checks the configuration signature before safety data is accepted.

If a check fails or a connection times out, the devices go to a defined safe state.

### CIP Security and Network Security

The base EtherNet/IP and CIP protocols have **no authentication, authorization or encryption**. Any host that can reach the device can read the Identity object, open connections, write attributes and invoke services such as Reset.

**CIP Security** adds security to the protocol:

- **Confidentiality and integrity** for explicit messaging uses TLS over TCP, and for implicit I/O uses DTLS over UDP. The ports assigned for secured traffic are TCP/UDP 2221 [Unverified: confirm in the current CIP Security specification].
- **Authentication** of devices uses X.509 certificates or pre-shared keys (the latter for resource-constrained devices).
- **Integrity-only** profiles can protect messages without encryption, and newer versions add user authentication and authorization at the object and service level.
- Supporting objects manage security configuration and certificates.

**Common risks**

- **Reconnaissance:** ListIdentity broadcasts reveal vendor, product and firmware.
- **Unauthorized writes and resets:** an attacker can change setpoints, stop a controller, or reset a device.
- **Rogue originators:** a Forward_Open from an unauthorized host can take over a connection or consume the target's limited connection slots.
- **Denial of service:** multicast storms (without IGMP control), or floods to TCP 44818.

**Mitigations**

1. **Segmentation:** separate EtherNet/IP into zones and conduits (IEC 62443), with VLANs and routing controls.
2. **Industrial firewalls with CIP-aware inspection**, permitting only expected originators, services and objects (for example, read-only services for monitoring hosts).
3. **IGMP snooping and a querier**, plus storm control, to protect against multicast flooding.
4. **CIP Security** on devices that support it, with a managed certificate lifecycle.
5. **Hardening:** disable unused services (web server, SNMP write, FTP), change default credentials and restrict engineering-tool access.
6. **Monitoring:** passive monitoring for new originators, unexpected Forward_Open requests, mode changes and firmware downloads.

### Integration with Industry 4.0 and CPS

- **Vertical integration:** edge gateways or controllers expose EtherNet/IP data to OPC UA and MQTT. Typical practice reads data through the controller (using tag access or an assembly) rather than adding extra connections to every field device.
- **Device asset data:** the Identity object, Ethernet Link counters (error and collision counters), and the DLR and TCP/IP objects provide asset identification and network health for digital twins and predictive maintenance.
- **Time:** CIP Sync provides a plant-wide time base, so events from different devices can be ordered precisely.
- **Convergence:** ODVA is working on Time-Sensitive Networking (TSN) for EtherNet/IP [Unverified: status evolves, check current ODVA publications], and EtherNet/IP is one of the protocols supported over the Advanced Physical Layer (APL, 10BASE-T1L single-pair Ethernet with power, up to 1000 m, intrinsically safe) for process plants.
- **Open-source and library support:** open-source stacks (for example OpENer for adapter devices, EIPScanner, libplctag, pycomm3, cpppo) allow lab and gateway implementations. Wireshark dissects the protocol with filters such as `enip`, `cip` and `cip.service`.

### Comparison with Related Protocols

| Property | EtherNet/IP | PROFINET IO | Modbus TCP |
| --- | --- | --- | --- |
| Governing body | ODVA | PROFIBUS & PROFINET International | Modbus Organization |
| Application model | Object-oriented CIP (class, instance, attribute) | Slots, subslots and records | Four primary tables (coils, registers) |
| Cyclic I/O | UDP 2222, producer/consumer, multicast or unicast | Ethernet frames (EtherType 0x8892), RT and IRT | Polled request/response on TCP 502 |
| Typical update times | About 1 ms and above | RT about 1 ms and above, IRT lower | Poll-dependent, not real-time |
| Time synchronization | CIP Sync (IEEE 1588) | PTCP (IRT) | None |
| Ring redundancy | DLR (also PRP/HSR options) | MRP, MRPD | None built in |
| Built-in security | CIP Security (optional) | Security classes (newer versions) | None (optional TLS specification) |

### Troubleshooting

| Symptom | Likely Cause | Check |
| --- | --- | --- |
| Device not discovered | Different subnet or VLAN, broadcast blocked, wrong interface | Subnet and VLAN, directed broadcast, firewall on UDP 44818 |
| Forward_Open fails, status 0x01 | See extended status below | Reply additional status field |
| Intermittent connection timeouts | RPI too fast for the device, packet loss, multicast flooding | Increase RPI or timeout multiplier, check IGMP snooping and counters |
| I/O works on a flat network, not through a router | Multicast TTL of 1, or router not forwarding multicast | TTL attribute of the TCP/IP Interface Object, use unicast |
| Slow or unstable network under load | Missing IGMP snooping, no QoS, broadcast storms | Enable IGMP querier and snooping, QoS, storm control |
| Ring recovery slow or loops | Missing or multiple DLR supervisors, non-DLR device in ring | DLR object status, ring layout |
| Wrong values in I/O data | Byte-order or data-type mismatch (little-endian), assembly layout misread | EDS assembly definition, data type sizes |

**Common Forward_Open extended status codes (general status 0x01)**

| Extended Status | Meaning |
| --- | --- |
| 0x0100 | Connection in use or duplicate Forward_Open |
| 0x0106 | Ownership conflict (another originator owns the target) |
| 0x0111 | RPI not supported |
| 0x0113 | Out of connections |
| 0x0114 | Vendor ID or product code mismatch (electronic keying) |
| 0x0115 | Device type mismatch (electronic keying) |
| 0x0116 | Revision mismatch (electronic keying) |
| 0x0117 | Invalid produced or consumed application path |
| 0x0119 | Non-listen-only connection not opened |
| 0x011A | Target object out of connections |
| 0x0203 | Connection timed out |
| 0x0204 | Unconnected request timed out |

### Design Best Practices

- **Use managed industrial switches** with IGMP snooping and querier, QoS (DSCP) support and storm control.
- **Choose RPIs by need.** Use fast RPIs only for data that truly changes quickly. Slower RPIs for the rest reduce load and avoid timeouts.
- **Use unicast** for T→O data when only one consumer exists or when I/O must cross routers.
- **Set sensible timeout multipliers** so a single lost packet does not drop a connection, while a real fault is still detected quickly enough for the process.
- **Plan IP addressing and VLANs** (static addresses or DHCP reservations) and keep a documented device list with firmware and EDS versions.
- **Use electronic keying** with the strictness appropriate to the device, so a wrong replacement part is caught at connection time.
- **Use DLR rings** for cable-break tolerance in line topologies, with one configured supervisor.
- **Use CIP Safety** for safety functions, and never rely on standard I/O for them.
- **Secure by design:** segment, enable CIP Security where devices support it, and restrict engineering access.

**Conclusion**

EtherNet/IP and CIP combine an object-oriented application model, a flexible connection-based producer/consumer I/O mechanism and standard Ethernet infrastructure. The same CIP object model, device profiles and services extend to time synchronization, motion, safety and security. In CPS and Industry 4.0 architectures, EtherNet/IP provides the field-level data path from devices to controllers, while gateways and standards such as OPC UA and MQTT bring that data to higher-level analytics. Careful network design (IGMP, QoS, redundancy, segmentation) is what turns a standard Ethernet network into a reliable control network.

**Related Topics**

- Common Industrial Protocol over DeviceNet (CAN) and ControlNet (CTDMA)
- CIP Safety and the Safety Validator object in depth
- CIP Security profiles, TLS/DTLS and certificate management
- CIP Sync, IEEE 1588 PTP and transparent clocks
- CIP Motion and coordinated multi-axis control
- Device Level Ring (DLR), Parallel Redundancy Protocol (PRP) and High-availability Seamless Redundancy (HSR)
- IGMP snooping, multicast design and industrial QoS
- Time-Sensitive Networking (IEEE 802.1AS, 802.1Qbv, 802.1CB)
- OPC UA and MQTT gateways for EtherNet/IP data
- Advanced Physical Layer (APL) and 10BASE-T1L