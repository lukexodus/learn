## Purdue Enterprise Reference Architecture


### Overview

The **Purdue Enterprise Reference Architecture (PERA)** is an enterprise-wide reference architecture for computer-integrated manufacturing, developed at Purdue University's Laboratory for Applied Industrial Control in the late 1980s and early 1990s (principally by Theodore J. Williams and colleagues). Its functional hierarchy, widely called the **Purdue Model** or **Purdue Model for Control Hierarchy**, divides an industrial enterprise into levels from physical process equipment (Level 0) up to enterprise business systems (Levels 4 and 5). Today it is the common vocabulary for describing where industrial control systems sit, what they talk to, and where network security boundaries belong.

Terms used throughout:

- **OT (Operational Technology)**: hardware and software that monitors or controls physical processes (PLCs, DCS, SCADA, drives, sensors).
- **IT (Information Technology)**: enterprise computing, such as ERP, e-mail, and business applications.
- **ICS / IACS**: Industrial Control System and Industrial Automation and Control System.
- **Zone / conduit (IEC 62443)**: a *zone* is a grouping of assets with common security requirements, and a *conduit* is a controlled communication path between zones.
- **IDMZ**: the Industrial Demilitarized Zone, a buffer network between enterprise IT and the operations network, commonly drawn as "Level 3.5".

### Origins and Relationship to Other Models

| Framework | Role | Relationship to Purdue levels |
| --- | --- | --- |
| PERA / Purdue Model | Enterprise reference architecture and functional hierarchy | Source of the level numbering |
| ISA-95 / IEC 62264 | Enterprise-control system integration, functional hierarchy and models of manufacturing operations management | Adopts a closely related level hierarchy (Levels 0 to 4) for activity and information models |
| ISA/IEC 62443 | Industrial cybersecurity standard series | Provides the zone and conduit model, security levels, and requirements. It treats the Purdue levels as an aid, not a mandate |
| NIST SP 800-82 | Guide to OT security | Uses Purdue-style layering in its reference architectures. [Unverified: figure details vary by revision] |
| RAMI 4.0 | Industry 4.0 reference model | Its hierarchy axis borrows from IEC 62264 and extends it with product and connected-world levels |
| NAMUR Open Architecture (NOA) | Process-industry architecture for monitoring and optimization data flows | A response to the limits of strict hierarchy (see below) |

The level numbers should be read as a logical aid. The original PERA is broader than the network layering it is usually reduced to, and the Industrial DMZ at Level 3.5 was added later by industry practice and vendor reference designs, not by the original model.

### The Level Model

| Level | Name | Typical assets | Typical time scale (indicative) |
| --- | --- | --- | --- |
| 5 | Enterprise network | Corporate data centers, enterprise applications, cloud connectivity | Business cycles |
| 4 | Site business planning and logistics | ERP, production scheduling, supply chain, business LAN | Days to months |
| 3.5 | Industrial DMZ (IDMZ) | Historian replica, remote access gateway, patch and antivirus staging, protocol brokers | Brokered services |
| 3 | Site operations and control | MES, historians, batch management, engineering workstations, OT directory services | Minutes to days |
| 2 | Area supervisory control | HMIs, SCADA servers, alarm management, supervisory control | Seconds to minutes |
| 1 | Basic control | PLCs, DCS controllers, RTUs, safety controllers | Milliseconds to seconds |
| 0 | Process | Sensors, actuators, drives, valves, field instruments | Real time |

