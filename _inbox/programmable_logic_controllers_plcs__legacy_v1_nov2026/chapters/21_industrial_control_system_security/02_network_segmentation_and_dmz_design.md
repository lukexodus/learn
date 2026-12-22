## Network Segmentation and DMZ Design


### Overview

**Network segmentation** divides an industrial network into smaller, separately controlled parts so that a failure, misconfiguration, or compromise in one part cannot freely spread to others. A **DMZ (demilitarized zone)**, called an **Industrial DMZ (IDMZ)** in control systems, is a buffer network placed between two zones of different trust, typically the enterprise IT network and the plant-floor operational technology (OT) network. Nothing crosses the DMZ directly. Traffic is terminated in the DMZ by a broker service and then re-initiated on the other side.

For PLC-based systems, segmentation is one of the most effective security and reliability measures, because PLCs and their industrial protocols were historically designed for trusted, isolated networks. Many protocols such as Modbus TCP and classic EtherNet/IP explicit messaging have no built-in authentication, so the network itself must enforce who can talk to what.

Three standards and models underpin most designs:

- **Purdue Enterprise Reference Architecture (Purdue model)**: a layered functional model. Level 0 is the physical process (sensors, actuators), Level 1 is basic control (PLCs, drives), Level 2 is area supervisory control (HMIs, SCADA clients), Level 3 is site operations (historians, engineering servers), Level 3.5 is the industrial DMZ, and Levels 4 and 5 are the enterprise and external networks.
- **IEC 62443**: a series of standards for industrial automation and control system (IACS) security. It defines **zones** (groups of assets sharing the same security requirements) and **conduits** (the controlled communication paths between zones). Part 3-2 covers zone and conduit risk assessment, and Part 3-3 defines system security requirements, including network segmentation and zone boundary protection.
- **NIST SP 800-82**: guidance on securing industrial control systems, including recommended segmentation and DMZ architectures.

**Key Points**

- A **zone** groups assets with similar function and risk. A **conduit** is the only approved path between zones, and it is controlled, monitored, and documented.
- Apply a **default-deny** policy at every zone boundary. Permit only the specific source, destination, protocol, port, and direction that the process requires.
- No direct session should cross the IDMZ. Enterprise users and systems connect to a service in the DMZ, and a different session connects from the DMZ to the OT side.
- Initiate connections from the more trusted zone toward the less trusted zone where the application allows it (for example, the historian pushes data out, or the DMZ broker pulls it, rather than the enterprise reaching in).
- Segmentation must respect real-time behavior. Cyclic I/O traffic, multicast, and redundancy protocols such as ring and parallel protocols can break when blindly routed through a firewall.
- Segmentation is not a substitute for device hardening, patching, authentication, or monitoring. It is one layer in a defense-in-depth strategy.
- Product capabilities, default port numbers, and protocol behaviors vary by vendor and firmware version. Confirm details in vendor documentation before writing firewall rules.

### Where Segmentation Applies

| Boundary | Purpose |
| --- | --- |
| Enterprise IT to OT (IDMZ) | Prevent direct access between business networks and control systems |
| Site operations to control area | Restrict servers and engineering workstations to approved PLC interactions |
| Between production cells or lines | Contain faults and malware, and limit broadcast and multicast domains |
| Safety system network | Isolate safety PLCs and safety I/O from general control traffic |
| Remote vendor and maintenance access | Provide brokered, audited, time-limited access |
| Wireless networks | Treat as a separate, less trusted zone |
| Guest, contractor, and laptop ports | Keep unmanaged devices away from controllers |
| Building automation, CCTV, and IoT devices | Prevent unrelated systems from sharing the control network |

### Threats and Failures Addressed

| Threat or failure | How segmentation helps |
| --- | --- |
| Ransomware or worm spreading from IT | Blocks lateral movement into OT, or confines it to one zone |
| Compromised remote-access credential | Limits reach to a jump host and approved targets |
| Unauthorized program download to a PLC | Restricts engineering protocols to approved workstations |
| Broadcast or multicast storm | Confines the fault to one VLAN or cell |
| Misconfigured device with duplicate IP | Limits the impact to its own subnet |
| Reconnaissance scanning | Prevents the scanner from reaching unrelated controllers |
| Insecure legacy device that cannot be patched | Compensating control by isolating the device behind a boundary |
| Accidental cross-connection between lines | Prevents unintended process interaction |

### Segmentation Techniques

| Technique | How it works | Strengths | Limitations |
| --- | --- | --- | --- |
| Physical separation | Separate switches and cabling per zone | Strongest isolation, simple to reason about | Higher cost and cabling |
| VLANs (802.1Q) | Logical Layer 2 domains on shared switches | Flexible, inexpensive | Not a security boundary alone. Misconfiguration (for example, VLAN hopping through a trunk with a native VLAN issue) can bypass it |
| Layer 3 routing with ACLs | Routed interfaces with access control lists | Fast, scalable, stateless | Stateless ACLs lack session awareness and application inspection |
| Stateful firewall | Tracks connection state, applies zone policy | Good control and logging | Added latency and a potential single point of failure |
| Industrial or deep packet inspection firewall | Understands industrial protocol function codes | Can allow reads but block writes or program downloads | Protocol coverage varies. Requires tuning |
| Microsegmentation | Per-device or per-group policy at the switch port or host | Fine-grained control | Operationally complex, and requires good asset knowledge |
| Unidirectional gateway (data diode) | Hardware-enforced one-way data path | Very strong for outbound-only data flows | Cannot carry bidirectional protocols without replication software |
| Air gap | No network connection | Maximum isolation | Seldom absolute in practice, because removable media and laptops bridge it |

