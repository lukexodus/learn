## Connection Oriented vs Connectionless Communication

### Overview

Every communication service in a layered architecture falls into one of two basic modes:

- **Connection-oriented (CO)**: the two communicating parties first establish a logical *connection* (also called an association or session), exchange data within the context of that connection, and then release it. The provider keeps **state** about the connection for its whole lifetime.
- **Connectionless (CL)**: each message is sent as an independent, self-contained unit with no prior setup and no persistent relationship. Each message carries complete addressing information, and the provider keeps no per-conversation state between messages.

A **Service Access Point (SAP)** is the logical point where a service user accesses a layer's service. A **service primitive** is an abstract interaction event across that boundary (request, indication, response, confirm). Both modes are defined in terms of primitives and SAPs, and they differ in which primitives exist and how many phases the interaction has.

The distinction applies at every layer, and an industrial protocol stack usually mixes modes. For example, EtherNet/IP uses TCP (connection-oriented) for explicit messaging and UDP (connectionless) for implicit cyclic I/O. Modbus TCP runs over TCP, while Modbus RTU on a serial line has no transport connection at all.

**Key Points**

- Connection-oriented does not automatically mean reliable, and connectionless does not automatically mean unreliable. Reliability is a separate service attribute, although the two are commonly paired (TCP is both CO and reliable, UDP is both CL and unreliable).
- Connection-oriented service has three phases: **establishment, data transfer, release**. Connectionless service has only one: data transfer.
- Industrial systems use both. Connection-oriented fits configuration, diagnostics and parameter access. Connectionless fits cyclic I/O, broadcast and multicast, and time-critical event distribution.
- A "connection" can exist at different layers independently: a data link connection, a transport connection, and an application association are separate concepts.

---

### Connection-Oriented Communication

#### Three phases

1. **Connection establishment.** The initiator issues a `CONNECT.request`. The remote provider issues `CONNECT.indication` to the called user, who answers with `CONNECT.response` (accept) or refuses. The initiator receives `CONNECT.confirm`. During establishment the peers can negotiate parameters such as maximum PDU size, window size, timeouts, QoS and supported services, and allocate resources (buffers, bandwidth, timers).
2. **Data transfer.** Data is exchanged with `DATA.request` / `DATA.indication`. Each PDU belongs to a known connection, so the PDU header carries a short **connection identifier** instead of the full end-to-end address. Sequence numbers allow ordering, acknowledgment and retransmission.
3. **Connection release.** One side issues `DISCONNECT.request`, the peer sees `DISCONNECT.indication`, and the resources are freed. Release can be orderly (pending data delivered first) or abrupt (pending data may be discarded). The provider can also release unilaterally on failure, generating a provider-initiated `DISCONNECT.indication` to both users.

#### Connection lifecycle state machine

```mermaid
stateDiagram-v2
    [*] --> IDLE
    IDLE --> WAIT_CONFIRM: CONNECT.request
    IDLE --> WAIT_RESPONSE: CONNECT.indication
    WAIT_CONFIRM --> ESTABLISHED: CONNECT.confirm
    WAIT_CONFIRM --> IDLE: DISCONNECT.indication (refused or timeout)
    WAIT_RESPONSE --> ESTABLISHED: CONNECT.response (accept)
    WAIT_RESPONSE --> IDLE: DISCONNECT.request (reject)
    ESTABLISHED --> ESTABLISHED: DATA.request / DATA.indication
    ESTABLISHED --> IDLE: DISCONNECT.request
    ESTABLISHED --> IDLE: DISCONNECT.indication (peer or provider)
```

#### Sequence of a complete connection

```mermaid
sequenceDiagram
    participant A as User A
    participant PA as Provider A
    participant PB as Provider B
    participant B as User B
    Note over A,B: Phase 1 - Establishment
    A->>PA: CONNECT.request
    PA->>PB: Connect PDU
    PB->>B: CONNECT.indication
    B->>PB: CONNECT.response
    PB->>PA: Accept PDU
    PA->>A: CONNECT.confirm
    Note over A,B: Phase 2 - Data transfer
    A->>PA: DATA.request
    PA->>PB: Data PDU (seq n)
    PB->>B: DATA.indication
    PB->>PA: Ack PDU (n)
    Note over A,B: Phase 3 - Release
    A->>PA: DISCONNECT.request
    PA->>PB: Disconnect PDU
    PB->>B: DISCONNECT.indication
```

