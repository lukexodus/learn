## IPv6 Fundamentals and Industrial Adoption


### Introduction and Scope

**IPv6 (Internet Protocol version 6, RFC 8200)** is the successor to IPv4. It uses 128-bit addresses, a simplified fixed-length header, built-in neighbor discovery, and stateless address autoconfiguration. In industrial networks, IPv6 adoption is slow and uneven: enterprise IT, cloud, and carrier networks are largely IPv6-capable, while controllers, drives, and I/O devices are often IPv4-only. Engineers working on IT/OT convergence, IIoT, and remote connectivity increasingly have to design for coexistence.

This topic covers:

- **Addressing**: 128-bit structure, notation rules, address types, scopes, and interface identifiers.
- **Packet format**: the base header, extension headers, MTU, and fragmentation behavior.
- **ICMPv6 and Neighbor Discovery (NDP)**, which replace ARP and parts of IGMP.
- **Address configuration**: SLAAC, DHCPv6, and static assignment.
- **Subnetting and plant address plans**, including Unique Local Addresses (ULA).
- **Routing, multicast (MLD), and Layer 2 interaction**, including first-hop security.
- **Transition mechanisms**: dual stack, tunneling, and translation.
- **Security considerations** specific to IPv6.
- **Industrial adoption**: drivers, barriers, protocol support, wireless industrial IPv6, architecture patterns, and a phased roadmap.
- **Tooling, verification, troubleshooting, and lab validation.**

Examples use Linux tools, Cisco IOS-style CLI, `nftables`, and Python's `ipaddress` module. Command syntax, defaults, and feature availability vary by vendor, platform, and software release, so verify against the documentation for the specific device.

### Industrial Context: Why IPv6 Matters

| Driver or concern | Relevance to industrial networks |
| --- | --- |
| IIoT and cloud connectivity | Cloud platforms and carrier networks increasingly offer or prefer IPv6 connectivity. Some cloud providers now charge for public IPv4 addresses [Verify provider pricing]. |
| Cellular and carrier-grade NAT (CGNAT) | Remote sites on cellular links often sit behind CGNAT (`100.64.0.0/10`), which blocks inbound IPv4 connections. Native IPv6 can restore direct reachability, with firewalling. |
| Address overlap and OEM defaults | IPv4 private space (`192.168.0.0/24` and similar) collides across identical machines and merged networks. IPv6 has a vastly larger space, and randomly generated ULA prefixes make collisions very unlikely. |
| Large sensor and device populations | Smart-grid, process, and building deployments can exceed practical IPv4 private-space planning. |
| Government and customer mandates | Some governments and large customers set IPv6 targets (for example US federal policy memoranda) [Verify current status and scope]. |
| Long asset lifecycle | Devices installed today may still be operating in 2045. Equipment that cannot support IPv6 becomes a future migration constraint. |
| Hidden IPv6 exposure | Modern operating systems enable IPv6 link-local addressing by default. A network assumed to be "IPv4-only" may carry IPv6 traffic that firewalls and monitoring do not inspect. |
| Skills and tooling | Operations staff, engineering software, monitoring tools, and asset inventories are often IPv4-centric. |
| Real-time constraints | Cyclic control traffic (PROFINET RT, EtherCAT, GOOSE) is Layer 2 and unaffected by the IP version, but IP-based protocols carry a larger header. |

### IPv6 Versus IPv4 at a Glance

| Feature | IPv4 | IPv6 |
| --- | --- | --- |
| Address length | 32 bits | 128 bits |
| Address notation | Dotted decimal | Colon-separated hexadecimal |
| Header | 20 bytes minimum, variable length with options, header checksum | 40 bytes fixed, no header checksum, extension headers chained |
| Fragmentation | Routers may fragment (unless DF is set) | Only the source fragments, and routers never do |
| Minimum link MTU | 68 bytes (576 commonly assumed) | 1280 bytes |
| Address resolution | ARP (broadcast) | Neighbor Discovery over ICMPv6 (multicast) |
| Broadcast | Yes | None. Multicast replaces it. |
| Group management | IGMP | MLD (Multicast Listener Discovery) |
| Automatic configuration | DHCP, BOOTP, link-local `169.254.0.0/16` (optional) | SLAAC, DHCPv6, and a mandatory link-local address on every interface |
| Default gateway source | DHCP option or static | Router Advertisement (DHCPv6 does not carry a default gateway) |
| NAT | Widespread | Not required for address conservation. Prefix translation (NPTv6) exists but is uncommon. |
| IPsec | Optional | Defined for IPv6, though the node-requirements RFC (RFC 8504) no longer makes it mandatory |
| DNS records | A, reverse in `in-addr.arpa` | AAAA, reverse in `ip6.arpa` |
| Transport checksums | UDP checksum optional | UDP checksum mandatory |
| Typical subnet size | /24 down to /30 | /64 for nearly every LAN |

### Address Structure and Notation

An IPv6 address is a 128-bit value written as **eight 16-bit groups (hextets)** in hexadecimal, separated by colons:

`2001:0db8:0000:0000:0000:ff00:0042:8329`

The number of possible addresses is:

$$2^{128} \approx 3.4 \times 10^{38}$$

A single /64 subnet holds $2^{64} = 18{,}446{,}744{,}073{,}709{,}551{,}616$ addresses, which is $2^{32}$ times the size of the entire IPv4 address space.

#### Compression Rules (RFC 5952 Recommended Text Form)

| Rule | Example |
| --- | --- |
| Omit leading zeros in each group | `0db8` becomes `db8`, `0042` becomes `42` |
| Replace **one** run of consecutive all-zero groups with `::` | `2001:db8:0:0:0:ff00:42:8329` becomes `2001:db8::ff00:42:8329` |
| `::` may appear only once per address | `2001::db8::1` is invalid because the expansion is ambiguous |
| Compress the **longest** run, and the first run on a tie | `2001:db8:0:0:1:0:0:1` becomes `2001:db8::1:0:0:1` |
| Do not use `::` for a single zero group | `2001:db8:0:1:1:1:1:1` stays as written |
| Use lowercase hexadecimal | `fe80::ABCD` is written `fe80::abcd` |

Parsers must accept all valid forms, but logs, inventories, ACLs, and databases should store one canonical form so that string comparison and searches work.

#### Prefix Notation

An address with a prefix length is written `address/length`:

- `2001:db8:abcd:12::/64` is a subnet whose first 64 bits are the network prefix.
- `fd12:3456:789a:1001::25/64` is a host address with its subnet prefix length.

Each hexadecimal digit is 4 bits, so **nibble-aligned** prefix lengths (/48, /52, /56, /60, /64) correspond to whole hex digits, which makes subnet boundaries visible in the written address.

#### Notation in URLs, Ports, and Tools

| Context | Form |
| --- | --- |
| URL with literal address and port | `http://[fd12:3456:789a:1001::10]:8080/` |
| OPC UA endpoint URL | `opc.tcp://[fd12:3456:789a:2001::a1]:4840` |
| Link-local address with zone (interface) identifier | `fe80::211:22ff:fe33:4455%eth0` (Linux) or `%12` (interface index, Windows) |
| Address and port in a socket notation | `[::1]:502` |

Link-local addresses are valid only on one link, so the **zone identifier** is required to say which interface to use. Industrial engineering tools and device web pages often accept only IPv4 dotted-decimal input, which is a practical adoption barrier.

#### Example: Network Portion of a Host Address

For `2001:db8:abcd:12:211:22ff:fe33:4455/64`, the first 64 bits are `2001:0db8:abcd:0012`, so the subnet is `2001:db8:abcd:12::/64`. The remaining 64 bits (`0211:22ff:fe33:4455`) are the interface identifier.

### Address Types and Scopes

IPv6 has three address categories: **unicast**, **multicast**, and **anycast**. There is no broadcast.

#### Unicast and Special Ranges

| Prefix | Type | Notes |
| --- | --- | --- |
| `2000::/3` | Global unicast (GUA) | Internet-routable. Registries allocate from this range. |
| `fc00::/7` (in practice `fd00::/8`) | Unique Local Address (ULA, RFC 4193) | Private, not routed on the Internet. Analogous to RFC 1918 space, with a random 40-bit Global ID. |
| `fe80::/10` | Link-local | Valid on one link only. Present on every IPv6 interface and used by NDP and routing protocols. |
| `::1/128` | Loopback | Host-internal |
| `::/128` | Unspecified | Source address during early configuration, such as DAD |
| `::ffff:0:0/96` | IPv4-mapped | Represents IPv4 peers in dual-stack sockets (for example `::ffff:192.0.2.1`). Appears in logs and application bindings. |
| `64:ff9b::/96` | NAT64 well-known prefix (RFC 6052) | Used by IPv6-to-IPv4 translation |
| `2001:db8::/32` | Documentation (RFC 3849) | Use in examples and training so that examples never collide with real addressing |
| `3fff::/20` | Expanded documentation range (RFC 9637) | Larger documentation block for examples |
| `ff00::/8` | Multicast | See below |

