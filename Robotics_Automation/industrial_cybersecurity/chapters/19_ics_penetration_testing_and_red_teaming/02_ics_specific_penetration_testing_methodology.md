## ICS Specific Penetration Testing Methodology


### Overview

**ICS penetration testing** is the authorized, controlled assessment of industrial control system environments to identify exploitable weaknesses before adversaries do. It differs fundamentally from IT penetration testing because the target environment controls physical processes, and an assessment technique that is safe on an enterprise server (a crash, a reboot, a malformed packet) can be unsafe on a PLC controlling a pump, a breaker, or a safety function.

Standard IT-oriented methodologies (PTES, OWASP Testing Guide, NIST SP 800-115) provide the general testing lifecycle, but ICS testing requires substantial adaptation grounded in ISA/IEC 62443, NIST SP 800-82, and sector-specific guidance. The defining principle across all reputable ICS testing methodology is: **safety and availability take precedence over thoroughness.** A finding not discovered is preferable to a process upset, injury, or environmental release caused by the test itself.

**Key Points**

- ICS penetration testing is conducted under strict authorization, scoping, and safety controls, typically with operations and engineering personnel directly involved in real time.
- Passive and non-intrusive techniques are preferred wherever possible; active exploitation against production controllers is rarely performed without a redundant or offline twin system.
- The objective is to identify and prioritize risk to the physical process and safety, not merely to achieve code execution.
- Findings must be communicated in terms operations and engineering can act on, not only in technical security terms.

### How ICS Testing Differs from IT Testing

| Dimension | IT Penetration Testing | ICS Penetration Testing |
| --- | --- | --- |
| Primary risk of testing itself | Service disruption, data exposure | Physical damage, safety incident, environmental release, production loss |
| Preferred technique | Active scanning and exploitation | Passive analysis first; active testing constrained and staged |
| Target fragility | Generally robust | Many devices have thin TCP/IP stacks and can crash under malformed or high-volume traffic |
| Test environment | Often production, with rollback plans | Preference for lab, digital twin, or vendor test bench; production testing requires exceptional controls |
| Timing | Flexible | Coordinated around production schedules, shift patterns, and safety windows |
| Stakeholders | IT and security teams | Operations, engineering, safety, and management, in addition to IT security |
| Patch state of targets | Usually current | Frequently legacy, unpatched, or end-of-life by design |
| Regulatory context | Data protection law | Sector safety and reliability regulation (NERC CIP, sector-specific rules) |
| Success criterion | Demonstrated exploitation | Demonstrated risk to the process, safely proven or reasoned about without live exploitation |

### Governing Standards and References

| Reference | Relevance |
| --- | --- |
| ISA/IEC 62443-3-3 and 4-2 | Security requirements against which findings are assessed |
| NIST SP 800-82 | OT security guidance including testing considerations |
| NIST SP 800-115 | General technical guide to information security testing, adaptable as a base framework |
| PTES (Penetration Testing Execution Standard) | General methodology phases, adapted for ICS constraints |
| MITRE ATT&CK for ICS | Adversary tactics and techniques used to structure objectives and reporting |
| ISASecure and IEC 62443 certification schemes | Product-level assurance testing (distinct from site assessments, but related) |
| Sector guidance (for example, NERC CIP, TSA pipeline security directives) | Regulatory constraints on scope and disclosure |

### Methodology Phases

```mermaid
flowchart TD
    A["1. Pre-engagement and scoping"] --> B["2. Rules of engagement and safety planning"]
    B --> C["3. Passive information gathering"]
    C --> D["4. Passive and safe active network discovery"]
    D --> E["5. Vulnerability identification"]
    E --> F["6. Controlled exploitation<br/>(lab or approved production activity only)"]
    F --> G["7. Post-exploitation and impact analysis<br/>(often theoretical for OT)"]
    G --> H["8. Reporting and risk prioritization"]
    H --> I["9. Remediation support and retesting"]
```

#### Phase 1: Pre-Engagement and Scoping

This phase is significantly heavier in ICS testing than in IT testing, because scope decisions directly determine safety exposure.

