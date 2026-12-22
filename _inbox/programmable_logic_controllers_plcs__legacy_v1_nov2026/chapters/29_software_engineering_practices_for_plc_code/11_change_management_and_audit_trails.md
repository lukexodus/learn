## Change Management and Audit Trails


### Overview

**Change management** is the controlled process of requesting, assessing, approving, implementing, verifying, and recording modifications to PLC software, configuration, and related assets. An **audit trail** is the chronological, tamper-resistant record that answers who changed what, when, where, why, and under whose authority.

PLC changes are different from ordinary IT changes because a faulty modification can:

- Damage equipment or product.
- Injure personnel.
- Violate environmental or regulatory limits.
- Halt production.

A disciplined change process and a trustworthy audit trail protect against all of these, and they are the evidence regulators and auditors ask for after an incident.

**Key Points**

- Every modification to logic, parameters, I/O configuration, firmware, network settings, or safety functions is a *change* and needs a record.
- The goal is that the code running in the controller always matches an approved, versioned baseline.
- Audit trails must be attributable (a named individual), time-stamped, complete, and protected from alteration.
- Process, tooling, and access control work together. Tools alone do not create compliance.
- Controls should be proportional to risk. A safety-instrumented-function change deserves far more rigor than a comment edit.

---

### Core Concepts and Terminology

| Term | Definition |
| --- | --- |
| **Configuration Item (CI)** | Any asset under change control: PLC program, hardware configuration, HMI project, drive parameters, safety program, network configuration, firmware, recipes. |
| **Baseline** | A formally approved, versioned snapshot of CIs that serves as the reference for future changes and for drift detection. |
| **Change Request (CR)** | A formal proposal describing what will change, why, and its expected impact. |
| **Change Advisory Board (CAB) / Change Authority** | The role or group that approves changes according to their risk class. |
| **Management of Change (MOC)** | The term used in process safety (e.g., OSHA PSM) for the controlled handling of changes that can affect process safety. |
| **Drift** | A difference between the program running in the controller and the approved baseline. |
| **Audit Trail** | A secure, time-ordered record of events (changes, access, approvals) that supports reconstruction of what happened. |
| **Non-repudiation** | Assurance that an actor cannot plausibly deny having performed an action. |
| **Golden Image / Known-Good Backup** | A verified backup of a controller and its project that is trusted for recovery. |
| **Traceability** | The ability to link a requirement to its change request, code revision, test evidence, and deployment record. |

---

### Regulatory and Standards Landscape

Applicable obligations depend on industry, jurisdiction, and plant risk profile. Confirm requirements with your quality, safety, and compliance functions.

| Source | Relevance to PLC change management and audit trails |
| --- | --- |
| **OSHA 29 CFR 1910.119(l)** | Management of Change for processes covered by Process Safety Management. |
| **IEC 61511 / IEC 61508** | Require controlled modification procedures with impact analysis and re-verification for safety instrumented systems and safety-related software. |
| **21 CFR Part 11 (FDA)** | Requires secure, computer-generated, time-stamped audit trails for creating, modifying, or deleting electronic records. Recorded changes must not obscure previously recorded information. |
| **EU GMP Annex 11** | Sections on audit trails and on change and configuration management for computerized systems. |
| **ISO/IEC 27001:2022, Annex A 8.32** | Change management for information processing facilities. |
| **NIST SP 800-53 (CM and AU families)** | Configuration change control (e.g., CM-3, CM-5) and audit record generation and protection (e.g., AU-2, AU-3, AU-9, AU-12). |
| **NIST SP 800-82** | Guidance for securing industrial control systems, including configuration and change control. |
| **IEC 62443-3-3** | System requirements for auditable events, audit storage, timestamps, and non-repudiation. |
| **NERC CIP-010** | Baseline configuration and change management for applicable bulk electric system cyber assets. |

**ALCOA+ data integrity principles** are widely used to judge audit-trail quality. Records must be Attributable, Legible, Contemporaneous, Original, and Accurate, and also Complete, Consistent, Enduring, and Available.

---

### Change Classification

Classifying a change drives the approval path, testing depth, and documentation level. The categories below are typical. Thresholds and names vary by organization.

