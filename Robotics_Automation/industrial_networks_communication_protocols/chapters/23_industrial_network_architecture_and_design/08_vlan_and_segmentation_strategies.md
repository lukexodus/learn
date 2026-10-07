## VLAN and Segmentation Strategies


### Purpose and Scope

Network segmentation divides an industrial network into smaller, controlled parts so that traffic, faults, and attacks are contained within defined boundaries. A virtual LAN (VLAN, IEEE 802.1Q) is the primary Layer 2 mechanism for creating these parts on shared switching hardware. Segmentation in operational technology (OT) goes beyond VLANs and includes routing boundaries, firewalls, access control lists (ACLs), physical separation, data diodes, and microsegmentation.

Segmentation serves four goals in industrial environments:

- **Performance isolation:** limits broadcast and multicast scope so that flooding protocols and noisy devices do not degrade deterministic control traffic.
- **Fault containment:** limits the blast radius of loops, storms, misconfigured devices, and failing network interface cards.
- **Security containment:** limits lateral movement and enforces least-privilege communication between zones (IEC 62443 zones and conduits).
- **Operational clarity:** makes ownership, troubleshooting, and change control tractable by grouping devices by function and responsibility.

**Key Points**

- A VLAN is a broadcast domain, not a security boundary by itself. Security comes from the policy enforced where VLANs are routed or bridged.
- Map one VLAN to one IP subnet and one security zone wherever practical.
- Segment by function and criticality (Purdue level, process area, safety), not by physical location alone.
- Layer 2-only protocols (PROFINET RT, IEC 61850 GOOSE, native EtherCAT) force adjacency constraints that VLAN design must respect.
- Defense in depth combines VLANs, Layer 3 boundaries, firewalls, port security, and monitoring.
- Segmentation designs must be validated against protocol behavior (multicast, real-time requirements) before deployment.

---

### Segmentation Concepts and Terminology

| Term | Definition |
| --- | --- |
| Broadcast domain | The set of devices that receive each other's Layer 2 broadcasts. A VLAN defines one. |
| VLAN | A logical Layer 2 network identified by a 12-bit VLAN ID within an IEEE 802.1Q tag. |
| Access port | A switch port carrying untagged traffic for a single VLAN. |
| Trunk port | A switch port carrying tagged traffic for multiple VLANs between switches or to routers/firewalls. |
| Native VLAN | The VLAN whose traffic is sent untagged on a trunk (platform-specific term). |
| Zone (IEC 62443) | A grouping of assets sharing common security requirements. |
| Conduit (IEC 62443) | The communication path between zones, where security controls are applied. |
| Microsegmentation | Fine-grained policy enforced between individual devices or small groups, often within a single VLAN or subnet. |
| East-west traffic | Communication between devices inside the same zone or level. |
| North-south traffic | Communication crossing between zones or levels. |

---

### IEEE 802.1Q Fundamentals

An 802.1Q tag inserts 4 bytes into the Ethernet frame after the source MAC address:

| Field | Size | Purpose |
| --- | --- | --- |
| TPID (Tag Protocol Identifier) | 16 bits | `0x8100` for a standard customer VLAN tag |
| PCP (Priority Code Point) | 3 bits | IEEE 802.1p class of service, values 0 to 7 |
| DEI (Drop Eligible Indicator) | 1 bit | Marks frames eligible for discard under congestion |
| VID (VLAN Identifier) | 12 bits | VLAN ID |

