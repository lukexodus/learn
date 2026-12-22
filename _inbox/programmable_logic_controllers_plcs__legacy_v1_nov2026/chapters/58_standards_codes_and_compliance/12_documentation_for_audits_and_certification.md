## Documentation for Audits and Certification


### Purpose and Scope

An audit is a systematic, independent, and documented process for obtaining objective evidence and evaluating it against defined criteria. For PLC and industrial automation work, documentation is that evidence. An auditor cannot inspect intent, only what was written down, approved, controlled, and demonstrably used.

This topic covers:

- Which audits and certifications involve control systems and who performs them
- How to structure a documentation system so evidence is complete, current, and retrievable
- The documents and records produced across the PLC lifecycle
- How to embed evidence generation in the PLC and engineering toolchain
- How to prepare for, host, and respond to an audit
- Record retention, data integrity, and common failure modes

Documentation requirements come from several sources at once: management-system standards, product and machinery regulations, functional safety standards, cybersecurity standards, industry-specific regulations, and customer contracts. A single PLC project often answers to more than one.

### Audit and Certification Landscape

| Audit or Certification | Typical Auditor | What They Examine for PLC Systems |
| --- | --- | --- |
| First-party (internal) audit | Own trained staff, independent of the audited area | Conformance to the organization's own procedures and the applicable standards |
| Second-party (customer, supplier) audit | Customer or its representative | Contract compliance, supplier capability, specific customer rules |
| Third-party management-system certification (ISO 9001, ISO 14001, ISO 45001, ISO/IEC 27001, IATF 16949, FSSC 22000) | Accredited certification body | Process control, change control, calibration, competence, corrective action, records |
| Machinery conformity (CE marking in the EU, UKCA marking in the UK) | Manufacturer self-assessment, or a notified or approved body for certain machinery | Technical file, risk assessment, safety function validation, declaration of conformity |
| Functional safety assessment (IEC 61508, IEC 61511, ISO 13849-1, IEC 62061) | Independent assessor or certification body | Safety lifecycle documents, requirements, verification calculations, validation evidence |
| Industrial cybersecurity (IEC 62443) | Certification body or assessor | Security requirements, zone and conduit design, patch and access management, secure development evidence |
| Electrical and panel listing (for example UL 508A, NFPA 79, IEC 60204-1 conformance) | Nationally recognized testing laboratory, inspector | Panel construction records, schematics, component listings, markings |
| Regulatory inspection (FDA, USDA, EMA, local authorities) | Government inspector | Validation, data integrity, electronic records, process records |
| Hazardous area (ATEX, IECEx, NEC/CEC classifications) | Notified body, inspector | Equipment certificates, installation drawings, inspection records |

**Key Points**

- Audit criteria differ, but the underlying evidence pattern is consistent: a *requirement* is defined, *controlled work* satisfies it, *verification and validation* prove it, and *records* preserve the proof.
- Requirements, editions, and applicability change over time. [Unverified] Confirm the current edition of every standard, directive, and scheme rule with the certifying body or regulator, particularly for transitions such as Regulation (EU) 2023/1230, which is scheduled to apply to machinery from 20 January 2027.
- Certification covers an organization, a product type, or a system as defined by the scheme. It does not automatically extend to other products or to later modifications.

### Principles of Audit-Ready Documentation

1. **Evidence over assertion.** A statement such as "the program is peer reviewed" is only credible with a dated, attributable review record.
2. **Traceability.** Each requirement links to design, implementation, test, release, and installed configuration, in both directions.
3. **Configuration integrity.** Every document and program version can be tied unambiguously to a released system. The running version matches an approved record.
4. **Currency.** Only approved, current versions are in use at points of use, and superseded versions are identified or withdrawn.
5. **Attributability.** Records show who did what and when, using individual identities.
6. **Completeness and consistency.** Drawings, I/O lists, programs, test records, and manuals agree with each other and with the installed system.
7. **Retrievability.** Evidence can be located within minutes, not days. A controlled index maps each requirement to its evidence.
8. **Proportionality.** Depth of documentation matches risk and regulatory demand. More documents do not mean better evidence.

#### The ALCOA+ Attributes

Regulated industries, and increasingly general quality systems, use ALCOA+ to describe trustworthy records:

| Attribute | Meaning | PLC and Engineering Example |
| --- | --- | --- |
| Attributable | Linked to the person or system that created it | Named user in the change log, not a shared account |
| Legible | Readable and understandable for the whole retention period | Archived in open or documented formats |
| Contemporaneous | Recorded at the time of the activity | Test results entered during the test, not recalled later |
| Original | First capture or a certified true copy | Raw historian data retained, not only a summary |
| Accurate | Free from errors, with edits documented | Corrections made by amendment, not overwriting |
| Complete | Includes all data, including repeated or failed tests | Failed FAT cases retained with the retest |
| Consistent | Chronologically coherent, uses synchronized time | NTP-synchronized time stamps across devices |
| Enduring | Preserved for the full retention period | Backups and media refresh plan |
| Available | Accessible for review and inspection | Indexed repository with controlled access |

### Documentation System Architecture

A common structure organizes documents by how often they change and how directly they govern work.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 440" width="760" height="440" role="img">
<title>Documentation Hierarchy for Audit Readiness (svg_diagram)</title>
<rect width="760" height="440" fill="#ffffff" />
<text x="380" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Documentation Hierarchy for Audit Readiness (svg_diagram)</text>
<rect x="210" y="50" width="340" height="80" rx="6" fill="#d1ecf1" stroke="#31708f" stroke-width="2" />
<text x="380" y="82" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Tier 1: Policy and Scope</text>
<text x="380" y="106" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Quality, safety, security policies; QMS scope</text>
<rect x="150" y="140" width="460" height="80" rx="6" fill="#e2e3f3" stroke="#4a4a8a" stroke-width="2" />
<text x="380" y="172" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Tier 2: Procedures (what, who, when)</text>
<text x="380" y="196" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Change control, release, calibration, audit, corrective action</text>
<rect x="90" y="230" width="580" height="80" rx="6" fill="#fff3cd" stroke="#8a6d3b" stroke-width="2" />
<text x="380" y="262" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Tier 3: Work Instructions, Standards, Templates</text>
<text x="380" y="286" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Coding standard, FAT and SAT forms, backup how-to, checklists</text>
<rect x="30" y="320" width="700" height="80" rx="6" fill="#d4edda" stroke="#3c763d" stroke-width="2" />
<text x="380" y="352" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Tier 4: Records and Evidence</text>
<text x="380" y="376" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Test reports, change logs, backups, calibration certificates, audit trails</text>

<text x="380" y="425" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#111111`">Upper tiers change rarely. Lower tiers grow continuously and are what auditors sample.</text>

</svg>

#### Document Control Header

Every controlled document should carry the same minimum metadata so an auditor can verify status at a glance:

| Field | Purpose |
| --- | --- |
| Document ID and title | Unique identification |
| Revision and status (draft, in review, approved, superseded) | Version control |
| Author, reviewer, approver (with dates and signatures) | Attributable review and approval |
| Effective date | When the document applies |
| Classification and distribution | Confidentiality and access |
| Change summary | What changed and why |
| Linked items (requirements, change requests, program version) | Traceability |
| Next review date | Periodic review evidence |

### Documentation Across the PLC Lifecycle

| Phase | Core Documents and Records | Typical Audit Question |
| --- | --- | --- |
| Quotation and contract | Contract review record, scope, assumptions, applicable standards list | Were requirements reviewed before commitment? |
| Requirements | User requirement specification (URS), functional specification (FS), regulatory requirement register | Are requirements unique, testable, and approved? |
| Risk and safety | Risk assessment, hazard analysis, safety requirements specification (SRS), FMEA | Which hazards drive which control functions? |
| Design | Software design specification, I/O list, network architecture, electrical schematics, panel layout, bill of materials | Does the design implement every requirement? |
| Implementation | Source project in version control, coding standard, library register, review records | Was the code reviewed, and by whom? |
| Verification | Unit and integration test plans and reports, simulation results, traceability matrix | Does each requirement have passed tests? |
| Factory acceptance (FAT) | FAT protocol, executed results, deviation log, punch list, sign-off | Were failures retested and closed? |
| Installation and site acceptance (SAT) | Installation checks, loop checks, SAT protocol, results, sign-off | Does the installed system match the approved design? |
| Release | Release record, program version and checksum, as-built drawings, backups, handover package | Which exact version is installed? |
| Operation | Operating procedures, alarm management records, access lists, event logs, backup logs | Who can change what, and is it logged? |
| Maintenance | Preventive maintenance plan and records, calibration records, spare parts and firmware register | Is calibration current and traceable? |
| Change | Change requests, impact assessments, approvals, regression test evidence, updated documents | Was each change authorized and tested? |
| Cybersecurity | Asset inventory, zone and conduit diagram, patch records, vulnerability assessments, incident records | Are patches and vulnerabilities managed? |
| Decommissioning | Retirement plan, data archive, disposal records | Are records retained after the system is gone? |

