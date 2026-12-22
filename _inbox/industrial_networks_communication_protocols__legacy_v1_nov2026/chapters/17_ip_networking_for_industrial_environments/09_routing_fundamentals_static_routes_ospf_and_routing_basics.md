## Routing Fundamentals: Static Routes, OSPF, and Routing Basics


### Overview and Industrial Relevance

Routing is the Layer 3 process of forwarding IP packets between distinct IP subnets. In industrial environments, routing sits at three boundaries:

- **Cell/Area boundaries:** each production cell, line, or machine gets its own subnet and VLAN so broadcast domains stay small and faults stay contained.
- **Plant-wide boundaries:** a routed OT core interconnects cells, SCADA servers, historians, engineering workstations, and remote-access gateways.
- **IT/OT boundaries:** a firewall in an industrial demilitarized zone (IDMZ) separates the control network (Purdue Levels 0-3) from enterprise systems (Levels 4-5). Routing is deliberately controlled here.

Routes are populated in three ways:

| Source | Description | Typical industrial use |
| --- | --- | --- |
| Connected | Subnets on an interface with an IP address | Every L3 switch/router |
| Static | Manually configured by an engineer | Small cells, IDMZ edges, default routes, fixed gateways |
| Dynamic | Learned from a routing protocol such as OSPF | Meshed or redundant plant cores, multi-site networks |

**Key Points**

- Static routes are simple, deterministic, and predictable, but do not adapt to failures unless combined with tracking.
- OSPF (Open Shortest Path First) is the most common open-standard interior gateway protocol (IGP) in industrial cores because it is vendor-neutral, supported on industrial managed L3 switches, and converges quickly.
- Many industrial protocols are Layer 2 only and cannot be routed. Subnet design must account for this.
- Syntax, defaults, and feature availability vary by vendor, platform, and software version. The examples use Cisco IOS-XE style syntax and FRRouting (FRR) on Linux; verify against the documentation of your specific device.

### IP Addressing and Subnet Refresher

A router forwards based on the destination IP address matched against network prefixes. An IPv4 prefix of length $n$ (CIDR notation) yields a number of usable host addresses:

$$H = 2^{(32-n)} - 2$$

For example, a `/24` provides $2^{8} - 2 = 254$ usable hosts. Point-to-point links use `/30` ($2^{2} - 2 = 2$ usable hosts) or `/31` (2 usable hosts, no network/broadcast address, per RFC 3021). Loopback interfaces use `/32`.

The **default gateway** configured on an end device (PLC, HMI, drive, I/O block) is the next-hop router address on its local subnet. A device sends traffic for off-subnet destinations to its gateway. Most industrial end devices support only one default gateway and no routing protocol, so the L3 switch or router must hold all the routing intelligence.

### What Can and Cannot Be Routed

| Protocol / Service | Transport | Routable? | Notes |
| --- | --- | --- | --- |
| Modbus TCP | TCP 502 | Yes | Plain unicast |
| EtherNet/IP explicit messaging | TCP 44818 | Yes | Unicast |
| EtherNet/IP implicit I/O (Class 1) | UDP 2222 | Yes | Unicast or multicast; multicast needs IGMP/PIM and a TTL greater than 1 (many devices default to a TTL of 1, so verify per device) |
| PROFINET IO RT/IRT, DCP | EtherType 0x8892 | No | Layer 2 only, so controllers and devices must share a VLAN/subnet |
| PROFINET alarms/acyclic over UDP, engineering access | UDP/TCP | Yes | Behavior varies by vendor |
| EtherCAT (native) | EtherType 0x88A4 | No | Layer 2 |
| OPC UA | TCP 4840 | Yes | Common IT/OT crossing protocol |
| Siemens S7comm | TCP 102 | Yes |  |
| IEC 61850 MMS | TCP 102 | Yes |  |
| IEC 61850 GOOSE / Sampled Values | EtherType 0x88B8 / 0x88BA | No | Layer 2; R-GOOSE/R-SV are the routable variants |
| DNP3 | TCP/UDP 20000 | Yes |  |
| IEC 60870-5-104 | TCP 2404 | Yes |  |
| BACnet/IP | UDP 47808 | Yes, with caveats | Broadcast discovery needs a BBMD or foreign device registration |
| IEEE 1588 PTP | UDP 319/320 | Partially | Routers do not forward PTP event messages transparently; use boundary clocks |
| MQTT | TCP 1883/8883 | Yes |  |

**Key Points**

- Design rule: keep every Layer 2-only protocol's participants inside one VLAN/subnet, then route everything else between subnets.
- Latency-sensitive cyclic I/O is usually kept within a cell, with routing used for supervisory and data-collection traffic.

### How a Router Forwards Packets

For each packet, a router or L3 switch performs the following:

1. Receives the frame and verifies it is addressed to the router's MAC on that interface.
2. Strips the Layer 2 header and checks the IP header (checksum, TTL).
3. Decrements TTL. If TTL reaches 0, it drops the packet and returns ICMP Time Exceeded.
4. Looks up the destination in the forwarding table (FIB) using **longest prefix match**.
5. Resolves the next hop's MAC address (ARP for IPv4, Neighbor Discovery for IPv6).
6. Rewrites the Layer 2 header (new source and destination MAC), updates the IP checksum, and transmits.

Note that the **IP addresses stay the same end to end, while the MAC addresses change at every hop** (absent NAT).

