## Plant-Wide Network Topology Options


### Overview

A **network topology** describes how switches, routers, and end devices are interconnected. In an industrial plant, topology is chosen per layer and per zone: the plant-wide backbone, the building or area distribution layer, and the cell/area networks that carry real-time control traffic. The **Purdue Model** (Purdue Enterprise Reference Architecture) groups industrial assets into functional levels from Level 0 (process) to Level 5 (enterprise), with Level 3.5 as the Industrial DMZ added by industry practice. **Cell/Area Zones** are the Level 0 to 2 networks carrying cyclic control traffic. **Zones and conduits**, from ISA/IEC 62443, group assets by shared security requirements and connect them through controlled paths.

Topology determines five properties of the network:

- **Availability:** how many faults the network survives and how fast it recovers.
- **Determinism:** the hop count and latency between devices.
- **Scalability:** how cost and complexity grow as cells, buildings, and devices are added.
- **Maintainability:** how easily a segment can be repaired, extended, or replaced without stopping production.
- **Security enforcement:** where zone boundaries and conduit controls can be placed.

**Key Points**

- Topology choice is a trade-off among cabling cost, fault tolerance, latency, and operational complexity. No single topology fits every layer of a plant.
- The usual plant-wide pattern is **hierarchical**: a redundant core, a distribution layer (often per building or area), and access or cell networks. Each layer can use a different topology.
- **Physical topology** (cables) differs from **logical topology** (forwarding paths after loop-prevention and ring protocols). A physical ring is logically a line while one link is blocked or supervised.
- A topology is only as redundant as its **shared-risk groups** allow. Two fibers in one conduit, or two switches on one power feed, fail together.
- Recovery time must be shorter than the application's connection time-out. For an EtherNet/IP I/O connection, $t_{timeout}=k\cdot\text{RPI}$, where $k$ is the timeout multiplier and RPI the requested packet interval.
- Rings save cabling and give single-fault tolerance, but they raise worst-case hop count and need a ring protocol that every member supports.
- Redundancy upstream cannot fix a single point of failure downstream. A dual-homed access switch is still limited by its own availability.
- Topology and zoning are separate decisions. VLANs and subnets implement zones, but the zone is defined by its security requirements.
- Validate every topology by fault injection (pull links, power-cycle switches) and measure recovery, not by configuration review alone.

### Physical Versus Logical Topology

| Aspect | Physical Topology | Logical Topology |
| --- | --- | --- |
| Definition | How cables, fibers, and devices are actually connected | The paths frames and packets actually take after protocols decide |
| Determined by | Cabling plan, panel and building layout | Spanning tree, ring protocols, routing, VLANs, link aggregation |
| Example | Six switches cabled in a closed loop | One link blocked, so traffic flows along a line of six switches |
| Failure effect | A cable cut removes a physical link | Protocols re-open blocked links and rebuild forwarding paths |
| Documentation need | As-built cable and port records | Protocol state, root or manager roles, blocked-port locations |

A diagram of the physical ring alone misleads troubleshooting. Document which port is blocked, which node is the ring supervisor or manager, and which switch is the spanning-tree root.

