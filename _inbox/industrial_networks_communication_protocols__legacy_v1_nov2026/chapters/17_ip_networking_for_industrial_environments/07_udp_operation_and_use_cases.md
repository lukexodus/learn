## UDP Operation and Use Cases


### Overview

The **User Datagram Protocol (UDP)** is a minimal, connectionless transport protocol defined in RFC 768 (IP protocol number 17). It adds only two things to IP: **port numbers** (multiplexing several applications on one host) and an optional-in-IPv4, mandatory-in-IPv6 **checksum** (integrity of header and payload). It provides no handshake, no acknowledgment, no retransmission, no ordering, no flow control, and no congestion control. Each application write becomes exactly one **datagram**, and message boundaries are preserved: one `sendto()` produces one `recvfrom()` on the receiver, or nothing at all.

In industrial networks UDP is the transport of choice wherever **timeliness matters more than guaranteed delivery**, wherever **multicast or broadcast** is needed, or wherever a protocol already provides its own recovery. Typical users include EtherNet/IP implicit (Class 0/1) I/O, PROFINET acyclic DCE/RPC services, BACnet/IP, OPC UA PubSub over UDP, DNS, DHCP, NTP, SNMP, syslog, and many vendor-specific discovery and diagnostic protocols.

**Key Points**

- UDP is **message-oriented**. Datagram boundaries are preserved, so no length-prefix framing is needed to separate messages (unlike TCP, which is a byte stream).
- There is **no connection state** in UDP itself. Any host can send to any open port at any time, and the receiver cannot tell whether the sender is alive.
- Loss, duplication, and reordering are all possible and are **not reported** to the application. The application must tolerate them or implement recovery.
- The header is only **8 bytes**, and there is no startup latency (no handshake). Latency is bounded by the network, not by retransmission timers.
- UDP supports **unicast, broadcast, and multicast**. TCP supports unicast only.
- UDP has **no built-in congestion control**. High-rate UDP senders can starve other traffic, so rate must be designed and, where necessary, policed.
- Stateful firewalls and NAT devices create **pseudo-connections** for UDP using short idle timers. Long quiet periods can break return traffic.
- Oversized datagrams are **fragmented at the IP layer**, and the loss of any one fragment loses the whole datagram. Keep datagrams below the path MTU.
- Timer values, buffer sizes, and socket defaults vary by operating system, version, and embedded stack. Verify against the platform documentation.

### UDP in Context

| Aspect | UDP | TCP | Layer 2 real-time (for example PROFINET RT, EtherCAT, GOOSE) |
| --- | --- | --- | --- |
| Connection setup | None | Three-way handshake | None |
| Delivery guarantee | None | Reliable, ordered | None |
| Message boundaries | Preserved | Not preserved (byte stream) | Preserved (frame) |
| Flow and congestion control | None | Yes | None |
| Multicast / broadcast | Yes | No | Yes |
| Header overhead (transport) | 8 bytes | 20 to 60 bytes | None (EtherType only) |
| Latency behavior | Network delay only | Added by retransmission and window waits | Network delay only |
| Routable across subnets | Yes (unicast, and multicast with routing) | Yes | Generally not (single broadcast domain) |
| Typical industrial role | Cyclic I/O on IP, discovery, time sync, monitoring | Configuration, SCADA polling, bulk transfer | Deterministic hard real-time I/O |

### UDP Header and Encapsulation

#### Header Layout

The UDP header is a fixed 8 bytes consisting of four 16-bit fields.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 660 330" width="660" height="330" font-family="Helvetica, Arial, sans-serif">
<title>UDP Header Layout (svg_diagram)</title>
<rect width="660" height="330" fill="#ffffff" />
<text x="330" y="24" text-anchor="middle" font-size="15" font-weight="bold" fill="#111111">UDP Header Layout (svg_diagram)</text>
<text x="30" y="50" font-size="10" fill="#333333">bit 0</text>
<text x="330" y="50" text-anchor="middle" font-size="10" fill="#333333">bit 15 | bit 16</text>
<text x="630" y="50" text-anchor="end" font-size="10" fill="#333333">bit 31</text>
<rect x="30" y="58" width="300" height="46" fill="#dbe8ff" stroke="#223355" stroke-width="1.5" />
<text x="180" y="86" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">Source Port (16 bits)</text>
<rect x="330" y="58" width="300" height="46" fill="#dbe8ff" stroke="#223355" stroke-width="1.5" />
<text x="480" y="86" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">Destination Port (16 bits)</text>
<rect x="30" y="104" width="300" height="46" fill="#d6f5dd" stroke="#223355" stroke-width="1.5" />
<text x="180" y="132" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">Length (16 bits)</text>
<rect x="330" y="104" width="300" height="46" fill="#fbdada" stroke="#223355" stroke-width="1.5" />
<text x="480" y="132" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">Checksum (16 bits)</text>
<rect x="30" y="150" width="600" height="60" fill="#ffffff" stroke="#223355" stroke-width="1.5" stroke-dasharray="5,3" />
<text x="330" y="186" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">Payload (application data, 0 to 65,507 bytes over IPv4)</text>
<text x="30" y="240" font-size="11" fill="#333333">Length = 8 (header) + payload bytes. Minimum value is 8.</text>
<text x="30" y="258" font-size="11" fill="#333333">Checksum covers a pseudo-header (source IP, destination IP, protocol 17, UDP length), the UDP header, and the payload.</text>
<text x="30" y="276" font-size="11" fill="#333333">IPv4: checksum 0x0000 means "not computed". IPv6: the checksum is mandatory (RFC 8200).</text>
<text x="30" y="300" font-size="10" fill="#333333">The UDP header contains no sequence number, no acknowledgment field, no window, and no flags.</text>
</svg>

| Field | Size | Purpose |
| --- | --- | --- |
| Source Port | 16 bits | Sender's port. May be 0 when no reply is expected. Normally an ephemeral port for clients |
| Destination Port | 16 bits | Identifies the receiving application (for example 2222, 161, 123) |
| Length | 16 bits | UDP header plus payload, in bytes (minimum 8) |
| Checksum | 16 bits | One's complement checksum over pseudo-header, header, and data |

