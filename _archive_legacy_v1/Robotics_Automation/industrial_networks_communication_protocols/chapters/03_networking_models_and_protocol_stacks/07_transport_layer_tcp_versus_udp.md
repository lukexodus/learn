## Transport Layer


### Overview

The **transport layer** (Layer 4 of the OSI model; the transport layer of the TCP/IP model) provides **process-to-process** (end-to-end) communication between applications running on different hosts. The network layer (IP) delivers packets between hosts on a best-effort basis; the transport layer adds **port-based multiplexing** and, depending on the protocol, reliability, ordering, flow control, and congestion control.

The two dominant Internet transport protocols are:

- **TCP (Transmission Control Protocol)**, defined in RFC 9293 (which consolidates RFC 793 and later updates): connection-oriented, reliable, ordered byte stream.
- **UDP (User Datagram Protocol)**, defined in RFC 768: connectionless, unreliable, message-oriented datagram service.

In **Industrial Networks & Communication Protocols**, the choice between TCP and UDP shapes the behavior of many protocols:

| Industrial Protocol | Typical Transport | Reason |
| --- | --- | --- |
| Modbus TCP | TCP (port 502) | Request/response with reliable delivery |
| EtherNet/IP explicit messaging | TCP (port 44818) | Configuration, acyclic services |
| EtherNet/IP implicit (I/O) messaging | UDP (port 2222), often multicast | Cyclic, low-latency, loss-tolerant data |
| OPC UA (UA TCP binary) | TCP (commonly port 4840) | Sessions, secure channels, reliable services |
| PROFINET RT / IRT | Layer 2 (no IP/UDP for cyclic data) | Determinism, low overhead |
| PROFINET DCP / RPC (acyclic) | Layer 2 / UDP | Discovery and acyclic services |
| MQTT | TCP (ports 1883, 8883 with TLS) | Reliable pub/sub |
| CoAP | UDP (ports 5683, 5684 with DTLS) | Constrained devices |
| SNMP | UDP (ports 161, 162) | Lightweight monitoring |
| NTP | UDP (port 123) | Time synchronization |
| DNP3 / IEC 60870-5-104 | TCP (ports 20000, 2404) | Reliable telecontrol |
| BACnet/IP | UDP (port 47808) | Building automation |

**Key Points**

- Transport protocols identify endpoints with a **port number** (16 bits, 0–65535) combined with an IP address, forming a **socket**.
- A connection or flow is identified by the **5-tuple**: protocol, source IP, source port, destination IP, destination port.
- TCP trades latency and overhead for reliability; UDP trades reliability for simplicity and low latency.
- Industrial real-time (cyclic) traffic usually prefers UDP or Layer 2 transport; configuration and diagnostic traffic usually prefers TCP.

### Position in the Protocol Stack

```mermaid
flowchart TB
    APP[Application Layer: Modbus TCP, OPC UA, MQTT, CoAP, EtherNet/IP]
    TRN[Transport Layer: TCP or UDP - ports, segmentation, reliability]
    NET[Network Layer: IP - addressing, routing]
    DLL[Data Link Layer: Ethernet MAC, VLAN]
    PHY[Physical Layer: 100BASE-TX, 1000BASE-T, fiber]
    APP --> TRN --> NET --> DLL --> PHY
```

**Encapsulation:** application data becomes a TCP *segment* or a UDP *datagram*, which is carried in an IP *packet*, which is carried in an Ethernet *frame*.

### Ports and Multiplexing

- **Well-known ports**: 0–1023 (assigned by IANA, for example 80, 443, 502).
- **Registered ports**: 1024–49151 (for example 44818 for EtherNet/IP, 4840 for OPC UA).
- **Dynamic/ephemeral ports**: 49152–65535 by IANA convention (operating systems may use other ranges, such as 32768–60999 on Linux by default).

**Multiplexing** lets many applications share one IP address: the sender attaches source and destination ports, and the receiver's transport layer **demultiplexes** each incoming segment or datagram to the correct socket.

