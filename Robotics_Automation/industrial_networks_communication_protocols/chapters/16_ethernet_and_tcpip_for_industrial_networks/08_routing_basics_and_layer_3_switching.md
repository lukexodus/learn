## Routing Basics and Layer 3 Switching


### Overview and Motivation

**Routing** is the process of forwarding IP packets between different IP subnets (Layer 3 networks) based on the destination IP address. **Switching** forwards Ethernet frames within one broadcast domain (Layer 2) based on the destination MAC address. A **Layer 3 switch** combines both: it bridges frames within VLANs and routes packets between them, using hardware forwarding (ASICs and TCAM) to route at or near wire speed.

Industrial networks use routing for the following reasons:

- **Broadcast domain containment**: ARP, DHCP, and discovery traffic stay inside a cell or area instead of flooding the entire plant.
- **Fault and traffic isolation**: A broadcast storm, loop, or misbehaving device is confined to one VLAN/subnet.
- **Security zoning**: Routing points are natural enforcement points for access control lists (ACLs) and firewalls, and they map to the "conduits" between "zones" in the IEC 62443 model.
- **Scalability**: Flat Layer 2 networks with hundreds of devices become hard to operate. Hierarchical routed designs scale and simplify troubleshooting.
- **IT/OT integration**: Supervisory, MES, historian, and enterprise systems reside on different subnets from the controllers and must be reached through routed paths.
- **Machine-builder integration**: Identical machine-internal subnets (for example many machines using `192.168.0.0/24`) require address translation or re-addressing at the machine boundary.

**Key Points**

- Routing and Layer 3 switching are IP-layer functions. Real-time Layer 2 industrial protocols (for example PROFINET RT/IRT cyclic frames with EtherType `0x8892`, EtherCAT with `0x88A4`, POWERLINK with `0x88AB`, Sercos III, HSR/PRP supervision frames, LLDP) are **not routable** and must stay inside one Layer 2 domain.
- The usual industrial design keeps each **cell** (one machine or line) as one Layer 2 domain/subnet, and routes only IP-based traffic (OPC UA, Modbus/TCP, MQTT, HTTPS, SNMP, engineering access) between cells and upper levels.
- Always verify vendor-specific behavior (feature licensing, forwarding capacity, protocol support) against the product documentation.

### Layer 2 Versus Layer 3 Recap

| Aspect | Layer 2 switching | Layer 3 routing |
| --- | --- | --- |
| Forwarding key | Destination MAC address | Destination IP address |
| Table | MAC address table (CAM) | Routing table (RIB) and forwarding table (FIB) |
| Scope | One broadcast domain (VLAN) | Between subnets |
| Header changes | None (frame forwarded as is; VLAN tag may be added or removed) | Source and destination MAC rewritten at every hop; TTL decremented; IP header checksum updated |
| Loop protection | Spanning tree, ring protocols (RSTP, MRP, HSR/PRP) | TTL expiry plus routing protocol loop avoidance |
| Broadcast handling | Flooded within VLAN | Not forwarded across routers (by default) |
| Address learning | Learned from source MACs | Configured or learned via routing protocols |

A **VLAN** (IEEE 802.1Q) is a logically separate Layer 2 broadcast domain on shared switch hardware, identified by a 12-bit VLAN ID in the 802.1Q tag. Each VLAN is normally mapped one-to-one to an IP subnet, and moving traffic between VLANs requires a Layer 3 device.

### IP Addressing and Subnetting Essentials

An IPv4 address is 32 bits, written in dotted decimal, and split by the prefix length (CIDR, RFC 4632) into a network portion and a host portion. For prefix length $n$:

$$\text{addresses per subnet} = 2^{32-n}, \qquad \text{usable hosts} = 2^{32-n} - 2$$

The two subtracted addresses are the network address (all host bits 0) and the directed broadcast address (all host bits 1). Point-to-point links may use `/31` (2 addresses, no broadcast, RFC 3021) on platforms that support it.

| Prefix | Mask | Usable hosts | Typical industrial use |
| --- | --- | --- | --- |
| `/24` | 255.255.255.0 | 254 | One cell or one VLAN |
| `/26` | 255.255.255.192 | 62 | Small cell or device group |
| `/28` | 255.255.255.240 | 14 | Small management or DMZ segment |
| `/30` | 255.255.255.252 | 2 | Router-to-router link |
| `/31` | 255.255.255.254 | 2 (point-to-point only) | Router-to-router link, saves addresses |
| `/32` | 255.255.255.255 | 1 | Loopback or host route |

Private address ranges (RFC 1918): `10.0.0.0/8`, `172.16.0.0/12`, `192.168.0.0/16`.

**Example**: variable-length subnet masking (VLSM) of `10.10.4.0/24` into four `/26` subnets

| Subnet | Range | Usable hosts |
| --- | --- | --- |
| `10.10.4.0/26` | `.0` to `.63` | `.1` to `.62` |
| `10.10.4.64/26` | `.64` to `.127` | `.65` to `.126` |
| `10.10.4.128/26` | `.128` to `.191` | `.129` to `.190` |
| `10.10.4.192/26` | `.192` to `.255` | `.193` to `.254` |

**Route summarization** (aggregation) replaces several contiguous prefixes with one shorter prefix. Sixteen consecutive `/24` networks from `10.10.16.0` through `10.10.31.0` collapse to `10.10.16.0/20`, because $16 = 2^4$ and $24 - 4 = 20$, and the starting value 16 is aligned on a multiple of 16. Summarization keeps routing tables small and confines topology changes inside an area.

Common mistakes with industrial devices:

