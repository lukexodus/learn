## Purdue Model and Zone-and-Conduit Architecture


### Overview

The **Purdue Model** (Purdue Enterprise Reference Architecture, PERA) is a hierarchical reference model that organizes industrial automation and control systems (IACS) into functional levels, from physical process equipment up to enterprise business systems. The **Zone-and-Conduit model**, defined in the ISA/IEC 62443 standards series, partitions an IACS into *zones* (groups of assets sharing common security requirements) connected by *conduits* (controlled communication paths). The two are complementary:

- Purdue answers: *where does an asset sit functionally, and who should talk to whom?*
- Zone-and-Conduit answers: *how strongly must each group of assets be protected, and how is traffic between groups controlled?*

**Key Points**

- Purdue provides a functional hierarchy (Levels 0–5, plus the industry-added Level 3.5 Industrial DMZ).
- IEC 62443 provides a risk-based method for defining zones, conduits, and target Security Levels (SL-T).
- Direct communication between IT (Levels 4–5) and control (Levels 0–2) should be avoided; traffic is brokered through the Industrial DMZ.
- Zones are defined by shared security requirements, not by VLANs or IP subnets alone. Technical segmentation implements zones but does not define them.
- Purdue is a reference model, not a compliance standard. IEC 62443 is the normative framework.
- Modern architectures (IIoT, cloud, remote access, edge computing) stress the strict hierarchy, so conduits must be explicitly engineered rather than assumed.

### Historical Background

- **PERA** was developed by Theodore J. Williams and colleagues at the Purdue Laboratory for Applied Industrial Control (Purdue University) in the late 1980s and early 1990s as an enterprise reference architecture for computer-integrated manufacturing.
- **ISA-95 / IEC 62264** adopted a functional hierarchy (Levels 0–4) for integrating enterprise and control systems.
- **ISA-99, now ISA/IEC 62443**, introduced zones, conduits, and Security Levels for IACS cybersecurity.
- The network-segmentation interpretation commonly taught today (Level 5 enterprise, Level 3.5 DMZ) is an industry adaptation popularized by vendor reference architectures and guidance such as NIST SP 800-82. It is not part of the original PERA. Level 3.5 in particular is a later addition.

### The Purdue Model Levels

| Level | Name | Function | Typical Assets | Typical Protocols and Traffic |
| --- | --- | --- | --- | --- |
| 5 | Enterprise Network | Corporate-wide IT services, internet and cloud connectivity | Corporate servers, email, HQ ERP, SD-WAN | HTTPS, SMTP, SQL |
| 4 | Site Business Planning and Logistics | Production scheduling, inventory, plant-level business IT | ERP clients, MES interfaces, file servers | HTTPS, SMB, SQL |
| 3.5 | Industrial DMZ | Brokered, mediated exchange between IT and OT | Firewalls, jump hosts, historian replicas, patch and AV staging, proxies | HTTPS, SSH, RDP gateway, OPC UA, MQTT over TLS |
| 3 | Site Operations and Control | Plant-wide operations management | Historians, MES, batch servers, engineering workstations, local domain controllers | OPC UA, SQL, SMB, RDP |
| 2 | Area Supervisory Control | Supervision and operator interaction | HMIs, SCADA clients, alarm servers | EtherNet/IP, PROFINET, OPC UA, S7comm, Modbus TCP |
| 1 | Basic Control | Real-time control logic | PLCs, DCS controllers, RTUs, PACs, safety logic solvers | EtherNet/IP I/O, PROFINET RT, Modbus, DNP3, fieldbus |
| 0 | Process | Physical sensing and actuation | Sensors, actuators, drives, valves, remote I/O | 4–20 mA, HART, PROFIBUS, Foundation Fieldbus, IO-Link, Ethernet-APL |

