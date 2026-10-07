## Converged Plantwide Ethernet Reference Architectures


### Overview

**Converged Plantwide Ethernet (CPwE)** is a family of jointly developed reference architectures from **Rockwell Automation** and **Cisco**, with physical-infrastructure contributions from **Panduit**. It describes how to design, deploy, secure, and operate a single, standards-based Ethernet/IP network that carries both Industrial Automation and Control System (IACS) traffic and enterprise IT traffic. "Converged" means that control, safety, motion, voice, video, wireless, and business data share one managed network infrastructure, separated by segmentation, QoS, and security policy rather than by separate physical networks.

CPwE is a design methodology and a set of validated designs, not a protocol. It is published as:

- **Cisco Validated Designs (CVDs)**, lab-tested for functionality, resiliency, and performance.
- **Rockwell Automation Design and Implementation Guides (DIGs)** and **Reference Architectures**, which give step-by-step configuration for specific product versions.
- **Application and physical-infrastructure guides**, which cover cabling, enclosures, grounding, and cable management.

**Key Points**

- CPwE maps the **Purdue / ISA-95** functional hierarchy and the **IEC 62443** zones-and-conduits model onto a concrete hierarchical Ethernet design (core, distribution, access) with an **Industrial DMZ**.
- The primary protocol focus is **EtherNet/IP** (the Common Industrial Protocol, CIP, over standard Ethernet/IP/TCP/UDP). The same network principles apply to other Ethernet-based protocols such as PROFINET, Modbus/TCP, OPC UA, and MQTT, although validated guidance is most extensive for EtherNet/IP.
- Typical design pillars are segmentation (VLANs and routing), resiliency (ring and redundant-star topologies), multicast control (IGMP snooping and querier), QoS (DSCP-based prioritization), time synchronization (IEEE 1588 PTP), network security (defense-in-depth), and network management and visibility.
- Product names, software versions, feature support, and test results change between CVD/DIG releases. Treat the platform specifics here as representative, and confirm them against the current published guides and release notes.

---

### Origins, Scope, and Document Family

CPwE emerged from the need to run controllers, drives, I/O, HMIs, servers, and enterprise applications on the same Ethernet technology without compromising the determinism and availability that plant operations require. The architecture is validated with Rockwell Automation Logix controllers and FactoryTalk software on Cisco Catalyst and Industrial Ethernet switches, Rockwell Stratix switches (which are built on Cisco technology), Cisco firewalls and identity services, and Cisco wireless products.

#### Representative Guide Topics

Titles, numbering, and revision dates vary. The Rockwell Automation Literature Library and the Cisco Design Zone for industry solutions are the authoritative indexes.

| Guide Theme | Typical Coverage |
| --- | --- |
| **Design Considerations / Architecture Overview** | Zones, topologies, hierarchy, design principles, sizing |
| **Resilient Network Design** | Redundant star, ring (REP, DLR, MSTP), EtherChannel, Flex Links, HSRP, convergence testing |
| **Network Security Frameworks** | Defense-in-depth, Industrial Zone firewalls, Industrial DMZ, policy and segmentation |
| **Identity Services** | 802.1X, MAC Authentication Bypass, Cisco ISE, TrustSec-style segmentation |
| **Network Address Translation (NAT)** | OEM and machine-builder integration, 1:1 NAT, overlapping address spaces |
| **Time Distribution** | PTP / CIP Sync, boundary and transparent clocks, grandmaster placement |
| **Wireless** | Unified and autonomous WLAN, workgroup bridges, mobile and backhaul use cases |
| **Industrial Data Center** | Virtualized and converged server infrastructure for FactoryTalk and historian services |
| **Parallel / Zero-Recovery Redundancy** | PRP and HSR (IEC 62439-3) for zero-loss failover |
| **Software-Defined Access for Industrial** | Fabric-based segmentation and automation for industrial networks |
| **Physical Infrastructure** | Cabling, connectors, zone enclosures, grounding and bonding, thermal management |
| **High-Speed Backbones** | 10, 40, and 100 Gigabit Ethernet in the Industrial Zone |

---

### Architectural Foundations

#### Purdue / ISA-95 Reference Model

The **Purdue Enterprise Reference Architecture** (as used with ISA-95) divides an industrial enterprise into functional levels:

| Level | Name | Examples |
| --- | --- | --- |
| 0 | Process | Sensors, actuators, drives, field devices |
| 1 | Basic Control | PLCs, RTUs, safety controllers |
| 2 | Area Supervisory Control | HMIs, local SCADA, engineering stations |
| 3 | Site Operations and Control | Historians, batch servers, MES connectors, asset and patch servers |
| 3.5 | Industrial DMZ | Brokered services between IT and OT |
| 4 | Site Business Planning and Logistics | Site IT services, ERP interfaces |
| 5 | Enterprise | Corporate data center, cloud, enterprise applications |

#### CPwE Zone Mapping

CPwE groups the levels into zones that correspond to the **IEC 62443** concept of a *zone* (a grouping of assets with common security requirements) connected by *conduits* (controlled communication paths):

| CPwE Zone | Purdue Levels | Role |
| --- | --- | --- |
| **Cell/Area Zone** | 0 to 2 | A set of functionally related devices (a machine, line, or process unit) on a Layer 2 network. This is the real-time I/O and control domain |
| **Industrial Zone** | 0 to 3 | The plant-wide network, including all Cell/Area Zones plus Site Operations and Control (Level 3) |
| **Industrial DMZ (IDMZ)** | 3.5 | Buffer zone with firewalls and brokered services between the Industrial Zone and the Enterprise Zone |
| **Enterprise Zone** | 4 to 5 | Business systems, internet and cloud connectivity |

**Key design rule:** no direct traffic flows between the Enterprise Zone and the Industrial Zone. Every conduit terminates in the DMZ through a firewall or broker.