### Common Topology Types

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 390" width="760" height="390" role="img" aria-labelledby="topo-title">
<title id="topo-title">Common Industrial Network Topologies (svg_diagram)</title>
<rect width="760" height="390" fill="#ffffff" />
<text x="380" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Common Industrial Network Topologies (svg_diagram)</text>
<rect x="15" y="44" width="235" height="160" rx="6" fill="#f9fafb" stroke="#9ca3af" />
<rect x="262" y="44" width="235" height="160" rx="6" fill="#f9fafb" stroke="#9ca3af" />
<rect x="509" y="44" width="235" height="160" rx="6" fill="#f9fafb" stroke="#9ca3af" />
<rect x="15" y="214" width="235" height="160" rx="6" fill="#f9fafb" stroke="#9ca3af" />
<rect x="262" y="214" width="235" height="160" rx="6" fill="#f9fafb" stroke="#9ca3af" />
<rect x="509" y="214" width="235" height="160" rx="6" fill="#f9fafb" stroke="#9ca3af" />
<text x="132" y="64" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Line (daisy chain)</text>
<line x1="40" y1="130" x2="228" y2="130" stroke="#111111" stroke-width="2" />
<circle cx="40" cy="130" r="10" fill="#dbeafe" stroke="#1e40af" />
<circle cx="87" cy="130" r="10" fill="#dbeafe" stroke="#1e40af" />
<circle cx="134" cy="130" r="10" fill="#dbeafe" stroke="#1e40af" />
<circle cx="181" cy="130" r="10" fill="#dbeafe" stroke="#1e40af" />
<circle cx="228" cy="130" r="10" fill="#dbeafe" stroke="#1e40af" />
<text x="132" y="192" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">A break isolates downstream nodes</text>
<text x="380" y="64" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Star</text>
<line x1="380" y1="135" x2="380" y2="90" stroke="#111111" stroke-width="2" />
<line x1="380" y1="135" x2="325" y2="120" stroke="#111111" stroke-width="2" />
<line x1="380" y1="135" x2="435" y2="120" stroke="#111111" stroke-width="2" />
<line x1="380" y1="135" x2="340" y2="170" stroke="#111111" stroke-width="2" />
<line x1="380" y1="135" x2="420" y2="170" stroke="#111111" stroke-width="2" />
<circle cx="380" cy="135" r="12" fill="#fde68a" stroke="#92400e" />
<circle cx="380" cy="90" r="9" fill="#dbeafe" stroke="#1e40af" />
<circle cx="325" cy="120" r="9" fill="#dbeafe" stroke="#1e40af" />
<circle cx="435" cy="120" r="9" fill="#dbeafe" stroke="#1e40af" />
<circle cx="340" cy="170" r="9" fill="#dbeafe" stroke="#1e40af" />
<circle cx="420" cy="170" r="9" fill="#dbeafe" stroke="#1e40af" />
<text x="380" y="198" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">Central switch is a single point of failure</text>
<text x="626" y="64" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Ring</text>
<polygon points="626,90 661,110 661,150 626,170 591,150 591,110" fill="none" stroke="#111111" stroke-width="2" />
<circle cx="626" cy="90" r="9" fill="#dbeafe" stroke="#1e40af" />
<circle cx="661" cy="110" r="9" fill="#dbeafe" stroke="#1e40af" />
<circle cx="661" cy="150" r="9" fill="#dbeafe" stroke="#1e40af" />
<circle cx="626" cy="170" r="9" fill="#fde68a" stroke="#92400e" />
<circle cx="591" cy="150" r="9" fill="#dbeafe" stroke="#1e40af" />
<circle cx="591" cy="110" r="9" fill="#dbeafe" stroke="#1e40af" />
<text x="626" y="198" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">One link blocked or supervised (manager node shaded)</text>
<text x="132" y="234" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Hierarchical tree</text>
<line x1="132" y1="262" x2="90" y2="298" stroke="#111111" stroke-width="2" />
<line x1="132" y1="262" x2="174" y2="298" stroke="#111111" stroke-width="2" />
<line x1="90" y1="298" x2="62" y2="334" stroke="#111111" stroke-width="2" />
<line x1="90" y1="298" x2="118" y2="334" stroke="#111111" stroke-width="2" />
<line x1="174" y1="298" x2="146" y2="334" stroke="#111111" stroke-width="2" />
<line x1="174" y1="298" x2="202" y2="334" stroke="#111111" stroke-width="2" />
<circle cx="132" cy="262" r="11" fill="#fde68a" stroke="#92400e" />
<circle cx="90" cy="298" r="9" fill="#dcfce7" stroke="#166534" />
<circle cx="174" cy="298" r="9" fill="#dcfce7" stroke="#166534" />
<circle cx="62" cy="334" r="8" fill="#dbeafe" stroke="#1e40af" />
<circle cx="118" cy="334" r="8" fill="#dbeafe" stroke="#1e40af" />
<circle cx="146" cy="334" r="8" fill="#dbeafe" stroke="#1e40af" />
<circle cx="202" cy="334" r="8" fill="#dbeafe" stroke="#1e40af" />
<text x="132" y="362" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">Layered core, distribution, access</text>
<text x="380" y="234" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Partial mesh</text>
<line x1="335" y1="270" x2="425" y2="270" stroke="#111111" stroke-width="2" />
<line x1="335" y1="270" x2="310" y2="325" stroke="#111111" stroke-width="2" />
<line x1="335" y1="270" x2="380" y2="305" stroke="#111111" stroke-width="2" />
<line x1="425" y1="270" x2="380" y2="305" stroke="#111111" stroke-width="2" />
<line x1="425" y1="270" x2="450" y2="325" stroke="#111111" stroke-width="2" />
<line x1="310" y1="325" x2="380" y2="305" stroke="#111111" stroke-width="2" />
<line x1="380" y1="305" x2="450" y2="325" stroke="#111111" stroke-width="2" />
<circle cx="335" cy="270" r="9" fill="#dbeafe" stroke="#1e40af" />
<circle cx="425" cy="270" r="9" fill="#dbeafe" stroke="#1e40af" />
<circle cx="310" cy="325" r="9" fill="#dbeafe" stroke="#1e40af" />
<circle cx="380" cy="305" r="9" fill="#dbeafe" stroke="#1e40af" />
<circle cx="450" cy="325" r="9" fill="#dbeafe" stroke="#1e40af" />
<text x="380" y="362" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">Multiple paths, more cost and complexity</text>
<text x="626" y="234" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Dual-homed star</text>
<line x1="590" y1="266" x2="662" y2="266" stroke="#111111" stroke-width="2" />
<line x1="590" y1="266" x2="548" y2="326" stroke="#111111" stroke-width="2" />
<line x1="590" y1="266" x2="596" y2="326" stroke="#111111" stroke-width="2" />
<line x1="590" y1="266" x2="656" y2="326" stroke="#111111" stroke-width="2" />
<line x1="590" y1="266" x2="704" y2="326" stroke="#111111" stroke-width="2" />
<line x1="662" y1="266" x2="548" y2="326" stroke="#111111" stroke-width="2" />
<line x1="662" y1="266" x2="596" y2="326" stroke="#111111" stroke-width="2" />
<line x1="662" y1="266" x2="656" y2="326" stroke="#111111" stroke-width="2" />
<line x1="662" y1="266" x2="704" y2="326" stroke="#111111" stroke-width="2" />
<circle cx="590" cy="266" r="11" fill="#fde68a" stroke="#92400e" />
<circle cx="662" cy="266" r="11" fill="#fde68a" stroke="#92400e" />
<circle cx="548" cy="326" r="9" fill="#dcfce7" stroke="#166534" />
<circle cx="596" cy="326" r="9" fill="#dcfce7" stroke="#166534" />
<circle cx="656" cy="326" r="9" fill="#dcfce7" stroke="#166534" />
<circle cx="704" cy="326" r="9" fill="#dcfce7" stroke="#166534" />
<text x="626" y="362" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">Two uplinks per access switch</text>
</svg>

