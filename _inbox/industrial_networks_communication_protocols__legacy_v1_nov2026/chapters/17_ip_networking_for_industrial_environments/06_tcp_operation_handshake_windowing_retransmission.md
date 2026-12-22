## TCP Operation: Handshake, Windowing, Retransmission


### Overview

The **Transmission Control Protocol (TCP)** provides a reliable, ordered, flow-controlled, connection-oriented byte stream on top of IP (IP protocol number 6). The core specification is RFC 9293, which consolidates and replaces RFC 793. Reliability comes from three cooperating mechanisms:

- **Connection management:** the three-way handshake to open, FIN or RST to close.
- **Windowing:** the receiver advertises how many bytes it can accept (flow control), and the sender limits itself further by its own congestion window (congestion control).
- **Retransmission:** sequence numbers, cumulative and selective acknowledgments, timers, and duplicate-ACK logic recover lost segments.

In industrial networks TCP carries the supervisory, configuration, and engineering traffic: Modbus TCP (port 502), EtherNet/IP explicit messaging (44818), OPC UA (4840), Siemens S7 ISO-on-TCP (102), IEC 60870-5-104 (2404), DNP3 (20000), MQTT (1883 and 8883), plus HTTP(S), SSH, and file transfer. Hard real-time cyclic I/O normally does not use TCP, because retransmission delivers stale data late and the delay is not bounded.

**Key Points**

- TCP is a **byte stream**, not a message stream. One application write can become several segments, and several writes can merge into one. Every industrial protocol over TCP therefore needs its own framing (length fields, start bytes).
- The handshake costs one round trip before the client's first request can be answered on a new connection. Persistent connections avoid this cost.
- Throughput is bounded by $\min(cwnd, rwnd)/RTT$. Small receive buffers on embedded devices are a common limiter.
- A lost segment in a small request/response exchange is usually recovered by the **retransmission timeout (RTO)**, not by fast retransmit. The RTO floor (200 ms on Linux, 1 s in the RFC recommendation) therefore dominates tail latency.
- RTO doubles on every consecutive timeout (exponential backoff), so a short network outage can produce a recovery delay roughly twice as long.
- Idle connections can be silently dropped by stateful firewalls and NAT devices. Default TCP keepalive (2 hours on most systems) is far too slow for control networks.
- Defaults for timers, retry counts, buffer sizes, and connection limits vary by operating system, version, and embedded stack. Verify against the device documentation.

### TCP vs UDP and Layer 2 Transports

| Aspect | TCP | UDP | Layer 2 (for example PROFINET RT, EtherCAT, GOOSE) |
| --- | --- | --- | --- |
| Delivery | Reliable, ordered | Best effort | Best effort |
| Connection state | Yes | No | No |
| Loss handling | Retransmits (unbounded delay) | Application decides | Cyclic refresh replaces lost data |
| Flow and congestion control | Yes | No | No |
| Typical industrial use | Configuration, SCADA polling, events and alarms, file and firmware transfer, historian, OPC UA | EtherNet/IP implicit I/O, discovery, time sync, PROFINET acyclic RPC | Deterministic cyclic I/O |
| Head-of-line blocking | Yes, a lost segment delays all later bytes | No | No |

For a 10 ms control cycle, a single lost TCP segment recovered by a 200 ms RTO stalls the stream for about 20 cycles. That is why cyclic process data is carried by protocols that tolerate loss instead of recovering it.

### TCP Segment Structure

#### Header Layout

A TCP segment has a header of 20 bytes (minimum) to 60 bytes (maximum), followed by payload. It is carried inside an IP packet, so an Ethernet frame carrying TCP over IPv4 has at least 14 + 20 + 20 = 54 bytes of headers before any application data.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 660 400" width="660" height="400" font-family="Helvetica, Arial, sans-serif">
<title>TCP Header Layout (svg_diagram)</title>
<rect width="660" height="400" fill="#ffffff" />
<text x="330" y="24" text-anchor="middle" font-size="15" font-weight="bold" fill="#111111">TCP Header Layout (svg_diagram)</text>
<text x="30" y="50" font-size="10" fill="#333333">bit 0</text>
<text x="330" y="50" text-anchor="middle" font-size="10" fill="#333333">bit 15 | bit 16</text>
<text x="630" y="50" text-anchor="end" font-size="10" fill="#333333">bit 31</text>
<rect x="30" y="58" width="300" height="44" fill="#dbe8ff" stroke="#223355" stroke-width="1.5" />
<text x="180" y="85" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">Source Port (16 bits)</text>
<rect x="330" y="58" width="300" height="44" fill="#dbe8ff" stroke="#223355" stroke-width="1.5" />
<text x="480" y="85" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">Destination Port (16 bits)</text>
<rect x="30" y="102" width="600" height="44" fill="#d6f5dd" stroke="#223355" stroke-width="1.5" />
<text x="330" y="129" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">Sequence Number (32 bits)</text>
<rect x="30" y="146" width="600" height="44" fill="#d6f5dd" stroke="#223355" stroke-width="1.5" />
<text x="330" y="173" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">Acknowledgment Number (32 bits)</text>
<rect x="30" y="190" width="75" height="44" fill="#e8dbff" stroke="#223355" stroke-width="1.5" />
<text x="67" y="209" text-anchor="middle" font-size="10" font-weight="bold" fill="#111111">Data Offset</text>
<text x="67" y="224" text-anchor="middle" font-size="9" fill="#111111">4 bits</text>
<rect x="105" y="190" width="75" height="44" fill="#eeeeee" stroke="#223355" stroke-width="1.5" />
<text x="142" y="209" text-anchor="middle" font-size="10" font-weight="bold" fill="#111111">Reserved</text>
<text x="142" y="224" text-anchor="middle" font-size="9" fill="#111111">4 bits</text>
<rect x="180" y="190" width="150" height="44" fill="#ffe8c2" stroke="#223355" stroke-width="1.5" />
<text x="255" y="208" text-anchor="middle" font-size="11" font-weight="bold" fill="#111111">Flags (8 bits)</text>
<text x="255" y="224" text-anchor="middle" font-size="8" fill="#111111">CWR ECE URG ACK PSH RST SYN FIN</text>
<rect x="330" y="190" width="300" height="44" fill="#ffe8c2" stroke="#223355" stroke-width="1.5" />
<text x="480" y="217" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">Window Size (16 bits)</text>
<rect x="30" y="234" width="300" height="44" fill="#fbdada" stroke="#223355" stroke-width="1.5" />
<text x="180" y="261" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">Checksum (16 bits)</text>
<rect x="330" y="234" width="300" height="44" fill="#fbdada" stroke="#223355" stroke-width="1.5" />
<text x="480" y="261" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">Urgent Pointer (16 bits)</text>
<rect x="30" y="278" width="600" height="44" fill="#dbe8ff" stroke="#223355" stroke-width="1.5" />
<text x="330" y="305" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">Options (0 to 40 bytes), padded to a 32-bit boundary</text>
<rect x="30" y="322" width="600" height="44" fill="#ffffff" stroke="#223355" stroke-width="1.5" stroke-dasharray="5,3" />
<text x="330" y="349" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">Payload (application bytes)</text>
<text x="330" y="388" text-anchor="middle" font-size="10" fill="#333333">Minimum header 20 bytes (Data Offset = 5), maximum 60 bytes (Data Offset = 15). Data Offset counts 32-bit words.</text>
</svg>

| Field | Size | Purpose |
| --- | --- | --- |
| Source / Destination Port | 16 bits each | Identify the endpoints. A connection is identified by the 4-tuple (source IP, source port, destination IP, destination port) |
| Sequence Number | 32 bits | Sequence number of the first payload byte. In a SYN segment it is the Initial Sequence Number (ISN) |
| Acknowledgment Number | 32 bits | Next sequence number the sender of the ACK expects (valid when ACK flag is set) |
| Data Offset | 4 bits | Header length in 32-bit words |
| Flags | 8 bits | Control bits (table below) |
| Window Size | 16 bits | Receive window the sender of this segment offers, in bytes (scaled by the Window Scale option if negotiated) |
| Checksum | 16 bits | One's complement checksum over a pseudo-header (IP addresses, protocol, length), the TCP header, and the payload |
| Urgent Pointer | 16 bits | Meaningful only with URG. Use of urgent data is discouraged (RFC 6093) |
| Options | 0 to 40 bytes | MSS, Window Scale, SACK, Timestamps, and others |

| Flag | Meaning |
| --- | --- |
| **SYN** | Synchronize sequence numbers (connection open). Consumes one sequence number |
| **ACK** | Acknowledgment field is valid. Set on every segment after the initial SYN |
| **FIN** | Sender has finished sending. Consumes one sequence number |
| **RST** | Abort the connection immediately |
| **PSH** | Push: deliver buffered data to the application promptly. Mostly informational on modern stacks |
| **URG** | Urgent pointer is valid. Rarely used |
| **ECE / CWR** | Explicit Congestion Notification signaling (RFC 3168) |

