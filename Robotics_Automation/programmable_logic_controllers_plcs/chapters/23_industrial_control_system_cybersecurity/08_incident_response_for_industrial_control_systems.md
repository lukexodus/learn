## Incident Response for Industrial Control Systems


### Overview

Incident response (IR) for industrial control systems (ICS) is the coordinated capability to prepare for, detect, contain, eradicate, and recover from cyber events affecting operational technology (OT): PLCs, RTUs, DCS controllers, HMIs, historians, engineering workstations, safety instrumented systems (SIS), and the networks connecting them.

IR in OT differs from enterprise IT IR because the priorities are inverted. IT prioritizes confidentiality, then integrity, then availability. OT prioritizes **safety and availability first**, then integrity, then confidentiality. A response action that is routine in IT, such as isolating a host, rebooting a device, or running an active scan, can trip a process, damage equipment, or endanger people in OT.

**Key Points**

- Human safety and process safety outrank forensic completeness and speed of eradication.
- Response must be a joint effort between cybersecurity, operations, control engineering, and safety personnel.
- Many PLCs lack logging, authentication, and memory-forensic tooling, so IR relies heavily on network telemetry, configuration baselines, and engineering workstation artifacts.
- "Containment" often means degrading gracefully to manual or local control, not simply disconnecting.
- Recovery means restoring a **known-good, verified** logic and configuration state, not just restoring availability.

### IT vs. OT Incident Response

| Dimension | Enterprise IT | ICS/OT |
| --- | --- | --- |
| Primary priority | Confidentiality, integrity, availability | Safety, availability, integrity |
| Acceptable downtime | Often minutes to hours | Often none; planned outages only |
| Device lifecycle | 3-5 years | 15-30 years |
| Patching | Frequent, automated | Rare, scheduled around outages, vendor-validated |
| Active scanning | Routine | Can crash fragile devices; use passive monitoring |
| Endpoint agents | Common (EDR) | Often unsupported on controllers |
| Containment | Isolate host, disable account | Must assess process impact first; may need manual operation |
| Forensic data | Rich logs, disk images | Sparse logs, volatile controller memory, proprietary formats |
| Stakeholders | IT, legal, management | Plus operations, safety, engineering, vendors, regulators |
| Failure consequence | Data loss, financial | Physical damage, environmental release, injury |

### Governing Frameworks and Standards

- **NIST SP 800-61 Rev. 3** (2025): incident response recommendations aligned with the NIST Cybersecurity Framework 2.0. Earlier revisions defined the four-phase lifecycle of preparation, detection and analysis, containment/eradication/recovery, and post-incident activity. Verify the current revision when citing.
- **NIST SP 800-82 Rev. 3**: Guide to Operational Technology (OT) Security, which covers OT-specific IR considerations.
- **IEC 62443** series (notably 62443-2-1 for security program requirements and 62443-3-3 for system requirements): includes incident handling and event management requirements.
- **SANS ICS Five Critical Controls**: ICS incident response plan, defensible architecture, ICS network visibility and monitoring, secure remote access, and risk-based vulnerability management.
- **MITRE ATT&CK for ICS**: a taxonomy of adversary tactics and techniques against control systems, used to map detections and classify incidents.
- **NERC CIP-008** (electric sector, North America): mandates a cyber security incident response plan, testing, and reporting.
- **NIS2 / sector regulations** (EU) and **CISA reporting requirements** (U.S. critical infrastructure): impose notification timelines. Requirements vary by jurisdiction and sector, so confirm the current obligations with legal counsel.

### Reference Architecture: Where IR Fits

The **Purdue Enterprise Reference Architecture** (Purdue Model) segments an industrial network into levels: Level 0 (physical process: sensors, actuators), Level 1 (basic control: PLCs, RTUs), Level 2 (area supervisory control: HMIs, SCADA servers), Level 3 (site operations: historians, engineering and patch servers), a Level 3.5 industrial DMZ, and Levels 4-5 (enterprise IT). IR decisions rely on this segmentation: the industrial DMZ is the preferred choke point for containment, because severing it isolates OT from IT while local control continues.

### The ICS Incident Response Lifecycle