#### Zone Architecture Illustration

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 860 560" width="860" height="560" font-family="Arial, Helvetica, sans-serif" font-size="12">
<text x="430" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="#111">CPwE Zone Architecture (svg_diagram)</text>
<rect x="20" y="40" width="820" height="70" rx="8" fill="#e8f1fb" stroke="#2b6cb0" />
<text x="430" y="64" text-anchor="middle" font-weight="bold" fill="#111">Enterprise Zone (Levels 4-5)</text>
<text x="430" y="86" text-anchor="middle" fill="#111">ERP, business applications, corporate data center, internet and cloud</text>
<line x1="430" y1="110" x2="430" y2="118" stroke="#333" stroke-width="2" />
<rect x="300" y="118" width="260" height="24" rx="6" fill="#fdecea" stroke="#c53030" />
<text x="430" y="135" text-anchor="middle" fill="#111">Enterprise Firewall (HA pair)</text>
<line x1="430" y1="142" x2="430" y2="150" stroke="#333" stroke-width="2" />
<rect x="20" y="150" width="820" height="80" rx="8" fill="#fff8e1" stroke="#c77700" />
<text x="430" y="170" text-anchor="middle" font-weight="bold" fill="#111">Industrial DMZ (Level 3.5)</text>
<rect x="40" y="182" width="190" height="36" rx="6" fill="#ffffff" stroke="#c77700" />
<text x="135" y="204" text-anchor="middle" fill="#111">Remote Access / Jump Host</text>
<rect x="245" y="182" width="190" height="36" rx="6" fill="#ffffff" stroke="#c77700" />
<text x="340" y="204" text-anchor="middle" fill="#111">Replicated Servers</text>
<rect x="450" y="182" width="190" height="36" rx="6" fill="#ffffff" stroke="#c77700" />
<text x="545" y="204" text-anchor="middle" fill="#111">Patch, AV, Certificate Services</text>
<rect x="655" y="182" width="165" height="36" rx="6" fill="#ffffff" stroke="#c77700" />
<text x="737" y="204" text-anchor="middle" fill="#111">Identity / Proxy Nodes</text>
<line x1="430" y1="230" x2="430" y2="238" stroke="#333" stroke-width="2" />
<rect x="300" y="238" width="260" height="24" rx="6" fill="#fdecea" stroke="#c53030" />
<text x="430" y="255" text-anchor="middle" fill="#111">Industrial Zone Firewall (HA pair)</text>
<line x1="430" y1="262" x2="430" y2="270" stroke="#333" stroke-width="2" />
<rect x="20" y="270" width="820" height="270" rx="8" fill="#f4f4f4" stroke="#555" />
<text x="430" y="290" text-anchor="middle" font-weight="bold" fill="#111">Industrial Zone (Levels 0-3)</text>
<rect x="40" y="300" width="780" height="90" rx="8" fill="#e9f7ec" stroke="#2f855a" />
<text x="430" y="320" text-anchor="middle" font-weight="bold" fill="#111">Site Operations and Control (Level 3)</text>
<rect x="60" y="332" width="240" height="44" rx="6" fill="#ffffff" stroke="#2f855a" />
<text x="180" y="352" text-anchor="middle" fill="#111">Core / Distribution Switches</text>
<text x="180" y="368" text-anchor="middle" fill="#111">StackWise, HSRP, routing</text>
<rect x="320" y="332" width="270" height="44" rx="6" fill="#ffffff" stroke="#2f855a" />
<text x="455" y="352" text-anchor="middle" fill="#111">Industrial Data Center</text>
<text x="455" y="368" text-anchor="middle" fill="#111">FactoryTalk, historian, virtualization</text>
<rect x="610" y="332" width="190" height="44" rx="6" fill="#ffffff" stroke="#2f855a" />
<text x="705" y="352" text-anchor="middle" fill="#111">Network Services</text>
<text x="705" y="368" text-anchor="middle" fill="#111">DHCP, DNS, PTP GM, AAA</text>
<line x1="165" y1="390" x2="165" y2="410" stroke="#333" stroke-width="2" />
<line x1="430" y1="390" x2="430" y2="410" stroke="#333" stroke-width="2" />
<line x1="695" y1="390" x2="695" y2="410" stroke="#333" stroke-width="2" />
<rect x="40" y="410" width="250" height="120" rx="8" fill="#fef3e0" stroke="#c77700" />
<text x="165" y="428" text-anchor="middle" font-weight="bold" fill="#111">Cell/Area Zone A: Ring</text>
<ellipse cx="165" cy="476" rx="55" ry="22" fill="none" stroke="#2b6cb0" stroke-width="2" />
<circle cx="110" cy="476" r="7" fill="#c77700" />
<circle cx="165" cy="454" r="7" fill="#c77700" />
<circle cx="220" cy="476" r="7" fill="#c77700" />
<circle cx="165" cy="498" r="7" fill="#c77700" />
<text x="165" y="522" text-anchor="middle" fill="#111">REP or DLR, Levels 0-2</text>
<rect x="305" y="410" width="250" height="120" rx="8" fill="#fef3e0" stroke="#c77700" />
<text x="430" y="428" text-anchor="middle" font-weight="bold" fill="#111">Cell/Area Zone B: Redundant Star</text>
<line x1="390" y1="455" x2="355" y2="500" stroke="#2b6cb0" stroke-width="1.5" />
<line x1="390" y1="455" x2="430" y2="500" stroke="#2b6cb0" stroke-width="1.5" />
<line x1="390" y1="455" x2="505" y2="500" stroke="#2b6cb0" stroke-width="1.5" />
<line x1="470" y1="455" x2="355" y2="500" stroke="#2b6cb0" stroke-width="1.5" />
<line x1="470" y1="455" x2="430" y2="500" stroke="#2b6cb0" stroke-width="1.5" />
<line x1="470" y1="455" x2="505" y2="500" stroke="#2b6cb0" stroke-width="1.5" />
<circle cx="390" cy="455" r="7" fill="#c77700" />
<circle cx="470" cy="455" r="7" fill="#c77700" />
<circle cx="355" cy="500" r="7" fill="#c77700" />
<circle cx="430" cy="500" r="7" fill="#c77700" />
<circle cx="505" cy="500" r="7" fill="#c77700" />
<text x="430" y="522" text-anchor="middle" fill="#111">EtherChannel, dual uplinks</text>
<rect x="570" y="410" width="250" height="120" rx="8" fill="#fef3e0" stroke="#c77700" />
<text x="695" y="428" text-anchor="middle" font-weight="bold" fill="#111">Cell/Area Zone C: Linear / Star</text>
<line x1="600" y1="478" x2="790" y2="478" stroke="#2b6cb0" stroke-width="2" />
<circle cx="600" cy="478" r="7" fill="#c77700" />
<circle cx="648" cy="478" r="7" fill="#c77700" />
<circle cx="696" cy="478" r="7" fill="#c77700" />
<circle cx="744" cy="478" r="7" fill="#c77700" />
<circle cx="790" cy="478" r="7" fill="#c77700" />
<text x="695" y="522" text-anchor="middle" fill="#111">Non-redundant, lower criticality</text>
</svg>

---

### Hierarchical Network Design in the Industrial Zone

CPwE adapts the Cisco **three-tier campus model** to industrial requirements:

| Layer | Function | Typical Platforms (representative) |
| --- | --- | --- |
| **Core** | High-speed aggregation of distribution blocks, connection to data center and DMZ firewall | Cisco Catalyst 9500 or 9600 class switches |
| **Distribution** | Layer 3 boundary for Cell/Area Zones, inter-VLAN routing, first-hop redundancy, policy enforcement | Catalyst 9300/9500 stacks or StackWise Virtual pairs; ruggedized Layer 3 switches where needed |
| **Access** | Connects controllers, I/O, drives, HMIs, and cameras in Cell/Area Zones | Rockwell Stratix and Cisco Catalyst IE industrial switches (DIN-rail, IP20 or IP67) |

#### Deployment Sizes

| Plant Size | Pattern | Notes |
| --- | --- | --- |
| **Small** | Collapsed core/distribution (one redundant pair) plus access rings or stars | Fewer routing hops and simpler operations |
| **Medium** | Separate distribution pair per building or area, small core | Each distribution block serves several Cell/Area Zones |
| **Large / multi-site** | Full three-tier per site, with WAN, metro, or SD-WAN links between sites | Site-level Industrial DMZ, possibly a shared enterprise DMZ |

**Key Points**

- Keep the **Cell/Area Zone a Layer 2 domain** with a modest VLAN size. Real-time I/O depends on Layer 2 multicast and low, predictable latency, and routing at every cell adds complexity.
- Use **Layer 3 at the distribution layer** to isolate failure domains, enforce ACLs, and scale. Where Layer 3 must reach the cell (OEM skids or routed access), engineer multicast routing and NAT deliberately.
- Failure domains are defined by VLANs and routed boundaries. A broadcast storm or Layer 2 loop in one cell should not take down the whole plant.

---

### Cell/Area Zone Topologies

| Topology | Description | Strengths | Limitations | Typical Use |
| --- | --- | --- | --- | --- |
| **Linear / Bus** | Switches daisy-chained | Cheapest cabling, simple | No redundancy; one failure splits the chain; uplink and shared-link congestion | Non-critical or small cells |
| **Star** | Each access switch homes to the distribution switch | Simple, predictable, easy troubleshooting | Single uplink is a single point of failure; more cabling | Small to medium cells |
| **Redundant Star** | Each access switch dual-homes to a redundant distribution pair (EtherChannel/LACP, Flex Links, or spanning tree) | Fast recovery, no ring-size limits, deterministic paths | More cabling and ports | High-availability lines, data-center-style Level 3 |
| **Ring (REP, MSTP, or Flex Links)** | Switches form a closed loop attached to the distribution layer at both ends | Redundancy with less cabling; works well with long linear layouts | Convergence depends on ring size and protocol; capacity must tolerate the failed-ring state | Long machines and production lines |
| **Device Level Ring (DLR)** | ODVA protocol where end devices with two embedded switch ports form a ring supervised by a ring supervisor | Eliminates external switches for the device layer; very fast recovery | Only for DLR-capable devices; typically a single ring interconnected to the infrastructure via gateways or redundant gateways | Machine-level I/O, drives, and controllers |
| **PRP / HSR (IEC 62439-3)** | Frames are duplicated across two independent networks (PRP) or both directions of a ring (HSR) | Zero recovery time and zero frame loss on single failures | Requires dual-attached nodes or RedBoxes; doubles infrastructure for PRP | Safety-critical, high-availability, or power-system-style applications |

#### Topology Selection Logic

```mermaid
flowchart TD
    A["Define availability and recovery requirement"] --> B{"Zero frame loss on single failure required?"}
    B -- "Yes" --> C["PRP (dual LANs) or HSR ring with RedBoxes"]
    B -- "No" --> D{"Devices support DLR and layout is machine-level?"}
    D -- "Yes" --> E["DLR at device level with redundant gateways to switches"]
    D -- "No" --> F{"Physical layout is linear or long and cabling is costly?"}
    F -- "Yes" --> G["Switch ring with REP, sized so recovery is below connection timeout"]
    F -- "No" --> H{"Need highest determinism and simplest troubleshooting?"}
    H -- "Yes" --> I["Redundant star with EtherChannel to distribution pair"]
    H -- "No" --> J["Star or linear, with documented risk acceptance"]
```

---

### Resiliency Protocols and Convergence

A *resiliency protocol* detects a failed link or node and restores forwarding over an alternative path. CPwE uses a layered set:

| Protocol / Feature | Layer | Function | Notes |
| --- | --- | --- | --- |
| **EtherChannel / LACP (IEEE 802.1AX)** | L2 | Bundles multiple links into one logical link with load sharing and fast failover | Standard for redundant-star uplinks; stacking or StackWise Virtual allows multi-chassis bundles |
| **Flex Links** | L2 | Active/standby uplink pair without spanning tree | Simple and fast; manual load-balancing across VLANs possible |
| **REP (Resilient Ethernet Protocol)** | L2 | Cisco protocol for ring/segment protection; one blocked (alternate) port per segment, with optional VLAN load balancing | Uses a hardware flood layer on supporting platforms for fast notification; segment edge ports attach to distribution |
| **RSTP / MSTP (IEEE 802.1w / 802.1s)** | L2 | Standards-based loop prevention and convergence | MSTP maps VLAN groups to instances; slower than REP or Flex Links |
| **DLR (ODVA)** | L2 | Beacon-based ring protocol for EtherNet/IP devices | Ring supervisor (active) and supervisor candidates; fast recovery |
| **PRP / HSR (IEC 62439-3)** | L2 | Duplicate-frame redundancy | Redundancy Control Trailer lets receivers discard duplicates |
| **HSRP / VRRP** | L3 | First-hop gateway redundancy | Tune timers and preemption; stacking with SSO/NSF can reduce reliance |
| **OSPF / EIGRP with BFD** | L3 | Dynamic routing and fast failure detection | Between distribution and core |
| **SSO / NSF, StackWise Virtual** | Platform | Stateful switchover and non-stop forwarding in chassis or virtual pairs | Preserves forwarding during supervisor failover |

#### Convergence Must Beat the Connection Timeout

EtherNet/IP implicit (I/O) connections are cyclic, with a **Requested Packet Interval (RPI)** per connection. A consumer declares the connection lost if no data arrives within the **connection timeout**:

$$T_{timeout} = M \cdot RPI$$

where $M$ is the timeout multiplier, a configurable power-of-two multiple (commonly 4 by default in many controller configurations, with options such as 8, 16, and higher). A network failure produces an I/O connection fault when the recovery time exceeds the timeout of the most sensitive connection:

$$T_{recovery} < T_{timeout} = M \cdot RPI_{min}$$