- **UDP** demultiplexes on the destination IP and destination port only (an unconnected socket receives datagrams from any source).
- **TCP** demultiplexes on the full 4-tuple (plus protocol), so one listening port can serve many simultaneous connections.

### UDP (User Datagram Protocol)

#### Characteristics

- **Connectionless**: no handshake, no state kept per peer by the protocol itself.
- **Unreliable**: no acknowledgment, no retransmission, no ordering guarantee, and duplicates are possible.
- **Message-oriented**: each `send` produces one datagram; message boundaries are preserved.
- **Low overhead**: an 8-byte header.
- **No flow or congestion control**: the application must limit its own sending rate.
- Supports **broadcast and multicast**, which is valuable for producer/consumer industrial models.

#### UDP Header (8 bytes)

| Field | Size | Description |
| --- | --- | --- |
| Source Port | 16 bits | Sender port (optional, may be 0 if no reply expected) |
| Destination Port | 16 bits | Receiver port |
| Length | 16 bits | Header plus data, in bytes (minimum 8) |
| Checksum | 16 bits | Covers pseudo-header, UDP header, and data (mandatory in IPv6; optional in IPv4, where 0 means "not computed") |

The checksum is the 16-bit one's complement of the one's complement sum over the pseudo-header (source IP, destination IP, zero, protocol number, UDP length), the UDP header, and the data.

#### UDP Sender Example (Python)

```python
import socket

sock = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
sock.sendto(b"\x01\x02\x03\x04", ("192.168.10.20", 2222))  # one datagram, no connection
sock.settimeout(0.5)
try:
    data, addr = sock.recvfrom(1500)        # may never arrive; application handles loss
except socket.timeout:
    print("No reply - application-level retry or fault handling required")
```

### TCP (Transmission Control Protocol)

#### Characteristics

- **Connection-oriented**: a three-way handshake establishes state before data flows; a teardown closes it.
- **Reliable**: sequence numbers, acknowledgments, and retransmission recover from loss.
- **Ordered**: data is delivered to the application in the order sent.
- **Byte-stream**: TCP does not preserve message boundaries. Two `send` calls may arrive as one `recv`, or one `send` may arrive in several `recv` calls, so applications must frame messages (for example, the Modbus TCP MBAP header carries a length field).
- **Flow control**: the receiver advertises a window to prevent buffer overrun.
- **Congestion control**: the sender adapts its rate to network conditions.
- **Full-duplex**: both directions are independent.
- **Unicast only**: no native multicast or broadcast.

#### TCP Header

The minimum header is 20 bytes, with up to 40 bytes of options.

| Field | Size | Description |
| --- | --- | --- |
| Source Port | 16 bits | Sender port |
| Destination Port | 16 bits | Receiver port |
| Sequence Number | 32 bits | Sequence number of the first data byte (or the ISN in a SYN) |
| Acknowledgment Number | 32 bits | Next sequence number expected (valid if ACK set) |
| Data Offset | 4 bits | Header length in 32-bit words |
| Reserved | 4 bits | Reserved bits |
| Flags | 8 bits | CWR, ECE, URG, ACK, PSH, RST, SYN, FIN |
| Window | 16 bits | Receive window size (scaled by the window-scale option) |
| Checksum | 16 bits | Covers pseudo-header, header, and data |
| Urgent Pointer | 16 bits | Offset of urgent data (rarely used) |
| Options | variable | MSS, window scale, SACK-permitted, SACK, timestamps |

**Common options**

| Option | Purpose |
| --- | --- |
| MSS (Maximum Segment Size) | Largest payload the sender of the option will accept per segment |
| Window Scale (RFC 7323) | Extends the window beyond 65535 bytes |
| SACK (RFC 2018) | Selective acknowledgment of non-contiguous blocks |
| Timestamps (RFC 7323) | RTT measurement and protection against wrapped sequence numbers |