- **Define objectives:** Compliance driven, risk driven, or specific to a project (commissioning, upgrade, merger due diligence).
- **Define boundaries explicitly:** Which Purdue levels, zones, and conduits are in scope. Testing above Level 3 (enterprise, business planning) may follow IT rules; Levels 0 through 3 require OT rules.
- **Asset criticality classification:** Identify safety instrumented systems, single points of failure, and devices whose disruption has severe consequences; these are typically excluded from active testing or tested only on a twin.
- **Environment selection:** Determine whether testing occurs in production, on a redundant/standby system, on a vendor test bench, or on a digital twin or simulator.
- **Data handling agreement:** Since ICS data can include proprietary process recipes or safety-critical logic, define handling, storage, and destruction requirements.
- **Stakeholder identification:** Plant manager, control systems engineer, safety officer, IT security, and often the equipment vendor, must all be identified and briefed.

**Example: Scope exclusion table**

```plaintext
In Scope:
  - Level 3 historian and engineering workstations (network and host testing)
  - Level 2 HMI/SCADA servers (network testing; host testing only during
    planned maintenance window)
  - Network segmentation between Level 3 and Level 2 (firewall rule review
    and controlled traffic testing)

Excluded from active testing:
  - Safety Instrumented System (SIS) controllers and network (assessment
    via documentation review and architecture analysis only)
  - Production PLCs on Line 1 and Line 2 during active production
  - Any device identified by the client as single-point-of-failure without
    a redundant twin
```

#### Phase 2: Rules of Engagement and Safety Planning

- **Written Rules of Engagement (RoE):** Explicit list of permitted and prohibited techniques, target lists, time windows, and emergency stop procedures.
- **Kill switch and abort criteria:** A defined mechanism and named individuals who can halt testing immediately, and clear criteria for when to invoke it (unexpected process behavior, alarm activation, loss of communication with a device).
- **On-site or on-call operations liaison:** Someone with process knowledge present or reachable throughout active testing, able to interpret the physical impact of test actions in real time.
- **Emergency communication plan:** Direct channel to control room and safety personnel, separate from normal reporting channels.
- **Backup and rollback readiness:** Confirmed, verified backups of any device that will be actively tested, taken immediately before testing.
- **Testing windows:** Scheduled during planned maintenance, reduced-capacity operation, or non-critical periods where feasible.
- **Legal and insurance considerations:** Liability, indemnification, and insurance coverage for potential process impact.

**Example: Rules of Engagement excerpt**

```plaintext
Permitted:
  - Passive network capture via existing SPAN port
  - Active discovery (ICMP, ARP) restricted to Level 3 and Level 2
    management VLANs only, at low rate (max 1 pps per host)
  - Authenticated configuration review of HMI and engineering workstations
  - Credential strength testing against a non-production directory replica

Prohibited without separate written approval:
  - Any write command to a PLC, RTU, or field device
  - Firmware upload or configuration change to any controller
  - Denial-of-service or fuzzing techniques against any Level 0-2 device
  - Testing of the Safety Instrumented System under any circumstance
  - Testing during the 06:00-14:00 production shift

Abort trigger: Any unexpected alarm, HMI anomaly, or process deviation
observed by the operations liaison. Testing halts immediately upon
verbal or radio instruction from the liaison, with no requirement to
explain before stopping.
```

#### Phase 3: Passive Information Gathering (Reconnaissance)

- **Documentation review:** Network diagrams, asset inventories, vendor manuals, prior assessment reports, safety case documentation, and change logs.
- **Interviews:** Engineers and operators describe normal operation, known fragile devices, and prior incidents.
- **Open-source intelligence (OSINT):** Publicly exposed engineering documentation, vendor forum posts, job postings revealing technology stack, and exposed devices on services such as Shodan or Censys (reviewed, not actively probed, unless explicitly authorized).
- **Physical walk-down:** Site visit to observe actual cabling, device labeling, and network topology, which frequently differs from documentation.

#### Phase 4: Passive and Safe Active Network Discovery

