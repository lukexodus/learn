## Computer Networking Fundamentals: TCP/IP, Routing, and DNS


### Overview

A network lets independent computing nodes exchange data. In Cyber-Physical Systems (CPS) and Industry 4.0, networking links sensors, controllers, gateways, edge servers, and cloud platforms into a single system whose behavior depends on communication latency, reliability, and security. Three foundations underpin nearly all of it:

- **TCP/IP** is the protocol suite that defines how data is addressed, packaged, delivered, and reliably reassembled.
- **Routing** is the process of choosing paths so packets cross multiple networks from source to destination.
- **DNS** (Domain Name System) maps human-readable names to addresses and other records, so services can be found without hard-coded IPs.

**Key Points**

- IP provides best-effort, connectionless delivery. Reliability, ordering, and congestion control are added by TCP, or deliberately omitted by UDP.
- Routers forward packets hop by hop using longest-prefix-match lookups in a forwarding table.
- DNS is a distributed, hierarchical, cached database. Its caching behavior directly affects failover speed and change propagation.
- Commands and defaults vary by operating system, distribution, and version. Examples assume a recent Linux system with `iproute2` and common network utilities.

### Networking in the CPS Stack

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 320" width="760" height="320" font-family="sans-serif" font-size="13">
<text x="380" y="24" text-anchor="middle" font-size="16" font-weight="bold">Network Tiers in an Industry 4.0 Plant (svg_diagram)</text>
<rect x="30" y="50" width="200" height="100" fill="#fff4e6" stroke="#e8590c" rx="6" />
<text x="130" y="76" text-anchor="middle" font-weight="bold">Field Level</text>
<text x="130" y="100" text-anchor="middle">Sensors, PLCs, drives</text>
<text x="130" y="120" text-anchor="middle">Fieldbus, Industrial Ethernet</text>
<rect x="280" y="50" width="200" height="100" fill="#e6fcf5" stroke="#0ca678" rx="6" />
<text x="380" y="76" text-anchor="middle" font-weight="bold">Plant / Edge Level</text>
<text x="380" y="100" text-anchor="middle">Switches, routers, gateways</text>
<text x="380" y="120" text-anchor="middle">VLANs, firewalls, local DNS</text>
<rect x="530" y="50" width="200" height="100" fill="#e8f0fe" stroke="#3b5bdb" rx="6" />
<text x="630" y="76" text-anchor="middle" font-weight="bold">Enterprise / Cloud</text>
<text x="630" y="100" text-anchor="middle">Data centers, WAN, internet</text>
<text x="630" y="120" text-anchor="middle">BGP, public DNS, TLS</text>
<line x1="230" y1="100" x2="280" y2="100" stroke="#333" stroke-width="2" />
<line x1="480" y1="100" x2="530" y2="100" stroke="#333" stroke-width="2" />
<rect x="30" y="190" width="700" height="90" fill="#f8f9fa" stroke="#495057" rx="6" />
<text x="380" y="218" text-anchor="middle" font-weight="bold">Design concerns</text>
<text x="380" y="243" text-anchor="middle">Latency and jitter | Reliability | Segmentation | Time sync | Security</text>
<text x="380" y="263" text-anchor="middle">Determinism decreases and reach increases from left to right</text>
</svg>

### Layered Models

Networking is organized into layers, each providing services to the layer above and relying on the one below. Two models are in common use.

| OSI layer | TCP/IP layer | Examples | Data unit |
| --- | --- | --- | --- |
| 7 Application | Application | HTTP, MQTT, OPC UA, DNS, SSH | Message |
| 6 Presentation | Application | TLS, encoding (JSON, CBOR) | Message |
| 5 Session | Application | Session management | Message |
| 4 Transport | Transport | TCP, UDP | Segment / Datagram |
| 3 Network | Internet | IP, ICMP | Packet |
| 2 Data Link | Link | Ethernet, Wi-Fi, PPP | Frame |
| 1 Physical | Link | Copper, fiber, radio | Bits |

The OSI model is a reference for reasoning and troubleshooting. The TCP/IP model describes how the internet is actually built.

#### Encapsulation

As data descends the stack, each layer adds its own header (and sometimes a trailer). The receiver reverses the process.

```mermaid
flowchart TB
    A[Application data: MQTT PUBLISH] --> B[TCP header + data = segment]
    B --> C[IP header + segment = packet]
    C --> D[Ethernet header + packet + FCS trailer = frame]
    D --> E[Bits on the wire]
```

The Maximum Transmission Unit (MTU) is the largest payload a link layer frame can carry (1500 bytes for standard Ethernet). Each layer's headers consume part of that budget, so the effective TCP payload per packet (Maximum Segment Size, MSS) is smaller than the MTU:

$$\text{MSS} = \text{MTU} - \text{IP header} - \text{TCP header}$$

With IPv4 and no options, $\text{MSS} = 1500 - 20 - 20 = 1460$ bytes.

