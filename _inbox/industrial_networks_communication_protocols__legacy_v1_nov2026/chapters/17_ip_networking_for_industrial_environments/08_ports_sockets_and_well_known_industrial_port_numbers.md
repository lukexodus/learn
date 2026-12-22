## Ports, Sockets, and Well Known Industrial Port Numbers

### Overview

In an IP-based industrial network, an **IP address** identifies a device (a PLC, drive, RTU, gateway, or HMI), and a **port number** identifies the application or service on that device. A **socket** is the operating-system endpoint that combines an address, a port, and a transport protocol so that applications can send and receive data. Industrial protocols such as Modbus/TCP, EtherNet/IP, OPC UA, DNP3, and IEC 60870-5-104 are tied to registered ports. Firewalls, network monitoring, and asset discovery all depend on these assignments, so engineers need to know them.

**Key Points**

- A port is a 16-bit unsigned integer carried in every TCP and UDP header.
- TCP and UDP port spaces are independent, so TCP 502 and UDP 502 are different endpoints.
- A socket is identified by a 5-tuple: protocol, local IP, local port, remote IP, remote port.
- Many industrial protocols use a well-known **server port** (for example 502 or 44818) and an OS-assigned **ephemeral client port**.
- Several real-time Ethernet protocols (PROFINET RT, EtherCAT, POWERLINK, GOOSE, Sampled Values) run directly over Ethernet and have no port numbers at all.
- A port number suggests a protocol but does not prove it. Any service can be bound to any port.

---

### Port Number Fundamentals

#### Transport-Layer Role

**TCP** (Transmission Control Protocol) provides reliable, ordered, connection-oriented byte streams. **UDP** (User Datagram Protocol) provides connectionless, unreliable datagrams with minimal overhead. Both carry a 16-bit source port and a 16-bit destination port at the start of their headers. The pair of ports lets the receiving OS deliver each segment or datagram to the correct process, which is called **demultiplexing**.

The port field is 16 bits wide, so the total port space is:

$$2^{16} = 65536 \text{ values (0 to 65535)}$$

Port 0 is reserved and must not be used for normal communication.

#### IANA Port Ranges

The Internet Assigned Numbers Authority (IANA) maintains the Service Name and Transport Protocol Port Number Registry and divides the space into three ranges.

| Range | Name | Typical Use |
| --- | --- | --- |
| 0–1023 | System (Well-Known) Ports | Core services (HTTP 80, SSH 22) and some older industrial protocols (Siemens S7 and IEC 61850 MMS on 102, Modbus-related security on 802) |
| 1024–49151 | User (Registered) Ports | Most industrial protocols registered with IANA (Modbus 502 is in the system range; EtherNet/IP 44818, OPC UA 4840, DNP3 20000, IEC 104 2404) |
| 49152–65535 | Dynamic / Private / Ephemeral Ports | Client-side source ports assigned automatically by the OS |

Binding to a port below 1024 normally requires elevated privilege on Unix-like systems (root or `CAP_NET_BIND_SERVICE` on Linux). This is why PLC and gateway firmware, which runs with full privilege, can listen on 502 or 102, while a Python simulator run by a regular user usually cannot.

#### Ephemeral Port Ranges

When an application opens an outbound connection without choosing a local port, the OS selects one from its ephemeral range. The defaults differ between operating systems and can be changed, so they vary by version and configuration.

| Operating System | Typical Default Ephemeral Range |
| --- | --- |
| Linux (`net.ipv4.ip_local_port_range`) | 32768–60999 |
| Windows (Vista / Server 2008 and later) | 49152–65535 |
| IANA suggested | 49152–65535 |

The number of simultaneous connections one client IP can open to a single server address and port is bounded by the ephemeral range size:

$$N_{eph} = P_{end} - P_{start} + 1$$

For the Linux default:

$$N_{eph} = 60999 - 32768 + 1 = 28232$$

For the IANA range:

$$N_{eph} = 65535 - 49152 + 1 = 16384$$

This matters for SCADA front-ends and protocol gateways that poll many devices. The limit applies per destination (IP, port) pair, so polling many different PLCs does not exhaust the pool. Aggressive reconnect loops against one device can, because closed TCP connections linger in the `TIME_WAIT` state.

---

### Sockets

#### What a Socket Is

A **socket** is the programming abstraction, usually the Berkeley (BSD) sockets API or Winsock, through which an application uses the network stack. A socket is created by specifying an address family (such as IPv4 or IPv6) and a type:

| Socket Type | Transport | Industrial Use |
| --- | --- | --- |
| `SOCK_STREAM` | TCP | Modbus/TCP, EtherNet/IP explicit messaging, OPC UA binary, DNP3, IEC 104, S7comm, MMS |
| `SOCK_DGRAM` | UDP | EtherNet/IP implicit (I/O) messaging, BACnet/IP, PROFINET RPC, OPC UA PubSub, PTP |
| `SOCK_RAW` / packet sockets | Layer 2 | PROFINET RT, EtherCAT, GOOSE, LLDP (protocols without ports) |