#### Requirements Traceability Matrix

A traceability matrix is often the single most persuasive audit document because it connects requirement, design, code, test, and release.

| Req ID | Requirement | Design Ref | Code Module (Version) | Test Case ID | Result | Release |
| --- | --- | --- | --- | --- | --- | --- |
| REQ-014 | Temperature above the high limit shall stop heating within 2 s | SDS-3.2 | FB_HeaterCtrl v2.1.0 | TC-031 | Pass | R-2026-11 |
| REQ-021 | Reject confirmation within 500 ms or line stops | SDS-4.5 | FB_RejectConfirm v1.4.2 | TC-044, TC-045 | Pass | R-2026-11 |
| REQ-030 | Critical setpoints editable only by role Engineer | SDS-5.1 | FB_AccessCtrl v1.2.0 | TC-058 | Pass | R-2026-11 |
| REQ-033 | Every setpoint change logged with user and time | SDS-5.3 | FB_AuditLog v1.0.3 | TC-060 | Pass | R-2026-11 |

```mermaid
flowchart LR
    R["Requirement ID"] --> D["Design element"]
    D --> C["Code module and version"]
    C --> T["Test case and result"]
    T --> L["Release record and checksum"]
    L --> I["Installed version evidence"]
    CR["Change request"] -.->|"Updates"| R
    CR -.->|"Triggers regression"| T
    I --> A["Auditor sample: trace in either direction"]
```

#### Example: Test Case Record

| Field | Content |
| --- | --- |
| Test case ID | TC-044 |
| Requirement | REQ-021 |
| Objective | Verify that a missing reject confirmation stops the line |
| Preconditions | Program version 2.1.0, reject diverter disconnected from the confirmation sensor, line in automatic mode |
| Procedure | 1. Present a failing part. 2. Observe diverter output. 3. Do not trigger the confirmation sensor. |
| Expected result | Line stops within 500 ms of reject command, alarm A-117 raised, event logged |
| Actual result | Line stopped at 380 ms, alarm raised, event record 4821 created |
| Status | Pass |
| Tester and date | J. Dela Cruz, 2026-11-12 |
| Witness and date | M. Santos (customer), 2026-11-12 |
| Evidence attachments | Trend export, alarm log extract |

### Technical File for Machinery

For machinery in the EU, the manufacturer compiles a technical file demonstrating conformity. Under Directive 2006/42/EC, Annex VII describes the content; Regulation (EU) 2023/1230 replaces the Directive with transition arrangements. [Unverified] Confirm the final content list and the applicable date for the specific product.

Typical content with control-system relevance:

| Element | Control System Contribution |
| --- | --- |
| General description and drawings | Machine overview, control architecture |
| Electrical and control schematics | As-built circuit diagrams, safety circuit diagrams |
| Risk assessment | Hazards addressed by control functions, risk reduction measures |
| Applied standards and clauses | For example ISO 12100, ISO 13849-1, IEC 60204-1, ISO 13850 |
| Safety function specifications | Safety requirements, performance level or SIL targets |
| Verification calculations | PL or SIL calculations (including tool reports), proof test intervals |
| Validation records | Test records of safety functions per ISO 13849-2 or equivalent |
| Software documentation | Safety program identification, version, checksum, change history |
| Test reports | Electrical tests, functional tests |
| Instructions for use | Operating and maintenance manuals, safe-state and restart guidance |
| EU declaration of conformity | Signed by the manufacturer or authorized representative |

**Key Points**

- The technical file is generally retained for a defined period after the last unit is placed on the market. [Unverified] Under Directive 2006/42/EC the period is stated as at least ten years, but confirm the period under the current regulation and any national rules.
- IEC 60204-1 includes requirements for technical documentation of electrical equipment, covering the information to be supplied, such as installation diagrams, circuit diagrams, operating instructions, and maintenance instructions. NFPA 79 contains analogous documentation requirements for North American installations.

### Functional Safety Documentation

Functional safety standards require a documented safety lifecycle, with independence between author and verifier proportional to the integrity level.