**Example:** with $RPI_{min} = 10\ ms$ and $M = 4$, the timeout is $40\ ms$. A spanning tree convergence of several hundred milliseconds or seconds would fault the connection, while a properly implemented REP, Flex Links, EtherChannel, or DLR failover might not. Verify against measured results on your own hardware, because convergence depends on platform, ring size, port speed, link-detection method, and traffic load. As a design practice, leave margin, for example $T_{recovery} \le 0.5 \cdot T_{timeout}$. [Inference] The 50% margin is a conservative rule of thumb rather than a standardized value.

#### Availability Mathematics

For a component with availability $A = \dfrac{MTBF}{MTBF + MTTR}$, series and parallel combinations are:

$$A_{series} = \prod_{i=1}^{n} A_i \qquad A_{parallel} = 1 - \prod_{i=1}^{n}(1 - A_i)$$

Example: a single uplink path at $A = 0.999$ gives roughly $8.76\ h$ of expected downtime per year. Two truly independent paths give $A = 1 - (0.001)^2 = 0.999999$, roughly $32\ s$ per year. Common-mode failures (shared conduit, shared power feed, shared firmware bug) break the independence assumption, so physical path diversity and power diversity matter as much as the protocol.

---

### Layer 2 versus Layer 3 Design

| Consideration | Layer 2 Cell/Area | Routed Access (Layer 3 at the cell) |
| --- | --- | --- |
| Multicast I/O | Native with IGMP snooping and querier | Needs PIM and sufficient multicast TTL (many EtherNet/IP devices default multicast TTL to 1, a device-dependent setting) |
| Latency | Lowest | Extra routing hop |
| Failure-domain size | Larger (VLAN) | Smaller |
| Address management | VLAN-based; devices share a subnet | Per-cell subnets; supports OEM isolation with NAT |
| Typical use | Real-time I/O, motion, safety | Machine builders, skids, high-isolation cells, large plants |

#### Example VLAN and IP Plan

Use a consistent scheme so that addresses encode site, zone, and function. A /24 per VLAN is common. [Inference] Smaller subnets limit broadcast domains but increase the number of routed segments.

| VLAN | Name | Subnet | Purpose |
| --- | --- | --- | --- |
| 10 | CELL-A-IO | 10.10.10.0/24 | Controllers and I/O |
| 20 | CELL-A-HMI | 10.10.20.0/24 | HMIs and engineering stations |
| 30 | CELL-A-MOTION | 10.10.30.0/24 | Drives and motion axes |
| 40 | CELL-A-SAFETY | 10.10.40.0/24 | Safety I/O (CIP Safety traffic) |
| 50 | CELL-A-VIDEO | 10.10.50.0/24 | Cameras |
| 99 | MGMT | 10.10.99.0/24 | Switch management and REP admin VLAN |
| 999 | QUARANTINE | none or isolated | Failed-authentication devices |
| 666 | BLACKHOLE | none | Unused ports |

Good practice: place unused ports in a shut-down state on the blackhole VLAN, avoid VLAN 1 for user traffic, and use **DHCP with Option 82 (DHCP persistence)** or reserved leases to give replacement devices the same address without manual configuration.

---

### Multicast Design

EtherNet/IP implicit I/O uses UDP port 2222, and the producer can send data as multicast. Explicit messaging uses TCP/UDP port 44818. Each multicast connection uses an address from the ODVA-defined algorithm, which allocates addresses in the 239.192.x.x range by default.

#### What Happens Without Control

A switch treats unknown multicast like broadcast and floods it to every port in the VLAN. For a VLAN with multicast producers $i$, the load on every port is:

$$B_{port}^{flood} = \sum_{i \in VLAN} B_i^{mcast}$$

With **IGMP snooping**, the load on each port is limited to the streams subscribed by the device on that port:

$$B_{port}^{snoop} = \sum_{i \in S_{port}} B_i^{mcast}$$

where $S_{port}$ is the set of groups joined by that port. Flooding can overload low-speed device ports and low-capacity embedded stacks.

#### Required Components

1. **IGMP snooping** enabled on all switches in the VLAN.
2. An **IGMP querier** in each VLAN, either the Layer 3 interface (when PIM or multicast routing is configured) or a Layer 2 snooping querier. Without a querier, group memberships age out and I/O multicast stops.
3. **PIM sparse mode** (with a rendezvous point) where multicast must cross routed boundaries.
4. **Storm-control thresholds** tuned so legitimate multicast is not dropped. Aggressive multicast storm control can drop real I/O traffic.
5. **Multicast TTL** raised on devices when multicast must be routed.

Alternative: where possible, configure I/O connections as **unicast** to remove multicast dependency. Unicast increases producer load and bandwidth when many consumers exist.

---

### Quality of Service (QoS)

QoS prioritizes time-critical traffic when links are congested. In a lightly loaded industrial network QoS may rarely engage, but it protects control traffic during bursts and failures.

#### Typical Traffic Classes

The ODVA default DSCP values for CIP traffic and common values for other classes are shown below. Confirm values in the product firmware and the current CVD, since defaults and recommended mappings can differ.

| Traffic | Typical DSCP | Notes |
| --- | --- | --- |
| Network control (routing protocols, STP-related) | CS6 (48) | Protect control-plane traffic |
| PTP event messages | 59 | Highest sensitivity to delay variation |
| CIP Urgent (for example, motion) | 55 | Most time-critical CIP class |
| CIP Scheduled / PTP general | 47 | Cyclic I/O with scheduling |
| CIP High | 43 | Higher-priority I/O |
| CIP Low | 31 | Lower-priority I/O |
| CIP Explicit messaging | 27 | Configuration and HMI messaging |
| Voice / video | EF (46) / AF4x | If present in the converged network |
| Default / best effort | 0 | General traffic |

#### QoS Design Rules

- Define a **trust boundary**: trust DSCP on ports connected to known automation devices that mark correctly, and re-mark or ignore markings from untrusted edge ports.
- Map DSCP to hardware queues consistently end to end. Queue structure is platform-specific.
- Use a limited **strict-priority queue** for the most time-critical classes, and guarantee bandwidth to the remainder. An unbounded priority queue can starve other traffic.
- Remember that QoS does not create bandwidth; it only decides who waits.

#### Serialization and Head-of-Line Blocking

The time to transmit $L$ bits at line rate $R$ is:

$$t_{ser} = \frac{L}{R}$$

For a 1518-byte frame ($12{,}144$ bits) at 100 Mbps, $t_{ser} \approx 121\ \mu s$. At 1 Gbps it is about $12\ \mu s$. A high-priority frame can wait up to one maximum-size frame time behind a frame already in transmission, per hop. Across a ring of $N$ store-and-forward hops the added worst-case delay grows approximately as:

$$t_{path} \approx N \cdot (t_{ser} + t_{switch} + t_{queue})$$