- **Passive network monitoring:** Capture from an existing SPAN port or a temporarily installed tap (never an inline device) to build an asset and communication baseline without generating new traffic.
- **Protocol identification:** Deep packet inspection to identify industrial protocols in use (Modbus, DNP3, EtherNet/IP, PROFINET, OPC, IEC 61850) and their traffic patterns.
- **Careful active discovery:** If active probing is authorized, use low, controlled rates and protocols known to be safe for the specific device models present, generally limited to standard ICMP and ARP rather than aggressive port scanning.
- **Avoid default IT scanning tools' default behavior:** Standard scanners' default timing templates and probe sets are frequently unsafe against ICS devices; ICS-aware scanning profiles, or manual, throttled queries, are used instead.

**Example: Passive asset discovery command (read-only capture)**

```bash
# Capture from an existing SPAN port; do not connect this host inline
tcpdump -i eth1 -w ot_baseline_capture.pcap
```

```bash
# Analyze captured Modbus traffic offline for asset and function code
# inventory, without sending any packets to the live network
tshark -r ot_baseline_capture.pcap -Y "mbtcp" \
  -T fields -e ip.src -e ip.dst -e mbtcp.unit_id -e modbus.func_code
```

#### Phase 5: Vulnerability Identification

- **Configuration review:** Manual review of firewall rules, VLAN segmentation, remote access configuration, account and password policy, and patch levels against known CVEs for identified asset versions.
- **CVE correlation:** Match identified device models and firmware or software versions against public vulnerability databases (NVD, ICS-CERT advisories), rather than exploiting them, to establish theoretical exposure.
- **Architecture analysis against IEC 62443 zone and conduit requirements:** Identify missing segmentation, flat networks, or unauthorized paths between zones.
- **Credential and access review:** Identify default, shared, or weak credentials through review and low-risk authenticated checks rather than brute-force attacks against live controllers.
- **Wireless assessment:** Review of any wireless links (industrial Wi-Fi, cellular, proprietary radio) for encryption and authentication weaknesses.
- **Supply chain and remote access review:** Vendor VPN configurations, jump host hardening, and third-party access controls.

#### Phase 6: Controlled Exploitation

This is the phase most different from IT testing. Exploitation against live production ICS devices is exceptional rather than routine.

**Preferred approach:**

1. Attempt exploitation only against a **lab replica, digital twin, vendor test bench, or a genuinely redundant standby unit** identical in model and firmware to the production device.
2. If a finding cannot be safely validated, document it as a **theoretical or CVE-correlated finding** rather than exploiting production to prove it.
3. Where production testing of a specific vulnerability is essential and unavoidable, it is performed only with explicit written approval, a dedicated safety review, the operations liaison present, and typically during a planned outage.
4. Techniques inherently unsafe against fragile embedded devices, such as protocol fuzzing, denial-of-service, or malformed packet injection, are confined to lab environments.

| Exploitation Class | Typical Approach in ICS Testing |
| --- | --- |
| Unauthenticated protocol commands (for example, unauthenticated Modbus writes) | Demonstrated on a lab or twin controller; documented as a finding for production without live execution |
| Default or weak credentials on HMI/engineering software | Verified through authenticated review or credential audit rather than active login attempts on production |
| Known CVEs in HMI/SCADA software | Validated in a lab instance matching the production version, or accepted as confirmed based on version match and vendor advisory |
| Network segmentation bypass | Demonstrated by tracing permitted paths and, where safe, sending a single benign, clearly identifiable packet to confirm reachability, not by injecting actual control commands |
| Engineering workstation compromise (phishing, USB, local exploit) | Often performed similarly to IT testing, since these hosts run standard operating systems, but change and rollback plans are still required |
| Wireless and remote access exploitation | Assessed on lab equivalents where the finding involves protocol-level manipulation |

**Example: Documenting a theoretical finding without production exploitation**

