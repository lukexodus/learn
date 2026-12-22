## HART-IP

### Overview

HART-IP is the FieldComm Group's (formerly HCF) application-layer protocol for carrying HART commands and responses over standard IP networks, typically Ethernet. A host sends the same universal, common practice and device specific commands used on a 4-20 mA loop. They are wrapped in a small HART-IP header and carried over **TCP or UDP on port 5094**. The device or gateway can be a native HART-IP field device, a HART multiplexer, a HART-enabled I/O card, a WirelessHART gateway or a control-system I/O subsystem.

HART-IP does not replace HART. It adds an IP transport so that asset management software, DD-based hosts, FDT/DTM tools and control systems can reach HART devices without a serial modem or a point-to-point FSK link.

**Key Points**

- Transport: TCP or UDP, registered port 5094 (a secure variant is reported on 5095 [Unverified: confirm in the current specification]).
- Framing: an 8-byte HART-IP header, followed by a body whose length is given in the header.
- The HART command layer is unchanged: the body of a HART PDU message carries a HART frame without the preamble. Command numbers, response codes, device status and data layouts follow the HART specification.
- A client opens a **session**, optionally sends keep-alive messages, exchanges HART PDU messages and closes the session.
- A server can send **publish** (burst) messages to a client without polling.
- A gateway presents the HART devices behind it as **sub-devices**, reachable through gateway-specific commands (for example, Command 77, pass-through).
- The IP link is fast, but any field device behind a gateway is still limited by the 1200 bps HART FSK segment or the wireless mesh.
- Details such as message IDs, status codes, session limits, timer defaults and security options vary by specification revision. Verify against HCF_SPEC-085 and the FieldComm Group documentation for the revision in use.

### Why HART-IP

Classic HART access needs a serial or USB HART modem attached to the loop, so access is local to the wiring. Large plants hold thousands of HART devices. Most of them are connected to HART-capable analog I/O cards whose HART data goes unused. HART-IP addresses these problems:

1. **Remote access:** configuration and diagnostics run over the plant network, not from a handheld at the marshalling cabinet.
2. **Standard infrastructure:** Ethernet switches, routers and VLANs replace proprietary multiplexer buses.
3. **Concurrent access:** asset management, control and maintenance hosts can talk to the same gateway through separate sessions.
4. **Uniform access to wired and wireless devices:** a WirelessHART gateway and a wired multiplexer present the same HART-IP interface.
5. **Reuse of existing descriptions:** DD files and DTMs work over HART-IP, because the HART command layer is identical.

### Network Architecture

```mermaid
flowchart LR
    AMS[Asset management host] -->|HART-IP, TCP 5094| SW[Ethernet switch]
    DCS[DCS or PLC engineering] -->|HART-IP, TCP 5094| SW
    HH[Maintenance laptop with DTM] -->|HART-IP, TCP 5094| SW
    SW --> IO[HART-IP I/O system or multiplexer]
    SW --> WG[WirelessHART gateway]
    SW --> ND[Native HART-IP field device]
    IO -->|4-20 mA + HART FSK| F1[Field device]
    IO -->|4-20 mA + HART FSK| F2[Field device]
    WG -->|IEEE 802.15.4 mesh| W1[WirelessHART device]
    WG -->|IEEE 802.15.4 mesh| W2[WirelessHART device]
```

Three types of HART-IP servers exist in practice:

| Server type | Description |
| --- | --- |
| **Gateway or I/O system** | Terminates HART-IP on the IP side and talks HART FSK (or WirelessHART) to many field devices. Each field device appears as a sub-device. |
| **Native HART-IP device** | A field device with an Ethernet interface that implements HART-IP directly, with no FSK segment. Emerging Ethernet-APL (10BASE-T1L) instruments are a candidate platform [Inference: product availability varies]. |
| **Client** | A host application (asset management, DCS engineering, DTM frame) that opens sessions and issues requests. |

### Protocol Stack

| Layer | Content |
| --- | --- |
| Application | HART commands (universal, common practice, device specific) |
| HART-IP | 8-byte header, session management, HART PDU transport, publish messages |
| Transport | TCP or UDP, port 5094 |
| Network and link | IP over Ethernet (or any IP-capable medium) |