**Maximum payload.** The Length field allows 65,535 bytes. Subtracting the 8-byte UDP header and the 20-byte IPv4 header gives:

$$P_{max}^{IPv4}=65535-8-20=65507\ \text{bytes}$$

For IPv6 without extension headers, the 16-bit IPv6 payload-length field already excludes the 40-byte IPv6 header, so $P_{max}^{IPv6}=65535-8=65527$ bytes (larger datagrams are possible with jumbograms, RFC 2675). In practice, payloads should be much smaller than these limits (see Fragmentation).

#### Encapsulation and Overhead

A UDP datagram is carried in an IP packet, which is carried in an Ethernet frame.

| Layer | Bytes |
| --- | --- |
| Ethernet header (untagged) | 14 |
| VLAN tag (802.1Q, optional) | 4 |
| IPv4 header (no options) | 20 |
| UDP header | 8 |
| Payload | $L$ |
| Ethernet FCS | 4 |
| Preamble + SFD + inter-frame gap | 8 + 12 |

Frame size on the wire (untagged, IPv4), including preamble and inter-frame gap:

$$S_{wire}=\max(64,\ 14+20+8+L+4)+8+12\ \text{bytes}$$

A payload of 8 bytes or fewer is padded to the Ethernet minimum of 64 bytes (including FCS), so the minimum on-wire footprint is 84 bytes. With IPv6 the network header is 40 bytes instead of 20.

**Example**: A cyclic UDP datagram carrying a 100-byte payload:

$$S_{wire}=14+20+8+100+4+8+12=166\ \text{bytes}=1328\ \text{bits}$$

At 100 Mbit/s the serialization time is $1328/10^8=13.28\ \mu s$. At 1 Gbit/s it is $1.328\ \mu s$.

**Bandwidth of a cyclic stream.** For $N$ producers each sending a datagram of wire size $S_{wire}$ bytes every $T$ seconds:

$$B=\frac{8\cdot N\cdot S_{wire}}{T}$$

**Example**: 50 producers, 100-byte payloads (166 bytes on the wire), 10 ms period:

$$B=\frac{8\times 50\times 166}{0.010}=6.64\ \text{Mbit/s}$$

If these streams are multicast without IGMP snooping, every port in the VLAN receives all 6.64 Mbit/s, which is 6.6% of a 100 Mbit/s access link. This is the central reason multicast filtering matters.

#### Checksum

The checksum is the one's complement of the one's complement sum of all 16-bit words of the pseudo-header, UDP header (with the checksum field zero), and payload, with a trailing zero byte appended if the payload length is odd:

$$C=\sim\Big(w_0\boxplus w_1\boxplus\cdots\boxplus w_{n-1}\Big)$$

- A computed checksum of zero is transmitted as `0xFFFF`.
- In **IPv4**, a transmitted value of `0x0000` means the sender did not compute a checksum. Receivers accept such datagrams. Some embedded devices disable the checksum to save CPU, which removes end-to-end protection against corruption (Ethernet FCS still protects each link hop, but not memory or router corruption).
- In **IPv6**, the checksum is mandatory because the IPv6 header has no checksum of its own. A narrow exception for tunnels is defined in RFC 6935 and RFC 6936.

**Example**: Checksum for a 4-byte payload `DE AD BE EF` from `192.168.1.10` port 5000 to `192.168.1.20` port 2222.

Pseudo-header words: `C0A8 010A` (source), `C0A8 0114` (destination), `0011` (zero byte and protocol 17), `000C` (UDP length 12). UDP header words: `1388` (port 5000), `08AE` (port 2222), `000C` (length), `0000` (checksum placeholder). Payload words: `DEAD`, `BEEF`.

Sum of all words (with end-around carry):

$$0xC0A8+0x010A+0xC0A8+0x0114+0x0011+0x000C+0x1388+0x08AE+0x000C+0xDEAD+0xBEEF=0x2\text{ }\!\!\!\!\;\text{BEF}7_{?}$$

Rather than depend on a hand-sum, verify with a tool:

```python
import struct, socket

def csum16(data: bytes) -> int:
    if len(data) % 2:
        data += b"\x00"
    s = sum(struct.unpack(f">{len(data)//2}H", data))
    while s >> 16:
        s = (s & 0xFFFF) + (s >> 16)
    return (~s) & 0xFFFF

src, dst = socket.inet_aton("192.168.1.10"), socket.inet_aton("192.168.1.20")
payload = bytes.fromhex("DEADBEEF")
udp_len = 8 + len(payload)
pseudo = src + dst + struct.pack(">BBH", 0, 17, udp_len)
header = struct.pack(">HHHH", 5000, 2222, udp_len, 0)
c = csum16(pseudo + header + payload)
print(hex(c if c else 0xFFFF))
```

The receiver sums the same words including the transmitted checksum, and a result of `0xFFFF` indicates an intact datagram.

### Operation: Sockets and Datagram Semantics

#### Lifecycle

UDP has no states. A socket is simply bound to a local address and port.

```mermaid
sequenceDiagram
    participant C as Client application
    participant N as Network
    participant S as Server application
    Note over S: socket(), bind(port 2222), recvfrom() blocks
    Note over C: socket(), optionally bind()
    C->>N: sendto(datagram 1, server IP:2222)
    N->>S: Datagram 1 delivered, recvfrom() returns it whole
    C->>N: sendto(datagram 2)
    N--xS: Datagram 2 lost, no notification to either side
    C->>N: sendto(datagram 3)
    N->>S: Datagram 3 delivered
    S->>N: sendto(reply, client IP:ephemeral port)
    N->>C: Reply delivered
```

#### Core Semantics