```mermaid
flowchart TD
    A[Preparation] --> B[Detection and Analysis]
    B --> C{Safety or process impact?}
    C -- Yes --> D[Engage Operations and Safety Immediately]
    C -- No --> E[Triage and Scope]
    D --> F[Containment - Process-Aware]
    E --> F
    F --> G[Evidence Preservation]
    G --> H[Eradication]
    H --> I[Recovery - Verified Known-Good State]
    I --> J[Post-Incident Review]
    J --> A
    F -.->|Escalation| K[Manual or Safe-State Operation]
    K --> H
```

#### Phase 1: Preparation

Preparation determines whether a response succeeds. Most ICS IR failures trace back to missing inventory, missing baselines, or an untested plan.

**Governance and people**

- Define an **ICS-specific IR plan** that supplements the enterprise plan with OT roles, safety authority, and process-impact decision criteria.
- Establish an **incident response team (IRT)** with representatives from:
  - Cybersecurity and SOC analysts
  - Control system engineers and PLC programmers
  - Operations and shift supervisors
  - Process safety and environmental health and safety (EHS)
  - IT networking and Active Directory administrators
  - Vendors, integrators, and OEM support contacts
  - Legal, communications, and executive sponsors
- Assign a clear **decision authority** for actions that affect the process, typically the operations or plant manager working with safety, not the SOC.
- Maintain an out-of-band **communication plan** (phones, radios, printed contact lists), since the corporate network may be compromised.

**Technical readiness**

- **Asset inventory:** a complete list of controllers with make, model, firmware, IP/MAC, protocols, physical location, and criticality.
- **Golden baselines:**
  - Offline copies of PLC projects and logic (e.g., `.ACD`, `.ap17`, `.zap`, `.project` files)
  - Firmware images and version records
  - HMI/SCADA project backups
  - Network device configurations
  - Cryptographic hashes of all the above, stored offline and signed
- **Network visibility:** passive monitoring via SPAN/TAP ports, an ICS-aware IDS (protocol dissectors for Modbus/TCP, EtherNet/IP and CIP, S7comm, DNP3, OPC UA, PROFINET), and NetFlow.
- **Logging:** forward engineering workstation, jump host, firewall, and domain logs to a segregated collector. Enable controller audit or event logs where the platform supports them.
- **Secure remote access:** a jump host in the DMZ with multi-factor authentication, session recording, and an emergency disable mechanism.
- **Backups:** verified restoration tests for PLC programs, HMI projects, historian data, and virtual machines.
- **Forensic toolkit:** write-blockers, disk imaging tools, a laptop with vendor engineering software licensed and pre-installed, and a portable network capture device.

**Exercises**

- Run **tabletop exercises** using ICS scenarios (ransomware in Level 3, malicious logic download, compromised vendor VPN).
- Conduct **functional drills** for switching to manual operation, restoring a PLC from backup, and isolating the DMZ.
- Capture lessons learned and update the plan.

#### Phase 2: Detection and Analysis

**Detection sources**

| Source | What it reveals |
| --- | --- |
| ICS network IDS | Unauthorized function codes, new communication pairs, program downloads |
| Firewall/DMZ logs | Unexpected cross-zone flows, blocked connections |
| Engineering workstation logs | Software launches, project file modification, USB insertion |
| Windows event logs (Level 2-3) | Logons, service creation, PowerShell, scheduled tasks |
| Controller diagnostic buffers | Mode changes, faults, download events, failed logins |
| Historian and process data | Anomalous setpoints, sensor drift, unexpected state transitions |
| Operators | Unusual HMI behavior, unresponsive screens, unexpected alarms |
| Threat intelligence | Indicators of compromise (IOCs) from sector ISACs and government advisories |

**PLC-specific indicators of compromise**

- Controller **mode changed** from RUN to PROGRAM/STOP without an approved change ticket.
- **Unexpected program download or upload** events on the network.
- **Logic checksum or hash mismatch** against the golden baseline.
- **New or altered function blocks, rungs, or tags**, or unusual timer/counter values.
- Firmware version differs from inventory.
- New engineering workstation IP/MAC addresses communicating with controllers.
- Write commands (e.g., Modbus function codes 5, 6, 15, 16) from hosts that are not the HMI or SCADA server.
- Controller CPU load or scan time changes without a code change.
- Discrepancy between what the HMI displays and what field instruments or independent measurements report (possible spoofed process values).
- Disabled or bypassed safety functions on the SIS.

