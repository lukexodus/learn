## Security Levels, Zones, and Conduits


### Overview

**Zones, conduits, and security levels** are the three central design concepts of the ISA/IEC 62443 approach to industrial network security.

- A **zone** groups assets that share the same security requirements.
- A **conduit** is the controlled communication path between zones.
- A **security level (SL)** expresses how strongly a zone or conduit must resist a defined class of attacker.

Together they turn a flat, implicitly trusted plant network into compartments whose protection is proportional to the consequence of compromise. Instead of applying one uniform control set everywhere, the designer decides which parts of the system are most critical and exposed, and then concentrates stronger, costlier controls there.

**Refresher: IEC 62443.** A series of standards for the security of industrial automation and control systems (IACS). The parts most relevant here are 3-2 (security risk assessment for system design, which defines the zone and conduit workflow) and 3-3 (system security requirements and security levels). Component-level requirements are in 4-2.

**Refresher: system under consideration (SUC).** The defined scope of the IACS being assessed, including its assets, networks, and interfaces to other systems. All zone and conduit work is performed within a clearly bounded SUC.

**Key Points**

- Every communication path between zones must pass through a conduit. A path that bypasses the conduit model is an undocumented hole in the design.
- A zone is defined by **shared security requirements**, not by physical location, VLAN, or IP subnet. Those are implementation choices that may or may not align with zone boundaries.
- A security level is a **vector** over seven foundational requirements (FR 1 to FR 7), not a single number. A zone can need SL 3 for restricted data flow and only SL 1 for data confidentiality.
- There are three SL variants: **target** (SL-T, derived from risk), **capability** (SL-C, what a component or system can deliver), and **achieved** (SL-A, what the deployed system actually delivers). The design goal is SL-A at least equal to SL-T in every foundational requirement.
- Security levels describe resistance to defined attacker classes (casual, simple means, sophisticated means with moderate resources, sophisticated means with extended resources). They are not guarantees against any specific attack.
- Safety systems, wireless access, remote access, temporary connections, and legacy equipment that cannot be patched are common candidates for dedicated zones.
- Conduits are not merely firewalls. They are logical groupings of channels, and they can include firewalls, brokers, jump hosts, one-way gateways, encrypted tunnels, and the supporting infrastructure.
- The zone and conduit model is a living document. It must be revised through management of change when architecture, access, or risk changes.

### Why Partitioning Matters

A flat network lets an attacker who compromises one host attempt to reach every other host. Partitioning limits that reach, creates points where traffic can be inspected and logged, and allows differentiated protection.

**Blast radius.** A simple measure of exposure is the fraction of assets reachable from a compromised host:

$$B = \frac{N_{reachable}}{N_{total}}$$

where $N_{reachable}$ is the number of other assets the attacker can reach without crossing an enforcement point and $N_{total}$ is the total number of assets in the SUC.

**Example**

A plant has 200 networked assets. On a flat network, a compromised host can attempt to reach all 199 others:

$$B_{flat} = \frac{199}{200} = 0.995$$

After partitioning into 5 equal zones of 40 assets each, with a filtering conduit between every zone pair, the attacker reaches only the 39 other assets in its own zone before crossing a conduit:

$$B_{zoned} = \frac{39}{200} = 0.195$$

This is roughly an 80% reduction in directly reachable assets. The figure ignores traffic that conduits deliberately permit, so the real exposure is somewhat higher. It shows why the permitted flows through each conduit must be minimized and documented. [Inference: actual risk reduction also depends on how well conduits enforce policy and on shared credentials or services that span zones]

### Zones

#### Definition and Properties

A zone is a logical or physical grouping of assets that share common security requirements. Key properties:

- **Security requirements are shared.** Every asset in the zone is protected to the same target security level for each foundational requirement. The weakest asset effectively sets the achieved level for the zone unless it is compensated.
- **Zones have a boundary.** Everything crossing the boundary does so through a conduit.
- **Zones can be nested.** A zone may contain subzones with the same or higher requirements.
- **Zones can be logical or physical.** Assets in different buildings can belong to one logical zone, and one cabinet can hold assets of different zones.
- **Zones can be temporary.** For example, a contractor laptop connection zone created for a maintenance window.
- **Not all networks are zones the owner controls.** An untrusted network, such as the internet or a partner network, is treated as outside the model, and any conduit to it carries the highest scrutiny.

#### Criteria for Grouping Assets

Assets are grouped by attributes that drive their security requirements. No single criterion is sufficient.

| Criterion | Question | Typical effect |
| --- | --- | --- |
| Consequence of compromise | What is the worst safety, environmental, production, or financial outcome? | High-consequence assets get stronger, separate zones |
| Criticality to the process | Is the asset essential to continued operation? | Critical assets separated from general-purpose systems |
| Function | Does the asset perform control, supervision, safety, engineering, or data collection? | Zones often follow function |
| Safety role | Is it part of a safety instrumented system? | Dedicated safety zone |
| Access requirements | Who and what must reach it (operators, vendors, enterprise, internet)? | Assets with similar access rules grouped together |
| Exposure | Is it reachable from untrusted networks, wireless, or removable media? | Exposed assets separated from internal assets |
| Technology and lifecycle | Is it unpatched, end-of-support, or limited in security features? | Legacy zone with compensating controls |
| Ownership and responsibility | Which organization or team is accountable? | Separate zones for separate responsibilities and contracts |
| Location | Is it in a unmanned remote site, a hazardous area, or a different building? | Physical security and communication constraints |
| Communication patterns | Who talks to whom and how often? | Chatty peers are kept together to limit conduit complexity |
| Regulatory and contractual constraints | Are there sector rules or customer requirements? | Compliance-driven separation |

