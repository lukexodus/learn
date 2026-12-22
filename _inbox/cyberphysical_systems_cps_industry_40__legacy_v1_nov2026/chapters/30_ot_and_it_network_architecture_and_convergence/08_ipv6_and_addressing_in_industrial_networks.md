## IPv6 and Addressing in Industrial Networks


### Scope and Purpose

IPv6 (Internet Protocol version 6, specified in RFC 8200) replaces the 32-bit IPv4 address space with 128-bit addresses and changes how addresses are assigned (SLAAC, DHCPv6), how neighbors are discovered (Neighbor Discovery Protocol, NDP) and how multicast is scoped. In Cyber-Physical Systems (CPS) and Industry 4.0 environments, IPv6 matters because of device-count growth (IIoT sensors, edge nodes, private 5G), IT/OT convergence, cloud and edge integration, and constrained wireless networks built natively on IPv6 (6LoWPAN, Thread, ISA100.11a). It must coexist with a large installed base of IPv4-only controllers, drives and field devices.

**Key Points**

- IPv6 addresses are 128 bits. A standard subnet is a /64, and a site typically receives a /48 (65,536 subnets).
- Many deterministic industrial protocols (PROFINET RT/IRT, EtherCAT, GOOSE, Sampled Values, TSN streams) run at Layer 2 and are unaffected by IP version. IP-based supervisory and information-layer protocols (OPC UA, MQTT, Modbus TCP, MMS) depend on the device's IP stack.
- Device IPv6 support is uneven in brownfield plants. Most real deployments are dual-stack or IPv6 above the control layer with IPv4 islands below it. Verify support per device and firmware.
- Security posture changes: ICMPv6 cannot be blanket-blocked, Router Advertisements need guarding, and "shadow IPv6" (enabled but unmanaged) is a real risk on OT hosts.
- A disciplined, nibble-aligned address plan mapped to the Purdue model and IEC 62443 zones is the central design deliverable.

### Why IPv6 Matters for OT/IT Convergence

| Driver | Explanation |
| --- | --- |
| Scale | Large plants, smart grids and logistics sites exhaust practical IPv4 private space (RFC 1918) and force NAT overlap between acquired sites or tenants. |
| Convergence | IT, cloud, and carrier networks are increasingly IPv6-capable, and some 5G cores and cloud services favor or require IPv6. 3GPP PDU sessions support IPv4, IPv6, IPv4v6, Ethernet and unstructured types. |
| End-to-end addressing | Removes NAT-induced complexity for remote access, edge-to-cloud telemetry and multi-site OPC UA or MQTT architectures. |
| Native IPv6 field networks | 6LoWPAN, Thread, and ISA100.11a build on IPv6, with border routers connecting them to plant networks. |
| Operational simplicity | Hierarchical, summarizable prefix plans replace patchwork private-subnet overlap and renumbering. |

Not every driver applies equally to every plant. Many closed OT networks gain little from IPv6 today, so the decision should follow an assessment, not a mandate.

### IPv6 Fundamentals Refresher

#### Address Space and Notation

The address space contains $2^{128} \approx 3.4 \times 10^{38}$ addresses. A /48 site allocation divided into /64 subnets gives:

$$2^{64-48} = 2^{16} = 65{,}536 \text{ subnets}$$

and each /64 holds $2^{64}$ interface identifiers.

Text representation follows RFC 5952, the canonical form:

- Lowercase hexadecimal.
- Leading zeros in each 16-bit group are dropped.
- The longest run of two or more all-zero groups is replaced by `::` (leftmost run wins ties). A single zero group is not compressed.
- Prefix notation is `address/length`, e.g. `fd12:3456:789a:1201::/64`.
- URLs require brackets, e.g. `opc.tcp://[fd12:3456:789a:1201::100]:4840`.
- Link-local addresses need a zone identifier, e.g. `fe80::1%eth0`. Zone-ID handling in application URLs is inconsistent across stacks, so prefer routable (ULA or GUA) addresses for application endpoints.

#### Address Types