#### The 5-Tuple

Every active connection or flow is uniquely identified by:

$$\text{Socket} = (\text{protocol},\ \text{local IP},\ \text{local port},\ \text{remote IP},\ \text{remote port})$$

Two connections to the same server port are different sockets as long as any element of the tuple differs. This is how one PLC listening on TCP 502 can serve several SCADA clients at once: each client arrives from a different remote IP or a different ephemeral port.

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 360" width="780" height="360" role="img" aria-label="Socket Demultiplexing on a PLC (svg_diagram)">
<title>Socket Demultiplexing on a PLC (svg_diagram)</title>
<rect x="0" y="0" width="780" height="360" fill="#ffffff" />
<text x="390" y="28" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="16" font-weight="bold" fill="#1a1a1a">Socket Demultiplexing on a PLC (svg_diagram)</text>
<rect x="20" y="70" width="210" height="80" rx="8" fill="#e8f1fb" stroke="#2b6cb0" stroke-width="2" />
<text x="125" y="98" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="14" font-weight="bold" fill="#1a1a1a">HMI</text>
<text x="125" y="120" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="13" fill="#1a1a1a">IP 10.10.20.5</text>
<text x="125" y="138" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="13" fill="#1a1a1a">ephemeral port 49321</text>
<rect x="20" y="210" width="210" height="80" rx="8" fill="#e8f1fb" stroke="#2b6cb0" stroke-width="2" />
<text x="125" y="238" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="14" font-weight="bold" fill="#1a1a1a">SCADA Server</text>
<text x="125" y="260" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="13" fill="#1a1a1a">IP 10.10.20.6</text>
<text x="125" y="278" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="13" fill="#1a1a1a">ephemeral port 51004</text>
<rect x="470" y="60" width="290" height="250" rx="10" fill="#f5f5f0" stroke="#4a5568" stroke-width="2" />
<text x="615" y="88" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="14" font-weight="bold" fill="#1a1a1a">PLC 10.10.10.10</text>
<rect x="490" y="105" width="250" height="44" rx="6" fill="#fff4d6" stroke="#b7791f" stroke-width="1.5" />
<text x="615" y="132" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="13" fill="#1a1a1a">LISTEN socket: TCP *:502</text>
<rect x="490" y="165" width="250" height="44" rx="6" fill="#e6f6ea" stroke="#2f855a" stroke-width="1.5" />
<text x="615" y="185" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#1a1a1a">Connected socket #1</text>
<text x="615" y="201" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#1a1a1a">TCP 10.10.20.5:49321 to :502</text>
<rect x="490" y="225" width="250" height="44" rx="6" fill="#e6f6ea" stroke="#2f855a" stroke-width="1.5" />
<text x="615" y="245" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#1a1a1a">Connected socket #2</text>
<text x="615" y="261" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#1a1a1a">TCP 10.10.20.6:51004 to :502</text>
<line x1="230" y1="110" x2="470" y2="187" stroke="#2b6cb0" stroke-width="2" />
<line x1="230" y1="250" x2="470" y2="247" stroke="#2b6cb0" stroke-width="2" />
<text x="350" y="130" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#2b6cb0">dst port 502</text>
<text x="350" y="272" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#2b6cb0">dst port 502</text>
<text x="615" y="296" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#4a5568">One listening socket spawns one connected socket per client 5-tuple</text>
</svg>

#### Listening vs. Connected Sockets

A TCP server creates a **listening socket** bound to a well-known port. When a client completes the three-way handshake, the OS creates a **new connected socket** for that client. The listening socket stays open to accept further clients, and the server's local port stays the same (502 in the diagram). Only the remote address and port differ between connected sockets.

#### TCP Connection Lifecycle

```mermaid
sequenceDiagram
    participant C as Client (HMI) 10.10.20.5
    participant S as Server (PLC) 10.10.10.10
    Note over S: socket, bind port 502, listen
    Note over C: socket, OS picks ephemeral port 49321
    C->>S: SYN (src 49321, dst 502)
    S->>C: SYN-ACK (src 502, dst 49321)
    C->>S: ACK
    Note over S: accept returns connected socket
    C->>S: Modbus request (MBAP + PDU)
    S->>C: Modbus response
    C->>S: FIN
    S->>C: ACK + FIN
    C->>S: ACK
    Note over C: TIME_WAIT before the port is reusable
```

**Key Points**

- Client and server use different port roles: the server port is fixed, the client port is ephemeral.
- Closing a connection leaves the client-side socket in `TIME_WAIT` (commonly 60 seconds on Linux, implementation-dependent). Frequent short-lived connections to one PLC can therefore consume ephemeral ports.
- Many PLCs support only a small number of simultaneous TCP connections, often single digits to a few dozen depending on model and firmware. Check the vendor datasheet. Stale connections from crashed clients can block new ones until a TCP keepalive or an application timeout releases them.

