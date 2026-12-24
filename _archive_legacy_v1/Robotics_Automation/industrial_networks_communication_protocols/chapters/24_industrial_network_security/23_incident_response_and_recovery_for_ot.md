## Incident Response and Recovery for OT


### Overview

**Incident response (IR)** in operational technology (OT) is the coordinated capability to prepare for, detect, analyze, contain, eradicate, and recover from cybersecurity events that affect industrial control systems (ICS), while protecting **human safety, environmental integrity, and process continuity**. **Recovery** is the disciplined restoration of systems, data, logic, and process state to a verified, trustworthy operating condition, followed by lessons learned that feed back into prevention and detection.

OT incident response differs materially from enterprise IT response:

| Dimension | Enterprise IT | OT / ICS |
| --- | --- | --- |
| Overriding priority | Confidentiality, integrity, availability of data | **Safety**, then availability and process integrity |
| Containment reflex | Isolate or power off affected hosts quickly | Isolation can trigger a process upset, trip, or unsafe state; containment needs operations approval |
| Forensic access | Agents, disk imaging, EDR on most hosts | Many devices have no logging, no agent, and no image capability; evidence comes from network captures, historians, and vendor tools |
| Recovery source | Reimage from golden images, restore from backups | Requires vendor-qualified software, controller logic backups, licenses, and physical process re-validation |
| Downtime tolerance | Hours to days acceptable for many systems | Continuous processes may tolerate none; restart sequences can take days and carry safety risk |
| Decision makers | Security and IT leadership | Operations, process safety, engineering, plant management, plus security |
| Impact types | Data loss, financial, reputational | Physical damage, injury, environmental release, product loss, regulatory events |
| Asset lifetime | 3–5 years | 15–30+ years; legacy and unsupported systems common |
| Change control | Rapid | Management of Change (MOC), safety review, and maintenance windows |

Relevant standards and guidance:

- **NIST SP 800-61 Rev. 3**: Incident Response Recommendations and Considerations for Cybersecurity Risk Management (aligned with NIST CSF 2.0). **Rev. 2** describes the classic preparation, detection and analysis, containment/eradication/recovery, and post-incident activity lifecycle.
- **NIST SP 800-82 Rev. 3**: Guide to OT Security, including incident handling and recovery considerations.
- **NIST CSF 2.0**: Respond (RS) and Recover (RC) functions, plus Govern (GV).
- **IEC 62443-2-1**: security program requirements for asset owners, including incident handling. **IEC 62443-3-3**: SR 6.1 and SR 6.2 (monitoring), SR 7.3 (control system backup), SR 7.4 (control system recovery and reconstitution), SR 7.5 (emergency power), SR 7.6 (network and security configuration settings), SR 7.7 (least functionality), SR 7.8 (component inventory).
- **IEC 62443-2-4**: service provider requirements, including incident coordination.
- **ISO/IEC 27035** series: information security incident management.
- **SANS ICS Five Critical Controls**: ICS incident response plan, defensible architecture, ICS network visibility, secure remote access, risk-based vulnerability management.
- **MITRE ATT&CK for ICS**: technique taxonomy for scoping and reporting.
- **NERC CIP-008** (cyber security incident reporting and response planning), **CIP-009** (recovery plans for BES Cyber Systems), and **CIP-007/010** for supporting controls, for North American bulk electric systems.
- **TSA security directives** (U.S. pipelines and rail), **NIS2** (EU) incident notification, and sector regulators, which impose reporting timelines. [Unverified] Specific deadlines and thresholds change, so confirm current requirements with legal and compliance.
- **IEC 61511 / IEC 61508**: functional safety lifecycle, relevant when recovery touches safety instrumented systems (SIS).
- **CISA** ICS advisories, joint advisories, and the **CISA Incident Reporting** channels; **ISAC** sharing (E-ISAC, WaterISAC, others).

**Key Points**

- OT incident response is a **joint discipline** among operations, engineering, process safety, IT security, and management. A security-only response plan will fail where it conflicts with process safety.
- **Safety first**: every containment or recovery action must be evaluated for its effect on the physical process. The ability to **operate manually or in a degraded state** is a core resilience capability.
- **Preparation determines outcomes.** Verified offline backups, known-good logic, current inventory, tested playbooks, and rehearsed communications matter more than tooling during the incident.
- Recovery means returning to a **trusted** state, not merely a running one. Restoring from compromised backups or leaving persistence in place invites reinfection.
- Product behavior, vendor procedures, legal obligations, and tools vary by organization and jurisdiction. Validate every procedure in a test environment and with counsel.

---

### Threat Scenarios Driving OT Response Planning

| Scenario | Characteristics | Typical Response Challenges |
| --- | --- | --- |
| **Ransomware on IT spreading toward OT** | Encryption of Windows servers and HMIs, domain compromise, lateral movement through the DMZ | Decision to pre-emptively disconnect OT from IT; loss of historian and MES visibility; dependence on domain services |
| **Ransomware inside OT zones** | HMIs, SCADA servers, historians, engineering workstations encrypted | Loss of view and control; manual operation; license and image availability |
| **Unauthorized controller changes** | Logic download, mode change, setpoint manipulation, firmware change | Distinguishing malicious from authorized changes; verifying logic integrity |
| **Compromised remote access or vendor channel** | Stolen credentials, vendor tool abuse, supply chain compromise | Rapid suspension of access without breaking support obligations |
| **Targeted process manipulation or safety system attack** | TRITON/TRISIS-like attacks on safety controllers | Possible unsafe process states; need for process and safety experts immediately |
| **Wiper or destructive malware** | Irreversible data and firmware destruction | Backups and spare hardware become the only recovery path |
| **Denial of service / network disruption** | Flooding, broadcast storms, rogue devices | Distinguishing attack from misconfiguration or device fault |
| **Insider misuse or error** | Authorized user performs harmful action | Accountability, privileged access review |
| **Third-party or cloud service compromise** | Managed service, historian-as-a-service, remote monitoring | Limited visibility into provider environment; contractual notification |
| **Physical-cyber events** | Tampered cabinets, rogue USB, stolen devices | Chain of custody, physical evidence, law enforcement involvement |