| Type | Prefix | Scope | Industrial use |
| --- | --- | --- | --- |
| Global unicast (GUA) | `2000::/3` | Global | Internet-reachable or provider-assigned addressing, DMZ and cloud edge, public-facing services. |
| Unique local (ULA) | `fc00::/7` (`fd00::/8` in practice, RFC 4193) | Organization or site | Internal control and supervisory networks. Stable and not globally routed. |
| Link-local | `fe80::/10` | Single link | NDP, routing-protocol adjacencies, first-hop gateway virtual addresses. Present on every IPv6 interface. |
| Multicast | `ff00::/8` | Scope encoded in address | Neighbor Discovery, MLD, device discovery, R-GOOSE, PTP, application multicast. |
| Loopback | `::1/128` | Host | Local services. |
| Unspecified | `::/128` | n/a | Source address during DAD and DHCPv6 Solicit. |
| IPv4-mapped | `::ffff:0:0/96` | Host-internal | Dual-stack socket representation, not routed. |
| Documentation | `2001:db8::/32` | n/a | Examples and training material. |
| NAT64 well-known | `64:ff9b::/96` | Global IPv4 only | IPv6-to-IPv4 translation (see Transition Strategies). |

A subnet-router anycast address (the prefix with an all-zero interface ID) exists on every subnet, but it is rarely used in OT designs.

#### Multicast Structure

An IPv6 multicast address has the form `ff` + flags (4 bits) + scope (4 bits) + group ID. Common scope values are `1` interface-local, `2` link-local, `4` admin-local, `5` site-local, `8` organization-local, and `e` global.

| Address | Meaning |
| --- | --- |
| `ff02::1` | All nodes on link |
| `ff02::2` | All routers on link |
| `ff02::1:2` | All DHCPv6 relay agents and servers |
| `ff02::1:ffXX:XXXX` | Solicited-node multicast (last 24 bits of the unicast address) |
| `ff0x::181`, `ff02::6b` | IEEE 1588 PTP primary and peer-delay groups (Annex E, UDP over IPv6) |

IPv6 uses Multicast Listener Discovery (MLDv2, RFC 3810) instead of IGMP. Layer 2 switches carrying IPv6 multicast, which includes NDP's solicited-node groups, need MLD snooping where multicast filtering is used, just as IGMP snooping is used for IPv4.

#### IPv6 Header

The IPv6 base header is a fixed 40 bytes: Version (4 bits), Traffic Class (8), Flow Label (20), Payload Length (16), Next Header (8), Hop Limit (8), Source Address (128), Destination Address (128). Compared with IPv4:

- There is no header checksum and no router fragmentation. Only the source may fragment, using a Fragment extension header.
- Options move to extension headers (Hop-by-Hop, Routing, Fragment, Destination Options, AH, ESP), and many middleboxes drop packets carrying uncommon extension headers.
- The minimum link MTU is 1280 bytes, and Path MTU Discovery relies on ICMPv6 Packet Too Big messages.
- Traffic Class carries DSCP and ECN, so existing QoS mappings (e.g., for time-sensitive or control-priority traffic) carry over.

**Example** (small-payload overhead): A Modbus TCP read request has a 12-byte application data unit (7-byte MBAP header + 5-byte PDU). With Ethernet (14) + IP + TCP (20) + payload + FCS (4):

- IPv4: $14 + 20 + 20 + 12 + 4 = 70$ bytes
- IPv6: $14 + 40 + 20 + 12 + 4 = 90$ bytes

$$\frac{90}{70} \approx 1.29$$

That is roughly 29% larger on the wire for this tiny frame. At 100 Mbit/s or 1 Gbit/s this is usually negligible, but it matters on constrained links (802.15.4, serial-over-IP backhaul, narrowband radio).

#### Interface Identifiers

An interface identifier (IID) is the low 64 bits of a unicast address. Common generation methods:

| Method | Reference | Notes |
| --- | --- | --- |
| Modified EUI-64 | RFC 4291 | Derived from the MAC address: insert `ff:fe`, flip the universal/local bit. Predictable and traceable. |
| Stable opaque | RFC 7217 | Hash of prefix, interface, secret key. Stable per prefix, not derivable from the MAC. Suited to fixed assets. |
| Temporary (privacy) | RFC 8981 | Short-lived random addresses for outbound client sessions. Generally undesirable on fixed OT assets that must match static ACLs and inventories. |
| Static / DHCPv6 | RFC 8415 | Human-planned or server-assigned. Preferred for PLCs, servers, gateways. |

**Example** (EUI-64): MAC `00:1b:1b:aa:bb:cc` becomes IID `021b:1bff:feaa:bbcc` (flip bit `0x02` of the first byte, insert `ff:fe`). The link-local address is `fe80::21b:1bff:feaa:bbcc` and its solicited-node multicast address is `ff02::1:ffaa:bbcc`.

