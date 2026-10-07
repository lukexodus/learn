## IPv6 Fundamentals for Industrial Use


### Overview and Motivation

Internet Protocol version 6 (IPv6), specified in RFC 8200, is the successor to IPv4. It uses 128-bit addresses, a simplified fixed-length base header, mandatory support for link-local addressing, built-in autoconfiguration, and multicast-centric link operation (no broadcast).

Industrial networks have historically been IPv4-only, private, flat, and often unrouted. Several forces are changing that:

- **Scale of IIoT**: Sensors, edge gateways, and cameras are deployed by the thousands, and private IPv4 address space (10.0.0.0/8 and similar) collides across mergers, OEM machine builders, and remote-access VPNs.
- **IT/OT convergence**: Enterprise and cloud networks are increasingly dual-stack or IPv6-only, so OT assets that talk to them need an IPv6-capable path.
- **Regulatory and procurement pressure**: Some governments mandate IPv6 for procured equipment (for example, US OMB memo M-21-07 set IPv6-only targets for federal IP-enabled assets; verify the current status of such mandates for your jurisdiction).
- **Wireless and constrained networks**: 6LoWPAN, Thread, and ISA100.11a build on IPv6-style addressing for low-power field devices.
- **Machine-builder overlap**: Identical machine-internal subnets (for example 192.168.0.0/24 in every cell) are a common source of NAT complexity. IPv6 lets each machine keep a globally or site-unique prefix.

**Key Points**

- IPv6 is not "IPv4 with longer addresses." Neighbor discovery, autoconfiguration, multicast handling, fragmentation, and ICMP behavior all differ.
- Deterministic real-time Ethernet traffic (for example PROFINET RT/IRT cyclic frames, EtherCAT, POWERLINK, Sercos) runs directly on Layer 2 and is IP-version-independent. IPv6 matters for the IP-based parts of the plant: engineering access, SCADA/MES links, OPC UA, MQTT, HTTPS, diagnostics, and time synchronization.
- Device support is uneven. Verify per product whether IPv6 is supported by the device firmware, the engineering tools, and the specific protocol profile, and do not assume support because the underlying TCP/UDP stack has it.

### IPv4 versus IPv6 at a Glance

| Aspect | IPv4 | IPv6 |
| --- | --- | --- |
| Address size | 32 bits | 128 bits |
| Base header | 20 bytes minimum, variable (options) | 40 bytes, fixed |
| Header checksum | Yes | No (delegated to link layer and transport) |
| Fragmentation | Routers or source | Source only (Fragment extension header) |
| Minimum link MTU | 68 bytes | 1280 bytes |
| Broadcast | Yes | No (multicast replaces it) |
| Address resolution | ARP | Neighbor Discovery (ICMPv6) |
| Address assignment | Static, DHCP | Static, SLAAC, DHCPv6 |
| Multicast group management | IGMP | MLD (ICMPv6) |
| Options | In header | Extension headers |
| UDP checksum | Optional | Mandatory |
| Loopback | 127.0.0.1 | ::1 |

### The IPv6 Base Header

The 40-byte header has eight fields.

- **Version** (4 bits): value 6.
- **Traffic Class** (8 bits): DSCP (6 bits) and ECN (2 bits), same semantics as IPv4 DiffServ.
- **Flow Label** (20 bits): optionally labels packets of one flow for routers; rarely used in industrial equipment.
- **Payload Length** (16 bits): length of everything after the base header, including extension headers.
- **Next Header** (8 bits): identifies the next extension header or the upper-layer protocol (6 = TCP, 17 = UDP, 58 = ICMPv6, 43 = Routing, 44 = Fragment, 60 = Destination Options, 0 = Hop-by-Hop, 50 = ESP, 51 = AH).
- **Hop Limit** (8 bits): replaces TTL.
- **Source Address** and **Destination Address** (128 bits each).

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 680 290" width="680" height="290" font-family="monospace" font-size="13">
<rect width="680" height="290" fill="#ffffff" />
<text x="340" y="20" text-anchor="middle" font-weight="bold" fill="#111111">IPv6 Fixed Header, 40 bytes (svg_diagram)</text>
<text x="20" y="37" fill="#555555" font-size="11">bit 0</text>
<text x="660" y="37" text-anchor="end" fill="#555555" font-size="11">bit 31</text>
<rect x="20" y="42" width="80" height="44" fill="#dbeafe" stroke="#1e3a8a" />
<text x="60" y="68" text-anchor="middle" fill="#111111">Ver (4)</text>
<rect x="100" y="42" width="160" height="44" fill="#dcfce7" stroke="#14532d" />
<text x="180" y="68" text-anchor="middle" fill="#111111">Traffic Class (8)</text>
<rect x="260" y="42" width="400" height="44" fill="#fef9c3" stroke="#713f12" />
<text x="460" y="68" text-anchor="middle" fill="#111111">Flow Label (20)</text>
<rect x="20" y="86" width="320" height="44" fill="#fae8ff" stroke="#581c87" />
<text x="180" y="112" text-anchor="middle" fill="#111111">Payload Length (16)</text>
<rect x="340" y="86" width="160" height="44" fill="#ffedd5" stroke="#7c2d12" />
<text x="420" y="112" text-anchor="middle" fill="#111111">Next Header (8)</text>
<rect x="500" y="86" width="160" height="44" fill="#fee2e2" stroke="#7f1d1d" />
<text x="580" y="112" text-anchor="middle" fill="#111111">Hop Limit (8)</text>
<rect x="20" y="130" width="640" height="56" fill="#e0f2fe" stroke="#0c4a6e" />
<text x="340" y="163" text-anchor="middle" fill="#111111">Source Address (128 bits)</text>
<rect x="20" y="186" width="640" height="56" fill="#ccfbf1" stroke="#134e4a" />
<text x="340" y="219" text-anchor="middle" fill="#111111">Destination Address (128 bits)</text>
<text x="340" y="272" text-anchor="middle" fill="#333333">4 + 8 + 20 + 16 + 8 + 8 + 128 + 128 = 320 bits = 40 bytes</text>
</svg>