| Document | Content |
| --- | --- |
| Safety plan | Activities, responsibilities, competence, tools, assessment points |
| Safety requirements specification (SRS) | Safety functions, response times, safe states, SIL or PL targets, demand mode |
| Hardware and software architecture | Redundancy, diagnostics, channel structure, common-cause provisions |
| Verification calculations | PFD or PFH calculation, diagnostic coverage, proven-in-use data, tool output |
| Software documentation | Safety application program specification, coding rules, review and test records |
| Validation plan and report | Tests of all safety functions, including fault injection and response-time measurement |
| Proof test procedures | Intervals and methods, records of execution |
| Modification records | Impact analysis, re-verification, re-validation |
| Functional safety assessment | Independent assessment report and findings closure |

Probability of failure on demand for a simple $1oo1$ architecture is often approximated as:

$$PFD_{avg} \approx \frac{\lambda_{DU} \cdot T_I}{2}$$

where $\lambda_{DU}$ is the dangerous undetected failure rate and $T_I$ is the proof test interval.

**Example**

A shutdown valve with $\lambda_{DU} = 2 \times 10^{-6}$ per hour and a proof test interval of 8760 h gives:

$$PFD_{avg} \approx \frac{2 \times 10^{-6} \times 8760}{2} \approx 8.8 \times 10^{-3}$$

This falls in the SIL 2 band for low-demand mode ($10^{-3}$ to $<10^{-2}$) for that single element. A full SIL claim depends on the whole loop, architectural constraints, and systematic capability, so the assessor needs the supporting data and assumptions recorded with the calculation. [Unverified] The simplified formula ignores common-cause, repair time, and test coverage factors that standards-compliant calculations usually include.

### Cybersecurity Documentation

Industrial cybersecurity evidence under IEC 62443 and similar frameworks commonly includes:

- Asset inventory with firmware and software versions
- Network and zone-and-conduit diagrams with the security level targets
- Security risk assessment and the resulting requirements
- Role and access control matrix, account management records
- Patch and update management records, including deferral rationale
- Backup and restore procedures with test evidence
- Remote access approval, logging, and termination records
- Incident response plan and any incident records
- Secure development lifecycle evidence for suppliers (threat model, code review, vulnerability handling)

### Evidence Generated by the PLC and the Toolchain

Many audit records can be produced by the control system or engineering environment itself, which improves accuracy and reduces manual effort.

| Evidence | Source | Notes |
| --- | --- | --- |
| Parameter and setpoint change history | PLC audit log, SCADA or historian | Capture user, time, tag, old and new value |
| Alarm and event records | SCADA alarm journal | Include acknowledgment and operator comments where required |
| Process data trends | Historian | Retain raw data and the sampling basis |
| Program version and checksum | Engineering software, PLC diagnostics | Compare with release record |
| Download and mode-change events | PLC diagnostic buffer, engineering software logs | May be limited by platform [Inference] |
| Backup history | Backup tool logs | Dates, versions, and restore tests |
| Calibration status | Maintenance system or recorded in program | Used for interlocks and reports |
| Access events | Directory service, SCADA, firewall logs | Account creation, role changes, failed logins |

#### Example: Embedded Audit Event Log (Structured Text)

A PLC-resident ring buffer can capture critical events until they are exported to a secured historian. This is illustrative only. Data types, retentive storage, and array handling vary by platform, and a PLC-resident buffer does not replace a protected external audit trail.

```iecst
TYPE ST_AuditEvent :
STRUCT
    diSeq       : DINT;        // Monotonic sequence number, gaps indicate lost events
    dtStamp     : DT;
    iEventType  : INT;         // 1 = parameter change, 2 = mode change, 3 = program download,
                               // 4 = force or override, 5 = failed login, 6 = alarm acknowledge
    sUser       : STRING[24];
    sTag        : STRING[32];
    rOld        : REAL;
    rNew        : REAL;
END_STRUCT
END_TYPE

FUNCTION_BLOCK FB_AuditLog
VAR_INPUT
    xWrite      : BOOL;        // Rising edge records one event
    xExported   : BOOL;        // Rising edge confirms events were exported to the historian
    dtNow       : DT;          // From a synchronized real-time clock
    iEventType  : INT;
    sUser       : STRING[24];
    sTag        : STRING[32];
    rOld        : REAL;
    rNew        : REAL;
END_VAR
VAR_OUTPUT
    diLastSeq   : DINT;        // Must be retentive
    xNearFull   : BOOL;        // Export is overdue
    xLostEvents : BOOL;        // Latched when unexported events were overwritten
END_VAR
VAR_IN_OUT
    aLog        : ARRAY[0..199] OF ST_AuditEvent;
END_VAR
VAR CONSTANT
    iLogSize        : INT  := 200;
    diWarnThreshold : DINT := 150;
END_VAR
VAR
    rtWrite       : R_TRIG;
    rtExport      : R_TRIG;
    iHead         : INT := 0;  // Must be retentive
    diUnexported  : DINT := 0; // Must be retentive
END_VAR

rtWrite(CLK := xWrite);
rtExport(CLK := xExported);

IF rtExport.Q THEN
    diUnexported := 0;
END_IF;

IF rtWrite.Q THEN
    IF diUnexported >= INT_TO_DINT(iLogSize) THEN
        xLostEvents := TRUE;   // Cleared only by an authorized, logged reset (not shown)
    END_IF;

    diLastSeq := diLastSeq + 1;
    aLog[iHead].diSeq      := diLastSeq;
    aLog[iHead].dtStamp    := dtNow;
    aLog[iHead].iEventType := iEventType;
    aLog[iHead].sUser      := sUser;
    aLog[iHead].sTag       := sTag;
    aLog[iHead].rOld       := rOld;
    aLog[iHead].rNew       := rNew;

    iHead := iHead + 1;
    IF iHead >= iLogSize THEN
        iHead := 0;
    END_IF;
    diUnexported := diUnexported + 1;
END_IF;

xNearFull := diUnexported >= diWarnThreshold;
END_FUNCTION_BLOCK
```

