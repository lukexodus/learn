## Backup, Recovery, and Incident Response


### Overview

**Backup** is the creation and protected storage of copies of the data, programs, and configurations an industrial control system (ICS) needs to be rebuilt. **Recovery** is the controlled restoration of those assets to a known-good, secure, and operational state. **Incident response (IR)** is the organized process of preparing for, detecting, analyzing, containing, eradicating, and recovering from cybersecurity incidents, and learning from them afterward.

In a PLC-based environment these three disciplines are tightly coupled. A cyber incident, a failed firmware update, a hardware failure, and an operator error can all produce the same symptom: a controller that is not running the correct logic. The ability to restore a verified program and configuration quickly is often the most effective control against the worst-case consequences of an attack.

| Term | Meaning |
| --- | --- |
| Backup | A copy of data, logic, or configuration stored separately from the source |
| Golden image | A verified, hardened, known-good disk or system image used as a restore source |
| Golden configuration | A verified, approved controller program, hardware configuration, and settings set |
| Restore | Copying backed-up data back to a system |
| Recovery | The full process of returning a system to operation, including rebuild, restore, validation, and return to production |
| RTO | Recovery Time Objective: the maximum acceptable time to restore a function after disruption |
| RPO | Recovery Point Objective: the maximum acceptable amount of data or change loss, measured in time |
| MTD / MAO | Maximum Tolerable Downtime / Maximum Acceptable Outage: the point at which impact becomes unacceptable |
| Business continuity (BCP) | Plan to continue critical operations during disruption |
| Disaster recovery (DR) | Plan to restore systems and infrastructure after a major disruption |
| CSIRT / CIRT | Computer Security Incident Response Team |
| Playbook | A step-by-step response procedure for a specific incident type |
| Runbook | A detailed operational procedure, often executable by on-call staff |
| IOC | Indicator of Compromise |
| Chain of custody | Documented control and handling of evidence |
| Manual operation | Running the process with operators and local controls when automation or visibility is unavailable |

**Key Points**

- The primary goal of OT incident response is to protect **safety, then process continuity, then data**, which is the reverse of typical IT priorities.
- A backup that has never been restored in a test is an untested assumption, not a recovery capability.
- Backups must be protected from the attacker. Ransomware operators and ICS-focused adversaries deliberately seek out and destroy or corrupt backups.
- Recovery in OT is not simply "restore and restart." The process state, field conditions, and safety must be verified before automation resumes.

### Why OT Differs from IT

| Aspect | Enterprise IT | Industrial Control Systems (OT) |
| --- | --- | --- |
| Priorities | Confidentiality, Integrity, Availability | Safety, Availability, Integrity, Confidentiality |
| Backup targets | Files, databases, virtual machines | Controller programs, hardware configurations, HMI and SCADA projects, historian data, network device configs, firmware, licenses |
| Controller backup | Not applicable | Often manual, through engineering software, and may require the controller to be in a specific mode |
| Restore consequence | Application downtime | Process upset, safety hazard, equipment damage, or product loss if logic or state is wrong |
| Containment | Isolate hosts quickly | Isolation can stop the process or remove operator visibility, so it must be coordinated |
| Forensics | Disk and memory images | Controllers rarely support memory acquisition; evidence comes from network captures, logs, and logic comparison |
| Equipment lifespan | 3–5 years | 15–30+ years; legacy and unsupported systems are common |
| Downtime tolerance | Hours | Often none; recovery may require a planned shutdown |
| Responders | Security and IT | Security, controls engineers, operators, safety, maintenance, vendors |
| Regulatory drivers | Data protection laws | Safety regulations plus sector rules (NERC CIP, NIS2, TSA directives, and so on) |

### Threat Scenarios That Drive Requirements

| Scenario | Impact on backup and recovery |
| --- | --- |
| Ransomware on SCADA, HMI, or historian servers | Servers encrypted; backups targeted; process may continue under local control but visibility is lost |
| Malicious logic change on a PLC | Controller runs altered logic; requires logic comparison and restoration from a trusted baseline |
| Wiper malware | Permanent destruction of hosts and sometimes controller firmware; requires rebuild from images and offline media |
| Unauthorized firmware modification | Controller integrity is in doubt; may require firmware reflash from vendor-verified source or hardware replacement |
| Compromised engineering workstation | Attacker holds credentials, project files, and software keys; requires rebuild and credential rotation |
| Insider or accidental change | A wrong program download or configuration error; requires rollback |
| Hardware failure | Controller or server replaced; requires program and configuration reload |
| Loss of network infrastructure | Switch or firewall configuration lost or corrupted |
| Supply chain compromise | Trusted software or firmware is suspect; requires verified alternative sources |

Publicly documented ICS-targeted incidents show recurring patterns: attacks on the IT side that spread to or force shutdown of OT (for example, the 2021 Colonial Pipeline ransomware incident led to a precautionary operational shutdown), attacks on controllers and protection relays (Industroyer and Industroyer2), attacks on safety controllers (TRITON/TRISIS), and wiper attacks on ICS-related hosts. Detailed accounts are available from public advisories and should be consulted for current information.

### Part I: Backup

#### What to Back Up

A complete backup inventory covers logical and physical items.

| Category | Items |
| --- | --- |
| Controller assets | PLC program and project files, hardware configuration, module and I/O configuration, network settings, access-protection settings, retained and recipe data, safety program and signatures, motion and drive parameters |
| HMI and SCADA | Project and screen files, tag databases, alarm configurations, user and role settings, scripts, drivers, runtime and license data |
| Servers and workstations | Full system images, application installers, licenses, databases, historian configuration and data |
| Engineering workstations | Engineering software installations, version-matched project libraries, licenses and dongle details, certificates and keys |
| Network and security devices | Switch, router, and firewall configurations; firewall rules; sensor and monitoring configurations; certificate authority data |
| Identity and access | Active Directory or local account databases, role mappings, certificates, PSKs, and password vault contents |
| Firmware and installers | Verified vendor firmware packages and software installers with hashes, matched to the deployed versions |
| Documentation | Network diagrams, I/O lists, loop drawings, asset inventory, communication matrices, IR playbooks, and contact lists |
| Process knowledge | Operating procedures, manual operation instructions, calibration data |