Levels 4 and 5 are often treated as a single enterprise tier. Safety instrumented systems commonly sit in their own zone alongside Levels 1 and 0, with controlled connections to the basic control layer.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 430" width="800" height="430" role="img">
<title>Purdue reference levels with industrial DMZ (svg_diagram)</title>
<rect x="0" y="0" width="800" height="430" fill="#ffffff" />
<text x="400" y="24" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#111111">Purdue Reference Levels with Industrial DMZ (svg_diagram)</text>
<rect x="40" y="44" width="720" height="38" fill="#bfdbfe" stroke="#2563eb" />
<rect x="40" y="88" width="720" height="38" fill="#bfdbfe" stroke="#2563eb" />
<rect x="40" y="134" width="720" height="4" fill="#dc2626" />
<rect x="40" y="144" width="720" height="38" fill="#fde68a" stroke="#d97706" />
<rect x="40" y="190" width="720" height="4" fill="#dc2626" />
<rect x="40" y="200" width="720" height="38" fill="#bbf7d0" stroke="#16a34a" />
<rect x="40" y="244" width="720" height="38" fill="#a7f3d0" stroke="#059669" />
<rect x="40" y="288" width="720" height="38" fill="#e9d5ff" stroke="#7c3aed" />
<rect x="40" y="332" width="720" height="38" fill="#fbcfe8" stroke="#db2777" />
<g font-family="sans-serif" font-size="12" font-weight="bold" fill="#111111">
<text x="52" y="68">Level 5 Enterprise Network</text>
<text x="52" y="112">Level 4 Site Business Planning</text>
<text x="52" y="168">Level 3.5 Industrial DMZ</text>
<text x="52" y="224">Level 3 Site Operations</text>
<text x="52" y="268">Level 2 Area Supervisory Control</text>
<text x="52" y="312">Level 1 Basic Control</text>
<text x="52" y="356">Level 0 Process</text>
</g>
<g font-family="sans-serif" font-size="11" fill="#111111">
<text x="300" y="68">Corporate IT, data centers, cloud connectivity</text>
<text x="300" y="112">ERP, scheduling, logistics, business LAN</text>
<text x="300" y="168">Historian replica, remote access, patch staging</text>
<text x="300" y="224">MES, historians, batch, engineering, OT directory</text>
<text x="300" y="268">HMI, SCADA servers, alarm management</text>
<text x="300" y="312">PLC, DCS controllers, RTU, safety controllers</text>
<text x="300" y="356">Sensors, actuators, drives, field devices</text>
</g>
<g font-family="sans-serif" font-size="11" fill="#374151" text-anchor="end">
<text x="748" y="68">business cycles</text>
<text x="748" y="112">days to months</text>
<text x="748" y="168">brokered services</text>
<text x="748" y="224">minutes to days</text>
<text x="748" y="268">seconds to minutes</text>
<text x="748" y="312">milliseconds to seconds</text>
<text x="748" y="356">real time</text>
</g>
<text x="40" y="392" font-family="sans-serif" font-size="11" fill="#111111">Safety instrumented systems typically form a separate zone alongside Levels 1 and 0.</text>
<rect x="40" y="406" width="30" height="4" fill="#dc2626" />
<text x="80" y="411" font-family="sans-serif" font-size="11" fill="#111111">Firewall or policy enforcement point protecting a conduit</text>
</svg>

### The Industrial DMZ (Level 3.5)

The IDMZ is a buffer network that prevents direct sessions between the enterprise and the operations network. Its core principle is **brokered communication**: a connection from one side terminates in the IDMZ, and a separate connection is initiated toward the other side. No end-to-end session spans the boundary.

Typical IDMZ services:

- **Historian replica or data broker**: enterprise users query a copy of process data and never touch the production historian.
- **Remote access gateway and jump hosts**: multi-factor authentication, role-based access, time-limited approval, and session recording for vendors and engineers.
- **Patch and antivirus staging**: updates are downloaded, scanned, and approved in the IDMZ before being pulled into site operations.
- **Protocol gateways and reverse proxies**: OPC UA aggregators, MQTT brokers, and web proxies that expose limited, authenticated interfaces.
- **File transfer staging**: malware scanning and content inspection for engineering files and reports.
- **Time, name, and log relays**: NTP and DNS relays, plus log collectors forwarding to a security monitoring platform.

Design rules:

- IDMZ hosts should not be members of the enterprise directory domain, and no host should be dual-homed across the boundary.
- No traffic is routed through the IDMZ. Services in it terminate and re-originate connections.
- Firewalls on both sides use default-deny rules with explicit allow entries per service and direction.
- Where data must flow only from OT to IT, a hardware-enforced unidirectional gateway (data diode) can replace or supplement a firewall. This is a common choice for high-consequence environments.