### Link Layer Essentials

#### Ethernet, MAC Addresses, and Switching

Every network interface has a 48-bit Media Access Control (MAC) address. A switch learns which MAC address is reachable on which port by observing source addresses, then forwards frames only to the correct port. Unknown or broadcast destinations are flooded within the broadcast domain.

A **VLAN** (IEEE 802.1Q) partitions one physical switch into multiple logical broadcast domains by tagging frames with a 12-bit VLAN ID. Plants use VLANs to separate control traffic, engineering workstations, and IT networks.

#### ARP: Resolving IPv4 to MAC

To send to a neighbor on the same subnet, a host must know the neighbor's MAC address. The Address Resolution Protocol (ARP) broadcasts "who has 192.168.1.10?" and the owner replies with its MAC. IPv6 uses Neighbor Discovery (NDP) instead.

```bash
ip neigh show                      # ARP / neighbor cache
sudo arping -I eth0 192.168.1.10   # probe a neighbor (iputils-arping)
```

ARP has no authentication, so a local attacker can poison caches (ARP spoofing). Mitigations include switch features such as dynamic ARP inspection and port security, and network segmentation.

### The Internet Protocol (IP)

#### IPv4 Addressing

An IPv4 address is 32 bits, written as four decimal octets. A **prefix length** (CIDR notation) states how many leading bits identify the network. In `192.168.1.0/24`, the first 24 bits are the network and the remaining 8 bits identify hosts.

For a prefix length $p$, the number of addresses in the block is $2^{32-p}$. Two are conventionally unusable for hosts (network and broadcast addresses) in ordinary subnets, so:

$$\text{usable hosts} = 2^{32-p} - 2$$

| CIDR | Netmask | Addresses | Usable hosts |
| --- | --- | --- | --- |
| /24 | 255.255.255.0 | 256 | 254 |
| /25 | 255.255.255.128 | 128 | 126 |
| /26 | 255.255.255.192 | 64 | 62 |
| /30 | 255.255.255.252 | 4 | 2 |
| /31 | 255.255.255.254 | 2 | 2 (point-to-point, per RFC 3021) |

Reserved private ranges (RFC 1918) are not routed on the public internet:

| Range | CIDR |
| --- | --- |
| 10.0.0.0 to 10.255.255.255 | 10.0.0.0/8 |
| 172.16.0.0 to 172.31.255.255 | 172.16.0.0/12 |
| 192.168.0.0 to 192.168.255.255 | 192.168.0.0/16 |

Other special ranges include loopback (`127.0.0.0/8`), link-local (`169.254.0.0/16`), and carrier-grade NAT shared space (`100.64.0.0/10`).

#### Subnet Calculation in Python

```python
import ipaddress

net = ipaddress.ip_network("192.168.10.0/26")
print(net.network_address, net.broadcast_address)
print(net.netmask, net.num_addresses)
print(list(net.hosts())[:3])

ip = ipaddress.ip_address("192.168.10.70")
print(ip in net)

# Split a /24 into four /26 subnets
for sub in ipaddress.ip_network("192.168.10.0/24").subnets(new_prefix=26):
    print(sub)
```

**Output**

```text
192.168.10.0 192.168.10.63
255.255.255.192 64
[IPv4Address('192.168.10.1'), IPv4Address('192.168.10.2'), IPv4Address('192.168.10.3')]
False
192.168.10.0/26
192.168.10.64/26
192.168.10.128/26
192.168.10.192/26
```

A worked example: a host at `192.168.10.70/26` belongs to the block `192.168.10.64/26`, computed by a bitwise AND of the address with the netmask:

$$\text{network} = \text{address} \;\&\; \text{netmask}$$

```c
#include <stdint.h>
#include <stdio.h>

uint32_t network_of(uint32_t addr, uint32_t mask) { return addr & mask; }

int main(void) {
    uint32_t addr = (192u \<\< 24) | (168u << 16) | (10u << 8) | 70u;
    uint32_t mask = 0xFFFFFFC0u;                /* /26 */
    uint32_t net  = network_of(addr, mask);
    printf("%u.%u.%u.%u\n", net \>\> 24, (net >> 16) & 255, (net >> 8) & 255, net & 255);
    return 0;
}
```

**Output**

```text
192.168.10.64
```

#### The IPv4 Header

Key fields: version, header length, DSCP/ECN (traffic class), total length, identification, flags and fragment offset, **TTL** (time to live), protocol (6 = TCP, 17 = UDP, 1 = ICMP), header checksum, source address, and destination address.

The TTL is decremented by each router. When it reaches zero, the router discards the packet and returns an ICMP "Time Exceeded" message. This prevents routing loops from circulating packets forever, and it is the mechanism `traceroute` exploits.

**Fragmentation.** If a packet exceeds a link's MTU, IPv4 routers may fragment it unless the Don't Fragment (DF) flag is set. Path MTU Discovery relies on ICMP "Fragmentation Needed" messages, so blocking all ICMP at a firewall can cause hard-to-diagnose stalls. IPv6 routers never fragment. Only the source does.