An IID collision under random 64-bit generation follows the birthday approximation $p \approx \frac{n^2}{2 \cdot 2^{64}}$. For $n = 10{,}000$ devices on one /64:

$$p \approx \frac{10^{8}}{3.69 \times 10^{19}} \approx 2.7 \times 10^{-12}$$

Duplicate Address Detection (DAD) still runs to catch collisions and misconfiguration.

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 330" width="100%" role="img" aria-label="IPv6 address structure for an industrial site plan">
<text x="400" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#1a1a1a">IPv6 Address Structure for an Industrial Site Plan (svg_diagram)</text>
<rect x="10" y="40" width="780" height="280" rx="8" fill="#ffffff" stroke="#999999" />
<rect x="20" y="60" width="285" height="50" fill="#cfe8ff" stroke="#1a1a1a" />
<text x="162" y="82" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#1a1a1a">Prefix: ULA fd + 40-bit Global ID</text>
<text x="162" y="100" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">48 bits (site /48)</text>
<rect x="305" y="60" width="95" height="50" fill="#ffe6a8" stroke="#1a1a1a" />
<text x="352" y="82" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#1a1a1a">Subnet ID</text>
<text x="352" y="100" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">16 bits</text>
<rect x="400" y="60" width="380" height="50" fill="#d6f5d6" stroke="#1a1a1a" />
<text x="590" y="82" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#1a1a1a">Interface ID (device)</text>
<text x="590" y="100" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">64 bits</text>
<line x1="305" y1="110" x2="20" y2="170" stroke="#1a1a1a" stroke-dasharray="4 3" />
<line x1="400" y1="110" x2="780" y2="170" stroke="#1a1a1a" stroke-dasharray="4 3" />
<rect x="20" y="170" width="190" height="55" fill="#ffd9d9" stroke="#1a1a1a" />
<text x="115" y="193" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#1a1a1a">Zone / level nibble</text>
<text x="115" y="212" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">4 bits (e.g. 1 = L1)</text>
<rect x="210" y="170" width="190" height="55" fill="#e8d9ff" stroke="#1a1a1a" />
<text x="305" y="193" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#1a1a1a">Area / line nibble</text>
<text x="305" y="212" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">4 bits (e.g. 2)</text>
<rect x="400" y="170" width="380" height="55" fill="#ffe6a8" stroke="#1a1a1a" />
<text x="590" y="193" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#1a1a1a">Cell / VLAN byte</text>
<text x="590" y="212" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">8 bits (e.g. 01)</text>
<text x="400" y="265" text-anchor="middle" font-family="monospace" font-size="13" fill="#1a1a1a">fd12:3456:789a:1201:21b:1bff:feaa:bbcc</text>
<text x="400" y="288" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">Example: site fd12:3456:789a::/48, subnet 1201 = Level 1, Area 2, Cell 01</text>
<text x="400" y="306" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1a1a1a">Illustrative allocation. The Global ID shown is an example, generate your own random 40 bits (RFC 4193).</text>
</svg>

### Neighbor Discovery and Address Configuration

#### Neighbor Discovery Protocol

NDP (RFC 4861) replaces ARP, ICMP Router Discovery and ICMP Redirect, using ICMPv6 messages with Hop Limit 255 so that off-link senders are rejected.

| Message | ICMPv6 type | Function |
| --- | --- | --- |
| Router Solicitation (RS) | 133 | Host asks for RAs. |
| Router Advertisement (RA) | 134 | Router announces prefixes, flags, default-router lifetime, MTU, optionally DNS (RDNSS, RFC 8106). |
| Neighbor Solicitation (NS) | 135 | Address resolution, DAD, Neighbor Unreachability Detection. |
| Neighbor Advertisement (NA) | 136 | Reply to NS or unsolicited update. |
| Redirect | 137 | Better first-hop notification. |

Because there is no broadcast, NS messages are sent to the solicited-node multicast group, which keeps ND traffic off devices that are not the target. This helps endpoint CPU load on constrained controllers, provided the switches handle multicast correctly (MLD snooping).

#### SLAAC and DHCPv6

