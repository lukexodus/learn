## Network Layer and IP Addressing


### Overview

The **Network Layer (OSI Layer 3)** provides logical addressing and routing, enabling data to travel from a source host to a destination host across one or more interconnected networks. Where the Data Link Layer (OSI Layer 2) delivers frames between nodes on the same network segment using link-local addresses (such as Ethernet MAC addresses), the Network Layer delivers **packets** across segment boundaries using hierarchical logical addresses. In the TCP/IP model, this function is performed by the **Internet layer**, whose dominant protocol is the **Internet Protocol (IP)**, in versions IPv4 and IPv6.

In industrial networks, Layer 3 is what allows control, supervisory, and enterprise systems to communicate across subnets, plants, and sites. Many fieldbus protocols (Modbus RTU, PROFIBUS, CAN) omit Layer 3 entirely because they operate within a single segment. Industrial Ethernet protocols that use IP (Modbus TCP, EtherNet/IP, OPC UA, MQTT, BACnet/IP, IEC 60870-5-104) inherit routing, segmentation, and firewalling capabilities, whereas real-time Layer 2 protocols (PROFINET RT/IRT, EtherCAT, GOOSE) are confined to a broadcast domain unless tunneled or gatewayed.

**Key Points**

- The Network Layer provides **logical addressing**, **routing**, **packet forwarding**, **fragmentation and reassembly**, and (in IP) a best-effort, connectionless delivery service.
- IP does not guarantee delivery, ordering, or duplicate suppression; reliability, if needed, is provided by the Transport Layer (for example TCP) or the application.
- IPv4 uses 32-bit addresses; IPv6 uses 128-bit addresses.
- Subnetting and CIDR divide address space into network and host portions of arbitrary length.
- Industrial network design uses Layer 3 to segment cells and zones, enforce security policy (IEC 62443 zones and conduits), and integrate OT with IT.

### Core Functions of the Network Layer

| Function | Description |
| --- | --- |
| Logical addressing | Assigns hierarchical addresses that identify both a network and a host within it |
| Routing | Determines the path packets take across interconnected networks using routing tables |
| Forwarding | Moves each packet from an ingress interface to the correct egress interface |
| Fragmentation and reassembly | Splits packets that exceed a link's Maximum Transmission Unit (MTU) and reassembles them at the destination (IPv4) or at the source only (IPv6) |
| Address resolution support | Works with ARP (IPv4) and Neighbor Discovery (IPv6) to map IP addresses to link-layer addresses |
| Error and diagnostic reporting | ICMP and ICMPv6 report delivery problems and support tools such as ping and traceroute |
| Multicast and group delivery | IGMP (IPv4) and MLD (IPv6) manage group membership |

### Layer 2 vs. Layer 3 Addressing

| Property | Layer 2 (MAC) | Layer 3 (IP) |
| --- | --- | --- |
| Scope | Local segment / broadcast domain | End-to-end across networks |
| Structure | Flat (vendor OUI + serial) | Hierarchical (network + host) |
| Size | 48 bits (Ethernet) | 32 bits (IPv4), 128 bits (IPv6) |
| Assignment | Burned in by the manufacturer (may be overridden) | Configured or assigned (static, DHCP, SLAAC) |
| Changes at each hop | Yes (rewritten by each router) | No (source and destination IP remain constant, except with NAT) |

### IPv4

#### Address Format

An IPv4 address is a 32-bit number written in **dotted decimal notation**: four octets separated by dots.



```
192.168.10.25  =  11000000.10101000.00001010.00011001
```

#### IPv4 Header

The IPv4 header is 20 bytes without options and up to 60 bytes with options.

