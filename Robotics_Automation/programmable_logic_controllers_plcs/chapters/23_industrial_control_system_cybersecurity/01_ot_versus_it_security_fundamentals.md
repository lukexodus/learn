## OT Versus IT Security Fundamentals


### Overview

**Information Technology (IT)** systems process, store, and transmit business data (email, ERP, file servers, databases, web services). **Operational Technology (OT)** systems monitor and control physical processes and equipment (PLCs, RTUs, DCS controllers, HMIs, SCADA servers, drives, safety systems, and the networks connecting them). Both use similar underlying technologies (Ethernet, TCP/IP, Windows, Linux), but their **priorities, constraints, and consequences of failure** differ sharply. Security practices that are routine in IT can be unsafe or impractical in OT if applied without adaptation.

An **Industrial Control System (ICS)** is the collective term for control systems and associated instrumentation used to operate industrial processes. A **Programmable Logic Controller (PLC)** is a ruggedized real-time controller that executes a cyclic scan of inputs, program logic, and outputs to control machinery.

**Key Points**

- IT security prioritizes **Confidentiality, Integrity, Availability (CIA)**; OT security commonly prioritizes **Safety, Availability, Integrity, then Confidentiality** (sometimes expressed as AIC, or "SRIC").
- OT consequences include physical damage, environmental release, injury, and production loss, not just data loss.
- OT assets have long lifecycles, limited patching windows, and legacy protocols lacking authentication.
- Effective OT security combines IT-derived controls (segmentation, monitoring, access control) with OT-specific constraints (determinism, safety, vendor support).
- Specific figures, lifecycles, and behavior vary by industry, vendor, and site; verify against site documentation and applicable standards.

### Core Differences

| Aspect | IT Environment | OT Environment |
| --- | --- | --- |
| Primary objective | Protect data | Protect physical process, people, and uptime |
| Priority order | Confidentiality, Integrity, Availability | Safety, Availability, Integrity, Confidentiality |
| Impact of failure | Data breach, financial or reputational loss | Injury, equipment damage, environmental harm, outage |
| Asset lifecycle | Roughly 3-5 years | Often 15-30+ years |
| Patching | Frequent, automated, reboot tolerated | Infrequent, scheduled around outages, vendor-validated |
| Availability tolerance | Downtime often tolerable (minutes to hours) | Continuous operation; unplanned stops costly or hazardous |
| Timing | Latency tolerant | Deterministic, real-time (millisecond or microsecond jitter sensitivity) |
| Protocols | HTTP(S), SMB, SSH, SQL, TLS | Modbus, EtherNet/IP (CIP), PROFINET, PROFIBUS, DNP3, OPC UA/DA, S7comm, IEC 60870-5-104, IEC 61850 |
| Authentication in protocols | Common (TLS, Kerberos) | Often absent in legacy protocols |
| Operating systems | Current mainstream OS versions | Mix of embedded RTOS, firmware, and legacy Windows |
| Endpoint agents | Standard (EDR, antivirus) | Often unsupported or risky on controllers |
| Change management | Rapid, agile | Formal, tested, often requires shutdown windows |
| Personnel | IT staff, security teams | Control engineers, operators, maintenance technicians |
| Support model | Broad vendor ecosystem | Single-vendor, integrator-dependent |
| Network topology | Dynamic, routable | Structured, often flat, mostly static |
| Environment | Climate-controlled data centers, offices | Heat, dust, vibration, EMI, remote sites |

### The CIA Triad Versus Safety-Centered Priorities

#### IT: Confidentiality First

Loss of confidentiality (for example, database theft) is often the most serious IT outcome, so encryption, access control, and data loss prevention are emphasized.

#### OT: Availability, Integrity, and Safety First

- **Safety:** Controls must not compromise the ability of safety systems (for example a Safety Instrumented System, SIS) to bring the process to a safe state.
- **Availability:** A process that halts unexpectedly can damage equipment (for example solidification in pipes, thermal shock) or create hazards.
- **Integrity:** Modified setpoints, ladder logic, or firmware can cause unsafe conditions without any data being "stolen."
- **Confidentiality:** Still relevant (recipes, process know-how, intellectual property), but typically ranked lower.

### Architecture Reference: The Purdue Model