Stateless Address Autoconfiguration (SLAAC, RFC 4862) lets a host form its own address from a /64 prefix in an RA plus an IID. DHCPv6 (RFC 8415) provides stateful assignment and other parameters. A DHCPv6 server does not provide a default gateway, because that always comes from RAs.

| RA flags | Behavior | Typical OT fit |
| --- | --- | --- |
| A=1, M=0, O=0 | Pure SLAAC (DNS via RDNSS option) | Large numbers of wireless sensors, workstation and edge segments. |
| A=1, M=0, O=1 | SLAAC + stateless DHCPv6 (DNS, NTP, other options) | General IT-like segments. |
| A=0, M=1 | Stateful DHCPv6 addresses | Controlled segments needing reservations and an audit trail. |
| RAs suppressed, static addressing | Manual or provisioning-tool assignment | PLCs, drives, safety systems, servers with fixed addresses. |

Notes:

- SLAAC requires /64 subnets. Do not subnet below /64 for hosts, except /127 on point-to-point router links (RFC 6164) or /128 for loopbacks.
- DHCPv6 identifies clients by DUID/IAID rather than MAC address. MAC-based reservations depend on relay support for the Client Link-Layer Address option (RFC 6939) or on pre-registered DUIDs. Behavior varies by server product.
- Router Preference (RFC 4191) and tuned RA intervals help first-hop failover. First-hop redundancy uses VRRPv3 (RFC 5798) or vendor equivalents with a shared virtual link-local gateway address.
- PRP/HSR (IEC 62439-3) and rapid ring protocols operate at Layer 2 and are independent of IP version.

### Protocol and Device Support

| Protocol / technology | Transport | IPv6 considerations |
| --- | --- | --- |
| PROFINET IO RT/IRT | Layer 2 (EtherType 0x8892) | Cyclic data is not IP-based. DCP assigns IPv4 parameters. IPv6 for IO and engineering functions is not generally available [Unverified: confirm per device conformance class and firmware]. |
| EtherCAT | Layer 2 (EtherType 0x88A4) | Not IP-based. Gateways and mailbox protocols (EoE) carry IP independently. |
| EtherNet/IP (CIP) | TCP/UDP 44818, UDP 2222 | IPv6 support has been addressed in ODVA specifications, but device-level support varies widely [Unverified: check vendor documentation]. |
| Modbus TCP | TCP 502 | Transport-agnostic. IPv6 depends on the device TCP/IP stack. |
| OPC UA | `opc.tcp` 4840, HTTPS | IPv6 literals supported in endpoint URLs. Usually the first protocol to cross IPv6-capable IT/OT boundaries. |
| MQTT / AMQP | TCP 1883, 8883 / 5672 | Work over IPv6 where broker and client stacks support it. |
| IEC 61850 MMS | TCP 102 | Works over IPv6 where stacks support it. GOOSE and Sampled Values are Layer 2. R-GOOSE and R-SV (IEC 61850-90-5) use UDP/IP multicast. |
| DNP3 | TCP/UDP 20000 | Stack-dependent. |
| BACnet/IPv6 | UDP 47808 | Defined in Annex U of the BACnet standard. |
| IEEE 1588 PTP | L2 or UDP/IP | IPv6 mapping in Annex E. Industrial profiles (802.1AS, power profiles) are generally Layer 2. |
| TSN (802.1Qbv/Qbu/CB) | Layer 2 | IP-agnostic. IPv6 traffic maps via Traffic Class/DSCP and VLAN PCP. |
| 6LoWPAN / Thread / ISA100.11a | IEEE 802.15.4 | IPv6-native. WirelessHART uses its own network layer and reaches IP through gateways. |

**Conclusion (protocol support):** Treat every OT device as IPv4-only until its datasheet, conformance statement and a lab test prove otherwise. Behavior varies by vendor, stack version and firmware.

### Addressing Architecture

#### Mapping to Purdue Model and IEC 62443

IEC 62443 organizes assets into zones connected by conduits. The Purdue model (Levels 0–5, plus a Level 3.5 industrial DMZ) is the common reference for placement. An IPv6 plan should make zone boundaries obvious from the prefix, so firewall rules, ACLs and log analysis can match on short, summarizable prefixes.