| Field | Size (bits) | Description |
| --- | --- | --- |
| Version | 4 | Value `4` |
| IHL (Internet Header Length) | 4 | Header length in 32-bit words (minimum 5) |
| DSCP | 6 | Differentiated Services Code Point, used for QoS marking |
| ECN | 2 | Explicit Congestion Notification |
| Total Length | 16 | Header plus payload, in bytes (maximum 65,535) |
| Identification | 16 | Identifies fragments belonging to the same original packet |
| Flags | 3 | Reserved, Don't Fragment (DF), More Fragments (MF) |
| Fragment Offset | 13 | Position of the fragment, in units of 8 bytes |
| Time to Live (TTL) | 8 | Hop limit, decremented by each router; the packet is discarded at 0 |
| Protocol | 8 | Upper-layer protocol (1 = ICMP, 6 = TCP, 17 = UDP, 2 = IGMP, 47 = GRE, 50 = ESP) |
| Header Checksum | 16 | Checksum over the header only |
| Source Address | 32 | Sender's IP address |
| Destination Address | 32 | Receiver's IP address |
| Options | Variable | Rarely used; padded to a 32-bit boundary |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 660 260" width="660" height="260" font-family="monospace" font-size="11">
<title>IPv4 Header Layout (svg_diagram)</title>
<text x="330" y="16" text-anchor="middle" font-weight="bold">IPv4 Header Layout (svg_diagram)</text>
<rect x="10" y="26" width="80" height="34" fill="#dbeafe" stroke="#1e3a8a" />
<text x="50" y="47" text-anchor="middle">Version 4b</text>
<rect x="90" y="26" width="80" height="34" fill="#dbeafe" stroke="#1e3a8a" />
<text x="130" y="47" text-anchor="middle">IHL 4b</text>
<rect x="170" y="26" width="120" height="34" fill="#dcfce7" stroke="#14532d" />
<text x="230" y="47" text-anchor="middle">DSCP/ECN 8b</text>
<rect x="290" y="26" width="360" height="34" fill="#fef9c3" stroke="#713f12" />
<text x="470" y="47" text-anchor="middle">Total Length 16b</text>
<rect x="10" y="60" width="280" height="34" fill="#fef9c3" stroke="#713f12" />
<text x="150" y="81" text-anchor="middle">Identification 16b</text>
<rect x="290" y="60" width="90" height="34" fill="#fee2e2" stroke="#7f1d1d" />
<text x="335" y="81" text-anchor="middle">Flags 3b</text>
<rect x="380" y="60" width="270" height="34" fill="#fee2e2" stroke="#7f1d1d" />
<text x="515" y="81" text-anchor="middle">Fragment Offset 13b</text>
<rect x="10" y="94" width="140" height="34" fill="#dbeafe" stroke="#1e3a8a" />
<text x="80" y="115" text-anchor="middle">TTL 8b</text>
<rect x="150" y="94" width="140" height="34" fill="#dbeafe" stroke="#1e3a8a" />
<text x="220" y="115" text-anchor="middle">Protocol 8b</text>
<rect x="290" y="94" width="360" height="34" fill="#dcfce7" stroke="#14532d" />
<text x="470" y="115" text-anchor="middle">Header Checksum 16b</text>
<rect x="10" y="128" width="640" height="34" fill="#e5e7eb" stroke="#374151" />
<text x="330" y="149" text-anchor="middle">Source Address 32b</text>
<rect x="10" y="162" width="640" height="34" fill="#e5e7eb" stroke="#374151" />
<text x="330" y="183" text-anchor="middle">Destination Address 32b</text>
<rect x="10" y="196" width="640" height="34" fill="#f3f4f6" stroke="#374151" stroke-dasharray="4" />
<text x="330" y="217" text-anchor="middle">Options (optional) + Padding</text>
<text x="10" y="250" font-size="10">Each row spans 32 bits; widths are illustrative, not to scale.</text>
</svg>

#### Header Checksum

The IPv4 header checksum is the 16-bit one's complement of the one's complement sum of all 16-bit words in the header, computed with the checksum field set to zero. Because TTL changes at every hop, routers recompute the checksum at each hop. IPv6 removed the header checksum to reduce forwarding cost.

#### Address Classes (Historical)

Classful addressing has been superseded by CIDR but still appears in terminology and legacy equipment defaults.

| Class | First Octet Range | Leading Bits | Default Mask | Typical Use |
| --- | --- | --- | --- | --- |
| A | 1-126 | `0` | 255.0.0.0 (/8) | Very large networks |
| B | 128-191 | `10` | 255.255.0.0 (/16) | Medium networks |
| C | 192-223 | `110` | 255.255.255.0 (/24) | Small networks |
| D | 224-239 | `1110` | n/a | Multicast |
| E | 240-255 | `1111` | n/a | Reserved / experimental |

#### Special-Purpose and Private IPv4 Ranges