```mermaid
flowchart TD
    A["Packet arrives on ingress interface"] --> B{"Destination is a local interface address?"}
    B -- "Yes" --> C["Deliver to local control plane"]
    B -- "No" --> D["Decrement TTL"]
    D --> D2{"TTL reached zero?"}
    D2 -- "Yes" --> D3["Drop and send ICMP Time Exceeded"]
    D2 -- "No" --> E["Longest prefix match lookup in FIB"]
    E --> F{"Matching route found?"}
    F -- "No" --> G["Drop and send ICMP Destination Unreachable"]
    F -- "Yes" --> H["Resolve next hop MAC via ARP or ND"]
    H --> I["Rewrite L2 header and update checksum"]
    I --> J["Transmit on egress interface"]
```

### The Routing Table

Each entry contains a destination prefix, a next hop and/or exit interface, a route source, an **administrative distance (AD)**, and a **metric**.

**Route selection order**

1. **Longest prefix match** is always evaluated first. A `/28` beats a `/24` beats `0.0.0.0/0`, regardless of AD or metric.
2. If multiple sources offer the same prefix, the **lowest administrative distance** wins (trustworthiness of the source).
3. Within the same protocol, the **lowest metric** wins.
4. Equal-cost paths can be load-shared (ECMP, equal-cost multipath), up to a platform-dependent maximum.

**Common default administrative distances (Cisco IOS convention; other vendors differ)**

| Route Source | AD |
| --- | --- |
| Connected interface | 0 |
| Static route | 1 |
| eBGP | 20 |
| EIGRP (internal) | 90 |
| OSPF | 110 |
| IS-IS | 115 |
| RIP | 120 |
| iBGP | 200 |
| Unknown / unusable | 255 |

**Example: Longest Prefix Match**

Routing table:



```
10.10.0.0/16     via 10.10.255.1   (static)
10.10.20.0/24    via 10.10.0.2     (OSPF)
10.10.20.128/25  via 10.10.0.6     (OSPF)
0.0.0.0/0        via 10.10.255.2   (static default)
```

| Destination | Matching entries | Chosen |
| --- | --- | --- |
| 10.10.20.200 | /16, /24, /25, /0 | 10.10.20.128/25 |
| 10.10.20.50 | /16, /24, /0 | 10.10.20.0/24 |
| 10.10.99.9 | /16, /0 | 10.10.0.0/16 |
| 172.16.5.5 | /0 | 0.0.0.0/0 |

### Inter-VLAN Routing Methods

| Method | Description | Industrial fit |
| --- | --- | --- |
| Switched Virtual Interface (SVI) on L3 switch | A VLAN interface (`interface Vlan20`) acts as the gateway; routing is done in switch hardware | Most common in plant cores and cell distribution switches |
| Routed port | Physical port set to Layer 3 (`no switchport`) with an IP address | Point-to-point links between L3 switches |
| Router-on-a-stick | One trunk to a router with 802.1Q subinterfaces | Small cells, legacy sites; the trunk is a bottleneck |
| Dedicated multi-port router/firewall | Each zone on its own interface | IDMZ, machine-builder boundary |

**Example: SVI Gateway for a Cell VLAN**



```
ip routing
!
vlan 20
 name CELL-A-CONTROL
!
interface Vlan20
 description Gateway for Cell-A control devices
 ip address 10.10.20.1 255.255.255.0
 no shutdown
```

`ip routing` must be enabled on Layer 3 switches, otherwise the switch behaves as a Layer 2 device with a management IP only.

### Static Routing

A static route is an administrator-defined mapping of a destination prefix to a next hop or exit interface.

#### Types of Static Routes

| Type | Example | Purpose |
| --- | --- | --- |
| Network route | `ip route 10.10.30.0 255.255.255.0 10.10.0.6` | Reach a specific remote subnet |
| Host route | `ip route 10.10.30.50 255.255.255.255 10.10.0.6` | Reach a single device (e.g., a legacy PLC on a special path) |
| Default route | `ip route 0.0.0.0 0.0.0.0 10.10.255.2` | Everything not otherwise matched |
| Summary route | `ip route 10.10.0.0 255.255.0.0 10.10.255.1` | Aggregate many prefixes into one entry |
| Floating static | `ip route 0.0.0.0 0.0.0.0 10.10.254.2 200` | Backup that activates when a lower-AD route disappears |
| Discard route | `ip route 10.10.0.0 255.255.0.0 Null0` | Prevent routing loops for summaries/bogons |

#### Next Hop Specification

- **Next-hop IP only:** requires a recursive lookup to find the exit interface.
- **Exit interface only:** appropriate on point-to-point links; on multi-access Ethernet it may rely on proxy ARP and is discouraged.
- **Both next-hop and interface (fully specified):** the preferred form on Ethernet.



```
ip route 10.10.30.0 255.255.255.0 GigabitEthernet1/0/2 10.10.0.6
```

#### Floating Static Route with Reachability Tracking

A plain static route stays in the table as long as its exit interface is up, even if the next hop is dead. Tracking removes the route when the next hop stops responding.

**Example**



```
ip sla 10
 icmp-echo 10.10.255.2 source-interface GigabitEthernet1/0/24
 frequency 5
ip sla schedule 10 life forever start-time now
!
track 10 ip sla 10 reachability
!
ip route 0.0.0.0 0.0.0.0 10.10.255.2 track 10
ip route 0.0.0.0 0.0.0.0 10.10.254.2 200
```

Here the primary default route (AD 1) is withdrawn if the firewall at `10.10.255.2` fails to answer ICMP, and the floating backup (AD 200) takes over.

[Inference] With a 5-second probe frequency, detection time depends on the SLA timeout/threshold settings and is typically several seconds, which may be too slow for some processes. Tune and test for your application.

#### Static Routes on Hosts and Servers