#### Characteristics

For $N$ switching nodes:

| Topology | Links | Diameter (max hops) | Fault Tolerance | Typical Industrial Use |
| --- | --- | --- | --- | --- |
| Line (daisy chain) | $N-1$ | $N-1$ | None; any break splits the network | Conveyors, long machines, devices with embedded switches |
| Star | $N-1$ (to a hub) | 2 | Hub failure isolates everything behind it; a leaf link fails alone | Panels, small cells, access layer |
| Ring | $N$ | $\lfloor N/2\rfloor$ when all links forward, up to $N-1$ when one link is blocked | Survives one link or node failure | Production lines, building backbones |
| Tree (hierarchical) | $N-1$ | $2\times$ depth | None without added redundancy | Plant-wide structure |
| Full mesh | $N(N-1)/2$ | 1 | Survives many failures | Small cores only, because link count grows quadratically |
| Partial mesh | Between $N$ and $N(N-1)/2$ | Design-dependent | Depends on connectivity | Large backbones, campus cores |
| Dual-homed star | $2N+1$ (two core switches plus a core link) | 2 | Survives one uplink or one core failure | Distribution and critical cells |
| Parallel (PRP) | Two independent LANs | 1 LAN traversal | Zero recovery time on a LAN failure | Highest-availability cells |

#### Bus and Multidrop Legacy Networks

Serial fieldbuses such as PROFIBUS DP, Modbus RTU on RS-485, and DeviceNet use a **trunk-and-drop or multidrop bus** topology. Brownfield plants still connect these through gateways into the Ethernet backbone. The bus segment remains a single shared medium. Terminate it correctly, limit segment length and node count, and treat each gateway as a boundary where the Ethernet topology ends.

### Hierarchical Plant Network Model

Most plant-wide designs follow a layered structure. The layer names below follow the Cisco/Rockwell Converged Plantwide Ethernet (CPwE) convention, which maps onto the Purdue levels.

| Layer | Purdue Mapping | Role | Typical Equipment |
| --- | --- | --- | --- |
| Core | Level 3 | High-speed backbone, inter-building connectivity | Redundant Layer 3 switches, 10 to 100 Gbps links |
| Distribution | Level 3 boundary | Aggregates cell/area networks, inter-VLAN routing, policy and firewall enforcement | Layer 3 switch pairs, industrial firewalls |
| Access (cell/area) | Levels 0 to 2 | Connects controllers, HMIs, I/O, drives | DIN-rail industrial switches, devices with embedded switches |
| Industrial DMZ | Level 3.5 | Brokered boundary to enterprise IT | Firewalls, jump hosts, replicas |

Small plants often use a **collapsed core**, where one redundant switch pair serves as both core and distribution. Large plants separate the layers.

```mermaid
flowchart TB
    subgraph CORE["Plant core (Level 3)"]
        C1["Core switch 1"]
        C2["Core switch 2"]
    end
    subgraph DIST["Distribution (building or area)"]
        D1["Distribution A"]
        D2["Distribution B"]
    end
    subgraph ACC["Cell/Area zones (Levels 0-2)"]
        R1["Cell 1: ring"]
        S1["Cell 2: dual-homed star"]
        L1["Cell 3: linear, single-homed"]
    end
    C1 --- C2
    D1 --- D2
    C1 --- D1
    C1 --- D2
    C2 --- D1
    C2 --- D2
    D1 --- R1
    D2 --- R1
    D1 --- S1
    D2 --- S1
    D1 --- L1
```

### Plant-Wide Backbone Patterns

| Pattern | Description | Strengths | Limitations | Typical Scale |
| --- | --- | --- | --- | --- |
| Collapsed core (two-tier) | One redundant switch pair acts as core and distribution; access switches dual-home to it | Simple, fewer devices, easy to operate | The pair is a concentration point; port count limits growth | Single building or small plant |
| Three-tier | Separate core, distribution, and access | Scales to many buildings, clean fault domains | More devices, cost, and configuration | Large or multi-building plants |
| Redundant (dual) star | Each distribution switch dual-homed to two core switches | Fast failover, predictable hop count, simple troubleshooting | More ports and fiber | Most mid-to-large plants |
| Ring backbone | Distribution switches in a fiber ring (Layer 2 ring protocol or Layer 3 routed ring) | Low fiber cost across long distances, single-fault tolerance | Longer worst-case paths, ring size limits, protocol dependence | Campus-style plants, utilities, pipelines |
| Ring-of-rings | Sub-rings attach to a main ring through interconnect nodes | Scales ring designs, contains faults in sub-rings | Interconnection complexity, protocol interoperability | Large sites with many areas |
| Partial mesh | Selected extra links between distribution or core nodes | Multiple paths, load sharing with routing | Needs routing or advanced loop prevention, harder to reason about | Large backbones |
| Spine-leaf | Every leaf connects to every spine | Uniform two-hop paths, equal-cost multipath | Overkill for typical control traffic | Virtualized Level 3, plant data centers |
| Hybrid | Different topologies per layer (dual star core, rings in cells) | Matches each layer's needs | Requires clear documentation | Most real plants |