| Range | Purpose | Reference |
| --- | --- | --- |
| 10.0.0.0/8 | Private (RFC 1918) | Industrial plants commonly use this |
| 172.16.0.0/12 | Private (RFC 1918) | 172.16.0.0 - 172.31.255.255 |
| 192.168.0.0/16 | Private (RFC 1918) | Common on small cells and default device addresses |
| 127.0.0.0/8 | Loopback | Local host testing |
| 169.254.0.0/16 | Link-local (APIPA, RFC 3927) | Assigned when DHCP fails |
| 100.64.0.0/10 | Shared address space (carrier-grade NAT, RFC 6598) | Not for private LAN use |
| 224.0.0.0/4 | Multicast | Group communication |
| 255.255.255.255 | Limited broadcast | Local segment only |
| 0.0.0.0 | Unspecified / default route | "This host" or "any" |

### Subnetting and CIDR

**Classless Inter-Domain Routing (CIDR)** expresses a network with an address and a **prefix length**, for example `192.168.10.0/24`, meaning the first 24 bits identify the network and the remaining 8 bits identify hosts.

For a prefix length $n$ in IPv4:

$$\text{Total addresses} = 2^{32 - n}, \qquad \text{Usable hosts} = 2^{32 - n} - 2$$

The two subtracted addresses are the **network address** (all host bits 0) and the **directed broadcast address** (all host bits 1). Point-to-point links using /31 (RFC 3021) use both addresses as hosts, and /32 identifies a single host.

The **subnet mask** has 1s in the network portion and 0s in the host portion. A device determines whether a destination is local by applying a bitwise AND:

$$\text{Network} = \text{IP} \wedge \text{Mask}$$

If the destination's network equals the sender's network, the packet is sent directly; otherwise, it is sent to the default gateway.

#### Common Prefix Reference

| Prefix | Subnet Mask | Total Addresses | Usable Hosts |
| --- | --- | --- | --- |
| /8 | 255.0.0.0 | 16,777,216 | 16,777,214 |
| /16 | 255.255.0.0 | 65,536 | 65,534 |
| /24 | 255.255.255.0 | 256 | 254 |
| /25 | 255.255.255.128 | 128 | 126 |
| /26 | 255.255.255.192 | 64 | 62 |
| /27 | 255.255.255.224 | 32 | 30 |
| /28 | 255.255.255.240 | 16 | 14 |
| /29 | 255.255.255.248 | 8 | 6 |
| /30 | 255.255.255.252 | 4 | 2 |
| /31 | 255.255.255.254 | 2 | 2 (point-to-point, RFC 3021) |
| /32 | 255.255.255.255 | 1 | 1 (host route) |

#### Subnetting Example

**Example**: Divide `10.10.0.0/16` into subnets for four production cells, a supervisory network, and a DMZ, and calculate the details of one subnet.

Required subnets: 6, so at least 3 borrowed bits ($2^3 = 8 \ge 6$). New prefix: $16 + 3 = /19$, giving 8 subnets of 8,192 addresses each ($2^{13}$).

| Subnet | Network Address | Usable Range | Broadcast |
| --- | --- | --- | --- |
| 1 | 10.10.0.0/19 | 10.10.0.1 - 10.10.31.254 | 10.10.31.255 |
| 2 | 10.10.32.0/19 | 10.10.32.1 - 10.10.63.254 | 10.10.63.255 |
| 3 | 10.10.64.0/19 | 10.10.64.1 - 10.10.95.254 | 10.10.95.255 |
| 4 | 10.10.96.0/19 | 10.10.96.1 - 10.10.127.254 | 10.10.127.255 |
| 5 | 10.10.128.0/19 | 10.10.128.1 - 10.10.159.254 | 10.10.159.255 |
| 6 | 10.10.160.0/19 | 10.10.160.1 - 10.10.191.254 | 10.10.191.255 |

Verifying with Python's standard library:

```python
import ipaddress

net = ipaddress.ip_network("10.10.0.0/16")
subnets = list(net.subnets(new_prefix=19))

for i, s in enumerate(subnets[:6], start=1):
    hosts = list(s.hosts())
    print(f"{i}: {s}  first={hosts[0]}  last={hosts[-1]}  "
          f"broadcast={s.broadcast_address}  usable={len(hosts)}")

addr = ipaddress.ip_address("10.10.45.7")
print("10.10.45.7 in subnet 2:", addr in subnets[1])
```

**Output**



```
1: 10.10.0.0/19  first=10.10.0.1  last=10.10.31.254  broadcast=10.10.31.255  usable=8190
2: 10.10.32.0/19  first=10.10.32.1  last=10.10.63.254  broadcast=10.10.63.255  usable=8190
3: 10.10.64.0/19  first=10.10.64.1  last=10.10.95.254  broadcast=10.10.95.255  usable=8190
4: 10.10.96.0/19  first=10.10.96.1  last=10.10.127.254  broadcast=10.10.127.255  usable=8190
5: 10.10.128.0/19  first=10.10.128.1  last=10.10.159.254  broadcast=10.10.159.255  usable=8190
6: 10.10.160.0/19  first=10.10.160.1  last=10.10.191.254  broadcast=10.10.191.255  usable=8190
10.10.45.7 in subnet 2: True
```