Most PLCs, HMIs, and drives accept only a default gateway. Servers and workstations that must reach several internal subnets via different gateways can use host static routes.

**Linux**



```
ip route add 10.10.30.0/24 via 10.10.20.1 dev eth0
ip route show
sysctl -w net.ipv4.ip_forward=1     # only if this host itself must forward packets
```

Persistent configuration (Netplan example):

```yaml
network:
  version: 2
  ethernets:
    eth0:
      addresses: [10.10.20.50/24]
      routes:
        - to: 10.10.30.0/24
          via: 10.10.20.1
```

**Windows**



```
route -p add 10.10.30.0 mask 255.255.255.0 10.10.20.1 metric 1
route print
```

#### Return Path Requirement

Routing must work in both directions. A common failure in industrial deployments occurs when a request reaches a PLC but the reply never returns, because the PLC's gateway has no route to the source subnet or a firewall/router in the path lacks the return route.

**Example: Firewall return route**

The IDMZ firewall needs a route back into the OT supernet via the OT core:



```
! On firewall (generic syntax)
route 10.10.0.0 255.255.0.0 10.10.255.1
```

#### Static Routing Trade-offs

| Advantages | Disadvantages |
| --- | --- |
| Deterministic, auditable path | No automatic failover (without tracking) |
| Zero protocol overhead, no adjacency to attack | Scales poorly; manual changes on every device |
| Works on any device, including embedded | Easy to create loops or black holes through typos |
| Ideal for stub networks and firewall edges | Changes require maintenance windows and documentation |

### Dynamic Routing Overview

Dynamic routing protocols let routers discover topology and recompute paths automatically after changes.

| Property | Distance-Vector (RIP, EIGRP*) | Link-State (OSPF, IS-IS) | Path-Vector (BGP) |
| --- | --- | --- | --- |
| Knowledge | Neighbors' advertised distances | Full topology map (LSDB) | AS paths |
| Algorithm | Bellman-Ford (DUAL for EIGRP) | Dijkstra shortest path first (SPF) | Policy-based best path |
| Convergence | Slower (RIP) | Fast | Slow, policy-heavy |
| Industrial use | Rare; RIP in legacy | Common in plant cores | Multi-site WAN, carrier, utilities |

*EIGRP is often classified as an advanced distance-vector or hybrid protocol, and its native support is mostly limited to Cisco gear and a few others.

An **Interior Gateway Protocol (IGP)** operates within one administrative domain (a plant). An **Exterior Gateway Protocol (EGP)**, such as BGP, operates between domains.

### OSPF (Open Shortest Path First)

OSPF is a link-state IGP defined in **RFC 2328** (OSPFv2, IPv4) and **RFC 5340** (OSPFv3, IPv6, also IPv4 via address families in RFC 5838). Each router floods descriptions of its own links, builds an identical **link-state database (LSDB)** for its area, and independently runs **Dijkstra's SPF algorithm** to compute a loop-free shortest-path tree rooted at itself.

#### Core Properties

- Runs directly over IP using **protocol number 89** (not TCP or UDP).
- Uses multicast `224.0.0.5` (AllSPFRouters) and `224.0.0.6` (AllDRouters) in OSPFv2. OSPFv3 uses `FF02::5` and `FF02::6`.
- Uses a hierarchical design with a mandatory **backbone area (Area 0)**.
- Supports VLSM, CIDR, route summarization, authentication, and equal-cost multipath.
- Triggered updates: a topology change is flooded immediately, and the LSDB is otherwise refreshed periodically (every 30 minutes by default, `LSRefreshTime` = 1800 s; `MaxAge` = 3600 s).

#### Router ID

Every OSPF router has a 32-bit **Router ID (RID)**, written in dotted-decimal and unique within the domain. Selection order on Cisco IOS: manually configured `router-id`, then the highest loopback IP, then the highest active physical interface IP. Best practice: configure it explicitly, matching the loopback address.

#### OSPF Packet Types

| Type | Name | Purpose |
| --- | --- | --- |
| 1 | Hello | Discover/maintain neighbors, elect DR/BDR |
| 2 | Database Description (DBD) | Summarize LSDB contents during adjacency formation |
| 3 | Link-State Request (LSR) | Ask for specific LSAs the router lacks |
| 4 | Link-State Update (LSU) | Carry full LSAs (flooding) |
| 5 | Link-State Acknowledgment (LSAck) | Confirm reliable receipt of LSAs |

#### Hello Parameters and Adjacency Requirements

For two routers to become neighbors on a link, these must match:

- Area ID
- Hello interval and Dead interval
- Subnet and mask (on broadcast/NBMA networks; not checked on point-to-point unnumbered links)
- Authentication type and key
- Stub area flag (Options field)
- Unique Router IDs
- MTU (checked during DBD exchange, causing stalls if mismatched)

Default timers:

| Network Type | Hello | Dead |
| --- | --- | --- |
| Broadcast, Point-to-Point | 10 s | 40 s |
| NBMA, Point-to-Multipoint (non-broadcast) | 30 s | 120 s |

#### Neighbor State Machine

```mermaid
stateDiagram-v2
    [*] --> Down
    Down --> Init: Hello received
    Init --> TwoWay: Own RID seen in neighbor Hello
    TwoWay --> ExStart: Adjacency required
    TwoWay --> TwoWay: Non DR pairs stay 2-Way on broadcast links
    ExStart --> Exchange: Master and slave negotiated
    Exchange --> Loading: DBD done and LSAs missing
    Exchange --> Full: DBD done and nothing missing
    Loading --> Full: LSR and LSU complete
    Full --> Down: Dead timer expires
```