The 12-bit VID provides $2^{12} = 4096$ values, of which 0 and 4095 are reserved, leaving 4094 usable VLANs (1 to 4094). Tagging increases the maximum frame size from 1518 to 1522 bytes, and switches in the path must support this.

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 860 230" width="860" height="230" role="img">
<title>(svg_diagram) IEEE 802.1Q Tagged Ethernet Frame</title>
<rect x="0" y="0" width="860" height="230" fill="#ffffff" />
<text x="430" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold">(svg_diagram) IEEE 802.1Q Tagged Ethernet Frame</text>
<rect x="20" y="50" width="110" height="60" fill="#d9d9d9" stroke="#333" />
<text x="75" y="85" text-anchor="middle" font-family="Arial, sans-serif" font-size="13">Dest MAC</text>
<rect x="130" y="50" width="110" height="60" fill="#d9d9d9" stroke="#333" />
<text x="185" y="85" text-anchor="middle" font-family="Arial, sans-serif" font-size="13">Src MAC</text>
<rect x="240" y="50" width="90" height="60" fill="#f4c27a" stroke="#333" />
<text x="285" y="78" text-anchor="middle" font-family="Arial, sans-serif" font-size="13">TPID</text>
<text x="285" y="96" text-anchor="middle" font-family="Arial, sans-serif" font-size="12">0x8100</text>
<rect x="330" y="50" width="60" height="60" fill="#f0e07a" stroke="#333" />
<text x="360" y="78" text-anchor="middle" font-family="Arial, sans-serif" font-size="13">PCP</text>
<text x="360" y="96" text-anchor="middle" font-family="Arial, sans-serif" font-size="12">3 bits</text>
<rect x="390" y="50" width="50" height="60" fill="#e8b0b0" stroke="#333" />
<text x="415" y="78" text-anchor="middle" font-family="Arial, sans-serif" font-size="13">DEI</text>
<text x="415" y="96" text-anchor="middle" font-family="Arial, sans-serif" font-size="12">1 bit</text>
<rect x="440" y="50" width="100" height="60" fill="#a8d0f0" stroke="#333" />
<text x="490" y="78" text-anchor="middle" font-family="Arial, sans-serif" font-size="13">VID</text>
<text x="490" y="96" text-anchor="middle" font-family="Arial, sans-serif" font-size="12">12 bits</text>
<rect x="540" y="50" width="90" height="60" fill="#d9d9d9" stroke="#333" />
<text x="585" y="85" text-anchor="middle" font-family="Arial, sans-serif" font-size="13">EtherType</text>
<rect x="630" y="50" width="130" height="60" fill="#b5e0b0" stroke="#333" />
<text x="695" y="85" text-anchor="middle" font-family="Arial, sans-serif" font-size="13">Payload</text>
<rect x="760" y="50" width="80" height="60" fill="#d9d9d9" stroke="#333" />
<text x="800" y="85" text-anchor="middle" font-family="Arial, sans-serif" font-size="13">FCS</text>
<line x1="240" y1="135" x2="540" y2="135" stroke="#333" />
<text x="390" y="155" text-anchor="middle" font-family="Arial, sans-serif" font-size="13">802.1Q tag (4 bytes: TPID 16 + PCP 3 + DEI 1 + VID 12 bits)</text>
</svg>

#### Access and Trunk Behavior

- **Access ports** strip or add the tag on behalf of end devices. Most PLCs, drives, and I/O modules are untagged devices and connect to access ports.
- **Trunk ports** carry multiple VLANs between switches and to Layer 3 gateways. Restrict the allowed VLAN list on every trunk to only the VLANs required.
- **Some devices tag their own frames** (for example PROFINET devices using prioritized RT traffic with a VLAN priority tag). Priority tagging uses VID 0 with a PCP value; confirm that access ports accept priority-tagged frames [behavior varies by switch vendor and model].

---

### Segmentation Models for Industrial Networks

#### Purdue-Based Segmentation

The Purdue Enterprise Reference Architecture (PERA) and ISA-95 organize functions into levels. A common segmentation maps each level (or group of levels) to its own VLAN set with a firewall at the boundaries.

| Level | Function | Typical segmentation |
| --- | --- | --- |
| 0 | Sensors, actuators, process I/O | Within cell VLANs or fieldbus networks |
| 1 | Basic control (PLCs, DCS controllers, RTUs) | Cell/area VLANs |
| 2 | Supervisory control (HMIs, SCADA, engineering workstations) | Supervisory VLANs, firewall-bounded |
| 3 | Site operations (historians, MES, domain services) | Site operations VLANs |
| 3.5 | Industrial demilitarized zone (IDMZ) | Dedicated DMZ segment between OT and IT, with brokered services |
| 4 / 5 | Enterprise and cloud | Corporate IT networks |

The Level 3.5 IDMZ is the principal IT/OT boundary. Direct connections between enterprise systems and Level 0 to 2 assets are avoided. Data is exchanged through brokered services in the DMZ (replication servers, reverse proxies, jump hosts).