#### TCP connection management

TCP is the dominant connection-oriented transport in industrial IT-side communication (Modbus TCP, OPC UA binary, MMS, EtherNet/IP explicit messaging, S7comm). Establishment uses the **three-way handshake**:

```mermaid
sequenceDiagram
    participant C as Client
    participant S as Server
    C->>S: SYN (seq = x)
    S->>C: SYN+ACK (seq = y, ack = x+1)
    C->>S: ACK (ack = y+1)
    Note over C,S: ESTABLISHED
    C->>S: FIN (orderly release)
    S->>C: ACK
    S->>C: FIN
    C->>S: ACK
    Note over C: TIME_WAIT before CLOSED
```

The handshake costs one round trip before the first data byte can be sent. A TCP connection is identified by the 4-tuple `(source IP, source port, destination IP, destination port)`, which is the SAP-pair addressing used throughout the connection.

TCP also provides, per connection:

- **Ordered byte-stream delivery**, with segment numbering and reassembly.
- **Acknowledgment and retransmission** (retransmission timeout, fast retransmit).
- **Flow control** via the receiver's advertised window.
- **Congestion control**.
- **Keep-alive** (optional): detects a dead peer on an otherwise idle connection.

TCP presents a **byte stream, not messages**. A sender's two writes of 8 bytes each may arrive as one 16-byte read, so industrial application protocols must add their own framing. Modbus TCP carries a length field in its MBAP header for this purpose.

**Key Points**

- Connection state exists at both endpoints, and intermediate devices such as firewalls and NAT gateways may also hold per-connection state.
- A broken cable or powered-off peer is not necessarily detected immediately by TCP. Without keep-alive or application-level heartbeats, a half-open connection can persist for a long time. Behavior depends on the operating system stack and its timer configuration.
- Connection setup latency is acceptable for long-lived sessions and costly for sporadic single exchanges.

---

### Connectionless Communication

#### Principle

In connectionless service the user issues one primitive per message, typically `UNITDATA.request`, and the receiving side sees `UNITDATA.indication`. There is no confirm primitive in the basic form. The sender learns nothing about delivery unless the application adds its own acknowledgment.

Each message (a **datagram**) carries:

- full destination address (and usually source address),
- its own protocol control information (length, checksum, type),
- the payload.

Datagrams are independent. They can be lost, duplicated, reordered or delayed individually, depending on the underlying network. Whether any of these occur depends on the technology: a switched Ethernet segment rarely reorders frames, while a routed IP network can.

```mermaid
sequenceDiagram
    participant A as User A
    participant PA as Provider A
    participant PB as Provider B
    participant B as User B
    A->>PA: UNITDATA.request (dest address, data)
    PA->>PB: Datagram (full address in header)
    PB->>B: UNITDATA.indication
    A->>PA: UNITDATA.request (second message)
    PA--xPB: Datagram lost, no notification
    Note over A,B: No setup, no acknowledgment, no state kept
```

#### Connectionless industrial examples

| Protocol | Transport | Pattern |
| --- | --- | --- |
| EtherCAT | Raw Ethernet frames (EtherType `0x88A4`) | Master sends a frame that all slaves process on the fly |
| PROFINET IO RT | Raw Ethernet frames (EtherType `0x8892`) | Cyclic provider/consumer data |
| IEC 61850 GOOSE and Sampled Values | Raw Ethernet multicast (`0x88B8`, `0x88BA`) | Publisher/subscriber, repeated transmission for reliability |
| EtherNet/IP implicit I/O | UDP port 2222 | Cyclic producer/consumer, multicast capable |
| SNMP, NTP, PTP | UDP | Polling, time synchronization |
| CAN | Broadcast frames with identifier | All nodes receive, hardware filters select |
| Modbus RTU | Serial | Master addresses a slave in each frame, no session |

#### UDP