#### Link-Local Addresses

Every IPv6-enabled interface automatically forms a link-local address in `fe80::/10` (in practice `fe80::/64` plus an interface identifier). Link-local addresses:

- Are never forwarded by routers.
- Are used for Neighbor Discovery, as next-hop addresses by routing protocols such as OSPFv3, and as the default-gateway address learned from Router Advertisements.
- Exist even when no global or ULA address is configured, so a device that "has no IPv6 configuration" may still be reachable at Layer 3 on its link.

**Operational tip.** A router's automatically generated link-local address is derived from its interface MAC address (when EUI-64 is used), so replacing the router changes the address that hosts use as a static default gateway. Configure a fixed, readable link-local address (for example `fe80::1`) on router and Layer 3 switch interfaces. This is permitted because link-local addresses need only be unique on their link.

#### Interface Identifier Generation

| Method | Description | Industrial implication |
| --- | --- | --- |
| **Modified EUI-64** | Insert `ff:fe` into the middle of the 48-bit MAC and invert the universal/local bit | Stable and predictable, but it exposes the manufacturer prefix (OUI), which assists reconnaissance |
| **Stable opaque (RFC 7217)** | A hash of prefix, interface, and secret yields a stable but unpredictable identifier | Good default for fixed devices and servers |
| **Temporary (privacy) addresses (RFC 8981)** | Random identifiers that change over time | Suited to user endpoints. Undesirable on servers and controllers because the address changes, which complicates inventories and firewall rules. |
| **Manual** | Administrator assigns the full address | Typical for PLCs, drives, and infrastructure |

**EUI-64 example.** MAC `00:11:22:33:44:55`:

1. Split: `00:11:22` and `33:44:55`.
2. Insert `ff:fe`: `00:11:22:ff:fe:33:44:55`.
3. Flip bit 7 of the first byte (`00` becomes `02`): `02:11:22:ff:fe:33:44:55`.
4. Interface identifier: `0211:22ff:fe33:4455`.
5. Link-local address: `fe80::211:22ff:fe33:4455`.

#### Multicast Addresses

An IPv6 multicast address has the form `ff` + 4 flag bits + 4 scope bits + group ID.

| Scope value | Scope |
| --- | --- |
| 1 | Interface-local |
| 2 | Link-local |
| 4 | Admin-local |
| 5 | Site-local |
| 8 | Organization-local |
| e | Global |

| Address | Meaning |
| --- | --- |
| `ff02::1` | All nodes on the link |
| `ff02::2` | All routers on the link |
| `ff02::1:2` | All DHCPv6 relay agents and servers |
| `ff02::fb` | Multicast DNS |
| `ff02::1:ffXX:XXXX` | **Solicited-node** multicast: `ff02::1:ff` plus the low 24 bits of a unicast address |
| `ff02::6b`, `ff0x::181` | IEEE 1588 PTP over UDP/IPv6 peer-delay and primary messages [Verify against IEEE 1588 Annex E] |

**Solicited-node address.** For `fe80::211:22ff:fe33:4455`, the low 24 bits are `33:4455`, so the solicited-node address is `ff02::1:ff33:4455`. Neighbor Solicitations are sent to this group so that only a few hosts receive each address-resolution query, unlike ARP's broadcast.

**Mapping to Ethernet.** IPv6 multicast addresses map to Ethernet MAC addresses by prefixing `33:33` to the low 32 bits of the IPv6 address:

$$\text{MAC} = 33{:}33{:}\text{(low 32 bits of the IPv6 address)}$$

`ff02::1` maps to `33:33:00:00:00:01`, and `ff02::1:ff33:4455` maps to `33:33:ff:33:44:55`. Because only 32 bits are used, many IPv6 groups share a MAC address, and the host filters the remainder in software.

#### Anycast

An anycast address is a unicast address assigned to multiple interfaces, and routing delivers packets to the nearest one. It is used for services such as DNS resolvers and rarely appears at the plant level.

### IPv6 Header and Packet Behavior

#### Base Header

The IPv6 header is a fixed 40 bytes.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 330" width="100%" role="img" font-family="Arial, Helvetica, sans-serif">
<title>IPv6 Fixed Header Layout (svg_diagram)</title>
<rect x="0" y="0" width="760" height="330" fill="#ffffff" stroke="#999999" />
<text x="380" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">IPv6 Fixed Header Layout, 40 Bytes (svg_diagram)</text>
<text x="60" y="52" font-size="11" fill="#111111">bit 0</text>
<text x="700" y="52" text-anchor="end" font-size="11" fill="#111111">bit 31</text>
<rect x="60" y="58" width="80" height="40" fill="#2b5cab" stroke="#111111" />
<text x="100" y="82" text-anchor="middle" font-size="11" fill="#ffffff">Version (4)</text>
<rect x="140" y="58" width="160" height="40" fill="#2e8b3d" stroke="#111111" />
<text x="220" y="82" text-anchor="middle" font-size="12" fill="#ffffff">Traffic Class (8)</text>
<rect x="300" y="58" width="400" height="40" fill="#a87400" stroke="#111111" />
<text x="500" y="82" text-anchor="middle" font-size="12" fill="#ffffff">Flow Label (20)</text>
<rect x="60" y="98" width="320" height="40" fill="#7a3fa0" stroke="#111111" />
<text x="220" y="122" text-anchor="middle" font-size="12" fill="#ffffff">Payload Length (16)</text>
<rect x="380" y="98" width="160" height="40" fill="#1f7a8c" stroke="#111111" />
<text x="460" y="122" text-anchor="middle" font-size="12" fill="#ffffff">Next Header (8)</text>
<rect x="540" y="98" width="160" height="40" fill="#b03030" stroke="#111111" />
<text x="620" y="122" text-anchor="middle" font-size="12" fill="#ffffff">Hop Limit (8)</text>
<rect x="60" y="138" width="640" height="60" fill="#444444" stroke="#111111" />
<text x="380" y="173" text-anchor="middle" font-size="13" fill="#ffffff">Source Address (128 bits)</text>
<rect x="60" y="198" width="640" height="60" fill="#5b6c2f" stroke="#111111" />
<text x="380" y="233" text-anchor="middle" font-size="13" fill="#ffffff">Destination Address (128 bits)</text>

<text x="60" y="288" font-size="11" fill="`#111111`">Total: 4 + 8 + 20 + 16 + 8 + 8 + 128 + 128 = 320 bits = 40 bytes. No header checksum and no options field.</text>

<text x="60" y="308" font-size="11" fill="`#111111`">Optional features are carried in extension headers chained through the Next Header field.</text>

</svg>

| Field | Size | Purpose |
| --- | --- | --- |
| Version | 4 bits | Value 6 |
| Traffic Class | 8 bits | DSCP (6 bits) and ECN (2 bits), used the same way as in IPv4 |
| Flow Label | 20 bits | Optionally identifies a flow for routers. Rarely used in industrial equipment. |
| Payload Length | 16 bits | Length of everything after the base header, including extension headers |
| Next Header | 8 bits | Type of the following header (TCP 6, UDP 17, ICMPv6 58, or an extension header) |
| Hop Limit | 8 bits | Decremented by each router, and the packet is discarded at zero. Equivalent to the IPv4 TTL. |
| Source / Destination | 128 bits each | Addresses |

Differences from IPv4 that affect equipment behavior:

- **No header checksum**, so routers do no checksum recomputation. Transport checksums cover the pseudo-header, so the UDP checksum is mandatory.
- **No in-flight fragmentation** by routers.
- **Fixed-size base header**, which simplifies hardware parsing. Options are moved to extension headers.

#### Extension Headers

| Next Header value | Extension header | Processed by |
| --- | --- | --- |
| 0 | Hop-by-Hop Options | Every router on the path |
| 43 | Routing | Intermediate nodes named in the header |
| 44 | Fragment | Destination only |
| 60 | Destination Options | Destination (or intermediate nodes listed in a routing header) |
| 51 | Authentication Header (AH) | Destination |
| 50 | Encapsulating Security Payload (ESP) | Destination |