```mermaid
flowchart LR
    subgraph MAIN["Backbone ring (fiber, Layer 2 or Layer 3)"]
        B1["Building A core"]
        B2["Building B distribution"]
        B3["Building C distribution"]
        B4["Building D distribution"]
    end
    subgraph SUBB["Sub-ring in Building B"]
        SB1["Cell switch B1"]
        SB2["Cell switch B2"]
        SB3["Cell switch B3"]
    end
    B1 --- B2
    B2 --- B3
    B3 --- B4
    B4 --- B1
    B2 --- SB1
    SB1 --- SB2
    SB2 --- SB3
    SB3 --- B2
```

#### Selection Flow

```mermaid
flowchart TD
    A["Define zones, availability, timing, and growth"] --> B{"Many buildings or long distances?"}
    B -- "Yes" --> C["Fiber backbone: dual star or ring-of-rings with diverse paths"]
    B -- "No" --> D["Collapsed core: redundant distribution pair"]
    C --> E{"Must cell I/O continue after a single fault?"}
    D --> E
    E -- "No" --> F["Star or linear; accept reconnect time"]
    E -- "Yes" --> G{"Is zero recovery time required?"}
    G -- "Yes" --> H["PRP or HSR"]
    G -- "No" --> I["Ring (DLR, MRP, REP) or dual-homed star, recovery below I/O timeout"]
    F --> J["Validate with fault injection"]
    H --> J
    I --> J
```

#### Mapping Topology to Zones

| Zone or Layer | Common Topology | Reason |
| --- | --- | --- |
| Plant core | Redundant pair, dual star to distribution | Few devices, high availability, simple failure domains |
| Distribution per building | Redundant pair, dual-homed to core over diverse fiber | Fault isolation per building |
| Site operations (Level 3) servers | Redundant star, hypervisor cluster with redundant uplinks | Servers dual-attach to two switches |
| Cell/Area (control) | Star, linear, or ring; PRP for the most critical | Matched to I/O timing and cabling constraints |
| Safety systems | Same black-channel network, with recovery below the safety connection time-out | Safety layers detect errors; the network affects availability, not integrity |
| Industrial DMZ | Dual-firewall or HA firewall pair with isolated services | Strong, auditable boundary |
| Remote sites | Dual-path WAN or hub-and-spoke with a backup path | Distance and carrier dependence |

### Redundancy Mechanisms

Recovery behavior depends on vendor, firmware, topology size, and where the fault occurs, so the figures below are typical ranges to confirm by test.

| Mechanism | Standard or Origin | Applies To | Typical Recovery Behavior |
| --- | --- | --- | --- |
| STP (classic) | IEEE 802.1D | Any bridged topology | Tens of seconds; default timers assume a diameter of up to 7 bridges |
| RSTP | IEEE 802.1D-2004 (formerly 802.1w) | Any bridged topology | Often hundreds of milliseconds to seconds, depending on topology and fault location |
| MSTP | IEEE 802.1Q | Multiple VLAN groups | Similar to RSTP, with per-instance trees |
| Link aggregation (LACP) | IEEE 802.1AX | Parallel links between two devices (or a virtual pair) | Physical link loss detected quickly; LACP time-out detection is slower |
| MRP | IEC 62439-2 | Ring | Configurable profiles (for example 500, 200, 30, 10 ms) |
| DLR | ODVA, for EtherNet/IP | Ring of embedded-switch devices | Typically low milliseconds; ring size limits apply (commonly cited as 50 nodes) |
| REP | Cisco, proprietary | Switch rings and segments | Typically tens of milliseconds, platform-dependent |
| ERPS | ITU-T G.8032 | Ethernet rings | Designed for tens-of-milliseconds recovery [Unverified: confirm per vendor] |
| PRP | IEC 62439-3 | Two independent LANs | Zero recovery time |
| HSR | IEC 62439-3 | Ring with frame duplication in both directions | Zero recovery time |
| FHRP (HSRP, VRRP) | Cisco HSRP; RFC 5798 (VRRP) | Default gateway redundancy | Seconds with defaults; sub-second with tuned timers |
| Routing with BFD | OSPF (RFC 2328) and BFD (RFC 5880) | Layer 3 rings and meshes | Sub-second with tuned detection |

Interoperability notes:

- Ring protocols such as DLR, MRP, and REP generally do not interoperate with one another on one ring. Choose one per ring and connect different ring types through a Layer 3 boundary or a certified interconnect method.
- A redundant ring that attaches to a spanning-tree network needs a defined interworking method, so the two protocols do not fight over the same links.
- PRP and HSR can be combined through RedBox devices. Devices with a single network port attach to a PRP network through a RedBox.

#### Recovery Versus Application Time-Out

For a cyclic I/O connection with requested packet interval RPI and timeout multiplier $k$:

$$t_{timeout}=k\cdot\text{RPI}$$

A fault is transparent to the application only if

$$t_{rec}+t_{margin}<k\cdot\text{RPI}$$

For an RPI of 4 ms and $k=4$, the time-out is 16 ms. A ring protocol that recovers in 10 ms meets this budget. An RSTP network recovering in a second does not. [Inference] Whether a particular fault stays inside the budget depends on where the fault occurs and on device behavior, so verify by fault injection.

### Layer 2 and Layer 3 Design Choices