TCP is the usual choice. It provides ordered, reliable delivery and a natural session. UDP is allowed, and the sequence number in the header lets a client match replies to requests and detect loss. When UDP is used, the application handles retries and ordering [Unverified: details of UDP session handling depend on the specification revision].

### HART-IP Message Format

Every HART-IP message begins with an 8-byte header.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 860 210" width="860" height="210" font-family="sans-serif" font-size="12">
<text x="430" y="22" text-anchor="middle" font-weight="bold" fill="currentColor">HART-IP Message Layout (svg_diagram)</text>
<g fill="none" stroke="#2b6cb0" stroke-width="1.5">
<rect x="20" y="40" width="80" height="60" />
<rect x="100" y="40" width="90" height="60" />
<rect x="190" y="40" width="90" height="60" />
<rect x="280" y="40" width="80" height="60" />
<rect x="360" y="40" width="120" height="60" />
<rect x="480" y="40" width="120" height="60" />
<rect x="600" y="40" width="240" height="60" stroke-dasharray="5 3" />
</g>
<g text-anchor="middle" fill="currentColor">
<text x="60" y="66">Version</text><text x="60" y="84" font-size="11">1 byte</text>
<text x="145" y="66">Message Type</text><text x="145" y="84" font-size="11">1 byte</text>
<text x="235" y="66">Message ID</text><text x="235" y="84" font-size="11">1 byte</text>
<text x="320" y="66">Status</text><text x="320" y="84" font-size="11">1 byte</text>
<text x="420" y="66">Sequence Number</text><text x="420" y="84" font-size="11">2 bytes</text>
<text x="540" y="66">Byte Count</text><text x="540" y="84" font-size="11">2 bytes</text>
<text x="720" y="66">Body</text><text x="720" y="84" font-size="11">Byte Count minus 8 bytes</text>
</g>
<line x1="20" y1="125" x2="600" y2="125" stroke="#718096" stroke-width="1.5" />
<line x1="20" y1="119" x2="20" y2="131" stroke="#718096" stroke-width="1.5" />
<line x1="600" y1="119" x2="600" y2="131" stroke="#718096" stroke-width="1.5" />
<text x="310" y="147" text-anchor="middle" fill="currentColor">Fixed header: 8 bytes, big-endian multi-byte fields</text>
<text x="430" y="180" text-anchor="middle" fill="currentColor" font-size="11">Byte Count is the length of the whole message including the 8-byte header, which allows stream parsing over TCP.</text>
</svg>

| Field | Size | Description |
| --- | --- | --- |
| Version | 1 byte | HART-IP protocol version (version 1 is the original widely deployed one; later revisions exist [Unverified]) |
| Message Type | 1 byte | 0 = Request, 1 = Response, 2 = Publish (notification), 3 = Error, 15 = NAK |
| Message ID | 1 byte | Selects the function: 0 = Session Initiate, 1 = Session Close, 2 = Keep Alive, 3 = HART PDU (further IDs exist in some revisions, for example audit log access) |
| Status | 1 byte | 0 in requests. In responses it carries the result of the HART-IP operation. Command-level errors stay in the HART response code inside the PDU |
| Sequence Number | 2 bytes | Chosen by the client for each request, echoed in the response so replies can be matched |
| Byte Count | 2 bytes | Total length of the message, including the 8 header bytes |

Message type codes and IDs follow the commonly published layout. Confirm values against the specification revision in use [Unverified].

### Message IDs and Their Bodies

#### Session Initiate (ID 0)

The request body is 5 bytes.

| Offset | Size | Content |
| --- | --- | --- |
| 0 | 1 | Master type: 1 = primary master, 0 = secondary master |
| 1 | 4 | Inactivity close timer in milliseconds |

The server replies with the same body layout, where the timer value is the one it will actually apply. The server closes a session if no message arrives within that time.

#### Keep Alive (ID 2)

The request has no body. The server's response also has no body. The client sends it periodically, at a fraction of the inactivity timer, to hold an otherwise idle session open.

#### Session Close (ID 1)

The client sends a request with no body, and the server releases the session. A server also closes the TCP connection when the inactivity timer expires.

#### HART PDU (ID 3)