UDP is the connectionless transport of the TCP/IP suite. Its header is 8 bytes (source port, destination port, length, checksum). It adds only port-based multiplexing (SAP selection) and an optional-in-IPv4 checksum on top of IP. UDP preserves **message boundaries**: one send corresponds to one datagram. It provides no ordering, retransmission, flow control or congestion control.

#### Achieving reliability without a connection

Connectionless does not preclude reliability. Common patterns:

- **Application-level acknowledgment and retry**: the requester starts a timer, waits for a reply, and resends on timeout (used in SNMP, TFTP, CoAP).
- **Repetition**: send the same information several times. GOOSE retransmits an event message with increasing intervals so a lost frame is quickly covered by the next.
- **Supersession**: in cyclic I/O the next cycle's data replaces a lost one, so retransmission of stale data is pointless.
- **Sequence numbers and a watchdog**: the consumer detects missing or stale data and can drive outputs to a safe state if updates stop.

**Key Points**

- Each datagram must be self-contained. Per-datagram addressing overhead is higher than per-connection identifiers.
- Connectionless is the natural basis for multicast and broadcast, because there is no connection to a single peer.
- The application must tolerate loss, duplication and reordering, or provide its own recovery.

---

### Comparison

| Property | Connection-oriented | Connectionless |
| --- | --- | --- |
| Setup phase | Required (handshake) | None |
| State in provider | Per connection, both ends | None between messages |
| Addressing in each PDU | Short connection identifier | Full destination (and source) address |
| Primitives | `CONNECT.*`, `DATA.*`, `DISCONNECT.*` | `UNITDATA.request` / `UNITDATA.indication` |
| First-byte latency | At least one round trip for setup | Immediate |
| Ordering | Typically preserved | Not guaranteed |
| Delivery guarantee | Typically acknowledged | Best effort unless the application adds it |
| Flow and congestion control | Typically provided | Typically absent |
| Message boundaries | Depends (TCP stream: not preserved; message-oriented connection services: preserved) | Preserved per datagram |
| Multicast / broadcast | Awkward (point-to-point by nature) | Natural |
| Resource usage | Per-connection buffers and timers (scales with peer count) | Minimal |
| Failure detection | Explicit (disconnect indication, timeout) | Only via application timeouts |
| Typical industrial use | Parameterization, diagnostics, engineering access, file transfer, SCADA polling | Cyclic I/O, event distribution, time sync, discovery |

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 420" width="900" height="420" role="img" aria-labelledby="t2 d2">
<title id="t2">Connection-Oriented versus Connectionless Message Flow (svg_diagram)</title>
<desc id="d2">Left: a connection-oriented exchange with handshake, data with acknowledgments and release. Right: a connectionless exchange with independent datagrams, one of which is lost.</desc>
<rect width="900" height="420" fill="#ffffff" />
<text x="450" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Connection-Oriented versus Connectionless Message Flow (svg_diagram)</text>
<text x="225" y="56" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Connection-oriented</text>
<text x="675" y="56" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Connectionless</text>
<line x1="450" y1="66" x2="450" y2="400" stroke="#cccccc" stroke-dasharray="4,4" />
<rect x="85" y="68" width="90" height="26" rx="4" fill="#e8f1fb" stroke="#333333" />
<text x="130" y="86" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Sender</text>
<rect x="275" y="68" width="90" height="26" rx="4" fill="#e6f4ea" stroke="#333333" />
<text x="320" y="86" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Receiver</text>
<line x1="130" y1="94" x2="130" y2="395" stroke="#999999" />
<line x1="320" y1="94" x2="320" y2="395" stroke="#999999" />
<line x1="130" y1="116" x2="318" y2="132" stroke="#333333" marker-end="url(#a2)" />
<text x="225" y="116" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Connect request</text>
<line x1="320" y1="150" x2="132" y2="166" stroke="#333333" marker-end="url(#a2)" />
<text x="225" y="150" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Accept</text>
<rect x="70" y="176" width="280" height="22" fill="#fff8e1" stroke="#cccccc" />
<text x="210" y="192" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Connection established (state kept)</text>
<line x1="130" y1="214" x2="318" y2="226" stroke="#333333" marker-end="url(#a2)" />
<text x="225" y="212" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Data (seq 1)</text>
<line x1="320" y1="242" x2="132" y2="254" stroke="#333333" marker-end="url(#a2)" />
<text x="225" y="240" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Ack 1</text>
<line x1="130" y1="270" x2="318" y2="282" stroke="#333333" marker-end="url(#a2)" />
<text x="225" y="268" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Data (seq 2)</text>
<line x1="320" y1="298" x2="132" y2="310" stroke="#333333" marker-end="url(#a2)" />
<text x="225" y="296" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Ack 2</text>
<line x1="130" y1="334" x2="318" y2="348" stroke="#333333" marker-end="url(#a2)" />
<text x="225" y="332" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Disconnect request</text>
<line x1="320" y1="366" x2="132" y2="380" stroke="#333333" marker-end="url(#a2)" />
<text x="225" y="364" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Disconnect confirm</text>
<rect x="535" y="68" width="90" height="26" rx="4" fill="#e8f1fb" stroke="#333333" />
<text x="580" y="86" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Sender</text>
<rect x="725" y="68" width="90" height="26" rx="4" fill="#e6f4ea" stroke="#333333" />
<text x="770" y="86" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Receiver</text>
<line x1="580" y1="94" x2="580" y2="395" stroke="#999999" />
<line x1="770" y1="94" x2="770" y2="395" stroke="#999999" />
<line x1="580" y1="130" x2="768" y2="144" stroke="#333333" marker-end="url(#a2)" />
<text x="675" y="126" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Datagram 1 (full address)</text>
<line x1="580" y1="190" x2="720" y2="200" stroke="#cc0000" stroke-dasharray="5,3" />
<text x="675" y="186" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Datagram 2 (lost)</text>
<text x="725" y="214" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" fill="#cc0000">x</text>
<line x1="580" y1="256" x2="768" y2="268" stroke="#333333" marker-end="url(#a2)" />
<text x="675" y="252" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Datagram 3 (full address)</text>
<rect x="520" y="310" width="300" height="44" fill="#fff8e1" stroke="#cccccc" />
<text x="670" y="328" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">No setup, no ack, no state.</text>
<text x="670" y="344" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Loss is invisible to the sender.</text>
</svg>