Hop-by-Hop headers and long extension header chains are often handled on a slow path by network devices, and many networks filter them. Industrial applications rarely need extension headers other than fragmentation.

#### MTU and Fragmentation

- Every link must support an MTU of at least **1280 bytes**.
- A source that sends larger packets relies on **Path MTU Discovery**. A router that cannot forward a packet because it exceeds the next link's MTU drops it and returns an ICMPv6 **Packet Too Big** message. Blocking these messages causes silent failures for large transfers.
- Only the source can fragment, using the Fragment extension header.
- A conservative maximum UDP payload that fits the minimum MTU is:

$$1280 - 40 - 8 = 1232\ \text{bytes}$$

- The corresponding minimum TCP MSS is $1280 - 40 - 20 = 1220$ bytes. On a standard 1500-byte Ethernet MTU the TCP MSS is $1500 - 40 - 20 = 1440$ bytes (compared with 1460 for IPv4).

#### Overhead for Small Industrial Payloads

Industrial messages are often small. For a 100-byte UDP payload (for example a cyclic data packet), with 18 bytes of Ethernet header and FCS:

| Item | IPv4 | IPv6 |
| --- | --- | --- |
| Ethernet header and FCS | 18 | 18 |
| IP header | 20 | 40 |
| UDP header | 8 | 8 |
| Payload | 100 | 100 |
| **Frame size** | **146 bytes** | **166 bytes** |
| Wire size (plus 20 bytes preamble and inter-frame gap) | 166 bytes | 186 bytes |

The IPv6 frame is $166/146 \approx 1.137$, or about 13.7 percent larger. At 100 Mbps, the serialization time is $166 \times 8 / 10^{8} = 13.28\ \mu s$ for IPv4 and $186 \times 8 / 10^{8} = 14.88\ \mu s$ for IPv6, so IPv6 adds about 1.6 µs per store-and-forward hop for this frame. This is small for supervisory traffic but relevant to a latency budget with many hops at 100 Mbps. Layer 2 real-time mechanisms (TSN scheduling, PROFINET RT) are not affected because they do not use IP headers.

### ICMPv6 and Neighbor Discovery

**ICMPv6 (RFC 4443)** carries error reporting, diagnostics, and the control functions that ARP and IGMP perform in IPv4. Unlike ICMP in IPv4, blocking ICMPv6 wholesale breaks IPv6 networking.

| Type | Message | Function |
| --- | --- | --- |
| 1 | Destination Unreachable | No route, administratively prohibited, address or port unreachable |
| 2 | Packet Too Big | Required for Path MTU Discovery |
| 3 | Time Exceeded | Hop limit reached zero (used by traceroute) |
| 4 | Parameter Problem | Header error |
| 128 / 129 | Echo Request / Reply | `ping` |
| 130, 131, 132, 143 | MLD Query, Report, Done, v2 Report | Multicast group membership |
| 133 | Router Solicitation (RS) | Host asks for a Router Advertisement |
| 134 | Router Advertisement (RA) | Router announces prefixes, flags, and its own existence |
| 135 | Neighbor Solicitation (NS) | Address resolution, DAD, reachability check |
| 136 | Neighbor Advertisement (NA) | Reply to an NS, or an unsolicited update |
| 137 | Redirect | Better first hop |

#### Neighbor Discovery Functions (RFC 4861)

| Function | Mechanism |
| --- | --- |
| Address resolution (ARP replacement) | NS to the target's solicited-node multicast address, NA reply with the link-layer address |
| Router discovery | RS to `ff02::2`, RA from routers |
| Prefix and parameter discovery | RA carries prefix information, MTU, hop limit, and flags |
| Duplicate Address Detection (DAD) | NS for the host's own tentative address, sent from the unspecified address `::` |
| Neighbor Unreachability Detection (NUD) | Periodic NS probes to confirm that a neighbor is still reachable |
| Redirect | A router tells a host about a better next hop |

ND messages are sent with a **Hop Limit of 255**. A receiver discards ND packets with any other value, because a packet arriving with 255 cannot have crossed a router, which blocks off-link spoofing.

**Neighbor cache states:** INCOMPLETE (resolution in progress), REACHABLE (recently confirmed), STALE (not recently confirmed, but usable), DELAY, and PROBE (verifying with NUD).

```mermaid
sequenceDiagram
    participant H as Host (PLC or HMI)
    participant N as On-link nodes
    participant R as Router
    H->>H: Form link-local address (fe80::/64 plus interface ID)
    H->>N: NS for own address (DAD) to solicited-node group
    Note over H,N: No reply means the address is unique
    H->>R: RS to ff02::2 (router solicitation)
    R-->>H: RA (prefix, A and L flags, M and O flags, lifetimes, router lifetime)
    H->>H: Form ULA or global address from prefix plus interface ID
    H->>N: NS for new address (DAD)
    Note over H: Address becomes preferred and default router is installed
```

#### Timing Considerations for Control Systems

- **DAD delay.** By default a host waits about one second after sending a DAD probe before using an address. A controller that must communicate immediately after boot may need a configured address that skips or shortens DAD, or the design must tolerate the delay. Optimistic DAD (RFC 4429) allows use before DAD completes on devices that implement it.
- **NUD and failover.** Detection of a failed neighbor through NUD uses a reachable-time base value that defaults to 30 seconds (randomized between 0.5 and 1.5 times the base), and a failed router may not be detected until probes time out. [Inference] Fast redundancy therefore relies on a first-hop redundancy protocol with unsolicited Neighbor Advertisements and tuned timers, not on default NUD behavior. Measure on the actual devices.

### Address Configuration

#### Methods

| Method | How it works | Provides | Industrial use |
| --- | --- | --- | --- |
| **Static** | Administrator sets address, prefix length, and gateway | Full control | PLCs, drives, I/O, and infrastructure |
| **SLAAC (RFC 4862)** | Host builds an address from the RA prefix (must be /64) plus an interface identifier | Address, default gateway (from RA), on-link prefix, and optionally DNS (RDNSS option, RFC 8106) | Large populations of simple devices, wireless clients, laptops |
| **Stateless DHCPv6** | SLAAC for the address, DHCPv6 for options only (flag O) | DNS, NTP, and similar settings | Supplements SLAAC |
| **Stateful DHCPv6 (RFC 8415)** | Server leases addresses (flag M) | Addresses, options, and optionally delegated prefixes | Central control and logging of leases |
| **DHCPv6 Prefix Delegation** | A router receives a prefix to subdivide | Prefixes for downstream routers | Machine gateways and cellular routers receiving a prefix from a carrier |

Important behaviors:

- **DHCPv6 does not provide a default gateway.** The default router comes only from Router Advertisements (or static configuration).
- DHCPv6 identifies clients by a **DUID**, not by MAC address, so reservations are defined using the DUID (or by a relay-supplied link-layer address option, if supported).
- SLAAC requires a /64 prefix because the interface identifier is 64 bits.
- RA flags: **A** (autonomous address configuration), **L** (on-link), **M** (managed: use DHCPv6 for addresses), **O** (other: use DHCPv6 for other information).
- Address lifetimes: a **preferred lifetime** (used for new connections) and a **valid lifetime** (after which the address is removed). Common defaults are 7 days preferred and 30 days valid.

```mermaid
flowchart TD
    A["Device joins a link"] --> B["Create link-local address, run DAD"]
    B --> C{"Router Advertisement received?"}
    C -- No --> D["Link-local only, or static configuration"]
    C -- Yes --> E{"A flag set in prefix information?"}
    E -- Yes --> F["Build address by SLAAC, run DAD"]
    E -- No --> G{"M flag set?"}
    G -- Yes --> H["Request address from DHCPv6"]
    G -- No --> I["No global address from this prefix"]
    F --> J{"O flag set?"}
    H --> J
    J -- Yes --> K["Request DNS and other options from DHCPv6"]
    J -- No --> L["Use RDNSS option or static DNS"]
    K --> M["Install default router from RA"]
    L --> M
```

#### Router Configuration (Cisco-Style)



```
ipv6 unicast-routing

interface Vlan16
 description Cell 01 control network
 ipv6 address FD12:3456:789A:1001::1/64
 ipv6 address FE80::1 link-local
 ! Statically addressed devices: suppress Router Advertisements
 ipv6 nd ra suppress all
 no shutdown

interface Vlan64
 description Supervisory network (HMIs use SLAAC plus stateless DHCPv6)
 ipv6 address FD12:3456:789A:2001::1/64
 ipv6 address FE80::1 link-local
 ipv6 nd other-config-flag
 ipv6 nd prefix default 2592000 604800
 no shutdown
```