#### Connection Establishment (Three-Way Handshake)

```mermaid
sequenceDiagram
    participant C as Client
    participant S as Server
    C->>S: SYN, seq = x
    S->>C: SYN+ACK, seq = y, ack = x+1
    C->>S: ACK, seq = x+1, ack = y+1
    Note over C,S: Connection ESTABLISHED, data may flow
```

- The initial sequence numbers (ISNs) are chosen unpredictably to reduce spoofing risk and stale-segment confusion.
- The SYN and FIN flags each consume one sequence number.

#### Connection Termination

```mermaid
sequenceDiagram
    participant A as Endpoint A
    participant B as Endpoint B
    A->>B: FIN, seq = u
    B->>A: ACK, ack = u+1
    B->>A: FIN, seq = v
    A->>B: ACK, ack = v+1
    Note over A: TIME_WAIT (2 x MSL) before closing
```

- The four-step close allows each direction to be closed independently (half-close).
- **TIME_WAIT** holds the connection state for a period (commonly 60 s on Linux) so late segments cannot corrupt a new connection using the same 4-tuple.
- A **RST** segment aborts a connection immediately (for example, connecting to a closed port, or a peer crash).

#### TCP State Machine (Simplified)

```mermaid
stateDiagram-v2
    [*] --> CLOSED
    CLOSED --> LISTEN: passive open
    CLOSED --> SYN_SENT: active open, send SYN
    LISTEN --> SYN_RCVD: receive SYN, send SYN+ACK
    SYN_SENT --> ESTABLISHED: receive SYN+ACK, send ACK
    SYN_RCVD --> ESTABLISHED: receive ACK
    ESTABLISHED --> FIN_WAIT_1: close, send FIN
    ESTABLISHED --> CLOSE_WAIT: receive FIN, send ACK
    FIN_WAIT_1 --> FIN_WAIT_2: receive ACK
    FIN_WAIT_2 --> TIME_WAIT: receive FIN, send ACK
    CLOSE_WAIT --> LAST_ACK: close, send FIN
    LAST_ACK --> CLOSED: receive ACK
    TIME_WAIT --> CLOSED: timeout 2 x MSL
```

#### Reliability: Sequence Numbers, ACKs, and Retransmission

- Each byte in the stream has a sequence number. An ACK carries the **cumulative** acknowledgment: the next byte expected.
- The sender starts a **retransmission timer (RTO)** for unacknowledged data. When it expires, the segment is retransmitted and the RTO is doubled (exponential backoff).
- **Fast retransmit**: three duplicate ACKs trigger retransmission without waiting for the RTO.
- **SACK** lets the receiver report received out-of-order blocks so that only missing segments are resent.

The RTO estimate follows the standard algorithm (RFC 6298), using a smoothed RTT and RTT variation:

$$SRTT \leftarrow (1-\alpha)\,SRTT + \alpha\,R, \quad \alpha = \tfrac{1}{8}$$



$$RTTVAR \leftarrow (1-\beta)\,RTTVAR + \beta\,|SRTT - R|, \quad \beta = \tfrac{1}{4}$$



$$RTO = SRTT + \max(G,\ 4 \cdot RTTVAR)$$

where $R$ is the newly measured RTT and $G$ is the clock granularity. RFC 6298 recommends a minimum RTO of 1 second, although many implementations use smaller values (Linux uses 200 ms). [Inference: the minimum RTO in a given stack varies by implementation and configuration.]

**Example:** In a factory network with $SRTT = 1$ ms and $RTTVAR = 0.2$ ms, the computed RTO is about $1 + 0.8 = 1.8$ ms, but a stack enforcing a 200 ms floor waits 200 ms before retransmitting. A single lost segment can therefore stall a control exchange for at least 200 ms, which is unacceptable for millisecond-scale cyclic control. This is a principal reason cyclic I/O avoids TCP.