#### IPv6

IPv6 uses 128-bit addresses, written in hexadecimal groups (`2001:db8::10`). The `::` abbreviates one run of zero groups.

| Feature | IPv4 | IPv6 |
| --- | --- | --- |
| Address size | 32 bits | 128 bits |
| Header | Variable, has checksum | Fixed 40 bytes, no checksum |
| Address resolution | ARP | Neighbor Discovery (ICMPv6) |
| Autoconfiguration | DHCP | SLAAC and DHCPv6 |
| Broadcast | Yes | No (multicast instead) |
| Fragmentation | Routers or source | Source only |

Common address types: global unicast (`2000::/3`), unique local (`fc00::/7`), link-local (`fe80::/10`), and multicast (`ff00::/8`). Constrained industrial devices increasingly use IPv6, including 6LoWPAN over low-power wireless links [Inference on adoption pace].

```python
import ipaddress
a = ipaddress.ip_address("2001:db8::10")
print(a.exploded, a.is_global, a.is_private)
```

#### ICMP

The Internet Control Message Protocol carries diagnostics and errors: echo request/reply (`ping`), destination unreachable, time exceeded, and fragmentation needed.

```bash
ping -c 4 192.168.1.1
traceroute -n 8.8.8.8          # or: tracepath, mtr -n 8.8.8.8
```

### Transport Layer: TCP and UDP

#### Ports and Sockets

A port (16 bits) identifies a service on a host. A connection is uniquely identified by the 5-tuple: protocol, source IP, source port, destination IP, destination port. Well-known industrial ports include Modbus/TCP (502), MQTT (1883, and 8883 for TLS), OPC UA (4840), and EtherNet/IP (44818 TCP, 2222 UDP). Port assignments are conventions, and deployments may differ.

#### UDP

User Datagram Protocol is connectionless and unreliable: no handshake, no retransmission, no ordering, and an 8-byte header. It suits low-latency or multicast traffic where late data is worthless, and protocols that build their own reliability (DNS, NTP, CoAP, RTP, many industrial real-time protocols).

```python
import socket

# Sender
s = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
s.sendto(b"temp=24.5", ("127.0.0.1", 9999))

# Receiver (run separately, before the sender)
r = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
r.bind(("127.0.0.1", 9999))
data, addr = r.recvfrom(1024)
print(data, addr[0])
```

#### TCP

Transmission Control Protocol provides a reliable, ordered, byte-stream service with flow control and congestion control.

**Connection establishment (three-way handshake):**

```mermaid
sequenceDiagram
    participant C as Client
    participant S as Server
    C->>S: SYN (seq=x)
    S->>C: SYN-ACK (seq=y, ack=x+1)
    C->>S: ACK (ack=y+1)
    Note over C,S: Connection ESTABLISHED
    C->>S: Data
    S->>C: ACK
    C->>S: FIN
    S->>C: ACK
    S->>C: FIN
    C->>S: ACK
```

**TCP mechanisms:**

| Mechanism | Purpose |
| --- | --- |
| Sequence numbers and ACKs | Ordering, loss detection |
| Retransmission timer, fast retransmit | Recover lost segments |
| Sliding window (receive window) | Flow control: do not overwhelm the receiver |
| Congestion window (cwnd) | Congestion control: do not overwhelm the network |
| Slow start, congestion avoidance | Probe available bandwidth |
| Checksum | Detect corruption |

Throughput is bounded by the window and round-trip time (RTT). With window size $W$ bytes:

$$\text{Throughput} \le \frac{W}{\text{RTT}}$$

The bandwidth-delay product $\text{BDP} = \text{bandwidth} \times \text{RTT}$ is the window needed to keep a link full. On long, high-latency links, small windows leave capacity unused.

A simplified estimate of steady-state throughput under random loss (the Mathis approximation) is:

$$\text{Throughput} \approx \frac{\text{MSS}}{\text{RTT}} \cdot \frac{C}{\sqrt{p}}$$

where $p$ is the packet loss probability and $C$ is a constant near 1.22 under its assumptions. It is an approximation, and real behavior depends on the congestion control algorithm [Inference for specific deployments].

**Connection teardown and states.** Each side closes independently with `FIN`. The side that closes first enters `TIME_WAIT` (commonly 60 seconds on Linux) to absorb stray segments. Many short-lived connections from one host can accumulate `TIME_WAIT` entries and exhaust ephemeral ports.

```bash
ss -tan state established          # active connections
ss -tan state time-wait | wc -l    # count TIME_WAIT sockets
ss -tin dst 192.168.1.10           # per-connection TCP internals (rtt, cwnd)
```

#### TCP Client and Server in Python