The body is a HART command frame in token-passing format, **without the preamble**. It contains the delimiter, the address (1 or 5 bytes), the command number, the byte count, the data (with the two status bytes in a response) and the check byte [Unverified: confirm check byte handling in the revision in use]. Because of this, any code that builds or parses HART frames at the application layer can be reused with the FSK-specific parts removed.

The HART address inside the PDU carries the master address bit. This ties the HART-IP session type (primary or secondary master) to the HART master model, in which the HART protocol permits two masters.

#### Publish (Message Type 2)

A server sends publish messages to a client with an active session, carrying a burst-mode response (for example Command 1 or Command 3 data from a device). This lets a gateway forward burst data without client polling.

### Session Lifecycle

```mermaid
sequenceDiagram
    participant C as HART-IP Client
    participant S as HART-IP Server (gateway)
    participant D as HART Device
    C->>S: TCP connect to port 5094
    C->>S: Session Initiate (master type, inactivity timer)
    S-->>C: Session Initiate response (accepted timer)
    C->>S: HART PDU request (Command 0)
    S->>D: HART FSK request
    D-->>S: HART FSK response
    S-->>C: HART PDU response
    C->>S: Keep Alive (when idle)
    S-->>C: Keep Alive response
    S-->>C: Publish message (burst data)
    C->>S: Session Close
    S-->>C: Session Close response
```

A typical client does the following:

1. Opens a TCP connection to the server on port 5094.
2. Sends **Session Initiate** with its master type and a proposed inactivity timer, and reads the accepted values.
3. Discovers or addresses devices, then issues HART PDU requests with unique sequence numbers.
4. Sends **Keep Alive** messages during idle periods.
5. Sends **Session Close** and shuts the connection when done.

The number of simultaneous sessions a server supports is implementation-defined, and some servers limit sessions to a small number (for instance one primary and one secondary) [Unverified]. A client should handle a refusal gracefully.

### Worked Example: Frames on the Wire

The example uses hypothetical device values (manufacturer ID `0x1A`, device type `0x07`, device ID `0x123456`). Multi-byte numbers are big-endian.

#### Session Initiate Request

Primary master, inactivity timer of 60 000 ms (`0x0000EA60`), sequence number 1:

```plaintext
01 00 00 00 | 00 01 | 00 0D | 01 | 00 00 EA 60
version=1     seq=1   len=13  master=primary, timer=60000 ms
type=0 (request), id=0 (session initiate), status=0
```

The total is 8 header bytes plus 5 body bytes, so the byte count is 13.

#### HART PDU Request: Command 1 (Read Primary Variable)

The body is the long-frame request without preamble: delimiter `82`, address `9A 07 12 34 56`, command `01`, byte count `00`, check byte `6E`.

```plaintext
01 00 03 00 | 00 02 | 00 11 | 82 9A 07 12 34 56 01 00 6E
version=1     seq=2   len=17  HART PDU (9 bytes)
type=0 (request), id=3 (HART PDU)
```

The check byte is the XOR of all PDU bytes before it:

$$82 \oplus 9A \oplus 07 \oplus 12 \oplus 34 \oplus 56 \oplus 01 \oplus 00 = 6E$$

#### HART PDU Response

PV = 12.5 psi, response code 0 and device status 0:

```plaintext
01 01 03 00 | 00 02 | 00 18 | 86 9A 07 12 34 56 01 07 00 00 06 41 48 00 00 62
version=1     seq=2   len=24  HART PDU (16 bytes)
type=1 (response), id=3
```

The PDU byte count `07` covers two status bytes plus five data bytes (unit code `06` and the float `41 48 00 00` = 12.5). The sequence number 2 matches the request.

### Python Sketch: Building and Parsing HART-IP Frames

This is a teaching model of message construction and parsing only. It does not open a network connection and does not handle expansion bytes, retries or errors beyond a checksum test.