---

### Incident Response Lifecycle for OT

```mermaid
flowchart TD
    P[1. Preparation: plans, roles, backups, tooling, exercises] --> D[2. Detection and triage]
    D --> A[3. Analysis and scoping]
    A --> S{Safety or process impact?}
    S -- Yes --> OPS[Engage operations and process safety immediately]
    S -- No --> C
    OPS --> C[4. Containment: short-term and long-term]
    C --> E[5. Eradication]
    E --> R[6. Recovery and validation]
    R --> L[7. Post-incident review and improvement]
    L --> P
    D -. escalation .-> COMM[Communications, legal, regulatory reporting]
    A -. evidence .-> F[Forensics and evidence preservation]
    COMM -. ongoing .-> C
    F -. ongoing .-> E
```

The lifecycle is iterative. New findings during eradication or recovery often force a return to scoping and containment.

---

### Phase 1: Preparation

#### Governance, Roles, and Authority

Define who does what **before** an incident. A typical OT incident response structure:

| Role | Responsibilities |
| --- | --- |
| **Incident Commander** | Overall coordination, decisions, priorities, resource allocation |
| **OT Operations Lead / Shift Supervisor** | Process state, manual operation decisions, safe shutdown authority, operator coordination |
| **Process Safety / Functional Safety Lead** | Evaluate safety implications of containment and recovery actions, SIS integrity |
| **Control Systems / Automation Engineers** | Controller logic, DCS/SCADA/PLC platforms, backup and restore, vendor tools |
| **OT Security Lead** | Technical analysis, monitoring, containment design, detection tuning |
| **IT Security / SOC** | Enterprise telemetry, identity, network, threat intelligence, shared tooling |
| **Network Engineering** | Segmentation changes, firewall rules, mirroring, switch operations |
| **Forensics Lead** | Evidence acquisition, chain of custody, malware analysis |
| **Communications Lead** | Internal and external communications, media |
| **Legal / Compliance / Privacy** | Regulatory notification, contracts, evidence handling, law enforcement liaison |
| **Management / Executive Sponsor** | Business decisions, authorization for shutdowns and spending |
| **Vendor / Integrator Liaison** | Coordination with suppliers for support, patches, and recovery media |
| **Insurance and external IR retainer contacts** | Specialist support, coverage requirements |

Pre-authorize **decision rights**, especially: who may isolate a network segment, who may order a controlled shutdown, who may switch to manual operation, and who may declare the incident closed.

#### The OT Incident Response Plan

A plan should be **short enough to use under stress** and supported by detailed playbooks. Contents:

1. Scope, definitions, and incident classification scheme.
2. Roles, contact lists (with out-of-band methods), and escalation paths.
3. Decision matrix linking incident severity to required approvals.
4. Communications plan (internal, regulators, customers, vendors, media).
5. Playbook index and triggers.
6. Evidence handling procedures.
7. Recovery priorities, dependencies, and reference to recovery plans.
8. Integration with **business continuity**, **disaster recovery**, **emergency response**, and **process safety** plans (HAZOP, emergency shutdown, and operating procedures).
9. Testing and maintenance schedule.

#### Severity Classification

An example scheme (organization-defined):

| Level | Description | Example | Typical Response |
| --- | --- | --- | --- |
| **Sev 4: Low** | Policy violation, no impact on control | Unauthorized USB insertion on a non-critical host, blocked | SOC handling, ticket |
| **Sev 3: Medium** | Compromise or suspicious activity in OT-adjacent systems, no process effect | Malware on a Level 3 host, no lateral movement observed | OT security lead engaged |
| **Sev 2: High** | Confirmed compromise within OT zones or potential process impact | Unauthorized logic download, ransomware on HMI | Incident commander, operations and safety engaged |
| **Sev 1: Critical** | Active process impact, loss of control or view, safety risk, or regulated reportable event | Safety controller manipulation, widespread control system encryption | Full crisis team, executive notification, regulatory clocks start |

A scoring heuristic can complement judgment:

$$S = w_1 \cdot C + w_2 \cdot X + w_3 \cdot P + w_4 \cdot L$$

where $C$ is asset criticality, $X$ is confidence in compromise, $P$ is potential or actual process and safety impact, and $L$ is likelihood of spread (each normalized 0 to 1, with $\sum w_i = 1$). Weights are organization-defined, so treat this as an illustrative aid rather than a standard. [Inference]

#### Technical Readiness Checklist

| Capability | Preparation Actions |
| --- | --- |
| **Asset inventory** | Current, accurate inventory with owners, criticality, zones, firmware, and network locations (passive discovery plus engineering records) |
| **Network visibility** | Sensors at conduits and critical cells, retained flow and packet metadata, firewall and remote access logs forwarded to a SIEM |
| **Backups** | Offline or immutable backups of controller logic, HMI/SCADA projects, historian configuration, network device configs, and OS images; hash recorded; restoration tested |
| **Known-good media and licenses** | Vendor installers, patches, license keys or dongles, and driver packages stored offline and verified |
| **Spare hardware** | Pre-staged spare PLCs, switches, firewalls, HMIs, and servers with verified firmware |
| **Out-of-band communications** | Phones, radios, and a messaging channel independent of the potentially compromised domain and email |
| **Forensic toolkit** | Write blockers, packet capture kits, TAPs, portable sensors, memory capture tools approved for OT hosts |
| **Containment mechanisms** | Pre-designed and **tested** isolation points (firewall rules, switch ports, jump host disablement) with documented effects on the process |
| **Manual and degraded operation procedures** | Operators trained and equipped to run the process without HMI, SCADA, or remote control |
| **Access management** | Privileged account inventory, credential vaulting, ability to rotate credentials quickly, break-glass accounts |
| **Vendor and retainer agreements** | Contracts that define support response times, access methods, and incident cooperation |
| **Logging and time sync** | Reliable time sources and retention that cover the typical dwell-time window |

#### Backup Strategy for OT

Follow a **3-2-1-1-0** principle adapted to OT: three copies, two media types, one offsite, one offline or immutable, zero verified-restore errors.

