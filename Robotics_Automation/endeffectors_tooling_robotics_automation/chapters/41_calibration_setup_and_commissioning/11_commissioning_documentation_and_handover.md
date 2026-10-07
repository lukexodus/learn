## Commissioning Documentation and Handover


### Overview

When an end-effector system (gripper, vacuum tooling, tool changer, sensors, fluid-power and electrical connections, dress pack, and the software and parameters that drive them) has been installed, calibrated, and tested, the project is not finished until the **knowledge and evidence** behind it have been transferred to the people who will run and maintain it. **Commissioning documentation** is the controlled set of records that describes what was built (**as-built**), how it was configured (**as-configured**), and what was verified (**as-tested**). **Handover** is the formal transfer of the system, those records, spares, access, training, and responsibility from the project team to operations and maintenance.

Good documentation does four jobs:

1. **Operate and maintain:** operators and technicians can run, recover, and service the tooling without the project team.
2. **Reproduce:** the accepted configuration can be restored after a failure, a part replacement, or a software reload.
3. **Detect drift:** baseline values recorded at commissioning let later measurements show wear or damage (for example, a falling vacuum level or a changed sensor offset).
4. **Demonstrate conformity:** evidence supports acceptance, warranty decisions, audits, and regulatory or customer requirements.

**Key Points**

- Treat documentation as a **deliverable with acceptance criteria**, not as an afterthought. Define the required document list and quality level in the project plan, and review it at a gate before handover.
- Keep the three states distinct: **as-designed** (intent), **as-built** (what exists), and **as-configured/as-tested** (settings and evidence). Documents that mix them mislead maintenance staff.
- Record **baseline values with their measurement conditions and instrument identity**. A number without conditions (supply pressure, temperature, part, program version) cannot be compared later.
- Put everything under **document control**: unique IDs, revisions, status, approval, and a rule for changes after handover.
- Preserve the **configuration baseline** (programs, parameters, firmware, thresholds) with integrity checks such as file hashes, and store it where operations can retrieve it.
- Handover is a **process with gates**: completeness audit, training with competency check, formal meeting, signed acceptance, and transfer of responsibility with a defined support period.
- Standards and contracts define binding content. Examples to check for your project and region: IEC 82079-1 and ISO 20607 (instructions and instruction handbooks), ISO 10218-2 (information for use of robot systems), IEC 60204-1 (electrical equipment documentation), ISO 4414 (pneumatic systems) and ISO 1219 (fluid power symbols), and ISO 7200 (document header data fields). Confirm the editions that apply.

---

### Documentation Architecture

#### Document Families

| Family | Typical contents | Primary users |
| --- | --- | --- |
| **Design and as-built** | Assembly and detail drawings, 3D models, bill of materials (BOM), electrical schematics, pneumatic and vacuum circuit diagrams, interface drawings (robot flange, tool changer), cable and tube routing, tool data sheet (mass, center of mass, inertia, tool center point) | Maintenance, engineering |
| **Configuration baseline** | Robot programs and parameters, tool and payload data, I/O list and address map, fieldbus configuration, PLC logic, sensor scaling, vacuum and pressure thresholds, timers, firmware and software versions | Engineering, controls, maintenance |
| **Commissioning records** | Calibration and zeroing records, vacuum and pneumatic check records, dry run and cold run logs, site acceptance test (SAT) protocols and results, deviation and punch lists | Quality, engineering, customer |
| **Safety documentation** | Risk assessment, safety function list and verification and validation reports, emergency stop and protective-stop test records, residual risk and warnings, lockout points | Safety, operations, auditors |
| **Operation and maintenance** | Operating procedures, start-up and shutdown, fault recovery, changeover, preventive maintenance plan, consumable lists and intervals, troubleshooting guide, spare parts list | Operators, technicians |
| **Compliance and certificates** | Declarations and certificates from component suppliers, material or test certificates where required, instrument calibration certificates used during commissioning | Quality, regulatory |
| **Training** | Curriculum, materials, attendance, competency checks | Operations, HR/training |
| **Contractual** | Acceptance certificate, warranty terms, support agreement, change orders | Project management, procurement |