- **Wrong subnet mask**: a device believes a remote host is on-link and ARPs for it directly instead of using the gateway, producing one-way or intermittent reachability.
- **Missing default gateway**: the device works locally but cannot be reached from other subnets (the reply has no route).
- **Duplicate addresses across cells**: cloned machine images or identical default addresses conflict when cells are joined into one routed network.

### How a Router Forwards a Packet

Every router (or Layer 3 switch) performs the same conceptual steps for each transit packet.

1. Receive the frame. Accept it at Layer 2 if the destination MAC is the router's interface MAC (or a virtual MAC, or a broadcast/multicast it must process).
2. Strip the Layer 2 header, validate the IP header (version, length, checksum), and apply any ingress ACL.
3. If TTL is 1 or 0, discard the packet and return ICMP Time Exceeded to the source.
4. Decrement TTL by 1 and recompute the IPv4 header checksum.
5. Perform a **longest prefix match** lookup of the destination address in the forwarding table. If nothing matches (and there is no default route), discard and return ICMP Destination Unreachable.
6. Determine the next hop and egress interface, apply any egress ACL, and resolve the next hop's MAC address using ARP (the Address Resolution Protocol, which maps an IPv4 address to a MAC address on a link).
7. Write a new Layer 2 header (source MAC = egress interface, destination MAC = next hop) and transmit.

```mermaid
flowchart TD
    A["Frame arrives on ingress port"] --> B{"Destination MAC is router or SVI MAC?"}
    B -- No --> C["Layer 2 switching within the VLAN"]
    B -- Yes --> D["Strip L2 header, validate IP header, apply ingress ACL"]
    D --> E{"TTL greater than 1?"}
    E -- No --> F["Drop and send ICMP Time Exceeded"]
    E -- Yes --> G["Decrement TTL, update header checksum"]
    G --> H["Longest prefix match in forwarding table"]
    H --> I{"Route found?"}
    I -- No --> J["Drop and send ICMP Destination Unreachable"]
    I -- Yes --> K["Apply egress ACL, resolve next hop MAC with ARP"]
    K --> L["Rewrite L2 header and transmit on egress interface"]
```

What changes and what does not across a routed hop (without NAT):

| Field | Changes at each router? |
| --- | --- |
| Source IP, destination IP | No |
| TTL | Yes, decremented by 1 |
| IPv4 header checksum | Yes, recomputed |
| Source MAC | Yes, becomes egress interface MAC |
| Destination MAC | Yes, becomes next hop MAC |
| VLAN tag | Possibly, depending on ingress/egress VLAN |
| TCP/UDP payload and ports | No |

#### Longest Prefix Match

When several routes match a destination, the route with the **longest prefix length** (most specific) wins, regardless of how it was learned. Administrative distance (route source preference) only decides among routes with the same prefix.

**Example**: routing table of a plant distribution switch

| Prefix | Next hop / interface | Source |
| --- | --- | --- |
| `10.10.1.0/24` | connected, Vlan10 | Connected |
| `10.10.2.0/24` | connected, Vlan20 | Connected |
| `10.10.16.0/20` | `10.10.2.254` | OSPF |
| `10.10.20.0/24` | `10.10.2.253` | Static |
| `0.0.0.0/0` | `10.10.2.1` | Static default |

- Destination `10.10.20.5` matches `10.10.16.0/20` (range 10.10.16.0 to 10.10.31.255), `10.10.20.0/24`, and the default route. The `/24` is the longest match, so the next hop is `10.10.2.253`.
- Destination `10.10.18.7` matches the `/20` and the default. The `/20` wins, so the next hop is `10.10.2.254`.
- Destination `8.8.8.8` matches only the default route, so it goes to `10.10.2.1`.

```python
import ipaddress

routes = [
    ("10.10.1.0/24",  "connected",   "Vlan10"),
    ("10.10.2.0/24",  "connected",   "Vlan20"),
    ("10.10.16.0/20", "10.10.2.254", "OSPF"),
    ("10.10.20.0/24", "10.10.2.253", "static"),
    ("0.0.0.0/0",     "10.10.2.1",   "static default"),
]
table = [(ipaddress.ip_network(p), nh, src) for p, nh, src in routes]

def lookup(dst):
    addr = ipaddress.ip_address(dst)
    matches = [r for r in table if addr in r[0]]
    return max(matches, key=lambda r: r[0].prefixlen) if matches else None

for d in ["10.10.1.20", "10.10.20.5", "10.10.18.7", "8.8.8.8"]:
    net, nh, src = lookup(d)
    print(f"{d:<12} -> {str(net):<15} via {nh:<12} ({src})")

# Summarization of sixteen contiguous /24 networks
nets = [ipaddress.ip_network(f"10.10.{i}.0/24") for i in range(16, 32)]
print(list(ipaddress.collapse_addresses(nets)))
```

**Output**

```text
10.10.1.20   -> 10.10.1.0/24    via connected    (Vlan10)
10.10.20.5   -> 10.10.20.0/24   via 10.10.2.253  (static)
10.10.18.7   -> 10.10.16.0/20   via 10.10.2.254  (OSPF)
8.8.8.8      -> 0.0.0.0/0       via 10.10.2.1    (static default)
[IPv4Network('10.10.16.0/20')]
```

#### Address Resolution Across a Routed Hop