The standard also contains specific partitioning expectations. Assets related to safety, assets reachable through untrusted networks, wireless-connected assets, and temporarily connected devices are expected to be grouped separately from the rest of the system. [Unverified: exact requirement numbers and wording vary by edition]

#### Typical Zones in an Industrial Site

| Zone | Typical assets | Typical exposure | Illustrative SL-T range |
| --- | --- | --- | --- |
| Enterprise (business) | Corporate workstations, ERP, email | Internet-connected | SL 1 to 2 (outside the IACS but its risk feeds the model) |
| Industrial DMZ | Historian replica, patch relay, jump host, antivirus update server | Mediates IT/OT exchange | SL 2 to 3 |
| Site operations | Historian, MES, asset management, domain services for OT | Connected to DMZ | SL 2 to 3 |
| Cell or area control | PLCs, DCS controllers, HMIs, engineering workstations, industrial switches | Internal | SL 2 to 3 |
| Safety (SIS) | Safety logic solvers, safety I/O | Highly restricted | SL 3 to 4 |
| Remote access | Vendor VPN termination, jump host, session recording | Reachable from untrusted networks | SL 3 |
| Wireless and mobile | Wi-Fi clients, handheld terminals, wireless field networks | Radio exposure | SL 2 to 3 |
| Management | Switch and firewall management, monitoring and logging servers | Privileged access paths | SL 3 |
| Legacy | Unsupported operating systems, unpatched controllers | Weak endpoints | Treated as needing compensating controls |
| Temporary or contractor | Transient laptops and test equipment | Uncontrolled endpoints | Isolated with strict conduits |

The ranges are illustrative. Actual SL-T values come only from the risk assessment of the specific system and are set per foundational requirement.

#### Zone Attributes to Document

Each zone needs a record so requirements and responsibility are explicit.

- Zone name, identifier, and description.
- Assets in the zone (hardware, software, network infrastructure), with owners.
- Physical and logical boundaries.
- Security policy applicable to the zone.
- Threats and vulnerabilities considered, and the consequence of compromise.
- Target security level vector (SL-T).
- Authorized access (people, roles, systems) and authentication requirements.
- Authorized communication paths (the conduits).
- Authorized technologies and protocols.
- Change management and patching constraints.
- Assumptions and dependencies on other zones.

### Conduits

#### Definition and Properties

A conduit is a logical grouping of communication channels connecting two or more zones that share common security requirements. It can be a single link with a firewall or a composite of many channels and devices. Key properties:

- **All inter-zone communication goes through a conduit.** The conduit is the enforcement and observation point.
- **A conduit can provide security functions.** Examples are access control, protocol filtering, authentication, encryption, integrity protection, and logging.
- **A conduit has its own security level.** Its SL-T is derived from the same risk assessment. A common first-pass convention is that a conduit must be at least as strong, per foundational requirement, as the strongest of the zones it joins. [Inference: this is a widely used design rule of thumb rather than a universal requirement, so confirm it against the risk assessment]
- **A conduit includes its supporting infrastructure.** Cables, switches, wireless links, and boundary devices that carry the traffic are within the conduit's scope.
- **Conduits can connect through untrusted networks.** In that case secure channels (for example authenticated, encrypted tunnels) are used so the untrusted path does not weaken the conduit.
- **A conduit may be one-way or two-way.** Direction is a security-relevant design decision.

#### Conduit Mechanisms

| Mechanism | What it enforces | Strengths | Limitations |
| --- | --- | --- | --- |
| VLAN with Layer 3 routing and ACLs | Coarse traffic separation | Low cost, ubiquitous | Weak on its own, depends on the switching infrastructure being uncompromised and correctly configured |
| Stateful firewall | Source, destination, port, and connection state | Mature and well understood | Does not understand industrial command semantics |
| ICS-aware (deep packet inspection) firewall | Protocol function codes, object access, command allow-lists | Can restrict write or program commands | Protocol coverage varies by product, added latency and complexity |
| Unidirectional gateway (data diode) | Physically or logically enforced one-way flow | Strongest for pushing data out of a zone | Cannot carry two-way protocols without proxying, adds replication software |
| Jump host or bastion with session control | Brokered interactive access | Central authentication, recording, and time limits | Jump host itself becomes a high-value target |
| Application proxy or broker (for example OPC UA aggregation or MQTT broker with defined topics) | Terminates the session and re-originates it | Breaks direct sessions across the boundary, enables content checks | Needs maintenance, introduces a component to secure and make available |
| Encrypted tunnel (VPN, TLS) | Authenticity and confidentiality over untrusted paths | Protects traffic across shared media | Protects the path, not the endpoints. Needs key and certificate management |
| Serial or fieldbus gateway | Controls translation between serial and Ethernet | Needed for legacy devices | Often limited security features |
| Physical controls | Cabinet locks, removable media policies | Defends against local access | Does not address network paths |

**Example**

A conduit definition, including its rules, as it would appear in a Cybersecurity Requirement Specification:

```yaml
conduit:
  id: C2
  connects: [Z2-DMZ, Z3-CONTROL]
  direction: bidirectional, session initiated from Z3 only
  boundary_device: FW-OT-01
  sl_target: {FR1: 3, FR2: 3, FR3: 3, FR4: 2, FR5: 3, FR6: 3, FR7: 3}
  allowed_flows:
    - {src: "Z3 historian collector", dst: "Z2 historian replica", proto: "OPC UA", port: 4840, note: "initiated from Z3"}
    - {src: "Z3 hosts", dst: "Z2 log collector", proto: "syslog over TLS", port: 6514}
    - {src: "Z2 jump host", dst: "Z3 engineering workstation", proto: "RDP", port: 3389, note: "named hosts, MFA at jump host, session recorded"}
  default_action: deny and log
  monitoring: "Passive OT monitor on Z3 uplink, firewall logs to central collector"
  review: "Annual and on any change request"
```