#### Package Structure

(svg_diagram) A handover package is organized around a controlled index.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 980 360" width="100%" font-family="sans-serif" font-size="12">
<title>Handover Package Structure (svg_diagram)</title>
<text x="490" y="24" text-anchor="middle" font-size="15" font-weight="bold">Handover Package Structure (svg_diagram)</text>
<rect x="380" y="150" width="220" height="70" rx="8" fill="#fff4e5" stroke="#333" stroke-width="2" />
<text x="490" y="178" text-anchor="middle" font-weight="bold">Controlled index</text>
<text x="490" y="196" text-anchor="middle">IDs, revisions, status, manifest</text>
<rect x="20" y="50" width="220" height="60" rx="6" fill="#e8f0fe" stroke="#333" />
<text x="130" y="76" text-anchor="middle">As-built design</text>
<text x="130" y="94" text-anchor="middle">drawings, schematics, BOM</text>
<rect x="380" y="50" width="220" height="60" rx="6" fill="#e8f0fe" stroke="#333" />
<text x="490" y="76" text-anchor="middle">Configuration baseline</text>
<text x="490" y="94" text-anchor="middle">programs, parameters, versions</text>
<rect x="740" y="50" width="220" height="60" rx="6" fill="#e8f0fe" stroke="#333" />
<text x="850" y="76" text-anchor="middle">Commissioning records</text>
<text x="850" y="94" text-anchor="middle">calibration, tests, SAT</text>
<rect x="20" y="260" width="220" height="60" rx="6" fill="#e6f4ea" stroke="#333" />
<text x="130" y="286" text-anchor="middle">Safety documentation</text>
<text x="130" y="304" text-anchor="middle">risk, validation, residual risk</text>
<rect x="380" y="260" width="220" height="60" rx="6" fill="#e6f4ea" stroke="#333" />
<text x="490" y="286" text-anchor="middle">Operation and maintenance</text>
<text x="490" y="304" text-anchor="middle">procedures, spares, schedule</text>
<rect x="740" y="260" width="220" height="60" rx="6" fill="#e6f4ea" stroke="#333" />
<text x="850" y="286" text-anchor="middle">Training and contract</text>
<text x="850" y="304" text-anchor="middle">records, acceptance, warranty</text>
<line x1="240" y1="85" x2="400" y2="148" stroke="#333" marker-end="url(#a4)" />
<line x1="490" y1="110" x2="490" y2="148" stroke="#333" marker-end="url(#a4)" />
<line x1="740" y1="85" x2="580" y2="148" stroke="#333" marker-end="url(#a4)" />
<line x1="240" y1="285" x2="400" y2="222" stroke="#333" marker-end="url(#a4)" />
<line x1="490" y1="260" x2="490" y2="222" stroke="#333" marker-end="url(#a4)" />
<line x1="740" y1="285" x2="580" y2="222" stroke="#333" marker-end="url(#a4)" />
</svg>