```mermaid
sequenceDiagram
    participant H as SCADA host 10.10.3.10
    participant R as Layer 3 switch
    participant P as PLC 10.10.1.20
    H->>R: ARP request for gateway 10.10.3.1
    R->>H: ARP reply with SVI MAC address
    H->>R: IP packet to 10.10.1.20, destination MAC is SVI MAC
    R->>P: ARP request for 10.10.1.20 on Vlan10
    P->>R: ARP reply with PLC MAC address
    R->>P: IP packet with TTL decremented, destination MAC is PLC MAC
    P->>R: Reply packet, destination MAC is Vlan10 SVI MAC
    R->>H: Forwarded reply
```

Notes on ARP behavior:

- **Proxy ARP**, where a router answers ARP requests on behalf of remote hosts, hides misconfigured masks and gateways and increases ARP traffic. It is generally disabled in well-managed industrial designs.
- **Gratuitous ARP** announces or updates an address mapping and is used during gateway failover (for example by virtual router redundancy protocols).
- ARP tables age out (commonly minutes); a stale entry after a device replacement or redundancy switchover can briefly blackhole traffic [Inference: timers and behavior vary by platform].

### The Routing Table Building Blocks

A route contains a **destination prefix**, a **next hop** (IP address and/or egress interface), a **metric** (cost within a protocol), and a **source** with an **administrative distance (AD)**, a per-source trust value where lower is more trusted.

Typical default AD values (values are vendor specific; the following are common defaults on many enterprise platforms):

| Route source | Typical AD |
| --- | --- |
| Connected interface | 0 |
| Static route | 1 |
| eBGP | 20 |
| EIGRP (internal) | 90 |
| OSPF | 110 |
| IS-IS | 115 |
| RIP | 120 |
| iBGP | 200 |

Route origins:

- **Connected**: automatically installed for each interface with an IP address and up link state.
- **Static**: configured manually; deterministic, no protocol overhead, no automatic failover unless combined with tracking.
- **Dynamic**: learned from routing protocols.
- **Default route** (`0.0.0.0/0`): matches anything not matched more specifically; the "gateway of last resort".

The **RIB** (routing information base) holds all candidate routes and selects the best per prefix, while the **FIB** (forwarding information base) is the optimized, pre-resolved copy used by the data plane. On Layer 3 switches, the FIB is programmed into hardware (TCAM).

### Static Routing

Static routes suit small, stable industrial topologies such as a single cell connected to one distribution switch.

Advantages: predictable, low CPU and memory use, no routing protocol traffic on the control network, simple to reason about, and no protocol attack surface.

Disadvantages: manual updates, error-prone at scale, and no automatic reaction to link or next-hop failure (the route stays installed as long as the egress interface is up).

Variants:

- **Default static route** toward an upstream firewall or core: `0.0.0.0/0 via <upstream>`.
- **Floating static route**: a backup route configured with a higher administrative distance (for example 200) that only installs when the primary route disappears.
- **Static route with tracking** (for example IP SLA or BFD-based, vendor specific): removes the route when the next hop stops responding, even if the link stays up.
- **Summary static route** toward a downstream router covering many subnets.

### Dynamic Routing Protocols

Routing protocols let routers discover topology and adapt to failures.

| Family | Idea | Protocols | Notes |
| --- | --- | --- | --- |
| Distance vector | Each router tells neighbors its routing table (distance and direction) | RIP v2 (RFC 2453), EIGRP (vendor origin) | Simple, slower convergence, hop-count limit of 15 in RIP |
| Link state | Each router floods link state and computes shortest paths (Dijkstra) | OSPF (RFC 2328), IS-IS | Fast convergence, scales with areas |
| Path vector | Path attributes and policy | BGP (RFC 4271) | Inter-organization and WAN edge; rare inside a single plant |

#### OSPF Essentials

Open Shortest Path First version 2 (OSPFv2, RFC 2328) is the most widely used interior routing protocol in industrial and enterprise backbones.

- **Neighbors** form using Hello packets (multicast `224.0.0.5`). Default Hello/Dead intervals are 10 s and 40 s on broadcast and point-to-point links (30 s / 120 s on non-broadcast types).
- **Link-State Advertisements (LSAs)** are flooded to all routers in an area; each router builds an identical link-state database and runs SPF.
- **Areas** limit flooding and enable summarization. Area 0 is the backbone, and all other areas connect to it.
- **Designated Router (DR) and Backup DR** reduce adjacency count on multi-access segments. On point-to-point links (typical between industrial switches), configure the network type as point-to-point to skip the election.
- **Cost** is the interface metric:

$$\text{cost} = \frac{\text{reference bandwidth}}{\text{interface bandwidth}}$$

With a common default reference bandwidth of 100 Mbit/s, both 100 Mbit/s and 1 Gbit/s links yield cost 1 (costs cannot go below 1), so the protocol cannot distinguish them. Setting the reference bandwidth to 10 Gbit/s gives cost 100 for Fast Ethernet, 10 for Gigabit Ethernet, and 1 for 10 Gigabit Ethernet. The value must be identical on every router in the domain.

- **Passive interfaces** advertise a connected subnet without sending Hellos, which prevents adjacency formation toward end devices.
- **Authentication** (MD5 in the original design, HMAC-SHA via RFC 5709 on supporting platforms) should be enabled to prevent rogue routers from injecting routes.

Version note: OSPFv3 (RFC 5340) provides the same mechanisms for IPv6.

#### Convergence and Determinism

Industrial applications care about how quickly traffic recovers after a failure.