#### Flow Control (Sliding Window)

The receiver advertises a window $W_{rcv}$ (free buffer space). The sender may have at most $W_{rcv}$ unacknowledged bytes outstanding.

$$\text{Throughput}_{max} \le \frac{W}{RTT}$$

**Example:** With a 64 KiB window and a 10 ms RTT, throughput is limited to $\dfrac{65536 \times 8}{0.010} \approx 52.4$ Mbit/s. On a 1 Gbit/s link with a 10 ms RTT, window scaling is needed to fill the link (bandwidth-delay product $= 10^9 \times 0.010 / 8 = 1.25$ MB).

**Zero-window** conditions cause the sender to stop and periodically send window probes.

#### Congestion Control

TCP infers congestion from loss (or ECN marks and, in some algorithms, delay) and adapts the **congestion window** $cwnd$. The effective sending window is:

$$W_{eff} = \min(cwnd,\ W_{rcv})$$

Classic phases (RFC 5681):

| Phase | Behavior |
| --- | --- |
| **Slow start** | $cwnd$ starts small (initial window commonly 10 MSS per RFC 6928) and roughly doubles each RTT until it reaches $ssthresh$ |
| **Congestion avoidance** | $cwnd$ grows by about 1 MSS per RTT (additive increase) |
| **Fast retransmit / fast recovery** | On 3 duplicate ACKs, $ssthresh \leftarrow cwnd/2$, and $cwnd$ is reduced (multiplicative decrease) |
| **Timeout** | $cwnd$ resets to 1 MSS (or the loss window) and slow start restarts |

Common algorithms include **Reno**, **CUBIC** (default on Linux), and **BBR** (model-based). Behavior varies by operating system and version.

The steady-state throughput of a Reno-style flow is approximated by the Mathis formula:

$$\text{Throughput} \approx \frac{MSS}{RTT} \cdot \frac{C}{\sqrt{p}}, \quad C \approx 1.22$$

where $p$ is the packet loss probability. [Inference: this is an approximation valid for random loss and long-lived flows.]

**Example:** With $MSS = 1460$ B, $RTT = 5$ ms, and $p = 10^{-4}$: throughput $\approx \dfrac{1460 \times 8}{0.005} \times \dfrac{1.22}{0.01} \approx 2.336\times10^{6} \times 122 \approx 285$ Mbit/s.

#### TCP Segment Sizing

The MSS is derived from the path MTU minus headers:

$$MSS = MTU - 20\ (\text{IP}) - 20\ (\text{TCP}) = 1500 - 40 = 1460\ \text{bytes (IPv4, Ethernet)}$$

For IPv6, the IP header is 40 bytes, giving an MSS of 1440 bytes. **Path MTU Discovery** uses the Don't Fragment bit (IPv4) and ICMP feedback to avoid fragmentation.

#### TCP Server and Client Example (Python)

```python
import socket, struct

# Server
srv = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
srv.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEADDR, 1)
srv.bind(("0.0.0.0", 5020))
srv.listen(5)
conn, addr = srv.accept()

def recv_exact(sock, n):
    """TCP is a byte stream: loop until exactly n bytes are read."""
    buf = b""
    while len(buf) < n:
        chunk = sock.recv(n - len(buf))
        if not chunk:
            raise ConnectionError("peer closed")
        buf += chunk
    return buf

# Length-prefixed framing (similar in spirit to the Modbus TCP MBAP length field)
hdr = recv_exact(conn, 2)
(length,) = struct.unpack(">H", hdr)
payload = recv_exact(conn, length)
```

### Detailed Comparison: TCP versus UDP