**Key Points**

- Sequence numbers let an auditor detect missing events, and the lost-event latch makes data loss visible instead of silent.
- The user name must come from an authenticated session. A shared or default account breaks attributability.
- The exported copy, protected against modification, is the record. The in-memory buffer is only a staging area.

#### Example: Release Manifest Generator (Python)

A release manifest binds a set of files to hashes, a version, and a source commit. This gives an auditor an objective way to verify that a delivered package matches the approved release.

```python
import hashlib
import json
import subprocess
import sys
from datetime import datetime, timezone
from pathlib import Path


def sha256(path: Path, chunk: int = 1 << 20) -> str:
    h = hashlib.sha256()
    with path.open("rb") as f:
        while block := f.read(chunk):
            h.update(block)
    return h.hexdigest()


def git_commit() -> str:
    try:
        return subprocess.check_output(
            ["git", "rev-parse", "HEAD"], text=True
        ).strip()
    except Exception:
        return "unknown"


def build_manifest(release_dir: str, project: str, version: str) -> dict:
    root = Path(release_dir)
    files = [
        {
            "path": p.relative_to(root).as_posix(),
            "bytes": p.stat().st_size,
            "sha256": sha256(p),
        }
        for p in sorted(root.rglob("*"))
        if p.is_file() and p.name != "MANIFEST.json"
    ]
    return {
        "project": project,
        "version": version,
        "created_utc": datetime.now(timezone.utc).isoformat(timespec="seconds"),
        "source_commit": git_commit(),
        "file_count": len(files),
        "files": files,
    }


if __name__ == "__main__":
    release_dir, project, version = sys.argv[1:4]
    manifest = build_manifest(release_dir, project, version)
    out = Path(release_dir) / "MANIFEST.json"
    out.write_text(json.dumps(manifest, indent=2), encoding="utf-8")
    print(f"Wrote {out} with {manifest['file_count']} files")
```

**Output**



```
$ python make_manifest.py ./release/R-2026-11 FillLine2 2.1.0
Wrote release/R-2026-11/MANIFEST.json with 14 files
```

An extract of the manifest:

```json
{
  "project": "FillLine2",
  "version": "2.1.0",
  "created_utc": "2026-11-19T07:42:10+00:00",
  "source_commit": "9f3c1d2a7b5e4c60a1d8e2b3f4a5c6d7e8f90123",
  "file_count": 14,
  "files": [
    {"path": "plc/FillLine2_PLC.zap", "bytes": 482113, "sha256": "ab12...e9"},
    {"path": "hmi/FillLine2_HMI.zip", "bytes": 1205332, "sha256": "77c0...41"},
    {"path": "docs/FAT_Report_R-2026-11.pdf", "bytes": 913004, "sha256": "d3f8...0b"}
  ]
}
```

The manifest itself should be signed or stored in a protected location, otherwise it can be altered along with the files it describes.

### Evidence Repository Structure

A predictable folder and naming scheme reduces retrieval time and makes completeness easy to check.