| Class | Description | Approval | Testing expectation | Example |
| --- | --- | --- | --- | --- |
| **Standard (pre-approved)** | Low-risk, repeatable, well-understood procedure | Pre-authorized template; peer check | Procedure-defined checks | Adding a spare I/O tag with no logic use |
| **Minor** | Limited scope, no safety or process-critical effect | Supervisor or control engineer | Simulation or bench test, functional check | Alarm text correction, HMI label |
| **Normal / Major** | Alters control logic, sequences, interlocks, or interfaces | CAB with operations and maintenance input | Full test plan, regression test, documented evidence | New batch phase, PID algorithm modification |
| **Safety-related / Regulated** | Touches safety functions, GxP-validated logic, or regulatory-critical data | CAB plus functional safety or QA authority | Independent verification, re-validation, safety signature update | Changing a SIL-rated interlock trip setpoint |
| **Emergency** | Needed immediately to restore safe or stable operation | Designated emergency authority (often verbal) | Minimal pre-test, then mandatory retrospective review | Failed sensor requires temporary logic workaround |

An emergency change is not an exemption from documentation. It means documentation and approval are completed immediately afterward, typically within a short, policy-defined window.

---

### Change Management Lifecycle

```mermaid
flowchart TD
    A["Change Request Raised"] --> B["Triage and Classification"]
    B --> C["Impact and Risk Assessment"]
    C --> D{"Approved by Change Authority?"}
    D -- "Rejected" --> Z["Closed: Rejected"]
    D -- "Approved" --> E["Develop in Isolated Branch"]
    E --> F["Peer Review"]
    F --> G["Simulation and Bench Test"]
    G --> H["Pre-Deployment Backup"]
    H --> I["Deploy in Approved Window"]
    I --> J["Post-Change Verification"]
    J --> K{"Verified?"}
    K -- "No" --> L["Rollback to Baseline"]
    L --> M["Update Records and Audit Trail"]
    K -- "Yes" --> N["Tag New Baseline"]
    N --> M
    M --> O["Close Change Record"]
```

#### Stage Details

1. **Request.** The requester documents the problem or improvement, the affected assets, and the desired outcome.
2. **Triage and classification.** A coordinator assigns a class and a unique change ID (e.g., `CR-2026-0142`).
3. **Impact and risk assessment.** Engineers identify affected logic, I/O, interlocks, HMI and SCADA tags, historian data, safety functions, and interfaces to other systems.
4. **Approval.** The appropriate authority approves, rejects, or requests rework, and the decision and approver are recorded.
5. **Development.** Work occurs in an isolated branch or copy, never directly on the production baseline.
6. **Peer review.** A second qualified person reviews the diff, not only the final result.
7. **Testing.** Tests run against a simulator, digital twin, or bench controller where feasible.
8. **Pre-deployment backup.** A verified backup of the running controller is taken so a rollback target exists.
9. **Deployment.** The change is implemented in an approved window with operations aware and ready.
10. **Verification.** The team confirms intended behavior, compares the running program to the released version, and checks for unintended differences.
11. **Rollback or baseline.** Failed verification triggers back-out. Successful verification produces a new tagged baseline.
12. **Closure.** All evidence is attached, and the change record is closed.

---

### Change Request Content

A well-formed change request is the root of the audit trail. Typical fields:

- Unique ID, title, requester, date raised.
- Classification and priority.
- Business, safety, or quality justification.
- Affected CIs (controller names, program names, versions).
- Detailed description of the change.
- Impact assessment (safety, process, quality, cybersecurity, interfaces).
- Test plan and acceptance criteria.
- Deployment plan, downtime estimate, and rollback plan.
- Approvals with names, roles, and timestamps.
- Implementation record: who deployed, when, and which version.
- Verification results and post-implementation review.

**Example**

```yaml
change_request:
  id: CR-2026-0142
  title: "Increase Tank T-101 high-level alarm setpoint from 85% to 88%"
  classification: Normal
  requester: "j.rivera"
  raised_utc: "2026-11-03T08:12:00Z"
  justification: "Nuisance alarms during normal fill cycles; process review PR-778"
  affected_items:
    - controller: "PLC-Line3-A"
      program: "Tank_Control"
      from_version: "2.4.0"
      to_version: "2.4.1"
    - hmi_project: "Line3_HMI v5.1"
  impact_assessment:
    safety_function_affected: false
    independent_high_high_trip_unchanged: true
    interfaces: ["Historian tag T101.LAH.SP"]
    risk_rpn: 24
  test_plan: "TP-0142 (simulation + SAT alarm check at 88%)"
  rollback_plan: "Redeploy backup BKP-PLC-Line3-A-20261103T0600Z"
  approvals:
    - role: "Control Engineer"
      name: "m.chen"
      decision: "approved"
      timestamp_utc: "2026-11-04T09:30:00Z"
    - role: "Operations Manager"
      name: "a.okafor"
      decision: "approved"
      timestamp_utc: "2026-11-04T10:05:00Z"
```