---

### Transport Choice in Industrial Systems

| Traffic Pattern | Preferred Transport | Reason | Example |
| --- | --- | --- | --- |
| Request/response configuration, diagnostics, SCADA polling | TCP | Reliable delivery, ordering, flow control | Modbus/TCP, CIP explicit messaging, MMS, OPC UA binary |
| Cyclic real-time I/O exchange | UDP (unicast or multicast) | Low latency and no retransmission delay. Stale data is useless, so a late retransmit has no value | EtherNet/IP implicit I/O on UDP 2222 |
| Discovery and broadcast | UDP broadcast or multicast | Reaches unknown devices without prior configuration | EtherNet/IP List Identity, BACnet Who-Is, KNXnet/IP search |
| Hard real-time deterministic control | Layer 2 (no IP/ports) | Minimal stack latency and deterministic scheduling | PROFINET RT/IRT, EtherCAT, POWERLINK, SERCOS III |
| Time synchronization | UDP and Layer 2 | Hardware timestamping | IEEE 1588 PTP on UDP 319/320 or EtherType 0x88F7 |

---

### Well Known Industrial Port Numbers

The tables below list commonly encountered assignments. The IANA registry is authoritative for registered ports. Vendor-specific ports and defaults can change between firmware versions and are often user-configurable, so always confirm against the device documentation.

#### Industrial Automation and Fieldbus-over-IP Protocols

| Protocol | Port | Transport | Purpose / Notes |
| --- | --- | --- | --- |
| Modbus/TCP | 502 | TCP | Modbus Application Protocol over TCP (MBAP header). IANA service name `mbap` |
| Modbus/TCP Security | 802 | TCP | Modbus/TCP wrapped in TLS (`mbaps`) |
| EtherNet/IP explicit messaging | 44818 | TCP and UDP | CIP encapsulation: session registration, unconnected messaging, List Identity, List Services |
| EtherNet/IP implicit (Class 0/1) I/O | 2222 | UDP | Cyclic connected I/O between scanner and adapter, unicast or multicast |
| CIP Security (EtherNet/IP over TLS/DTLS) | 2221 | TCP (TLS) / UDP (DTLS) | Secured EtherNet/IP transport |
| PROFINET Context Manager / RPC | 34964 | UDP (also TCP registered) | DCE/RPC endpoint for connection establishment and record data |
| PROFINET RT unicast / multicast (IANA) | 34962 / 34963 | TCP and UDP | Registered. Real-time cyclic data normally travels over Layer 2 (EtherType 0x8892) |
| OPC UA binary (`opc.tcp`) | 4840 | TCP (UDP registered) | Client/server UA Connection Protocol with secure channel. Also the default for PubSub UADP datagrams |
| OPC UA over TLS/HTTPS | 4843 | TCP | Registered port for `opc.https`. HTTPS on 443 is also commonly used |
| OPC Classic (DA/HDA/AE) | 135 plus dynamic | TCP | DCOM/RPC endpoint mapper, then dynamic high ports for object servers |
| EtherCAT (UDP encapsulation) | 34980 | UDP | EtherCAT frames tunneled over UDP. Native EtherCAT uses EtherType 0x88A4 |
| HART-IP | 5094 | TCP and UDP | HART commands over IP |
| FOUNDATION Fieldbus HSE | 1089 / 1090 / 1091 | TCP and UDP | Annunciation, FMS, and system management |
| Siemens S7comm / S7CommPlus | 102 | TCP | ISO-on-TCP (RFC 1006 / TPKT + COTP) |
| Omron FINS | 9600 | UDP and TCP | FINS command protocol (default, configurable) |
| GE SRTP | 18245 | TCP | GE Fanuc/Emerson PLC service request transport |
| Beckhoff ADS | 48898 (TCP), 48899 (UDP) | TCP / UDP | ADS/AMS routing and discovery. Secure ADS commonly uses 8016 (TCP) |
| CODESYS runtime / gateway | 11740, 1217, 1200, 2455 | TCP | Varies by CODESYS V2/V3 and by OEM runtime |
| Mitsubishi MELSEC MC / SLMP | User-defined (often in the 5000 range) | TCP / UDP | No single fixed standard port. Set in the CPU or module parameters |
| CC-Link IE Field Basic | 61450 / 61451 | UDP | [Unverified] Cyclic and transient ports. Confirm in vendor documentation |

#### Power System and Utility Protocols