#### Backup Types and Strategies

| Method | Description | Strengths | Limitations |
| --- | --- | --- | --- |
| Full | Complete copy | Simple restore | Larger and slower |
| Incremental | Changes since the last backup of any type | Efficient storage | Longer restore chain |
| Differential | Changes since the last full backup | Faster restore than incremental | Grows over time |
| Image-based | Entire disk or virtual machine image | Fast rebuild of Windows and Linux hosts | Needs matching hardware or virtualization |
| File and configuration export | Export of a project, configuration, or settings file | Device-specific and portable | Only as complete as the export |
| Online controller upload | Reading the program from a running controller via engineering software | Captures what is actually running | Can load the controller; may not capture all data; behavior varies by vendor |
| Automated version-controlled backups | Scheduled collection into a version control or asset management system | Detects change and keeps history | Requires integration and access to controllers |

#### The 3-2-1-1-0 Rule

An extension of the classic 3-2-1 rule gives a useful baseline:

- **3** copies of the data
- **2** different media or storage types
- **1** copy off-site or in a separate security domain
- **1** copy offline, air-gapped, or immutable
- **0** errors, meaning every backup is verified and restore-tested

$$P(\text{all copies lost}) = \prod_{i=1}^{n} p_i \quad \text{(only if failures are independent)}$$

The formula shows why independence matters. Copies stored on the same network share, the same credentials, or the same ransomware-reachable path do not fail independently, so the product understates the real risk [Inference: correlated failure probability depends on architecture and is difficult to quantify].

```mermaid
flowchart LR
    subgraph OT["OT Zones"]
        P["PLCs and safety controllers"]
        H["HMI and SCADA hosts"]
        N["Switches and firewalls"]
    end
    P -->|"Export or upload, read-only service account"| C["Backup collector in Industrial DMZ"]
    H -->|"Agent or image job"| C
    N -->|"Config pull over SSH or SNMPv3"| C
    C --> L["Local backup repository"]
    L --> I["Immutable or write-once copy"]
    L --> O["Offline media copy, stored securely"]
    L --> R["Off-site or separate security domain"]
    C --> V["Integrity hashing and verification"]
    V --> T["Scheduled restore tests in lab"]
```

#### Backup Frequency and Triggers

Backup frequency is set by the RPO and by how often assets change.

| Asset | Suggested trigger (illustrative) |
| --- | --- |
| PLC program and configuration | After every approved change and commissioning step, plus a periodic scheduled upload to detect drift |
| HMI and SCADA project | After every approved change; periodic full image |
| Windows and Linux hosts | Periodic full image (for example, monthly) and more frequent incremental or file backups |
| Historian data | Continuous or frequent, based on the acceptable data gap |
| Network device configurations | After every change, and automatically on a schedule |
| Firmware and installers | When a new version is qualified; keep the previous version too |
| Credentials, certificates, keys | After issuance or rotation, stored in a protected vault |

The values are examples and must be set by organizational policy and process risk [Inference: no universal interval exists].

The required backup interval can be bounded by the RPO:

$$T_{backup} \le RPO$$

For an asset that changes only through change control, the practical approach is to back up at every change and verify the match with the running controller. For assets that change continuously (such as historian data), the RPO determines the replication or backup interval.

#### PLC Backup Practices

1. **Use the vendor's supported engineering tool and method.** Online upload, project archive, and controller-level backup features differ by vendor and product, and may or may not include retained data, passwords, or certificates.
2. **Back up both the offline project and the controller's running state.** A mismatch between the two is itself a finding (see logic integrity checks below).
3. **Record the firmware and software versions.** A project can only be reloaded reliably into a compatible controller firmware and engineering software version.
4. **Capture access-protection and security settings.** Without these, a restored controller may come back less secure than before. Store secrets, such as passwords and PSKs, in a vault rather than inside project files.
5. **Include safety programs under functional-safety change control.** Safety logic restoration involves validation and signatures defined by the safety lifecycle.
6. **Protect the project files.** They contain logic, network layout, and sometimes credentials. Encrypt backups at rest and restrict access.
7. **Schedule automated uploads only where the vendor supports them.** Some tools place load on the controller or change its state during upload, so test in a lab first.

#### Logic Integrity Baselines

A cryptographic hash of exported program files creates a tamper-evident baseline, so unauthorized changes can be detected independently of the network.

**Example**

Create a manifest of backup hashes and verify it later. Store the manifest separately from the files, ideally signed or on write-once storage.

```bash
cd /backups/plc
find . -type f \( -name "*.zap*" -o -name "*.acd" -o -name "*.project" -o -name "*.bak" \) \
  -print0 | sort -z | xargs -0 sha256sum > /secure/manifests/plc_$(date +%Y%m%d).sha256

sha256sum -c /secure/manifests/plc_20261118.sha256
```

**Output**

```text
./line2_plc01.project: OK
./line2_plc02.project: FAILED
sha256sum: WARNING: 1 computed checksum did NOT match
```

A hash comparison on a freshly uploaded program only works if the export is deterministic. Some engineering tools embed timestamps or metadata in exports, so hashes may differ without a logic change. In that case compare using the vendor's offline-to-online comparison function or a normalized export [Inference: behavior depends on the vendor and tool].

A script to compare a fresh export to the golden baseline and write an audit record:

```python
#!/usr/bin/env python3
"""Compare exported PLC project hashes to a golden baseline and log the result."""
import hashlib
import json
import sys
from datetime import datetime, timezone
from pathlib import Path


def sha256(path: Path) -> str:
    h = hashlib.sha256()
    with path.open("rb") as f:
        for chunk in iter(lambda: f.read(1 << 20), b""):
            h.update(chunk)
    return h.hexdigest()


def main(export_dir: str, baseline_json: str) -> int:
    baseline = json.loads(Path(baseline_json).read_text())
    results, bad = [], 0
    for name, golden in baseline.items():
        p = Path(export_dir) / name
        if not p.exists():
            status = "MISSING"
        else:
            status = "MATCH" if sha256(p) == golden else "DIFFERENT"
        if status != "MATCH":
            bad += 1
        results.append({"file": name, "status": status})
    record = {"checked_at": datetime.now(timezone.utc).isoformat(), "results": results}
    print(json.dumps(record, indent=2))
    return 1 if bad else 0


if __name__ == "__main__":
    if len(sys.argv) != 3:
        sys.exit("usage: logic_check.py <export_dir> <baseline.json>")
    sys.exit(main(sys.argv[1], sys.argv[2]))
```

**Output**

```text
{
  "checked_at": "2026-11-18T06:00:12.481220+00:00",
  "results": [
    {"file": "line2_plc01.project", "status": "MATCH"},
    {"file": "line2_plc02.project", "status": "DIFFERENT"}
  ]
}
```

A `DIFFERENT` status should open an investigation: it may be an authorized change not yet recorded, or an unauthorized modification.

#### Windows and Linux Host Backups

For HMIs, SCADA servers, historians, and engineering workstations:

- Keep **golden images** that include the hardened operating system, qualified patches, application software, and security tooling.
- Keep **separate data backups** (databases, projects, historian archives) so the image stays small and reusable.
- Test **bare-metal restore** and **restore to dissimilar or virtual hardware**, because original hardware may be unavailable years later.
- Preserve **licenses and activation data**, including hardware dongles, license files, and vendor entitlements.
- Image **before** and **after** major software installations or vendor updates.

**Example**

Create an image-style backup of a Linux data volume and record its hash, using standard tools. Use vendor-approved tooling for Windows HMIs.

```bash
sudo tar --xattrs --acls -czf /backup/hist01_$(date +%Y%m%d).tar.gz /var/lib/historian
sha256sum /backup/hist01_20261118.tar.gz > /backup/hist01_20261118.tar.gz.sha256
gpg --symmetric --cipher-algo AES256 /backup/hist01_20261118.tar.gz   # encrypt at rest
```

**Output**

```text
/backup/hist01_20261118.tar.gz.gpg   (encrypted archive; passphrase stored in the vault)
```

#### Network Device Configuration Backups

A lost or corrupted switch or firewall configuration can delay recovery for hours. Collect configurations automatically, store history, and alert on change.

```bash
# Pull a configuration over SSH with a key and a read-only account, then diff against the last copy
ssh -i ~/.ssh/ot_backup ot_ro@10.20.1.2 "show running-config" > sw-l2-01_$(date +%Y%m%d).cfg
diff <(grep -v '^!' sw-l2-01_prev.cfg) <(grep -v '^!' sw-l2-01_$(date +%Y%m%d).cfg) \
  && echo "No change" || echo "Configuration changed: verify against change tickets"
```

Command syntax differs between vendors and platforms.

#### Protecting Backups

| Threat to backups | Protection |
| --- | --- |
| Ransomware encrypts or deletes the repository | Offline copy and immutable (write-once) storage; separate credentials from the production domain |
| Attacker uses backup credentials to move laterally | Dedicated least-privilege service accounts; no domain-admin use; MFA for backup administration |
| Backup content tampered with before restore | Hashes and digital signatures stored separately; verify before restore |
| Sensitive data exposed (passwords, logic, topology) | Encryption at rest and in transit; strict access control; secure key storage |
| Physical theft or loss of media | Encrypted media, controlled storage, chain of custody |
| Single site disaster | Off-site or alternate-site copy |
| Backup server compromised via its own vulnerabilities | Harden and patch the backup platform; segment it in the DMZ or a dedicated management zone |
| Silent corruption (bit rot) | Periodic integrity verification and restore tests |

**Key Points**

- Keep at least one copy that cannot be modified or reached through the production network or domain credentials.
- Treat the backup system as a high-value target. In many incidents the attacker reaches it before triggering destructive actions.
- Keep the **decryption keys** for backups safe and separate. An encrypted backup with a lost key cannot be restored.

### Part II: Recovery

#### Recovery Objectives and Prioritization

Recovery planning starts with consequence analysis. Not every asset needs the same speed of restoration.

| Tier | Typical assets | Example RTO (illustrative) | Notes |
| --- | --- | --- | --- |
| Tier 0 | Safety instrumented systems, emergency shutdown | Immediate safe state; restoration only through safety management of change | Never restored casually; functional safety review required |
| Tier 1 | Controllers for critical processes, HMIs needed for safe operation | Hours | Manual or local operation may bridge the gap |
| Tier 2 | SCADA servers, historians, remote access | Hours to a day | Visibility and reporting |
| Tier 3 | MES connectors, engineering workstations, reporting servers | Days | Business and engineering functions |

The values are illustrative and must come from a business impact analysis (BIA) [Inference: RTO values are organization-specific].

An approximate expression for restoration time of an asset is:

$$T_{restore} = T_{detect} + T_{decide} + T_{prepare} + T_{transfer} + T_{validate}$$

The objective is $T_{restore} \le RTO$. Many plants discover that $T_{prepare}$ (finding media, licenses, software versions, and qualified staff) and $T_{validate}$ dominate, not the data transfer time. Prepared documentation, staged media, and rehearsals reduce these terms.

#### Recovery Principles

1. **Safety first.** Confirm with operations and safety that the process is in a safe state before restoring or restarting anything.
2. **Restore from known-good sources.** Prefer verified golden images and baselines taken before the compromise window. Compromise windows are often longer than the time of detection.
3. **Eradicate before reconnecting.** Restoring onto a still-compromised network or with still-valid attacker credentials leads to reinfection.
4. **Rebuild rather than clean** where trust is uncertain, especially for hosts with attacker persistence.
5. **Rotate credentials and keys** that the attacker could have accessed, including service accounts, certificates, PSKs, and VPN credentials.
6. **Restore in dependency order** (see below).
7. **Validate before returning to production**, including logic comparison, communications, and process checks.
8. **Return in stages.** Bring one area up, monitor, and then proceed.