#### Industrial Protocols and Conduit Design

Protocol behavior affects where conduits can be placed and how they can be enforced.

| Protocol | Typical transport | Design implication for conduits |
| --- | --- | --- |
| Modbus/TCP | TCP 502 | No built-in authentication. Allow-list sources and, where possible, function codes and address ranges |
| EtherNet/IP and CIP | TCP 44818 (explicit), UDP 2222 (implicit I/O), multicast | Implicit I/O is real-time and often multicast. Keep it inside a zone. Optional CIP Security exists where supported |
| PROFINET | Layer 2 real-time frames and DCP discovery | Not routable. Keep PROFINET I/O inside one Layer 2 zone and use gateways for other zones |
| OPC UA | TCP 4840 (commonly) | Supports signing and encryption. Prefer secure modes with certificates. Suitable for brokered cross-zone exchange |
| S7comm (Siemens) | TCP 102 | Engineering and program access capability. Restrict to engineering hosts |
| DNP3 | TCP or UDP 20000, or serial | Optional secure authentication. Often crosses wide-area links, so conduits need encrypted channels |
| IEC 60870-5-104 | TCP 2404 | Cleartext by default. Protect with tunnels or security profiles |
| MQTT | TCP 1883, 8883 (TLS) | Use TLS and authenticated brokers. Define topic permissions |
| BACnet | UDP 47808 | Limited native security. Segment building systems |
| RDP, SSH, VNC | TCP 3389, 22, 5900 | Terminate at a jump host, require multi-factor authentication, and record sessions |

Port numbers are conventional defaults and deployments vary, so confirm against the actual products and configurations.

### Security Levels

#### Definitions

| SL | Protects against | Assumed attacker |
| --- | --- | --- |
| SL 0 | No specific requirement or protection | Not applicable |
| SL 1 | Casual or coincidental violation | Unintentional, accidental, or opportunistic without intent to harm the system |
| SL 2 | Intentional violation using simple means | Low resources, generic skills, low motivation |
| SL 3 | Intentional violation using sophisticated means | Moderate resources, IACS-specific skills, moderate motivation |
| SL 4 | Intentional violation using sophisticated means | Extended resources, IACS-specific skills, high motivation |

Security levels refer to resistance against attackers described by means, resources, skills, and motivation. They are not tied to specific products, and a higher SL generally means more and stronger technical requirements and enhancements.

**Refresher: safety integrity level (SIL).** A SIL from functional safety standards expresses the required reliability (probability of failure on demand) of a safety function against random and systematic failures. A security level addresses deliberate attack. The two use similar-looking scales but measure different things, and there is no direct numeric conversion between them.

#### The Three Variants

```mermaid
flowchart LR
    A[Risk assessment of zone or conduit] --> B[SL-T: target security level vector]
    B --> C[Select components and architecture]
    C --> D[SL-C: capability of components and system, from supplier evidence and testing]
    D --> E[Implement, configure, add compensating countermeasures]
    E --> F[SL-A: achieved security level, verified on the deployed system]
    F --> G{SL-A at least SL-T in every FR?}
    G -- Yes --> H[Operate, monitor, reassess on change]
    G -- No --> I[Add or strengthen countermeasures, or revisit SL-T with the owner]
    I --> E
    H --> A
```

| Variant | Symbol | Meaning | Determined by | Evidence |
| --- | --- | --- | --- | --- |
| Target | SL-T | Required level for a zone or conduit | Asset owner with integrator, from risk assessment | Risk assessment and Cybersecurity Requirement Specification |
| Capability | SL-C | Level a component or system can provide when correctly configured | Product supplier | Component or system certification against the requirement standards |
| Achieved | SL-A | Level the installed and operating system actually provides | Verified after implementation and during operation | Test, review, and monitoring evidence on the actual system |

A capability level is only meaningful for the exact product version, configuration, and deployment assumptions evaluated. A component with SL-C 3 that is misconfigured or placed in an architecture that undermines its assumptions does not deliver SL-A 3.

#### Foundational Requirements and the SL Vector

| FR | Name | Intent | Example system requirement |
| --- | --- | --- | --- |
| FR 1 | Identification and authentication control | Identify and authenticate humans, software processes, and devices | SR 1.1 Human user identification and authentication |
| FR 2 | Use control | Enforce assigned privileges | SR 2.1 Authorization enforcement |
| FR 3 | System integrity | Protect against unauthorized manipulation of data, software, and communications | SR 3.1 Communication integrity |
| FR 4 | Data confidentiality | Protect information at rest and in transit | SR 4.1 Information confidentiality |
| FR 5 | Restricted data flow | Segment the network and control communication paths | SR 5.1 Network segmentation |
| FR 6 | Timely response to events | Monitor, log, report, and respond | SR 6.1 Audit log accessibility |
| FR 7 | Resource availability | Maintain service under attack and degraded conditions | SR 7.1 Denial of service protection |

The security level of a zone or conduit is therefore a vector:

$$SL = (SL_{FR1}, SL_{FR2}, SL_{FR3}, SL_{FR4}, SL_{FR5}, SL_{FR6}, SL_{FR7})$$

The adequacy condition compares the achieved vector with the target in every component:

$$SL\text{-}A_i \ge SL\text{-}T_i \quad \text{for all } i \in \{1, \dots, 7\}$$