#### Variable Length Subnet Masking (VLSM)

VLSM allows subnets of different sizes within the same address block, allocating only as many addresses as each segment needs. Allocate the largest subnets first, then progressively smaller ones, to keep blocks aligned on their natural boundaries.

**Example**: Allocate from `192.168.100.0/24`:

| Requirement | Hosts Needed | Prefix | Subnet |
| --- | --- | --- | --- |
| SCADA / server VLAN | 100 | /25 | 192.168.100.0/25 (126 usable) |
| Production cell A | 50 | /26 | 192.168.100.128/26 (62 usable) |
| Production cell B | 25 | /27 | 192.168.100.192/27 (30 usable) |
| DMZ | 10 | /28 | 192.168.100.224/28 (14 usable) |
| Router-to-router link | 2 | /30 | 192.168.100.240/30 (2 usable) |

#### Route Summarization (Supernetting)

Contiguous networks can be advertised as a single aggregate route. Four /24 networks `192.168.0.0/24` through `192.168.3.0/24` summarize to `192.168.0.0/22`. Summarization reduces routing table size and limits the propagation of topology changes.

### IPv6

#### Motivation and Characteristics

IPv6 (RFC 8200) uses 128-bit addresses ($2^{128} \approx 3.4 \times 10^{38}$ addresses), removes broadcast in favor of multicast, eliminates in-network fragmentation, and simplifies the header for faster forwarding. Industrial adoption is growing, particularly for large-scale IIoT deployments, while many plant floors continue to run IPv4 exclusively. [Inference] The pace of adoption varies considerably by industry and vendor support.

#### Address Notation

An IPv6 address is written as eight groups of four hexadecimal digits separated by colons. Two abbreviation rules apply:

1. Leading zeros within a group may be omitted.
2. One contiguous sequence of all-zero groups may be replaced by `::` (once per address).



```
2001:0db8:0000:0000:0000:0000:0000:0001  ->  2001:db8::1
fe80:0000:0000:0000:021a:2bff:fe3c:4d5e  ->  fe80::21a:2bff:fe3c:4d5e
```

#### IPv6 Header

The fixed IPv6 header is 40 bytes.

| Field | Size (bits) | Description |
| --- | --- | --- |
| Version | 4 | Value `6` |
| Traffic Class | 8 | DSCP + ECN (QoS) |
| Flow Label | 20 | Identifies packets of the same flow |
| Payload Length | 16 | Length of the payload following the fixed header |
| Next Header | 8 | Upper-layer protocol or the first extension header |
| Hop Limit | 8 | Equivalent to IPv4 TTL |
| Source Address | 128 | Sender |
| Destination Address | 128 | Receiver |

Optional information is carried in **extension headers** (Hop-by-Hop Options, Routing, Fragment, Destination Options, Authentication, ESP), chained through the Next Header field.

#### IPv6 Address Types

| Type | Prefix | Description |
| --- | --- | --- |
| Global Unicast | `2000::/3` | Publicly routable |
| Unique Local Address (ULA) | `fc00::/7` (in practice `fd00::/8`) | Private addressing, analogous to RFC 1918 |
| Link-Local | `fe80::/10` | Valid on a single link only; required on every IPv6 interface |
| Multicast | `ff00::/8` | Group communication (replaces broadcast) |
| Loopback | `::1/128` | Local host |
| Unspecified | `::/128` | No address assigned yet |
| Anycast | From the unicast space | Delivered to the nearest of several nodes |

IPv6 subnets conventionally use a **/64** prefix, leaving a 64-bit interface identifier. A typical site receives a /48 or /56 allocation, subdivided into /64 subnets.

#### Address Autoconfiguration

- **SLAAC (Stateless Address Autoconfiguration)**: A host combines the network prefix from a Router Advertisement with an interface identifier (derived from the MAC via EUI-64, or randomized for privacy).
- **DHCPv6**: Stateful assignment of addresses and options.

The **EUI-64** interface identifier is formed by inserting `FF:FE` in the middle of the 48-bit MAC address and inverting the universal/local bit (bit 7 of the first byte).