A **VLAN** (virtual LAN) is a logical Layer 2 broadcast domain. A **trunk** is a switch link that carries several VLANs using 802.1Q tags. A **stateful firewall** keeps a table of active connections and permits return traffic automatically, based on state.

### Reference Architecture

```mermaid
flowchart TD
    A["Enterprise network, Levels 4 and 5"] --> FW1["Enterprise firewall"]
    FW1 --> D["Industrial DMZ, Level 3.5"]
    D --> D1["Patch and update relay"]
    D --> D2["Historian mirror or data broker"]
    D --> D3["Remote access gateway and jump host"]
    D --> D4["Reverse proxy, time and DNS relay"]
    D --> FW2["Industrial firewall"]
    FW2 --> L3["Site operations, Level 3"]
    L3 --> L2["Area supervisory, Level 2"]
    L2 --> FW3["Cell or area firewall"]
    FW3 --> C1["Cell 1 control zone, Level 1"]
    FW3 --> C2["Cell 2 control zone, Level 1"]
    FW3 --> S["Safety zone"]
    C1 --> P1["Process I/O, Level 0"]
    C2 --> P2["Process I/O, Level 0"]
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 420" width="720" height="420" role="img">
<title>Purdue-Aligned Segmentation with Industrial DMZ (svg_diagram)</title>
<rect x="0" y="0" width="720" height="420" fill="#ffffff" stroke="#999999" />
<text x="360" y="24" text-anchor="middle" font-family="Arial" font-size="16" font-weight="bold" fill="#111111">Purdue-Aligned Segmentation with Industrial DMZ (svg_diagram)</text>
<rect x="20" y="40" width="480" height="38" fill="#cde7ff" stroke="#333333" />
<text x="260" y="64" text-anchor="middle" font-family="Arial" font-size="13" fill="#111111">Levels 4-5: Enterprise IT, business systems, internet</text>
<text x="515" y="64" font-family="Arial" font-size="11" fill="#111111">Lowest trust to OT</text>
<rect x="20" y="82" width="480" height="18" fill="#f4b6b0" stroke="#333333" />
<text x="260" y="95" text-anchor="middle" font-family="Arial" font-size="11" fill="#111111">Enterprise firewall: default deny, no direct IT-to-OT sessions</text>
<rect x="20" y="104" width="480" height="62" fill="#ffe3b3" stroke="#333333" />
<text x="260" y="122" text-anchor="middle" font-family="Arial" font-size="13" font-weight="bold" fill="#111111">Level 3.5: Industrial DMZ</text>
<text x="260" y="140" text-anchor="middle" font-family="Arial" font-size="11" fill="#111111">Patch relay | Historian mirror | Jump host | Proxy | Time/DNS relay</text>
<text x="260" y="156" text-anchor="middle" font-family="Arial" font-size="11" fill="#111111">Sessions terminate here and are re-initiated on the other side</text>
<text x="515" y="138" font-family="Arial" font-size="11" fill="#111111">Brokered services only</text>
<rect x="20" y="170" width="480" height="18" fill="#f4b6b0" stroke="#333333" />
<text x="260" y="183" text-anchor="middle" font-family="Arial" font-size="11" fill="#111111">Industrial firewall: OT boundary, protocol-aware rules</text>
<rect x="20" y="192" width="480" height="36" fill="#d9f2d0" stroke="#333333" />
<text x="260" y="215" text-anchor="middle" font-family="Arial" font-size="13" fill="#111111">Level 3: Site operations (historian, engineering, AD for OT)</text>
<rect x="20" y="232" width="480" height="36" fill="#d9f2d0" stroke="#333333" />
<text x="260" y="255" text-anchor="middle" font-family="Arial" font-size="13" fill="#111111">Level 2: Area supervisory (HMI, SCADA clients)</text>
<rect x="20" y="272" width="228" height="18" fill="#f4b6b0" stroke="#333333" />
<text x="134" y="285" text-anchor="middle" font-family="Arial" font-size="11" fill="#111111">Cell firewall or L3 ACL</text>
<rect x="272" y="272" width="228" height="18" fill="#f4b6b0" stroke="#333333" />
<text x="386" y="285" text-anchor="middle" font-family="Arial" font-size="11" fill="#111111">Cell firewall or L3 ACL</text>
<rect x="20" y="294" width="228" height="40" fill="#e6d9f2" stroke="#333333" />
<text x="134" y="312" text-anchor="middle" font-family="Arial" font-size="12" fill="#111111">Level 1: Cell 1 PLCs, drives</text>
<text x="134" y="327" text-anchor="middle" font-family="Arial" font-size="11" fill="#111111">VLAN 110</text>
<rect x="272" y="294" width="228" height="40" fill="#e6d9f2" stroke="#333333" />
<text x="386" y="312" text-anchor="middle" font-family="Arial" font-size="12" fill="#111111">Level 1: Cell 2 PLCs, drives</text>
<text x="386" y="327" text-anchor="middle" font-family="Arial" font-size="11" fill="#111111">VLAN 120</text>
<rect x="20" y="338" width="228" height="30" fill="#f2f2f2" stroke="#333333" />
<text x="134" y="357" text-anchor="middle" font-family="Arial" font-size="12" fill="#111111">Level 0: Sensors, actuators</text>
<rect x="272" y="338" width="228" height="30" fill="#f2f2f2" stroke="#333333" />
<text x="386" y="357" text-anchor="middle" font-family="Arial" font-size="12" fill="#111111">Level 0: Sensors, actuators</text>

<text x="515" y="212" font-family="Arial" font-size="11" fill="`#111111`">Highest trust</text>