```mermaid
flowchart TD
    subgraph ENT["Enterprise Zone: Levels 5 and 4"]
        ERP["ERP and business systems"]
        ITS["IT services and identity provider"]
    end
    FW1{{"Firewall pair: enterprise to IDMZ"}}
    subgraph IDMZ["Industrial DMZ: Level 3.5"]
        REPL["Historian replica and data broker"]
        JUMP["Remote access gateway and jump host"]
        PATCH["Patch and antivirus staging"]
    end
    FW2{{"Firewall pair: IDMZ to site operations"}}
    subgraph SITE["Site Operations: Level 3"]
        MES["MES and batch"]
        HIST["Production historian"]
        EWS["Engineering workstations"]
    end
    FW3{{"Cell and area firewall"}}
    subgraph CELL["Cell and Area Zone: Levels 2, 1, 0"]
        SCADA["SCADA and HMI"]
        PLC["PLC and DCS controllers"]
        IO["Sensors, actuators, drives"]
    end
    ERP -->|"queries over HTTPS"| FW1
    ITS --> FW1
    FW1 --> REPL
    FW1 --> JUMP
    REPL --> FW2
    JUMP --> FW2
    PATCH --> FW2
    FW2 --> MES
    FW2 --> HIST
    FW2 --> EWS
    HIST --> FW3
    FW3 --> SCADA
    SCADA --> PLC
    PLC --> IO
```

### Communication Rules and Conduit Policy

The foundational rule is that communication follows adjacent levels, and anything that skips a level needs an explicit exception with compensating controls. A representative policy for conduits:

| From | To | Typical allowed services | Notes |
| --- | --- | --- | --- |
| Enterprise (5, 4) | IDMZ (3.5) | HTTPS to replica and proxy services, MFA-protected remote access | Never to Level 3 or below directly |
| IDMZ (3.5) | Site operations (3) | Brokered remote sessions to named targets, patch pulls, replication from site systems | Initiated per approved purpose. Prefer pull from inside over push from outside |
| Site operations (3) | Supervisory (2) | OPC UA, historian collection, SCADA data, batch and recipe download | Authenticated and encrypted where supported |
| Supervisory (2) | Basic control (1) | Vendor control protocols (for example CIP, PROFINET, Modbus/TCP), OPC UA | Often inside one Layer 2 cell or behind an industrial firewall |
| Basic control (1) | Process (0) | Fieldbus and I/O protocols (for example PROFINET, EtherCAT, HART, IO-Link) | Real-time cyclic traffic usually kept inside the cell |
| Any lower level | Any higher level beyond the adjacent one | Exceptions only | Document, compensate, and review |

Protocols commonly seen by tier (indicative, varies by vendor and plant):

- **Levels 0 and 1**: IO-Link, HART, PROFIBUS, PROFINET, EtherNet/IP with CIP, EtherCAT, Modbus.
- **Levels 1 and 2**: OPC UA, EtherNet/IP, PROFINET, Modbus/TCP, DNP3, and IEC 61850 in electric substations.
- **Levels 2 and 3**: OPC UA, historian interfaces, SQL, and legacy OPC Classic (DCOM-based) where still present.
- **Levels 3 to 4**: REST and web services, MQTT, AMQP, SQL, and ISA-95 messaging such as B2MML.

#### Secure Remote Access Through the IDMZ

```mermaid
sequenceDiagram
    participant U as Remote engineer
    participant G as Remote access gateway at L3.5
    participant I as Identity provider with MFA
    participant J as Jump host at L3.5
    participant F as Firewall IDMZ to L3
    participant T as Engineering workstation at L3
    U->>G: HTTPS connection request
    G->>I: Authenticate with multi-factor
    I-->>G: Assertion and role
    G->>J: Open brokered session for approved target
    J->>F: RDP or SSH to named workstation
    F->>T: Permitted by conduit policy
    T-->>U: Screen stream relayed by broker and recorded
    Note over J,T: Time-limited approval, session recording, no file transfer by default
```

### Mapping Levels to IEC 62443 Zones and Conduits

IEC 62443 does not require Purdue levels. It asks the asset owner to partition the system into zones by risk, define conduits between them, and assign each zone a target security level. Relevant parts:

- **62443-2-1**: security management program for asset owners.
- **62443-3-2**: security risk assessment and system design, including zone and conduit partitioning.
- **62443-3-3**: system security requirements and security levels.
- **62443-4-1 and 62443-4-2**: secure product development lifecycle and technical component requirements.

Security level targets (SL-T) from 1 to 4 reflect increasing threat capability, from casual or coincidental violation up to sophisticated attackers with extended resources and ICS-specific skills. Capability (SL-C) and achieved (SL-A) levels are compared against the target. The seven **foundational requirements** are identification and authentication control, use control, system integrity, data confidentiality, restricted data flow, timely response to events, and resource availability.

