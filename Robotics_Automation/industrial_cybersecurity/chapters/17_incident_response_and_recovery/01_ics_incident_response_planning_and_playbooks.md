## ICS Incident Response Planning and Playbooks


### Overview

**Incident response (IR)** is the organized capability to prepare for, detect, analyze, contain, eradicate, and recover from cybersecurity events, and to learn from them. **ICS incident response** applies this discipline to industrial control systems (ICS), SCADA, distributed control systems (DCS), and the safety and process environments they govern.

ICS IR differs fundamentally from enterprise IT IR because the consequences of both the attack and the response extend into the physical world. A containment action that is routine in IT (isolating a host, killing a process, rebooting a server) can trip a production line, damage equipment, release a hazardous material, or disable a safety function if applied to a control asset without engineering judgment.

| Dimension | Enterprise IT IR | ICS/OT IR |
| --- | --- | --- |
| Top priority | Confidentiality and integrity of data | Human safety, environmental protection, process availability, and integrity |
| Cost of a wrong containment step | Temporary service loss | Process upset, equipment damage, safety event, regulatory exposure |
| Decision authority | Security and IT leadership | Shared with operations, engineering, and process safety |
| Response tooling | EDR, remote isolation, automated playbooks | Often limited to passive monitoring, network segmentation, and manual actions |
| Evidence sources | Endpoint, email, cloud, and network logs | Network captures, historian data, controller logic, engineering workstation artifacts, physical evidence |
| Recovery | Restore from backup, rebuild | Restore to a known-safe process state, validate logic and firmware, requalify the process |
| Downtime tolerance | Hours to days | Often minutes to none for continuous processes |
| Regulatory drivers | Data breach and privacy laws | Sector safety, environmental, and critical-infrastructure regulations (for example, NERC CIP, TSA pipeline directives, NIS2, and similar) |

**Key Points**

- An ICS IR plan must be written jointly by security, operations, engineering, process safety, IT, legal, communications, and executive stakeholders. A plan written by security alone will not be executable.
- The governing principle is **safety first, then process continuity, then forensics**. Preserving evidence never outranks preserving life or preventing a hazardous condition.
- Playbooks translate the plan into repeatable, scenario-specific steps with decision points, roles, and safe-action constraints.
- The ability to operate in a degraded mode (manual operation, local control, or isolated islands) is often the most important IR capability.

### Foundational Standards and Frameworks

ICS IR planning draws on general IR guidance and ICS-specific guidance. Document versions and applicability should be verified against current publications.

| Source | Relevance to ICS IR |
| --- | --- |
| **NIST SP 800-61 (Computer Security Incident Handling Guide)** | Core IR lifecycle: preparation, detection and analysis, containment/eradication/recovery, post-incident activity. Revision 3 aligns IR with the NIST Cybersecurity Framework 2.0 |
| **NIST SP 800-82 (Guide to OT Security)** | ICS-specific security guidance, including incident response considerations for OT |
| **NIST Cybersecurity Framework (CSF) 2.0** | Functions include Govern, Identify, Protect, Detect, Respond, and Recover |
| **IEC 62443 series** | Zones and conduits, security levels, and requirements for asset owners, integrators, and product suppliers, including incident management expectations (for example, in 62443-2-1 and 62443-3-3) |
| **SANS Incident Handler's Handbook (PICERL)** | Preparation, Identification, Containment, Eradication, Recovery, Lessons Learned |
| **SANS ICS Cyber Kill Chain** | Two-stage model that helps scope which stage an intrusion has reached |
| **MITRE ATT&CK for ICS** | Adversary technique taxonomy to structure analysis and detection gaps |
| **CISA and sector guidance** | Advisories, incident reporting expectations, and sector-specific response resources |
| **ISO/IEC 27035** | International standard for information security incident management |
| **API 1164, NERC CIP-008, and similar sector rules** | Sector-specific IR and reporting requirements |

### The ICS Incident Response Lifecycle

The lifecycle below combines NIST and SANS phases and adds ICS-specific considerations at each stage.

```mermaid
flowchart TD
    A["1. Preparation<br/>Plans, playbooks, roles,<br/>tools, backups, exercises"] --> B["2. Detection and Identification<br/>Alerts, operator reports,<br/>process anomalies"]
    B --> C["3. Triage and Safety Assessment<br/>Is there a safety or process risk?<br/>Classify severity"]
    C --> D["4. Containment<br/>Short-term (safe isolation)<br/>and long-term"]
    D --> E["5. Eradication<br/>Remove adversary access,<br/>malware, and persistence"]
    E --> F["6. Recovery<br/>Restore to known-good,<br/>validate, requalify process"]
    F --> G["7. Post-Incident Activity<br/>Lessons learned, reporting,<br/>plan and control improvements"]
    G -. "Improve" .-> A
    C -. "Imminent hazard" .-> H["Safe-state action<br/>Manual control or<br/>controlled shutdown"]
    H --> D
```

#### Phase 1: Preparation

Preparation determines the outcome of nearly every real incident. Key preparation activities:

- **Governance and authority**: Define who can declare an incident, who can authorize containment on control assets, and who can order a controlled shutdown.
- **Asset and network knowledge**: Maintain current asset inventories, network diagrams, data-flow maps, and Purdue-level documentation.
- **Baselines**: Capture normal process values, network communication patterns, controller logic hashes, and configuration backups.
- **Tools and access**: Pre-stage forensic laptops, write blockers, packet capture equipment, clean engineering software, and out-of-band communications.
- **Backups and golden images**: Maintain offline, tested backups of controller logic, HMI/SCADA configurations, historian databases, firmware images, and known-good OS images.
- **Manual and degraded-mode procedures**: Document how to operate the process without SCADA visibility or automatic control.
- **Vendor and third-party arrangements**: Establish contracts, contact lists, and access procedures for automation vendors and integrators.
- **Training and exercises**: Train responders and operators, and run regular tabletop and technical exercises.
- **Communication plans**: Prepare internal, regulatory, customer, and public communication templates and approval paths.
- **Legal and regulatory readiness**: Know notification obligations, evidence-handling requirements, and insurance conditions.

#### Phase 2: Detection and Identification

Incidents are detected through multiple channels, and ICS operators are a critical sensor.

| Detection Source | Example Indicators |
| --- | --- |
| Passive OT network monitoring | Unauthorized program download, controller mode change, new device, protocol anomaly |
| SIEM correlation | Cross-domain sequence such as credential attack followed by OT jump host access |
| Operator observation | Unexplained HMI behavior, alarms that do not match field conditions, sluggish response, unexpected reboots |
| Process anomalies | Sensor or setpoint deviations inconsistent with operator actions |
| Endpoint and host logs | New services, unusual processes, disabled security tools, cleared logs |
| Threat intelligence | Advisory that a group is targeting a deployed product or sector |
| Third-party notification | Vendor, government, or ISAC alert, or a ransom demand |
| Physical security | Unauthorized access to control rooms, cabinets, or field devices |

**Key Points**

- Operators should be trained and empowered to report anomalies without fear of blame. Many ICS incidents are first noticed as "something odd on the HMI."
- Not every process anomaly is a cyber event. Equipment faults, sensor drift, and human error produce similar symptoms. Joint triage with engineering avoids both false alarms and missed intrusions.

#### Phase 3: Triage, Classification, and Safety Assessment

Immediately upon identification, responders determine two things in parallel: **What is happening?** and **Is there any safety or process risk right now?**

**Severity classification (illustrative model)**

| Severity | Description | Example |
| --- | --- | --- |
| **SEV-1 (Critical)** | Confirmed or imminent impact to safety, environment, or critical process; adversary has control-level access | Unauthorized write to a safety controller; ransomware spreading into the OT network with loss of view |
| **SEV-2 (High)** | Confirmed intrusion in or adjacent to OT with potential for process impact | Compromised jump host with access to engineering workstations |
| **SEV-3 (Medium)** | Suspicious activity or contained compromise on IT side with OT exposure | Malware on a historian replica in the DMZ |
| **SEV-4 (Low)** | Policy violation or minor anomaly with no evidence of adversary activity | Unauthorized but benign device connection |

The severity model is organization-specific. Levels, names, and thresholds should be defined with stakeholders and tied to the business impact analysis.

**Safety assessment questions**

1. Are any safety instrumented systems (SIS), protection relays, or safety interlocks potentially affected?
2. Is the process in a stable, controllable state?
3. Has operator visibility or control been degraded or lost?
4. Could an adversary action cause a hazardous condition faster than responders can react?
5. Is a controlled shutdown, transition to manual control, or transition to a safe state warranted?