| Topic | Guidance |
| --- | --- |
| Layer 2 domain size | Keep control VLANs small. A /24 or smaller is a common limit, and fewer devices where update rates are aggressive [Inference: confirm with controller and switch sizing guides] |
| Routed boundary | Route between cells and the plant core at the distribution layer. Routing contains broadcasts and multicast and provides an enforcement point |
| Routed access | Making each access switch a Layer 3 device removes spanning tree from uplinks, but needs more addressing and routing design |
| Layer 2 protocols | PROFINET RT and DCP use a non-routable Layer 2 Ethertype (0x8892), so their devices must share a Layer 2 domain |
| Gateway redundancy | Use HSRP, VRRP, or equivalent on distribution pairs, or a platform-specific virtual switch pair that presents one logical gateway |
| Multicast | Enable IGMP snooping with a querier on VLANs carrying multicast I/O. Routing multicast across cells requires multicast routing and device TTL settings that allow it |
| Spanning tree roots | Set the root and backup root deliberately on the distribution pair, and protect edge ports with BPDU guard |
| Loop avoidance | Remove loops from the physical design where possible, or protect them with a ring protocol or spanning tree. Unmanaged switches in a loop can cause broadcast storms |

An illustrative IOS-style fragment for one switch of a distribution pair. Commands and defaults vary by platform and software release, and the second switch would mirror it with secondary priorities.

```text
spanning-tree mode rapid-pvst
spanning-tree vlan 101,110 priority 4096
!
interface Port-channel1
 description L2 bundle to Distribution B
 switchport mode trunk
!
interface GigabitEthernet1/0/1
 description Routed uplink to Core 1
 no switchport
 ip address 10.0.0.2 255.255.255.252
!
interface Vlan101
 description CELL1-CTRL gateway
 ip address 10.30.101.2 255.255.255.0
 standby version 2
 standby 101 ip 10.30.101.1
 standby 101 priority 110
 standby 101 preempt
```

### Physical Design Considerations

#### Path Diversity and Shared Risk

Redundant links protect against failure only when the paths fail independently. Check these **shared-risk** conditions:

- Both ring directions or both uplinks in the same conduit, cable tray, or trench.
- Redundant switches on the same power feed, UPS, or breaker.
- Redundant devices in the same cabinet exposed to the same heat, water, or physical hazard.
- A common firmware version across redundant devices, which can share a defect.
- A shared management or authentication dependency.

Route redundant fibers along different physical paths and enter buildings at different points where the site allows it.

#### Media and Distance

| Medium | Typical Reach (confirm with the transceiver or cable datasheet) | Use |
| --- | --- | --- |
| Copper twisted pair (100BASE-TX, 1000BASE-T) | 100 m channel | Inside panels and cells |
| Multimode fiber | Up to about 2 km at 100 Mbps, about 550 m at 1 Gbps (SX), about 300 to 400 m at 10 Gbps on OM3/OM4 | Between panels, short building runs |
| Single-mode fiber | 10 km or more, transceiver-dependent | Between buildings and across the site |
| Wireless backhaul | Line-of-sight, link-budget dependent | Temporary or hard-to-cable links, with the tail-latency limits of radio |

Use fiber between buildings to avoid ground-potential differences and lightning-induced surges. Use industrial-rated cable and connectors (M12 in washdown or vibration areas) where the environment demands it.

#### Environment and Power

Select switches for temperature range, vibration, humidity, and ingress protection. Provide redundant power inputs on DIN-rail switches, feed redundant devices from separate sources where possible, and size PoE budgets for cameras and access points.

### Quantitative Perspective

#### Link Count and Cost Growth

For $N$ switches, a line or tree needs $N-1$ links, a ring $N$ links, a dual-homed star with $N$ access switches $2N+1$ links (including one core link), and a full mesh

$$L_{mesh}=\frac{N(N-1)}{2}$$

For $N=24$ cell switches, a ring uses 24 links and a full mesh 276. Link count multiplies fiber, transceivers, ports, and configuration effort, which is why full mesh is limited to small cores.

#### Edge Connectivity and Fault Tolerance

A topology survives any $k-1$ simultaneous link failures if its edge connectivity is at least $k$. A line and a star have edge connectivity 1, a ring has 2, and a dual-homed star has 2 for access switches. Node connectivity matters separately. A star dies with its hub, whereas a ring tolerates one node failure.

#### Availability

For elements in series with availabilities $a_i$, and for $n$ independent parallel paths each with availability $a$:

$$A_{series}=\prod_{i}a_i,\qquad A_{par}=1-(1-a)^n$$

**Example**

Switch availability $a_s=0.9999$ and a single-uplink path availability $a_u=0.9995$ are assumed for illustration.

- A device behind 10 switches in a daisy chain needs all 10 up: $0.9999^{10}\approx0.99900$, about 8.8 hours of downtime per year (8,766 hours per year).
- A single-homed access switch: $0.9999\times0.9995\approx0.99940$, about 5.3 hours per year.
- A dual-homed access switch: $0.9999\times\left[1-(1-0.9995)^2\right]=0.9999\times0.99999975\approx0.99990$, about 53 minutes per year.

The dual-homed result is limited almost entirely by the access switch itself. Upstream redundancy cannot repair a single point of failure at the edge. [Inference] These figures assume independent failures. Shared power, shared conduits, and common firmware defects reduce the real benefit.

#### Second Fault During Repair