In practice, Purdue levels are a starting taxonomy and zones are finer. A site may have several cell or area zones under Levels 1 and 2, a dedicated zone for safety systems, and a separate zone for third-party packaged machinery. A zone and conduit register captures this decision:

```yaml
# Illustrative register. Security-level targets are examples, not recommendations.
zones:
  - id: Z-ENT
    name: Enterprise
    purdue_levels: [5, 4]
    sl_t: 2
  - id: Z-IDMZ
    name: Industrial DMZ
    purdue_levels: [3.5]
    sl_t: 3
  - id: Z-SITE
    name: Site operations
    purdue_levels: [3]
    sl_t: 3
  - id: Z-CELL-L1
    name: Packaging line 1 cell
    purdue_levels: [2, 1, 0]
    sl_t: 3
  - id: Z-SIS-L1
    name: Line 1 safety system
    purdue_levels: [1, 0]
    sl_t: 3
conduits:
  - id: C-ENT-IDMZ
    from: Z-ENT
    to: Z-IDMZ
    allow:
      - {service: https, direction: ent_to_idmz, purpose: historian replica queries}
      - {service: https, direction: ent_to_idmz, purpose: MFA remote access portal}
  - id: C-IDMZ-SITE
    from: Z-IDMZ
    to: Z-SITE
    allow:
      - {service: rdp, direction: idmz_to_site, purpose: brokered engineering sessions, target: named workstations}
      - {service: opcua, direction: site_to_idmz, purpose: replica feed}
  - id: C-SITE-CELL
    from: Z-SITE
    to: Z-CELL-L1
    allow:
      - {service: opcua, direction: bidirectional, purpose: supervisory data and setpoints}
```

### Network Design Patterns

#### Topology and Resilience

- **Cell and area zones** (Levels 2 to 0) typically use linear, ring, or star topologies with industrial managed switches. Real-time cyclic I/O normally stays inside a single Layer 2 domain and is not routed through firewalls.
- **Ring redundancy** options include media redundancy protocols (such as MRP or DLR), rapid spanning tree, and seamless redundancy (PRP and HSR, specified in IEC 62439-3). Recovery times vary by protocol and profile from sub-millisecond for seamless schemes to hundreds of milliseconds or seconds for spanning tree.
- **Site operations (Level 3)** often uses a redundant routed core (a collapsed-core or distribution design) with virtualization hosts for servers.
- **Time-sensitive networking** and deterministic Ethernet extend into Levels 1 and 2 in newer designs, introducing time-aware scheduling and stream reservation into what was a best-effort hierarchy.

#### Segmentation and Addressing

- Use dedicated VLANs and IP subnets per zone. Align subnet boundaries with zone boundaries so that firewall rules stay readable.
- Enforce segmentation with firewalls at conduits. Layer 3 switch ACLs alone give weaker inspection and logging.
- Use industrial firewalls with deep packet inspection for protocol function-code or object filtering where controllers support only limited native access control.
- Run separate directory services, certificate authority, DNS, and NTP for the operations network, with no trust relationship to the enterprise directory. Where one is needed, use a one-way or tightly scoped arrangement.
- Avoid NAT at the cell level when possible, because it complicates device identification and monitoring. Where machine builders require it, document it.

#### Firewall Placement

- Between enterprise and IDMZ, and between IDMZ and site operations (the two-firewall pattern), with different vendors or at least different policy management planes where practical.
- Between site operations and cell or area zones, and optionally between cells, so that a compromise of one line cannot reach neighbors.
- Firewall inspection adds latency and a failure mode. Validate that adding an inline device does not violate response-time requirements of the traffic it carries, and use redundant pairs for availability.

### Security Controls by Level

| Level | Priority controls |
| --- | --- |
| 5 and 4 | Enterprise IT security stack (identity, endpoint detection, e-mail and web security, SIEM), strict outbound filtering toward the IDMZ |
| 3.5 | Brokered access, MFA, jump hosts with session recording, application proxies, malware scanning for transfers, data diodes for one-way flows, hardened and minimal-service hosts |
| 3 | Hardened servers, application allowlisting, separate OT directory, centralized logging, backups with tested recovery, vulnerability and patch management with maintenance windows |
| 2 | Hardened HMIs and SCADA servers, role-based operator access, removable media control, disabled unused services |
| 1 | Controller access protection (mode switch or key control, password and role features), disabled unused ports and services, signed firmware where supported, vendor-supported secure protocols (for example CIP Security or PROFINET security classes where available) |
| 0 | Physical security, tamper detection, controlled maintenance access, signal integrity checks where feasible |