---

### Quantitative Comparison

#### Setup overhead

For a single request/response exchange, the minimum latency of each approach, ignoring processing time, is:

$$T_{\text{CO}} = T_{\text{setup}} + T_{\text{req}} + T_{\text{rsp}} \approx 3 \cdot RTT_{\text{half}} \cdot 2 \; \text{(setup RTT + data RTT, release optional)}$$

More simply, with round-trip time $RTT$:

$$T_{\text{CO}} \approx RTT_{\text{handshake}} + RTT_{\text{data}} = 2 \cdot RTT$$



$$T_{\text{CL}} \approx RTT_{\text{data}} = RTT$$

When a connection is reused for $n$ exchanges, the setup cost is amortized:

$$T_{\text{avg,CO}} \approx \frac{RTT_{\text{handshake}}}{n} + RTT$$

**Example**

An engineering tool reads one parameter from a device. One-way network latency is 0.5 ms, so $RTT = 1$ ms (device processing ignored).

| Scenario | Latency to first response |
| --- | --- |
| New TCP connection per read | about 2 ms (1 ms handshake + 1 ms exchange) |
| Reused TCP connection, 100th read | 1 ms |
| UDP request/response | 1 ms |

**Conclusion (example)**: for a one-off read, connectionless is half the latency. For 100 reads over one connection, the average approaches the connectionless figure, and the connection additionally provides ordering and retransmission.

#### Header overhead per message

| Mode | Fixed header cost (bytes, over IPv4/Ethernet) |
| --- | --- |
| TCP segment | 20 (TCP) + 20 (IP) + 18 (Ethernet header and FCS) = 58 |
| UDP datagram | 8 (UDP) + 20 (IP) + 18 (Ethernet header and FCS) = 46 |
| Raw Ethernet real-time frame | 18 plus a small protocol header (a few bytes; protocol dependent) |

For small cyclic payloads of a few bytes to tens of bytes, header overhead dominates, which is one reason real-time industrial Ethernet protocols avoid the IP and transport layers on the cyclic path. Payload efficiency is:

$$\eta = \frac{L_{\text{payload}}}{L_{\text{payload}} + L_{\text{headers}}}$$