| Mechanism | Layer | Typical recovery behavior |
| --- | --- | --- |
| MRP (IEC 62439-2) | 2 | Defined maximum recovery profiles of 500 ms, 200 ms, 30 ms, or 10 ms, depending on configuration and hardware |
| RSTP | 2 | Sub-second to several seconds depending on topology and implementation [Inference] |
| HSR / PRP (IEC 62439-3) | 2 | Zero recovery time (duplicate frames on independent paths) |
| OSPF with default timers | 3 | Dead interval of 40 s can delay detection when the link stays up but the neighbor fails |
| OSPF with tuned timers or BFD | 3 | Detection in the range of tens to hundreds of milliseconds, plus SPF and FIB update time [Unverified: platform dependent] |
| VRRP with default timers | 3 | Roughly 3 s master-down detection with 1 s advertisement interval, adjustable with faster timers |

**BFD** (Bidirectional Forwarding Detection, RFC 5880) provides fast, protocol-independent failure detection between adjacent routers by exchanging lightweight control packets at configurable intervals (for example 50 ms with a multiplier of 3, giving about 150 ms detection where hardware supports it).

**Key Points**

- Layer 2 ring protocols protect against cable and switch failure inside a cell. Layer 3 mechanisms protect routed paths between cells and levels. A resilient design typically uses both, tuned so that the Layer 2 domain re-converges before the Layer 3 timers expire and cause an unnecessary routing change.
- Where a cyclic control process cannot tolerate a routing disturbance, keep that process inside one Layer 2 domain and route only supervisory and diagnostic traffic.
- **Equal-Cost Multipath (ECMP)** installs several next hops for the same prefix and distributes flows across them, improving both capacity and failover behavior.

### Inter-VLAN Routing Methods

Three designs connect VLANs to a router function.

| Method | Description | Industrial fit |
| --- | --- | --- |
| **Router-on-a-stick** | One physical trunk to an external router with 802.1Q subinterfaces, one per VLAN | Small sites; the trunk becomes a bottleneck and single point of failure |
| **Switch Virtual Interface (SVI)** | A Layer 3 interface on a Layer 3 switch representing a VLAN, providing the gateway address | Most common; hardware-forwarded, no external hop |
| **Routed port** | A physical switch port converted to a Layer 3 interface with an IP address | Uplinks and router-to-router links; avoids spanning tree on that link |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 370" width="700" height="370" font-family="monospace" font-size="12">
<rect width="700" height="370" fill="#ffffff" />
<text x="350" y="22" text-anchor="middle" font-weight="bold" fill="#111111">Layer 3 Switch: Inter-VLAN Routing (svg_diagram)</text>
<rect x="270" y="36" width="160" height="34" rx="4" fill="#fee2e2" stroke="#7f1d1d" />
<text x="350" y="57" text-anchor="middle" fill="#111111">Plant core / firewall</text>
<line x1="350" y1="70" x2="350" y2="92" stroke="#111111" stroke-width="2" />
<text x="358" y="86" fill="#333333" font-size="11">routed uplink</text>
<rect x="60" y="92" width="580" height="170" rx="6" fill="#f8fafc" stroke="#334155" stroke-width="2" />
<text x="76" y="110" fill="#111111" font-weight="bold">Layer 3 switch</text>
<rect x="90" y="120" width="520" height="50" fill="#dbeafe" stroke="#1e3a8a" />
<text x="350" y="150" text-anchor="middle" fill="#111111">Routing engine: FIB in TCAM, routed ports, SVIs</text>
<rect x="90" y="180" width="170" height="32" fill="#fef9c3" stroke="#713f12" />
<text x="175" y="200" text-anchor="middle" fill="#111111" font-size="11">SVI Vlan10 10.10.1.1/24</text>
<rect x="265" y="180" width="170" height="32" fill="#fef9c3" stroke="#713f12" />
<text x="350" y="200" text-anchor="middle" fill="#111111" font-size="11">SVI Vlan20 10.10.2.1/24</text>
<rect x="440" y="180" width="170" height="32" fill="#fef9c3" stroke="#713f12" />
<text x="525" y="200" text-anchor="middle" fill="#111111" font-size="11">SVI Vlan30 10.10.3.1/24</text>
<rect x="90" y="222" width="520" height="30" fill="#dcfce7" stroke="#14532d" />
<text x="350" y="242" text-anchor="middle" fill="#111111">VLAN bridging domains (802.1Q access and trunk ports)</text>
<line x1="175" y1="262" x2="175" y2="296" stroke="#111111" stroke-width="2" />
<line x1="350" y1="262" x2="350" y2="296" stroke="#111111" stroke-width="2" />
<line x1="525" y1="262" x2="525" y2="296" stroke="#111111" stroke-width="2" />
<rect x="90" y="296" width="170" height="52" fill="#ffedd5" stroke="#7c2d12" />
<text x="175" y="318" text-anchor="middle" fill="#111111">VLAN 10 Cell A</text>
<text x="175" y="336" text-anchor="middle" fill="#111111">PLC 10.10.1.20/24</text>
<rect x="265" y="296" width="170" height="52" fill="#ffedd5" stroke="#7c2d12" />
<text x="350" y="318" text-anchor="middle" fill="#111111">VLAN 20 Cell B</text>
<text x="350" y="336" text-anchor="middle" fill="#111111">PLC 10.10.2.20/24</text>
<rect x="440" y="296" width="170" height="52" fill="#ffedd5" stroke="#7c2d12" />
<text x="525" y="318" text-anchor="middle" fill="#111111">VLAN 30 Supervisory</text>
<text x="525" y="336" text-anchor="middle" fill="#111111">SCADA 10.10.3.10/24</text>
</svg>

Each end device uses the SVI address of its own VLAN as its default gateway (for example `10.10.1.1` for the PLC in VLAN 10). Traffic between the PLC and SCADA host passes through the routing engine, where ACLs can permit only the required flows.

### Layer 3 Switching Architecture

A Layer 3 switch separates work into three planes.