**Key Points**

- There is no header checksum, so routers do not recompute anything per hop except decrementing Hop Limit. Corruption detection relies on the Ethernet FCS and on the mandatory UDP/TCP checksums.
- The UDP and TCP checksums include a pseudo-header containing both 128-bit addresses.
- Because extension headers are chained via Next Header, a device must walk the chain to find the transport header. Simple industrial switches and embedded stacks may not do this correctly [Inference: behavior varies by vendor and firmware].

### Address Representation

An IPv6 address is written as eight groups of four hexadecimal digits separated by colons.

- Leading zeros in a group may be dropped: `2001:0db8:0000:0000:0000:0000:0000:0001` becomes `2001:db8:0:0:0:0:0:1`.
- One run of consecutive all-zero groups may be replaced by `::` (only once per address): `2001:db8::1`.
- Prefix notation mirrors CIDR: `2001:db8:acad::/48` means the first 48 bits are the prefix.
- RFC 5952 recommends canonical text form: lowercase hex, longest zero run compressed, no `::` for a single zero group.

The address space is $2^{128} \approx 3.4 \times 10^{38}$ addresses. A single standard `/64` subnet contains $2^{64} \approx 1.8 \times 10^{19}$ interface identifiers.

**Example**

| Written form | Canonical form |
| --- | --- |
| `2001:DB8:0:0:8:800:200C:417A` | `2001:db8::8:800:200c:417a` |
| `FE80:0000:0000:0000:02AA:00FF:FE28:9C5A` | `fe80::2aa:ff:fe28:9c5a` |
| `0:0:0:0:0:0:0:1` | `::1` |

### Address Types and Scopes

IPv6 has three address categories: unicast, multicast, and anycast. There is no broadcast.

| Type | Prefix | Purpose |
| --- | --- | --- |
| Global unicast (GUA) | `2000::/3` | Globally routable, provider or registry assigned |
| Unique local (ULA) | `fc00::/7` (in practice `fd00::/8`) | Private, site-scoped, not routed on the Internet (RFC 4193) |
| Link-local | `fe80::/10` | Valid only on one link, auto-configured on every IPv6 interface |
| Loopback | `::1/128` | Local host |
| Unspecified | `::/128` | Source address before an address is assigned (for example during DAD) |
| Multicast | `ff00::/8` | One-to-many, scope encoded in the address |
| IPv4-mapped | `::ffff:0:0/96` | Represents IPv4 addresses inside dual-stack sockets |
| NAT64 well-known | `64:ff9b::/96` | Algorithmic IPv4/IPv6 translation (RFC 6052) |
| Documentation | `2001:db8::/32` | Examples and manuals (RFC 3849) |

Deprecated or discouraged: site-local `fec0::/10`, 6to4 `2002::/16`, and Teredo `2001::/32`.

**Multicast scope** is the 4-bit field after `ff` and the flags nibble: `ff01` interface-local, `ff02` link-local, `ff04` admin-local, `ff05` site-local, `ff08` organization-local, `ff0e` global.

Well-known multicast groups used constantly on industrial links:

| Address | Meaning |
| --- | --- |
| `ff02::1` | All nodes on the link |
| `ff02::2` | All routers on the link |
| `ff02::1:ff00:0/104` + low 24 bits | Solicited-node multicast (used by Neighbor Discovery) |
| `ff02::fb` | mDNS |
| `ff02::1:2` | All DHCPv6 relay agents and servers |
| `ff02::16` | MLDv2-capable routers (MLDv2 reports) |
| `ff0x::181` and `ff02::6b` | IEEE 1588 PTP over UDP/IPv6 (general/event, and peer delay) |

**Anycast** addresses are ordinary unicast addresses configured on more than one node; routing delivers to the nearest. Industrial uses are limited (for example redundant DNS or NTP servers).

### Link-Local Addresses and Zone Identifiers

Every IPv6 interface automatically configures a link-local address in `fe80::/10` (in practice `fe80::/64`). Two devices on the same cable or switched segment can communicate with no configuration at all. This is useful for commissioning: an engineering laptop can reach a freshly unboxed device without matching subnets.

Because the same `fe80::` prefix exists on every interface, a host with multiple NICs needs a **zone identifier** to disambiguate:

- Linux/macOS: `fe80::2a0:45ff:fe12:3456%eth0`
- Windows: `fe80::2a0:45ff:fe12:3456%12` (interface index)

In URLs, IPv6 literals are enclosed in square brackets: `http://[2001:db8:acad:1010::20]:8080/`. Zone IDs in URLs require the percent sign to be encoded as `%25` (RFC 6874) and are unsupported by many clients, so prefer DNS names for anything but lab work.

### Interface Identifiers

The lower 64 bits of a SLAAC address are the **interface identifier (IID)**. Common generation methods:

1. **Modified EUI-64** (RFC 4291): derived from the 48-bit MAC by inserting `ff:fe` in the middle and flipping the Universal/Local bit (bit 7 of the first octet).
2. **Stable opaque IIDs** (RFC 7217): a hash of prefix, interface, secret key, and counter; stable per network but not derived from the MAC. RFC 8064 recommends this over EUI-64 for new implementations.
3. **Temporary/privacy addresses** (RFC 8981): randomized, short-lived; aimed at user devices and generally undesirable on PLCs or servers whose addresses must remain stable for firewall rules and logs.
4. **Static/manual**: recommended for controllers, gateways, servers, and other infrastructure (for example `::10`, `::20` conventions).

**Example**: EUI-64 derivation for MAC `00:1A:2B:3C:4D:5E`

1. Split: `00:1A:2B` | `3C:4D:5E`
2. Insert `FF:FE`: `00:1A:2B:FF:FE:3C:4D:5E`
3. Flip the U/L bit of the first octet: `0x00 XOR 0x02 = 0x02`
4. IID: `021a:2bff:fe3c:4d5e`
5. With prefix `2001:db8:acad:1010::/64`, the address is `2001:db8:acad:1010:21a:2bff:fe3c:4d5e`. The link-local form is `fe80::21a:2bff:fe3c:4d5e`.

