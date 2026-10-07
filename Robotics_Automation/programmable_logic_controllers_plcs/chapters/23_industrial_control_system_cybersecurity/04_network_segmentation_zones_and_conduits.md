## Network Segmentation, Zones, and Conduits


### Overview

**Network segmentation** is the practice of dividing a network into smaller, isolated parts so that communication between parts is explicitly controlled and a compromise or fault in one part does not spread freely to others. In industrial environments, segmentation limits both cyberattack propagation and the effect of accidental faults such as broadcast storms or misconfigured devices.

**ISA/IEC 62443** (the international standard series for cybersecurity of Industrial Automation and Control Systems, IACS) formalizes segmentation through two concepts:

- A **zone** is a logical or physical grouping of assets that share common security requirements.
- A **conduit** is a logical grouping of communication channels connecting two or more zones, with defined security controls applied to that traffic.

A **Programmable Logic Controller (PLC)** is a ruggedized real-time controller that executes a cyclic scan of inputs, logic, and outputs. PLCs are the assets most often placed inside protected zones, because they directly command physical equipment and typically lack strong built-in authentication.

**Key Points**

- Segmentation reduces attack surface, limits lateral movement, contains faults, and supports safety by keeping safety controllers apart from general-purpose traffic.
- Zones group assets by shared risk, function, and consequence, not merely by IP subnet.
- All inter-zone communication should traverse a conduit where it can be filtered, authenticated, and monitored.
- Each zone and conduit is assigned a **Target Security Level (SL-T)** derived from a risk assessment.
- Real behavior of switches, firewalls, and controllers varies by vendor and firmware; validate designs against product documentation and site safety requirements.

### Why Segmentation Matters in OT

| Driver | Explanation |
| --- | --- |
| Insecure legacy protocols | Modbus/TCP, many fieldbus and vendor protocols lack authentication and encryption, so network reachability is effectively authorization |
| Limited patching | Controllers are patched rarely, so compensating network controls carry much of the protection |
| Lateral movement | Attackers who reach one host (for example via phishing on an office PC) pivot toward controllers |
| Fault containment | Broadcast/multicast storms, duplicate IP addresses, and misbehaving devices can disrupt determinism across a flat network |
| Safety impact | A compromised safety controller can defeat protective functions |
| Regulatory and contractual | IEC 62443, NIST SP 800-82, NERC CIP, and NIS2-aligned programs expect segmentation |

### Foundational Concepts

#### Zones

A zone contains assets with **common security requirements**, typically determined by:

- Functional role (basic control, supervisory, engineering, safety)
- Consequence of compromise (safety, environmental, production, financial)
- Criticality and required security level
- Physical location or ownership
- Connectivity needs and trust level (for example vendor-managed equipment)
- Lifecycle constraints (legacy unsupported systems grouped for compensating controls)

Zones may be **physical** (a cabinet, a building) or **logical** (a VLAN, a set of devices spanning locations). Zones can be nested or subdivided; a plant zone may contain per-line cell zones.

#### Conduits

A conduit is not just a cable; it is the **set of channels plus the controls** applied to them. A conduit may contain:

- A firewall or Layer 3 ACL enforcing allowed sources, destinations, protocols, and ports
- Deep packet inspection of industrial protocols (function-code filtering)
- Authenticated and encrypted tunnels (VPN, TLS, OPC UA security, CIP Security)
- Unidirectional gateways (data diodes)
- Protocol brokers or proxies (for example jump hosts, MQTT brokers)
- Monitoring taps or SPAN feeds to an OT-aware intrusion detection system

A conduit connecting only two zones is common; a conduit can also bridge several.

#### Security Levels

| Level | Protection Goal |
| --- | --- |
| SL 1 | Casual or coincidental violation |
| SL 2 | Intentional violation, simple means, low resources |
| SL 3 | Intentional violation, sophisticated means, IACS-specific skills, moderate resources |
| SL 4 | Intentional violation, sophisticated means, extended resources, high motivation |

The design goal is $SL\text{-}A \ge SL\text{-}T$ for each zone and conduit, where $SL\text{-}A$ is the level actually achieved and $SL\text{-}T$ is the target from the risk assessment. Values are assigned per Foundational Requirement, with **FR 5 (Restricted Data Flow)** being the requirement most directly implemented by segmentation.