| Attribute | TCP | UDP |
| --- | --- | --- |
| Connection | Connection-oriented (handshake) | Connectionless |
| Reliability | Guaranteed delivery via ACK and retransmission | Best effort, no guarantee |
| Ordering | In-order byte stream | No ordering guarantee |
| Duplicate protection | Yes | No |
| Message boundaries | Not preserved (byte stream) | Preserved (datagrams) |
| Header size | 20–60 bytes | 8 bytes |
| Flow control | Yes (sliding window) | No |
| Congestion control | Yes | No (application responsibility) |
| Multicast / broadcast | No | Yes |
| Latency behavior | Added by handshake, retransmission, head-of-line blocking | Minimal and predictable |
| State per peer | Kept in the OS (connection table) | None (protocol level) |
| Typical scalability | Limited by connection count and memory | Scales to many peers with little state |
| Typical use | Configuration, file transfer, SCADA polling, web, MQTT, OPC UA | Cyclic I/O, discovery, time sync, streaming, DNS, SNMP, CoAP |

**Head-of-line blocking:** in TCP, one lost segment delays delivery of all later data (even if that data has already arrived) until the loss is recovered. For cyclic control data where only the newest value matters, this delay is harmful, whereas UDP simply delivers the newer datagram.

### Overhead and Efficiency

The wire overhead for an $L$-byte application payload (Ethernet II, IPv4, no options, no VLAN tag):

| Item | TCP | UDP |
| --- | --- | --- |
| Ethernet header + FCS | 18 bytes | 18 bytes |
| IPv4 header | 20 bytes | 20 bytes |
| Transport header | 20 bytes | 8 bytes |
| Preamble + SFD + IFG | 20 bytes | 20 bytes |
| Total overhead | 78 bytes | 66 bytes |

Wire efficiency:

$$\eta = \frac{L}{L + \text{overhead}}$$

Ethernet requires a minimum frame of 64 bytes (including FCS), so small payloads are padded.

**Example:** A 16-byte I/O payload sent over UDP produces 14 (Ethernet header) + 20 (IP) + 8 (UDP) + 16 (payload) = 58 bytes before FCS; padding to 60 bytes plus 4 bytes FCS gives a 64-byte frame, occupying $64 + 20 = 84$ bytes on the wire, which takes $\dfrac{84 \times 8}{10^8} = 6.72\ \mu s$ at 100 Mbit/s. Over TCP, the same payload gives 14 + 20 + 20 + 16 = 70 bytes plus 4 bytes FCS = 74 bytes, occupying $94$ bytes on the wire ($7.52\ \mu s$). TCP additionally generates ACK segments (minimum 64-byte frames) in the reverse direction, roughly doubling the frame count for request/response patterns unless piggybacked.

### Timing Considerations in Industrial Networks

- **Nagle's algorithm** (coalescing small writes until outstanding data is acknowledged) interacts with **delayed ACKs** (the receiver waits up to about 40–200 ms, depending on OS, to piggyback an ACK) and can add tens of milliseconds of latency to small request/response exchanges. Industrial TCP clients commonly disable Nagle with the `TCP_NODELAY` socket option.
- **Retransmission timeout** floors (commonly 200 ms) exceed typical control cycle times.
- **Connection setup** costs at least one round trip before the first data byte; keep-alive connections avoid repeating it.
- **UDP jitter** originates in network queuing and the OS scheduler, not in the protocol. Real-time control typically bypasses the general socket stack (dedicated NIC drivers, real-time kernels, or hardware timestamping).
- **Fragmentation:** a UDP datagram larger than the path MTU is fragmented at the IP layer, and losing any fragment loses the whole datagram. Keep industrial UDP payloads below the MTU (1472 bytes for IPv4 over Ethernet).

```python
import socket
s = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
s.setsockopt(socket.IPPROTO_TCP, socket.TCP_NODELAY, 1)   # disable Nagle for low latency
s.setsockopt(socket.SOL_SOCKET, socket.SO_KEEPALIVE, 1)    # detect dead peers
```

### Multicast and Producer/Consumer Models

UDP over IP multicast supports **one-to-many** distribution: a producer sends one datagram to a multicast group address (IPv4 224.0.0.0/4), and interested consumers join the group using **IGMP** (IPv4) or **MLD** (IPv6). EtherNet/IP implicit I/O uses this model.