| State | Meaning |
| --- | --- |
| Down | No Hellos received |
| Init | Hello received, but own RID not yet listed in it (one-way) |
| 2-Way | Bidirectional communication confirmed; DR/BDR elected on multi-access links |
| ExStart | Master/slave roles and initial sequence number negotiated |
| Exchange | DBD packets describe LSDB headers |
| Loading | LSRs/LSUs fetch missing or newer LSAs |
| Full | LSDBs synchronized; adjacency complete |

(An additional `Attempt` state applies to NBMA neighbors configured manually.)

#### Network Types, DR, and BDR

| Network Type | DR/BDR? | Typical use |
| --- | --- | --- |
| Broadcast | Yes | Ethernet segments with multiple routers |
| Point-to-Point | No | Router-to-router links, serial, tunnels |
| NBMA | Yes | Frame Relay-style clouds (legacy) |
| Point-to-Multipoint | No | Hub-and-spoke overlays |

On multi-access segments, the **Designated Router (DR)** and **Backup DR (BDR)** reduce adjacency count: every other router (DROther) forms Full adjacency only with the DR and BDR. The election picks the highest interface **priority**, with ties broken by the highest Router ID. Priority 0 means ineligible. Elections are non-preemptive, so a later router with higher priority does not displace an existing DR.

**Industrial guidance:** configure inter-switch L3 links as `ip ospf network point-to-point`. This skips DR/BDR election, forms adjacency faster, and removes a source of unpredictable behavior. Make sure a link is only shared by two routers before doing this.

#### LSA Types

| LSA Type | Name | Originated by | Flooding scope |
| --- | --- | --- | --- |
| 1 | Router LSA | Every router | Within area |
| 2 | Network LSA | DR | Within area |
| 3 | Network Summary LSA | ABR | Between areas |
| 4 | ASBR Summary LSA | ABR | Between areas |
| 5 | AS External LSA | ASBR | Entire domain (except stub areas) |
| 7 | NSSA External LSA | ASBR in NSSA | Within NSSA, converted to Type 5 by ABR |

Route labels in the routing table:

- `O` intra-area
- `O IA` inter-area
- `O E1` / `O E2` external types 1 and 2
- `O N1` / `O N2` NSSA external

External metric types: **E2** (default) keeps a fixed external cost across the domain. **E1** adds the internal path cost to the external cost.

#### Areas and Router Roles

| Role | Definition |
| --- | --- |
| Internal Router | All interfaces in the same area |
| Backbone Router | At least one interface in Area 0 |
| Area Border Router (ABR) | Interfaces in multiple areas; summarizes between them |
| Autonomous System Boundary Router (ASBR) | Redistributes routes from outside OSPF (static, other protocols) |

| Area Type | Blocks | Notes |
| --- | --- | --- |
| Standard / Normal | Nothing | Full LSDB |
| Stub | Type 5 | ABR injects a default route |
| Totally Stubby (Cisco) | Type 3, 4, 5 | Only a default route for external/inter-area |
| NSSA | Type 5 (allows Type 7) | Stub-like area that can contain an ASBR |

[Inference] Many plants run OSPF successfully in a single Area 0 for dozens of routers. Multi-area designs with per-site or per-plant areas become attractive as router counts, LSDB size, or SPF churn grow. Exact thresholds depend on hardware CPU/memory, so evaluate against vendor guidance.

#### Cost and Shortest Path

OSPF's metric is **cost**. A common implementation derives interface cost from bandwidth:

$$C_{\text{interface}} = \max\left(1,\ \left\lfloor \frac{B_{\text{ref}}}{B_{\text{interface}}} \right\rfloor\right)$$

The cost of a path is the sum of outgoing-interface costs along the path:

$$C_{\text{path}} = \sum_{i=1}^{k} C_i$$

The default reference bandwidth on Cisco IOS is 100 Mbps, which makes Fast Ethernet, Gigabit, and 10 Gigabit interfaces all cost 1 and erases path differences. Raise it consistently on every router in the domain.

| Interface Speed | Cost (Bref = 100 Mbps, default) | Cost (Bref = 10,000 Mbps) |
| --- | --- | --- |
| 10 Mbps | 10 | 1000 |
| 100 Mbps | 1 | 100 |
| 1 Gbps | 1 | 10 |
| 10 Gbps | 1 | 1 |

SPF computation with Dijkstra on $V$ nodes and $E$ links has complexity on the order of $O((V + E)\log V)$ with a binary heap, which is negligible for typical plant-sized topologies.

