## ARP, ICMP, and DHCP


### Overview and Motivation

Three small protocols do much of the "plumbing" that makes an IPv4 industrial network usable day to day.

- **ARP (Address Resolution Protocol, RFC 826)** maps an IPv4 address to the Ethernet MAC address needed to deliver a frame on the local link. It operates directly on Ethernet (EtherType `0x0806`), between Layer 2 and Layer 3.
- **ICMP (Internet Control Message Protocol, RFC 792)** carries diagnostics and error reports for IP, such as echo (ping), destination unreachable, and time exceeded. It is carried inside IP as protocol number 1.
- **DHCP (Dynamic Host Configuration Protocol, RFC 2131 and RFC 2132)** delivers an IP address, subnet mask, gateway, DNS and NTP servers, and other parameters to a client. It is an application-layer protocol over UDP (server port 67, client port 68).

Why they matter in industrial networks:

- **Commissioning**: A new controller, drive, or gateway usually becomes reachable through DHCP or BOOTP, static configuration, or a vendor discovery protocol, and the first sign of life is an ARP exchange and a ping.
- **Availability**: A stale ARP entry, a blocked ICMP message, or an unavailable DHCP server can each silently stop communication with a healthy device.
- **Security**: All three are unauthenticated by design and are common attack vectors (ARP spoofing, rogue DHCP servers, ICMP redirects and reconnaissance).
- **Troubleshooting**: Most "device unreachable" investigations reduce to reading ARP tables, ping and traceroute results, and DHCP lease records.

**Key Points**

- Real-time cyclic protocols that run directly on Ethernet (for example PROFINET RT/IRT, EtherCAT, POWERLINK) do not use IP, ARP, ICMP, or DHCP for their cyclic data. These three protocols matter for the IP-based parts of the plant: engineering access, SCADA and OPC UA links, Modbus/TCP, MQTT, web and diagnostic interfaces, and time and name services.
- Device behavior differs significantly between vendors (ARP timers, ICMP handling priority, DHCP client features). Verify against product documentation.

### Where the Protocols Sit

| Protocol | Layer | Encapsulation | Identifier |
| --- | --- | --- | --- |
| ARP | Between L2 and L3 | Directly in an Ethernet frame | EtherType `0x0806` |
| ICMP | L3 (companion of IP) | Inside an IPv4 packet | IP protocol number 1 |
| DHCP | L7 | UDP, then IPv4, then Ethernet | UDP ports 67 (server/relay) and 68 (client) |

### ARP

#### Purpose and Basic Operation

IP packets are delivered on a LAN inside Ethernet frames addressed by MAC. A host that wants to send an IP packet to a neighbor on the same subnet knows only the neighbor's IP address, so it asks: "Who has 10.10.1.20? Tell 10.10.1.5."

1. The host decides whether the destination is **on-link** by comparing the destination address with its own subnet using the subnet mask. If it is not on-link, the host resolves the MAC of its **default gateway** instead and keeps the final destination IP in the IP header.
2. The host checks its **ARP cache**. If an entry exists, it uses it.
3. Otherwise it sends an **ARP request** as an Ethernet broadcast (`ff:ff:ff:ff:ff:ff`).
4. The owner of the target IP replies with a unicast **ARP reply** containing its MAC.
5. The sender stores the mapping in its cache and transmits the queued packet.

**Example**: on-link decision for host `10.10.3.10/24` sending to `10.10.1.20`

- Host network: `10.10.3.10 AND 255.255.255.0 = 10.10.3.0`
- Destination network: `10.10.1.20 AND 255.255.255.0 = 10.10.1.0`
- The networks differ, so the host sends an ARP request for its gateway (for example `10.10.3.1`) and addresses the Ethernet frame to the gateway's MAC while the IP destination remains `10.10.1.20`.

```mermaid
sequenceDiagram
    participant A as Host A 10.10.1.5
    participant SW as Switch
    participant B as Host B 10.10.1.20
    participant C as Host C 10.10.1.30
    A->>SW: ARP request broadcast, who has 10.10.1.20, tell 10.10.1.5
    SW->>B: Broadcast flooded within the VLAN
    SW->>C: Broadcast flooded within the VLAN
    Note over C: Not the target, ignores the request
    B->>A: ARP reply unicast, 10.10.1.20 is at B MAC
    Note over A: Cache entry created, queued packet is sent
    A->>B: IP packet, destination MAC is B MAC
```

#### ARP Packet Format (IPv4 over Ethernet)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 680 305" width="680" height="305" font-family="monospace" font-size="12">
<rect width="680" height="305" fill="#ffffff" />
<text x="340" y="20" text-anchor="middle" font-weight="bold" fill="#111111">ARP Packet, IPv4 over Ethernet, 28 bytes (svg_diagram)</text>
<text x="20" y="36" fill="#555555" font-size="11">bit 0</text>
<text x="660" y="36" text-anchor="end" fill="#555555" font-size="11">bit 31</text>
<rect x="20" y="42" width="320" height="32" fill="#dbeafe" stroke="#1e3a8a" />
<text x="180" y="63" text-anchor="middle" fill="#111111">Hardware Type (16) = 1</text>
<rect x="340" y="42" width="320" height="32" fill="#dcfce7" stroke="#14532d" />
<text x="500" y="63" text-anchor="middle" fill="#111111">Protocol Type (16) = 0x0800</text>
<rect x="20" y="74" width="160" height="32" fill="#fef9c3" stroke="#713f12" />
<text x="100" y="95" text-anchor="middle" fill="#111111">HLEN (8) = 6</text>
<rect x="180" y="74" width="160" height="32" fill="#fae8ff" stroke="#581c87" />
<text x="260" y="95" text-anchor="middle" fill="#111111">PLEN (8) = 4</text>
<rect x="340" y="74" width="320" height="32" fill="#ffedd5" stroke="#7c2d12" />
<text x="500" y="95" text-anchor="middle" fill="#111111">Operation (16): 1 req, 2 reply</text>
<rect x="20" y="106" width="640" height="32" fill="#e0f2fe" stroke="#0c4a6e" />
<text x="340" y="127" text-anchor="middle" fill="#111111">Sender Hardware Address, bytes 0-3</text>
<rect x="20" y="138" width="320" height="32" fill="#e0f2fe" stroke="#0c4a6e" />
<text x="180" y="159" text-anchor="middle" fill="#111111">Sender HW Address, bytes 4-5</text>
<rect x="340" y="138" width="320" height="32" fill="#ccfbf1" stroke="#134e4a" />
<text x="500" y="159" text-anchor="middle" fill="#111111">Sender IP Address, bytes 0-1</text>
<rect x="20" y="170" width="320" height="32" fill="#ccfbf1" stroke="#134e4a" />
<text x="180" y="191" text-anchor="middle" fill="#111111">Sender IP Address, bytes 2-3</text>
<rect x="340" y="170" width="320" height="32" fill="#fee2e2" stroke="#7f1d1d" />
<text x="500" y="191" text-anchor="middle" fill="#111111">Target HW Address, bytes 0-1</text>
<rect x="20" y="202" width="640" height="32" fill="#fee2e2" stroke="#7f1d1d" />
<text x="340" y="223" text-anchor="middle" fill="#111111">Target Hardware Address, bytes 2-5</text>
<rect x="20" y="234" width="640" height="32" fill="#f1f5f9" stroke="#334155" />
<text x="340" y="255" text-anchor="middle" fill="#111111">Target Protocol (IP) Address, 4 bytes</text>
<text x="340" y="290" text-anchor="middle" fill="#333333">2 + 2 + 1 + 1 + 2 + 6 + 4 + 6 + 4 = 28 bytes</text>
</svg>