**Triage questions**

1. Is there any current or imminent threat to personnel, the environment, or equipment?
2. Which zones and assets are affected (Purdue level, criticality)?
3. Is the process still under correct control, and can operators verify process state independently?
4. Is this a cyber event, a misconfiguration, or an equipment fault? (Do not assume malice. Many OT anomalies are faults.)
5. Which adversary techniques are indicated (map to MITRE ATT&CK for ICS)?

**Incident classification (example)**

| Severity | Description | Example |
| --- | --- | --- |
| Sev 1 | Actual or imminent safety, environmental, or production impact | Unauthorized logic change on a running controller |
| Sev 2 | Confirmed compromise of OT assets, no process impact yet | Malware on engineering workstation |
| Sev 3 | Suspicious activity, unconfirmed | Unexpected scan in the DMZ |
| Sev 4 | Policy violation or low-risk event | Unapproved USB device on an HMI |

**Analysis metrics**

Two commonly tracked metrics are mean time to detect and mean time to respond:

$$MTTD = \frac{1}{n}\sum_{i=1}^{n}(t_{detect,i} - t_{compromise,i})$$



$$MTTR = \frac{1}{n}\sum_{i=1}^{n}(t_{recover,i} - t_{detect,i})$$

Because $t_{compromise,i}$ is often only estimated after investigation, MTTD values are typically approximations.

#### Phase 3: Containment

Containment in ICS must be **process-aware**. Choose the least disruptive action that stops adversary progress while keeping the process safe.

**Containment decision principles**

- Consult operations and safety **before** any action that can affect controllers or network paths to them.
- Prefer **network-level** containment over device-level actions.
- Prefer **reversible** actions.
- Document every action and its timestamp.

**Containment options (ordered from least to most disruptive)**

1. **Increase monitoring** on affected segments and assets (passive).
2. **Block specific indicators** at the DMZ firewall (malicious IPs, domains, protocols).
3. **Disable or restrict remote access** (vendor VPN, jump host accounts).
4. **Disable compromised accounts** and rotate credentials for engineering, service, and shared accounts.
5. **Isolate the affected Level 3 or Level 2 host** by disabling its switch port or VLAN.
6. **Sever the industrial DMZ** (disconnect OT from IT) while local control continues.
7. **Place controllers in a defined safe mode** (for example, physical key switch to RUN to block remote program changes, if the platform supports it).
8. **Transition to manual or local control** with operators running the process from local panels.
9. **Controlled process shutdown** to a safe state, as a last resort when control integrity cannot be assured.

**Example: physical mode switch as containment**

Many PLCs have a hardware keyswitch (RUN / PROG / REMOTE on Allen-Bradley ControlLogix, RUN/STOP on many others). Setting it to RUN generally prevents remote program downloads and mode changes over the network. Behavior is platform-specific, so consult the vendor documentation. Note that some attacks target authenticated paths that remain available even in RUN mode.

**Cautions**

- Do not reboot controllers or clear faults until volatile data has been evaluated for forensic value and operations approves.
- Do not run active vulnerability scanners against production controllers.
- Do not restore or redeploy logic to a controller before understanding how the adversary changed it.

#### Phase 4: Evidence Preservation and Forensics

**Order of volatility (OT-adapted)**

1. Controller runtime state and diagnostic buffers (mode, faults, force tables, tag values), which may be lost on reboot
2. Network traffic captures and flow records
3. Memory of Windows engineering workstations, HMIs, and servers
4. Disk images of affected hosts
5. Firewall, switch, and jump host logs
6. Historian data and alarm/event logs
7. Physical evidence (removable media, seals, keyswitch positions, photographs of panels)

**PLC and controller forensics**

Controller forensics is constrained by vendor tooling, limited storage, and proprietary formats.

- **Upload the running logic** using the vendor engineering software in a read-only manner and hash it, then **compare** against the golden baseline. Be aware that a compromised controller can return falsified data during upload.
- Export and preserve **controller diagnostic and event logs**, **force tables**, and **module status**.
- Record **firmware version**, serial numbers, and hardware revision.
- Capture **network traffic** to and from the controller, since a program download or unauthorized write often leaves a protocol-level record even when the controller itself keeps no log.
- Preserve **engineering workstation artifacts**: project files, recent-file lists, USB history, prefetch entries, browser history, and vendor software logs, since these show who changed what and when.

