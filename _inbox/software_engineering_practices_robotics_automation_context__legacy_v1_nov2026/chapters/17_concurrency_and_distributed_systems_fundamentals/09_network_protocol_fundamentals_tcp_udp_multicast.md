## Network Protocol Fundamentals


Every robotic and automation system depends on networks. A mobile robot streams lidar and camera data between onboard computers, a manipulator cell exchanges setpoints with a real-time controller over industrial Ethernet, a fleet manager dispatches tasks to dozens of robots over Wi-Fi, and ROS 2 (through DDS) discovers peers and distributes topics using UDP multicast. The transport protocols beneath these systems, **TCP** (Transmission Control Protocol), **UDP** (User Datagram Protocol), and **IP multicast**, determine latency, reliability, ordering, and scalability. Choosing among them, and configuring them correctly, is a core engineering decision.

This reference covers the layered network model, IP addressing and ports, sockets, UDP datagram semantics, TCP connection management, reliability, flow control, and congestion control, multicast group management and its pitfalls on Wi-Fi, message framing, socket options and tuning, protocol selection for robotics, security, diagnostics, and testing with fault injection.

**Key Points**

- **UDP** is a thin, connectionless datagram service: no connection setup, no delivery guarantee, no ordering, no retransmission, and message boundaries preserved. It offers low overhead and no head-of-line blocking.
- **TCP** is a connection-oriented, reliable, ordered **byte stream**. It has no message boundaries, so applications must frame messages. Its reliability comes at the cost of retransmission delay, head-of-line blocking, and congestion-control-induced throttling.
- **Multicast** delivers one datagram to many receivers that have joined a group. It is built on UDP, depends on network infrastructure support (IGMP/MLD, switch snooping, routing), and behaves poorly on many Wi-Fi networks.
- Reliability at the transport layer does not equal timeliness. For streaming sensor data, a late sample is often worse than a lost one, so the right protocol depends on the freshness and loss-tolerance of the data.
- A successful `send()` call means the data was accepted into a local buffer, not that the peer received it. Only application-level acknowledgements confirm processing.
- Protocol behavior, default values, and tuning parameters vary by operating system, kernel version, network hardware, and configuration. Verify against your target platform.

---

### Foundations

#### Layered Model

| Layer (TCP/IP) | Role | Examples |
| --- | --- | --- |
| Application | Application-defined messages | HTTP, MQTT, gRPC, DDS/RTPS, ROS 2, Modbus/TCP, OPC UA |
| Transport | Process-to-process delivery, ports, reliability options | TCP, UDP, SCTP, QUIC (over UDP) |
| Internet | Host-to-host addressing and routing | IPv4, IPv6, ICMP, IGMP/MLD |
| Link | Delivery on a local network segment | Ethernet, Wi-Fi (802.11), CAN, EtherCAT frames |

Each layer wraps the data from the layer above with its own header (encapsulation).

```mermaid
flowchart TD
    A[Application data: e.g. 200-byte sensor message] --> B[Transport header added: UDP 8 bytes or TCP 20+ bytes]
    B --> C[IP header added: 20 bytes IPv4 or 40 bytes IPv6]
    C --> D[Link header and trailer added: Ethernet 14 + 4 bytes]
    D --> E[Bits on the wire]
```

#### Addressing, Ports, and Sockets

- An **IP address** identifies a network interface. A **port** (16-bit, 0 to 65535) identifies an endpoint within a host.
- A TCP connection is identified by the 4-tuple (source IP, source port, destination IP, destination port), often with the protocol as a fifth element.
- Well-known ports are 0 to 1023, registered ports are 1024 to 49151, and dynamic (ephemeral) ports are commonly 49152 to 65535, although Linux defaults to a different ephemeral range (configurable via `net.ipv4.ip_local_port_range`).
- A **socket** is the operating system's API object for network communication.

#### Packet Size and MTU

The **maximum transmission unit (MTU)** is the largest IP packet a link can carry, typically 1500 bytes on Ethernet. Maximum payloads are therefore:

$$\text{UDP payload}_{\max} = \text{MTU} - \text{IP header} - \text{UDP header} = 1500 - 20 - 8 = 1472 \text{ bytes (IPv4)}$$



$$\text{TCP MSS} = \text{MTU} - \text{IP header} - \text{TCP header} = 1500 - 20 - 20 = 1460 \text{ bytes (IPv4, no options)}$$

A UDP datagram larger than the path MTU is **fragmented** at the IP layer. If any fragment is lost, the entire datagram is lost, so loss probability rises with size. With per-fragment loss probability $p$ and $k$ fragments, the datagram survives with probability:

$$P_{\text{delivered}} = (1 - p)^k$$

With $p = 0.01$ and $k = 10$ (a roughly 14 KB datagram), survival is $0.99^{10} \approx 0.904$, so about 9.6 percent of datagrams are lost even though only 1 percent of fragments are. Large messages over UDP should be split by the application into MTU-sized pieces with their own sequence numbers, or sent over a reliable transport. Jumbo frames (MTU 9000) are used on some dedicated networks, and every device on the path must support them.

#### Byte Order

Network protocols use **big-endian** byte order (network byte order). Hosts may be little-endian (x86, most ARM configurations), so multi-byte integers in custom binary protocols must be converted explicitly.

```python
import struct

# '!' = network (big-endian) byte order. Fields: uint32 seq, uint64 timestamp_ns, float32 x, float32 y
packed = struct.pack("!IQff", 42, 1_700_000_000_000_000_000, 1.5, -0.25)
seq, ts, x, y = struct.unpack("!IQff", packed)
print(len(packed), seq, ts, x, y)
```

**Output**



```
20 42 1700000000000000000 1.5 -0.25
```

---

### UDP

#### Properties

| Property | UDP |
| --- | --- |
| Connection | None (connectionless) |
| Reliability | None: datagrams may be lost, duplicated, or reordered |
| Ordering | None |
| Message boundaries | Preserved: one `send` corresponds to one `recv` |
| Flow and congestion control | None in the protocol. The application must avoid overloading the network |
| Header size | 8 bytes (source port, destination port, length, checksum) |
| Head-of-line blocking | None: each datagram is independent |
| Delivery modes | Unicast, broadcast, multicast |

UDP's checksum detects corruption, and a datagram that fails it is discarded. The checksum is optional over IPv4 (though almost always used) and mandatory over IPv6.

