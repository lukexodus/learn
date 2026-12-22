## Network Segmentation and Demilitarized Zone Design


### Introduction and Motivation

Cyber-Physical Systems (CPS) and Industry 4.0 deployments connect Operational Technology (OT), such as PLCs, drives, sensors, SCADA, and safety systems, with Information Technology (IT), such as ERP, MES analytics, cloud platforms, and corporate users. This convergence delivers predictive maintenance, remote operations, and data-driven optimization. It also removes the "air gap" that historically limited the blast radius of cyber incidents.

OT networks differ from IT networks in ways that shape segmentation design:

- **Priorities:** OT favors availability, safety, and determinism over confidentiality. IT typically ranks confidentiality first.
- **Lifecycles:** Controllers and HMIs often stay in service for 15 to 30 years and cannot always be patched or rebooted.
- **Protocols:** Many industrial protocols (Modbus/TCP, EtherNet/IP, PROFINET, S7comm, DNP3) have little or no native authentication or encryption.
- **Real-time behavior:** Some traffic is latency- and jitter-sensitive, and some is Layer 2 only (non-routable).
- **Consequences:** A compromise can cause physical damage, environmental harm, or injury, not only data loss.

**Network segmentation** limits the blast radius of a compromise, constrains lateral movement, and creates enforceable checkpoints for monitoring. A **Demilitarized Zone (DMZ)**, called the **Industrial DMZ (IDMZ)** in OT contexts, is a buffer network between trust domains where all IT/OT data exchange is brokered, so no session passes directly between the two.

### Core Concepts and Terminology

| Term | Definition |
| --- | --- |
| **Network segmentation** | Partitioning a network into isolated or controlled sub-networks so that traffic between them is explicitly permitted, inspected, or blocked. |
| **Zone** (IEC 62443) | A logical or physical grouping of assets that share common security requirements. |
| **Conduit** (IEC 62443) | A defined communication channel between zones (or within a zone) with its own security controls. |
| **Microsegmentation** | Fine-grained, often host- or workload-level policy enforcement (for example, per-cell or per-device allow-lists). |
| **Industrial DMZ (IDMZ)** | A buffer zone, typically at Purdue Level 3.5, hosting brokered services between enterprise and operations networks. |
| **Purdue Enterprise Reference Architecture (PERA) / Purdue Model** | A hierarchical reference model (adopted in ISA-95 and ISA/IEC 62443 contexts) that arranges systems in levels from the physical process (Level 0) to enterprise business systems (Level 5). |
| **Security Level – Target (SL-T)** | The desired security level (1 to 4) assigned to a zone or conduit in IEC 62443-3-2. |
| **Blast radius** | The set of assets reachable or affected after a single asset is compromised. |
| **East-West / North-South traffic** | Lateral traffic within a zone or tier versus traffic crossing tiers or the perimeter. |
| **Data diode (unidirectional gateway)** | A hardware-enforced one-way link (for example, OT to IT) that physically prevents return traffic. |

### Reference Models and Standards

#### Purdue Model Levels

| Level | Name | Typical Assets |
| --- | --- | --- |
| 5 | Enterprise Network | Corporate IT services, cloud connectivity, Internet access |
| 4 | Site Business Planning and Logistics | ERP, email, business applications |
| **3.5** | **Industrial DMZ** | Replicated historians, jump hosts, patch mirrors, brokers, proxies |
| 3 | Site Operations and Control | Production historian, MES, engineering workstations, domain services for OT |
| 2 | Area Supervisory Control | HMIs, local SCADA servers, alarm servers |
| 1 | Basic Control | PLCs, RTUs, DCS controllers, safety controllers |
| 0 | Physical Process | Sensors, actuators, drives, instruments |

Level 3.5 is not part of the original PERA. It was added by later guidance and vendor reference architectures (for example, the Cisco/Rockwell Converged Plantwide Ethernet design guidance and ISA/IEC 62443 literature) to provide a controlled IT/OT boundary.

#### Zones and Conduits (IEC 62443)

IEC 62443 organizes security around seven **Foundational Requirements (FRs)**:

1. Identification and authentication control (IAC)
2. Use control (UC)
3. System integrity (SI)
4. Data confidentiality (DC)
5. **Restricted data flow (RDF)**, the FR that directly drives segmentation
6. Timely response to events (TRE)
7. Resource availability (RA)