For a ring, the main residual risk is a second fault while the first is being repaired. To first order, for $n$ other critical elements with mean time between failures $\text{MTBF}$ and mean time to repair $\text{MTTR}$:

$$P_{2nd}\approx n\cdot\frac{\text{MTTR}}{\text{MTBF}}$$

For $n=11$, $\text{MTBF}=200{,}000$ h, and $\text{MTTR}=8$ h, $P_{2nd}\approx4.4\times10^{-4}$ per first failure. This approximation holds when $\text{MTTR}\ll\text{MTBF}$ and failures are independent. Faster repair, spare switches on site, and monitoring that detects the first fault directly reduce this risk.

#### Hop Count and Latency

Per-hop latency for a store-and-forward switch is

$$t_{hop}=\frac{8S}{R}+t_{fwd}+t_{q}$$

where $S$ is the frame size in bytes, $R$ the link rate, $t_{fwd}$ the forwarding delay, and $t_q$ the queuing delay. Worst-case queuing without frame preemption is one maximum-size lower-priority frame already in transmission.

In a ring where one link is blocked (as in DLR, MRP, and REP operation), traffic flows along a logical line, so the worst-case path between two ring members is $N-1$ hops, not $\lfloor N/2\rfloor$.

**Example**

A 128-byte frame crosses the longest path of a 12-switch ring (11 hops) at 100 Mbps, with an assumed $t_{fwd}=5\ \mu s$ and worst-case queuing behind one 1,500-byte frame at every hop:

- Serialization: $8\cdot128/10^8=10.24\ \mu s$
- Queuing: $8\cdot1500/10^8=120\ \mu s$
- Per hop: $10.24+5+120=135.24\ \mu s$
- Eleven hops: $11\times135.24=1{,}487.6\ \mu s\approx1.49$ ms

At 1 Gbps the per-hop value falls to 18.02 µs and the 11-hop total to about 0.198 ms. The queuing term assumes the worst case at every hop at once, which is pessimistic. Strict-priority queuing for control traffic reduces it.

#### Oversubscription

$$\text{OSR}=\frac{\sum_{i}R_{edge,i}}{R_{uplink}}$$

A distribution switch terminating eight 1 Gbps cell uplinks with two 10 Gbps core links has $\text{OSR}=8/20=0.4{:}1$. Enterprise networks commonly accept much higher ratios. Control traffic has low average utilization, but multicast flooding, video, or bulk transfers can change that quickly [Inference].

#### Topology Metrics Script

The script below builds five 8-node topologies and computes link count, diameter, and whether the network survives any single link or node failure, using breadth-first search.

```python
from collections import deque
from itertools import combinations

def adjacency(nodes, edges, skip_edge=None, skip_node=None):
    adj = {n: set() for n in nodes if n != skip_node}
    for a, b in edges:
        if skip_edge is not None and {a, b} == set(skip_edge):
            continue
        if a == skip_node or b == skip_node:
            continue
        adj[a].add(b)
        adj[b].add(a)
    return adj

def diameter(adj):
    best = 0
    for src in adj:
        dist = {src: 0}
        queue = deque([src])
        while queue:
            u = queue.popleft()
            for v in adj[u]:
                if v not in dist:
                    dist[v] = dist[u] + 1
                    queue.append(v)
        if len(dist) != len(adj):
            return None                       # disconnected
        best = max(best, max(dist.values()))
    return best

def analyze(name, nodes, edges):
    d0 = diameter(adjacency(nodes, edges))
    worst, link_safe = d0, True
    for e in edges:
        d = diameter(adjacency(nodes, edges, skip_edge=e))
        if d is None:
            link_safe = False
        else:
            worst = max(worst, d)
    node_safe = all(diameter(adjacency(nodes, edges, skip_node=n)) is not None
                    for n in nodes)
    after = str(worst) if link_safe else "disconnected"
    print(f"{name}: links={len(edges)}, diameter={d0}, "
          f"survives any link loss={'yes' if link_safe else 'no'}, "
          f"worst diameter after link loss={after}, "
          f"survives any node loss={'yes' if node_safe else 'no'}")

N = 8
nodes = list(range(N))
line = [(i, i + 1) for i in range(N - 1)]
star = [(0, i) for i in range(1, N)]
ring = line + [(N - 1, 0)]
mesh = list(combinations(nodes, 2))
access = [f"A{i}" for i in range(1, 7)]
dual_nodes = ["C1", "C2"] + access
dual = [("C1", "C2")] + [(a, c) for a in access for c in ("C1", "C2")]

analyze("Line (8 nodes)", nodes, line)
analyze("Star (hub + 7 leaves)", nodes, star)
analyze("Ring (8 nodes)", nodes, ring)
analyze("Full mesh (8 nodes)", nodes, mesh)
analyze("Dual-homed star (2 core, 6 access)", dual_nodes, dual)
```

**Output**

```text
Line (8 nodes): links=7, diameter=7, survives any link loss=no, worst diameter after link loss=disconnected, survives any node loss=no
Star (hub + 7 leaves): links=7, diameter=2, survives any link loss=no, worst diameter after link loss=disconnected, survives any node loss=no
Ring (8 nodes): links=8, diameter=4, survives any link loss=yes, worst diameter after link loss=7, survives any node loss=yes
Full mesh (8 nodes): links=28, diameter=1, survives any link loss=yes, worst diameter after link loss=2, survives any node loss=yes
Dual-homed star (2 core, 6 access): links=13, diameter=2, survives any link loss=yes, worst diameter after link loss=2, survives any node loss=yes
```

