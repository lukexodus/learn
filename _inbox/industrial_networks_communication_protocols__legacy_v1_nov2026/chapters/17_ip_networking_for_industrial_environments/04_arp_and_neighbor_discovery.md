## ARP and Neighbor Discovery


### Overview

Every IP packet on an Ethernet segment is carried in a frame that needs a destination MAC (link-layer) address. **Address resolution** maps a next-hop IP address to that MAC address. IPv4 does this with the **Address Resolution Protocol (ARP)**, defined in RFC 826. IPv6 does it with **Neighbor Discovery Protocol (NDP or ND)**, defined in RFC 4861, which runs over ICMPv6 and also handles router discovery, duplicate address detection, and reachability tracking.

In industrial environments these protocols sit under every IP-based fieldbus and supervisory protocol (Modbus TCP, EtherNet/IP, OPC UA, S7 ISO-on-TCP, IEC 60870-5-104, DNP3 over TCP, BACnet/IP). Resolution failures, stale caches, duplicate IPs, and spoofed ARP replies show up as intermittent communication loss, connection timeouts after a device replacement, or a man-in-the-middle position on an unauthenticated control protocol.

**Key Points**

- ARP and ND resolve **next-hop** addresses only. A packet to a remote subnet triggers resolution of the default gateway, never the remote host.
- ARP is confined to a single broadcast domain (VLAN or subnet). It is never routed.
- ARP has no authentication. Any host on the segment can claim any IP address.
- IPv6 ND replaces broadcast with **solicited-node multicast** and adds built-in Neighbor Unreachability Detection (NUD) and Duplicate Address Detection (DAD).
- Layer-2 industrial protocols (PROFINET RT, EtherCAT, POWERLINK, GOOSE, DCP) do not use ARP. IP-based protocols do.
- Cache timers, retry counts, and table sizes vary by operating system and by embedded IP stack. Verify against the device documentation.

### Where Address Resolution Matters in Industrial Networks

| Protocol / Service | Transport | Needs ARP/ND? | Notes |
| --- | --- | --- | --- |
| Modbus TCP | TCP 502 | Yes | First connection after a cache miss incurs resolution delay |
| EtherNet/IP explicit messaging | TCP 44818 | Yes | Unicast, needs the target MAC |
| EtherNet/IP implicit I/O | UDP 2222 | Unicast: yes. Multicast: no | Multicast IPv4 destinations use an algorithmic MAC mapping |
| PROFINET RT/IRT cyclic I/O | EtherType 0x8892 | No | Layer 2, addressed by MAC |
| PROFINET DCP | EtherType 0x8892 | No | Multicast MAC identify and set services |
| PROFINET acyclic (DCE/RPC) | UDP | Yes | Uses the IP stack |
| OPC UA | TCP 4840 | Yes | Client and server rely on ARP |
| S7 ISO-on-TCP | TCP 102 | Yes |  |
| IEC 60870-5-104 | TCP 2404 | Yes |  |
| DNP3 over TCP | TCP 20000 | Yes |  |
| BACnet/IP | UDP 47808 | Partly | Broadcast (BBMD) and unicast |
| EtherCAT | EtherType 0x88A4 | No | Layer 2 |
| IEC 61850 GOOSE | EtherType 0x88B8 | No | Layer 2 multicast |

### ARP Fundamentals

#### Packet Format

For IPv4 over Ethernet, an ARP message is a fixed 28-byte payload inside an Ethernet frame with EtherType `0x0806`. Because the Ethernet minimum frame size is 64 bytes including the 4-byte FCS, the 14-byte header and 28-byte payload are padded with 18 bytes of zeros.

| Offset (bytes) | Field | Size | Typical Value |
| --- | --- | --- | --- |
| 0 | Hardware Type (HTYPE) | 2 | `0x0001` (Ethernet) |
| 2 | Protocol Type (PTYPE) | 2 | `0x0800` (IPv4) |
| 4 | Hardware Address Length (HLEN) | 1 | `6` |
| 5 | Protocol Address Length (PLEN) | 1 | `4` |
| 6 | Operation (OPER) | 2 | `1` = request, `2` = reply |
| 8 | Sender Hardware Address (SHA) | 6 | Sender MAC |
| 14 | Sender Protocol Address (SPA) | 4 | Sender IPv4 |
| 18 | Target Hardware Address (THA) | 6 | Zeros in a request, requester MAC in a reply |
| 24 | Target Protocol Address (TPA) | 4 | IPv4 being resolved |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 660 290" width="660" height="290" font-family="Helvetica, Arial, sans-serif">
<title>ARP Packet Layout (svg_diagram)</title>
<rect width="660" height="290" fill="#ffffff" />
<text x="330" y="26" text-anchor="middle" font-size="15" font-weight="bold" fill="#111111">ARP Packet for IPv4 over Ethernet, 28 bytes (svg_diagram)</text>
<text x="30" y="48" font-size="11" fill="#333333">Bytes 0-7</text>
<rect x="30" y="54" width="120" height="50" fill="#dbe8ff" stroke="#223355" stroke-width="1.5" />
<text x="90" y="75" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">HTYPE (2 B)</text>
<text x="90" y="92" text-anchor="middle" font-size="10" fill="#111111">1 = Ethernet</text>
<rect x="150" y="54" width="120" height="50" fill="#dbe8ff" stroke="#223355" stroke-width="1.5" />
<text x="210" y="75" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">PTYPE (2 B)</text>
<text x="210" y="92" text-anchor="middle" font-size="10" fill="#111111">0x0800 = IPv4</text>
<rect x="270" y="54" width="60" height="50" fill="#e8dbff" stroke="#223355" stroke-width="1.5" />
<text x="300" y="75" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">HLEN</text>
<text x="300" y="92" text-anchor="middle" font-size="10" fill="#111111">6</text>
<rect x="330" y="54" width="60" height="50" fill="#e8dbff" stroke="#223355" stroke-width="1.5" />
<text x="360" y="75" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">PLEN</text>
<text x="360" y="92" text-anchor="middle" font-size="10" fill="#111111">4</text>
<rect x="390" y="54" width="120" height="50" fill="#ffe8c2" stroke="#223355" stroke-width="1.5" />
<text x="450" y="75" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">OPER (2 B)</text>
<text x="450" y="92" text-anchor="middle" font-size="10" fill="#111111">1 request, 2 reply</text>
<text x="30" y="126" font-size="11" fill="#333333">Bytes 8-17</text>
<rect x="30" y="132" width="360" height="50" fill="#d6f5dd" stroke="#223355" stroke-width="1.5" />
<text x="210" y="153" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">Sender Hardware Address, SHA (6 B)</text>
<text x="210" y="170" text-anchor="middle" font-size="10" fill="#111111">Sender MAC</text>
<rect x="390" y="132" width="240" height="50" fill="#d6f5dd" stroke="#223355" stroke-width="1.5" />
<text x="510" y="153" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">Sender Protocol Address, SPA (4 B)</text>
<text x="510" y="170" text-anchor="middle" font-size="10" fill="#111111">Sender IPv4</text>
<text x="30" y="204" font-size="11" fill="#333333">Bytes 18-27</text>
<rect x="30" y="210" width="360" height="50" fill="#fbdada" stroke="#223355" stroke-width="1.5" />
<text x="210" y="231" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">Target Hardware Address, THA (6 B)</text>
<text x="210" y="248" text-anchor="middle" font-size="10" fill="#111111">00:00:00:00:00:00 in a request</text>
<rect x="390" y="210" width="240" height="50" fill="#fbdada" stroke="#223355" stroke-width="1.5" />
<text x="510" y="231" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">Target Protocol Address, TPA (4 B)</text>
<text x="510" y="248" text-anchor="middle" font-size="10" fill="#111111">IPv4 being resolved</text>
</svg>