The **Purdue Enterprise Reference Architecture (PERA)**, adapted by ISA-95 and used in ISA/IEC 62443, organizes control system networks into hierarchical levels.

| Level | Name | Examples |
| --- | --- | --- |
| 5 | Enterprise Network | Corporate IT, cloud services |
| 4 | Site Business Planning | ERP, scheduling, email |
| 3.5 | Industrial Demilitarized Zone (IDMZ) | Jump servers, patch relays, historian replicas, remote access gateways |
| 3 | Site Operations | MES, historians, engineering workstations, domain controllers for OT |
| 2 | Area Supervisory Control | HMIs, SCADA clients, operator stations |
| 1 | Basic Control | PLCs, RTUs, DCS controllers, safety controllers |
| 0 | Process | Sensors, actuators, drives, valves |

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 470" width="760" height="470" font-family="monospace" font-size="12">
<title>(svg_diagram) Purdue Model with Industrial DMZ</title>
<rect x="0" y="0" width="760" height="470" fill="#ffffff" stroke="#999999" />
<text x="380" y="22" text-anchor="middle" font-weight="bold">(svg_diagram) Purdue Model with Industrial DMZ</text>
<rect x="40" y="40" width="680" height="50" fill="#e8f0ff" stroke="#000000" />
<text x="60" y="70">Level 5 / 4: Enterprise and Site Business (IT)</text>
<rect x="40" y="100" width="680" height="55" fill="#fff3cd" stroke="#000000" stroke-dasharray="6,3" />
<text x="60" y="122">Level 3.5: Industrial DMZ (IDMZ)</text>
<text x="60" y="142">Jump host, patch server, historian replica, protocol break</text>
<rect x="40" y="170" width="680" height="50" fill="#e6f4ea" stroke="#000000" />
<text x="60" y="200">Level 3: Site Operations (MES, historian, engineering workstation)</text>
<rect x="40" y="230" width="680" height="50" fill="#e6f4ea" stroke="#000000" />
<text x="60" y="260">Level 2: Area Supervisory (HMI, SCADA client)</text>
<rect x="40" y="290" width="680" height="50" fill="#e6f4ea" stroke="#000000" />
<text x="60" y="320">Level 1: Basic Control (PLC, RTU, safety controller)</text>
<rect x="40" y="350" width="680" height="50" fill="#f3e8ff" stroke="#000000" />
<text x="60" y="380">Level 0: Process (sensors, actuators, drives)</text>
<line x1="380" y1="90" x2="380" y2="100" stroke="#c00000" stroke-width="2" />
<line x1="380" y1="155" x2="380" y2="170" stroke="#c00000" stroke-width="2" />
<text x="392" y="98" fill="#c00000">firewall</text>
<text x="392" y="165" fill="#c00000">firewall</text>

<text x="380" y="430" text-anchor="middle">No direct IT-to-OT traffic: all flows terminate in the IDMZ</text>

</svg>

**Key concept:** No direct sessions should traverse from IT (Levels 4-5) to control levels (0-2); traffic terminates in the IDMZ, where brokered services (jump hosts, replicated data) mediate access. Modern architectures also include cloud connectivity and Industrial IoT that blur Purdue boundaries, so the model is a conceptual guide rather than a strict rule.

### Threat Landscape

**Threat actors:** criminal ransomware groups, nation-state actors, hacktivists, insiders, and untrained or careless contractors.

**Representative categories of incidents (historical)**

| Category | Description |
| --- | --- |
| Targeted ICS malware | Stuxnet (PLC logic manipulation of centrifuge control), Industroyer/CrashOverride (power grid protocols), TRITON/TRISIS (Safety Instrumented System targeting), PIPEDREAM/INCONTROLLER (modular ICS attack framework) |
| IT-origin ransomware with OT impact | Attacks on IT systems that force shutdown of production for safety or business-continuity reasons even if OT was not directly infected |
| Remote access abuse | Compromised VPN credentials, exposed remote desktop, vendor remote access |
| Supply chain compromise | Tampered software updates, compromised integrators |
| Internet-exposed devices | PLCs or HMIs reachable from the internet (findable via scanning services) |

### Why OT Is Hard to Secure

