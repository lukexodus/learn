## IT versus OT Networking Differences and Convergence


### Overview

**Information Technology (IT)** networking connects business systems such as office computers, servers, email, enterprise applications, and cloud services. **Operational Technology (OT)** networking connects the hardware and software that monitor and control physical processes: PLCs, DCS controllers, drives, sensors, SCADA systems, and safety systems.

The two domains evolved separately, with different owners, priorities, protocols, lifecycles, and risk models. Industry 4.0, the Industrial Internet of Things (IIoT), remote operations, and data-driven optimization now require them to exchange data continuously. This process is called **IT/OT convergence**. Convergence is less about merging two networks into one than about **connecting two disciplines with different assumptions** through controlled interfaces, shared standards, and shared governance.

**Key Points**

- IT optimizes for **confidentiality, integrity, availability (CIA)** in that priority order; OT typically inverts this to **availability, integrity, confidentiality (AIC)**, with **safety** as an overriding constraint.
- OT failures can cause physical consequences: equipment damage, environmental release, injury, or loss of life. IT failures usually cause data loss or business interruption.
- Convergence is unavoidable, but *unmanaged* convergence expands the attack surface. Effective convergence relies on segmentation, common standards, and joint ownership.
- Many practical disagreements between IT and OT teams come from unstated differences in assumptions, not from disagreement over goals.

### Historical Background

```mermaid
timeline
    title Divergence and Convergence of IT and OT
    1960s-1970s : Relay logic and early PLCs
                : Mainframe business computing
    1980s : Proprietary fieldbuses and serial links in OT
          : Ethernet and TCP/IP spread across offices in IT
    1990s : Windows-based HMIs and SCADA
          : OPC (OLE for Process Control) links OT to PC software
    2000s : Ethernet reaches the plant floor
          : Industrial Ethernet protocols emerge
          : Early IT-connected historians and MES
    2010 : Stuxnet exposes OT cyber risk
    2010s : Industry 4.0 and IIoT initiatives
          : ISA/IEC 62443 matures, IDMZ becomes standard practice
    2020s : Cloud analytics, remote access, edge computing
          : TSN, OPC UA Pub/Sub, Ethernet-APL, Zero Trust in OT
```

[Inference: the dates reflect commonly cited milestones and are approximate.]

### Core Differences Between IT and OT Networks

#### Priorities and Objectives

| Aspect | IT Networking | OT Networking |
| --- | --- | --- |
| Primary goal | Protect and move information | Keep a physical process running safely and predictably |
| Security priority | Confidentiality first | Availability and safety first |
| Failure impact | Data loss, downtime, financial or reputational harm | Physical damage, safety incidents, environmental harm, production loss |
| Change philosophy | Frequent change, rapid patching | Change avoided or tightly controlled; scheduled outages only |
| Typical owner | CIO / IT department | Plant manager / engineering / operations |
| Success metric | Throughput, user experience, cost per user | Uptime, cycle time, product quality, safety record |

#### Technical Characteristics

| Aspect | IT Networking | OT Networking |
| --- | --- | --- |
| Traffic profile | Bursty, best-effort, user-driven, large frames | Periodic, cyclic, small frames, machine-driven |
| Latency tolerance | Tens to hundreds of milliseconds acceptable | Microseconds to milliseconds for control; bounded and predictable |
| Jitter tolerance | Generally high | Low for motion and synchronized control |
| Determinism | Not required | Required for many control functions |
| Protocols | TCP/IP, HTTP(S), SMTP, DNS, DHCP, SSH, SMB, SQL | Modbus, PROFINET, EtherNet/IP (CIP), EtherCAT, PROFIBUS, DNP3, IEC 61850, OPC UA |
| Addressing | Dynamic (DHCP), DNS-based | Frequently static IPs, fixed address plans, device names |
| Topology | Star, hierarchical, redundant with STP variants | Line, ring, star; ring redundancy protocols (MRP, DLR, PRP, HSR) |
| Reliability approach | Redundancy with acceptable reconvergence time | Bumpless or near-zero recovery for critical paths |
| Bandwidth | Gigabit to multi-gigabit, growing | Often 100 Mbit/s at the device level; 1 Gbit/s backbones common |
| Endpoints | Laptops, servers, phones, virtual machines | PLCs, drives, sensors, HMIs, robots, embedded devices |
| Physical environment | Climate-controlled offices and data centers | Heat, dust, vibration, moisture, EMI, chemicals |
| Cabling and connectors | RJ45, structured cabling, fiber | M12, IP67-rated connectors, industrial-grade shielded cable, DIN-rail hardware |
| Equipment lifecycle | About 3 to 5 years | About 15 to 30 years [Inference: varies by industry] |
| Vendor ecosystem | Commodity, multi-vendor, fast turnover | Specialized, vendor-certified, long support commitments |