<text x="515" y="316" font-family="Arial" font-size="11" fill="`#111111`">Real-time zones</text>

<text x="20" y="392" font-family="Arial" font-size="11" fill="`#111111`">Red bars are enforcement points (conduits). Each conduit has an explicit allow-list and logging.</text>

<text x="20" y="408" font-family="Arial" font-size="11" fill="`#111111`">Safety networks are shown as a separate zone in a full design and are omitted here for clarity.</text>

</svg>

### Zones and Conduits (IEC 62443 Approach)

The IEC 62443 workflow for segmentation follows these steps:

1. **Inventory assets** (controllers, HMIs, servers, switches, remote access paths, and data flows).
2. **Perform a risk assessment** to determine consequences and likelihood for each group of assets.
3. **Partition assets into zones** by function, criticality, and required security level.
4. **Identify conduits**: every communication path between zones, including indirect ones such as USB media and engineering laptops.
5. **Assign a target security level (SL-T)** to each zone and conduit.
6. **Select countermeasures** that achieve the target level, such as firewalls, authentication, encryption, and monitoring.
7. **Document and maintain** the zone and conduit model as the plant changes.

IEC 62443 defines four security levels (SL 1 to SL 4) that describe protection against increasingly capable attackers. The target level assigned to a zone is a risk-based decision, not a fixed rule for any specific process area.

**Zone design criteria**

| Criterion | Example grouping |
| --- | --- |
| Functional | All packaging-line PLCs and HMIs in one zone |
| Criticality | Safety instrumented systems separate from basic control |
| Ownership | A vendor-managed skid in its own zone |
| Physical location | A remote pump station |
| Lifecycle or patchability | Unpatchable legacy PLCs in a quarantined zone |
| Communication pattern | Assets that talk mostly to each other stay together |

A useful sanity check is the number of conduits. For $N$ zones, a full mesh has up to

$$C_{max} = \frac{N(N-1)}{2}$$

possible conduits, whereas a hub-style design, in which every zone connects only to a central enforcement point, has

$$C_{hub} = N - 1$$

**Example:** With $N = 8$ zones, $C_{max} = 28$ and $C_{hub} = 7$. Fewer conduits mean fewer rule sets to maintain, review, and audit.

### Industrial DMZ Design

#### Principles

1. **No direct IT-to-OT sessions.** Every enterprise-to-OT exchange passes through a service in the DMZ.
2. **Terminate and re-initiate.** A client in the enterprise connects to a DMZ server. A separate connection from the DMZ server (or from OT toward the DMZ) carries the data.
3. **Outbound initiation from OT.** Where possible, OT systems push or are polled from the DMZ, so that inbound connections into the OT firewall are minimized.
4. **Minimal DMZ footprint.** Place only what is needed in the DMZ, harden each host, and keep the list documented.
5. **Separate management plane.** Administer DMZ hosts from a dedicated management network, not from the enterprise.
6. **Independent trust.** Do not rely on the same credentials, directory, or administrative group across IT and the DMZ or OT.

#### Common DMZ Architectures

| Architecture | Description | Benefits | Trade-offs |
| --- | --- | --- | --- |
| Single firewall, three interfaces (three-legged) | One firewall with enterprise, DMZ, and OT interfaces | Lower cost and simple | One device carries all policy. A compromise or misconfiguration affects both boundaries |
| Dual firewall (sandwich) | An enterprise-side firewall and an OT-side firewall around the DMZ | Stronger separation, and an attacker must breach two devices | Higher cost, and more policy to manage |
| Dual firewall from different vendors | As above, with different products | Reduces common-vulnerability risk | Greater operational complexity and skills needed |
| Firewall plus data diode | One-way hardware path from OT to DMZ | Strong integrity for outbound telemetry | Only suits one-directional flows |
| Dual-homed server | A host with a NIC in each zone | Inexpensive | Weak: the host becomes a bridge. Generally discouraged |

#### What Typically Belongs in the IDMZ