### Reference Architecture: Purdue Model and IDMZ

The **Purdue Model** arranges industrial assets in functional levels: Level 0 (process: sensors, actuators), Level 1 (basic control: PLCs, RTUs), Level 2 (area supervisory: HMIs, SCADA clients), Level 3 (site operations: historian, MES, engineering workstations), Level 3.5 (**Industrial Demilitarized Zone, IDMZ**), and Levels 4-5 (business and enterprise IT). It is widely used as a starting point for defining zones, but modern connectivity (IIoT, cloud, wireless, remote vendor access) means it is a guide rather than a strict template.

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 470" width="780" height="470" font-family="monospace" font-size="12">
<title>(svg_diagram) Zones and Conduits in an Industrial Network</title>
<rect x="0" y="0" width="780" height="470" fill="#ffffff" stroke="#999999" />
<text x="390" y="22" text-anchor="middle" font-weight="bold">(svg_diagram) Zones and Conduits in an Industrial Network</text>
<rect x="30" y="40" width="720" height="60" fill="#e8f0ff" stroke="#000000" />
<text x="45" y="62" font-weight="bold">Zone A: Enterprise (Levels 4-5)</text>
<text x="45" y="82">ERP, email, corporate services</text>
<rect x="30" y="130" width="720" height="60" fill="#fff3cd" stroke="#000000" stroke-dasharray="6,3" />
<text x="45" y="152" font-weight="bold">Zone B: IDMZ (Level 3.5)</text>
<text x="45" y="172">Jump host, patch relay, historian replica</text>
<rect x="30" y="220" width="720" height="55" fill="#e6f4ea" stroke="#000000" />
<text x="45" y="242" font-weight="bold">Zone C: Site Operations (Level 3)</text>
<text x="45" y="262">Historian, MES, engineering workstation</text>
<rect x="30" y="305" width="220" height="90" fill="#e6f4ea" stroke="#000000" />
<text x="45" y="327" font-weight="bold">Zone D1: Line 1 cell</text>
<text x="45" y="347">PLC, HMI, drives</text>
<rect x="280" y="305" width="220" height="90" fill="#e6f4ea" stroke="#000000" />
<text x="295" y="327" font-weight="bold">Zone D2: Line 2 cell</text>
<text x="295" y="347">PLC, HMI, drives</text>
<rect x="530" y="305" width="220" height="90" fill="#fde8e8" stroke="#000000" />
<text x="545" y="327" font-weight="bold">Zone E: Safety</text>
<text x="545" y="347">Safety PLC (SIS)</text>
<line x1="390" y1="100" x2="390" y2="130" stroke="#c00000" stroke-width="3" />
<text x="400" y="120" fill="#c00000">Conduit C1</text>
<line x1="390" y1="190" x2="390" y2="220" stroke="#c00000" stroke-width="3" />
<text x="400" y="210" fill="#c00000">Conduit C2</text>
<line x1="140" y1="275" x2="140" y2="305" stroke="#c00000" stroke-width="3" />
<text x="150" y="295" fill="#c00000">C3</text>
<line x1="390" y1="275" x2="390" y2="305" stroke="#c00000" stroke-width="3" />
<text x="400" y="295" fill="#c00000">C4</text>
<line x1="640" y1="275" x2="640" y2="305" stroke="#c00000" stroke-width="3" />
<text x="650" y="295" fill="#c00000">C5 (restricted)</text>

<text x="390" y="430" text-anchor="middle">Every inter-zone path is a conduit with defined controls</text>

<text x="390" y="450" text-anchor="middle">No direct enterprise-to-controller paths</text>

</svg>

### Zone and Conduit Design Process (IEC 62443-3-2)

```mermaid
flowchart TD
    A[Identify System Under Consideration and boundary] --> B[Inventory assets and communication flows]
    B --> C[Initial high-level risk assessment]
    C --> D[Partition assets into zones by function, risk, and consequence]
    D --> E[Identify conduits between zones]
    E --> F[Detailed risk assessment per zone and conduit]
    F --> G[Assign SL-T]
    G --> H[Define controls per conduit: firewall rules, protocols, authentication, monitoring]
    H --> I[Implement, verify SL-A, document in requirements specification]
    I --> J[Operate, monitor, review on change]
    J --> F
```

**Practical criteria for drawing zone boundaries**