For a 16-byte payload: TCP gives $\eta = 16/74 \approx 0.22$, UDP gives $\eta = 16/62 \approx 0.26$. TCP also generates additional pure acknowledgment segments, which are not counted here.

#### Resource scaling

A connection-oriented master with $N$ slaves holds $N$ connections. If each consumes $B$ bytes of buffer and state:

$$M_{\text{CO}} = N \cdot B$$

A connectionless master can use one socket or one raw channel and demultiplex by address, so memory does not scale with $N$ in the same way. In small embedded devices the maximum number of simultaneous TCP connections is often a hard limit (a few to a few dozen is common, device specific), which is a practical constraint on how many clients can access a controller at once.

---

### Hybrid and Intermediate Models

#### Logical connections over connectionless transport

A protocol can create **application-level connections** on top of a connectionless transport. CIP implicit I/O connections are the canonical industrial example. A **Forward_Open** service (a confirmed, connection-oriented request carried over TCP/EtherNet/IP encapsulation) establishes a **Connection** between an originator and a target, negotiating the Requested Packet Interval (RPI), connection sizes, trigger type and connection IDs. The cyclic data itself then flows in UDP datagrams carrying the connection ID, with a sequence count. The target runs a **connection timeout** (a multiple of the RPI) and, if no packet arrives in time, closes the connection and typically applies fail-safe output behavior. The result is connection semantics (setup, identification, supervision, release) with connectionless transport efficiency.

PROFINET IO follows a similar model. An **Application Relationship (AR)** and its **Communication Relationships (CRs)** are established through acyclic DCE/RPC services over UDP, and the cyclic data is then exchanged in raw Ethernet frames, supervised by a watchdog factor.

```mermaid
sequenceDiagram
    participant O as Originator (scanner)
    participant T as Target (adapter)
    Note over O,T: Phase 1 - Connection-oriented setup over TCP 44818
    O->>T: Forward_Open (RPI, sizes, connection IDs)
    T->>O: Forward_Open reply (accepted, T-to-O ID)
    Note over O,T: Phase 2 - Connectionless cyclic data over UDP 2222
    loop every RPI
        O->>T: Output data (connection ID, seq count)
        T->>O: Input data (connection ID, seq count)
    end
    Note over O,T: Connection timeout supervised by both sides
    O->>T: Forward_Close
    T->>O: Forward_Close reply
```

#### Quasi-connection mechanisms in other systems

| Mechanism | Description |
| --- | --- |
| **Connected UDP socket** | The OS records a peer address so `send()` can be used without repeating the address. This is a convenience binding, not a protocol connection. |
| **Heartbeat / watchdog** | Periodic messages over a connectionless link allow peers to infer "connection alive" status. |
| **Session ID tokens** | Application includes a session identifier in each datagram (CoAP observe, OPC UA secure channel tokens over any transport). |
| **QUIC** | A connection-oriented, encrypted transport carried over UDP datagrams. It illustrates that "connection" is a logical property independent of the underlying datagram service. |

#### Datagram-oriented services in OSI terms

The OSI service model names both modes. A **connection-mode** service uses `CONNECT`, `DATA` and `DISCONNECT` primitives, and a **connectionless-mode** service uses `UNITDATA`. LLC (IEEE 802.2) defines three types: **Type 1** (unacknowledged connectionless), **Type 2** (connection-oriented), and **Type 3** (acknowledged connectionless). The third type is an intermediate service: each datagram is individually acknowledged without establishing a connection.

---

### Implementation Example

The following Python example contrasts a TCP echo exchange with a UDP echo exchange on the loopback interface. It shows the connect/accept phases, the stream versus message-boundary behavior, and how UDP silently loses a datagram that has no listener.

**Example**