#### Reference Design Topology

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 470" width="760" height="470" role="img" aria-labelledby="t1 d1">
<title id="t1">Industrial OSPF Reference Topology (svg_diagram)</title>
<desc id="d1">Three L3 switches in an OSPF Area 0 triangle with a DMZ firewall using a static route and two cell VLANs.</desc>
<rect width="760" height="470" fill="#ffffff" />
<text x="380" y="24" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Industrial OSPF Reference Topology (svg_diagram)</text>
<rect x="300" y="40" width="160" height="36" rx="6" fill="#eeeeee" stroke="#555555" stroke-width="1.5" />
<text x="380" y="63" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Enterprise IT Network</text>
<line x1="380" y1="76" x2="380" y2="100" stroke="#555555" stroke-width="2" />
<rect x="300" y="100" width="160" height="44" rx="6" fill="#fde8e8" stroke="#b03030" stroke-width="1.5" />
<text x="380" y="119" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">IT/OT DMZ Firewall</text>
<text x="380" y="135" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">10.10.255.2</text>
<rect x="40" y="165" width="680" height="270" rx="12" fill="none" stroke="#1f5fa8" stroke-width="1.5" stroke-dasharray="8 5" />
<text x="56" y="186" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#1f5fa8">OSPF Area 0 (backbone)</text>
<line x1="380" y1="144" x2="380" y2="185" stroke="#b03030" stroke-width="2" stroke-dasharray="4 3" />
<text x="392" y="168" font-family="Arial, sans-serif" font-size="11" fill="#b03030">10.10.255.0/30 static</text>
<rect x="300" y="185" width="160" height="50" rx="6" fill="#e3f0ff" stroke="#1f5fa8" stroke-width="1.5" />
<text x="380" y="207" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Core-1</text>
<text x="380" y="225" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Lo0 10.255.0.1</text>
<rect x="80" y="300" width="160" height="50" rx="6" fill="#e3f0ff" stroke="#1f5fa8" stroke-width="1.5" />
<text x="160" y="322" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Cell-A</text>
<text x="160" y="340" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Lo0 10.255.0.2</text>
<rect x="520" y="300" width="160" height="50" rx="6" fill="#e3f0ff" stroke="#1f5fa8" stroke-width="1.5" />
<text x="600" y="322" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Cell-B</text>
<text x="600" y="340" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Lo0 10.255.0.3</text>
<line x1="320" y1="235" x2="180" y2="300" stroke="#1f5fa8" stroke-width="2.5" />
<line x1="440" y1="235" x2="580" y2="300" stroke="#1f5fa8" stroke-width="2.5" />
<line x1="240" y1="325" x2="520" y2="325" stroke="#1f5fa8" stroke-width="2.5" />
<text x="238" y="262" text-anchor="end" font-family="Arial, sans-serif" font-size="11" fill="#111111">10.10.0.0/30</text>
<text x="522" y="262" text-anchor="start" font-family="Arial, sans-serif" font-size="11" fill="#111111">10.10.0.4/30</text>
<text x="380" y="316" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">10.10.0.8/30</text>
<line x1="160" y1="350" x2="160" y2="385" stroke="#2e7d32" stroke-width="2" />
<line x1="600" y1="350" x2="600" y2="385" stroke="#2e7d32" stroke-width="2" />
<rect x="80" y="385" width="160" height="40" rx="6" fill="#e8f6e8" stroke="#2e7d32" stroke-width="1.5" />
<text x="160" y="402" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">VLAN 20 Cell-A</text>
<text x="160" y="418" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">10.10.20.0/24</text>
<rect x="520" y="385" width="160" height="40" rx="6" fill="#e8f6e8" stroke="#2e7d32" stroke-width="1.5" />
<text x="600" y="402" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">VLAN 30 Cell-B</text>
<text x="600" y="418" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">10.10.30.0/24</text>
<text x="380" y="458" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Solid blue: OSPF point-to-point links. Dashed red: static default route toward the DMZ firewall.</text>
</svg>

#### Addressing Plan

| Purpose | Prefix | Notes |
| --- | --- | --- |
| OT supernet | 10.10.0.0/16 | Single summarizable block |
| Router-to-router links | 10.10.0.0/24 carved into /30s | 10.10.0.0/30, .4/30, .8/30 |
| Cell-A VLANs | 10.10.20.0/24 | Gateway 10.10.20.1 |
| Cell-B VLANs | 10.10.30.0/24 | Gateway 10.10.30.1 |
| DMZ firewall link | 10.10.255.0/30 | Core .1, Firewall .2 |
| Loopbacks / Router IDs | 10.255.0.0/24, /32 each | Stable management and RID source |

**Summarization math:** four contiguous `/24` blocks starting at `10.10.20.0` aggregate into a single `/22` because $2^{24-22} = 4$ and the third octet `20` is divisible by 4 (the aggregate is `10.10.20.0/22`, covering `10.10.20.0` through `10.10.23.255`).

#### OSPF Configuration (Cisco IOS-XE Style)

**Example: Cell-A**



```
hostname Cell-A
ip routing
!
interface Loopback0
 ip address 10.255.0.2 255.255.255.255
 ip ospf 1 area 0
!
interface GigabitEthernet1/0/1
 description To Core-1
 no switchport
 ip address 10.10.0.2 255.255.255.252
 ip ospf 1 area 0
 ip ospf network point-to-point
!
interface GigabitEthernet1/0/2
 description To Cell-B
 no switchport
 ip address 10.10.0.9 255.255.255.252
 ip ospf 1 area 0
 ip ospf network point-to-point
!
vlan 20
 name CELL-A-CONTROL
!
interface Vlan20
 description Cell-A gateway
 ip address 10.10.20.1 255.255.255.0
 ip ospf 1 area 0
!
router ospf 1
 router-id 10.255.0.2
 auto-cost reference-bandwidth 10000
 passive-interface default
 no passive-interface GigabitEthernet1/0/1
 no passive-interface GigabitEthernet1/0/2
```

Key points about this configuration:

- `passive-interface default` stops OSPF Hellos on end-device-facing SVIs, so a rogue device on the cell VLAN cannot form an adjacency. The SVI subnet is still advertised.
- Enabling OSPF per interface (`ip ospf 1 area 0`) is equivalent to a `network` statement but more explicit.
- The legacy form uses `network 10.10.0.0 0.0.255.255 area 0` under `router ospf`.

**Example: Core-1 with default route origination**



```
router ospf 1
 router-id 10.255.0.1
 auto-cost reference-bandwidth 10000
 passive-interface default
 no passive-interface GigabitEthernet1/0/1
 no passive-interface GigabitEthernet1/0/2
 default-information originate
!
ip route 0.0.0.0 0.0.0.0 10.10.255.2
```