**Key Points**

- EUI-64-derived addresses expose the vendor OUI, which helps attackers fingerprint device types (for example identifying a specific PLC vendor from the address alone).
- Replacing a failed device changes its MAC and therefore its EUI-64 address. This is a reason to use static addressing or DHCPv6 reservations for anything referenced by other systems.

### Neighbor Discovery Protocol

Neighbor Discovery (NDP, RFC 4861) replaces ARP, ICMP router discovery, and ICMP redirect. It runs over ICMPv6 with five message types:

| ICMPv6 Type | Message | Purpose |
| --- | --- | --- |
| 133 | Router Solicitation (RS) | Host asks routers to announce themselves |
| 134 | Router Advertisement (RA) | Router announces prefixes, flags, MTU, lifetime |
| 135 | Neighbor Solicitation (NS) | Address resolution, DAD, reachability probe |
| 136 | Neighbor Advertisement (NA) | Reply to NS, or unsolicited announcement |
| 137 | Redirect | Router informs host of a better first hop |

NDP messages are sent with **Hop Limit 255**. Receivers discard NDP packets with a lower value, which guarantees that the sender is on-link because a router would have decremented it.

#### Address Resolution

To reach `2001:db8:acad:1010::20` on-link, a host sends an NS to the **solicited-node multicast address** of the target and receives a unicast NA containing the target's link-layer address.

The solicited-node address is `ff02::1:ff` followed by the last 24 bits of the unicast address. The Ethernet destination MAC for any IPv6 multicast is `33:33` followed by the last 32 bits of the IPv6 address.

**Example**: target `2001:db8:acad:1010:21a:2bff:fe3c:4d5e`

- Last 24 bits: `3c:4d:5e`
- Solicited-node address: `ff02::1:ff3c:4d5e`
- Ethernet multicast MAC: `33:33:ff:3c:4d:5e`

```mermaid
sequenceDiagram
    participant H as Engineering Station
    participant S as Switch
    participant P as PLC
    H->>S: NS from H to ff02::1:ff3c:4d5e, asks who has PLC address
    S->>P: Forwards multicast NS
    P->>H: NA unicast, target link-layer address included
    Note over H: Neighbor cache entry becomes REACHABLE
    H->>P: Application traffic, for example TCP to port 4840
```

#### Neighbor Cache States

```mermaid
stateDiagram-v2
    [*] --> INCOMPLETE: NS sent
    INCOMPLETE --> REACHABLE: solicited NA received
    INCOMPLETE --> [*]: no NA after retries, entry removed
    REACHABLE --> STALE: ReachableTime expires
    STALE --> DELAY: packet sent to neighbor
    DELAY --> REACHABLE: upper-layer confirmation
    DELAY --> PROBE: no confirmation within DELAY_FIRST_PROBE_TIME
    PROBE --> REACHABLE: solicited NA received
    PROBE --> [*]: no reply, entry removed
```

Default protocol constants from RFC 4861: `MAX_MULTICAST_SOLICIT` = 3, `RETRANS_TIMER` = 1000 ms, `REACHABLE_TIME` base = 30 s (randomized between 0.5x and 1.5x), `DELAY_FIRST_PROBE_TIME` = 5 s, `MAX_UNICAST_SOLICIT` = 3.

**Key Points**

- The first packet to a new neighbor is delayed by address resolution, and if the target is down, the resolution attempt takes roughly 3 seconds to fail with defaults. For timing-critical cyclic traffic, pre-resolve neighbors, use static neighbor entries where the device supports them, or keep cyclic exchanges on Layer 2 protocols.
- Failover of a redundant controller pair changes which MAC answers for an address. Unsolicited NAs with the Override flag update neighbor caches quickly, but implementations differ in whether they honor them [Unverified: verify with your specific stack and redundancy mechanism].

#### Duplicate Address Detection

Before using any unicast address (static or auto-configured), a node performs **Duplicate Address Detection (DAD)**. It sends an NS from the unspecified address `::` to the solicited-node multicast address of the tentative address. If any NA or competing NS arrives, the address is a duplicate and must not be used. The default is one probe (`DupAddrDetectTransmits` = 1) with a 1-second wait, so address availability is delayed by about a second after link-up.

### Address Autoconfiguration

#### SLAAC

Stateless Address Autoconfiguration (SLAAC, RFC 4862) works as follows:

1. The host forms a link-local address and runs DAD.
2. The host sends an RS to `ff02::2` (or waits for periodic RAs).
3. The router's RA contains one or more **Prefix Information Options** with the **A (autonomous)** flag and a 64-bit prefix.
4. The host appends its IID, runs DAD, and installs the address with the advertised preferred and valid lifetimes (router defaults are often 7 days preferred and 30 days valid).
5. The RA's router lifetime installs the sender as a default router.

RA header flags:

- **M (Managed)**: use DHCPv6 for addresses.
- **O (Other)**: use DHCPv6 for other configuration (DNS, NTP) only.
- Prefix option **L (on-link)** and **A (autonomous)** flags control on-link determination and SLAAC.
- The RDNSS and DNSSL options (RFC 8106) deliver DNS servers and search domains within RAs.

SLAAC requires a `/64` prefix because IIDs are 64 bits long.

#### DHCPv6

DHCPv6 (RFC 8415) uses UDP port 547 on servers/relays and 546 on clients. Stateful mode assigns addresses (IA_NA) and delegates prefixes (IA_PD). Stateless mode (Information-Request) provides only options. Clients are identified by a DHCP Unique Identifier (DUID) rather than a MAC address.

Critical gotcha: **DHCPv6 does not provide a default gateway.** The default route always comes from a Router Advertisement, so an IPv6 segment needs RAs even when addresses are assigned by DHCPv6.

#### Choosing an Assignment Method