```python
# server.py
import socket

with socket.socket(socket.AF_INET, socket.SOCK_STREAM) as srv:
    srv.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEADDR, 1)
    srv.bind(("127.0.0.1", 9000))
    srv.listen()
    conn, addr = srv.accept()
    with conn:
        data = conn.recv(1024)
        conn.sendall(b"ACK:" + data)
```

```python
# client.py
import socket

with socket.create_connection(("127.0.0.1", 9000), timeout=3.0) as c:
    c.sendall(b"temp=24.5")
    print(c.recv(1024))
```

**Output** (client)

```text
b'ACK:temp=24.5'
```

**Important:** TCP is a byte stream with no message boundaries. One `send` may arrive as several `recv` results, and several sends may be merged into one. Applications must frame messages, for example with a length prefix:

```python
import struct

def send_msg(sock, payload: bytes):
    sock.sendall(struct.pack(">I", len(payload)) + payload)

def recv_exact(sock, n: int) -> bytes:
    buf = b""
    while len(buf) < n:
        chunk = sock.recv(n - len(buf))
        if not chunk:
            raise ConnectionError("peer closed")
        buf += chunk
    return buf

def recv_msg(sock) -> bytes:
    (length,) = struct.unpack(">I", recv_exact(sock, 4))
    return recv_exact(sock, length)
```

#### TCP Client in C

```c
#include <arpa/inet.h>
#include <netinet/in.h>
#include <stdio.h>
#include <string.h>
#include <sys/socket.h>
#include <unistd.h>

int main(void) {
    int fd = socket(AF_INET, SOCK_STREAM, 0);
    if (fd < 0) { perror("socket"); return 1; }

    struct sockaddr_in addr = { .sin_family = AF_INET, .sin_port = htons(9000) };
    inet_pton(AF_INET, "127.0.0.1", &addr.sin_addr);

    if (connect(fd, (struct sockaddr *)&addr, sizeof addr) < 0) {
        perror("connect"); close(fd); return 1;
    }
    const char *msg = "temp=24.5";
    send(fd, msg, strlen(msg), 0);

    char buf[64];
    ssize_t n = recv(fd, buf, sizeof buf - 1, 0);
    if (n > 0) { buf[n] = '\0'; printf("%s\n", buf); }
    close(fd);
    return 0;
}
```

Multi-byte integers on the wire use network byte order (big-endian), converted with `htons`, `htonl`, `ntohs`, and `ntohl`.

#### Choosing Between TCP and UDP

| Requirement | TCP | UDP |
| --- | --- | --- |
| Reliable, ordered delivery | Yes | No (application must add) |
| Low latency, no head-of-line blocking | No | Yes |
| Multicast or broadcast | No | Yes |
| Overhead | Higher | Lower |
| Typical CPS use | Modbus/TCP, OPC UA, MQTT, HTTP | Discovery, time sync, real-time I/O, telemetry streams |

TCP retransmission can cause head-of-line blocking: one lost segment delays all subsequent data until recovered. For control loops where fresh data matters more than complete data, this behavior can be harmful.

### Address Assignment and Related Services

#### DHCP

The Dynamic Host Configuration Protocol assigns IP address, netmask, gateway, DNS servers, and other options through a four-message exchange: Discover, Offer, Request, Acknowledge (DORA). Devices receive a **lease** that must be renewed. Industrial deployments often use static addressing or DHCP reservations for controllers so addresses do not change unexpectedly.

#### NAT

Network Address Translation rewrites addresses (and usually ports) as packets cross a boundary, letting many private hosts share one public address. NAT breaks end-to-end addressing, so inbound connections require port forwarding, and some protocols embedding addresses need helpers. NAT is not a security mechanism by itself. Stateful firewall rules provide the protection.

```bash
sudo nft list ruleset | grep -i nat        # inspect NAT rules (nftables)
```

### Routing

#### Forwarding versus Routing

**Forwarding** is the per-packet action of sending a packet out the correct interface. **Routing** is the control-plane process of building the table that forwarding consults.

Each entry in a routing table has a destination prefix, a next hop (or connected interface), an outgoing interface, and a metric. The router selects the entry with the **longest matching prefix**, and ties are broken by administrative preference and metric.

```bash
ip route show
```

```text
default via 192.168.1.1 dev eth0 proto dhcp metric 100
10.20.0.0/16 via 192.168.1.254 dev eth0
192.168.1.0/24 dev eth0 proto kernel scope link src 192.168.1.50
```

For destination `10.20.5.9`, the `/16` route matches and is more specific than `default` (`0.0.0.0/0`), so the packet goes to `192.168.1.254`.

#### Longest Prefix Match in Python

```python
import ipaddress

routes = [
    (ipaddress.ip_network("0.0.0.0/0"),       "192.168.1.1"),
    (ipaddress.ip_network("10.20.0.0/16"),    "192.168.1.254"),
    (ipaddress.ip_network("10.20.5.0/24"),    "192.168.1.77"),
]

def lookup(dst: str):
    ip = ipaddress.ip_address(dst)
    matches = [(n, nh) for n, nh in routes if ip in n]
    return max(matches, key=lambda m: m[0].prefixlen)

print(lookup("10.20.5.9"))
print(lookup("10.20.9.9"))
print(lookup("8.8.8.8"))
```