**Design implications**

- Managed switches should use **IGMP snooping** (with a querier) to prevent multicast flooding to all ports.
- Multicast TTL should be kept low to keep traffic within the machine network.
- Multicast has no reliability, so the application must detect missed updates (for example, using sequence counters and connection timeouts).

TCP cannot provide multicast; one-to-many distribution over TCP needs a separate connection per consumer or a broker (such as an MQTT broker).

### Application-Level Reliability over UDP

Because UDP provides no recovery, industrial protocols using UDP embed their own mechanisms:

| Mechanism | Purpose |
| --- | --- |
| **Sequence counter** | Detect loss, duplication, and reordering |
| **Connection timeout / watchdog** | Trigger a fault reaction when updates stop arriving |
| **Checksum/CRC at the application level** | Additional data integrity (for safety protocols, a black-channel CRC) |
| **Cyclic retransmission** | The next cyclic update supersedes a lost one; no explicit retransmit needed |
| **Acknowledged acyclic services** | Request/response with application-defined retry and timeout |

Standardized reliable-UDP-style layers include QUIC (RFC 9000) for general use, and industrial designs such as CIP's connected messaging.

### Other Transport Protocols

| Protocol | Description | Relevance |
| --- | --- | --- |
| **SCTP** (RFC 9260) | Message-oriented, reliable, multi-streaming, multi-homing | Telecom signaling; occasionally used for redundant paths |
| **DCCP** (RFC 4340) | Unreliable with congestion control | Rare in practice |
| **QUIC** (RFC 9000) | Encrypted, multiplexed streams over UDP | Web; not common in industrial protocols yet |
| **MPTCP** (RFC 8684) | TCP across multiple paths | Redundant links, mobile |

### Security Considerations

| Concern | TCP | UDP |
| --- | --- | --- |
| SYN flood | Exhausts half-open connection state; mitigated by SYN cookies and rate limits | Not applicable |
| Amplification/reflection | Limited | Significant for connectionless request/response (for example, DNS, NTP, SSDP) because source IP addresses can be spoofed |
| Spoofing | Harder due to sequence-number handshake | Easy without additional authentication |
| Transport security | **TLS** (RFC 8446) over TCP | **DTLS** (RFC 9147) over UDP |
| Firewall handling | Stateful, tracks connection state | Stateful firewalls track pseudo-flows with timeouts |

Industrial recommendations include restricting exposed ports, segmenting networks (IEC 62443 zones and conduits), using TLS/DTLS or protocol-native security (for example, OPC UA security policies, CIP Security), and rate-limiting UDP services on untrusted segments.

### Diagnostics and Troubleshooting

| Symptom | Likely Cause | Diagnostic Approach |
| --- | --- | --- |
| Connection refused | No listener on the port; firewall RST | Check the service, port, and firewall rules |
| Connection timeout | Packets dropped, wrong IP, or routing issue | Capture SYN packets; check ARP, routing, and ACLs |
| High latency on small messages | Nagle plus delayed ACK interaction | Enable `TCP_NODELAY` |
| Periodic stalls of about 200 ms | TCP retransmission after a loss | Look for retransmissions in a capture; check cable, duplex, and switch drops |
| Throughput lower than link speed | Small window, high RTT, or loss | Check window scaling, RTT, and retransmission counts |
| UDP data missing | Packet loss, receiver buffer overflow, multicast not forwarded | Check socket buffer statistics, IGMP snooping, and sequence gaps |
| Duplicate or out-of-order UDP data | Redundant paths or network reordering | Use application sequence counters |
| Many connections in TIME_WAIT | Frequent short-lived connections | Use persistent connections and connection pooling |
| Half-open connections | Peer crashed without FIN or RST | Enable TCP keep-alive or application heartbeats |

**Diagnostic commands**