1. Group assets with the same **consequence** if compromised.
2. Separate **safety systems** from basic process control.
3. Separate **engineering and remote access** functions from operational devices.
4. Isolate **legacy or unpatchable** assets so compensating controls can be concentrated.
5. Separate **third-party managed** or untrusted assets.
6. Keep each **production cell or line** independent where the process allows, so an incident in one cell does not stop the others.
7. Avoid excessive fragmentation: every zone creates rules and operational overhead.

### Implementation Techniques

#### Layered Segmentation Methods

| Method | Description | Strength | Limitation |
| --- | --- | --- | --- |
| Physical separation | Separate switches, cabling, or air gap | Strongest isolation | Costly; "air gaps" are often bypassed by USB, modems, or undocumented links |
| VLANs (802.1Q) | Layer 2 logical separation on shared switches | Cheap, flexible | Not a security boundary alone; misconfiguration (trunk ports, native VLAN) can allow VLAN hopping |
| Layer 3 routing with ACLs | Router or L3 switch filters between subnets | Simple, fast | Stateless; limited protocol awareness |
| Stateful firewall | Tracks sessions; allow-list rules | Solid inter-zone control | Requires rule management; latency to consider |
| Industrial firewall / DPI | Understands protocols (Modbus, CIP, S7, DNP3, OPC) and function codes | Can block unsafe commands (for example CPU stop, program download) | Vendor support varies; testing required |
| Unidirectional gateway (data diode) | Hardware-enforced one-way flow | Prevents return traffic entirely | Only suits one-way use cases such as historian export |
| Private VLAN / port isolation | Devices in the same VLAN cannot talk to each other | Limits lateral movement within a cell | Not suited where devices legitimately peer |
| Microsegmentation / host firewalls | Policy per device or workload | Fine-grained | Agent support on controllers is limited or absent |
| Encrypted tunnels | IPsec, TLS, OPC UA SignAndEncrypt, CIP Security | Protects data in transit and authenticates endpoints | Device capability and latency constraints |

#### Sample VLAN and Addressing Plan

```plaintext
VLAN 10   Site Operations (L3)     10.10.10.0/24   Historian, MES, EWS
VLAN 20   Line 1 Cell (L1-2)       10.10.20.0/24   PLC-L1, HMI-L1a, HMI-L1b, drives
VLAN 30   Line 2 Cell (L1-2)       10.10.30.0/24   PLC-L2, HMI-L2a, HMI-L2b, drives
VLAN 40   Safety                   10.10.40.0/28   Safety PLC, safety I/O
VLAN 50   Network Management       10.10.50.0/24   Switch and firewall management
VLAN 99   IDMZ                     10.10.99.0/24   Jump host, replica, patch relay
```

Addresses are illustrative. Keep unused ports disabled and in an unused "parking" VLAN, and do not use VLAN 1 for production traffic.

#### Sample Conduit Rule Set

```plaintext
Conduit C2: IDMZ (VLAN 99) -> Site Ops (VLAN 10)
  ALLOW  Jump-Host          -> EWS-01           TCP/3389 (RDP)   MFA-gated, session recorded
  ALLOW  Patch-Relay        -> Servers          TCP/443          scheduled window
  DENY   ANY                -> ANY              log and alert

Conduit C3: Site Ops (VLAN 10) -> Line 1 Cell (VLAN 20)
  ALLOW  EWS-01             -> PLC-L1           TCP/44818 (EtherNet/IP) time-restricted, logged
  ALLOW  Historian          -> PLC-L1           TCP/4840 (OPC UA, signed and encrypted)
  ALLOW  HMI-L1a/b          -> Historian        TCP/4840
  DENY   ANY                -> PLC-L1           log and alert

Conduit C5: Line 1 Cell (VLAN 20) <-> Safety (VLAN 40)
  ALLOW  PLC-L1             -> Safety-PLC       vendor safety protocol, specific ports only
  DENY   EWS-01             -> Safety-PLC       programming access via dedicated, key-controlled path only
  DENY   ANY                -> ANY              log and alert
```

Port numbers are common defaults (EtherNet/IP 44818, OPC UA 4840, Modbus/TCP 502, S7comm 102, RDP 3389) and depend on configuration. Rules should be as specific as possible (source host, destination host, port, direction, time) rather than subnet-wide.

#### Conduit Control Selection by Security Level