- **Insecure-by-design protocols:** Modbus/TCP and many legacy fieldbus protocols have no authentication or encryption, so any device with network access can issue read/write commands.
- **Function-code abuse:** Valid protocol commands (write coil, download program, stop CPU) can be used maliciously, and are indistinguishable from legitimate engineering activity without context.
- **Legacy and unsupported systems:** Windows XP/7-era HMIs and engineering stations persist because the control software is certified only for that OS.
- **Fragile network stacks:** Some older controllers can crash or fault when scanned aggressively, malformed, or flooded. [Inference] Behavior varies by device and firmware version.
- **Availability constraints:** Patch windows may occur only during annual shutdowns or turnarounds.
- **Flat networks:** Historically, control networks were assumed isolated ("air gap"), so internal segmentation is often minimal, and the air gap is frequently not truly complete.
- **Vendor dependency:** Changing software or applying third-party security products can void support or certification.
- **Limited visibility:** Many sites lack a complete, accurate asset inventory of controllers, firmware versions, and communication paths.
- **Convergence pressure:** Industry 4.0, remote monitoring, and data analytics increase IT/OT connectivity.

### Security Objectives and Concepts

**Defense in depth:** Multiple, layered controls so that a single failure does not lead to compromise (network, host, application, physical, procedural).

**Zones and conduits (ISA/IEC 62443):**

- A **zone** is a grouping of assets sharing common security requirements.
- A **conduit** is a controlled communication path between zones, with defined protocols and inspection.
- Each zone is assigned a **Target Security Level (SL-T)**, from SL 1 (protection against casual or coincidental violation) to SL 4 (protection against sophisticated attacks with extended resources), and compared with the **Achieved Security Level (SL-A)**.

**Least privilege and least functionality:** Users, services, and network paths have only what is needed. Unused ports, services, and protocols on controllers and switches are disabled.

**Risk-based approach:** Risk is a function of threat, vulnerability, and consequence. In OT, consequence includes safety and environmental impact, which usually raises risk ratings relative to an equivalent IT asset.

$$Risk = Threat \times Vulnerability \times Consequence$$

This is a conceptual model for prioritization rather than a numerical calculation with universal units.

### Key Standards and Frameworks

| Standard / Framework | Focus |
| --- | --- |
| ISA/IEC 62443 series | Industrial automation and control systems (IACS) security: policies, system requirements, component requirements, and secure development lifecycle |
| NIST SP 800-82 | Guide to OT/ICS security |
| NIST Cybersecurity Framework (CSF) | High-level functions: Govern, Identify, Protect, Detect, Respond, Recover (CSF 2.0) |
| ISO/IEC 27001 / 27002 | Information security management systems (IT-oriented; used alongside OT standards) |
| IEC 62443-3-3 | System security requirements and security levels |
| IEC 62443-4-1 / 4-2 | Secure product development lifecycle and component requirements |
| NERC CIP | Mandatory cybersecurity standards for the North American bulk electric system |
| MITRE ATT&CK for ICS | Knowledge base of adversary tactics and techniques against ICS |
| NIS2 (EU) | Network and information security obligations for essential/important entities, including industrial sectors |
| IEC 61511 / IEC 61508 | Functional safety (interfaces with cybersecurity through safety system integrity) |

Regulatory obligations vary by country, sector, and asset criticality; verify current requirements with the applicable authority.

### Control Comparison: IT Practice Versus OT Adaptation

| Control | Typical IT Approach | OT Adaptation |
| --- | --- | --- |
| Patch management | Automatic monthly patching | Vendor-approved patches tested offline, deployed in maintenance windows; compensating controls when patching is impossible |
| Vulnerability scanning | Active scanning of all hosts | Passive monitoring preferred on Level 0-2; active scans only on tested assets and with coordination |
| Endpoint protection | EDR/antivirus with real-time scanning | Application allowlisting on HMIs/workstations; no agents on controllers |
| Authentication | Central directory, MFA | Local accounts often necessary; MFA at IDMZ and remote access; role-based access at HMI |
| Encryption | TLS everywhere | Use secure variants where available (OPC UA with security, CIP Security, Secure DNP3, PROFINET security features); latency and device capability limit use |
| Backup and recovery | Regular file and image backups | Offline, versioned backups of PLC programs, HMI projects, configurations, and firmware; tested restore procedures |
| Logging and monitoring | SIEM ingesting server and endpoint logs | Network-based OT-aware intrusion detection (deep packet inspection of industrial protocols) plus logs from firewalls, servers, and engineering stations |
| Incident response | Contain by isolating hosts | Containment weighed against safety; coordination with operations; manual/safe-mode fallback plans |
| Remote access | VPN with directory credentials | Brokered through IDMZ, jump host, session recording, time-limited vendor access, MFA |
| Change control | Ticket-based change | Formal management of change (MOC) including controller program changes, with sign-off from operations and safety |