| Field | Size | Meaning |
| --- | --- | --- |
| Hardware Type | 2 bytes | 1 for Ethernet |
| Protocol Type | 2 bytes | `0x0800` for IPv4 |
| HLEN / PLEN | 1 byte each | Hardware address length (6) and protocol address length (4) |
| Operation | 2 bytes | 1 request, 2 reply (3 and 4 are RARP request and reply, historical) |
| Sender HW / IP | 6 + 4 bytes | Sender MAC and IPv4 address |
| Target HW / IP | 6 + 4 bytes | Target MAC (zeros in a request) and target IPv4 address |

The ARP payload is 28 bytes. Ethernet requires at least 46 bytes of payload, so the frame is padded: $14 + 46 + 4 = 64$ bytes on the wire (header, padded payload, FCS), or 84 bytes including the 8-byte preamble and 12-byte inter-frame gap.

**Example**: building and parsing an ARP request in Python (no privileges needed, since it only constructs bytes)

```python
import socket
import struct

def mac_bytes(mac):
    return bytes.fromhex(mac.replace(":", ""))

def fmt_mac(b):
    return ":".join(f"{x:02x}" for x in b)

def build_arp_request(src_mac, src_ip, target_ip):
    eth = mac_bytes("ff:ff:ff:ff:ff:ff") + mac_bytes(src_mac) + struct.pack(">H", 0x0806)
    arp = struct.pack(">HHBBH", 1, 0x0800, 6, 4, 1)      # htype, ptype, hlen, plen, op=request
    arp += mac_bytes(src_mac) + socket.inet_aton(src_ip)  # sender MAC and IP
    arp += b"\x00" * 6 + socket.inet_aton(target_ip)      # target MAC unknown, target IP
    return eth + arp

def parse_arp(frame):
    htype, ptype, hlen, plen, op = struct.unpack(">HHBBH", frame[14:22])
    sha, spa, tha, tpa = frame[22:28], frame[28:32], frame[32:38], frame[38:42]
    return (f"op={op} sender={fmt_mac(sha)}/{socket.inet_ntoa(spa)} "
            f"target={fmt_mac(tha)}/{socket.inet_ntoa(tpa)}")

frame = build_arp_request("00:1a:2b:3c:4d:5e", "10.10.1.5", "10.10.1.20")
print(len(frame), "bytes before padding")
print(frame.hex(" "))
print(parse_arp(frame))
```

**Output**

```text
42 bytes before padding
ff ff ff ff ff ff 00 1a 2b 3c 4d 5e 08 06 00 01 08 00 06 04 00 01 00 1a 2b 3c 4d 5e 0a 0a 01 05 00 00 00 00 00 00 0a 0a 01 14
op=1 sender=00:1a:2b:3c:4d:5e/10.10.1.5 target=00:00:00:00:00:00/10.10.1.20
```

#### ARP Cache Behavior

Each host and router keeps a per-interface cache of IP-to-MAC mappings with aging.

| Aspect | Typical behavior (platform dependent) |
| --- | --- |
| Linux | Neighbor states REACHABLE, STALE, DELAY, PROBE, FAILED, PERMANENT; base reachable time commonly 30 s; stale entries are re-verified with a unicast probe when used |
| Windows | Reachable time randomized around 15 to 45 s |
| Many routers and L3 switches | Longer timeouts (for example 4 hours on some enterprise platforms) |
| Embedded PLC and I/O stacks | Vendor specific; cache size may be small, and entries may be aged aggressively or never refreshed [Unverified: check per product] |

Consequences for industrial operation:

- The **first packet** to a new or expired neighbor waits for ARP resolution. This adds a small delay and, if the neighbor is unreachable, retries and a failed connection attempt.
- A **device replacement** (new MAC, same IP) leaves other hosts and routers with a stale mapping until the entry ages out or the new device announces itself with a gratuitous ARP.
- A **failover** of redundant gateways or redundant controllers relies on gratuitous ARP (or reset of caches) so peers learn the new MAC quickly.
- After a Layer 2 topology change in a ring, switches flush their MAC tables, and traffic is flooded until MACs are relearned. Hosts do not need to re-ARP unless their cache expired.

#### Special ARP Uses

| Use | Description |
| --- | --- |
| **Gratuitous ARP** | A host announces its own IP-to-MAC mapping (sender IP equals target IP), updating neighbors' caches. Used after address changes and gateway failover. |
| **ARP probe** (RFC 5227) | Sent before using an address, with sender IP `0.0.0.0` and target IP equal to the candidate. Any reply, or another host's probe for the same address, signals a conflict. |
| **ARP announcement** (RFC 5227) | Sent after a successful probe to claim the address. |
| **Proxy ARP** | A router answers ARP for addresses that are not on the local link, hiding routing from hosts. It masks mask and gateway misconfiguration and is usually disabled in managed designs. |
| **RARP** (RFC 903) | Historical reverse resolution (MAC to IP); replaced by BOOTP and DHCP. |

RFC 5227 address conflict detection defaults: 3 probes spaced 1 to 2 seconds apart (`PROBE_NUM` = 3, `PROBE_MIN` = 1 s, `PROBE_MAX` = 2 s), then 2 announcements 2 seconds apart (`ANNOUNCE_NUM` = 2, `ANNOUNCE_INTERVAL` = 2 s). The address is therefore usable after roughly 7 to 9 seconds when the full sequence is used. Many DHCP clients use a shortened version of this check.

#### ARP Broadcast Load

ARP requests are broadcast, so every device in the VLAN receives them. Bandwidth is rarely an issue, but host CPU interrupts can matter for small devices.

**Example**: 1000 devices in one VLAN, each refreshing one neighbor every 30 seconds