#### Operational Practices

| Practice | IT Networking | OT Networking |
| --- | --- | --- |
| Patching | Regular, automated, often monthly | Infrequent, tested offline, applied during planned shutdowns; some devices are unpatchable |
| Antivirus / endpoint protection | Standard on all endpoints | Often unsupported on controllers; allow-listing and network controls preferred |
| Active scanning | Routine vulnerability scans | Can disrupt fragile devices; passive monitoring often preferred |
| Availability windows | Maintenance windows at night or weekends | Continuous processes may allow outages only once or twice per year |
| Change management | ITIL-style change control | Management of Change (MoC), tied to process safety and validation |
| Authentication | Directory-based (Active Directory, SSO, MFA) | Often shared accounts, local accounts, or none on legacy devices |
| Support model | Help desk, remote administration | On-site engineering, vendor specialists, 24/7 operations staff |
| Documentation | Configuration management databases | P&IDs, wiring diagrams, cause-and-effect matrices, device-specific manuals |
| Testing | Test/staging environments common | Factory Acceptance Testing (FAT), Site Acceptance Testing (SAT), limited ability to test in production |

### Security Model Differences

#### The CIA Versus AIC Inversion

The classic security triad orders objectives differently in each domain.

```mermaid
flowchart LR
    subgraph IT["IT Priority Order"]
        I1["1. Confidentiality"] --> I2["2. Integrity"] --> I3["3. Availability"]
    end
    subgraph OT["OT Priority Order"]
        O0["0. Safety"] --> O1["1. Availability"] --> O2["2. Integrity"] --> O3["3. Confidentiality"]
    end
```

Consequences of the inversion:

- A firewall rule that blocks suspicious traffic is normal in IT. In OT, a false positive that interrupts a control conversation may trip a process, so blocking rules require careful validation.
- An automatic reboot after patching is acceptable on a laptop but potentially unacceptable on a controller running a chemical reactor.
- Account lockout after failed logins can create a safety hazard if an operator is locked out of an HMI during an abnormal situation.

#### Threat and Risk Considerations

| Consideration | IT | OT |
| --- | --- | --- |
| Typical attacker goals | Data theft, ransomware, fraud | Disruption, sabotage, ransomware affecting production, safety system tampering |
| Vulnerability lifetime | Patched relatively quickly | May persist for years on installed equipment |
| Protocol security | TLS, encryption widely deployed | Many legacy protocols lack authentication or encryption (for example classic Modbus and DNP3 without Secure Authentication) |
| Detection approach | Endpoint agents, SIEM, EDR | Network-based passive monitoring, protocol-aware anomaly detection |
| Risk quantification | Financial and data-based | Includes safety, environmental, and regulatory dimensions |

#### Safety and Security Interplay

Functional safety (IEC 61508, IEC 61511) and cybersecurity (ISA/IEC 62443) must be considered together. A safety instrumented system (SIS) that can be compromised through the network no longer provides its designed risk reduction. Best practice separates SIS networks from basic process control and applies strict access control, sometimes with unidirectional connections.

### Protocol and Traffic Differences in Detail

#### Cyclic Versus Event-Driven Traffic

OT traffic is dominated by **cyclic** exchanges: a controller reads inputs and writes outputs at fixed intervals, producing highly predictable traffic. IT traffic is dominated by **event-driven, user-initiated** exchanges.

For a cyclic exchange with cycle time $T_c$ and $N$ devices each exchanging a frame of size $S$ bytes, the offered load on a link is approximately:

$$B = \frac{8 \cdot N \cdot S}{T_c}$$

**Example**

A controller exchanges 50 devices × 64 bytes each cycle every 2 ms:

$$B = \frac{8 \times 50 \times 64}{0.002} = 12{,}800{,}000\ \text{bit/s} \approx 12.8\ \text{Mbit/s}$$

This is a small share of a 100 Mbit/s link but is *continuous and periodic*, so an IT-style burst (for example a large file transfer) sharing the same link can delay control frames unless traffic is prioritized or segmented.

#### Multicast and Broadcast Behavior

Many OT protocols use multicast or Layer 2 broadcast for discovery and cyclic data (for example EtherNet/IP implicit I/O uses UDP multicast, and PROFINET uses Layer 2 frames for discovery). Unmanaged multicast can flood a network. Mitigations include:

- **IGMP snooping** and an **IGMP querier** so switches forward multicast only to interested ports.
- **VLAN segmentation** to bound broadcast domains.
- **Storm control** to limit broadcast and multicast rates.

These are standard IT techniques that must be configured with awareness of OT protocol behavior.

#### Addressing and Naming

- IT: DHCP and DNS make addressing dynamic and hostnames meaningful.
- OT: fixed IP plans, and in some protocols (PROFINET) device names are configured on devices and resolved by the controller. Replacing a failed device may require restoring an identical name and address, which is why many plants rely on topology-based device replacement features.

**Example: Typical OT addressing plan (illustrative)**

```plaintext
VLAN 10  Controllers       10.10.10.0/24
VLAN 20  Remote I/O        10.10.20.0/24
VLAN 30  Drives / Motion   10.10.30.0/24
VLAN 40  HMI / SCADA       10.10.40.0/24
VLAN 50  Safety            10.10.50.0/24 (isolated)
VLAN 99  Network mgmt      10.10.99.0/24
```

VLAN numbers and subnets are illustrative; real plans depend on site standards.

### Quality of Service and Determinism

IT networks generally rely on statistical multiplexing with best-effort delivery, sometimes with Differentiated Services (DSCP) for voice and video. OT networks need stronger guarantees.

| Mechanism | Layer | Purpose | Notes |
| --- | --- | --- | --- |
| IEEE 802.1p / 802.1Q priority | Layer 2 | Priority tagging (8 classes) | Widely supported; gives priority but not a hard latency bound |
| DSCP | Layer 3 | Differentiated forwarding at IP level | Requires consistent marking and trust boundaries |
| Rate limiting / policing | Layer 2/3 | Prevent one class from starving another | Protects control traffic from floods |
| Time-aware shaping (802.1Qbv) | Layer 2 (TSN) | Scheduled windows for critical traffic | Requires synchronized clocks and configuration |
| Frame preemption (802.1Qbu / 802.3br) | Layer 2 (TSN) | Interrupt long frames | Reduces blocking delay |

The worst-case blocking delay from a maximum-size frame (1542 bytes on the wire) on a 100 Mbit/s link is:

$$T_{block} = \frac{8 \times 1542}{100 \times 10^{6}} \approx 123\ \mu\text{s per hop}$$

Multiplied across several hops, this can exceed the jitter tolerance of tightly synchronized motion control. This is the technical reason OT teams are wary of sharing links with unmanaged IT traffic.

### Reliability and Redundancy Differences

| Aspect | IT Approach | OT Approach |
| --- | --- | --- |
| Layer 2 redundancy | Rapid Spanning Tree (RSTP), MSTP | Ring protocols (MRP, DLR) or seamless redundancy (PRP, HSR, 802.1CB) |
| Convergence time | Seconds to sub-second acceptable | Tens of milliseconds or zero for critical paths |
| Layer 3 redundancy | HSRP/VRRP, dynamic routing (OSPF, BGP) | Often static routing, simple gateways, redundant firewalls |
| Power | UPS at rack or facility level | Redundant DC supplies, 24 VDC distribution, dual power inputs on switches |
| Failure domain design | Large, flat-ish domains with redundancy | Small cell/area zones to contain faults |

**Example: Availability of redundant paths**

For two independent paths each with availability $A$:

$$A_{sys} = 1 - (1 - A)^2$$

For $A = 0.999$, $A_{sys} = 0.999999$ [Inference: assumes independent failures, which is rarely fully true when paths share power, conduits, or configuration].

### Lifecycle and Asset Management

The mismatch in lifecycles is one of the deepest IT/OT differences.

