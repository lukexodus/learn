## NIST SP 800-82 Guidance


### Overview

NIST Special Publication 800-82 is the U.S. National Institute of Standards and Technology's guide to securing operational technology (OT). **Operational technology** is the family of programmable systems and devices that monitor or control physical processes: SCADA (Supervisory Control and Data Acquisition), DCS (Distributed Control Systems), and PLCs (Programmable Logic Controllers). The current edition, Revision 3, was published in September 2023 and supersedes Revision 2. The document is roughly 316 pages and centers on OT cybersecurity program development, risk management, cybersecurity architecture, and application of the NIST Cybersecurity Framework (CSF). [nist](https://csrc.nist.gov/pubs/sp/800/82/r3/final)[sos-vo](https://sos-vo.org/node/105052)

The guide's defining premise is that OT security cannot be a copy of enterprise IT security. It must respect the performance, reliability, and safety requirements of systems that move valves, spin turbines, and switch breakers.

**Key Points**

- SP 800-82 is **guidance, not a mandate**. It is directly relevant to U.S. federal systems and widely adopted voluntarily by industry and as a reference baseline elsewhere.
- Revision 3 expanded scope from industrial control systems (ICS) to OT generally, updated threats, vulnerabilities, risk management, recommended practices and architectures, and added tailoring guidance for SP 800-53 Rev. 5 controls, including an OT overlay with baselines for low-, moderate-, and high-impact OT systems. [nist](https://csrc.nist.gov/news/2023/nist-publishes-sp-800-82-revision-3)
- Security risk management is positioned as a **complement** to existing safety and engineering safeguards, not a replacement.
- The guide is organized around four themes: understanding OT, building a program, managing risk, and designing architecture and controls.

### Document Lineage and Status

| Edition | Approximate date | Notes |
| --- | --- | --- |
| Initial release | 2006 | First NIST guidance focused on SCADA/ICS security |
| Revision 1 | 2011 | ICS-focused update |
| Revision 2 | 2015 | Long-standing ICS reference edition |
| Revision 3 | September 2023 | Retitled *Guide to Operational Technology (OT) Security*, expanded scope, adds OT overlay |

Revision 3 was released as an initial public draft in April 2021, a second draft in April 2022, and the final version on 28 September 2023. NIST has attached a planning note (dated July 2024) stating that potential updates have been identified; they are not official changes and may be handled in a future errata update or revision. Because of that note, implementers should check the NIST CSRC publication page for errata or a newer revision before baselining a program against it. [nist](https://csrc.nist.gov/pubs/sp/800/82/r3/ipd)[nist](https://csrc.nist.gov/pubs/sp/800/82/r3/final)

### Scope: What Counts as OT

The retitled guide covers more than classic industrial control systems; it also reaches building automation systems, transportation systems, physical access control systems, and physical environment monitoring and measurement systems. [claroty](https://claroty.com/blog/examining-nists-latest-revision-to-sp-800-82r3)

Core terminology used throughout the guide:

- **SCADA**: centralized supervision and data acquisition across geographically dispersed assets (pipelines, electrical grids, water distribution).
- **DCS**: process control distributed across a single site, typical in refineries and chemical plants.
- **PLC**: ruggedized controller executing deterministic logic against field inputs and outputs.
- **HMI**: Human-Machine Interface used by operators to view and command the process.
- **SIS**: Safety Instrumented System, an independent layer that drives the process to a safe state.

### OT versus IT Security Priorities

The guide stresses that identical security tooling can have very different consequences when it touches a live process.

| Dimension | Typical IT | Typical OT |
| --- | --- | --- |
| Primary concern | Confidentiality, then integrity, then availability | Safety and availability, with integrity of commands and data |
| Timing | Tolerates latency and jitter | Deterministic, often millisecond-scale response |
| Patching | Frequent, automated, reboot acceptable | Infrequent, vendor-qualified, scheduled outage windows |
| Component lifetime | Roughly 3–5 years | Often 15–30 years |
| Protocols | TCP/IP web and enterprise stacks | Modbus, DNP3, EtherNet/IP, PROFINET, OPC and others, many with no native authentication |
| Failure impact | Data loss, downtime | Injury, environmental release, equipment damage, service loss |
| Active scanning | Routine | Can crash fragile devices; passive methods preferred |
| Change management | Rapid | Formal, tied to engineering and safety review |

**Key Points**

- Many OT devices lack authentication, encryption, or the compute headroom to host security agents.
- "Just patch it" is often unsafe; the guide emphasizes testing, compensating controls, and planned outages.

### Threats and Vulnerabilities

**Threat sources** fall into four commonly used categories:

- **Adversarial**: nation-state actors, criminal groups, hacktivists, malicious insiders.
- **Accidental**: operator error, misconfiguration, faulty maintenance.
- **Structural**: equipment, software, or environmental-control failure.
- **Environmental**: natural disasters, utility outages.

**Publicly documented incidents** that shaped OT security thinking include Stuxnet (centrifuge manipulation, discovered 2010), the 2015 and 2016 Ukrainian power grid attacks, and TRITON/TRISIS (malware aimed at safety instrumented systems, 2017).

**Vulnerability categories** the guide organizes:

- **Policy and procedure**: missing OT-specific security policy, weak change control.
- **Architecture and design**: flat networks, undocumented connectivity, dual-homed hosts bridging IT and OT.
- **Configuration and maintenance**: default credentials, unpatched legacy systems, insecure remote access.
- **Physical**: unprotected cabinets, exposed field devices.
- **Software development**: unauthenticated protocol commands, buffer-handling flaws in firmware.
- **Communication and network**: clear-text protocols, unrestricted broadcast domains.

### How the Guide Is Organized

Section numbering can differ between draft and final editions, so this map is thematic:

- **OT overview**: system types, topologies, interdependencies, comparison with IT.
- **Program development**: building the business case, cross-functional team, scope, policies, training, incident response, and governance.
- **Risk management**: framing, assessing, responding to, and monitoring risk in OT.
- **Cybersecurity architecture**: network segmentation, boundary protection, defense-in-depth, resilience.
- **Applying security controls**: tailoring SP 800-53 Rev. 5 controls to OT, plus the OT overlay.
- **Appendices**: glossary, threat and vulnerability catalogs, tools and capabilities, and the OT overlay tables.

### OT Cybersecurity Program Development

A program is the organizational wrapper around technical controls. The guide's progression, expressed as practical steps:

1. **Establish the business case.** Tie cyber risk to safety, production loss, regulatory exposure, and reputational impact so leadership funds it.
2. **Build a cross-functional team.** Include OT engineers, control-system vendors, IT security, safety, operations, and management. Neither IT nor OT can secure these systems alone.
3. **Define charter and scope.** Decide which facilities, networks, and asset classes are in scope.
4. **Inventory and categorize assets.** Identify what exists, what it connects to, and what it controls.
5. **Write OT-specific policies and procedures.** Cover remote access, vendor maintenance, removable media, change control, and backup.
6. **Train personnel.** Operators and engineers need role-appropriate awareness; security staff need process literacy.
7. **Plan incident response and recovery.** Include manual-operations fallback and coordination with safety teams.
8. **Govern and improve continuously.** Review metrics, exercise plans, and feed lessons back into policy.

### OT Risk Management

Risk management in SP 800-82 follows a four-component cycle derived from NIST SP 800-39: **Frame**, **Assess**, **Respond**, **Monitor**. The Risk Management Framework (RMF, SP 800-37) supplies the system-level lifecycle: prepare, categorize, select, implement, assess, authorize, monitor.

```mermaid
flowchart LR
    A["Frame: context, assumptions, tolerance"] --> B["Assess: threats, vulnerabilities, impact"]
    B --> C["Respond: mitigate, accept, transfer, avoid"]
    C --> D["Monitor: effectiveness, change, new threats"]
    D --> A
    E["Safety and engineering analysis"] -. informs impact .-> B
    E -. constrains controls .-> C
```

A simple qualitative formulation of risk:

$$R = L \times I$$

where $L$ is the likelihood of a threat event exploiting a vulnerability and $I$ is the impact. In OT, $I$ must include **safety, environmental, and process consequences**, not only data loss.

**Categorization and the high-water mark.** FIPS 199 rates each security objective (confidentiality, integrity, availability) as low, moderate, or high, and the system's overall impact level is the highest of the three (the "high-water mark"). That level selects the control baseline.

**Example**

```python
from typing import Dict

RANK = {"low": 1, "moderate": 2, "high": 3}

def categorize(impacts: Dict[str, str]) -> str:
    """High-water mark across the security objectives."""
    return max(impacts.values(), key=RANK.__getitem__)

# Chemical dosing PLC: tampering with setpoints could affect public health
dosing_plc = {
    "confidentiality": "low",
    "integrity": "high",
    "availability": "moderate",
}

print(categorize(dosing_plc))
```

**Output**

```text
high
```

The ratings above are an assessor's judgment for this scenario, not values prescribed by the guide.

**Availability budgeting.** Patch and reboot decisions are easier to defend with arithmetic:

$$A = \frac{MTBF}{MTBF + MTTR}$$



$$D_{year} = (1 - A) \times 8760 \text{ hours}$$

For a target of $A = 0.9999$, $D_{year} = 0.876$ hours, about 52.6 minutes per year. Two 30-minute reboot cycles for patching would consume the entire annual budget, which is why OT patching is scheduled against planned outages and compensating controls.

### OT Cybersecurity Architecture

**Defense-in-depth** layers independent protections so that no single failure exposes the process. The guide's architectural themes:

- **Segmentation and segregation**: separate OT from IT and divide OT into zones by function and criticality. A *zone* is a group of assets with common security requirements; a *conduit* is the controlled communication path between zones (terminology shared with ISA/IEC 62443).
- **Boundary protection**: firewalls at every zone boundary, default-deny rules, explicit allow-lists of source, destination, and protocol.
- **Industrial DMZ**: a buffer network between enterprise IT and OT hosting historian replicas, patch staging, and remote-access gateways, so no direct IT-to-OT session exists.
- **Unidirectional gateways (data diodes)**: hardware-enforced one-way flow for high-consequence environments where data must leave but commands must never enter.
- **Secure remote access**: brokered through a jump host with multifactor authentication, session logging, and time-boxed vendor access.
- **Logging and monitoring**: centralized logs and passive network monitoring tuned for industrial protocols.
- **Resilience**: redundancy, backup of controller logic and configurations, fail-safe design, and tested recovery.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 650 420" width="650" height="420" role="img">
<title>OT Reference Layering (svg_diagram)</title>
<rect x="0" y="0" width="650" height="420" fill="#ffffff" />
<text x="40" y="26" font-family="sans-serif" font-size="15" font-weight="bold" fill="#1a1a1a">OT Reference Layering (svg_diagram)</text>
<rect x="40" y="44" width="420" height="48" fill="#dbe9f6" stroke="#2b5d8a" />
<text x="52" y="64" font-family="sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">Enterprise IT (business systems)</text>
<text x="52" y="82" font-family="sans-serif" font-size="12" fill="#1a1a1a">ERP, email, corporate identity</text>
<rect x="40" y="96" width="420" height="6" fill="#c0392b" />
<rect x="40" y="106" width="420" height="48" fill="#fdebd0" stroke="#b9770e" />
<text x="52" y="126" font-family="sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">Industrial DMZ</text>
<text x="52" y="144" font-family="sans-serif" font-size="12" fill="#1a1a1a">Historian replica, patch staging, jump host</text>
<rect x="40" y="158" width="420" height="6" fill="#c0392b" />
<rect x="40" y="168" width="420" height="48" fill="#e8f5e9" stroke="#2e7d32" />
<text x="52" y="188" font-family="sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">Site Operations</text>
<text x="52" y="206" font-family="sans-serif" font-size="12" fill="#1a1a1a">Historian, engineering workstation, log collector</text>
<rect x="40" y="220" width="420" height="4" fill="#7f8c8d" />
<rect x="40" y="230" width="420" height="48" fill="#e8f5e9" stroke="#2e7d32" />
<text x="52" y="250" font-family="sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">Supervisory Control</text>
<text x="52" y="268" font-family="sans-serif" font-size="12" fill="#1a1a1a">HMI, SCADA servers</text>
<rect x="40" y="282" width="420" height="4" fill="#7f8c8d" />
<rect x="40" y="292" width="420" height="48" fill="#e8f5e9" stroke="#2e7d32" />
<text x="52" y="312" font-family="sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">Basic Control</text>
<text x="52" y="330" font-family="sans-serif" font-size="12" fill="#1a1a1a">PLCs, RTUs, DCS controllers</text>
<rect x="40" y="344" width="420" height="4" fill="#7f8c8d" />
<rect x="40" y="354" width="420" height="48" fill="#f3e5f5" stroke="#6a1b9a" />
<text x="52" y="374" font-family="sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">Physical Process</text>
<text x="52" y="392" font-family="sans-serif" font-size="12" fill="#1a1a1a">Sensors, actuators, drives</text>
<text x="472" y="104" font-family="sans-serif" font-size="12" fill="#c0392b">Firewall (IT / DMZ)</text>
<text x="472" y="166" font-family="sans-serif" font-size="12" fill="#c0392b">Firewall (DMZ / OT)</text>
<rect x="480" y="230" width="150" height="48" fill="#fff8e1" stroke="#b9770e" stroke-dasharray="5,3" />
<text x="488" y="250" font-family="sans-serif" font-size="12" fill="#1a1a1a">Passive monitoring</text>
<text x="488" y="268" font-family="sans-serif" font-size="12" fill="#1a1a1a">(TAP/SPAN, IDS)</text>
<rect x="480" y="292" width="150" height="48" fill="#fdecea" stroke="#c0392b" stroke-dasharray="5,3" />
<text x="488" y="312" font-family="sans-serif" font-size="12" fill="#1a1a1a">Safety systems (SIS)</text>
<text x="488" y="330" font-family="sans-serif" font-size="12" fill="#1a1a1a">independent layer</text>
</svg>

The layered diagram is an illustrative Purdue-style reference, a widely used industrial layering model, and not a figure reproduced from the publication.

**Example: boundary allow-list**

An nftables ruleset on the DMZ-to-OT firewall permitting only an engineering workstation to reach two PLCs over Modbus/TCP (502) and EtherNet/IP explicit messaging (44818), and dropping and logging everything else:

```nft
table inet ot_boundary {
  set eng_ws { type ipv4_addr; elements = { 10.20.5.10 } }
  set plcs   { type ipv4_addr; elements = { 10.20.1.11, 10.20.1.12 } }

  chain forward {
    type filter hook forward priority 0; policy drop;

    ct state established,related accept
    ip saddr @eng_ws ip daddr @plcs tcp dport { 502, 44818 } ct state new log prefix "OT-ALLOW " accept

    counter log prefix "OT-DROP " drop
  }
}
```

Behavior varies by platform and kernel version. Validate default-drop rules in a test environment or during a maintenance window, because an overly strict rule can interrupt control traffic.

### Applying SP 800-53 Controls: Tailoring and the OT Overlay

SP 800-53 Rev. 5 is NIST's general control catalog, and SP 800-53B defines the low, moderate, and high baselines. Many controls assume IT conditions, so SP 800-82 provides **tailoring guidance** and an **OT overlay**, a set of OT-specific adjustments applied on top of a baseline. The overlay provides tailored baselines for low-, moderate-, and high-impact OT systems. [nist](https://csrc.nist.gov/news/2023/nist-publishes-sp-800-82-revision-3)

Standard tailoring actions (from NIST's RMF documents) as applied to OT:

- **Scoping**: decide which controls apply to which components (for example, a PLC may not support account lockout).
- **Compensating controls**: substitute an alternative that provides comparable protection when a control cannot be implemented as written.
- **Parameter assignment**: set organization-defined values (log retention, session timeouts) with operational constraints in mind.
- **Supplementation**: add controls or enhancements for threats the baseline does not address.

Illustrative OT considerations for selected control families (conceptual, not a reproduction of the overlay's tables; consult the publication for authoritative baseline assignments):

| Control area | OT consideration |
| --- | --- |
| Access control (AC) | Shared operator accounts on HMIs, emergency access that must not block safety actions, remote access via brokered gateways |
| Audit and accountability (AU) | Devices with limited logging; collect at network boundaries and from servers |
| Configuration management (CM) | Baseline controller logic and firmware; change control coordinated with engineering and safety review |
| Contingency planning (CP) | Manual-operations procedures, offline backups of logic and configurations |
| Identification and authentication (IA) | Default credentials, legacy protocols without authentication, multifactor limits on field devices |
| Maintenance (MA) | Vendor remote sessions supervised and time-limited; tool and media sanitization |
| Physical protection (PE) | Control rooms, field cabinets, and remote sites |
| Risk assessment (RA) | Passive discovery; active vulnerability scanning only after testing |
| System and communications protection (SC) | Segmentation, boundary firewalls, and protocol-aware inspection |
| System and information integrity (SI) | Flaw remediation scheduled with outages; application allow-listing as an alternative to signature antivirus |

**Example: tailoring record**

```yaml
control: SI-2
title: Flaw Remediation
baseline_impact: moderate
ot_assets: [PLC-DOSE-01, HMI-02]
tailoring:
  action: scoping_and_compensating
  rationale: Vendor-qualified firmware only; no automatic patching
  implementation:
    - Test patch on staging PLC or simulator
    - Apply during planned outage window
  compensating_controls: [SC-7, SI-4, CM-7]
  residual_risk_owner: Plant Operations Manager
```

### Security Capabilities and Tools

The guide surveys capabilities that fit OT constraints:

- **Passive asset discovery and network monitoring** using taps or SPAN ports, with industrial-protocol parsing.
- **Intrusion detection** tuned to OT baselines and command-level anomalies.
- **Application allow-listing** and host hardening for Windows-based HMIs and servers.
- **Secure remote access gateways** with MFA, recording, and approval workflows.
- **Backup and recovery** of controller logic, HMI projects, and historian data, stored offline.
- **Vulnerability and patch management** driven by asset inventory and vendor advisories.
- **Centralized log management and SIEM** integration at the DMZ.

### Alignment with Other Frameworks

- **NIST CSF**: Revision 3 adds alignment with the Cybersecurity Framework. The CSF's functions (Identify, Protect, Detect, Respond, Recover) provide a program-level vocabulary. [Inference] Because the CSF has since gained a Govern function in version 2.0, organizations mapping SP 800-82 to current CSF should confirm the mapping themselves. [nist](https://csrc.nist.gov/news/2023/nist-publishes-sp-800-82-revision-3)
- **ISA/IEC 62443**: shares zone-and-conduit concepts and is frequently used alongside SP 800-82 for product and system security requirements.
- **SP 800-53 / 800-53B**: control catalog and baselines that the overlay tailors.
- **SP 800-37 and 800-39**: RMF lifecycle and organization-wide risk management.
- **SP 800-30**: risk assessment methodology.
- **SP 800-61, 800-40, 800-92**: incident handling, patch management, and log management companions.
- **Sector requirements** (for example NERC CIP for bulk electric systems) apply regardless of this guide and may be stricter.

### Worked Example: Water Treatment Plant

**Scenario.** A municipal plant uses PLCs for chemical dosing, an HMI in the control room, a historian, and a vendor that needs remote support.

1. **Frame**: tolerance for process-safety impact is near zero; availability tolerance is moderate.
2. **Categorize**: dosing integrity drives a *high* overall impact (see the code above).
3. **Select**: start from the high baseline and apply the OT overlay tailoring.
4. **Architecture**: place the historian replica and remote-access jump host in an industrial DMZ, restrict the engineering workstation to PLC protocols via the allow-list shown earlier, and keep the SIS on an independent network.
5. **Compensating controls**: legacy PLCs cannot authenticate commands, so rely on segmentation, passive monitoring, and physical protection.
6. **Operate and monitor**: log boundary denies, review remote sessions, rehearse manual dosing procedures, and revisit risk after any change.

**Output**

| Decision | Result |
| --- | --- |
| System impact level | High |
| Remote vendor access | Jump host with MFA, approval and recording |
| Unpatchable PLC firmware | Compensated by SC-7, SI-4, CM-7 |
| Recovery readiness | Offline logic backups and tested manual procedure |

### Common Pitfalls

- Running aggressive active scans against production controllers.
- Treating the IT/OT boundary as solved because a single firewall exists, while dual-homed hosts or unmanaged modems bypass it.
- Applying IT password-lockout or auto-patch policies to operator stations where lockout could impede emergency response.
- Skipping an accurate asset inventory, which makes every later control guesswork.
- Leaving vendor remote access permanently open.
- Assuming safety systems are cyber-immune because they are logically independent; TRITON demonstrated otherwise.
- Writing OT policy without engineering and safety sign-off.

**Conclusion**

SP 800-82 Revision 3 gives OT owners a structured path from program governance and risk management through architecture and tailored controls, with consistent respect for safety and availability. Its strength is translating general NIST controls into operating conditions where reboots, scans, and rapid change can be hazardous. Pair it with the current publication page for errata, and treat its overlay and architectural advice as a starting point to be validated against each facility's engineering reality.

**Related Topics**

- ISA/IEC 62443 zones, conduits, and security levels
- NIST SP 800-53B baselines and overlay construction
- NIST RMF (SP 800-37) applied to control systems
- Industrial protocol security (Modbus/TCP, DNP3, OPC UA, EtherNet/IP)
- Purdue model and modern segmentation approaches
- Passive OT network monitoring and anomaly detection
- OT incident response and recovery planning
- Secure remote access for OT vendors
- NERC CIP and sector-specific compliance
- NIST CSF 2.0 mapping for OT