| Protocol | Port | Transport | Purpose / Notes |
| --- | --- | --- | --- |
| DNP3 | 20000 | TCP and UDP | Distributed Network Protocol 3 over IP |
| DNP3 Secure (TLS) | 19999 | TCP | DNP3 over TLS (IANA `dnp-sec`) |
| IEC 60870-5-104 | 2404 | TCP | Telecontrol protocol for SCADA. IANA `iec-104` |
| IEC 60870-5-104 Secure | 19998 | TCP | IEC 104 secured with IEC 62351-3 TLS (IANA `iec-104-sec`) |
| IEC 61850 MMS | 102 | TCP | Manufacturing Message Specification over ISO-on-TCP |
| IEC 61850 MMS over TLS | 3782 | TCP | Secure MMS per IEC 62351-3. Verify against the current registry and vendor profile |
| IEC 61850 R-GOOSE / R-SV | 102 | UDP | Routable GOOSE and Sampled Values (IEC 61850-90-5) |
| IEC 61850 GOOSE / SV (non-routable) | None | Layer 2 | EtherTypes 0x88B8 (GOOSE) and 0x88BA (SV) |
| ICCP / TASE.2 (IEC 60870-6) | 102 | TCP | Inter-control-center communication |
| AVEVA/OSIsoft PI Data Archive | 5450 | TCP | Historian access (vendor-specific) |

#### Building Automation Protocols

| Protocol | Port | Transport | Purpose / Notes |
| --- | --- | --- | --- |
| BACnet/IP | 47808 (0xBAC0) | UDP | BVLC over UDP. Broadcast discovery needs BBMD support across subnets |
| BACnet/SC | Configurable (commonly 443) | TCP (WebSocket over TLS) | Secure Connect hub/node topology |
| KNXnet/IP | 3671 | UDP (TCP optional) | Multicast 224.0.23.12 for routing and search |
| LonTalk over IP (CEA-852) | 1628 / 1629 | UDP | Normal and urgent priority |
| Niagara Fox | 1911 / 4911 | TCP | Fox and Fox over TLS |

#### Supporting IT and IIoT Services

| Service | Port | Transport | Industrial Relevance |
| --- | --- | --- | --- |
| MQTT | 1883 | TCP | IIoT and Sparkplug B messaging |
| MQTT over TLS | 8883 | TCP | Secured broker access |
| AMQP / AMQPS | 5672 / 5671 | TCP | Enterprise message brokers |
| CoAP / CoAPS | 5683 / 5684 | UDP | Constrained devices (DTLS for CoAPS) |
| HTTP / HTTPS | 80 / 443 | TCP | Device web servers, REST APIs, OPC UA HTTPS, WebSockets |
| SSH | 22 | TCP | Secure management and tunnels |
| Telnet | 23 | TCP | Legacy device management (cleartext) |
| FTP / TFTP | 21 / 69 | TCP / UDP | Firmware and program transfer |
| SNMP | 161 / 162 | UDP | Polling and traps from managed switches and devices |
| NTP | 123 | UDP | Clock synchronization |
| PTP (IEEE 1588) | 319 (event), 320 (general) | UDP | Precision time (multicast 224.0.1.129 for IPv4 default domain) |
| Syslog / Syslog over TLS | 514 / 6514 | UDP / TCP | Log collection |
| DHCP | 67 / 68 | UDP | Address assignment |
| DNS | 53 | UDP and TCP | Name resolution |
| RADIUS | 1812 / 1813 | UDP | IEEE 802.1X authentication and accounting |
| LDAP / LDAPS | 389 / 636 | TCP | Directory services |
| RDP / VNC | 3389 / 5900 | TCP | Remote HMI and engineering workstation access |

#### Industrial Protocols That Do Not Use Ports

These protocols operate at Layer 2 and are identified by an **EtherType**, not a port. Port-based firewall rules therefore cannot filter them, and they typically stay within a single broadcast domain unless a bridging or routing feature is used.

| Protocol | EtherType |
| --- | --- |
| PROFINET RT/IRT cyclic and DCP | 0x8892 |
| EtherCAT | 0x88A4 |
| Ethernet POWERLINK | 0x88AB |
| IEC 61850 GOOSE | 0x88B8 |
| IEC 61850 Sampled Values | 0x88BA |
| SERCOS III | 0x88CD |
| LLDP | 0x88CC |
| MRP (Media Redundancy Protocol) | 0x88E3 |
| IEEE 1588 PTP (Layer 2 transport) | 0x88F7 |
| EtherNet/IP DLR (Device Level Ring) | 0x80E1 |

---

### Protocol-Specific Port Behavior

#### Modbus/TCP (502)

Modbus/TCP prefixes each Modbus PDU with a 7-byte **MBAP** (Modbus Application Protocol) header: transaction ID (2 bytes), protocol ID (2 bytes, always 0), length (2 bytes), and unit ID (1 byte). The server listens on TCP 502. Gateways that bridge to serial Modbus RTU networks use the **unit ID** to select the downstream slave, so a single IP and port can represent many serial devices. Modbus/TCP has no built-in authentication or encryption, and port 802 (Modbus/TCP Security) adds TLS with mutual authentication.