```python
import struct
from functools import reduce

MSG_REQUEST, MSG_RESPONSE, MSG_PUBLISH, MSG_ERROR, MSG_NAK = 0, 1, 2, 3, 15
ID_SESSION_INIT, ID_SESSION_CLOSE, ID_KEEP_ALIVE, ID_HART_PDU = 0, 1, 2, 3

def xor(data: bytes) -> int:
    return reduce(lambda a, b: a ^ b, data, 0)

def hartip_msg(msg_type, msg_id, seq, body=b"", status=0, version=1):
    return struct.pack(">BBBBHH", version, msg_type, msg_id, status,
                       seq, 8 + len(body)) + body

def parse_hartip(buf: bytes):
    ver, mtype, mid, status, seq, length = struct.unpack(">BBBBHH", buf[:8])
    if length != len(buf):
        raise ValueError("byte count does not match message length")
    return ver, mtype, mid, status, seq, buf[8:length]

def hart_request_pdu(cmd, addr5: bytes, data=b""):
    body = bytes([0x82]) + addr5 + bytes([cmd, len(data)]) + data
    return body + bytes([xor(body)])

def parse_hart_reply(pdu: bytes):
    alen = 5 if pdu[0] & 0x80 else 1
    cmd, bc = pdu[1 + alen], pdu[2 + alen]
    end = 3 + alen + bc
    if xor(pdu[:end]) != pdu[end]:
        raise ValueError("checksum mismatch")
    p = pdu[3 + alen:end]
    return cmd, p[0], p[1], p[2:]       # command, response code, device status, data

def hexs(b):
    return " ".join(f"{x:02X}" for x in b)

# Session initiate: primary master, 60 000 ms inactivity timer
init = hartip_msg(MSG_REQUEST, ID_SESSION_INIT, 1, struct.pack(">BI", 1, 60000))
print(hexs(init))

# Command 1 request to a long address
addr = bytes([0x9A, 0x07, 0x12, 0x34, 0x56])
req = hartip_msg(MSG_REQUEST, ID_HART_PDU, 2, hart_request_pdu(1, addr))
print(hexs(req))

# Parse a captured response
reply = bytes.fromhex("0101030000020018" + "869A0712345601070000064148000062")
ver, mtype, mid, status, seq, pdu = parse_hartip(reply)
print(f"HART-IP v{ver} type={mtype} id={mid} status={status} seq={seq} length={len(reply)}")
cmd, rc, dev_status, data = parse_hart_reply(pdu)
pv = struct.unpack(">f", data[1:5])[0]
print(f"cmd={cmd} rc={rc} dev_status=0x{dev_status:02X} PV={pv} unit={data[0]}")
```

**Output**

```plaintext
01 00 00 00 00 01 00 0D 01 00 00 EA 60
01 00 03 00 00 02 00 11 82 9A 07 12 34 56 01 00 6E
HART-IP v1 type=1 id=3 status=0 seq=2 length=24
cmd=1 rc=0 dev_status=0x00 PV=12.5 unit=6
```

A production client would add a TCP stream reader that reads 8 header bytes, takes the byte count and then reads the remaining bytes. It would also add per-request timeouts, sequence-number tracking, keep-alive scheduling and reconnection logic.

### Device Discovery and Gateway Sub-Devices

A native HART-IP device answers HART commands about itself. A gateway or I/O system has to expose many devices behind one IP address, so it uses **sub-device** addressing and a set of gateway-oriented commands.

| Command | Name | Purpose |
| --- | --- | --- |
| 0, 11, 21 | Read Unique Identifier (and by tag or long tag) | Identify the addressed device. At a gateway, identifies the gateway itself |
| 74 | Read I/O System Capabilities | Reports the number of I/O cards, channels, sub-devices and supported sessions |
| 75 | Poll Sub-Device | Triggers or reads a poll of a sub-device |
| 77 | Send Command to Sub-Device (pass-through) | Carries a complete embedded HART command to a specific I/O card, channel and device |
| 78 | Read Aggregated Commands | Returns the results of several commands in one transaction to cut round trips |
| 84 | Read Sub-Device Identity Summary | Lists identity data for a sub-device by index |
| 85 | Read I/O Channel Statistics | Communication counters per channel |
| 86 | Read Sub-Device Statistics | Communication counters per sub-device |

The exact payload layouts and command numbering for the I/O system commands are defined in the HART command specifications [Unverified: confirm against the current command summary]. The general discovery pattern is:

```mermaid
flowchart TD
    A[Open session, send Session Initiate] --> B[Send Command 0 to the server]
    B --> C[Send Command 74: read I/O system capabilities]
    C --> D[Loop over sub-device indexes: Command 84]
    D --> E[Record each sub-device long address and identity]
    E --> F[Select DD or DTM from manufacturer ID, device type and revision]
    F --> G[Use Command 77 pass-through or direct addressing for device commands]
```

For a pass-through request, the HART-IP client wraps the HART command in the gateway command. The gateway then reformats it as an FSK frame (or a WirelessHART message), sends it to the target device and returns the device's reply inside the response.

### Timing and Throughput

HART-IP removes the modem bottleneck on the host side, but the field segment keeps its own timing.

**FSK segment.** A Command 1 transaction on a wired HART loop takes roughly 0.3 s on the wire for the frames themselves and typically 0.4-0.5 s with turnaround and gaps (see the frame timing at 1200 bps with 11-bit characters) [Unverified exact figures].

**Cycle time for a serial multiplexer.** If a gateway polls $N$ devices one after another, one full refresh takes

$$T_{\text{cycle}} \approx N \times T_{\text{transaction}}$$

For 32 devices at 0.4 s:

$$T_{\text{cycle}} \approx 32 \times 0.4 = 12.8\ \text{s}$$

**Parallel channels.** A HART-enabled I/O card with an independent modem on every channel can poll all channels at the same time. The refresh for 32 point-to-point devices is then close to a single transaction, about 0.4 s, as long as the card's processor and the IP link can keep up.

**IP latency.** On a switched Ethernet network the round trip is typically on the order of a millisecond, which is negligible compared with the FSK time. The gateway's internal scheduling and polling policy usually dominates the response time a client experiences [Inference: varies by product].

**Aggregation.** Using Command 78 (aggregated commands) or publish messages reduces round trips when many values are read per device.

### Publish (Burst) Messages over IP

Burst mode in a field device sends a response message repeatedly without a request. On a HART-IP server this can be forwarded to subscribed clients as Message Type 2.

- The client keeps its session open and reads publish messages from the stream.
- The server decides which burst messages to forward, based on its configuration.
- Publish messages avoid polling load on the field segment, and the FSK burst rate of about 3-4 updates per second per device is the practical upper bound for point-to-point loops [Unverified exact rate].

A client must read incoming messages continuously, because Message Type 2 frames can arrive in between a request and its response.

### Security

The original HART-IP has no built-in authentication or encryption, and anyone who can reach port 5094 can read and write device parameters, including range values, fixed current mode and write-protect settings. Treat an unsecured HART-IP connection as a trusted control-network service.

| Measure | Notes |
| --- | --- |
| **Network segmentation** | Place gateways and clients in a dedicated VLAN or zone with firewall rules limiting TCP and UDP 5094 to authorized hosts (IEC 62443 zone and conduit model) |
| **Secure HART-IP** | Later revisions add TLS (for TCP) or DTLS (for UDP), with certificate-based authentication, and audit logging [Unverified: confirm secure port, version and supported cipher suites] |
| **Device write protection** | Use the device's write-protect setting so that remote sessions cannot change configuration unless unlocked |
| **Role-based access** | Restrict which clients can open primary or secondary master sessions, and log changes |
| **Monitoring** | Alert on new clients, unusual write commands (for example Command 40 fixed-current mode) and session floods |

**Important:** A command that forces a fixed loop current or changes ranges can disturb a running process. Operators should put the control loop in manual before remote testing, exactly as for local HART work.

### Relationship to Other HART Technologies

| Technology | Relationship to HART-IP |
| --- | --- |
| **HART FSK** | The field-side physical layer behind many HART-IP gateways. HART-IP is the host-side transport |
| **WirelessHART** | A gateway exposes wireless devices as HART-IP sub-devices, hiding the 802.15.4 mesh from the client |
| **DD / EDDL** | A DD host uses HART-IP as its communication channel and interprets device specific commands as usual |
| **FDT / DTM** | A HART-IP CommDTM (or gateway DTM) lets device DTMs communicate through IP |
| **FDI** | FDI hosts can use HART-IP as the transport to devices, with FDI device packages supplying the descriptions |
| **OPC UA** | Often layered above an asset management system: HART-IP gets data to the server, and OPC UA distributes it to higher-level applications [Inference: product-specific] |