| Aspect | SL 1 target | SL 2 target | SL 3 target |
| --- | --- | --- | --- |
| Filtering | Stateful firewall or ACL | Stateful firewall with host-level allow-lists | Protocol-aware inspection and function-code filtering |
| Remote access | Authenticated VPN | MFA, brokered via IDMZ | MFA, brokered, session recording, time-boxed approval |
| Encryption | Where supported | Where supported, preferred for cross-zone | Required for sensitive conduits where devices allow |
| Monitoring | Firewall logs | Central logging, passive OT monitoring | OT-aware IDS with baselines and alerting |
| Management plane | Separate credentials | Dedicated management VLAN | Out-of-band or separated management network with MFA |

[Inference] These are representative patterns, not normative requirements. The actual controls come from the detailed risk assessment and the system requirements in IEC 62443-3-3.

### Traffic Flow Patterns

**Data northbound (OT to IT):** replicate rather than reach through. A historian in Level 3 sends data outward to a replica in the IDMZ; business users query the replica.

**Commands southbound (IT/vendor to OT):** terminate the session in the IDMZ on a jump host, authenticate with MFA, then open a separate, restricted session to the target.

```mermaid
flowchart LR
    U[Remote engineer] --> VPN[MFA VPN or ZTNA]
    VPN --> JH[IDMZ jump host, session recorded]
    JH -->|Conduit C2, RDP only| EWS[Engineering workstation, Site Ops]
    EWS -->|Conduit C3, engineering protocol only| PLC[PLC in cell zone]
    HIST[Historian, Site Ops] -->|OT-initiated replication| REP[Historian replica, IDMZ]
    REP -->|Conduit C1, HTTPS| ERP[Business users, Enterprise]
```

### Special Zones

#### Safety Instrumented Systems

Safety controllers are placed in **dedicated zones** with tightly limited conduits. Programming access is restricted (for example key switch in RUN, dedicated engineering path), and the safety function must never depend on a network path that could be attacked. IEC 61511 requires security risk assessment for SIS, and hardwired independent safety layers remain essential.

#### Wireless, Cellular, and IIoT

Wireless links, cellular routers, and cloud-connected IIoT gateways create paths that bypass the IDMZ. Treat each as its own zone with its own conduit controls, and document it in the asset and flow inventory.

#### Vendor and Contractor Equipment

Place vendor-managed skids, packaged machines, and contractor laptops in dedicated zones, connect them through firewalls with narrowly defined conduits, and use a quarantine or staging network for laptops before they enter the plant network.

#### Legacy Assets

Unsupported systems (for example old Windows-based HMIs) are grouped in a restricted zone with compensating controls: no internet access, strict allow-lists, application allowlisting, and enhanced monitoring.

### Monitoring and Validation

- **Passive monitoring:** Use SPAN ports or network TAPs to feed an OT-aware IDS/asset discovery platform without injecting traffic into control networks.
- **Baseline communication:** Record which hosts communicate, over what protocols and function codes; alert on deviations (a new host issuing a CPU stop, a program download outside a maintenance window).
- **Firewall rule review:** Review rules periodically; remove unused rules; verify that "deny and log" precedes any implicit allow.
- **Segmentation testing:** Verify that blocked paths are actually blocked, using coordinated tests. Active scanning of live controllers should be avoided or carefully coordinated, since some older devices may fault under unexpected traffic. [Inference] Behavior varies by device and firmware.
- **Configuration backup:** Keep versioned backups of switch, firewall, and controller configurations for recovery and drift detection.

### Operational Considerations

- **Determinism:** Inspect only what is needed on time-critical control paths; PROFINET IRT, EtherNet/IP with CIP Motion, and similar real-time traffic are usually kept within a cell and not routed through firewalls. Test latency and jitter impact.
- **Multicast and broadcast:** Configure IGMP snooping and querier, and limit broadcast domains, so segmentation improves rather than harms industrial traffic.
- **Fail-safe behavior:** The process must continue safely if a firewall or upper-level network fails; basic control and safety must not depend on Levels 3-5.
- **Redundancy:** Use redundant firewalls or ring topologies (for example MRP, PRP, HSR, RSTP) so segmentation devices do not become single points of failure.
- **Change management:** Rule and VLAN changes go through management of change (MOC) with approval from operations, and are tested outside production where possible.
- **Documentation:** Maintain current network diagrams, zone and conduit registers, and rule justifications.