- Rate: $1000 / 30 \approx 33.3$ requests per second
- Wire load: $33.3 \times 84 \times 8 \approx 22{,}400$ bit/s, about 22 kbit/s, negligible on 100 Mbit/s
- Each device still receives and inspects about 33 broadcasts per second. Scanners, misbehaving devices, or loops can raise this to thousands per second, which can overload constrained embedded stacks even though link bandwidth is fine.

This is one reason to keep broadcast domains small (for example one VLAN per cell) and to use storm control on access ports.

#### ARP Security

ARP has no authentication. Any host can send a reply, solicited or not, and most stacks accept it.

| Attack | Effect | Mitigations |
| --- | --- | --- |
| **ARP spoofing / cache poisoning** | Attacker maps the gateway or a controller IP to its own MAC to eavesdrop or alter traffic (man-in-the-middle on Modbus/TCP, OPC UA without security, and similar cleartext protocols) | Dynamic ARP Inspection (DAI) on switches, static ARP entries on critical links, port security, private VLANs, encrypted and authenticated application protocols |
| **ARP flooding** | Exhausts ARP or MAC tables, degrades devices | Storm control, ARP rate limiting, MAC table limits per port |
| **Duplicate-IP denial of service** | A host claims another host's address, causing conflict and outage | ARP inspection with trusted bindings, monitoring for conflict messages |
| **Reconnaissance** | ARP sweeps map every live host on the segment | Network segmentation, monitoring (for example arpwatch-style tools) |

**Key Points**

- **Dynamic ARP Inspection** validates ARP packets against a trusted IP-to-MAC binding table, normally built by DHCP snooping. Statically addressed industrial devices have no DHCP binding, so DAI would drop their ARP packets unless static bindings or an ARP ACL entry exist for them. Plan this before enabling DAI on an OT VLAN.
- Static ARP entries defend against poisoning but add maintenance burden and break when a device is replaced.
- Application-layer authentication and encryption (OPC UA security modes, TLS) are the durable defense against a successful man-in-the-middle, because Layer 2 defenses can be bypassed by an attacker with physical access.

#### ARP Commands and Filters

```bash
# Linux
ip neigh show                       # neighbor (ARP) table with states
ip neigh flush dev eth0             # clear entries on an interface
arping -I eth0 -c 3 10.10.1.20      # ARP-level reachability test, works even if ICMP is blocked
arping -D -I eth0 -c 3 10.10.1.50   # duplicate address detection for a candidate address

# Windows
arp -a                              # show ARP cache
arp -d *                            # clear cache
arp -s 10.10.1.20 00-1a-2b-3c-4d-5e # add a static entry
```

Wireshark display filters: `arp`, `arp.opcode == 1` (requests), `arp.opcode == 2` (replies), `arp.duplicate-address-detected` (conflict flag), `arp.src.proto_ipv4 == arp.dst.proto_ipv4` (gratuitous ARP).

### ICMP

#### Purpose and Message Format

ICMP reports errors and provides simple query services. It is not a transport protocol, and applications do not normally exchange data over it. It rides inside IPv4 with protocol number 1.

Every ICMP message begins with:

| Field | Size | Meaning |
| --- | --- | --- |
| Type | 1 byte | Message category |
| Code | 1 byte | Sub-type within the category |
| Checksum | 2 bytes | 16-bit one's complement checksum over the whole ICMP message |
| Rest of header | 4 bytes | Depends on type (for echo: identifier and sequence number) |
| Data | variable | For errors: the original IP header plus at least the first 8 bytes of the offending datagram (RFC 792); for echo: payload returned unchanged |

#### Common Message Types

| Type | Name | Notes |
| --- | --- | --- |
| 0 | Echo Reply | Response to ping |
| 3 | Destination Unreachable | Codes: 0 network, 1 host, 2 protocol, 3 port, 4 fragmentation needed and DF set, 13 administratively prohibited |
| 5 | Redirect | Router tells a host about a better first hop; commonly disabled for security |
| 8 | Echo Request | Ping |
| 11 | Time Exceeded | Code 0: TTL expired in transit; code 1: fragment reassembly timeout |
| 12 | Parameter Problem | Bad IP header field |
| 13 / 14 | Timestamp Request / Reply | Rarely useful; often blocked |
| 4, 17, 18 | Source Quench, Address Mask | Deprecated (Source Quench deprecated by RFC 6633) |

Rules that prevent ICMP storms: no ICMP error is generated in response to another ICMP error, to broadcast or multicast destinations, or for non-initial fragments. Routers and hosts also rate-limit the ICMP messages they generate (Linux uses a token bucket controlled by `net.ipv4.icmp_ratelimit`; default behavior varies by platform).

#### The Internet Checksum

The checksum covers the ICMP header and data. It is the one's complement of the one's complement sum of all 16-bit words, computed with the checksum field set to zero. A receiver that sums the entire message including the checksum obtains `0xFFFF` when the message is intact.

**Example**: Echo Request with type 8, code 0, identifier `0x1234`, sequence 1, payload `abcd`

- Words: `0x0800`, `0x0000` (checksum placeholder), `0x1234`, `0x0001`, `0x6162`, `0x6364`
- Sum: $0x0800 + 0x1234 + 0x0001 + 0x6162 + 0x6364 = 0xDEFB$
- Checksum: $\sim 0xDEFB = 0x2104$
- Verification: $0xDEFB + 0x2104 = 0xFFFF$

```python
import struct

def inet_checksum(data: bytes) -> int:
    if len(data) % 2:
        data += b"\x00"
    total = sum(struct.unpack(f">{len(data) // 2}H", data))
    while total >> 16:
        total = (total & 0xFFFF) + (total >> 16)
    return ~total & 0xFFFF

def build_echo_request(ident, seq, payload):
    header = struct.pack(">BBHHH", 8, 0, 0, ident, seq)
    csum = inet_checksum(header + payload)
    return struct.pack(">BBHHH", 8, 0, csum, ident, seq) + payload

pkt = build_echo_request(0x1234, 1, b"abcd")
print(pkt.hex(" "))
print(hex(inet_checksum(pkt)))
```

**Output**

```text
08 00 21 04 12 34 00 01 61 62 63 64
0x0
```

#### Ping

Ping sends Echo Requests and measures the time until the matching Echo Reply arrives (matched by identifier and sequence number). It confirms Layer 3 reachability in both directions and gives round-trip time (RTT) and loss statistics.

Interpretation cautions in industrial settings:

- Many PLCs, drives, and I/O modules process ICMP in a low-priority task. High or jittery ping times may reflect CPU load on the target rather than network latency, and ping RTT is not a measure of cyclic control performance.
- Some devices rate-limit or ignore echo requests, or firewalls block them. A failed ping does not prove that TCP or UDP services are unreachable. Conversely a successful ping does not prove that an application port is open.
- Continuous high-rate pings can load small devices. Use moderate intervals for monitoring.
- Use `arping` on the same subnet to test reachability independent of ICMP filtering.