**Output**

```text
(IPv4Network('10.20.5.0/24'), '192.168.1.77')
(IPv4Network('10.20.0.0/16'), '192.168.1.254')
(IPv4Network('0.0.0.0/0'), '192.168.1.1')
```

Production routers use data structures such as tries or hardware TCAM rather than linear scans. Linear scan is shown for clarity.

#### Static versus Dynamic Routing

| Approach | Description | Fit |
| --- | --- | --- |
| Static | Administrator configures routes | Small, stable plant networks, default gateways |
| Dynamic | Routers exchange reachability using protocols | Larger or redundant networks |

Adding a static route on Linux:

```bash
sudo ip route add 10.20.0.0/16 via 192.168.1.254 dev eth0
sudo ip route del 10.20.0.0/16
sysctl net.ipv4.ip_forward           # 1 = host forwards packets between interfaces
```

Changes made with `ip route` are not persistent across reboots. Persistence is configured through the distribution's network manager (NetworkManager, systemd-networkd, netplan, or others).

#### Dynamic Routing Protocols

| Class | Protocols | Idea |
| --- | --- | --- |
| Interior Gateway Protocols (IGP), distance vector | RIP | Share distance to destinations with neighbors |
| IGP, link state | OSPF, IS-IS | Flood topology, each router runs shortest-path computation |
| Exterior Gateway Protocol (EGP), path vector | BGP | Exchange reachability between autonomous systems, policy-driven |

An **Autonomous System (AS)** is a network under one administrative policy, identified by an AS number.

Link-state protocols compute shortest paths with Dijkstra's algorithm over the topology graph, where edge weights are link costs. Distance-vector protocols use the Bellman-Ford recurrence:

$$d_x(y) = \min_{v \in \text{neighbors}(x)} \{\, c(x,v) + d_v(y) \,\}$$

Here $d_x(y)$ is the cost from node $x$ to destination $y$ and $c(x,v)$ is the link cost to neighbor $v$.

#### Shortest Path Example

```python
import heapq

def dijkstra(graph, src):
    dist = {n: float("inf") for n in graph}
    prev = {}
    dist[src] = 0
    pq = [(0, src)]
    while pq:
        d, u = heapq.heappop(pq)
        if d > dist[u]:
            continue
        for v, w in graph[u]:
            if d + w < dist[v]:
                dist[v] = d + w
                prev[v] = u
                heapq.heappush(pq, (dist[v], v))
    return dist, prev

topo = {
    "R1": [("R2", 1), ("R3", 4)],
    "R2": [("R1", 1), ("R3", 2), ("R4", 5)],
    "R3": [("R1", 4), ("R2", 2), ("R4", 1)],
    "R4": [("R2", 5), ("R3", 1)],
}
dist, prev = dijkstra(topo, "R1")
print(dist)

node, path = "R4", []
while node != "R1":
    path.append(node); node = prev[node]
print(["R1"] + path[::-1])
```

**Output**

```text
{'R1': 0, 'R2': 1, 'R3': 3, 'R4': 4}
['R1', 'R2', 'R3', 'R4']
```

```mermaid
flowchart LR
    R1((R1)) ---|1| R2((R2))
    R1 ---|4| R3((R3))
    R2 ---|2| R3
    R2 ---|5| R4((R4))
    R3 ---|1| R4
```

#### Convergence and Redundancy

**Convergence** is the time for all routers to agree on a consistent view after a topology change. Slow convergence causes transient loops or blackholes. For plant networks needing fast recovery, layer 2 redundancy protocols exist alongside routing: Rapid Spanning Tree (RSTP), Media Redundancy Protocol (MRP), Parallel Redundancy Protocol (PRP), and High-availability Seamless Redundancy (HSR). Recovery times vary by protocol, topology, and vendor implementation, so consult the specifications and test on the actual equipment [Unverified for specific products].

Gateway redundancy at the first hop uses protocols such as VRRP, which lets two routers share a virtual IP address.

#### Firewalls and Segmentation

Routers commonly enforce policy between segments. A **stateful firewall** tracks connections and permits return traffic automatically. The IEC 62443 series describes a zones-and-conduits model for industrial security, where traffic between zones passes through controlled conduits.

```bash
# Illustrative nftables policy: default-deny inbound, allow established, SSH from a management subnet
sudo nft add table inet filter
sudo nft add chain inet filter input '{ type filter hook input priority 0; policy drop; }'
sudo nft add rule inet filter input ct state established,related accept
sudo nft add rule inet filter input iif lo accept
sudo nft add rule inet filter input ip saddr 10.0.5.0/24 tcp dport 22 accept
```

Test firewall changes with console or out-of-band access available, since a wrong rule can lock out remote administration.