```bash
# Listening sockets and connections (Linux)
ss -tulpn                    # TCP/UDP listeners with owning processes
ss -ti dst 192.168.10.20     # per-connection TCP internals (RTT, cwnd, retransmits)
netstat -s                   # protocol statistics (retransmits, UDP receive errors)

# Packet capture
tcpdump -i eth0 -nn 'tcp port 502'
tcpdump -i eth0 -nn 'udp port 2222'

# Test reachability and throughput
nc -vz 192.168.10.20 502     # TCP connect test
iperf3 -c 192.168.10.20 -u -b 10M   # UDP throughput/loss/jitter test
```

**Wireshark filters**

```text
tcp.analysis.retransmission        # retransmitted segments
tcp.analysis.zero_window           # receiver buffer full
tcp.analysis.duplicate_ack         # possible loss indication
udp.length > 1472                  # datagrams likely to be fragmented
tcp.flags.syn == 1 && tcp.flags.ack == 0   # connection attempts
```

### Selection Guidelines

```mermaid
flowchart TD
    A[New industrial data flow] --> B{Hard real-time cyclic data?}
    B -- Yes --> C{IP routing required?}
    C -- No --> D[Layer 2 real-time protocol e.g. PROFINET RT, EtherCAT]
    C -- Yes --> E[UDP, often multicast, with app-level watchdog]
    B -- No --> F{Loss unacceptable and ordering required?}
    F -- Yes --> G[TCP, optionally with TLS]
    F -- No --> H{One-to-many or constrained device?}
    H -- Yes --> I[UDP with multicast or CoAP]
    H -- No --> G
```

**Key Points**

- Use **TCP** for configuration, program download, file transfer, historians, SCADA polling, and any exchange where every byte must arrive in order.
- Use **UDP** for cyclic I/O, discovery, time synchronization, telemetry where the latest value supersedes older ones, and multicast producer/consumer data.
- Set `TCP_NODELAY` on latency-sensitive TCP sockets and implement application-level framing, because TCP does not preserve message boundaries.
- Keep UDP payloads below the path MTU to avoid IP fragmentation.
- Add sequence counters and watchdog timers to UDP-based protocols to detect loss and stale data.
- Use QoS (DSCP and IEEE 802.1p) to protect real-time UDP traffic from bulk TCP flows on shared networks.
- Use IGMP snooping and a querier when multicast is deployed on managed switches.
- Protect exposed TCP and UDP services with segmentation, firewall rules, and TLS/DTLS where supported.
- Kernel defaults (RTO minimum, delayed ACK timing, congestion algorithm, buffer sizes, ephemeral port range) differ among operating systems and versions; verify values on the target platform.

**Conclusion**

TCP and UDP represent opposite ends of the transport-layer design space. TCP supplies reliable, ordered, congestion-controlled byte streams at the cost of handshake latency, retransmission delays, and head-of-line blocking; UDP supplies a thin, message-oriented, multicast-capable datagram service in which the application decides how to handle loss. Industrial systems use both: TCP for acyclic, configuration, and supervisory exchanges, and UDP (or Layer 2 transport) for deterministic cyclic data.

**Related Topics**

- TCP congestion control algorithms (Reno, CUBIC, BBR) and their behavior on industrial networks
- Socket programming and real-time socket tuning (SO_PRIORITY, SO_TIMESTAMPING, buffer sizing)
- IP multicast, IGMP snooping, and querier configuration
- QoS with DSCP and IEEE 802.1p/802.1Q for mixed traffic
- TLS and DTLS for industrial protocols (OPC UA, MQTT, CoAP)
- NAT, firewalls, and port forwarding for industrial remote access
- Modbus TCP, EtherNet/IP, and OPC UA transport mapping in detail
- Time-Sensitive Networking (TSN) and the relationship to IP transport
- Network performance measurement with iperf3 and Wireshark
- IPv6 transport-layer differences (checksums, MTU, extension headers)