Cross-cutting controls:

- **Asset inventory** with passive discovery. Active scanning of fragile controllers can disrupt processes and should be approved and tested first.
- **Passive monitoring** using network taps or SPAN ports, with industrial protocol dissection and anomaly detection.
- **Log forwarding** from OT to a central collector placed in or behind the IDMZ, using one-way transfer where required.
- **Backup and recovery** of controller programs, HMI projects, and configuration, stored offline with integrity checks.
- **Incident response** plans written with operations and safety teams, covering degraded manual operation.

### Convergence Pressures on the Model

IT and OT priorities and constraints differ, and this shapes how strictly the hierarchy can be applied.

| Aspect | Typical IT emphasis | Typical OT emphasis |
| --- | --- | --- |
| Priority order | Confidentiality, integrity, availability | Availability and safety first, then integrity, then confidentiality |
| Asset lifetime | A few years | One to several decades |
| Patching | Frequent, automated | Scheduled outages, vendor validation required |
| Latency and jitter | Tolerant | Deterministic behavior required in the control layers |
| Scanning and agents | Routine | Can crash fragile devices, so used with care |
| Failure consequences | Data loss, downtime | Safety, environmental, and equipment harm |
| Change management | Rapid | Rigorous, tied to production and safety cases |

Industry 4.0 initiatives push data upward and software downward, and strain a strict hierarchy:

- **Industrial IoT and edge computing**: gateways and sensors with direct cellular or cloud connections can bypass the levels entirely, creating unmanaged paths into Level 1 or Level 0.
- **Cloud analytics and digital twins**: need continuous plant data. Replicating data in the IDMZ or one-way transfer to the cloud preserves segmentation.
- **Remote vendor support and operations**: increases the number of external connections, which must be brokered, authenticated, and logged.
- **Virtualization and containers**: servers, soft controllers, and applications consolidate across levels on shared hosts, so the isolation boundary shifts from network to hypervisor and orchestration.
- **Wireless and private 5G**: add access paths at the field level that must be mapped to zones and conduits.
- **Flat, information-model-based communication**: OPC UA and MQTT with Sparkplug-style payloads encourage publish and subscribe patterns that cut across levels.

Common critiques of the model are that it is too hierarchical for modern data flows, that Level 0 and Level 1 devices now host IP services and cloud connectors, and that some assets do not fit one level cleanly. The practical response is to keep levels as a communication aid while driving design from zones, conduits, and risk assessment.

### Evolving Architectures

- **NAMUR Open Architecture (NOA)**: adds a second channel for monitoring and optimization alongside the core process control channel, with a controlled, typically one-way, gateway from the core to the open layer, so analytics and apps do not require direct access to controllers. [Unverified: details differ across NAMUR publications.]
- **Zero-trust principles** (NIST SP 800-207): authenticate and authorize each connection, minimize implicit trust based on network location, and log decisions. In OT, this is applied with attention to safety, availability, and devices that cannot support modern identity.
- **Microsegmentation**: finer-grained zones, including within a level, enforced by firewalls, switch policy, or host-based controls.
- **Edge-centric designs**: local compute nodes at Levels 2 or 3 pre-process data, publish only required information upward, and receive signed configuration and software.
- **Software-defined control and virtual PLCs**: separate control logic from hardware, requiring strong host isolation, secure update pipelines, and clear change control.

### Quantitative Considerations

**Availability.** For serial elements in a path with availabilities $a_i$ (for example a firewall pair, a core switch, and a server), and for a redundant pair of identical independent units:

$$A_{path} = \prod_{i} a_i, \qquad A_{pair} = 1 - (1 - a)^2$$

Four serial elements at $a = 0.9999$ give $A_{path} \approx 0.9996$. A redundant pair at $a = 0.999$ gives $A_{pair} = 0.999999$. [Inference: independence is optimistic. Shared power, configuration, or software faults reduce real availability.]

**Defense in depth.** If a successful attack must defeat $m$ barriers with success probabilities $p_k$, and barriers fail independently:

$$P_{breach} = \prod_{k=1}^{m} p_k$$

Three barriers with $p_k = 0.1$ give $0.001$. [Inference: real barriers are correlated (shared credentials, shared vendor flaws), so the product understates risk.]

**Policy density.** For $Z$ zones, the number of possible zone pairs is $\binom{Z}{2}$. If $E$ pairs have allowed conduits, the policy density is:

$$\rho = \frac{E}{\binom{Z}{2}}$$

For $Z = 12$ and $E = 14$, $\rho = 14/66 \approx 0.21$. Lower density means fewer permitted paths and a smaller attack surface, but it needs more careful engineering of the permitted flows.

**Blast radius.** For zone $z$, let $R(z)$ be the number of assets reachable from a compromised host in $z$ under the current policy. Segmentation aims to minimize $\sum_z R(z)$, weighted by asset criticality.

**Latency budget.** For a supervisory exchange with response requirement $T_{req}$, the path through $n$ inspection points must satisfy:

$$t_{app} + \sum_{j=1}^{n} \delta_j + t_{net} \le T_{req}$$

where $\delta_j$ is the added delay at inspection point $j$. Cell-internal real-time cycles with sub-millisecond to few-millisecond periods are normally designed so no routed firewall sits in the loop.

### Practical Example

**Example**

The script models Purdue tiers as ranks, treats Levels 4 and 5 as one enterprise tier, and flags flows that skip a tier or use cleartext protocols. The asset names and flows are illustrative. It is a design-review aid, not a substitute for firewall rule analysis or a risk assessment.

```python
RANK = {0: 0, 1: 1, 2: 2, 3: 3, 3.5: 4, 4: 5, 5: 5}  # levels 4 and 5 share one enterprise tier
CLEARTEXT = {"telnet", "ftp", "http", "smb1"}

ASSETS = {
    "corp_user": 5,
    "erp": 4,
    "idmz_replica": 3.5,
    "idmz_jump": 3.5,
    "mes": 3,
    "historian": 3,
    "eng_ws": 3,
    "scada": 2,
    "hmi": 2,
    "plc_line1": 1,
    "drive_a": 0,
    "iiot_gw": 1,
    "cloud": 5,
}

FLOWS = [
    ("erp", "idmz_replica", "https"),
    ("historian", "idmz_replica", "opcua"),
    ("corp_user", "idmz_jump", "https"),
    ("idmz_jump", "eng_ws", "rdp"),
    ("mes", "erp", "sql"),
    ("scada", "historian", "opcua"),
    ("hmi", "plc_line1", "cip"),
    ("plc_line1", "drive_a", "profinet"),
    ("erp", "plc_line1", "modbus"),
    ("iiot_gw", "cloud", "mqtt"),
    ("idmz_jump", "scada", "rdp"),
    ("mes", "historian", "ftp"),
]


def check(src, dst, proto):
    skip = abs(RANK[ASSETS[src]] - RANK[ASSETS[dst]]) - 1
    findings = []
    if skip > 0:
        findings.append(f"VIOLATION skips {skip} level(s)")
    if proto in CLEARTEXT:
        findings.append("WARN cleartext protocol")
    return findings or ["OK"]


if __name__ == "__main__":
    bad = 0
    for src, dst, proto in FLOWS:
        result = check(src, dst, proto)
        bad += result != ["OK"]
        print(f"{src:<13} -> {dst:<13} {proto:<8} L{ASSETS[src]}->L{ASSETS[dst]:<4} {'; '.join(result)}")
    print(f"{bad} of {len(FLOWS)} flows need review")
```

**Output**

```text
erp           -> idmz_replica  https    L4->L3.5  OK
historian     -> idmz_replica  opcua    L3->L3.5  OK
corp_user     -> idmz_jump     https    L5->L3.5  OK
idmz_jump     -> eng_ws        rdp      L3.5->L3    OK
mes           -> erp           sql      L3->L4    VIOLATION skips 1 level(s)
scada         -> historian     opcua    L2->L3    OK
hmi           -> plc_line1     cip      L2->L1    OK
plc_line1     -> drive_a       profinet L1->L0    OK
erp           -> plc_line1     modbus   L4->L1    VIOLATION skips 3 level(s)
iiot_gw       -> cloud         mqtt     L1->L5    VIOLATION skips 3 level(s)
idmz_jump     -> scada         rdp      L3.5->L2    VIOLATION skips 1 level(s)
mes           -> historian     ftp      L3->L3    WARN cleartext protocol
5 of 12 flows need review
```

Interpretation:

- The `mes -> erp` SQL flow skips the IDMZ. A common remediation is for the MES to publish to an IDMZ broker or database replica that the ERP reads from.
- `erp -> plc_line1` over Modbus gives enterprise systems direct access to a controller. It should be removed and replaced with a brokered data path.
- The `iiot_gw -> cloud` flow bypasses every intermediate tier. Route it through an edge gateway or the IDMZ, or treat the gateway as its own tightly controlled zone with explicit conduits.
- The `idmz_jump -> scada` RDP session skips Level 3. The usual remedy is to terminate the brokered session on a Level 3 engineering or remote-desktop server and let that host reach Level 2 under its own policy.
- The cleartext FTP flow stays within one level, so it is not a boundary violation, but it should still be migrated to an authenticated, encrypted alternative.

### Implementation Checklist and Pitfalls

1. **Inventory and classify** assets, including undocumented devices, vendor remote connections, and wireless access points.
2. **Assign levels and zones** by function and risk, not just by network location.
3. **Define conduits** with explicit services, directions, and owners, and record them in a register.
4. **Build the IDMZ** with brokered services and no shared trust with enterprise identity.
5. **Enforce** with firewalls and switch policy, starting in monitor mode where the impact on legacy traffic is uncertain.
6. **Monitor** passively and forward logs, then tune detections with operations staff.
7. **Test** failover, remote access, backup restoration, and degraded-mode operation.
8. **Govern** with change control, periodic zone review, and exception expiry dates.

Frequent pitfalls:

- **Treating Level 3.5 as just another VLAN** with permissive rules, so a compromise in the enterprise reaches site operations.
- **Dual-homed hosts and shadow connections**: laptops, modems, cellular routers, and vendor tools that bypass the IDMZ.
- **Over-trusting the diagram**: the model is logical, and real traffic can differ from design intent. Verify with measurements.
- **Inline devices in real-time loops** without latency and failure-mode validation.
- **Flat Level 3 networks** where one compromised server reaches every cell.
- **Shared credentials and directories** between IT and OT, which undermine segmentation.
- **Ignoring safety systems** in the segmentation plan, or exposing them to general-purpose networks.
- **No exception process**: temporary rules become permanent without owners and expiry.

**Key Points**

- PERA's functional hierarchy (the Purdue Model) organizes industrial systems into levels from process equipment (Level 0) to enterprise systems (Levels 4 and 5), and is the common reference for OT/IT network segmentation.
- The Industrial DMZ at Level 3.5 is a later industry addition that brokers all communication between enterprise IT and OT, so that no direct end-to-end session crosses the boundary.
- Communication should follow adjacent levels. Skipped levels need documented exceptions with compensating controls.
- IEC 62443 zones and conduits provide the risk-based formalism. Purdue levels are a taxonomy that seeds zone design, and zones are often finer than levels.
- Real-time traffic in cells generally stays inside Layer 2 domains and should not pass through routed inspection without validation.
- Industrial IoT, cloud analytics, remote access, virtualization, and wireless connectivity pressure the strict hierarchy and drive designs such as NOA, zero-trust principles, and microsegmentation.
- Governance (asset inventory, conduit register, change control, monitoring) keeps the architecture effective after commissioning.

**Conclusion**

The Purdue Enterprise Reference Architecture endures because it gives engineers, security teams, and operators a shared map of where systems live and which paths between them deserve scrutiny. Used rigidly, it can obscure modern data flows. Used as a starting taxonomy for zones and conduits, with an Industrial DMZ, brokered access, and monitored exceptions, it remains a practical basis for converging OT and IT networks while protecting availability and safety. Final designs should be driven by risk assessment, vendor guidance, and applicable standards for the specific facility.

**Related Topics**

- IEC 62443 zone and conduit risk assessment (62443-3-2) and security level targeting
- ISA-95 / IEC 62264 functional models and information exchange between enterprise and control systems
- Industrial DMZ design patterns, data diodes, and unidirectional gateways
- OPC UA security model, certificates, and PubSub over MQTT
- NAMUR Open Architecture and secure monitoring and optimization channels
- Zero trust architecture for OT (NIST SP 800-207) and microsegmentation
- Passive OT network monitoring, asset discovery, and anomaly detection
- Secure remote access, privileged access management, and vendor access governance
- Redundancy protocols for industrial Ethernet (MRP, DLR, PRP, HSR, RSTP)
- Time-Sensitive Networking and its effect on Level 1 and Level 2 design
- Virtualization, containers, and virtual PLC security
- NIST SP 800-82 guidance for OT security