**Example**: MAC `00:1A:2B:3C:4D:5E` becomes interface ID `021A:2BFF:FE3C:4D5E`, giving the link-local address `fe80::21a:2bff:fe3c:4d5e`.

#### Neighbor Discovery Protocol (NDP)

NDP (RFC 4861) replaces ARP and adds router discovery, using ICMPv6 messages:

| Message | Function |
| --- | --- |
| Router Solicitation (RS) | Host requests router information |
| Router Advertisement (RA) | Router announces prefixes, MTU, and flags |
| Neighbor Solicitation (NS) | Address resolution and duplicate address detection |
| Neighbor Advertisement (NA) | Response to NS |
| Redirect | Informs a host of a better first hop |

### Address Resolution (ARP)

In IPv4 over Ethernet, the **Address Resolution Protocol (ARP)** maps an IP address to a MAC address on the local segment.

```mermaid
sequenceDiagram
    participant A as Host A (192.168.1.10)
    participant SW as Switch
    participant B as Host B (192.168.1.20)
    A->>SW: ARP Request (broadcast): Who has 192.168.1.20?
    SW->>B: Flooded to all ports in the VLAN
    B-->>A: ARP Reply (unicast): 192.168.1.20 is at MAC-B
    Note over A: Stores the mapping in the ARP cache
    A->>B: IP packet in a frame addressed to MAC-B
```

**Gratuitous ARP** announces an address binding without being asked, commonly used for failover, redundancy (e.g., virtual router addresses), and duplicate address detection. ARP has no authentication, which makes ARP spoofing a known attack on flat industrial networks; mitigations include Dynamic ARP Inspection, static ARP entries for critical devices, and network segmentation.

### Routing

#### Forwarding Decision

A router selects the route with the **longest prefix match** in its routing table for each packet's destination address. If several routes match, the one with the most specific (longest) prefix wins; ties are resolved by administrative distance and metric.

**Example**: Routing table

| Destination | Next Hop | Interface |
| --- | --- | --- |
| 10.10.0.0/16 | 192.168.1.2 | eth0 |
| 10.10.5.0/24 | 192.168.1.3 | eth1 |
| 0.0.0.0/0 | 192.168.1.1 | eth2 |

A packet to `10.10.5.40` matches all three entries; the /24 is the longest match, so it is forwarded to `192.168.1.3`.

#### Forwarding Process

```mermaid
flowchart TD
    A["Frame arrives at router interface"] --> B["Strip Layer 2 header, verify FCS"]
    B --> C["Verify IP header checksum, decrement TTL"]
    C --> D{"TTL is 0?"}
    D -- "Yes" --> E["Discard, send ICMP Time Exceeded"]
    D -- "No" --> F["Longest prefix match in routing table"]
    F --> G{"Route found?"}
    G -- "No" --> H["Discard, send ICMP Destination Unreachable"]
    G -- "Yes" --> I["Resolve next-hop MAC (ARP or NDP)"]
    I --> J["Build new Layer 2 header, recompute FCS"]
    J --> K["Transmit on egress interface"]
```

#### Static vs. Dynamic Routing

| Type | Description | Industrial Use |
| --- | --- | --- |
| Static routes | Manually configured, no protocol overhead, predictable | Very common in small and mid-size plants; simple and deterministic |
| Default route | Single catch-all route toward a gateway | Typical for cells and end devices |
| Dynamic routing | Routers exchange reachability information and adapt to topology changes | Larger plants, multi-site networks, redundancy |

#### Dynamic Routing Protocols

| Protocol | Type | Notes |
| --- | --- | --- |
| RIP / RIPng | Distance vector | Simple, hop-count metric (maximum 15), slow convergence |
| OSPF (OSPFv2 / OSPFv3) | Link state (IGP) | Areas, fast convergence, widely used in enterprise and plant backbones |
| IS-IS | Link state (IGP) | Common in service provider networks |
| EIGRP | Advanced distance vector | Cisco-originated |
| BGP | Path vector (EGP) | Inter-domain routing; used at the enterprise/WAN edge |

#### Default Gateway

A host with no specific route sends all off-subnet traffic to its **default gateway**, an IP address on the local subnet that belongs to a router. Misconfigured or missing gateways are a frequent cause of "reachable locally but not across subnets" issues. First-hop redundancy protocols (VRRP, HSRP, GLBP) provide a shared virtual gateway address for resilience.

### Address Assignment