IEC 62443-3-2 defines the zone-and-conduit risk assessment and partitioning process. IEC 62443-3-3 defines system requirements, including network segmentation (SR 5.1). **Security Levels** express the capability of the attacker the zone must resist:

| SL | Protects Against |
| --- | --- |
| SL 1 | Casual or coincidental violation |
| SL 2 | Intentional violation using simple means, low resources, generic skills, low motivation |
| SL 3 | Intentional violation using sophisticated means, moderate resources, IACS-specific skills, moderate motivation |
| SL 4 | Intentional violation using sophisticated means, extended resources, IACS-specific skills, high motivation |

#### Other Guidance

- **NIST SP 800-82 Rev. 3** (Guide to OT Security) covers network architecture, segmentation, and DMZ placement.
- **NIST SP 800-41** covers firewall policy design.
- **CISA/NCSC guidance** on secure OT connectivity principles emphasizes limiting exposure, centralizing and standardizing connectivity, and using brokered, outbound-initiated connections.

### Quantifying the Benefit of Segmentation

For a flat network of $n$ hosts, the number of potential host pairs that can communicate unrestricted is:

$$P_{flat} = \frac{n(n-1)}{2}$$

If the network is split into $k$ equal zones of $m = n/k$ hosts with no inter-zone reachability, the intra-zone pair count is:

$$P_{seg} = k \cdot \frac{m(m-1)}{2}$$

The ratio simplifies to:

$$\frac{P_{seg}}{P_{flat}} = \frac{m-1}{n-1}$$

For $n = 1000$ and $k = 10$ ($m = 100$):

- $P_{flat} = 499{,}500$
- $P_{seg} = 10 \times 4{,}950 = 49{,}500$
- Ratio $= 99/999 \approx 0.099$, roughly a 90% reduction in unrestricted pairs.

Conduits reintroduce selected paths, so this figure is an idealized upper bound on the benefit. Risk per zone can be estimated qualitatively or semi-quantitatively as:

$$R = L \times I$$

where $L$ is the likelihood of compromise and $I$ is the impact. Zones with high $I$ (for example, safety systems) justify stricter conduits and higher SL-T.

### Segmentation Techniques

| Technique | Layer | Strengths | Limitations |
| --- | --- | --- | --- |
| **Physical separation** | L1 | Strongest isolation | Costly, hard to scale, limits data exchange |
| **VLANs (IEEE 802.1Q)** | L2 | Cheap, flexible, per-cell grouping | Not a security boundary alone; misconfiguration enables VLAN hopping |
| **VRF / Layer 3 subnetting** | L3 | Clean routing boundaries, enables ACLs | Needs addressing discipline |
| **ACLs on L3 switches** | L3/4 | Line-rate, simple allow/deny | Stateless, limited visibility |
| **Stateful / industrial firewalls** | L3 to L7 | Stateful inspection, ICS protocol DPI (for example, Modbus function code filtering) | Latency, sizing, rule sprawl |
| **Unidirectional gateways / data diodes** | L1 to L7 | Hardware-enforced one-way flow | Needs proxy software for protocols that require handshakes |
| **Private VLANs / port isolation** | L2 | Intra-VLAN host isolation | Vendor feature variance |
| **802.1X / NAC** | L2 | Identity-based admission | Legacy devices often lack supplicants (MAB fallback is weaker) |
| **SDN / microsegmentation** | L2 to L7 | Dynamic, policy-driven, per-asset | Maturity varies in OT; controller dependency |
| **MACsec / IPsec / TLS tunnels** | L2 to L4 | Confidentiality and integrity on conduits | Key management, device support |

#### Layer 2 Hardening Practices

VLANs separate broadcast domains but are not a trust boundary unless hardened:

- Do not use VLAN 1 for production traffic, and use an unused VLAN as the native VLAN on trunks.
- Disable dynamic trunking negotiation (DTP) and explicitly set access or trunk modes.
- Prune trunk allowed-VLAN lists.
- Enable BPDU Guard on edge ports, plus port security or 802.1X where devices support it.
- Use DHCP snooping, Dynamic ARP Inspection, and IP Source Guard where dynamic addressing is used.
- Shut down unused ports and place them in a black-hole VLAN.

**Example** (generic Cisco IOS-style syntax; commands vary by vendor and software version):