| Asset | Backup Content | Notes |
| --- | --- | --- |
| **PLC/DCS controllers** | Program/logic, hardware configuration, tag databases, parameters, retained values where relevant | Use vendor tools; record firmware version with the backup; compute and store a hash |
| **HMI/SCADA** | Application projects, graphics, alarm configuration, scripts, certificates, runtime databases | Include version and licensing information |
| **Historians** | Configuration, tag lists, interfaces, and data per retention policy | Data restore may be lower priority than control restoration |
| **Windows/Linux hosts** | Full-system images, domain controller backups (system state), configuration | Store images offline, test restores to dissimilar hardware or virtual platforms |
| **Network devices** | Switch, router, and firewall configurations and firmware images | Automate collection, version control, and alert on changes |
| **Safety systems (SIS)** | Safety logic, proof-test records, validated configurations | Handle under functional safety procedures; restoration typically requires revalidation |
| **Credentials and keys** | Certificates, key material, vault exports | Protect with strong access control and separate storage |

Backup integrity example:

```text
sha256sum plc_line3_logic_2026-09-15.zap > plc_line3_logic_2026-09-15.sha256
# Store the hash separately from the backup, and record it in the inventory
sha256sum -c plc_line3_logic_2026-09-15.sha256
```

**Protect the backups themselves.** Ransomware operators target backup servers and shares. Keep at least one copy **offline or immutable**, restrict access, and test restoration regularly. Backup of a compromised controller can preserve malicious logic, so keep **multiple generations** and designate **golden baseline** versions created at commissioning or after verified changes. [Inference]

Recovery capability can be expressed through objectives:

$$RTO \geq T_{detect} + T_{decide} + T_{restore} + T_{validate}$$

where $RTO$ is the recovery time objective and the right-hand side sums time to detect, decide on actions, restore systems, and validate before returning to service. Many organizations find that **decision and validation time** dominate, not the technical restore. The **recovery point objective (RPO)** defines tolerable data and configuration loss (for example, how recent the last verified controller logic backup must be).

#### Exercises and Training

- **Tabletop exercises** involving operations, safety, IT, legal, and communications, using realistic OT scenarios (ransomware at shift change, vendor session logic download, loss of view).
- **Technical drills**: restore a PLC from backup on a test bench, rebuild an HMI from an image, fail over to manual operation, isolate a segment and observe process effects.
- **Purple-team exercises** validating detection and response.
- **Cross-training** so operations understand security basics and security staff understand process fundamentals.
- Capture **findings and actions** after every exercise, and assign owners and deadlines.

---

### Phase 2: Detection and Triage

Detection sources include OT network detection platforms, firewall and conduit logs, SIEM correlation, host telemetry on Windows systems, operator observations (unexpected HMI behavior, unexplained alarms, controller mode changes), vendor notifications, threat intelligence, and external reports (CISA, ISACs, law enforcement).

**Operators are sensors.** Provide a simple, blame-free channel for reporting odd behavior, and train staff to distinguish routine faults from suspicious patterns. Many OT incidents are first noticed as process or system anomalies.

#### Initial Triage Questions

1. What was observed, when, and by whom or what source?
2. Which assets, zones, and processes are involved or potentially affected?
3. Is there any **current or imminent safety, environmental, or production impact**?
4. Is the activity confirmed malicious, suspicious, or possibly a fault or authorized change? (Check MOC records, work orders, maintenance schedules.)
5. Is the activity ongoing, spreading, or contained?
6. What is the earliest evidence of compromise?
7. What notification obligations might be triggered?

#### Distinguishing Faults from Attacks

Many OT symptoms have several possible causes. A structured differential avoids both overreaction and complacency.

| Symptom | Possible Benign Causes | Possible Malicious Causes | Discriminating Checks |
| --- | --- | --- | --- |
| Loss of communication to a PLC | Cable or NIC fault, power loss, switch failure, misconfiguration | DoS, network manipulation, device compromise | Link status, switch logs, port counters, recent changes, traffic captures |
| Unexpected controller mode change | Operator action, maintenance, fault condition | Unauthorized engineering session | Audit log, key switch position, session logs, MOC records |
| Setpoint changed | Recipe change, operator action | HMI compromise, malicious write | Operator log, application audit trail, network write commands, source host |
| HMI slowdown or crashes | Resource exhaustion, software bug, patch | Malware, cryptominer, ransomware precursor | Host performance and process list, EDR or event logs, file changes |
| Network storm or flapping | Loop, faulty device, topology change | Malicious flooding, rogue device | STP events, MAC table changes, packet capture |

[Inference] Treat ambiguity conservatively: preserve evidence and involve operations while analysis continues, because the cost of false escalation is usually lower than the cost of missed compromise in safety-relevant systems.

---

### Phase 3: Analysis and Scoping

Scoping answers: **what is affected, how did the adversary get in, what can they reach, and what have they done?** Use multiple sources because no single source is complete in OT.

#### Evidence Sources

| Source | Evidence Value | Caveats |
| --- | --- | --- |
| **Network captures and flow data** | Communications between devices, commands issued, lateral movement | Visibility depends on sensor placement; encrypted traffic limits content |
| **OT detection platform alerts and asset data** | Protocol-aware detections, device changes | Alert quality varies; verify against raw data |
| **Firewall, VPN, jump host, and remote access logs** | Entry paths, vendor sessions, conduit violations | Check log retention |
| **Windows event logs, Sysmon, EDR telemetry** | Logons, process creation, services, persistence | Only on hosts with logging enabled |
| **Controller audit logs and diagnostic buffers** | Mode changes, downloads, forced values, faults | Often limited, rotate quickly, vendor-specific |
| **SCADA/DCS application logs and alarm/event journals** | Operator actions, configuration edits, alarm suppression | Critical for process-level reconstruction |
| **Historian data** | Process variable trends before, during, and after | Compare physical response to commands; can be manipulated or replayed |
| **Backups and baselines** | Known-good comparison for logic and configuration | Backup integrity must be established first |
| **Memory and disk images** | Malware, persistence, credentials | Capture selectively on non-critical or redundant hosts; follow vendor guidance |
| **Physical and environmental records** | Badge logs, cabinet alarms, CCTV, key switch records | Important for insider and physical scenarios |
| **Vendor and integrator records** | Remote sessions, work orders | Request promptly |
| **Threat intelligence** | Indicators, TTP matches | Filter for OT relevance |