```mermaid
flowchart TD
    subgraph L45["Level 4-5 Enterprise: GUA from provider"]
        ERP["ERP / MES / Cloud gateway"]
    end
    subgraph L35["Level 3.5 Industrial DMZ: fd12:3456:789a:4201::/64"]
        GW["OPC UA proxy / Historian replica / Remote access broker"]
    end
    subgraph L3["Level 3 Operations: fd12:3456:789a:3201::/64"]
        HIST["Historian / MES / Engineering"]
    end
    subgraph L2["Level 2 Supervisory: fd12:3456:789a:2201::/64"]
        SCADA["SCADA / HMI"]
    end
    subgraph L1["Level 1 Control: fd12:3456:789a:1201::/64"]
        PLC["PLC / DCS controller"]
    end
    subgraph L0["Level 0 Field: IPv4 islands, Layer 2 fieldbus, 6LoWPAN"]
        IO["Drives / IO / Sensors"]
    end
    ERP -- "firewall conduit" --> GW
    GW -- "firewall conduit" --> HIST
    HIST --> SCADA
    SCADA -- "OPC UA TCP 4840" --> PLC
    PLC --> IO
    BR["IPv4 gateway / NAT64 / 6LoWPAN border router"] -.-> IO
    BR -.-> PLC
```

#### Prefix Allocation Strategy

- Choose between GUA (provider-independent or provider-assigned) and ULA for internal OT. ULA gives stability and keeps OT addresses out of the global routing system, but dual-stack hosts using default address selection (RFC 6724) rank ULA destinations below IPv4 in the default policy table. Name resolution returning both A and AAAA records can therefore steer traffic to IPv4. Behavior varies by OS and configuration, so test it.
- Generate ULA Global IDs randomly (40 bits, RFC 4193). Sequential or memorable values raise the collision probability when sites merge. For $k$ independently generated Global IDs, the pairwise collision probability is roughly $\frac{k^2}{2^{41}}$. With $k = 100$ that is about $4.5 \times 10^{-9}$.
- Allocate a /48 per site. Use nibble boundaries (/48, /52, /56, /60, /64) so prefixes align with hex digits and read easily in logs and ACLs.
- Keep a stable allocation per zone so firewall policy references summarized prefixes, not individual host lists.
- Avoid NAT66. If prefix independence is needed, use Network Prefix Translation (NPTv6, RFC 6296), which is stateless and 1:1.

#### Example Subnet ID Allocation

| Bits | Field | Example values |
| --- | --- | --- |
| 15–12 | Zone / Purdue level | `0` infrastructure, `1` L1 control, `2` L2 supervisory, `3` L3 operations, `4` DMZ, `5` enterprise-facing, `8` wireless |
| 11–8 | Area / production line | `0`–`f` |
| 7–0 | Cell, VLAN or function | `00`–`ff` |

This is one possible scheme. Adjust it to your plant structure and tooling (IPAM, VLAN numbering, and so on).

#### Host Assignment Conventions

| Device class | Method | Convention |
| --- | --- | --- |
| Default gateway / FHRP | Static | `::1` (virtual), `::2`/`::3` physical |
| Infrastructure (switches, firewalls) | Static | `::10`–`::ff` |
| PLCs, safety controllers, drives | Static or DHCPv6 reservation | `::100`–`::1ff` |
| Servers (historian, SCADA, OPC UA) | Static | `::200`–`::2ff` |
| HMIs and workstations | DHCPv6 or SLAAC with stable IIDs | pool |
| Wireless/6LoWPAN nodes | SLAAC | derived from the 802.15.4 address |

A /64 cannot be exhaustively scanned, which reduces blind reconnaissance. It does not replace segmentation, authentication or monitoring, because attackers can still learn addresses from DNS, logs, multicast and NDP.

#### Address Plan Generation

**Example** (Python, standard library):

```python
import ipaddress

site = ipaddress.IPv6Network("fd12:3456:789a::/48")
levels = {0x1: "L1-control", 0x2: "L2-supervisory",
          0x3: "L3-operations", 0x4: "DMZ-3.5"}

def subnet(level: int, area: int, cell: int) -> ipaddress.IPv6Network:
    subnet_id = (level << 12) | (area << 8) | cell
    base = int(site.network_address) | (subnet_id << 64)
    return ipaddress.IPv6Network((base, 64))

def eui64(prefix: str, mac: str) -> ipaddress.IPv6Address:
    b = bytearray(int(x, 16) for x in mac.split(":"))
    b[0] ^= 0x02                                   # flip U/L bit
    iid = bytes(b[:3]) + b"\xff\xfe" + bytes(b[3:])
    net = ipaddress.IPv6Network(prefix)
    return ipaddress.IPv6Address(int(net.network_address) |
                                 int.from_bytes(iid, "big"))

for lvl, name in levels.items():
    print(f"{name:16} {subnet(lvl, 2, 1)}")

print(eui64("fd12:3456:789a:1201::/64", "00:1b:1b:aa:bb:cc"))
```