Typical time scales (orders of magnitude, vary by plant and process): Levels 0–1 operate in microseconds to tens of milliseconds, Level 2 in hundreds of milliseconds to seconds, Level 3 in seconds to hours, and Levels 4–5 in hours to days.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 510" width="760" height="510" role="img" aria-labelledby="purdue-title">
<title id="purdue-title">Purdue Reference Architecture Levels (svg_diagram)</title>
<rect width="760" height="510" fill="#ffffff" />
<text x="380" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Purdue Reference Architecture Levels (svg_diagram)</text>
<rect x="40" y="50" width="520" height="56" rx="6" fill="#dbeafe" stroke="#1e40af" />
<text x="56" y="72" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Level 5: Enterprise Network</text>
<text x="56" y="92" font-family="Arial, sans-serif" font-size="11" fill="#111111">Corporate IT, email, cloud connectivity, internet edge</text>
<rect x="40" y="114" width="520" height="56" rx="6" fill="#dbeafe" stroke="#1e40af" />
<text x="56" y="136" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Level 4: Site Business Planning and Logistics</text>
<text x="56" y="156" font-family="Arial, sans-serif" font-size="11" fill="#111111">ERP clients, scheduling, inventory, file servers</text>
<rect x="40" y="178" width="520" height="56" rx="6" fill="#fde68a" stroke="#92400e" stroke-width="2" />
<text x="56" y="200" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Level 3.5: Industrial DMZ</text>
<text x="56" y="220" font-family="Arial, sans-serif" font-size="11" fill="#111111">Firewalls, jump hosts, historian replica, patch staging, brokers</text>
<rect x="40" y="242" width="520" height="56" rx="6" fill="#dcfce7" stroke="#166534" />
<text x="56" y="264" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Level 3: Site Operations and Control</text>
<text x="56" y="284" font-family="Arial, sans-serif" font-size="11" fill="#111111">Historian, MES, engineering workstations, local directory</text>
<rect x="40" y="306" width="520" height="56" rx="6" fill="#dcfce7" stroke="#166534" />
<text x="56" y="328" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Level 2: Area Supervisory Control</text>
<text x="56" y="348" font-family="Arial, sans-serif" font-size="11" fill="#111111">HMI, SCADA clients, alarm servers</text>
<rect x="40" y="370" width="520" height="56" rx="6" fill="#dcfce7" stroke="#166534" />
<text x="56" y="392" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Level 1: Basic Control</text>
<text x="56" y="412" font-family="Arial, sans-serif" font-size="11" fill="#111111">PLC, DCS controllers, RTU, safety logic solvers</text>
<rect x="40" y="434" width="520" height="56" rx="6" fill="#dcfce7" stroke="#166534" />
<text x="56" y="456" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Level 0: Process</text>
<text x="56" y="476" font-family="Arial, sans-serif" font-size="11" fill="#111111">Sensors, actuators, drives, valves, remote I/O</text>
<rect x="590" y="50" width="150" height="120" rx="6" fill="#eff6ff" stroke="#1e40af" stroke-dasharray="5,3" />
<text x="665" y="105" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Enterprise IT</text>
<text x="665" y="125" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Levels 5 and 4</text>
<rect x="590" y="178" width="150" height="56" rx="6" fill="#fffbeb" stroke="#92400e" stroke-dasharray="5,3" />
<text x="665" y="203" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Boundary</text>
<text x="665" y="221" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Level 3.5</text>
<rect x="590" y="242" width="150" height="248" rx="6" fill="#f0fdf4" stroke="#166534" stroke-dasharray="5,3" />
<text x="665" y="356" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">OT / IACS</text>
<text x="665" y="376" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Levels 3 to 0</text>
</svg>

### Communication Principles of the Purdue Model

- **Hierarchical flow:** Communication should occur between adjacent levels, and traffic crossing multiple levels should pass through an explicit, controlled intermediary.
- **No direct IT-to-control paths:** Level 4–5 systems must not initiate sessions to Level 0–2 devices. Data exchange is brokered through Level 3.5.
- **Determinism increases downward:** Lower levels carry real-time, cyclic, availability-critical traffic, while upper levels carry transactional, latency-tolerant traffic.
- **Trust increases downward in criticality:** Compromise of a lower level has physical, safety, or environmental consequences, so lower levels receive stricter control.
- **Initiate from the more trusted side:** Where possible, sessions through a boundary are initiated from the inner (more critical) side, so inbound connections to critical zones are minimized.

### Industrial DMZ (Level 3.5)

The Industrial DMZ (IDMZ) is a network segment between the enterprise (IT) and site operations (OT) networks. Its purpose is to ensure no traffic flows directly between the two sides.