#### Traceroute

Traceroute discovers the routers along a path by sending probes with increasing TTL values. Each router that decrements TTL to zero discards the packet and returns ICMP Time Exceeded (type 11, code 0), revealing its address. When a probe finally reaches the target, the target answers differently depending on the probe type: an ICMP Echo Reply (echo-based probes, as in Windows `tracert`), or an ICMP Port Unreachable (UDP-based probes to an unlikely port, the default on Linux).

```mermaid
sequenceDiagram
    participant H as Host 10.10.3.10
    participant R1 as Router 10.10.3.1
    participant R2 as Router 10.10.255.1
    participant D as Target 10.10.20.5
    H->>R1: Probe with TTL 1
    R1->>H: ICMP Time Exceeded from 10.10.3.1
    H->>R1: Probe with TTL 2, forwarded
    R1->>R2: TTL now 1
    R2->>H: ICMP Time Exceeded from 10.10.255.1
    H->>R1: Probe with TTL 3, forwarded twice
    R1->>R2: TTL now 2
    R2->>D: TTL now 1
    D->>H: ICMP Port Unreachable or Echo Reply
```

Hops that filter or rate-limit ICMP appear as `* * *` even when they forward traffic normally, so missing hops are not necessarily failures.

#### Path MTU Discovery

The **MTU** (maximum transmission unit) is the largest IP packet a link carries, commonly 1500 bytes on Ethernet. **Path MTU Discovery** (RFC 1191) lets a sender find the smallest MTU on the path:

1. The sender sets the **Don't Fragment (DF)** bit on outgoing packets.
2. A router that cannot forward a packet without fragmenting it drops it and returns ICMP Destination Unreachable, code 4 ("fragmentation needed and DF set"), including the next-hop MTU.
3. The sender lowers its packet size accordingly.

The TCP maximum segment size follows from the MTU:

$$\text{MSS} = \text{MTU} - 20\ (\text{IP}) - 20\ (\text{TCP}) = 1500 - 40 = 1460 \text{ bytes}$$

If a firewall blocks ICMP type 3 code 4, the sender never learns the smaller MTU, and large packets vanish silently (a "PMTUD black hole"). Symptoms: TCP connections establish, small requests work, and large transfers or certificate exchanges hang. Tunnels, VPNs, and PPPoE-style links reduce MTU and expose this problem. MSS clamping on the tunnel endpoint is a common workaround.

#### ICMP in Industrial Design and Firewall Policy

| ICMP type | Recommended handling at zone boundaries |
| --- | --- |
| Echo Request / Reply (8 / 0) | Permit only between management/monitoring hosts and devices, with rate limits |
| Destination Unreachable (3), especially code 4 | Permit, since it is required for correct operation and PMTUD |
| Time Exceeded (11) | Permit for traceroute from management hosts |
| Parameter Problem (12) | Permit |
| Redirect (5) | Block and disable on routers and hosts |
| Timestamp (13/14), Address Mask (17/18), Router Discovery (9/10) | Block unless a specific need exists |

Threats:

- **Reconnaissance**: ping sweeps enumerate hosts. Segmentation and ICMP filtering between zones limit exposure.
- **Smurf-style amplification**: echo requests to a directed broadcast address cause many replies to a spoofed source. Disable directed broadcast forwarding on routers.
- **Redirect attacks**: forged ICMP redirects steer traffic through an attacker.
- **Covert channels**: data hidden in echo payloads. Inspect or restrict ICMP payload size at boundaries.
- **Historic oversized-ping crashes**: legacy embedded stacks with unpatched fragmentation bugs may still exist [Inference: verify firmware age and vendor advisories].

### DHCP

#### Purpose

DHCP lets a client obtain a network configuration automatically from a server, instead of manual entry. It extends BOOTP (RFC 951) with leases, a rich option mechanism, and dynamic allocation. A DHCP server can hand out addresses in three ways:

- **Dynamic allocation**: an address from a pool, for a limited lease time.
- **Automatic allocation**: an address assigned permanently on first request.
- **Manual (reservation) allocation**: the administrator maps a specific client identifier (usually the MAC address) to a specific address, and DHCP only delivers it.

#### The DORA Exchange

A client with no address speaks IP with source `0.0.0.0` to destination `255.255.255.255` (UDP 68 to UDP 67), because it cannot use ARP or routing yet.

1. **DHCPDISCOVER** (broadcast): the client looks for servers, optionally requesting parameters (option 55).
2. **DHCPOFFER**: each server proposes an address (`yiaddr`), lease time, and options.
3. **DHCPREQUEST** (broadcast): the client selects one offer, naming the chosen server (option 54) and address (option 50). The broadcast also tells other servers their offers were declined.
4. **DHCPACK**: the server confirms the lease. The client should probe the address with ARP before using it (RFC 2131 recommendation) and sends DHCPDECLINE if a conflict appears. If the server cannot honor the request it sends DHCPNAK.

```mermaid
sequenceDiagram
    participant C as Client
    participant S as DHCP server
    C->>S: DHCPDISCOVER broadcast, 0.0.0.0 port 68 to 255.255.255.255 port 67
    S->>C: DHCPOFFER, yiaddr 10.10.1.20, lease 24 hours
    C->>S: DHCPREQUEST broadcast, requested 10.10.1.20, server id 10.10.90.5
    S->>C: DHCPACK with lease time and options
    Note over C: ARP probe for 10.10.1.20, then gratuitous ARP announcement
```

Other messages: **DHCPDECLINE** (client reports a conflicting address), **DHCPRELEASE** (client gives up its lease), **DHCPINFORM** (client already has an address and requests only options), and the optional server-initiated **FORCERENEW** (RFC 3203).

Transmission details:

- The client waits a random short delay at startup, and retransmits with randomized exponential backoff (roughly 4, 8, 16, 32, 64 seconds with jitter) until it succeeds, as recommended by RFC 2131.
- The **broadcast flag** (bit `0x8000` in the flags field) tells the server to broadcast the reply because the client cannot yet receive unicast IP packets addressed to an unconfigured interface. Otherwise the server may unicast to the client's hardware address.