`default-information originate` advertises `0.0.0.0/0` as an external Type 2 route, but only if a default route exists in Core-1's own table (add `always` to advertise unconditionally). Because the firewall is not running OSPF, it holds a static return route for `10.10.0.0/16` via `10.10.255.1`.

#### FRRouting on Linux (Industrial Gateway or Edge Router)

Enable the daemon (`ospfd=yes` in `/etc/frr/daemons`), enable IP forwarding (`net.ipv4.ip_forward=1`), then configure through `vtysh`:



```
frr defaults traditional
hostname edge-gw
!
interface eth0
 ip ospf area 0
 ip ospf network point-to-point
!
router ospf
 ospf router-id 10.255.0.9
 auto-cost reference-bandwidth 10000
 passive-interface default
 no passive-interface eth0
 default-information originate
```

#### Authentication

Without authentication, any device able to inject OSPF packets on a link can poison routing.



```
! Modern HMAC-SHA key chain (RFC 5709), platform dependent
key chain OSPF-KEYS
 key 1
  key-string ChangeMe-Str0ng-Key
  cryptographic-algorithm hmac-sha-256
!
interface GigabitEthernet1/0/1
 ip ospf authentication key-chain OSPF-KEYS
```



```
! Legacy MD5 form
interface GigabitEthernet1/0/1
 ip ospf authentication message-digest
 ip ospf message-digest-key 1 md5 ChangeMe-Str0ng-Key
```

OSPFv3 relies on the IPsec AH/ESP framework or on the authentication trailer defined in RFC 7166, depending on platform support.

#### Redistribution

An **ASBR** injects non-OSPF routes (for example, static routes toward a vendor-managed machine network) into OSPF.



```
ip prefix-list MACHINE-NETS seq 10 permit 192.168.100.0/24
!
route-map STATIC-TO-OSPF permit 10
 match ip address prefix-list MACHINE-NETS
!
router ospf 1
 redistribute static subnets route-map STATIC-TO-OSPF
```

Always filter redistribution with a prefix-list or route-map. Uncontrolled redistribution can leak unwanted routes or create loops. The default metric for redistributed routes is platform dependent (commonly 20 on Cisco IOS for non-BGP sources).

#### Summarization



```
! ABR: summarize inter-area routes
router ospf 1
 area 1 range 10.10.20.0 255.255.252.0
!
! ASBR: summarize external routes
router ospf 1
 summary-address 192.168.100.0 255.255.252.0
```

Summarization shrinks LSDBs and hides topology flaps inside an area, but it can mask a failed subnet from remote routers. Pair it with careful design.

#### Convergence Tuning

Total convergence time can be approximated as:

$$T_{\text{conv}} \approx T_{\text{detect}} + T_{\text{LSA}} + T_{\text{SPF}} + T_{\text{FIB}}$$

where $T_{\text{detect}}$ is failure detection, $T_{\text{LSA}}$ is LSA generation and flooding delay, $T_{\text{SPF}}$ is the SPF delay plus computation, and $T_{\text{FIB}}$ is forwarding table programming.

| Mechanism | Purpose | Example |
| --- | --- | --- |
| Loss of carrier | Fastest detection on direct link failure | Automatic on physical link-down |
| BFD (Bidirectional Forwarding Detection) | Sub-second detection for failures that keep the link up (e.g., a failure in an intermediate media converter or L2 ring) | `bfd interval 100 min_rx 100 multiplier 3` plus `ip ospf bfd` |
| Fast hello | Shrinks dead interval | `ip ospf dead-interval minimal hello-multiplier 4` |
| SPF/LSA throttling | Controls reaction vs stability | `timers throttle spf 50 200 5000`, `timers throttle lsa all 0 200 5000`, `timers lsa arrival 100` |

[Inference] Aggressive timers can cause adjacency flapping in electrically noisy environments or on oversubscribed control planes. Validate under realistic load and failure injection before deploying. Without BFD or carrier loss, worst-case detection is the dead interval (40 s with default timers).

#### OSPFv3 (IPv6)

OSPFv3 keeps the OSPFv2 mechanics but is per-link rather than per-subnet, uses link-local addresses for neighbor communication, and moves addressing information into separate LSA types.



```
ipv6 unicast-routing
ipv6 router ospf 1
 router-id 10.255.0.1
!
interface GigabitEthernet1/0/1
 ipv6 enable
 ipv6 ospf 1 area 0
 ipv6 ospf network point-to-point
```

### Gateway Redundancy and ECMP

Dynamic routing protects the router-to-router paths. End devices with a single static gateway still need protection against gateway failure. A First-Hop Redundancy Protocol (FHRP), such as **VRRP** (RFC 5798, vendor-neutral), **HSRP**, or **GLBP**, provides a shared virtual IP address and virtual MAC.

**Example: VRRPv3 on Two Distribution Switches**



```
! Switch 1 (master by priority)
fhrp version vrrp v3
interface Vlan40
 ip address 10.10.40.2 255.255.255.0
 vrrp 40 address-family ipv4
  address 10.10.40.1 primary
  priority 120
  preempt
!
! Switch 2 (backup)
interface Vlan40
 ip address 10.10.40.3 255.255.255.0
 vrrp 40 address-family ipv4
  address 10.10.40.1 primary
  priority 100
```

End devices use `10.10.40.1` as their default gateway. The master-down detection interval is:

$$T_{\text{down}} = 3 \times T_{\text{adv}} + T_{\text{skew}}, \qquad T_{\text{skew}} = \frac{256 - \text{priority}}{256} \times T_{\text{adv}}$$