#### Dependency Order for Restoration

```mermaid
flowchart TD
    A["1. Safe state confirmed by operations and safety"] --> B["2. Network foundation: switches, firewalls, time source, DNS"]
    B --> C["3. Identity and PKI: domain or local accounts, CA, credentials rotated"]
    C --> D["4. Security tooling: monitoring sensors, logging"]
    D --> E["5. Servers: SCADA, historian, OPC, backup server"]
    E --> F["6. Engineering workstations and tools"]
    F --> G["7. Controllers: verify or reload logic and configuration"]
    G --> H["8. HMIs and operator interfaces"]
    H --> I["9. Functional validation and staged return to production"]
    I --> J["10. Heightened monitoring and post-incident review"]
```

#### Controller Recovery Procedure

This procedure applies when a controller is suspected to be modified, has failed, or has been replaced. Specific steps follow the vendor's documented procedure.

1. **Confirm authorization and the safe state.** Obtain approval through the emergency management-of-change process. Place the process in a safe state or move to manual or redundant operation.
2. **Preserve evidence.** Before overwriting, upload and save the controller's current program, configuration, and diagnostics buffer to a separate, protected location. Record the mode switch position, firmware version, and timestamps. Do this unless safety or process needs make it impossible.
3. **Isolate the controller as needed.** Restrict network access to the controller, for example, allowing only the recovery workstation.
4. **Verify the recovery source.** Check hashes and signatures of the golden project and firmware, and confirm that they match the version approved for the controller model.
5. **Validate or reflash firmware.** If firmware integrity is in doubt, reload firmware from a vendor-verified package using the vendor procedure. Some devices may require hardware replacement when firmware cannot be trusted [Inference: depends on the platform's secure boot and update capabilities].
6. **Reload program and configuration.** Download the golden project, hardware configuration, and settings. Reapply access-protection and security settings, and rotate any credentials or certificates.
7. **Compare online to offline.** Use the engineering tool's comparison function to confirm that the running logic matches the baseline.
8. **Test functions** with the process isolated or in a test mode where possible: I/O checks, interlocks, alarms, communication with HMI and SCADA, redundancy and failover.
9. **Return to operation** following the operations procedure and monitor closely.
10. **Document** the actions, versions, and evidence, and update baselines and records.

```mermaid
flowchart TD
    S["Controller suspected altered or failed"] --> A["Confirm safe state and emergency MOC"]
    A --> B["Capture evidence: current program, config, diagnostics"]
    B --> C["Restrict network access to controller"]
    C --> D["Verify hashes and signatures of golden project and firmware"]
    D --> E{"Firmware trusted?"}
    E -->|No| F["Reflash from vendor-verified package or replace hardware"]
    E -->|Yes| G["Reload golden program and configuration"]
    F --> G
    G --> H["Compare online logic to offline baseline"]
    H -->|Mismatch| G
    H -->|Match| I["Functional and I/O tests"]
    I --> J["Return to service with monitoring"]
    J --> K["Update records and baselines"]
```

#### Host Recovery Procedure (HMI, SCADA, Historian, EWS)

1. Isolate the affected host from the network, preserving it if forensics are needed. Powering off can destroy volatile evidence, so decide with the IR lead.
2. Capture a forensic image and, where practical, memory.
3. Rebuild from the golden image or a clean installation. Do not restore an infected system from its own backup unless the backup predates the compromise and has been verified.
4. Apply qualified patches and hardening baselines.
5. Restore data and project files from verified backups, and scan them with approved tools before use.
6. Reset local and service account credentials, and re-enroll certificates.
7. Reconnect to a restricted network segment first and verify behavior with monitoring.
8. Return to the production network after validation.

#### Operating During Recovery

When SCADA, HMI, or historian systems are unavailable, the plant may continue under:

- **Local or manual operation** using field instruments and local control panels.
- **Autonomous controller operation** where PLCs continue running logic without supervisory systems (only if it is safe and verified).
- **Paper-based logging** and manual readings.
- **Reduced-rate production** or a controlled shutdown.

Manual operation procedures need to be written, trained, and rehearsed before an incident, including thresholds for when to shut down. Loss of view is itself a risk, so define a decision criterion such as the maximum time the process may run without visibility.

#### Validation Before Return to Production

| Check | Evidence |
| --- | --- |
| Logic integrity | Online-to-offline comparison shows no differences; hash matches golden baseline |
| Firmware and software versions | Match the approved inventory |
| Configuration | Network settings, access protection, and security settings restored |
| I/O and interlocks | Verified through point checks or loop tests as the process allows |
| Communications | Industrial protocols, redundancy links, and time synchronization operating |
| Alarms and trends | Alarm configuration and historian collection correct |
| Security | Credentials rotated, hardening applied, monitoring active, no unexpected connections |
| Operations sign-off | Operations and, where relevant, safety approve return to service |

#### Recovery Testing and Exercises

| Test | Description | Frequency (example) |
| --- | --- | --- |
| Backup verification | Hash check and open test of backup files | Every backup cycle |
| Controller restore test | Restore a backup to a test bench controller of the same model and firmware | At least annually, and after major changes |
| Host restore test | Rebuild an HMI or server from a golden image in a lab or virtual environment | At least annually |
| Tabletop exercise | Scenario discussion among operations, controls, IT, security, safety, and management | At least annually |
| Functional exercise | Simulated incident with real tools and procedures in a controlled setting | Periodic |
| Full-scale or live test | Actual restoration with the process in a safe state, usually during an outage | Rare; planned carefully |

Measure results against RTO and RPO and record gaps:

$$\text{Restore Success Rate} = \frac{N_{\text{successful restores}}}{N_{\text{restore tests}}} \times 100\%$$

### Part III: Incident Response

#### Frameworks and Standards

| Source | Relevance |
| --- | --- |
| NIST SP 800-61 Rev. 3 | Incident response recommendations, integrated with the NIST Cybersecurity Framework 2.0 functions |
| NIST SP 800-82 Rev. 3 | OT-specific incident handling considerations |
| NIST SP 800-34 | Contingency planning |
| IEC 62443-2-1 | Asset owner security program, including incident response and recovery planning |
| IEC 62443-3-3 | FR 6 (Timely response to events) and FR 7 (Resource availability), including SR 7.3 Control system backup and SR 7.4 Control system recovery and reconstitution |
| IEC 62443-4-2 | Component requirements for backup, recovery, and logging |
| SANS PICERL model | Preparation, Identification, Containment, Eradication, Recovery, Lessons learned |
| SANS ICS612 / ICS incident response lifecycle | Adaptation of IR for control systems |
| NERC CIP-008 | Incident reporting and response planning for the bulk electric system |
| CISA, FBI, and sector guidance | Alerts, advisories, and reporting channels |
| NIS2 (EU) | Staged incident notification obligations for covered entities; verify current timelines |
| ISO/IEC 27035 | Information security incident management |
| MITRE ATT&CK for ICS | Technique vocabulary for analysis and reporting |

#### Incident Response Lifecycle

```mermaid
flowchart LR
    A["Preparation"] --> B["Detection and analysis"]
    B --> C["Containment"]
    C --> D["Eradication"]
    D --> E["Recovery"]
    E --> F["Post-incident review"]
    F -->|"Lessons, updated plans, new detections"| A
    B -.->|"New findings"| B
    C -.->|"Scope grows"| B
```

#### Phase 1: Preparation

Preparation produces most of the response capability.

| Element | Content |
| --- | --- |
| Policy and authority | Written IR policy, defined authority to take actions such as isolating a zone, and approval paths for shutdown decisions |
| Team and roles | Named incident commander, OT lead, IT lead, safety representative, operations representative, communications lead, legal and compliance, vendor contacts |
| Contact lists | 24-hour contacts for internal staff, vendors, integrators, regulators, national CERT, ISAC, insurers, and law enforcement, available offline |
| Asset inventory and network maps | Current, offline-accessible inventory and communication matrix |
| Monitoring and logging | Passive monitoring, centralized logs, synchronized time, adequate retention |
| Playbooks | Procedures for likely scenarios, tested in exercises |
| Tools and jump kit | Clean laptops, packet capture tools, write blockers, vetted USB media, cables, spare controllers and switches, console cables |
| Backups and golden images | Verified, offline, and tested |
| Manual operations procedures | Documented and rehearsed |
| Communication plan | Internal escalation, external notification, out-of-band channels that do not rely on compromised systems |
| Training and exercises | Cross-functional tabletop and technical exercises |
| Legal and regulatory mapping | Notification obligations and evidence handling requirements |

**Example**

A response team roster excerpt (structure is illustrative):

```yaml
incident_response_team:
  incident_commander:
    primary: "Plant Manager"
    backup: "Operations Director"
  ot_security_lead:
    primary: "OT Security Engineer"
    contact: "+00-000-000-0001"
  controls_lead:
    primary: "Controls Engineering Lead"
  safety_representative:
    primary: "Process Safety Engineer"
    authority: "Can veto restart"
  it_lead:
    primary: "IT Security Manager"
  communications:
    primary: "Corporate Communications"
  external:
    vendor_support: "Controller vendor 24x7 line"
    national_cert: "Country CERT"
    isac: "Sector ISAC"
escalation_thresholds:
  - "Any unauthorized change to a safety controller: immediate escalation to incident commander"
  - "Suspected ransomware on SCADA servers: convene IR team within 30 minutes"
```

#### Phase 2: Detection and Analysis

Sources of detection include passive network monitoring alerts, controller diagnostics, antivirus or application allow-listing events, operator observations (unexpected behavior, unusual alarms), logic integrity check failures, and external notifications.

**Initial triage questions**

1. What was observed, where, and when?
2. Is there any immediate threat to safety or the environment?
3. Which assets, zones, and processes are affected or potentially affected?
4. Is the event cyber, an operational fault, or both? Do not assume the cause.
5. Is the activity ongoing?
6. Is there a matching approved change or maintenance activity?

Process anomalies and cyber events can coincide, so include operations and controls engineers in analysis. A pump trip may be a mechanical fault, a configuration mistake, or an attack. Keeping the question open avoids premature conclusions.

**Severity classification (illustrative)**

| Level | Criteria | Example |
| --- | --- | --- |
| Critical | Actual or imminent threat to safety, environment, or critical production; safety system involvement | Unauthorized change to a safety controller, active manipulation of setpoints |
| High | Confirmed compromise of OT assets without immediate physical impact | Malware on SCADA servers, unauthorized logic download |
| Medium | Suspicious activity or policy violation with potential for escalation | Unexpected scan of the control VLAN, rogue device |
| Low | Minor policy deviation or contained event | Failed login attempts blocked by policy |

**Analysis activities**

- Correlate alerts, logs, and packet captures to build a timeline.
- Establish scope: which hosts, accounts, controllers, and conduits are involved.
- Identify the entry point and the attacker's path (for example, IT to DMZ to OT).
- Compare controller logic and configuration against golden baselines.
- Map observed behavior to ATT&CK for ICS techniques.
- Preserve evidence with a documented chain of custody.

**Example**

Extract the timeline of write and control commands to a controller from a capture using `tshark` (field names depend on the dissector available and the protocol):

```bash
tshark -r incident_capture.pcapng -Y "ip.dst==10.20.40.11 && tcp.port==502" \
  -T fields -e frame.time -e ip.src -e mbtcp.func_code | \
  awk '$NF==5 || $NF==6 || $NF==15 || $NF==16' | head -20
```

**Output**

```text
Nov 18, 2026 09:42:11.304 +00  10.20.30.99  6
Nov 18, 2026 09:42:11.811 +00  10.20.30.99  6
Nov 18, 2026 09:42:12.204 +00  10.20.30.99  16
```

Hash the evidence file and record it:

```bash
sha256sum incident_capture.pcapng | tee -a /evidence/INC-2026-017/manifest.sha256
```

**Key Points**

- Analysts should work from **copies** of evidence and keep originals unmodified.
- Controllers rarely allow memory acquisition. Evidence about controller state comes from network traffic, diagnostic buffers, logic uploads, and logs from engineering software and servers.
- Avoid actively scanning or probing suspected controllers during an incident unless the risk has been weighed, because it may disrupt the process.

#### Phase 3: Containment

Containment limits the spread and impact, but OT containment actions can themselves cause outages. Decisions must involve operations and safety.

| Strategy | Description | Process consideration |
| --- | --- | --- |
| Network isolation of a zone | Disable or restrict conduits, block firewall rules, disconnect the IT-OT link | Often the first and safest step if the process can run locally; verify that safety and control functions do not depend on the isolated link |
| Disconnect remote access | Disable VPN, jump host, and vendor connections | Low process impact; do this early when remote access is suspected |
| Host isolation | Remove an infected host from the network (disable switch port, quarantine VLAN) | Confirm that the host is not required for safe operation |
| Account containment | Disable or reset compromised accounts, revoke certificates, rotate keys | Coordinate to avoid locking out legitimate operators during an emergency |
| Controller protection | Restrict controller access to a single trusted workstation, set the mode switch to RUN where appropriate, enable access protection | Changing controller mode is a process-impacting action |
| Selective blocking | Block specific IPs, ports, or protocol function codes at industrial firewalls | Test rule impact on legitimate traffic |
| Switch to manual or island mode | Operate locally with reduced automation | Requires prepared procedures |
| Controlled shutdown | Bring the process to a safe state | Last resort when safety cannot be assured; follows the shutdown procedure |

```mermaid
flowchart TD
    A["Incident confirmed or strongly suspected"] --> B{"Immediate safety or environmental risk?"}
    B -->|Yes| C["Safe-state action by operations: manual operation or controlled shutdown"]
    B -->|No| D{"Can the affected zone run safely in isolation?"}
    C --> D
    D -->|Yes| E["Isolate at the conduit: block IT-OT, remote access, affected VLANs"]
    D -->|No| F["Apply selective blocking and heightened monitoring"]
    E --> G["Contain accounts and hosts"]
    F --> G
    G --> H["Preserve evidence before changes where possible"]
    H --> I["Reassess scope; repeat if new systems are found"]
```

**Example**

Emergency firewall rules that block a suspected source and sever a conduit, plus preserve a log of what was dropped (adapt to the actual firewall platform):

```bash
# Block the suspected host everywhere, log first for evidence
iptables -I FORWARD 1 -s 10.20.30.99 -j LOG --log-prefix "IR-BLOCK-SRC: "
iptables -I FORWARD 2 -s 10.20.30.99 -j DROP

# Sever the IT-to-OT conduit except for monitoring traffic to the sensor
iptables -I FORWARD 3 -s 10.10.0.0/16 -d 10.20.0.0/16 -j LOG --log-prefix "IR-CONDUIT-DROP: "
iptables -I FORWARD 4 -s 10.10.0.0/16 -d 10.20.0.0/16 ! -d 10.20.5.50 -j DROP
```

Rule order, logging impact, and platform syntax vary, so rehearse changes on a test firewall.

#### Phase 4: Eradication

Eradication removes the attacker's presence and the conditions that enabled the incident.

- Remove malware, backdoor accounts, scheduled tasks, services, and persistence mechanisms.
- Rebuild compromised hosts from golden images.
- Reload verified controller logic and firmware where integrity is in doubt.
- Rotate credentials, tokens, certificates, PSKs, and VPN keys.
- Close the entry vector: patch or mitigate the exploited vulnerability, tighten remote access, correct firewall rules, remove unauthorized devices.
- Scan for related indicators across the environment, including IT, DMZ, and OT.
- Confirm eradication with monitoring and independent validation rather than assuming it.

#### Phase 5: Recovery

Follow the recovery principles and dependency order in Part II. Additional incident-specific steps:

- Restore from backups that predate the compromise and are verified clean.
- Reconnect systems in stages while monitoring closely for recurrence.
- Keep enhanced detection (extra rules, longer packet retention) in place for an agreed period.
- Obtain explicit approval from operations and safety before restart.

#### Phase 6: Post-Incident Review

Conduct a blameless review within a defined time after recovery, typically within days to a few weeks.

| Review topic | Questions |
| --- | --- |
| Timeline | What happened, and when was it detected relative to the start? |
| Detection | Which controls worked, and which did not? Were there missed indicators? |
| Response | Were decisions timely? Were roles and authority clear? |
| Containment impact | Did containment actions cause avoidable process impact? |
| Recovery | Did backups and procedures work? How did actual time compare with RTO and RPO? |
| Root cause | What conditions enabled the incident (technical, process, or organizational)? |
| Improvements | Which controls, playbooks, training, and investments are needed? |
| Reporting | Were regulatory and stakeholder notifications completed on time? |

Capture actions with owners and due dates, and feed lessons into risk assessments, monitoring content, and the next exercise.

$$\text{MTTD} = \frac{1}{n}\sum_{i=1}^{n}(t_{detect,i} - t_{start,i}), \qquad \text{MTTR} = \frac{1}{n}\sum_{i=1}^{n}(t_{recover,i} - t_{detect,i})$$

The true start time of an intrusion is often established only after investigation, so report how it was estimated.

### Incident Playbooks

#### Playbook: Ransomware on SCADA or HMI Hosts

| Step | Action |
| --- | --- |
| 1 | Notify operations and safety; confirm that PLCs are running safely under local control |
| 2 | Isolate affected hosts and sever the IT-OT conduit if the encryption spread is ongoing |
| 3 | Disable remote access and suspect accounts; preserve logs |
| 4 | Identify the ransomware variant and entry vector with the IR team and external specialists |
| 5 | Verify the integrity of controller logic against baselines, because ransomware actors may also touch OT assets |
| 6 | Rebuild hosts from golden images; restore data from verified offline backups |
| 7 | Rotate all credentials the hosts used, including service accounts and certificates |
| 8 | Reconnect in stages with monitoring, then return to supervisory operation |
| 9 | Notify regulators and stakeholders per obligations; review lessons learned |

#### Playbook: Unauthorized PLC Logic or Configuration Change

| Step | Action |
| --- | --- |
| 1 | Confirm the alert: check change tickets and ask the maintenance team whether the change was authorized |
| 2 | Notify operations and safety; assess process risk |
| 3 | Preserve evidence: upload the current logic, record diagnostics, collect network captures around the event time |
| 4 | Identify the source host and account, and isolate the source |
| 5 | Compare the controller's logic with the golden baseline to determine what changed |
| 6 | If malicious, restore the golden logic following the controller recovery procedure |
| 7 | Review other controllers touched by the same source; sweep all baselines |
| 8 | Rotate engineering credentials, and rebuild the engineering workstation if it is compromised |
| 9 | Close the access path; increase monitoring of engineering protocol sessions |

#### Playbook: Compromised Remote Access or Vendor Connection

| Step | Action |
| --- | --- |
| 1 | Disable the suspect account and session; terminate active connections at the jump host |
| 2 | Review session recordings and logs to determine what the remote user accessed or changed |
| 3 | Check whether the remote user bypassed the jump host to reach controllers directly |
| 4 | Verify logic and configuration integrity on reachable controllers |
| 5 | Rotate credentials and tokens, require MFA re-enrollment |
| 6 | Notify the vendor and require their own investigation |
| 7 | Reinstate access only with strengthened controls |

#### Playbook: Suspected Safety System Tampering

| Step | Action |
| --- | --- |
| 1 | Treat as critical. Notify the safety engineer and incident commander immediately |
| 2 | Move the process to a safe state per the safety procedure, since the safety function may be compromised |
| 3 | Check the physical mode key switch position and verify the safety program signature and checksum against the validated baseline |
| 4 | Isolate the safety zone network from all other zones |
| 5 | Capture evidence; engage the vendor and national CERT |
| 6 | Restore only through the functional safety lifecycle, with full validation and independent sign-off |
| 7 | Restart only after the safety engineer approves |

#### Playbook: Loss of View or Visibility

| Step | Action |
| --- | --- |
| 1 | Switch to manual or local operation based on the loss-of-view procedure |
| 2 | Determine whether the cause is cyber, network, or equipment related |
| 3 | If cyber, apply the relevant playbook, and keep field operators in contact by radio or phone |
| 4 | Restore the supervisory layer in dependency order |
| 5 | Reconcile data gaps in the historian and record the outage |

### Evidence Handling and Forensics in OT

| Source | Method | Caution |
| --- | --- | --- |
| Network traffic | Packet capture from TAP or SPAN; stored captures | Preserve original captures, keep hashes, and synchronize time |
| Controller logic and configuration | Upload through engineering software, saved to protected storage | The upload itself may load the controller; consider before doing it on a stressed process |
| Controller diagnostics and event buffers | Read through the engineering tool | Buffers can overwrite, so capture early |
| Windows and Linux hosts | Disk images, memory capture, event logs | Volatile data is lost on power-off |
| Network devices | Configuration, logs, MAC and ARP tables | State may be lost on reboot |
| Firewall and VPN logs | Export to evidence store | Confirm time zone and clock accuracy |
| Physical evidence | Photographs of cabinets, key switch positions, connected devices | Document before changes |

**Chain of custody record (example)**

```yaml
evidence_item:
  id: "INC-2026-017-E003"
  description: "PCAP from sensor B, 2026-11-18 09:30-10:30 UTC"
  collected_by: "OT Security Engineer"
  collected_at: "2026-11-18T10:45:00Z"
  sha256: "9f2c4a7e1d...b81a"
  storage_location: "WORM evidence store, case INC-2026-017"
  transfers:
    - {from: "OT Security Engineer", to: "Forensics Lead", at: "2026-11-18T14:10:00Z"}
```

Time synchronization is fundamental to evidence quality. Without consistent time across sensors, servers, firewalls, and controllers, timeline reconstruction becomes unreliable.

### Communication and Coordination

| Audience | Content and timing |
| --- | --- |
| Incident team | Continuous situation updates through an out-of-band channel (phones, radios, or a clean system) |
| Operations and shift supervisors | Immediate: what to watch, what actions to take or avoid |
| Executive leadership | Early and at regular intervals: impact, decisions needed, expected timeline |
| Vendors and integrators | As needed for technical support; share indicators carefully |
| Regulators and authorities | Per regulatory timelines (verify current requirements: for example, NIS2 early warning and notification stages, NERC CIP-008 reporting, and national critical infrastructure rules) |
| Customers and partners | Based on contractual and legal obligations, coordinated with legal and communications |
| Insurers | Per policy conditions |
| Employees and the public | Through designated communications staff |

Assume the attacker may read email and chat on compromised systems. Use out-of-band communication for sensitive coordination, and avoid discussing containment plans on potentially monitored channels.

### Integrating with Other Security Controls

| Control | Contribution to backup, recovery, and response |
| --- | --- |
| Asset inventory | Identifies what needs backup and what is affected during an incident |
| Network segmentation | Provides isolation points for containment and limits blast radius |
| OT network monitoring | Detects incidents and supplies packet evidence |
| Patch and vulnerability management | Reduces the likelihood of recurrence and supports eradication |
| Secure remote access | Provides a single point to cut off external access, with recorded sessions |
| Secure protocols and PKI | Limits attacker command capability; certificates must be recoverable and revocable |
| Application allow-listing and hardening | Reduces malware execution and speeds host rebuild from hardened images |
| Management of change | Distinguishes authorized from unauthorized changes and keeps baselines current |
| Time synchronization | Enables reliable timelines |
| Supplier agreements | Define vendor response times, spare parts, and emergency support |

### Spares and Hardware Readiness

Recovery often fails because replacement hardware is unavailable or incompatible.

- Maintain **critical spares** (CPUs, communication modules, power supplies, switches), with documented firmware versions.
- Keep a **qualified spare controller loaded with the current firmware** where practical, to shorten replacement time.
- Track **end-of-life** products and plan replacements, since obsolete parts may be unavailable during an incident.
- Store **installation media, licenses, and engineering software** offline, including old versions required by legacy controllers.
- Keep **console cables, adapters, and programming interfaces** in the jump kit, since legacy ports may need unusual connectors.

### Cyber Insurance, Legal, and Regulatory Considerations

- Review insurance policy conditions, which can specify required security controls, notification windows, and approved response vendors.
- Involve legal counsel early. Evidence handling, privilege, and notification obligations can affect how investigation proceeds.
- Map reporting obligations by jurisdiction and sector, including critical infrastructure rules, privacy laws if personal data is involved, and contractual duties. Requirements change, so verify the current text [Unverified: obligations and timelines vary by jurisdiction and are updated frequently].
- Consider coordinated disclosure and information sharing through sector ISACs, CERTs, and government agencies.

### Metrics and Reporting

| Metric | Description |
| --- | --- |
| Backup coverage | Share of in-scope assets with a current, verified backup |
| Backup age | Time since the last verified backup for each asset class, compared with RPO |
| Restore test success rate | Share of restore tests that meet requirements |
| Measured recovery time | Actual recovery time from tests and incidents compared with RTO |
| Offline or immutable copy coverage | Share of backups with at least one copy that is isolated or immutable |
| Logic drift rate | Controllers whose running logic differs from the golden baseline |
| MTTD and MTTR | Average detection and recovery times |
| Playbook coverage | Share of likely scenarios with a tested playbook |
| Exercise frequency and findings | Count of exercises and closure rate of actions |
| Open post-incident actions | Number and age of unresolved lessons-learned items |
| Spare availability | Share of critical hardware classes with qualified spares |

$$\text{Backup Coverage} = \frac{N_{\text{assets with verified current backup}}}{N_{\text{in-scope assets}}} \times 100\%$$

The measure depends on a complete asset inventory and may overstate coverage if the inventory is incomplete.

### Implementation Roadmap

**Phase 1: Foundation**

1. Complete the asset inventory and classify assets by consequence.
2. Conduct a business impact analysis to set RTO and RPO per tier.
3. Define the IR policy, team, roles, and authority.

**Phase 2: Backup capability**

1. Establish backup collection for controllers, hosts, and network devices.
2. Build golden images and golden configurations, and record hashes.
3. Implement offline and immutable copies, and secure the backup infrastructure.

**Phase 3: Response capability**

1. Write playbooks for the highest-risk scenarios.
2. Build the jump kit, contact lists, and out-of-band communications.
3. Document manual operation procedures with operations staff.

**Phase 4: Validate**

1. Perform controller and host restore tests on a bench or lab.
2. Run a tabletop exercise, then a functional exercise.
3. Measure results against RTO and RPO and fix gaps.

**Phase 5: Operate and improve**

1. Automate backups and integrity checks, and alert on drift.
2. Review and update playbooks after incidents, exercises, and plant changes.
3. Refresh contacts, spares, and training on a defined schedule.

### Common Pitfalls and Best Practices

**Pitfalls**

- Backups that have never been restore-tested
- Backups reachable with production domain credentials, allowing ransomware to destroy them
- No offline or immutable copy
- Backing up controller programs only once, at commissioning, so restored logic is outdated
- Missing firmware, license, or engineering software versions needed to reload a controller
- Restoring onto a network that is still compromised, causing reinfection
- Restoring from a backup taken after the compromise began
- Treating an incident as purely IT, without operations, controls, and safety input
- Isolating networks without confirming that the process can run safely in that state
- Overwriting evidence by restoring or rebooting before capturing it
- Running active scans or uploads against stressed controllers during an incident without assessing risk
- Playbooks stored only on systems that the incident makes unavailable
- No manual operating procedures, or procedures that have never been rehearsed
- Restoring safety systems outside the functional safety lifecycle
- Failing to rotate credentials and certificates after recovery

**Best Practices**

- Apply the 3-2-1-1-0 approach and keep at least one offline or immutable copy
- Back up at every approved change, and verify running logic against baselines regularly
- Store golden images, firmware, installers, and licenses with hashes and matched versions
- Use dedicated, least-privilege, MFA-protected backup administration separate from the production domain
- Derive RTO and RPO from a business impact analysis, and measure real recovery times
- Rehearse restores and incident scenarios with operations, controls, IT, security, and safety together
- Keep printed or offline copies of playbooks, contacts, and network diagrams
- Pre-define who can authorize isolation and shutdown decisions
- Preserve evidence before remediation, and maintain a chain of custody
- Rebuild from known-good sources, rotate credentials, and verify eradication before reconnecting
- Return to production in stages, with safety and operations approval and heightened monitoring
- Hold blameless post-incident reviews and track actions to closure
- Validate all procedures against vendor documentation and lab results, since behavior differs by product, firmware, and process

**Conclusion**

Backup, recovery, and incident response form the last and most dependable layer of industrial defense: they determine how quickly and safely a plant returns to normal when prevention fails. Effective programs protect verified, tamper-evident, and isolated backups of controller logic, host images, and configurations; define recovery objectives from consequence analysis; and rehearse restoration in the lab. Incident response adds clear authority, cross-functional roles, OT-aware containment that respects safety and process constraints, careful evidence handling, and staged, validated recovery followed by honest lessons-learned reviews. Because controller capabilities, tooling, regulatory duties, and process risks vary widely, every procedure should be validated against vendor documentation, tested on representative hardware, and updated as the plant and threat landscape change.

**Related Topics**

- Business Impact Analysis and Recovery Objectives for ICS
- PLC Program Version Control and Change Detection
- Asset Inventory and Network Discovery
- OT Network Monitoring and Intrusion Detection
- Network Segmentation with Zones and Conduits
- Secure Remote Access for Industrial Systems
- Industrial Digital Forensics
- Ransomware Resilience for Operational Technology
- Functional Safety and Cybersecurity Integration
- Tabletop and Purple Team Exercises for OT
- Cyber Insurance and Regulatory Reporting for Critical Infrastructure
- IEC 62443 Framework