| Method | Best for | Caveats |
| --- | --- | --- |
| Static | PLCs, HMIs, servers, gateways, network infrastructure | Manual effort; needs an address plan and documentation |
| SLAAC | Laptops, IIoT sensors, simple devices | Address changes with MAC (EUI-64) or network; harder to correlate to devices |
| SLAAC + stateless DHCPv6 | Adds DNS/NTP options | Some embedded stacks do not implement the DHCPv6 client |
| Stateful DHCPv6 | Reservation-based control | Requires client support; still needs RAs for the gateway |

Many field devices support only static or link-local configuration [Inference: verify per product], so static addressing with a documented plan is the dominant approach on control levels.

### ICMPv6

ICMPv6 (RFC 4443) is integral to IPv6 operation, not optional diagnostics. Blocking it wholesale breaks address resolution, autoconfiguration, and path MTU discovery.

| Type | Message | Note |
| --- | --- | --- |
| 1 | Destination Unreachable | Must be allowed through firewalls |
| 2 | Packet Too Big | Required for Path MTU Discovery |
| 3 | Time Exceeded | Needed for traceroute and reassembly timeouts |
| 4 | Parameter Problem | Signals bad headers/options |
| 128/129 | Echo Request/Reply | Diagnostics; may be rate-limited |
| 130/131/132 | MLDv1 Query/Report/Done | Multicast membership |
| 143 | MLDv2 Report | Multicast membership |
| 133-137 | NDP | Link-local only |

RFC 4890 provides firewall guidance: allow error messages (types 1-4) transit, permit ND and MLD on-link, and never forward link-local-scoped ICMPv6 across routers.

### MTU, Fragmentation, and Overhead

IPv6 requires every link to support an MTU of at least **1280 bytes**. Routers never fragment; only the source may, using the Fragment extension header. Sources discover the path MTU using **Path MTU Discovery (PMTUD)**: an oversized packet triggers an ICMPv6 Packet Too Big message and the source resizes.

Maximum UDP payload on an Ethernet link with MTU 1500:

$$\text{IPv6: } 1500 - 40 - 8 = 1452 \text{ bytes}$$



$$\text{IPv4: } 1500 - 20 - 8 = 1472 \text{ bytes}$$

**Example**: on-wire size for a small cyclic UDP message with an 8-byte payload

- IPv4: IP packet = 20 + 8 + 8 = 36 bytes, padded to the 46-byte Ethernet minimum payload. Frame = 14 (header) + 46 + 4 (FCS) = **64 bytes**.
- IPv6: IP packet = 40 + 8 + 8 = 56 bytes (above the minimum, no padding). Frame = 14 + 56 + 4 = **74 bytes**.
- The IPv6 frame is about 15.6% larger. Including preamble (8 bytes) and inter-frame gap (12 bytes), the totals are 84 versus 94 bytes.

At 100 Mbit/s the serialization time difference is $\frac{10 \times 8}{100 \times 10^{6}} = 0.8\ \mu s$ per frame, negligible for most applications but relevant when budgeting very tight cycle times on slow links [Inference: impact depends on topology and cycle time].

**Key Points**

- Tunnels, VPNs, and overlay networks reduce effective MTU. If ICMPv6 Packet Too Big messages are filtered, connections can stall (a "black hole"), typically visible as TCP sessions that connect but hang on large transfers.
- Set TCP MSS clamping at tunnel endpoints if PMTUD cannot be relied upon.
- The Ethernet MTU excludes the 4-byte 802.1Q VLAN tag, so VLAN tagging does not change IP MTU on standard switches.

### Extension Headers

Optional features live in extension headers placed between the base header and the transport header. Recommended order (RFC 8200): Hop-by-Hop Options, Destination Options (for routing header processing), Routing, Fragment, Authentication Header, Encapsulating Security Payload, Destination Options (final), then upper-layer header.

| Next Header | Header | Notes |
| --- | --- | --- |
| 0 | Hop-by-Hop Options | Processed by every router; commonly rate-limited or dropped in the wild |
| 43 | Routing | Type 0 (RH0) deprecated (RFC 5095) due to amplification attacks |
| 44 | Fragment | Only sources fragment |
| 50 / 51 | ESP / AH | IPsec |
| 60 | Destination Options | End-node processing |

**Key Points**

- Industrial firewalls and switches with hardware ACLs may drop or slow-path packets that carry extension headers [Inference: vendor dependent].
- Overlapping or tiny fragments are an evasion technique against inspection; RFC 8200 and RFC 7112 constrain fragment header placement, and many security policies drop fragments entirely on OT segments where MTU is controlled.

### Multicast and MLD

IPv6 uses multicast instead of broadcast for link operations. Hosts announce group membership with **Multicast Listener Discovery** (MLDv1 per RFC 2710, MLDv2 per RFC 3810), carried in ICMPv6.

Because IPv6 multicast maps to `33:33:xx:xx:xx:xx` MAC addresses, an unmanaged switch floods all IPv6 multicast on every port, including every solicited-node multicast used for NDP. On segments with large numbers of devices or high-rate multicast streams, **MLD snooping** on managed switches confines multicast to ports with listeners, and an **MLD querier** must exist on the segment for snooping to work.

**Key Points**

- IPv4 IGMP snooping and IPv6 MLD snooping are separate features and must be enabled and verified independently.
- Any protocol using IPv6 multicast for I/O data (where a profile defines it) depends on correct MLD snooping and querier placement, in the same way that IPv4 implicit I/O multicast depends on IGMP snooping.
- Layer 2 real-time protocols using their own multicast MACs (for example PROFINET DCP or RT) are not affected by MLD.

### Routing and First-Hop Redundancy

- **Static routes** dominate small industrial segments. Next hops are usually the router's link-local address (with interface) or its global/ULA address.
- **OSPFv3** (RFC 5340) is the IPv6 interior routing protocol commonly used in plant backbones; **RIPng** (RFC 2080) is legacy; **BGP** with multiprotocol extensions carries IPv6 at the WAN edge.
- **Default gateway** learning is normally via RAs. A router advertises a router lifetime and optionally a **Default Router Preference** (RFC 4191) so hosts prefer a primary over a backup gateway.
- **First-hop redundancy**: VRRPv3 (RFC 5798) supports IPv6. Fast RA intervals or unsolicited NA on failover help speed convergence.
- Layer 2 redundancy such as RSTP, MRP, HSR, and PRP is independent of the IP version because it operates below IP.