### Deployment Scenarios

1. **Brownfield asset management.** An existing DCS I/O card with HART support gains a HART-IP interface. The asset management server opens sessions and reads diagnostics from thousands of devices without touching the control path.
2. **WirelessHART monitoring.** A gateway publishes wireless instrument data over HART-IP to a historian or monitoring application.
3. **Remote maintenance.** A technician connects a laptop with a DTM frame to the plant network and uses HART-IP, instead of walking to the cabinet with a handheld.
4. **Greenfield native devices.** Instruments with an Ethernet-APL interface can speak HART-IP directly, which keeps the HART data model and tools while removing the 4-20 mA loop [Inference: depends on vendor offerings].

### Design and Implementation Guidance

- **Open one session per master role.** Use primary for the main host and secondary for maintenance tools, mirroring the HART two-master model.
- **Choose a sensible inactivity timer** and send keep-alive messages at a fraction of it (for example one third) so that brief network hiccups do not close the session.
- **Use unique, incrementing sequence numbers** to match responses, especially if several requests are in flight.
- **Respect the field segment.** Do not flood a gateway with requests for the same loop, because the 1200 bps link is the bottleneck and gateway queues are finite.
- **Handle errors at both levels.** A HART-IP status or an error message type indicates a transport or session problem, while the HART response code in the PDU indicates a command problem.
- **Read stream boundaries by byte count.** Over TCP, never assume one `recv` returns one message.
- **Use long-frame addressing** after discovery, since it does not depend on polling addresses.
- **Check descriptions against revisions.** Select the DD or DTM using the manufacturer ID, device type and device revision from Command 0, as with any HART link.

### Troubleshooting

| Symptom | Likely Cause | Check |
| --- | --- | --- |
| TCP connection refused | Wrong port, server not running HART-IP, or firewall block | Confirm port 5094 (or the secure port), service status and ACLs |
| Session Initiate rejected | Too many sessions or unsupported version | Close stale sessions, check the supported version and session limit |
| Session drops after idle time | Inactivity timer expired with no keep-alive | Send Keep Alive at a fraction of the timer |
| Responses do not match requests | Duplicate or reused sequence numbers | Use unique sequence numbers per outstanding request |
| HART PDU error or NAK | Malformed PDU, bad check byte or unsupported message ID | Verify byte count, delimiter, address format and check byte |
| Reply shows HART response code 64 | Command not implemented by the device | Compare against the command set from Command 0 |
| Long or variable response times | FSK segment slow, device busy, serial polling at gateway | Look at loop noise, capacitance, gateway polling cycle and device-busy codes |
| Missing sub-devices | Gateway not scanning the channel or wrong sub-device index | Run Command 74 and Command 84 across all indexes, and check gateway configuration |
| Burst data not arriving | Burst not enabled on device or session not subscribed | Check device burst configuration and that the client reads Message Type 2 |

### Conclusion

HART-IP carries the unchanged HART command set over TCP or UDP on port 5094, using an 8-byte header that identifies the message type, function, sequence and length. A session-oriented model with keep-alive and optional publish messages lets multiple hosts reach HART devices through gateways, I/O systems, wireless gateways or native IP devices. The IP segment is fast, but timing at the field edge remains governed by the 1200 bps FSK link or the wireless mesh, and the gateway's polling design. Security needs deliberate attention, because the original protocol is unauthenticated, so network segmentation and the secure variants of the protocol are essential in production. Because the command layer is identical to wired HART, DD, DTM and FDI tools work over HART-IP with no change to their device knowledge.

**Related Topics**

- HART command structure: universal, common practice and device specific commands
- HART FSK physical layer and point-to-point or multidrop wiring
- WirelessHART architecture and gateways
- Device Descriptions (EDDL), FDT/DTM and FDI device packages
- Ethernet-APL and 10BASE-T1L for field instruments
- OPC UA integration for asset management data
- Industrial network segmentation and IEC 62443 zones and conduits
- Secure HART-IP: TLS, DTLS and certificate management
- HART-enabled I/O systems and asset management best practices