**Typical IDMZ services**

- Historian replica (or mirror) that enterprise users query instead of the primary historian
- Jump host or remote-access gateway with multi-factor authentication, session recording, and brokered RDP/SSH
- Patch, antivirus-signature, and software staging servers
- File-transfer or "sneaker-net" replacement services with malware scanning
- Reverse proxies, protocol brokers (e.g., MQTT broker, OPC UA aggregator), and read-only web portals
- Network time and DNS relays, and log forwarders to a security monitoring platform

**Design patterns**

- **Dual-firewall (preferred for high assurance):** An outer firewall faces IT and an inner firewall faces OT, ideally from different vendors, with the DMZ between them.
- **Single multi-interface firewall:** One firewall with three or more security zones. This is simpler and cheaper, but a single failure or misconfiguration affects both boundaries.
- **Unidirectional gateway (data diode):** Hardware-enforced one-way transfer for outbound-only data replication (OT to IT), used where the consequence of compromise is severe.

**Hardening rules**

- Default-deny in both directions, with explicit allow-lists per source, destination, and service.
- No protocol traverses the DMZ end to end. Sessions terminate in the DMZ and a new session is established on the other side.
- Domain isolation: do not trust the corporate directory inside OT. Use a separate OT directory or local accounts with documented lifecycle control.
- Centralized logging of all DMZ firewall and jump-host events.

### Safety Systems Placement

Safety Instrumented Systems (SIS), governed functionally by IEC 61511 / IEC 61508 and cybersecurity-wise by IEC 62443, perform protective functions such as emergency shutdown. Although logic solvers sit functionally near Level 1, best practice is to place them in a **dedicated zone** with a tightly restricted conduit to the basic control zone. Attacks such as TRITON/TRISIS (2017), which targeted a safety controller at a petrochemical facility, demonstrated why SIS needs a stronger security target than the basic control zone it protects.

### Zone-and-Conduit Architecture

#### Definitions

- **Zone:** A grouping of logical or physical assets that share common security requirements. Zones may be physical (a cabinet or building) or logical (all HMIs across a site), and they may be nested in subzones.
- **Conduit:** A logical grouping of communication channels connecting two or more zones that share common security requirements. A conduit can include cables, switches, firewalls, VPN tunnels, and protocol brokers. Communication between zones occurs only through conduits.
- **System under consideration (SUC):** The IACS scope being analyzed, including all zones and conduits, defined at the start of the process.
- **Trusted vs. untrusted conduit:** A conduit that traverses an untrusted network, such as the internet or a carrier WAN, must be protected end to end (e.g., IPsec/TLS tunnels with authentication) so the channel itself meets the required security level.

#### Security Levels

IEC 62443 uses Security Levels (SL 0–4) to express protection against increasingly capable adversaries:

| SL | Protection Against |
| --- | --- |
| 0 | No specific requirements |
| 1 | Casual or coincidental violation |
| 2 | Intentional violation using simple means, low resources, generic skills, low motivation |
| 3 | Intentional violation using sophisticated means, moderate resources, IACS-specific skills, moderate motivation |
| 4 | Intentional violation using sophisticated means, extended resources, IACS-specific skills, high motivation |

Three SL notions are used:

- **SL-T (Target):** The security level a zone or conduit is required to achieve, derived from risk assessment.
- **SL-C (Capability):** The level a component or system can provide when configured correctly.
- **SL-A (Achieved):** The level actually achieved in the deployed system.

The goal is $\text{SL-A} \ge \text{SL-T}$, supported by components with $\text{SL-C} \ge \text{SL-T}$.

#### Foundational Requirements

IEC 62443-3-3 organizes system requirements under seven Foundational Requirements (FRs), and SLs are assessed per FR as a vector:

| FR | Name |
| --- | --- |
| FR 1 | Identification and authentication control (IAC) |
| FR 2 | Use control (UC) |
| FR 3 | System integrity (SI) |
| FR 4 | Data confidentiality (DC) |
| FR 5 | Restricted data flow (RDF) |
| FR 6 | Timely response to events (TRE) |
| FR 7 | Resource availability (RA) |