The comparison shows the trade-off. The ring buys single-fault tolerance for one extra link, but after a failure its diameter grows from 4 to 7. The dual-homed star reaches the same fault tolerance with a diameter of 2 before and after failure, at the cost of more links (13 against 8) and more switch ports.

#### Ring Latency Script

```python
def per_hop_us(link_mbps, frame_bytes=128, fwd_us=5.0, blocker_bytes=1500):
    ser = frame_bytes * 8 / link_mbps           # microseconds
    queue = blocker_bytes * 8 / link_mbps
    return ser + fwd_us + queue

for rate in (100, 1000):
    hop = per_hop_us(rate)
    for n in (6, 12, 24):
        hops = n - 1                            # one link blocked: logical line
        print(f"{rate:>4} Mbps, ring of {n:>2} switches: {hops} hops, "
              f"worst case {hops * hop:.1f} us")
```

**Output**

```text
 100 Mbps, ring of  6 switches: 5 hops, worst case 676.2 us
 100 Mbps, ring of 12 switches: 11 hops, worst case 1487.6 us
 100 Mbps, ring of 24 switches: 23 hops, worst case 3110.5 us
1000 Mbps, ring of  6 switches: 5 hops, worst case 90.1 us
1000 Mbps, ring of 12 switches: 11 hops, worst case 198.3 us
1000 Mbps, ring of 24 switches: 23 hops, worst case 414.6 us
```

The forwarding delay (5 µs) and the worst-case queuing at every hop are assumptions. Ring size, link speed, and queuing policy together decide whether tight control loops can span a ring or should stay within a few hops.

### Design Example: Three-Building Plant

**Example**

A plant has a main production building A (14 cells) and two satellite buildings: B (packaging, 8 cells) and C (utilities and warehouse, 4 cells). The control room and server room are in A. The risk assessment requires single-fault tolerance on every backbone path and zero-interruption recovery only for two critical cells in A.

| Layer | Design Choice |
| --- | --- |
| Core | Two Layer 3 switches in the control room, joined by a 2-link bundle; also the distribution layer for building A |
| Building B and C distribution | A redundant pair per building, each switch with one 10 Gbps single-mode uplink to each core switch over physically separate fiber routes |
| Cells (standard) | Switch rings using one ring protocol per ring (supported by the cell switches), each ring dual-uplinked to the local distribution pair; ring size capped at 20 switches |
| Cells (critical) | PRP with two independent LANs, devices attached through RedBoxes where needed |
| Gateway redundancy | HSRP or equivalent on the distribution pairs |
| Server and DMZ | Servers dual-attached to two switches; Industrial DMZ firewall pair between the core and the enterprise network |
| Monitoring | Passive OT-aware sensors on core uplinks, link-state and ring-state alerts to the OT monitoring platform |

Derived figures:

- Cell uplinks: building A has $14\times2=28$ uplinks, and buildings B and C have $(8+4)\times2=24$ uplinks to their distribution pairs.
- Distribution uplinks: 4 distribution switches $\times$ 2 core uplinks $=8$.
- Interconnects: 1 core-to-core bundle and 2 distribution-pair interlinks, for 3.
- Total inter-switch trunk links, excluding in-ring links: $28+24+8+3=63$.
- Oversubscription at a satellite distribution switch: eight 1 Gbps cell uplinks into two 10 Gbps core links gives $8/20=0.4{:}1$.