```python
"""Compare connection-oriented (TCP) and connectionless (UDP) behavior."""
import socket
import threading
import time

HOST = "127.0.0.1"
TCP_PORT = 50502
UDP_PORT = 50503


def tcp_server(ready: threading.Event) -> None:
    with socket.socket(socket.AF_INET, socket.SOCK_STREAM) as srv:
        srv.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEADDR, 1)
        srv.bind((HOST, TCP_PORT))
        srv.listen(1)                      # passive open: CONNECT.indication source
        ready.set()
        conn, peer = srv.accept()          # handshake completed here
        print(f"[TCP server] connection from {peer}")
        with conn:
            time.sleep(0.2)                # let both client writes accumulate
            data = conn.recv(1024)         # one read may return both writes
            print(f"[TCP server] one recv() returned {len(data)} bytes: {data!r}")
            conn.sendall(b"ACK")


def udp_server(ready: threading.Event) -> None:
    with socket.socket(socket.AF_INET, socket.SOCK_DGRAM) as srv:
        srv.bind((HOST, UDP_PORT))
        srv.settimeout(2.0)
        ready.set()
        for i in (1, 2):
            data, peer = srv.recvfrom(1024)   # one call returns exactly one datagram
            print(f"[UDP server] datagram {i}: {len(data)} bytes: {data!r}")


# ---- TCP: connect, two writes, one stream ----------------------------------
ready = threading.Event()
threading.Thread(target=tcp_server, args=(ready,), daemon=True).start()
ready.wait()
with socket.create_connection((HOST, TCP_PORT)) as c:       # active open
    c.sendall(b"AAAAAAAA")
    c.sendall(b"BBBBBBBB")
    print("[TCP client] reply:", c.recv(16))
time.sleep(0.3)

# ---- UDP: no setup, boundaries preserved ------------------------------------
ready = threading.Event()
threading.Thread(target=udp_server, args=(ready,), daemon=True).start()
ready.wait()
with socket.socket(socket.AF_INET, socket.SOCK_DGRAM) as u:
    u.sendto(b"AAAAAAAA", (HOST, UDP_PORT))
    u.sendto(b"BBBBBBBB", (HOST, UDP_PORT))
time.sleep(0.5)

# ---- UDP: send to a port with no listener -----------------------------------
with socket.socket(socket.AF_INET, socket.SOCK_DGRAM) as u:
    n = u.sendto(b"nobody home", (HOST, 50599))
    print(f"[UDP client] sendto() reported {n} bytes sent, no delivery information")

# ---- TCP: connect to a port with no listener --------------------------------
try:
    socket.create_connection((HOST, 50598), timeout=1.0)
except OSError as exc:
    print("[TCP client] connect failed immediately:", type(exc).__name__)
```

**Output** (typical, thread interleaving and message order may vary)

```text
[TCP server] connection from ('127.0.0.1', 51234)
[TCP server] one recv() returned 16 bytes: b'AAAAAAAABBBBBBBB'
[TCP client] reply: b'ACK'
[UDP server] datagram 1: 8 bytes: b'AAAAAAAA'
[UDP server] datagram 2: 8 bytes: b'BBBBBBBB'
[UDP client] sendto() reported 11 bytes sent, no delivery information
[TCP client] connect failed immediately: ConnectionRefusedError
```

**Key Points (code)**

- TCP merged two 8-byte writes into one 16-byte read, so message framing is the application's responsibility. The exact merge depends on timing and stack behavior, and the server sleep makes it likely here.
- UDP preserved the two message boundaries and needed no `listen`, `accept` or `connect`.
- `sendto()` returning a byte count means only that the datagram was handed to the local stack. On a real network, the failure case (no listener or lost packet) would be invisible to the sender, apart from a possible ICMP error that the stack may or may not report.
- TCP reported failure at connection setup through the handshake.

---

### Selecting the Right Mode for Industrial Functions