This is a **dominance** relation. Vector $a$ dominates vector $b$ (written $a \succeq b$) if every element of $a$ is at least the corresponding element of $b$. Two vectors can be incomparable. For example $(3,2)$ and $(2,3)$ neither dominates the other, which is why a single "SL 3" label hides the real position.

As a first-pass estimate, the capability of a zone for each foundational requirement is limited by the weakest component for that requirement:

$$SL\text{-}C_i^{zone} \approx \min_{k} SL\text{-}C_i^{(k)}$$

where $k$ ranges over the components in the zone. Compensating countermeasures (for example added monitoring or a firewall in front of a weak device) can raise the achieved level above this minimum, and they must be documented and tested. [Inference: the minimum is a screening heuristic and does not capture interdependencies between components]

#### Determining SL-T

SL-T comes from the detailed risk assessment of each zone and conduit, not from a lookup table. A typical reasoning chain:

1. Identify the threat scenarios against the zone (what an adversary would try to achieve).
2. Estimate the consequence of each scenario in safety, environmental, production, financial, and regulatory terms.
3. Characterize plausible attackers and their means, resources, skills, and motivation.
4. Estimate the likelihood given existing controls and exposure.
5. Compare initial risk with the owner's tolerable risk.
6. Select countermeasures and determine the SL-T per foundational requirement that brings residual risk within tolerance.

The required risk reduction can be expressed as a factor:

$$RRF = \frac{R_{initial}}{R_{tolerable}}$$

where $R_{initial}$ is the unmitigated risk of the zone and $R_{tolerable}$ is the maximum risk the owner accepts. If $RRF \le 1$, no further reduction is needed. If $RRF > 1$, countermeasures must reduce risk by at least that factor.

**Example**

A remote access zone has an initial risk score of 25 on a 25-point scale, and the owner's tolerable risk is 8:

$$RRF = \frac{25}{8} \approx 3.1$$

The detailed assessment shows the dominant exposure is credential theft (affecting FR 1 and FR 2) and unauthorized sessions reaching control assets (FR 5 and FR 6). The resulting SL-T vector therefore emphasizes those four requirements:

| FR | SL-T | Reasoning |
| --- | --- | --- |
| FR 1 | 3 | Strong authentication and unique identity needed for remote users |
| FR 2 | 3 | Least privilege and per-session authorization |
| FR 3 | 2 | Session integrity through encrypted channel, moderate additional need |
| FR 4 | 2 | Sessions carry sensitive control data |
| FR 5 | 3 | Boundary protection and brokered access only |
| FR 6 | 3 | Recording and alerting on all remote sessions |
| FR 7 | 2 | Moderate availability need for the remote path |

The numbers are illustrative. The point is that the vector follows the specific exposure rather than a flat number. [Inference: assigning a single score to countermeasure effectiveness is a judgment and layered controls often share failure modes]

### Zone and Conduit Design Process

The workflow in IEC 62443-3-2 consists of seven zone and conduit requirements (ZCRs).

| ZCR | Activity |
| --- | --- |
| ZCR 1 | Identify the system under consideration |
| ZCR 2 | Perform an initial cyber risk assessment |
| ZCR 3 | Partition the system into zones and conduits |
| ZCR 4 | Compare the initial risk with the tolerable risk |
| ZCR 5 | Perform a detailed cyber risk assessment for zones and conduits above tolerable risk |
| ZCR 6 | Document cybersecurity requirements, assumptions, and constraints |
| ZCR 7 | Obtain asset owner approval |

```mermaid
flowchart TD
    A[ZCR 1: Define SUC and boundaries, build asset and flow inventory] --> B[ZCR 2: Initial risk assessment with worst-case consequences]
    B --> C[ZCR 3: Partition into zones and conduits using grouping criteria]
    C --> D{ZCR 4: Initial risk above tolerable risk?}
    D -- No --> F[ZCR 6: Document requirements, assumptions, constraints]
    D -- Yes --> E[ZCR 5: Detailed risk assessment, threat scenarios, SL-T per FR]
    E --> E2[Select countermeasures, refine partitioning if needed]
    E2 --> F
    F --> G[ZCR 7: Asset owner approval]
    G --> H[Outputs: zone and conduit diagram, SL-T vectors, Cybersecurity Requirement Specification]
    H --> I[Design, procure, implement, verify SL-A]
    I --> J[Operate and manage change, update model]
    J --> A
```

#### Practical Partitioning Steps

1. **Inventory assets and data flows.** Use design documents, passive network monitoring, and field walkdowns, because documents are often incomplete.
2. **Describe consequences.** For each asset group, state the worst plausible outcome of compromise.
3. **Draft initial zones.** Start from function and consequence, then refine with exposure, technology, and ownership.
4. **Map flows between zones.** Every flow crossing a boundary becomes part of a conduit and must have a documented business reason, direction, protocol, and endpoint.
5. **Minimize and simplify.** Remove unnecessary flows, merge zones with identical requirements, and avoid creating so many zones that conduit management becomes unworkable.
6. **Assign SL-T.** Per zone and conduit, per foundational requirement, from the risk assessment.
7. **Select enforcement and monitoring.** Choose conduit mechanisms that can meet SL-T, and plan for logging and detection at each boundary.
8. **Review with operations and safety.** Confirm that the model does not block required operation or maintenance, and that safety functions remain independent.

#### Design Rules of Thumb