FR 5 is the direct counterpart of zones and conduits. It includes network segmentation (SR 5.1) and zone boundary protection (SR 5.2).

#### Zone and Conduit Design Process

IEC 62443-3-2 (security risk assessment for system design) defines a workflow of Zone and Conduit Requirements (ZCR):

```mermaid
flowchart TD
    A["ZCR 1: Identify System under Consideration"] --> B["ZCR 2: Initial high-level cybersecurity risk assessment"]
    B --> C["ZCR 3: Partition SUC into zones and conduits"]
    C --> D{"ZCR 4: Initial risk exceeds tolerable risk?"}
    D -- "No" --> G["ZCR 6: Document requirements"]
    D -- "Yes" --> E["ZCR 5: Detailed cybersecurity risk assessment"]
    E --> F["Select countermeasures and set SL-T per zone and conduit"]
    F --> G
    G --> H["ZCR 7: Asset owner approval"]
```

#### Partitioning Criteria

Typical grounds for placing assets in separate zones:

- **Criticality and consequence of compromise:** Safety, environmental, financial, and production impact
- **Function:** Safety systems, basic control, supervisory, operations management, DMZ
- **Physical location:** Plant areas, remote sites, substations
- **Ownership and responsibility:** Vendor-managed packages, third-party skids, contractor equipment
- **Access requirements:** Who and what needs access (remote vendors, operators, engineers)
- **Technology and lifecycle:** Legacy unpatchable assets, wireless segments, cloud-connected edge devices
- **Connectivity:** Assets that only talk locally versus those with external dependencies

#### Conduit Design

A conduit specification should state:

- Connected zones and the direction(s) of permitted flows
- Allowed protocols, ports, and, where supported, protocol function codes (e.g., allow Modbus read functions only; behavior depends on firewall capabilities and vendor implementation)
- Authentication, encryption, and integrity mechanisms
- Enforcement points (firewall, unidirectional gateway, protocol broker, managed switch ACLs)
- Monitoring and logging requirements (passive IDS, flow logs, DPI of industrial protocols)
- Availability needs (redundant firewalls, bypass behavior on failure)

### Mapping Purdue to Zones and Conduits

Purdue levels are a convenient first-pass starting point for zoning, but zones are refined by risk. A single Purdue level may contain several zones (e.g., separate zones for each production line, or a separate zone for safety), and one zone can span adjacent levels.

```mermaid
flowchart TB
    subgraph ENT["Zone: Enterprise IT (Levels 5-4)"]
        ERP["ERP / MES Interface"]
        EAD["Corporate Directory"]
    end
    subgraph DMZ["Zone: Industrial DMZ (Level 3.5)"]
        JMP["Jump Host / Remote Access Gateway"]
        HISTR["Historian Replica"]
        PATCH["Patch and AV Staging"]
    end
    subgraph OPS["Zone: Site Operations (Level 3)"]
        HIST["Primary Historian"]
        ENG["Engineering Workstation"]
        OPSAD["Local Domain Controller"]
    end
    subgraph CTL["Zone: Area and Basic Control (Levels 2-1)"]
        HMI["HMI / SCADA Client"]
        PLC["PLC / DCS Controller"]
    end
    subgraph SAF["Zone: Safety Instrumented System"]
        SIS["Safety Logic Solver"]
    end
    ENT -- "C1: HTTPS, read-only" --> DMZ
    DMZ -- "C2: brokered RDP and OPC UA" --> OPS
    OPS -- "C3: OPC UA, EtherNet/IP" --> CTL
    CTL -- "C4: restricted hardwired or filtered link" --> SAF
```

### Worked Example: Chemical Batch Plant

**Example**

A mid-sized batch plant has an enterprise ERP, a site historian and MES, operator HMIs, PLC-based control, and a separate SIS. The asset owner partitions the system under consideration into zones and assigns target Security Levels from the risk assessment.

**Zone register**

| Zone | Purdue Level | Contents | SL-T |
| --- | --- | --- | --- |
| Enterprise | 5–4 | ERP, corporate AD, email | 1 |
| IDMZ | 3.5 | Jump host, historian replica, patch staging | 3 |
| SiteOps | 3 | Historian, MES, engineering workstations | 2 |
| AreaControl | 2 | HMIs, SCADA clients | 2 |
| BasicControl | 1 | PLCs, remote I/O | 3 |
| SIS | 1 (separate) | Safety logic solver | 4 |