#### Scoping Techniques

- **Hunt for the entry point** using remote access logs, DMZ firewall logs, and first-seen events.
- **Reconstruct the timeline** in UTC from all sources, noting clock offsets.
- **Map observed behavior to MITRE ATT&CK for ICS** to identify likely next steps and gaps.
- **Compare current logic, configuration, and firmware** against golden baselines using hash and diff tools.
- **Check for persistence** on Windows hosts (scheduled tasks, services, registry run keys, startup items), engineering workstation project files, and network devices (new accounts, rules, SNMP settings).
- **Review credentials**: determine which accounts, service accounts, and keys were exposed (project files can embed passwords), and plan rotation.
- **Assess lateral reach**: map flows from the compromised asset using conduit rules, flow data, and asset inventory.
- **Evaluate process state independently of the control system** where possible, using local gauges, field readings, and operator observation, because compromised displays can mislead. [Inference]

Logic comparison example (conceptual):

$$\text{unauthorized change suspected} \iff H(\text{logic}_{running}) \neq H(\text{logic}_{baseline}) \ \text{and no matching approved change}$$

The comparison must exclude legitimately variable fields, which depends on the vendor's file format.

#### Impact Assessment Dimensions

| Dimension | Questions |
| --- | --- |
| **Safety and environment** | Is any safety function degraded or bypassed? Is there potential for injury or release? |
| **Process** | Which units, lines, or sites are affected? Current state: normal, degraded, manual, shutdown? |
| **Integrity** | Could logic, setpoints, calibration, or recipes have been altered? Is product quality affected? |
| **Availability** | Which systems are down? What are dependencies (domain, DNS, licensing, historian)? |
| **Data and IP** | Was sensitive data or intellectual property (project files, network diagrams, recipes) accessed or exfiltrated? |
| **Regulatory and contractual** | Do reporting obligations apply? Are customers or partners affected? |
| **Safety system independence** | Are the SIS and basic process control system independent as designed, or did the attack cross that boundary? |

---

### Phase 4: Containment

Containment limits spread and impact while **keeping the process safe**. In OT, containment is a set of **options with trade-offs**, chosen jointly with operations.

#### Containment Options

| Option | Description | Process Risk | Typical Use |
| --- | --- | --- | --- |
| **Increase monitoring only** | Heighten detection without changing the network | None | Low-severity or investigation-stage events |
| **Block specific indicators** | Block malicious IPs, domains, or flows at conduits | Low | Known C2 or scanning |
| **Disable a user or vendor account/session** | Suspend credentials or remote session | Low–Medium (may affect support) | Compromised remote access |
| **Tighten conduit rules** | Remove or narrow firewall allow rules between zones | Medium (may break data flows such as historian feeds) | Prevent spread from IT to OT |
| **Isolate the DMZ / disconnect IT-OT connectivity** | Sever the conduit between IT and OT | Medium–High (loss of MES, historian, remote visibility) | Spreading ransomware in IT |
| **Isolate a host or segment** | Disconnect a switch port, VLAN, or cell | Medium–High, depending on role | Compromised HMI or workstation |
| **Switch to manual or local control** | Operators run the process from local panels or manually | High operational workload, safety must be assessed | Loss of view or untrusted SCADA |
| **Controlled shutdown** | Planned stop of a unit or plant | Highest operational impact, but may be the safest option | Unsafe or uncertain control integrity |

Prefer **graduated, reversible** actions first, escalating as evidence and risk warrant.

#### Decision Logic

```mermaid
flowchart TD
    A[Confirmed or strongly suspected compromise in OT] --> B{Is there active or imminent safety or process impact?}
    B -- Yes --> C[Operations and safety lead immediate response: stabilize process, manual mode, controlled shutdown if needed]
    B -- No --> D{Is the threat spreading or able to reach critical assets?}
    D -- Yes --> E[Select least-disruptive effective isolation: block flows, suspend access, isolate segment]
    D -- No --> F[Enhanced monitoring and targeted blocks, continue scoping]
    C --> G[Preserve evidence while stabilizing]
    E --> G
    F --> G
    G --> H{Containment effective? Verify with monitoring}
    H -- No --> I[Escalate containment level, reassess]
    H -- Yes --> J[Proceed to eradication planning]
    I --> E
```

#### Containment Principles

1. **Safety and operations approval** before actions that could change process state, with documented decisions and times.
2. **Know the dependencies** before isolating: a historian, license server, domain controller, or time source may be required by control hosts. Document these in advance (dependency maps).
3. **Preserve evidence** where possible: capture volatile data and network traffic before power-cycling or reimaging, but not at the expense of safety.
4. **Do not alert the adversary prematurely** in targeted intrusions: coordinate containment so that all footholds are addressed together, particularly in suspected advanced persistent threat cases. [Inference]
5. **Avoid unplanned reboots and mass password changes** on control systems without understanding the effects (service accounts, OPC links, DCOM, and application-to-application authentication can fail).
6. **Contain remote access** immediately where it is a suspected path: disable vendor accounts, revoke VPN tokens, close jump host access, and review always-on tunnels.
7. **Use pre-tested isolation controls.** Firewall "break-glass" rules and switch port shutdown procedures should have been exercised.
8. **Check redundancy state** before acting on one side of a redundant pair (for example, which controller is primary), to avoid unexpected failover.
9. **Mind the safety instrumented system.** Do not modify SIS networks or logic during response without functional safety authority. Verify independence and integrity of safety systems early.
10. **Communicate every change** to operations and log it, since unannounced network changes during an incident will confuse troubleshooting.

#### Example Containment Commands (Illustrative)

Disable a switch port to isolate a compromised host (Cisco IOS style; effect on the process must be understood first):

```text
configure terminal
 interface GigabitEthernet1/0/15
  shutdown
  description ISOLATED-IR-2026-0147-do-not-enable-without-IC-approval
end
```