```text
vlan 110
 name OT-CELL-A-CONTROL
vlan 120
 name OT-CELL-A-HMI
vlan 999
 name BLACKHOLE-NATIVE

interface range GigabitEthernet1/0/1-20
 switchport mode access
 switchport access vlan 110
 switchport nonegotiate
 spanning-tree portfast
 spanning-tree bpduguard enable
 switchport port-security maximum 2

interface GigabitEthernet1/0/48
 description Uplink to distribution
 switchport mode trunk
 switchport trunk native vlan 999
 switchport trunk allowed vlan 110,120
 switchport nonegotiate
```

#### Industrial Protocol Constraints on Segmentation

Segmentation must respect how industrial protocols actually work:

- **EtherNet/IP:** Explicit messaging uses TCP/UDP 44818. Implicit (I/O) messaging uses UDP 2222 and is frequently multicast, so IGMP snooping and querier placement matter when separating cells.
- **PROFINET RT/IRT:** Real-time classes operate at Layer 2 and are not routable, so devices that exchange cyclic data must remain in the same L2 domain. Only non-real-time engineering and diagnostic traffic crosses L3 boundaries.
- **Modbus/TCP:** TCP 502, with no authentication. Industrial firewalls can filter by function code (for example, allow reads and block writes).
- **OPC UA:** TCP 4840 by default, with built-in security modes (sign, sign and encrypt) and certificate-based trust. Its client-initiated, single-port model makes it well suited to firewall conduits.
- **S7comm:** TCP 102. **DNP3:** TCP/UDP 20000. **IEC 60870-5-104:** TCP 2404. **MQTT:** TCP 1883 (plain) or 8883 (TLS).
- **Redundancy protocols** (RSTP, MRP, DLR, PRP/HSR) operate in L2 rings. Segmentation that cuts rings can break failover, so validate in a lab.

### Zone and Conduit Design Methodology

A repeatable process, aligned with IEC 62443-3-2:

1. **Define the System under Consideration (SuC):** boundaries, functions, and dependencies.
2. **Inventory assets:** passively discover devices (SPAN/TAP capture, protocol-aware tools) rather than actively scanning fragile controllers.
3. **Map communication flows:** build a flow matrix of who talks to whom, over which protocol and port, in which direction, and how often.
4. **Assess risk:** evaluate threats, vulnerabilities, and consequences (safety, environmental, production, financial).
5. **Partition into zones:** group assets by function, criticality, and shared security requirements (for example, per production cell, safety systems, DMZ, enterprise).
6. **Assign SL-T per zone and conduit.**
7. **Specify conduit controls:** firewall rules, protocol filtering, authentication, encryption, and monitoring.
8. **Document and validate:** maintain the zone and conduit diagram, rule justifications, and owners.

Common zone partitioning criteria:

- Safety Instrumented Systems (SIS) get their own zone with the most restrictive conduits.
- Separate by production line or cell where a compromise should not halt the whole plant.
- Isolate vendor-managed equipment (skids, packaged machines) into dedicated zones.
- Separate wireless and mobile access, guest networks, and IIoT gateways.
- Keep engineering workstations and servers apart from controller-level networks.

### Industrial DMZ Design

#### Design Principles

1. **No direct IT-to-OT sessions.** Every exchange terminates in the IDMZ. An enterprise client talks to a DMZ service, and a separate OT-initiated session feeds that service.
2. **Default deny** at every firewall, with explicit, documented allow rules.
3. **Prefer OT-initiated (outbound) connections** toward the DMZ so that no inbound path into OT is opened.
4. **Replicate data, do not proxy live control access.** Enterprise users query a historian replica, not the production historian.
5. **Minimize and harden DMZ services,** with dedicated hosts, no direct Internet access, and strong logging.
6. **Segment inside the DMZ.** DMZ servers should not reach each other except where required.
7. **No dual-homed bridges.** A host with a leg in both Enterprise and OT networks defeats the architecture.
8. **Separate management planes** for firewalls and switches, with MFA and out-of-band access.

#### Typical DMZ Services