| Plane | Function | Implementation |
| --- | --- | --- |
| **Management plane** | Configuration, monitoring (SSH, SNMP, web UI, syslog) | CPU and software |
| **Control plane** | Routing protocols, ARP/ND, spanning tree, VRRP, IGMP/MLD snooping state | CPU and software |
| **Data plane (forwarding plane)** | Per-packet forwarding, ACL enforcement, QoS marking | ASIC and TCAM hardware |

How hardware routing works:

1. The control plane builds the RIB and resolves next hops (including ARP entries).
2. Best routes are pushed to the **FIB** and adjacency (next-hop MAC) tables in hardware.
3. Arriving packets are looked up in **TCAM** (ternary content-addressable memory), which supports wildcard bits and returns the longest prefix match in one lookup cycle, together with ACL results in parallel.
4. Packets are rewritten and forwarded by the ASIC without CPU involvement. Packets that need the CPU ("punted": first packets to unresolved ARP entries, packets with IP options, packets destined to the switch itself, ICMP generation) take a slower path, which is why control-plane protection matters.

| Feature | Router | Layer 3 switch | Firewall |
| --- | --- | --- | --- |
| Primary purpose | Connect networks including WAN | High-density LAN switching plus inter-VLAN routing | Stateful policy enforcement |
| Forwarding | Software or hardware, feature-rich | ASIC hardware, high port density | Stateful inspection engine |
| Port types | Often mixed WAN/LAN | Mostly Ethernet | Ethernet plus specialized modules |
| Routing protocols | Full set | Often static, OSPF, RIP, VRRP; some features licensed | Varies (often basic) |
| NAT, VPN, deep inspection | Common | Limited or absent | Core function |
| ACL | Stateless (and sometimes stateful) | Stateless, hardware-accelerated | Stateful, application-aware |

Industrial Layer 3 switches are typically ruggedized, DIN-rail or rack-mounted, fanless, wide-temperature devices supporting ring protocols (MRP, RSTP, HSR/PRP), static routing, often OSPF and VRRP, and sometimes NAT or a basic firewall function. Feature depth varies substantially between vendors and models.

**Key Points**

- Hardware routing capacity is bounded by TCAM size: the number of IPv4 routes, IPv6 routes, ACL entries, and multicast entries share finite resources. Plan route summarization and ACL scale against the platform's datasheet limits.
- A Layer 3 switch routes between its own VLANs at line rate, but stateful features (NAT, application inspection, VPN) usually require a firewall or router.
- Latency through a hardware-forwarding switch is low, typically in the microsecond range [Inference: platform dependent], but the exact figure and jitter should be taken from vendor specifications when timing budgets are tight.

### Default Gateway Redundancy

If an SVI or router is the only gateway, its failure isolates the subnet from the rest of the plant. **First-hop redundancy protocols (FHRPs)** provide a shared virtual gateway address.

| Protocol | Standard | Behavior |
| --- | --- | --- |
| **VRRP** | RFC 3768 (v2), RFC 5798 (v3, IPv4 and IPv6) | One master answers for the virtual IP; backups take over on failure; multicast `224.0.0.18`; default advertisement interval 1 s |
| **HSRP** | Vendor-specific (Cisco), documented in RFC 2281 | Active/standby with a virtual IP and virtual MAC |
| **GLBP** | Vendor-specific | Load balances across gateways |

Design points:

- End devices are configured with the **virtual IP** as gateway (for example `10.10.1.1`), and the physical switches use distinct addresses (for example `10.10.1.2` and `10.10.1.3`).
- **Preemption** lets the higher-priority router reclaim the master role after recovery. Consider whether an automatic switch back is desirable in a running plant, since every transition can disturb sessions.
- Align gateway failover with the underlying Layer 2 redundancy so the master/active role sits on the switch that also has the best Layer 2 path.
- Tracking an uplink or route (vendor feature) lowers priority when the upstream path fails, avoiding a "healthy but disconnected" master.
- Gateway failover time depends on advertisement and hold timers and on how quickly hosts refresh ARP mappings (gratuitous ARP from the new master helps).

### Multicast Across Routed Boundaries

Industrial applications that use IP multicast (for example some implicit I/O connections and PTP variants) behave differently once routing is involved.

- **IGMP** (Internet Group Management Protocol) is how hosts announce group membership on a link. **IGMP snooping** in switches constrains multicast to interested ports and requires an **IGMP querier** on the VLAN.
- To forward multicast between subnets, routers use a multicast routing protocol such as **PIM** (Protocol Independent Multicast, sparse mode per RFC 7761) and need multicast routing enabled on each interface.
- Packets with **TTL 1 are never routed**. EtherNet/IP's TCP/IP Interface Object exposes a multicast TTL attribute whose default value is 1 [Unverified: confirm against the ODVA specification and each device's configuration], so implicit multicast connections do not cross a router unless the TTL is raised on the producing device.
- Multicast frames mapped to Layer 2 addresses in `01:00:5e:xx:xx:xx` flood on switches without IGMP snooping, and routing multicast between many cells can amplify traffic.

**Key Points**

- Prefer keeping multicast-based I/O producers and consumers in the same VLAN. Where cross-subnet multicast is unavoidable, deploy PIM, IGMP snooping with queriers, and test group joins, TTL, and RPF (reverse path forwarding) checks explicitly.
- Layer 2 real-time protocols using their own multicast MAC addresses are unaffected by IP multicast configuration but also cannot cross routers.

### Access Control at Layer 3

Access control lists are the basic policy tool on Layer 3 switches. Key properties:

- **Stateless**: an ACL evaluates each packet independently, with no memory of connection state. Return traffic must be permitted explicitly, for example with an `established` match on TCP (it matches packets with ACK or RST set, which is a coarse approximation of state).
- **Ordered, first-match**: entries are evaluated top to bottom, and the first matching entry decides.
- **Implicit deny**: a final invisible "deny any" ends every ACL on most platforms.
- **Direction and placement**: an ACL is applied inbound or outbound on an interface (for SVIs, "inbound" means traffic entering the switch from that VLAN). Extended ACLs (source, destination, protocol, ports) are usually placed near the traffic source.
- Hardware ACLs share TCAM with routes, and logging (`log` keywords) may push matching packets to the CPU [Inference: platform dependent].

**Example**: permit supervisory hosts to reach controllers over OPC UA (TCP 4840) and Modbus/TCP (TCP 502), allow replies, and block everything else between the zones

```text
! Traffic entering the router from the supervisory VLAN (Vlan30)
ip access-list extended SUPERVISORY-IN
 permit tcp 10.10.3.0 0.0.0.255 10.10.1.0 0.0.0.255 eq 4840
 permit tcp 10.10.3.0 0.0.0.255 10.10.1.0 0.0.0.255 eq 502
 permit tcp 10.10.3.0 0.0.0.255 10.10.2.0 0.0.0.255 eq 4840
 permit icmp 10.10.3.0 0.0.0.255 any echo
 deny   ip any any log

! Traffic entering the router from the control VLAN (Vlan10): replies only
ip access-list extended CELL-A-IN
 permit tcp 10.10.1.0 0.0.0.255 10.10.3.0 0.0.0.255 established
 permit icmp 10.10.1.0 0.0.0.255 10.10.3.0 0.0.0.255 echo-reply
 deny   ip any any log

interface Vlan30
 ip access-group SUPERVISORY-IN in
interface Vlan10
 ip access-group CELL-A-IN in
```

Access lists at Layer 3 switches provide coarse segmentation. Where deep inspection, stateful tracking, or protocol-aware filtering (for example allowing only Modbus read function codes) is required, place a dedicated industrial firewall at the zone boundary. Syntax and semantics above follow a common enterprise CLI style and differ between vendors.

### Network Address Translation in Industrial Networks

**NAT** (Network Address Translation) rewrites IP addresses in transit. In industrial networks its main use is not address conservation but **integration**:

- **1:1 (static) NAT** maps each device address inside a machine to a unique address on the plant network. A machine builder can ship every machine with the same internal subnet, and the plant maps each to a distinct external range.
- **PAT / NAPT** (port address translation) hides many internal hosts behind one external address using different ports; mainly used for outbound access.
- **Port forwarding** exposes selected internal services on the external address.

**Example**: two identical machines, each with internal subnet `192.168.0.0/24`, connected to the plant network through 1:1 NAT

| Machine | Internal address | Plant-visible address |
| --- | --- | --- |
| Machine 1 PLC | `192.168.0.10` | `10.10.101.10` |
| Machine 2 PLC | `192.168.0.10` | `10.10.102.10` |

Limitations:

- Protocols that embed IP addresses in the payload (some industrial and legacy protocols do) break without an application-layer gateway [Inference: verify per protocol].
- Broadcast- and multicast-based discovery does not cross a NAT router.
- NAT complicates certificate validation, logging, and troubleshooting because addresses differ on each side.
- NAT is not a security mechanism. Filtering rules are still needed.

### Design Patterns for Plant Networks

```mermaid
flowchart TD
    CORE["Plant core: redundant Layer 3 switches"] --> DMZ["Industrial DMZ: firewall pair"]
    CORE --> DA["Area distribution A: Layer 3 switches"]
    CORE --> DB["Area distribution B: Layer 3 switches"]
    DA --> CA1["Cell 1: managed ring, VLAN 101"]
    DA --> CA2["Cell 2: managed ring, VLAN 102"]
    DB --> CB1["Cell 3: managed ring, VLAN 201"]
    DB --> CB2["Cell 4: managed ring, VLAN 202"]
```

Recommended practices:

- **Hierarchical design**: access (cell switches in rings or stars), distribution (area Layer 3 switches with SVIs and ACLs), and core (fast, redundant routing). Small plants may collapse distribution and core.
- **One cell, one VLAN, one subnet**: keeps real-time Layer 2 traffic local and gives a clean boundary for ACLs and summarization.
- **Do not stretch VLANs plant-wide**: large Layer 2 domains increase broadcast load and blast radius.
- **Routed uplinks** (routed ports with `/30` or `/31` links) between switches avoid spanning tree across the backbone and permit ECMP.
- **Plan addressing hierarchically**: for example `10.<site>.<area/cell>.0/24`, with contiguous blocks per area so each distribution switch can advertise one summary.
- **Keep management separate**: a dedicated management VLAN/subnet (ideally out-of-band) for switch administration.
- **Use loopback addresses** (`/32`) for router IDs and management, so identity does not depend on any single link.
- **Map to the Purdue model and IEC 62443**: cell/area zones at Levels 0-2, operations at Level 3, DMZ at Level 3.5, enterprise above. Routing and firewall points between them are the conduits.

### Configuration Examples

Command syntax differs by vendor and software version. The following uses a common enterprise CLI style and is illustrative.

#### Layer 3 switch: VLANs, SVIs, routed uplink, static routes