```text
ProjectCode_FillLine2/
├── 00_Contract_and_Scope/
├── 01_Requirements/
├── 02_Risk_and_Safety/
├── 03_Design/
│   ├── Electrical/
│   ├── Software/
│   └── Network_and_Cyber/
├── 04_Source_and_Releases/
│   └── R-2026-11/            (program, HMI, MANIFEST.json, release record)
├── 05_Verification/
│   ├── Unit_and_Integration/
│   ├── FAT/
│   └── SAT/
├── 06_Calibration_and_Instruments/
├── 07_Change_Control/
├── 08_Operation_and_Maintenance/
├── 09_Cybersecurity/
├── 10_Training_and_Competence/
├── 11_Handover/
└── 99_Audit_Index/           (requirement-to-evidence index, open-items log)
```

#### Audit Index

Keep a living index that answers "where is the evidence for X?":

| Requirement or Clause | Evidence Document | Location | Owner | Last Verified |
| --- | --- | --- | --- | --- |
| Design review before release (design control clause) | Review minutes DR-2026-07 | 03_Design/Software | Lead engineer | 2026-11-10 |
| Calibration traceability for test instruments | Certificates CAL-1182 to CAL-1190 | 06_Calibration | Quality | 2026-11-05 |
| Safety function validation | SF-VAL-001 report | 05_Verification/SAT | Safety engineer | 2026-11-14 |
| Program change authorization | CR-0312 to CR-0318 | 07_Change_Control | Project manager | 2026-11-17 |

### Audit Lifecycle

```mermaid
flowchart TD
    A["Audit planning: scope, criteria, schedule"] --> B["Document review: procedures, technical file, sample records"]
    B --> C["Opening meeting: scope, method, logistics"]
    C --> D["Evidence collection: sampling, interviews, observation"]
    D --> E["Audit findings: conformity, nonconformity, observation"]
    E --> F["Closing meeting and audit report"]
    F --> G["Auditee response: containment, root cause, corrective action plan"]
    G --> H["Evidence of implementation reviewed"]
    H --> I{"All findings closed?"}
    I -->|"No"| G
    I -->|"Yes"| J["Certification decision or audit closure"]
    J --> K["Surveillance audits"]
    K --> L["Recertification or periodic re-audit"]
    L --> A
```

#### Typical Questions Auditors Ask About PLC Systems

| Topic | Example Questions |
| --- | --- |
| Version control | Which program version is running on this machine? Show the release record and the matching checksum. |
| Change control | Show the last three program changes with their requests, approvals, and test evidence. |
| Access control | Who can change this critical limit? How is that enforced? Show the user list. |
| Backups | When was the last backup? Has a restore been tested? Where is the offline copy? |
| Calibration | Show the calibration status of the instrument measuring this critical parameter. |
| Competence | Show the training record of the person who made this modification. |
| Testing | Where is the evidence that this safety function was tested after the last change? |
| Alarms | How are alarms prioritized? Show a deviation record and the action taken. |
| Supplier control | How was this third-party library evaluated and approved? |
| Cybersecurity | Show the asset inventory and the patch status for these controllers. |
| Traceability | Pick a finished lot and show the process data and program version used. |
| Records | How are records protected from alteration, and how long are they kept? |

### Audit Sampling and Statistical Confidence

Auditors usually examine samples, not every record. A sampling plan with zero tolerated nonconformances relates sample size $n$, confidence $C$, and the maximum nonconformance rate $p$ that the sample can support:

$$n = \frac{\ln(1 - C)}{\ln(1 - p)}$$

**Example**

To claim with 95 percent confidence that fewer than 5 percent of change records are deficient, with no deficiencies found in the sample:

$$n = \frac{\ln(0.05)}{\ln(0.95)} = \frac{-2.9957}{-0.05129} \approx 58.4 \rightarrow 59\ \text{records}$$

A useful approximation, the "rule of three", states that if zero nonconformances are found in $n$ independent samples, the 95 percent upper bound on the rate is about $3/n$. For $n = 59$ this gives about 5.1 percent.

ISO 19011 does not require a specific statistical method, and auditors usually apply judgment and risk-based sampling. Internal auditors can use these relationships to explain why a small sample with no findings does not prove the whole population is clean.

### Preparing for an Audit

#### Preparation Steps

1. Confirm audit scope, criteria (standards, clauses, contract requirements), dates, and the audit team.
2. Identify the documents and records that will be requested and verify they are current and approved.
3. Run an internal pre-audit against the same criteria and close or document open items.
4. Verify configuration integrity: confirm the running PLC and HMI versions match the release records and manifest.
5. Confirm calibration status of instruments referenced in records and of those on the machine.
6. Review training and competence records for people performing audited tasks.
7. Prepare the evidence index and make documents quickly accessible, ideally in a read-only repository.
8. Brief staff on scope, behavior, and escalation. Name guides and subject-matter experts.
9. Arrange logistics: room, network access rules, safety induction, PPE, and confidentiality agreements.
10. Plan how the auditor will view the PLC program (screen share, read-only copy, supervised session).