| Service | Purpose | Flow Pattern |
| --- | --- | --- |
| Historian replica / data portal | Enterprise analytics and reporting without touching production historian | OT pushes to DMZ; IT queries DMZ |
| Remote access gateway / jump host | Brokered, MFA-protected, recorded access for engineers and vendors | IT/Internet to DMZ, then DMZ to specific OT targets |
| Patch and AV update mirror | Staged, tested updates | DMZ pulls from IT; OT pulls from DMZ (or is pushed to by approved process) |
| Message broker (MQTT, OPC UA aggregation) | IIoT and cloud data brokering | OT edge publishes to DMZ; DMZ forwards to cloud/IT |
| File transfer / malware scanning (secure staging) | Controlled movement of files and removable-media replacement | Scan in DMZ before OT ingestion |
| Log collector / SIEM forwarder | Centralized telemetry | OT sends syslog/TLS to DMZ; forwarder sends to IT SIEM |
| NTP, DNS (forwarders), certificate services | Infrastructure support | Limited, defined flows |
| Reverse proxy / web application firewall | Publishing HMI/web dashboards read-only | IT to proxy, proxy to replicated content |

#### DMZ Architectures

**1. Single firewall (three-legged DMZ).** One firewall with three interfaces (Enterprise, DMZ, OT). It is simplest and cheapest, but the firewall is a single point of failure and a single point of compromise: one misconfiguration or vulnerability exposes all trust boundaries.

**2. Dual firewall (back-to-back DMZ).** An enterprise-side firewall and an OT-side firewall sandwich the DMZ. An attacker must defeat two enforcement points, and changes to one rule set are isolated from the other. Using different vendors or code bases is sometimes recommended to reduce common-mode vulnerabilities [Inference: this adds diversity but also increases operational complexity and skill requirements].

**3. Dual firewall with high availability.** Each firewall is an active/standby or active/active pair, often with redundant uplinks. This is common in continuous-process industries where the boundary itself must not become an availability risk.

**4. DMZ with unidirectional gateway.** For high-consequence environments (for example, critical infrastructure), a data diode replaces or supplements the OT-side firewall for OT-to-IT data replication. Return traffic is physically blocked.

Behavior and capacity (throughput, latency, failover time) vary by product, firmware, and rule set. Benchmark in a test environment before deployment.

#### Illustration: Purdue Zones with Industrial DMZ

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 540" width="760" height="540" role="img">
<title>Purdue Zones and Industrial DMZ (svg_diagram)</title>
<rect width="760" height="540" fill="#ffffff" />
<text x="380" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Purdue Zones and Industrial DMZ (svg_diagram)</text>
<rect x="20" y="44" width="720" height="56" rx="6" fill="#dbeafe" stroke="#1d4ed8" stroke-width="2" />
<text x="380" y="68" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Level 5 / 4: Enterprise and Business Network (IT)</text>
<text x="380" y="88" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">ERP, email, analytics, Internet and cloud access</text>
<rect x="20" y="108" width="720" height="22" rx="4" fill="#fecaca" stroke="#b91c1c" stroke-width="2" />
<text x="380" y="124" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Enterprise-side firewall (default deny)</text>
<rect x="20" y="138" width="720" height="76" rx="6" fill="#fef3c7" stroke="#b45309" stroke-width="2" />
<text x="380" y="156" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Level 3.5: Industrial DMZ (all IT/OT exchange terminates here)</text>
<rect x="30" y="164" width="170" height="40" rx="4" fill="#ffffff" stroke="#b45309" />
<text x="115" y="188" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Historian replica</text>
<rect x="205" y="164" width="170" height="40" rx="4" fill="#ffffff" stroke="#b45309" />
<text x="290" y="188" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Jump host / remote access</text>
<rect x="380" y="164" width="170" height="40" rx="4" fill="#ffffff" stroke="#b45309" />
<text x="465" y="188" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Patch / AV update mirror</text>
<rect x="555" y="164" width="170" height="40" rx="4" fill="#ffffff" stroke="#b45309" />
<text x="640" y="188" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">OPC UA / MQTT broker</text>
<rect x="20" y="222" width="720" height="22" rx="4" fill="#fecaca" stroke="#b91c1c" stroke-width="2" />
<text x="380" y="238" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">OT-side firewall (default deny, ICS protocol inspection)</text>
<rect x="20" y="252" width="720" height="50" rx="6" fill="#dcfce7" stroke="#15803d" stroke-width="2" />
<text x="380" y="272" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Level 3: Site Operations</text>
<text x="380" y="291" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Production historian, MES, engineering workstations, OT domain services</text>
<rect x="20" y="310" width="720" height="46" rx="6" fill="#dcfce7" stroke="#15803d" stroke-width="2" />
<text x="380" y="330" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Level 2: Area Supervisory Control</text>
<text x="380" y="347" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">HMIs, SCADA servers, alarm servers (per-area VLANs)</text>
<rect x="20" y="364" width="720" height="46" rx="6" fill="#dcfce7" stroke="#15803d" stroke-width="2" />
<text x="380" y="384" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Level 1: Basic Control</text>
<text x="380" y="401" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">PLCs, RTUs, DCS controllers (per-cell zones)</text>
<rect x="20" y="418" width="720" height="46" rx="6" fill="#dcfce7" stroke="#15803d" stroke-width="2" />
<text x="380" y="438" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Level 0: Physical Process</text>
<text x="380" y="455" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Sensors, actuators, drives, instruments</text>
<rect x="20" y="474" width="720" height="46" rx="6" fill="#ede9fe" stroke="#6d28d9" stroke-width="2" stroke-dasharray="6 4" />
<text x="380" y="494" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Safety Instrumented System zone (separate zone, dedicated conduit)</text>
<text x="380" y="511" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Highest SL-T; no direct path from IT or DMZ</text>
</svg>