| Dimension | IT | OT |
| --- | --- | --- |
| Hardware refresh | Short, driven by performance and support | Very long, driven by depreciation and validated process |
| Operating systems | Current or recent versions | Often legacy (for example older Windows versions on HMIs) due to vendor certification |
| Vendor support | Predictable end-of-life dates | Vendor-certified software stacks; upgrades require recertification |
| Asset visibility | Automated discovery and CMDB | Often incomplete inventory; passive discovery increasingly used |
| Spare parts | Easily replaced with equivalents | Specific hardware/firmware revisions may be required |

**Key Points**

- A patch that is trivial in IT may require vendor validation, a plant shutdown, and regression testing in OT.
- Compensating controls (segmentation, allow-listing, virtual patching through intrusion prevention, and monitoring) substitute for patching when direct remediation is not feasible.

### Convergence: Drivers and Benefits

| Driver | Benefit |
| --- | --- |
| Data-driven optimization | Analytics on production, energy, and quality data |
| Predictive maintenance | Reduced unplanned downtime |
| Remote access and support | Faster vendor support and reduced travel |
| Supply-chain visibility | Real-time links from shop floor to ERP |
| Standard infrastructure | Lower cost through commodity Ethernet and IP technology |
| Digital twins and simulation | Better design and commissioning |
| Regulatory and sustainability reporting | Automated collection of energy and emissions data |
| Workforce efficiency | Common tools and shared skills |

### Convergence: Risks and Challenges

| Risk | Description |
| --- | --- |
| Expanded attack surface | Direct paths from corporate networks or the internet to control systems |
| Lateral movement | Ransomware or intruders moving from IT into OT |
| Cultural misalignment | IT and OT teams with different vocabularies, priorities, and incentives |
| Unclear ownership | Ambiguity over who owns firewalls, switches, and incident response at the boundary |
| Legacy incompatibility | Old devices that cannot support modern security controls |
| Performance interference | IT traffic or scans disrupting deterministic control traffic |
| Supply-chain and vendor access | Third-party remote connections with weak controls |
| Compliance complexity | Overlapping regulations (safety, environmental, cybersecurity, privacy) |

### Reference Architecture for Convergence

#### Zones, Conduits, and the Industrial DMZ

Convergence is typically implemented by keeping IT and OT in separate zones and allowing communication only through controlled conduits, with an **Industrial DMZ (IDMZ)** between them. This follows the Purdue-style layering and the ISA/IEC 62443 zone-and-conduit concept.

```mermaid
flowchart TB
    NET["Internet / Cloud Services"] --> EFW["Enterprise Firewall"]
    EFW --> IT["Enterprise IT Zone<br/>ERP, email, corporate services"]
    IT --> OFW1["Outer IT/OT Firewall"]
    OFW1 --> IDMZ["Industrial DMZ<br/>Jump hosts, patch relays, historian replica,<br/>reverse proxies, brokers"]
    IDMZ --> OFW2["Inner IT/OT Firewall"]
    OFW2 --> SITE["Site Operations Zone<br/>MES, historian, engineering, AD"]
    SITE --> CFW["Cell/Area Firewalls / Switch ACLs"]
    CFW --> C1["Cell Zone A<br/>PLC, HMI, drives"]
    CFW --> C2["Cell Zone B<br/>PLC, HMI, drives"]
    CFW --> SIS["Safety Zone<br/>SIS logic solvers"]
```

**Principles:**

1. No direct sessions between enterprise IT and control-level assets; terminate and re-originate in the IDMZ.
2. Default deny at every conduit; allow only documented protocols and endpoints.
3. Replicate data outward (historian mirrors, brokers) rather than exposing production servers.
4. Route all remote access through a controlled, authenticated, logged path.
5. Keep safety systems on isolated or heavily restricted segments.
6. Use small cell/area zones to limit blast radius.

#### Data Exchange Patterns Across the Boundary

| Pattern | Description | Example |
| --- | --- | --- |
| Historian replication | Site historian pushes data to an IDMZ replica queried by enterprise users | OPC UA or vendor replication into a DMZ historian |
| Brokered messaging | OT publishes to a broker that IT/cloud subscribes to | MQTT/Sparkplug broker with TLS and client certificates |
| Unidirectional gateway | Hardware-enforced one-way flow from OT to IT | Data diode for high-consequence environments |
| API gateway | Controlled REST access to specific MES or asset data | Read-only APIs behind a reverse proxy |
| File transfer via staging | Files move through a scanned staging server | Recipe or firmware transfer through a DMZ file server |
| Jump host access | Remote users authenticate to a bastion, then reach OT via a second session | Remote vendor support session with MFA and recording |