### The Domain Name System (DNS)

#### Purpose and Namespace

DNS translates names such as `plc1.line1.plant.example` to IP addresses (and stores other data). The namespace is a tree:

```mermaid
flowchart TD
    A[". (root)"] --> B[com]
    A --> C[org]
    A --> D[example]
    D --> E[plant.example]
    E --> F[plc1.line1.plant.example]
    E --> G[mqtt.plant.example]
```

Each dot-separated label is a level. A **zone** is a portion of the tree managed by one set of authoritative servers. A **fully qualified domain name (FQDN)** ends at the root (conceptually with a trailing dot).

#### DNS Roles

| Role | Function |
| --- | --- |
| Stub resolver | Client-side library (or `systemd-resolved`) that forwards queries |
| Recursive resolver | Does the work of resolving, caches answers |
| Authoritative server | Holds the definitive records for a zone |
| Root and TLD servers | Direct resolvers down the hierarchy |

#### Resolution Process

```mermaid
sequenceDiagram
    participant App as Application / stub resolver
    participant R as Recursive resolver
    participant Root as Root server
    participant TLD as TLD server
    participant Auth as Authoritative server
    App->>R: A record for mqtt.plant.example?
    R->>Root: mqtt.plant.example?
    Root-->>R: Referral to .example servers
    R->>TLD: mqtt.plant.example?
    TLD-->>R: Referral to plant.example servers
    R->>Auth: mqtt.plant.example?
    Auth-->>R: A 10.0.5.20, TTL 300
    R-->>App: 10.0.5.20 (cached for TTL)
```

If the recursive resolver already has a valid cached answer, it responds immediately without contacting other servers.

#### Common Record Types

| Type | Purpose | Example |
| --- | --- | --- |
| A | Name to IPv4 address | `mqtt IN A 10.0.5.20` |
| AAAA | Name to IPv6 address | `mqtt IN AAAA 2001:db8::20` |
| CNAME | Alias to another name | `historian IN CNAME db01` |
| MX | Mail exchanger | `IN MX 10 mail` |
| NS | Delegates a zone to name servers | `IN NS ns1` |
| SOA | Zone metadata (serial, refresh, retry, expire) | Start of authority |
| PTR | Address to name (reverse lookup) | `20.5.0.10.in-addr.arpa` |
| TXT | Arbitrary text (verification, SPF) | `"v=spf1 ..."` |
| SRV | Service location (host, port, priority) | `_mqtt._tcp` |

A CNAME cannot coexist with other record types at the same name, and it cannot be placed at the zone apex.

#### TTL and Caching

Each record carries a **time to live** in seconds. Resolvers cache answers for at most that time. A short TTL speeds failover and changes but increases query load. A long TTL reduces load but delays propagation. Negative answers (name does not exist) are also cached, with the duration controlled by the SOA record's negative caching field.

#### Querying DNS

```bash
dig mqtt.plant.example A +noall +answer
dig @8.8.8.8 example.com AAAA +short
dig +trace example.com               # follow delegation from the root
dig -x 10.0.5.20 +short              # reverse lookup
dig plant.example NS +short
getent hosts mqtt.plant.example      # uses the system's NSS order, like applications do
resolvectl status                    # systemd-resolved configuration
```

Sample output of the first command:

```text
mqtt.plant.example.  300  IN  A  10.0.5.20
```

`dig` queries DNS directly, whereas `getent hosts` follows the order configured in `/etc/nsswitch.conf` (which may consult `/etc/hosts`, mDNS, and DNS). When an application disagrees with `dig`, compare the two.

Local name resolution configuration:

```text
# /etc/hosts  (consulted before DNS on many systems, per nsswitch.conf)
127.0.0.1   localhost
10.0.5.20   mqtt.plant.example mqtt

# /etc/resolv.conf  (often managed by systemd-resolved or NetworkManager)
nameserver 10.0.5.2
search plant.example
```

The `search` line lets `ping mqtt` expand to `mqtt.plant.example`.

#### DNS Lookups in Python and C

```python
import socket

for fam, _, _, _, sockaddr in socket.getaddrinfo("localhost", 9000, type=socket.SOCK_STREAM):
    print(fam.name, sockaddr)
```

`getaddrinfo` returns both IPv4 and IPv6 results and is the recommended, protocol-independent interface.

```c
#include <netdb.h>
#include <stdio.h>
#include <string.h>
#include <sys/socket.h>
#include <arpa/inet.h>

int main(void) {
    struct addrinfo hints, *res, *p;
    memset(&hints, 0, sizeof hints);
    hints.ai_family = AF_UNSPEC;
    hints.ai_socktype = SOCK_STREAM;

    int rc = getaddrinfo("localhost", "9000", &hints, &res);
    if (rc != 0) { fprintf(stderr, "%s\n", gai_strerror(rc)); return 1; }

    for (p = res; p; p = p->ai_next) {
        char ip[INET6_ADDRSTRLEN];
        void *a = (p->ai_family == AF_INET)
            ? (void *)&((struct sockaddr_in  *)p->ai_addr)->sin_addr
            : (void *)&((struct sockaddr_in6 *)p->ai_addr)->sin6_addr;
        inet_ntop(p->ai_family, a, ip, sizeof ip);
        printf("%s\n", ip);
    }
    freeaddrinfo(res);
    return 0;
}
```