#### Illustration: Brokered Data Flow Through the IDMZ

```mermaid
flowchart LR
    subgraph IT["Enterprise Zone - Levels 4 and 5"]
        U["Business users and analysts"]
        R["Remote engineer with MFA"]
    end
    FW1{{"Enterprise firewall"}}
    subgraph DMZ["Industrial DMZ - Level 3.5"]
        H["Historian replica"]
        J["Jump host and remote access gateway"]
        P["Patch and AV mirror"]
        B["OPC UA and MQTT broker"]
        L["Log collector"]
    end
    FW2{{"OT firewall"}}
    subgraph OT["Operations Zone - Levels 0 to 3"]
        HS["Production historian"]
        EW["Engineering workstation"]
        PLC["PLCs and controllers"]
    end
    U -->|"HTTPS 443"| FW1
    R -->|"HTTPS 443 plus MFA"| FW1
    FW1 --> H
    FW1 --> J
    HS -->|"OT-initiated push"| FW2
    FW2 --> H
    J -->|"RDP or SSH, brokered"| FW2
    FW2 --> EW
    EW --> PLC
    EW -->|"OT-initiated pull"| P
    PLC -.->|"telemetry via OT edge"| B
    OT -->|"syslog over TLS"| L
```

#### Brokered Remote Access Sequence

```mermaid
sequenceDiagram
    participant Eng as Remote Engineer
    participant EFW as Enterprise Firewall
    participant JH as DMZ Jump Host
    participant OFW as OT Firewall
    participant EW as OT Engineering Workstation
    Eng->>EFW: HTTPS 443 to access gateway
    EFW->>JH: Permit by rule
    JH->>JH: Authenticate user with MFA and check approval
    JH->>JH: Start session recording
    JH->>OFW: RDP to approved target only
    OFW->>EW: Permit by rule
    EW-->>JH: Session established
    JH-->>Eng: Proxied, recorded session
    Note over Eng,EW: Two separate sessions, none passes directly from IT to OT
```

#### Traffic Flow Policy for the IDMZ

| Source | Destination | Permitted | Rationale |
| --- | --- | --- | --- |
| Enterprise | DMZ | HTTPS to historian replica, access gateway | Read-only analytics, brokered remote access |
| Enterprise | OT | **Denied** | No direct IT-to-OT sessions |
| DMZ | Enterprise | Narrow flows (patch metadata, SIEM forwarding, DNS forwarder) | Services the DMZ needs from IT |
| DMZ | OT | Only jump host to named targets (RDP/SSH), update delivery by approved method | Brokered administration |
| OT | DMZ | Historian push (OPC UA/vendor protocol), syslog over TLS, patch pull, NTP | OT-initiated telemetry and updates |
| OT | Enterprise | **Denied** (all traffic via DMZ) | Prevent bypass |
| Internet | OT or DMZ | **Denied** by default (use cloud brokering via IT or outbound-only edge connections) | Eliminate inbound exposure |

#### Securing the DMZ Itself

The DMZ concentrates exposure, so it needs its own controls:

- Internal segmentation (per-service VLANs or host firewalls) so that compromise of one DMZ server does not expose the others.
- Hardened, minimal builds with application allow-listing and no unnecessary services.
- Dedicated administrative accounts, MFA, and no reuse of IT or OT domain credentials.
- Central log forwarding, file integrity monitoring, and passive network monitoring at both firewalls.
- Strict change control, and regular rule reviews to remove stale or overly broad rules.