#### DHCP Message Format

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 680 440" width="680" height="440" font-family="monospace" font-size="12">
<rect width="680" height="440" fill="#ffffff" />
<text x="340" y="20" text-anchor="middle" font-weight="bold" fill="#111111">DHCP Message Layout, 236 fixed bytes plus options (svg_diagram)</text>
<text x="20" y="36" fill="#555555" font-size="11">bit 0</text>
<text x="660" y="36" text-anchor="end" fill="#555555" font-size="11">bit 31</text>
<rect x="20" y="42" width="160" height="28" fill="#dbeafe" stroke="#1e3a8a" />
<text x="100" y="61" text-anchor="middle" fill="#111111">op (8)</text>
<rect x="180" y="42" width="160" height="28" fill="#dcfce7" stroke="#14532d" />
<text x="260" y="61" text-anchor="middle" fill="#111111">htype (8)</text>
<rect x="340" y="42" width="160" height="28" fill="#fef9c3" stroke="#713f12" />
<text x="420" y="61" text-anchor="middle" fill="#111111">hlen (8)</text>
<rect x="500" y="42" width="160" height="28" fill="#fae8ff" stroke="#581c87" />
<text x="580" y="61" text-anchor="middle" fill="#111111">hops (8)</text>
<rect x="20" y="70" width="640" height="28" fill="#ffedd5" stroke="#7c2d12" />
<text x="340" y="89" text-anchor="middle" fill="#111111">xid, transaction ID (32)</text>
<rect x="20" y="98" width="320" height="28" fill="#e0f2fe" stroke="#0c4a6e" />
<text x="180" y="117" text-anchor="middle" fill="#111111">secs (16)</text>
<rect x="340" y="98" width="320" height="28" fill="#e0f2fe" stroke="#0c4a6e" />
<text x="500" y="117" text-anchor="middle" fill="#111111">flags (16), broadcast bit</text>
<rect x="20" y="126" width="640" height="28" fill="#ccfbf1" stroke="#134e4a" />
<text x="340" y="145" text-anchor="middle" fill="#111111">ciaddr, client IP address (32)</text>
<rect x="20" y="154" width="640" height="28" fill="#ccfbf1" stroke="#134e4a" />
<text x="340" y="173" text-anchor="middle" fill="#111111">yiaddr, your (offered) IP address (32)</text>
<rect x="20" y="182" width="640" height="28" fill="#ccfbf1" stroke="#134e4a" />
<text x="340" y="201" text-anchor="middle" fill="#111111">siaddr, next server IP address (32)</text>
<rect x="20" y="210" width="640" height="28" fill="#ccfbf1" stroke="#134e4a" />
<text x="340" y="229" text-anchor="middle" fill="#111111">giaddr, relay agent IP address (32)</text>
<rect x="20" y="238" width="640" height="40" fill="#fee2e2" stroke="#7f1d1d" />
<text x="340" y="262" text-anchor="middle" fill="#111111">chaddr, client hardware address (16 bytes)</text>
<rect x="20" y="278" width="640" height="40" fill="#f1f5f9" stroke="#334155" />
<text x="340" y="302" text-anchor="middle" fill="#111111">sname, server host name (64 bytes, optional)</text>
<rect x="20" y="318" width="640" height="40" fill="#f1f5f9" stroke="#334155" />
<text x="340" y="342" text-anchor="middle" fill="#111111">file, boot file name (128 bytes, optional)</text>
<rect x="20" y="358" width="640" height="44" fill="#fef3c7" stroke="#78350f" />
<text x="340" y="378" text-anchor="middle" fill="#111111">options (variable): magic cookie 63 82 53 63,</text>
<text x="340" y="394" text-anchor="middle" fill="#111111">then code, length, value entries, ended by 255</text>
<text x="340" y="428" text-anchor="middle" fill="#333333">28 + 16 + 64 + 128 = 236 bytes before the options field</text>
</svg>

Key fields:

| Field | Meaning |
| --- | --- |
| `op` | 1 = request (client to server), 2 = reply (server to client) |
| `htype` / `hlen` | Hardware type (1 Ethernet) and address length (6) |
| `hops` | Incremented by relay agents |
| `xid` | Random transaction identifier used to match replies to requests |
| `secs` | Seconds elapsed since the client began acquisition |
| `ciaddr` | Client's current address (set only when it already has one, as in renewals) |
| `yiaddr` | Address offered or assigned by the server |
| `siaddr` | Address of the next server for bootstrap |
| `giaddr` | Address of the relay agent, used by the server to select the scope |
| `chaddr` | Client hardware (MAC) address |

#### Common Options

| Code | Name | Purpose |
| --- | --- | --- |
| 1 | Subnet Mask | Prefix for the assigned address |
| 3 | Router | Default gateway(s) |
| 6 | Domain Name Server | DNS servers |
| 12 | Host Name | Client name |
| 15 | Domain Name | DNS suffix |
| 42 | NTP Servers | Time servers (relevant for OT time synchronization) |
| 43 | Vendor-Specific Information | Vendor-defined data (used by some device families) |
| 50 | Requested IP Address | Address the client asks for |
| 51 | IP Address Lease Time | Lease duration in seconds |
| 53 | DHCP Message Type | 1 DISCOVER, 2 OFFER, 3 REQUEST, 4 DECLINE, 5 ACK, 6 NAK, 7 RELEASE, 8 INFORM |
| 54 | Server Identifier | Address of the server chosen or responding |
| 55 | Parameter Request List | Options the client wants |
| 58 / 59 | Renewal (T1) / Rebinding (T2) Time | Timer overrides |
| 60 | Vendor Class Identifier | Client-declared device class, useful for server-side policy |
| 61 | Client Identifier | Explicit client key (default is MAC) |
| 66 / 67 | TFTP Server Name / Bootfile Name | Firmware or configuration download |
| 82 | Relay Agent Information | Circuit ID and Remote ID added by relays or switches (RFC 3046) |
| 121 | Classless Static Routes | Additional routes |
| 255 | End | Terminates the options list |

**Example**: decoding a DHCPACK options field in Python

```python
import socket
import struct

OPTIONS = bytes.fromhex(
    "63825363"          # magic cookie
    "350105"            # 53: DHCP message type = 5 (ACK)
    "36040a0a5a05"      # 54: server identifier 10.10.90.5
    "330400015180"      # 51: lease time 86400 s
    "0104ffffff00"      # 1: subnet mask
    "03040a0a0101"      # 3: router
    "06040a0a5a35"      # 6: DNS server
    "ff"                # 255: end
)
NAMES = {1: "subnet-mask", 3: "router", 6: "dns-server",
         51: "lease-time", 53: "message-type", 54: "server-id"}
MSG = {1: "DISCOVER", 2: "OFFER", 3: "REQUEST", 4: "DECLINE",
       5: "ACK", 6: "NAK", 7: "RELEASE", 8: "INFORM"}

def parse_options(blob):
    assert blob[:4] == bytes.fromhex("63825363"), "missing magic cookie"
    i, out = 4, {}
    while i < len(blob):
        code = blob[i]
        if code == 255:
            break
        if code == 0:            # pad option
            i += 1
            continue
        length = blob[i + 1]
        out[code] = blob[i + 2:i + 2 + length]
        i += 2 + length
    return out

for code, val in parse_options(OPTIONS).items():
    name = NAMES.get(code, f"option-{code}")
    if code in (1, 3, 6, 54):
        text = socket.inet_ntoa(val[:4])
    elif code == 51:
        text = f"{struct.unpack('>I', val)[0]} s"
    elif code == 53:
        text = MSG[val[0]]
    else:
        text = val.hex()
    print(f"{code:>3} {name:<13} {text}")
```