```mermaid
flowchart TD
    subgraph ENT[Level 4/5 Enterprise]
        ERP[ERP and Business Systems]
    end
    FW1{{IT/OT Firewall}}
    subgraph IDMZ[Level 3.5 Industrial DMZ]
        JUMP[Jump Host]
        REPL[Historian Replica]
        PATCH[Patch and AV Server]
    end
    FW2{{OT Firewall}}
    subgraph L3[Level 3 Site Operations]
        HIST[Historian]
        MES[MES Connector]
        DC[Domain Controller]
    end
    subgraph L2[Level 2 Supervisory VLANs]
        SCADA[SCADA Server]
        HMI[HMI Stations]
        EWS[Engineering Workstation]
    end
    FW3{{Cell Firewall or L3 Switch ACL}}
    subgraph L1[Level 0-1 Cell VLANs]
        CELL1[Cell 1 PLC and I/O VLAN]
        CELL2[Cell 2 PLC and I/O VLAN]
        SIS[Safety VLAN]
    end
    ERP --> FW1 --> IDMZ
    IDMZ --> FW2 --> L3
    L3 --> L2
    L2 --> FW3 --> L1
```

#### Functional Segmentation (Zone and Conduit Model)

IEC 62443-3-2 guides the partitioning of a system under control (SUC) into zones based on risk assessment. Assets that share security requirements, criticality, and trust level are grouped into a zone. Conduits between zones carry only the communications that are explicitly required.

Typical zone categories:

- Basic process control zone (PLCs and DCS controllers).
- Safety instrumented system (SIS) zone, kept separate from the basic process control system (BPCS) because of different integrity requirements (IEC 61511 and IEC 61508).
- Supervisory zone (HMI and SCADA).
- Engineering and maintenance zone (engineering workstations, programming tools).
- Utilities and building systems zone (HVAC, power monitoring, CCTV, access control).
- Wireless and mobile zone (access points, tablets, AGVs).
- Third-party and remote access zone (vendors, contractors).
- Test, lab, and commissioning zone.

#### Cell/Area Zone Segmentation

The Cell/Area Zone concept (popularized in Cisco and Rockwell Automation validated design guidance for industrial automation) groups all devices that must communicate in real time into a single Layer 2 domain, typically one VLAN per cell or line. Traffic leaving the cell is routed through a Layer 3 gateway where policy applies.

Benefits:

- Real-time implicit I/O traffic remains within a Layer 2 domain with predictable latency.
- A fault inside one cell does not propagate to other cells.
- Machines can be replicated with identical internal designs.

#### Physical Segmentation

When logical separation is not sufficient, physical separation is used:

- Dedicated switches and cabling for safety or critical process networks.
- Air-gapped networks for the highest-consequence systems.
- Unidirectional gateways (data diodes) that physically enforce one-way data flow, commonly used between OT and IT for historian replication.

#### Microsegmentation

Microsegmentation applies policy at a granularity finer than a VLAN. Methods include:

- **Private VLANs (PVLANs):** isolated ports can communicate only with a promiscuous port (such as the gateway), blocking east-west traffic between peers in the same subnet.
- **Port-based ACLs and VLAN ACLs (VACLs):** filter traffic within a VLAN on Layer 2 switches that support them.
- **Identity or tag-based policy:** for example, Cisco TrustSec-style security group tags and similar vendor mechanisms. Availability varies by vendor and platform.
- **Host or inline OT firewalls** placed in front of a critical controller or a small machine group.

Microsegmentation increases the operational burden. Apply it first to high-value assets, for instance engineering workstations and safety controllers.

---

### VLAN Design Principles

#### One VLAN, One Subnet, One Zone

Keeping a strict one-to-one mapping simplifies firewall rules and diagnostics. Avoid:

- Multiple IP subnets on one VLAN (multinetting), except as a temporary migration measure.
- One subnet spanning multiple VLANs through bridging tricks.
- Stretching one VLAN across many switches and sites without need.

#### VLAN Scope

Limit how far a VLAN extends:

| Scope | Guidance |
| --- | --- |
| Per-cell VLAN | Confined to the access switches in one cell or line. Preferred for control traffic. |
| Per-area VLAN | Spans a process area when devices genuinely need adjacency. |
| Site-wide VLAN | Reserve for services such as management or wireless and keep as few as possible. |
| Multi-site VLAN | Avoid. Stretching Layer 2 across WAN links expands failure domains. |

Smaller VLAN scope reduces spanning-tree diameter, convergence time, and the reach of broadcast storms.

#### VLAN Numbering Scheme

A deterministic scheme makes VLAN IDs self-describing. One example (a recommended practice, adaptable per site):