With a 1-second advertisement interval and priority 100, $T_{\text{skew}} = \frac{156}{256} \approx 0.61$ s, so failover takes roughly 3.6 s unless timers are tuned.

**Equal-Cost Multipath:** when two OSPF paths have equal total cost, both are installed and flows are hashed across them (typically per flow on source/destination address and ports). Per-flow hashing keeps packets of a single connection in order, which matters for protocols sensitive to reordering.

### Real-Time and Multicast Considerations

- **Layer 2 control traffic stays local.** Design VLAN boundaries around PROFINET, EtherCAT, GOOSE, and similar Layer 2 protocols.
- **EtherNet/IP multicast I/O** crossing subnets requires IGMP snooping and an IGMP querier on each VLAN, PIM sparse mode (or PIM-SM with a rendezvous point) between routers, and a device-configured multicast TTL greater than 1.
- **Hop-by-hop latency:** each routed hop adds forwarding latency, which is typically microseconds on hardware-switched L3 platforms but varies widely with platform and features such as ACLs or QoS. [Unverified] Measure it on your hardware.
- **Jitter and QoS:** mark and prioritize control traffic with DSCP and queueing on routed links, because routing alone does not guarantee determinism.
- **Time synchronization:** PTP crosses routers only through boundary or transparent clocks designed for it.
- **Asymmetric routing** is acceptable for stateless forwarding but breaks stateful firewalls that see only one direction of a flow.

### Overlapping Subnets and NAT at Machine Boundaries

Machine builders often ship equipment with fixed addressing (for example, `192.168.1.0/24`). Several identical machines cannot share one routed plant network. A common approach is a 1:1 NAT router at each machine boundary that maps each machine's internal addresses to unique plant-facing addresses.

- Routing then treats the plant-facing mapped prefixes as ordinary subnets.
- Protocols that embed IP addresses in payloads may break under NAT [verify per protocol and vendor].
- Document every mapping, since NAT hides the true addressing from troubleshooting tools.

### Security and Segmentation

- Treat each cell or area as a **zone** and each routed/filtered link as a **conduit**, in line with the IEC 62443 zone and conduit model.
- Apply ACLs or firewall policy at routed boundaries. Permit only required protocols and endpoints (for example, OPC UA from the historian to the PLC subnet, not "any").
- Use `passive-interface` on all end-device-facing interfaces and enable OSPF authentication on every adjacency.
- Filter redistribution and use prefix-lists to prevent accidental route leaks into or out of the OT domain.
- Enable unicast reverse path forwarding (uRPF) on edge interfaces where asymmetric routing is not expected.
- Restrict management plane access (SSH, SNMPv3) with ACLs, and place management on a dedicated VRF or VLAN when supported.
- Disable unused routed ports and services, and shut down unused switch ports.

### Verification and Troubleshooting

**Essential commands (Cisco IOS-XE style)**



```
show ip route
show ip route ospf
show ip ospf
show ip ospf interface brief
show ip ospf neighbor
show ip ospf database
show ip protocols
show ip cef 10.10.30.0
ping 10.10.30.1 source Vlan20
traceroute 10.10.30.50
debug ip ospf adj          ! use cautiously in production
```

FRR equivalents: `vtysh -c "show ip ospf neighbor"`, `vtysh -c "show ip route"`, `vtysh -c "show ip ospf database"`.

**Output (illustrative; exact formatting and costs vary by platform and version)**



```
Core-1# show ip ospf neighbor

Neighbor ID     Pri   State           Dead Time   Address         Interface
10.255.0.2        0   FULL/  -        00:00:33    10.10.0.2       GigabitEthernet1/0/1
10.255.0.3        0   FULL/  -        00:00:35    10.10.0.6       GigabitEthernet1/0/2
```



```
Cell-A# show ip route ospf

Gateway of last resort is 10.10.0.1 to network 0.0.0.0

O*E2  0.0.0.0/0 [110/1] via 10.10.0.1, 00:20:11, GigabitEthernet1/0/1
      10.0.0.0/8 is variably subnetted, 10 subnets, 3 masks
O        10.10.0.4/30 [110/20] via 10.10.0.1, 00:20:11, GigabitEthernet1/0/1
                      [110/20] via 10.10.0.10, 00:20:11, GigabitEthernet1/0/2
O        10.10.30.0/24 [110/20] via 10.10.0.10, 00:20:11, GigabitEthernet1/0/2
O        10.255.0.1/32 [110/11] via 10.10.0.1, 00:20:11, GigabitEthernet1/0/1
O        10.255.0.3/32 [110/11] via 10.10.0.10, 00:20:11, GigabitEthernet1/0/2
```

Reading this table: Cell-A reaches `10.10.30.0/24` through the direct link to Cell-B at cost $10 + 10 = 20$ (outgoing link cost plus the destination SVI cost). The alternative via Core-1 costs $10 + 10 + 10 = 30$, so it is not installed. Prefix `10.10.0.4/30` has two equal-cost paths ($10 + 10 = 20$ each), so both are installed (ECMP).

**Common Neighbor Problems**