#### EtherNet/IP (44818, 2222, 2221)

EtherNet/IP uses two kinds of messaging that map onto different ports:

- **Explicit messaging** (configuration, diagnostics, tag reads) uses the encapsulation protocol on TCP 44818. It also uses UDP 44818 for connectionless discovery such as List Identity.
- **Implicit messaging** (cyclic produced/consumed I/O data) uses UDP 2222. For multicast connections, the producer sends to a multicast group that consumers join with IGMP. Network switches must handle that multicast traffic efficiently, normally with IGMP snooping and a querier.

Both ends of a connected I/O exchange use UDP port 2222. This differs from the typical client/server pattern where only one side has a fixed port.

#### PROFINET

PROFINET combines Layer 2 and IP traffic. Cyclic real-time data and **DCP** (Discovery and Configuration Protocol) use Ethernet frames with EtherType 0x8892. Acyclic services, connection setup (Application Relationship establishment), and record data access use DCE/RPC over UDP. The Context Manager listens on UDP 34964, and IO devices may use dynamically assigned UDP ports for further RPC. Because the core real-time traffic is not IP, a router or Layer 3 firewall between a PROFINET controller and its devices will not pass it.

#### OPC UA (4840, 4843)

OPC UA **UA TCP** (`opc.tcp://host:4840`) runs a binary protocol with a negotiated secure channel and application-layer security, so security does not depend on TLS. A Local Discovery Server (LDS) also commonly uses 4840. OPC UA can alternatively use HTTPS (typically 443 or 4843) and WebSockets. **OPC UA PubSub** can use UDP multicast (UADP, default port 4840) or an MQTT or AMQP broker. By contrast, OPC Classic relies on Microsoft DCOM, which starts at the RPC endpoint mapper on TCP 135 and then negotiates dynamically assigned ports from a large range. This makes OPC Classic hard to pass through firewalls and is a major reason to use OPC UA or a tunneling gateway across zone boundaries.

#### One Port, Several Protocols: TCP 102

Siemens S7comm, IEC 61850 MMS, and ICCP/TASE.2 all ride on **ISO-on-TCP** (RFC 1006, TPKT and COTP) and all use TCP port 102. A firewall rule that permits port 102 therefore does not say which application protocol is in use. Distinguishing them requires deep packet inspection, a TSAP or presentation-layer examination, or an industrial protocol firewall.

#### DNP3 and IEC 104

DNP3 (20000) and IEC 60870-5-104 (2404) are controlled-station (outstation/RTU) protocols. The controlled station is typically the TCP server, although DNP3 also supports unsolicited responses, dual-endpoint operation, and UDP. Secure variants wrap the protocol in TLS on separate registered ports (19999 and 19998).

#### BACnet/IP (UDP 47808)

BACnet/IP broadcasts discovery messages (Who-Is) and relies on UDP 47808 on both source and destination, so each BACnet device generally binds that same port. Crossing IP subnets requires a **BBMD** (BACnet Broadcast Management Device) or foreign device registration, because IP routers do not forward limited broadcasts. Running two BACnet applications on one host requires `SO_REUSEADDR`/`SO_REUSEPORT` or a different configured port.

#### MQTT and Sparkplug

MQTT uses TCP 1883 (cleartext) and 8883 (TLS). Sparkplug B is a payload and topic convention layered on MQTT, so it uses the same ports. Brokers are the server side and edge devices connect outbound, which is useful for firewall design because only outbound connections from the control zone to the broker are needed.

---

### Socket Programming Examples

#### Example: Modbus/TCP Client Using a TCP Socket

This client reads two holding registers starting at address 0 from unit 1 on a device at `10.10.10.10:502`.

```python
import socket
import struct

def recv_exact(sock, n):
    """Read exactly n bytes from a TCP stream (TCP has no message boundaries)."""
    buf = b""
    while len(buf) < n:
        chunk = sock.recv(n - len(buf))
        if not chunk:
            raise ConnectionError("Connection closed by peer")
        buf += chunk
    return buf

def read_holding_registers(host, port=502, unit=1, addr=0, qty=2, timeout=2.0):
    tid = 1
    pdu = struct.pack(">BHH", 0x03, addr, qty)             # Function 03, start, quantity
    mbap = struct.pack(">HHHB", tid, 0, len(pdu) + 1, unit)  # TID, PID=0, Length, Unit ID

    with socket.create_connection((host, port), timeout=timeout) as s:
        s.setsockopt(socket.IPPROTO_TCP, socket.TCP_NODELAY, 1)  # avoid Nagle delay
        local = s.getsockname()
        remote = s.getpeername()
        s.sendall(mbap + pdu)

        rtid, pid, length, runit = struct.unpack(">HHHB", recv_exact(s, 7))
        body = recv_exact(s, length - 1)                    # Length includes the unit ID byte
        func = body[0]
        if func & 0x80:
            raise RuntimeError(f"Modbus exception code {body[1]}")
        byte_count = body[1]
        regs = struct.unpack(f">{byte_count // 2}H", body[2:2 + byte_count])
        return regs, local, remote

regs, local, remote = read_holding_registers("10.10.10.10")
print("Local socket :", local)
print("Remote socket:", remote)
print("Registers    :", regs)
```