Keywords such as `ipv6 nd ra suppress all` (older releases use `ipv6 nd suppress-ra`) vary by platform and release.

#### Linux Router Advertisements with radvd



```
interface eth1 {
    AdvSendAdvert on;
    MinRtrAdvInterval 30;
    MaxRtrAdvInterval 100;
    AdvManagedFlag off;
    AdvOtherConfigFlag on;
    prefix fd12:3456:789a:2001::/64 {
        AdvOnLink on;
        AdvAutonomous on;
        AdvValidLifetime 2592000;
        AdvPreferredLifetime 604800;
    };
    RDNSS fd12:3456:789a:1::53 {
        AdvRDNSSLifetime 600;
    };
};
```

#### DHCPv6 Reservation (ISC Kea Style)

```json
{
  "Dhcp6": {
    "interfaces-config": { "interfaces": ["eth1"] },
    "subnet6": [
      {
        "id": 1,
        "subnet": "fd12:3456:789a:2001::/64",
        "pools": [
          { "pool": "fd12:3456:789a:2001::1000 - fd12:3456:789a:2001::1fff" }
        ],
        "reservations": [
          {
            "duid": "00:03:00:01:00:11:22:33:44:55",
            "ip-addresses": ["fd12:3456:789a:2001::a1"],
            "hostname": "hmi-01"
          }
        ]
      }
    ]
  }
}
```

The DUID shown is a DUID-LL (type 3, hardware type 1, then the MAC address). Key names and structure depend on the Kea version.

#### Static Configuration on Linux

```bash
# Disable autoconfiguration for a statically addressed host
sudo sysctl -w net.ipv6.conf.eth0.accept_ra=0
sudo sysctl -w net.ipv6.conf.eth0.autoconf=0

sudo ip -6 addr add fd12:3456:789a:1001::25/64 dev eth0
sudo ip -6 route add default via fd12:3456:789a:1001::1 dev eth0

ip -6 addr show dev eth0
ip -6 route show
ip -6 neigh show
ping -6 -c 3 fd12:3456:789a:1001::1
```

**Output**



```
2: eth0: <BROADCAST,MULTICAST,UP,LOWER_UP> mtu 1500 state UP qlen 1000
    inet6 fd12:3456:789a:1001::25/64 scope global
       valid_lft forever preferred_lft forever
    inet6 fe80::211:22ff:fe33:4455/64 scope link
       valid_lft forever preferred_lft forever

fd12:3456:789a:1001::/64 dev eth0 proto kernel metric 256 pref medium
fe80::/64 dev eth0 proto kernel metric 256 pref medium
default via fd12:3456:789a:1001::1 dev eth0 metric 1024 pref medium

fd12:3456:789a:1001::1 dev eth0 lladdr 00:aa:bb:cc:dd:01 router REACHABLE
```

### Subnetting and Plant Addressing

#### Prefix Hierarchy

The conventional IPv6 hierarchy follows RFC 6177 guidance and common practice:

| Prefix | Typical holder | Number of /64 subnets inside |
| --- | --- | --- |
| /32 | ISP or registry allocation | $2^{32}$ |
| /48 | A site (plant) | $2^{16} = 65{,}536$ |
| /56 | Smaller site or branch | $2^{8} = 256$ |
| /64 | One subnet (LAN or VLAN) | 1 |
| /127 | Point-to-point router link (RFC 6164) | n/a |
| /128 | Single host or loopback | n/a |

Because every LAN is a /64, "subnetting" in IPv6 means **choosing the 16-bit Subnet ID** inside a /48, not borrowing host bits to economize addresses. Address conservation is not a goal at the subnet level.

The number of subnets obtainable from a block of prefix length $p$ is:

$$N = 2^{64 - p}$$

#### Subnet Boundaries on Nibbles

Subnetting is simplest on hex-digit boundaries:

| Block | Subnet ID range | /64 subnets | Example |
| --- | --- | --- | --- |
| /48 | `0000` to `ffff` | 65,536 | `fd12:3456:789a::/48` |
| /52 | One hex digit fixed (4096 subnets per block) | 4,096 | `fd12:3456:789a:1000::/52` covers `:1000` through `:1fff` |
| /56 | Two hex digits fixed | 256 | `fd12:3456:789a:1200::/56` covers `:1200` through `:12ff` |
| /60 | Three hex digits fixed | 16 | `fd12:3456:789a:1230::/60` covers `:1230` through `:123f` |
| /64 | All four digits fixed | 1 | `fd12:3456:789a:1234::/64` |

**Example.** The /52 block `fd12:3456:789a:1000::/52` ends at `fd12:3456:789a:1fff::/64`, and the whole block can be matched by one route or one firewall object.

#### Why a /64 Everywhere

- SLAAC requires a 64-bit interface identifier.
- Features such as Secure Neighbor Discovery and several first-hop security mechanisms assume /64 subnets.
- Scanning a /64 by brute force is impractical. At one million probes per second, covering $2^{64}$ addresses takes about $1.8 \times 10^{13}$ seconds, or roughly 585,000 years. Real attackers use predictable addresses (low host numbers, EUI-64 patterns, DNS, ND caches) rather than exhaustive scans, so this is not a security control.
- Very large subnets expose routers to **Neighbor Cache exhaustion**, where traffic to many non-existent addresses fills the cache with INCOMPLETE entries. Limit this with ND cache size limits, rate limits, and, on point-to-point links, a /127 or a /64 with filtering.

#### ULA, GUA, or Both

| Option | Strengths | Weaknesses | Industrial use |
| --- | --- | --- | --- |
| **ULA (`fd00::/8`)** | Independent of any ISP, stable across provider changes, not Internet-routable, very low collision probability with a random Global ID | Not reachable from the Internet without translation or a proxy, and source-address selection rules may prefer IPv4 over ULA in dual-stack hosts | Control, supervisory, and internal zones |
| **GUA (`2000::/3`)** | Globally unique, directly routable, needed for direct Internet or cloud reachability | Tied to a provider (or requires Provider-Independent space), and the firewall alone prevents exposure | DMZ, remote access, cloud-facing and external services |
| **Both on one interface** | Internal stability plus external reachability | Source address selection (RFC 6724) may pick an unexpected source address, and the number of addresses to document doubles | Edge gateways, DMZ servers |

Always generate the 40-bit ULA Global ID randomly (RFC 4193). Choosing "memorable" IDs such as `fd00::/48` defeats the uniqueness property and causes the same collision problems as IPv4 private space when networks merge.

#### Example Plant Plan Within a /48

[Inference] The layout below is an illustrative pattern and not a standard. It uses the first hex digit of the 16-bit Subnet ID as the function and the remaining 12 bits as the area, line, or cell number.

| Function digit | Block | Function | Capacity |
| --- | --- | --- | --- |
| 0 | `fd12:3456:789a:0000::/52` | Infrastructure and management | 4,096 /64 subnets |
| 1 | `fd12:3456:789a:1000::/52` | Cell and line control (Level 0/1) | 4,096 |
| 2 | `fd12:3456:789a:2000::/52` | Supervisory (Level 2) | 4,096 |
| 3 | `fd12:3456:789a:3000::/52` | Operations (Level 3) | 4,096 |
| 4 | `fd12:3456:789a:4000::/52` | Industrial DMZ | 4,096 |
| 5 | `fd12:3456:789a:5000::/52` | Safety systems | 4,096 |
| 6 | `fd12:3456:789a:6000::/52` | Vendor and remote maintenance | 4,096 |
| 7 | `fd12:3456:789a:7000::/52` | Wireless and mobile | 4,096 |
| 8 | `fd12:3456:789a:8000::/52` | Guest and contractor | 4,096 |
| 9 to e | Reserved | Future |  |
| f | `fd12:3456:789a:f000::/52` | Spare and lab | 4,096 |

Cell 5 is `fd12:3456:789a:1005::/64`. Each function summarizes to one /52 route, and a firewall rule can name the whole zone with one prefix.

#### Host Number Conventions

IPv6 hosts in fixed networks benefit from the same kind of convention used for IPv4:

| Interface ID pattern | Typical assignment |
| --- | --- |
| `::1` | Default gateway (plus a fixed link-local `fe80::1`) |
| `::2` to `::9` | Infrastructure and redundant gateway addresses |
| `::10` to `::4f` | Controllers |
| `::50` to `::ff` | Field devices |
| `::100` to `::1ff` | HMIs and engineering stations |

Low, predictable host numbers are convenient for operators and easy for attackers to guess. They are acceptable only where firewall policy, not address secrecy, provides the protection.

#### Automation with Python