An example folder layout that mirrors these families (adapt names to the customer's document system):

```text
EOAT-0042_Handover_Rev-C/
├── 00_Index/                  document register, MANIFEST.json, open-items list
├── 01_AsBuilt_Design/         drawings, 3D models, BOM, schematics (electrical, pneumatic, vacuum)
├── 02_Configuration/          robot and PLC backups, parameter exports, I/O list, thresholds, versions
├── 03_Commissioning_Records/  calibration, zeroing, fluid-power checks, dry/cold run, SAT, punch list
├── 04_Safety/                 risk assessment, safety function validation, stop-test records
├── 05_Operation_Maintenance/  SOPs, recovery guide, PM plan, troubleshooting, spare parts list
├── 06_Compliance/             supplier certificates, instrument calibration certificates
├── 07_Training/               curriculum, materials, attendance and competency records
└── 08_Contract/               acceptance certificate, warranty and support terms
```

---

### Document Control

| Element | Requirement |
| --- | --- |
| **Unique identifier** | Every document has an ID that does not change between revisions |
| **Revision** | Revision letter or number, with date, author, and a short change description |
| **Status** | Draft, in review, approved, as-built, superseded. Only approved or as-built documents go in the handover package |
| **Approval** | Named reviewer and approver, with signature or an equivalent controlled record |
| **Applicability** | Which tool, serial number, software version, or site the document applies to |
| **Distribution** | Who holds controlled copies. Superseded copies are withdrawn or clearly marked |
| **Format and retention** | Native editable files and a read-only format for the record (for example PDF). Retention period per contract and regulation |
| **Change control** | A defined route to propose, review, approve, implement, and record changes after handover |

Use the document header fields in a consistent layout (ISO 7200 describes common data fields). A **document register** (spreadsheet or database) lists every document with its ID, title, revision, status, and location, and is itself a controlled document.

---

### As-Built Capture

During installation and commissioning, the design changes: a fitting is moved, a bracket is modified, a tube is re-routed, a sensor is replaced. If the drawings are not updated, the next technician works from a lie.

1. **Mark up on site.** Technicians annotate the working drawings (red-lining) at the moment of change, with date and initials.
2. **Reconcile.** The designer incorporates the mark-ups into a new revision and marks the status as **as-built**.
3. **Walk-down.** A second person compares the as-built documents with the physical installation (tool, cabling, tubing, labels, nameplates) and signs the verification.
4. **Reflect changes everywhere.** An item changed in the drawing must also change in the BOM, the I/O list, the spare parts list, and the manual.
5. **Record deviations from design** with the reason, because they are often the first suspects when something fails later.

**Tool data sheet.** One page per tool configuration that collects the data other systems depend on. Illustrative example:

```yaml
tool_id: EOAT-0042
revision: C
status: as-built
serial_number: SN-000123
robot_interface:
  flange_standard: "ISO 9409-1 (designation per interface drawing)"
  tool_changer: "master/tool pair, serial numbers per BOM"
mass_kg: 3.42                       # measured by weighing, instrument ID in record CAL-017
center_of_mass_mm: [2.0, -1.0, 78.0]  # in the sensor or flange frame defined on drawing D-0042-02
inertia_kgm2: {Ixx: 0.0041, Iyy: 0.0043, Izz: 0.0012}   # method and source stated in the record
tcp_mm_deg: {x: 0.0, y: 0.0, z: 185.0, rx: 0.0, ry: 0.0, rz: 0.0}  # verification record SAT-GM-01
fluid_power:
  supply_pressure_setting: "see record FP-003"
  vacuum_hold_safe_threshold: "see record FP-006"
sensors:
  - {id: S1, type: vacuum, scaling: "see I/O list rev C"}
  - {id: S2, type: force_torque, zero_record: "CAL-021"}
```

Values above are placeholders for illustration. Each real entry should point to the record that supports it.

---

### Configuration Baseline

The configuration baseline is the exact set of software, parameters, and settings that were tested and accepted. If it cannot be restored, the acceptance evidence no longer describes the running system.

| Item | What to capture |
| --- | --- |
| **Robot controller** | Full backup of programs, tool and payload data, frames, I/O configuration, safety configuration and its checksum or signature, limits, and software version |
| **PLC and fieldbus** | Project archive, I/O mapping, device configurations, module firmware, network addressing |
| **Tool-level devices** | Parameter exports from the vacuum generator, valve island, gripper controller, and sensors (thresholds, filters, scaling, IO-Link or similar parameters) |
| **Calibration data** | Force/torque calibration file and bias, payload identification results, vision calibration, TCP and frame data |
| **Thresholds and timers** | Part-present and hold-safe thresholds, hysteresis, timeouts, blow-off times |
| **Versions** | Firmware, software, and library versions with the build or release identifier |
| **Access** | Accounts, roles, and licences (handled securely, see below) |

**Integrity and traceability.** Store a **manifest** of the baseline files with a cryptographic hash (for example SHA-256) for each file. The manifest lets anyone later verify that the files in the package are the files that were accepted, and detect later modification.

**Example: manifest builder and verifier**

```python
import hashlib
import json
from datetime import datetime, timezone
from pathlib import Path

MANIFEST_NAME = "MANIFEST.json"

def sha256_file(path: Path, chunk: int = 1 << 20) -> str:
    h = hashlib.sha256()
    with path.open("rb") as f:
        for block in iter(lambda: f.read(chunk), b""):
            h.update(block)
    return h.hexdigest()

def build_manifest(root: str, tool_id: str, revision: str) -> dict:
    root_p = Path(root)
    files = {}
    for p in sorted(root_p.rglob("*")):
        if p.is_file() and p.name != MANIFEST_NAME:
            rel = p.relative_to(root_p).as_posix()
            files[rel] = {"size": p.stat().st_size, "sha256": sha256_file(p)}
    manifest = {
        "tool_id": tool_id,
        "revision": revision,
        "generated_utc": datetime.now(timezone.utc).isoformat(timespec="seconds"),
        "files": files,
    }
    (root_p / MANIFEST_NAME).write_text(json.dumps(manifest, indent=2), encoding="utf-8")
    return manifest

def verify_manifest(root: str) -> dict:
    root_p = Path(root)
    manifest = json.loads((root_p / MANIFEST_NAME).read_text(encoding="utf-8"))
    expected = manifest["files"]
    present = {p.relative_to(root_p).as_posix()
               for p in root_p.rglob("*") if p.is_file() and p.name != MANIFEST_NAME}
    missing = sorted(set(expected) - present)
    extra = sorted(present - set(expected))
    changed = sorted(rel for rel in set(expected) & present
                     if sha256_file(root_p / rel) != expected[rel]["sha256"])
    return {"missing": missing, "changed": changed, "extra": extra}

if __name__ == "__main__":
    build_manifest("EOAT-0042_Handover_Rev-C", "EOAT-0042", "C")
    print(verify_manifest("EOAT-0042_Handover_Rev-C"))
```

**Output (illustrative, immediately after building the manifest)**

```text
{'missing': [], 'changed': [], 'extra': []}
```

A non-empty `changed` list later means a file differs from the accepted baseline. That is not necessarily wrong (a legitimate change may have followed change control), but it must be explained and recorded. A hash proves identity of file content and not that the content is correct, so it complements review and testing and does not replace them.

**Parameter comparison.** Before and after any maintenance or software reload, export the device parameters and compare them with the baseline. A simple text diff on exported parameter files is often enough, provided the exports are in a stable, sorted format.

---

### Commissioning Records and Baseline Values

Each record should contain: identification (tool, serial, program version), date and time, who performed and witnessed it, **procedure reference**, **instrument ID and calibration reference**, **conditions** (supply pressure, temperature, part, speed), the measured values, the outcome, and any deviation.

Typical baseline values to hand over, with the conditions that make them comparable later (values are placeholders):

| Baseline item | Recorded as | Conditions to record |
| --- | --- | --- |
| Supply pressure at the tool | Value under flow and the regulator setting | Fastest cycle, reference gauge ID |
| Maximum vacuum at a sealed cup | Value in kPa gauge | Supply pressure, cup type and condition, ambient temperature |
| Evacuation time to hold-safe level | Time in seconds | Supply pressure, part, tubing configuration |
| Vacuum decay leak rate | L/min free air | Isolated volume, window of analysis |
| Gripper open and close times | Milliseconds per direction | Supply pressure, flow-control settings |
| Measured grip force | Newtons | Pressure, finger length, instrument ID |
| Force/torque sensor bias and payload data | Bias vector, mass, center of mass | Pose set used, zeroing procedure, temperature |
| Tool changer repeatability | A repeatability radius and the sample size | Measurement method and instrument |
| Cycle time | Mean, 95th and 99th percentile | Program version, speed, part |
| Handling success | Cycles and failures with the confidence bound | Part set, duration |
| Cup and filter state | Part numbers, photographs, condition, installation date | Date, operating hours |

Use the same measurement methods in later periodic checks so the numbers are comparable. Where a limit exists, record both the **as-found** value (before any adjustment) and the **as-left** value (after adjustment) during later maintenance.

---

### Punch List and Open Items

At handover there are almost always open items. Handle them explicitly:

| Field | Content |
| --- | --- |
| **ID and description** | What is open |
| **Class** | Critical, major, or minor (as defined by the contract) |
| **Origin** | Test, inspection, or review that found it |
| **Owner and due date** | A named person and a date |
| **Interim measure** | Workaround or restriction in force until closure |
| **Closure evidence** | Record or retest result that proves it is closed |
| **Status** | Open, in progress, closed, accepted as is (with approver) |

Safety-critical items should be closed before handover. Remaining items should have an agreed owner, date, and interim measure, and the acceptance certificate should reference the list and its revision.

---

### Operation and Maintenance Documentation

The maintenance team needs procedures that match the installed system.

| Document | Content |
| --- | --- |
| **Operating procedure** | Start-up, normal operation, shutdown, changeover, and the limits of operator adjustments |
| **Fault recovery guide** | For each alarm: likely causes, safe actions, how to restore a defined state (including parts held in the tool and pressurized lines), and when to call for support |
| **Preventive maintenance plan** | Task, interval (time, cycles, or condition), tools, expected results, record to keep |
| **Replacement procedures** | Cup, filter, finger, seal, valve, and sensor replacement with the post-replacement verification (for example vacuum level and hold-safe check) |
| **Troubleshooting guide** | Symptom, causes, checks, and remedies, written for the actual components |
| **Spare parts list** | Part numbers, quantities, criticality, lead times, and suppliers |
| **Consumables and lifetime data** | Expected life and the basis (supplier data or measured), and how wear is detected |
| **Lockout and energy isolation** | Isolation points, depressurization steps, verification steps |
| **Safety information** | Hazards, warnings, protective measures, and residual risks, in the form required by the applicable regulation or standard |

Write instructions for the **intended reader**: short numbered steps, one action per step, explicit expected results, warnings placed before the step they concern, and consistent terminology with the labels on the machine.

#### Spare Parts Planning

Spare-part quantities can be estimated from the expected demand during the replenishment lead time. If failures or replacements of a part occur at rate $\lambda$ per replenishment interval (a Poisson assumption, which is an approximation), the probability that demand does not exceed a stock of $s$ is

$$P(N\le s)=\sum_{k=0}^{s}\frac{e^{-\lambda}\lambda^{k}}{k!}$$

Choose the smallest $s$ that meets the required service level. For example, a tool with expected demand $\lambda=3.2$ cups per replenishment interval needs $s=6$ to reach about 95 % (cumulative probability about 0.955). Adjust for part criticality, cost, shelf life, and the consequence of a stock-out.

```python
import math

def spares_needed(lam: float, service_level: float = 0.95) -> int:
    """Smallest stock s with P(Poisson(lam) <= s) >= service_level."""
    cdf, k = 0.0, 0
    term = math.exp(-lam)
    while True:
        cdf += term
        if cdf >= service_level:
            return k
        k += 1
        term *= lam / k

print(spares_needed(3.2, 0.95))
```

**Output (illustrative)**

```text
6
```

---

### Training and Competency

Training should be **role-based** and verified, not just attended.

| Role | Content | Verification |
| --- | --- | --- |
| **Operators** | Normal operation, status indications, alarm meanings, safe recovery, changeover, daily checks | Hands-on exercise: recover from defined faults, perform a changeover |
| **Maintenance technicians** | Preventive maintenance, replacement and post-replacement verification, troubleshooting, energy isolation, parameter checks against the baseline | Hands-on replacement of a cup or filter and verification of the baseline values |
| **Controls and robot engineers** | Program structure, tool parameters, I/O map, backups and restore, change control | Restore the baseline on a test system and verify with the manifest |
| **Supervisors and safety staff** | Safety functions, restrictions, residual risk, escalation | Walk-through of the safety documentation and a stop-test observation |

Record attendance, the materials used, and the competency result. Provide quick-reference cards at the machine (alarm list, recovery steps, key setpoints) in addition to the full manuals.

---

### Handover Process

```mermaid
flowchart TD
    A["Define document list, quality level and format in the project plan"] --> B["Collect and update documents during commissioning"]
    B --> C["As-built walk-down and configuration baseline backup"]
    C --> D["Pre-handover completeness audit"]
    D --> E{"Package complete and approved?"}
    E -- "No" --> F["Complete, correct and re-audit"]
    F --> D
    E -- "Yes" --> G["Role-based training with competency checks"]
    G --> H["Handover meeting: review package, open items, support terms"]
    H --> I{"Acceptance criteria met?"}
    I -- "No" --> J["Record gaps, assign owners, agree retest or reaudit"]
    J --> H
    I -- "Yes" --> K["Sign acceptance certificate and transfer responsibility"]
    K --> L["Support period with defined response and issue tracking"]
    L --> M["Final close-out, lessons learned and archive"]
```

#### Pre-Handover Completeness Audit

Check the package against the agreed document list. A simple completeness metric is

$$\text{Completeness}=\frac{N_{approved}}{N_{required}}$$

where $N_{required}$ is the number of documents on the agreed list and $N_{approved}$ the number delivered at approved or as-built status. The target for handover is normally 100 % for safety-relevant and baseline documents, with any exception explicitly accepted in writing. A percentage alone can hide a missing critical document, so also review the safety, baseline, and recovery documents individually.

Audit questions:

- Does each document apply to the delivered serial number, program version, and site?
- Do drawings, BOM, I/O list, and spare parts list agree with each other and with the installed system (spot-check by walk-down)?
- Can the configuration baseline be restored on a test device, and does the manifest verify?
- Are all instrument calibration certificates referenced in the test records present and valid for the test dates?
- Are the operating and recovery instructions consistent with how the tool actually behaves in tests?
- Are warnings, labels, and nameplates consistent with the documentation?

#### Handover Meeting

Participants: project team, supplier, operations, maintenance, quality, safety, and the customer representative who can sign. Agenda items:

1. Scope delivered and the configuration baseline identity (tool IDs, serial numbers, versions).
2. Walk through the package index and the as-built differences from the design.
3. Commissioning and acceptance results and the baseline values.
4. Open items, owners, due dates, and interim measures.
5. Safety information, residual risks, restrictions on use.
6. Maintenance plan, spares, and consumables.
7. Support arrangements: contacts, response times, remote access rules, and the duration of the support period.
8. Warranty start, scope, and exclusions.
9. Acceptance decision and signatures.

#### Acceptance and Transfer of Responsibility

Contracts commonly distinguish **provisional acceptance** (the system is accepted for use, with defined open items) from **final acceptance** (after the open items are closed and a support or warranty period has elapsed). [Inference]: the terms, timings, and consequences are contract-specific, so confirm them in the agreement. The acceptance certificate should reference the exact package revision, the configuration baseline and its manifest, the SAT results, and the open-items list revision. From the moment of transfer, **change control belongs to the owner**, and any change to the tool, program, or parameters is recorded against the accepted baseline.

#### Access, Credentials, and Data

- Hand over **administrative access** (controllers, PLCs, devices, network equipment, engineering software, licences) through a secure, recorded process, and never in the document package in plain text.
- **Remove or disable** temporary commissioning accounts, default passwords, remote-access tunnels, and test bypasses, and record that this was done.
- Provide the **network diagram**, IP addressing plan, and open-port list so that the owner's IT and security teams can assess and monitor the equipment.
- Transfer **data ownership and retention rules** for logs and process data collected during commissioning.
- Confirm that **licences** for engineering tools and software options are in the owner's name or covered by agreement.
- Confirm that **forced I/O, simulated signals, and bypasses** used during testing are removed and that the controller is in its normal configuration.

---

### Post-Handover Support and Living Documentation

- **Support period (hypercare):** an agreed period after handover with defined contacts and response times, during which early failures and documentation gaps are corrected quickly. Track every issue with a root cause and the document or procedure that needs updating.
- **Periodic re-verification:** repeat selected baseline measurements at defined intervals (supply pressure, vacuum level, evacuation time, leak rate, grip force, sensor zero) and compare them with the handover values. Trends show wear or damage before production is affected.
- **Change management:** every change to hardware, programs, parameters, or consumable types is reviewed, approved, implemented, verified, and recorded, and the affected documents are revised.
- **Backups:** schedule backups of programs and parameters, and test restoration periodically.
- **Lessons learned:** capture what worked and what failed during commissioning (including documentation problems) and feed it into the templates and procedures for the next project.
- **Decommissioning notes:** record stored-energy removal, hazardous materials, and disposal information for the end of life.

---

### Common Documentation and Handover Deficiencies

| Deficiency | Consequence | Prevention |
| --- | --- | --- |
| Drawings not updated to as-built | Maintenance errors, wrong spare parts | As-built mark-up at the moment of change, and a walk-down verification |
| Baseline values without conditions or instruments | Values cannot be compared later | Use record templates with mandatory condition and instrument fields |
| Configuration baseline not backed up, or backup untested | Unable to restore after a failure | Back up at handover, verify the manifest, and test a restore |
| Parameters changed after the test with no record | Accepted state differs from running state | Change control and a final baseline comparison |
| Documents for the wrong serial number or version | Wrong procedures applied | Applicability fields and a revision check in the audit |
| Manuals written like design reports | Operators cannot use them | Task-based instructions written for the intended reader and tested by a user |
| Safety information missing or generic | Residual risks unmanaged | Review safety documents against the risk assessment, and test the recovery procedures |
| Spare parts list incomplete | Long downtime | Review with maintenance, set quantities from demand and criticality |
| Open items with no owner | Items never close | Assign owner, date, and interim measure for each |
| Temporary access, bypasses, or forced I/O left in place | Security and safety exposure | Include removal in the handover checklist with a controller-side check |
| Training attendance recorded without competency | Operators unable to recover from faults | Hands-on competency checks |
| Single point of knowledge | Dependence on one person | Documented procedures and cross-training |

---

### Handover Checklist (Summary)

1. Document list agreed, and the package complete at approved or as-built status, verified by a completeness audit.
2. As-built walk-down signed, with design deviations recorded.
3. Configuration baseline (robot, PLC, devices, calibration, thresholds, versions) backed up, manifest generated, and a restore tested.
4. Commissioning, calibration, fluid-power, dry run, cold run, and SAT records included with instrument references and baseline values.
5. Safety documentation, validation reports, stop-test records, and residual risk information included and consistent with the installed system.
6. Operating, recovery, and maintenance procedures delivered and checked by their intended users.
7. Spare parts and consumables delivered or on order, with a justified stocking list.
8. Training delivered with competency checks recorded.
9. Open items listed with class, owner, due date, interim measure, and agreed closure evidence.
10. Credentials and licences transferred securely, temporary access removed, and test bypasses confirmed removed.
11. Support period, warranty, and escalation path defined in writing.
12. Acceptance certificate signed by authorized representatives and referencing the exact package and baseline revisions.

**Conclusion**

Commissioning documentation and handover convert a working installation into a maintainable, auditable asset. The essential ingredients are a document set defined in advance, strict separation of as-designed, as-built, and as-configured information, a configuration baseline protected by integrity checks, baseline measurements recorded with their conditions and instruments, procedures written for the people who will use them, training verified by competency checks, and a handover process with explicit gates, open-item control, and a defined support period. After transfer, the same discipline continues through change control, periodic re-verification, and backups. The formulas, thresholds, and templates here are planning examples, and the contract, applicable standards and regulations, and the equipment manufacturers' documentation define the binding requirements for a specific project.

**Related Topics**

- Technical file and conformity documentation for robotic machinery
- Instruction handbooks and user-information design (IEC 82079-1, ISO 20607)
- Configuration management and baselining for robot and PLC software
- Preventive maintenance planning and condition monitoring for end-effectors
- Spare parts optimization and consumable life tracking
- Change management and management of change (MOC) procedures
- Cybersecurity handover for industrial automation equipment
- Training program design and competency assessment for automation staff
- Lessons-learned capture and commissioning process improvement
- Digital twin and asset-information models for tooling records