#### Access to Control Systems During an Audit

- Provide auditors with read-only views. Do not allow online edits, forces, or downloads during the audit.
- Use an engineering workstation with a controlled, offline project copy where possible.
- Escort auditors in production areas and apply site safety rules.
- Protect intellectual property with confidentiality agreements. Source code is often shown, not handed over.
- For remote audits, use approved screen-sharing tools, avoid exposing unrelated data, and keep a record of what was shared.

### Conducting Yourself During the Audit

- Answer the question that was asked. Provide evidence and avoid speculation.
- If the answer is unknown, say so and arrange to find it. Do not invent explanations.
- Do not alter or backfill records during the audit. An auditor treats late changes as a serious integrity concern.
- Keep a log of requests, evidence provided, and any findings raised so there are no surprises at the closing meeting.
- Clarify disputed findings at the closing meeting using facts and the cited requirement, and ask for the finding to be recorded precisely.

### Findings and Corrective Action Response

#### Finding Classifications

| Classification | Typical Meaning |
| --- | --- |
| Major nonconformity | Failure to meet a requirement that affects the system's ability to achieve its intended results, or a systemic or significant failure |
| Minor nonconformity | Isolated or limited lapse that does not undermine the system's capability |
| Observation or opportunity for improvement | Potential weakness or improvement idea, not a nonconformity |
| Positive finding | Notable good practice |

Definitions and response deadlines are set by the certification body, regulator, or customer, and vary by scheme. [Unverified] Confirm the deadlines in the audit contract or scheme rules.

#### Corrective Action Response Template

| Element | Content |
| --- | --- |
| Finding reference and requirement | Cited clause and exact statement of the nonconformity |
| Containment and correction | Immediate action taken to control the effect and correct the occurrence |
| Root cause | Analysis method (5 Whys, fault tree, Ishikawa) and result |
| Extent | Whether other systems, sites, or projects are affected |
| Corrective action | Action that eliminates the cause, with owner and due date |
| Evidence of implementation | Updated procedure, training record, revised program, screenshot, record sample |
| Effectiveness check | How and when effectiveness will be confirmed |
| Status and closure | Accepted by auditor and date |

**Example**

*Finding:* Two production program changes in the last quarter lacked documented approval.

- *Correction:* Retroactive impact assessment performed, the changes were tested and approved, and the lack of prior approval was recorded as a deviation. Retroactive paperwork must be labeled as such and never dated as if created at the time.
- *Root cause:* The change tool allowed saving to production without an approval status check, and an urgent fix bypassed the process.
- *Corrective action:* Add an approval gate in the release procedure and the version-control workflow, define an emergency change path with after-the-fact review within 24 hours, and train engineers.
- *Effectiveness check:* Sample all changes for three months and confirm approvals precede release.

### Data Integrity and Electronic Records

For regulated environments and for any organization that relies on electronic records as audit evidence:

- Use **unique user accounts** and enforce role-based access. Shared accounts remove attributability.
- Keep **audit trails** that capture creation, modification, and deletion, with old and new values, user, and time. Audit trails must not be editable by the users whose actions they record.
- Synchronize clocks and document the time source and time-zone convention.
- Control **electronic signatures** so each signature links to a person, meaning (author, reviewer, approver), and time. In FDA-regulated settings, 21 CFR Part 11 may apply depending on the predicate rule. [Unverified] Confirm applicability with regulatory and quality specialists.
- Protect records with backup, integrity checking, and restore tests. Archive in formats that remain readable throughout the retention period (for example PDF/A for documents).
- Validate computerized systems that create or hold regulated records in proportion to risk.

### Retention of Records

Retention periods depend on regulation, certification scheme, contract, and product life. The table gives typical orders of magnitude only. [Unverified] Verify the period applicable to each record type with legal, quality, and regulatory staff.

| Record Type | Typical Retention Basis |
| --- | --- |
| Machinery technical file | A defined period after the last unit is placed on the market (commonly at least ten years in EU machinery rules) |
| Functional safety lifecycle documents | Life of the safety system, often with additional years after decommissioning |
| Management-system records | As defined by the organization and scheme, aligned with contract and legal needs |
| Food safety monitoring and verification records | Defined by regulation and scheme (for example a minimum of two years under US FSMA preventive controls) |
| Batch and process records in pharmaceutical manufacturing | Defined relative to batch expiry date by the applicable GMP rules |
| Calibration records | Usually through the life of the instrument plus the period needed to assess product impact |
| Program source, releases, and backups | Life of the installed system plus a defined period, with obsolescence planning for software and media |