### Remote Access and Third-Party Connectivity

Remote access is a leading path for OT intrusions. Design recommendations:

- Terminate all remote sessions on a DMZ jump host or remote access gateway. Do not expose OT hosts or VPN concentrators directly in OT zones.
- Require MFA, per-user accounts (no shared vendor accounts), time-bound approvals, and session recording.
- Restrict vendor access to specific target hosts and protocols (just-in-time access).
- Disable or physically control cellular modems and unmanaged remote-access appliances inside OT networks, since they bypass the DMZ.
- Use outbound-initiated tunnels from OT edge devices to brokers where cloud connectivity is needed, avoiding inbound firewall holes.

### Identity, Name Resolution, and Time Services

- **Directory services:** Many organizations run a separate OT Active Directory forest or domain, with limited or no trust to the enterprise. Hosting domain controllers in OT (and optionally a read-only replica in the DMZ) avoids OT dependence on IT availability. Design trade-offs vary by environment.
- **DNS:** Use internal OT resolvers with forwarding via the DMZ. Avoid direct Internet DNS from OT.
- **NTP:** Provide authoritative time inside OT (often GPS-disciplined) and deliver it to the DMZ as needed. Accurate time is essential for log correlation and sequence-of-events analysis.
- **PKI:** For OPC UA and TLS conduits, plan certificate issuance, trust lists, and revocation within the appropriate zone.

### Example Reference Plant Design

**Example:** A discrete manufacturing plant with two production cells, a safety system, and a DMZ.

| Zone | Purdue Level | Subnet | VLAN | SL-T |
| --- | --- | --- | --- | --- |
| Enterprise | 4/5 | 10.10.0.0/16 | n/a (IT) | 2 |
| Industrial DMZ | 3.5 | 172.16.30.0/24 | 300 | 3 |
| Site Operations | 3 | 192.168.30.0/24 | 30 | 3 |
| Cell A Control | 1/2 | 192.168.10.0/24 | 110 | 3 |
| Cell B Control | 1/2 | 192.168.20.0/24 | 210 | 3 |
| Safety (SIS) | 1 | 192.168.99.0/24 | 990 | 4 |

Selected conduits:

| Conduit | From | To | Allowed | Notes |
| --- | --- | --- | --- | --- |
| C1 | Enterprise | DMZ | TCP 443 to historian replica (172.16.30.10) | Read-only |
| C2 | Site Operations | DMZ | TCP 4840 (OPC UA) to broker/historian (172.16.30.11) | OT-initiated |
| C3 | DMZ jump host | Site Operations | TCP 3389 to named engineering workstation | MFA, recorded |
| C4 | Cell A Control | Site Operations | TCP 4840, TCP 44818 as specified | Allow-listed by device pairs |
| C5 | Cell A or B | Safety | **None by default** | Safety conduit only via dedicated, reviewed gateway |

#### Firewall Policy Example (nftables)

The following nftables ruleset illustrates a three-legged IDMZ firewall policy. In a dual-firewall design, split the rules by device: enterprise-DMZ rules on the enterprise-side firewall and DMZ-OT rules on the OT-side firewall. Interface names, addresses, and ports are illustrative. Behavior and syntax support vary by nftables version and platform, so test before production use.

```text
table inet idmz_fw {

    chain input {
        type filter hook input priority 0; policy drop;
        iifname "lo" accept
        ct state established,related accept
        # Management only from the dedicated management network
        iifname "eth_mgmt" ip saddr 10.99.0.0/24 tcp dport 22 accept
    }

    chain forward {
        type filter hook forward priority 0; policy drop;
        ct state established,related accept
        ct state invalid drop

        # Enterprise -> DMZ: read-only historian replica
        iifname "eth_ent" oifname "eth_dmz" ip saddr 10.10.0.0/16 ip daddr 172.16.30.10 tcp dport 443 accept comment "ent-to-historian-replica"

        # Enterprise -> DMZ: remote access gateway for approved engineer subnet
        iifname "eth_ent" oifname "eth_dmz" ip saddr 10.10.8.0/24 ip daddr 172.16.30.20 tcp dport 443 accept comment "ent-to-access-gateway"

        # OT -> DMZ: historian push over OPC UA (OT-initiated)
        iifname "eth_ot" oifname "eth_dmz" ip saddr 192.168.30.20 ip daddr 172.16.30.11 tcp dport 4840 accept comment "ot-historian-push"

        # OT -> DMZ: syslog over TLS
        iifname "eth_ot" oifname "eth_dmz" ip saddr 192.168.30.0/24 ip daddr 172.16.30.40 tcp dport 6514 accept comment "ot-syslog-tls"

        # DMZ jump host -> specific OT engineering workstation
        iifname "eth_dmz" oifname "eth_ot" ip saddr 172.16.30.20 ip daddr 192.168.30.31 tcp dport 3389 accept comment "jump-to-eng-ws"

        # DMZ patch server -> enterprise upstream update server
        iifname "eth_dmz" oifname "eth_ent" ip saddr 172.16.30.30 ip daddr 10.10.5.15 tcp dport 8531 accept comment "patch-upstream"

        # Rate-limited logging of everything else, then drop
        limit rate 5/minute log prefix "idmz-drop: "
        counter drop
    }
}
```