**Output**

```text
 53 message-type  ACK
 54 server-id     10.10.90.5
 51 lease-time    86400 s
  1 subnet-mask   255.255.255.0
  3 router        10.10.1.1
  6 dns-server    10.10.90.53
```

#### Lease Lifecycle and Timers

A lease has a duration $L$ (option 51). The client keeps its address while the lease is valid and starts renewing early.

- **T1 (renewal time)**: default $0.5 \times L$. The client unicasts a DHCPREQUEST to the original server (state RENEWING).
- **T2 (rebinding time)**: default $0.875 \times L$. If renewal failed, the client broadcasts a DHCPREQUEST to any server (state REBINDING).
- **Expiry at $L$**: the client must stop using the address and restart discovery.

**Example**: lease $L = 8$ hours gives $T1 = 4$ h and $T2 = 7$ h.

```mermaid
stateDiagram-v2
    [*] --> INIT
    [*] --> INIT_REBOOT: restart with stored lease
    INIT --> SELECTING: broadcast DHCPDISCOVER
    SELECTING --> REQUESTING: offer chosen
    REQUESTING --> BOUND: DHCPACK
    REQUESTING --> INIT: DHCPNAK
    INIT_REBOOT --> BOUND: DHCPACK
    INIT_REBOOT --> INIT: DHCPNAK
    BOUND --> RENEWING: T1 expires
    RENEWING --> BOUND: DHCPACK
    RENEWING --> REBINDING: T2 expires
    REBINDING --> BOUND: DHCPACK
    REBINDING --> INIT: lease expires
```