#### Common Options

| Kind | Name | Length | Use |
| --- | --- | --- | --- |
| 0 | End of Option List | 1 | Terminates the list |
| 1 | No-Operation (NOP) | 1 | Padding and alignment |
| 2 | Maximum Segment Size (MSS) | 4 | Largest payload the sender of the option will accept per segment. SYN only |
| 3 | Window Scale | 3 | Shift count 0 to 14 multiplying the window field. SYN only (RFC 7323) |
| 4 | SACK Permitted | 2 | Offers Selective Acknowledgment. SYN only (RFC 2018) |
| 5 | SACK | variable | Reports out-of-order blocks received |
| 8 | Timestamps | 10 | Round-trip time measurement and protection against wrapped sequence numbers (RFC 7323) |
| 29 | TCP Authentication Option (TCP-AO) | variable | Segment authentication (RFC 5925) |
| 34 | TCP Fast Open | variable | Data in SYN (RFC 7413), rarely seen in OT |

#### Maximum Segment Size

MSS is the largest TCP payload per segment. On standard Ethernet with MTU 1500 and no IP or TCP options:

$$MSS_{IPv4}=1500-20-20=1460 \qquad MSS_{IPv6}=1500-40-20=1440$$

When the Timestamps option is used (10 bytes padded to 12), the usable payload drops by 12 bytes per segment. Each side advertises its own MSS in its SYN. The sender uses the minimum of the peer's advertised MSS and its own path limit. If the path MTU is smaller than the interface MTU (for example across an IPsec tunnel), Path MTU Discovery, which relies on ICMP "Fragmentation Needed" or "Packet Too Big" messages, must work, or large segments are silently dropped (a PMTUD black hole). Symptoms are a successful handshake followed by stalls on large responses.

### Sequence and Acknowledgment Numbers

TCP numbers every **byte** in each direction. The Sequence Number field holds the number of the first data byte in the segment. SYN and FIN each consume one sequence number. The Acknowledgment Number is **cumulative**: it names the next byte the receiver expects and confirms receipt of everything before it.

$$\text{ACK}=\text{SEQ}_{\text{last in-order segment}}+\text{LEN}_{\text{(payload plus SYN/FIN count)}}$$

**Example**: A segment with SEQ = 1001 and 12 payload bytes occupies bytes 1001 to 1012, so the receiver replies with ACK = 1013.

- **Initial Sequence Number (ISN):** chosen per connection and not predictable in modern stacks (RFC 6528), which makes blind injection harder. Wireshark and tcpdump display *relative* sequence numbers (starting at 0) by default.
- **Wrap-around:** sequence space is 32 bits, so numbers wrap after $2^{32}$ bytes. Comparison uses modular arithmetic:

$$a <_{seq} b \iff 0<(b-a) \bmod 2^{32}<2^{31}$$

Time for the sequence space to wrap at line rate $R$ bits/s is $2^{32}\times 8/R$. This is about 344 s at 100 Mbit/s and about 34 s at 1 Gbit/s. The Timestamps option provides **PAWS** (Protection Against Wrapped Sequences) so that old duplicate segments from an earlier incarnation of the same 4-tuple are rejected.

### Connection Establishment: The Three-Way Handshake

#### Procedure

A server performs a **passive open** (`bind` and `listen`) and waits. A client performs an **active open** (`connect`).

1. **SYN:** the client sends a segment with SYN set and its ISN $x$. It also offers options (MSS, Window Scale, SACK Permitted, Timestamps). State: SYN-SENT.
2. **SYN-ACK:** the server replies with SYN and ACK set, its own ISN $y$, and $\text{ack}=x+1$, together with its option choices. State: SYN-RECEIVED.
3. **ACK:** the client acknowledges with $\text{seq}=x+1$ and $\text{ack}=y+1$. This segment may already carry the first request data. Both sides are ESTABLISHED.

```mermaid
sequenceDiagram
    participant C as Client 192.168.10.5
    participant S as Server 192.168.10.20 port 502
    Note over C: CLOSED, active open
    Note over S: LISTEN
    C->>S: SYN seq=x, options MSS, SACK-permitted, WScale, Timestamps
    Note over C: SYN-SENT
    S->>C: SYN-ACK seq=y, ack=x+1, MSS and accepted options
    Note over S: SYN-RECEIVED
    C->>S: ACK seq=x+1, ack=y+1 (may carry the first request)
    Note over C,S: Both sides ESTABLISHED
    C->>S: Request data
    S->>C: Response data
```

#### Option Negotiation

Options that appear only in SYN segments are negotiated during the handshake:

| Option | Rule |
| --- | --- |
| MSS | Each side states what it can receive. Each sender obeys the peer's value |
| Window Scale | Active only if **both** SYN segments include it. The shift in each direction is set by the sender of the option. The window field in a SYN itself is never scaled |
| SACK Permitted | Active only if both sides offer it |
| Timestamps | Active only if both sides offer it |

Embedded stacks often implement a reduced option set. A PLC that omits Window Scale limits the window in the **reverse** direction too: if the device does not accept the option, scaling is disabled for the connection and the client's advertised window can be at most 65,535 bytes.

**Example**: Handshake and one Modbus TCP exchange captured with `tcpdump -nn -i eth0 'host 192.168.10.20 and tcp port 502'` (relative sequence numbers; timestamps and values are illustrative):

```plaintext
10:15:01.000100 IP 192.168.10.5.51514 > 192.168.10.20.502: Flags [S], seq 0, win 64240, options [mss 1460,sackOK,TS val 100 ecr 0,nop,wscale 7], length 0
10:15:01.000480 IP 192.168.10.20.502 > 192.168.10.5.51514: Flags [S.], seq 0, ack 1, win 4096, options [mss 1460], length 0
10:15:01.000520 IP 192.168.10.5.51514 > 192.168.10.20.502: Flags [.], ack 1, win 64240, length 0
10:15:01.000700 IP 192.168.10.5.51514 > 192.168.10.20.502: Flags [P.], seq 1:13, ack 1, win 64240, length 12
10:15:01.001900 IP 192.168.10.20.502 > 192.168.10.5.51514: Flags [P.], seq 1:24, ack 13, win 4096, length 23
10:15:01.001950 IP 192.168.10.5.51514 > 192.168.10.20.502: Flags [.], ack 24, win 64240, length 0
```

Reading this capture:

- `[S]` is SYN, `[S.]` is SYN-ACK, `[.]` is a pure ACK, and `[P.]` is PSH+ACK.
- The device answered only with an MSS option, so SACK, Window Scale, and Timestamps are **not** in use on this connection.
- The device advertises `win 4096`, so the client may have at most 4096 unacknowledged bytes outstanding toward it. This is typical of small embedded receive buffers.
- The request is 12 bytes: the 7-byte MBAP header plus a 5-byte PDU (function code 03, start address, quantity). The response is 23 bytes: 7-byte MBAP header, function code, byte count, and 14 data bytes (7 registers).
- Handshake RTT is about 0.38 ms. The first response arrives about 1.8 ms after the SYN, which is about two round trips plus device processing.

#### Timing Cost

$$T_{\text{first response}}\approx 2\cdot RTT+T_{\text{processing}} \qquad T_{\text{later responses}}\approx RTT+T_{\text{processing}}$$

On a LAN with $RTT\approx 0.5\,\text{ms}$ the extra round trip is negligible. On a cellular or satellite link ($RTT$ of 100 ms to 600 ms) a client that opens a new connection for every poll multiplies its latency and its packet count. If TLS is layered on TCP, the TLS handshake adds further round trips.

#### Handshake Failure Behavior

| Observation | Meaning |
| --- | --- |
| SYN answered by **RST+ACK** | Host is reachable, but no listener on the port (or a firewall actively rejects). Immediate "connection refused" |
| SYN answered by **ICMP unreachable** (administratively prohibited, host unreachable) | Firewall reject or ARP failure at the last router |
| SYN with **no answer**, SYN retransmitted | Silent drop: firewall DROP, routing problem, device down or hung, or the device's connection slots or backlog are full |
| SYN-ACK received but connection stalls | Return path blocked (asymmetric routing through a stateful firewall), or the final ACK is lost |

**SYN retransmission schedule.** The initial RTO for a SYN is 1 s (RFC 6298), and it doubles on each retry. On Linux with `tcp_syn_retries=6` (default), SYNs go out at about 0, 1, 3, 7, 15, 31, and 63 s, and the connect attempt fails after about 127 s. Application connect timeouts are usually set much shorter. Server-side, `tcp_synack_retries=5` (default) gives up on a half-open connection after about 63 s.

#### SYN Queue, Accept Queue, and Connection Limits