**Example: comparing a PLC project against a baseline**

```python
#!/usr/bin/env python3
"""Compare exported PLC project artifacts against a signed golden baseline."""
import hashlib
import json
import sys
from pathlib import Path

def sha256_file(path: Path) -> str:
    h = hashlib.sha256()
    with path.open("rb") as f:
        for chunk in iter(lambda: f.read(65536), b""):
            h.update(chunk)
    return h.hexdigest()

def main(baseline_json: str, export_dir: str) -> int:
    baseline = json.loads(Path(baseline_json).read_text())
    export_root = Path(export_dir)
    mismatches = []

    for rel_name, expected_hash in baseline.items():
        candidate = export_root / rel_name
        if not candidate.exists():
            mismatches.append((rel_name, "MISSING", expected_hash, None))
            continue
        actual = sha256_file(candidate)
        if actual != expected_hash:
            mismatches.append((rel_name, "MODIFIED", expected_hash, actual))

    baseline_names = set(baseline)
    for p in export_root.rglob("*"):
        if p.is_file() and str(p.relative_to(export_root)) not in baseline_names:
            mismatches.append((str(p.relative_to(export_root)), "UNEXPECTED", None, sha256_file(p)))

    if not mismatches:
        print("OK: all artifacts match baseline")
        return 0

    for name, status, exp, act in mismatches:
        print(f"{status}: {name}\n  expected={exp}\n  actual={act}")
    return 1

if __name__ == "__main__":
    sys.exit(main(sys.argv[1], sys.argv[2]))
```

**Output**



```
MODIFIED: Line3_Main.ACD
  expected=9f2c...e1a4
  actual=41bd...77c0
UNEXPECTED: temp_patch.L5X
  expected=None
  actual=c803...02fe
```

A byte-level hash mismatch confirms a difference but not its nature. A binary project file may change on each save even when logic is unchanged (timestamps, metadata), so exporting to a text or XML representation (such as L5X for Rockwell projects or vendor-supported source formats) and diffing logic content is usually more informative. [Inference] The degree of hash stability across saves varies by vendor and software version.

**Network forensics**

Useful Wireshark display filters (dissector support varies by version):



```
modbus.func_code == 5 || modbus.func_code == 6 || modbus.func_code == 15 || modbus.func_code == 16
s7comm
enip || cip
dnp3
tcp.port == 502 && ip.src != 10.10.20.5
```

Look for:

- Program download/upload service requests (for example, S7comm "download block" and "PLC stop" functions, CIP program transfer services)
- Write operations from unauthorized source addresses
- Firmware update traffic
- Scans and enumeration (device identification requests across many hosts)
- New protocol usage on a segment

**Chain of custody and hashing**

- Hash every acquired artifact (SHA-256) immediately.
- Log who acquired it, when, where, and how.
- Store evidence on write-protected media in a controlled location.

#### Phase 5: Eradication

Eradication removes the adversary's presence and the conditions that enabled the incident.

- **Remove malware** from Level 2-3 hosts. Reimaging from trusted media is usually more reliable than cleaning.
- **Remove unauthorized logic** by redeploying verified logic (see recovery) rather than patching the modified code.
- **Rotate credentials:** engineering accounts, service accounts, shared PLC passwords, VPN credentials, and any keys or certificates that may have been exposed.
- **Close the entry vector:** patch or compensate for the exploited vulnerability, remove unauthorized remote access paths, correct firewall rules, and remove unapproved devices.
- **Hunt for persistence** across engineering workstations, jump hosts, domain controllers, and network devices, including scheduled tasks, startup items, rogue accounts, modified firmware, and altered switch or firewall configs.
- **Validate** that adversary indicators no longer appear in network telemetry before proceeding.

#### Phase 6: Recovery

Recovery returns the process to normal operation from a **verified known-good state**.

**Recovery sequence**