### Zone and Conduit Register (Documentation Example)

**Example**

| ID | Type | Assets / Endpoints | SL-T | Controls |
| --- | --- | --- | --- | --- |
| Z-D1 | Zone | PLC-L1, HMI-L1a/b, drives | SL 2 | Cell VLAN, port security, allowlisted hosts |
| Z-E | Zone | Safety PLC | SL 3 | Dedicated VLAN, restricted programming path, alerting on any access |
| Z-B | Zone | Jump host, replica, patch relay | SL 3 | Hardened hosts, MFA, session recording |
| C-C2 | Conduit | Z-B to Z-C | SL 3 | RDP only from jump host, logging |
| C-C3 | Conduit | Z-C to Z-D1 | SL 2 | Named hosts, EtherNet/IP and OPC UA only, logging |
| C-C5 | Conduit | Z-D1 to Z-E | SL 3 | Specific safety protocol only, all other traffic denied |

SL-T values are illustrative; assign them from the risk assessment.

### Worked Scenario

**Example**

*Situation:* A plant network is flat: office PCs, HMIs, PLCs, and a safety controller share one subnet. Ransomware executes on an office PC and begins scanning for SMB shares.

*Before segmentation:* The malware reaches HMIs and the engineering workstation; operators shut down production to protect equipment, and recovery is slow because PLC backups are on the compromised network.

*Changes:*

1. Deploy a firewall pair between enterprise and control networks and create an IDMZ.
2. Create VLANs and zones per line, a site operations zone, and a dedicated safety zone.
3. Define conduits with explicit allow rules and default deny with logging.
4. Move backups of PLC programs to an offline or IDMZ-protected repository.
5. Add passive monitoring at the site operations and cell boundaries.

**Output**

- A repeat infection stays within the enterprise zone; firewall logs show denied attempts toward the IDMZ and cell zones, and production continues.
- An alert is raised when an unexpected host attempts a connection to PLC ports, allowing investigation before any process impact.

### Common Mistakes

- Treating VLANs alone as a security boundary without inter-VLAN filtering.
- Using "allow any" or subnet-wide rules in conduits, which defeat zone separation.
- Defining zones purely by IP subnet or location instead of shared risk and function.
- Creating so many zones that operations cannot maintain the rules, leading to exceptions and bypasses.
- Leaving management interfaces of switches and firewalls on production VLANs with default credentials.
- Allowing direct routes from IT to Level 1-2, bypassing the IDMZ.
- Forgetting undocumented paths: cellular modems, vendor VPN appliances, dual-homed engineering laptops, USB media.
- Placing safety controllers on the same open network as basic control without dedicated conduits.
- Segmenting only vertically and leaving each cell flat, so lateral movement within a cell remains unrestricted.
- Deploying inspection devices in real-time paths without testing latency, jitter, and failure behavior.
- Treating segmentation as a one-time project instead of maintaining and reviewing it as connectivity changes.

**Conclusion**

Network segmentation with zones and conduits gives industrial networks a structured way to contain risk: assets are grouped by shared function and consequence into zones, and every communication path between zones is treated as a conduit with defined, monitored controls. Effective designs start from a documented risk assessment, derive SL-T per zone and conduit, use layered techniques (VLANs, stateful and protocol-aware firewalls, an IDMZ, unidirectional gateways where justified), isolate safety and legacy systems, and preserve determinism and fail-safe operation. Sustained value depends on monitoring, rule review, and change management. Specifics vary by vendor, industry, and jurisdiction, so validate implementations against product documentation, site safety requirements, and applicable standards such as ISA/IEC 62443 and NIST SP 800-82.

**Related Topics**

- ISA/IEC 62443-3-2 risk assessment and zone/conduit partitioning in detail
- Industrial DMZ design and firewall rule engineering
- Industrial protocol inspection (Modbus, EtherNet/IP CIP, PROFINET, S7comm, DNP3, OPC UA)
- Data diodes and unidirectional gateways
- Secure remote access architecture for vendors and engineers
- Passive OT network monitoring and anomaly detection
- VLAN hardening, port security, and industrial switch configuration
- Redundant industrial network topologies (MRP, PRP, HSR, RSTP)
- Cybersecurity for Safety Instrumented Systems
- Zero trust principles applied to OT