| VLAN range | Purpose |
| --- | --- |
| 2 to 9 | Network management and infrastructure |
| 10 to 19 | Level 3 site operations servers |
| 20 to 39 | Level 2 supervisory (HMI, SCADA, engineering) |
| 40 to 49 | Level 3.5 IDMZ |
| 100 to 399 | Cell/area control VLANs (Level 0/1), one per cell |
| 400 to 449 | Safety networks |
| 500 to 549 | Physical security and building systems |
| 600 to 649 | Wireless, mobile, and AGV |
| 700 to 749 | Vendor and remote access |
| 900 to 949 | Quarantine, parking, and unused-port VLANs |
| 999 | Blackhole VLAN for unused ports |

Align VLAN IDs with the IP addressing plan (for example VLAN 67 mapping to the subnet whose third octet is 67) where feasible, so that operators can convert between the two.

#### VLANs to Avoid or Treat Specially

- **VLAN 1:** the default VLAN on most switches. Do not carry production traffic on it, and move management off it.
- **Native VLAN:** set the trunk native VLAN to an unused dedicated VLAN (or enable tagging of native VLAN traffic where supported) to reduce VLAN-hopping exposure.
- **Reserved IDs:** 0 and 4095 are reserved. Some platforms reserve additional ranges (for example 1002 to 1005 on some legacy platforms, and internal VLANs used for routed ports). Verify per platform.

---

### Layer 2 Protocol Considerations

Protocols dictate how VLANs must be drawn. Verify each protocol's requirements before locking in a segmentation design.

| Protocol | Layer 2/3 behavior | Segmentation implication |
| --- | --- | --- |
| EtherNet/IP explicit messaging | TCP, routable | May cross VLANs through a Layer 3 gateway. |
| EtherNet/IP implicit I/O | UDP unicast or multicast | Multicast requires IGMP snooping and a querier per VLAN, and multicast routing plus adequate TTL if crossing VLANs. |
| PROFINET RT / IRT | Layer 2, EtherType `0x8892` | Controller and IO devices share one VLAN. Not routable. |
| PROFINET DCP | Layer 2 multicast discovery | Confined to the VLAN. |
| IEC 61850 GOOSE and Sampled Values | Layer 2 multicast, EtherType `0x88B8` (GOOSE) and `0x88BA` (SV) | Same VLAN for publisher and subscribers; commonly carried on dedicated, priority-tagged VLANs. |
| EtherCAT | Layer 2 (EtherType `0x88A4`) | Confined to the machine segment, with the master and slaves directly connected. |
| Modbus TCP, OPC UA, MMS | TCP, routable | Can cross VLANs through firewall conduits. |
| PTP (IEEE 1588) | Layer 2 or UDP multicast | Needs consistent treatment (transparent or boundary clocks) across the time-synchronization domain. |
| LLDP, CDP, STP BPDUs | Layer 2 link-local | Generated per link. STP behavior depends on VLAN and instance design. |

**Practical consequences**

- Put every device that exchanges Layer 2 protocol traffic in the same VLAN and ensure all intermediate switches carry that VLAN.
- Control multicast scope by VLAN boundaries. Without IGMP snooping, multicast frames flood the entire VLAN.
- For multicast routed between VLANs, verify device multicast TTL defaults, because some devices send multicast with TTL 1, which routers will not forward [behavior varies by vendor and firmware].

---

### Inter-VLAN Routing and Policy Enforcement

#### Where Routing Happens

| Method | Description | Typical use |
| --- | --- | --- |
| Layer 3 switch (SVI) | Switch virtual interfaces route between VLANs at line rate. | Distribution and cell gateways. |
| Router-on-a-stick | Router subinterfaces on a trunk. | Small sites, legacy designs. |
| Firewall as gateway | The firewall holds the VLAN gateway interfaces. All inter-VLAN traffic is inspected. | High-security zones and IDMZ boundaries. |
| Hybrid | Layer 3 switch routes low-risk traffic with ACLs; firewall handles sensitive boundaries. | Common compromise between performance and inspection. |

#### Policy Design Rules

1. **Default deny** between zones, with explicit allow rules for documented conduits.
2. **Allow by protocol and port** between named hosts or small groups, not by whole subnet pairs.
3. **Prefer unidirectional initiation.** Higher levels initiate connections to lower levels where possible, and lower levels do not initiate connections upward. In the IDMZ, neither side connects directly to the other; both connect to a broker.
4. **Log denies** at zone boundaries and forward logs to a monitoring system.
5. **Control change.** Every rule maps to a documented conduit and a business owner.