| Function | Preferred mode | Rationale |
| --- | --- | --- |
| Cyclic process I/O (field level) | Connectionless (raw Ethernet or UDP) with application-level supervision | Low overhead, deterministic timing, stale data is useless to retransmit |
| Safety data (PROFIsafe, CIP Safety, FSoE) | Connectionless transport with a **safety layer** providing sequence numbers, timeouts, CRC and connection authentication | Safety integrity comes from the safety protocol above the transport (the "black channel" principle), not from the transport mode |
| Parameterization and configuration | Connection-oriented | Needs reliable, ordered, acknowledged delivery |
| Firmware download, file transfer, recipes | Connection-oriented | Large data, integrity critical |
| Alarms and events | Either: connectionless with repetition (GOOSE) or acknowledged over a connection (OPC UA subscriptions, PROFINET alarms) | Depends on latency versus guaranteed-delivery requirements |
| SCADA polling | Connection-oriented (Modbus TCP, DNP3 over TCP, OPC UA) | Reliable request-response, long-lived sessions |
| Time synchronization (PTP, NTP) | Connectionless | Timestamps must not be delayed by retransmission |
| Device discovery (LLDP, DCP, DHCP, EtherNet/IP ListIdentity) | Connectionless broadcast/multicast | Peer address is unknown by definition |
| Remote engineering / HMI | Connection-oriented | Session semantics, authentication, encryption |
| Multi-consumer data distribution | Connectionless multicast | One transmission reaches many consumers |

**Decision guide**

1. Is the data time-critical and periodically refreshed (newer values supersede older ones)? Prefer connectionless.
2. Must every message arrive intact and in order? Prefer connection-oriented, or add application-level acknowledgments.
3. Is the destination a group or unknown? Use connectionless multicast or broadcast.
4. Does the interaction span many messages with shared context (authentication, negotiated parameters)? Prefer connection-oriented or a logical connection layered on a datagram service.
5. Is the device resource-constrained (few connection slots, small RAM)? Prefer connectionless, or limit concurrent connections.

---

### Reliability, Security and Failure Considerations

#### Failure detection

| Failure | Connection-oriented behavior | Connectionless behavior |
| --- | --- | --- |
| Peer powered off | Eventually detected by retransmission timeout or keep-alive failure (can take seconds to minutes with default OS settings) | Not detected without application watchdog |
| Cable break | Retransmission timeout | Not detected without watchdog |
| Peer application crash | Peer OS typically sends a reset or FIN | Datagrams silently discarded, ICMP "port unreachable" may be generated |
| Message loss | Retransmitted transparently (adds latency and jitter) | Lost unless application handles it |

For hard real-time systems, TCP retransmission delays are usually too long and too variable. Connectionless cyclic data with a **watchdog time** of a few cycle periods gives bounded, application-controlled failure detection:

$$T_{\text{watchdog}} = k \cdot T_{\text{cycle}}, \quad k \in \{3, 4, \ldots\}$$

Here $k$ is the number of consecutively missed cycles tolerated before declaring the connection lost. Choosing $k$ trades resilience to transient loss against failure-detection speed. Typical values are protocol and application specific.

#### Head-of-line blocking

In a reliable ordered byte stream, a lost segment stalls delivery of all subsequent data until retransmission succeeds, even if later segments have already arrived. Datagram services do not exhibit this behavior, which is another reason time-sensitive data avoids TCP.

#### Security

- Connection-oriented transports can carry per-connection security (TLS over TCP, as used by OPC UA secure channels, MQTT over TLS and secure Modbus variants), with session-level authentication and key negotiation.
- Datagram security needs per-message protection (DTLS, or application-layer message authentication as in IEC 62351-6 for GOOSE or OPC UA UADP security). Per-datagram security has extra cost because there is no session to amortize a handshake over, unless a security association is established separately.
- SYN floods and connection-table exhaustion are connection-oriented attack vectors. Spoofed sources and amplification are connectionless attack vectors (for example UDP-based discovery protocols exposed to untrusted networks).

#### Network infrastructure effects

- Stateful firewalls and NAT track TCP connections by 4-tuple and expire idle entries. A long-lived but idle industrial TCP connection can be silently dropped by an intermediate device, so keep-alive or periodic application traffic is recommended. Idle timeouts are device configuration dependent.
- UDP flows are tracked by pseudo-sessions with timeout, and multicast requires IGMP snooping or equivalent configuration on managed switches, or the multicast traffic floods all ports.

**Key Points**

- Transport mode determines where failure detection, retransmission and ordering responsibility lie: in the provider (connection-oriented) or in the application (connectionless).
- Safety and real-time protocols deliberately avoid depending on the transport's reliability and instead implement their own end-to-end supervision.

---

### Common Pitfalls