### Network Security Fundamentals for OT

#### Segmentation

- Separate IT and OT with a firewall pair and an IDMZ.
- Segment OT into cells/areas (zones) using VLANs and firewall or industrial switch access control lists.
- Restrict conduits to specific source, destination, protocol, port, and, where supported, protocol function codes.

#### Example Firewall Policy Concept

```plaintext
Zone: Level 3 (Site Operations)  ->  Zone: Level 1 (Control)
  ALLOW  Engineering-WS-01  ->  PLC-Line1    TCP/44818  (EtherNet/IP)   time-restricted, logged
  ALLOW  Historian          ->  PLC-Line1    TCP/4840   (OPC UA, signed and encrypted)
  DENY   ANY                ->  PLC-Line1    (all other)                  log and alert

Zone: Level 4 (Business)  ->  Zone: Level 3.5 (IDMZ)
  ALLOW  ERP-Server         ->  Historian-Replica  TCP/443    (HTTPS)
  DENY   ANY                ->  Level 3 / Level 1 / Level 0 directly
```

Port numbers are illustrative of common defaults (EtherNet/IP explicit messaging 44818, OPC UA 4840, Modbus/TCP 502, S7comm 102) and depend on configuration.

#### Remote Access Flow

```mermaid
flowchart LR
    V[Vendor or remote engineer] --> VPN[MFA-protected VPN or ZTNA gateway]
    VPN --> DMZ[IDMZ jump host]
    DMZ -->|Session recorded, time-boxed approval| EWS[Engineering workstation, Level 3]
    EWS -->|Allowed engineering protocol only| PLC[PLC, Level 1]
    DMZ -.-> LOG[Central logging and alerting]
    EWS -.-> LOG
```

#### Monitoring

- **Passive network monitoring** via SPAN ports or network TAPs feeds an OT-aware IDS/asset discovery tool without injecting traffic into the process network.
- Baselines of "normal" communication (who talks to whom, which function codes) allow anomaly detection, such as an unknown host issuing a CPU stop command.

### Host and Controller Hardening

- **PLC/controller level**
  - Enable password protection or access levels on the CPU; change default credentials.
  - Set the physical mode switch (for example RUN/REMOTE/PROGRAM position) appropriately; keep in RUN when not programming, where supported.
  - Disable unused services (web server, FTP, SNMP v1/v2, unused communication ports).
  - Enable integrity protection or signed firmware/program features when the platform supports them.
  - Restrict which IP addresses may connect using the controller's access control list feature if available.
- **Workstations and HMIs**
  - Application allowlisting, removal of unnecessary software, restricted USB use, and least-privilege accounts.
  - Separate engineering workstation duties from general office use.
- **Network devices**
  - Disable unused switch ports, enable port security, change default management credentials, and use secure management protocols (SSH, HTTPS, SNMPv3).
- **Physical security**
  - Locked cabinets, controlled access to control rooms, tamper-evident seals, and USB port blockers.

### Asset Inventory and Vulnerability Management

1. Build an inventory of controllers, HMIs, network devices, firmware versions, and communication paths (passive discovery plus engineering records).
2. Map vulnerabilities from vendor advisories and public sources such as CISA ICS advisories to the inventory.
3. Prioritize by exploitability, exposure, and process consequence, not only by CVSS score.
4. Where a patch cannot be applied, use **compensating controls**: segmentation, virtual patching (IPS rules), disabling the vulnerable service, additional monitoring.

### Incident Response Considerations