### Source and Destination Address Selection

When a host has multiple addresses (for example a link-local, a ULA, and a global address), RFC 6724 rules choose the source and destination pair, generally preferring same scope, longest matching prefix, and non-deprecated addresses. Dual-stack hosts additionally apply **Happy Eyeballs** (RFC 8305) to race IPv6 and IPv4 connection attempts. This matters for industrial systems that hold both a ULA (for internal traffic) and a GUA (for external traffic): if firewall rules or applications assume a specific source prefix, verify actual selection behavior with packet captures.

### Addressing Plan for Industrial Sites

A structured plan is more important in IPv6 than in IPv4 because the address space removes the need for conservation, which makes it easy to build unmaintainable ad hoc schemes.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 680 210" width="680" height="210" font-family="monospace" font-size="13">
<rect width="680" height="210" fill="#ffffff" />
<text x="340" y="22" text-anchor="middle" font-weight="bold" fill="#111111">Site Address Structure, /48 plan (svg_diagram)</text>
<rect x="20" y="40" width="240" height="60" fill="#dbeafe" stroke="#1e3a8a" />
<text x="140" y="66" text-anchor="middle" fill="#111111">Site prefix</text>
<text x="140" y="86" text-anchor="middle" fill="#111111">48 bits</text>
<rect x="260" y="40" width="80" height="60" fill="#dcfce7" stroke="#14532d" />
<text x="300" y="66" text-anchor="middle" fill="#111111">Subnet</text>
<text x="300" y="86" text-anchor="middle" fill="#111111">16 bits</text>
<rect x="340" y="40" width="320" height="60" fill="#fef9c3" stroke="#713f12" />
<text x="500" y="66" text-anchor="middle" fill="#111111">Interface identifier</text>
<text x="500" y="86" text-anchor="middle" fill="#111111">64 bits</text>
<text x="20" y="130" fill="#333333">Example: 2001:db8:acad : 1 0 1 0 : 0000:0000:0000:0020</text>
<text x="20" y="152" fill="#333333">Subnet ID nibbles: [Purdue level][zone][cell hi][cell lo]</text>
<text x="20" y="174" fill="#333333">2^16 = 65536 subnets per site, 2^64 addresses per subnet</text>
<text x="20" y="196" fill="#333333">Each subnet is a /64, required for SLAAC</text>
</svg>

**Example**: nibble-aligned subnet plan for site prefix `2001:db8:acad::/48` (documentation prefix used as a stand-in)

| Subnet ID | Prefix | Purpose |
| --- | --- | --- |
| `0001` | `2001:db8:acad:1::/64` | Enterprise/IT services (Level 4-5) |
| `0035` | `2001:db8:acad:35::/64` | Industrial DMZ (Level 3.5) |
| `0300` | `2001:db8:acad:300::/64` | Site operations, historians (Level 3) |
| `1010` | `2001:db8:acad:1010::/64` | Cell A supervisory: HMI/SCADA (Level 2) |
| `1020` | `2001:db8:acad:1020::/64` | Cell A control: PLCs (Level 1) |
| `1090` | `2001:db8:acad:1090::/64` | Cell A management/diagnostics |
| `f000` | `2001:db8:acad:f000::/64` | Network infrastructure loopbacks |

Planning guidance:

- Use a **/48 per site**, **/64 per VLAN/subnet** (never longer for host segments, since SLAAC and many stacks assume 64-bit IIDs), and `/127` for router-to-router point-to-point links (RFC 6164).
- Align subnet boundaries on hex nibbles (4-bit boundaries) so prefixes are readable and summarizable.
- Embed the VLAN ID or a meaningful zone code in the subnet ID and keep the mapping in documentation. This simplifies firewall rules and log analysis.
- **ULA vs. GUA**: ULAs (`fd00::/8` plus a 40-bit pseudo-random Global ID, RFC 4193) suit isolated plants and provide address independence from ISP changes. Do not pick predictable Global IDs such as `fd00::/48` since that reintroduces the collision problem when networks merge. GUAs are needed when the site must be routable externally. Many sites use both, with ULAs for internal control traffic and GUAs only on DMZ-exposed services.
- **Prefix translation**: NPTv6 (RFC 6296) provides stateless, checksum-neutral prefix translation, but many practitioners prefer multiple prefixes with proper source selection instead of translation [Inference/opinion].
- Avoid renumbering pain: refer to devices by DNS name in configurations wherever the device supports it.

### Industrial Protocol Support Considerations

Support for IPv6 varies significantly across protocols, device firmware, and engineering tools. Always confirm against the device manual and conformance statements.