Temporary firewall rule to block a suspect source at a conduit (generic illustration; syntax varies by platform):

```text
deny ip host 10.30.4.77 any log
```

Always place such rules with documentation, a review time, and a rollback plan, and confirm that no legitimate control flow depends on the blocked path.

---

### Phase 5: Eradication

Eradication removes the adversary's presence and the conditions that enabled the incident.

- **Remove malware and persistence** from affected hosts, or **rebuild** them from verified images. For critical Windows systems, rebuilding is generally more reliable than cleaning, particularly when privileged access was obtained. [Inference]
- **Reset credentials**: user, service, vendor, and application accounts, certificates and keys that may have been exposed, with sequencing that avoids breaking control-system interdependencies. Rotate **Kerberos-related secrets** (such as the krbtgt account, twice in sequence) if domain compromise is suspected, following established procedures and coordinating with the IT team. Domain operations in an OT-integrated domain must be tested against vendor guidance.
- **Close the entry path**: patch or mitigate exploited vulnerabilities, remove unauthorized remote access, tighten conduit rules, fix misconfigurations, and harden exposed services.
- **Verify controller integrity**: compare logic, configuration, firmware version, and hardware configuration with golden baselines. Where tampering is possible and verification is not, **reload controller logic and firmware from verified sources** during a safe window. For safety controllers, follow the functional safety lifecycle for any reload.
- **Check engineering workstations and project files**, which can store credentials and malicious logic, and which are frequent pivot points.
- **Search for related footholds**: other hosts with the same indicators, persistence in network devices, rogue accounts, and unauthorized remote access software.
- **Remove or isolate unauthorized devices** (rogue switches, wireless bridges, cellular modems).
- **Treat unknown firmware compromise seriously**: if firmware-level persistence is suspected and cannot be ruled out, plan replacement with verified hardware or reflash from signed vendor images. See firmware integrity guidance.
- **Validate eradication** through enhanced monitoring, threat hunting for the identified indicators, and independent verification before declaring completion.

---

### Phase 6: Recovery

Recovery restores normal operation **safely and verifiably**. It is a project with sequencing, dependencies, and acceptance criteria, not a single action.

#### Recovery Principles

1. **Restore to a trusted state**: verified-clean, patched or mitigated against the exploited path, with unique credentials.
2. **Prioritize by process and safety criticality**, and dependency order (for example, network infrastructure, time and identity services, control servers, HMIs, then historians and enterprise integrations).
3. **Restore in a staged manner** with testing between stages, rather than a single large cutover.
4. **Use clean-room or staging networks** to rebuild and validate systems before reconnecting them to production.
5. **Verify backup integrity** (hash, source, date, malware scan, comparison with baseline) before using it. Backups taken after the compromise date may contain the adversary's changes.
6. **Obtain operations and safety sign-off** at each stage, with documented acceptance tests.
7. **Maintain heightened monitoring** during and after recovery.

#### Typical Recovery Sequence

```mermaid
flowchart TD
    A[Eradication complete and verified] --> B[Rebuild or restore network infrastructure: switches, firewalls, remote access]
    B --> C[Restore foundational services: time, DNS, identity, certificate services]
    C --> D[Rebuild control servers and engineering workstations from verified images]
    D --> E[Validate controller logic, firmware, and configuration against golden baselines]
    E --> F[Restore SCADA/DCS applications and HMIs]
    F --> G[Functional testing in isolation or with simulated I/O where possible]
    G --> H{Operations and safety acceptance?}
    H -- No --> D
    H -- Yes --> I[Reconnect to process in stages, supervised]
    I --> J[Restore historians, MES, and enterprise integrations]
    J --> K[Enhanced monitoring period and closure criteria]
```

#### Restoring Controllers

1. **Identify the correct baseline**: the most recent verified-good logic and configuration, not necessarily the latest backup.
2. **Check hardware and firmware parity**: replacement hardware needs the correct firmware version and module configuration, and may need recovery of retained parameters.
3. **Load logic in a controlled mode**, often in a stop or program state, and review forced values and retained data.
4. **Compare after download**: upload and hash, or use vendor compare tools, to confirm the controller matches the baseline.
5. **Perform I/O checks and loop checks** appropriate to the change, and verify interlocks, permissives, and alarms.
6. **Return to run mode** in coordination with operations, following startup procedures.
7. **Safety systems**: follow functional safety procedures, including verification, validation, proof testing as required, and independent review under management of change.

#### Restoring Windows-Based Systems

- Rebuild from **vendor-qualified images**, applying only patches validated for the DCS or SCADA version.
- Restore application data and projects from verified backups, scanned and compared.
- Re-establish **domain trust or local authentication** using freshly generated credentials and fresh machine accounts where necessary.
- Reinstall and configure licensing (keys, dongles, license servers), which commonly delays recovery when not prepared in advance.
- Re-enable **application allow-listing**, host firewall rules, logging, and endpoint controls before reconnecting.
- For **ransomware**, confirm that no malicious persistence or data staging remains, and that decryption keys (if any were obtained) are used only with specialist guidance. Paying ransom has legal, ethical, and practical implications (sanctions risk, no guarantee of decryption, possible reinfection), and decisions belong with executive leadership, legal counsel, and law enforcement guidance. [Unverified] Legal treatment varies by jurisdiction.

#### Restoring Network Infrastructure

- Reload switch, router, and firewall configurations from version-controlled baselines, and compare against running state.
- Confirm firmware and secure boot status, replace credentials, SNMP strings, and keys, and review for unauthorized changes (accounts, ACLs, routes, monitor sessions).
- Re-establish segmentation and conduit rules **before** reconnecting zones, and test with a rule review and traffic validation.

#### Re-Establishing the Process

- **Process restart** after a shutdown requires operating procedures, startup checklists, and often safety verification (permits, bypass removal, proof of safety functions). A cyber incident does not change the need for these.
- **Validate process data integrity**: confirm instrument calibration where manipulation is suspected, compare redundant sensors, and review product quality for batches processed during the incident.
- **Restore data flows gradually** (historian, MES, remote access), after confirming clean source and destination systems.
- **Reconcile data gaps**: document periods with missing or untrusted data for quality, regulatory, and operational records.