| Symptom | Likely Cause | What to Check |
| --- | --- | --- |
| No neighbor shown | Passive interface, ACL blocking protocol 89 or multicast 224.0.0.5, wrong VLAN, interface down | `show ip ospf interface`, ACLs, `show interfaces` |
| Stuck in INIT | One-way communication, authentication mismatch, ACL blocking replies | Unidirectional link, firewall rules, key mismatch |
| Stuck in 2-WAY | Normal for DROther pairs on broadcast; abnormal on a link expected to be point-to-point | Network type consistency, DR priorities |
| Stuck in EXSTART/EXCHANGE | MTU mismatch, duplicate Router IDs | `show ip ospf interface` MTU, RID uniqueness (`ip ospf mtu-ignore` is a workaround, not a fix) |
| Neighbors flap | Dead timer expiry, physical errors, EMI, CPU overload, aggressive timers | Interface error counters, logs, timer values |
| Adjacency up, remote subnet unreachable | Missing return route, firewall policy, subnet not in OSPF, wrong area | `show ip route <prefix>`, `show ip ospf database` |
| Suboptimal or unexpected path | Default reference bandwidth causing equal costs, mismatched costs | `show ip ospf interface` cost values, `auto-cost` on all routers |
| Ping works one way only | Asymmetric routing, missing return route, stateful firewall drop | Traceroute from both ends, firewall logs |
| Route flaps ripple across areas | Missing summarization or unstable link | `area range`, link stability |

**Systematic Troubleshooting Order**

1. Verify Layer 1/2: link state, speed/duplex, VLAN membership, error counters.
2. Verify Layer 3 addressing and the end device's gateway and mask.
3. Confirm the route exists on the router for the destination, and on the return path.
4. Check ACLs/firewalls along the path.
5. For OSPF, check neighbor state, matching parameters, then the LSDB and SPF results.
6. Confirm the application protocol and port are routable and permitted.

### Design Best Practices

- Use a hierarchical, summarizable IP addressing scheme (OT supernet, cell blocks, loopback block).
- Configure explicit Router IDs from loopbacks, and keep them unique and documented.
- Set a common `auto-cost reference-bandwidth` on every OSPF router.
- Use point-to-point network type on router-to-router links, and passive interfaces by default.
- Authenticate all OSPF adjacencies and filter all redistribution.
- Use static routes at stub edges such as the IDMZ, machine boundaries, and single-homed cells. Use OSPF where redundant paths exist.
- Combine floating statics or BFD with tracking where automatic failover is needed.
- Provide FHRP (VRRP/HSRP) for end-device gateways that require redundancy.
- Keep the routed domain as small and simple as the requirements allow. Every extra routed hop is another failure and troubleshooting surface.
- Document routes, VLANs, and zone boundaries, and test failover during commissioning and maintenance windows.

### Practice Exercises

1. **Longest prefix match:** a router holds `10.10.0.0/16`, `10.10.20.0/24`, and `0.0.0.0/0`. Which route forwards a packet to `10.10.20.77`, and which forwards a packet to `10.10.21.5`?
2. **Cost calculation:** with a reference bandwidth of 10,000 Mbps, what is the cost of a 100 Mbps link, and what is the path cost across two 1 Gbps links?
3. **Subnet planning:** how many usable hosts does a `/26` provide, and what is the smallest prefix that aggregates four contiguous `/24` networks starting at `10.10.40.0`?
4. **Fault diagnosis:** two switches show a neighbor stuck in `EXSTART`, and one has an MTU of 9216 while the other has 1500. What is the likely cause and the correct fix?
5. **Design:** a cell has one PLC with a single default gateway, and the cell must survive a failure of either of two distribution switches. Which protocol(s) would you deploy?

**Answers**

1. `10.10.20.0/24` for `10.10.20.77`, and `10.10.0.0/16` for `10.10.21.5`.
2. A 100 Mbps link has cost $\lfloor 10000/100 \rfloor = 100$. Two 1 Gbps links have cost $10 + 10 = 20$.
3. $2^{6} - 2 = 62$ usable hosts. The aggregate is `10.10.40.0/22`, since 40 is divisible by 4.
4. MTU mismatch between neighbors prevents DBD exchange. Align the interface MTUs (preferred), and use `ip ospf mtu-ignore` only as a temporary workaround.
5. A first-hop redundancy protocol (VRRP or HSRP) on the two distribution switches provides a shared virtual gateway, with OSPF between the switches and the core for upstream path redundancy.

**Key Points**

- Routing forwards by longest prefix match first, then administrative distance, then metric.
- Static routes are deterministic and ideal at stub and firewall boundaries. Add tracking or floating routes for failover.
- OSPF builds a synchronized link-state database, runs SPF, and supports fast convergence through areas, BFD, and tuned timers.
- Point-to-point network types, passive interfaces, authentication, and a common reference bandwidth are baseline OSPF hygiene.
- Layer 2-only industrial protocols cannot cross routers, so subnet boundaries must be planned around them.
- Return-path routes, MTU consistency, and firewall policy are the most frequent causes of "it pings one way" and stuck-adjacency problems.

**Conclusion**

Routing in industrial networks balances determinism, availability, and security. Static routes provide simple, predictable forwarding at boundaries, while OSPF provides automatic, fast, loop-free path computation across redundant plant cores. Combined with gateway redundancy, disciplined addressing, authentication, and filtered redistribution, they form a robust Layer 3 foundation for segmented OT architectures.

**Related Topics**

- OSPF multi-area design, stub/NSSA areas, and virtual links
- BGP and routing for multi-site utility and WAN environments
- VRRP, HSRP, and first-hop redundancy design
- Bidirectional Forwarding Detection (BFD) tuning
- IP multicast routing (IGMP, PIM) for EtherNet/IP and PTP
- Layer 2 redundancy protocols (RSTP, MRP, HSR, PRP) and their interaction with Layer 3 convergence
- NAT and 1:1 NAT for machine builders
- IDMZ architecture and firewall policy for IT/OT boundaries
- IEC 62443 zones and conduits
- Route filtering, prefix lists, and route maps
- IPv6 and OSPFv3 in industrial networks