| Method | Description | Industrial Considerations |
| --- | --- | --- |
| Static configuration | Address set manually on the device | Predictable; preferred for controllers, HMIs, servers |
| DHCP (RFC 2131) | Automatic assignment of address, mask, gateway, DNS | Convenient for laptops, engineering stations, some field devices; use reservations for stable addressing |
| DHCP options / relay | Option 82 provides port-based identification through a relay agent | Used to assign fixed addresses based on switch port |
| BOOTP | Legacy predecessor of DHCP | Still used by some PLCs and drives for initial addressing |
| DCP (PROFINET Discovery and Configuration Protocol) | Layer 2 protocol to name and address PROFINET devices | Operates without IP; device names are converted to IPs by the controller |
| APIPA / link-local | Automatic 169.254.0.0/16 address on DHCP failure | A diagnostic indicator of a missing DHCP server |

The DHCP exchange (DORA) consists of Discover, Offer, Request, and Acknowledge messages; the first two are broadcast because the client has no address yet.

### Network Address Translation (NAT)

NAT rewrites IP addresses (and optionally ports) as packets cross a router, allowing private address space to communicate with external networks.

| Type | Description |
| --- | --- |
| Static NAT | One-to-one mapping between an inside and an outside address |
| Dynamic NAT | Maps inside addresses to a pool of outside addresses |
| PAT / NAPT | Many-to-one using unique source ports |
| 1:1 NAT for machines | Used in industrial machine builder scenarios to present identical internal machine addressing to different plant networks |

**Industrial relevance**: Machine builders often ship equipment with a fixed internal address plan (for example, `192.168.0.0/24`). A **1:1 NAT router** at the machine boundary maps each internal address to a unique address on the plant network, avoiding address conflicts when multiple identical machines are installed. NAT can interfere with protocols that embed IP addresses in their payloads (for example CIP/EtherNet/IP identity information or some multicast usage), so testing is required. NAT is not a security control in itself.

### Fragmentation and MTU

The **Maximum Transmission Unit (MTU)** is the largest IP packet a link can carry; for Ethernet it is typically 1500 bytes.

- **IPv4**: Routers may fragment packets that exceed the egress MTU unless the DF flag is set, in which case they discard the packet and return an ICMP "Fragmentation Needed" message. The destination reassembles fragments.
- **IPv6**: Routers never fragment; only the source may (using a Fragment extension header). Sources rely on **Path MTU Discovery (PMTUD)**, driven by ICMPv6 "Packet Too Big" messages.

The fragment offset field counts in 8-byte units, so every fragment except the last carries a payload that is a multiple of 8 bytes.

**Example**: A 4000-byte IP packet (20-byte header, 3980 bytes payload) across a 1500-byte MTU link:

| Fragment | Payload Bytes | Offset Field (8-byte units) | MF Flag |
| --- | --- | --- | --- |
| 1 | 1480 | 0 | 1 |
| 2 | 1480 | 185 | 1 |
| 3 | 1020 | 370 | 0 |

Each fragment carries its own 20-byte header (1480 + 20 = 1500). Filtering ICMP entirely breaks PMTUD and can cause connections that stall on large packets ("black hole" behavior); firewalls should permit the necessary ICMP types.

### ICMP and ICMPv6

The **Internet Control Message Protocol** reports errors and provides diagnostics.

| ICMP Type (IPv4) | Meaning |
| --- | --- |
| 0 | Echo Reply |
| 3 | Destination Unreachable (codes for network, host, protocol, port, fragmentation needed) |
| 5 | Redirect |
| 8 | Echo Request |
| 11 | Time Exceeded (TTL expired or fragment reassembly timeout) |

`ping` uses Echo Request/Reply. `traceroute` sends packets with increasing TTL values and records the ICMP Time Exceeded messages returned by each hop to map the path. Many industrial devices limit or ignore ICMP; behavior varies by vendor.

### Multicast

Multicast delivers a packet to a group of receivers. In IPv4, group addresses are in `224.0.0.0/4`. The multicast IP is mapped to an Ethernet multicast MAC by placing the low-order 23 bits of the IP address into the MAC prefix `01:00:5E`, as follows:

$$\text{MAC} = \texttt{01:00:5E} \,\|\, (\text{IP} \wedge \texttt{0x007FFFFF})$$

Because five bits of the IP group address are dropped, 32 different IP groups map to each MAC address.