If the answer to any question suggests imminent hazard, the **safe-state action** (per the site's pre-approved operating procedures) takes precedence over investigation.

#### Phase 4: Containment

Containment limits the adversary's reach and the incident's impact. In ICS environments it is divided into **short-term** and **long-term** containment and is always coordinated with operations.

**Containment options and their ICS trade-offs**

| Action | Benefit | ICS Risk / Consideration |
| --- | --- | --- |
| Disable or restrict remote access (VPN, vendor access, jump hosts) | Cuts off external attacker control | Low process risk; may affect legitimate remote support |
| Tighten firewall rules at the IT/OT boundary (isolate the OT from enterprise) | Stops propagation from IT | Loss of data flows (historian replication, MES integration); may require manual data transfer |
| Segment or isolate a compromised zone | Limits lateral movement | Loss of visibility or control in the affected zone if it depends on cross-zone communication |
| Disconnect a compromised engineering workstation or HMI | Removes adversary tool | May remove the operator's only view of the process; verify a backup HMI or local panel is available |
| Disable compromised accounts and rotate credentials | Stops credential abuse | Service accounts may be embedded in applications; rotating without planning can break control functions |
| Block malicious IPs/domains at the perimeter | Stops known C2 | Low process risk |
| Isolate the controller network from the SCADA layer (local/manual control) | Prevents remote command injection | Requires operators to run the process locally; must be rehearsed |
| Controlled process shutdown | Prevents hazardous outcomes | Production loss; restart complexity and safety considerations |
| Powering off or unplugging a controller | Blunt containment | High risk: can trigger process upset or safety trip; should be a last resort |

**Key Points**

- Prefer **network-level containment** (firewall rules, VLAN changes, disabling remote access) over **device-level containment** (powering off, resetting) whenever possible.
- Automated containment on control assets should be avoided unless pre-approved for specific, well-understood scenarios [Inference: the acceptable scope of automation varies by process risk tolerance].
- Before isolating anything, confirm with operations what depends on it.
- Preserve volatile evidence (memory, active connections, process lists) before containment actions that would destroy it, but only when doing so does not delay safety-critical actions.

#### Phase 5: Eradication

Eradication removes the adversary's presence and the conditions that enabled the incident.

- Remove malware, unauthorized accounts, scheduled tasks, services, and persistence mechanisms.
- Verify controller integrity: compare running logic, configuration, and firmware to known-good baselines and vendor-supplied images.
- Reset or replace credentials, keys, certificates, and tokens that could have been exposed.
- Patch or mitigate exploited vulnerabilities, or apply compensating controls when patching is not feasible.
- Address root cause (for example, an exposed remote access service, weak segmentation, or unmanaged vendor connection).
- Rebuild suspect systems from trusted media rather than "cleaning" them where feasible.

**Warning**

Do not assume a controller is clean because its logic "looks normal." Sophisticated adversaries can alter firmware, hide logic changes, or mask process values presented to operators. Independent verification (offline comparison to known-good images, vendor-assisted integrity checks, or replacement with verified hardware) should be considered for high-consequence controllers.

#### Phase 6: Recovery

Recovery restores normal operations safely and validates that the process behaves correctly.

**Recovery sequence**

1. **Confirm eradication and safe conditions**: Verify with security and operations that the adversary is removed and that the network is monitored.
2. **Restore from known-good sources**: Use offline backups, golden images, and vendor-verified firmware.
3. **Rebuild trust in layers**: Restore infrastructure (network, time, identity) first, then servers (historian, SCADA), then HMIs and engineering workstations, then controllers and field devices as appropriate.
4. **Validate logic and configuration**: Compare restored controller logic and settings against approved baselines; review alarm limits, setpoints, interlocks, and safety functions.
5. **Test before returning to full operation**: Use staged restart procedures, simulation, or limited-scope operation with enhanced monitoring.
6. **Requalify the process**: Involve process safety and engineering to confirm the process operates within safe parameters, and that safety systems are functional and not bypassed.
7. **Heighten monitoring**: Increase monitoring and detection sensitivity for a defined period post-recovery to detect adversary re-entry.

**Key Points**

- Restoring quickly without verifying integrity risks reinfection or a latent unsafe condition.
- Restart of a continuous process can itself be hazardous, so restart procedures should follow the site's standard safe startup practices.
- Recovery time targets should be derived from the business impact analysis. For example, a recovery time objective (RTO) and recovery point objective (RPO) can be defined per system: $RTO_i$ is the maximum tolerable time to restore system $i$, and $RPO_i$ is the maximum tolerable data or configuration loss window.

#### Phase 7: Post-Incident Activity

- Conduct a **blameless post-incident review** with security, operations, engineering, and management within a defined period (commonly within days to a few weeks).
- Build a timeline, identify root cause, and evaluate detection and response effectiveness.
- Track corrective actions with owners and deadlines.
- Update plans, playbooks, baselines, detections, and training.
- Fulfill regulatory notification, insurance, and legal obligations.
- Share sanitized intelligence with sector ISACs and relevant authorities, respecting TLP markings and legal constraints.

### Building the ICS Incident Response Plan

An IR plan is the governing document that establishes the program. A practical plan contains the following sections.

| Section | Contents |
| --- | --- |
| **Purpose, scope, and authority** | Objectives, systems covered, sites, sanction from executive leadership |
| **Definitions and classification** | Event versus incident, severity levels, escalation triggers |
| **Roles and responsibilities** | Incident commander, OT lead, IT lead, safety officer, communications, legal, HR, vendors |
| **Contact and escalation tree** | Primary and alternate contacts, 24/7 numbers, out-of-band methods |
| **Detection and reporting procedures** | How anyone reports a suspected incident, including operators |
| **Decision authority matrix** | Who can approve isolation, shutdown, restoration, and public statements |
| **Safety and environmental integration** | Links to emergency shutdown procedures, process hazard analyses, and safety management systems |
| **Communication plan** | Internal, regulator, law enforcement, customer, media, and vendor communications |
| **Evidence handling** | Chain of custody, preservation priorities, forensic constraints for OT devices |
| **Technical procedures reference** | Links to playbooks, backup locations, golden images, network diagrams |
| **Recovery and restoration** | Recovery priorities, dependencies, validation criteria |
| **Legal and regulatory obligations** | Notification timelines, reporting portals, documentation requirements |
| **Training and exercise program** | Schedule, participants, and scenarios |
| **Plan maintenance** | Review cadence, version control, change triggers |

#### Incident response team structure

```mermaid
flowchart TD
    EXEC["Executive Sponsor<br/>Crisis authority"] --> IC["Incident Commander"]
    IC --> SO["Safety and Process Authority<br/>Plant manager / process safety"]
    IC --> SEC["Security Lead<br/>Analysis and coordination"]
    IC --> OPS["Operations Lead<br/>Control room and field operators"]
    IC --> COMM["Communications Lead<br/>Internal, media, regulators"]
    IC --> LEG["Legal and Compliance"]
    SEC --> IT["IT Response<br/>Enterprise, identity, network"]
    SEC --> OTS["OT Security / Forensics<br/>Controllers, HMI, network captures"]
    OPS --> ENG["Control and Automation Engineers"]
    OPS --> MAINT["Maintenance and Field Technicians"]
    SEC --> VEN["Vendors and Integrators"]
    IC --> EXT["External Parties<br/>CERT, ISAC, law enforcement,<br/>regulators, insurer"]
```

#### Role clarity

| Role | Key Responsibilities |
| --- | --- |
| **Incident Commander (IC)** | Overall coordination, prioritization, decision facilitation, maintains incident log |
| **Safety and Process Authority** | Final say on safe-state decisions, shutdown, and restart |
| **Security Lead** | Directs technical investigation and containment, links to threat intelligence |
| **OT Security / Forensics Analyst** | Collects and analyzes OT evidence, validates controller integrity |
| **Operations Lead** | Runs the process, executes manual or degraded-mode operations, reports process observations |
| **Control/Automation Engineer** | Interprets logic and process behavior, restores configurations |
| **IT Response Lead** | Handles enterprise-side containment, identity, email, and backup systems |
| **Communications Lead** | Manages statements, stakeholder notifications, and consistent messaging |
| **Legal/Compliance** | Advises on reporting duties, privilege, evidence, and liability |
| **Vendor/Integrator Liaison** | Coordinates external technical support and firmware/logic verification |
| **Scribe/Documentarian** | Maintains timeline, decisions, and actions in real time |

**Key Points**

- Each role needs a named primary and at least one alternate, with contact methods that do not depend on the affected systems.
- Decision authority for shutdown and isolation must be pre-agreed and documented, so responders are not negotiating in the middle of an incident.

### Playbooks

A **playbook** is a scenario-specific, step-by-step procedure that supports consistent, fast, and safe response. Where the plan says *who and why*, the playbook says *what and how*.

#### Playbook design principles

1. **Scenario-specific**: One playbook per credible scenario, rather than a single generic procedure.
2. **Decision-oriented**: Include explicit decision points (for example, "Is the process stable? If no, go to Safe-State Procedure").
3. **Safety-gated**: Any step that touches a control asset includes a safety and operations approval gate.
4. **Role-assigned**: Every step names who performs or approves it.
5. **Concise and usable under stress**: Checklist format, minimal narrative, with reference material linked separately.
6. **Version-controlled and tested**: Reviewed after each exercise or incident and after major system changes.
7. **Accessible offline**: Printed copies and offline digital copies available in control rooms, because network-hosted documentation may be unavailable during an incident.
8. **Linked to detection**: Each playbook lists the detections and alerts that trigger it.

#### Standard playbook template

**Example**

```markdown
# Playbook: <Scenario Name>
**ID:** PB-OT-<nn>   **Version:** <x.y>   **Owner:** <role>   **Last tested:** <date>

## 1. Scope and Triggers
- Applies to: <sites, systems, Purdue levels>
- Trigger detections / reports: <alerts, operator observations, intel>

## 2. Roles
| Role | Primary | Alternate |
|------|---------|-----------|

## 3. Safety Gate (complete first)
- [ ] Process stable and under operator control?
- [ ] Safety systems functional and not bypassed?
- [ ] Operations Lead consulted before any containment action?
- If NO to any: execute Safe-State Procedure <ref> and notify Safety Authority.

## 4. Triage and Scoping
- [ ] Validate alert with OT engineering (rule out equipment/process fault)
- [ ] Identify affected assets, zones, and accounts
- [ ] Assign severity per classification table

## 5. Containment (with approvals)
| Step | Action | Approver | Process impact | Rollback |
|------|--------|----------|----------------|----------|

## 6. Evidence Preservation
- [ ] What to capture, where to store, chain-of-custody form

## 7. Eradication
- [ ] Steps and verification

## 8. Recovery and Validation
- [ ] Restore sources, order, validation checks, sign-offs

## 9. Communication
- [ ] Internal, regulator, vendor, and external notifications with deadlines

## 10. Post-Incident
- [ ] Review meeting, corrective actions, playbook updates
```

#### Recommended ICS playbook library

| Playbook | Typical Scenario |
| --- | --- |
| **Ransomware in the enterprise with OT exposure** | Encryption in IT; uncertainty whether OT is affected; possible precautionary OT isolation |
| **Ransomware inside the OT network** | HMI, SCADA, or historian hosts encrypted |
| **Unauthorized controller logic or firmware change** | Program download from an unauthorized host, integrity check failure |
| **Compromised remote access / vendor account** | Suspicious VPN or vendor session into OT |
| **Compromised engineering workstation** | Malware or credential theft on an EWS |
| **Loss of view / loss of control** | HMI or SCADA unavailable, potentially due to attack |
| **Malicious command injection or setpoint manipulation** | Suspicious writes to controllers or process value tampering |
| **Safety instrumented system compromise or bypass** | Suspected tampering with SIS logic, trips, or bypasses |
| **Malware via removable media or laptop** | USB-borne or contractor laptop infection |
| **Rogue device or wireless access point in OT** | Unknown device detected on the control network |
| **Insider threat / sabotage** | Malicious or negligent insider action |
| **Denial of service against OT services** | Network flooding or protocol-level DoS |
| **Supply-chain compromise** | Trojanized software update or compromised vendor |
| **Data exfiltration of OT sensitive data** | Theft of network diagrams, project files, or process data |
| **Physical intrusion with cyber implications** | Unauthorized physical access to cabinets or control rooms |
| **GPS/time source disruption** | Spoofed or lost time synchronization affecting control and logging |

### Worked Playbook Example: Unauthorized Controller Logic Change

**Playbook: Unauthorized Controller Logic or Mode Change (PB-OT-03)**

**Triggers**

- OT sensor alert: program download, CPU stop, or mode change from a host not on the engineering allowlist, outside a change window.
- Controller integrity check reports logic hash mismatch.
- Operator reports unexpected process behavior after suspected maintenance activity.

**Step 1: Safety gate**

- [ ] Operations Lead confirms process stability and current mode of the affected controller.
- [ ] Determine whether the controller is safety-related (SIS) or basic process control.
- [ ] If the process is unstable or the controller is in an unexpected mode, invoke the Safe-State Procedure and notify the Safety Authority.

**Step 2: Validate**

- [ ] Check change-management records and maintenance schedules for legitimate activity.
- [ ] Identify the source host, account, and session (engineering workstation, jump host, remote session).
- [ ] Confirm with the responsible engineer whether the activity was authorized.

**Step 3: Scope**

- [ ] List all controllers reachable from the source host in the recent period.
- [ ] Review network capture and sensor logs for other program downloads, writes, or discovery activity.
- [ ] Review authentication logs for the account and source host across IT and OT.

**Step 4: Contain (with operations approval)**

| Action | Approver | Process Impact | Rollback |
| --- | --- | --- | --- |
| Block source host at the OT firewall or switch port | Security Lead + Operations Lead | Low, if the host is not required for operation | Remove rule |
| Disable the associated account(s) | Security Lead + IAM | Depends on whether the account is used by services | Re-enable after validation |
| Suspend remote access paths to the zone | Incident Commander | Loss of remote support | Restore after clearance |
| Place affected controller in a monitored, locked-down state (for example, key switch to RUN, if supported) | Operations Lead + Control Engineer | May limit online edits | Restore normal mode after validation |

**Step 5: Preserve evidence**

- [ ] Export the current controller logic and configuration (using a trusted, clean engineering station, read-only where the platform supports it) for later comparison.
- [ ] Save network captures and sensor logs covering the event window.
- [ ] Image the source host and engineering workstation if it is safe and practical.
- [ ] Record hashes and record chain of custody.

**Step 6: Verify integrity**

- [ ] Compare exported logic to the last known-good baseline.
- [ ] Review differences with a control engineer to identify malicious or unauthorized changes.
- [ ] Consider vendor-assisted firmware verification for high-consequence controllers.

**Step 7: Eradicate and recover**

- [ ] Restore controller logic from the verified baseline during an approved window, using a clean workstation.
- [ ] Rebuild or remediate the source host.
- [ ] Rotate credentials for accounts involved.
- [ ] Validate the process in staged tests before returning to normal automatic operation.

**Step 8: Communicate and close**

- [ ] Notify stakeholders and regulators per obligations.
- [ ] Run a post-incident review and update the allowlist, detections, and baselines.

#### Example: Detection-to-playbook trigger mapping (Sigma-style)

**Example**

```yaml
title: Controller Program Download From Unapproved Host
id: 2e9a4f16-7b1d-4a58-9c3e-5d0b6a2f8e41
status: experimental
description: Detects controller logic download activity from a host not in the engineering workstation allowlist
logsource:
  product: ot_sensor
  category: ics_protocol
detection:
  selection:
    event.action:
      - program_download
      - logic_upload_write
  filter_allowlist:
    source.asset.role: engineering_workstation
    change_window.active: true
  condition: selection and not filter_allowlist
fields:
  - source.ip
  - destination.ip
  - destination.asset.name
  - user.name
falsepositives:
  - Emergency maintenance not recorded in change management
level: critical
tags:
  - attack.inhibit_response_function
  - attack.impair_process_control
  - playbook.PB-OT-03
```

The `playbook.PB-OT-03` tag is a local convention that links the alert to its response procedure. It is not a standard Sigma tag.

### Automation and Orchestration in ICS IR

Security orchestration, automation, and response (SOAR) can reduce response time, but must be applied carefully in OT.

| Automation Category | Suitable for OT? | Notes |
| --- | --- | --- |
| Alert enrichment (asset lookup, identity, threat intel, change window) | Yes | Low risk, high value |
| Ticket creation and stakeholder notification | Yes | Speeds coordination |
| Evidence collection from IT hosts and network devices | Yes, with controls | Read-only collection preferred |
| IT-side containment (disable accounts, isolate enterprise endpoints, block domains) | Generally yes | Confirm no OT service dependency |
| Firewall rule changes at the IT/DMZ boundary | With approval | Pre-approved templates and rollback |
| Any action on Level 0-2 assets or safety systems | No automation by default | Human approval required from operations |
| Automated shutdown | No | Requires safety authority decision |

**Example**

A simplified SOAR-style playbook definition showing a human approval gate before any OT-adjacent containment:

```yaml
playbook: ot_unauthorized_download_response
trigger:
  alert: "Controller Program Download From Unapproved Host"
steps:
  - id: enrich
    action: enrich_alert
    inputs: [asset_inventory, identity_directory, change_calendar, threat_intel]
  - id: notify
    action: page_oncall
    inputs:
      roles: [security_lead, operations_lead, control_engineer]
  - id: approval_gate
    action: require_approval
    approvers: [operations_lead, security_lead]
    timeout_minutes: 10
    on_timeout: escalate_to_incident_commander
  - id: contain_network
    condition: approval_gate.approved == true
    action: firewall_block_source
    inputs:
      source_ip: "{{ alert.source.ip }}"
      scope: "ot_boundary_firewall"
      ttl_minutes: 240
  - id: disable_account
    condition: approval_gate.approved == true
    action: disable_directory_account
    inputs:
      account: "{{ alert.user.name }}"
  - id: collect
    action: snapshot_evidence
    inputs: [firewall_logs, jump_host_session_recording, sensor_pcap_window]
  - id: document
    action: append_incident_log
```

Product-specific action names and syntax vary by SOAR platform. The structure above is illustrative.

### Communication and Coordination

#### Internal communication

- Use a **dedicated incident channel** (with an out-of-band alternative such as a bridge line or messaging system separate from potentially compromised infrastructure).
- Provide **regular situation reports** (SITREPs) at defined intervals.
- Maintain a single **incident log** recording decisions, actions, times, and owners.

**Example**

A concise SITREP template:

```text
SITREP #<n>   Time: <UTC>   Incident: <ID>   Severity: <SEV>
Status: <Investigating | Contained | Eradicating | Recovering | Closed>
Process state: <Normal | Degraded | Manual | Shutdown>   Safety impact: <None | Potential | Confirmed>
Known: <facts only>
Unknown / under investigation: <open questions>
Actions completed since last SITREP: <list>
Next actions and owners: <list>
Decisions needed: <list with decision-maker>
Next SITREP: <time>
```

#### External communication

| Party | Purpose | Notes |
| --- | --- | --- |
| Regulators and sector authorities | Mandatory notification | Timelines vary by jurisdiction and sector; confirm current requirements |
| National CERT / CISA equivalent | Assistance, reporting, intelligence | Often available for critical infrastructure |
| Sector ISAC | Peer notification, intelligence exchange | Use TLP markings |
| Law enforcement | Criminal investigation, ransomware cases | Coordinate through legal |
| Vendors and integrators | Technical support, firmware and logic verification | Ensure NDAs and secure access |
| Insurers | Coverage and claims conditions | Some policies require notice within a fixed time |
| Customers and suppliers | Service-impact notification | Coordinate messaging through communications and legal |
| Media and public | Reputation and public safety | Single spokesperson; factual and approved statements |

**Key Points**

- Statements should be factual, avoid speculation about attribution, and be cleared by legal.
- Public safety communications (for example, evacuation or shelter advisories) fall under the site's emergency response plan, not the cyber IR plan alone, and require integration between the two.

### Evidence Collection and Forensics in OT

ICS forensics is constrained by device limitations and availability requirements.

| Evidence Source | Collection Approach | Constraints |
| --- | --- | --- |
| **Network captures (PCAP)** | Passive sensors and TAPs; retrospective capture from OT monitoring platforms | Storage volume; encrypted payloads |
| **Firewall, switch, and VPN logs** | Export from devices or SIEM | Retention and time sync |
| **Windows host artifacts** | Memory capture, disk imaging, event logs, prefetch, registry, browser and USB history | Imaging production HMIs may require downtime |
| **Engineering workstation artifacts** | Project files, recent files, vendor tool logs, cached credentials | Often high-value for attribution and scope |
| **Controller logic and configuration** | Read-only upload with vendor tools, hashing, and comparison to baseline | Some platforms modify state or log access when connecting; behavior varies by vendor [Inference] |
| **Controller diagnostic buffers and event logs** | Export using vendor tools | Limited size and may roll over quickly |
| **Historian data** | Query and export of process and alarm history | Detects process manipulation over time |
| **Alarm and event journals (SCADA/HMI)** | Export | Operator actions may be attributable here |
| **Physical evidence** | Photographs, cabinet seals, key logs, CCTV, badge logs | Chain of custody |
| **Removable media** | Write-blocked imaging | Handle as potentially malicious |

**Evidence preservation principles**

1. Prioritize safety and process stability over evidence collection.
2. Collect the most volatile evidence first when safe to do so (memory, active connections, running processes), then less volatile artifacts.
3. Use trusted tools and clean, dedicated forensic systems.
4. Hash collected artifacts and record custody, tool versions, and times.
5. Avoid actions that modify evidence (for example, running unknown tools on suspect systems).
6. Work on copies wherever possible.

**Example**

Hashing and recording an exported controller project for chain of custody:

```bash
sha256sum PLC-Boiler-Feed_export_2025-01-15.zip | tee PLC-Boiler-Feed_export_2025-01-15.zip.sha256
```

```text
3f7a9c0e1b2d4e5f6a7b8c9d0e1f2a3b4c5d6e7f8a9b0c1d2e3f4a5b6c7d8e9f  PLC-Boiler-Feed_export_2025-01-15.zip
```

A custody entry would then record who exported the file, from which workstation, at what time, using which tool and version, and where the copy is stored.

### Backup, Restoration, and Recovery Readiness

Recovery capability is often the deciding factor in incident outcome.

#### What to back up

| Asset | Backup Content |
| --- | --- |
| **Controllers (PLC, RTU, DCS)** | Logic, configuration, parameters, firmware images, safety configuration |
| **HMI/SCADA** | Project files, screens, tag databases, alarm configuration, runtime configuration |
| **Historian** | Database, configuration, tag lists |
| **Engineering workstations** | System images, engineering software installers and licenses, project archives |
| **Network devices** | Switch, router, and firewall configurations |
| **Servers and infrastructure** | Golden images, domain controller backups, certificates |
| **Documentation** | Network diagrams, P&IDs, cause-and-effect matrices, IP schedules |

#### Backup principles

- **Offline and immutable copies**: At least one copy stored offline or in immutable storage, so ransomware cannot encrypt or delete it. This aligns with the widely cited **3-2-1** principle (three copies, two media types, one offsite), often extended to **3-2-1-1-0** (one offline or immutable copy, zero errors after verification).
- **Integrity verification**: Store hashes and periodically verify.
- **Restore testing**: Backups that have never been restored are unproven. Test restoration in a lab or staging environment on a defined schedule.
- **Version control and change linkage**: Tie backup versions to approved change records so the "known-good" state is defensible.
- **Secure storage**: Backups contain sensitive logic and configuration and must be access-controlled.
- **Vendor media and licenses**: Keep installation media, license keys, and firmware in a protected repository.

#### Recovery prioritization

Recovery order should follow dependencies and business impact analysis. A common approach ranks systems by a criticality score combining safety relevance, process impact, and dependency count:

$$P_i = w_s \cdot S_i + w_p \cdot I_i + w_d \cdot D_i$$

where $S_i$ is safety relevance, $I_i$ is process or business impact, $D_i$ is the number of dependent systems, and $w_s, w_p, w_d$ are weights chosen by the organization. The formula is illustrative and the weights are organization-specific [Inference: no standard weighting exists].

### Exercises and Continuous Improvement

Plans and playbooks degrade without testing. Exercise types range in cost and realism.

| Exercise Type | Description | Frequency (typical) |
| --- | --- | --- |
| **Playbook walkthrough** | Team reads through a playbook and confirms steps and contacts | Quarterly or after changes |
| **Tabletop exercise** | Facilitated scenario discussion with decision-makers | At least annually; more often for high-risk sites |
| **Functional exercise** | Partial simulation testing specific functions (communication, escalation, backup restoration) | Annually |
| **Technical / cyber range exercise** | Hands-on response in a lab or simulated environment | Annually or as capacity allows |
| **Full-scale exercise** | Realistic multi-team exercise possibly including plant operations | Infrequent, with careful safety planning |
| **Purple-team exercise** | Red team emulates adversary TTPs while blue team detects and responds | Annually |
| **Backup restoration test** | Actual restore of controller and server images in staging | At least annually |

**Example tabletop scenario**

A vendor remote-access session is used to reach an engineering workstation. The adversary downloads modified logic to a boiler controller and disables an alarm. Injects introduced during the exercise include: a security alert at 02:00 with no on-call OT engineer reachable; an operator reporting that a temperature reading does not match a local gauge; a ransom message on the SCADA screen; a regulator inquiry; and a media call. The exercise evaluates escalation, safety gating, decision authority, and communication.

**Metrics for the IR program**

| Metric | Purpose |
| --- | --- |
| Mean time to detect (MTTD) | Detection effectiveness |
| Mean time to acknowledge (MTTA) | Alert-handling responsiveness |
| Mean time to contain (MTTC) | Containment speed |
| Mean time to recover (MTTR) | Recovery capability |
| Percentage of playbooks tested in the last 12 months | Readiness |
| Percentage of critical assets with verified offline backups | Recovery assurance |
| Exercise finding closure rate | Continuous improvement |
| Time to reach operations decision-maker | Coordination effectiveness |

Mean times can be computed as:

$$MTTx = \frac{1}{n}\sum_{i=1}^{n}\left(t_{x,i} - t_{start,i}\right)$$

where $t_{start,i}$ is the incident start (or detection) time and $t_{x,i}$ is the time the milestone was reached for incident $i$.

### Regulatory and Legal Considerations

- **Notification requirements** differ by country, sector, and incident type. Examples of regimes that may apply, depending on the organization, include NERC CIP-008 (bulk electric system), TSA security directives (pipelines and rail), NIS2 (EU essential and important entities), sector-specific rules for water, chemical, and nuclear facilities, and data protection laws when personal data is involved. Specific timelines and thresholds change and must be confirmed against current text.
- **Privilege and documentation**: Coordinate with legal on how investigation records are created and stored.
- **Evidence for law enforcement**: Preserve chain of custody if criminal referral is possible.
- **Contractual obligations**: Customer and supplier agreements, and cyber insurance policies, may impose notification and cooperation conditions.
- **Safety regulation interplay**: A cyber incident that causes a process safety event may trigger separate safety and environmental reporting duties (for example, process safety management rules).

### Common Pitfalls

- **Plans written only by security teams**, without operations and safety involvement.
- **Applying IT playbooks unchanged to OT**, such as immediately isolating or rebooting affected devices.
- **No pre-agreed decision authority** for shutdown or isolation, causing delays.
- **Unverified or online-only backups** that are encrypted or corrupted in the same incident.
- **No manual or degraded-mode procedures**, leaving operators unable to run the process.
- **Reliance on network-hosted documentation** that becomes unavailable during the incident.
- **Contact lists that are stale** or that depend on the affected systems.
- **Skipping integrity verification** of controllers and firmware before recovery.
- **Poor evidence handling** that destroys volatile data or breaks chain of custody.
- **Over-automation** of OT containment actions without human safety gates.
- **Untested playbooks** that fail under real stress.
- **No vendor arrangements**, leaving responders without expertise or firmware images when needed.
- **Failing to plan for extended outages** (shift rotations, fatigue, relief staffing).
- **Not integrating cyber IR with emergency response**, leaving no clear path when a cyber event produces a physical hazard.
- **Blame-oriented culture** that suppresses operator reporting.

### Implementation Roadmap

```mermaid
flowchart LR
    R1["Phase 1<br/>Foundation<br/>Sponsor, scope, team,<br/>asset and dependency map"] --> R2["Phase 2<br/>Plan<br/>Draft IR plan, severity model,<br/>authority matrix, comms plan"]
    R2 --> R3["Phase 3<br/>Playbooks<br/>Prioritize scenarios,<br/>write and review with operations"]
    R3 --> R4["Phase 4<br/>Capabilities<br/>Backups, golden images, forensic kit,<br/>monitoring, out-of-band comms"]
    R4 --> R5["Phase 5<br/>Exercise<br/>Walkthroughs, tabletops,<br/>restore tests, purple team"]
    R5 --> R6["Phase 6<br/>Operate and improve<br/>Metrics, updates, lessons learned"]
    R6 -. "Continuous" .-> R1
```

**Phase 1: Foundation**

- Obtain executive sponsorship and define scope (sites, systems, third parties).
- Form the cross-functional IR team and name alternates.
- Complete or validate asset inventory, network diagrams, and dependency maps.
- Perform a business impact analysis and identify critical processes and safe-state procedures.

**Phase 2: Plan**

- Draft the IR plan using the section structure above.
- Define severity levels, escalation triggers, and the decision authority matrix.
- Establish communication and notification procedures, including regulatory obligations.

**Phase 3: Playbooks**

- Select a prioritized set of scenarios based on threat intelligence and site risk.
- Write playbooks with operations and engineering, including safety gates and approvals.
- Review with legal, safety, and vendors.

**Phase 4: Capabilities**

- Implement offline and immutable backups, and test restoration.
- Build a forensic and response toolkit and pre-stage clean systems.
- Ensure monitoring supports detection and playbook triggers.
- Establish out-of-band communications and printed playbook copies.

**Phase 5: Exercise**

- Conduct playbook walkthroughs and tabletop exercises, escalating to technical and purple-team exercises as maturity grows.
- Capture findings and assign corrective actions.

**Phase 6: Operate and improve**

- Track metrics and report to leadership.
- Update the plan and playbooks after each exercise, incident, or significant system change.
- Keep contact lists, vendor arrangements, and baselines current.

### Conclusion

Effective ICS incident response depends on preparation that unites security, operations, engineering, and safety under a plan with clear authority and a library of tested, scenario-specific playbooks. The distinguishing features of ICS IR are the priority of safety and process integrity over speed of containment, the need for engineering judgment at every decision touching a control asset, the reliance on verified offline backups and known-good baselines for recovery, and the necessity of degraded-mode operation. Automation accelerates enrichment and coordination but should stop short of unsupervised action on control assets. Regular exercises, blameless post-incident reviews, and continuous updating keep the plan and playbooks aligned with the evolving environment and threat landscape.

**Related Topics**

- OT forensics and evidence handling
- Safe-state design and emergency shutdown integration with cyber response
- Backup, golden image, and disaster recovery strategy for ICS
- Ransomware response in industrial environments
- Tabletop and purple-team exercise design for OT
- Regulatory reporting requirements for critical infrastructure incidents
- Vendor and third-party incident coordination
- SOAR with safety-gated OT automation
- Post-incident review and lessons-learned programs
- Business impact analysis and recovery objectives for OT