**Example: MQTT bridging OT to enterprise (conceptual)**

```plaintext
OT side:      PLC/edge gateway  --(MQTT over TLS, client cert)-->  OT broker (Site Operations zone)
Boundary:     OT broker         --(bridge, outbound only, TLS)-->  IDMZ broker
IT side:      Analytics/cloud   --(subscribe, TLS, token)-------->  IDMZ broker
```

No inbound connection from IT to the OT broker is required, because the OT side initiates the bridge outward.

### Implementing Convergence: Practical Steps

```mermaid
flowchart TD
    A["1. Establish joint governance<br/>IT/OT steering group, RACI, shared policy"] --> B["2. Inventory and classify assets<br/>Passive discovery, criticality, zone assignment"]
    B --> C["3. Map communication flows<br/>Sources, destinations, protocols, ports"]
    C --> D["4. Design zones, conduits, and IDMZ<br/>Per ISA/IEC 62443 risk assessment"]
    D --> E["5. Implement segmentation<br/>VLANs, firewalls, ACLs, 802.1X where feasible"]
    E --> F["6. Deploy monitoring<br/>Passive OT-aware IDS, SIEM integration"]
    F --> G["7. Secure remote access<br/>Jump hosts, MFA, session recording"]
    G --> H["8. Validate and test<br/>Staged rollout, rollback plans, tabletop exercises"]
    H --> I["9. Operate and improve<br/>Patch/compensating controls, metrics, audits"]
```

**Detailed guidance:**

1. **Governance first**: define who owns the boundary devices, who approves rule changes, and who leads incident response. Without agreed ownership, technical controls decay.
2. **Asset inventory**: use passive network monitoring or protocol-aware discovery to avoid disrupting fragile devices. Record vendor, firmware, protocol, and process criticality.
3. **Flow mapping**: document real traffic before writing firewall rules so that legitimate control conversations are not broken.
4. **Zoning by risk**: group assets with similar criticality and communication needs, and assign a target security level per zone.
5. **Segmentation**: start with coarse zones (IT, IDMZ, site operations, cells), then refine. Use managed industrial switches with VLANs, ACLs, and port security.
6. **Monitoring**: deploy sensors on mirrored ports (SPAN/TAP) that understand industrial protocols and detect anomalies such as unexpected write commands or new devices.
7. **Remote access**: eliminate direct vendor VPNs into control networks in favor of brokered, time-limited, audited sessions.
8. **Test before enforcing**: run new firewall rules in monitor or log-only mode first where supported, and validate during scheduled downtime.
9. **Sustain**: track patch backlog, compensating controls, and exercise incident response plans that involve both IT and OT staff.

**Example: Conceptual firewall policy at the IDMZ inner boundary**

```plaintext
ALLOW  DMZ-Jumphost      -> Site-EngWS      : TCP 3389 (RDP), source-restricted, MFA enforced upstream
ALLOW  Site-OT-Broker    -> DMZ-Broker      : TCP 8883 (MQTT over TLS), initiated from inside only
ALLOW  DMZ-PatchRelay    -> Site-WSUS       : TCP 8531 (HTTPS), scheduled
DENY   DMZ (any)         -> Cell zones      : ANY
DENY   Enterprise (any)  -> Site/Cell zones : ANY
LOG    all DENY and all ALLOW to critical assets to SIEM
```

Ports and products are illustrative; real rules depend on the deployed platforms and site policy.

### Technology Convergence Points

Several technologies sit at the intersection of IT and OT and are commonly used to bridge the gap.