- Define **safe-state procedures** so operators can run the process manually or shut it down safely if the control system cannot be trusted.
- Coordinate IT security, OT engineering, operations, safety, and management in a joint response plan.
- Preserve forensic evidence (network captures, logs, controller memory and program images) while prioritizing safety and restoration.
- Maintain **golden images and known-good backups** of controller logic offline for comparison and restoration.
- Practice with tabletop exercises that include process-impact scenarios.

### Relationship to Functional Safety

Cybersecurity and functional safety intersect: a cyberattack can defeat a safety function (as in TRITON/TRISIS). Practices include:

- Keeping safety controllers on separate zones or networks with strict conduits.
- Keeping safety controllers in run/protected mode and controlling programming access.
- Considering security in the safety lifecycle (IEC 61511 requires a security risk assessment for safety instrumented systems; IEC TR 63069 and IEC 62443 provide guidance).
- Not relying on cybersecurity controls as the only protection: independent, hardwired safety layers remain essential.

### Organizational and Cultural Aspects

- **Governance:** Clear ownership of OT security; joint IT/OT steering rather than IT unilaterally imposing controls.
- **Skills:** Cross-training so IT staff understand process and safety impact, and control engineers understand threats and hygiene.
- **Policies:** Acceptable use, removable media, vendor access, change management, and incident response tailored to OT.
- **Third parties:** Contractual security requirements, vetted remote access, and software bill of materials (SBOM) expectations for suppliers.

### Common Mistakes

- Applying IT scanning tools or aggressive scans directly to live controllers.
- Assuming the OT network is isolated (air-gapped) without verifying all connections (modems, cellular routers, vendor links, USB).
- Installing endpoint agents or patches on control systems without vendor validation.
- Treating availability loss as acceptable during IT-style containment, without assessing process safety.
- Using shared, default, or unchanged passwords on PLCs, HMIs, and switches.
- Allowing direct routes between corporate IT and control networks, bypassing the IDMZ.
- Lacking offline backups of PLC programs and configurations.
- Neglecting physical security and removable media controls.
- Treating cybersecurity as a one-time project instead of a continuing lifecycle.

### Example Scenario

**Example**

*Situation:* A packaging plant has a flat network where office PCs, HMIs, and PLCs share one subnet. A phishing email leads to ransomware on an office PC.

*Analysis:*

- **IT view:** Isolate the infected PC, reimage, reset credentials.
- **OT view:** The same subnet exposes HMIs and PLCs to lateral movement, so operations may shut lines down to protect equipment, and the shared network complicates containment.

*Improvements:*

1. Insert a firewall between office and control networks and build an IDMZ.
2. Move HMIs and PLCs into a dedicated OT VLAN with restricted conduits.
3. Deploy passive OT monitoring and establish a communication baseline.
4. Keep offline backups of PLC programs and HMI projects and test restoration.
5. Implement application allowlisting on HMIs and remove local administrator rights.

**Output**

- After segmentation, a repeat phishing infection is confined to the business zone; the firewall logs show blocked attempts toward the IDMZ, and production continues.

**Conclusion**

IT and OT security share techniques but differ in priorities and constraints: OT places safety, availability, and process integrity above confidentiality, operates on long-lived and often insecure-by-design equipment, and cannot always apply patches or agents at will. Effective programs use a risk-based, defense-in-depth approach built on zone and conduit segmentation, an IDMZ, passive monitoring, hardened controllers, controlled remote access, tested backups, and joint IT/OT governance aligned with ISA/IEC 62443 and NIST SP 800-82. Specifics vary by vendor, industry, and jurisdiction, so implementations must be validated against product documentation, site safety requirements, and applicable regulations.

**Related Topics**

- ISA/IEC 62443 zones, conduits, and security levels in detail
- Purdue Model limitations and modern reference architectures
- Industrial protocol security (Modbus, EtherNet/IP with CIP Security, PROFINET, OPC UA security, DNP3 Secure Authentication)
- OT network monitoring and intrusion detection
- Secure remote access design for industrial sites
- PLC hardening and program integrity verification
- OT incident response and recovery planning
- MITRE ATT&CK for ICS techniques and detection mapping
- Cybersecurity for Safety Instrumented Systems
- Asset inventory and vulnerability management in OT
- Supply chain security and SBOM for industrial products