- **Default deny.** Conduits permit only documented flows, with everything else blocked and logged.
- **No direct paths from enterprise to control.** Terminate sessions in an industrial DMZ and re-originate them, so no end-to-end session crosses the full stack.
- **Initiate from the more trusted zone where possible.** Outbound-initiated connections from the control zone to the DMZ reduce inbound attack surface.
- **Prefer one-way flows for data export.** Where data only needs to leave a zone, a unidirectional mechanism removes the return path.
- **Separate safety.** Keep safety systems in their own zone with a restricted, documented conduit to the basic control system.
- **Treat remote access as its own zone.** Authenticate, authorize, time-limit, and record, and prefer a jump host over direct tunnels into control networks.
- **Isolate what cannot be secured.** Place unpatchable or end-of-support devices in a legacy zone with strong conduit protection and monitoring.
- **Keep real-time traffic inside zones.** Real-time I/O (for example PROFINET and EtherNet/IP implicit I/O) should not cross filtering conduits designed for general traffic.
- **Mind shared infrastructure.** If two zones share a physical switch, that switch is part of the conduit or of both zones and must meet the higher requirement.
- **Avoid shared credentials across zones.** A shared domain or local administrator password defeats segmentation, because stolen credentials work on both sides.
- **Plan for change.** Reserve addressing and capacity so zones can be extended without breaking boundaries.

### Reference Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 500" width="900" height="500" role="img" aria-labelledby="zcsvg">
<title id="zcsvg">Reference Zone and Conduit Architecture (svg_diagram)</title>
<text x="450" y="24" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#222">Reference Zone and Conduit Architecture (svg_diagram)</text>
<line x1="450" y1="100" x2="450" y2="140" stroke="#333" stroke-width="3" />
<line x1="450" y1="200" x2="450" y2="240" stroke="#333" stroke-width="3" />
<line x1="450" y1="350" x2="450" y2="390" stroke="#333" stroke-width="3" />
<line x1="115" y1="100" x2="115" y2="140" stroke="#333" stroke-width="3" />
<path d="M115,200 L115,295 L250,295" fill="none" stroke="#333" stroke-width="3" />
<line x1="650" y1="295" x2="690" y2="295" stroke="#333" stroke-width="3" />
<rect x="20" y="40" width="190" height="60" rx="6" fill="#f3f4f6" stroke="#6b7280" stroke-width="2" stroke-dasharray="6,4" />
<text x="115" y="66" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111">Internet / Vendor</text>
<text x="115" y="84" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#444">(untrusted)</text>
<rect x="250" y="40" width="400" height="60" rx="6" fill="#fef2f2" stroke="#b91c1c" stroke-width="2" />
<text x="450" y="66" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111">Z1 Enterprise IT</text>
<text x="450" y="84" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#444">SL-T 1 to 2 (outside the IACS)</text>
<rect x="250" y="140" width="400" height="60" rx="6" fill="#fffbeb" stroke="#b45309" stroke-width="2" />
<text x="450" y="166" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111">Z2 Industrial DMZ</text>
<text x="450" y="184" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#444">Historian replica, patch relay, jump host | SL-T 2 to 3</text>
<rect x="250" y="240" width="400" height="110" rx="6" fill="#eff6ff" stroke="#1d4ed8" stroke-width="2" />
<text x="450" y="260" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111">Z3 Cell / Area Control | SL-T 3</text>
<rect x="270" y="280" width="105" height="50" rx="5" fill="#ffffff" stroke="#555" />
<text x="322" y="310" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111">PLC</text>
<rect x="397" y="280" width="105" height="50" rx="5" fill="#ffffff" stroke="#555" />
<text x="450" y="310" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111">HMI</text>
<rect x="525" y="280" width="105" height="50" rx="5" fill="#ffffff" stroke="#555" />
<text x="577" y="310" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111">Eng. Station</text>
<rect x="250" y="390" width="400" height="60" rx="6" fill="#f5f3ff" stroke="#6d28d9" stroke-width="2" />
<text x="450" y="416" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111">Z4 Safety (SIS)</text>
<text x="450" y="434" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#444">SL-T 3 to 4, restricted conduit only</text>
<rect x="20" y="140" width="190" height="60" rx="6" fill="#dcfce7" stroke="#15803d" stroke-width="2" />
<text x="115" y="166" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111">Z5 Remote Access</text>
<text x="115" y="184" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#444">SL-T 3</text>
<rect x="690" y="240" width="190" height="110" rx="6" fill="#fce7f3" stroke="#be185d" stroke-width="2" />
<text x="785" y="285" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111">Z6 Wireless / Mobile</text>
<text x="785" y="303" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#444">SL-T 2</text>
<rect x="360" y="108" width="180" height="24" rx="12" fill="#ffffff" stroke="#333" />
<text x="450" y="124" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111">C1 Firewall, brokered flows</text>
<rect x="360" y="208" width="180" height="24" rx="12" fill="#ffffff" stroke="#333" />
<text x="450" y="224" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111">C2 Firewall, allow-list</text>
<rect x="360" y="358" width="180" height="24" rx="12" fill="#ffffff" stroke="#333" />
<text x="450" y="374" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111">C3 Restricted SIS gateway</text>
<rect x="40" y="108" width="150" height="24" rx="12" fill="#ffffff" stroke="#333" />
<text x="115" y="124" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111">C4 VPN with MFA</text>
<rect x="130" y="283" width="100" height="24" rx="12" fill="#ffffff" stroke="#333" />
<text x="180" y="299" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111">C5 Jump host</text>
<rect x="654" y="283" width="32" height="24" rx="12" fill="#ffffff" stroke="#333" />
<text x="670" y="299" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111">C6</text>

<text x="20" y="472" font-family="Arial, sans-serif" font-size="10" fill="#555">Boxes are zones, pills on thick lines are conduits. SL-T values are illustrative and come from a risk assessment in practice.</text>