#### Resolution Procedure

1. The host determines the next-hop IP address. This is the destination itself if it is on-link, otherwise the gateway.
2. The host looks up the next hop in its ARP cache (neighbor table).
3. On a miss, the host creates an incomplete entry, queues the outgoing packet(s), and broadcasts an **ARP Request** to `ff:ff:ff:ff:ff:ff`.
4. Every host on the segment receives the request. Only the host that owns the target IP replies. Most stacks also use the request to create or refresh a cache entry for the sender.
5. The owner sends a unicast **ARP Reply** to the requester, carrying its own MAC in SHA.
6. The requester caches the mapping, then transmits the queued packet.
7. If no reply arrives after the retry limit, resolution fails and the upper layer receives a "host unreachable" indication.

```mermaid
sequenceDiagram
    participant A as Host A 192.168.1.10
    participant SW as Switch
    participant B as Host B 192.168.1.20
    participant C as Host C 192.168.1.30
    A->>A: Cache lookup for 192.168.1.20 (miss)
    A->>SW: ARP Request broadcast - Who has 192.168.1.20? Tell 192.168.1.10
    SW->>B: Flood to all ports in VLAN
    SW->>C: Flood to all ports in VLAN
    C->>C: TPA does not match, no reply
    B->>B: Create or refresh cache entry for A
    B->>SW: ARP Reply unicast - 192.168.1.20 is at MAC_B
    SW->>A: Forward reply
    A->>A: Cache 192.168.1.20 maps to MAC_B
    A->>B: Queued IP packet sent as unicast frame
```

#### Next-Hop Decision

```mermaid
flowchart TD
    A[IP packet to destination D] --> B{D on a directly connected subnet?}
    B -- Yes --> C[Next hop is D]
    B -- No --> D2{Route or default gateway exists?}
    D2 -- Yes --> E[Next hop is the gateway IP]
    D2 -- No --> F[Network unreachable error]
    C --> G{Next-hop MAC in ARP cache and valid?}
    E --> G
    G -- Yes --> H[Build Ethernet frame and transmit]
    G -- No --> I[Queue packet and broadcast ARP Request]
    I --> J{Reply received before retries exhausted?}
    J -- Yes --> K[Create cache entry and send queued packet]
    J -- No --> L[Resolution fails, host unreachable error]
```

#### Raw Packet Example

**Example**: Host `192.168.1.10` (MAC `00:1D:9C:AA:BB:CC`) resolves `192.168.1.20`.

ARP Request (hex, Ethernet header followed by ARP payload):



```
ff ff ff ff ff ff   00 1d 9c aa bb cc   08 06        <- Ethernet: dst, src, EtherType ARP
00 01   08 00   06   04   00 01                      <- HTYPE, PTYPE, HLEN, PLEN, OPER=request
00 1d 9c aa bb cc   c0 a8 01 0a                      <- SHA, SPA = 192.168.1.10
00 00 00 00 00 00   c0 a8 01 14                      <- THA (unknown), TPA = 192.168.1.20
(18 bytes of zero padding to reach the 60-byte minimum before FCS)
```

Decoded view:



```
Ethernet II, Src: 00:1d:9c:aa:bb:cc, Dst: ff:ff:ff:ff:ff:ff
Address Resolution Protocol (request)
    Hardware type: Ethernet (1)
    Protocol type: IPv4 (0x0800)
    Hardware size: 6
    Protocol size: 4
    Opcode: request (1)
    Sender MAC address: 00:1d:9c:aa:bb:cc
    Sender IP address: 192.168.1.10
    Target MAC address: 00:00:00:00:00:00
    Target IP address: 192.168.1.20
```

The reply swaps the roles. The Ethernet destination is `00:1d:9c:aa:bb:cc`, OPER is `0x0002`, SHA is the target's MAC, SPA is `192.168.1.20`, THA is `00:1d:9c:aa:bb:cc`, and TPA is `192.168.1.10`.

#### Multicast and Broadcast Destinations Need No ARP

IPv4 multicast addresses map algorithmically to Ethernet MAC addresses. The prefix `01:00:5E` is followed by the low-order 23 bits of the group address. Limited broadcast `255.255.255.255` maps to `ff:ff:ff:ff:ff:ff`. This is why multicast-based I/O (such as EtherNet/IP multicast implicit connections) never waits on ARP. Because 5 bits of the group address are discarded, 32 different IPv4 groups share each MAC address.

#### Broadcast Load Estimate

Suppose $N$ devices each resolve $M$ peers once per cache lifetime $T$. The steady-state request rate is approximately:

$$R \approx \frac{N \cdot M}{T}$$

A minimum Ethernet frame occupies 84 bytes on the wire (64-byte frame plus 8-byte preamble plus 12-byte inter-frame gap), or 672 bits. With $N=200$, $M=5$, $T=30\,\text{s}$:

$$R \approx \frac{200 \cdot 5}{30} \approx 33.3\ \text{frames/s} \quad\Rightarrow\quad 33.3 \times 672 \approx 22.4\ \text{kbit/s}$$

This is negligible for bandwidth. The concern in industrial networks is the **CPU cost on low-end devices** that must process every broadcast, and **burst behavior** during scans, loops, and storms.

### ARP Cache Behavior

#### Entry States and Timers

Implementations differ, but all age out entries and re-verify them. Linux tracks Neighbor Unreachability Detection (NUD) states for both ARP and ND:

| Linux State | Meaning |
| --- | --- |
| `INCOMPLETE` | Resolution in progress, request sent, no reply yet |
| `REACHABLE` | Recently confirmed reachable |
| `STALE` | Confirmation timed out. Entry still usable, re-verified on next use |
| `DELAY` | Packet sent to a stale entry. Waiting briefly for upper-layer confirmation (such as a TCP ACK) |
| `PROBE` | Unicast probes being sent to re-verify |
| `FAILED` | Resolution failed |
| `PERMANENT` | Static entry, never aged |
| `NOARP` | Interface does not use ARP |

Commonly documented defaults (verify on your version and platform, as these vary):

| Platform | Behavior |
| --- | --- |
| Linux | `base_reachable_time_ms` = 30000. Reachable time is randomized between 0.5x and 1.5x of the base. `gc_stale_time` = 60 s. |
| Windows | Base reachable time 30 s, randomized between 0.5x and 1.5x. |
| Cisco IOS | Dynamic ARP entries default to a 4-hour timeout. |
| lwIP (common embedded stack) | `ARP_TABLE_SIZE` default is 10 entries and `ARP_MAXAGE` default is 300 s. Both are compile-time settings. |

For the randomized reachable time with base $B$:

$$T_{reach} \in [0.5B,\ 1.5B] \quad\Rightarrow\quad B=30\,\text{s} \text{ gives } 15\,\text{s to } 45\,\text{s}$$

**Industrial implication**: Embedded devices with small ARP tables (for example, 10 entries) can **thrash** when they communicate with more peers than the table holds, causing repeated resolution delays. Check the table size on gateways, HMIs, and protocol converters that talk to many devices.

#### Inspecting and Managing the Cache

```bash
# Linux
ip neigh show                          # IPv4 and IPv6 neighbor tables
ip -4 neigh show dev eth0
arp -n                                 # legacy net-tools view
ip neigh flush dev eth0                # clear dynamic entries
ip neigh replace 192.168.1.20 lladdr 00:80:f4:12:34:56 dev eth0 nud permanent

# Windows
arp -a
netsh interface ipv4 show neighbors
arp -s 192.168.1.20 00-80-f4-12-34-56   # static entry
netsh interface ip delete arpcache

# Cisco IOS
show ip arp
show ip arp inspection statistics
clear arp-cache
```

**Output** (Linux):



```
192.168.1.20 dev eth0 lladdr 00:80:f4:12:34:56 REACHABLE
192.168.1.1 dev eth0 lladdr 00:1d:9c:aa:bb:01 STALE
192.168.1.99 dev eth0  FAILED
fe80::21d:9cff:feaa:bb01 dev eth0 lladdr 00:1d:9c:aa:bb:01 router STALE
```

A `FAILED` or `INCOMPLETE` entry means no host answered. Suspect a powered-off device, wrong VLAN, wrong IP, cabling fault, or a blocked port.

### Gratuitous ARP, Probes, Announcements, and Address Conflict Detection

#### Gratuitous ARP

A **gratuitous ARP** is an ARP message that nobody asked for. The sender puts its own IP in both SPA and TPA, and typically broadcasts it. Receivers that already hold an entry for that IP update the MAC. Uses:

- Announcing a new or changed IP-to-MAC binding after boot, NIC replacement, or failover.
- Updating switch forwarding tables (the frame's source MAC refreshes the MAC address table).
- Detecting duplicate IP addresses: if a reply arrives, someone else owns the address.

#### ARP Probe and Announcement (RFC 5227)

RFC 5227 defines **IPv4 Address Conflict Detection (ACD)** with two distinct message types:

- **ARP Probe**: SPA is `0.0.0.0` and TPA is the candidate address. Using a zero sender address avoids polluting other hosts' caches if the address is already in use.
- **ARP Announcement**: SPA and TPA both equal the claimed address, sent after the probes complete without conflict.

Standard parameters:

| Parameter | Value |
| --- | --- |
| `PROBE_WAIT` | 1 s (initial random delay in $[0, 1]$ s) |
| `PROBE_NUM` | 3 probes |
| `PROBE_MIN` / `PROBE_MAX` | 1 s / 2 s spacing between probes |
| `ANNOUNCE_WAIT` | 2 s after the last probe |
| `ANNOUNCE_NUM` | 2 announcements |
| `ANNOUNCE_INTERVAL` | 2 s |
| `MAX_CONFLICTS` | 10 conflicts before rate limiting |
| `RATE_LIMIT_INTERVAL` | 60 s |
| `DEFEND_INTERVAL` | 10 s |

Time before an address may be used:

$$T_{ACD} = T_{wait} + 2\,T_{gap} + T_{announce\_wait}, \quad T_{wait}\in[0,1],\ T_{gap}\in[1,2],\ T_{announce\_wait}=2 \ (\text{seconds})$$

This gives roughly 4 to 7 seconds of added start-up time per address.

```mermaid
sequenceDiagram
    participant N as New Device 192.168.1.50
    participant L as Local Segment
    N->>L: Random wait 0 to 1 s
    N->>L: ARP Probe 1 - SPA 0.0.0.0, TPA 192.168.1.50
    N->>L: ARP Probe 2 after 1 to 2 s
    N->>L: ARP Probe 3 after 1 to 2 s
    Note over N,L: No reply within ANNOUNCE_WAIT 2 s, address is free
    N->>L: ARP Announcement 1 - SPA and TPA 192.168.1.50
    N->>L: ARP Announcement 2 after 2 s
    Note over N: Address 192.168.1.50 now in use
```

**Industrial relevance**: EtherNet/IP devices implement ACD through the CIP TCP/IP Interface Object, which includes attributes to enable ACD and record the last detected conflict. Conflicts are commonly signaled on a network status LED. Other protocol families and vendors handle this differently, and some devices do not implement ACD at all. Because ACD adds several seconds to start-up, some devices allow it to be disabled. Behavior varies by device and firmware, so consult the product documentation.

IPv4 link-local autoconfiguration (`169.254.0.0/16`, RFC 3927) also relies on ARP probing. Devices that fail to obtain a DHCP or BOOTP lease often fall back to this range, so a `169.254.x.x` address on a controller or drive usually indicates that address assignment failed.

**Example**: Passive detection of a duplicate IP using `arping` in duplicate address detection mode:

```bash
arping -D -I eth0 -c 3 192.168.1.50
echo "exit code: $?"     # 0 = no reply (address free), 1 = reply received (address in use)
```

### Proxy ARP and Related Variants

| Variant | Standard | Description |
| --- | --- | --- |
| **Proxy ARP** | RFC 1027 | A router or gateway answers ARP requests on behalf of hosts it can reach elsewhere, so hosts need no default gateway |
| **RARP** | RFC 903 | Reverse ARP: a diskless host learns its IP from its MAC. Superseded by BOOTP and DHCP |
| **Inverse ARP (InARP)** | RFC 2390 | Used on Frame Relay and ATM to learn the protocol address of a known link-layer peer |
| **Gratuitous ARP** | RFC 5227 and others | Unsolicited announcement, described above |

Proxy ARP appears in industrial networks in several forms:

- **1:1 NAT routers** used by machine builders: the router answers ARP for the mapped (outside) addresses so a standard machine network can be reused in several plants without re-addressing.
- **Legacy segment bridging** where a router joins two physical segments in one subnet.
- **Wireless bridges** for AGVs and mobile equipment.

Risks: it hides topology, inflates ARP tables on the proxying device, masks misconfigured subnet masks, and complicates troubleshooting. A wrong subnet mask on a device that then ARPs for off-subnet hosts will appear to "work" through proxy ARP and fail when the proxy is removed.

**Note**: Some embedded devices can be assigned an IP using a static ARP entry plus a ping from a PC (`arp -s <ip> <mac>`, then `ping <ip>`). This is a device-specific technique and only works on products that implement it. Do not assume general support.

### ARP in Redundant and Ring Topologies

#### MAC Table Flush and ARP Refresh After Topology Change

Ring protocols such as **Device Level Ring (DLR)** for EtherNet/IP, **Media Redundancy Protocol (MRP, IEC 62439-2)** commonly used with PROFINET, and **Rapid Spanning Tree Protocol (RSTP)** change the active path when a link fails. After reconfiguration, switches typically flush or age their MAC address tables so frames are re-learned on the new path, and flooding bridges the gap. ARP caches on end devices usually remain valid because IP-to-MAC bindings did not change, but traffic can be briefly lost or flooded until the forwarding tables relearn. Behavior and recovery time depend on the ring protocol and switch implementation.

#### Gateway and Server Failover

First-hop redundancy protocols such as **VRRP** (RFC 5798) and **HSRP** move a shared virtual IP between routers. Standard practice:

- Use a **virtual MAC** (VRRP: `00:00:5E:00:01:<VRID>`, HSRPv1: `00:00:0C:07:AC:<group>`) so end-device ARP caches do not change on failover.
- The new master sends **gratuitous ARP** so switches update their MAC tables.

Redundant PLC pairs, historian clusters, and virtualized SCADA servers (for example, Linux `keepalived` or VM live migration) use the same pattern: the standby node takes over the IP and broadcasts a gratuitous ARP. On Linux this can be generated manually:

```bash
arping -U -I eth0 -c 3 -s 192.168.1.100 192.168.1.100
```

If a redundancy implementation does not send gratuitous ARP, peers can continue to send traffic to the failed node's MAC for the remainder of their cache lifetime (tens of seconds to minutes depending on the platform).

#### Device Replacement

When a faulty drive, I/O module, or PLC is replaced with a unit that keeps the same IP but has a different MAC, peers hold the old MAC in their caches until the entry ages out. Symptoms are connection timeouts to the "same" device for up to the cache lifetime. Mitigations: ensure the replacement device sends a gratuitous ARP or ACD announcement at boot, and know the aging timers of the critical peers (HMI, gateway, SCADA server).

#### Wireless Roaming

Mobile equipment (AGVs, AMRs, handheld terminals) that roams between access points may need the network to relearn its location. Roaming clients, or APs on their behalf, can send gratuitous ARP so that wired switches update forwarding entries. Some enterprise Wi-Fi platforms also apply **proxy ARP** at the AP to reduce broadcast load on the wireless medium. Feature availability and behavior vary by vendor.

### ARP Security

#### Threats

ARP has no authentication, so the following attacks are possible from any host on the segment:

| Attack | Mechanism | Industrial Impact |
| --- | --- | --- |
| **ARP spoofing / poisoning** | Forged replies or gratuitous ARP bind an attacker MAC to a victim IP | Man-in-the-middle on Modbus TCP, EtherNet/IP, or OPC UA, enabling reading and manipulating process data and commands |
| **Gateway impersonation** | Attacker claims the default gateway IP | Traffic interception or blackholing at cell or area boundaries |
| **ARP flooding / storm** | High-rate requests or replies | CPU exhaustion on PLCs, drives, and switches |
| **Duplicate IP DoS** | Attacker claims the IP of a controller | Intermittent connection loss, ACD-triggered device lockout |
| **MAC flooding** (related) | Fills the switch MAC table so frames flood | Eavesdropping across the VLAN |

#### Mitigations

| Control | Description |
| --- | --- |
| **Network segmentation** | Small VLANs per cell or zone (consistent with IEC 62443 zone and conduit design) limit the ARP blast radius |
| **Dynamic ARP Inspection (DAI)** | Switch validates ARP packets against a trusted binding table (from DHCP snooping or static ARP ACLs) and drops invalid ones |
| **DHCP snooping** | Builds the IP-to-MAC-to-port binding database DAI relies on |
| **Static ARP ACLs** | Practical for OT networks where addresses are statically assigned and DHCP is absent |
| **Port security / MAC limiting** | Restricts which and how many MACs a port may learn |
| **Disable unused ports** and **802.1X** | Prevents unauthorized devices from connecting |
| **Static ARP entries on critical hosts** | Protects the gateway and server mappings; operationally heavy at scale |
| **ARP monitoring** | `arpwatch`, IDS sensors, or passive OT monitoring tools alert on binding changes |
| **Rate limiting** | Limit ARP packets per port to contain storms |

**Example**: Cisco IOS-style DAI with a static ARP ACL for a VLAN with statically addressed controllers (syntax and defaults vary by platform and software release):



```
ip arp inspection vlan 10
ip arp inspection validate src-mac dst-mac ip
!
arp access-list PLC-BINDINGS
 permit ip host 10.10.10.11 mac host 001d.9caa.bbcc
 permit ip host 10.10.10.12 mac host 0080.f412.3456
!
ip arp inspection filter PLC-BINDINGS vlan 10 static
!
interface GigabitEthernet1/0/1
 description Uplink to distribution switch
 ip arp inspection trust
!
interface range GigabitEthernet1/0/2 - 24
 description Field devices
 ip arp inspection limit rate 15
```

Notes: untrusted ports are commonly rate-limited to 15 packets per second by default. An over-limit port is typically placed in an error-disabled state, which is a risk for devices that legitimately burst ARP traffic at boot. Test in a lab first. **Many industrial managed switches implement ARP inspection differently or not at all**, so verify feature support.

Wireshark display filters for ARP analysis:



```
arp                                         # all ARP
arp.opcode == 1                             # requests
arp.opcode == 2                             # replies
arp.isgratuitous == 1                       # gratuitous ARP
arp.duplicate-address-detected              # duplicate IP detected by Wireshark
arp.src.proto_ipv4 == 0.0.0.0               # ACD probes
```

### IPv6 Neighbor Discovery

#### Functions and Message Types

NDP (RFC 4861) combines several IPv4 mechanisms (ARP, ICMP Router Discovery, ICMP Redirect) into ICMPv6 messages. Its functions:

- Link-layer address resolution
- Neighbor Unreachability Detection (NUD)
- Duplicate Address Detection (DAD, RFC 4862)
- Router and prefix discovery
- Parameter discovery (hop limit, MTU)
- Address autoconfiguration (SLAAC, RFC 4862)
- Next-hop determination and redirects

| ICMPv6 Type | Message | Purpose |
| --- | --- | --- |
| 133 | Router Solicitation (RS) | Host asks routers to announce themselves |
| 134 | Router Advertisement (RA) | Router announces prefixes, flags, MTU, lifetime |
| 135 | Neighbor Solicitation (NS) | Resolve an address, verify reachability, or perform DAD |
| 136 | Neighbor Advertisement (NA) | Answer to an NS, or unsolicited announcement of a change |
| 137 | Redirect | Router tells a host about a better first hop |

All ND messages are sent with an IPv6 **Hop Limit of 255**. Receivers discard messages with any other value, which proves the packet originated on-link and was not routed.

ND options include Source Link-Layer Address (type 1), Target Link-Layer Address (type 2), Prefix Information (type 3), Redirected Header (type 4), and MTU (type 5).

#### Solicited-Node Multicast Address

Instead of broadcasting, an NS is sent to the **solicited-node multicast address** of the target. It is formed from the fixed prefix `ff02::1:ff00:0/104` and the low-order 24 bits of the target address:

$$\text{SolicitedNode}(A) = \texttt{ff02::1:ff}\,\|\,A[104..127]$$

The corresponding Ethernet multicast MAC is `33:33` followed by the low-order 32 bits of the IPv6 multicast address. Only hosts whose addresses share the same last 24 bits receive and process the packet, which usually means only the target. This reduces the interrupt load on every other node compared with ARP broadcast.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 210" width="700" height="210" font-family="Helvetica, Arial, sans-serif">
<title>Solicited-Node Multicast Mapping (svg_diagram)</title>
<rect width="700" height="210" fill="#ffffff" />
<text x="350" y="26" text-anchor="middle" font-size="15" font-weight="bold" fill="#111111">Solicited-Node Multicast Mapping (svg_diagram)</text>
<rect x="20" y="50" width="190" height="70" fill="#dbe8ff" stroke="#223355" stroke-width="1.5" />
<text x="115" y="75" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">Target IPv6 address</text>
<text x="115" y="97" text-anchor="middle" font-size="11" fill="#111111">fe80::280:f4ff:fe12:3456</text>
<rect x="255" y="50" width="190" height="70" fill="#d6f5dd" stroke="#223355" stroke-width="1.5" />
<text x="350" y="75" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">Solicited-node multicast</text>
<text x="350" y="97" text-anchor="middle" font-size="11" fill="#111111">ff02::1:ff12:3456</text>
<rect x="490" y="50" width="190" height="70" fill="#ffe8c2" stroke="#223355" stroke-width="1.5" />
<text x="585" y="75" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">Ethernet multicast MAC</text>
<text x="585" y="97" text-anchor="middle" font-size="11" fill="#111111">33:33:ff:12:34:56</text>
<line x1="210" y1="85" x2="253" y2="85" stroke="#223355" stroke-width="2" marker-end="url(#arrowhead)" />
<line x1="445" y1="85" x2="488" y2="85" stroke="#223355" stroke-width="2" marker-end="url(#arrowhead)" />
<text x="232" y="150" text-anchor="middle" font-size="10" fill="#111111">append low 24 bits (12:3456)</text>
<text x="232" y="164" text-anchor="middle" font-size="10" fill="#111111">to ff02::1:ff00:0/104</text>
<text x="467" y="150" text-anchor="middle" font-size="10" fill="#111111">prefix 33:33 plus low 32 bits</text>
<text x="467" y="164" text-anchor="middle" font-size="10" fill="#111111">of the multicast address</text>
<text x="350" y="195" text-anchor="middle" font-size="10" fill="#333333">The MAC 00:80:f4:12:34:56 yields the EUI-64 interface ID 0280:f4ff:fe12:3456 (U/L bit flipped).</text>
</svg>

#### Message Formats

**Neighbor Solicitation (type 135)**

| Field | Size | Description |
| --- | --- | --- |
| Type | 1 B | 135 |
| Code | 1 B | 0 |
| Checksum | 2 B | ICMPv6 checksum over the pseudo-header |
| Reserved | 4 B | Zero |
| Target Address | 16 B | Address being resolved or verified |
| Options | Variable | Source Link-Layer Address (omitted when the source is `::`, as in DAD) |

**Neighbor Advertisement (type 136)**

| Field | Size | Description |
| --- | --- | --- |
| Type / Code / Checksum | 4 B | 136 / 0 / checksum |
| Flags | 4 B | **R** (sender is a router), **S** (solicited response), **O** (override existing cache entry), 29 reserved bits |
| Target Address | 16 B | The address whose link-layer address is advertised |
| Options | Variable | Target Link-Layer Address |

**Example**: NS capture for resolving `fe80::280:f4ff:fe12:3456`:



```
Ethernet II, Src: 00:1d:9c:aa:bb:cc, Dst: 33:33:ff:12:34:56
IPv6, Src: fe80::21d:9cff:feaa:bbcc, Dst: ff02::1:ff12:3456, Hop Limit: 255
ICMPv6 Type: Neighbor Solicitation (135)
    Target Address: fe80::280:f4ff:fe12:3456
    ICMPv6 Option: Source link-layer address: 00:1d:9c:aa:bb:cc
```

The NA response is unicast to the solicitor with the S flag set and a Target Link-Layer Address option containing `00:80:f4:12:34:56`.

An **unsolicited NA** (S flag clear, O flag set) is the IPv6 analog of gratuitous ARP. It is sent to the all-nodes address `ff02::1` when a link-layer address changes, for example after a failover.

#### Neighbor Unreachability Detection (NUD)

ARP leaves it to cache aging to discover that a neighbor is gone. IPv6 NUD actively verifies reachability using **upper-layer confirmation** (such as a TCP ACK) or unicast NS probes.

```mermaid
stateDiagram-v2
    [*] --> INCOMPLETE : Packet queued, multicast NS sent
    INCOMPLETE --> REACHABLE : Solicited NA received
    INCOMPLETE --> [*] : No NA after MAX_MULTICAST_SOLICIT, entry removed
    REACHABLE --> STALE : ReachableTime elapsed
    STALE --> DELAY : Packet sent to neighbor
    DELAY --> REACHABLE : Upper-layer confirmation received
    DELAY --> PROBE : DELAY_FIRST_PROBE_TIME elapsed
    PROBE --> REACHABLE : Solicited NA received
    PROBE --> [*] : No NA after MAX_UNICAST_SOLICIT, entry removed
    STALE --> REACHABLE : Solicited NA with override
```

RFC 4861 default constants:

| Constant | Default |
| --- | --- |
| `MAX_MULTICAST_SOLICIT` | 3 |
| `MAX_UNICAST_SOLICIT` | 3 |
| `RETRANS_TIMER` | 1000 ms |
| `REACHABLE_TIME` | 30000 ms |
| `DELAY_FIRST_PROBE_TIME` | 5 s |

#### Duplicate Address Detection and SLAAC

Before a node uses a unicast IPv6 address, the address is **tentative**. The node sends an NS with:

- Source address: `::` (unspecified)
- Destination: solicited-node multicast address of the tentative address
- Target: the tentative address
- No Source Link-Layer Address option

If an NA or another DAD NS for the same target arrives, the address is a duplicate and must not be used. Otherwise, after `DupAddrDetectTransmits` (default 1) probes with `RetransTimer` spacing, the address becomes preferred. Optimistic DAD (RFC 4429) and Enhanced DAD (RFC 7527) refine this behavior.

**Stateless Address Autoconfiguration (SLAAC)** builds addresses from RA prefixes:

1. The host forms a link-local address (`fe80::/64` plus an interface identifier) and runs DAD.
2. The host sends an RS to `ff02::2` or waits for periodic RAs.
3. For each Prefix Information option with the **A** (autonomous) flag set and a 64-bit prefix, the host forms a global address and runs DAD.
4. The **M** flag directs hosts to use DHCPv6 for addresses. The **O** flag directs them to use DHCPv6 for other configuration only.

Interface identifiers may be modified EUI-64 (derived from the MAC), stable opaque identifiers (RFC 7217), or temporary privacy addresses (RFC 8981). In industrial networks, stable or manually assigned addresses are generally preferred so that device addresses are predictable for firewall rules, historians, and diagnostics.

IPv6 adoption among field-level devices (drives, I/O, sensors) remains limited compared to IPv4 [Inference], but supervisory and gateway layers increasingly support dual stack. Check each product's IPv6 support before enabling it.

#### Router Discovery and Redirects

Routers send RAs periodically to `ff02::1` and in reply to RS messages. An RA carries the router lifetime (zero means "not a default router"), prefix information, MTU, and the hop-limit hint. **Redirect** messages (type 137, analogous to ICMPv4 type 5) tell a host that a better first hop exists on-link. In control networks, redirects can be disabled on routers and honored by hosts only when needed, because they are a route-manipulation vector.

#### ARP and ND Comparison

| Aspect | ARP (IPv4) | NDP (IPv6) |
| --- | --- | --- |
| Specification | RFC 826 | RFC 4861, RFC 4862 |
| Layer / carrier | Own EtherType (`0x0806`) | ICMPv6 inside IPv6 |
| Resolution transport | Link-layer broadcast | Solicited-node multicast |
| Reachability tracking | Cache aging only (plus implementation NUD on some OSs) | Built-in NUD with defined states |
| Duplicate address detection | Optional ACD (RFC 5227) | Built-in DAD |
| Router discovery | Separate (DHCP, ICMP Router Discovery) | Router Advertisement / Solicitation |
| Autoconfiguration | DHCP, BOOTP, link-local ACD | SLAAC and DHCPv6 |
| Redirects | ICMPv4 Redirect | ND Redirect |
| Authentication | None | None by default. SEND (RFC 3971) is rarely deployed |
| Broadcast load on hosts | Every host processes every request | Mostly only the target processes the NS |

#### ND Security

NDP has the same trust model as ARP: any on-link node can send an NA or RA. Typical attacks and controls:

| Attack | Control |
| --- | --- |
| **Rogue Router Advertisement** (traffic redirection, DoS) | **RA Guard** (RFC 6105) on access ports |
| **NA spoofing** | ND inspection / IPv6 snooping on switches, static neighbor entries |
| **Neighbor cache exhaustion** by scanning a /64 | Rate limiting, ND cache size limits, smaller prefixes where appropriate, guidance in RFC 6583 |
| **DAD DoS** (attacker answers every DAD probe) | Port security, 802.1X, snooping |
| **SEND** (cryptographically generated addresses) | RFC 3971, rarely supported in practice |

If IPv6 is not used on an OT network segment, a defensive practice is to disable it on hosts or filter ICMPv6 ND at the access layer, so that unmanaged IPv6 stacks cannot be abused as an unmonitored channel. Behavior depends on the OS, so verify before disabling it, because some platform components may depend on IPv6 loopback.

### Linux Configuration and Tuning

**Multi-homed industrial gateways** (two NICs in different subnets, for example a protocol converter between a cell network and a plant network) can suffer **ARP flux**: Linux, by default, answers an ARP request for any local IP on any interface, so a neighbor may learn the "wrong" interface's MAC. The usual fix:

```bash
# /etc/sysctl.d/90-arp.conf
net.ipv4.conf.all.arp_ignore = 1       # reply only if target IP is configured on the receiving interface
net.ipv4.conf.all.arp_announce = 2     # use the best local address on the outgoing interface as ARP source
net.ipv4.conf.all.arp_notify = 1       # send gratuitous ARP when an interface comes up or its address changes

# Larger neighbor table for big flat networks (defaults: 128 / 512 / 1024)
net.ipv4.neigh.default.gc_thresh1 = 512
net.ipv4.neigh.default.gc_thresh2 = 2048
net.ipv4.neigh.default.gc_thresh3 = 4096

# Timers (defaults shown)
net.ipv4.neigh.default.base_reachable_time_ms = 30000
net.ipv4.neigh.default.gc_stale_time = 60
```

Apply with `sysctl --system`.

| Parameter | Effect |
| --- | --- |
| `arp_ignore` | 0 = reply for any local address (default). 1 = only if the target is on the receiving interface. 2 = additionally require the sender to be in the same subnet |
| `arp_announce` | 0 = any local address as source. 1 = prefer same-subnet. 2 = always select the best local address for the target |
| `arp_notify` | Send gratuitous ARP on link-up or address change |
| `arp_accept` | Accept gratuitous ARP to create new cache entries |
| `gc_thresh1/2/3` | Neighbor table garbage collection thresholds (soft minimum, soft maximum, hard maximum) |

IPv6 equivalents:

```bash
ip -6 neigh show
sysctl -w net.ipv6.conf.eth0.accept_ra=0          # ignore Router Advertisements (static design)
sysctl -w net.ipv6.conf.eth0.autoconf=0           # no SLAAC
sysctl -w net.ipv6.conf.eth0.dad_transmits=1      # DAD probe count
sysctl -w net.ipv6.conf.eth0.use_tempaddr=0       # disable privacy addresses

ip -6 neigh add fd00:10::20 lladdr 00:80:f4:12:34:56 dev eth0 nud permanent
rdisc6 eth0                                       # send RS, print RAs (ndisc6 package)
ndisc6 fd00:10::20 eth0                           # send NS, print NA (ndisc6 package)
```

### Scripting Examples

**Passive binding monitor** (requires `scapy` and root privileges). This watches ARP traffic and reports new bindings and changes, helping detect duplicate IPs, device swaps, failover events, and spoofing. Passive monitoring is the preferred method on live control networks.

```python
#!/usr/bin/env python3
import time
from scapy.all import sniff, ARP

bindings = {}  # ip -> (mac, first_seen)

def handle(pkt):
    if ARP not in pkt:
        return
    a = pkt[ARP]
    if a.op not in (1, 2):           # 1 = request, 2 = reply
        return
    ip, mac = a.psrc, a.hwsrc.lower()
    if ip == "0.0.0.0":              # ACD probe, sender IP is unspecified
        return
    known = bindings.get(ip)
    if known is None:
        bindings[ip] = (mac, time.time())
        print(f"[NEW]    {ip} -> {mac}")
    elif known[0] != mac:
        print(f"[CHANGE] {ip}: {known[0]} -> {mac} "
              f"(duplicate IP, device swap, failover, or spoofing)")
        bindings[ip] = (mac, time.time())

sniff(filter="arp", prn=handle, store=False, iface="eth0")
```

**Output**:



```
[NEW]    192.168.1.1 -> 00:1d:9c:aa:bb:01
[NEW]    192.168.1.20 -> 00:80:f4:12:34:56
[CHANGE] 192.168.1.20: 00:80:f4:12:34:56 -> 00:1d:9c:aa:bb:99 (duplicate IP, device swap, failover, or spoofing)
```

**Active resolution** (multiple replies for one IP indicate a duplicate address):

```python
from scapy.all import Ether, ARP, srp

def resolve(ip, iface="eth0", timeout=2):
    frame = Ether(dst="ff:ff:ff:ff:ff:ff") / ARP(op=1, pdst=ip)
    answered, _ = srp(frame, iface=iface, timeout=timeout, verbose=False)
    return [(rcv[ARP].psrc, rcv[ARP].hwsrc) for _, rcv in answered]

replies = resolve("192.168.1.20")
if len(replies) > 1:
    print("DUPLICATE IP:", replies)
elif replies:
    print("Resolved:", replies[0])
else:
    print("No reply")
```

**IPv6 Neighbor Solicitation** (the source address is left to Scapy's route selection. For link-local targets you may need to set `src` and the interface explicitly):

```python
import socket
from scapy.all import (Ether, IPv6, ICMPv6ND_NS, ICMPv6NDOptSrcLLAddr,
                       ICMPv6NDOptDstLLAddr, srp1, get_if_hwaddr)
from scapy.utils6 import in6_getnsma, in6_getnsmac

def nd_resolve(target, iface="eth0", timeout=2):
    nsma = in6_getnsma(socket.inet_pton(socket.AF_INET6, target))
    dst_ip = socket.inet_ntop(socket.AF_INET6, nsma)
    dst_mac = in6_getnsmac(nsma)
    src_mac = get_if_hwaddr(iface)
    pkt = (Ether(src=src_mac, dst=dst_mac)
           / IPv6(dst=dst_ip, hlim=255)
           / ICMPv6ND_NS(tgt=target)
           / ICMPv6NDOptSrcLLAddr(lladdr=src_mac))
    ans = srp1(pkt, iface=iface, timeout=timeout, verbose=False)
    if ans and ans.haslayer(ICMPv6NDOptDstLLAddr):
        return ans[ICMPv6NDOptDstLLAddr].lladdr
    return None
```

**Caution**: Active probing and scanning on live control networks can disrupt fragile legacy devices. Test in a lab, use low rates, and prefer passive capture (SPAN or TAP) where possible. Behavior may vary by device and firmware.

### Troubleshooting

| Symptom | Likely Causes | Diagnostic Steps |
| --- | --- | --- |
| Entry `INCOMPLETE` or `FAILED` | Device off, wrong VLAN, wrong IP or mask, cable fault, port blocked | Verify link and VLAN, `arping`, capture on the switch port |
| Intermittent connectivity, MAC for one IP flaps | **Duplicate IP address** | Capture ARP, look for two SHA values for one SPA, check device ACD status, scan MAC tables |
| Connection works after reboot, then fails | Duplicate IP, or stale cache after a device swap | Compare ARP cache MAC with the device label, flush the cache, look for gratuitous ARP at boot |
| Loss for seconds after ring or STP reconfiguration | MAC table flush and re-learning, flooding | Check ring protocol events and switch logs |
| Wrong MAC for the gateway | Proxy ARP, ARP spoofing, VRRP misconfiguration | Compare with the known gateway MAC, check DAI logs, `arpwatch` |
| Large ARP broadcast rates | Loop, scanner, faulty NIC, large flat subnet | Check port counters, locate the sender by SHA, review storm control |
| Device reachable from some hosts but not others | Subnet mask mismatch, proxy ARP masking, VLAN trunk issue | Compare masks and gateways on both ends |
| Slow first connection after idle | Cache expiry, ACD at start-up, small ARP table | Capture the first connection, measure the ARP RTT, review ARP table size |
| `169.254.x.x` address on a device | DHCP or BOOTP failed, link-local fallback | Check the address server and VLAN, and the DHCP relay |

Useful commands:

```bash
arping -I eth0 -c 3 192.168.1.20         # does the host answer ARP? (works even if ICMP is blocked)
ip neigh show 192.168.1.20
tcpdump -n -e -i eth0 arp
tcpdump -n -e -i eth0 'icmp6 and (ip6[40] == 135 or ip6[40] == 136)'
```

On Windows, the TCP/IP stack commonly logs address conflicts to the system event log (Event ID 4199, source Tcpip), and Cisco IOS logs `%IP-4-DUPADDR`. Exact messages vary by version.

### Design Best Practices for Industrial Networks

1. **Keep broadcast domains small.** One VLAN or subnet per cell or functional zone limits ARP and ND load and attack surface. Use routing between zones, and remember that off-subnet traffic depends on the default gateway's ARP and ND state.
2. **Use static, documented addressing** for controllers, drives, and I/O, and maintain an IP-to-MAC inventory (it also feeds DAI static ACLs and passive monitoring baselines).
3. **Enable ACD where supported**, and budget the extra 4 to 7 seconds of start-up time into cold-start sequences.
4. **Prefer virtual MACs** on redundant gateways (VRRP, HSRP) and require gratuitous ARP on server and PLC failover.
5. **Know the cache timers** on critical peers (SCADA server, HMI, gateway) so failover and device-replacement behavior is predictable.
6. **Check ARP table sizes** on embedded gateways that talk to many devices.
7. **Apply layer-2 protections** where the switch supports them: DAI with static bindings, port security, storm control, unused-port shutdown, 802.1X.
8. **Use multicast filtering (IGMP snooping)** so multicast I/O does not flood to ports that do not need it. It also reduces unnecessary processing on field devices.
9. **Monitor passively** for binding changes, gratuitous ARP bursts, and duplicate addresses.
10. **If IPv6 is enabled, secure it explicitly** (RA Guard, ND inspection, static addressing), and if unused, restrict it deliberately rather than leave an unmanaged stack running.
11. **Document failure signatures.** For each critical device, record expected ARP behavior at boot and after replacement, so maintenance staff can distinguish a normal re-learn delay from a fault.

**Conclusion**

ARP and Neighbor Discovery are the small, mostly invisible mechanisms that glue IP-based industrial protocols to the Ethernet link layer. ARP is simple, broadcast-based, and unauthenticated, which makes duplicate addresses, stale caches after device replacement, ring-recovery transients, and spoofing the typical field problems. IPv6 ND improves efficiency through solicited-node multicast and adds NUD and DAD, but shares the same fundamental trust model. Reliable operation comes from small broadcast domains, disciplined static addressing, address conflict detection, correct failover signaling (virtual MACs and gratuitous ARP or unsolicited NA), switch-level inspection, and passive monitoring of IP-to-MAC bindings.

**Related Topics**

- IPv4 addressing, subnetting, and default gateway design for control networks
- DHCP, BOOTP, and DHCPv6 in OT environments (including DHCP snooping and relay)
- VLANs, trunking, and Layer 3 segmentation for cell and area zones
- Spanning Tree, DLR, MRP, and PRP/HSR redundancy behavior
- IGMP and MLD snooping for multicast I/O
- ICMP and ICMPv6 diagnostics and filtering
- IEC 62443 zones, conduits, and network security controls
- Passive OT network monitoring and anomaly detection
- NAT and 1:1 NAT for machine network replication
- IPv6 adoption and dual-stack strategies in industrial automation