---

### Impact and Risk Assessment

An impact assessment asks what else could be affected. A structured checklist reduces the chance of overlooking dependencies:

- Does the change affect any safety function, interlock, or permissive?
- Does it alter I/O mapping, scaling, or engineering units?
- Do shared data blocks, UDTs, or global tags change in size or layout? Layout changes can force a controller download that resets state or retained data (behavior varies by platform).
- Are HMI, SCADA, historian, MES, or other tag consumers affected?
- Does it change scan time, task priorities, or communication loading?
- Does it require firmware, library, or software tool version changes?
- Does it alter network configuration, IP addressing, or security settings?
- What is the failure mode if the change misbehaves, and what is the safe state?

A common quantitative aid is the **Risk Priority Number** from FMEA, where Severity ($S$), Occurrence ($O$), and Detectability ($D$) are each rated, commonly 1 to 10:

$$RPN = S \times O \times D$$

A higher $RPN$ justifies more testing, independent review, or restricted deployment windows. The thresholds that trigger extra controls are an organizational decision.

---

### Environments and Branching

Separate environments keep unverified work away from production.

| Environment | Purpose |
| --- | --- |
| **Development** | Engineers write and debug code, often on a simulator or spare controller. |
| **Test / Simulation** | Controlled verification against test cases, ideally with simulated I/O or a process model. |
| **Staging / FAT** | Integration with realistic hardware and interfaces for Factory Acceptance Testing. |
| **Production** | The running plant, changed only through approved deployments. |

A common Git branching model adapted for PLC projects:



```
main                  <- approved production baseline (protected)
 ├─ develop           <- integration of approved, tested work
 │   ├─ feature/CR-2026-0142-tank-alarm
 │   └─ feature/CR-2026-0150-new-recipe-phase
 ├─ release/2.4.x     <- release candidates under verification
 └─ hotfix/CR-2026-0161-emergency-valve-fix
```

Branch protection should require at least one reviewer who is not the author, and tags on `main` should identify every deployed baseline.

---

### Version Control and Baselines

#### Version Numbering

A semantic scheme communicates change significance:

- **MAJOR**: changes to safety logic, process sequence, or other changes requiring full revalidation.
- **MINOR**: backward-compatible functional additions.
- **PATCH**: bug fixes or parameter corrections with limited scope.

Example: `Line3-Control v2.4.1`.

#### What Belongs in a Release Package

- Project source or archive (native format and, where available, a text export such as PLCopen XML or structured text files).
- Hardware and network configuration.
- Firmware and library versions.
- HMI or SCADA project and tag database.
- Drive, instrument, and field-device parameter sets.
- Safety program signature or checksum.
- Release notes with CR references.
- Test evidence and sign-offs.
- Hash manifest of all files.

#### Platform Considerations

Capabilities vary by vendor, product version, and licensing. Verify against your installed versions.