This is why industrial designs prefer gigabit uplinks, avoid oversized frames on control VLANs, and keep rings modest. Time-Sensitive Networking features such as frame preemption (IEEE 802.1Qbu) address this at the standards level, but deployment is still evolving in industrial products. [Inference]

---

### Time Synchronization

Precise time supports sequence-of-events recording, coordinated motion, distributed control, and forensic correlation. CPwE uses **IEEE 1588 Precision Time Protocol (PTP)**, which Rockwell exposes as **CIP Sync**.

| Clock Type | Role |
| --- | --- |
| **Grandmaster clock** | The authoritative time source, typically at Level 3 and ideally GPS-referenced, with a holdover oscillator |
| **Boundary clock** | Terminates PTP on one side and acts as a master on the other, isolating timing domains, often at distribution |
| **Transparent clock** | Forwards PTP messages and corrects for its own residence time, commonly used on access switches |
| **Ordinary clock** | A controller, drive, or I/O module that follows the master |

PTP messages use UDP ports 319 (event) and 320 (general), with the default multicast group 224.0.1.129. Switch support for transparent or boundary clock modes, and the resulting accuracy, varies by platform. [Unverified] Specific accuracy figures (sub-microsecond to microsecond) depend on hardware timestamping at every hop, and should be measured.

Use **NTP** (preferably with authentication) for general IT-style time (servers, firewalls, logging), and PTP for control-domain precision. Keep both anchored to trustworthy sources, because certificate validation, log correlation, and Kerberos all depend on correct time.

---

### Industrial DMZ

The IDMZ is a dedicated network segment, typically with its own firewall pair, that mediates all communication between Level 3 and Level 4. Its purpose is that no IT-originated session reaches OT directly, and no OT-originated session reaches the corporate network or internet without inspection.

#### Common Deployment Models

| Model | Description | Notes |
| --- | --- | --- |
| **Single firewall, three interfaces** | One HA firewall with Enterprise, DMZ, and Industrial interfaces | Simplest, but a single policy engine to compromise |
| **Dual-firewall (back-to-back)** | One firewall between Enterprise and DMZ, another between DMZ and Industrial, sometimes from different vendors | Stronger isolation and clearer separation of duties |

#### Typical DMZ Services

- **Remote access** via Remote Desktop Gateway or a jump host with MFA, session recording, and time-limited access.
- **Replicated or mirrored servers** (historian, web portals, file shares) so enterprise users read data without touching Level 3.
- **Patch and anti-malware distribution** (for example, WSUS and anti-virus update mirrors).
- **Certificate and identity proxies** or policy service nodes.
- **Data brokers** for outbound telemetry (MQTT, OPC UA, or application-specific connectors).

#### Conduit Rule Examples (Illustrative)

| Source | Destination | Service | Action |
| --- | --- | --- | --- |
| Enterprise user | DMZ remote gateway | HTTPS 443 | Permit with MFA |
| DMZ jump host | Level 3 server or HMI | RDP 3389 or application-specific | Permit, logged, restricted to named hosts |
| Level 3 historian | DMZ historian mirror | Vendor replication port | Permit (initiated from the inside) |
| Enterprise | Level 3 directly | Any | Deny |
| Level 3 | Internet | Any | Deny (use DMZ proxy if updates required) |
| DMZ patch server | Level 3 clients | Update service ports | Permit, restricted |

#### Remote Access Flow

```mermaid
sequenceDiagram
    participant U as Remote Engineer
    participant EF as Enterprise Firewall
    participant GW as DMZ Remote Gateway / Jump Host
    participant IF as Industrial Firewall
    participant HMI as Level 3 Server or Engineering Station
    U->>EF: HTTPS request (443)
    EF->>GW: Permit to gateway only
    GW->>GW: Authenticate user with MFA and check approval
    GW->>IF: RDP session request to approved target
    IF->>HMI: Permit named host and port, log session
    HMI-->>GW: Screen and input stream only
    GW-->>U: Session proxied, recorded, time-limited
```

---

### Network Security Architecture

CPwE applies **defense-in-depth** following IEC 62443 and NIST SP 800-82 guidance: multiple independent layers, so that a failure of one control does not expose the whole plant.

| Layer | Controls |
| --- | --- |
| **Policy and procedures** | Security policy, asset inventory, change control, vendor access rules, incident response |
| **Physical** | Locked cabinets and rooms, port blockers, cable and port labeling, tamper detection |
| **Network** | Segmentation (VLANs, ACLs, zone firewalls), IDMZ, port security, DHCP snooping, dynamic ARP inspection, IP source guard, storm control, disable unused ports and services |
| **Identity and access** | 802.1X and MAC Authentication Bypass with an AAA server such as Cisco ISE, role-based access, TACACS+ for administration, MFA for remote access |
| **Computer** | Hardened, patched endpoints; application allow-listing; endpoint protection compatible with control software |
| **Application** | Application-level authentication and authorization (FactoryTalk security, role-based permissions) |
| **Device** | Disable unused services, change defaults, key-switch positions, firmware integrity, and CIP Security where supported |
| **Monitoring** | Passive OT visibility and anomaly detection (Cisco Cyber Vision sensors on industrial switches or via SPAN/ERSPAN), NetFlow analytics, syslog and SIEM |

#### CIP Security

**CIP Security** is the ODVA security extension for EtherNet/IP. It provides device authentication, message integrity, and optional confidentiality using TLS for TCP and DTLS for UDP (port 2221), with X.509 certificates or pre-shared keys. Capabilities and supported products depend on controller and device firmware, so plan for mixed environments where legacy devices cannot participate and rely on network controls to protect them.

#### Segmentation and Policy

Segmentation can combine several mechanisms: VLANs and Layer 3 ACLs, zone firewalls at conduits, private VLANs where devices must not talk laterally, and identity-based segmentation (for example, security group tags assigned through ISE). Policy should follow functional need: controllers talk to their I/O, not to every other cell.

#### Network Address Translation for Machine Builders

OEM-built machines often ship with fixed IP schemes that may collide with plant addressing. A **Layer 3 NAT gateway** at the machine boundary maps internal machine addresses to unique plant addresses (typically **1:1 NAT**), so each machine keeps its factory configuration while remaining reachable. Plan which traffic crosses NAT, since multicast I/O, embedded IP addresses in payloads, and some discovery protocols (such as CIP browse or DHCP-based tools) need explicit design.

---

### Wireless in the Plant

| Use Case | Approach |
| --- | --- |
| Mobile HMIs, tablets, maintenance laptops | Controller-based Wi-Fi (centralized WLC with CAPWAP) on ruggedized or standard APs, segmented SSIDs and VLANs |
| Mobile machines (AGVs, AMRs, cranes) | Workgroup Bridge (WGB) clients or ultra-reliable wireless backhaul with fast roaming |
| Point-to-point / point-to-multipoint backhaul | Industrial mesh or backhaul radios, with defined link budgets |
| Remote or hazardous areas | Ruggedized, hazardous-location-rated equipment |