#### Recovery Acceptance Criteria (Example)

1. All restored hosts match their approved baselines and contain no detected indicators.
2. Controller logic, firmware, and configuration hashes match golden baselines.
3. Safety functions verified per safety procedures.
4. Network segmentation and conduit rules match the approved design.
5. Credentials rotated, and no shared or default credentials remain.
6. Logging, monitoring, and time synchronization operating.
7. Operations confirms normal process behavior across defined test cycles.
8. Enhanced monitoring period defined, with owners and exit criteria.

#### Degraded and Manual Operations

A recovery plan should include running the process **without** the compromised systems. Elements:

- Procedures for manual, local, or reduced-capability operation, including staffing needs, shift planning, and fatigue management.
- Local instrumentation and paper logs for key readings.
- Pre-defined **operating limits** while in degraded mode.
- Decision criteria for when to shut down instead of continuing degraded operation.
- Practice through drills, because manual operation skills erode in highly automated plants.

---

### Evidence Preservation and Forensics in OT

Forensics supports root cause analysis, legal action, insurance, and regulatory reporting, but must not compromise safety or availability.

| Principle | Practice |
| --- | --- |
| **Safety and availability first** | Do not run intrusive acquisition on live controllers or critical hosts without vendor and operations agreement |
| **Prefer passive and offline evidence** | Network captures, log exports, backups, and images of redundant or spare systems |
| **Order of volatility** | Capture volatile data (memory, active connections) before power cycling, when safe |
| **Chain of custody** | Document who collected what, when, from where, with hashes |
| **Hashing and integrity** | Hash every acquired item, store copies in write-protected, access-controlled storage |
| **Time normalization** | Record clock offsets, and convert to UTC |
| **Vendor tools** | Use vendor-supported methods to extract controller logic, diagnostics, and audit buffers |
| **Controller forensics limits** | Many controllers cannot provide full memory or disk images, so compare logic and configuration to baselines and inspect via supported interfaces |
| **Preserve physical evidence** | Tamper seals, USB devices, rogue hardware, labeled and bagged |
| **Legal readiness** | Coordinate with counsel and law enforcement when criminal activity or regulatory reporting is likely |

Capture a time-bounded network trace at a mirror point during the incident:

```text
tcpdump -i eth1 -nn -s 0 -w /evidence/IR-2026-0147-cell4-%Y%m%d-%H%M%S.pcap -G 900 -W 96
sha256sum /evidence/IR-2026-0147-cell4-*.pcap > /evidence/IR-2026-0147-hashes.txt
```

Acquire evidence with receive-only interfaces so the capture host cannot inject traffic. Interface names and options depend on the platform.

---

### Communications and Reporting

#### Internal Communications

- Establish a **single source of truth** (incident log and status updates) and a regular update cadence.
- Use **out-of-band channels** if email, chat, or the domain may be compromised.
- Brief operators and shift supervisors in plain language about what to watch for and what **not** to do (for example, do not plug in unscanned media, do not reconnect disconnected systems).
- Keep a **decision log** recording who authorized each action and when.

#### External Communications and Regulatory Reporting

| Audience | Considerations |
| --- | --- |
| **Regulators and sector authorities** | Meet statutory deadlines for notification; NERC CIP-008, TSA directives, NIS2, and other regimes set specific criteria and timelines. [Unverified] Confirm current thresholds and clocks with compliance and legal |
| **Law enforcement and national agencies** | Report significant incidents to appropriate agencies (for example, CISA and FBI in the U.S.), and share indicators where possible |
| **ISACs and sector peers** | Share anonymized indicators and lessons, which helps others detect similar activity |
| **Vendors and integrators** | Request support, share indicators, and coordinate patches and recovery media |
| **Insurers** | Notify per policy requirements, which may mandate approved responders and prior consent for certain actions |
| **Customers and partners** | Communicate about supply, safety, or data impact, guided by legal and communications leads |
| **Media and public** | Use a prepared statement and a single spokesperson |
| **Employees** | Provide guidance on phishing, social engineering, and unauthorized disclosures |

---

### Playbooks

Playbooks convert plans into step-by-step actions for recurring scenarios. Each should name triggers, decision points, roles, containment options, evidence steps, and recovery notes.

#### Playbook A: Ransomware on IT with Potential OT Spread

| Step | Action |
| --- | --- |
| 1 | Activate incident command and include operations; verify the state of the IT/OT boundary |
| 2 | Review DMZ and conduit logs for lateral movement attempts; check for compromise of shared services (domain controllers, patch servers, jump hosts) |
| 3 | Decide with operations whether to restrict or sever IT-OT connectivity, understanding effects on MES, historian, and remote support |
| 4 | Suspend remote access and vendor sessions; disable accounts that bridge domains |
| 5 | Verify OT hosts for indicators (encryption, new services, suspicious processes); increase monitoring |
| 6 | Protect backups (isolate backup servers, confirm offline copies intact) |
| 7 | Prepare for manual operations and communicate to shift supervisors |
| 8 | Rebuild affected IT components first; restore OT-IT flows only after validation |

#### Playbook B: Unauthorized Controller Logic Download or Mode Change

| Step | Action |
| --- | --- |
| 1 | Verify details: source host, user, target controller, time, project or logic identifier |
| 2 | Check MOC, work orders, and maintenance calendar; contact the area engineer |
| 3 | If unconfirmed, restrict the source (suspend session, block the engineering workstation) with operations approval |
| 4 | Compare controller logic and configuration with the golden baseline; review forced values and recent online edits |
| 5 | Review process data for abnormal behavior since the change |
| 6 | Preserve network capture and host evidence from the source |
| 7 | If tampering is confirmed, plan restoration of baseline logic during a safe window and investigate the source host and access path |
| 8 | For safety controllers, involve functional safety authority before any reload |

#### Playbook C: Compromised Vendor or Remote Access Path