| Property | Behavior |
| --- | --- |
| **Message boundaries** | One `sendto()` equals one datagram. One `recvfrom()` returns at most one datagram. If the receive buffer is smaller than the datagram, the excess is **discarded** (truncated) |
| **Delivery** | Not guaranteed. Datagrams can be dropped by switches (queue overflow), routers, firewalls, NICs, or the receiving socket buffer |
| **Ordering** | Not guaranteed. Equal-cost multipath routing, link-aggregation hashing, and reconvergence can reorder datagrams |
| **Duplication** | Possible (for example during ring reconvergence or flooding) |
| **Sender feedback** | None. The only feedback is optional ICMP Destination Unreachable, which is rate-limited and often filtered |
| **Port demultiplexing** | A datagram is delivered to the socket bound to the destination port (and address). If none exists, the host typically returns ICMP Port Unreachable |
| **Receive buffering** | Per-socket receive buffer (`SO_RCVBUF`). When full, new datagrams are dropped silently, counted as receive errors |
| **Connected UDP** | `connect()` on a UDP socket does not send anything. It fixes the peer address so only that peer's datagrams are delivered, and lets ICMP errors surface as `ECONNREFUSED` on a later call |

**Example**: Minimal UDP echo server and client (Python 3):

```python
# server.py
import socket

s = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
s.bind(("0.0.0.0", 5000))
while True:
    data, addr = s.recvfrom(2048)       # one datagram, boundary preserved
    print(f"{addr}: {len(data)} bytes")
    s.sendto(data, addr)                # reply to the sender's address and port
```

```python
# client.py
import socket

s = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
s.settimeout(0.5)                       # the application must implement its own timeout
for seq in range(3):
    s.sendto(f"ping {seq}".encode(), ("192.168.1.20", 5000))
    try:
        data, _ = s.recvfrom(2048)
        print("reply:", data)
    except socket.timeout:
        print(f"seq {seq}: no reply (lost request, lost reply, or server down)")
```

**Output** (when the second exchange is lost):

```plaintext
reply: b'ping 0'
seq 1: no reply (lost request, lost reply, or server down)
reply: b'ping 2'
```

The client cannot distinguish a lost request from a lost reply or a dead server. This ambiguity drives the design of every UDP-based protocol.

#### Port Ranges

| Range | Name | Use |
| --- | --- | --- |
| 0 to 1023 | System (well-known) ports | Assigned services (for example 53 DNS, 67/68 DHCP, 69 TFTP, 123 NTP, 161/162 SNMP) |
| 1024 to 49151 | User (registered) ports | Registered applications (for example 2222 EtherNet/IP I/O, 34964 PROFINET, 47808 BACnet) |
| 49152 to 65535 | Dynamic (ephemeral) ports | Client source ports. Linux defaults to 32768 to 60999 |

### Broadcast and Multicast

UDP is the transport that makes one-to-many distribution possible on IP networks.

#### Broadcast

A datagram to the limited broadcast address `255.255.255.255` or a subnet-directed broadcast address (for example `192.168.1.255`) maps to Ethernet destination `ff:ff:ff:ff:ff:ff` and is delivered to every host in the broadcast domain. Receivers must have the destination port open, and a socket must set `SO_BROADCAST` to send. Routers do not forward limited broadcasts, and directed broadcasts should be disabled on routers (Smurf-style amplification). Broadcasts interrupt **every** host on the segment, including small embedded devices that do not use the protocol.

#### IPv4 Multicast

Class D addresses (`224.0.0.0/4`) identify groups. The Ethernet destination is derived algorithmically: the prefix `01:00:5E` followed by the lower 23 bits of the group address.

| Range | Use |
| --- | --- |
| `224.0.0.0/24` | Local network control (not forwarded by routers). Examples: `224.0.0.1` all hosts, `224.0.0.2` all routers, `224.0.0.251` mDNS |
| `224.0.1.0` to `238.255.255.255` | Globally scoped |
| `239.0.0.0/8` | Administratively scoped (private) space, appropriate for plant-internal groups |

**Example**: Group `239.192.1.5` has low 23 bits `0xC00105 & 0x7FFFFF = 0x400105`, giving MAC `01:00:5E:40:01:05`. Because 5 bits of the group address are discarded, **32 different group addresses map to each MAC address**. Group allocation should avoid overlapping low-order bits within one VLAN, and, as a common precaution, avoid groups whose lower 23 bits fall into `224.0.0.x` or `224.128.0.x` ranges, which switches may flood regardless of IGMP snooping.

**IPv6 multicast** uses `ff00::/8`. The Ethernet destination is `33:33` followed by the lowest 32 bits of the group address.

#### Group Membership and Switch Behavior

Hosts join a group by sending **IGMP** reports (IPv4, IGMPv2 RFC 2236, IGMPv3 RFC 3376) or **MLD** reports (IPv6). A multicast-capable router or switch acting as **querier** sends periodic General Queries (default 125 s for IGMP).

| Switch behavior | Result |
| --- | --- |
| No IGMP snooping | Multicast is **flooded to all ports** of the VLAN like broadcast |
| IGMP snooping with a querier | Multicast is forwarded only to ports with members and to router ports |
| IGMP snooping with **no querier** | Memberships time out and delivery to receivers stops (or the switch falls back to flooding, depending on the product) |
| Multi-switch networks | Every switch needs snooping enabled, and one querier must exist per VLAN |

Time-to-live on multicast: the IP TTL controls how far a datagram travels (TTL 1 stays on the local subnet). Many industrial protocols default to a small TTL. Setting it correctly matters when routing multicast across zones.

**Example**: Sending and receiving multicast (Python 3):

```python
import socket, struct

GROUP, PORT = "239.192.1.5", 2222

# Receiver
rx = socket.socket(socket.AF_INET, socket.SOCK_DGRAM, socket.IPPROTO_UDP)
rx.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEADDR, 1)
rx.bind(("", PORT))
mreq = struct.pack("4s4s", socket.inet_aton(GROUP), socket.inet_aton("192.168.1.10"))  # group, local interface
rx.setsockopt(socket.IPPROTO_IP, socket.IP_ADD_MEMBERSHIP, mreq)   # triggers an IGMP report
data, addr = rx.recvfrom(2048)

# Sender
tx = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
tx.setsockopt(socket.IPPROTO_IP, socket.IP_MULTICAST_TTL, 4)                  # hop scope
tx.setsockopt(socket.IPPROTO_IP, socket.IP_MULTICAST_IF, socket.inet_aton("192.168.1.10"))
tx.sendto(b"cyclic data", (GROUP, PORT))
```