Design guidelines:

- Conduct a **site survey** that accounts for metal structures, RF interference, and mobility paths.
- Authenticate with **802.1X (EAP-TLS preferred)** and use WPA3 or WPA2-Enterprise as supported.
- Treat wireless as non-deterministic by default. Using it for hard real-time or safety-rated traffic requires an explicit risk assessment and validated roaming and latency performance.
- Segment wireless clients from the control VLANs and treat the WLAN edge as an untrusted boundary.

---

### Industrial Data Center and Network Services

The **Industrial Data Center (IDC)** at Level 3 hosts virtualized FactoryTalk servers, historians, batch, asset management, patch services, and engineering tools on redundant compute and storage with redundant switching. Design points:

- Dual-homed servers (LACP or active/standby NIC teaming) to the distribution or data-center switch pair.
- Virtual switch segmentation aligned to the physical VLAN design.
- Backup, snapshot, and disaster-recovery procedures tested against recovery time and recovery point objectives.
- Separate management network for hypervisor and out-of-band access.

#### Core Network Services

| Service | Placement and Notes |
| --- | --- |
| **DHCP / DNS** | Redundant servers at Level 3, DHCP relay on SVIs, or DHCP on switches with Option 82 persistence for device replacement |
| **NTP / PTP** | Redundant NTP sources; PTP grandmaster per timing domain |
| **AAA (RADIUS / TACACS+)** | Redundant servers at Level 3, with local fallback accounts for emergencies |
| **Syslog / SNMP / NetFlow** | Central collectors at Level 3, forwarding selected data to the enterprise SIEM through the DMZ |
| **Certificate Authority** | Local issuing CA and enrollment services so authentication survives WAN loss |
| **Configuration backup** | Automated, version-controlled backup of switch and firewall configurations |

---

### Network Management and Visibility

- **Device configuration standardization:** use device templates and port-role macros (for example, Stratix/Catalyst "Smartport" roles such as automation device, switch uplink, and router) so each port type gets consistent VLAN, QoS, storm-control, and security settings.
- **Discovery and topology:** tools such as Rockwell FactoryTalk Network Manager, Cisco Catalyst Center, or equivalent can discover EtherNet/IP and other industrial devices, map topology, and track change. [Unverified] Cisco Industrial Network Director has been positioned for transition toward other Cisco management products, so verify current product status.
- **Monitoring:** SNMPv3, NetFlow/IPFIX, syslog, link and port statistics, REP/DLR status, PTP offset, temperature, and power.
- **Asset inventory:** keep an authoritative inventory of switches, controllers, firmware versions, and certificates.
- **Change management:** treat network changes with the same rigor as control changes, with maintenance windows, rollback plans, and test procedures.

---

### Physical Infrastructure

The physical layer is a leading source of intermittent network faults, so CPwE includes dedicated physical-infrastructure guidance.

| Topic | Guidance |
| --- | --- |
| **Copper** | Shielded or unshielded twisted pair (Cat 5e minimum, Cat 6 or 6A for new builds); channel length limit is 100 m for standard Ethernet |
| **Fiber** | Use for distances beyond copper limits, high-EMI environments, and where ground-potential differences exist; multimode for shorter runs, single-mode for long runs and campus links |
| **Connectors** | IP20 RJ45 in cabinets; IP67 M12 (D-coded or X-coded) on the machine floor; use industrial-grade connectors with strain relief |
| **Topology** | Zone cabling with patch panels or enclosures serving a defined area, using structured cabling standards for industrial premises (for example, ANSI/TIA-1005 and ISO/IEC 11801-3) |
| **EMI and grounding** | Segregate power and data cables, maintain bend radius, bond shields and enclosures per a grounding and bonding plan, use fiber across large ground-potential differences |
| **Environment** | Select switches and enclosures for temperature, vibration, ingress protection, hazardous-area, and washdown requirements |
| **Documentation** | Label both ends of every cable, record patch connections, and maintain as-built drawings |

---

### Design Methodology

1. **Gather requirements:** device counts and types, protocols, RPIs, safety and motion needs, availability targets, and growth.
2. **Define zones and conduits:** assign assets to Cell/Area Zones, identify Level 3 services, and plan the IDMZ and firewall policy.
3. **Select topologies:** choose per-zone topologies from the availability requirement and physical layout.
4. **Design addressing and VLANs:** create a documented IP plan, VLAN scheme, and naming convention.
5. **Plan multicast, QoS, and time:** decide on IGMP/PIM, DSCP mapping, and PTP clock hierarchy.
6. **Size bandwidth and oversubscription:** compute traffic and uplink loads.
7. **Design security and identity:** segmentation, 802.1X, firewall rules, remote access, monitoring.
8. **Specify platforms and features:** choose switches, optics, and firmware that support required features and validated versions.
9. **Validate in a lab:** reproduce the topology, failover, and load before the production rollout.
10. **Deploy, document, and operate:** standardize configurations, back up, monitor, and review.

#### Bandwidth Estimation

For cyclic EtherNet/IP I/O, the per-direction load of a class of connections is:

$$B = N_{conn} \cdot \frac{1000}{RPI_{ms}} \cdot 8 \cdot (L_{data} + L_{overhead})$$

where $N_{conn}$ is the number of connections, $RPI_{ms}$ is in milliseconds, $L_{data}$ is the I/O payload in bytes, and $L_{overhead}$ is the per-frame overhead in bytes (Ethernet header and FCS, IP, UDP, encapsulation and CIP headers, plus preamble and inter-frame gap, roughly 80 to 100 bytes in typical estimates). [Inference] This is an engineering approximation, so confirm with packet captures.

#### Oversubscription

$$R_{os} = \frac{\sum B_{access\ ports}}{B_{uplink}}$$

Example: 24 access ports at 1 Gbps feeding 2 uplinks of 10 Gbps gives $R_{os} = 24 / 20 = 1.2:1$. Enterprise campus guidance often tolerates much higher ratios than industrial networks do. [Inference] Control-heavy cells generally merit low oversubscription, especially when a redundant uplink has failed and all traffic uses one path.

---

### Practical Examples

#### Example 1: Distribution Switch Configuration (Redundant Gateway, REP Edge, Multicast Querier)

Illustrative IOS XE-style configuration. Command names, options, and supported features vary by platform and software release, so validate against the platform documentation.