Standard `getaddrinfo` calls block. In event-driven services, use an asynchronous resolver or a worker thread so slow DNS does not stall real-time handling.

#### A Minimal Zone File

```text
$TTL 300
@   IN SOA ns1.plant.example. admin.plant.example. (
        2026092901 ; serial
        3600       ; refresh
        900        ; retry
        604800     ; expire
        300 )      ; negative-cache TTL

    IN NS   ns1.plant.example.
ns1 IN A    10.0.5.2
mqtt IN A   10.0.5.20
historian IN CNAME db01.plant.example.
db01 IN A   10.0.5.30
```

Names inside a zone file that end with a dot are absolute. Names without a trailing dot have the zone origin appended, which is a frequent source of misconfiguration.

#### DNS in Industrial Environments

- **Split-horizon DNS** serves different answers for internal and external clients, so internal names for controllers are not exposed publicly.
- **Local resolvers on plant networks** keep name resolution working if the WAN link fails. Devices should not depend on internet DNS for control-critical functions.
- **Hard-coded IPs versus names.** Names ease migration and failover, but add a dependency on DNS availability. Many control systems use static IPs or `/etc/hosts` for the most critical paths [Inference on common practice].
- **mDNS and DNS-SD** (`.local` names) allow zero-configuration discovery on a single link. They do not cross routers by default.
- **Service discovery** through SRV records or platform-specific registries supports dynamic gateway and broker locations.

#### DNS Security

| Threat or control | Description |
| --- | --- |
| Cache poisoning / spoofing | Forged responses inserted into a resolver cache. Mitigated by source port and query ID randomization, and DNSSEC. |
| DNSSEC | Signs records so validating resolvers can verify authenticity. It provides integrity, not confidentiality. |
| DNS over TLS (DoT) / HTTPS (DoH) | Encrypts client-to-resolver queries. |
| Amplification attacks | Small spoofed queries yield large responses aimed at a victim. Mitigate by restricting open recursion. |
| DNS tunneling / exfiltration | Data hidden in queries. Monitor unusual query volume or long names. |
| Dangling records | Stale records pointing at decommissioned resources enable takeover. |

Recursive resolvers should answer only trusted client networks, never the open internet.

### Putting It Together: What Happens on a Connection

Consider a gateway at `192.168.1.50/24` publishing to `mqtt.plant.example`, which lives on a different subnet.

```mermaid
sequenceDiagram
    participant G as Gateway 192.168.1.50
    participant D as DNS resolver
    participant R as Default router 192.168.1.1
    participant B as Broker 10.0.5.20
    G->>D: A record for mqtt.plant.example?
    D-->>G: 10.0.5.20
    Note over G: Not on local subnet, use default gateway
    G->>R: ARP: who has 192.168.1.1?
    R-->>G: ARP reply with MAC
    G->>R: TCP SYN to 10.0.5.20:1883 (via router MAC)
    R->>B: Forward SYN (TTL decremented)
    B-->>G: SYN-ACK (return route)
    G->>B: ACK, then MQTT CONNECT
```

Sequence of events:

1. The application calls `getaddrinfo`, which follows `nsswitch.conf` and queries the configured DNS resolver.
2. The IP stack compares the destination against the local prefix. It is not local, so the packet goes to the default gateway.
3. ARP resolves the gateway's MAC address.
4. The TCP three-way handshake runs through the router, which decrements TTL and forwards based on longest-prefix match.
5. The application protocol (for example MQTT, ideally over TLS) starts.

A failure at each step produces a distinct symptom, which makes the sequence a useful troubleshooting map.

### Troubleshooting Methodology

Work upward from the bottom of the stack, or divide the path in half and test at the midpoint.

| Symptom | Likely layer | Checks |
| --- | --- | --- |
| Link down, no carrier | Physical | `ip link`, `ethtool eth0`, cable, port LEDs |
| Cannot reach any host on subnet | Link / IP config | `ip addr`, `ip neigh`, VLAN, duplicate IP |
| Reaches subnet, not other networks | Routing | `ip route`, gateway reachability, `traceroute` |
| IP works, names fail | DNS | `dig`, `resolvectl`, `/etc/resolv.conf`, `getent hosts` |
| Ping works, TCP service fails | Transport / firewall | `ss -tlnp` on server, `nc -zv host port`, firewall rules |
| Connections work but slow or stall | MTU, loss, congestion | `ping -M do -s 1472 host`, `mtr`, `ss -ti` |
| Intermittent failures | Any | Packet capture, interface error counters |