**Conduit register**

| Conduit | Between | Permitted Flows | Controls |
| --- | --- | --- | --- |
| C1 | Enterprise ↔ IDMZ | HTTPS to historian replica (read-only) | Firewall, TLS, service accounts, logging |
| C2 | IDMZ ↔ SiteOps | RDP via jump host (MFA), OPC UA outbound from SiteOps | Inner firewall, session recording |
| C3 | SiteOps ↔ AreaControl | OPC UA, EtherNet/IP explicit | Industrial firewall, DPI, IDS |
| C4 | AreaControl ↔ BasicControl | EtherNet/IP I/O, tags | Managed switches, port security |
| C5 | BasicControl ↔ SIS | Minimal read-only status, or hardwired | Hardware-enforced where possible |

**Illustrative IDMZ firewall policy** (nftables syntax; interface names and addresses are examples only):

```nft
table inet idmz {
  chain forward {
    type filter hook forward priority 0; policy drop;
    ct state established,related accept

    # C1-1: ERP/MES server (Enterprise) -> historian replica (DMZ), HTTPS only
    iifname "eth_ent" oifname "eth_dmz" ip saddr 10.10.4.20 ip daddr 10.30.35.10 tcp dport 443 accept

    # C2-1: Jump host (DMZ) -> engineering workstation (SiteOps), RDP only
    iifname "eth_dmz" oifname "eth_ops" ip saddr 10.30.35.20 ip daddr 10.30.3.30 tcp dport 3389 accept

    # C2-2: Primary historian (SiteOps) -> historian replica (DMZ), OPC UA, initiated from the inner side
    iifname "eth_ops" oifname "eth_dmz" ip saddr 10.30.3.10 ip daddr 10.30.35.10 tcp dport 4840 accept

    # Everything else, including any direct Enterprise -> SiteOps flow, is logged and dropped
    log prefix "IDMZ-DROP " limit rate 10/second
  }
}
```

**Policy validation script**

A zone-and-conduit register can be maintained as data and checked automatically. The rule used here, that a conduit's capability must meet the highest SL-T of its endpoints and that conduits should not skip Purdue levels, is a simplified policy for illustration. IEC 62443 allows conduit-specific targets derived from risk assessment.

```python
from dataclasses import dataclass

@dataclass(frozen=True)
class Zone:
    name: str
    purdue_level: float
    sl_t: int

@dataclass(frozen=True)
class Conduit:
    name: str
    a: str
    b: str
    sl_c: int
    allowed: tuple

zones = {z.name: z for z in [
    Zone("Enterprise", 5, 1),
    Zone("Business", 4, 1),
    Zone("IDMZ", 3.5, 3),
    Zone("SiteOps", 3, 2),
    Zone("AreaControl", 2, 2),
    Zone("BasicControl", 1, 3),
    Zone("SIS", 1, 4),
]}

conduits = [
    Conduit("C1", "Business", "IDMZ", 3, ("tcp/443",)),
    Conduit("C2", "IDMZ", "SiteOps", 3, ("tcp/4840", "tcp/3389")),
    Conduit("C3", "SiteOps", "AreaControl", 2, ("tcp/4840",)),
    Conduit("C4", "AreaControl", "BasicControl", 3, ("tcp/44818",)),
    Conduit("C5", "Business", "BasicControl", 2, ("tcp/502",)),  # deliberate violation
]

def check(zones, conduits):
    findings = []
    for c in conduits:
        za, zb = zones[c.a], zones[c.b]
        required = max(za.sl_t, zb.sl_t)
        if c.sl_c < required:
            findings.append(f"{c.name}: SL-C {c.sl_c} < required SL-T {required}")
        if abs(za.purdue_level - zb.purdue_level) > 1:
            findings.append(
                f"{c.name}: skips Purdue levels ({za.purdue_level} -> {zb.purdue_level})"
            )
    return findings

for f in check(zones, conduits):
    print(f)
```

**Output**