**Example**

An ACL on a Layer 3 switch permitting a SCADA server to poll PLCs in Cell 3 using EtherNet/IP explicit messaging and Modbus TCP, with all other traffic denied and logged (Cisco IOS-style syntax, which varies by platform and software version):



```
ip access-list extended CELL03-IN
 remark Allow SCADA to PLC explicit messaging and Modbus TCP
 permit tcp host 10.12.32.10 10.12.67.0 0.0.0.255 eq 44818
 permit tcp host 10.12.32.10 10.12.67.0 0.0.0.255 eq 502
 remark Allow established return traffic
 permit tcp 10.12.67.0 0.0.0.255 host 10.12.32.10 established
 remark Allow ICMP echo from monitoring
 permit icmp host 10.12.16.50 10.12.67.0 0.0.0.255 echo
 deny ip any any log
!
interface Vlan67
 ip access-group CELL03-IN out
```

The ACL is applied outbound on the cell SVI so that it filters traffic entering the cell. In practice, stateless ACLs do not track return traffic fully; the `established` keyword matches TCP segments with ACK or RST set and is a simplification. A stateful firewall provides stronger enforcement.

---

### Switch Port Security and Layer 2 Hardening

VLANs are only as strong as the switch configuration that implements them.

| Control | Purpose |
| --- | --- |
| Disable unused ports and assign them to a blackhole VLAN | Prevents unauthorized connection. |
| Disable dynamic trunk negotiation (DTP and equivalents) | Prevents VLAN-hopping through negotiated trunks. |
| Set native VLAN to an unused VLAN, or tag it | Mitigates double-tagging attacks. |
| Prune allowed VLANs on trunks | Limits exposure and flooding. |
| Port security or MAC limiting | Restricts which and how many MAC addresses a port accepts. Use sticky or static entries with care in plants where devices are replaced. |
| 802.1X or MAB (MAC Authentication Bypass) | Port-based authentication. Many legacy field devices lack 802.1X support, so MAB or static assignments are common fallbacks. |
| DHCP snooping and dynamic ARP inspection | Blocks rogue DHCP servers and ARP spoofing. Validate against devices with static IPs. |
| BPDU guard, root guard, loop guard | Protects spanning-tree topology from unauthorized or misbehaving switches. |
| Storm control | Rate-limits broadcast, multicast, and unknown-unicast flooding. Thresholds must not clip legitimate multicast I/O. |
| Management plane separation | Management VLAN reachable only from a hardened jump host. |
| Disable CDP, LLDP, and similar protocols on edge ports where not required | Reduces information leakage. |

**Example**

A hardened access port for a PLC in Cell 3 (Cisco IOS-style syntax, platform-dependent):



```
interface GigabitEthernet1/0/12
 description CELL03 PLC01
 switchport mode access
 switchport access vlan 67
 switchport nonegotiate
 switchport port-security
 switchport port-security maximum 1
 switchport port-security violation restrict
 spanning-tree portfast
 spanning-tree bpduguard enable
 storm-control broadcast level 1.00
 ip dhcp snooping limit rate 15
 no cdp enable
```

**VLAN-hopping threats (summary)**

- **Switch spoofing:** an attacker negotiates a trunk. Mitigated by static port modes and disabled negotiation.
- **Double tagging:** an attacker sends frames with two 802.1Q tags, exploiting native VLAN handling. Mitigated by using an unused native VLAN and keeping access ports out of it.

---

### Redundancy and Resiliency in Segmented Designs

Segmentation interacts with redundancy protocols. The design must preserve both isolation and fast recovery.

| Mechanism | Notes for VLAN design |
| --- | --- |
| Rapid Spanning Tree (RSTP, IEEE 802.1w) | Common in plants. Convergence is typically in the sub-second to seconds range, depending on topology [varies by implementation]. |
| Multiple Spanning Tree (MSTP, IEEE 802.1s) | Maps groups of VLANs to a smaller number of spanning-tree instances, balancing load across redundant links. |
| Media Redundancy Protocol (MRP, IEC 62439-2) | Ring redundancy in PROFINET networks, with fast recovery. Ring members must carry the same VLANs. |
| Device Level Ring (DLR) | EtherNet/IP ring redundancy at device level. |
| High-availability Seamless Redundancy (HSR) and Parallel Redundancy Protocol (PRP), IEC 62439-3 | Zero-recovery-time redundancy. PRP uses two independent LANs, each with its own VLAN set. |
| First-hop redundancy (HSRP, VRRP) | Redundant default gateways for each VLAN, giving continuous inter-VLAN routing. |
| Link aggregation (LACP, IEEE 802.1AX) | Bundles uplinks. VLAN trunks run over the bundle. |
| Routed access (Layer 3 to the access layer) | Pushes routing to the edge, shrinking VLAN scope and removing spanning tree from uplinks. |