Required validation: cut each fiber route (and both routes' shared segments) and confirm the second route carries the load; power-cycle each core and distribution switch; break every ring link and record I/O connection status and recovery time.

### Security and Topology

Topology decides where zone boundaries and conduit controls can sit.

| Topology Feature | Security Implication |
| --- | --- |
| Distribution pair as routed boundary | Natural enforcement point for ACLs or industrial firewalls between cells and the plant core |
| Flat Layer 2 across many cells | A compromise in one cell can reach every other, so segment into smaller domains |
| Shared rings across zones | Several zones on one ring share the physical path, so VLANs and boundary controls must enforce separation |
| Redundant paths | Increase the number of conduits to document and monitor |
| Dual-homed hosts | A host connected to two networks creates an uncontrolled conduit |
| Management network | Keep switch management on a dedicated VLAN or out-of-band network, reachable only through controlled paths |
| Industrial DMZ | Placed at the plant core boundary so no IT-to-OT path bypasses it |

Treat each zone's topology as part of its security design. Document every physical path, including serial links, wireless, and removable media routes, as a potential conduit.

### Commissioning and Validation

1. **Baseline documentation:** record physical topology, logical topology (blocked ports, ring managers, STP roots), and the VLAN and addressing plan.
2. **Configuration audit:** confirm ring protocol roles, STP priorities, FHRP priorities, IGMP querier election, and trunk allowed lists.
3. **Fault injection:** disconnect each link and power-cycle each switch in turn while recording recovery time and application connection status.
4. **Path diversity check:** trace redundant fibers and power feeds physically and confirm they do not share a conduit or breaker.
5. **Load test:** measure utilization, queue drops, and latency under peak and bulk-transfer conditions.
6. **Failover repetition:** repeat each failure several times, because recovery time varies with timing and fault location.
7. **Recovery procedure test:** replace a failed switch with a spare and verify configuration restore time.
8. **Documentation:** retain as-built diagrams, test records, and recovery procedures.

### Troubleshooting Guide

| Symptom | Likely Cause | What to Check |
| --- | --- | --- |
| I/O connections fault when a ring link breaks | Ring recovery exceeds the connection time-out | Ring protocol timers, RPI and timeout multiplier, fault-injection results |
| Broadcast storm after adding a switch | Unintended loop or unmanaged switch | Port counters, loop locations, spanning-tree state |
| Slow convergence after failover | Spanning tree timers or large diameter | Root placement, RSTP settings, diameter |
| Traffic takes an unexpected path | Wrong STP root or blocked port placement | Root bridge, port roles, path cost |
| Intermittent loss after a period of stable operation | IGMP snooping entries aging out | Querier presence and election |
| Both redundant paths fail together | Shared risk (conduit, power, firmware defect) | Physical routes, power feeds, software versions |
| Routed failover is slow | Missing fast failure detection | BFD or tuned routing timers, FHRP timers |
| Ring will not form | Mixed protocols or wrong manager role | Ring state on every node, supervisor count |

Useful tools: switch counters (errors, drops, discards), topology-change notifications, SPAN or TAP captures analyzed with industrial protocol dissectors, and passive OT-aware network monitoring.

### Common Pitfalls

- Treating a physical ring diagram as the forwarding topology and ignoring which link is blocked.
- Redundant links that share a conduit, power feed, or switch, so a single event defeats the redundancy.
- Choosing RSTP for a cell whose connection time-out is shorter than the convergence time.
- Making rings too large for the protocol's supported node count or for the latency budget.
- Running different ring protocols on one ring without an interoperability test.
- One large flat Layer 2 domain that spans many cells and buildings.
- A single distribution switch for a critical area because the redundant pair was cut for cost.
- Unmanaged switches that bypass monitoring, QoS, and loop prevention.
- Failing to document the spanning-tree root and backup root, so a replaced switch with a low priority takes over as root.
- Daisy-chaining critical devices without a redundant path.
- Reviewing configuration without testing failure behavior.
- Allowing growth without a topology review, so cells attach ad hoc to whatever port is free.

### Modern Adaptations

- **Time-Sensitive Networking (TSN):** IEEE 802.1 TSN standards aim to carry deterministic and standard traffic over one converged network. Support in field devices varies by vendor, and topology still limits achievable latency.
- **Ethernet-APL and single-pair Ethernet:** These extend Ethernet toward field instruments in process plants and change Level 0 connectivity, typically as a star of field switches.
- **Virtualization and edge computing:** Virtualized Level 3 workloads favor redundant star or spine-leaf data center networks with dual-attached hosts.
- **Wireless and private 5G:** Radio links can serve as backhaul or as the access network for mobile equipment. Treat each as its own zone, and design for the radio link's tail latency.
- **Software-defined and zero trust approaches:** Micro-segmentation can be layered onto the topology, with device capability and determinism limiting what can be applied inline.
- **Centralized management and automation:** Template-based configuration, topology discovery, and drift detection reduce the risk of configuration errors on large networks.

### Standards and References

- IEEE 802.1D (bridging, including RSTP) and IEEE 802.1Q (VLANs and MSTP); IEEE 802.1AX (link aggregation); IEEE 802.1 TSN standards
- IEC 62439-1, 62439-2 (MRP), and 62439-3 (PRP and HSR): high-availability automation networks
- ODVA EtherNet/IP and CIP specifications, including Device Level Ring (DLR)
- ITU-T G.8032 (Ethernet ring protection switching)
- RFC 2328 (OSPF), RFC 5798 (VRRP), RFC 5880 (BFD)
- IEC 61918 (installation of communication networks in industrial premises) and ISO/IEC 11801-3 (generic cabling for industrial premises)
- IEC 61784-2 (real-time Ethernet profiles)
- ISA/IEC 62443-3-2 and 62443-3-3 (zones, conduits, and system security requirements)
- NIST SP 800-82 Rev. 3, *Guide to Operational Technology (OT) Security*
- Cisco/Rockwell Converged Plantwide Ethernet (CPwE) design and implementation guides

**Conclusion**

Plant-wide network topology is a layered design problem. The core and distribution layers favor redundant pairs, dual-homed uplinks, and routed boundaries, because they give predictable paths and clear fault domains. Cell and area networks use stars, lines, rings, or parallel networks according to how fast recovery must be relative to the application's connection time-out. The decisions that matter most are the ones that can be calculated: link counts, hop-limited latency, availability with shared risks included, and recovery time against the I/O time-out. Physical diversity decides whether redundancy is real, and fault-injection testing decides whether the design behaves as documented. Zone boundaries, the Industrial DMZ, and conduit controls should be placed at points the topology naturally provides, so that resilience and security reinforce each other.

**Related Topics**

- Purdue Model and Zone-and-Conduit Architecture
- Cell/Area Zone design
- Industrial DMZ design
- Device Level Ring, MRP, REP, PRP, and HSR in depth
- Spanning tree design for industrial networks
- Layer 3 routing and first-hop redundancy for OT networks
- Fiber backbone design and physical path diversity
- Network availability modeling and MTBF/MTTR analysis
- Time-Sensitive Networking for converged industrial networks
- Industrial wireless backhaul and private 5G
- OT network monitoring and topology discovery
- Commissioning, testing, and documentation of industrial networks