1. Confirm eradication criteria are met and the entry vector is closed.
2. Rebuild affected hosts from trusted media and configurations.
3. Reflash controller firmware from vendor-verified images if firmware tampering is suspected.
4. Restore PLC logic from the golden baseline, verifying hashes before download.
5. Restore HMI/SCADA projects and historian configurations.
6. Perform **functional verification**: checks of I/O points, interlocks, alarms, and safety functions, as specified in the commissioning procedures.
7. Perform a **safety system validation** (SIS proof-test-equivalent checks) if SIS logic, configuration, or connected networks were affected.
8. Reconnect network segments gradually, monitoring at each step.
9. Return to automatic control with operators watching closely, and maintain **heightened monitoring** for an extended period.

**Recovery cautions**

- Restoring a backup created **after** compromise may reintroduce malicious logic, so use a backup whose integrity can be verified.
- Logic restored to a plant that has since undergone legitimate changes may be out of date. Reconcile with the management-of-change (MOC) records.
- Do not skip safety validation to save time.

#### Phase 7: Post-Incident Activity

- Hold a **lessons-learned review** within a defined timeframe, with all stakeholders.
- Document a **timeline**, root cause, impact, response effectiveness, and gaps.
- Update the IR plan, playbooks, detection rules, asset inventory, baselines, and network segmentation.
- Track **corrective actions** with owners and due dates.
- Complete **regulatory and sector notifications**, and share sanitized indicators with the relevant information sharing and analysis center (ISAC) or government partners, where appropriate.
- Retain evidence per legal and organizational retention requirements.

### Example Detection Rules

**Suricata rule: Modbus write from a non-authorized source**



```
alert modbus !$MODBUS_MASTERS any -> $PLC_NET 502 (msg:"ICS Modbus write to PLC from unauthorized host"; modbus: access write; classtype:attempted-admin; sid:9000001; rev:1;)
```

**Suricata rule: any Modbus traffic outside the OT zone (policy violation)**



```
alert tcp !$OT_NET any -> $PLC_NET 502 (msg:"ICS unexpected source to Modbus port"; flow:to_server; classtype:policy-violation; sid:9000002; rev:1;)
```

Variables such as `$MODBUS_MASTERS`, `$PLC_NET`, and `$OT_NET` must be defined in the IDS configuration. Rule syntax and available protocol keywords vary by Suricata version and build.

**Sigma-style detection idea: engineering software launched outside maintenance window**

```yaml
title: Engineering Software Executed Outside Change Window
logsource:
  product: windows
  category: process_creation
detection:
  selection:
    Image|endswith:
      - '\Studio5000.exe'
      - '\TIA Portal.exe'
      - '\RSLogix5000.exe'
  condition: selection
falsepositives:
  - Approved maintenance activity (correlate with change tickets)
level: medium
```

The image names above are illustrative examples and vary by vendor and version. Time-window correlation is normally performed in the SIEM against the change management system.

### Example Playbook: Suspected Unauthorized PLC Logic Change

```yaml
playbook: unauthorized-plc-logic-change
trigger:
  - ICS IDS alert: program download from unapproved source
  - Baseline hash mismatch on controller upload
severity_default: Sev1
steps:
  - id: 1
    action: Notify shift supervisor and process safety immediately
    owner: SOC analyst
  - id: 2
    action: Confirm with operations whether a change was authorized
    owner: Control engineer
  - id: 3
    action: Assess process state independently of HMI (local gauges, field checks)
    owner: Operations
  - id: 4
    action: If unauthorized - restrict remote access paths and isolate source host
    owner: IRT lead, approved by operations
  - id: 5
    action: Set controller keyswitch to RUN (where supported) to block remote changes
    owner: Control engineer
  - id: 6
    action: Capture network traffic, controller diagnostics, and a read-only logic upload
    owner: Forensics
  - id: 7
    action: Compare uploaded logic to golden baseline; document differences
    owner: Control engineer, Forensics
  - id: 8
    action: Decide - continue under manual supervision, or controlled shutdown
    owner: Plant manager with safety
  - id: 9
    action: Eradicate, restore verified logic, run functional and safety verification
    owner: Control engineer, IRT
  - id: 10
    action: Post-incident review and baseline update
    owner: IRT lead
```

### Notable Incident Case Studies