Design guidance:

- Keep each spanning-tree domain small. Large flat spanning-tree domains converge slowly and fail broadly.
- Make sure every VLAN needed by a ring or redundant path is carried on all links that may become active.
- Test failover with real traffic, since protocol timers interact with controller connection timeouts (for example, controller watchdog and requested packet interval settings).

---

### Quality of Service and VLAN Priority

IEEE 802.1p PCP values and IP-layer DSCP values classify traffic so that time-critical control frames are favored under congestion.

| Traffic class | Typical PCP | Typical DSCP | Notes |
| --- | --- | --- | --- |
| Network control (STP, routing protocols) | 7 | CS6/CS7 | Highest priority. |
| Time synchronization (PTP event messages) | 7 or 6 | EF/CS7 variants | Depends on the profile in use. |
| Real-time I/O (PROFINET RT, EtherNet/IP implicit) | 6 | CS6 or per vendor guidance | Often set by the device itself. |
| Safety traffic (CIP Safety) | Per vendor guidance | Per vendor guidance | Do not remark without vendor confirmation. |
| Explicit messaging, SCADA polling | 3 to 4 | AF31/AF21 range | Per site policy. |
| Best-effort and file transfers | 0 | DSCP 0 | Default. |
| Bulk or background | 1 | CS1 | Backups, patches. |

The values above are illustrative mappings. ODVA and PROFINET International publish vendor-specific recommendations, and the specifics depend on the controller, switch, and software version. Establish a trust boundary: trust markings from known controllers and re-mark or reset markings from untrusted edge ports.

---

### Segmentation of Specific Network Types

#### Safety Networks

- Place safety controllers and I/O in dedicated VLANs or on physically separate networks.
- Safety protocols such as CIP Safety and PROFIsafe use a black-channel principle, in which safety integrity does not rely on the underlying network. This does not remove the need to segment for availability and security.
- Restrict engineering access to safety controllers to authorized workstations only.

#### Wireless and Mobile

- Use separate SSIDs mapped to separate VLANs for control-critical wireless, handhelds, guest/contractor access, and AGVs.
- Apply WPA2/WPA3-Enterprise with 802.1X where devices support it.
- Do not bridge control-critical wireless directly into Level 1 cell VLANs without a firewall or policy point.

#### Remote Access and Third Parties

- Terminate vendor VPN or remote-access sessions in the IDMZ, never directly in a control VLAN.
- Use a jump host or privileged access management (PAM) system with session recording, multi-factor authentication, and time-limited access.
- Place vendor equipment in dedicated VLANs with narrowly scoped rules.

#### Physical Security and Building Systems

- CCTV, badge systems, HVAC, and power monitoring commonly have different vendors and patch cycles. Isolate them from process control, and bridge to OT only through firewalled conduits where integration is required.

#### Engineering and Maintenance Access

- Place engineering workstations in a dedicated, tightly controlled zone.
- Use dedicated, labeled maintenance ports in cabinets, mapped to a quarantine or maintenance VLAN with limited access, instead of letting laptops plug into production cell VLANs.

---

