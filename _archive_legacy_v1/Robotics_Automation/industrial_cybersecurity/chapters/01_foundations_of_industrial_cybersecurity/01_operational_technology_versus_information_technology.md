## Operational Technology versus Information Technology


### Overview

**Information Technology (IT)** comprises the systems used to create, store, process, transmit, and secure data for business purposes: email, ERP, databases, web applications, and file services. **Operational Technology (OT)** comprises the hardware and software that detect or cause changes in physical processes through direct monitoring and control of devices, valves, motors, breakers, and other equipment. NIST SP 800-82 describes OT as encompassing industrial control systems (ICS), building automation, transportation systems, physical access control, and similar systems that interact with the physical world.

The core distinction is the consequence of failure. A compromised IT system typically results in data loss, financial damage, or privacy violations. A compromised OT system can result in physical damage, environmental release, injury, or loss of life, in addition to production loss.

**Key Points**

- IT protects data; OT protects physical processes and the safety of people and equipment.
- IT and OT have historically evolved separately, with different vendors, lifecycles, protocols, and cultures.
- Convergence (Industrial IoT, remote access, cloud analytics, MES/ERP integration) has removed much of the historical isolation, or "air gap," between them.
- Security practices cannot be transplanted directly from IT to OT without adaptation.

### Core Definitions

| Term | Definition |
| --- | --- |
| IT | Systems for enterprise data processing, communication, and business applications |
| OT | Systems that monitor and control physical processes and equipment |
| ICS | Umbrella term for control systems used in industrial production (SCADA, DCS, PLC-based systems) |
| SCADA | Supervisory Control and Data Acquisition: geographically distributed monitoring and control |
| DCS | Distributed Control System: process control within a single site (refineries, chemical plants) |
| PLC | Programmable Logic Controller: ruggedized real-time controller executing control logic |
| RTU | Remote Terminal Unit: field device that interfaces sensors and actuators with SCADA |
| HMI | Human-Machine Interface: operator display and control station |
| SIS | Safety Instrumented System: independent system that brings a process to a safe state |
| Historian | Time-series database storing process data |

### Architectural Comparison

The Purdue Enterprise Reference Architecture (PERA), and its adaptation in ISA/IEC 62443, is the conventional model for describing where IT and OT sit relative to each other.

```mermaid
flowchart TD
    subgraph IT["IT Domain"]
        L5["Level 5: Enterprise Network<br/>Corporate services, cloud"]
        L4["Level 4: Site Business Planning<br/>ERP, email, scheduling"]
    end
    DMZ["Level 3.5: Industrial DMZ<br/>Jump hosts, patch relay, historian replica"]
    subgraph OT["OT Domain"]
        L3["Level 3: Site Operations<br/>Historian, MES, engineering workstations"]
        L2["Level 2: Area Supervisory Control<br/>HMI, SCADA servers"]
        L1["Level 1: Basic Control<br/>PLCs, RTUs, DCS controllers"]
        L0["Level 0: Physical Process<br/>Sensors, actuators, drives"]
    end
    L5 --> L4
    L4 --> DMZ
    DMZ --> L3
    L3 --> L2
    L2 --> L1
    L1 --> L0
```

**Key Points**

- Levels 4 and 5 are generally IT-managed; Levels 0 to 3 are OT.
- Level 3.5 (the industrial demilitarized zone) mediates all traffic crossing the boundary and is a primary control point.
- Real environments frequently deviate from the model, with flat networks, undocumented pathways, and vendor remote-access links bypassing the DMZ.

### Detailed Comparison

#### Priorities: The CIA Triad versus the AIC Ordering

IT security traditionally prioritizes **Confidentiality, Integrity, Availability** in that order. OT typically inverts this, prioritizing **Availability and Safety**, then Integrity, then Confidentiality. This is a generalization; for example, proprietary recipes or process formulas can make confidentiality important in some OT contexts.

| Attribute | IT | OT |
| --- | --- | --- |
| Primary objective | Data protection | Safe, continuous physical process |
| Priority order | C, I, A | Safety, A, I, C |
| Failure impact | Data breach, financial loss | Physical damage, injury, environmental harm, outage |
| Acceptable downtime | Often tolerable (maintenance windows, reboots) | Often minimal or none; shutdowns can be costly or hazardous |

#### Performance and Timing