These cases illustrate how ICS incidents unfold and which response capabilities mattered. Details are based on publicly reported analyses, and the specifics may differ across sources.

| Incident | Summary | Response lessons |
| --- | --- | --- |
| **Stuxnet** (discovered 2010) | Malware that modified Siemens PLC logic to damage centrifuges while masking process values | Logic integrity verification, baselining, and independent process measurement |
| **Ukraine power grid attacks** (2015, 2016) | Operators remotely took over HMI/SCADA, opened breakers, and disrupted equipment; 2016 used Industroyer/CrashOverride, which speaks grid protocols directly | Manual operation capability, segmentation, strong remote access controls |
| **TRITON/TRISIS** (2017) | Malware targeting a safety instrumented system controller, discovered after it caused a plant shutdown | SIS network isolation, keyswitch discipline, SIS integrity monitoring |
| **Colonial Pipeline** (2021) | Ransomware on the IT side; operators halted pipeline operations as a precaution | IT/OT dependency mapping, decision criteria for precautionary shutdown |
| **PIPEDREAM/INCONTROLLER** (disclosed 2022) | Modular ICS attack toolkit reported to target multiple controller families and protocols | Protocol-aware monitoring, asset inventory, hardening exposed services |

### Roles and Responsibilities (RACI Snapshot)

| Activity | SOC | Control Eng. | Operations | Safety | IT | Mgmt/Legal |
| --- | --- | --- | --- | --- | --- | --- |
| Detect and triage | R | C | C | I | C | I |
| Declare severity | A | C | C | C | I | I |
| Process-impact decision | C | R | A | R | I | I |
| Containment (network) | R | C | A | C | R | I |
| Controller forensics | C | R | C | I | I | I |
| Recovery and verification | C | R | A | R | C | I |
| Regulatory notification | C | I | C | C | C | A/R |

(R = Responsible, A = Accountable, C = Consulted, I = Informed)

### Common Challenges and Mitigations

| Challenge | Mitigation |
| --- | --- |
| No controller logs | Rely on network capture, engineering workstation artifacts, and baselines |
| Insufficient asset inventory | Deploy passive discovery; maintain an authoritative registry |
| Fear of disrupting operations | Pre-approved, tested playbooks with clear safe-state actions |
| Flat networks | Segment per IEC 62443 zones and conduits; enforce at the DMZ |
| Vendor dependence | Pre-negotiate support agreements and response SLAs |
| Skill gaps between IT and OT | Cross-training, joint exercises, shared terminology |
| Untrusted backups | Offline, hash-verified, periodically test-restored baselines |
| Legacy devices that cannot be patched | Compensating controls: isolation, allow-listing, monitoring |

### Readiness Checklist

- [ ] ICS-specific IR plan approved and current
- [ ] Safety and operations have decision authority for process-impacting actions
- [ ] Complete, current asset inventory
- [ ] Offline, hash-verified golden baselines for logic, firmware, HMI, and network devices
- [ ] Passive network monitoring with ICS protocol awareness
- [ ] Secure remote access with an emergency cut-off
- [ ] Tested manual-operation and safe-shutdown procedures
- [ ] Forensic toolkit and licensed engineering software ready
- [ ] Out-of-band communications tested
- [ ] Exercises conducted at least annually, with actions tracked

**Conclusion**

Effective ICS incident response depends on preparation, close collaboration between security and operations, and process-aware decision making. The defining constraints are safety, availability, and the limited forensic visibility of controllers. Organizations that maintain verified baselines, passive network visibility, segmented architectures, and rehearsed playbooks can contain incidents with minimal process disruption and recover to a trustworthy state. Specific behaviors of controllers, engineering software, and network tools vary by vendor, model, and firmware version, so validate all procedures in a test environment before relying on them in production.

**Related Topics**

- ICS network segmentation and the IEC 62443 zones-and-conduits model
- Passive OT network monitoring and anomaly detection
- MITRE ATT&CK for ICS technique mapping
- PLC logic integrity monitoring and change management
- Safety instrumented system (SIS) cybersecurity
- Secure remote access for OT
- OT digital forensics and controller memory analysis
- Business continuity and disaster recovery for control systems
- Tabletop exercise design for OT scenarios
- Threat intelligence sharing (ISACs) and regulatory reporting