### Segmentation Design Methodology

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 860 200" width="860" height="200" role="img">
<title>(svg_diagram) Segmentation Design Workflow</title>
<rect x="0" y="0" width="860" height="200" fill="#ffffff" />
<text x="430" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold">(svg_diagram) Segmentation Design Workflow</text>
<rect x="15" y="60" width="130" height="70" fill="#a8d0f0" stroke="#333" />
<text x="80" y="88" text-anchor="middle" font-family="Arial, sans-serif" font-size="13">1. Inventory</text>
<text x="80" y="108" text-anchor="middle" font-family="Arial, sans-serif" font-size="12">assets and flows</text>
<rect x="165" y="60" width="130" height="70" fill="#b5e0b0" stroke="#333" />
<text x="230" y="88" text-anchor="middle" font-family="Arial, sans-serif" font-size="13">2. Risk assess</text>
<text x="230" y="108" text-anchor="middle" font-family="Arial, sans-serif" font-size="12">zones and SLs</text>
<rect x="315" y="60" width="130" height="70" fill="#f4c27a" stroke="#333" />
<text x="380" y="88" text-anchor="middle" font-family="Arial, sans-serif" font-size="13">3. Define zones</text>
<text x="380" y="108" text-anchor="middle" font-family="Arial, sans-serif" font-size="12">and conduits</text>
<rect x="465" y="60" width="130" height="70" fill="#f0e07a" stroke="#333" />
<text x="530" y="88" text-anchor="middle" font-family="Arial, sans-serif" font-size="13">4. Map to VLANs</text>
<text x="530" y="108" text-anchor="middle" font-family="Arial, sans-serif" font-size="12">and subnets</text>
<rect x="615" y="60" width="110" height="70" fill="#e8b0b0" stroke="#333" />
<text x="670" y="88" text-anchor="middle" font-family="Arial, sans-serif" font-size="13">5. Enforce</text>
<text x="670" y="108" text-anchor="middle" font-family="Arial, sans-serif" font-size="12">policy</text>
<rect x="745" y="60" width="100" height="70" fill="#d9d9d9" stroke="#333" />
<text x="795" y="88" text-anchor="middle" font-family="Arial, sans-serif" font-size="13">6. Validate</text>
<text x="795" y="108" text-anchor="middle" font-family="Arial, sans-serif" font-size="12">and monitor</text>
<line x1="145" y1="95" x2="165" y2="95" stroke="#333" />
<line x1="295" y1="95" x2="315" y2="95" stroke="#333" />
<line x1="445" y1="95" x2="465" y2="95" stroke="#333" />
<line x1="595" y1="95" x2="615" y2="95" stroke="#333" />
<line x1="725" y1="95" x2="745" y2="95" stroke="#333" />
<text x="430" y="175" text-anchor="middle" font-family="Arial, sans-serif" font-size="13">Iterate as the plant, threats, and communication flows change</text>
</svg>

1. **Inventory assets and communication flows.** Use passive network monitoring, switch tables, controller project files, and interviews to build an accurate map of who talks to whom, on which protocols and ports. Avoid active scanning on fragile devices.
2. **Assess risk.** Identify consequences of compromise or failure, then assign target security levels (SL-T) per zone following IEC 62443-3-2.
3. **Define zones and conduits.** Group assets by function, criticality, and trust. Document each conduit's allowed protocols, direction, and justification.
4. **Map to VLANs and subnets.** Assign one VLAN and one subnet to each zone (or subzone) and apply the numbering and addressing conventions.
5. **Enforce policy.** Implement ACLs, firewall rules, port security, and microsegmentation. Start in monitoring or permissive-with-logging mode in brownfield plants, then tighten.
6. **Validate and monitor.** Test failover, multicast behavior, and rule coverage. Monitor denied traffic and new-device appearances continuously.

**Sizing the Broadcast Domain**

Estimate whether a candidate VLAN is too large by considering device count and background traffic. If a VLAN has $N$ devices and each generates $b$ broadcast or flooded frames per second of average size $s$ bytes, then the baseline broadcast load seen by every device is:

$$B = N \cdot b \cdot s \cdot 8 \;\text{bits per second}$$

**Example**

A VLAN with $N = 200$ devices, each producing $b = 2$ frames per second of $s = 100$ bytes:

$$B = 200 \cdot 2 \cdot 100 \cdot 8 = 320{,}000 \;\text{bit/s} = 0.32 \;\text{Mbit/s}$$

This is about 0.32 percent of a 100 Mbit/s access link, which is acceptable on its own. The figure rises sharply during faults such as loops or storms, and low-end devices may be more sensitive to broadcast processing than the raw bandwidth suggests, so use it as a rough planning heuristic and not a guarantee.

---

### Brownfield Segmentation Strategies

Many plants run flat or loosely segmented networks. Retrofitting segmentation requires care.

1. **Baseline and observe.** Deploy passive monitoring (SPAN or TAP-fed) to learn real communication patterns before changing anything.
2. **Start at the top.** Establish the IDMZ and an IT/OT boundary first, since this reduces exposure with relatively little impact on the plant floor.
3. **Introduce Layer 3 boundaries around groups of devices** that communicate mostly among themselves (cells, lines, utilities).
4. **Insert inline firewalls in transparent (bridge) mode** where renumbering is impractical, so policy can be enforced without changing IP addresses.
5. **Use NAT at machine boundaries** for OEM equipment with fixed internal addressing.
6. **Run rules in log-only mode** to confirm that no legitimate flow is blocked, then enforce.
7. **Schedule changes in planned outages,** with tested rollback.
8. **Update documentation and IPAM** after each stage.