- **Rockwell Automation:** FactoryTalk AssetCentre offers version control, scheduled backup, disaster recovery, compare, and audit logging for Logix projects. Newer Logix controller firmware includes change-detection features, and availability depends on firmware revision.
- **Siemens:** TIA Portal provides Multiuser Engineering and a Version Control Interface (VCI) for external version control systems in recent versions. S7-1500 F-CPUs use safety signatures (collective signature) to detect safety program changes.
- **CODESYS-based and Beckhoff TwinCAT:** Text-based project formats (e.g., TwinCAT's XML-based source files) work reasonably well with Git. Compare tooling and VCS integration vary by version and add-ons.
- **Dedicated OT tools:** Products such as versiondog, octoplant, and Copia Automation provide automated backup, comparison, and change tracking across many vendors.
- **General-purpose Git:** Works best when the platform can export human-readable source. Binary project files diff poorly, so pair them with vendor compare utilities.

**Important:** Hashing a binary project file proves the file is unchanged from a stored reference. Two saves of logically identical projects may still produce different hashes, because many tools embed timestamps or metadata. Behavior varies by vendor and version, so hash approved release artifacts as-is and use vendor compare tools for logic-level differences.

---

### Commit Conventions and Enforcement

Linking every commit to a change request creates traceability from code to approval.

**Example**



```
Raise T-101 high-level alarm setpoint to 88 percent

Update Tank_Control alarm parameter and HMI alarm limit display.
Independent high-high trip logic is unchanged.

Change-Request: CR-2026-0142
Reviewed-by: m.chen
Test-Evidence: TP-0142-R1
```

A client-side hook can reject commits missing the trailer:

```bash
#!/usr/bin/env bash
# .git/hooks/commit-msg
MSG_FILE="$1"
if ! grep -Eq '^Change-Request: CR-[0-9]{4}-[0-9]{4}$' ''$MSG_FILE"; then
  echo "ERROR: commit message needs a trailer 'Change-Request: CR-YYYY-NNNN'." >&2
  exit 1
fi
```

Client-side hooks can be bypassed (e.g., with `--no-verify`), so the same rule should be enforced server-side by the repository host or a CI pipeline.

#### In-Code Revision Headers

Revision comments inside source help maintainers, but they are not a substitute for version control history, because they can be edited without leaving a trace.

```iecst
(*
  Program    : Tank_Control
  Version    : 2.4.1
  Change Ref : CR-2026-0142
  Author     : j.rivera
  Reviewer   : m.chen
  Date (UTC) : 2026-11-05
  Summary    : High-level alarm setpoint raised from 85.0 to 88.0 percent.
*)
```

---

### Detecting Unauthorized and Undocumented Changes

Even with a good process, controllers can diverge from baselines through online edits, emergency fixes, vendor visits, or malicious activity. Layered detection helps.

1. **Scheduled compare.** Periodically upload the running program (or vendor-provided signature and checksum) and compare it to the approved baseline.
2. **Controller-native change detection.** Use platform features that expose a modification counter, timestamp, or signature, where available.
3. **Backup diffing.** Automated backups are compared against the previous version, and any difference without an approved CR raises an alert.
4. **Network monitoring.** OT intrusion detection can flag download, program-mode, and firmware-update commands in industrial protocols.
5. **Access logging.** Engineering workstation, jump host, and remote access logs are correlated with scheduled work.

**Example: baseline manifest verification**

```python
import hashlib
import json
from pathlib import Path


def sha256_of(path: Path) -> str:
    h = hashlib.sha256()
    with path.open("rb") as f:
        for chunk in iter(lambda: f.read(65536), b""):
            h.update(chunk)
    return h.hexdigest()


def verify(manifest_path: str, backup_dir: str):
    manifest = json.loads(Path(manifest_path).read_text())
    findings = []
    for entry in manifest["files"]:
        p = Path(backup_dir) / entry["name"]
        if not p.exists():
            findings.append(("MISSING", entry["name"]))
        elif sha256_of(p) != entry["sha256"]:
            findings.append(("MODIFIED", entry["name"]))
    return findings


if __name__ == "__main__":
    for status, name in verify("baseline_manifest.json", "./latest_backup"):
        print(f"{status}: {name}")
```

**Output**



```
MODIFIED: PLC-Line3-A.ACD
MISSING: Line3_HMI.apa
```

Each finding should open an investigation. It is either an undocumented change or a backup failure.

---

### Audit Trails

#### What an Audit Record Should Contain

| Field | Purpose |
| --- | --- |
| **Who** | Unique user or system identity (not a shared account) |
| **What** | Action type (download, online edit, parameter write, mode change, approval, rollback) |
| **Target** | Controller, program, block, tag, or parameter affected |
| **When** | Time-stamp in a consistent time standard, typically UTC, from a synchronized source |
| **Where** | Workstation, IP address, or session identifier |
| **Why** | Linked change request or work order |
| **Before / After** | Previous and new values or version identifiers |
| **Outcome** | Success, failure, or rollback |
| **Integrity data** | Sequence number, hash, or signature supporting tamper detection |

#### Sources of Audit Evidence

- Version control history (commits, reviews, tags, merges).
- Change management or ticketing system (requests, approvals, timestamps).
- Engineering software and asset management logs (downloads, compares, backups).
- PLC-internal event or change logs, where supported.
- HMI and SCADA audit logs (operator actions, setpoint changes, acknowledgments).
- Operating system, domain, jump host, and remote access logs.
- Network and OT security monitoring.
- Physical records (mode key logs, paper permits) where used.

A SIEM or log collector can centralize these records so they are stored away from the systems being changed.

#### Design Requirements for Trustworthy Audit Trails

- **Time synchronization.** Use NTP or PTP across controllers, servers, and workstations. Without a common time base, events cannot be reliably ordered.
- **Individual accountability.** Shared logins break attribution, and each person needs a unique identity.
- **Append-only storage.** Write logs to write-once or access-restricted storage, and send them off the originating device promptly.
- **Protection of the logs themselves.** The people who change PLCs should not be able to edit or delete the logs that record their work.
- **Capacity and failure handling.** Define behavior when log storage fills or the logging service fails, and alert on audit failures.
- **Retention.** Retain records for the period required by regulation, contract, or policy.
- **Review.** Logs that nobody reviews do not provide detection. Schedule periodic review and automated alerts.

#### Tamper-Evident Chaining

A hash chain makes silent modification of historical entries detectable. Each record includes the hash of the record before it:

$$H_n = \text{SHA-256}(H_{n-1} \parallel R_n)$$

Altering any earlier record $R_k$ changes $H_k$ and breaks every following link.

**Example**

```python
import hashlib
import json
from datetime import datetime, timezone


class AuditChain:
    GENESIS = "0" * 64

    def __init__(self):
        self.records = []
        self.last_hash = self.GENESIS

    @staticmethod
    def _digest(body: dict) -> str:
        payload = json.dumps(body, sort_keys=True, separators=(",", ":")).encode()
        return hashlib.sha256(payload).hexdigest()

    def append(self, actor, action, target, change_id, detail=""):
        body = {
            "seq": len(self.records) + 1,
            "timestamp_utc": datetime.now(timezone.utc).isoformat(),
            "actor": actor,
            "action": action,
            "target": target,
            "change_id": change_id,
            "detail": detail,
            "prev_hash": self.last_hash,
        }
        record = dict(body, hash=self._digest(body))
        self.records.append(record)
        self.last_hash = record["hash"]
        return record

    def verify(self) -> bool:
        prev = self.GENESIS
        for r in self.records:
            body = {k: v for k, v in r.items() if k != "hash"}
            if body["prev_hash"] != prev or self._digest(body) != r["hash"]:
                return False
            prev = r["hash"]
        return True


chain = AuditChain()
chain.append("j.rivera", "DOWNLOAD", "PLC-Line3-A/Tank_Control v2.4.1", "CR-2026-0142")
chain.append("m.chen", "VERIFY", "PLC-Line3-A/Tank_Control v2.4.1", "CR-2026-0142", "compare clean")
print("Chain valid:", chain.verify())
chain.records[0]["actor"] = "someone.else"
print("Chain valid after tampering:", chain.verify())
```

**Output**



```
Chain valid: True
Chain valid after tampering: False
```

This illustrates the concept. A production system also needs protected key or anchor storage, replicated copies, and access controls. A hash chain alone does not stop someone with full storage access from rebuilding the entire chain.

---

### Runtime Parameter Audit in the PLC

Some changes happen at runtime through the HMI, such as setpoint adjustments or recipe edits. A controller-side function block can record such changes in a ring buffer for periodic offload to a historian or log server.

**Example**

```iecst
TYPE ST_ParamAudit :
STRUCT
    Sequence  : UDINT;
    ParamId   : UINT;
    OldValue  : REAL;
    NewValue  : REAL;
    UserId    : STRING[16];
    TimeUtc   : DT;
END_STRUCT
END_TYPE

FUNCTION_BLOCK FB_ParamAudit
VAR_INPUT
    ParamId  : UINT;
    Value    : REAL;
    UserId   : STRING[16];   (* supplied by HMI/SCADA layer *)
    NowUtc   : DT;           (* from a synchronized clock *)
    Deadband : REAL := 0.0001;
END_VAR
VAR_OUTPUT
    NewEntry : BOOL;
END_VAR
VAR
    Initialised : BOOL := FALSE;
    LastValue   : REAL;
    Seq         : UDINT := 0;
    WriteIdx    : INT := 0;
    Log         : ARRAY[0..99] OF ST_ParamAudit;
END_VAR

NewEntry := FALSE;

IF NOT Initialised THEN
    LastValue   := Value;      (* capture start value; do not log it *)
    Initialised := TRUE;
ELSIF ABS(Value - LastValue) > Deadband THEN
    Seq := Seq + 1;
    Log[WriteIdx].Sequence := Seq;
    Log[WriteIdx].ParamId  := ParamId;
    Log[WriteIdx].OldValue := LastValue;
    Log[WriteIdx].NewValue := Value;
    Log[WriteIdx].UserId   := UserId;
    Log[WriteIdx].TimeUtc  := NowUtc;
    WriteIdx  := (WriteIdx + 1) MOD 100;
    LastValue := Value;
    NewEntry  := TRUE;
END_IF
```

Notes on this approach:

- Syntax, data types, and retentive memory handling vary by platform.
- Many PLCs do not natively authenticate individual operators for tag writes, so `UserId` typically comes from the HMI or SCADA layer. Verify the capability on your platform.
- A ring buffer in controller memory is volatile or limited. Offload entries to a historian or log server so they are not lost.
- An in-controller log is not independent evidence by itself, since anyone able to modify the program could modify the logger.

---

### Access Control and Separation of Duties

- **Role-based access.** Define distinct roles (viewer, operator, maintainer, engineer, approver, administrator) and grant least privilege.
- **Unique accounts.** Avoid shared engineering logins. Use directory-integrated accounts where possible.
- **Controller protection.** Use the controller's access-protection features, passwords, and mode switch (RUN / PROGRAM / REMOTE-style positions, where applicable). Keep the switch in RUN unless authorized work is under way.
- **Separation of duties.** Where practical, the author, reviewer, approver, and deployer are different people. Small teams may need compensating controls such as independent post-change review.
- **Engineering workstation hardening.** Restrict software installation, use application allow-listing, patch regularly, and control removable media.
- **Remote and vendor access.** Use jump hosts, multi-factor authentication, time-limited access tied to a change ticket, and session recording where feasible.
- **Credential management.** Rotate controller and tool passwords, store them in a vault, and revoke access when roles change.

**Example RACI**

| Activity | Requester | Control Engineer | Reviewer | Change Authority | Operations | Deployer |
| --- | --- | --- | --- | --- | --- | --- |
| Raise CR | R/A | C | I | I | C | I |
| Impact assessment | C | R/A | C | I | C | I |
| Approve | I | C | C | R/A | C | I |
| Develop | I | R/A | I | I | C | I |
| Peer review | I | C | R/A | I | I | I |
| Deploy | I | C | I | I | C | R/A |
| Verify and close | I | R | C | A | C | R |

R = Responsible, A = Accountable, C = Consulted, I = Informed.

---

### Testing and Verification Evidence

Testing is both a quality activity and an audit artifact.

- **Peer review of the diff.** Reviewers inspect what changed and look for side effects, not only the new logic.
- **Simulation and bench testing.** Exercise normal, boundary, and fault conditions, including loss of communication and sensor failure.
- **Regression testing.** Re-run existing tests to confirm unchanged functions still behave as before.
- **Safety re-validation.** Safety function modifications need verification to the standards and procedures your organization applies (e.g., proof of functional equivalence, updated safety signature, proof tests).
- **Factory and Site Acceptance Testing (FAT/SAT).** FAT verifies on staged hardware, and SAT verifies in the installed plant.
- **Retain evidence.** Keep test scripts, results, screenshots or logs, tester identity, and dates linked to the change ID.

---

### Deployment, Verification, and Rollback

#### Pre-Deployment

- Confirm the approval is current and the deployment window is agreed with operations.
- Take and verify a backup of the running controller.
- Confirm the version to deploy matches the tagged release and its hash manifest.
- Confirm firmware and software tool versions match the release requirements.
- Make sure the rollback plan is ready and tested where possible.

#### Deployment

- Perform the change as written in the plan, and note any deviation in the change record.
- Be aware that some downloads or online edits can alter controller state, retained data, or output behavior. Platform behavior varies, so verify using documentation and bench testing.

#### Post-Deployment

- Run the verification checks defined in the plan.
- Upload or compare the running program against the released version to prove that what is running matches what was approved.
- Tag the new baseline and store the new backup.
- Brief operations on the change and any behavioral differences.

#### Rollback

- Define **back-out criteria** in advance, such as unexpected alarms, failed verification steps, or time limit exceeded.
- Restore from the verified backup, then repeat verification, since a rollback is itself a change that needs a record.
- Record the reason for rollback, and feed lessons into the next attempt.

---

### Special Cases

#### Online Edits

Editing a running program can be necessary but increases the risk of divergence between the running code and the repository. Policy should specify:

- Which change classes permit online edits.
- That an approved CR (or emergency CR) exists before work begins.
- That the modified program is uploaded, compared, and committed to version control immediately afterward.

#### Forces, Bypasses, and Overrides

Forced I/O, interlock bypasses, and temporary overrides are changes. Track them in a register with an owner, a reason, an expiry, and an authorization. Review the register regularly, and alarm or flag when forces are active.

#### Emergency Changes

- Use a pre-defined emergency authority and process.
- Record details immediately, even if brief, and complete the full record within the policy window.
- Conduct a retrospective review to check for unintended effects and decide whether the change should be made permanent through the normal process.

#### Firmware and Software Tool Updates

Updating controller firmware, communication modules, or engineering software is a change. It requires compatibility checks against the project, impact assessment, tested rollback, and an updated baseline.

#### Third-Party and Vendor Changes

Integrators, OEMs, and service vendors must follow your change process. Contracts should require change records, deliverable source code, and handover of updated baselines.

---

### Traceability

Traceability links each approved requirement to its implementation and evidence. An auditor should be able to start at any artifact and navigate to the others.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 260" width="100%" role="img" aria-labelledby="t1">
<title id="t1">Change Traceability Chain (svg_diagram)</title>
<rect x="0" y="0" width="900" height="260" fill="#ffffff" stroke="#cfd8e3" />
<text x="450" y="35" text-anchor="middle" font-family="Arial, sans-serif" font-size="18" font-weight="bold" fill="#111111">Change Traceability Chain (svg_diagram)</text>
<g font-family="Arial, sans-serif" font-size="13" fill="#111111" text-anchor="middle">
<rect x="15" y="85" width="120" height="70" rx="8" fill="#e8f0fe" stroke="#3b5bdb" />
<text x="75" y="115">Requirement</text>
<text x="75" y="135">REQ-014</text>
<rect x="165" y="85" width="120" height="70" rx="8" fill="#e8f0fe" stroke="#3b5bdb" />
<text x="225" y="115">Change Request</text>
<text x="225" y="135">CR-2026-0142</text>
<rect x="315" y="85" width="120" height="70" rx="8" fill="#e8f0fe" stroke="#3b5bdb" />
<text x="375" y="115">Code Revision</text>
<text x="375" y="135">commit a3f9c1e</text>
<rect x="465" y="85" width="120" height="70" rx="8" fill="#e8f0fe" stroke="#3b5bdb" />
<text x="525" y="115">Test Evidence</text>
<text x="525" y="135">TP-0142-R1</text>
<rect x="615" y="85" width="120" height="70" rx="8" fill="#e8f0fe" stroke="#3b5bdb" />
<text x="675" y="115">Deployment</text>
<text x="675" y="135">DEP-0142</text>
<rect x="765" y="85" width="120" height="70" rx="8" fill="#e8f0fe" stroke="#3b5bdb" />
<text x="825" y="115">Audit Log</text>
<text x="825" y="135">seq 10481-10495</text>
</g>
<g stroke="#3b5bdb" stroke-width="2" marker-end="url(#arrow)">
<line x1="135" y1="120" x2="163" y2="120" />
<line x1="285" y1="120" x2="313" y2="120" />
<line x1="435" y1="120" x2="463" y2="120" />
<line x1="585" y1="120" x2="613" y2="120" />
<line x1="735" y1="120" x2="763" y2="120" />
</g>
<text x="450" y="215" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" fill="#111111">Each link is a unique identifier, so any artifact can be traced in either direction.</text>
</svg>

**Example traceability matrix**

| Requirement | Change Request | Commit / Version | Test Evidence | Deployment Record | Approver |
| --- | --- | --- | --- | --- | --- |
| REQ-014 Alarm limit adjustment | CR-2026-0142 | a3f9c1e / v2.4.1 | TP-0142-R1 | DEP-0142 (2026-11-05 22:10Z) | a.okafor |
| REQ-021 New recipe phase | CR-2026-0150 | 7bd02e4 / v2.5.0 | TP-0150-R2 | DEP-0150 (2026-11-12 21:40Z) | a.okafor |

---

### Backup and Recovery

Backups serve both recovery and evidence of what was running at a point in time.

- Automate scheduled backups of controllers, HMIs, drives, network devices, and safety programs.
- Take event-driven backups before and after each approved change.
- Verify backups by testing restoration in a lab or by checksum and compare, since an unverified backup may be unusable.
- Store copies in at least two locations, with one isolated from the production network.
- Protect backups with access controls and encryption where appropriate, because they can contain sensitive logic and credentials.
- Keep a documented recovery procedure and test it periodically.

---

### Metrics and Continuous Improvement

| Metric | Formula or Definition | Purpose |
| --- | --- | --- |
| Change success rate | See below | Quality of the change process |
| Emergency change ratio | Emergency changes / total changes | Reveals planning or process weaknesses |
| Unauthorized change count | Detected differences with no approved CR | Effectiveness of controls |
| Mean time to detect (MTTD) | See below | Speed of drift or unauthorized-change detection |
| Rollback rate | Rolled-back changes / total changes | Test and review effectiveness |
| Backup compliance | Controllers with a verified recent backup / total controllers | Recovery readiness |
| Overdue forces | Forces past expiry | Housekeeping discipline |

$$\text{Change success rate} = \frac{N_{\text{successful}}}{N_{\text{total}}} \times 100\%$$



$$\text{MTTD} = \frac{1}{n}\sum_{i=1}^{n}\left(t_{\text{detected},i} - t_{\text{occurred},i}\right)$$

Targets should be set from your own baseline data. No universal benchmark applies. Post-implementation reviews and incident retrospectives should feed process updates.

---

### Audit Readiness Checklist

- [ ] A written change management procedure exists, is current, and is approved.
- [ ] Every production controller has an identified, versioned baseline.
- [ ] Recent compare or verification confirms controllers match their baselines.
- [ ] Every change in the audit period has a change record with approvals and evidence.
- [ ] Emergency changes have retrospective approval and review.
- [ ] Audit logs are time-synchronized, protected, retained, and periodically reviewed.
- [ ] Accounts are individual, access reviews are current, and leavers are removed.
- [ ] Backups are recent, verified, and stored in more than one location.
- [ ] The forces and bypass register is current.
- [ ] Safety function changes show independent verification and updated signatures or checksums.
- [ ] Vendor and third-party changes follow the same process.
- [ ] Training records show staff understand the procedure.

Typical auditor requests include: "Show me the last five changes to this controller," "Prove that what is running is what was approved," "Who has the ability to modify this program?", and "What happens when an emergency change is needed?"

---

### Common Pitfalls

- **Shared engineering accounts**, which destroy attribution.
- **Undocumented "temporary" fixes** that become permanent.
- **Relying on comments in code** as the only change history.
- **Backups stored only on the engineering laptop** that also performs the changes.
- **Unsynchronized clocks**, which make event ordering unreliable.
- **Logs stored on the device being changed**, where they can be altered or lost.
- **Approvals granted after the fact as routine practice.**
- **Missing post-change comparison**, so divergence goes unnoticed.
- **Rollback without verification or documentation.**
- **Baselines that exclude HMI, drives, safety, or network configuration**, leaving drift undetected.
- **Process rigidity applied uniformly**, which pushes people to bypass the process for low-risk changes. Proportional controls and pre-approved standard changes reduce this pressure.

---

**Conclusion**

Effective change management and audit trails ensure that every PLC modification is intentional, reviewed, tested, authorized, and recorded, and that the running controller can be proven to match an approved baseline. The elements that make this work are risk-based classification, isolated development and testing, version control tied to change records, verification after deployment, individual accountability, time-synchronized and protected audit logs, and routine detection of drift. Tool capabilities, regulatory obligations, and controller behaviors vary by platform and jurisdiction, so validate the specifics against vendor documentation and your compliance requirements.

**Related Topics**

- Version control workflows for PLC projects (Git with PLCopen XML and text-based exports)
- Management of Change (MOC) for process safety and SIS modification
- Functional safety lifecycle and safety program signatures
- Computerized system validation (GAMP 5, 21 CFR Part 11, EU Annex 11)
- OT cybersecurity: IEC 62443, NIST SP 800-82, and NERC CIP-010 configuration management
- Automated backup, compare, and asset inventory for industrial controllers
- Simulation, digital twins, and automated testing of PLC logic
- CI/CD pipelines for industrial automation
- Role-based access control and remote vendor access management
- Centralized logging, SIEM integration, and OT anomaly detection
- Forces, bypasses, and override management
- Disaster recovery planning and backup restoration testing