| Protocol / service | IP transport | IPv6 considerations |
| --- | --- | --- |
| Modbus/TCP (TCP 502) | TCP | The protocol itself is address-agnostic; support depends on the device TCP/IP stack and configuration UI |
| OPC UA (TCP 4840 `opc.tcp`) | TCP | Endpoint URLs may contain IPv6 literals in brackets, for example `opc.tcp://[2001:db8:acad:1020::20]:4840`; certificates should contain DNS names or IP entries in Subject Alternative Names, and address-literal mismatches cause trust failures |
| MQTT (TCP 1883/8883) | TCP | Works over IPv6 when broker and clients listen and resolve accordingly; ensure the broker binds to `::` and dual-stack sockets are enabled as intended |
| EtherNet/IP explicit (TCP 44818) and implicit I/O (UDP 2222) | TCP/UDP | [Unverified: IPv6 support in ODVA specifications and vendor implementations varies by edition and product; verify the TCP/IP Interface Object and multicast address allocation support for your devices] |
| PROFINET (RT/IRT cyclic on EtherType 0x8892) | Layer 2 | Cyclic real-time frames do not use IP; RPC/acyclic services use UDP/IP [Unverified: IPv6 support in PROFINET devices varies by vendor and profile] |
| EtherCAT, POWERLINK, Sercos | Mostly Layer 2 (some UDP tunnels) | Cyclic data is not IP-based |
| IEC 60870-5-104, DNP3 over TCP, IEC 61850 MMS | TCP | Application layers are IP-agnostic; verify device stack and tool support |
| NTP (UDP 123) | UDP | Works over IPv6; verify server list and firewall rules |
| PTP IEEE 1588-2008 | UDP/IPv6 mapping (Annex E), or Layer 2 | Uses `ff0x::181` and `ff02::6b`; profiles like IEEE 802.1AS (gPTP) and IEC 61850-9-3 use Layer 2 |
| SNMP, syslog, HTTP(S), SSH | TCP/UDP | Widely supported in managed switches and gateways |
| ISA100.11a, Thread, 6LoWPAN | IPv6-based (wireless) | Built on 6LoWPAN header compression over IEEE 802.15.4 |
| BACnet/IPv6 | UDP/IPv6 | Defined by the BACnet standard's IPv6 annex for building automation |

**Key Points**

- The general pattern: IPv6 works readily for the **TCP/UDP-based IT-style protocols** and the **management plane**, is uncertain for **vendor-specific I/O multicast profiles**, and is irrelevant for **Layer 2 cyclic protocols**.
- A typical migration therefore leaves the deterministic cell network on its existing protocol and adds IPv6 at supervisory, DMZ, and IIoT levels.
- IPv6 literals in configuration screens are error-prone. Prefer DNS names and verify that each tool accepts colon notation, prefix lengths, and scope IDs.

### Name Resolution

- **DNS**: IPv6 addresses use **AAAA** records (IPv4 uses A). Reverse lookups use the `ip6.arpa` zone with nibble-reversed labels.
- **mDNS / DNS-SD** (`ff02::fb`): zero-configuration discovery on the link, used by some IIoT devices and commissioning tools.
- **DHCPv6 / RA options**: DNS servers reach clients via RDNSS (RFC 8106) or DHCPv6.
- **Reverse example**: `2001:db8::1` becomes `1.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.8.b.d.0.1.0.0.2.ip6.arpa.`

### Security Considerations

IPv6 changes the threat model in several ways. IPsec is no longer mandatory (RFC 6434 was superseded by RFC 8504, which makes IPsec support a SHOULD), and NAT is not a security boundary in any protocol version. Zone and conduit segmentation under IEC 62443 applies identically to IPv6.

**Threats and mitigations**

| Threat | Description | Mitigation |
| --- | --- | --- |
| Rogue Router Advertisement | A malicious or misconfigured host advertises itself as default router or advertises a false prefix, enabling interception or outage | **RA Guard** (RFC 6105) on access switch ports; trust only uplinks and router ports |
| Rogue DHCPv6 | Attacker server hands out DNS or addresses (the "mitm6" style attack against dual-stack hosts) | DHCPv6 Guard, or disable DHCPv6 client where unused |
| NDP spoofing / cache poisoning | Forged NA/NS steals traffic (the IPv6 analog of ARP spoofing) | ND inspection, binding tables, Source Guard, static neighbors on critical links; SEND (RFC 3971) exists but is rarely deployed |
| Neighbor cache exhaustion | Scanning a /64 fills router neighbor tables | Router NDP rate limits, smaller on-link scopes, and NDP cache size protection |
| Unmanaged dual-stack | OS enables IPv6 by default, creating unmonitored paths around IPv4-only firewalls | Either manage IPv6 explicitly (rules, monitoring) or disable it consciously on devices that do not need it, and apply the choice consistently |
| Extension header abuse | Evasion of inspection, fragment attacks | Drop unnecessary extension headers and fragments at zone boundaries per RFC 9099 guidance |
| Address scanning | Brute-force scanning a /64 is infeasible, but structured plans and EUI-64 addresses are guessable | Use stable opaque IIDs, avoid low-order sequential addressing for non-critical hosts, and do not rely on obscurity |
| Fingerprinting via EUI-64 | Reveals vendor | RFC 7217 stable opaque IIDs |

**Firewall baseline (Linux nftables, illustrative)**

```nft
table inet ot_fw {
  chain input {
    type filter hook input priority 0; policy drop;
    iif "lo" accept
    ct state established,related accept
    # Neighbor Discovery must have hop limit 255 (on-link origin)
    ip6 hoplimit 255 icmpv6 type { nd-router-solicit, nd-router-advert, nd-neighbor-solicit, nd-neighbor-advert } accept
    icmpv6 type { destination-unreachable, packet-too-big, time-exceeded, parameter-problem } accept
    icmpv6 type { mld-listener-query, mld-listener-report, mld2-listener-report } accept
    icmpv6 type echo-request limit rate 10/second accept
    ip6 saddr 2001:db8:acad:1090::/64 tcp dport 22 accept
  }
  chain forward {
    type filter hook forward priority 0; policy drop;
    ct state established,related accept
    icmpv6 type { destination-unreachable, packet-too-big, time-exceeded, parameter-problem } accept
    icmpv6 type { echo-request, echo-reply } limit rate 10/second accept
    # Allow supervisory zone to reach the control zone via OPC UA only
    ip6 saddr 2001:db8:acad:1010::/64 ip6 daddr 2001:db8:acad:1020::/64 tcp dport 4840 accept
  }
}
```

Rule syntax, defaults, and chain hook behavior vary by nftables version and kernel; validate rules in a lab before production use.

**Key Points**

- Never blanket-block ICMPv6. Permit the types required for correct operation and filter the rest per RFC 4890.
- Enable RA Guard, DHCPv6 Guard, and ND inspection on access switches where the platform supports them.
- Application-layer security (OPC UA security policies, TLS, MQTT over TLS) is independent of IP version and remains necessary.
- Maintain monitoring parity: IDS/IPS, flow collectors, asset inventory, and SIEM parsers must all understand IPv6, or the network has a blind spot.