Hazards in brownfield work include undocumented flows (for example, a legacy historian polling a remote PLC), hard-coded addresses, serial-to-Ethernet converters, and vendor support tools that assume a flat network.

---

### Verification and Monitoring

| Activity | Method |
| --- | --- |
| Confirm VLAN membership | Review switch port and VLAN tables, compare against the documented design. |
| Test isolation | Attempt traffic between zones that should be denied, from a controlled test device, during a maintenance window. |
| Validate conduits | Confirm that only documented ports and directions pass. |
| Check trunk hygiene | Verify allowed VLAN lists, native VLAN, and disabled negotiation. |
| Verify multicast | Confirm IGMP snooping tables, querier presence, and subscriber membership. |
| Test redundancy | Pull links and observe recovery against controller timeouts. |
| Detect drift | Compare running configuration to a version-controlled baseline. |
| Monitor continuously | Use passive OT network monitoring, firewall logs, NetFlow/IPFIX or similar flow telemetry, and SIEM correlation. |

---

### Common Pitfalls

- Treating a VLAN as a security boundary without enforcing policy at the routing point.
- Leaving all VLANs allowed on trunks, which exposes every VLAN everywhere.
- Using VLAN 1 for production or management traffic.
- Stretching VLANs across the entire plant or between sites for convenience.
- Splitting PROFINET or GOOSE participants across routed boundaries.
- Omitting an IGMP querier, which causes multicast flooding or broken subscriptions.
- Applying storm control thresholds that drop legitimate multicast I/O.
- Applying port security to ports where devices are routinely swapped, causing outages after hardware replacement.
- Placing safety and basic control on one shared VLAN with no additional protection.
- Allowing vendor laptops onto production VLANs.
- Writing firewall rules by whole-subnet pairs instead of specific hosts and protocols.
- Failing to document conduits, so rules accumulate with no owner or justification.
- Over-segmenting so heavily that operations cannot troubleshoot or maintain the network.

---

### Design Checklist

1. Inventory devices, protocols, and communication flows passively.
2. Assign zones and conduits using risk assessment results.
3. Map each zone to one VLAN and one subnet, using a documented numbering scheme.
4. Keep Layer 2 protocol participants in a single VLAN, and limit VLAN scope.
5. Place routing and policy enforcement at defined boundaries, with default deny.
6. Build the IDMZ for all IT/OT and remote-access flows.
7. Isolate safety, wireless, building systems, and vendor access.
8. Harden every switch: disable unused ports, prune trunks, set native VLAN, disable negotiation, enable guards.
9. Configure IGMP snooping and queriers, QoS trust boundaries, and storm control with tested thresholds.
10. Design redundancy to preserve isolation, and test failover.
11. Validate with controlled tests and passive monitoring before enforcing rules.
12. Keep configuration, IPAM, and policy documentation under change control.

---

**Conclusion**

Effective industrial segmentation combines VLANs for broadcast and fault isolation with Layer 3 boundaries, firewalls, and hardened switch configuration for actual security enforcement. Aligning VLANs with zones, subnets, and Purdue levels, respecting Layer 2 protocol constraints, and validating designs against real traffic produces networks that are more resilient, easier to operate, and easier to defend. Segmentation is an iterative program that continues to evolve as the plant, its devices, and its threat environment change.

**Related Topics**

- Purdue Model and ISA-95 Reference Architecture
- IEC 62443 Zones, Conduits, and Security Levels
- Industrial DMZ Design
- Cell/Area Zone Architecture
- IP Addressing Plans for Industrial Sites
- Private VLANs and Microsegmentation
- Industrial Firewalls and Deep Packet Inspection
- IGMP Snooping and Multicast Management for EtherNet/IP
- PROFINET Network Design and Device Naming
- IEC 61850 Substation Network Design
- Spanning Tree, MRP, DLR, PRP, and HSR Redundancy
- Network Access Control and 802.1X in OT
- Secure Remote Access for Industrial Systems
- Passive OT Network Monitoring and Anomaly Detection
- Quality of Service for Industrial Ethernet
- Time-Sensitive Networking (TSN)