#### Basic UDP Sockets

**Example (Python UDP sender and receiver)**

```python
import socket

# Receiver
rx = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
rx.bind(("127.0.0.1", 9000))
rx.settimeout(1.0)

# Sender
tx = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
tx.sendto(b"pose:1.0,2.0", ("127.0.0.1", 9000))      # no connection, no handshake

data, addr = rx.recvfrom(2048)                         # one recvfrom returns exactly one datagram
print(data, addr[0])
tx.close(); rx.close()
```

**Output**



```
b'pose:1.0,2.0' 127.0.0.1
```

If the buffer passed to `recvfrom` is smaller than the datagram, the excess is silently discarded (truncated), so size the receive buffer for the largest expected datagram.

**Example (C++ UDP receiver, POSIX sockets)**

```cpp
#include <arpa/inet.h>
#include <netinet/in.h>
#include <sys/socket.h>
#include <unistd.h>
#include <cstdio>
#include <cstring>

int main() {
    int fd = socket(AF_INET, SOCK_DGRAM, 0);
    if (fd < 0) { perror("socket"); return 1; }

    sockaddr_in addr{};
    addr.sin_family = AF_INET;
    addr.sin_addr.s_addr = htonl(INADDR_ANY);          // all local interfaces
    addr.sin_port = htons(9000);                        // host to network byte order
    if (bind(fd, reinterpret_cast<sockaddr*>(&addr), sizeof(addr)) < 0) {
        perror("bind"); close(fd); return 1;
    }

    char buf[2048];
    sockaddr_in peer{};
    socklen_t peer_len = sizeof(peer);
    ssize_t n = recvfrom(fd, buf, sizeof(buf), 0,
                         reinterpret_cast<sockaddr*>(&peer), &peer_len);
    if (n >= 0) std::printf("got %zd bytes from %s\n", n, inet_ntoa(peer.sin_addr));
    close(fd);
}
```

#### Adding Reliability Selectively on UDP

UDP lets applications choose *which* guarantees they need. A minimal pattern adds a sequence number and timestamp to each datagram so the receiver can detect loss and reordering, and discard stale data.

**Example (sequence-numbered datagrams with staleness and reordering handling)**

```python
import struct, time

HEADER = struct.Struct("!IQ")        # uint32 sequence, uint64 send timestamp (ns)

def encode(seq: int, payload: bytes) -> bytes:
    return HEADER.pack(seq, time.time_ns()) + payload

class StreamReceiver:
    """Keeps only the newest sample. Counts losses and drops reordered or duplicate datagrams."""
    def __init__(self):
        self.highest = -1
        self.lost = 0

    def on_datagram(self, data: bytes):
        seq, ts_ns = HEADER.unpack_from(data)
        if seq <= self.highest:
            return None                              # duplicate or late: discard
        if self.highest >= 0 and seq > self.highest + 1:
            self.lost += seq - self.highest - 1      # gap: datagrams missing
        self.highest = seq
        return data[HEADER.size:]
```

Sequence numbers should handle wraparound for long-running streams. A 32-bit counter at 1 kHz wraps after about 49.7 days. Compare with modular arithmetic (serial number arithmetic) instead of plain `<`. The timestamp here is a sender wall-clock time, so comparing it to the receiver's clock needs synchronized clocks. Use it for staleness only when clock error is bounded and known.

When stronger guarantees are needed, application-level protocols built on UDP include RTP (media, with jitter buffering), RTPS (the DDS wire protocol, with optional reliability), QUIC (reliable streams and encryption over UDP), and KCP or ENet (game-oriented reliable UDP).

#### Broadcast