```text
ip routing
!
vlan 10
 name CELL-A-CONTROL
vlan 20
 name CELL-B-CONTROL
vlan 30
 name SUPERVISORY
!
interface Vlan10
 ip address 10.10.1.1 255.255.255.0
interface Vlan20
 ip address 10.10.2.1 255.255.255.0
interface Vlan30
 ip address 10.10.3.1 255.255.255.0
 ip helper-address 10.10.90.5       ! relay DHCP requests to a server on another subnet
!
interface GigabitEthernet1/0/48
 description Uplink to core
 no switchport                       ! routed port
 ip address 10.10.255.2 255.255.255.252
!
ip route 0.0.0.0 0.0.0.0 10.10.255.1
ip route 10.10.20.0 255.255.255.0 10.10.2.253
```

#### OSPF with tuned reference bandwidth, passive interfaces, and authentication

```text
router ospf 1
 router-id 10.255.0.1
 auto-cost reference-bandwidth 10000     ! Mbit/s, identical on all routers
 passive-interface default
 no passive-interface GigabitEthernet1/0/48
!
interface Vlan10
 ip ospf 1 area 0
interface Vlan20
 ip ospf 1 area 0
interface Vlan30
 ip ospf 1 area 0
interface GigabitEthernet1/0/48
 ip ospf 1 area 0
 ip ospf network point-to-point
 ip ospf message-digest-key 1 md5 <SECRET>   ! use HMAC-SHA key chains where supported
```

#### VRRP virtual gateway (simplified)

```text
interface Vlan10
 ip address 10.10.1.2 255.255.255.0
 vrrp 10 ip 10.10.1.1
 vrrp 10 priority 110
 vrrp 10 preempt
```

#### Linux host acting as a router (with FRRouting for OSPF)

```bash
# Enable IPv4 forwarding
sysctl -w net.ipv4.ip_forward=1

# Interfaces and static routes
ip addr add 10.10.1.1/24 dev eth1
ip addr add 10.10.3.1/24 dev eth2
ip route add 10.10.20.0/24 via 10.10.2.253
ip route add default via 10.10.255.1

# Inspect
ip route show
ip route get 10.10.20.5
ip neigh show
```

```text
! /etc/frr/frr.conf (illustrative)
router ospf
 ospf router-id 10.255.0.1
 passive-interface default
 no passive-interface eth0
 network 10.10.0.0/16 area 0
 auto-cost reference-bandwidth 10000
```

### Security Hardening

Layer 3 devices are high-value targets because they control traffic between zones.

| Risk | Mitigation |
| --- | --- |
| Rogue routing updates or neighbor injection | Routing protocol authentication, passive interfaces on access ports, neighbor whitelists, prefix filters |
| IP spoofing across zones | **Unicast reverse path forwarding (uRPF)**, RFC 3704, and ingress filtering, RFC 2827: drop packets whose source address would not be routed back out the receiving interface |
| Control-plane overload | Control-plane policing (rate limiting punted traffic), ARP rate limits, disabling unneeded services |
| ARP spoofing and rogue DHCP | Dynamic ARP inspection, DHCP snooping, IP source guard on access ports |
| Information leakage and misuse | Disable ICMP redirects, proxy ARP, source routing, and directed broadcasts where not needed |
| Insecure management | SSH instead of Telnet, SNMPv3, role-based access, management VLAN or out-of-band network, syslog forwarding |
| Unauthorized cross-zone access | Least-privilege ACLs or firewalls at every zone boundary, with documented rules per conduit |
| Configuration drift | Version-controlled configuration backups and change control |

### Troubleshooting

| Symptom | Likely cause | Checks |
| --- | --- | --- |
| Host reaches its own subnet but not others | Missing or wrong default gateway | Verify gateway on the host, ARP entry for the gateway, SVI up/up |
| One-way communication between subnets | Missing return route, asymmetric routing, or stateless ACL blocking replies | Check routes on both sides and the ACLs in both directions |
| Works for some destinations only | Overlapping or more specific route pointing elsewhere | Display the route used: `show ip route <dst>` or `ip route get <dst>` |
| SVI down | No active port in the VLAN, or VLAN not created | Verify VLAN exists and at least one port is up in it |
| Intermittent failures after failover | Stale ARP entries, gateway preemption, timer mismatch | Check ARP tables, gratuitous ARP, and FHRP timers |
| Traffic loops or high TTL expiry | Routing loop from bad static routes or redistribution | Traceroute, inspect routes on every hop |
| OSPF neighbors not forming | Mismatched area, Hello/Dead timers, authentication, MTU, subnet mask, or passive interface | Compare interface settings on both sides; neighbor state output |
| Multicast stops at the router | TTL 1, PIM not enabled, no querier | Check packet TTL, multicast routing state, IGMP snooping |
| Discovery tools cannot find devices on other subnets | Discovery uses Layer 2 or broadcast/multicast | Browse from the same VLAN, or use address-based access |
| DHCP not working across subnets | Missing relay configuration | Verify the relay (helper) address and server scope |

Useful commands (names vary by platform): `ping`, `traceroute`/`tracert`, `show ip route`, `show ip arp`, `show ip ospf neighbor`, `show vrrp`, `show access-lists`, and on Linux `ip route`, `ip neigh`, `tcpdump`.

Useful Wireshark display filters: `ip.ttl <= 1` (packets about to expire), `icmp.type == 11` (Time Exceeded), `icmp.type == 3` (Destination Unreachable), `ospf.msg.hello` (OSPF Hellos), `vrrp` (VRRP advertisements), `arp.duplicate-address-detected` (address conflicts).

### IPv6 Routing Considerations