A listening socket has two stages on Linux. Half-open connections (SYN received, handshake incomplete) sit in the **SYN queue**. Fully established connections wait in the **accept queue** until the application calls `accept()`. Embedded controllers typically have a hard limit on simultaneous TCP connections per service (often single digits to a few dozen; device specific). When the limit is reached the device may drop SYNs, send RST, or accept and then close, depending on the stack. A client that leaks connections (never closes them, or reconnects after each timeout without closing the old socket) can lock out the HMI, the engineering station, and other clients.

#### SYN Flood and SYN Cookies

A **SYN flood** fills the SYN queue with half-open entries. Mitigation on general-purpose hosts is **SYN cookies** (RFC 4987): the server encodes state in the ISN of the SYN-ACK and allocates nothing until a valid final ACK arrives. SYN cookies are enabled by default on most Linux distributions (`net.ipv4.tcp_syncookies=1`) but constrain which options can be negotiated for those connections. Embedded stacks usually lack this protection, so reachability of PLC TCP ports from untrusted networks must be restricted by segmentation.

### Connection Termination and Reset

#### Orderly Close (FIN)

Each direction of a TCP connection is closed independently, which yields the four-segment exchange:

```mermaid
sequenceDiagram
    participant A as Active closer
    participant P as Passive closer
    Note over A,P: Both ESTABLISHED
    A->>P: FIN seq=u
    Note over A: FIN-WAIT-1
    P->>A: ACK ack=u+1
    Note over P: CLOSE-WAIT, application still may send
    Note over A: FIN-WAIT-2
    P->>A: FIN seq=v
    Note over P: LAST-ACK
    A->>P: ACK ack=v+1
    Note over A: TIME-WAIT for 2 x MSL
    Note over P: CLOSED
```

- **Half-close:** after sending FIN, a side can still receive data until the peer sends its own FIN.
- **TIME-WAIT:** the active closer keeps the connection record for $2\times MSL$ (Maximum Segment Lifetime) so that a delayed final ACK can be re-sent and stray old segments expire. RFC 9293 defines MSL as 2 minutes. Linux uses a fixed 60 s TIME-WAIT. Windows defaults to 120 s (`TcpTimedWaitDelay`, configurable). Behavior varies by OS.
- **CLOSE-WAIT accumulation** on a server means the **application is not calling `close()`** after the peer closed. This is an application leak, not a network fault.
- **FIN-WAIT-2 timeout:** Linux limits orphaned FIN-WAIT-2 sockets with `tcp_fin_timeout` (default 60 s).

#### Abortive Close (RST)

A segment with RST set aborts the connection immediately and discards unsent data. Common causes:

| Cause | Typical context |
| --- | --- |
| SYN to a closed port | No listener, connection refused |
| Segment for a connection the receiver has no record of | Peer rebooted or power-cycled, firewall state expired, failover to a standby node |
| Application closes with unread data in its receive buffer, or sets `SO_LINGER` with zero timeout | Application-driven abort |
| Device out of resources | Embedded stack aborts to free a connection slot |
| Intermediate firewall or IPS injects RST | Policy enforcement or idle timeout handling |
| Attacker injection | Blind RST attacks (see Security) |

A "connection reset by peer" error in an engineering tool after a quiet period usually points to a stateful firewall or NAT idle timeout or a device restart, not to a defect in the application protocol.

#### Ephemeral Port Exhaustion

Clients that open a new connection per poll and close it accumulate TIME-WAIT entries. The sustainable rate of new connections from one client to a **single** destination IP and port is bounded by the ephemeral port range divided by the TIME-WAIT duration:

$$\text{rate}_{max}\approx\frac{N_{ports}}{T_{TIME\text{-}WAIT}}$$

**Example**: Linux default range 32768 to 60999 gives 28,232 ports. With a 60 s TIME-WAIT the limit is about 470 new connections per second to one destination. Windows with the default dynamic range 49152 to 65535 (16,384 ports) and a 120 s TIME-WAIT gives about 136 per second. Gateways polling many devices rarely hit this per destination, but a script or test tool that reconnects per request can.

### TCP State Machine

```mermaid
stateDiagram-v2
    [*] --> CLOSED
    CLOSED --> LISTEN : passive open
    CLOSED --> SYN_SENT : active open, send SYN
    LISTEN --> SYN_RCVD : rcv SYN, send SYN-ACK
    SYN_SENT --> ESTABLISHED : rcv SYN-ACK, send ACK
    SYN_SENT --> SYN_RCVD : rcv SYN, send SYN-ACK (simultaneous open)
    SYN_RCVD --> ESTABLISHED : rcv ACK
    ESTABLISHED --> FIN_WAIT_1 : close, send FIN
    ESTABLISHED --> CLOSE_WAIT : rcv FIN, send ACK
    FIN_WAIT_1 --> FIN_WAIT_2 : rcv ACK of FIN
    FIN_WAIT_1 --> CLOSING : rcv FIN, send ACK
    FIN_WAIT_1 --> TIME_WAIT : rcv FIN and ACK, send ACK
    FIN_WAIT_2 --> TIME_WAIT : rcv FIN, send ACK
    CLOSING --> TIME_WAIT : rcv ACK of FIN
    CLOSE_WAIT --> LAST_ACK : close, send FIN
    LAST_ACK --> CLOSED : rcv ACK of FIN
    TIME_WAIT --> CLOSED : 2 MSL timeout
```

| State (as shown by `ss`) | Meaning | What a pile-up suggests |
| --- | --- | --- |
| LISTEN | Waiting for connections | Normal |
| SYN-SENT | SYN sent, waiting for SYN-ACK | Many entries: target unreachable or filtered |
| SYN-RECV | SYN received, SYN-ACK sent | Many entries: SYN flood or lost final ACKs |
| ESTAB | Open | Compare count against device limits |
| FIN-WAIT-1 / FIN-WAIT-2 | Local close in progress | Peer not acknowledging or not closing its side |
| CLOSE-WAIT | Peer closed, local application has not | Application bug (missing `close()`) |
| LAST-ACK | Waiting for ACK of final FIN | Peer or path failure during close |
| TIME-WAIT | Waiting out 2 MSL | Normal. Large counts suggest connection-per-request clients |

### Data Transfer, Segmentation, and Acknowledgment

#### The Byte-Stream Property and Framing

TCP does not preserve message boundaries. A receiver's `recv()` can return fewer bytes than the sender wrote, or bytes from two messages at once. Industrial protocols therefore embed their own framing:

| Protocol | Framing mechanism |
| --- | --- |
| Modbus TCP | MBAP header with a 2-byte Length field (count of following bytes including Unit ID) |
| S7 ISO-on-TCP | RFC 1006 TPKT header (version 3, 2-byte total length) followed by COTP |
| IEC 60870-5-104 | Start byte `0x68` followed by a length byte |
| EtherNet/IP | Encapsulation header with a Length field |
| OPC UA TCP | Message header with a 3-byte message type, a chunk-type byte, and a 4-byte message size |

**Example**: Robust client code reads the header, then exactly the remaining length, looping on partial reads:

```python
import socket, struct

def recv_exact(sock, n):
    buf = b""
    while len(buf) < n:
        chunk = sock.recv(n - len(buf))
        if not chunk:
            raise ConnectionError("peer closed the connection")
        buf += chunk
    return buf

def open_modbus(host, port=502, timeout=2.0):
    s = socket.create_connection((host, port), timeout=timeout)
    s.setsockopt(socket.IPPROTO_TCP, socket.TCP_NODELAY, 1)
    s.setsockopt(socket.SOL_SOCKET, socket.SO_KEEPALIVE, 1)
    if hasattr(socket, "TCP_KEEPIDLE"):            # Linux names; availability varies by OS
        s.setsockopt(socket.IPPROTO_TCP, socket.TCP_KEEPIDLE, 10)
        s.setsockopt(socket.IPPROTO_TCP, socket.TCP_KEEPINTVL, 3)
        s.setsockopt(socket.IPPROTO_TCP, socket.TCP_KEEPCNT, 3)
    if hasattr(socket, "TCP_USER_TIMEOUT"):        # Linux only
        s.setsockopt(socket.IPPROTO_TCP, socket.TCP_USER_TIMEOUT, 5000)
    return s

def read_holding(sock, unit, addr, count, tid=1):
    req = struct.pack(">HHHBBHH", tid, 0, 6, unit, 3, addr, count)  # 12 bytes
    sock.sendall(req)                      # one write: header and PDU leave together
    hdr = recv_exact(sock, 7)              # MBAP header
    rtid, proto, length, runit = struct.unpack(">HHHB", hdr)
    body = recv_exact(sock, length - 1)    # function code onward
    if rtid != tid or proto != 0:
        raise ValueError("unexpected MBAP header (late reply?), reconnect")
    if body[0] & 0x80:
        raise RuntimeError(f"Modbus exception code {body[1]}")
    nbytes = body[1]
    return struct.unpack(f">{nbytes // 2}H", body[2:2 + nbytes])
```

If a read times out, a late reply may arrive later and be paired with the **next** request. Checking the Transaction ID, or closing and reopening the connection after a timeout, prevents misassociated data.