| Step | Action |
| --- | --- |
| 1 | Suspend the vendor account, session, and any persistent tunnel; review the approved remote access logs |
| 2 | Identify all actions taken during sessions (commands, file transfers, accounts created) |
| 3 | Rotate credentials and keys the vendor accessed or that exist in shared project files |
| 4 | Contact the vendor's security team, request indicators and confirmation of their compromise status |
| 5 | Review other assets accessible from the same path; verify logic and configuration integrity |
| 6 | Restore access only through the approved gateway with new credentials and enhanced monitoring |

#### Playbook D: Loss of View or Control (Suspected Cyber Cause)

| Step | Action |
| --- | --- |
| 1 | Operations stabilizes the process using local or manual means, and evaluates the need for a controlled shutdown |
| 2 | Verify field state using local instruments, not only compromised displays |
| 3 | Scope the affected systems; separate network fault from malicious activity |
| 4 | Preserve evidence and avoid power-cycling affected servers until volatile data is captured, if safe |
| 5 | Restore view first (HMI or SCADA recovery) while keeping controllers under verified baselines |
| 6 | Resume normal control only after integrity checks and operations authorization |

#### Playbook E: Rogue Device or Unauthorized Physical Access

| Step | Action |
| --- | --- |
| 1 | Identify the port, MAC, and device using switch tables and inventory |
| 2 | Verify physically with security or operations, and preserve the device as evidence |
| 3 | Disable the port after confirming no legitimate process dependency |
| 4 | Review traffic from the device for scanning, protocol use, and data access |
| 5 | Check cabinet access logs and CCTV |
| 6 | Strengthen port security, 802.1X, and physical controls |

---

### Post-Incident Activity

#### After-Action Review

Conduct a **blameless** review within a defined window after recovery (for example, within weeks), with all participating functions.

| Review Topic | Questions |
| --- | --- |
| **Detection** | How was the incident detected, and how long did it take? What could have detected it earlier? |
| **Decision-making** | Were roles and authority clear? Where were delays or confusion? |
| **Containment effectiveness** | Did containment limit spread? What process effects occurred? |
| **Recovery** | Which backups, images, or procedures worked or failed? What was the actual versus planned recovery time? |
| **Communications** | Were internal and external communications timely and accurate? |
| **Root cause** | What technical and organizational causes allowed the incident? |
| **Controls** | Which preventive, detective, and responsive controls need improvement? |
| **Evidence** | Was evidence sufficient for analysis and reporting? |

Outputs: a **timeline**, **root cause analysis**, **lessons learned**, a prioritized **improvement plan** with owners and deadlines, updated **playbooks**, updated **detections** and **baselines**, and **metrics** feeding the security program.

#### Improvement Targets

- Add or tune detections for observed adversary behavior, and map them to ATT&CK for ICS.
- Close entry paths and fix architectural weaknesses (segmentation, remote access, credential hygiene).
- Improve backup coverage, verification, and offline storage.
- Update inventory, dependency maps, and recovery documentation.
- Revise training and exercise scenarios based on actual gaps.

---

### Metrics

| Metric | Definition |
| --- | --- |
| Mean time to detect (MTTD) | Average time from initial compromise or malicious action to detection |
| Mean time to contain (MTTC) | Average time from detection to effective containment |
| Mean time to recover (MTTR) | Average time from incident declaration to verified restoration of normal operations |
| Backup restore success rate | Successful verified restores divided by attempted restores in tests |
| Backup currency | Share of critical assets with a verified backup within the defined RPO |
| Playbook coverage | Priority scenarios with a tested playbook divided by total priority scenarios |
| Exercise frequency and findings closure | Exercises per period, and the share of findings closed on time |
| Manual operation readiness | Units with documented, drilled manual or degraded operation procedures |
| Recovery objective attainment | Incidents or exercises recovered within RTO and RPO |
| Reporting compliance | Regulatory notifications made within required timeframes |
| Repeat incident rate | Incidents with the same root cause as a prior incident |

Recovery performance against objectives:

$$A_{RTO} = \frac{N_{within\text{-}RTO}}{N_{total}} \times 100\%$$

For example, if 7 of 10 tested recovery scenarios met their RTO, then $A_{RTO} = 70\%$. Track the failing scenarios and their causes, such as missing licenses, unverified backups, or unclear decision authority.

---

### Practical Examples

#### Example 1: Ransomware on the Enterprise Network with a Connected Historian

1. The SOC detects widespread encryption on corporate servers. The incident commander convenes IT, OT security, and operations.
2. The OT security lead reviews DMZ logs and finds failed connection attempts to the historian from compromised servers, but no confirmed compromise inside OT.
3. With operations approval, the team tightens the DMZ firewall to allow only the historian replication flow from a clean host, suspends vendor access, and increases sensor monitoring in Level 2 and 3.
4. Operations is told to be ready for loss of MES data and enterprise visibility, and continues running normally from local HMIs.
5. Offline backups are verified, and the team rebuilds enterprise systems first. IT-OT data flows are restored only after the replacement servers are validated.
6. The post-incident review leads to segmentation changes, dedicated OT identity services, and a quarterly restore test for historian and HMI images.

#### Example 2: Unauthorized Logic Download from a Compromised Engineering Workstation

1. An OT detection alert shows a logic download to a PLC from an engineering workstation outside any maintenance window.
2. The area engineer confirms no work was scheduled. The workstation is isolated at the switch with operations approval, after confirming the process does not depend on it.
3. The team compares the PLC's running logic with the golden baseline and finds an added routine altering an output condition.
4. Process data shows no abnormal excursion yet. Operations places the loop in manual while the baseline logic is restored in a short window.
5. Forensics on the workstation finds a remote access tool installed through a phishing email on a corporate laptop that shared credentials with the workstation. Credentials are rotated, the workstation is rebuilt, and application allow-listing and MFA are enforced.

#### Example 3: Loss of HMI Visibility After Malware on SCADA Servers

1. Operators lose SCADA displays at a facility. Field operators confirm process conditions with local gauges and move to manual control of the critical loops.
2. Security finds malware on the SCADA servers. The team captures memory and disk images from one of the redundant servers before rebuilding.
3. Servers are rebuilt from vendor-qualified images, with application projects restored from verified backups and licenses reactivated. Controllers are verified against baselines.
4. The HMIs are reconnected in stages, and operations validates tags, alarms, and trends before returning to automatic control.
5. The review identifies missing offline licenses and an outdated image. Both are added to the recovery readiness checklist.