UDP **broadcast** (for example, to `255.255.255.255` or a subnet's broadcast address) reaches every host on a local segment and requires setting `SO_BROADCAST`. It is not forwarded by routers, it interrupts every host whether interested or not, and IPv6 has no broadcast (multicast replaces it). Multicast is generally preferred for discovery and one-to-many distribution.

---

### TCP

#### Properties

| Property | TCP |
| --- | --- |
| Connection | Connection-oriented: three-way handshake to open, four-way exchange to close |
| Reliability | Acknowledgements, retransmission, checksums |
| Ordering | Bytes are delivered in order |
| Message boundaries | **None**: a byte stream |
| Flow control | Receiver advertises a window |
| Congestion control | Built in (for example CUBIC, BBR) |
| Header size | 20 bytes minimum (more with options) |
| Delivery modes | Unicast only |

#### Connection Establishment and Teardown

```mermaid
sequenceDiagram
    participant C as Client
    participant S as Server
    C->>S: SYN, seq = x
    S->>C: SYN-ACK, seq = y, ack = x + 1
    C->>S: ACK, ack = y + 1
    Note over C,S: Connection established. Data can flow both ways
    C->>S: FIN
    S->>C: ACK
    S->>C: FIN
    C->>S: ACK
    Note over C: TIME_WAIT before the port pair is fully released
```

The handshake costs one round trip before data flows (TLS adds further round trips, although TLS 1.3 and TCP Fast Open reduce this). A connection closes gracefully with FIN in each direction, or abruptly with RST.

#### TCP State Machine (Essentials)

```mermaid
stateDiagram-v2
    [*] --> CLOSED
    CLOSED --> LISTEN: passive open
    CLOSED --> SYN_SENT: active open, send SYN
    LISTEN --> SYN_RECEIVED: receive SYN, send SYN-ACK
    SYN_SENT --> ESTABLISHED: receive SYN-ACK, send ACK
    SYN_RECEIVED --> ESTABLISHED: receive ACK
    ESTABLISHED --> FIN_WAIT_1: close, send FIN
    ESTABLISHED --> CLOSE_WAIT: receive FIN
    FIN_WAIT_1 --> FIN_WAIT_2: receive ACK
    FIN_WAIT_2 --> TIME_WAIT: receive FIN, send ACK
    CLOSE_WAIT --> LAST_ACK: close, send FIN
    LAST_ACK --> CLOSED: receive ACK
    TIME_WAIT --> CLOSED: timeout
```

Two states matter operationally. **TIME_WAIT** lingers (commonly 60 seconds on Linux) on the side that closes first, to absorb stray segments. Thousands of short-lived connections can exhaust ephemeral ports. **CLOSE_WAIT** accumulating on a server means the application received a FIN and never called `close()`, which is a resource leak bug in the application.

#### Reliability: Sequence Numbers, ACKs, and Retransmission

TCP numbers every byte. The receiver acknowledges the next byte it expects (cumulative acknowledgement), and selective acknowledgement (SACK) lets it report out-of-order ranges already received. The sender retransmits when:

- the **retransmission timeout (RTO)** expires, or
- it receives three duplicate ACKs (fast retransmit), indicating a likely lost segment.

The RTO adapts to measured round-trip times. The classic estimator (RFC 6298) maintains a smoothed RTT and its variation:

$$\text{SRTT} \leftarrow (1 - \alpha)\,\text{SRTT} + \alpha\,R, \qquad \text{RTTVAR} \leftarrow (1 - \beta)\,\text{RTTVAR} + \beta\,|\text{SRTT} - R|$$



$$\text{RTO} = \text{SRTT} + \max(G,\ 4\,\text{RTTVAR})$$

with $\alpha = 1/8$, $\beta = 1/4$, $R$ the latest RTT sample, and $G$ the clock granularity. Linux enforces a minimum RTO (commonly 200 ms), and the RTO doubles after each consecutive timeout (exponential backoff). A single lost segment on an idle connection can therefore stall data for hundreds of milliseconds, which is a serious problem for real-time control traffic.

#### Head-of-Line Blocking

Because TCP delivers bytes in order, one lost segment blocks delivery of all later data to the application until the retransmission arrives, even if the later data has already reached the receiving host. For a stream of independent sensor samples, this turns a single loss into a latency spike affecting every queued sample. UDP-based transports and QUIC (with independent streams) avoid this.

#### Flow Control

The receiver advertises a **receive window** (`rwnd`), the free space in its buffer. The sender never has more than `rwnd` unacknowledged bytes outstanding. If the application reads slowly, the window shrinks to zero and the sender stalls, which is backpressure propagating from consumer to producer.

#### Congestion Control

TCP also limits the sender with a **congestion window** (`cwnd`) that estimates network capacity. The sending window is:

$$W = \min(\text{cwnd},\ \text{rwnd})$$

Classic phases:

| Phase | Behavior |
| --- | --- |
| Slow start | `cwnd` roughly doubles each RTT until a threshold or a loss |
| Congestion avoidance | `cwnd` grows about one segment per RTT (additive increase) |
| Loss response | `cwnd` is cut (multiplicative decrease, for example halved in Reno) |

Modern Linux defaults to CUBIC, and BBR models bandwidth and round-trip time instead of treating loss as the congestion signal. Loss-based algorithms misinterpret non-congestion loss (common on Wi-Fi and cellular) as congestion and reduce throughput unnecessarily.

The steady-state throughput bound for loss-based TCP (the Mathis model) is approximately:

$$\text{Throughput} \approx \frac{\text{MSS}}{\text{RTT}} \cdot \frac{C}{\sqrt{p}}$$

where $p$ is the packet loss rate and $C \approx 1.22$ for Reno-style behavior. **Example (worked calculation):** with MSS = 1460 bytes, RTT = 50 ms, and $p = 1\%$:

$$\text{Throughput} \approx \frac{1460 \times 8}{0.05} \cdot \frac{1.22}{0.1} \approx 233{,}600 \times 12.2 \approx 2.85 \text{ Mbit/s}$$

Even on a fast link, 1 percent loss with 50 ms RTT caps a single Reno-style TCP flow near 3 Mbit/s. This is a model with simplifying assumptions, and newer algorithms behave differently, so treat the number as a qualitative warning rather than a prediction.

#### Bandwidth-Delay Product

To keep a link full, the amount of data in flight must be at least the **bandwidth-delay product (BDP)**:

$$\text{BDP} = \text{bandwidth} \times \text{RTT}$$

**Example:** a 100 Mbit/s link with 40 ms RTT has $\text{BDP} = 12.5 \text{ MB/s} \times 0.04 \text{ s} = 500{,}000$ bytes. If the socket buffers (and therefore the windows) are smaller than that, throughput is limited to $\text{window} / \text{RTT}$, regardless of link capacity. Linux auto-tunes buffers within limits (`net.ipv4.tcp_rmem`, `net.ipv4.tcp_wmem`), and window scaling (RFC 7323) is required for windows above 64 KB.

#### Nagle's Algorithm and Delayed ACK

**Nagle's algorithm** coalesces small writes: while unacknowledged data is outstanding, the sender buffers further small writes until an ACK arrives or a full segment accumulates. **Delayed ACK** makes the receiver wait (up to tens of milliseconds, implementation-dependent) hoping to piggyback the ACK on outgoing data. Together they can introduce latency of tens of milliseconds for request-response patterns that send small writes in multiple pieces (the "write-write-read" problem).

For latency-sensitive messages, disable Nagle with `TCP_NODELAY` and send each logical message with a single `send` call (or gather write):

```python
import socket
s = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
s.setsockopt(socket.IPPROTO_TCP, socket.TCP_NODELAY, 1)   # send small writes immediately
```

`TCP_NODELAY` reduces latency at the cost of more small packets. Linux also offers `TCP_QUICKACK` and `TCP_CORK` for finer control, and their semantics vary by platform.

#### TCP Server Example with Message Framing

Because TCP is a stream, a single `recv` may return part of a message, exactly one message, or several messages. The application must define **framing**. The most common approach is a length prefix.

**Example (length-prefixed framing, Python)**

```python
import socket, struct, threading

def recv_exact(sock: socket.socket, n: int) -> bytes:
    buf = bytearray()
    while len(buf) < n:
        chunk = sock.recv(n - len(buf))
        if not chunk:
            raise ConnectionError("peer closed connection mid-message")
        buf.extend(chunk)
    return bytes(buf)

MAX_MESSAGE = 1 << 20                             # reject absurd lengths: protects against corrupt or hostile peers

def send_msg(sock: socket.socket, payload: bytes) -> None:
    sock.sendall(struct.pack("!I", len(payload)) + payload)   # single sendall per logical message

def recv_msg(sock: socket.socket) -> bytes:
    (length,) = struct.unpack("!I", recv_exact(sock, 4))
    if length > MAX_MESSAGE:
        raise ValueError(f"message too large: {length}")
    return recv_exact(sock, length)

def serve(listener: socket.socket):
    conn, _ = listener.accept()
    with conn:
        msg = recv_msg(conn)
        send_msg(conn, b"ack:" + msg)

listener = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
listener.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEADDR, 1)
listener.bind(("127.0.0.1", 9100))
listener.listen()
threading.Thread(target=serve, args=(listener,), daemon=True).start()

client = socket.create_connection(("127.0.0.1", 9100), timeout=2.0)
send_msg(client, b"goto:dock3")
print(recv_msg(client))
client.close(); listener.close()
```

**Output**



```
b'ack:goto:dock3'
```

Alternatives to length prefixes include delimiters (newline-terminated text, which requires escaping or guarantees that the delimiter never appears in data), fixed-size records, and self-delimiting encodings (Protocol Buffers with a length prefix, MessagePack, CBOR, or HTTP/2 frames). Always bound the maximum accepted length.

#### Partial Writes and Non-Blocking I/O

`send()` on a stream socket may accept fewer bytes than requested. `sendall()` (Python) loops internally, and C code must loop on the return value. With non-blocking sockets, `EAGAIN`/`EWOULDBLOCK` means the buffer is full, and the application should wait for writability using `select`, `poll`, `epoll`, or an event loop such as `asyncio`.

**Example (asyncio TCP client and server)**

```python
import asyncio, struct

async def handle(reader: asyncio.StreamReader, writer: asyncio.StreamWriter):
    try:
        header = await reader.readexactly(4)                      # exact-length read
        (length,) = struct.unpack("!I", header)
        payload = await reader.readexactly(length)
        writer.write(struct.pack("!I", len(payload)) + payload)   # echo
        await writer.drain()                                       # respects flow control
    finally:
        writer.close()
        await writer.wait_closed()

async def main():
    server = await asyncio.start_server(handle, "127.0.0.1", 9200)
    async with server:
        reader, writer = await asyncio.open_connection("127.0.0.1", 9200)
        writer.write(struct.pack("!I", 5) + b"hello")
        await writer.drain()
        n = struct.unpack("!I", await reader.readexactly(4))[0]
        print(await reader.readexactly(n))
        writer.close(); await writer.wait_closed()

asyncio.run(main())
```

**Output**



```
b'hello'
```

`drain()` suspends the writer when the transport's buffer passes its high-water mark, which propagates TCP backpressure into the application. Ignoring it lets an unbounded buffer grow when the peer is slow.

#### Detecting Dead Peers

A TCP connection can appear open long after the peer has vanished (power loss, cable pulled, Wi-Fi dropout), because no FIN or RST is sent. Options:

- **TCP keepalive** (`SO_KEEPALIVE`, with `TCP_KEEPIDLE`, `TCP_KEEPINTVL`, `TCP_KEEPCNT` on Linux). The defaults are often hours, far too long for robotics, so tune them.
- **`TCP_USER_TIMEOUT`** (Linux) closes the connection if transmitted data stays unacknowledged beyond a limit.
- **Application-level heartbeats** with a deadline, which also detect a peer whose process is hung while the kernel still acknowledges data.

```python
import socket
s = socket.create_connection(("127.0.0.1", 9100))
s.setsockopt(socket.SOL_SOCKET, socket.SO_KEEPALIVE, 1)
# Linux-specific tuning (constants may not exist on all platforms)
if hasattr(socket, "TCP_KEEPIDLE"):
    s.setsockopt(socket.IPPROTO_TCP, socket.TCP_KEEPIDLE, 5)     # idle seconds before probing
    s.setsockopt(socket.IPPROTO_TCP, socket.TCP_KEEPINTVL, 2)    # seconds between probes
    s.setsockopt(socket.IPPROTO_TCP, socket.TCP_KEEPCNT, 3)      # failed probes before closing
```

---

### TCP vs. UDP

| Aspect | TCP | UDP |
| --- | --- | --- |
| Model | Reliable byte stream | Unreliable datagrams |
| Setup cost | Handshake (one RTT, more with TLS) | None |
| Ordering | Guaranteed | Not guaranteed |
| Loss handling | Transparent retransmission, which adds delay | Application decides |
| Message boundaries | No, framing required | Yes |
| Head-of-line blocking | Yes | No |
| Rate control | Built-in flow and congestion control | None, application must pace |
| One-to-many | No | Yes, with broadcast and multicast |
| Per-packet overhead | 20 bytes or more | 8 bytes |
| Typical uses | Commands needing delivery, configuration, file transfer, RPC, databases | Sensor streams, telemetry, discovery, real-time control, media |

A common mistake is to choose TCP "because it is reliable" for a high-rate sensor stream. When the network degrades, TCP delivers every old sample in order, latency grows, and the consumer processes stale data. For such streams the better design is usually UDP (or a UDP-based middleware) with the newest sample winning.

---

### Multicast

#### Concept

**Multicast** sends one datagram to a **group address**, and the network delivers copies to every host that has joined the group. The sender transmits once regardless of the number of receivers, so sender bandwidth and CPU do not scale with receiver count.

| Address family | Multicast range |
| --- | --- |
| IPv4 | 224.0.0.0 to 239.255.255.255 (class D) |
| IPv6 | `ff00::/8` |

Notable IPv4 ranges: `224.0.0.0/24` is link-local control (never forwarded by routers), `239.0.0.0/8` is administratively scoped (private use within an organization, analogous to RFC 1918 addresses), and the rest includes globally assigned and source-specific ranges. Choose groups from `239.0.0.0/8` for private deployments and avoid collisions with other applications on the same network.

#### Group Membership and IGMP

Hosts signal interest in a group to the local network with **IGMP** (IPv4, versions 1 to 3) or **MLD** (IPv6). A multicast-capable router or IGMP querier periodically asks which groups have members. Hosts respond with membership reports, and join and leave messages update state.

```mermaid
sequenceDiagram
    participant R as Receiver host
    participant SW as Switch with IGMP snooping
    participant Q as Querier (router or switch)
    participant S as Sender
    R->>SW: IGMP membership report for 239.1.1.1
    Note over SW: Switch records that this port wants 239.1.1.1
    Q->>SW: Periodic general membership query
    R->>SW: Membership report (refresh)
    S->>SW: UDP datagram to 239.1.1.1
    SW->>R: Forward only to ports with members
    R->>SW: Leave group
    Note over SW: Stops forwarding after leave processing
```

#### Switches: IGMP Snooping

Without **IGMP snooping**, a layer-2 switch treats multicast like broadcast and floods it out every port, so every host receives all traffic of every group. With snooping enabled, the switch forwards group traffic only to ports that joined. Snooping requires an IGMP **querier** on the segment, and if none exists, snooping switches can age out memberships and silently stop forwarding, causing a classic "multicast works for a few minutes and then stops" failure (the exact timeout depends on the switch).

#### Scope: TTL and Loopback

| Setting | Purpose |
| --- | --- |
| `IP_MULTICAST_TTL` | Hop limit for outgoing datagrams. The default is 1, so packets stay on the local subnet. Raise it only when routed multicast is intended |
| `IP_MULTICAST_IF` | Selects the outgoing interface (important on multi-homed hosts such as a robot with Wi-Fi and Ethernet) |
| `IP_MULTICAST_LOOP` | Whether the sender's own host receives copies of its datagrams (default is on) |
| `IP_ADD_MEMBERSHIP` / `IP_DROP_MEMBERSHIP` | Join or leave a group on an interface |

#### Multicast Sender and Receiver

**Example (Python)**

```python
import socket, struct

GROUP, PORT = "239.255.42.99", 7400

def make_receiver(iface_ip: str = "0.0.0.0") -> socket.socket:
    s = socket.socket(socket.AF_INET, socket.SOCK_DGRAM, socket.IPPROTO_UDP)
    s.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEADDR, 1)        # several receivers on one host
    s.bind(("", PORT))                                              # Linux: bind to the port for multicast delivery
    mreq = struct.pack("4s4s", socket.inet_aton(GROUP), socket.inet_aton(iface_ip))
    s.setsockopt(socket.IPPROTO_IP, socket.IP_ADD_MEMBERSHIP, mreq) # join the group on the chosen interface
    s.settimeout(2.0)
    return s

def make_sender(ttl: int = 1, iface_ip: str = "0.0.0.0") -> socket.socket:
    s = socket.socket(socket.AF_INET, socket.SOCK_DGRAM, socket.IPPROTO_UDP)
    s.setsockopt(socket.IPPROTO_IP, socket.IP_MULTICAST_TTL, ttl)
    s.setsockopt(socket.IPPROTO_IP, socket.IP_MULTICAST_IF, socket.inet_aton(iface_ip))
    s.setsockopt(socket.IPPROTO_IP, socket.IP_MULTICAST_LOOP, 1)
    return s

rx = make_receiver()
tx = make_sender()
tx.sendto(b"hello fleet", (GROUP, PORT))
try:
    data, addr = rx.recvfrom(2048)
    print(data)
except socket.timeout:
    print("no multicast received: check interface, firewall, snooping, loopback")
finally:
    tx.close(); rx.close()
```

**Output (when the local host receives its own datagram)**



```
b'hello fleet'
```

Binding details differ by operating system. On Linux, binding to the group address filters traffic to that group, whereas on Windows you typically bind to `INADDR_ANY`. On a multi-homed host, always specify the interface explicitly. Letting the OS pick the default route's interface is a common cause of robots "not seeing" peers on the intended network.

#### Source-Specific Multicast

**SSM** (RFC 4607, IPv4 range `232.0.0.0/8`) lets receivers join a group from a specific source, `(S, G)`, using IGMPv3, which removes the ambiguity and some security risk of any-source multicast. It is useful where one source streams to many receivers and the network supports IGMPv3.

#### Reliability over Multicast

Multicast is UDP: no acknowledgements, no retransmission. Adding reliability to one-to-many delivery is hard, because per-receiver ACKs cause **ACK implosion** at the sender. Common strategies:

| Strategy | Description |
| --- | --- |
| Sequence numbers with NACK | Receivers request retransmission of gaps only. RTPS/DDS reliable mode uses heartbeats and ACKNACKs |
| Forward error correction | Send redundant parity packets so receivers can repair loss without retransmission |
| Periodic state refresh | Re-send the latest state at a fixed rate, so a lost message is repaired by the next one |
| Unicast repair | Receivers fetch missing data from the sender over unicast or TCP |

For robotics the periodic-refresh approach is usually the simplest and most robust way to keep every robot's view of shared state fresh.

#### Multicast on Wi-Fi

Wi-Fi treats multicast and broadcast differently from unicast, and this causes many real deployment failures:

- Access points send multicast frames at the **lowest basic data rate** (and, in power-save environments, only after the DTIM beacon interval). High-rate multicast streams can consume a disproportionate share of airtime.
- Multicast frames are **not acknowledged or retransmitted** at the 802.11 layer, unlike unicast frames, so they are much more lossy.
- Many access points and mesh systems block, rate-limit, or do not forward multicast between wired and wireless segments or between access points (client isolation, "multicast to unicast" conversions).
- Roaming clients may lose group membership until they re-report.

Consequently, ROS 2 over DDS on Wi-Fi often performs poorly with default multicast discovery. Typical mitigations are configuring DDS for unicast peer lists (static discovery or a discovery server), limiting discovery to specific interfaces or hosts, or using a broker-based design. Exact settings depend on the DDS vendor, the ROS 2 distribution, and the RMW configuration, so consult the relevant documentation.

---

### Application Protocols That Build on These

| Protocol | Transport | Pattern | Robotics relevance |
| --- | --- | --- | --- |
| DDS / RTPS | UDP (unicast and multicast), optionally shared memory | Pub/sub with QoS | Default middleware of ROS 2. Discovery uses multicast by default |
| MQTT | TCP (MQTT-SN over UDP) | Broker-based pub/sub | Telemetry, fleet status, IoT. QoS levels 0, 1, 2 |
| gRPC | HTTP/2 over TCP | RPC and streaming | Service APIs, cloud connectivity |
| HTTP/REST, WebSocket | TCP | Request-response, bidirectional streams | Dashboards, web UIs |
| Zenoh | TCP, UDP, others | Pub/sub, queries, routing | Edge-to-cloud robotics, used as an alternative ROS 2 middleware |
| OPC UA | TCP (binary), optionally pub/sub over UDP and MQTT | Client-server and pub/sub | Industrial automation |
| Modbus/TCP | TCP | Master-slave register access | PLC and sensor integration |
| EtherCAT, PROFINET, EtherNet/IP | Ethernet frames or UDP/TCP | Cyclic real-time fieldbus | Drive and I/O control in automation cells |
| RTP / RTSP | UDP (RTP), TCP (RTSP) | Media streaming | Camera video |
| NTP / PTP | UDP | Time synchronization | Sensor timestamping |
| QUIC / HTTP/3 | UDP | Multiplexed reliable streams, encrypted | Emerging for mobile and lossy links |

MQTT's quality-of-service levels are a useful illustration of delivery semantics layered over TCP: QoS 0 is at-most-once, QoS 1 is at-least-once, and QoS 2 uses a four-step handshake for exactly-once *delivery to the application* (still requiring care at system boundaries).

---

### Socket Options and Tuning

| Option | Level | Purpose |
| --- | --- | --- |
| `SO_REUSEADDR` | Socket | Allow binding to a port in TIME_WAIT, and (for UDP) share a port among multicast receivers |
| `SO_REUSEPORT` | Socket | Allow multiple sockets to bind the same port with kernel load balancing (Linux, BSD) |
| `SO_RCVBUF` / `SO_SNDBUF` | Socket | Kernel buffer sizes. Larger receive buffers absorb bursts and reduce UDP drops |
| `SO_KEEPALIVE` | Socket | Enable TCP keepalive probes |
| `SO_LINGER` | Socket | Control behavior of `close()` with unsent data |
| `TCP_NODELAY` | TCP | Disable Nagle's algorithm |
| `TCP_USER_TIMEOUT` | TCP | Bound the time data may stay unacknowledged (Linux) |
| `IP_TOS` / `IPV6_TCLASS` (DSCP) | IP | Mark packets for priority queuing in networks that honor it |
| `SO_PRIORITY` | Socket | Linux queueing priority |
| `SO_TIMESTAMPING` | Socket | Kernel and hardware packet timestamps (Linux) |
| `IP_MTU_DISCOVER` | IP | Path MTU discovery behavior |

**Example (enlarging the UDP receive buffer and checking what the kernel granted)**

```python
import socket
s = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
s.setsockopt(socket.SOL_SOCKET, socket.SO_RCVBUF, 4 * 1024 * 1024)
print(s.getsockopt(socket.SOL_SOCKET, socket.SO_RCVBUF))
```

On Linux the kernel caps the request at `net.core.rmem_max` (and reports a doubled value to account for bookkeeping overhead), so raise the sysctl when large buffers are needed. When a UDP receiver's socket buffer overflows, the kernel silently drops datagrams. The drop counters appear in `/proc/net/snmp` (`RcvbufErrors`) and in `nstat` or `netstat -su`.

#### UDP Loss at the Receiver

A common robotics failure: a fast publisher sends bursts (for example, a large point cloud split into many datagrams) and the receiver's socket buffer is too small or the receiver thread is too slow. The loss happens inside the receiving host, not on the network. Remedies include larger `SO_RCVBUF`, a dedicated receive thread that drains the socket quickly into an application queue, pacing the sender, and reducing datagram bursts.

#### Quality of Service and Traffic Shaping

- **DSCP marking** labels traffic classes (for example, expedited forwarding for control traffic), but it only matters when switches and routers are configured to honor it.
- **Bufferbloat** (excess buffering in routers and access points) inflates latency under load. Smart queue management (fq_codel, CAKE) mitigates it.
- **Time-Sensitive Networking (TSN)**, IEEE 802.1 standards, gives bounded latency for critical streams in industrial Ethernet through scheduled transmission and traffic shaping, and requires supporting hardware.
- Keep safety and control traffic on a separate VLAN or physical network from bulk sensor data such as video.

---

### Choosing a Protocol for Robotics

| Data or interaction | Suggested choice | Rationale |
| --- | --- | --- |
| High-rate sensor streams (lidar, IMU, joint states) | UDP, or DDS best-effort with `KEEP_LAST` depth 1 | Freshness over completeness, no head-of-line blocking |
| Video streaming | RTP over UDP, or WebRTC, with jitter buffer | Tolerates loss, bounded latency |
| Commands that must not be lost (mission goals, config changes) | TCP-based RPC, MQTT QoS 1, or reliable DDS with application-level acknowledgements and idempotent handling | Delivery matters more than immediacy |
| Hard real-time control loop over a network | Dedicated deterministic fieldbus (EtherCAT, PROFINET IRT, TSN), not general TCP/IP | Bounded, scheduled latency |
| Discovery of peers on a LAN | Multicast (where supported), otherwise static peers or a discovery server | Zero configuration versus reliability on Wi-Fi |
| One-to-many state distribution on wired LAN | Multicast with periodic refresh | Sender cost independent of receiver count |
| Robot-to-cloud telemetry | MQTT or gRPC over TCP with TLS | Works through NAT and firewalls, authentication |
| File transfer, logs, map uploads | TCP (HTTP, SFTP, rsync) | Bulk, reliable, rate-adaptive |
| Safety functions (emergency stop) | Hard-wired or certified safety protocol (for example, PROFIsafe, CIP Safety) | Network loss must result in a safe state |

#### Design Guidance

1. **Match the protocol to the data's value over time.** If a sample is useless after 50 ms, never retransmit it.
2. **Bound every queue and buffer.** Unbounded send queues over TCP convert a slow link into unbounded latency and memory growth.
3. **Put deadlines on every blocking network call.** Use connect, read, and write timeouts, and assume peers can vanish.
4. **Reconnect with exponential backoff and jitter** to avoid synchronized retry storms after an outage.
5. **Use idempotent messages with IDs or sequence numbers**, because retries and duplicates are normal.
6. **Keep safety independent of the network.** A robot must stop safely when heartbeats are lost.

**Example (reconnect loop with jittered exponential backoff)**

```python
import random, socket, time

def connect_with_backoff(host: str, port: int, base=0.2, cap=10.0, max_attempts=None):
    attempt = 0
    while max_attempts is None or attempt < max_attempts:
        try:
            return socket.create_connection((host, port), timeout=2.0)   # connect timeout bounds each attempt
        except OSError:
            ceiling = min(cap, base * (2 ** attempt))
            time.sleep(random.uniform(0, ceiling))                       # full jitter
            attempt += 1
    raise ConnectionError(f"could not connect to {host}:{port}")
```

---

### Security Considerations

- **Plain TCP and UDP are unauthenticated and unencrypted.** Anyone on the network path can read, spoof, or modify traffic. Use **TLS** for TCP streams, **DTLS** for UDP, or application-level signing and encryption (for example, SROS 2 for ROS 2/DDS, which uses DDS Security).
- **UDP amplification and spoofing**: UDP source addresses are trivially forged, so UDP services that reply with more data than they receive can be abused for reflection attacks. Do not expose UDP services to untrusted networks without rate limiting and authentication.
- **SYN floods** exhaust server connection state, and mitigations include SYN cookies (enabled by default on many Linux systems) and backlog limits.
- **Multicast exposes traffic to every host on the segment** that joins the group. Treat group membership as a convenience, not access control.
- **Firewalls**: multicast and dynamically chosen ephemeral UDP ports frequently require explicit firewall rules. DDS uses port ranges derived from the domain ID and participant ID by the RTPS specification (verify the formula for your DDS vendor).
- **Validate all inputs.** Bound message lengths, check enumerations and ranges, and never trust a length field from the network.
- **Segment networks**: isolate control networks from enterprise and guest networks, and restrict remote access through authenticated gateways.

---

### Diagnostics and Tools

| Tool | Purpose |
| --- | --- |
| `ping` | Basic reachability and round-trip time, using ICMP |
| `traceroute` / `mtr` | Path and per-hop latency and loss |
| `ss -tulpn` / `netstat` | Listening sockets, connection states, queue lengths |
| `ss -ti` | Per-connection TCP internals (RTT, cwnd, retransmissions) |
| `tcpdump` / Wireshark | Packet capture and dissection (Wireshark includes RTPS, MQTT, and many industrial protocol dissectors) |
| `iperf3` | Throughput tests for TCP and UDP, including loss and jitter for UDP |
| `nstat` / `/proc/net/snmp` | Kernel protocol counters (drops, retransmits, buffer errors) |
| `ip maddr` / `ip mroute` | Multicast group membership and routing state (Linux) |
| `tc` with `netem` | Emulate delay, jitter, loss, duplication, reordering, rate limits |
| `nc` (netcat) / `socat` | Quick manual tests of TCP, UDP, and multicast endpoints |
| `ethtool` | Interface statistics, offload settings, link speed |

**Example commands**

```bash
# Who is listening, and on which ports
ss -tulpn

# Per-connection TCP internals: look for high rtt, small cwnd, retrans counts
ss -ti dst 192.168.1.20

# UDP throughput, loss, and jitter test (server then client)
iperf3 -s
iperf3 -c 192.168.1.20 -u -b 50M -t 10

# Capture DDS/RTPS discovery traffic on a given interface
sudo tcpdump -i eth0 -n udp and dst net 239.255.0.0/16

# Show multicast groups joined by this host
ip maddr show dev eth0

# Kernel UDP receive-buffer drop counter
nstat -az UdpRcvbufErrors
```

**Common symptoms and likely causes**

| Symptom | Likely causes |
| --- | --- |
| Multicast discovery fails across machines | Wrong interface selected, firewall, no IGMP querier with snooping switch, Wi-Fi AP blocking multicast, TTL of 1 across a router |
| Multicast works briefly, then stops | IGMP snooping without a querier, membership timeout |
| Throughput far below link rate over TCP | Small window or buffers for the BDP, packet loss with loss-based congestion control, CPU-limited receiver |
| Periodic 200 ms stalls on TCP | Retransmission timeouts after loss, minimum RTO, Nagle plus delayed-ACK interaction |
| UDP datagrams missing though the network is clean | Receiver socket buffer overflow, slow receiver thread, NIC ring buffer overflow |
| Large UDP messages mostly lost | IP fragmentation with per-fragment loss, fragments dropped by a firewall |
| Connection appears up but peer is gone | No keepalive or heartbeat, half-open connection |
| `Address already in use` on restart | Previous socket in TIME_WAIT without `SO_REUSEADDR`, another process holding the port |
| Many sockets in CLOSE_WAIT | Application never closes sockets after the peer closes |
| Latency grows under load | Bufferbloat, unbounded application queues, TCP backlog |

---

### Testing Network Code

1. **Emulate real networks.** Use `tc netem` to add latency, jitter, loss, duplication, reordering, and bandwidth limits, and run the test suite under each.

```bash
# Add 50 ms delay with 10 ms jitter, 2 percent loss, and 1 percent duplication on eth0
sudo tc qdisc add dev eth0 root netem delay 50ms 10ms loss 2% duplicate 1%
# Remove it
sudo tc qdisc del dev eth0 root
```

2. **Test partial reads and writes.** Deliver messages byte by byte and in coalesced chunks to verify the framing code.
3. **Test peer disappearance.** Kill the peer process, pull the cable (or drop packets with firewall rules), and verify timeouts, reconnection, and safe-state behavior.
4. **Test overload.** Send faster than the receiver consumes, and confirm that queues are bounded and the overload policy works.
5. **Fuzz the parser.** Feed truncated, oversized, and random input to protocol decoders.
6. **Test on the real network and hardware**, including Wi-Fi roaming, because emulation rarely reproduces correlated loss and access-point behavior.
7. **Record and replay** captured traffic (`tcpdump` and `tcpreplay`) to reproduce field issues.

**Example (framing test with fragmented delivery)**

```python
import struct

class FrameDecoder:
    def __init__(self, max_len=1 << 20):
        self.buf = bytearray()
        self.max_len = max_len

    def feed(self, data: bytes) -> list[bytes]:
        self.buf.extend(data)
        out = []
        while len(self.buf) >= 4:
            (n,) = struct.unpack_from("!I", self.buf)
            if n > self.max_len:
                raise ValueError("frame too large")
            if len(self.buf) < 4 + n:
                break                                   # wait for more bytes
            out.append(bytes(self.buf[4:4 + n]))
            del self.buf[:4 + n]
        return out

def test_decoder_handles_any_fragmentation():
    msgs = [b"a", b"hello", b"", b"x" * 1000]
    stream = b"".join(struct.pack("!I", len(m)) + m for m in msgs)
    for chunk in (1, 2, 3, 7, 64, len(stream)):         # deliver the same stream in different chunk sizes
        dec, got = FrameDecoder(), []
        for i in range(0, len(stream), chunk):
            got += dec.feed(stream[i:i + chunk])
        assert got == msgs, chunk
```

**Example (UDP stream receiver test for loss, duplication, and reordering)**

```python
def test_stream_receiver_handles_faults():
    rx = StreamReceiver()
    def dg(seq): return HEADER.pack(seq, 0) + b"p"
    for seq in (0, 1, 3, 3, 2, 4):          # loss of 2 (then a late arrival), duplicate of 3
        rx.on_datagram(dg(seq))
    assert rx.highest == 4                   # late seq 2 and duplicate seq 3 were discarded
    assert rx.lost == 1                      # the gap at seq 2 was counted when seq 3 arrived
```

---

### Pitfalls and Mitigations

| Pitfall | Description | Mitigation |
| --- | --- | --- |
| Assuming one `recv` equals one message on TCP | Stream has no boundaries, so messages split or merge | Length-prefix or other framing, loop until complete |
| Assuming `send` success means delivery | Data only reached a local buffer | Application-level acknowledgements |
| Using TCP for real-time sensor streams | Retransmission and head-of-line blocking create latency spikes and stale data | UDP or best-effort DDS with latest-wins semantics |
| Large UDP datagrams | IP fragmentation multiplies loss | Keep payloads under the path MTU, fragment at the application layer |
| Ignoring receive-buffer limits | Kernel drops UDP when the buffer is full | Larger `SO_RCVBUF`, fast drain thread, pacing |
| No timeouts on blocking calls | A dead peer hangs the thread forever | Connect, read, and write timeouts, heartbeats, `TCP_USER_TIMEOUT` |
| Default keepalive settings | Dead connections detected only after hours | Tune keepalive and add application heartbeats |
| Unbounded send queues | Slow peer causes memory growth and latency | Bounded queues, drop or conflate policy, backpressure via `drain()` |
| Byte-order mistakes | Little-endian host data sent as-is | Explicit network byte order or a serialization library |
| Multicast on the wrong interface | Multi-homed robot uses the wrong NIC | Set `IP_MULTICAST_IF` and the join interface explicitly |
| Multicast across Wi-Fi or routers | Low rate, no retransmission, blocked or not forwarded, TTL 1 | Unicast peer lists, discovery servers, raise TTL and configure multicast routing where intended |
| Missing IGMP querier | Snooping switches stop forwarding | Enable a querier on the segment |
| Nagle and delayed ACK interaction | Tens of milliseconds added to small request-response messages | `TCP_NODELAY`, single-write messages |
| TIME_WAIT port exhaustion | Many short-lived connections | Connection reuse, pooling, persistent connections |
| Retry storms | All clients reconnect simultaneously | Exponential backoff with jitter |
| Trusting network input | Length fields and contents may be malformed or malicious | Bound and validate everything, authenticate peers, use TLS or DTLS |
| Relying on TCP for liveness | Connection may stay open while the application is hung | Application-level heartbeats and deadlines |
| Sharing one network for safety and bulk data | Video bursts delay control messages | VLANs, QoS, TSN, or separate physical networks |
| Clock-based staleness checks across hosts | Unsynchronized clocks misjudge age | Synchronize clocks (PTP/NTP) with known error bounds, or use sender-side sequence numbers and receiver-side arrival monotonic time |

---

### Design Checklist

- Choose UDP or best-effort semantics for fresh-data streams, TCP or reliable messaging for commands and bulk data, and dedicated deterministic networking for hard real-time control.
- Keep UDP payloads below the path MTU, and add sequence numbers (with wraparound-safe comparison) to streams.
- Frame TCP messages explicitly, bound the maximum length, and loop on partial reads and writes.
- Set timeouts on every connect, read, and write, and add heartbeats plus tuned keepalive or `TCP_USER_TIMEOUT`.
- Bound all queues, choose a drop or backpressure policy, and respect `drain()` or write-readiness.
- Enable `TCP_NODELAY` for latency-sensitive small messages, and write each message in one call.
- Size socket buffers for the bandwidth-delay product and for burst absorption.
- For multicast, select the interface explicitly, set TTL deliberately, confirm IGMP snooping has a querier, and avoid depending on it over Wi-Fi.
- Reconnect with exponential backoff and jitter, and make messages idempotent.
- Secure transports (TLS, DTLS, DDS Security), validate all inputs, segment networks, and restrict exposed UDP services.
- Keep safety functions independent of the network, with a safe state on communication loss.
- Test under emulated loss, delay, duplication, reordering, peer failure, and overload, and verify on the real network hardware.
- Confirm protocol defaults and tuning parameters against the documentation for the specific OS, kernel, middleware, and network equipment in use.

**Conclusion**

TCP, UDP, and multicast occupy different points in the trade-off between reliability, latency, and scalability. TCP offers an ordered, reliable byte stream with flow and congestion control, at the cost of framing work, retransmission delay, and head-of-line blocking. UDP offers independent datagrams with minimal overhead and leaves loss handling, ordering, and pacing to the application. Multicast extends UDP to efficient one-to-many delivery, but it depends on IGMP, switch configuration, and network scope, and it is fragile on Wi-Fi. In robotics and automation, the dependable approach is to match each data flow to its real requirements (freshness versus completeness), bound every queue and wait, frame and validate every message, secure the links, keep safety and hard real-time control off general-purpose networks, and verify behavior under realistic faults on the actual target network.

**Next Steps**

- Capture your robot's discovery and data traffic with Wireshark, identify which flows use UDP unicast, multicast, and TCP, and compare the packet sizes against the path MTU.
- Run the same application under `tc netem` with 50 ms delay and 2 percent loss, and compare the latency behavior of a TCP-based and a UDP-based version of a sensor stream.
- Audit every socket for timeouts, bounded queues, keepalive or heartbeat settings, explicit multicast interfaces, and input-length validation.

**Related Topics**

- Message passing and actor models
- Distributed systems fundamentals (consistency, ordering, time)
- DDS and RTPS internals, QoS policies, and discovery configuration
- TLS, DTLS, and DDS Security (SROS 2)
- QUIC and HTTP/3
- Time-Sensitive Networking (TSN) and industrial Ethernet (EtherCAT, PROFINET)
- Wireless networking for robots (Wi-Fi roaming, 5G, mesh networks)
- Clock synchronization with NTP, chrony, and PTP
- Congestion control algorithms (CUBIC, BBR) and active queue management
- Serialization formats (Protocol Buffers, FlatBuffers, CDR, MessagePack)
- Network emulation and fault injection
- Zero-copy and shared-memory transports for intra-host communication