**Output**



```
Local socket : ('10.10.20.5', 49321)
Remote socket: ('10.10.10.10', 502)
Registers    : (10, 20)
```

The wire bytes are:



```
Request : 00 01 00 00 00 06 01 03 00 00 00 02
Response: 00 01 00 00 00 07 01 03 04 00 0A 00 14
```

In the response, the MBAP length is 7: 1 byte of unit ID, 1 byte of function code, 1 byte of byte count, and 4 bytes of register data. The local port (49321) was chosen by the OS and will differ on each run.

**Key Points**

- `recv_exact` is essential because TCP is a byte stream. A single `recv()` may return a partial frame or part of the next one.
- `TCP_NODELAY` disables Nagle's algorithm, which would otherwise delay small writes and add latency to polling.
- The `socket.create_connection` call performs the OS ephemeral port selection automatically.

#### Example: Minimal TCP Server (Listening vs. Connected Sockets)

```python
import socket
import threading

def handle(conn, addr):
    with conn:
        print("Connected socket for", addr, "local", conn.getsockname())
        while True:
            data = conn.recv(260)  # Maximum Modbus/TCP ADU is 260 bytes
            if not data:
                break
            conn.sendall(data)     # Echo for illustration only

srv = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
srv.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEADDR, 1)  # allow quick restart past TIME_WAIT
srv.bind(("0.0.0.0", 1502))   # 502 requires privilege on Linux, so 1502 is used for testing
srv.listen(8)                 # backlog of pending connections

while True:
    conn, addr = srv.accept()  # returns a NEW connected socket per client
    threading.Thread(target=handle, args=(conn, addr), daemon=True).start()
```

#### Example: EtherNet/IP List Identity Broadcast over UDP 44818

List Identity is a connectionless EtherNet/IP encapsulation command (0x0063) that returns the identity object of each responding device. The 24-byte encapsulation header is little-endian.

```python
import socket
import struct

# Command=0x0063, Length=0, Session=0, Status=0, SenderContext=8 bytes, Options=0
request = struct.pack("<HHII8sI", 0x0063, 0, 0, 0, b"\x00" * 8, 0)

sock = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
sock.setsockopt(socket.SOL_SOCKET, socket.SO_BROADCAST, 1)
sock.settimeout(2.0)
sock.sendto(request, ("255.255.255.255", 44818))

try:
    while True:
        data, (ip, port) = sock.recvfrom(1024)
        print(f"Reply from {ip}:{port}, {len(data)} bytes, command=0x{struct.unpack('<H', data[:2])[0]:04X}")
except socket.timeout:
    pass
```

**Output**



```
Reply from 10.10.10.21:44818, 87 bytes, command=0x0063
Reply from 10.10.10.35:44818, 91 bytes, command=0x0063
```

Replies come from UDP source port 44818 back to the requester's source port. Whether broadcasts are forwarded, answered, or blocked depends on the network design and device configuration.

#### Example: Joining a Multicast Group for Cyclic I/O

```python
import socket
import struct

GROUP = "239.192.1.1"   # Example group address; real addresses come from the CIP connection setup
PORT = 2222             # EtherNet/IP implicit I/O port

sock = socket.socket(socket.AF_INET, socket.SOCK_DGRAM, socket.IPPROTO_UDP)
sock.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEADDR, 1)
sock.bind(("", PORT))

mreq = struct.pack("4s4s", socket.inet_aton(GROUP), socket.inet_aton("10.10.20.5"))
sock.setsockopt(socket.IPPROTO_IP, socket.IP_ADD_MEMBERSHIP, mreq)  # triggers an IGMP join

data, src = sock.recvfrom(1500)
print("I/O datagram from", src, len(data), "bytes")
```

#### Useful Socket Options in Industrial Software

| Option | Level | Purpose |
| --- | --- | --- |
| `SO_REUSEADDR` | `SOL_SOCKET` | Allows rebinding a port that has connections in `TIME_WAIT`. Required for multiple UDP listeners on one port |
| `SO_KEEPALIVE` | `SOL_SOCKET` | Detects dead peers after a cable pull or power loss, freeing PLC connection slots |
| `TCP_NODELAY` | `IPPROTO_TCP` | Disables Nagle's algorithm for low-latency small messages |
| `SO_RCVBUF` / `SO_SNDBUF` | `SOL_SOCKET` | Adjust buffering for bursty data such as historian or SV streams |
| `IP_MULTICAST_TTL` | `IPPROTO_IP` | Controls how many hops multicast I/O may cross (EtherNet/IP uses a configurable TTL, often 1 by default) |
| `SO_LINGER` | `SOL_SOCKET` | Controls close behavior and can send RST to release a connection immediately |
| `IP_TOS` / `IP_DSCP` | `IPPROTO_IP` | Marks traffic for QoS (for example, DSCP for EtherNet/IP I/O or PTP) |