```bash
ip -br addr                              # concise interface summary
ip -s link show eth0                     # error and drop counters
ping -c 3 192.168.1.1                    # gateway reachable?
ping -c 3 8.8.8.8                        # beyond the gateway?
dig example.com +short                   # DNS working?
nc -zv 10.0.5.20 1883                    # port open?
ping -M do -s 1472 10.0.5.20             # path MTU test (1472 + 28 = 1500)
sudo tcpdump -ni eth0 'host 10.0.5.20 and port 1883' -c 20
```

A packet capture is often the definitive evidence. For example, a stream of `SYN` packets with no reply suggests filtering or routing failure. An immediate `RST` means the host is reachable but nothing listens on the port.

Rules of thumb: verify one layer before blaming the next, change one variable at a time, and record baseline measurements (latency, loss, throughput) while the network is healthy so deviations are recognizable later.

### Performance Considerations for CPS

- **Latency** has propagation, transmission, queuing, and processing components. Transmission delay for a frame of $L$ bits on a link of rate $R$ is $L/R$.
- **Jitter** is variation in latency and is often more damaging to control loops than mean latency.
- **Loss** triggers TCP retransmissions, which increase latency unpredictably.
- **Time synchronization** across nodes uses NTP (millisecond-scale) or PTP/IEEE 1588 (sub-microsecond capable with hardware timestamping). Achievable accuracy depends on hardware and network support.
- **Time-Sensitive Networking (TSN)** is a set of IEEE 802.1 standards adding scheduled traffic, preemption, and redundancy to Ethernet for deterministic delivery. It requires TSN-capable switches, NICs, and configuration.
- **Quality of Service (QoS)** marks packets (DSCP) and prioritizes queues, but only helps if every device along the path honors the markings.
- Disabling Nagle's algorithm reduces small-message latency for TCP:

```python
import socket
s = socket.create_connection(("10.0.5.20", 1883), timeout=3)
s.setsockopt(socket.IPPROTO_TCP, socket.TCP_NODELAY, 1)
```

Whether to disable Nagle depends on the traffic pattern, since it trades higher packet counts for lower latency.

### Security Considerations

- **Segment networks** by function and criticality, and enforce policy at boundaries.
- **Default-deny** firewall rules with explicit allow lists for required flows.
- **Encrypt and authenticate** application traffic (TLS, SSH, VPN such as WireGuard or IPsec). Many legacy industrial protocols (for example plain Modbus/TCP) have no authentication or encryption, so protect them with network controls.
- **Disable unused services** and audit listening ports with `ss -tulpn`.
- **Harden name resolution**: restrict recursion, consider DNSSEC validation, and monitor for anomalous queries.
- **Time and address integrity**: guard against ARP spoofing, rogue DHCP servers (DHCP snooping), and rogue NTP sources.
- **Monitor** with flow records, passive industrial network monitoring, and centralized logging, remembering that active scanning can disrupt fragile legacy devices.

### Best Practices Summary

- Plan the address space and subnets with growth in mind, using documented CIDR blocks per zone.
- Prefer static addresses or DHCP reservations for infrastructure and controllers.
- Keep local DNS available inside the plant and set TTLs deliberately.
- Use TCP when reliable delivery matters and UDP when freshness or multicast matters, and frame messages explicitly over TCP.
- Set timeouts on every socket operation, and handle partial reads and writes.
- Use `getaddrinfo` for dual-stack readiness, and avoid embedding literal IPv4 assumptions.
- Keep routing simple where possible: static or single-area dynamic routing on small networks, with redundancy protocols tested for failover time.
- Segment, filter, and encrypt, and treat every conduit between zones as a control point.
- Measure baselines and capture packets rather than guessing during incidents.

**Conclusion**

TCP/IP, routing, and DNS form the connective infrastructure on which CPS and Industry 4.0 depend. IP addressing and subnetting define where devices live, routing determines how packets cross network boundaries, TCP and UDP shape reliability and latency, and DNS lets systems find each other by name. Understanding how these pieces interact, from a single ARP exchange to a full TLS-protected MQTT session across routed segments, allows engineers to design deterministic and secure plant networks and to diagnose failures methodically.

**Related Topics**

- Industrial Ethernet protocols: EtherNet/IP, PROFINET, EtherCAT, and Modbus/TCP
- Time-Sensitive Networking (TSN) and deterministic Ethernet
- Application protocols: MQTT, OPC UA, CoAP, and AMQP
- Wireless and low-power networking: Wi-Fi, 5G, LoRaWAN, and 6LoWPAN
- Network security: TLS, PKI, VPNs, and IEC 62443 zones and conduits
- Software-defined networking and network virtualization
- Time synchronization with NTP and PTP
- Network monitoring, flow analysis, and packet capture with Wireshark
- Load balancing and high availability: VRRP, anycast, and service meshes
- IPv6 deployment and transition mechanisms