```plaintext
Finding: Unauthenticated write capability on Modbus/TCP (PLC-PL2-01)

Evidence:
 - Passive capture confirms PLC-PL2-01 accepts function code 0x06 and
   0x10 (write) requests from the HMI subnet
 - Vendor documentation confirms this PLC model has no built-in
   authentication for Modbus/TCP
 - Validated in lab on an identical spare unit (Model X, firmware v2.3):
   an unauthenticated write from a test host successfully changed a
   holding register value

Production impact (assessed, not tested live):
 - Any host with network reachability to PLC-PL2-01 on tcp/502 could
   issue unauthorized write commands without authentication
 - Given absence of network segmentation between the HMI subnet and
   general Level 2 network (see Finding NET-04), this represents
   significant exposure

Recommendation:
 - Implement network segmentation restricting Modbus/TCP access to
   authorized HMI and historian hosts only
 - Evaluate compensating controls (protocol-aware firewall or unidirectional
   gateway) since the protocol itself cannot be retrofitted with
   authentication
```

#### Phase 7: Post-Exploitation and Impact Analysis

In IT testing, post-exploitation often includes privilege escalation, lateral movement, and data exfiltration to demonstrate full compromise. In ICS testing, post-exploitation is largely **impact analysis reasoned from architecture and lab results**, rather than live escalation on production control paths.

- **Lateral movement mapping:** Identify (through documentation and lab or controlled testing) what an attacker who compromised a given host could reach next, without necessarily executing every step live.
- **Process impact modeling:** Work with engineers to reason through what a given manipulated value or command would cause physically (for example, "a spoofed low-level reading in this tank could cause an overflow"), rather than proving it by actually causing an overflow.
- **Safety function interaction:** Assess whether a compromise path could affect or be independent of the safety instrumented system, generally through architecture review rather than live testing.
- **Data at risk:** Identify exposure of process recipes, historian data, or engineering intellectual property reachable via identified paths.

#### Phase 8: Reporting and Risk Prioritization

ICS reports must serve two audiences: security teams and operations or engineering leadership who make remediation and investment decisions.

**Report structure commonly includes:**

- Executive summary in business and safety risk terms, not only technical terms
- Methodology and scope, explicitly noting what was and was not tested and why
- Architecture assessment against IEC 62443 zones and conduits
- Findings, each with: description, evidence, affected assets, how it was validated (live, lab, or theoretical), likelihood, physical and safety consequence, and remediation guidance
- A risk matrix weighing likelihood against **physical and safety consequence**, not only data confidentiality impact
- Prioritized remediation roadmap that accounts for the OT patching and change constraints described in maintenance and outage planning
- Compensating controls where direct remediation (such as patching a legacy PLC) is not feasible

**Example: Risk rating approach adapted for OT**

A commonly used adaptation weights consequence more heavily than in IT scoring:

$$\text{Risk} = \text{Likelihood} \times \text{Consequence}_{\text{safety, environmental, production}}$$

| Consequence Level | Description |
| --- | --- |
| Catastrophic | Potential for injury, fatality, or major environmental release |
| Major | Significant production loss or equipment damage |
| Moderate | Limited production impact, recoverable quickly |
| Minor | Negligible physical impact, primarily data or visibility loss |

Findings rated with catastrophic or major consequence are typically prioritized for remediation regardless of exploitation likelihood, reflecting the asymmetric cost of OT incidents. [Inference] Exact weighting schemes vary by organization and are usually formalized in the client's own risk methodology rather than a universal standard.

#### Phase 9: Remediation Support and Retesting

- Assist engineering and operations in translating findings into changes compatible with change management and safety review processes.
- Distinguish remediations achievable through configuration change (segmentation, account policy) from those requiring capital investment or vendor involvement (protocol replacement, hardware upgrade).
- Schedule retesting aligned with planned outages or maintenance windows, since OT remediation often cannot be applied immediately.

### Testing Approach by Purdue Level