| Mechanism | Function |
| --- | --- |
| IGMP (IPv4) / MLD (IPv6) | Hosts signal membership in multicast groups to local routers and switches |
| IGMP snooping | Switches inspect IGMP messages to forward multicast traffic only to interested ports, preventing flooding |
| PIM | Multicast routing between subnets |

Industrial relevance: EtherNet/IP implicit (I/O) messaging commonly uses multicast producer/consumer connections, and OPC UA PubSub can use UDP multicast. Without IGMP snooping and an IGMP querier, multicast traffic floods every port on the VLAN, which can saturate low-speed device links.

### Industrial Network Layer Design

#### Segmentation and the Purdue Model

Layer 3 boundaries implement the segmentation described in the Purdue Enterprise Reference Architecture and IEC 62443 zones and conduits:

| Level | Zone | Typical Layer 3 Treatment |
| --- | --- | --- |
| 0-1 | Field devices, controllers | Isolated cell/area subnets or flat VLANs |
| 2 | Supervisory (HMI, SCADA) | Dedicated subnet with firewall rules |
| 3 | Site operations (historian, MES) | Distinct subnet behind a firewall |
| 3.5 | Industrial DMZ | Brokers, jump hosts, patch servers between IT and OT |
| 4-5 | Enterprise | IT-managed networks |

```mermaid
flowchart TB
    E["Enterprise Network (Levels 4-5)"] --- FW1["Firewall"]
    FW1 --- DMZ["Industrial DMZ (Level 3.5)"]
    DMZ --- FW2["Firewall"]
    FW2 --- OPS["Site Operations (Level 3)"]
    OPS --- L3SW["Layer 3 Switch / Router"]
    L3SW --- SUP["Supervisory VLAN (Level 2)<br/>10.10.10.0/24"]
    L3SW --- CELLA["Cell A VLAN (Level 1)<br/>10.10.20.0/24"]
    L3SW --- CELLB["Cell B VLAN (Level 1)<br/>10.10.30.0/24"]
    CELLA --- DEVA["PLC / Drives / IO"]
    CELLB --- DEVB["PLC / Drives / IO"]
```

#### Address Planning Guidelines

- Reserve address blocks per site, per zone, and per cell, with room for growth, and document them in an IP address management (IPAM) system.
- Encode structure in the address where practical (for example, the second octet identifies the site, the third the cell or VLAN, the fourth the device role), making logs and firewall rules easier to read.
- Reserve fixed ranges for infrastructure (gateways, switches), controllers, HMIs, and DHCP pools separately.
- Use static addresses or DHCP reservations for controllers and other devices referenced by address in configuration.
- Avoid overlapping private ranges between sites and between machines to prevent conflicts when networks are joined; where overlap is unavoidable, use 1:1 NAT.
- Keep broadcast domains small enough to limit broadcast and multicast load, particularly on networks carrying real-time traffic.

#### Layer 3 Switches

A **Layer 3 switch** combines Ethernet switching with hardware-accelerated routing between VLANs (inter-VLAN routing using Switch Virtual Interfaces, SVIs). This design is the norm in plant backbones, since it provides routing at wire speed and keeps each cell in its own VLAN and subnet.

#### Routability of Industrial Protocols

| Protocol | Layer 3 Behavior | Routable Across Subnets |
| --- | --- | --- |
| Modbus TCP | TCP/IP unicast | Yes |
| EtherNet/IP explicit | TCP/IP unicast | Yes |
| EtherNet/IP implicit | UDP unicast or multicast | Yes, with multicast routing (TTL must be sufficient; the default may be 1 on some devices) |
| OPC UA | TCP/IP | Yes |
| MQTT | TCP/IP | Yes |
| PROFINET RT / IRT | Layer 2 (EtherType 0x8892), no IP | No (confined to the broadcast domain) |
| PROFINET DCP | Layer 2 | No |
| EtherCAT (native) | Layer 2 (EtherType 0x88A4) | No (UDP encapsulated variant is routable) |
| POWERLINK | Layer 2 | No |
| IEC 61850 GOOSE / SV | Layer 2 multicast | No (R-GOOSE/R-SV are routable variants) |

### Practical Example: Analyzing a Network Plan

The following script validates an address plan for overlaps and reports each subnet's capacity:

```python
import ipaddress
from itertools import combinations

plan = {
    "SCADA":   "10.10.10.0/24",
    "Cell-A":  "10.10.20.0/24",
    "Cell-B":  "10.10.30.0/25",
    "DMZ":     "10.10.100.0/28",
    "Overlap": "10.10.30.64/26",
}

nets = {name: ipaddress.ip_network(cidr) for name, cidr in plan.items()}

print("Subnet capacity:")
for name, n in nets.items():
    print(f"  {name:8s} {str(n):18s} usable={max(n.num_addresses - 2, 0)}")

print("Overlaps:")
found = False
for (a, na), (b, nb) in combinations(nets.items(), 2):
    if na.overlaps(nb):
        print(f"  {a} ({na}) overlaps {b} ({nb})")
        found = True
if not found:
    print("  none")
```

**Output**



```
Subnet capacity:
  SCADA    10.10.10.0/24      usable=254
  Cell-A   10.10.20.0/24      usable=254
  Cell-B   10.10.30.0/25      usable=126
  DMZ      10.10.100.0/28     usable=14
  Overlap  10.10.30.64/26     usable=62
Overlaps:
  Cell-B (10.10.30.0/25) overlaps Overlap (10.10.30.64/26)
```

### Security Considerations at Layer 3

| Threat / Control | Description | Mitigation |
| --- | --- | --- |
| IP spoofing | Forged source addresses | Ingress/egress filtering, reverse path forwarding (uRPF), ACLs |
| ARP spoofing / poisoning | Forged ARP replies redirect traffic | Dynamic ARP Inspection, port security, segmentation |
| Rogue DHCP server | Malicious address or gateway assignment | DHCP snooping |
| Unrestricted routing between zones | Flat reachability between IT and OT | Firewalls between zones, deny-by-default policy per IEC 62443 conduits |
| ICMP abuse | Reconnaissance, redirect attacks, floods | Rate limiting, filtering of unneeded ICMP types while permitting PMTUD-required messages |
| Routing protocol attacks | Injection of false routes | Authentication (for example OSPF authentication), route filtering |
| IPsec | Encryption and authentication at Layer 3 | Site-to-site or remote-access VPNs, protecting legacy protocols with no native security |

### Troubleshooting Checklist

| Symptom | Likely Cause | Check |
| --- | --- | --- |
| Device reachable on the local subnet but not beyond | Missing or wrong default gateway, wrong mask | Verify IP, mask, gateway on the device |
| Two devices cannot communicate despite correct cabling | Different subnets without routing, or overlapping subnets | Compare network addresses with masks applied |
| Intermittent connectivity | Duplicate IP addresses | Check ARP tables for MAC changes, use duplicate-address detection |
| 169.254.x.x address on a device | DHCP unavailable | Check DHCP server, relay, and VLAN |
| Large transfers fail while small ones work | MTU or PMTUD problem, ICMP blocked | Test with `ping -M do -s <size>` (Linux) or `ping -f -l <size>` (Windows) |
| Multicast I/O connections time out across subnets | Multicast TTL of 1, missing IGMP querier or multicast routing | Check TTL setting, IGMP configuration, PIM |
| Traffic takes an unexpected path | More specific route or metric preference | Inspect the routing table and run `traceroute` |

Useful commands: `ip addr`, `ip route`, `ip neigh` (Linux); `ipconfig /all`, `route print`, `arp -a` (Windows); `ping`, `traceroute` / `tracert`; and Wireshark capture filters such as `arp`, `icmp`, `ip.addr == 10.10.20.5`, and `bootp` (DHCP). Command availability and output format vary by platform.

### Conclusion

The Network Layer extends communication beyond a single link by providing hierarchical logical addressing, routing, and packet forwarding. IPv4 and IPv6 are the dominant protocols; CIDR and subnetting divide address space efficiently, and routers use longest prefix matching to forward packets hop by hop. In industrial environments, Layer 3 underpins network segmentation, IT/OT integration, and security zoning, while many real-time protocols remain confined to Layer 2 and require careful design where routing is needed. Sound address planning, correct gateway and multicast configuration, and awareness of which protocols are routable are essential to reliable industrial network design.

**Related Topics**

- Transport Layer concepts: TCP, UDP, and ports in industrial protocols
- Subnetting and VLSM practice for plant network design
- IPv6 deployment in industrial and IIoT networks
- OSPF and static routing design for plant backbones
- IGMP snooping, multicast routing, and EtherNet/IP implicit messaging
- IEC 62443 zones and conduits and Purdue Model segmentation
- Industrial DMZ architecture and firewall rule design
- NAT and 1:1 NAT for machine builders
- First-hop redundancy (VRRP, HSRP) and Layer 3 redundancy
- IPsec and VPNs for remote access to industrial systems