```text
C5: SL-C 2 < required SL-T 3
C5: skips Purdue levels (4 -> 1)
```

Conduit C5 is flagged on two counts. It connects the business network directly to the basic control zone, and its capability is below the target of the more critical endpoint. The remedy is to remove it and route the required data through the IDMZ and SiteOps conduits.

### Quantitative Perspective

#### Risk and Tolerable Risk

Risk is commonly expressed as the product of likelihood and impact:

$$R = L \times I$$

Countermeasures reduce likelihood (and sometimes impact). The design objective for each zone or conduit is that residual risk does not exceed the tolerable risk set by the asset owner:

$$R_{res} = L_{res} \times I \le R_{tol}$$

The SL-T assigned to a zone is the security level whose countermeasure set brings $R_{res}$ within $R_{tol}$.

#### Security Level Vector Compliance

Because SLs are assessed per Foundational Requirement, achieved and target levels are vectors:

$$\mathbf{SL\text{-}T} = (SL_1, SL_2, \dots, SL_7), \qquad \text{compliant} \iff SL\text{-}A_i \ge SL\text{-}T_i \;\; \forall i \in \{1,\dots,7\}$$

#### Segmentation and Reachable Pairs

In a flat network of $n$ hosts, the number of possible host-to-host communication pairs is

$$\binom{n}{2} = \frac{n(n-1)}{2}$$

If the network is split into $k$ equal zones and only intra-zone traffic is allowed (ignoring the pairs that conduits explicitly permit), the reachable pairs become

$$k \cdot \binom{n/k}{2}$$

For $n = 300$ and $k = 6$: the flat network has $44{,}850$ pairs and the segmented network has $6 \times 1{,}225 = 7{,}350$ pairs, a reduction to roughly $1/k$. Conduit-permitted flows add back a controlled, auditable subset.

#### Defense in Depth

If an attacker must defeat $m$ independent barriers with success probabilities $p_i$, the chance of traversing all of them is

$$P = \prod_{i=1}^{m} p_i$$

[Inference] In practice barriers are rarely independent (shared credentials, common firmware flaws, flat management networks), so this product is an upper-level idealization and real-world risk reduction is smaller.

#### Latency Budget

When a conduit sits inside a time-sensitive loop, the added device latency must fit within the application's tolerance. With per-hop propagation and processing latencies $L_{prop,i}$ and $L_{proc,i}$ and a fraction $\alpha$ of the control cycle $T_c$ allotted to the network:

$$\sum_{i=1}^{h}\left(L_{prop,i} + L_{proc,i}\right) \le \alpha \, T_c$$

This is why deterministic Level 0–2 traffic is normally kept inside a zone, with filtering applied at zone boundaries rather than in the loop.

### Design Considerations for Implementation

- **Redundancy:** Level 1–2 topologies commonly use ring or parallel redundancy, such as DLR (EtherNet/IP), MRP (PROFINET), PRP/HSR (IEC 62439-3), and vendor protocols such as REP. Boundary devices need high-availability pairs where outage is unacceptable.
- **Layer 2 vs Layer 3 boundaries:** Many industrial protocols (e.g., PROFINET DCP and RT) rely on Layer 2 multicast or broadcast, so zone boundaries between Layer 2 domains need careful handling.
- **Protocol-aware inspection:** Deep packet inspection for Modbus, EtherNet/IP/CIP, S7comm, DNP3, and OPC UA can enforce function-code and object-level policy. Capabilities and behavior vary by vendor and firmware version.
- **Passive monitoring:** Network TAPs or SPAN ports feeding an OT-aware IDS provide visibility without affecting control traffic.
- **Asset inventory and baselining:** Zone policy depends on a current asset and flow inventory. Allow-lists should come from observed, validated communication matrices.
- **Remote access:** Vendor and engineer access terminates in the IDMZ with MFA, time-boxed approval, and session recording.
- **Wireless and mobile devices:** Treat each wireless network as its own zone and its radio link as an untrusted conduit unless protected end to end.

### Limitations and Modern Adaptations