<text x="20" y="488" font-family="Arial, sans-serif" font-size="10" fill="#555">No path crosses a zone boundary without a conduit. The wireless zone reaches control only through C6.</text>

</svg>

#### Zone and Conduit Register

| ID | Type | Connects | Mechanism | Allowed flows (summary) | SL-T (FR1..FR7) |
| --- | --- | --- | --- | --- | --- |
| Z3 | Zone | Cell control | Dedicated switches, hardened endpoints | Internal control and I/O traffic | 3,3,3,1,3,3,3 |
| Z4 | Zone | Safety | Separate network, physical keyswitch discipline | SIS peer and diagnostic traffic | 4,4,4,1,4,3,4 |
| C1 | Conduit | Z1 and Z2 | Stateful firewall, brokered flows | Historian replication, patch distribution, no direct sessions | 2,2,2,2,3,3,2 |
| C2 | Conduit | Z2 and Z3 | ICS-aware firewall | Z3-initiated OPC UA to Z2, brokered remote sessions | 3,3,3,2,3,3,3 |
| C3 | Conduit | Z3 and Z4 | Restricted gateway, protocol allow-list | Defined safety diagnostics and alarm status only | 4,4,4,1,4,3,4 |
| C4 | Conduit | Internet and Z5 | VPN with multi-factor authentication | Authenticated vendor sessions to Z5 only | 3,3,2,2,3,3,2 |
| C5 | Conduit | Z5 and Z3 | Jump host with session recording | Named targets, time-limited approved sessions | 3,3,3,2,3,3,2 |
| C6 | Conduit | Z6 and Z3 | Authenticated wireless with firewall | Specific handheld and HMI traffic | 3,3,2,2,3,3,2 |

The values show how a conduit generally has to match or exceed the strongest connected zone for each foundational requirement. Reconcile any differences with the risk assessment.

### Model Validation

A zone and conduit model is testable. Machine-readable definitions allow automated checks that every conduit is strong enough and that no flow lacks a conduit.

**Example**

```python
FR = ["FR1", "FR2", "FR3", "FR4", "FR5", "FR6", "FR7"]

zones = {   # SL-T vectors (illustrative)
    "Z-ENT":  [1, 1, 1, 1, 1, 1, 1],
    "Z-DMZ":  [2, 2, 2, 2, 3, 3, 2],
    "Z-CTRL": [3, 3, 3, 1, 3, 3, 3],
    "Z-SIS":  [4, 4, 4, 1, 4, 3, 4],
}

conduits = {  # id: (zone A, zone B, SL-C of boundary solution)
    "C1": ("Z-ENT",  "Z-DMZ",  [2, 2, 2, 2, 3, 3, 2]),
    "C2": ("Z-DMZ",  "Z-CTRL", [3, 3, 3, 2, 3, 3, 2]),
    "C3": ("Z-CTRL", "Z-SIS",  [4, 4, 3, 1, 4, 3, 4]),
}

flows = [("Z-ENT", "Z-DMZ"), ("Z-DMZ", "Z-CTRL"), ("Z-ENT", "Z-CTRL")]

for cid, (a, b, sl_c) in conduits.items():
    need = [max(x, y) for x, y in zip(zones[a], zones[b])]
    gaps = [f"{FR[i]} (needs {need[i]}, has {sl_c[i]})"
            for i in range(7) if sl_c[i] < need[i]]
    label = f"{cid} {a}<->{b}"
    print(f"{label:<20}{'OK' if not gaps else 'GAP ' + '; '.join(gaps)}")

covered = {frozenset((a, b)) for a, b, _ in conduits.values()}
for a, b in flows:
    if frozenset((a, b)) not in covered:
        print(f"UNCONDUITED FLOW: {a} -> {b}")
```

**Output**

```text
C1 Z-ENT<->Z-DMZ    OK
C2 Z-DMZ<->Z-CTRL   GAP FR7 (needs 3, has 2)
C3 Z-CTRL<->Z-SIS   GAP FR3 (needs 4, has 3)
UNCONDUITED FLOW: Z-ENT -> Z-CTRL
```

**Interpretation.** Two conduits fall short of the strongest connected zone in one requirement each, and one observed flow (enterprise directly to control) has no conduit at all. The unconduited flow is the most serious finding, because it indicates a path around the model. The checker encodes the rule of thumb that a conduit should match the strongest connected zone per requirement. The real SL-T of each conduit comes from the risk assessment, and the flow list should come from observed traffic and not only from design documents.

### Mapping Controls to Foundational Requirements

| FR | Zone controls | Conduit controls | Verification evidence |
| --- | --- | --- | --- |
| FR 1 Identification and authentication | Unique accounts, multi-factor authentication for privileged and remote access, device identity | Authenticated tunnels and sessions, certificate-based endpoints | Account review, authentication tests, certificate inventory |
| FR 2 Use control | Role-based access, least privilege, restricted engineering rights | Per-flow authorization, jump host named-target lists | Permission review, access request records |
| FR 3 System integrity | Application allow-listing, signed firmware, controller mode discipline, change detection on logic | Communication integrity (signed or authenticated protocol modes), protocol validation | Hash baselines, integrity alerts, firmware verification |
| FR 4 Data confidentiality | Protected project files and credentials, encrypted storage where feasible | Encrypted channels over untrusted or shared paths | Configuration review, traffic inspection |
| FR 5 Restricted data flow | Internal segmentation, host-based restrictions | Default-deny firewalls, DMZ brokering, one-way gateways, VLAN and ACL controls as supporting layers | Rule review, reachability tests, observed-flow comparison |
| FR 6 Timely response to events | Local logging, endpoint and application logs | Boundary logging, passive monitoring, alerts on policy violations | Detection tests, log completeness checks |
| FR 7 Resource availability | Redundancy, backup, tested recovery | Rate limiting, storm control, redundant boundary devices | Failover tests, recovery drills |