#### Delayed ACK

A receiver is allowed to wait before acknowledging, hoping to piggyback the ACK on outgoing data or to acknowledge two segments at once. RFC 1122 requires an ACK for at least every second full-sized segment and a delay of no more than 500 ms. In practice Linux delays by up to 200 ms (minimum 40 ms, adaptive) and Windows uses 200 ms. Embedded stacks vary.

#### Nagle's Algorithm

Nagle's algorithm (RFC 896) reduces tiny packets: while unacknowledged data is outstanding, new small writes are held until either the outstanding data is acknowledged or a full-sized segment accumulates.

**The Nagle and delayed ACK interaction.** A sender that issues two small writes for one logical message (for example, header then body, "write-write-read") sends the first immediately and holds the second until the first is ACKed. The receiver is waiting up to 40 to 200 ms to send that ACK. The result is a fixed stall on every transaction.

```plaintext
Without TCP_NODELAY, two writes per request:
  t=0 ms     client sends bytes 1-7  (MBAP header)           -> sent immediately
  t=0 ms     client has bytes 8-12 (PDU), Nagle holds them   -> waiting for ACK
  t=0..40 ms server delays its ACK (waiting for more data)
  t=40 ms    server ACKs, client releases bytes 8-12
  t=41 ms    server processes request and replies             (about 40 ms lost per poll)
```

Fixes, in order of preference:

1. **Assemble each application message in one buffer and send it with one write** (as in the example code above).
2. Set `TCP_NODELAY` on the socket (disables Nagle).
3. On Linux, `TCP_QUICKACK` on the receiver can suppress delayed ACKs for a period.

A typical Modbus TCP poll generates three packets: request, response, and the client's ACK for the response (which may be delayed or piggybacked on the next request).

### Flow Control and Windowing

#### The Sliding Window

The receiver tells the sender how much buffer space remains by putting a byte count in the **Window Size** field of every ACK (the *advertised* or *receive window*, rwnd). The sender may have at most that many unacknowledged bytes in flight. As ACKs arrive, the left edge of the window slides right.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 660 260" width="660" height="260" font-family="Helvetica, Arial, sans-serif">
<title>TCP Sliding Send Window (svg_diagram)</title>
<rect width="660" height="260" fill="#ffffff" />
<text x="330" y="24" text-anchor="middle" font-size="15" font-weight="bold" fill="#111111">TCP Sliding Send Window (svg_diagram)</text>
<text x="30" y="50" font-size="10" fill="#333333">Byte stream shown as 12 equal blocks (block numbers)</text>
<rect x="30" y="60" width="50" height="44" fill="#d6f5dd" stroke="#223355" stroke-width="1.5" />
<rect x="80" y="60" width="50" height="44" fill="#d6f5dd" stroke="#223355" stroke-width="1.5" />
<rect x="130" y="60" width="50" height="44" fill="#d6f5dd" stroke="#223355" stroke-width="1.5" />
<rect x="180" y="60" width="50" height="44" fill="#ffe8c2" stroke="#223355" stroke-width="1.5" />
<rect x="230" y="60" width="50" height="44" fill="#ffe8c2" stroke="#223355" stroke-width="1.5" />
<rect x="280" y="60" width="50" height="44" fill="#ffe8c2" stroke="#223355" stroke-width="1.5" />
<rect x="330" y="60" width="50" height="44" fill="#dbe8ff" stroke="#223355" stroke-width="1.5" />
<rect x="380" y="60" width="50" height="44" fill="#dbe8ff" stroke="#223355" stroke-width="1.5" />
<rect x="430" y="60" width="50" height="44" fill="#dbe8ff" stroke="#223355" stroke-width="1.5" />
<rect x="480" y="60" width="50" height="44" fill="#eeeeee" stroke="#223355" stroke-width="1.5" />
<rect x="530" y="60" width="50" height="44" fill="#eeeeee" stroke="#223355" stroke-width="1.5" />
<rect x="580" y="60" width="50" height="44" fill="#eeeeee" stroke="#223355" stroke-width="1.5" />
<text x="55" y="87" text-anchor="middle" font-size="12" fill="#111111">1</text>
<text x="105" y="87" text-anchor="middle" font-size="12" fill="#111111">2</text>
<text x="155" y="87" text-anchor="middle" font-size="12" fill="#111111">3</text>
<text x="205" y="87" text-anchor="middle" font-size="12" fill="#111111">4</text>
<text x="255" y="87" text-anchor="middle" font-size="12" fill="#111111">5</text>
<text x="305" y="87" text-anchor="middle" font-size="12" fill="#111111">6</text>
<text x="355" y="87" text-anchor="middle" font-size="12" fill="#111111">7</text>
<text x="405" y="87" text-anchor="middle" font-size="12" fill="#111111">8</text>
<text x="455" y="87" text-anchor="middle" font-size="12" fill="#111111">9</text>
<text x="505" y="87" text-anchor="middle" font-size="12" fill="#111111">10</text>
<text x="555" y="87" text-anchor="middle" font-size="12" fill="#111111">11</text>
<text x="605" y="87" text-anchor="middle" font-size="12" fill="#111111">12</text>
<text x="105" y="124" text-anchor="middle" font-size="11" fill="#111111">Sent and ACKed</text>
<text x="255" y="124" text-anchor="middle" font-size="11" fill="#111111">Sent, not yet ACKed</text>
<text x="405" y="124" text-anchor="middle" font-size="11" fill="#111111">Can send now</text>
<text x="555" y="124" text-anchor="middle" font-size="11" fill="#111111">Cannot send yet</text>
<line x1="180" y1="52" x2="180" y2="142" stroke="#223355" stroke-width="2" />
<line x1="330" y1="52" x2="330" y2="142" stroke="#223355" stroke-width="2" />
<line x1="480" y1="52" x2="480" y2="142" stroke="#223355" stroke-width="2" />
<text x="180" y="156" text-anchor="middle" font-size="11" font-weight="bold" fill="#111111">SND.UNA</text>
<text x="330" y="156" text-anchor="middle" font-size="11" font-weight="bold" fill="#111111">SND.NXT</text>
<text x="480" y="156" text-anchor="middle" font-size="11" font-weight="bold" fill="#111111">SND.UNA + SND.WND</text>
<line x1="180" y1="184" x2="480" y2="184" stroke="#223355" stroke-width="2" />
<line x1="180" y1="178" x2="180" y2="190" stroke="#223355" stroke-width="2" />
<line x1="480" y1="178" x2="480" y2="190" stroke="#223355" stroke-width="2" />
<text x="330" y="206" text-anchor="middle" font-size="11" fill="#111111">Send window SND.WND = 6 blocks (in flight 3 + usable 3)</text>
<text x="330" y="236" text-anchor="middle" font-size="10" fill="#333333">An ACK for block 4 moves SND.UNA right by one block. The window edge moves with it, subject to the window the receiver advertises.</text>
</svg>

Sender state variables (RFC 9293 names): `SND.UNA` (oldest unacknowledged byte), `SND.NXT` (next byte to send), `SND.WND` (window offered by the peer). The amount the sender may still transmit is:

$$\text{usable}=\min(cwnd,\ rwnd)-\text{FlightSize}$$

where $cwnd$ is the congestion window (below), $rwnd$ is the peer's advertised window, and $\text{FlightSize}=\text{SND.NXT}-\text{SND.UNA}$.

#### Window Scaling

The 16-bit window field limits the window to 65,535 bytes. The **Window Scale** option (RFC 7323), exchanged in the SYN segments, declares a shift count $s$ (0 to 14) so the effective window is:

$$W_{eff}=W_{field}\times 2^{s}\qquad W_{max}=65535\times 2^{14}\approx 1.07\times 10^{9}\ \text{bytes}$$

#### Window and Throughput

With a window $W$ and round-trip time $RTT$, at most one window is delivered per round trip:

$$\text{Throughput}\le\frac{W}{RTT}\qquad \text{BDP}=\text{Bandwidth}\times RTT$$

The **bandwidth-delay product (BDP)** is the window needed to keep the link full.

**Example**: 100 Mbit/s link, $RTT=40\,\text{ms}$:

$$\text{BDP}=\frac{100\times10^{6}\times0.040}{8}=500{,}000\ \text{bytes}$$

Without Window Scaling the window is capped at 65,535 bytes:

$$\frac{65535}{0.040}\approx1.64\ \text{MB/s}\approx13.1\ \text{Mbit/s}$$

A device with a fixed 4096-byte window at the same RTT reaches $4096/0.040\approx102\ \text{kB/s}\approx0.82\ \text{Mbit/s}$ per connection. On a LAN with $RTT=0.5\,\text{ms}$ the same device can reach about $4096/0.0005\approx8.2\ \text{MB/s}$, so the limit rarely shows up locally. It becomes visible on routed WAN, VPN, cellular, or satellite paths. Small-window behavior is a frequent cause of slow firmware, backup, or historian transfers to remote sites.