```python
import ipaddress
import secrets

FUNCTIONS = {
    "infra": 0x0, "cell": 0x1, "supervisory": 0x2, "operations": 0x3,
    "dmz": 0x4, "safety": 0x5, "vendor": 0x6, "wireless": 0x7, "guest": 0x8,
}


def new_ula_site_prefix() -> ipaddress.IPv6Network:
    """Random /48 ULA: fd00::/8 plus a 40-bit pseudo-random Global ID."""
    global_id = secrets.randbits(40)
    value = (0xFD << 120) | (global_id << 80)
    return ipaddress.IPv6Network((value, 48))


def eui64_interface_id(mac: str) -> str:
    octets = [int(x, 16) for x in mac.replace("-", ":").split(":")]
    octets[0] ^= 0x02                       # flip the universal/local bit
    eui = octets[:3] + [0xFF, 0xFE] + octets[3:]
    return ":".join(f"{eui[i]:02x}{eui[i + 1]:02x}" for i in range(0, 8, 2))


def link_local_from_mac(mac: str) -> ipaddress.IPv6Address:
    return ipaddress.IPv6Address("fe80::" + eui64_interface_id(mac))


def solicited_node(addr: ipaddress.IPv6Address) -> ipaddress.IPv6Address:
    return ipaddress.IPv6Address("ff02::1:ff00:0") + (int(addr) & 0xFFFFFF)


def multicast_mac(addr: ipaddress.IPv6Address) -> str:
    low32 = (int(addr) & 0xFFFFFFFF).to_bytes(4, "big")
    return "33:33:" + ":".join(f"{b:02x}" for b in low32)


def function_block(site: ipaddress.IPv6Network, function: str) -> ipaddress.IPv6Network:
    base = int(site.network_address) | (FUNCTIONS[function] << 76)
    return ipaddress.IPv6Network((base, 52))


def subnet_for(site: ipaddress.IPv6Network, function: str, index: int) -> ipaddress.IPv6Network:
    if not 0 <= index <= 0xFFF:
        raise ValueError("index must fit in 12 bits")
    subnet_id = (FUNCTIONS[function] << 12) | index
    base = int(site.network_address) | (subnet_id << 64)
    return ipaddress.IPv6Network((base, 64))


if __name__ == "__main__":
    addr = ipaddress.ip_address("2001:0db8:0000:0000:0000:ff00:0042:8329")
    print("Compressed    :", addr.compressed)
    print("Exploded      :", addr.exploded)

    ll = link_local_from_mac("00:11:22:33:44:55")
    sn = solicited_node(ll)
    print("Link-local    :", ll)
    print("Solicited-node:", sn)
    print("Multicast MAC :", multicast_mac(sn))

    site = ipaddress.IPv6Network("fd12:3456:789a::/48")
    print("Cell block    :", function_block(site, "cell"))
    print("Cell 5        :", subnet_for(site, "cell", 5))
    print("Supervisory 1 :", subnet_for(site, "supervisory", 1))
    print("Subnets in /48:", 2 ** (64 - site.prefixlen))

    host = ipaddress.ip_address("fd12:3456:789a:1001::10")
    print("Reverse DNS   :", host.reverse_pointer)
    print("Random ULA    :", new_ula_site_prefix(), "(differs on every run)")
```

**Output**



```
Compressed    : 2001:db8::ff00:42:8329
Exploded      : 2001:0db8:0000:0000:0000:ff00:0042:8329
Link-local    : fe80::211:22ff:fe33:4455
Solicited-node: ff02::1:ff33:4455
Multicast MAC : 33:33:ff:33:44:55
Cell block    : fd12:3456:789a:1000::/52
Cell 5        : fd12:3456:789a:1005::/64
Supervisory 1 : fd12:3456:789a:2001::/64
Subnets in /48: 65536
Reverse DNS   : 0.1.0.0.0.0.0.0.0.0.0.0.0.0.0.0.1.0.0.1.a.9.8.7.6.5.4.3.2.1.d.f.ip6.arpa
Random ULA    : fd5c:1e7b:92a4::/48 (differs on every run)
```

The final line is an example value. Each run produces a different prefix.

#### DNS

- IPv6 forward records use **AAAA**. A dual-stack name has both A and AAAA records.
- Reverse lookups use the `ip6.arpa` domain with the address written as 32 reversed nibbles, as printed by `reverse_pointer` above.
- Industrial devices often lack DNS clients entirely, so many OT systems use addresses or static host tables. The IPv6 rule of thumb is that any component that must be reachable by name needs an AAAA record and an `ip6.arpa` PTR entry.

### Routing, Multicast, and Layer 2 Interaction

#### Routing

| Protocol | IPv6 support | Notes |
| --- | --- | --- |
| Static routes | Yes | Next hop is typically a link-local or ULA address of the neighboring router. A link-local next hop must be accompanied by the outgoing interface. |
| OSPFv3 (RFC 5340) | Native IPv6 version of OSPF | Runs per link and uses link-local addresses for adjacencies |
| IS-IS, BGP (multiprotocol extensions), RIPng | Yes | Used in larger or carrier-facing networks |
| First-hop redundancy | VRRPv3 (RFC 5798) supports IPv6. HSRP for IPv6 is vendor-specific. | Provides a virtual gateway address and a virtual link-local address |



```
ipv6 router ospf 1
 router-id 10.50.0.2

interface Vlan16
 ipv6 ospf 1 area 0

! Summary of all cell networks toward the core
ipv6 route FD12:3456:789A:1000::/52 FD12:3456:789A:1::2
```

OSPFv3 uses 32-bit router IDs written in IPv4 dotted form, so a router ID must be configured manually on an IPv6-only router.

#### Multicast and MLD

IPv6 uses **Multicast Listener Discovery** (MLDv1 and MLDv2) in the role IGMP plays for IPv4. Layer 2 switches use **MLD snooping** to limit multicast flooding. IPv6 relies on multicast for core functions (NDP, router discovery), so MLD snooping behavior matters more than IGMP snooping does for IPv4.

- Without MLD snooping, multicast frames (mapped to `33:33:xx:xx:xx:xx`) are flooded to every port in the VLAN, as unknown multicast usually is.
- IPv6 multicast-based industrial protocols (for example OPC UA PubSub over UDP, or an IPv6 variant of multicast I/O) need an MLD querier on the segment if snooping is enabled.
- [Inference] A switch with incomplete or faulty MLD snooping can interfere with Neighbor Discovery for hosts that do not send MLD reports promptly. Validate ND behavior (address resolution, DAD) with snooping enabled before production.

#### Layer 2 Security: First-Hop Security Features

On shared Layer 2 segments, any host can send a Router Advertisement or a Neighbor Advertisement. The IPv6 first-hop security family addresses this, and it is the IPv6 counterpart to IPv4 DHCP snooping and Dynamic ARP Inspection (which filter DHCP and ARP messages from untrusted switch ports and validate them against a binding table).

| Feature | Purpose |
| --- | --- |
| **RA Guard (RFC 6105, RFC 7113)** | Drops Router Advertisements from ports not designated as router-facing |
| **DHCPv6 Guard** | Drops DHCPv6 server messages from untrusted ports |
| **IPv6 Snooping / ND Inspection** | Builds a binding table of IPv6 address, MAC, and port from observed ND and DHCPv6 traffic, and validates ND messages against it |
| **IPv6 Source Guard / Prefix Guard** | Filters traffic with source addresses not in the binding table, or outside the expected prefix |
| **ND rate limiting and cache limits** | Protects the switch and routers from ND floods |



```
ipv6 nd raguard policy HOST-PORT
 device-role host
ipv6 nd raguard policy ROUTER-PORT
 device-role router

interface range GigabitEthernet1/0/1 - 24
 ipv6 nd raguard attach-policy HOST-PORT

interface GigabitEthernet1/0/48
 description UPLINK-TO-ROUTER
 ipv6 nd raguard attach-policy ROUTER-PORT
```

Policy names, attachment points (interface or VLAN), and available features vary by platform. Many industrial switches support only a subset, and some lack IPv6 first-hop security entirely. [Unverified] for any specific model.

### Transition and Coexistence