| Level | Typical Testing Approach |
| --- | --- |
| Level 4/5 (Enterprise) | Standard IT penetration testing methodology applies largely unmodified |
| Level 3.5 (Industrial DMZ) | Firewall rule review, segmentation testing, jump host hardening review |
| Level 3 (Site operations, historian, engineering workstations) | Host and network testing similar to IT, with backup and rollback discipline; often the most actively tested OT layer |
| Level 2 (HMI, SCADA servers) | Configuration and authentication review; active testing during maintenance windows only |
| Level 1 (PLC, RTU, DCS controllers) | Primarily passive analysis, protocol review, and lab-based validation; live exploitation avoided |
| Level 0 (Sensors, actuators) | Assessed via architecture and physical security review; not directly targeted by network-based testing |

### Common Tool Categories

Tool selection favors passive, protocol-aware, and rate-limited tools over aggressive IT-oriented defaults.

| Category | Purpose | Examples (non-exhaustive) |
| --- | --- | --- |
| Passive capture and analysis | Traffic capture and offline analysis | tcpdump, Wireshark, Zeek with ICS protocol parsers |
| ICS protocol tooling | Interact with or parse industrial protocols in a lab | Modbus and DNP3 libraries, vendor engineering software |
| Network scanning (throttled) | Safe asset discovery | Nmap with conservative timing and limited probe sets, GRASSMARLIN-style passive tools |
| Vulnerability correlation | Match assets to known CVEs | NVD, CISA ICS advisories, vendor bulletins |
| Configuration auditing | Review host and network hardening | CIS benchmarks adapted for OT, vendor hardening guides |
| Simulation and digital twins | Safe exploitation and validation | Vendor-provided simulators, open-source ICS testbeds, virtualized PLC images |

Specific product names and capabilities change over time; current documentation should be consulted before tool selection, and any tool must be evaluated for safety against the specific device models in scope before use.

### Team Composition

| Role | Contribution |
| --- | --- |
| ICS-experienced penetration tester | Testing execution with OT safety awareness |
| Control systems engineer (client side) | Interprets physical risk of any proposed test action |
| Operations liaison | Real-time authority to pause or redirect testing |
| Safety officer | Reviews and approves test plan against safety case |
| IT security lead | Coordinates IT-side scope and existing tooling |
| Vendor representative (where applicable) | Provides device-specific safety guidance and lab support |

### Best Practices Summary

1. **Never test what you are not prepared to break, unless it is on a twin.** If a device cannot be safely reset or restored, do not actively exploit it in production.
2. **Passive first, always.** Extract maximum information before sending a single active packet.
3. **Validate on a twin before claiming production exploitation.** Document theoretical findings honestly rather than proving them destructively.
4. **Keep the operations liaison in the room or on the line at all times during active testing.**
5. **Write explicit, granular Rules of Engagement.** Ambiguity about what is permitted is itself a safety risk.
6. **Back up before touching anything**, even during "read-only" authenticated review.
7. **Report in physical and safety consequence terms**, not only CVSS scores, so that operations and leadership can prioritize correctly.
8. **Time testing around production schedules**, and never assume a "quiet period" without confirming with operations.
9. **Treat safety instrumented systems as generally out of scope for active testing**, addressed instead through architecture and documentation review.
10. **Build in retesting** aligned to the client's actual outage and change windows, since OT remediation timelines differ from IT.

**Conclusion**

ICS-specific penetration testing methodology adapts the general penetration testing lifecycle to the realities of fragile, safety-critical, long-lived industrial systems. The defining shift from IT methodology is the priority placed on safety and availability over completeness: passive techniques are preferred, active exploitation is confined to lab or twin environments wherever possible, and every phase involves close coordination with operations, engineering, and safety personnel. Reporting translates technical findings into physical and safety consequence terms so that organizations can prioritize remediation appropriately within the constraints of OT change management.

**Related Topics**

- ISA/IEC 62443 zones, conduits, and security levels
- Passive network monitoring and industrial protocol analysis
- Digital twins and ICS testbeds for safe exploitation validation
- Vulnerability management and patching constraints in OT
- Red team versus purple team engagements in industrial environments
- Rules of engagement and safety planning for OT assessments
- Risk scoring models adapted for physical and safety consequence
- Vendor and third-party coordination in security assessments
- OT asset inventory and criticality classification
- Compensating controls for unpatchable legacy devices