**Output**



```
L1-control       fd12:3456:789a:1201::/64
L2-supervisory   fd12:3456:789a:2201::/64
L3-operations    fd12:3456:789a:3201::/64
DMZ-3.5          fd12:3456:789a:4201::/64
fd12:3456:789a:1201:21b:1bff:feaa:bbcc
```

### Configuration Examples

The following are illustrative and syntax and defaults vary by platform and software version. Validate in a lab before production use.

**Example** (Layer 3 switch, Cisco IOS-style, static addressing plus RA Guard):



```
ipv6 unicast-routing
!
ipv6 nd raguard policy HOST-PORT
 device-role host
ipv6 nd raguard policy ROUTER-PORT
 device-role router
!
interface Vlan1201
 description L1 Area2 Cell01
 ipv6 address FD12:3456:789A:1201::1/64
 ipv6 nd prefix FD12:3456:789A:1201::/64 no-autoconfig
 ipv6 nd managed-config-flag
 ipv6 nd other-config-flag
!
interface GigabitEthernet1/0/10
 description PLC access port
 switchport mode access
 switchport access vlan 1201
 ipv6 nd raguard attach-policy HOST-PORT
!
interface GigabitEthernet1/0/48
 description Uplink to distribution
 ipv6 nd raguard attach-policy ROUTER-PORT
```

On some switch platforms IPv6 forwarding and ACL capacity depend on the hardware resource template (TCAM allocation), so confirm the dual-stack profile is selected and capacity is adequate.

**Example** (Linux host, static OT addressing):

```bash
# Disable SLAAC and RA acceptance on a fixed OT asset
sysctl -w net.ipv6.conf.eth0.accept_ra=0
sysctl -w net.ipv6.conf.eth0.autoconf=0
sysctl -w net.ipv6.conf.eth0.use_tempaddr=0
sysctl -w net.ipv6.conf.eth0.addr_gen_mode=2   # stable-privacy (RFC 7217) for link-local

ip -6 addr add fd12:3456:789a:1201::100/64 dev eth0
ip -6 route add default via fd12:3456:789a:1201::1

# Verify
ip -6 addr show dev eth0
ip -6 neigh show dev eth0
ip -6 route show
```

### Transition Strategies

| Strategy | Mechanism | OT suitability |
| --- | --- | --- |
| Dual-stack | Hosts and routers run IPv4 and IPv6 in parallel | Most common for brownfield. Doubles policy, logging and monitoring effort. |
| IPv4 islands + IPv6 backbone | IPv4 inside cells and lines, IPv6 on upper levels with gateways | Practical when controllers lack IPv6. |
| NAT64 / DNS64 (RFC 6146, 6147) | IPv6-only clients reach IPv4-only devices | Useful at a gateway. Requires care with literal IPv4 addresses and applications that embed IP addresses in payloads. |
| 464XLAT (RFC 6877) | CLAT + PLAT translation | Mainly mobile and carrier contexts. |
| Tunnels (6in4, GRE, VPN) | IPv6 over IPv4 (or the reverse) | Controlled, authenticated site-to-site links only. |
| Teredo, 6to4, ISATAP | Automatic tunneling | Avoid and disable. 6to4 is deprecated (RFC 7526). |
| Protocol gateway | Terminate IPv6 northbound, speak IPv4 or fieldbus southbound (OPC UA gateways, MQTT brokers) | Often the cleanest boundary for legacy devices. |

NAT64 addressing nuance: the well-known prefix `64:ff9b::/96` must not be used to represent private IPv4 addresses (RFC 6052). Because most PLC addresses are RFC 1918, use a network-specific prefix from your own space (e.g., a /96 inside your ULA /48). For a global IPv4 address, `192.0.2.1` embeds as `64:ff9b::c000:201` (`c0.00.02.01` in hex).

### Constrained and Wireless Networks