#### Zero Window and Window Probes

If the receiving application does not read data fast enough, its buffer fills and it advertises `win=0`. The sender must stop sending data and starts a **persist timer**. When it fires, the sender transmits a small **window probe** (zero-length or one-byte segment), and the receiver replies with its current window. Probes back off exponentially. When the application drains the buffer, the receiver sends a **window update** ACK, and transmission resumes.

```mermaid
sequenceDiagram
    participant S as Sender
    participant R as Receiver
    S->>R: Data 4096 bytes
    R->>S: ACK win=0 (receive buffer full)
    Note over S: Stop sending, persist timer starts
    S->>R: Window probe after persist timeout
    R->>S: ACK win=0
    S->>R: Window probe after doubled interval
    Note over R: Application reads the buffer
    R->>S: Window update ACK win=4096
    S->>R: Data resumes
```

Wireshark flags these as `TCP ZeroWindow`, `TCP ZeroWindowProbe`, `TCP Window Update`, and `TCP Window Full` (the sender has filled the advertised window and waits for an ACK). Zero-window episodes from a PLC, drive, or gateway indicate a receiver that is too slow or has an undersized buffer, not a network problem.

#### Silly Window Syndrome

If a receiver advertises tiny windows (a few bytes at a time) and a sender transmits tiny segments to fill them, header overhead dominates. RFC 1122 requires **receiver-side** avoidance (do not advertise a larger window until it increases by at least $\min(MSS, \text{buffer}/2)$) and **sender-side** avoidance (Nagle-style holding). Poor embedded stacks sometimes do not implement these, producing streams of very small segments.

#### Buffer Sizing