- **IT:** Latency and jitter are usually tolerable. Throughput is emphasized. Delays of hundreds of milliseconds are generally acceptable.
- **OT:** Many control loops are deterministic and real-time. Protection relays and motion control can require response in milliseconds or microseconds. Latency introduced by security tooling, such as deep inspection or encryption overhead, can degrade or break control.

For a control loop with a required cycle time $T_c$ and a security-induced added delay $\Delta t$, the loop remains viable only if:

$$T_{\text{total}} = T_{\text{process}} + \Delta t \le T_c$$

#### Lifecycle and Patching

| Attribute | IT | OT |
| --- | --- | --- |
| Asset lifespan | Roughly 3 to 5 years | Commonly 15 to 30+ years |
| Patching cadence | Frequent, often automated | Infrequent, tied to planned outages |
| Patch validation | Standard testing | Vendor certification often required; testing on production is risky |
| OS environment | Current, actively supported | Frequently legacy or end-of-life (for example, older Windows versions) |
| Vendor dependency | Moderate | High; unsupported changes may void support or affect safety certification |

Patching in OT may require full process shutdown, and patches can have unintended effects on control behavior. Compensating controls (segmentation, virtual patching, application allowlisting) are therefore common.

#### Protocols

IT relies on TCP/IP-based, security-aware protocols (HTTPS, TLS, SSH, SMB, LDAP). OT uses many industrial protocols, several of which were designed for trusted, isolated networks and originally lacked authentication or encryption.

| Protocol | Typical Use | Security Characteristics |
| --- | --- | --- |
| Modbus/TCP | PLC and device communication | No built-in authentication or encryption |
| DNP3 | Utilities, SCADA | Original specification lacks authentication; Secure Authentication (SA) extensions exist |
| EtherNet/IP (CIP) | Rockwell and other automation | Optional CIP Security available in newer implementations |
| PROFINET | Siemens and factory automation | Historically limited native security; depends on implementation |
| OPC Classic | Data exchange | Depends on DCOM, with a broad attack surface |
| OPC UA | Modern data exchange | Built-in authentication, signing, encryption (when configured) |
| IEC 61850 | Substation automation | GOOSE and Sampled Values are time-critical and historically unauthenticated; IEC 62351 addresses security |
| BACnet | Building automation | Limited native security; BACnet/SC adds it |

**Example: Modbus/TCP read request structure**

A Modbus/TCP frame consists of an MBAP header followed by a PDU. A "Read Holding Registers" request looks like this:

```plaintext
Transaction ID : 0x0001
Protocol ID    : 0x0000
Length         : 0x0006
Unit ID        : 0x01
Function Code  : 0x03   (Read Holding Registers)
Start Address  : 0x0000
Quantity       : 0x000A
```

Nothing in this frame authenticates the sender. Any host that can reach TCP port 502 can issue valid requests, which is why network segmentation and access control are foundational in OT.

#### Safety and Human Factors

OT environments are governed by functional safety standards (IEC 61508, IEC 61511). Security controls must not compromise safety functions. In OT, a security response such as isolating a host or rebooting a device can itself create a hazardous condition, so incident response must be coordinated with operations and safety personnel.

#### Organization and Culture

| Aspect | IT | OT |
| --- | --- | --- |
| Owner | CIO or CISO organization | Engineering, operations, plant management |
| Skills | Networking, systems, application security | Process engineering, control systems, instrumentation |
| Change management | Change advisory boards, agile | Management of Change (MOC) tied to safety review |
| Vendors | Commodity software and hardware vendors | Specialized automation vendors and system integrators |

Cultural friction between these teams is a common cause of security gaps, including unclear ownership of the boundary, inconsistent asset inventories, and conflicting priorities.

### Security Controls: Adapting IT Practices to OT

| Control Area | IT Approach | OT Adaptation |
| --- | --- | --- |
| Vulnerability scanning | Active, broad scans | Passive monitoring preferred; active scans can crash fragile devices |
| Endpoint protection | Antivirus and EDR agents | Application allowlisting; agents may be unsupported or add unacceptable load |
| Authentication | MFA, SSO, directory integration | Constrained by device capability; often shared accounts, so compensating controls are needed |
| Encryption | TLS everywhere | Latency and device limitations; used selectively (for example, OPC UA, VPNs at boundaries) |
| Monitoring | SIEM with log collection | Network-based OT monitoring using deep packet inspection of industrial protocols |
| Backup and recovery | Frequent backups, fast restore | Backups of controller logic, configurations, and HMI projects; restore tied to process state |
| Network design | Flat or VLAN-segmented | Zones and conduits per IEC 62443, with a DMZ between IT and OT |