| Service | Role | Notes |
| --- | --- | --- |
| Historian replica or mirror | Provides enterprise users with process data without access to the OT historian | Replication is normally initiated from OT toward the DMZ, or pulled by the DMZ |
| Patch and update relay (WSUS, AV update proxy, firmware repository) | Staging point for validated patches | Patches are tested before release into OT |
| Remote access gateway and jump host | Brokered, MFA-protected access for staff and vendors | Records sessions and enforces time windows |
| Reverse proxy or web portal | Publishes dashboards and reports | Presents read-only views |
| File transfer and malware scanning station | Controlled transfer of files in and out | Replaces removable media where possible |
| OPC UA aggregation or relay | Moves data across the boundary | Use secure channels and certificates |
| Time and DNS relay | Provides NTP and name resolution without exposing OT servers | Keep internal OT names out of enterprise DNS |
| Log collector and security monitoring forwarder | Receives logs from OT for forwarding to the security operations center | One-way where practicable |

**What to avoid in the DMZ:** domain controllers that fully trust the enterprise forest, general-purpose file shares, administrator workstations, and any system that holds credentials for OT devices.

### Data Flow Patterns Across the Boundary

| Flow | Direction of initiation | Recommended pattern |
| --- | --- | --- |
| Process data to enterprise reporting | OT or DMZ initiates | Historian pushes or the DMZ broker pulls into a DMZ replica. The enterprise queries the replica |
| Recipe or work order to OT | Enterprise to DMZ, then DMZ to OT or OT pulls | Stage in the DMZ, and let the OT application fetch and validate |
| Operating system and antivirus patches | OT or DMZ pulls | Patches are staged and tested in the DMZ before use |
| PLC program download | Engineering workstation to PLC | Only from a managed engineering workstation inside the OT zone, never from the enterprise |
| Remote support | User to jump host (DMZ), then jump host to OT target | MFA, session recording, approval workflow |
| Log forwarding | OT to DMZ collector, then to enterprise | Encrypted, and where possible unidirectional |
| Time synchronization | OT clients to an OT time server, which syncs to a DMZ relay | Avoid many OT devices reaching external time sources |

### Industrial Protocols and Segmentation

Different protocols need different handling at a boundary. The ports below are common defaults. Devices can be configured differently, so verify them for each product.

| Protocol | Typical transport and port | Segmentation considerations |
| --- | --- | --- |
| EtherNet/IP explicit messaging (CIP) | TCP 44818 | Suitable for routed and firewalled paths. Restrict to approved engineering and HMI sources |
| EtherNet/IP implicit I/O (CIP I/O) | UDP 2222, often multicast | Often keep I/O producers and consumers in one Layer 2 domain. Multicast needs IGMP snooping and an IGMP querier. Multicast TTL defaults are often 1, so routing may need explicit device configuration [verify per device] |
| CIP Security (EtherNet/IP over TLS and DTLS) | TCP and UDP 2221 | Adds authentication and encryption on supporting devices |
| Modbus TCP | TCP 502 | No authentication. Limit sources, and where possible restrict function codes through an inspecting firewall |
| Siemens S7 communication (S7comm) | TCP 102 | Restrict to engineering and supervisory hosts. Newer S7 protocols add integrity protection and encryption on supporting firmware |
| PROFINET | Layer 2 real-time frames, DCP, and UDP 34962 to 34964 for acyclic services | Real-time portions are not routable. Keep IO controllers and devices in one Layer 2 segment |
| OPC UA | TCP 4840 default | Supports certificate-based authentication and encryption. Convenient for crossing boundaries with a single, known port |
| OPC Classic (DA, HDA, A&E) | DCOM with TCP 135 and dynamic ports | Difficult to firewall safely. Use a tunneler or migrate to OPC UA |
| DNP3 | TCP or UDP 20000 | Common in utilities. Secure Authentication adds integrity checks where supported |
| IEC 60870-5-104 | TCP 2404 | Restrict to master station addresses |
| BACnet/IP | UDP 47808 | Place building systems in a separate zone from process control |
| MQTT | TCP 1883, TLS on 8883 | Use TLS with client authentication. Brokers belong in the DMZ or an IT-side zone |
| SSH, HTTPS, RDP | TCP 22, 443, 3389 | Allow only through the jump host, and disable direct exposure |
| Syslog, SNMP | UDP 514 (TLS 6514), UDP 161 and 162 | Use SNMPv3. Restrict to the monitoring host |

**Layer 2 real-time traffic** (such as PROFINET real-time frames and some ring and redundancy protocols) cannot cross a router or ordinary firewall. Design the cell as a Layer 2 segment, and place the boundary firewall between the cell and the rest of the network.

### Example: Zone and Conduit Model for a Packaging Plant

**Scenario:** A plant has two packaging lines, a site historian, an engineering workstation, a remote vendor connection, and an enterprise MES (manufacturing execution system) that needs production counts.

**Zones**

| Zone | Assets | VLAN | Subnet (example) | Target risk handling |
| --- | --- | --- | --- | --- |
| Z1 Enterprise | MES, ERP, office clients | n/a | 10.1.0.0/16 | Lowest trust to OT |
| Z2 IDMZ | Historian mirror, jump host, patch relay | 300 | 10.30.0.0/24 | Hardened and monitored |
| Z3 Site operations | Historian, engineering workstation, OT directory service | 200 | 10.20.0.0/24 | Managed and patched |
| Z4 Line 1 control | PLC, drives, HMI | 110 | 10.20.10.0/24 | Real-time zone |
| Z5 Line 2 control | PLC, drives, HMI | 120 | 10.20.20.0/24 | Real-time zone |
| Z6 Safety | Safety PLC and safety I/O | 150 | 10.20.50.0/24 | Highest integrity |
| Z7 Vendor skid | Third-party packaging machine | 130 | 10.20.30.0/24 | Quarantined, restricted |