Relevant system requirements include SR 5.1 (network segmentation), SR 5.2 (zone boundary protection), SR 5.3 (restrictions on general-purpose person-to-person communication), SR 5.4 (application partitioning), SR 1.13 (access via untrusted networks), and SR 6.2 (continuous monitoring). [Unverified: requirement numbering and titles differ between editions]

### Implementation Considerations

#### VLANs, Subnets, and Zones

A VLAN or subnet is an implementation mechanism and is not the same thing as a zone. Common patterns:

- One zone maps to one VLAN and subnet, with routing at a firewall. This is the simplest to reason about.
- Several VLANs form one zone when assets share requirements, with no filtering needed between them.
- One physical switch carries VLANs of several zones. The switch is shared infrastructure and must be hardened to the higher requirement, because a switch compromise or misconfiguration can defeat VLAN separation. [Inference: VLAN separation alone is generally considered a weaker boundary than a dedicated firewall, but strength depends on configuration and management access]
- Layer 2 industrial protocols (for example PROFINET real-time traffic) work only inside a Layer 2 domain, so the zone design must keep those peers together or use gateways.

#### Industrial DMZ Patterns

The industrial DMZ (often called Level 3.5 in the Purdue model) is the standard buffer between enterprise and control networks. Typical services are a historian replica, patch and antivirus update relay, file transfer staging, remote access broker, and a log collector. The principle is that no session spans the whole path. A session from the enterprise terminates in the DMZ and a separate, restricted session continues inward when needed.

**Refresher: Purdue Reference Model.** A layered model that groups industrial assets from field devices (Level 0) through control (Levels 1 and 2) and site operations (Level 3) to the enterprise (Levels 4 and 5), with the DMZ between operations and enterprise. It is a common starting vocabulary for zone boundaries, but zone design in IEC 62443 is driven by risk and shared requirements, not by level numbers.

#### Safety Systems

Safety instrumented systems act as the last automated barrier before a hazardous event. If an attacker can alter both the basic control logic and the safety logic through one shared path, the independence assumed in safety calculations is lost. Design practices:

- Put the SIS in its own zone with a restricted conduit.
- Avoid shared engineering tools and credentials between control and safety where possible, or protect them as a single high-value asset.
- Keep controller mode switches (for example run versus program) in the protected position outside maintenance windows.
- Treat an unexplained safety trip as a possible security event as well as a process event.

#### Remote Access

Remote access is a frequent weak point. Treat the entry point as a zone with brokered access.

- Terminate remote sessions on a jump host in a dedicated zone.
- Require multi-factor authentication, named accounts, and approval workflows.
- Time-limit sessions and record them.
- Restrict reachable targets to named hosts and ports.
- Disable always-on vendor connections unless justified and monitored.

#### Wireless and Mobile Assets

Wireless extends the boundary in ways cables do not. Use dedicated wireless zones, strong authentication and encryption (for example WPA3-Enterprise where supported), client isolation, and a controlled conduit into the control zone.

#### Legacy and Unpatchable Devices

Where a device cannot meet the SL-T, one option is compensation through architecture: isolate the device in its own zone, restrict its conduit to the minimum required flows, add passive monitoring, and plan replacement. Document the risk acceptance, the compensating controls, and a review date.

#### Brownfield Retrofit

Existing plants rarely have clean boundaries. A practical approach:

1. Discover assets and flows passively, because active scanning can disrupt fragile controllers.
2. Draw the as-found zone and conduit picture, including the undocumented paths.
3. Prioritize by consequence and exposure, usually starting with remote access, the IT/OT boundary, and the safety system.
4. Introduce conduits incrementally in maintenance windows, with rollback plans.
5. Re-measure observed flows after each change and update the model.

### Verifying the Achieved Security Level

SL-A is established by evidence, not by design intent.

| Method | What it checks | Notes |
| --- | --- | --- |
| Architecture and rule review | Conduit definitions, firewall and ACL rules, default-deny, shadowed or overly broad rules | Low risk, can be done on exported configurations |
| Observed-flow comparison | Whether actual traffic matches the documented conduits | Use passive monitoring, any unexplained flow is a finding |
| Reachability testing | That blocked paths are actually blocked and allowed paths work | Run in agreed windows, use read-only or low-impact tests on live control networks |
| Component evidence review | SL-C claims, certificate scope, firmware versions | Check that the certificate covers the installed model and version |
| Configuration and hardening audit | Services, accounts, protocols, logging, time synchronization | Compare against hardening baselines |
| Detection testing | That monitoring raises alerts for key policy violations | Lab replay or controlled tests |
| Resilience testing | Failover, backup restore, behavior under load | Lab or approved maintenance windows |
| Penetration testing | Resistance against defined attacker capability | Prefer lab replicas or staging, avoid aggressive testing of live controllers |

A simple tracking metric for conduit policy conformance is:

$$C_{flow} = \frac{N_{flows\ matching\ policy}}{N_{flows\ observed}} \times 100\%$$

where $N_{flows\ matching\ policy}$ counts observed cross-zone flows that appear in a conduit's allowed list and $N_{flows\ observed}$ counts all observed cross-zone flows. Treat each non-matching flow as an individual finding, since a high percentage can hide one critical unauthorized path.

### Change Management and Lifecycle