| Mechanism | How it works | Industrial relevance |
| --- | --- | --- |
| **Dual stack (RFC 4213)** | Hosts and routers run IPv4 and IPv6 in parallel | The most common and most manageable approach. Doubles the addressing, routing, and security policy to maintain. |
| **Tunneling (6in4, GRE, 6rd)** | IPv6 packets carried inside IPv4 to cross IPv4-only segments | Temporary use. Tunnels bypass inspection unless endpoints are controlled. |
| **NAT64 and DNS64 (RFC 6146, 6147)** | IPv6-only clients reach IPv4 servers through a translator, using the `64:ff9b::/96` prefix | Allows an IPv6-only segment to reach legacy IPv4 services. Fails for applications that carry literal IPv4 addresses or that require end-to-end transparency. |
| **464XLAT** | Client-side translation plus NAT64 | Mostly mobile networks |
| **NPTv6 (RFC 6296)** | Stateless, one-to-one prefix translation | Can decouple an internal ULA from an external prefix, though it breaks some end-to-end assumptions and is uncommon |
| **Protocol gateways and proxies** | An application-layer gateway (for example an OPC UA server or MQTT broker) speaks IPv4 to devices and IPv6 northbound | A practical industrial pattern because it does not require device changes |
| **Happy Eyeballs (RFC 8305)** | Clients race IPv6 and IPv4 connections and use whichever succeeds first | Hides IPv6 breakage from users, so failures can go unnoticed until IPv4 is removed |

**Dual-stack behavior to plan for:**

- A dual-stack client chooses source and destination addresses by RFC 6724 rules. ULA destinations and IPv4 destinations may be preferred in non-obvious ways, so test the actual stack.
- If DNS returns both A and AAAA records but IPv6 connectivity is broken or filtered, connection setup can be delayed or fall back unpredictably.
- Security policy must be written for both protocols. An IPv4-only firewall rule set leaves IPv6 unprotected.

### Security Considerations

#### IPv6 Is Not Inherently Secure or Insecure

IPv6 changes the attack surface without removing the need for conventional controls:

| Topic | Guidance |
| --- | --- |
| **No NAT does not mean no firewall** | Address translation was never a security mechanism. Use a **stateful firewall with default-deny inbound** on every boundary, and apply the same zone policy as for IPv4. |
| **Rogue Router Advertisements** | An attacker or misconfigured device can become the default router for a segment, or can renumber hosts. Use RA Guard, and disable RA acceptance on statically configured hosts where the OS allows. |
| **Neighbor spoofing** | Forged NAs redirect traffic (the IPv6 equivalent of ARP poisoning). Use ND inspection and binding validation. |
| **DAD denial of service** | An attacker answers every DAD probe and prevents hosts from configuring addresses. Mitigated by ND inspection. |
| **Neighbor cache exhaustion** | Scanning a /64 fills router ND caches. Apply cache limits and ND rate limits. |
| **Extension header abuse** | Long or unusual extension header chains evade simple filters and burden slow-path processing. Filter or drop packets with unneeded extension headers at boundaries (see RFC 9288 and RFC 7045 for guidance). |
| **Fragmentation attacks** | Overlapping or tiny fragments can bypass inspection. Drop atomic fragments and enforce reassembly checks per current guidance. |
| **ICMPv6 filtering** | Allow required types (Destination Unreachable, Packet Too Big, Time Exceeded, Parameter Problem, ND and MLD where needed) per RFC 4890. Do not block ICMPv6 entirely. |
| **Unintended IPv6 on "IPv4-only" networks** | Hosts enable link-local IPv6 by default and may accept RAs. Either disable IPv6 where it is not managed, or manage it deliberately. |
| **Tunnels** | Automatic tunneling (6to4, Teredo, ISATAP) can bypass perimeter controls. Disable unused tunnel interfaces. |
| **Address predictability** | EUI-64 addresses reveal the vendor and are guessable. Use stable opaque identifiers or static addresses chosen deliberately. |
| **Visibility** | SLAAC and privacy addresses bypass DHCP lease logs. Collect ND and neighbor-table data, or require DHCPv6 for tracked devices. |
| **IPsec** | Defined for IPv6, but no longer mandatory (RFC 8504). Use TLS or application-layer security (for example OPC UA security modes) according to the protocol. |

References for operational practice include RFC 9099 (operational security considerations for IPv6 networks) and NIST SP 800-119 (guidelines for secure IPv6 deployment).

#### Host Firewall Example (nftables)



```
table inet plantfw {
  chain input {
    type filter hook input priority 0; policy drop;

    ct state established,related accept
    iifname "lo" accept

    # Required ICMPv6 for normal IPv6 operation
    meta l4proto ipv6-icmp icmpv6 type {
      destination-unreachable, packet-too-big, time-exceeded,
      parameter-problem, echo-request,
      nd-neighbor-solicit, nd-neighbor-advert
    } accept

    # Management only from the management prefix
    ip6 saddr fd12:3456:789a:1::/64 tcp dport 22 accept

    # OPC UA from the supervisory zone
    ip6 saddr fd12:3456:789a:2000::/52 tcp dport 4840 accept
  }
}
```

The example omits `nd-router-advert` for a statically addressed host. A host that uses SLAAC must accept Router Advertisements. The `inet` table family covers both IPv4 and IPv6, so rules should be reviewed for both protocols.

#### Zone Filtering on a Router (Cisco-Style)



```
ipv6 access-list SUPERVISORY-TO-CELL
 remark Required ICMPv6 for PMTUD and diagnostics
 permit icmp any any packet-too-big
 permit icmp any any time-exceeded
 permit icmp any any parameter-problem
 permit icmp any any unreachable
 permit icmp any any echo-request
 permit icmp any any echo-reply
 remark Application flows from the supervisory zone to the cell zone
 permit tcp FD12:3456:789A:2000::/52 FD12:3456:789A:1000::/52 eq 4840
 permit tcp FD12:3456:789A:2000::/52 FD12:3456:789A:1000::/52 eq 502
 deny ipv6 any any log

interface Vlan64
 ipv6 traffic-filter SUPERVISORY-TO-CELL in
```

Neighbor Discovery traffic is link-local and is not routed, so a routed-traffic ACL does not need to permit it. Many platforms add implicit permits for ND within IPv6 ACLs, and the exact behavior differs, so verify on the platform.

### Industrial Adoption

#### Drivers and Barriers

| Drivers | Barriers |
| --- | --- |
| Cloud, IIoT, and analytics platforms with IPv6 support or preference | Controllers, drives, I/O blocks, and HMIs that lack an IPv6 stack, or support it only partially |
| CGNAT on cellular and satellite links that prevents inbound IPv4 | Engineering software and device configuration tools that accept only IPv4 addresses |
| Avoiding overlapping private IPv4 ranges across machines, mergers, and partners | Layer 2 real-time protocols dominate control traffic, so the control layer sees little benefit |
| Regulatory and customer IPv6 requirements | Long equipment lifecycles with firmware that is rarely updated |
| Large-scale deployments (smart grid, smart building, large process sites) | IPv4-centric operations tooling, asset inventories, and ACL practices |
| IPv6-native wireless industrial standards (6LoWPAN, 6TiSCH) | Limited industrial switch support for first-hop security and MLD snooping [Unverified per model] |
| Future-proofing procurement | Skills gap and risk aversion: "if it works, do not touch it" |

#### Industrial Protocol and Technology Support

[Inference] The table summarizes how each technology relates to IP versions at the specification level. Product support differs and must be verified against the current specification, device data sheets, and release notes.

| Technology | Relationship to IPv6 | Notes |
| --- | --- | --- |
| **OPC UA** | The specification allows IPv6 literal addresses in endpoint URLs, and UDP-based PubSub can use IPv6 multicast | The most IPv6-ready industrial protocol at specification level. Certificates that bind to IP addresses must include the IPv6 address in their subject alternative name. |
| **MQTT, AMQP, HTTPS/REST, CoAP** | Transport-level protocols that are agnostic to IP version | Dependent on the client and broker stack |
| **Modbus/TCP, DNP3 over TCP, IEC 60870-5-104, IEC 61850 MMS** | TCP-based, so they can run over IPv6 if the device stack and application accept IPv6 addresses | Many embedded stacks are IPv4-only [Unverified per device] |
| **EtherNet/IP (CIP)** | ODVA has defined IPv6 provisions in the CIP specification family, but availability in shipping products is limited [Verify against the current ODVA specification and product release notes] | Implicit I/O often uses IPv4 multicast, so IPv6 multicast equivalents and MLD snooping would be needed |
| **PROFINET** | Cyclic RT and DCP run at Layer 2 and are independent of IP. Acyclic communication uses IP. [Verify IPv6 status in the current PROFIBUS and PROFINET International specification.] | Controller-to-device cyclic exchange continues to work regardless of the IP version in use |
| **IEC 61850 GOOSE and Sampled Values** | Layer 2 multicast, not IP | Unaffected by IPv6 |
| **R-GOOSE and R-SV (IEC 61850-90-5)** | UDP/IP multicast designed for routed networks [Verify IPv6 treatment in the standard] | Relevant to wide-area substation links |
| **EtherCAT, POWERLINK, SERCOS III** | Layer 2 real-time networks | IP appears only in gateway or mailbox functions |
| **IEEE 1588 PTP** | The UDP/IPv6 transport mapping is defined in the standard. IEEE 802.1AS (gPTP) operates at Layer 2. | Verify the profile and device support |
| **BACnet/IPv6** | Defined in ASHRAE 135 (Annex U) with IPv6 multicast groups | Mostly building automation |
| **6LoWPAN, 6TiSCH, RPL** | IPv6-native for constrained wireless and low-power mesh | 6TiSCH targets deterministic industrial wireless |
| **ISA100.11a** | Commonly described as IPv6-based, using 6LoWPAN concepts [Verify] | Process-industry wireless |
| **Ethernet-APL (10BASE-T1L)** | A physical-layer technology that carries standard Ethernet, so it is independent of the IP version | The higher-layer protocols determine IPv6 support |