```text
hostname CELL-A-DIST-1
!
vlan 10
 name CELL-A-IO
vlan 20
 name CELL-A-HMI
vlan 99
 name MGMT
!
spanning-tree mode mst
spanning-tree mst configuration
 name PLANT1
 revision 1
 instance 1 vlan 10,20,99
spanning-tree mst 1 priority 4096
!
ip igmp snooping
ip igmp snooping querier
!
interface Vlan10
 description CELL-A-IO gateway
 ip address 10.10.10.2 255.255.255.0
 standby version 2
 standby 10 ip 10.10.10.1
 standby 10 priority 110
 standby 10 preempt
!
interface Vlan99
 description MGMT
 ip address 10.10.99.2 255.255.255.0
!
rep admin vlan 99
!
interface TenGigabitEthernet1/1/1
 description REP-CELL-A-RING-WEST
 switchport mode trunk
 switchport trunk allowed vlan 10,20,99
 rep segment 1 edge primary
```

On the second distribution switch of the redundant pair, the corresponding ring port is configured as the secondary edge (`rep segment 1 edge`).

#### Example 2: Access Switch Configuration (Ring Ports and Device Ports)

```text
hostname CELL-A-ACC-01
!
vlan 10
 name CELL-A-IO
vlan 20
 name CELL-A-HMI
vlan 99
 name MGMT
!
ip igmp snooping
rep admin vlan 99
!
interface GigabitEthernet1/1
 description RING-WEST
 switchport mode trunk
 switchport trunk allowed vlan 10,20,99
 rep segment 1
!
interface GigabitEthernet1/2
 description RING-EAST
 switchport mode trunk
 switchport trunk allowed vlan 10,20,99
 rep segment 1
!
interface range GigabitEthernet1/3 - 10
 description IACS-DEVICES
 switchport mode access
 switchport access vlan 10
 switchport nonegotiate
 spanning-tree portfast
 spanning-tree bpduguard enable
 storm-control broadcast level 3.00
!
interface range GigabitEthernet1/11 - 12
 description UNUSED
 switchport access vlan 666
 shutdown
!
interface Vlan99
 ip address 10.10.99.11 255.255.255.0
```

Multicast storm-control thresholds are intentionally omitted from the device ports. Legitimate I/O multicast can look like a storm to an aggressive threshold, so set it only after measuring normal levels.

**Output (Example Verification)**

```text
CELL-A-DIST-1#show rep topology segment 1
REP Segment 1
BridgeName       PortName   Edge Role
---------------- ---------- ---- ----
CELL-A-DIST-1    Te1/1/1    Pri  Open
CELL-A-ACC-01    Gi1/1           Open
CELL-A-ACC-01    Gi1/2           Open
CELL-A-ACC-02    Gi1/1           Open
CELL-A-ACC-02    Gi1/2           Alt
CELL-A-ACC-03    Gi1/1           Open
CELL-A-ACC-03    Gi1/2           Open
CELL-A-DIST-2    Te2/1/1    Sec  Open
```

The output is illustrative. The single `Alt` (alternate) port is the blocked port that prevents a Layer 2 loop and unblocks on failure.

#### Example 3: Conceptual QoS Policy

Illustrative only. Queue counts, priority-queue limits, and syntax differ widely by platform.

```text
class-map match-any CLASS-CRITICAL
 match dscp 55 59
class-map match-any CLASS-SCHEDULED
 match dscp 47 43
class-map match-any CLASS-LOW
 match dscp 31 27
!
policy-map OT-EGRESS
 class CLASS-CRITICAL
  priority percent 10
 class CLASS-SCHEDULED
  bandwidth remaining percent 50
 class CLASS-LOW
  bandwidth remaining percent 20
 class class-default
  bandwidth remaining percent 30
```

#### Example 4: Bandwidth and Ring-Recovery Check (Python)

This script estimates cyclic I/O load and tests candidate resiliency mechanisms against the connection timeout. The input values are illustrative. Use measured recovery times from your own lab.

```python
#!/usr/bin/env python3
"""Estimate cyclic EtherNet/IP load and check resiliency recovery vs. connection timeout."""

# Approximate per-frame overhead in bytes:
# Ethernet header+FCS (18) + IP (20) + UDP (8) + EtherNet/IP and CIP (~24) + preamble/IFG (20)
OVERHEAD_BYTES = 90
TIMEOUT_MULTIPLIER = 4      # connection timeout = multiplier x RPI
MARGIN = 0.5                # recovery must be within 50% of the timeout
UPLINK_MBPS = 1000.0

# (class name, connection count, RPI in ms, payload bytes)
flows = [
    ("Remote I/O adapters", 150, 20, 40),
    ("Drives", 40, 10, 24),
    ("Controller-to-controller", 6, 50, 500),
]

# (mechanism, lab-measured recovery in ms)  -- illustrative values
recovery = [
    ("REP ring (lab-measured)", 18.0),
    ("DLR (lab-measured)", 3.0),
    ("RSTP (lab-measured)", 1200.0),
]


def mbps(count, rpi_ms, payload):
    pps = 1000.0 / rpi_ms
    return count * pps * (payload + OVERHEAD_BYTES) * 8 / 1e6


total = 0.0
print(f"{'Class':28} {'Conns':>5} {'RPI':>4} {'Bytes':>6} {'Mbps':>8}")
for name, count, rpi, payload in flows:
    load = mbps(count, rpi, payload)
    total += load
    print(f"{name:28} {count:5d} {rpi:4d} {payload:6d} {load:8.3f}")

print(f"Total per direction (Mbps): {total:.3f}")
print(f"Utilization of {UPLINK_MBPS:.0f} Mbps uplink: {100 * total / UPLINK_MBPS:.2f}%")

fastest_rpi = min(f[2] for f in flows)
timeout = fastest_rpi * TIMEOUT_MULTIPLIER
budget = timeout * MARGIN
print(f"\nFastest connection timeout: {timeout} ms (RPI {fastest_rpi} ms x {TIMEOUT_MULTIPLIER})")
print(f"Recovery budget ({int(MARGIN * 100)}% margin): {budget:.1f} ms")
for name, t in recovery:
    verdict = "PASS" if t <= budget else "FAIL"
    print(f"{name:28} {t:8.1f} ms  {verdict}")
```

**Output**

```text
Class                        Conns  RPI  Bytes     Mbps
Remote I/O adapters            150   20     40    7.800
Drives                          40   10     24    3.648
Controller-to-controller         6   50    500    0.566
Total per direction (Mbps): 12.014
Utilization of 1000 Mbps uplink: 1.20%

Fastest connection timeout: 40 ms (RPI 10 ms x 4)
Recovery budget (50% margin): 20.0 ms
REP ring (lab-measured)          18.0 ms  PASS
DLR (lab-measured)                3.0 ms  PASS
RSTP (lab-measured)            1200.0 ms  FAIL
```