- IEEE 802.15.4 frames carry at most 127 bytes, while IPv6 requires a 1280-byte minimum MTU. 6LoWPAN (RFC 4944) provides fragmentation and adaptation, and IPHC header compression (RFC 6282) shrinks the 40-byte header to a few bytes in common cases.
- RPL (RFC 6550) is the routing protocol for low-power and lossy networks, and 6TiSCH combines 6LoWPAN with time-slotted channel hopping for deterministic wireless.
- Borders are typically a 6LoWPAN border router that connects to the plant IPv6 network and performs prefix delegation or RA for the mesh.
- LPWAN technologies (LoRaWAN, NB-IoT, Sigfox) use Static Context Header Compression (SCHC, RFC 8724) to carry IPv6 efficiently.
- Constrained application protocols (CoAP over UDP) and LwM2M typically ride on these networks.

### Security Considerations

| Threat | Description | Mitigation |
| --- | --- | --- |
| Rogue Router Advertisements | A host advertises itself as the default router or changes prefixes | RA Guard (RFC 6105, 7113), trunk/uplink trust configuration, host `accept_ra=0` on fixed assets |
| Rogue DHCPv6 | Unauthorized server hands out addresses or DNS | DHCPv6 Guard / snooping, relay trust |
| ND cache exhaustion | Flooding NS or scanning a /64 fills neighbor tables | ND rate limits, ND cache limits, router protection (RFC 6583 guidance) |
| Address spoofing | Forged source addresses or NDP spoofing | IPv6 Source Guard, SAVI (RFC 6620), ND inspection, ingress filtering |
| Extension header abuse | Fragmentation evasion, Routing Header misuse | Drop unneeded extension headers, deny Routing Header type 0 and unneeded types, firewall reassembly or drop-fragment policy for NDP (RFC 6980, 7112) |
| Shadow IPv6 | OS enables IPv6 by default on an "IPv4-only" network, creating unmonitored paths | Either manage IPv6 explicitly (preferred) or disable it by policy per host. Full stack removal can have side effects on some OSes, so test. |
| Unauthorized tunnels | Teredo, 6to4, ISATAP bypass perimeter controls | Block protocol 41 and UDP 3544 at boundaries, disable client tunnel interfaces |
| Reconnaissance | Multicast probes, DNS, logs reveal addresses | Segmentation, firewalls, authenticated protocols, monitoring |

Key principles:

- ICMPv6 is integral to IPv6 operation. Follow RFC 4890: permit Packet Too Big, Time Exceeded, Parameter Problem, Destination Unreachable, and NDP on-link, and rate-limit echo.
- IPsec support is no longer a mandatory node requirement (RFC 8504). Use it, or TLS-based security such as OPC UA SecureChannel, as part of a documented security architecture per IEC 62443.
- Stateful firewalls, zone/conduit policy and IDS must be configured for both address families. A policy that exists for IPv4 only is not a control for IPv6.
- Operational guidance is available in RFC 9099 (operational security considerations for IPv6 networks) and NIST SP 800-119.

**Example** (nftables, router/firewall between L2 supervisory and L1 control):



```
table ip6 ot_fw {
  chain input {
    type filter hook input priority 0; policy drop;
    iif lo accept
    ct state established,related accept
    # NDP and required ICMPv6 for the firewall itself
    icmpv6 type { nd-router-solicit, nd-router-advert,
                  nd-neighbor-solicit, nd-neighbor-advert,
                  destination-unreachable, packet-too-big,
                  time-exceeded, parameter-problem } accept
    icmpv6 type echo-request limit rate 5/second accept
  }
  chain forward {
    type filter hook forward priority 0; policy drop;
    ct state established,related accept
    # Path MTU and error signaling must transit
    icmpv6 type { destination-unreachable, packet-too-big,
                  time-exceeded, parameter-problem } accept
    # L2 supervisory -> L1 control: OPC UA only
    ip6 saddr fd12:3456:789a:2201::/64 \
    ip6 daddr fd12:3456:789a:1201::/64 \
    tcp dport 4840 ct state new accept
    # Log and drop everything else
    log prefix "OT-DROP6 " limit rate 5/minute
  }
}
```

### Operations and Troubleshooting