---

### Observing and Auditing Ports

#### On a Host

```bash
# Linux: list listening TCP/UDP sockets with owning process
ss -tulpn

# Show established TCP connections to a specific service port
ss -tn state established '( dport = :502 or sport = :502 )'

# Windows equivalent
netstat -ano | findstr :502
```

**Output**



```
State   Recv-Q  Send-Q  Local Address:Port   Peer Address:Port
ESTAB   0       0       10.10.10.10:502      10.10.20.5:49321
ESTAB   0       0       10.10.10.10:502      10.10.20.6:51004
```

#### On the Wire

```bash
# Capture Modbus/TCP and EtherNet/IP traffic
tcpdump -i eth0 -nn 'tcp port 502 or tcp port 44818 or udp port 2222 or udp port 44818'
```

Common Wireshark display filters:

| Filter | Matches |
| --- | --- |
| `tcp.port == 502` or `mbtcp` | Modbus/TCP |
| `enip` / `cip` | EtherNet/IP encapsulation and CIP |
| `udp.port == 2222` | EtherNet/IP implicit I/O |
| `s7comm` / `cotp` / `tpkt` | Siemens S7 and ISO-on-TCP |
| `dnp3` | DNP3 |
| `iec60870_104` | IEC 60870-5-104 |
| `opcua` | OPC UA |
| `bvlc` / `bacnet` | BACnet/IP |
| `pn_dcp` / `pn_io` / `pn_rt` | PROFINET DCP, RPC, and real-time |
| `mms` | IEC 61850 MMS |

Wireshark identifies protocols by well-known port by default. If a device uses a non-standard port, use **Analyze, Decode As** to apply the correct dissector.

#### Active Scanning Caution

Active scanning can disrupt fragile industrial devices, because some PLCs and embedded stacks have limited connection tables or crash on unexpected input. Prefer passive monitoring (SPAN/TAP) and scan only during approved maintenance windows with low rates.

```bash
# Targeted, low-rate probe of known industrial ports on a single test device
nmap -sT -Pn -T2 -p 102,502,2404,20000,44818,4840 10.10.10.10
nmap -sU -Pn -T2 -p 47808 10.10.10.10 --script bacnet-info
nmap -sT -Pn -T2 -p 502 --script modbus-discover 10.10.10.10
```

---

### Firewall and Segmentation Design

Because industrial protocols are tied to predictable ports, firewalls between zones (for example between a supervisory zone and a control cell) can restrict traffic to the exact source, destination, protocol, and port required.



```
table inet ot_zone_fw {
    chain forward {
        type filter hook forward priority 0; policy drop;

        ct state established,related accept

        # SCADA to PLC: Modbus/TCP polling
        ip saddr 10.10.20.0/24 ip daddr 10.10.10.10 tcp dport 502 ct state new accept

        # Engineering workstation to PLC: EtherNet/IP explicit messaging
        ip saddr 10.10.20.50 ip daddr 10.10.10.0/24 tcp dport 44818 ct state new accept

        # Controller to I/O adapters: implicit I/O (UDP unicast)
        ip saddr 10.10.10.10 ip daddr 10.10.10.0/24 udp dport 2222 accept

        # OPC UA from historian to gateway
        ip saddr 10.10.30.5 ip daddr 10.10.10.20 tcp dport 4840 ct state new accept

        # Log everything else that is dropped
        counter log prefix "OT-DROP " level info
    }
}
```

Behavior can vary with kernel version and the connection-tracking helpers available.

**Key Points**

- Allow only the specific client IP addresses, server IP addresses, and ports each flow needs, and default-deny everything else.
- Stateful rules allow replies automatically, so the ephemeral client port range does not need to be opened toward the client.
- UDP flows such as cyclic I/O need either connection-tracking timeouts long enough for the cycle or explicit rules in both directions. Multicast I/O generally needs IGMP handling and is better kept within a Layer 2 domain.
- OPC Classic (DCOM) requires either a large dynamic port range or a tunneling product, which is a strong reason to migrate to OPC UA.
- Layer 2 protocols cannot be filtered by port, so use VLANs and switch-level controls for them.
- NAT and port translation can break protocols that embed IP addresses or ports in their payloads. EtherNet/IP and OPC UA endpoint URLs are examples, so verify behavior in the actual deployment.

---

### Security Considerations