- **Strict hierarchy is idealized:** IIoT sensors, smart drives, and edge gateways may talk directly to cloud services, bypassing intermediate levels. Each such path must be modeled as a conduit with its own controls.
- **Cloud and edge computing:** Cloud analytics and remote operations extend zones beyond the plant. Common patterns include an edge gateway in or near the IDMZ publishing outbound-only over TLS, MQTT with Sparkplug B through a DMZ broker, or OPC UA PubSub, with unidirectional gateways for the highest-consequence processes.
- **Convergence of levels:** Modern PLCs host web servers, OPC UA servers, and database connectors, and virtualized platforms can host Level 2 and Level 3 functions on shared infrastructure. Zone boundaries then fall inside shared hardware and require hypervisor-level segmentation.
- **Zero trust alignment:** Zone-and-conduit and zero trust are compatible. Zones supply the micro-segmentation unit and conduits enforce least-privilege, authenticated flows, but zero trust adds continuous verification of identity and device posture.
- **Remote and third-party access:** Pandemic-era remote operations and vendor-managed equipment increased reliance on brokered access, which must be designed as explicit conduits.
- **Not a compliance checklist:** Purdue alignment alone does not demonstrate security. A flat network labeled with Purdue levels fails the intent of the model.

### Common Pitfalls

- Treating a VLAN or subnet as a zone without defining shared security requirements and SL-T.
- Allowing "temporary" firewall rules that bypass the IDMZ (e.g., direct RDP from IT to an HMI).
- Placing the SIS in the same zone and domain as general control assets.
- Joining OT servers to the corporate Active Directory domain, which creates a hidden conduit.
- Leaving dual-homed engineering laptops or historians that straddle IT and OT networks.
- Defining conduits at the firewall only, ignoring management networks, serial links, USB/removable media, and wireless paths.
- Omitting logging and monitoring, so conduits cannot be audited.
- Case-based lessons: the 2015 Ukrainian power-grid attack involved remote access to operator systems through the corporate-to-OT path, and the 2021 Colonial Pipeline incident began with ransomware on IT systems, after which the operator halted pipeline operations as a precaution. Both illustrate the importance of boundary design and the ability to isolate IT from OT.

### Standards and References

- ISA/IEC 62443-1-1 (concepts and models), 62443-2-1 (asset owner security program), 62443-3-2 (security risk assessment for system design), 62443-3-3 (system security requirements and security levels), 62443-4-2 (component technical requirements)
- ISA-95 / IEC 62264 (enterprise-control system integration)
- NIST SP 800-82 Rev. 3, *Guide to Operational Technology (OT) Security*
- IEC 61511 / IEC 61508 (functional safety)
- NERC CIP-005 (electronic security perimeters, for the electric sector)
- Vendor reference architectures such as the Cisco/Rockwell Converged Plantwide Ethernet (CPwE) design guides. Note that their "zone" terminology (e.g., cell/area zone) differs from the IEC 62443 definition of a zone.

**Conclusion**

The Purdue Model gives a shared vocabulary and a layered functional map of an industrial enterprise. Its most lasting contribution to security is the principle that IT and control networks should be separated by a mediated boundary, now realized as the Industrial DMZ. The Zone-and-Conduit model turns that principle into an engineering process: group assets by shared security requirements, assign target Security Levels from risk, and control every inter-zone communication path as a documented conduit. Used together, with Purdue as the starting topology and IEC 62443 as the risk-driven refinement, they let designers build segmented, auditable, and maintainable industrial networks. They also give a framework for adapting to IIoT, cloud, and remote-access requirements without abandoning the discipline of controlled boundaries.

**Related Topics**

- IEC 62443 Security Levels and Foundational Requirements in depth
- Industrial DMZ reference designs and unidirectional gateways
- OT network segmentation with VLANs, private VLANs, and industrial firewalls
- Secure remote access and jump host architecture for OT
- Industrial protocol security (OPC UA security modes, CIP Security, Modbus/DNP3 hardening)
- OT network monitoring and anomaly detection
- Redundant industrial network topologies (DLR, MRP, PRP/HSR)
- IIoT and cloud connectivity patterns (MQTT/Sparkplug B, OPC UA PubSub)
- Zero trust and micro-segmentation for OT
- Functional safety and cybersecurity co-engineering (IEC 61511 and IEC 62443)