**Conduits and permitted flows**

| ID | From | To | Service | Protocol and port | Initiator | Action |
| --- | --- | --- | --- | --- | --- | --- |
| C1 | Z3 historian | Z2 historian mirror | Data replication | Vendor replication port or OPC UA TCP 4840 | Z3 | Allow |
| C2 | Z1 MES | Z2 mirror | Query process data | HTTPS 443 | Z1 | Allow |
| C3 | Z1 MES | Z3 | Any | Any | Z1 | Deny |
| C4 | Z3 engineering workstation | Z4 PLC | Program and monitor | TCP 44818 | Z3 | Allow, source limited to one host |
| C5 | Z4 HMI | Z4 PLC | Operator interface | TCP 44818 | Z4 | Allow within the zone |
| C6 | Z4 | Z5 | Any | Any | Either | Deny |
| C7 | Z2 jump host | Z3 engineering workstation | Remote desktop | TCP 3389 | Z2 | Allow, with MFA and approval |
| C8 | Z2 jump host | Z4 PLC | Any | Any | Z2 | Deny (engineering station is the only path) |
| C9 | Z4, Z5, Z7 | Z6 | Any | Any | Any | Deny. Safety communications stay inside Z6 |
| C10 | Z3 | Z2 patch relay | Updates | HTTPS 443 | Z3 | Allow |
| C11 | Any | Any | Unmatched | Any | Any | Deny and log |

**Output**

This design yields a small, reviewable policy: the enterprise can read mirrored data but cannot reach PLCs, a vendor can reach only the jump host, lines cannot interfere with each other, and safety traffic remains in a separate zone.

### Example: Vendor-Neutral Firewall Policy Logic

Firewall policies are evaluated top to bottom, and the first matching rule applies. Rule order and the final default-deny rule are critical.

```plaintext
# Zone boundary: Site operations (Z3) -> Line 1 control (Z4)
# Policy order matters: specific allows, then explicit deny with logging

1. ALLOW  src=10.20.0.50 (EngWS)   dst=10.20.10.5 (PLC1)   proto=TCP dport=44818   log=session
2. ALLOW  src=10.20.0.50 (EngWS)   dst=10.20.10.6 (HMI1)   proto=TCP dport=3389    log=session
3. ALLOW  src=10.20.0.60 (Hist)    dst=10.20.10.5 (PLC1)   proto=TCP dport=44818   log=session
4. ALLOW  src=10.20.0.10 (NTP)     dst=10.20.10.0/24       proto=UDP dport=123     log=none
5. DENY   src=any                  dst=any                 proto=any               log=all
```

**Equivalent Linux nftables illustration**

```plaintext
table inet ot_boundary {
    chain forward {
        type filter hook forward priority 0; policy drop;

        ct state established,related accept
        ct state invalid drop

        # Engineering workstation to Line 1 PLC (CIP explicit messaging)
        iifname "vlan200" oifname "vlan110" ip saddr 10.20.0.50 ip daddr 10.20.10.5 tcp dport 44818 accept

        # Historian to Line 1 PLC
        iifname "vlan200" oifname "vlan110" ip saddr 10.20.0.60 ip daddr 10.20.10.5 tcp dport 44818 accept

        # Time service to Line 1 subnet
        iifname "vlan200" oifname "vlan110" ip saddr 10.20.0.10 ip daddr 10.20.10.0/24 udp dport 123 accept

        # Log what is about to be dropped by the default policy
        limit rate 5/second log prefix "OT-DROP " counter
    }
}
```

This listing shows structure only. Interface names, syntax, and defaults differ among firewall products and operating system versions. Test any rule set in a lab before applying it to a production line, because an overly strict rule can stop cyclic I/O or an HMI.

### Example: Switch-Level VLAN Segmentation (Illustrative)

The following listing uses Cisco IOS style commands to illustrate the concept of access ports, a trunk, and protective features. Syntax and feature names differ among vendors.

```plaintext
vlan 110
 name LINE1_CONTROL
vlan 120
 name LINE2_CONTROL
vlan 200
 name SITE_OPS

interface GigabitEthernet1/0/1
 description PLC1_Line1
 switchport mode access
 switchport access vlan 110
 spanning-tree portfast
 spanning-tree bpduguard enable
 storm-control broadcast level 1.00
 storm-control multicast level 5.00
 switchport port-security
 switchport port-security maximum 1

interface GigabitEthernet1/0/48
 description Trunk_to_Boundary_Firewall
 switchport mode trunk
 switchport trunk allowed vlan 110,120,200
 switchport trunk native vlan 999

interface Vlan999
 shutdown
```

**Key hardening ideas shown**