The model decays unless it is maintained. Typical triggers for revisiting zones, conduits, and SL-T:

- A new or changed remote access path, vendor connection, or cloud integration.
- A new device class, protocol, or network segment.
- A major firmware or software upgrade that changes capabilities.
- New vulnerability advisories or exploitation reports affecting zone assets.
- A security incident or near miss.
- A process change that alters consequence.
- A change in ownership, outsourcing, or service providers.
- A scheduled periodic review.

Each change record should reference the affected zones and conduits, and closing the change should include updating the zone and conduit diagram, the register, the firewall rule documentation, and the monitoring use cases.

### Worked Scenario

A beverage plant adds a new filling line and a vendor needs remote support.

1. The team defines the SUC as the new line's controllers, HMIs, switches, and its interfaces to the plant historian and to a vendor remote support service.
2. Consequence analysis finds that manipulation of the filler's dosing logic could cause product contamination, which is a high production and compliance consequence.
3. Partitioning produces a cell control zone, a safety zone for the line's safety controllers, an industrial DMZ, and a remote access zone, with conduits between them.
4. The initial risk of the cell control zone gives $RRF \approx 3$, so a detailed assessment sets an SL-T vector with higher values for restricted data flow, authentication, and system integrity than for confidentiality.
5. The design places the vendor on a jump host in the remote access zone, with multi-factor authentication, approval for each session, named target hosts, and session recording. No always-on tunnel is allowed.
6. Data export uses a Z3-initiated OPC UA connection to a historian replica in the DMZ. No inbound session from the DMZ to the control zone is allowed except the brokered engineering session.
7. A model check finds that the safety conduit gateway lacks the system integrity capability required by its target. A hardened gateway with signed firmware replaces the planned device.
8. Passive monitoring confirms that observed flows match the documented conduits. A discovered unmanaged laptop connection is isolated into a temporary zone and then removed.
9. The owner approves the Cybersecurity Requirement Specification, and the change process links future modifications to updating the model.

### Common Pitfalls

| Pitfall | Effect | Mitigation |
| --- | --- | --- |
| Treating a single SL number as the target for the whole plant | Over-spending in some areas, under-protecting in others | Set SL-T per zone and conduit, as a vector |
| Equating VLANs with zones | Boundaries that are not enforced, shared infrastructure ignored | Define zones by requirements and enforce them at conduits |
| Confusing SL-C with SL-A | A capable product is assumed to deliver security in a poor deployment | Verify the achieved level on the configured, installed system |
| Conduits that permit "any" | Zone boundaries without effect | Default deny with documented flows and owners |
| Undocumented paths (modems, dual-homed hosts, wireless bridges) | Flows that bypass conduits | Passive discovery, physical walkdowns, observed-flow comparison |
| Too many tiny zones | Unmanageable rule sets and operational friction | Group assets with identical requirements, simplify |
| Too few large zones | Large blast radius and weak differentiation | Split by consequence, exposure, and function |
| Shared credentials across zones | Segmentation defeated by stolen passwords | Unique accounts per zone, separate identity stores where justified |
| Jump host without hardening | The brokered path becomes the weakest link | Treat the jump host as a high-value asset with its own SL-T |
| Ignoring supporting infrastructure | Switches, time servers, and DNS become paths around the boundary | Include supporting infrastructure in zone and conduit scope |
| Safety sharing tools and networks with control | Common-cause failure under attack | Separate zone, restricted conduit, protected engineering access |
| No review after change | Model drifts from reality | Tie updates to management of change and periodic review |

### Limits and Uncertainty

- Security levels describe resistance against classes of attackers with assumed means, resources, skills, and motivation. Real adversaries do not map neatly onto them, and a high SL does not guarantee protection against any specific technique.
- The minimum-based zone capability estimate and the "conduit at least as strong as the strongest connected zone" convention are screening heuristics. The binding values come from the risk assessment and the evidence for the actual system.
- Risk scores, tolerable risk thresholds, and countermeasure effectiveness values are judgments and carry wide uncertainty. Document the rationale so the decisions can be reviewed.
- Requirement numbering, titles, and structure vary between editions of the standards, so verify against the edition the project is contracted to.
- Product capability depends on firmware version and configuration, so certificates and datasheets apply only to the evaluated versions.

**Conclusion**

Zones, conduits, and security levels give industrial networks a risk-driven structure. Zones collect assets with common security requirements. Conduits control and observe every path between zones. Security levels, expressed as target, capability, and achieved vectors across seven foundational requirements, state how strongly each zone and conduit must resist a defined class of attacker. Good practice starts with consequence and exposure, partitions the system into a manageable number of zones, documents every cross-zone flow in a conduit with default-deny enforcement and monitoring, separates safety, remote access, wireless, and legacy assets, and verifies the achieved level with evidence. Because plants change, the model is only as valuable as the change management that keeps it aligned with the real network.

**Related Topics**

- IEC 62443-3-2 Security Risk Assessment and Zone and Conduit Partitioning
- IEC 62443-3-3 System Security Requirements and Security Levels
- IEC 62443-4-2 Component Requirements and Capability Security Levels
- Industrial DMZ Design and Brokered IT/OT Data Exchange
- Industrial Firewalls and Protocol-Aware Deep Packet Inspection
- Unidirectional Gateways and Data Diodes
- Secure Remote Access for OT and Vendor Connections
- Safety Instrumented System Network Isolation and Cybersecurity
- Network Segmentation Strategies for Brownfield Plants
- Passive OT Network Monitoring for Observed-Flow Validation
- Threat Modeling and Risk Assessment for Industrial Networks
- Management of Change for Security Architecture