```mermaid
flowchart LR
    P["Producer 192.168.1.30 sends to 239.192.1.5:2222"] --> SW["Switch with IGMP snooping"]
    SW -->|"member port"| C1["Consumer A joined 239.192.1.5"]
    SW -->|"member port"| C2["Consumer B joined 239.192.1.5"]
    SW -.->|"no member: not forwarded"| D["Device C not a member"]
    Q["IGMP querier"] -->|"General Query"| SW
    C1 -->|"IGMP Report"| SW
    C2 -->|"IGMP Report"| SW
```

#### Choosing Between Unicast, Multicast, and Broadcast

| Pattern | Use when | Cost |
| --- | --- | --- |
| Unicast | One consumer, or consumers have different data needs | One copy per consumer, so bandwidth scales with consumer count |
| Multicast | Several consumers need the **same** data (produced/consumed model) | Needs snooping and querier configuration. Group management and troubleshooting are more complex |
| Broadcast | Discovery on an unconfigured segment, DHCP | Interrupts every host. Confined to the VLAN. Use sparingly |

### Fragmentation and MTU

When a UDP datagram plus headers exceeds the link MTU, the sender fragments it at the IP layer (IPv4, or IPv6 source fragmentation). Only the **first fragment** carries the UDP header. Reassembly happens at the destination. Loss of **any** fragment discards the **entire** datagram, since UDP does not retransmit.

If the per-fragment loss probability is $p$ and the datagram needs $k$ fragments, the probability the datagram arrives is:

$$P_{deliver}=(1-p)^{k}$$

**Example**: With $p=1\%$, a datagram that needs 3 fragments is delivered with probability $0.99^{3}\approx97.0\%$, so the effective datagram loss is about 3% instead of 1%.

Maximum unfragmented UDP payload on a standard 1500-byte MTU:

$$P_{max}=1500-20-8=1472\ \text{bytes (IPv4)}\qquad P_{max}=1500-40-8=1452\ \text{bytes (IPv6)}$$

Smaller values apply across tunnels and VPNs because encapsulation consumes MTU. The IPv6 minimum link MTU is 1280 bytes, so a conservative IPv6 payload limit is 1232 bytes.

**Fragmentation problems in OT:**

- Fragmented datagrams are frequently **dropped by firewalls** that cannot inspect non-initial fragments, and by switches or routers applying ACLs (non-initial fragments lack port numbers).
- Fragment reassembly consumes memory, so fragment floods are a denial-of-service vector.
- Many embedded devices do not reassemble fragments or limit them to small totals.
- Fragments of different datagrams must be distinguished by the IP Identification field. At very high rates, ID wrap can corrupt reassembly (RFC 4963).

**Design rule**: Keep each UDP datagram within a single frame (payload at or below about 1400 bytes is a common safe choice), and let the application layer split large transfers into separately numbered messages.