- Access ports are set explicitly to access mode. Do not leave ports on dynamic trunk negotiation.
- A trunk allows only the needed VLANs, and its native VLAN is a unused, shut-down VLAN to reduce VLAN-hopping risk.
- Storm control limits broadcast and multicast floods. Multicast limits must be tuned because EtherNet/IP I/O may use multicast legitimately.
- Port security restricts the number of MAC addresses on a port. Use it carefully with devices that replace hardware or use redundant adapters.
- Unused ports should be administratively shut down and placed in an unused VLAN.

### Addressing and Subnet Sizing

A subnet with prefix length $p$ provides

$$N_{hosts} = 2^{(32 - p)} - 2$$

usable host addresses (subtracting the network and broadcast addresses).

| Prefix | Usable hosts |
| --- | --- |
| /30 | 2 |
| /28 | 14 |
| /26 | 62 |
| /24 | 254 |
| /23 | 510 |

**Example:** A cell has 40 devices now and room for 30 percent growth. The target is $40 \times 1.3 = 52$ hosts, so a /26 (62 hosts) fits. Avoid choosing a prefix so large that an entire plant lands in a single broadcast domain.

Use a documented, hierarchical scheme. One common approach is to encode the site, area, and function in octets, for example `10.<site>.<area>.<host>`. Keep OT address space separate from enterprise space, and avoid overlaps that force network address translation (NAT) between zones. Where NAT is unavoidable, document it, because it complicates logs and troubleshooting.

### Availability and Performance Considerations

A firewall or boundary switch in the path of control traffic becomes part of the plant's availability chain.

For a redundant pair with independent availability $A$ per unit, the combined availability is

$$A_{pair} = 1 - (1 - A)^2$$

**Example:** With $A = 0.999$ per firewall, $A_{pair} = 1 - (0.001)^2 = 0.999999$. This estimate ignores common-cause failures, failover time, and configuration errors, so real availability is lower [Inference: simple independent-failure model].

| Consideration | Guidance |
| --- | --- |
| Latency | Cyclic I/O update intervals (RPI) of a few milliseconds are sensitive to added delay. Keep I/O traffic within Layer 2 cells, and use firewalls on supervisory and engineering paths. Verify added latency by measurement. |
| Throughput | Size the firewall for peak inspected throughput and concurrent sessions, including HMI polling, historian collection, and alarm bursts |
| Failure mode | Decide whether a failed boundary device fails open or closed, and what the process needs |
| Redundancy | Use redundant firewalls (active-standby) and redundant uplinks. Verify state synchronization and failover time under load |
| Layer 2 redundancy protocols | Ring protocols (such as Device Level Ring) and parallel redundancy protocols (PRP, HSR) operate at Layer 2. Keep them inside a cell and understand how they interact with the boundary |
| Multicast | Enable IGMP snooping with a querier in each Layer 2 domain that carries multicast I/O |
| Time synchronization | Provide a local, authenticated time source so that logs and sequence-of-events data align |
| Power and environment | Boundary devices need industrial ratings and backup power consistent with the process |

### Remote Access Design

```mermaid
flowchart LR
    U["Remote user or vendor"] --> VPN["VPN or secure gateway in IDMZ"]
    VPN --> MFA["Multi-factor authentication and approval"]
    MFA --> JH["Jump host in IDMZ"]
    JH --> FW["Industrial firewall, allow-list"]
    FW --> EWS["Engineering workstation in OT"]
    EWS --> PLC["PLC in control zone"]
    JH -. "session recording and logging" .-> LOG["Log collector"]
```

**Design rules**

1. Terminate remote connections in the DMZ, never directly in the control zone.
2. Require multi-factor authentication and individual accounts, with no shared vendor passwords.
3. Grant access per task, with an expiry time and an approval workflow.
4. Record sessions and forward logs outside the OT network.
5. Allow only the minimum target systems, and prefer an OT-side engineering workstation as the single path to PLCs.
6. Disable vendor-installed modems, cellular gateways, and unmanaged remote-access tools that bypass the boundary.
7. Use a physical or logical enable switch (for example, a key switch on a gateway) for high-consequence systems where practical.

### Wireless, Safety, and Special Cases