#### Maturity by Network Level

[Inference] The following is a qualitative view and varies widely between industries and sites.

| Level | Typical IPv6 readiness |
| --- | --- |
| Enterprise IT, cloud, and DMZ | High. Dual stack is common. |
| Level 3 operations (historians, MES, application servers) | Moderate. Server operating systems support IPv6, and application support varies. |
| Level 2 supervisory (SCADA, HMI) | Low to moderate. Operating systems support it, and SCADA applications and drivers vary. |
| Level 0/1 control (PLCs, drives, I/O) | Low. Most field devices remain IPv4 for IP-based functions. |
| Wireless sensor networks and constrained IIoT | Moderate to high where 6LoWPAN-based technologies are used |

#### Adoption Architecture Pattern

The most practical pattern keeps the control layer on IPv4 (or Layer 2) and introduces IPv6 progressively from the top down, using gateways to isolate legacy devices.

```mermaid
flowchart TB
    CLOUD["Cloud and IIoT platform (IPv6 and IPv4)"]
    IT["Enterprise IT (dual stack)"]
    DMZ["Industrial DMZ (dual stack, brokers, proxies, firewalls)"]
    OPS["Level 3 operations (dual stack)"]
    SUP["Level 2 supervisory (dual stack, OPC UA servers)"]
    GW["Edge gateway (OPC UA, MQTT, optional NAT64)"]
    CELL["Level 0/1 cell networks (IPv4 devices, Layer 2 real-time)"]
    WSN["Wireless sensor networks (6LoWPAN, 6TiSCH, IPv6-native)"]
    CLOUD --> IT
    IT -- "Firewall" --> DMZ
    DMZ -- "Firewall" --> OPS
    OPS --> SUP
    SUP --> GW
    GW --> CELL
    WSN --> GW
```

Design guidance:

- Place IPv6 capability at **gateways, brokers, and aggregation points** first. A gateway that speaks IPv4 to field devices and IPv6 to the cloud isolates the legacy layer.
- Keep real-time cyclic traffic on its existing Layer 2 or IPv4 paths until devices and tools support IPv6.
- Use **ULA** inside the plant and **GUA** only at the DMZ or edge for externally reachable services.
- Use **NAT64** only to let IPv6-only clients reach legacy IPv4 services, and test the specific protocols across it.

#### Phased Roadmap

```mermaid
flowchart LR
    P1["1 Assess: inventory devices, tools, protocols, and IPv6 capability"] --> P2["2 Plan: choose ULA and GUA, build prefix hierarchy, define policy"]
    P2 --> P3["3 Secure: enable first-hop security, firewall policy, monitoring for IPv6"]
    P3 --> P4["4 Enable infrastructure: routers, Layer 3 switches, DNS, NTP, DHCPv6"]
    P4 --> P5["5 Pilot: dual stack on one non-critical zone and test applications"]
    P5 --> P6["6 Expand: supervisory, operations, then selected cell networks"]
    P6 --> P7["7 Operate: IPAM, logging, patching, periodic review"]
```

| Phase | Key activities |
| --- | --- |
| **Assess** | Inventory every IP-capable device with firmware version and protocol list. Record IPv6 capability (link-local, static configuration, SLAAC, DHCPv6, DNS, extension header handling, MLD). Identify tools that accept only IPv4. |
| **Plan** | Allocate a ULA /48 (random Global ID) and, if needed, a GUA block. Define the Subnet ID layout, host conventions, and zone mapping. |
| **Secure** | Write IPv6 firewall policy that mirrors IPv4 zones. Enable RA Guard, DHCPv6 Guard, and ND inspection where supported. Turn off unused tunnels and IPv6 on unmanaged segments. Extend logging, IDS, and asset discovery to IPv6. |
| **Enable infrastructure** | Turn on IPv6 routing, assign fixed link-local gateway addresses, configure routing (static or OSPFv3), DNS (AAAA and `ip6.arpa`), NTP, syslog, and management reachability over IPv6. |
| **Pilot** | Dual-stack one low-risk zone. Test engineering tools, historian collection, OPC UA connections, remote access, redundancy failover, and rollback. |
| **Expand** | Roll out zone by zone with change control, and keep IPv4 until every dependency is verified. |
| **Operate** | Maintain IPAM records for both protocols, reconcile against ND tables and discovery, and track firmware updates that add or fix IPv6 behavior. |

#### Device IPv6 Capability Checklist

| Question | Why it matters |
| --- | --- |
| Does the device form a link-local address, and can it be disabled? | Unexpected reachability and attack surface |
| Can the address, prefix length, and gateway be set statically? | Control-layer devices need stable addresses |
| Does it accept Router Advertisements, and can that be disabled? | Rogue RA exposure |
| Does it support DHCPv6 or SLAAC, and which interface identifier method does it use? | Address predictability and inventory |
| Does it perform DAD, and how long does it delay? | Boot-time communication delay |
| Does it respond correctly to NS, handle NUD, and send unsolicited NA on failover? | Redundancy behavior |
| Does it handle Packet Too Big and honor the 1280-byte minimum MTU? | Silent failures on large transfers |
| Does it support AAAA DNS resolution, and IPv6 literals in configuration screens and tools? | Operational use |
| Does it support MLD for multicast groups? | Multicast I/O and PubSub |
| Do its security and certificate features (TLS, OPC UA certificates) work with IPv6 addresses? | Authentication |
| Do its logs, SNMP, and syslog export IPv6 addresses correctly? | Monitoring |
| What is the fail-safe behavior if IPv6 is enabled but unconfigured? | Safety and availability |

### Verification and Monitoring

```bash
# Linux
ip -6 addr
ip -6 route
ip -6 neigh
ping -6 -c 3 fd12:3456:789a:1001::1
ping -6 -c 3 fe80::211:22ff:fe33:4455%eth0
traceroute -6 fd12:3456:789a:2001::a1
rdisc6 eth0                                  # send RS and display RAs
ndisc6 fd12:3456:789a:1001::1 eth0           # send NS for an address
sudo tcpdump -i eth0 -n icmp6
sysctl net.ipv6.conf.eth0.accept_ra
```



```
! Cisco-style
show ipv6 interface brief
show ipv6 route
show ipv6 neighbors
show ipv6 routers
show ipv6 dhcp binding
show ipv6 nd raguard policy
show ipv6 snooping counters
```

**Output**



```
Switch# show ipv6 interface brief
Vlan16                 [up/up]
    FE80::1
    FD12:3456:789A:1001::1
Vlan64                 [up/up]
    FE80::1
    FD12:3456:789A:2001::1

Switch# show ipv6 neighbors
IPv6 Address                              Age Link-layer Addr State Interface
FD12:3456:789A:1001::25                     3 0011.2233.4455  REACH Vl16
FE80::211:22FF:FE33:4455                    3 0011.2233.4455  REACH Vl16
```

Output formats vary by platform and release.

Ongoing monitoring practices:

- Poll **neighbor tables** (for example with SNMP, through the IP-MIB neighbor table) and compare against the IPAM to detect unknown or duplicate addresses.
- Alert on unexpected Router Advertisements, new default routers, and DHCPv6 servers.
- Log IPv6 addresses in firewall, IDS, and syslog records, and normalize them to one canonical text form before searching or correlating.
- Monitor the ND cache size and ND-related CPU on routers and Layer 3 switches.
- Scan only networks and devices you are authorized to test, and use low-rate discovery on fragile industrial equipment. Multicast ping to `ff02::1` is a common way to find on-link IPv6 devices in a lab.