#### Policy-as-Code Conduit Validator

Expressing zones and conduits as data enables automated review, for example in change-control pipelines. This Python script classifies proposed flows against a conduit allow-list.

```python
import ipaddress

ZONES = {
    "enterprise": ipaddress.ip_network("10.10.0.0/16"),
    "idmz":       ipaddress.ip_network("172.16.30.0/24"),
    "site_ops":   ipaddress.ip_network("192.168.30.0/24"),
    "control":    ipaddress.ip_network("192.168.10.0/24"),
    "safety":     ipaddress.ip_network("192.168.99.0/24"),
}

# (source zone, destination zone, protocol, destination port)
CONDUITS = {
    ("enterprise", "idmz", "tcp", 443),
    ("site_ops", "idmz", "tcp", 4840),
    ("idmz", "site_ops", "tcp", 3389),
    ("control", "site_ops", "tcp", 4840),
}

def zone_of(ip: str) -> str:
    addr = ipaddress.ip_address(ip)
    for name, net in ZONES.items():
        if addr in net:
            return name
    return "unknown"

def evaluate(flows):
    for src, dst, proto, port in flows:
        zs, zd = zone_of(src), zone_of(dst)
        if zs == zd:
            verdict = "INTRA-ZONE"
        elif (zs, zd, proto, port) in CONDUITS:
            verdict = "ALLOW"
        else:
            verdict = "DENY"
        print(f"{src:>15} -> {dst:<15} {proto}/{port:<5} {zs}->{zd}: {verdict}")

flows = [
    ("10.10.4.25",    "172.16.30.10",  "tcp", 443),    # IT user to historian replica
    ("10.10.4.25",    "192.168.30.20", "tcp", 3389),   # IT user straight to OT (should fail)
    ("192.168.30.20", "172.16.30.11",  "tcp", 4840),   # OT historian push to DMZ
    ("192.168.10.5",  "192.168.10.6",  "tcp", 44818),  # PLC to PLC inside cell
    ("172.16.30.12",  "192.168.10.5",  "tcp", 44818),  # DMZ host reaching controller
    ("192.168.10.5",  "192.168.99.2",  "tcp", 502),    # controller to safety zone
]

evaluate(flows)
```

**Output**

```text
     10.10.4.25 -> 172.16.30.10    tcp/443   enterprise->idmz: ALLOW
     10.10.4.25 -> 192.168.30.20   tcp/3389  enterprise->site_ops: DENY
  192.168.30.20 -> 172.16.30.11    tcp/4840  site_ops->idmz: ALLOW
   192.168.10.5 -> 192.168.10.6    tcp/44818 control->control: INTRA-ZONE
   172.16.30.12 -> 192.168.10.5    tcp/44818 idmz->control: DENY
   192.168.10.5 -> 192.168.99.2    tcp/502   control->safety: DENY
```

Intra-zone traffic is reported but not constrained here. Microsegmentation or per-port allow-lists within the zone address that gap.

### Monitoring and Validation