Test path MTU behavior with DF-set probes (UDP-based tools do not receive "Fragmentation Needed" messages unless the socket sets Don't Fragment):

```bash
ping -M do -s 1472 192.168.10.20          # Linux: test for 1500 byte path
tracepath 192.168.10.20                   # reports discovered pmtu per hop
```

### Reliability Is the Application's Job

Because UDP offers nothing, protocols built on it add what they need, and only what they need.

| Need | Common application-layer technique | Industrial example |
| --- | --- | --- |
| Detect loss and reordering | **Sequence number** per stream (and per connection) | EtherNet/IP implicit I/O carries a 32-bit connected sequence count and a 16-bit sequence number in the CIP transport |
| Detect a dead peer | **Heartbeat / connection timeout** (a watchdog that expires after several missed cycles) | EtherNet/IP uses an RPI-based timeout multiplier (commonly 4, 8, 16 ... times the RPI). PROFINET and others define similar watchdog factors |
| Recover from loss | **Cyclic refresh**: the next cycle's data replaces the lost one, so retransmission is unnecessary | Cyclic I/O |
| Recover from loss when needed | **Timeout and retry** with idempotent requests, or ACK plus retransmission | TFTP, SNMP get requests, DNS, CoAP confirmable messages |
| Match reply to request | **Transaction identifier** | DNS ID, SNMP request-id, DCE/RPC call ID, CoAP token |
| Preserve ordering | Sequence numbers with discard of stale data | Time-critical streams where the newest value wins |
| Large transfers | Block numbers with acknowledgments (stop-and-wait or windowed) | TFTP firmware loading |
| Integrity beyond the checksum | CRC or message authentication in the payload | Many fieldbus-on-UDP protocols; DTLS for authentication |
| Rate control | Fixed cyclic period (the sender chooses a constant rate) | Cyclic I/O |

#### Receive-Side Sequence Handling

A consumer typically accepts a datagram only if its sequence number is newer than the last accepted one. Using 16-bit modular arithmetic:

$$\text{newer}(s_{new},s_{last}) \iff 0<(s_{new}-s_{last}) \bmod 2^{16}<2^{15}$$

**Example**: Stale-data rejection with a consumer-side watchdog (Python 3):

```python
import socket, struct, time

RPI = 0.010                     # requested packet interval: 10 ms
TIMEOUT_MULT = 4                # connection times out after 4 missed intervals
sock = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
sock.bind(("0.0.0.0", 2222))
sock.settimeout(RPI)

last_seq, last_rx = None, time.monotonic()
while True:
    try:
        data, _ = sock.recvfrom(1500)
        seq = struct.unpack(">H", data[:2])[0]
        if last_seq is not None and not (0 < ((seq - last_seq) & 0xFFFF) < 0x8000):
            continue                              # duplicate or reordered: discard
        if last_seq is not None and ((seq - last_seq) & 0xFFFF) > 1:
            print(f"lost {((seq - last_seq) & 0xFFFF) - 1} datagram(s)")
        last_seq, last_rx = seq, time.monotonic()
        # process data[2:] here
    except socket.timeout:
        pass
    if time.monotonic() - last_rx > RPI * TIMEOUT_MULT:
        print("connection timeout: apply fail-safe or hold-last-state")
        break
```

The timeout multiplier balances **nuisance trips** against **detection speed**. With $\text{RPI}=10\ \text{ms}$ and a multiplier of 4, a lost connection is detected after about 40 ms. The multiplier must be large enough that a short ring reconvergence or a few lost datagrams do not drop the connection, but small enough to meet the safety or process requirement.

#### Request/Response over UDP

A UDP client that needs an answer implements timeout and retry. A fixed retry interval risks synchronized retry storms, so retries should use **exponential backoff with jitter**:

$$T_{retry}(k)=\min\big(T_0\cdot 2^{k},\ T_{max}\big)\cdot(1+u),\qquad u\sim U(0,\ 0.25)$$

Retried requests should be **idempotent** (reading a register is, incrementing a counter is not), or the server must deduplicate by transaction ID. Non-idempotent operations over UDP require an explicit request/response protocol with duplicate suppression.

**Probability of end-to-end success.** With $n$ attempts and per-attempt success probability $q=(1-p)^{2}$ (request and reply both must arrive):

$$P_{success}=1-(1-q)^{n}$$

**Example**: $p=2\%$ loss each way gives $q\approx0.960$, and 3 attempts give $P_{success}=1-0.04^{3}\approx 99.994\%$.

### Industrial Use Cases

#### Cyclic I/O on IP: EtherNet/IP Implicit Messaging

EtherNet/IP uses **TCP port 44818** for explicit messaging (and UDP 44818 for discovery such as ListIdentity) and **UDP port 2222** for implicit (Class 0/1) I/O. A `Forward_Open` request, sent over TCP, establishes a connection with a **Requested Packet Interval (RPI)** and a **timeout multiplier**. After that, the producer sends I/O data over UDP either unicast or multicast.

- Data carried: a CIP sequence count plus the I/O payload, inside a Common Packet Format item.
- Multicast addresses for produced data are assigned from a configurable base (the CIP TCP/IP Interface Object defines multicast configuration attributes), and the multicast TTL is also configurable. Check the TTL when consumers sit behind a router.
- Loss tolerance: a missed packet is replaced by the next one. A connection fails only after the timeout multiplier elapses without a valid packet, and the consumer then applies its configured fault action.
- Design implications: IGMP snooping and a querier per VLAN, bounded multicast bandwidth, and consistent RPI choices.

```mermaid
sequenceDiagram
    participant O as Originator (scanner)
    participant T as Target (adapter)
    O->>T: TCP 44818: Forward_Open (RPI, timeout multiplier, connection IDs)
    T->>O: TCP 44818: Forward_Open response (connection established)
    loop Every RPI
        O->>T: UDP 2222: output data with sequence count
        T->>O: UDP 2222: input data with sequence count (unicast or multicast)
    end
    Note over O,T: Missing packets for RPI x multiplier causes connection timeout
```

#### PROFINET Acyclic and Discovery Services

PROFINET cyclic real-time (RT) and isochronous (IRT) data runs directly over Ethernet (EtherType `0x8892`) and does not use UDP. UDP appears in **acyclic** services, which use DCE/RPC over **UDP** for record data (read and write of parameters, alarms, and connection establishment), with the IO device's RPC endpoint on a dynamically assigned or well-known port (the endpoint mapper uses UDP 34964). Discovery and naming use **DCP** (Discovery and Configuration Protocol) over Layer 2 multicast, again without IP.

#### BACnet/IP

BACnet/IP carries BACnet messages in UDP datagrams, by default on **port 47808 (0xBAC0)**. Because BACnet depends on local broadcasts (Who-Is, I-Am) for discovery, devices on different IP subnets need a **BACnet Broadcast Management Device (BBMD)** that forwards broadcasts between subnets, or foreign-device registration. Broadcast load and BBMD configuration are the main design concerns in building automation networks.

#### OPC UA PubSub over UDP

OPC UA Part 14 defines a publish/subscribe model that maps to UDP multicast for low-latency distribution (a UADP message mapping over UDP, versus the broker-based MQTT and AMQP mappings). Publisher and subscriber exchange network messages containing dataset messages with sequence numbers, and subscribers handle loss and ordering. Compare with the client/server model of OPC UA, which uses TCP (`opc.tcp`).

#### Time Synchronization

| Protocol | Transport | Notes |
| --- | --- | --- |
| **NTP / SNTP** | UDP 123 | Millisecond-class accuracy on a LAN. Exchanges four timestamps in a client/server request and reply |
| **PTP (IEEE 1588)** | UDP 319 (event messages) and 320 (general messages) over IPv4/IPv6, or directly over Layer 2 (EtherType `0x88F7`) | Sub-microsecond accuracy requires hardware timestamping in NICs and switches. Uses multicast (`224.0.1.129` and others) |

For NTP the clock offset $\theta$ and round-trip delay $\delta$ come from four timestamps ($T_1$ client send, $T_2$ server receive, $T_3$ server send, $T_4$ client receive):

$$\theta=\frac{(T_2-T_1)+(T_3-T_4)}{2}\qquad \delta=(T_4-T_1)-(T_3-T_2)$$

These formulas assume symmetric path delay. Asymmetric delay appears directly as an error of half the asymmetry in $\theta$.

#### Network Management and Monitoring

| Protocol | Port | Pattern |
| --- | --- | --- |
| SNMP (v1, v2c, v3) | UDP 161 (agent), 162 (traps and informs) | Request/response with request-id, manager retries. Traps are fire-and-forget. Informs are acknowledged. Use SNMPv3 with authentication and encryption |
| Syslog | UDP 514 (classic) | One message per datagram, no delivery guarantee. Use TCP or TLS transport (RFC 5425) when log completeness matters |
| NetFlow / IPFIX / sFlow | UDP (collector ports vary: 2055, 4739, 6343) | Exporters stream flow records to a collector. Loss produces gaps in flow data |
| DHCP | UDP 67 (server) and 68 (client) | Client broadcasts DISCOVER before having an address. Relay agents forward across subnets |
| DNS | UDP 53 (TCP for large responses and zone transfers) | Short request/response. Falls back to TCP when the response is truncated |
| TFTP | UDP 69 | Stop-and-wait with block numbers. Used for firmware and configuration loading on some devices. Unauthenticated and unencrypted |

#### Voice, Video, and Streaming

RTP/RTCP over UDP carries IP camera streams, intercoms, and operator voice systems. The sender marks packets with **DSCP** (for example EF for voice) so QoS queues protect them, and the receiver uses a **jitter buffer** sized to absorb delay variation.

#### Vendor-Specific and Other UDP Protocols

Examples seen in plants: Modbus/UDP (a non-standard variant of Modbus TCP, uncommon and device specific), OPC Classic-era tools, device discovery protocols (SSDP and WS-Discovery on UDP 1900 and 3702, mDNS on 5353), and proprietary controller-to-controller data exchange on fixed UDP ports. Always check the vendor's documentation for ports, multicast groups, and cycle times.

#### Summary of Port Assignments

| Protocol / Service | UDP Port | Notes |
| --- | --- | --- |
| EtherNet/IP implicit I/O | 2222 | Explicit messaging uses TCP 44818. Discovery (ListIdentity) also uses UDP 44818 |
| PROFINET endpoint mapper (DCE/RPC) | 34964 | Cyclic RT is not UDP |
| BACnet/IP | 47808 | Default, configurable |
| DNS | 53 | TCP fallback |
| DHCP | 67, 68 | Broadcast-based |
| TFTP | 69 | Insecure |
| NTP | 123 |  |
| SNMP | 161, 162 |  |
| PTP | 319, 320 | Layer 2 transport also exists |
| Syslog | 514 |  |
| OPC UA PubSub | Configurable (4840 is the client/server TCP port) | Multicast group and port from configuration |
| mDNS / SSDP / WS-Discovery | 5353 / 1900 / 3702 | Discovery services, restrict in OT zones |

### UDP and Quality of Service

Because UDP has no congestion response, a UDP stream that exceeds available bandwidth causes queue overflow and loss for itself and for competing flows. In shared industrial networks:

1. **Mark** traffic with DSCP at the source or at the edge switch (for example, CS6/CS7 or EF for control and real-time, AF classes for monitoring, default or CS1 for bulk).
2. Place real-time UDP in a **strict-priority or high-weight queue** with a bounded rate (policing, so a misbehaving producer cannot starve other classes).
3. **Police or shape** bulk UDP such as backups, syslog bursts, and video.
4. Prevent multicast from entering access links that do not need it (IGMP snooping and per-port multicast limits).

Queue delay worst case for a high-priority datagram behind one lower-priority frame already in transmission on a link of rate $R$:

$$t_{block}=\frac{L_{max}\cdot 8}{R}$$

**Example**: A 1518-byte frame (plus 20 bytes preamble and gap) blocks for $1538\times8/10^8=123\ \mu s$ at 100 Mbit/s, and $12.3\ \mu s$ at 1 Gbit/s, per hop. Frame preemption (IEEE 802.1Qbu/802.3br) and TSN scheduling (802.1Qbv) reduce this where deployed. TSN support varies by product.

### Firewalls, NAT, and Stateful Inspection

UDP has no connection, so stateful devices track a **pseudo-session** keyed on the 5-tuple (source IP, source port, destination IP, destination port, protocol).

| Behavior | Consequence |
| --- | --- |
| A reply is allowed only if it matches a recent outbound datagram | Return traffic from a server that replies from a **different source port or address** is dropped |
| Idle timers are short for UDP (Linux conntrack: 30 s for unreplied flows, 120 s after traffic in both directions, per default; other products differ) | Slow periodic traffic (for example a 60 s heartbeat) can lose its state, and the first return datagram is dropped |
| Multicast and broadcast usually need **explicit rules** | Stateful tracking does not apply in the same way. Routing multicast across a firewall requires PIM or static multicast routing and a permit rule |
| NAT rewrites addresses and ports | Protocols that embed IP addresses or ports in the payload (some discovery and device-configuration protocols) break without an application-level gateway |
| Fragments lack port numbers (non-initial fragments) | ACLs on ports cannot match them. Some firewalls drop fragments entirely |

Design guidance: send a keepalive datagram at an interval **well below** the shortest idle timeout on the path, allow only the required source, destination, and port combinations, and test failover behavior of stateful firewall pairs.

### Linux and Embedded Configuration

**Socket buffers and drops.** A fast producer or a busy consumer can overflow the receive buffer. On Linux:

```bash
# Per-socket receive buffer limits (bytes); the application can request more with SO_RCVBUF
sysctl net.core.rmem_default net.core.rmem_max
sysctl -w net.core.rmem_max=4194304

# UDP statistics: look for receive errors and buffer errors
nstat -az UdpInDatagrams UdpInErrors UdpRcvbufErrors UdpSndbufErrors UdpNoPorts
netstat -su

# Per-socket queue depth and drops (Recv-Q, and drops field with -m)
ss -uamn
```

| Counter | Meaning |
| --- | --- |
| `UdpInDatagrams` | Datagrams delivered to applications |
| `UdpNoPorts` | Datagrams received for a port with no listener (ICMP Port Unreachable generated) |
| `UdpInErrors` | Receive errors, including checksum failures and buffer overflows |
| `UdpRcvbufErrors` | Datagrams dropped because the socket receive buffer was full (consumer too slow) |
| `UdpSndbufErrors` | Send buffer full |
| `UdpInCsumErrors` | Checksum failures |

A rising `UdpRcvbufErrors` count means the application is not reading fast enough or the buffer is too small, not that the network is dropping packets.

**Multicast and routing settings** (Linux):

```bash
ip maddr show dev eth0                                     # joined multicast groups
sysctl net.ipv4.igmp_max_memberships                       # default 20 groups per socket
sysctl net.ipv4.conf.all.rp_filter                         # strict reverse-path filtering can drop multicast from other subnets
cat /proc/net/igmp                                         # IGMP group state
```

**Embedded stacks.** Small stacks (for example lwIP) allocate fixed numbers of UDP protocol control blocks and receive queues at **compile time**. Verify the number of concurrent UDP sockets, the multicast group limit, whether fragments are reassembled, whether the UDP checksum is verified, and whether IGMP is implemented (including responses to queries). Behavior varies by vendor and firmware.

### Diagnostics and Analysis

#### Command-Line Tools

```bash
# Is a UDP port reachable? (UDP "open" is ambiguous, see note below)
nc -u -v -z -w 2 192.168.10.20 2222

# Listening UDP sockets and owning processes
ss -ulpn

# Send and receive test datagrams
echo "test" | nc -u -w1 192.168.10.20 5000
nc -u -l 5000

# Capture UDP, one port, multicast group
tcpdump -n -e -i eth0 udp port 2222
tcpdump -n -i eth0 'udp and dst net 239.192.0.0/16'
tcpdump -n -i eth0 igmp
```

```plaintext
PS C:\> Get-NetUDPEndpoint -LocalPort 2222         # listening UDP endpoints (Windows)
PS C:\> netstat -ano -p UDP
```

**UDP port state is ambiguous.** A TCP connection attempt gives a definitive answer (SYN-ACK or RST). With UDP, silence can mean an open port that did not respond, a port filtered by a firewall, or a lost packet, while an **ICMP Port Unreachable** reply confirms the port is closed. Port scanners use protocol-specific probes to elicit responses. On live control networks, avoid UDP scanning because fragile embedded stacks may misbehave.

#### Wireshark Display Filters

| Filter | Shows |
| --- | --- |
| `udp` | All UDP |
| `udp.port == 2222` | Source or destination port 2222 |
| `udp.length < 20` | Very short datagrams |
| `udp.checksum.status == "Bad"` | Failed checksums (beware checksum offload artifacts on the capturing host) |
| `ip.dst == 239.192.1.5` | A multicast group's traffic |
| `ip.flags.mf == 1 or ip.frag_offset > 0` | Fragments |
| `igmp` | Membership reports, queries, leaves |
| `icmp.type == 3 && icmp.code == 3` | Port Unreachable responses |
| `udp.stream eq 4` | One 5-tuple flow |
| `cip && udp.port == 2222` | EtherNet/IP implicit I/O (dissector availability depends on version) |
| `frame.time_delta_displayed > 0.015` | Gaps greater than 15 ms between displayed frames (for example in a filtered 10 ms stream) |

Statistics useful for cyclic UDP: **Statistics > Conversations** (rate and bytes), **Statistics > I/O Graphs** (packets per interval, which reveals jitter and gaps), and **Statistics > Flow Graph**.

**Example**: Compute inter-arrival jitter and loss for a cyclic stream from a capture (Python 3 with Scapy). The 16-bit sequence number location depends on the protocol, and the script assumes it occupies the first two payload bytes.

```python
from scapy.all import rdpcap, UDP, IP
import statistics as st

pkts = [p for p in rdpcap("cyclic.pcap") if UDP in p and p[UDP].dport == 2222]
times = [float(p.time) for p in pkts]
seqs = [int.from_bytes(bytes(p[UDP].payload)[:2], "big") for p in pkts]

deltas = [(b - a) * 1000 for a, b in zip(times, times[1:])]           # ms
lost = sum(((b - a) & 0xFFFF) - 1 for a, b in zip(seqs, seqs[1:]) if 0 < ((b - a) & 0xFFFF) < 0x8000)
print(f"packets={len(pkts)}  mean={st.mean(deltas):.3f} ms  stdev={st.pstdev(deltas):.3f} ms  "
      f"min={min(deltas):.3f}  max={max(deltas):.3f}  lost={lost}")
```

**Output** (illustrative):

```plaintext
packets=5990  mean=10.002 ms  stdev=0.184 ms  min=9.412  max=14.806  lost=3
```

A maximum inter-arrival well beyond the period (14.8 ms for a 10 ms stream) shows queueing or producer jitter. Compare the maximum against the consumer's timeout (RPI multiplied by the multiplier), not against the average. Because the capture point's own clock and mirror-port behavior add timestamp noise, use hardware-timestamped captures or capture at the consumer when precision matters.

#### Troubleshooting Table

| Symptom | Likely causes | Checks |
| --- | --- | --- |
| Consumer receives nothing, producer is sending | Wrong VLAN, firewall rule, group not joined, no IGMP querier, wrong destination address or port | Capture on both sides, `ip maddr`, switch IGMP table, querier status |
| Multicast works on one switch but not across the ring or uplink | Snooping not enabled on every switch, no router-port or querier on the path, group map overlaps | Verify snooping and querier per VLAN on all switches, review MLD/IGMP table |
| Multicast stops after a few minutes | Membership timeout because the querier disappeared or queries are filtered | Check querier election and the query interval |
| Multicast floods all ports | No IGMP snooping, groups mapping to reserved MACs such as `01:00:5E:00:00:xx`, or an unknown-multicast flooding policy | Switch multicast table, change group address, enable snooping |
| Multicast reaches local subnet but not other zones | TTL 1, no multicast routing (PIM), RPF check failure, firewall rule missing | Check TTL in capture, `rp_filter`, PIM or static mroute configuration |
| Sporadic gaps in cyclic data | Queue overflow, microbursts, CPU load on device, ring reconvergence, noise | Sequence gaps in capture, switch discard counters, topology-change logs |
| Larger datagrams missing, small ones arrive | Fragmentation dropped by firewall or device, path MTU smaller than datagram | Fragments in capture, `ping -M do -s`, reduce payload below the MTU |
| `UdpRcvbufErrors` increasing | Consumer slow, receive buffer too small | Increase `SO_RCVBUF`, profile the application, pin to a CPU |
| Request/response works for a while, then replies drop | Firewall or NAT UDP idle timeout, reply from a different source port | Compare idle interval with timeout, send keepalives, inspect reply source |
| `Port unreachable` replies | Nothing is listening, application not started, wrong port | `ss -ulpn` on the target, check the configured port |
| Duplicate datagrams | Redundant paths (PRP/HSR, by design), loops, flooding | Sequence numbers in capture, check topology |
| Device with small CPU slows or resets under multicast | Broadcast or multicast flood interrupting the device | Enable multicast filtering, confirm group membership of the port, rate-limit |
| Checksum errors on captures | Checksum offload on the capturing host (false positive), faulty NIC, memory error | Re-capture on a mirror port, disable offload on the capture NIC for testing |

```mermaid
flowchart TD
    A["UDP data not arriving"] --> B{"Producer actually transmitting? (capture at the source)"}
    B -- "No" --> B1["Application, socket binding, interface selection, multicast egress interface"]
    B -- "Yes" --> C{"Frames visible at the consumer's switch port?"}
    C -- "No" --> C1{"Unicast or multicast?"}
    C1 -- "Unicast" --> C2["Check VLAN, MAC table, ACL, firewall, routing"]
    C1 -- "Multicast" --> C3["IGMP snooping, querier, group join, TTL, multicast routing, RPF"]
    C -- "Yes" --> D{"Frames reach the consumer host or device?"}
    D -- "No" --> D1["Port counters, cabling, duplex, port security, storm control, rate limiting"]
    D -- "Yes" --> E{"Socket open on the right port and address?"}
    E -- "No" --> E1["ICMP Port Unreachable, bind address, application not started"]
    E -- "Yes" --> F{"UdpRcvbufErrors or checksum errors rising?"}
    F -- "Yes" --> F1["Increase buffers, reduce consumer load, check checksum handling"]
    F -- "No" --> G["Application-level validation: sequence, timeouts, payload format"]
```

### Security Considerations

| Threat | Mechanism | Mitigation |
| --- | --- | --- |
| **Source address spoofing** | No handshake means any host can forge the source address of a datagram | Ingress and egress filtering (BCP 38), anti-spoofing ACLs and port security, authenticated payloads |
| **Reflection and amplification** | Small spoofed request triggers a large response aimed at the victim (DNS, NTP, SNMP, SSDP, memcached, and others) | Restrict exposed UDP services to authorized sources, disable unused discovery services, rate-limit responses |
| **UDP flood** | High-rate datagrams exhaust device CPU or links | Rate limiting and policing, zone boundary filtering, storm control |
| **Unauthenticated command injection** | UDP-based control protocols without authentication accept forged datagrams | Segmentation, switch-level protections, authenticated protocols or **DTLS** (RFC 9147), IPsec |
| **Eavesdropping** | Plaintext payloads, multicast reaches many ports without snooping | Encryption (DTLS, IPsec, MACsec), multicast filtering |
| **Multicast abuse** | Rogue IGMP queriers or reports alter forwarding, unauthorized group joins | IGMP snooping with querier protection, port-level multicast limits and filters, 802.1X |
| **Fragment-based attacks** | Overlapping or excessive fragments evade filters or exhaust reassembly memory | Drop fragments at zone boundaries where unneeded, firmware patching, test devices |
| **Discovery exposure** | SSDP, mDNS, WS-Discovery, vendor discovery protocols reveal devices | Disable or filter at conduits |

UDP-based services should be reachable only from the zones that need them, consistent with IEC 62443 zone and conduit design, and unused UDP services on devices should be disabled.

### Design Best Practices

1. **Choose UDP deliberately**: use it for latency-sensitive, loss-tolerant, multicast, or self-recovering traffic. Choose TCP when reliable ordered delivery matters more than bounded latency, and Layer 2 protocols for deterministic hard real-time I/O.
2. **Keep each datagram within one frame**, and design the application message format to avoid IP fragmentation (payload at or below about 1400 bytes is a common safe limit).
3. **Add sequence numbers** to every stream so receivers detect loss, duplication, and reordering, and discard stale data.
4. **Implement a watchdog** on the consumer with a timeout of several cycle periods, and define the fail-safe state when it expires.
5. **Use idempotent requests** with timeouts, exponential backoff, and jitter for request/response protocols. Deduplicate non-idempotent operations by transaction ID.
6. **Configure multicast end to end**: IGMP snooping on every switch, one querier per VLAN, administratively scoped groups (`239.0.0.0/8`) with non-overlapping low 23 bits, appropriate TTL, and verified routing where multicast crosses zones.
7. **Budget bandwidth and rate**: compute aggregate cyclic load, bound it per VLAN and uplink, and police sources so one faulty producer cannot flood the network.
8. **Apply QoS consistently**: DSCP marking at the edge, priority queue with bounded rate for real-time UDP, and shaping for bulk UDP.
9. **Size socket buffers** to the burst size and consumer latency, and monitor `UdpRcvbufErrors`.
10. **Keep stateful paths alive**: send keepalives below the shortest firewall and NAT idle timeout, and verify behavior across firewall failover.
11. **Secure what matters**: authenticate and, where needed, encrypt control-relevant UDP (DTLS, IPsec, MACsec), restrict ports per conduit, and disable unused UDP services.
12. **Document every UDP flow**: producer, consumer(s), port, multicast group, period, payload size, timeout multiplier, and DSCP, and keep it with the firewall and switch configuration.
13. **Baseline at commissioning**: inter-arrival time distribution, loss, and counters, so deviations are recognizable later.
14. **Prefer passive capture** (SPAN or TAP) for analysis on live networks, and avoid UDP scanning of control devices.

**Conclusion**

UDP supplies only multiplexing and an optional checksum on top of IP, which is exactly why it fits industrial traffic that must be fast, periodic, or one-to-many. Its strengths are a small header, no startup latency, preserved message boundaries, and native multicast and broadcast. Its costs are silent loss, duplication, reordering, no congestion control, and no connection awareness, so reliable systems add sequence numbers, watchdog timers, idempotent retries, rate design, and authentication in the application layer. Successful deployments pair a well-defined message format with correct multicast and QoS configuration, datagram sizes that avoid fragmentation, firewall rules and keepalives that respect UDP's pseudo-state, and monitoring that measures gaps and jitter rather than averages.

**Related Topics**

- TCP operation, handshake, windowing, and retransmission
- IP multicast, IGMP, and MLD snooping design for industrial networks
- Quality of Service, DSCP marking, and queue design
- EtherNet/IP and CIP implicit messaging, RPI, and connection timeouts
- OPC UA PubSub and UADP message mapping
- PTP (IEEE 1588) and time synchronization architecture
- Datagram TLS (DTLS) and IPsec for securing UDP-based protocols
- Firewalls, NAT, and connection tracking in IEC 62443 zones and conduits
- Time-Sensitive Networking (IEEE 802.1Qbv, 802.1Qbu) and deterministic Ethernet
- SNMP, syslog, and flow export for network monitoring