IPv6 uses the same longest-prefix-match forwarding model with 128-bit addresses. The differences that matter for a Layer 3 design are: hosts learn their default gateway from **Router Advertisements** (ICMPv6 messages sent by routers announcing prefixes and their own availability) rather than DHCP, neighbor resolution uses **Neighbor Discovery** instead of ARP, the routing protocol for OSPF is OSPFv3 (RFC 5340), ICMPv6 must not be blocked indiscriminately, and routers do not fragment packets. Every IPv4 concept in this topic (SVIs, routed ports, summarization, ACLs, FHRPs such as VRRPv3) has an IPv6 equivalent, and dual-stack Layer 3 switches usually require a separate enable step for IPv6 routing and separate TCAM allocation [Inference: platform dependent].

### Worked Example: Adding a New Cell to a Routed Plant

Scenario: A new packaging cell with 40 devices must be added to a plant using `10.10.0.0/16`. Area B distribution switches route the cells.

1. **Address plan**: Reserve `10.10.24.0/24` (254 usable addresses, enough for 40 devices with growth). Reserve `10.10.24.1` for the gateway and use `10.10.24.2`/`.3` for the two distribution switches if VRRP is used.
2. **VLAN**: Create VLAN 124 on both distribution switches and the cell's switch ring; map it to the cell's access ports.
3. **SVI/gateway**: Configure `interface Vlan124`, `ip address 10.10.24.2/24` (and VRRP virtual IP `10.10.24.1`) on the primary distribution switch and `10.10.24.3/24` on the backup.
4. **Routing**: Advertise the connected subnet through OSPF (`ip ospf 1 area 0` on the SVI, passive). If area B already advertises a summary such as `10.10.16.0/20`, the new subnet is covered without changing upstream routes because $10.10.24.0$ lies within $10.10.16.0$ to $10.10.31.255$.
5. **Policy**: Add ACL entries permitting supervisory hosts to reach the cell's PLCs on TCP 4840 and blocking other cross-zone traffic.
6. **Devices**: Configure each device with address, `/24` mask, and gateway `10.10.24.1`.
7. **DHCP (if used)**: Add a scope for `10.10.24.0/24` and a relay (`ip helper-address`) on the SVI.
8. **Verification**: Ping the gateway from a device, ping across zones from the supervisory host, run `show ip route 10.10.24.5` on a core switch, confirm the OSPF route and next hop, confirm ARP entries, and test VRRP failover in a maintenance window.

### Design Checklist

1. Identify which protocols are Layer 2 only (cyclic real-time frames, ring supervision, discovery) and keep those inside a single VLAN per cell.
2. Define a hierarchical IP addressing plan with summarizable blocks per area and a documented VLAN-to-subnet map.
3. Choose SVIs on Layer 3 switches for inter-VLAN routing, and routed ports for uplinks.
4. Decide static versus dynamic routing per segment. Use OSPF (with authentication, passive interfaces, and a consistent reference bandwidth) when topology changes or redundancy require it.
5. Provide gateway redundancy (VRRP or equivalent) aligned with Layer 2 redundancy, and test failover times against process tolerances.
6. Verify multicast requirements: TTL, IGMP snooping with queriers, and PIM if multicast must cross subnets.
7. Enforce zone boundaries with ACLs or firewalls, following least privilege and documenting each permitted flow.
8. Use NAT only where required for integration (identical machine subnets), and document every mapping.
9. Harden the control and management planes (uRPF, control-plane policing, DHCP snooping, dynamic ARP inspection, SSH, SNMPv3).
10. Check platform limits (TCAM capacity, licensing, supported routing protocols) against the design, then test in a lab before production.

### Standards and References

| Reference | Subject |
| --- | --- |
| RFC 791 | Internet Protocol |
| RFC 826 | ARP |
| RFC 1812 | Requirements for IPv4 routers |
| RFC 1918 | Private address space |
| RFC 3021 | 31-bit prefixes on point-to-point links |
| RFC 4632 | CIDR |
| RFC 2328 | OSPFv2 |
| RFC 5340 | OSPFv3 |
| RFC 2453 | RIP version 2 |
| RFC 4271 | BGP-4 |
| RFC 5798 | VRRP version 3 |
| RFC 5880 | BFD |
| RFC 7761 | PIM sparse mode |
| RFC 3704, RFC 2827 | Reverse path filtering and ingress filtering |
| IEEE 802.1Q | VLANs and bridging |
| IEC 62439-2, IEC 62439-3 | MRP, PRP and HSR redundancy |
| IEC 62443 series | Industrial automation and control systems security (zones and conduits) |

Behavior described here reflects standard protocol specifications and common platform defaults. Actual behavior, defaults, timers, and command syntax vary by vendor, model, and software version, so validate against your equipment documentation and in a test environment.

**Conclusion**

Routing and Layer 3 switching give industrial networks segmentation, scalability, and policy control points, while Layer 2 domains remain the home of deterministic real-time protocols. A sound design keeps each cell in its own VLAN and subnet, routes only IP-based traffic between cells and upper levels, uses hardware-forwarding Layer 3 switches with SVIs and routed uplinks, provides redundant gateways aligned with Layer 2 ring protocols, enforces least-privilege policy at the zone boundaries, and hardens the control and management planes.

**Related Topics**

- OSPF area design, LSA types, and summarization strategies
- VRRP/HSRP tuning and gateway failover testing
- BFD and fast convergence for industrial backbones
- Multicast routing with PIM and IGMP snooping for I/O traffic
- NAT design for machine-builder integration
- Industrial firewalls and deep packet inspection for OT protocols
- Zones, conduits, and the Purdue model with IEC 62443
- Routing and Neighbor Discovery for IPv6 in plant networks
- TCAM capacity planning and hardware forwarding limits
- Network redundancy: MRP, RSTP, HSR, and PRP interworking with routed layers