#### Example 4: Compromised Remote Access Gateway

1. A KEV-listed vulnerability is exploited on the vendor remote access gateway. Logs show unusual sessions from the gateway to a jump host.
2. The team disables the gateway, blocks its address at the conduit, and resets jump host credentials. A scan of the jump host reveals a new local administrator account.
3. Controllers reachable from the jump host are compared to baselines, and no unauthorized changes are found.
4. The gateway is patched and rebuilt, and access is restored with new accounts, MFA, and monitoring. The vendor receives the indicators and contributes a post-incident report.

---

### Common Pitfalls

- **Treating an OT incident as an IT incident**: unilateral isolation or shutdown by security staff that triggers a process upset or safety event.
- **No pre-agreed decision authority**, causing delays at critical moments.
- **Untested or unverified backups**, or backups stored on the same network and encrypted along with production systems.
- **Backing up compromised logic** and treating the latest backup as trustworthy.
- **Missing dependencies** (licenses, time servers, domain services, dongles, vendor installers, specific driver versions) that stall recovery.
- **Resetting credentials or rebooting systems without understanding interdependencies**, breaking OPC, DCOM, or application service accounts.
- **Relying solely on compromised displays** to judge process state.
- **Wiping evidence** through immediate reimaging, or collecting evidence in ways that damage controllers or lose volatile data unnecessarily.
- **Incomplete eradication**, such as missing persistence in network devices, project files, or secondary footholds, leading to reinfection.
- **Restoring connectivity too early**, before validating systems and segmentation.
- **Overlooking safety systems**: modifying or restarting SIS components outside functional safety procedures.
- **Forgetting out-of-band communication**, leaving responders without email, chat, or phone when the domain is down.
- **Poor documentation of actions**, preventing accurate reconstruction and regulatory reporting.
- **Neglecting operator staffing and fatigue** during prolonged manual operation.
- **Skipping the post-incident review**, or producing actions that are never tracked.
- **Assuming an air gap** or a perimeter firewall makes OT incident response unnecessary.
- **Unclear vendor engagement terms**, leading to slow access to recovery media, firmware, or specialists.
- **Paying or negotiating with attackers without legal and law enforcement involvement.**

---

### Implementation Methodology

1. **Establish ownership and governance**: define the OT incident response team, executive sponsor, and decision rights, and integrate with enterprise IR, business continuity, and process safety management.
2. **Build the foundations**: inventory, network visibility, logging, and dependency maps that responders will need.
3. **Create backups and recovery assets**: verified offline backups, golden baselines, spares, media, licenses, and recovery runbooks per asset class.
4. **Develop the plan and playbooks** for the highest-risk scenarios, and review them with operations, safety, legal, and communications.
5. **Design and test containment mechanisms**, including firewall break-glass rules and isolation procedures, and document their effects on the process.
6. **Define regulatory and contractual reporting procedures**, with contact lists and templates.
7. **Train and exercise** with tabletops and technical drills, rotating scenarios and shifts.
8. **Contract support**: vendor support agreements and an external IR retainer with OT experience.
9. **Operate and measure**: track metrics, run regular backup restore tests, and keep contact lists current.
10. **Learn and improve**: conduct after-action reviews and feed results into architecture, detection, and procurement decisions.

---

### Emerging Trends

- **NIST SP 800-61 Rev. 3 and CSF 2.0 alignment**, folding incident response into broader risk management and governance activities.
- **Resilience engineering and cyber-informed engineering (CIE)**: designing processes and architectures so that consequences of cyber failure are bounded by physical and engineering controls, such as mechanical safeguards and independent protection layers.
- **Automated recovery tooling**: configuration-as-code, automated controller backup and comparison, and infrastructure rebuild pipelines for OT hosts and network devices. Adoption varies widely, and tooling should be validated against vendor support policies.
- **Immutable and air-gapped backup solutions** adapted to OT, and **digital twins or simulation environments** for rehearsing recovery. Fidelity depends on the platform. [Unverified]
- **OT-specific managed detection and response and IR retainers**, with defined authority and access models.
- **Regulation-driven incident reporting** (NIS2, sector directives, and national requirements) leading to tighter timelines and more formal readiness expectations.
- **Threat-informed defense** using ATT&CK for ICS, and shared intelligence from ISACs and government sources.
- **AI-assisted triage, summarization, and playbook execution**, which can speed analysis but needs validation and human oversight, particularly for actions that could affect the process. [Speculation]
- **Cross-domain exercises** involving utilities, suppliers, and government, which test interdependencies such as power and communications loss.

**Conclusion**

Incident response and recovery for OT is the capability to protect people, the environment, and the process while detecting, containing, eradicating, and recovering from cyber incidents in industrial environments. It differs from IT response because safety and process continuity constrain every action, forensic visibility is limited, and recovery depends on vendor-qualified software, verified controller logic, licenses, and process re-validation. Effective programs prepare in advance with joint IT/OT governance and decision rights, accurate inventory and visibility, verified offline backups and golden baselines, tested containment options, manual operation procedures, and practiced playbooks. During an incident they stabilize the process first, scope with multiple evidence sources, choose graduated and reversible containment with operations approval, eradicate persistence and entry paths, and restore systems in verified stages with acceptance criteria. Afterward, blameless reviews and measured improvements convert each event into stronger architecture, detection, and resilience.

**Related Topics**

- Security Information and Event Management for OT
- Intrusion detection and anomaly detection for ICS
- Asset inventory and passive discovery
- Firmware integrity and secure boot
- Supply chain security and vendor access management
- Backup, restore, and configuration management for ICS
- Secure remote access architecture for vendors and engineers
- Segmentation, zones, and conduits (IEC 62443-3-2)
- Business continuity and disaster recovery for industrial operations
- Functional safety (IEC 61511/61508) and cybersecurity interaction
- OT forensics and malware analysis
- Regulatory incident reporting (NERC CIP-008, NIS2, TSA directives)
- Cyber-informed engineering and consequence-driven resilience