### Documentation Metrics

| Metric | Definition | Use |
| --- | --- | --- |
| Documentation completeness | Approved and current required documents divided by total required documents | Readiness indicator |
| Evidence retrieval time | Average time to produce requested evidence | Retrievability |
| Overdue review rate | Documents past their review date divided by total | Currency |
| Audit finding rate | Findings per audit or per clause sampled | Trend of system health |
| Repeat finding rate | Findings recurring from earlier audits | Effectiveness of corrective action |
| Corrective action closure time | Mean days from finding to verified closure | Responsiveness |
| Configuration conformity | Machines with running version matching the released version divided by total machines | Integrity of version control |

Documentation completeness can be expressed as a weighted score:

$$R = \frac{\sum_i w_i s_i}{\sum_i w_i}$$

where $w_i$ is the weight of document category $i$ (reflecting risk or audit importance) and $s_i$ is its completeness score between 0 and 1. For example, weights of 3, 2, and 1 for safety, quality, and general documents with scores 0.95, 0.90, and 0.80 give $R = (2.85 + 1.80 + 0.80)/6 \approx 0.91$.

### Common Pitfalls

- Documentation created after the fact and dated to appear contemporaneous, which is a serious integrity failure.
- The running program does not match the released or documented version.
- Drawings, I/O lists, and program tags disagree because only one was updated.
- Test evidence lacks version identification, tester, date, or the result of retests after failures.
- Failed test cases deleted instead of retained with the retest.
- No traceability from requirements to tests, so completeness of testing cannot be shown.
- Shared engineering accounts, so changes cannot be attributed.
- Calibration certificates missing, expired, or not traceable for instruments used in acceptance tests.
- Backups that exist but have never been restored.
- Emergency changes that bypass approval with no after-the-fact review.
- Procedures describing an ideal process that staff do not follow.
- Over-reliance on a single person who holds all system knowledge.
- Assuming certification of one system, site, or edition automatically covers modified or new systems.
- Excessive documentation volume that hides the critical evidence and cannot be kept current.

### Audit Readiness Checklist

- [ ] Applicable standards, regulations, and contract requirements are listed with editions
- [ ] Controlled document set is approved, current, and indexed
- [ ] Requirements traceability matrix is complete and consistent with test records
- [ ] Release records, manifests, and checksums match installed PLC and HMI versions
- [ ] Source code is in version control with tagged releases and reviewed changes
- [ ] Backups are current, labeled, stored securely, and restore-tested
- [ ] Change requests, impact assessments, approvals, and regression evidence are complete
- [ ] Calibration status is current and traceable for all relevant instruments
- [ ] Training and competence records cover each role touching the system
- [ ] Access lists, role definitions, and audit trails are current and reviewed
- [ ] Safety function validation and proof-test records are complete
- [ ] Cybersecurity asset inventory, patch status, and zone diagrams are current
- [ ] Open findings from previous audits are closed with effectiveness evidence
- [ ] A pre-audit has been performed and gaps are tracked
- [ ] Logistics, confidentiality, safety induction, and access rules are arranged

**Conclusion**

Audit and certification success in PLC projects depends on a disciplined chain of evidence: requirements are defined and approved, work is performed under controlled procedures, verification and validation are recorded, releases are identifiable and reproducible, and changes are authorized and traceable. Documentation should be designed into the engineering workflow, with the PLC, version-control tools, historian, and manifests producing evidence automatically wherever possible. Because standards, editions, regulations, and scheme rules change, always confirm the current criteria and retention obligations with the certifying body, regulator, and customer before finalizing documentation plans.

**Related Topics**

- Requirements traceability and software configuration management for PLC projects
- FAT and SAT protocol design and execution
- Technical file compilation and EU declaration of conformity
- Functional safety lifecycle documentation (IEC 61508, IEC 61511, ISO 13849-1)
- IEC 62443 security documentation and zone-and-conduit modeling
- Electronic records, ALCOA+, and audit trail design
- Root-cause analysis and corrective action methods (5 Whys, 8D, fault tree)
- Internal audit programs and ISO 19011 techniques
- IQ/OQ/PQ validation in regulated industries
- Calibration management and measurement traceability
- Version control, release management, and backup strategies for control systems
- Document control systems and records retention policies