- **IPAM:** Track prefixes, zones, device roles and DUIDs/MACs in an IP address management tool. Make sure IPAM and CMDB schemas support 128-bit addresses.
- **Data schemas:** Textual IPv6 needs up to 39 characters, or 45 when an embedded IPv4 form is possible. Add room for a zone ID (`%eth0`) if link-local addresses are stored. Storing as a 16-byte binary type or a native address type avoids parsing ambiguity.
- **DNS:** Publish AAAA records, and set PTR records in `ip6.arpa`. Many OT devices lack DNS, so document static mappings.
- **Monitoring:** Confirm that flow collectors, SIEM parsers, passive OT asset-discovery tools, and SNMP/Syslog pipelines handle IPv6. Support differs across products.
- **Time sync:** NTP works over IPv6. PTP profiles are mostly Layer 2 in industrial use.
- **Common commands:**

| Task | Linux | Windows |
| --- | --- | --- |
| List addresses | `ip -6 addr` | `Get-NetIPAddress -AddressFamily IPv6` |
| Neighbor cache | `ip -6 neigh` | `netsh interface ipv6 show neighbors` |
| Routes | `ip -6 route` | `Get-NetRoute -AddressFamily IPv6` |
| Capture ICMPv6 | `tcpdump -n -i eth0 icmp6` | Wireshark filter `icmpv6` |
| Observe RAs | `rdisc6 eth0` (ndisc6 package) | `netsh interface ipv6 show interface` |

### Common Pitfalls

1. Blocking all ICMPv6 breaks NDP, Path MTU Discovery and DAD.
2. Subnetting hosts below /64 breaks SLAAC and some stacks.
3. Relying on IPv4-only ACLs and logging, which leaves IPv6 unfiltered and unseen.
4. Leaving privacy (temporary) addresses enabled on assets referenced in static allow-lists.
5. Assuming default source and destination address selection will prefer ULA over IPv4 on dual-stack hosts.
6. Mixing EUI-64-derived addresses in policy so that replacing a NIC changes the address. Use DHCPv6 reservations or static assignment for fixed assets.
7. Using NAT64's well-known prefix with RFC 1918 targets.
8. Forgetting MLD snooping, which causes multicast flooding or lost ND on Layer 2 segments.
9. Hard-coding 15-character IPv4 field widths in HMI, historian or inventory schemas.

### Migration Roadmap

1. **Inventory and readiness:** list every device, firmware, protocol stack and its IPv6 capability. Identify what cannot change.
2. **Design the address plan:** choose ULA/GUA, allocate a /48 per site, define zone and cell encoding, and record it in IPAM.
3. **Prepare infrastructure:** enable dual-stack on routers, firewalls and Layer 3 switches, configure RA Guard/DHCPv6 Guard and MLD snooping, and verify TCAM profiles.
4. **Pilot at upper levels:** start with DMZ, Level 3 and enterprise-facing OPC UA or MQTT paths, which are usually IPv6-ready.
5. **Extend downward selectively:** enable IPv6 on supervisory and control segments only where devices and use cases justify it, and use gateways for the rest.
6. **Apply security policy:** mirror IPv4 firewall policy for IPv6, add ICMPv6 rules, and update IDS and logging.
7. **Operate and review:** monitor, test failover, revisit device firmware roadmaps, and retire tunnels and translation where possible.

**Conclusion**

IPv6 in industrial networks is less a single cut-over than a layered coexistence strategy. Layer 2 deterministic protocols are unaffected, IT-facing and wireless domains benefit most, and legacy controllers stay on IPv4 behind gateways for years. A well-structured address plan aligned to Purdue levels and IEC 62443 zones, strict control of Router Advertisements and ICMPv6, and equal treatment of both address families in monitoring and policy are what make the deployment safe and maintainable. Device-level support claims should always be confirmed against vendor documentation and tested.

**Related Topics**

- IEC 62443 zones, conduits and firewall policy design
- Purdue Model and Industrial DMZ (Level 3.5) architecture
- VLAN, MLD/IGMP snooping and multicast engineering for industrial Ethernet
- DHCPv6 prefix delegation and IPAM integration
- OPC UA over IPv6 endpoint and discovery configuration
- 6LoWPAN, RPL and 6TiSCH wireless industrial networks
- Private 5G for industrial use and IPv6 PDU sessions
- NAT64/DNS64 and protocol gateway patterns for legacy devices
- Time-Sensitive Networking (TSN) and IP-agnostic deterministic transport
- IPv6 security: RA Guard, SAVI, ND inspection, extension header policy
- Passive OT asset discovery and monitoring with dual-stack traffic