- **Passive network detection:** Deploy ICS-aware IDS/NDR sensors (for example, using SPAN or TAP feeds, with open-source tools such as Zeek or Suricata with ICS protocol parsers) at conduits to detect new talkers, unusual function codes, and policy violations.
- **Baselining:** Learn normal communication patterns (OT traffic is typically stable and periodic), then alert on deviations.
- **Firewall log analysis:** Review denied-traffic logs for misconfigurations and reconnaissance. Feed logs to a SIEM located in the DMZ or IT.
- **Rule hygiene:** Perform periodic reviews to remove unused rules, flag `any` rules, and verify each rule has an owner and justification.
- **Segmentation testing:** Verify with controlled, authorized tests (for example, from a test host in each zone) that blocked flows are blocked. Avoid active scanning of production controllers unless approved and tested, because some legacy devices can fault under unexpected traffic.
- **Resilience testing:** Validate behavior during firewall failover, DMZ outages, and loss of the IT link. OT production should continue without IT connectivity.

### Deployment and Migration Strategy

1. **Discover and document:** Build the asset inventory and flow matrix passively.
2. **Design target state:** Define zones, conduits, addressing, and DMZ services.
3. **Prototype:** Build the design in a lab or digital twin and test redundancy, multicast, and real-time traffic.
4. **Deploy in monitor mode:** Insert firewalls or enable logging-only rules, and compare observed flows to the matrix.
5. **Enforce progressively:** Start with the DMZ boundary, then segment by criticality (safety first, then high-value cells), using maintenance windows and rollback plans.
6. **Operationalize:** Establish change management, rule recertification, monitoring runbooks, and incident response procedures covering the IDMZ.

Retrofitting segmentation into flat brownfield networks often requires re-addressing, which can be disruptive. Where re-addressing is impractical, options include inline industrial firewalls or transparent (bridged) firewalls placed in front of cells, though capabilities vary by product.

### Common Pitfalls

- **Treating VLANs as security boundaries** without L3 enforcement or hardened trunks.
- **Overly permissive rules:** `any`-to-`any` between zones "temporarily" that become permanent.
- **Direct IT-to-OT paths** that bypass the DMZ (vendor VPNs, dual-homed engineering laptops, cellular routers).
- **Flat DMZ:** all DMZ servers able to talk to each other and to both sides.
- **Shared credentials and domains** between IT and OT, so one credential theft spans both.
- **Ignoring multicast and Layer 2 real-time protocols,** resulting in cell outages after segmentation changes.
- **Neglecting the safety zone,** or connecting safety controllers to general control networks without a reviewed conduit.
- **No monitoring at conduits,** so violations and misuse go unseen.
- **Single firewall pair management plane** shared with IT, creating a lateral path into the boundary devices.
- **Static documentation:** diagrams and rule sets that drift from reality.

**Key Points**

- Segmentation is implemented as zones and conduits (IEC 62443) and commonly mapped to the Purdue Model, with Level 3.5 as the Industrial DMZ.
- The central DMZ rule is that no session passes directly from IT to OT. Services in the DMZ broker all exchange through separate, terminated sessions.
- Combine layers: L2 hardening, L3 boundaries, stateful and protocol-aware firewalls, and optionally unidirectional gateways for high-consequence flows.
- Prefer OT-initiated outbound connections, default-deny policies, replicated data instead of live access, and brokered, MFA-protected remote access.
- Industrial protocol behavior (multicast, L2 real-time, ring redundancy) constrains where boundaries can safely be placed, so test in a lab before enforcement.
- The DMZ is itself an attack surface and needs internal segmentation, hardening, logging, and rule hygiene.
- Segmentation without monitoring and periodic validation degrades over time.

**Conclusion**

Network segmentation and DMZ design are foundational controls for secure IT/OT convergence. A zone-and-conduit methodology, mapped to Purdue levels and backed by default-deny firewalls, hardened switching, and a purpose-built Industrial DMZ, limits the blast radius of incidents while preserving the data flows that Industry 4.0 depends on. Success depends on understanding the actual communication flows, respecting the constraints of industrial protocols, validating designs in a lab, and sustaining the architecture through monitoring and disciplined change management.

**Related Topics**

- IEC 62443-3-2 zone and conduit risk assessment workflow
- Industrial firewall deep packet inspection (Modbus, OPC UA, EtherNet/IP)
- Unidirectional gateways and data diode deployment patterns
- Microsegmentation and software-defined perimeters in OT
- Secure remote access architectures and privileged access management for OT
- OT asset discovery and passive network monitoring
- Active Directory design for OT environments
- Secure IIoT and cloud connectivity patterns (MQTT/Sparkplug B, OPC UA PubSub)
- Time-Sensitive Networking (TSN) and its interaction with segmentation
- Incident response and network isolation playbooks for OT