### Transition Mechanisms

```mermaid
flowchart TD
    E["Level 4-5 Enterprise: dual-stack or IPv6 only"] --> D["Level 3.5 Industrial DMZ: firewall, proxies, optional NAT64"]
    D --> O["Level 3 Site Operations: dual-stack"]
    O --> S["Level 2 Supervisory: HMI and SCADA, dual-stack"]
    S --> C["Level 1 Control: PLCs, IPv4 legacy or IPv6 capable"]
    C --> F["Level 0 Field: I/O, drives, sensors, Layer 2 real-time protocols"]
```

| Mechanism | Description | Industrial relevance |
| --- | --- | --- |
| **Dual-stack** | Devices run IPv4 and IPv6 concurrently | Most common; doubles configuration and firewall rule burden |
| **Tunneling** (6in4, GRE, 6rd) | IPv6 encapsulated in IPv4 | Remote sites over IPv4-only WAN links; reduces MTU |
| **NAT64 / DNS64** (RFC 6146, RFC 6147) | IPv6-only clients reach IPv4-only servers via translation on `64:ff9b::/96` | Lets IPv6-only IIoT or cloud segments reach legacy IPv4 servers |
| **464XLAT** (RFC 6877) | Client-side translation for IPv4-only applications on an IPv6-only network | Mostly mobile/cellular gateways |
| **ISATAP, Teredo, 6to4** | Automatic tunneling | Deprecated; avoid |

**Key Points**