**Server outage tolerance** (a design consequence of the default timers): clients renew at $T1 = 0.5L$ after each successful acknowledgment, so at any moment a client's remaining lease is at least $L - T1 = 0.5L$. A DHCP server outage shorter than half the lease time therefore does not remove any client's address, as long as clients last renewed successfully. For a 24-hour lease this is at least 12 hours. Very short leases on OT segments shorten this tolerance, which is one reason industrial deployments often choose long leases or reservations for stable devices [Inference: sizing depends on the plant's availability requirements].

#### Relay Agents

DHCP discovery is a broadcast and does not cross routers. A **relay agent** (usually the Layer 3 switch or router SVI for the client's VLAN, configured with a "helper address") solves this:

1. The relay receives the client broadcast, sets `giaddr` to the address of the interface on the client's subnet, and increments `hops`.
2. It forwards the message as unicast UDP to the configured DHCP server(s). Optionally it inserts **Option 82** (circuit ID identifying the ingress port or VLAN, remote ID identifying the relay).
3. The server uses `giaddr` to select the matching scope, and replies unicast to the relay.
4. The relay strips Option 82 and delivers the reply to the client.

This design allows one central DHCP server to serve many VLANs, each with its own scope. On some platforms, a "helper address" also forwards other UDP broadcast services (such as TFTP or NetBIOS) by default. Review and restrict this behavior.

**Option 82 for device replacement**: because the relay reports which switch port a request arrived on, a server can assign an address based on the port rather than the device MAC. A replaced device plugged into the same port receives the same address without updating a MAC reservation. This works only if the wiring-to-address mapping is stable and documented.

#### Address Assignment in Industrial Practice

| Method | Where it fits | Cautions |
| --- | --- | --- |
| Static configuration | Controllers, servers, gateways, infrastructure | Needs an IP plan and documentation; risk of duplicates |
| DHCP reservation (MAC-based) | Devices that support DHCP but need a fixed address | Reservation must be updated when hardware is replaced |
| DHCP reservation by Option 82 (port-based) | Fast replacement without tool access | Depends on relay/switch support and stable cabling |
| Dynamic pool | Laptops, tablets, guests, transient service tools | Not for devices referenced by IP in other configurations |
| Vendor protocols (for example PROFINET DCP, a Layer 2 discovery and configuration protocol using multicast `01:0e:cf:00:00:00`) | PROFINET devices set by the IO controller or engineering tool | Layer 2 only, does not cross routers; may coexist with DHCP or stored settings depending on device [Unverified: verify per device] |
| BOOTP/DHCP for EtherNet/IP devices | Many EtherNet/IP devices can obtain configuration through BOOTP or DHCP, selected in the TCP/IP Interface Object configuration control | Verify factory defaults; some ship with BOOTP/DHCP enabled, which can cause unintended address changes [Unverified: check product manuals] |
| IPv4 link-local (`169.254.0.0/16`, RFC 3927) | Fallback when DHCP fails | Devices silently move to link-local addresses and become unreachable from routed networks |

**Key Points**

- Controllers and other devices referenced by address in programs or peers should have deterministic addresses (static or reservation), not pool addresses.
- Plant restarts can create a race: devices that boot faster than the DHCP server may end up without an address, or on link-local. Put the DHCP service on redundant or protected infrastructure, and consider static addressing for critical devices.
- Devices that cannot reach a DHCP server may fall back to `169.254.x.x` (usable range `169.254.1.0` to `169.254.254.255`), using ARP probes to avoid conflicts. Seeing such addresses in a network scan is a strong sign of a DHCP or VLAN configuration problem.

#### Server Configuration Example

The following ISC Kea DHCPv4 configuration serves one cell VLAN, with a pool for service laptops and a reservation for a PLC. Options and syntax vary by Kea version.

```json
{
  "Dhcp4": {
    "interfaces-config": { "interfaces": ["eth1"] },
    "lease-database": { "type": "memfile", "lfc-interval": 3600 },
    "valid-lifetime": 86400,
    "renew-timer": 43200,
    "rebind-timer": 75600,
    "subnet4": [
      {
        "id": 1,
        "subnet": "10.10.1.0/24",
        "pools": [ { "pool": "10.10.1.100 - 10.10.1.199" } ],
        "option-data": [
          { "name": "routers", "data": "10.10.1.1" },
          { "name": "domain-name-servers", "data": "10.10.90.53" },
          { "name": "ntp-servers", "data": "10.10.90.123" }
        ],
        "reservations": [
          {
            "hw-address": "00:1a:2b:3c:4d:5e",
            "ip-address": "10.10.1.20",
            "hostname": "plc-a-01"
          }
        ]
      }
    ]
  }
}
```

The timers follow the defaults: $43200 = 0.5 \times 86400$ and $75600 = 0.875 \times 86400$.

Relay configuration on the Layer 3 switch (generic enterprise CLI style; syntax differs by vendor):

```text
interface Vlan10
 ip address 10.10.1.1 255.255.255.0
 ip helper-address 10.10.90.5
```

#### DHCP Snooping and Related Protections

**DHCP snooping** is a switch feature that classifies ports as trusted (uplinks, ports facing legitimate DHCP servers or relays) or untrusted (end devices), and drops DHCP server messages (OFFER, ACK, NAK) arriving on untrusted ports. It also builds a **binding table** of MAC address, IP address, VLAN, port, and lease time, which other features use.

| Feature | Function |
| --- | --- |
| DHCP snooping | Blocks rogue servers, builds bindings, can rate-limit DHCP messages per port |
| Dynamic ARP Inspection | Validates ARP packets against the binding table |
| IP Source Guard | Drops packets whose source IP and MAC do not match the binding |
| Port security | Limits MAC addresses per port, reducing DHCP starvation |

```text
ip dhcp snooping
ip dhcp snooping vlan 10,20,30
ip arp inspection vlan 10,20,30
!
interface GigabitEthernet1/0/1
 description Uplink toward relay and DHCP server
 ip dhcp snooping trust
 ip arp inspection trust
!
interface range GigabitEthernet1/0/2-24
 ip dhcp snooping limit rate 15
```

**Key Points**

- Statically addressed devices do not appear in the snooping binding table. With DAI or IP Source Guard enabled, add static bindings (or exempt those ports) for such devices, or their traffic will be dropped.
- Snooping binding tables are held in memory and may be lost on switch reboot unless stored. Plan for the effect on DAI after a power cycle.

#### DHCP Threats

| Threat | Description | Mitigation |
| --- | --- | --- |
| **Rogue DHCP server** | An unauthorized server hands out wrong gateways, DNS, or addresses, causing outage or man-in-the-middle | DHCP snooping trust boundaries, monitoring for unexpected servers |
| **DHCP starvation** | Flood of DISCOVER messages with spoofed MACs exhausts the pool | Port security, per-port DHCP rate limits |
| **Spoofed release/decline** | Attacker forges messages to disrupt leases | Snooping bindings, network access control |
| **Information disclosure** | Option data reveals internal DNS, NTP, and naming | Restrict DHCP to intended VLANs and ports |
| **Option 82 abuse** | Untrusted hosts inject relay options | Drop Option 82 from untrusted ports |

### IPv6 Counterparts

The three protocols have IPv6 equivalents with a different design, which matter for dual-stack plants.

| IPv4 | IPv6 counterpart | Notes |
| --- | --- | --- |
| ARP | **Neighbor Discovery (NDP)**, part of ICMPv6, using Neighbor Solicitation and Advertisement messages sent to solicited-node multicast addresses | No broadcast; Duplicate Address Detection replaces address conflict probes |
| ICMP | **ICMPv6** (RFC 4443) | Essential to IPv6 operation (NDP, Packet Too Big for path MTU); must not be blanket-blocked |
| DHCP | **SLAAC** (address from Router Advertisement prefix) and **DHCPv6** (UDP 546 client, 547 server, DUID-based) | DHCPv6 does not supply a default gateway; the gateway comes from Router Advertisements |

### Interaction During Device Bring-Up

A typical sequence when an industrial device is plugged in and configured by DHCP:

1. Link comes up. The client sends **DHCPDISCOVER**, and the switch or relay forwards it to the server (Option 82 may be added).
2. The server replies with an **OFFER** based on the reservation or pool; the client sends **REQUEST**, and the server responds **ACK**.
3. The client sends **ARP probes** for the offered address and, if no conflict is detected, sends a **gratuitous ARP** announcement so neighbors and the gateway learn its MAC.
4. Peers and routers resolve the device's MAC through **ARP** when they first send traffic to it.
5. An engineer confirms reachability with **ping** (ICMP Echo). A UDP service that is not listening returns **ICMP Port Unreachable**, and a path MTU problem shows up as **ICMP Fragmentation Needed** (or its absence).

### Troubleshooting

| Symptom | Likely cause | Checks |
| --- | --- | --- |
| Device not reachable, ping times out | ARP not resolving, wrong VLAN, wrong mask or gateway, ICMP filtered | `arping` from the same subnet, ARP table on gateway, VLAN membership, firewall rules |
| ARP table shows `INCOMPLETE` or `FAILED` | Target down, wrong VLAN, or cabling fault | Link state, MAC table on switch, VLAN tagging |
| Two devices with the same IP, intermittent access | Duplicate address | Wireshark `arp.duplicate-address-detected`, compare MACs replying to ARP |
| ARP entry points to the wrong MAC | ARP spoofing, stale entry after replacement | Inspect the MAC, flush the entry, enable DAI, check for rogue devices |
| Device shows `169.254.x.x` | DHCP server unreachable or relay not configured | VLAN reachability to the server, helper address, snooping trust ports |
| Device gets an address in the wrong subnet or wrong gateway | Rogue DHCP server or wrong scope (`giaddr` mismatch) | Look for OFFER messages from unexpected servers, check scope on the server |
| DHCP works on one VLAN, not another | Missing relay on the second SVI, or no scope | Relay configuration, server scopes, ACLs blocking UDP 67/68 |
| Device loses address after outage | Lease expired during server or relay failure | Lease time versus outage duration, server redundancy |
| Large transfers hang while small requests work | PMTUD black hole from filtered ICMP type 3 code 4 | Allow ICMP fragmentation-needed, clamp MSS on tunnels |
| Traceroute shows gaps (`* * *`) | Routers rate-limiting or blocking ICMP | Test the actual application path, not only ICMP |
| Ping works but the application does not | Service not listening, TCP/UDP port blocked | `nc` or port scan from an authorized host, firewall logs |

Useful commands: `ping`, `traceroute` (Linux) or `tracert` (Windows), `ip neigh`, `arping`, `dhclient -v eth0` (Linux client debug), `ipconfig /all`, `ipconfig /release`, `ipconfig /renew` (Windows), and `tcpdump -n -i eth0 arp or icmp or port 67 or port 68 -vv`.

Useful Wireshark display filters: `dhcp` (DHCP messages), `dhcp.option.dhcp == 1` (DISCOVER), `dhcp.option.dhcp == 5` (ACK), `dhcp.option.dhcp == 6` (NAK), `dhcp.ip.relay != 0.0.0.0` (relayed messages), `icmp.type == 3 && icmp.code == 4` (fragmentation needed), `icmp.type == 11` (Time Exceeded), `icmp.type == 5` (redirects, which should be rare).

### Security Summary

| Protocol | Weakness | Key controls |
| --- | --- | --- |
| ARP | No authentication; replies accepted unsolicited | DAI, DHCP snooping bindings, static entries for critical links, port security, storm control |
| ICMP | Reconnaissance, redirect abuse, amplification, covert channels | Filter by type at zone boundaries, disable redirects and directed broadcast, rate-limit, allow required error messages |
| DHCP | No authentication of servers or clients | DHCP snooping, port security, rate limits, network access control, server redundancy and monitoring |

General measures: segment OT into small VLANs (limits the reach of any Layer 2 attack), use authenticated and encrypted application protocols so that a successful man-in-the-middle does not expose process data, monitor for anomalies (unexpected DHCP servers, duplicate IPs, ARP storms, ICMP redirects), and keep an authoritative inventory of addresses and MACs to compare against.

### Worked Example: Commissioning a Reserved-Address Controller

Scenario: a new PLC with MAC `00:1a:2b:3c:4d:5e` connects to a cell switch (VLAN 10, subnet `10.10.1.0/24`, gateway `10.10.1.1` on the distribution Layer 3 switch). The DHCP server at `10.10.90.5` holds a reservation for `10.10.1.20`.

1. **Discover**: the PLC broadcasts DHCPDISCOVER. The distribution switch relays it (setting `giaddr = 10.10.1.1`) to `10.10.90.5`.
2. **Offer and request**: the server selects the scope for `10.10.1.0/24` via `giaddr`, matches the reservation, and offers `10.10.1.20` with lease 86400 s, router `10.10.1.1`, DNS `10.10.90.53`, and NTP `10.10.90.123`. The PLC requests it, and the server acknowledges.
3. **Conflict check**: the PLC sends ARP probes for `10.10.1.20` (sender IP `0.0.0.0`). No reply arrives, so it sends a gratuitous ARP announcement.
4. **Timers**: $T1 = 43200$ s (12 h) and $T2 = 75600$ s (21 h).
5. **First contact**: an engineering laptop at `10.10.1.5` pings `10.10.1.20`. The laptop's ARP request is answered by the PLC, and Echo Requests and Replies follow with sub-millisecond RTT on the local switch.
6. **Cross-subnet test**: the SCADA host at `10.10.3.10` pings the PLC. It ARPs for its gateway, the distribution switch routes the packet (TTL decremented), ARPs on VLAN 10 if needed, and delivers it. If an ACL blocks ICMP between zones, the sender receives ICMP Destination Unreachable, code 13 (administratively prohibited), or nothing, depending on the device configuration [Inference: platform dependent].
7. **Verification**: `ip neigh show` on the laptop lists `10.10.1.20` with the PLC's MAC; the DHCP server lease file shows the binding; DHCP snooping on the switch shows the binding for the access port; Wireshark filters `dhcp` and `arp` confirm the exchange.

### Design Checklist

1. Decide address assignment per device class: static or reservation for controllers and infrastructure, dynamic pool only for transient devices.
2. Choose lease times and reservations deliberately, and size leases so a realistic DHCP server outage does not remove addresses (remaining lease is at least $0.5L$ under default timers).
3. Provide DHCP redundancy and place the service on protected infrastructure. Verify that critical devices recover correctly after a simultaneous plant power-up.
4. Configure relay agents on every routed VLAN, with only the required helper services, and consider Option 82 for port-based assignment where fast device replacement matters.
5. Enable DHCP snooping, port security, and storm control on access ports, and add static bindings for statically addressed devices before enabling DAI or IP Source Guard.
6. Keep broadcast domains small (one VLAN per cell), and disable proxy ARP, ICMP redirects, and directed broadcast on routers.
7. Permit the ICMP types needed for operation (destination unreachable including fragmentation-needed, time exceeded, controlled echo) and block the rest at zone boundaries.
8. Use `arping` and ARP-level checks in commissioning procedures, so diagnostics do not depend on ICMP being allowed.
9. Verify factory IP configuration modes (static, BOOTP, DHCP) of every device model, and record the intended mode in commissioning documents.
10. Monitor for rogue DHCP servers, duplicate addresses, ARP anomalies, link-local addresses, and unexpected ICMP redirects.

### Standards and References

| Reference | Subject |
| --- | --- |
| RFC 826 | Address Resolution Protocol |
| RFC 903 | Reverse ARP (historical) |
| RFC 5227 | IPv4 Address Conflict Detection |
| RFC 3927 | Dynamic configuration of IPv4 link-local addresses |
| RFC 792 | Internet Control Message Protocol |
| RFC 1191 | Path MTU Discovery |
| RFC 1122, RFC 1812 | Host and router requirements (ICMP behavior and rate limiting) |
| RFC 6633 | Deprecation of ICMP Source Quench |
| RFC 951 | BOOTP |
| RFC 2131 | DHCP |
| RFC 2132 | DHCP options and BOOTP vendor extensions |
| RFC 3046 | DHCP Relay Agent Information Option (Option 82) |
| RFC 4361 | Node-specific client identifiers for DHCPv4 |
| RFC 3203 | DHCP reconfigure extension (FORCERENEW) |
| RFC 4861, RFC 4443, RFC 8415 | IPv6 Neighbor Discovery, ICMPv6, DHCPv6 |
| IEEE 802.3 | Ethernet frame format and minimum frame size |
| IEC 62443 series | Industrial automation and control systems security |

Behavior described here reflects the protocol specifications and common platform defaults. Actual defaults, timers, feature support, and command syntax vary by vendor, model, and firmware version, so validate against product documentation and in a test environment.

**Conclusion**

ARP, ICMP, and DHCP are the everyday enablers of IPv4 industrial networks: ARP binds IP addresses to MAC addresses on each link, ICMP reports errors and supports diagnostics such as ping, traceroute, and path MTU discovery, and DHCP automates address and parameter assignment with leases, relays, and reservations. None authenticates its peers, so reliable operation depends on small broadcast domains, deliberate address assignment (static or reservation for controllers), correct relay and ICMP policy, and switch-level protections such as DHCP snooping and Dynamic ARP Inspection, applied together with authenticated application protocols.

**Related Topics**

- Dynamic ARP Inspection, IP Source Guard, and static binding design for OT VLANs
- DHCP failover and redundancy (split scopes, high-availability pairs)
- DHCP Option 82 and port-based addressing for fast device replacement
- PROFINET DCP, BOOTP, and vendor discovery protocols versus DHCP
- IPv6 Neighbor Discovery, SLAAC, and DHCPv6 in plant networks
- ICMPv6 filtering and path MTU discovery in tunneled networks
- Network access control (IEEE 802.1X, MAB) for industrial endpoints
- Storm control, broadcast domain sizing, and VLAN design for cells
- Passive network monitoring and asset discovery for OT
- IEC 62443 zones and conduits and ICMP/DHCP policy between them