### Troubleshooting

| Symptom | Likely cause | Action |
| --- | --- | --- |
| Device has only a `fe80::` address | No Router Advertisement received, RAs suppressed, or A flag unset | Check RA configuration, RA Guard policy, and multicast delivery on the VLAN |
| Cannot reach a link-local address from a Linux or Windows host | Missing zone identifier | Add `%interface` to the target address |
| Hosts show an unexpected default router | Rogue or misconfigured Router Advertisement | Capture ICMPv6 type 134, locate the source MAC and port, and enable RA Guard |
| Duplicate address detected | Two devices with the same static address, or a spoofing attack | Check DAD logs, neighbor tables, and switch ports |
| Address resolution fails intermittently | MLD snooping blocking solicited-node multicast, ND rate limits, or neighbor cache exhaustion | Verify MLD querier and snooping, ND limits, and cache size |
| Large transfers stall but pings work | ICMPv6 Packet Too Big blocked, so Path MTU Discovery fails | Permit Packet Too Big, and temporarily lower the MTU or TCP MSS to confirm |
| Works over IPv4 but not IPv6 | Missing IPv6 firewall rule, missing route, wrong prefix length, or application bound to IPv4 only | Test with `ping -6`, review firewall rules for IPv6, and check the application's listening sockets |
| Name resolves but connection is slow | AAAA record returned for an unreachable IPv6 address, so clients wait before fallback | Remove or fix the AAAA record, or restore IPv6 reachability |
| Failover takes tens of seconds | Default NUD timers, or no unsolicited NA from the new active gateway | Tune ND timers within vendor limits, or use VRRPv3 or a vendor redundancy mechanism, and measure |
| Device unreachable after a router was replaced | Static default gateway points to the old router's EUI-64 link-local address | Use a fixed, configured link-local address (for example `fe80::1`) on routers |
| ACL appears to permit traffic but flows fail | ICMPv6 types blocked, or extension headers filtered | Review required ICMPv6 types and extension header policy |
| Engineering tool will not accept the address | Tool supports IPv4 dotted-decimal input only | Use a gateway or dual-stack path, or keep the device on IPv4 |
| Monitoring does not show devices that exist | Tools collect only IPv4 ARP data | Add neighbor-table collection and IPv6 discovery |
| Unexpected IPv6 traffic on an "IPv4-only" network | Host operating systems with IPv6 enabled by default | Capture `icmp6`, then either manage IPv6 deliberately or disable it where appropriate |

### Limitations

- IPv6 does not improve real-time performance. Cyclic industrial control traffic is mostly Layer 2 and unaffected, and IP-based traffic carries a larger header (about 20 bytes more than IPv4).
- IPv6 adoption in industrial devices varies widely by vendor, product line, and firmware. [Unverified] for any specific product not checked against its documentation.
- Engineering software, historians, and monitoring tools may handle IPv6 inconsistently, and this is often the real barrier more than the devices.
- Dual stack doubles the policy and documentation workload, and security gaps arise easily when only one protocol is covered.
- Switch features for IPv6 first-hop security and MLD snooping are not universal on industrial switches.
- Timing claims, such as DAD delay and NUD failover behavior, depend on the operating system, firmware, and configuration. Measure on the actual equipment.
- Standard and specification status (ODVA, PROFIBUS and PROFINET International, IEC) changes over time, and statements marked [Verify] should be confirmed against current documents.
- Behavior may vary by vendor, platform, and software version.

### Lab Validation Plan

Test in an isolated lab with authorized equipment only.

1. Enable IPv6 on a Layer 3 switch or router lab with two VLANs using ULA /64 prefixes, and verify inter-VLAN routing with `ping -6` and `traceroute -6`.
2. Configure a fixed `fe80::1` link-local address on the router and verify that hosts install it as the default gateway through Router Advertisements.
3. Compare static addressing, SLAAC, SLAAC with stateless DHCPv6, and stateful DHCPv6 with a reservation. Record the time from link-up to a usable address for each, including DAD delay.
4. Introduce a duplicate address and observe DAD behavior, logs, and the effect on connectivity.
5. Introduce a rogue Router Advertisement (using a lab tool), observe the host routing table change, and then enable RA Guard and confirm the rogue RA is dropped.
6. Block ICMPv6 Packet Too Big with a firewall rule, send a large transfer across a reduced-MTU link, and observe the stall. Restore the rule and confirm recovery.
7. Enable MLD snooping with and without a querier, and observe the effect on Neighbor Discovery and on an IPv6 multicast stream.
8. Test a dual-stack host with an incorrect AAAA record and observe the delay before IPv4 fallback.
9. Run a redundant gateway pair (VRRPv3 or vendor equivalent), fail the active router, and measure the time until hosts regain connectivity, with default and tuned timers.
10. Place an IPv4-only device behind an edge gateway or proxy that offers an IPv6 northbound interface (for example an OPC UA server), and confirm that an IPv6-only client can reach the data.
11. Test an IPv6-only client reaching an IPv4-only service through NAT64 and DNS64, and record which protocols succeed.
12. Compare the frame sizes and latency of a small cyclic UDP payload over IPv4 and IPv6 on a 100 Mbps link, and compare against the calculated 1.6 µs per-hop difference.
13. Reconcile a neighbor-table export against an IPAM list and identify unknown addresses.

**Key Points**

- IPv6 uses 128-bit addresses, a fixed 40-byte header, no broadcast, no header checksum, and no router fragmentation. The minimum link MTU is 1280 bytes.
- Every IPv6 interface has a **link-local** address, and Neighbor Discovery (ICMPv6) replaces ARP and handles router discovery, DAD, and reachability checks. ICMPv6 must not be blocked wholesale, and Packet Too Big in particular must pass.
- Standard LAN subnets are **/64**. Subnetting means selecting the 16-bit Subnet ID inside a /48, and nibble-aligned boundaries make summarization and firewall rules simple.
- Use **ULA** (`fd00::/8`, random 40-bit Global ID) for internal plant networks and **GUA** where external reachability is required. Always generate the ULA Global ID randomly.
- **DHCPv6 does not provide a default gateway.** The router comes from Router Advertisements or static configuration, and DHCPv6 reservations use DUIDs.
- Configure a fixed link-local address on routers so that a replacement does not change the address hosts use as a gateway.
- NAT is not a security mechanism. Use stateful default-deny firewalls, and apply first-hop security (RA Guard, DHCPv6 Guard, ND inspection) on access switches where available.
- Real-time Layer 2 protocols (PROFINET RT, EtherCAT, GOOSE, Sampled Values) are independent of the IP version. IP-based protocols gain about 20 bytes of header overhead per packet with IPv6.
- Industrial IPv6 adoption proceeds from the top down. Enable IPv6 at the DMZ, operations, and supervisory layers first, and isolate legacy IPv4 devices behind gateways, proxies, or OPC UA servers.
- Verify device capabilities, tool support, and specification status individually, and treat undocumented IPv6 behavior on field devices as a risk to be tested.
- Dual stack requires dual policy: firewall rules, IPAM records, monitoring, and logging must cover both protocols.

**Conclusion**

IPv6 gives industrial networks effectively unlimited private and public address space, automatic link-local connectivity, stateless configuration, and a clean path to IIoT, cloud, and carrier connectivity. It does not change the Layer 2 real-time behavior of control protocols, and it brings its own operational demands: Neighbor Discovery security, ICMPv6 handling, dual-stack policy, and new monitoring practices. Most plants should approach IPv6 as a gradual, gateway-led coexistence project, with a hierarchical ULA plan, a deliberate security posture, per-device capability verification, and a phased rollout from the enterprise edge toward the cell level. Those that prepare the addressing plan, security controls, and operational tooling now will adopt IPv6-capable field devices more smoothly as they become available.

**Related Topics**

- IPv4 Addressing, Subnetting, and CIDR
- Private Addressing and Plant IP Plans
- IPv6 Neighbor Discovery Security (RA Guard, ND Inspection, SEND)
- DHCPv6 and Prefix Delegation for Industrial Gateways
- OSPFv3 and Routing Design for Plant Networks
- MLD Snooping and Multicast Design for Industrial Protocols
- OPC UA over IPv6 and Certificate Handling
- NAT64, DNS64, and Protocol Gateways for Legacy Devices
- 6LoWPAN, 6TiSCH, and RPL for Industrial Wireless
- IEC 62443 Zones and Conduits for Dual-Stack Networks
- IPv6 Firewall Policy and ICMPv6 Filtering (RFC 4890)
- IP Address Management and Asset Discovery for IPv6 in OT