Receive buffers bound the advertised window, and send buffers bound how much data the sender can hold for retransmission. Linux auto-tunes both within the ranges set by `tcp_rmem` and `tcp_wmem`. For a path whose BDP is large, the buffers (and the peer's) must be at least the BDP, otherwise buffer size limits throughput regardless of link capacity.

### Congestion Control

Flow control protects the **receiver**. Congestion control protects the **network**. The sender maintains a congestion window $cwnd$ and the effective window is $\min(cwnd, rwnd)$. The basic algorithms are defined in RFC 5681.

| Phase | Behavior |
| --- | --- |
| **Initial window** | $IW=\min(10\cdot MSS,\ \max(2\cdot MSS,\ 14600))$ bytes (RFC 6928), so 10 segments with a 1460-byte MSS. Older stacks use 2 to 4 segments |
| **Slow start** | While $cwnd<ssthresh$, $cwnd$ grows by up to one MSS per ACK, which roughly doubles it every RTT |
| **Congestion avoidance** | Once $cwnd\ge ssthresh$, growth is about one MSS per RTT: $cwnd \mathrel{+}= MSS^2/cwnd$ per ACK (classic Reno). CUBIC (RFC 9438, the Linux default) uses a cubic growth function |
| **Loss detected by RTO** | $ssthresh=\max(\text{FlightSize}/2,\ 2\cdot MSS)$ and $cwnd=1\cdot MSS$, then slow start |
| **Loss detected by 3 duplicate ACKs** | $ssthresh=\max(\text{FlightSize}/2,\ 2\cdot MSS)$ and $cwnd=ssthresh$ (fast recovery), without collapsing to 1 MSS |
| **Restart after idle** | After an idle period longer than the RTO, $cwnd$ is reduced (RFC 5681). Linux: `tcp_slow_start_after_idle=1` |

**Example**: With $MSS=1460$ and $IW=10\cdot MSS$, a bulk transfer's $cwnd$ in segments is 10, 20, 40, 80 over successive round trips in slow start (assuming no loss and sufficient $rwnd$). Reaching a 500 kB BDP takes about 6 round trips.

**Industrial relevance.** Request/response polling (a 12-byte request, a 23-byte reply) never leaves slow start and congestion control has almost no effect on it. Congestion control matters for **bulk** flows: firmware downloads, historian backfills, backups, video, and OPC UA bulk reads. These flows share links with latency-sensitive traffic, so QoS and queue design matter more than TCP tuning.

**Steady-state throughput under random loss** (Mathis model, for loss-based Reno-like behavior):

$$\text{Rate}\approx\frac{MSS}{RTT}\cdot\frac{C}{\sqrt{p}},\qquad C\approx1.22$$

**Example**: $MSS=1460\,\text{B}$, $RTT=50\,\text{ms}$, loss probability $p=1\%$:

$$\text{Rate}\approx\frac{1460}{0.05}\cdot\frac{1.22}{0.1}\approx356{,}000\ \text{B/s}\approx2.85\ \text{Mbit/s}$$

This is an approximate model. Real results depend on the congestion control algorithm and loss pattern. The lesson is that even 1% loss on a long path severely reduces single-connection throughput, regardless of link speed.

### Retransmission and Loss Recovery

#### Sender Bookkeeping

The sender keeps each transmitted segment in a **retransmission queue** until it is acknowledged. A segment is retransmitted when the sender concludes it was lost. Four mechanisms trigger this:

| Mechanism | Trigger | Typical delay before retransmission |
| --- | --- | --- |
| **Retransmission timeout (RTO)** | Timer for the oldest unacknowledged segment expires | RTO (at least 200 ms on Linux, 1 s per RFC 6298 recommendation) |
| **Fast retransmit** | Three duplicate ACKs (RFC 5681) | About one RTT after the loss, but needs enough later segments in flight |
| **SACK-based or RACK loss detection** | SACK blocks show later data was received, or a time-based rule (RACK, RFC 8985) | About RTT plus a small reordering allowance |
| **Tail Loss Probe (TLP)** | No ACK within a probe timeout (PTO, roughly $2\times SRTT$ in RFC 8985) after the last segment | About $2\times SRTT$, well before the RTO |

#### RTO Calculation (RFC 6298)

The sender measures round-trip samples $R$ (time from sending a segment to its acknowledgment) and maintains a smoothed RTT ($SRTT$) and RTT variation ($RTTVAR$).

First sample:

$$SRTT=R,\qquad RTTVAR=\frac{R}{2},\qquad RTO=SRTT+\max(G,\ 4\cdot RTTVAR)$$

Each later sample $R'$ (update $RTTVAR$ first, using the old $SRTT$):

$$RTTVAR\leftarrow(1-\beta)\,RTTVAR+\beta\,|SRTT-R'|\qquad SRTT\leftarrow(1-\alpha)\,SRTT+\alpha\,R'$$



$$RTO=SRTT+\max(G,\ 4\cdot RTTVAR),\qquad \alpha=\tfrac18,\ \beta=\tfrac14$$

where $G$ is the clock granularity. RFC 6298 recommends a lower bound of 1 s and an upper bound of at least 60 s. Linux uses a minimum of 200 ms and a maximum of 120 s, and its estimator differs in detail from the RFC. Windows and embedded stacks have their own bounds.

**Example**: First sample $R=100\,\text{ms}$ gives $SRTT=100$, $RTTVAR=50$, and $RTO=100+4\times50=300\,\text{ms}$. A second sample $R'=140\,\text{ms}$:

$$RTTVAR=0.75\times50+0.25\times|100-140|=47.5\,\text{ms}$$



$$SRTT=0.875\times100+0.125\times140=105\,\text{ms}$$



$$RTO=105+4\times47.5=295\,\text{ms}$$

The RTO tracks the measured RTT plus a safety margin proportional to its variability. On a quiet LAN with $SRTT\approx0.5\,\text{ms}$ the computed value falls below the floor, so **the minimum RTO becomes the effective timeout**. That is why a single drop typically costs 200 ms on Linux and up to 1 s or more on other stacks.

**Karn's algorithm.** Do not take RTT samples from segments that were retransmitted (the ACK is ambiguous). With the Timestamps option the ambiguity disappears and samples can be taken from retransmissions.

**Exponential backoff.** Each time the retransmission timer expires, the RTO is doubled (up to the maximum) until new data is acknowledged:

$$RTO_k=\min(RTO_0\cdot2^{k},\ RTO_{max})$$

```mermaid
sequenceDiagram
    participant S as Sender
    participant R as Receiver
    S-xR: seq 1 len 12 (lost) RTO=200 ms
    Note over S: Timer expires at t=200 ms
    S-xR: Retransmission 1 (lost) RTO doubled to 400 ms
    Note over S: Timer expires at t=600 ms
    S->>R: Retransmission 2 delivered
    R->>S: ACK 13
    Note over S: RTO collapses back to the estimator value after fresh samples
```

**Example**: Network outage caused by a ring reconfiguration. A request is sent at $t=0$ and the network is down from $t=0$ to $t=250\,\text{ms}$. With a 200 ms RTO the retransmissions occur at 200 ms (lost, network still down) and 600 ms (delivered). The data arrives at about 600 ms for a 250 ms outage, so the delay amplifies by about 2.4 times. If the application timeout is 500 ms, the client reports a timeout even though TCP recovers. Redundancy protocols such as MRP, DLR, and RSTP have recovery times that vary by protocol, configuration, and topology, so check the measured value against the TCP timers and the application timeouts together.

#### Duplicate ACKs and Fast Retransmit

When a segment is lost but later segments arrive, the receiver cannot advance its cumulative ACK, so it re-sends the **same ACK** for every out-of-order segment (a *duplicate ACK*). After three duplicate ACKs, the sender retransmits the missing segment without waiting for the RTO.

```mermaid
sequenceDiagram
    participant S as Sender
    participant R as Receiver
    S->>R: seq 1000 len 1000
    R->>S: ACK 2000
    S-xR: seq 2000 len 1000 (lost in network)
    S->>R: seq 3000 len 1000
    R->>S: ACK 2000 (duplicate 1, SACK 3000-4000)
    S->>R: seq 4000 len 1000
    R->>S: ACK 2000 (duplicate 2, SACK 3000-5000)
    S->>R: seq 5000 len 1000
    R->>S: ACK 2000 (duplicate 3, SACK 3000-6000)
    Note over S: Third duplicate ACK triggers fast retransmit
    S->>R: seq 2000 len 1000 (retransmission)
    R->>S: ACK 6000 (cumulative)
```

**Fast retransmit needs a stream.** A request/response exchange with one outstanding small segment never generates three duplicate ACKs. Recovery of a single lost request or response therefore depends on the RTO (or on a tail loss probe, where implemented). Bulk transfers recover quickly, small polls do not.

#### Selective Acknowledgment (SACK)

With **SACK** (RFC 2018, negotiated in the handshake), the receiver reports up to four non-contiguous blocks of received data (three when Timestamps is also in use, because the 40-byte option space is limited). The sender then retransmits only the missing ranges instead of everything after the first hole. Loss recovery with SACK is specified in RFC 6675. **DSACK** (RFC 2883) reports duplicate receptions, which lets the sender detect spurious retransmissions.

#### Spurious Retransmissions

A retransmission is *spurious* when the original segment was merely delayed. Common causes in OT networks include wireless roaming (AGVs, handhelds), cellular or radio links with variable delay, switch reconvergence, and RTO values set below the real path delay. Mitigations include F-RTO (RFC 5682), the Timestamps option (Eifel detection), and DSACK. A high count of spurious retransmissions suggests tuning, or an underlying delay problem, not loss.

#### Retransmission Limits and Connection Failure

TCP gives up on a connection after a configured number of retransmissions or a total elapsed time. On Linux:

| Parameter | Default | Effect |
| --- | --- | --- |
| `tcp_retries1` | 3 | Retransmissions before the stack asks the IP layer to re-evaluate the route |
| `tcp_retries2` | 15 | Retransmissions before the connection is declared dead |
| `tcp_syn_retries` | 6 | SYN retransmissions on active open (about 127 s) |
| `tcp_synack_retries` | 5 | SYN-ACK retransmissions on passive open (about 63 s) |

With a 200 ms base RTO doubling up to the 120 s cap, `tcp_retries2=15` yields a total of about 925 s (about 15 minutes) before a connection with unacknowledged data is aborted:

$$T=0.2\,(2^{10}-1)+6\times120=204.6+720\approx925\ \text{s}$$

A dead peer holding unacknowledged data is therefore detected after roughly 15 minutes unless the application or `TCP_USER_TIMEOUT` (RFC 5482) shortens it. Windows and embedded stacks use different limits.

#### Impact of Loss on Latency and Goodput

Let $p$ be the per-segment loss probability and $RTO$ the timeout. For a single-segment request/response exchange recovered only by RTO, the expected added latency per transaction is approximately:

$$E[\Delta t]\approx p\cdot RTO\ (\text{first-order, ignoring repeated losses and backoff})$$

**Example**: $p=0.5\%$ and $RTO=200\,\text{ms}$ gives an average of 1 ms extra per transaction, but 1 in 200 transactions takes at least 200 ms longer. For polling with a 100 ms timeout, those slow transactions fail outright. **Tail latency, not the average, determines whether a polling application is reliable.**

### Keepalive and Dead-Peer Detection

TCP provides no traffic when a connection is idle, so it cannot notice a vanished peer (power loss, unplugged cable, rebooted PLC, failed-over server) until it next sends data. Two mechanisms address this:

| Mechanism | Description | Notes |
| --- | --- | --- |
| **TCP keepalive** (`SO_KEEPALIVE`) | After an idle time, sends probes (a segment with an old sequence number) and aborts after a number of unanswered probes | Linux defaults: idle 7200 s, interval 75 s, 9 probes (about 2.2 hours to detect). Windows defaults to a 2-hour idle time. Both are much too slow for control networks |
| **`TCP_USER_TIMEOUT`** (RFC 5482) | Maximum time unacknowledged data may remain outstanding before the connection is aborted | Linux socket option, in milliseconds. Gives bounded failure detection of data in flight |
| **Application heartbeat** | Protocol-level keepalive or test frame | Preferred in critical systems. Detects a hung application, not just a dead host |

Detection time for TCP keepalive is:

$$T_{detect}=T_{idle}+N_{probes}\times T_{interval}$$

**Example**: Idle 10 s, interval 3 s, 3 probes gives about 19 s. Defaults of 7200 s, 75 s, and 9 probes give 7875 s (about 2.2 hours).

**Stateful firewalls and NAT** expire idle connection entries (timeouts from minutes to hours, depending on product and configuration). After expiry the next segment is dropped, or answered with RST, or the two ends disagree about the connection. Setting keepalive or protocol heartbeats well **below** the shortest idle timeout on the path avoids this.

### Industrial Protocol Behavior over TCP

| Protocol | Port | TCP usage pattern | Notes |
| --- | --- | --- | --- |
| Modbus TCP | 502 | Client opens a persistent connection and polls. One request outstanding is the most compatible mode | MBAP Transaction ID allows several outstanding requests, but many devices support only one. The connection limit is device specific [verify per product]. Modbus/TCP Security uses TLS on port 802 |
| EtherNet/IP explicit messaging | 44818 | Encapsulation session, then CIP requests, including Forward_Open to establish connections | Implicit I/O uses UDP port 2222, not TCP |
| OPC UA (opc.tcp) | 4840 | UA Connection Protocol: Hello and Acknowledge messages negotiate buffer sizes and maximum message size, then a SecureChannel is opened | Large messages are chunked at the application layer. Subscriptions use application keep-alive messages |
| S7 ISO-on-TCP | 102 | RFC 1006 (TPKT and COTP) carrying S7 communication | A COTP connection request and confirm follow the TCP handshake. PLCs typically limit the number of concurrent connections |
| IEC 60870-5-104 | 2404 | Persistent connection with STARTDT/STOPDT control | Protocol timers: t0 (connection establishment, default 30 s), t1 (acknowledgment timeout, 15 s), t2 (acknowledge without data, 10 s), t3 (test frame after idle, 20 s) |
| DNP3 over TCP | 20000 | Persistent connection | Data link layer keep-alive timers are configurable |
| MQTT | 1883, 8883 (TLS) | Long-lived connection from client to broker | Keep Alive interval is set in CONNECT. Broker closes the session if no packet arrives in 1.5 times the interval |
| HTTP(S), SSH, FTP | 80, 443, 22, 21 | Short or long-lived connections | Device web servers often accept very few connections |

#### Interplay of Application Timers and TCP Timers

Application timeouts must be coordinated with TCP recovery behavior:

| Condition | Consequence |
| --- | --- |
| Application timeout < first RTO | Any single segment loss produces an application timeout before TCP can retransmit |
| Application timeout between the first and second retransmission | One lost segment is recovered, but two consecutive losses (or a short outage) are not |
| Application retries on a **new** connection while the old one persists | Connection slots leak and the device eventually refuses new clients |
| Heartbeat interval > firewall idle timeout | Connection state expires despite the heartbeat |
| IEC 104 t1 < worst-case TCP recovery time | Spurious connection closure after a brief outage |

**Example**: With a 200 ms minimum RTO, successive retransmissions happen at 200 ms and 600 ms. An application timeout of 500 ms tolerates one loss but not two. A timeout of 1500 ms tolerates the 200 ms, 600 ms, and 1400 ms retransmissions.

### Redundancy and Failover Effects on TCP

- A TCP connection is bound to a 4-tuple and to state held in the two endpoints (and any stateful firewall in the path). When a redundant server, PLC, or gateway takes over an IP address, the standby has **no state** for existing connections. It answers segments for unknown connections with RST (or ignores them, depending on the stack). Clients must detect the failure and reconnect.
- Fast client detection needs `TCP_USER_TIMEOUT`, short keepalive settings, or application heartbeats. Otherwise the client may hold a dead connection for many minutes.
- Stateful firewall pairs can synchronize connection state, which makes TCP sessions survive a firewall failover. Without synchronization, established sessions are dropped, and the endpoints see resets or silence.
- Layer 2 reconvergence (ring recovery, RSTP) interrupts forwarding for a short time. TCP survives if the interruption is shorter than its retransmission budget, but the RTO backoff stretches the visible delay, as in the worked example above.
- ARP or Neighbor Discovery state after failover (gratuitous ARP, unsolicited Neighbor Advertisement) affects when the first retransmission can actually reach the new node.

### Configuration and Tuning

**Example**: Linux settings frequently reviewed on gateways and servers (defaults shown are common but vary by kernel version and distribution):

```bash
# /etc/sysctl.d/92-tcp-ot.conf
net.ipv4.tcp_syncookies = 1                  # protect against SYN floods
net.ipv4.tcp_syn_retries = 4                 # default 6 (about 127 s); 4 gives about 31 s
net.ipv4.tcp_synack_retries = 5
net.ipv4.tcp_retries2 = 8                    # default 15; shortens dead-peer detection (see TCP_USER_TIMEOUT)
net.ipv4.tcp_keepalive_time = 30             # default 7200
net.ipv4.tcp_keepalive_intvl = 5             # default 75
net.ipv4.tcp_keepalive_probes = 3            # default 9
net.ipv4.tcp_fin_timeout = 30                # default 60, orphaned FIN-WAIT-2 lifetime
net.ipv4.tcp_slow_start_after_idle = 0       # default 1; keep cwnd after idle for bursty traffic
net.ipv4.tcp_window_scaling = 1
net.ipv4.tcp_sack = 1
net.ipv4.tcp_timestamps = 1
net.ipv4.tcp_mtu_probing = 1                 # packetization-layer PMTUD when ICMP is filtered
net.ipv4.ip_local_port_range = 32768 60999
```

Apply with `sysctl --system`. Shortening retry counts or keepalive timers trades faster failure detection for lower tolerance to outages, so choose values from the process's own tolerance (for example, ring recovery times).

Per-socket options (preferred where an application can set them, because they do not affect other traffic on the host):

| Option | Effect |
| --- | --- |
| `TCP_NODELAY` | Disable Nagle's algorithm |
| `TCP_QUICKACK` (Linux) | Send ACKs immediately (not permanent, re-arm as needed) |
| `SO_KEEPALIVE`, `TCP_KEEPIDLE`, `TCP_KEEPINTVL`, `TCP_KEEPCNT` | Per-connection keepalive |
| `TCP_USER_TIMEOUT` (Linux) | Abort if sent data stays unacknowledged for this many ms |
| `SO_RCVBUF`, `SO_SNDBUF` | Buffer sizes (fixing them disables auto-tuning on Linux) |
| `SO_REUSEADDR` | Allow binding a listener while old connections linger in TIME-WAIT |
| `SO_LINGER` | Control close behavior. A zero linger timeout causes RST on close |

Windows equivalents and viewing commands (exact options vary by Windows version):

```plaintext
netsh int tcp show global                     # autotuning, ECN, timestamps, RSC, etc.
Get-NetTCPSetting | Format-List               # PowerShell: template settings (initial RTO, min RTO, congestion provider)
netsh int ipv4 show dynamicport tcp           # ephemeral port range
Get-NetTCPConnection -State Established       # active connections with owning process
```

Per-route tuning on Linux (use cautiously, because a minimum RTO that is too low causes spurious retransmissions on variable-delay links):

```bash
ip route change 192.168.10.0/24 dev eth0 rto_min 100ms   # per-route minimum RTO (kernel support and syntax vary)
```

**Embedded stack considerations.** Small stacks (for example lwIP) fix buffer sizes, window size, maximum segments, and connection counts at **compile time**, and often implement a subset of RFC features (no SACK, no Window Scale, simple fixed RTO values). Check each device's documented connection limit, behavior on overflow, window size, and whether it sends RST or silently drops excess SYNs. [Inference] The RTO of such devices is often longer and less adaptive than on general-purpose operating systems, which can make single-loss recovery slower.

### Diagnostics and Analysis

#### Connection State and Counters

```bash
# Per-connection TCP internals: RTO, RTT, MSS, cwnd, retransmissions
ss -ti state established '( dport = :502 )'

# Connection counts by state
ss -tan | awk 'NR>1 {c[$1]++} END {for (s in c) print s, c[s]}'

# Kernel TCP counters
nstat -az TcpRetransSegs TcpOutSegs TcpExtTCPTimeouts TcpExtTCPFastRetrans TcpExtListenOverflows
netstat -s -p tcp                              # Windows and BSD: retransmission and reset statistics
```

**Example** (illustrative `ss -ti` output):

```plaintext
ESTAB  0  0  192.168.10.5:51514  192.168.10.20:502
	 cubic rto:201 rtt:0.52/0.07 ato:40 mss:1460 pmtu:1500 cwnd:10 retrans:0/2 lost:0 unacked:0
```

| Field | Meaning |
| --- | --- |
| `rto` | Current retransmission timeout in ms (201 reflects the Linux 200 ms floor) |
| `rtt` | Smoothed RTT / RTT variance in ms |
| `ato` | Delayed-ACK timeout in ms |
| `mss`, `pmtu` | Effective segment size and path MTU |
| `cwnd` | Congestion window in segments |
| `retrans:cur/total` | Segments currently being retransmitted / total retransmissions on this connection |
| `unacked`, `lost` | Segments in flight unacknowledged / believed lost |

The retransmission ratio for a host or flow is:

$$\text{retransmission ratio}=\frac{\text{TcpRetransSegs}}{\text{TcpOutSegs}}\times100\%$$

On a healthy wired switched network the ratio should be very small [Inference; no universal threshold]. A persistent non-zero ratio on one flow points at that path, and a growing ratio across all flows points at a shared bottleneck or a failing component.

#### Wireshark Analysis

Wireshark's TCP analysis adds flags that summarize what the dissector concluded:

| Display filter | Shows |
| --- | --- |
| `tcp.flags.syn==1 && tcp.flags.ack==0` | Connection attempts (SYN) |
| `tcp.flags.reset==1` | Resets |
| `tcp.analysis.retransmission` | Retransmissions (RTO or fast) |
| `tcp.analysis.fast_retransmission` | Fast retransmissions |
| `tcp.analysis.spurious_retransmission` | Segment retransmitted though already received |
| `tcp.analysis.duplicate_ack` | Duplicate ACKs |
| `tcp.analysis.lost_segment` | A gap in sequence was observed (loss before the capture point) |
| `tcp.analysis.out_of_order` | Reordering |
| `tcp.analysis.zero_window` | Receiver advertised zero window |
| `tcp.analysis.window_full` | Sender filled the receiver's window |
| `tcp.analysis.window_update` | Window update |
| `tcp.analysis.keep_alive` | TCP keepalive probes |
| `tcp.analysis.ack_rtt > 0.1` | ACKs with RTT above 100 ms |
| `tcp.analysis.flags` | Any TCP analysis event |
| `tcp.stream eq 5` | One conversation |

Useful views: **Statistics > Conversations** (retransmit counts per stream), **Statistics > TCP Stream Graphs** (time-sequence, throughput, window scaling, round-trip time), and **Analyze > Expert Information**.

**Capture caveats.**

- Capture on a mirror port or TAP, not on the controller.
- Capturing on a host that uses **checksum offload** shows "incorrect checksum" on outgoing frames, and **segmentation offload** shows segments larger than the MTU. These are capture artifacts.
- A capture point near the sender shows retransmissions after a loss that occurred downstream. A capture near the receiver shows the gap (`lost_segment`). Capturing at both ends separates sender-side from receiver-side problems.
- Relative sequence numbers (Wireshark default) are easier to read. Disable them to match absolute numbers across tools.

**Example**: Heuristic retransmission counter for a capture file (Scapy, Python 3). It counts segments whose (sequence, length) pair was already seen in the same direction, which is a rough heuristic that ignores sequence wrap, keepalives, and partial overlaps:

```python
from collections import defaultdict
from scapy.all import rdpcap, IP, TCP

seen = defaultdict(set)
retx = defaultdict(int)

for p in rdpcap("capture.pcap"):
    if IP in p and TCP in p:
        t = p[TCP]
        plen = len(t.payload)
        if plen == 0 and not (int(t.flags) & 0x03):   # skip pure ACKs (SYN=0x02, FIN=0x01 still counted)
            continue
        flow = (p[IP].src, t.sport, p[IP].dst, t.dport)
        key = (t.seq, plen)
        if key in seen[flow]:
            retx[flow] += 1
        else:
            seen[flow].add(key)

for flow, n in sorted(retx.items(), key=lambda kv: -kv[1]):
    print(flow, "retransmitted segments:", n)
```

**Output**:

```plaintext
('192.168.10.20', 502, '192.168.10.5', 51514) retransmitted segments: 7
('192.168.10.5', 51514, '192.168.10.20', 502) retransmitted segments: 1
```

Here the device-to-client direction carries most of the retransmissions. This suggests loss on the path toward the client, or acknowledgments lost on the way back to the device.

### Troubleshooting

| Symptom | Likely causes | Checks |
| --- | --- | --- |
| "Connection refused" immediately | No listener on the port, service disabled, firewall reject | RST in capture, device service configuration, firewall logs |
| Connect times out | Silent drop by firewall, no route or ARP failure, device hung, connection slots exhausted | SYN retransmissions in capture, ARP/ND state, ICMP reachability, device connection table |
| Handshake completes then stalls on large responses | Path MTU Discovery black hole (ICMP "Fragmentation Needed" or "Packet Too Big" blocked) | Compare small and large transfers, test with DF-set pings, check MSS in SYN, clamp MSS |
| Every transaction takes an extra 40 ms or 200 ms | Nagle and delayed ACK interaction (write-write-read) | Capture shows second segment sent only after ACK. Combine writes, set `TCP_NODELAY` |
| Occasional transactions take 200 ms, 1 s, or more | Loss recovered by RTO | `tcp.analysis.retransmission`, check CRC errors, duplex, congestion, ring events |
| Throughput far below link rate | Small window, `window_full`, zero window, high RTT with no scaling, loss | Window columns in capture, `ss -ti`, buffer sizes, Window Scale in SYN |
| "Connection reset" after idle period | Stateful firewall or NAT idle timeout, device restart | Compare idle time with firewall timeout, set keepalive below it |
| Connection hangs for minutes after peer power loss | No dead-peer detection, retransmission budget (`tcp_retries2`) | Set `TCP_USER_TIMEOUT`, short keepalive, or application heartbeat |
| Many CLOSE-WAIT sockets on a server | Application not closing sockets | `ss -tanp state close-wait`, application fix |
| Many TIME-WAIT sockets or "cannot assign address" | Connection-per-request clients exhausting ephemeral ports | Use persistent connections, widen the port range, spread across destinations |
| Device stops accepting new clients | Device connection limit reached, leaked connections | Count ESTAB and CLOSE-WAIT per client, check client reconnect logic |
| Packets in one direction only, SYN-ACK never seen | Asymmetric routing through stateful firewall, return route missing | Capture on both sides of the firewall, check routing |
| Retransmissions only on one switch port | Physical layer errors, duplex mismatch, EMI | Interface counters (CRC/FCS errors, collisions), cable, SFP |
| Out-of-order segments after ring failover | Path change during recovery | Correlate with ring topology change logs |

```mermaid
flowchart TD
    A["TCP symptom reported"] --> B{"SYN sent, SYN-ACK seen?"}
    B -- "RST returned" --> B1["Port closed, service off, or reject rule: check listener and firewall"]
    B -- "No answer" --> B2["Silent drop: routing, ARP, firewall DROP, device down, connection slots full"]
    B -- "SYN-ACK seen" --> C{"Handshake completes and data flows?"}
    C -- "No" --> C1["Check asymmetric routing, stateful firewall, accept queue, lost final ACK"]
    C -- "Yes" --> D{"Fixed pause of 40 to 200 ms per transaction?"}
    D -- "Yes" --> D1["Nagle plus delayed ACK: one write per message, TCP_NODELAY"]
    D -- "No" --> E{"Retransmissions or duplicate ACKs?"}
    E -- "Yes" --> E1["Check physical errors, duplex, congestion, ring events, MTU, firewall drops"]
    E -- "No" --> F{"Zero window or window full?"}
    F -- "Yes" --> F1["Slow receiver or small buffer: application reads, buffer size, window scaling"]
    F -- "No" --> G{"Resets or stalls after idle?"}
    G -- "Yes" --> G1["Idle timeout in firewall or NAT: keepalive below timeout, application heartbeat"]
    G -- "No" --> H["Move to application protocol analysis"]
```

### Security Considerations

| Threat | Mechanism | Mitigation |
| --- | --- | --- |
| **SYN flood** | Exhausts the half-open queue or the device's connection slots | SYN cookies on general-purpose hosts, rate limiting and connection limits at zone boundaries, segmentation. Embedded stacks usually have no built-in protection |
| **Connection exhaustion** | Many idle or half-open connections consume a PLC's few connection slots | Allowlist clients, limit connections per source at the firewall, idle timeouts |
| **Blind RST or data injection** | Attacker guesses 4-tuple and an acceptable sequence number | Randomized ISN (RFC 6528), RFC 5961 challenge-ACK behavior, TCP-AO (RFC 5925) or TLS/IPsec for protection |
| **Session hijacking / man-in-the-middle** | Unauthenticated protocols (classic Modbus TCP, S7 without protection) let an on-path attacker alter traffic after ARP/ND spoofing | Segmentation, switch-level protections, authenticated and encrypted protocols (Modbus/TCP Security, OPC UA security modes, TLS) |
| **Port scanning and fragile stacks** | Scans and malformed segments can crash or hang older embedded devices | Test in a lab, scan only in agreed windows at low rates, passive monitoring on live networks |
| **Low-and-slow resource attacks** | Hold connections open with minimal traffic | Idle timeouts, per-source limits |

TCP itself provides no confidentiality or authentication of the payload. Where protection is required, add it above TCP (TLS, protocol-level security) or beneath it (IPsec, MACsec), and allow for the added handshake round trips and per-packet overhead.

### Design Best Practices

1. **Use persistent connections** for polling and control traffic. Avoid connect-per-request clients, which waste a round trip, create TIME-WAIT buildup, and stress device connection tables.
2. **Send each application message with one write** and set `TCP_NODELAY` on latency-sensitive small-message protocols.
3. **Implement framing correctly** (read the header, then the exact length, loop on partial reads), and validate transaction identifiers.
4. **Document the connection limit** of every PLC, gateway, and drive, and budget connections across HMIs, SCADA servers, historians, engineering stations, and diagnostics tools.
5. **Close connections cleanly and promptly.** Handle `recv()` returning zero (peer closed) and avoid leaking sockets on timeout paths.
6. **Coordinate timers.** Choose application timeouts that tolerate at least one or two RTO-driven retransmissions. Align heartbeat and keepalive intervals with the shortest firewall or NAT idle timeout. Size IEC 104 style timers against measured recovery times for ring and failover events.
7. **Detect dead peers quickly** using protocol heartbeats, short keepalive, or `TCP_USER_TIMEOUT`. Do not rely on default two-hour keepalives.
8. **Allow ICMP errors required for Path MTU Discovery** through firewalls, and clamp TCP MSS on tunnels.
9. **Keep paths clean at layer 1 and 2.** Retransmissions in OT networks often come from cabling, duplex, SFP, or EMI faults, not from TCP configuration.
10. **Plan for failover.** Assume existing TCP connections do not survive a node or firewall failover unless state is synchronized, and make clients reconnect and resynchronize automatically.
11. **Baseline normal behavior** at commissioning (RTT, retransmission ratio, window values, connection counts) so deviations are recognizable.
12. **Keep cyclic, deterministic traffic off TCP.** Use it for configuration, events, bulk data, and supervisory exchanges where reliability matters more than bounded latency.
13. **Use passive capture** (SPAN or TAP) for TCP analysis on live control networks, and reserve active scanning for maintenance windows.

**Conclusion**

TCP gives industrial applications reliable, ordered delivery through a small set of well-defined mechanisms: a three-way handshake that synchronizes sequence numbers and negotiates options, sliding-window flow control combined with congestion control, and retransmission driven by RTO timers, duplicate ACKs, SACK, and tail-loss probes. The same mechanisms define its limits. A new connection costs a round trip, small embedded receive windows and buffers cap throughput on long paths, Nagle and delayed ACK can add fixed per-transaction stalls, and a single lost segment in a one-request-at-a-time exchange costs at least one RTO, with exponential backoff stretching short outages. Reliable designs match application timeouts to TCP's recovery behavior, keep connections persistent and bounded, detect dead peers actively, respect device connection limits, and use TCP where reliability matters more than bounded latency.

**Related Topics**

- UDP and connectionless transport for cyclic and multicast industrial traffic
- TLS and Datagram TLS for securing industrial protocols
- Path MTU Discovery, fragmentation, and MSS clamping on tunnels
- Quality of Service, DSCP, and queue design for mixed OT and IT traffic
- Stateful firewalls, NAT, and connection tracking in IEC 62443 conduits
- Network redundancy (RSTP, MRP, DLR, PRP/HSR) and recovery-time measurement
- Modbus TCP, EtherNet/IP, OPC UA, S7, and IEC 60870-5-104 session behavior
- TCP congestion control algorithms (Reno, CUBIC, BBR) for WAN and cellular links
- Wireshark TCP stream analysis and time-sequence graphs
- Embedded TCP/IP stacks (lwIP and vendor stacks): configuration limits and compile-time options