The result shows two points: steady-state bandwidth is rarely the constraint on a gigabit uplink, and failover time against the fastest connection timeout usually is.

---

### Validation and Testing

Build a test plan in a lab that mirrors production firmware and topology, and repeat key tests after major changes.

| Test | Expected Result |
| --- | --- |
| Single link failure in each ring and each redundant-star bundle | Recovery within the budget, no I/O connection faults |
| Distribution switch failure and return (including preemption) | Gateway and routing recover, no prolonged loss on return |
| Uplink failure under full cyclic load | Remaining path carries traffic without congestion-driven loss |
| IGMP querier failure | Standby querier takes over, or the condition is detected and alarmed |
| Multicast flooding test (snooping disabled in lab only) | Quantifies the benefit and device sensitivity |
| QoS under congestion | Critical classes keep low loss and bounded delay |
| PTP offset and holdover | Offset stays within the application tolerance, holdover behavior documented |
| Firewall HA failover | Sessions persist or reconnect within tolerance |
| Authentication server outage | Defined fail-open or fail-closed behavior, documented and approved |
| Broadcast storm or loop injection | Storm control and BPDU guard contain the fault to one VLAN or port |
| Switch replacement | Configuration restore and device re-onboarding within the target time |

Capture results, including firmware versions, so baselines remain traceable.

---

### Emerging Directions

- **Time-Sensitive Networking (TSN):** IEEE 802.1 standards for scheduled traffic, frame preemption, redundancy (802.1CB), and time synchronization (802.1AS). Industrial adoption, including EtherNet/IP and OPC UA over TSN, is evolving. [Inference]
- **Ethernet-APL (Advanced Physical Layer):** two-wire, intrinsically safe Ethernet for process-industry field devices.
- **Software-defined and intent-based networking:** fabric-based segmentation and automation for industrial networks.
- **Edge computing and cloud connectivity:** controlled data paths from OT to analytics platforms through the IDMZ.
- **Private 5G and Wi-Fi 6/6E/7:** mobile and wireless use cases, subject to validation for latency and determinism.
- **Zero Trust principles:** continuous verification and least-privilege access applied to OT, adapted for availability and safety.

---

### Common Pitfalls

- **Flat networks:** a single large VLAN spanning the plant, which enlarges the failure domain and multicast flooding.
- **Spanning-tree misdesign:** no deliberate root bridge, mixed protocol modes, or uncontrolled topology changes that disturb I/O.
- **Missing IGMP querier:** multicast I/O stops after membership timers expire.
- **Recovery slower than the connection timeout:** the network "recovers" but controllers have already faulted I/O.
- **Oversized rings:** too many switches in one ring, causing slower convergence and congestion when traffic reverses direction.
- **Routing multicast without a plan:** TTL of 1, no PIM, or no rendezvous point.
- **Unmanaged or consumer-grade switches** in production cells, which lack monitoring, QoS, IGMP features, and security.
- **Direct IT-to-OT connectivity:** bypassing the IDMZ for convenience, such as a permanent vendor VPN into the Industrial Zone.
- **Ignoring physical-layer quality:** poor terminations, EMI exposure, wrong cable categories, or missing grounding.
- **No configuration backup or inventory,** making switch replacement a multi-hour outage.
- **Security features enabled with no fallback plan,** such as 802.1X with no tested behavior for authentication-server failure.
- **Copying a reference design verbatim** without verifying platform support, scale, and firmware versions.

---

### Quick Reference Checklist

- [ ] Zones, conduits, and Purdue levels documented and approved
- [ ] No direct Enterprise-to-Industrial traffic; IDMZ with HA firewalls in place
- [ ] Hierarchical design sized for the plant; Layer 3 at distribution, Layer 2 within the Cell/Area Zone
- [ ] Topology per cell chosen from the availability requirement
- [ ] Measured failover time meets $T_{recovery} < M \cdot RPI_{min}$ with margin
- [ ] VLAN and IP plan documented, with management, quarantine, and blackhole VLANs
- [ ] IGMP snooping and a querier in every multicast VLAN; PIM and TTL planned where routed
- [ ] DSCP trust boundary and queue mapping defined and tested
- [ ] PTP grandmaster, boundary clocks, and transparent clocks planned; NTP secured
- [ ] Port security, DHCP snooping, BPDU guard, storm control tuned, unused ports disabled
- [ ] 802.1X / MAB with tested fallback; TACACS+ for administrative access
- [ ] CIP Security and device hardening enabled where supported
- [ ] Passive OT monitoring and central logging deployed
- [ ] Wireless surveyed, segmented, and authenticated
- [ ] Physical infrastructure documented, labeled, grounded, and environmentally rated
- [ ] Configuration backups, asset inventory, and change management operating
- [ ] Lab validation and failure-mode testing completed and recorded

---

**Conclusion**

Converged Plantwide Ethernet reference architectures provide a validated blueprint for building industrial networks that carry real-time control and enterprise traffic together without sacrificing availability or security. Their core ideas are consistent: map Purdue levels and IEC 62443 zones onto a hierarchical Ethernet design, keep Cell/Area Zones as well-bounded Layer 2 domains, choose resiliency mechanisms whose recovery time stays below the control system's connection timeout, control multicast and prioritize traffic with QoS, distribute precise time, and enforce zone boundaries through an Industrial DMZ with layered security. Because platforms, features, and test results evolve, use the published CVDs and DIGs as the starting point, then validate every design against your own devices, firmware, and operational requirements.

**Related Topics**

- Purdue Model, ISA-95, and IEC 62443 Zones and Conduits
- EtherNet/IP and CIP Fundamentals (Implicit and Explicit Messaging)
- Resilient Ethernet Protocol (REP), Flex Links, and EtherChannel Design
- Device Level Ring (DLR) and Parallel Redundancy Protocol (PRP/HSR)
- Multicast in Industrial Networks: IGMP, PIM, and Querier Design
- QoS for Industrial Ethernet and CIP Traffic Classes
- IEEE 1588 PTP, CIP Sync, and Time Distribution Design
- Industrial DMZ Design and Secure Remote Access
- 802.1X, ISE, and Identity-Based Segmentation in OT
- CIP Security and Certificate Management for OT
- Network Address Translation for Machine Builders and OEM Integration
- Industrial Wireless: WLAN, Workgroup Bridges, and Ultra-Reliable Backhaul
- Industrial Data Center Design and Virtualization at Level 3
- Time-Sensitive Networking (TSN) and Ethernet-APL
- OT Network Monitoring, Cyber Vision, and Anomaly Detection
- Physical Infrastructure: Cabling, Zone Enclosures, Grounding, and Bonding