- **A port is a hint, not proof.** Malware and legitimate tools can run on non-standard ports, and 502 can carry something that is not Modbus. Combine port rules with deep packet inspection or an industrial protocol-aware firewall.
- **Many classic industrial protocols have no authentication or encryption** (Modbus/TCP, DNP3 without Secure Authentication, S7comm in older versions, cleartext MMS). Anyone who can reach the port can typically read or write values. Segmentation and secure variants (802, 2221, 19999, 19998, OPC UA security, TLS) reduce this risk.
- **Reduce the attack surface.** Disable services that are not needed on controllers (Telnet 23, FTP 21, HTTP 80, SNMPv1/v2c on 161) and prefer encrypted equivalents (SSH 22, HTTPS 443, SNMPv3).
- **Audit listening ports** on engineering workstations, HMIs, historians, and gateways regularly, and compare them against an approved baseline.
- **Limit connection exhaustion.** Device connection tables are small, so rate-limit and restrict who may open sessions to prevent denial of service from stale or abusive clients.
- **Treat discovery protocols carefully.** Broadcast-based discovery (BACnet Who-Is, EtherNet/IP List Identity, PROFINET DCP) reveals device inventory and should be confined to management segments.

---

### Troubleshooting Port and Socket Problems

| Symptom | Likely Cause | Check |
| --- | --- | --- |
| `Connection refused` immediately | Nothing is listening on that port or the service is disabled | `ss -tulpn` on the server, device web page or engineering tool |
| Connection times out | Firewall drop, routing error, or wrong IP | Packet capture on both sides, firewall counters, `traceroute` |
| Connect works, then resets or hangs | Device connection limit reached or stale sessions | Count `ESTAB` sockets to the device, reduce parallel clients, enable keepalives |
| Frequent `Cannot assign requested address` on the client | Ephemeral port exhaustion from many short-lived connections | Reuse persistent connections, widen `ip_local_port_range`, reduce `TIME_WAIT` churn |
| `Address already in use` when starting a server | Port bound by another process or lingering `TIME_WAIT` | `ss -tulpn`, set `SO_REUSEADDR` |
| `Permission denied` when binding to 102 or 502 | Binding a port below 1024 without privilege | Run with the required capability or use a higher test port |
| Cyclic I/O not received though TCP works | UDP 2222 or multicast blocked, IGMP snooping misconfigured | Capture UDP 2222, verify IGMP querier and group membership |
| BACnet devices not visible across subnets | Broadcast discovery not forwarded | Configure a BBMD or foreign device registration |
| OPC Classic works locally, fails across firewall | DCOM dynamic ports blocked | Use OPC UA or a tunneling gateway, or restrict the DCOM port range |
| PROFINET devices not found by controller | DCP is Layer 2 and a router or firewall sits in between | Place controller and devices in the same VLAN or broadcast domain |

---

### Design Guidelines

1. Keep a **port and protocol matrix** per zone listing source, destination, protocol, port, direction, and justification.
2. Use **registered ports by default** so that monitoring tools and firewalls recognize traffic, and document any deviations.
3. Prefer **secure variants** where devices support them (Modbus/TCP Security 802, CIP Security 2221, OPC UA SignAndEncrypt, DNP3-SA or TLS, IEC 62351).
4. Use **persistent TCP connections** with application-level heartbeats instead of connecting for each poll.
5. Place **UDP multicast I/O** inside engineered Layer 2 domains with IGMP snooping and a querier.
6. Verify the **connection capacity** in each device datasheet and size client counts accordingly.
7. Do not rely on port numbers alone for security decisions. Combine them with network segmentation, allow-listing, and protocol inspection.

---

**Conclusion**

Ports and sockets are the mechanism that lets many industrial services share one IP address. Knowing which port belongs to which protocol (502 for Modbus/TCP, 44818 and 2222 for EtherNet/IP, 4840 for OPC UA, 102 for S7 and MMS, 20000 for DNP3, 2404 for IEC 104, 47808 for BACnet/IP) makes it possible to design firewall rules, interpret captures, audit assets, and troubleshoot failures. Equally important are the exceptions: protocols that run directly over Layer 2 carry no ports, several protocols can share one port, vendor ports are often configurable, and a port number is never proof of the protocol that uses it. Behavior can vary by device firmware, operating system, and network configuration, so confirm assignments against the IANA registry and vendor documentation.

**Related Topics**

- TCP three-way handshake, windowing, and congestion behavior in control networks
- UDP multicast and IGMP snooping for real-time I/O
- Modbus/TCP MBAP frame structure and function codes
- EtherNet/IP encapsulation, CIP connection types, and CIP Security
- PROFINET DCP, RT classes, and DCE/RPC
- OPC UA secure channels, endpoints, and PubSub
- Industrial firewalls, deep packet inspection, and IT/OT DMZ design
- Network address translation and port forwarding in OT environments
- VLAN segmentation and Layer 2 protocol containment
- IEC 62443 zones and conduits and port-level conduit rules
- Passive asset discovery and protocol fingerprinting