- **Equating connectionless with unreliable by definition.** The mode describes setup and state, while reliability is a separately specified attribute. LLC Type 3 and application-level ARQ over UDP are connectionless and acknowledged.
- **Assuming TCP preserves message boundaries.** It does not. Always implement length-prefixed or delimiter-based framing.
- **Assuming a TCP connection is alive because no error was reported.** Add keep-alive or application heartbeats.
- **Opening a new TCP connection for every poll.** This adds a handshake RTT, consumes ephemeral ports and creates `TIME_WAIT` entries on busy hosts.
- **Using `sendto()` success as a delivery signal.** It only indicates local acceptance.
- **Ignoring connection limits on embedded servers.** A PLC supporting a small number of simultaneous TCP clients can refuse additional engineering or SCADA connections.
- **Forgetting multicast configuration.** Connectionless multicast on a switched network without IGMP snooping can flood every port and disturb real-time traffic.
- **Not defining the fail-safe behavior on connection or watchdog timeout.** Outputs must have a defined state (hold, zero, or predefined safe value) when supervision expires.

---

### Practice Problems

1. **Classification.** Classify each as connection-oriented or connectionless at the transport/data link level: (a) Modbus TCP read, (b) GOOSE message, (c) EtherCAT cyclic frame, (d) OPC UA binary session over TCP, (e) SNMP GET over UDP.

   *Answer:* (a) CO, (b) CL, (c) CL, (d) CO, (e) CL.
2. **Latency.** A device is 2 ms one-way from a client ($RTT = 4$ ms). A client reads one value using (i) a new TCP connection per read, (ii) a persistent TCP connection, (iii) UDP request/response. Compare the time to first response, ignoring processing.

   *Answer:* (i) about 8 ms (handshake RTT + data RTT), (ii) 4 ms, (iii) 4 ms.
3. **Efficiency.** A cyclic exchange carries 8 bytes of process data. Compute payload efficiency over UDP/IPv4/Ethernet and over TCP/IPv4/Ethernet (no options, ignore acknowledgments and preamble/IFG).

   *Answer:* UDP: $8/(8+46) = 8/54 \approx 0.148$. TCP: $8/(8+58) = 8/66 \approx 0.121$. Note that Ethernet pads frames shorter than the 46-byte minimum payload, which does not change these results here because the frames exceed the minimum.
4. **Watchdog design.** A cyclic connection has $T_{\text{cycle}} = 10$ ms and a watchdog factor of 4. How long can the consumer go without a valid frame before declaring the connection lost, and what happens to outputs?

   *Answer:* $4 \times 10\ \text{ms} = 40$ ms. After that the connection is closed, and outputs go to the configured fail-safe or hold state.
5. **Design choice.** Choose a mode for (a) uploading a 2 MB configuration file to a drive, (b) distributing a trip signal to ten protection relays, (c) discovering unknown devices on a subnet.

   *Answer:* (a) connection-oriented (reliability, integrity), (b) connectionless multicast with repetition (latency, multiple receivers), (c) connectionless broadcast/multicast (no known peer address).

---

**Conclusion**

Connection-oriented communication establishes shared state before data flows, giving ordered, acknowledged, flow-controlled delivery and explicit failure signaling at the cost of setup latency, per-connection resources and difficulty with multicast. Connectionless communication sends self-contained datagrams with minimal overhead and natural multicast support, but leaves loss, ordering and supervision to the application. Industrial protocols combine both: a connection-oriented control path establishes and manages relationships (CIP Forward_Open, PROFINET Application Relationships, OPC UA sessions), while a connectionless data path carries time-critical cyclic or event traffic under application-level supervision. Choosing correctly depends on timing requirements, loss tolerance, number of peers and device resources.

**Related Topics**

- Reliable versus unreliable service and acknowledgment strategies (ARQ, selective repeat, go-back-N)
- TCP and UDP internals: windowing, congestion control, retransmission timers
- LLC service types (IEEE 802.2 Type 1, 2, 3)
- Unicast, multicast and broadcast communication in industrial networks
- Producer/consumer and publisher/subscriber models
- Cyclic versus acyclic communication and real-time scheduling
- Watchdog, heartbeat and keep-alive mechanisms
- The black channel principle and safety communication layers
- CIP connections, PROFINET Application Relationships and OPC UA sessions
- IGMP snooping and multicast traffic management on industrial switches