| Case | Segmentation approach |
| --- | --- |
| Plant wireless (Wi-Fi, handheld terminals) | Separate VLAN and SSID, with certificate-based authentication, and a firewall boundary to the control network. Allow only the needed applications |
| Safety networks (CIP Safety, PROFIsafe) | Keep safety devices in their own zone or on a dedicated network. Safety protocols add their own integrity mechanisms, but they do not replace network isolation or access control [Inference: verify the vendor's recommended architecture] |
| Legacy or unpatchable controllers | Place in a restricted zone behind a firewall, and allow only essential peers |
| Third-party skids and OEM machines | Treat as separate zones, and expose only a defined interface (such as one PLC-to-PLC connection or an OPC UA endpoint) |
| Building management and security cameras | Separate from process control, with their own conduit to enterprise services |
| Cloud connectivity and IIoT gateways | Terminate in the DMZ or an edge gateway with outbound-only connections and strict allow-lists |
| Temporary engineering laptops | Connect only to a designated maintenance port that places the laptop in a monitored, restricted VLAN |

### Monitoring and Detection at Boundaries

Segmentation reduces risk only if violations are noticed.

| Mechanism | Purpose |
| --- | --- |
| Firewall logs for denied and allowed sessions | Detect scans, unexpected connections, and policy gaps |
| Passive network monitoring (SPAN port or network TAP feeding an OT intrusion detection system) | Observe traffic without affecting control. A TAP is a hardware device that copies traffic for monitoring |
| Asset discovery | Maintain an accurate inventory of what is on each segment |
| Baseline of normal flows | Alert on new talkers, new protocols, or new function codes (for example, a program download) |
| Change management for rules | Every firewall change is requested, reviewed, tested, and documented |
| Configuration backup of boundary devices | Enable rapid recovery and detect unauthorized changes |
| Periodic rule review | Remove unused rules, and re-check the ones with broad scope |

Active scanning of live PLC networks can disturb fragile devices. Run any active scans only in approved windows or on test systems, using methods approved for industrial equipment.

### Implementation Procedure

1. **Document the current state**: collect network diagrams, switch configurations, IP plans, and observed traffic flows (use passive capture first).
2. **Build the asset and flow inventory**: record every device, its role, and every communication partner, protocol, and port.
3. **Define zones and conduits**, then assign owners to each.
4. **Design the IDMZ**: choose the architecture, host list, and the data flows that cross it.
5. **Plan IP addressing and VLANs**, including growth.
6. **Select enforcement points** and products appropriate to latency, protocol, and environmental needs.
7. **Build and test in a lab or maintenance window**, including failover and failure behavior.
8. **Implement in phases**: begin in monitor (log only) mode on the boundary where supported, review the logs, then switch to enforcement.
9. **Validate** that the process runs normally and that blocked traffic is truly unnecessary.
10. **Operate and maintain**: log review, rule hygiene, patching of boundary devices, and re-assessment after changes.

### Design Considerations and Best Practices

1. **Start from traffic, not assumptions.** Use observed flows to build the allow-list. Unknown traffic should be investigated rather than allowed blindly.
2. **Apply default-deny with explicit, narrow allows.** Use specific hosts and ports rather than subnet-wide any-any rules.
3. **Prefer fewer, well-defined conduits.** Every extra conduit is an extra path to maintain and secure.
4. **Keep real-time Layer 2 traffic inside a cell.** Place the firewall at the cell boundary.
5. **Do not use VLANs alone as a security boundary.** Combine them with routed or firewalled boundaries and hardened switch configuration.
6. **Treat the DMZ as hostile-adjacent.** Harden, patch, and monitor DMZ hosts as strictly as the OT zone.
7. **Avoid dual-homed hosts bridging zones.** They create unmonitored paths.
8. **Separate identity and credentials.** Use a distinct OT identity system or tightly controlled trust, and avoid sharing privileged accounts across zones.
9. **Use encrypted and authenticated protocol options where devices support them**, such as OPC UA security and CIP Security, rather than relying on segmentation alone.
10. **Plan for failure.** Define bypass and recovery procedures, and test that the plant can run safely if the boundary fails.
11. **Control physical access.** Lock cabinets and disable unused switch ports, because an exposed port bypasses logical segmentation.
12. **Manage rule changes formally.** Document the business reason, owner, and expiry for each rule.
13. **Keep safety systems isolated and consult the vendor's architecture guidance.** Do not apply general IT segmentation changes to safety networks without safety validation.
14. **Re-assess after any change** to the process, vendors, or remote access paths.
15. **Test restore procedures.** Verify that configurations for boundary devices can be restored quickly.

### Common Mistakes

| Mistake | Consequence | Better practice |
| --- | --- | --- |
| Flat network with all PLCs and enterprise devices together | A single compromise reaches everything | Introduce zones and an IDMZ |
| DMZ that allows direct enterprise-to-OT sessions through it | The DMZ adds no real protection | Terminate and re-initiate every session |
| Allow-any rules added "temporarily" and never removed | Permanent holes | Time-bound rules with review dates |
| Routing multicast I/O through a firewall without testing | I/O connection faults or lost updates | Keep I/O in one Layer 2 domain, or design multicast routing deliberately |
| Using OPC Classic across a firewall | Dynamic ports force wide openings | Use OPC UA or a tunneling gateway |
| Shared vendor accounts and always-on VPN | No accountability and constant exposure | Individual accounts, MFA, time-limited access |
| No logging at the boundary | Intrusions and misconfigurations go unnoticed | Centralized logging and alerting |
| Firewall as a single point of failure with no plan | Plant downtime on device failure | Redundant pair and tested failover |
| Default native VLAN on trunks | VLAN-hopping exposure | Use an unused native VLAN and an explicit allow list |
| Ignoring removable media and laptops | Bypass of the network boundary | Media scanning station, controlled maintenance ports |

### Troubleshooting

| Symptom | Likely cause | Remedy |
| --- | --- | --- |
| PLC connection to a controller faults after a firewall change | Required port blocked, or session timeout too short for idle connections | Review denied logs, add the needed rule, and tune session timeouts for long-lived industrial connections |
| I/O connection to a remote adapter times out across zones | Multicast not forwarded, or multicast TTL of 1 | Keep the I/O in a single Layer 2 domain, or configure unicast or multicast routing deliberately |
| HMI shows stale data intermittently | Firewall resource exhaustion or asymmetric routing | Check CPU and session tables, and verify that both directions traverse the same device |
| Engineering software cannot go online with a PLC | Blocked CIP or vendor-specific ports | Confirm required ports in the vendor documentation, and allow only from the engineering workstation |
| Historian replication stops | Rule removed or certificate expired | Check logs and certificates, and verify the initiator direction |
| Devices lose communication after enabling port security | MAC limit exceeded due to a device swap or redundant adapter | Adjust the limit, or clear secure addresses after approved changes |
| Time-stamped logs do not align | No common time source | Provide a local NTP source and synchronize boundary devices |
| Remote vendor cannot connect | Jump host, MFA, or approval workflow misconfigured | Verify the access path step by step, and check expiry windows |
| Broadcast storm in one cell | Loop or faulty device | Use spanning tree or ring protection, storm control, and isolate by VLAN |
| Unexpected traffic from a vendor skid | Uncontrolled outbound connection or phone-home | Restrict outbound rules, and confirm intended services with the vendor |

### Commissioning and Review Checklist

1. Confirm that the zone and conduit diagram matches the installed network.
2. Verify that every firewall rule has an owner, a documented purpose, and a review date.
3. Test that denied flows are blocked and that required flows pass, including after a reboot of the boundary device.
4. Test failover of redundant firewalls and uplinks under realistic load.
5. Confirm that no direct IT-to-OT path exists, by testing from the enterprise side.
6. Validate that cyclic I/O, HMI refresh, and alarms behave correctly with the boundary in place, and measure added latency.
7. Check switch hardening: unused ports shut down, native VLAN secured, trunk allow lists, and BPDU guard on edge ports.
8. Verify remote access: MFA, session recording, access expiry, and logging.
9. Confirm that logs reach the central collector and that alerts trigger for denied critical flows.
10. Back up all boundary device configurations, and test a restore.
11. Document rollback steps and who can authorize an emergency rule change.
12. Schedule periodic reviews of rules, accounts, and the asset inventory.

### Practice Exercise

**Problem:** A water treatment facility has the following assets: an enterprise network with a reporting server, a SCADA server and historian, two pump-station PLC networks (Station A and Station B), a vendor-managed chemical dosing skid, and a need for a vendor to support the dosing skid remotely. Design a segmented architecture with an IDMZ.

**Solution outline:**

1. **Zones:** Enterprise (Z1), IDMZ (Z2), SCADA and historian (Z3), Station A control (Z4), Station B control (Z5), Dosing skid (Z6, quarantined).
2. **Conduits:**
   - Z3 historian to Z2 mirror (replication initiated from Z3).
   - Z1 reporting server to Z2 mirror (HTTPS, read-only).
   - Z3 SCADA server to Z4 and Z5 PLCs (the vendor protocol only, from the SCADA server addresses).
   - Z3 to Z6: a single OPC UA or vendor-specified connection to the skid PLC.
   - Remote vendor to Z2 jump host, then to a designated host in Z3 that can reach only the skid PLC.
3. **Deny rules:** Z4 to Z5, Z6 to Z4 and Z5, Z1 to Z3, Z1 to Z4, Z5, and Z6.
4. **Subnet sizing:** Station A has 28 devices and 25 percent growth, so $28 \times 1.25 = 35$ hosts, which needs a /26 (62 usable hosts).
5. **Availability:** If a single boundary firewall has $A = 0.995$, a redundant pair gives $A_{pair} = 1 - (0.005)^2 = 0.999975$ (before common-cause failures and failover time). Since the plant has to continue operating if the DMZ fails, SCADA to station communication should not depend on the enterprise-facing firewall.
6. **Monitoring:** Place a TAP or SPAN port at the Z3 boundary for an OT intrusion detection system, and send firewall logs to a collector in the IDMZ.
7. **Validate:** Test that the enterprise cannot reach SCADA or PLCs, that a vendor session is recorded and expires, and that a failed jump host leaves local control unaffected.

**Conclusion**

Network segmentation and DMZ design reduce the risk and the impact of cyber incidents and network faults in PLC-based control systems. A sound design groups assets into zones with similar security needs, limits communication to documented conduits, places an industrial DMZ between the enterprise and OT networks so that no session crosses directly, and enforces default-deny policies with narrow allow-lists. Success also depends on respecting real-time protocol behavior, keeping Layer 2 I/O inside cells, securing remote access with brokered and recorded sessions, designing for redundancy and failure, and monitoring and maintaining the rules over time. Because ports, protocol behavior, and product features vary by vendor and firmware, validate each design against the vendor documentation and test it before and after commissioning.

**Related Topics**

- Purdue model and IEC 62443 zones, conduits, and security levels
- Industrial firewalls and deep packet inspection for industrial protocols
- Secure remote access, jump hosts, and multi-factor authentication
- OPC UA security, certificates, and CIP Security
- Data diodes and unidirectional gateways
- Passive OT network monitoring and intrusion detection
- Asset inventory and vulnerability management in control systems
- Patch management and change management for PLC environments
- Layer 2 redundancy (RSTP, DLR, PRP, HSR) and multicast management
- Safety network isolation and safety-system security
- Secure PLC configuration: passwords, mode switches, and disabling unused services
- Incident response and recovery planning for industrial systems