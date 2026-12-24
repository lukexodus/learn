## NIST Guidance for Operational Technology Security


### Overview

NIST's operational technology (OT) security guidance is a family of publications. Its anchor is **NIST SP 800-82**, the *Guide to Operational Technology (OT) Security*. It describes how to secure systems that monitor or control physical processes, such as Programmable Logic Controllers (PLCs), Distributed Control Systems (DCS), Supervisory Control and Data Acquisition (SCADA) systems, building automation, and Industrial IoT (IIoT).

OT security differs from IT security because the consequences of failure are physical: injury, environmental release, equipment damage, and loss of essential services. NIST's guidance therefore treats **safety, reliability, and performance** as constraints on every security decision.

Adopting NIST 800-82 is not a strict requirement. Private companies are generally not required to implement it, and there is no NIST 800-82 certification or accredited assessment program. Contracts, sector regulations, or internal policy may still make parts of it binding. The guide is best read as a reference for building and justifying an OT security program. [secureframe](https://secureframe.com/blog/nist-800-82)

### Publication Status

| Publication | Status (as of November 2026) | Role |
| --- | --- | --- |
| SP 800-82 Rev. 2 | Superseded | ICS-focused guide (2015) |
| SP 800-82 Rev. 3 | Final, published 09/28/23 | Current final OT guide |
| SP 800-82 Rev. 4 | Initial Public Draft, released September 21, 2026, with public comments open through November 30 | Next revision, not yet authoritative [nist](https://csrc.nist.gov/pubs/sp/800/82/r3/ipd)[zscaler](https://www.zscaler.com/jp/blogs/product-insights/nist-s-new-ot-guide-draws-zero-trust-line-level-3-attackers-are-working) |

Revision 3 remains the current final federal OT security guidance. Rev. 4 content described in this article is draft material and may change before finalization. [samsearch](https://samsearch.co/government-contracting-news/nist-opens-public-comment-on-draft-revision-4-of-ot-security-guide-236090)

**Key Points**

- Rev. 3 expanded scope from ICS to OT in general and includes an OT overlay for SP 800-53 Rev. 5 that provides tailored baselines for low-, moderate-, and high-impact OT systems. [industrialcyber](https://industrialcyber.co/nist/new-nist-sp-800-82r3-document-published-focusing-on-expansion-in-scope-from-ics-to-ot/)
- Rev. 3 aligns OT security with the NIST Cybersecurity Framework (CSF) and provides tailoring guidance for security controls.
- Compliance obligations come from contracts or regulation, not from the guide itself.

### The NIST OT Guidance Landscape

SP 800-82 sits within a larger set of NIST documents. Each one has a distinct role.

| Document | Purpose | Relevance to PLC environments |
| --- | --- | --- |
| SP 800-82 Rev. 3 | OT overview, threats, risk management, architecture, controls, OT overlay | Primary reference |
| SP 800-53 Rev. 5 | Security and privacy control catalog (20 families) | Source of controls tailored by the OT overlay |
| CSF 2.0 | Outcome-based framework: Govern, Identify, Protect, Detect, Respond, Recover | Program-level organization and communication |
| SP 800-37 Rev. 2 (RMF) | Risk Management Framework lifecycle | Authorization and continuous monitoring process |
| SP 800-30 Rev. 1 | Risk assessment guide | Likelihood and impact analysis |
| SP 800-61 Rev. 2/3 | Incident handling | OT incident response planning |
| SP 800-207 | Zero Trust Architecture | Conceptual basis for zero trust in OT |
| NIST IR 8286 series | Integrating cybersecurity into enterprise risk management | Ties OT risk to enterprise risk |
| NIST IR 8183 | CSF Manufacturing Profile | Manufacturing-specific CSF mapping |
| SP 1800-10 | Protecting Information and System Integrity in ICS Environments: Cybersecurity for the Manufacturing Sector (Final, 03/16/2022) | Reference build covering integrity protection, allowlisting, and anomaly detection |
| SP 1800-45 | Cybersecurity for the Water and Wastewater Sector: Build Architecture (OT Remote Access), Final 06/24/2026 | Remote access reference architecture |
| SP 1339 | OT Backup Quick Start Guide, Final 06/17/2026 | Backup and recovery planning for OT [nist](https://csrc.nist.gov/projects/operational-technology-security/publications) |

Rev. 4 is also expected to reference **Cyber-Informed Engineering (CEI/CIE)**. This is an engineering discipline that designs out cyber consequences using physical and process-level countermeasures.

### How OT Security Differs from IT Security

SP 800-82 stresses that IT security practices cannot be transplanted into OT without adaptation.

| Concern | Typical IT | Typical OT (PLC-centric) |
| --- | --- | --- |
| Top priority | Confidentiality, then integrity, then availability | Safety and availability first, then integrity, then confidentiality |
| Timing | Latency tolerant; delays acceptable | Deterministic; scan cycles of milliseconds; jitter matters |
| Availability | Reboots acceptable in maintenance windows | Continuous operation; outages may be scheduled only annually or less |
| Component lifespan | 3–5 years | 15–30 years |
| Patching | Frequent, automated | Vendor-validated, scheduled, may require process shutdown and requalification |
| Security tooling | Agents, active scanning common | Active scanning can crash fragile devices; passive monitoring preferred |
| Protocols | TLS, HTTP, SMB | Modbus/TCP, EtherNet/IP (CIP), PROFINET, S7comm, DNP3, OPC UA, often unauthenticated |
| Change management | Rapid | Formal, with safety and process review |
| Failure consequence | Data loss, financial loss | Injury, environmental harm, equipment damage, service loss |
| Support model | Many vendors, generic OS | Single vendor, proprietary firmware, long support dependencies |

**Key Points**

- Active network scanning can disrupt legacy PLC network stacks. Behavior varies by vendor and firmware, so test in a lab or use passive discovery first.
- A security control that adds unpredictable latency to a control loop can itself be a safety hazard.
- Many PLC protocols have no native authentication or encryption. Compensating network controls are therefore central.

### OT System Components and Topologies

SP 800-82 describes the typical building blocks of an OT environment.

- **PLC**: ruggedized controller executing IEC 61131-3 logic in a cyclic scan (read inputs, execute program, write outputs, service communications).
- **RTU**: remote terminal unit for geographically dispersed sites, commonly in SCADA.
- **IED**: intelligent electronic device, common in power systems.
- **HMI**: operator interface to the process.
- **Engineering Workstation (EWS)**: runs vendor programming software and holds the authoritative project files.
- **Historian**: time-series data store.
- **SCADA server / DCS controller**: supervisory layer.
- **Safety Instrumented System (SIS)**: independent protection layer, for example for emergency shutdown.
- **Field devices**: sensors, actuators, variable frequency drives, and smart instruments.

Typical topologies are single-PLC local control, PLC plus HMI networks, DCS, SCADA with wide-area communications, and IIoT with cloud connectivity.

### Threats, Vulnerabilities, and Incidents

SP 800-82 organizes threats into four categories:

1. **Adversarial**: nation-states, criminal groups, insiders, and hacktivists.
2. **Accidental**: operator error and misconfiguration.
3. **Structural**: equipment and software failure.
4. **Environmental**: natural disasters and power or cooling loss.

Publicly documented OT incidents illustrate how these threats become real. Stuxnet manipulated PLC logic. Industroyer and the 2015 Ukraine grid attack abused control protocols and remote access. TRITON targeted a safety system controller. PIPEDREAM/INCONTROLLER was a modular toolset aimed at multiple PLC families. Ransomware against IT systems has repeatedly forced precautionary OT shutdowns.

**Typical OT vulnerability categories**

| Category | PLC-related examples |
| --- | --- |
| Policy and procedure | No OT incident response plan, unmanaged vendor access, no change control for logic downloads |
| Architecture and design | Flat network connecting PLCs to the enterprise network, no demilitarized zone (DMZ) |
| Configuration and maintenance | Default credentials, unused services (web server, FTP) enabled, unpatched firmware, controller left in remote-programming mode |
| Physical | Unlocked cabinets, exposed USB or serial programming ports |
| Software development | Missing input validation, unsigned firmware, hard-coded credentials in vendor tools |
| Communication and network | Unauthenticated protocols, clear-text engineering traffic, no integrity check on logic downloads |

### OT Risk Management

SP 800-82 builds on the NIST risk management process: **frame, assess, respond, monitor**. The classic expression of risk is:

$$R = L \times I$$

where $R$ is risk, $L$ is likelihood (a function of threat and vulnerability), and $I$ is impact. In OT, impact must include safety, environmental, and process-continuity consequences as well as financial ones.

Under the Federal Information Processing Standards (FIPS) 199 categorization approach, the impact level of a system is the high-water mark across the security objectives:

$$\text{Impact}(S) = \max\big(I_C,\; I_I,\; I_A\big)$$

where $I_C$, $I_I$, and $I_A$ are the impact ratings (low, moderate, high) for confidentiality, integrity, and availability. For a PLC, $I_I$ and $I_A$ typically dominate.

**Consequence-driven thinking.** Rev. 4 draft guidance, per published summaries, evaluates cyber controls alongside engineering countermeasures, including Cyber-Informed Engineering. Examples of engineering countermeasures that remain effective even if a PLC is fully compromised: [techjacksolutions](https://techjacksolutions.com/ai-brief/nist-sp-800-82r4-draft-ot-security-zero-trust-csf-2-0/)

- Mechanical relief valves and pressure-rated vessels
- Hardwired interlocks and emergency stops independent of the PLC
- Independent SIS with separate logic solvers
- Physical limit switches and torque limiters

**Example: qualitative risk entry**

| Field | Value |
| --- | --- |
| Asset | Boiler feed-water PLC (Level 1) |
| Threat | Unauthorized logic download via compromised engineering workstation |
| Vulnerability | Controller in REMOTE mode, no download authentication |
| Likelihood | Moderate |
| Impact | High (overpressure and equipment damage, mitigated partly by mechanical relief) |
| Inherent risk | High |
| Response | Keyswitch to RUN, EWS hardening, application allowlisting, segmented network, logic-change alarms |
| Residual risk | Low–Moderate |

### Building an OT Cybersecurity Program

SP 800-82 describes program development as an organizational effort, not a tool purchase. Recommended steps:

1. **Secure executive support** with a business case based on safety, availability, and regulatory exposure.
2. **Form a cross-functional team** of OT engineers, IT security, operations, safety, and vendors or integrators.
3. **Define scope, policies, and roles**, including who may change PLC logic and who approves it.
4. **Inventory assets**: hardware model, firmware version, network location, protocols, criticality, and owner.
5. **Assess risk** and prioritize by consequence.
6. **Design architecture** (zones, conduits, DMZ) and select controls.
7. **Train** operators, engineers, and maintenance staff.
8. **Operate, monitor, and improve** continuously.

**Asset inventory fields for a PLC**

| Field | Example |
| --- | --- |
| Asset ID | PLC-L1-BOILER-02 |
| Vendor / model | Vendor-neutral: modular rack PLC, CPU model X |
| Firmware | Version and signature status |
| Program checksum | SHA-256 of last approved project export |
| Zone | Zone 3 – Boiler Control |
| Protocols and ports | EtherNet/IP, Modbus/TCP 502, HTTPS 443 (disabled) |
| Physical mode switch | RUN, locked |
| Owner / safety impact | Controls Engineering / High |
| Last backup | Date and location |

### OT Security Architecture

SP 800-82 recommends **defense in depth** combined with **network segmentation and segregation**. The common reference for layering is the Purdue Model (as used in ISA-95), extended with an **Industrial DMZ**.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 450" width="780" height="450" role="img" aria-label="Layered OT architecture">
<title>Layered OT Security Architecture (svg_diagram)</title>
<text x="20" y="24" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#111111">Layered OT Security Architecture (svg_diagram)</text>
<rect x="20" y="40" width="500" height="56" rx="6" fill="#dbeafe" stroke="#1e3a8a" stroke-width="1.5" />
<text x="30" y="62" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Level 5-4: Enterprise (IT)</text>
<text x="30" y="82" font-family="Arial, sans-serif" font-size="12" fill="#111111">ERP, email, business systems, internet access</text>
<rect x="20" y="104" width="500" height="56" rx="6" fill="#fde68a" stroke="#92400e" stroke-width="1.5" />
<text x="30" y="126" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Level 3.5: Industrial DMZ</text>
<text x="30" y="146" font-family="Arial, sans-serif" font-size="12" fill="#111111">Jump host, patch relay, historian replica, data diode</text>
<rect x="20" y="168" width="500" height="56" rx="6" fill="#fed7aa" stroke="#9a3412" stroke-width="1.5" />
<text x="30" y="190" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Level 3: Site Operations</text>
<text x="30" y="210" font-family="Arial, sans-serif" font-size="12" fill="#111111">Historian, OT directory services, monitoring, backup server</text>
<rect x="20" y="232" width="500" height="56" rx="6" fill="#bbf7d0" stroke="#166534" stroke-width="1.5" />
<text x="30" y="254" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Level 2: Area Supervisory</text>
<text x="30" y="274" font-family="Arial, sans-serif" font-size="12" fill="#111111">HMI, SCADA clients, engineering workstation</text>
<rect x="20" y="296" width="500" height="56" rx="6" fill="#fecaca" stroke="#991b1b" stroke-width="1.5" />
<text x="30" y="318" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Level 1: Basic Control</text>
<text x="30" y="338" font-family="Arial, sans-serif" font-size="12" fill="#111111">PLCs, RTUs, IEDs, drive controllers</text>
<rect x="20" y="360" width="500" height="56" rx="6" fill="#e5e7eb" stroke="#374151" stroke-width="1.5" />
<text x="30" y="382" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Level 0: Physical Process</text>
<text x="30" y="402" font-family="Arial, sans-serif" font-size="12" fill="#111111">Sensors, actuators, field I/O, mechanical protection</text>
<rect x="545" y="104" width="215" height="56" rx="6" fill="#ffffff" stroke="#92400e" stroke-width="1.2" stroke-dasharray="5,3" />
<text x="553" y="124" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Boundary protection</text>
<text x="553" y="142" font-family="Arial, sans-serif" font-size="11" fill="#111111">Firewalls both sides of DMZ (SC-7)</text>
<rect x="545" y="168" width="215" height="56" rx="6" fill="#ffffff" stroke="#9a3412" stroke-width="1.2" stroke-dasharray="5,3" />
<text x="553" y="188" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Remote access</text>
<text x="553" y="206" font-family="Arial, sans-serif" font-size="11" fill="#111111">MFA, session recording (AC-17, IA-2)</text>
<rect x="545" y="232" width="215" height="56" rx="6" fill="#ffffff" stroke="#166534" stroke-width="1.2" stroke-dasharray="5,3" />
<text x="553" y="252" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Workstation hardening</text>
<text x="553" y="270" font-family="Arial, sans-serif" font-size="11" fill="#111111">Allowlisting, USB control (CM-7, SI-3)</text>
<rect x="545" y="296" width="215" height="56" rx="6" fill="#ffffff" stroke="#991b1b" stroke-width="1.2" stroke-dasharray="5,3" />
<text x="553" y="316" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Controller protection</text>
<text x="553" y="334" font-family="Arial, sans-serif" font-size="11" fill="#111111">Mode switch, password, FW integrity (CM-5, SI-7)</text>
<rect x="545" y="360" width="215" height="56" rx="6" fill="#ffffff" stroke="#374151" stroke-width="1.2" stroke-dasharray="5,3" />
<text x="553" y="380" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Engineering safeguards</text>
<text x="553" y="398" font-family="Arial, sans-serif" font-size="11" fill="#111111">Hardwired interlocks, relief devices, SIS</text>
<text x="20" y="440" font-family="Arial, sans-serif" font-size="11" fill="#111111">Layering follows the Purdue/ISA-95 convention; the DMZ position is a common practice, not a mandated NIST topology.</text>
</svg>

**Architecture Principles from SP 800-82**

- **Segmentation and segregation**: divide the OT network into zones by function and criticality, and control traffic between zones through conduits enforced by firewalls or other boundary devices.
- **Industrial DMZ**: no direct sessions between enterprise IT and the control network. Data is relayed through DMZ services.
- **Unidirectional gateways (data diodes)**: for high-consequence environments, enforce one-way flow from OT to IT.
- **Least functionality and least privilege** on every device.
- **Redundancy and fail-safe design** so a security device failure does not stop the process.
- **Centralized logging and time synchronization** to support detection and forensics.
- **Cryptography** where supported and where latency allows. Many legacy controller protocols have no cryptographic support, so use compensating controls.
- **Secure remote access**: brokered through the DMZ, with multi-factor authentication, time-bound vendor accounts, and session logging.
- **Wireless**: strong authentication, separated from control zones, and treated as untrusted by default.
- **Zero trust**: the Rev. 4 draft adds guidance on protecting system management functions and applying zero trust principles. Practical zero trust in OT focuses on authenticating and authorizing management planes (engineering tools, remote access, patch and backup systems). It should not insert latency into real-time control traffic between PLCs and I/O. [nist](https://csrc.nist.gov/news/2026/draft-guide-to-ot-security)

**Example: conduit policy between zones**

| Source | Destination | Protocol / port (typical) | Action | Notes |
| --- | --- | --- | --- | --- |
| Level 2 HMI | Level 1 PLC | EtherNet/IP 44818 or Modbus/TCP 502 (as used) | Allow | Explicit, per-device rule |
| Level 2 EWS | Level 1 PLC | Vendor programming protocol | Allow, time-restricted | Only during approved change window |
| Level 1 PLC | Any | Any | Deny by default | Controllers initiate only required peer traffic |
| Level 3 Historian | Level 1 PLC | Read-only polling | Allow | Prefer OPC UA with security enabled |
| Level 3 | DMZ | HTTPS 443, syslog over TLS | Allow | Explicit endpoints |
| Enterprise | Level 1–2 | Any | Deny | No direct path |
| DMZ jump host | Level 2 | RDP/SSH via broker | Allow with MFA | Logged and recorded |
| Any | Any | Default | Deny and log | Final rule |

Port numbers vary by vendor and configuration. Validate them against product documentation.

### Applying SP 800-53 Controls with the OT Overlay

Rev. 3 provides an **OT overlay** to SP 800-53 Rev. 5. An overlay is a tailored specification of control baselines for a specific technology or community. For OT, the overlay does the following:

- Maps each control to **Low**, **Moderate**, or **High** OT baselines.
- Adds **OT-specific supplemental guidance** explaining how to apply the control without compromising safety or performance.
- Marks controls that are **not applicable**, or applicable only with modification, in OT contexts.
- Recommends **compensating controls** when a standard control cannot be implemented on a legacy device.

The 20 SP 800-53 Rev. 5 control families are AC, AT, AU, CA, CM, CP, IA, IR, MA, MP, PE, PL, PM, PS, PT, RA, SA, SC, SI, and SR.

```mermaid
flowchart TD
    A["Categorize OT system - FIPS 199 impact level"] --> B["Select SP 800-53 baseline - Low, Moderate, High"]
    B --> C["Apply OT overlay tailoring"]
    C --> D{"Control feasible on device without safety or performance impact?"}
    D -- Yes --> E["Implement control"]
    D -- No --> F["Select compensating control - segmentation, monitoring, physical"]
    F --> E
    E --> G["Assess control effectiveness"]
    G --> H["Authorize operation"]
    H --> I["Continuously monitor and reassess"]
    I --> A
```

**Example: control-to-PLC practice mapping**

| Control family | Example controls | PLC-oriented implementation |
| --- | --- | --- |
| AC – Access Control | AC-3, AC-6, AC-17 | Role-based access in engineering software, separate operator and engineer rights, brokered remote access |
| AT – Awareness and Training | AT-2, AT-3 | Role training for engineers on secure download procedures |
| AU – Audit and Accountability | AU-2, AU-6, AU-8 | Controller and HMI event logs forwarded to a central collector with synchronized time |
| CA – Assessment | CA-2, CA-7 | Periodic assessment using passive tools or lab replicas |
| CM – Configuration Management | CM-2, CM-3, CM-5, CM-6, CM-7 | Approved baseline project, change tickets for logic changes, disable unused services, restrict who can download |
| CP – Contingency Planning | CP-9, CP-10 | Offline, versioned PLC backups and tested restoration procedures |
| IA – Identification and Authentication | IA-2, IA-5 | Unique accounts, no default passwords, multi-factor on engineering and remote paths |
| IR – Incident Response | IR-4, IR-8 | OT playbooks that coordinate with operations and safety |
| MA – Maintenance | MA-4, MA-5 | Vendor maintenance accounts approved, monitored, and time-limited |
| MP – Media Protection | MP-2, MP-7 | USB and removable media control on EWS and HMIs |
| PE – Physical | PE-3, PE-6 | Locked panels, key control, tamper sensors |
| PL / PM / RA | PL-2, PM-9, RA-3 | System security plan, risk strategy, OT-specific risk assessments |
| SA / SR – Acquisition and Supply Chain | SA-4, SR-3, SR-5 | Security requirements in procurement, firmware provenance checks |
| SC – System and Communications Protection | SC-7, SC-8, SC-5 | Firewalls, zoning, protocol protection where supported, denial-of-service resilience |
| SI – System and Information Integrity | SI-2, SI-3, SI-4, SI-7 | Patching with vendor validation, allowlisting, passive network monitoring, firmware and logic integrity checks |

Control identifiers follow SP 800-53 Rev. 5. The overlay's exact baseline assignment for each control should be taken from the published overlay.

### CSF 2.0 Alignment

SP 800-82 Rev. 3 aligns with the Cybersecurity Framework. The Rev. 4 draft restructures the guide around CSF 2.0 and moves the risk management material under the Govern function. [nist](https://csrc.nist.gov/news/2026/draft-guide-to-ot-security)

| CSF 2.0 Function | Focus | OT-oriented activities |
| --- | --- | --- |
| **Govern (GV)** | Context, strategy, roles, policy, oversight, supply chain | OT security policy, safety-aware risk appetite, vendor requirements |
| **Identify (ID)** | Asset management, risk assessment, improvement | PLC and network inventory, criticality ranking, consequence analysis |
| **Protect (PR)** | Identity and access, training, data security, platform security, infrastructure resilience | Segmentation, hardening, secure remote access, physical protection, backups |
| **Detect (DE)** | Continuous monitoring, adverse event analysis | Passive network monitoring, controller change detection, alarm correlation |
| **Respond (RS)** | Incident management, analysis, communication, mitigation | OT playbooks, manual operations procedures, coordination with safety teams |
| **Recover (RC)** | Recovery plan execution and communication | Restore PLC logic from verified backups, re-verify process state |

### Hardening a PLC in Line with NIST Guidance

Features differ among vendors and firmware versions, so verify each item against product documentation.

**PLC hardening checklist**

1. **Physical mode control.** Keep the keyswitch (or equivalent) in RUN during normal operation. REMOTE or PROGRAM positions should be exceptions with approval and logging.
2. **Credentials.** Replace default credentials. Enable controller-level passwords or access levels for read, write, and download.
3. **Services.** Disable unused services such as embedded web servers, FTP, SNMP v1/v2c, and unused communication modules.
4. **Firmware.** Track vendor advisories, validate and test updates in a lab, and verify firmware authenticity if the vendor provides signing.
5. **Protocol security.** Enable secure variants where supported (for example OPC UA with signing and encryption, or vendor-provided secure communications). Otherwise restrict through firewall rules.
6. **Logic integrity.** Keep an approved project baseline and compare periodically against what is running in the controller.
7. **Change control.** Require authorization, a reason, and a record for every download.
8. **Network.** Place the PLC in a dedicated zone. Use static addressing and port security on switches.
9. **Logging.** Forward controller diagnostic and security events where supported. Mirror traffic to a passive monitoring sensor.
10. **Backup.** Maintain offline versioned backups of logic, configuration, and firmware images.

**Example: defensive logic for an HMI-writable setpoint**

Logic-level checks are a supplementary layer. They do not replace hardwired safety protections or network controls.

```iecst
FUNCTION_BLOCK FB_SetpointGuard
VAR_INPUT
    rRequested : REAL;   // value written by HMI/SCADA
    rMin       : REAL;   // engineering lower limit
    rMax       : REAL;   // engineering upper limit
    rMaxStep   : REAL;   // maximum change applied per call
END_VAR
VAR_IN_OUT
    rActive : REAL;      // setpoint used by the control loop
END_VAR
VAR_OUTPUT
    bRejected : BOOL;    // raise an alarm and log when TRUE
END_VAR
VAR
    rDelta : REAL;
END_VAR

bRejected := FALSE;

IF (rRequested < rMin) OR (rRequested > rMax) THEN
    bRejected := TRUE;                       // out-of-range request ignored
ELSE
    rDelta := rRequested - rActive;
    IF ABS(rDelta) > rMaxStep THEN
        // rate-limit the change toward the requested value
        rActive := rActive + SEL(rDelta > 0.0, -rMaxStep, rMaxStep);
    ELSE
        rActive := rRequested;
    END_IF;
END_IF;
END_FUNCTION_BLOCK
```

**Output (illustrative behavior)**

| rActive | rRequested | Limits / step | Result |
| --- | --- | --- | --- |
| 60.0 | 65.0 | 40–90 / 2.0 | rActive moves to 62.0 (rate-limited), bRejected = FALSE |
| 60.0 | 120.0 | 40–90 / 2.0 | rActive stays 60.0, bRejected = TRUE |
| 60.0 | 61.0 | 40–90 / 2.0 | rActive = 61.0, bRejected = FALSE |

### Monitoring, Detection, Incident Response, and Recovery

**Monitoring and detection.** SP 800-82 favors passive network monitoring in OT, built on a known baseline of normal communication. Useful detections include:

- New devices or MAC addresses on a control network
- Unexpected function codes (for example, write or program-download commands from an unapproved host)
- Controller mode changes (RUN to PROGRAM)
- Logic or firmware changes outside approved change windows
- Communication between zones that violates the conduit policy

The Rev. 4 draft expands guidance on asset management and on network monitoring and detection. [nist](https://csrc.nist.gov/news/2026/draft-guide-to-ot-security)

**Incident response.** OT incident response must be coordinated with operations and safety. Key elements:

- Predefined **manual or degraded operating modes** so the process can run safely while systems are isolated
- Decision authority for **isolating network segments** without causing an unsafe state
- Forensic preservation of controller logic, logs, and network captures
- Communication paths to plant management, regulators, vendors, and law enforcement as applicable

**Recovery.** Maintain tested, offline backups of PLC logic, configuration, firmware, HMI projects, and network device configurations. Maintain documented rebuild procedures and spare hardware. Verify restored logic against the approved baseline before returning to production. NIST also publishes an OT backup quick start guide (SP 1339) that addresses this topic.

### Practical Example: Verifying PLC Project Integrity Against a Baseline

This script compares exported PLC project artifacts with an approved manifest of SHA-256 hashes. It supports the SP 800-53 CM-2 (baseline configuration), CM-3 (change control), and SI-7 (integrity) objectives. It works only if the vendor's export format is deterministic. Some tools embed timestamps, in which case compare normalized exports or vendor comparison utilities instead.

```python
#!/usr/bin/env python3
"""Compare exported PLC project artifacts against an approved baseline manifest."""
import hashlib
import json
import sys
from pathlib import Path


def sha256(path: Path) -> str:
    h = hashlib.sha256()
    with path.open("rb") as f:
        for chunk in iter(lambda: f.read(65536), b""):
            h.update(chunk)
    return h.hexdigest()


def build_manifest(folder: Path) -> dict:
    return {
        str(p.relative_to(folder)): sha256(p)
        for p in sorted(folder.rglob("*"))
        if p.is_file()
    }


def compare(baseline: dict, current: dict) -> dict:
    common = baseline.keys() & current.keys()
    return {
        "modified": sorted(k for k in common if baseline[k] != current[k]),
        "missing": sorted(baseline.keys() - current.keys()),
        "unexpected": sorted(current.keys() - baseline.keys()),
    }


def main(baseline_file: str, export_dir: str) -> int:
    baseline = json.loads(Path(baseline_file).read_text())
    current = build_manifest(Path(export_dir))
    result = compare(baseline, current)

    clean = not any(result.values())
    for category, items in result.items():
        for item in items:
            print(f"{category.upper():<11} {item}")
    print("RESULT: baseline match" if clean else "RESULT: DEVIATION DETECTED")
    return 0 if clean else 1


if __name__ == "__main__":
    if len(sys.argv) != 3:
        print("usage: plc_baseline_check.py <baseline.json> <export_dir>")
        sys.exit(2)
    sys.exit(main(sys.argv[1], sys.argv[2]))
```

**Output (illustrative)**

```text
MODIFIED    boiler_02/main_program.xml
UNEXPECTED  boiler_02/temp_test_routine.xml
RESULT: DEVIATION DETECTED
```

A non-zero exit code can feed a ticketing or alerting workflow. Any deviation should be reconciled against an approved change record.

### What the Rev. 4 Draft Changes

The initial public draft is not final. Published summaries of the draft list the following changes: expanded sector coverage (building automation and control systems, water and wastewater, food and agriculture, freight rail, maritime vessels, and Industrial IoT with cloud convergence), a CSF 2.0-based structure, more enterprise risk management alignment referencing NIST IR 8286r1, a discussion of adopting the Risk Management Framework in Appendix F, expanded asset management and network monitoring guidance, and new guidance on protecting system management functions and applying zero trust principles. The draft's treatment of the OT overlay and specific control-level changes should be verified directly in the draft text. [Unverified] Section numbering and control-level details may differ in the final version. [nist](https://csrc.nist.gov/news/2026/draft-guide-to-ot-security)

### Phased Implementation Roadmap

| Phase | Goals | Example outputs |
| --- | --- | --- |
| 1. Foundation | Governance, scope, team, safety alignment | OT security policy, RACI, risk appetite statement |
| 2. Visibility | Asset discovery, network mapping, baseline | PLC inventory, data-flow diagrams, protocol list |
| 3. Risk-based prioritization | Assess consequence and likelihood | Ranked risk register, high-consequence process list |
| 4. Core protections | Segmentation, remote access, hardening, backup | Zones and conduits, MFA jump host, hardened EWS, offline backups |
| 5. Detection and response | Monitoring, playbooks, exercises | Passive sensors, OT incident playbooks, tabletop results |
| 6. Continuous improvement | Metrics, audits, supply chain, lifecycle | Patch cadence, change audits, vendor requirements, annual review |

### Common Pitfalls

- Treating OT as ordinary IT and applying IT patching or scanning schedules without engineering review
- Relying on a perimeter firewall while leaving the control network flat
- Leaving vendor remote access permanently open
- No offline, tested PLC backups
- Ignoring physical access and removable media on engineering workstations
- Letting logic changes occur without change control or a baseline for comparison
- Depending solely on cyber controls without engineering countermeasures for high-consequence hazards
- Assuming NIST guidance equals compliance with a regulation or contract. Verify the actual obligations.

**Conclusion**

NIST's OT guidance, anchored by SP 800-82 Rev. 3 and its SP 800-53 OT overlay, gives a risk-based, safety-aware way to secure PLC-based environments. Its core ideas are to understand the process and its consequences, segment the architecture, harden controllers and engineering systems, monitor passively, control change, and prepare to recover. The Rev. 4 draft pushes this toward CSF 2.0 governance, broader sector coverage, zero trust applied to management planes, and consequence-driven engineering. Final content should be checked against NIST's publications once it is released.

**Related Topics**

- ISA/IEC 62443 zones, conduits, and security levels
- NIST CSF 2.0 Profiles for OT and the Manufacturing Profile (NIST IR 8183)
- SP 800-53 Rev. 5 OT overlay baseline walkthrough
- Risk assessment with SP 800-30 for OT, and consequence-driven or Cyber-Informed Engineering
- Zero trust architecture (SP 800-207) applied to OT management planes
- Industrial DMZ design and unidirectional gateways
- Secure remote access reference architectures (SP 1800-45)
- OT asset discovery and passive network monitoring
- PLC firmware, patch, and vulnerability management workflows
- OT backup and recovery planning (SP 1339)
- Secure industrial protocols: OPC UA security, CIP Security, Modbus/TCP compensating controls
- OT incident response and tabletop exercises