| Technology | Role in Convergence |
| --- | --- |
| Managed industrial Ethernet switches | Bring IT-grade features (VLANs, ACLs, IGMP snooping, SNMP, 802.1X) in ruggedized hardware |
| Industrial firewalls / next-generation firewalls | Enforce zone boundaries with protocol-aware inspection (for example deep packet inspection for Modbus or CIP function codes) |
| OPC UA | Secure, semantic, platform-independent data exchange between OT and IT |
| MQTT / Sparkplug | Lightweight publish/subscribe for telemetry from OT to IT and cloud |
| Time-Sensitive Networking (TSN) | Shared deterministic network for control and IT traffic |
| Edge computing platforms | Local processing and protocol translation at the boundary |
| Network access control (NAC) | Authenticate and authorize devices on the network |
| Passive OT monitoring platforms | Asset discovery and anomaly detection without active scanning |
| Software-defined networking (SDN) | Centralized policy and programmable segmentation, applied cautiously in OT |
| Virtualization and containers | Consolidate servers and deploy edge workloads; require attention to real-time performance |
| Ethernet-APL / Single Pair Ethernet | Extend Ethernet to field devices in hazardous areas |

### Organizational and Cultural Convergence

Technical integration often fails because of people and process gaps.

| Gap | Typical Symptom | Bridging Practice |
| --- | --- | --- |
| Vocabulary | IT says "endpoint", OT says "controller"; "patch" means different risk levels | Shared glossary and joint training |
| Incentives | IT measured on security compliance, OT on uptime | Shared KPIs including both security and availability |
| Access and trust | OT staff wary of IT scanning tools; IT wary of unmanaged OT devices | Joint change review, agreed testing rules |
| Skills | IT staff lack process knowledge; OT staff lack networking depth | Cross-training, embedded liaison roles |
| Incident response | Unclear who declares an incident and who can shut down a line | Combined playbooks and joint tabletop exercises |
| Procurement | OT buys equipment without security requirements | Security requirements in specifications, vendor assessments |

**Key Points**

- A joint IT/OT steering group with authority over the boundary is one of the most frequently recommended organizational measures.
- Security requirements should be written into procurement contracts for OT equipment so that devices arrive with supported authentication, logging, and update mechanisms.

### Standards and Frameworks

| Standard / Framework | Scope |
| --- | --- |
| ISA/IEC 62443 | Industrial automation and control system cybersecurity (zones, conduits, security levels, secure development, service provider requirements) |
| NIST SP 800-82 | Guide to industrial control system security |
| NIST Cybersecurity Framework | High-level risk management functions (Identify, Protect, Detect, Respond, Recover) |
| IEC 62443-3-2 / 3-3 | Risk assessment and system security requirements |
| ISO/IEC 27001 / 27019 | Information security management and energy-utility sector guidance |
| IEC 61508 / IEC 61511 | Functional safety of electrical/electronic systems and process-industry safety systems |
| NIS2 Directive (EU) | Cybersecurity obligations for essential and important entities [Unverified: applicability and obligations depend on sector and national transposition] |
| NERC CIP (North America) | Cybersecurity standards for the bulk electric system |
| NAMUR NE 153 / NOA | Process-industry guidance on secure data access alongside core automation |

### Comparison Summary: Traditional Separation Versus Managed Convergence

| Dimension | Air-gapped / Isolated OT | Unmanaged Convergence | Managed Convergence |
| --- | --- | --- | --- |
| Data availability to business | Very low (manual export) | High | High, brokered |
| Attack surface | Small (but not zero, given USB, contractors, and hidden connections) | Large | Controlled |
| Operational visibility | Limited | Mixed | High |
| Risk of IT threats reaching OT | Low | High | Reduced through zoning and IDMZ |
| Cost and complexity | Low network cost, high manual effort | Low initial, high incident risk | Moderate to high initial, lower long-term risk |
| Suitability for Industry 4.0 | Poor | Feasible but hazardous | Suitable |

[Inference: the concept of a fully air-gapped plant is often more theoretical than real; removable media, engineering laptops, vendor connections, and wireless links commonly create undocumented paths.]

### Worked Example: Connecting a Packaging Line to Enterprise Analytics

**Scenario:** A packaging line with a PLC, three drives, an HMI, and a vision system must send OEE (Overall Equipment Effectiveness) data to a cloud analytics platform without exposing the controllers.

**Step 1: Classify traffic**

| Flow | Class | Requirement |
| --- | --- | --- |
| PLC to drives (PROFINET) | Real-time control | Cyclic, jitter-sensitive, isolated |
| PLC to HMI | Supervisory | Moderate latency |
| PLC to edge gateway (OPC UA) | Data extraction | Read-only |
| Edge to cloud (MQTT/TLS) | Telemetry | Best-effort, buffered |