- **Brownfield strategy**: keep existing IPv4 cells intact and introduce IPv6 first at the IT/OT boundary and in new IIoT or cloud-connected segments.
- **Greenfield strategy**: IPv6 by default on the IP layers, with IPv4 only where a device or tool requires it.
- NAT64 does not help protocols that embed IPv4 addresses in payloads (some legacy industrial protocols do this) [Inference: check each protocol's payload format].

### Practical Configuration

#### Linux host with static addressing

```bash
# Add a static ULA address and default route on eth0
ip -6 addr add fd12:3456:789a:1020::20/64 dev eth0
ip -6 route add default via fd12:3456:789a:1020::1 dev eth0

# Disable SLAAC/RA acceptance on a static-only control interface
sysctl -w net.ipv6.conf.eth0.accept_ra=0
sysctl -w net.ipv6.conf.eth0.autoconf=0

# Inspect state
ip -6 addr show dev eth0
ip -6 route show
ip -6 neigh show dev eth0

# Connectivity tests
ping -6 -c 3 fd12:3456:789a:1020::1
ping -6 -c 3 fe80::2a0:45ff:fe12:3456%eth0
```

#### Router Advertisement daemon (radvd, illustrative)

```conf
interface eth1 {
    AdvSendAdvert on;
    MinRtrAdvInterval 30;
    MaxRtrAdvInterval 100;
    AdvManagedFlag off;
    AdvOtherConfigFlag off;
    prefix fd12:3456:789a:1010::/64 {
        AdvOnLink on;
        AdvAutonomous on;
        AdvValidLifetime 86400;
        AdvPreferredLifetime 14400;
    };
    RDNSS fd12:3456:789a:1090::53 {
        AdvRDNSSLifetime 600;
    };
};
```

#### Generic managed-switch/router pseudo-configuration

Syntax differs by vendor; the following is illustrative only.

```text
ipv6 unicast-routing
interface Vlan1020
  ipv6 address 2001:db8:acad:1020::1/64
  ipv6 nd ra suppress all          ! static-only control segment
interface Vlan1010
  ipv6 address 2001:db8:acad:1010::1/64
  ipv6 nd ra interval 60
switch access port policy
  ra-guard: host role on access ports, router role on uplinks
  dhcpv6-guard: enabled
  mld snooping: enabled, querier on distribution switch
```

#### Family-agnostic Modbus/TCP client (Python)

```python
import socket
import struct

def recv_exact(sock, n):
    data = b""
    while len(data) < n:
        chunk = sock.recv(n - len(data))
        if not chunk:
            raise ConnectionError("connection closed while reading")
        data += chunk
    return data

def read_holding_registers(host, port=502, unit_id=1, start=0, count=2, timeout=3.0):
    """Works with IPv4 literals, IPv6 literals (including scoped link-local),
    and DNS names, because getaddrinfo selects the address family."""
    pdu = struct.pack(">BHH", 0x03, start, count)                  # function 3, address, quantity
    mbap = struct.pack(">HHHB", 0x0001, 0x0000, len(pdu) + 1, unit_id)
    last_error = None
    for family, socktype, proto, _, sockaddr in socket.getaddrinfo(
            host, port, socket.AF_UNSPEC, socket.SOCK_STREAM):
        try:
            with socket.socket(family, socktype, proto) as s:
                s.settimeout(timeout)
                s.connect(sockaddr)
                s.sendall(mbap + pdu)
                _tid, _pid, length, _uid = struct.unpack(">HHHB", recv_exact(s, 7))
                body = recv_exact(s, length - 1)
                function, byte_count = body[0], body[1]
                if function & 0x80:
                    raise RuntimeError(f"Modbus exception code {body[1]}")
                return list(struct.unpack(f">{byte_count // 2}H", body[2:2 + byte_count]))
        except OSError as exc:
            last_error = exc
    raise last_error or RuntimeError("no address could be resolved")

if __name__ == "__main__":
    print(read_holding_registers("fd12:3456:789a:1020::20"))
```

**Output** (illustrative, assuming a device at that address holding the values 100 and 200 in registers 0 and 1)

```text
[100, 200]
```

The application code contains no IPv6-specific logic. The important design point is to resolve names with `getaddrinfo` rather than hard-coding `AF_INET`. Scoped link-local behavior (`%eth0`) depends on the operating system and Python version.

### Worked Example: Commissioning a New Controller

Scenario: an engineering laptop must reach a new controller with MAC `00:1A:2B:3C:4D:5E` in cell A.

1. **Link-local access**: the controller's link-local address is `fe80::21a:2bff:fe3c:4d5e`. The laptop connects with `ping -6 fe80::21a:2bff:fe3c:4d5e%eth0`.
2. **Neighbor resolution**: the laptop sends an NS to `ff02::1:ff3c:4d5e` (MAC `33:33:ff:3c:4d:5e`). The controller replies with an NA.
3. **Assign static address**: the engineer configures `2001:db8:acad:1020::20/64` with gateway `2001:db8:acad:1020::1` through the device's engineering tool.
4. **DAD**: the controller sends an NS from `::` for the tentative address and waits for about 1 second.
5. **DNS**: an AAAA record `plc-a-01.plant.example` is added.
6. **Firewall**: a rule permitting the supervisory `/64` to reach the controller on TCP 4840 is added to the conduit firewall.
7. **Verification**: a packet capture with display filter `icmpv6.type == 135 || icmpv6.type == 136` confirms resolution, and `tcp.port == 4840` confirms OPC UA session establishment.

### Troubleshooting

| Symptom | Likely cause | Check |
| --- | --- | --- |
| Device pingable on link-local but not on global/ULA | Address not assigned, wrong prefix length, or no route | `ip -6 addr`, `ip -6 route`, verify /64 |
| Device unreachable through router | No default route (RA suppressed or DHCPv6 only) | Confirm RA is received, or set static gateway |
| Address stuck in "tentative" | DAD conflict | Look for NA replies or duplicate MAC/address |
| Connection stalls after handshake, small transfers work | PMTUD black hole from filtered Packet Too Big | Allow ICMPv6 type 2; clamp MSS |
| Intermittent loss of first packets | Neighbor resolution delay or STALE entries | Check neighbor cache timers, consider static neighbors |
| Multicast-based discovery fails across switches | MLD snooping without a querier | Enable a querier or disable snooping on that VLAN |
| Multiple unexpected default routes | Rogue RA | Capture `icmpv6.type == 134`, enable RA Guard |
| Certificate errors with OPC UA | IP literal not in SAN | Use DNS names in URLs and certificates |
| Tool rejects address input | Tool lacks IPv6 support or expects dotted format | Consult vendor documentation |

Useful Wireshark display filters: `ipv6`, `icmpv6`, `icmpv6.type == 134` (RA), `ipv6.nxt == 44` (fragments), `ipv6.hlim != 255 && icmpv6.type >= 133 && icmpv6.type <= 137` (invalid NDP hop limit).

### Design Checklist

1. Inventory every device, engineering tool, and protocol for IPv6 support, and record the answer per product and firmware version.
2. Choose a prefix strategy (GUA, ULA, or both) and allocate a /48 per site with a documented nibble-aligned subnet plan.
3. Use /64 for every host subnet, and static addresses for infrastructure and controllers.
4. Decide explicitly whether each segment uses SLAAC, DHCPv6, or static configuration, and remember that a gateway always requires RAs or static routes.
5. Enable RA Guard, DHCPv6 Guard, and ND inspection on access ports, and configure MLD snooping with a querier where multicast is used.
6. Permit required ICMPv6 types and drop unnecessary extension headers and fragments at zone boundaries.
7. Implement IPv6-aware firewalls, IDS, logging, and asset inventory. Do not run an unmonitored IPv6 path.
8. Use DNS names in configurations, and issue certificates with matching SAN entries.
9. Test PMTUD, failover behavior, and neighbor cache convergence in a lab before production.
10. Plan the transition path: dual-stack at boundaries, NAT64 only where needed, and no deprecated tunneling.

### Standards and References

| Reference | Subject |
| --- | --- |
| RFC 8200 | IPv6 specification |
| RFC 4291 | IPv6 addressing architecture |
| RFC 5952 | Text representation of addresses |
| RFC 4861 | Neighbor Discovery |
| RFC 4862 | SLAAC |
| RFC 8415 | DHCPv6 |
| RFC 8106 | RDNSS and DNSSL options |
| RFC 4193 | Unique Local Addresses |
| RFC 4443 | ICMPv6 |
| RFC 4890 | ICMPv6 filtering recommendations |
| RFC 6724 | Default address selection |
| RFC 8305 | Happy Eyeballs |
| RFC 7217, RFC 8064, RFC 8981 | Interface identifier and privacy address recommendations |
| RFC 2710, RFC 3810 | MLD |
| RFC 6105 | RA Guard |
| RFC 9099 | Operational security considerations for IPv6 networks |
| RFC 6146, RFC 6147, RFC 6052 | NAT64, DNS64, address translation format |
| IEC 62443 series | Industrial automation and control systems security |
| IEEE 1588-2008 Annex E | PTP over UDP/IPv6 |

Behavior described here reflects standard protocol specifications. Actual behavior varies by operating system, vendor firmware, and network hardware, so validate against your equipment's documentation and in a test environment.

**Conclusion**

IPv6 in industrial networks is primarily an IP-layer and management-plane concern. Cyclic real-time protocols remain on Layer 2, while supervisory, DMZ, IIoT, and IT/OT integration layers benefit from large structured address space, autoconfiguration, and clean prefix-based segmentation. Success depends on disciplined addressing plans, careful ICMPv6 and NDP handling, MLD-aware switching, security controls that specifically address IPv6 (RA Guard, ND inspection, IPv6-aware firewalls and monitoring), and honest verification of device and protocol support.

**Related Topics**

- IPv6 Neighbor Discovery security (SEND, RA Guard, ND inspection)
- MLD snooping and multicast design for industrial Ethernet
- DHCPv6 design and prefix delegation
- Dual-stack, NAT64/DNS64, and IT/OT migration strategies
- 6LoWPAN, Thread, and IPv6 over low-power wireless
- OPC UA over IPv6: endpoint URLs, certificates, and discovery
- PTP over IPv6 versus Layer 2 profiles
- IEC 62443 zones and conduits with IPv6
- Path MTU Discovery troubleshooting in tunneled OT networks
- IPv6 addressing plans for Purdue-model architectures