**Example: Firewall rule concept for the IT/OT boundary (illustrative pseudo-policy)**

```plaintext
# Deny by default between zones
DENY   any            -> any

# Allow historian replication from OT to DMZ only
ALLOW  OT-Historian   -> DMZ-Historian-Replica   tcp/1433   (SQL replication)

# Allow IT users to reach the DMZ replica, never OT directly
ALLOW  IT-Analytics   -> DMZ-Historian-Replica   tcp/443

# Remote access via hardened jump host with MFA
ALLOW  DMZ-JumpHost   -> OT-EngWorkstation       tcp/3389   (session logged)
```

The pattern is to keep IT from initiating connections directly into OT, and to keep data flowing outward via replicas rather than inward via direct access.

### Convergence and Its Risks

Drivers of IT/OT convergence include predictive maintenance, remote operations, digital twins, supply chain integration, and analytics. The consequences for security include:

- **Expanded attack surface:** Corporate malware and ransomware can reach OT through shared credentials, flat networks, or remote access paths.
- **Bidirectional impact:** IT incidents can force OT shutdowns as a precaution, even when OT is not directly compromised (the 2021 Colonial Pipeline incident is a widely cited example of this pattern, where the IT-side ransomware attack led to a precautionary halt of pipeline operations).
- **Inherited IT vulnerabilities:** OT hosts running commodity operating systems inherit their vulnerability classes.
- **Supply chain and third-party access:** Vendor maintenance connections are a recurring weak point.

**Example: Illustrative attack path across the IT/OT boundary**

```mermaid
flowchart LR
    A["Phishing email<br/>(IT user)"] --> B["Credential theft<br/>on IT workstation"]
    B --> C["Lateral movement<br/>in corporate network"]
    C --> D["Pivot via shared<br/>credentials or VPN"]
    D --> E["Access to jump host<br/>in industrial DMZ"]
    E --> F["Reach engineering<br/>workstation (Level 3)"]
    F --> G["Modify PLC logic<br/>or disrupt HMI"]
```

### Relevant Standards and Frameworks

| Standard / Framework | Scope |
| --- | --- |
| ISA/IEC 62443 | Series covering security for industrial automation and control systems (zones, conduits, security levels, product and system requirements) |
| NIST SP 800-82 | Guide to OT security |
| NIST Cybersecurity Framework | Risk-based framework applicable across IT and OT |
| IEC 61511 / IEC 61508 | Functional safety, relevant where security intersects with safety |
| NERC CIP | Mandatory standards for the North American bulk electric system |
| MITRE ATT&CK for ICS | Knowledge base of adversary tactics and techniques against ICS |
| NIS2 (EU) | Regulatory requirements for essential and important entities, including many operators of industrial infrastructure |

### Summary Comparison Matrix

| Dimension | IT | OT |
| --- | --- | --- |
| Focus | Data and business services | Physical processes and safety |
| Top priority | Confidentiality | Safety and availability |
| Lifecycle | Short | Long |
| Patching | Frequent | Constrained and scheduled |
| Timing | Latency tolerant | Deterministic, real-time |
| Protocols | Standard, security-aware | Industrial, often unauthenticated |
| Scanning | Active | Passive or carefully controlled |
| Failure consequence | Data and financial loss | Physical, environmental, and safety impact |
| Governance | IT security policy | Engineering and safety management |

Behavior of specific devices, vendors, and protocol implementations varies; all controls should be validated against vendor documentation and tested in a non-production environment before deployment.

**Conclusion**

IT and OT share technologies but differ fundamentally in objectives, constraints, and consequences. Effective industrial cybersecurity requires understanding these differences, adapting IT controls to OT realities, and building joint governance between IT, OT, and safety functions. Architectural models such as the Purdue Model and IEC 62443 zones and conduits provide the structure for managing the boundary between the two domains.

**Related Topics**

- Purdue Enterprise Reference Architecture
- ISA/IEC 62443 zones, conduits, and security levels
- Industrial control system components (PLC, RTU, DCS, SCADA, HMI)
- Industrial protocols and their security weaknesses
- Industrial DMZ design
- OT asset inventory and passive network monitoring
- MITRE ATT&CK for ICS
- Safety Instrumented Systems and security interaction
- Secure remote access for OT
- IT/OT incident response coordination