**Step 2: Design zones**

- Cell zone: PLC, drives, HMI, vision (dedicated VLANs).
- Site operations zone: edge gateway and local broker.
- IDMZ: cloud bridge and jump host.
- Enterprise zone: analytics consumers.

**Step 3: Configure the gateway**

The edge gateway reads a fixed list of OPC UA nodes (state, good count, reject count, cycle time) at 1 s intervals with read-only access, computes OEE locally, and publishes summary values:

$$OEE = A \times P \times Q$$

where $A$ is availability, $P$ is performance, and $Q$ is quality.

**Example calculation**

With $A = 0.90$, $P = 0.95$, $Q = 0.99$:

$$OEE = 0.90 \times 0.95 \times 0.99 \approx 0.846$$

**Step 4: Publish**

```plaintext
PUBLISH topic="plant1/packaging/line2/oee"
        qos=1
        payload={"ts":"2025-01-01T12:00:00Z","availability":0.90,"performance":0.95,"quality":0.99,"oee":0.846}
```

**Step 5: Verify**

- Confirm the gateway has no route to the drive VLAN.
- Confirm cloud connectivity is outbound-only.
- Confirm a loss of WAN connectivity does not affect line operation and that the gateway buffers data.
- Monitor for unexpected write commands to the PLC.

**Outcome:** The business receives OEE data in near real time. The control network remains segmented, and a failure or compromise in the cloud path does not directly reach the drives.

### Common Pitfalls

1. **Treating OT like IT**: running active vulnerability scans, forced patching, or automatic reboots on live controllers.
2. **Flat networks**: placing controllers, HMIs, servers, and office PCs on one broadcast domain.
3. **Undocumented remote access**: vendor modems, cellular routers, and VPNs bypassing the firewall.
4. **Assuming an air gap**: ignoring USB drives, laptops, and wireless links.
5. **Ignoring multicast behavior**: enabling industrial protocols without IGMP snooping and storm control.
6. **Unmanaged shared infrastructure**: putting bulk IT traffic on the same links as time-critical control traffic without prioritization or TSN.
7. **No ownership at the boundary**: firewall rules accumulating without review.
8. **Overlooking safety systems**: connecting SIS components to general-purpose networks.
9. **One-time projects**: deploying segmentation but not maintaining inventory, monitoring, or rule hygiene.
10. **Blaming culture only**: neglecting technical root causes such as poor visibility or missing test environments.

### Conclusion

IT and OT networks differ in objectives, traffic behavior, protocols, lifecycles, security priorities, and operational culture. IT protects information and tolerates frequent change; OT protects physical processes and tolerates very little of it. Convergence is driven by the value of shared data, remote operations, and standard infrastructure, but it must be engineered deliberately: segment networks into zones with controlled conduits, place an Industrial DMZ at the boundary, broker data instead of exposing control systems, monitor passively, and govern the boundary jointly. Technologies such as managed industrial switching, OPC UA, MQTT, TSN, and edge computing provide the technical bridges, while shared governance, common vocabulary, and cross-training provide the organizational ones. Done well, convergence delivers business visibility and efficiency without compromising the availability and safety that OT exists to protect.

### Related Topics

- ISA/IEC 62443 zones, conduits, and security levels in depth
- Purdue Model and Industrial DMZ design patterns
- NIST SP 800-82 guidance for ICS security
- Passive OT asset discovery and anomaly detection
- Industrial firewalls and deep packet inspection of industrial protocols
- Secure remote access architectures for OT
- Time-Sensitive Networking and converged deterministic networks
- OPC UA security model and certificate management
- MQTT and Sparkplug security and broker design
- Network segmentation with VLANs, ACLs, and 802.1X in industrial networks
- Multicast management (IGMP snooping and querier) in industrial Ethernet
- Media redundancy protocols (MRP, DLR, PRP, HSR) versus IT redundancy
- Functional safety and cybersecurity integration (IEC 61511 and IEC 62443)
- Zero Trust architecture applied to OT
- IT/OT governance models, RACI, and joint incident response
- Patch management strategy and compensating controls for legacy OT
- Edge computing and containerization in industrial environments