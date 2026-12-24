## Configuration and Change Management

<syllabot_broad_topic/>

### Overview

A **Cyber-Physical System (CPS)** couples computation, networking, and physical processes. In Industry 4.0 environments (smart factories, robotic cells, AGVs, predictive-maintenance platforms, digital-twin-driven lines), a single installation contains mechanical assemblies, electrical hardware, PLC programs, firmware, containers, network configurations, parameter sets, ML models, digital twin models, and documentation. These elements evolve at different rates, are supplied by different vendors, and remain in service for 10-30 years. Without discipline, the installed system drifts away from what was designed, verified, and certified.

Two closely coupled disciplines address this:

- **Configuration Management (CM):** the technical and administrative discipline of identifying, controlling, recording, and auditing the functional and physical characteristics of a system and its elements throughout the lifecycle, so that the configuration at any time is known, reproducible, and consistent with its documentation.
- **Change Management:** the controlled process of proposing, evaluating, approving, implementing, verifying, and recording modifications, so that changes achieve their purpose without unacceptable side effects on safety, security, timing, compliance, or cost.

CM provides the **known state**; change management governs **transitions between states**.

**Key Points**

- CM in CPS spans **hardware, software, firmware, models, data, parameters, network configuration, and documents**, plus the mapping to physical serial-numbered assets in the field.
- The four classical CM activities are **identification, control, status accounting, and audit/verification**, defined in standards such as ISO 10007, ISO/IEC/IEEE 15288, and the EIA-649 family.
- Change control must include **safety, security, timing, and physical impact analysis**, not only cost and schedule.
- **Baselines** and **versioned, traceable artifacts** make impact analysis, regression scoping, and certification evidence possible.
- Over-the-air (OTA) updates, containerized automation, and ML model retraining make change management continuous in Industry 4.0.

---

### Why CM and Change Management Matter in CPS

| Driver | CPS Example |
| --- | --- |
| Safety assurance | A modified safety PLC program invalidates the certified safety function unless re-verified |
| Reproducibility | Reconstructing exactly which firmware and parameters ran when a defect occurred |
| Multi-vendor integration | Drive firmware update from a supplier changes timing on the fieldbus |
| Regulatory and audit demands | Demonstrating controlled modification under IEC 61508, ISO 13849 practice, IEC 62443, or ISO 26262 |
| Long lifecycle | Spare parts substitution and obsolescence over decades |
| Fleet management | Hundreds of machines with different hardware revisions and firmware versions |
| Security hygiene | Timely, verified patching without breaking production |
| Cross-discipline consistency | Mechanical, electrical, and software revisions must stay compatible |
| Traceability | Linking requirements, designs, tests, and deployed versions |
| Cost control | Preventing uncontrolled scope growth and rework |

---

### Core Concepts and Terminology

| Term | Definition |
| --- | --- |
| **Configuration Item (CI)** | Any element placed under formal configuration control (requirement set, model, source file, PLC project, firmware image, parameter file, hardware revision, test procedure, document) |
| **Configuration identification** | Selecting CIs, assigning unique identifiers and versions, and defining their structure |
| **Baseline** | A formally reviewed and agreed snapshot of a set of CIs that serves as the basis for further work; changes require formal control |
| **Configuration control** | Managing changes to baselined CIs through a defined process |
| **Configuration status accounting (CSA)** | Recording and reporting the state of CIs, baselines, and change requests |
| **Configuration audit** | Verifying that the configuration matches its documentation (functional and physical configuration audits) |
| **Change Request (CR) / Engineering Change Request (ECR)** | Formal proposal to change a baselined item |
| **Engineering Change Order (ECO) / Notice (ECN)** | Approved instruction to implement a change |
| **Change Control Board (CCB)** | Body that reviews and decides on changes |
| **Variant / Revision / Version** | Parallel alternatives, sequential updates of the same item, and identified states of an item, respectively |
| **Bill of Materials (BOM)** | Structured list of parts; **EBOM** (engineering), **MBOM** (manufacturing), **SBOM** (software) |
| **As-designed / as-built / as-maintained / as-operated** | Configuration views across the lifecycle |
| **Deviation / waiver** | Approved, usually temporary, departure from a baseline requirement |
| **Release** | Approved, versioned set of CIs authorized for use or deployment |
| **Effectivity** | The serial numbers, dates, or lots to which a change applies |

---

### Configuration Management Activities

```mermaid
flowchart LR
    P[CM Planning] --> I[Identification]
    I --> C[Control]
    C --> S[Status Accounting]
    S --> A[Audit and Verification]
    A --> R[Release and Deployment Management]
    R --> I
    C -. change requests .-> CCB[Change Control Board]
    CCB -. decisions .-> C
```

#### 1. CM Planning

A **Configuration Management Plan (CMP)** defines scope, CI selection criteria, naming and versioning rules, baselines and their timing, roles, tools, change classes, audit schedule, supplier CM requirements, and records to be retained. Its rigor scales with risk: safety-critical items receive stricter control than prototypes.

#### 2. Configuration Identification

Select CIs at a granularity that supports control, traceability, and reuse. Too coarse hides changes; too fine creates administrative burden.

| CI Class | Examples |
| --- | --- |
| Requirements and architecture | Requirement sets, SysML/Capella models, interface control documents |
| Software | Source repositories, PLC projects (IEC 61131-3, IEC 61499), libraries, container images |
| Firmware | Drive, sensor, safety controller images with checksums |
| Hardware | Drawings, schematics, PCB revisions, part numbers, BOMs |
| Configuration data | Parameter sets, recipes, calibration data, network and TSN schedules, firewall rulesets, OPC UA information models |
| Models and data | Simulation and digital twin models, ML models, training and evaluation datasets, data pipelines |
| Verification assets | Test procedures, test scripts, HIL rig configurations, results |
| Assurance artifacts | Hazard analyses, threat analyses, safety and security cases |
| Documentation | Manuals, work instructions, maintenance procedures |
| Tools | Compiler versions, code generators, IDE versions, licenses (tool qualification concerns) |

**Identification conventions** should give every CI a unique ID, a version scheme, an owner, a type, and a status. Semantic versioning (MAJOR.MINOR.PATCH) is common for software and interface definitions; hardware typically uses part number plus revision letter.

#### 3. Configuration Control

Changes to baselined CIs pass through the change process (see below). Technical practices include branching and merging strategies, protected branches, code review, signed commits and releases, artifact repositories, and immutable release artifacts.

#### 4. Configuration Status Accounting

Maintains a queryable record answering: What is the current version of each CI? What baselines exist? Which changes are open, approved, implemented, or verified? Which serial numbers carry which versions? Typical outputs are baseline reports, change logs, version registries, and fleet inventories.

#### 5. Configuration Audit

| Audit | Question |
| --- | --- |
| **Functional Configuration Audit (FCA)** | Does the product meet its specified functional and performance requirements (evidence from verification)? |
| **Physical Configuration Audit (PCA)** | Does the as-built configuration match the released design documentation? |
| **Baseline/consistency audit** | Are CIs, versions, and links consistent across systems and repositories? |
| **Supplier audit** | Do delivered items match agreed versions and evidence? |
| **Field configuration audit** | Does the installed system match the approved deployment record? |

---

### Baselines in the CPS Lifecycle

| Baseline | Typical Content | Established At |
| --- | --- | --- |
| Requirements (functional) baseline | Approved system requirements and interfaces | Requirements review |
| Architecture/allocated baseline | Architecture, subsystem requirements, ICDs | Architecture/design review |
| Design (product) baseline | Detailed designs, code, drawings, BOMs | Critical design review |
| Verification baseline | Test procedures, acceptance criteria | Test readiness review |
| Release/production baseline | Released hardware, software, firmware, parameters | Release approval |
| Operational baseline | Installed configuration at each site | Site acceptance, commissioning |
| Maintenance baseline | Updated baselines after approved changes | After each approved modification |

```mermaid
flowchart LR
    RB[Requirements Baseline] --> AB[Architecture Baseline]
    AB --> DB[Design Baseline]
    DB --> VB[Verification Baseline]
    VB --> PB[Production Release Baseline]
    PB --> OB[Operational Baseline per Site]
    OB --> MB[Maintenance Baselines]
    MB --> OB
```

Trace links should reference **specific versions or baselines**, never "latest", because a link to "latest" silently changes meaning.

---

### Configuration Management Across CPS Domains

| Domain | Specific CM Concerns |
| --- | --- |
| **Mechanical** | CAD/PLM revisions, drawing control, material and tolerance changes, form-fit-function assessment for substitutions |
| **Electrical** | Schematic and wiring revisions, component alternates, cabinet layout, cable labeling |
| **PLC/control software** | Project versioning, library versions, online-vs-offline program differences, compare-and-verify against controller contents |
| **Firmware** | Signed images, secure boot chains, rollback protection, compatibility matrix with hardware revisions |
| **Embedded/edge software** | Reproducible builds, containers with pinned digests, OTA packages |
| **Network** | Switch, router, firewall, TSN, VLAN configuration; infrastructure-as-code |
| **Safety configuration** | Safety parameter checksums (CRCs), safety program signatures, validated parameter records |
| **Security** | Certificates, key lifecycle, allow-lists, patch levels |
| **Data/ML** | Dataset versions and provenance, model versions, feature pipelines, drift monitors |
| **Digital twin/simulation** | Model versions synchronized with physical asset revisions, fidelity assumptions |
| **Documentation** | Controlled manuals and procedures aligned with the installed version |

#### Multiple BOM Views

| BOM | Purpose |
| --- | --- |
| EBOM | What engineering designed |
| MBOM | What manufacturing builds, including assembly sequence and consumables |
| SBOM | Software components and dependencies (supports vulnerability management; formats such as SPDX and CycloneDX are commonly used) |
| Service BOM | Replaceable units and spares for maintenance |
| As-built record | Serial numbers, lots, firmware, and calibration per delivered unit |

---

### Change Management Process

```mermaid
flowchart TD
    A[Change Need Identified: defect, feature, regulation, obsolescence, vulnerability] --> B[Raise Change Request]
    B --> C[Classify: class, urgency, safety and security relevance]
    C --> D[Impact Analysis over Traceability Links]
    D --> E[Effort, Risk, Verification Scope Estimate]
    E --> F{CCB Decision}
    F -- Reject or Defer --> G[Record Rationale and Close]
    F -- Request More Info --> D
    F -- Approve --> H[Plan and Implement Change]
    H --> I[Verify: regression, safety, security, timing checks]
    I --> J{Verification Passed?}
    J -- No --> H
    J -- Yes --> K[Update Baselines, Links, Documentation]
    K --> L[Release and Deploy with Effectivity]
    L --> M[Post-Change Review and Field Monitoring]
```

#### Step-by-Step Description

1. **Identify and raise.** Capture the reason, originator, affected CIs, proposed solution, urgency, and affected products or sites. Assign a unique ID.
2. **Classify.** Common dimensions:
   - *Class:* corrective, adaptive, perfective, preventive, regulatory.
   - *Significance:* Class I/major (affects form, fit, function, safety, or interfaces) vs. Class II/minor (documentation, non-functional).
   - *Relevance:* safety-relevant, security-relevant, timing-relevant, certification-relevant.
   - *Urgency:* routine, expedited, emergency.
3. **Impact analysis.** Determine the impact set across requirements, architecture, interfaces, software, hardware, parameters, tests, safety and security cases, documents, and the deployed base (see below).
4. **Estimate.** Effort, cost, schedule, downtime, verification scope, and risk.
5. **Decide.** The CCB approves, rejects, defers, or requests modification, and records rationale.
6. **Implement.** Work under version control on a branch or working baseline, with peer review.
7. **Verify.** Run targeted regression, safety, security, and timing tests scoped by the impact set.
8. **Update baselines and records.** Update trace links, documentation, parameter records, and the CM database; resolve suspect links.
9. **Release and deploy.** Deploy with defined **effectivity** and a rollback plan.
10. **Post-change review.** Compare predicted and actual impact; monitor field behavior; feed lessons back.

#### Change Classes and Approval Paths

| Class | Example | Typical Path |
| --- | --- | --- |
| Standard (pre-approved) | Routine calibration within validated limits | Documented procedure, record only |
| Minor | Documentation correction; non-functional UI text | Lightweight review by owner |
| Major | Control logic change; new firmware; network rule change | Full CCB with impact analysis and verification plan |
| Safety-relevant | Any change to a safety function, safety parameters, or SIL/PL-rated component | CCB with safety engineer; possible independent assessment; safety case update |
| Security-relevant | New remote access path, certificate policy change | CCB with security engineer; threat model update |
| Emergency | Fix for active hazard or exploited vulnerability | Expedited approval with mandatory retrospective review and full verification afterward |

Risk-based triage should determine the path; **size of the change is not a reliable proxy for its risk**, since a one-line parameter edit can defeat a safety function.

---

### Change Impact Analysis in CPS

Impact analysis uses the traceability graph plus expert review to determine what is affected.

| Impact Dimension | Question |
| --- | --- |
| Functional | Which behaviors and modes change? |
| Timing | Are WCET, network load, or end-to-end latency budgets affected? |
| Safety | Is any safety function, integrity target, or hazard mitigation affected? Is the hazard analysis still valid? |
| Security | Is the attack surface, zone/conduit design, or security level changed? |
| Physical | Are mass, thermal load, stopping distance, or sensor placement affected? |
| Interfaces | Are protocols, data models, connectors, or mounts affected? Are counterparts compatible? |
| Reliability | Are failure rates, redundancy assumptions, or maintenance intervals affected? |
| Human factors | Are HMI, alarms, procedures, or training affected? |
| Data/ML | Are model behavior, data pipelines, or drift monitors affected? |
| Compliance | Is certification or declaration of conformity affected? |
| Deployed base | Which serial numbers are affected, and can they be updated safely? |

**Direct**, **indirect (ripple)**, and **emergent** impacts should all be considered. Emergent impacts (timing interactions, resource contention, safety-security interactions) usually have no explicit trace link and depend on expert review.

Quality of an impact analysis can be measured after the fact using the candidate impact set (CIS) and the actual impact set (AIS):

$$\text{Precision} = \frac{|CIS \cap AIS|}{|CIS|}, \qquad \text{Recall} = \frac{|CIS \cap AIS|}{|AIS|}$$

For safety-relevant changes, recall is generally weighted above precision, because a missed impact can leave an unverified safety change.

#### Verification Scope by Change Type

| Change Type | Typical Re-verification Scope |
| --- | --- |
| Documentation only | Review of affected documents |
| Parameter or calibration | Tests sensitive to that parameter; limit and interlock checks |
| Non-safety software | Regression on affected modules and interfaces; timing check |
| Safety function or safety parameter | Full re-verification of the function; safety case update; independent assessment as required |
| Hardware substitution (claimed equivalent) | Equivalence evidence; environmental, EMC, and interface tests |
| Network or protocol | Latency, jitter, failure-mode tests; security review |
| Firmware from supplier | Release-note review, compatibility matrix, regression, timing and safety checks |
| ML model retraining | Accuracy on held-out and edge-case data, drift baselines, resource and latency checks |
| Regulatory change | Gap analysis against updated requirements |

---

### Traceability Integration

CM and change management depend on the trace graph linking needs, requirements, design, code, hardware, tests, evidence, and deployed versions.

```mermaid
stateDiagram-v2
    [*] --> Valid
    Valid --> Suspect: upstream CI changed
    Suspect --> Valid: reviewed, confirmed unaffected
    Suspect --> Updated: downstream CI modified
    Updated --> Valid: link re-baselined
    Valid --> Broken: linked CI deleted
    Broken --> Valid: link repaired or removed
```

**Suspect-link handling:** when an upstream CI changes, downstream links are flagged until reviewed. Tools such as DOORS Next, Polarion, Jama Connect, and Codebeamer support this.

---

### Configuration Management Data Model

A machine-readable record for a CI and a baseline supports automation and audit.

```yaml
configuration_item:
  id: CI-FW-DRV-0042
  name: Drive controller firmware
  type: firmware
  version: 3.4.1
  hardware_compat: ["DRV-100 rev C", "DRV-100 rev D"]
  owner: controls-integration-lead
  supplier: vendor-b
  artifact:
    file: drv_fw_3.4.1.bin
    sha256: "<recorded at release>"
    signature: "<vendor signature reference>"
  status: released
  safety_relevant: true
  trace_up: [SW-REQ-031, HW-REQ-007]
  verified_by: [TC-031, TC-112]
  change_requests: [CR-2025-0187]
---
baseline:
  id: BL-PROD-2.7
  type: production-release
  approved_by: ccb-2025-11-14
  items:
    - {id: CI-FW-DRV-0042, version: 3.4.1}
    - {id: CI-PLC-PROJ-0007, version: 5.2.0}
    - {id: CI-SAFEPARAM-0003, version: 2.0.0, crc: "<recorded>"}
    - {id: CI-NETCFG-0011, version: 1.8.0}
    - {id: CI-MODEL-ANOM-0002, version: 4.1.0}
  effectivity:
    serial_range: "M1000-M1250"
```

Hash values and signatures are placeholders that are recorded by the release pipeline; they must be generated from the actual artifact, never typed by hand.

---

### Automating CM Checks

#### Baseline Consistency and Drift Detection

The following Python sketch compares a released baseline against a field inventory to find drift, unapproved versions, and missing items.

```python
from dataclasses import dataclass

@dataclass(frozen=True)
class Item:
    ci_id: str
    version: str
    digest: str

baseline = {
    "CI-FW-DRV-0042":    Item("CI-FW-DRV-0042", "3.4.1", "a1f3"),
    "CI-PLC-PROJ-0007":  Item("CI-PLC-PROJ-0007", "5.2.0", "9bc2"),
    "CI-SAFEPARAM-0003": Item("CI-SAFEPARAM-0003", "2.0.0", "77de"),
    "CI-NETCFG-0011":    Item("CI-NETCFG-0011", "1.8.0", "c410"),
}

field = {
    "M1001": {
        "CI-FW-DRV-0042":    Item("CI-FW-DRV-0042", "3.4.1", "a1f3"),
        "CI-PLC-PROJ-0007":  Item("CI-PLC-PROJ-0007", "5.2.0", "9bc2"),
        "CI-SAFEPARAM-0003": Item("CI-SAFEPARAM-0003", "2.0.0", "77de"),
        "CI-NETCFG-0011":    Item("CI-NETCFG-0011", "1.8.0", "c410"),
    },
    "M1002": {
        "CI-FW-DRV-0042":    Item("CI-FW-DRV-0042", "3.3.9", "0fe1"),   # old version
        "CI-PLC-PROJ-0007":  Item("CI-PLC-PROJ-0007", "5.2.0", "ffff"),  # digest mismatch
        "CI-SAFEPARAM-0003": Item("CI-SAFEPARAM-0003", "2.0.0", "77de"),
        # network config missing
    },
}

def audit(baseline, field):
    findings = []
    for serial, installed in field.items():
        for ci_id, expected in baseline.items():
            got = installed.get(ci_id)
            if got is None:
                findings.append((serial, ci_id, "MISSING"))
            elif got.version != expected.version:
                findings.append((serial, ci_id,
                                 f"VERSION {got.version} != {expected.version}"))
            elif got.digest != expected.digest:
                findings.append((serial, ci_id, "DIGEST MISMATCH (unapproved modification?)"))
        for ci_id in installed:
            if ci_id not in baseline:
                findings.append((serial, ci_id, "NOT IN BASELINE"))
    return findings

for serial, ci, msg in audit(baseline, field):
    print(f"{serial}: {ci}: {msg}")
```

**Output**

```plaintext
M1002: CI-FW-DRV-0042: VERSION 3.3.9 != 3.4.1
M1002: CI-PLC-PROJ-0007: DIGEST MISMATCH (unapproved modification?)
M1002: CI-NETCFG-0011: MISSING
```

A digest mismatch with an unchanged version number is a particularly important finding: it indicates an **unrecorded modification**, such as a PLC program edited online without going through change control.

#### Change Request Gate in CI/CD

```yaml
# .gitlab-ci.yml (illustrative)
change-control-gate:
  stage: verify
  script:
    - python tools/check_change_link.py --commit "$CI_COMMIT_SHA"   # commit references an approved CR
    - python tools/check_trace.py --requirements reqs/ --tests tests/
    - python tools/check_safety_params.py --params safety/params.yaml
    - python tools/generate_sbom.py --out sbom.json
  rules:
    - if: '$CI_PIPELINE_SOURCE == "merge_request_event"'
```

Typical gate checks: every change references an approved CR; modified safety-relevant CIs require designated reviewers; requirements changed without linked test updates are flagged; SBOM generated and scanned for known vulnerabilities; artifacts are built reproducibly and signed.

---

### Release and Deployment Management

| Practice | Description |
| --- | --- |
| **Release baselines** | Approved set of CI versions released together, with release notes and known limitations |
| **Reproducible builds** | Same inputs produce the same artifact; pin compilers, libraries, and container digests |
| **Signed artifacts** | Cryptographic signatures verified by devices (secure boot, code signing) |
| **Staged rollout** | Lab, pilot line, canary group, then fleet |
| **Shadow mode** | New logic (for example, an ML model) runs alongside the old without acting |
| **Rollback plan** | Verified ability to return to the previous baseline, including data and parameter compatibility |
| **Maintenance windows** | Changes applied during planned downtime with safe-state handling |
| **Effectivity control** | Deploy only to the serial numbers and hardware revisions the change is validated for |
| **Compatibility matrix** | Supported combinations of hardware revision, firmware, software, and configuration |
| **Deployment records** | Who, what, when, where, which version, and approval reference |

```mermaid
flowchart LR
    B[Build and Sign Artifacts] --> V[Verification: HIL, regression, security scan]
    V --> R[Release Baseline and Notes]
    R --> L[Lab Deployment]
    L --> P[Pilot Line, Shadow Mode]
    P --> C[Canary Group of Machines]
    C --> F[Fleet Rollout by Effectivity]
    F --> M[Monitor and Confirm]
    M -->|anomaly| RB[Rollback to Previous Baseline]
    RB --> I[Investigate via CR]
```

**OTA update safety considerations:** updates should be applied only in a safe machine state; dual-bank or A/B partitions allow atomic swap and rollback; power-loss during update must not brick the device; safety-relevant parameters typically require local confirmation and checksum validation; update channels must be authenticated. Requirements on OTA vary by domain and regulation (automotive, for instance, has specific expectations); verify against applicable standards.

---

### As-Designed, As-Built, and As-Operated Configuration

A CPS fleet requires linking three views:

| View | Content | Source |
| --- | --- | --- |
| As-designed | Engineering intent: EBOM, models, requirement baseline | PLM/engineering tools |
| As-built | What was manufactured: serial numbers, lots, firmware, calibration | MES/production records |
| As-operated | Current field state: installed versions, parameter values, modifications, maintenance history | Device inventory, CMMS, telemetry |

Discrepancies between views, such as a component substituted during maintenance without a recorded change, are a leading source of hard-to-diagnose faults and audit findings. A **digital twin** or **Asset Administration Shell (AAS)** can hold the as-operated configuration and link it to type-level data and requirements, supporting targeted updates and recalls.

---

### Safety and Security Aspects

#### Functional Safety

- Changes to safety functions, safety parameters, and safety-related hardware require **modification procedures** under the applicable standard (for example, IEC 61508 addresses modification and change management within the safety lifecycle; ISO 26262 and IEC 61511 have analogous provisions). Precise clauses and rigor depend on standard edition and integrity level.
- **Safety parameter control:** parameters should be stored with checksums, verified at commissioning, and protected against unauthorized modification (for example, password levels or physical switches); parameter changes are changes.
- **Tool and library qualification:** compiler, code generator, or safety library changes can invalidate evidence.
- **Independence of review:** required for higher integrity levels.
- **Safety case update:** any change affecting claims, arguments, or evidence triggers a case review.

#### Security

- **Patch management** under IEC 62443 (for example, IEC 62443-2-3 addresses patch management in industrial systems; confirm current edition) requires evaluating vendor patches, testing in a representative environment, scheduling, and recording.
- **SBOM and vulnerability tracking:** map vulnerabilities to installed components; each fix is a controlled change.
- **Key and certificate lifecycle:** issuance, rotation, and revocation are configuration items with expiry dates.
- **Least-privilege change access:** engineering workstations and remote access to change configuration are controlled, logged, and time-limited.
- **Integrity monitoring:** detect unauthorized changes to PLC logic, firmware, and network rules (compare against baseline digests).

#### Safety-Security Interaction

A security patch can alter timing on a safety-relevant path, and a safety change can create new interfaces. Change impact analysis should cross-check both the safety and security cases. Expedited security fixes must still receive a retrospective safety review.

---

### Configuration Management for Software, Models, and ML in CPS

| Artifact | CM Practice |
| --- | --- |
| PLC/IEC 61499 projects | Store in version control using text-exportable formats where possible (for example, PLCopen XML); use tool-supported compare; enforce "online change" policies |
| Simulink/Modelica models | Version models and libraries; pin toolbox versions; store generated code with the model revision |
| Containers | Pin image digests; keep a private registry; scan images; record orchestrator manifests |
| Infrastructure as code | Version network, firewall, and deployment configurations; peer review; automated drift detection |
| Datasets | Version with data-versioning tools; record provenance, labeling rules, and splits |
| ML models | Record training data version, code version, hyperparameters, metrics, and operational design domain; treat retraining as a change |
| Digital twin models | Version with the physical asset revision; record fidelity assumptions and synchronization interfaces |

A retrained model changes behavior even when no code changes; it therefore requires a change request, impact analysis (accuracy, false-alarm rate, latency, resource use, downstream decisions), and baseline update. [Inference] Assurance expectations for ML in safety-critical CPS are still evolving and vary by domain.

---

### Variant and Product-Line Configuration

Industry 4.0 plants operate many product variants and customer-specific configurations.

| Concept | Description |
| --- | --- |
| **Feature model** | Mandatory, optional, alternative, and excluding features defining valid variants |
| **150% model** | A superset model from which specific variants are derived (concept, not a fixed technique) |
| **Configuration rules** | Constraints on valid combinations (for example, hardware revision D requires firmware 3.4 or later) |
| **Variant-aware traceability** | Requirements and tests carry applicability conditions |
| **Effectivity-based change** | A change applies only to variants or serial ranges where validated |

A simple compatibility check can validate that a proposed deployment respects configuration rules:

```python
rules = [
    ("drive_hw_rev D requires drive_fw >= 3.4.0",
     lambda c: c["drive_hw_rev"] != "D" or tuple(map(int, c["drive_fw"].split("."))) >= (3, 4, 0)),
    ("safety_params v2 requires safety_plc_fw >= 2.1.0",
     lambda c: c["safety_params"] != "2.0.0" or tuple(map(int, c["safety_plc_fw"].split("."))) >= (2, 1, 0)),
    ("edge_model 4.x requires edge_runtime >= 1.6.0",
     lambda c: not c["edge_model"].startswith("4.") or tuple(map(int, c["edge_runtime"].split("."))) >= (1, 6, 0)),
]

def validate(config):
    return [name for name, ok in rules if not ok(config)]

candidate = {
    "drive_hw_rev": "D", "drive_fw": "3.3.9",
    "safety_params": "2.0.0", "safety_plc_fw": "2.1.2",
    "edge_model": "4.1.0", "edge_runtime": "1.5.3",
}

violations = validate(candidate)
print("VALID" if not violations else "INVALID:")
for v in violations:
    print(" -", v)
```

**Output**

```plaintext
INVALID:
 - drive_hw_rev D requires drive_fw >= 3.4.0
 - edge_model 4.x requires edge_runtime >= 1.6.0
```

In practice, such rules are stored in a compatibility matrix or product configurator and enforced at deployment time.

---

### Roles, Governance, and Records

| Role | Responsibility |
| --- | --- |
| Configuration manager | Maintains the CMP, baselines, CM database, and audits |
| CCB chair | Runs change reviews and ensures decisions are recorded |
| Change originator | Documents the need and proposed solution |
| Technical reviewers | Discipline experts (controls, software, mechanical, electrical, network) |
| Safety engineer | Assesses safety impact; approves safety-relevant changes |
| Security engineer | Assesses security impact; manages patch and key processes |
| Verification lead | Defines re-verification scope; confirms evidence |
| Release manager | Coordinates release packaging and deployment |
| Operations/maintenance representative | Assesses operational impact, downtime, and field procedures |
| Supplier/customer representatives | Participate where interfaces or contracts are affected |

**Records to retain:** change requests and decisions, impact analyses, review records, verification evidence, baseline definitions, release notes, deployment logs, audit reports, and deviations/waivers. Retention periods depend on regulatory and contractual requirements.

---

### Tooling Landscape

| Category | Examples |
| --- | --- |
| Version control | Git-based platforms (GitHub, GitLab, Bitbucket), Perforce, SVN |
| PLC-oriented version control | Vendor-specific and third-party tools for PLC project versioning and comparison |
| PLM/PDM | Teamcenter, Windchill, Aras Innovator, SAP PLM |
| Requirements/ALM | DOORS Next, Polarion, Jama Connect, Codebeamer, Jira with plugins |
| Artifact management | Artifactory, Nexus, container registries |
| CI/CD | GitLab CI, Jenkins, GitHub Actions, Azure DevOps |
| Infrastructure as code | Ansible, Terraform, Kubernetes manifests and GitOps tools |
| SBOM and supply chain | SPDX, CycloneDX generators, software composition analysis tools |
| Device/fleet management | OTA and device management platforms (vendor and open-source) |
| Asset management/CMMS | Maintenance and asset registers linking as-operated configuration |
| Data/ML versioning | Dataset and model versioning tools, experiment trackers |
| Change/ITSM workflow | Jira, ServiceNow (change workflows adapted for OT with care) |

Feature sets, licensing, and OT suitability vary by release; verify against current vendor documentation.

---

### Relevant Standards and Frameworks

| Standard / Framework | Relevance (summary) |
| --- | --- |
| ISO 10007 | Guidelines for configuration management |
| ISO/IEC/IEEE 15288 | Configuration management and change-related processes in the system lifecycle |
| ISO/IEC/IEEE 12207 | Software lifecycle processes including configuration management |
| ANSI/EIA-649 | Configuration management standard family |
| IEC 61508 | Modification and configuration management in the functional safety lifecycle |
| ISO 26262 | Configuration and change management within automotive safety lifecycle |
| DO-178C / DO-254 | Configuration management objectives in avionics software and hardware |
| IEC 62443 | Security lifecycle, patch management, and change practices for industrial systems |
| IEC 62304 | Configuration management for medical device software (where applicable) |
| ITIL / ISO/IEC 20000 | IT service change management concepts (adapt for OT constraints) |
| CMMI, ASPICE | Process assessment expectations for CM |

Clause details and required rigor depend on standard edition, integrity level, domain, and jurisdiction.

---

### Worked Example: Controlled Change of Drive Firmware in a Robotic Pick Cell Fleet

**Situation.** Vendor B releases drive firmware 3.4.1 fixing a communication watchdog defect and addressing a security vulnerability. The plant operates 250 machines, some with hardware revision C and some with revision D. The drive's safe torque off (STO) response time contributes to a 20 ms end-to-end safe-stop budget.

#### Step 1: Raise and Classify the Change Request

| Field | Value |
| --- | --- |
| CR ID | CR-2025-0187 |
| Class | Corrective and security |
| Significance | Major |
| Safety relevance | Yes (drive is in the safety function path) |
| Security relevance | Yes (vulnerability fix) |
| Urgency | Expedited (planned within the next maintenance window) |

#### Step 2: Impact Analysis

Trace traversal from CI-FW-DRV-0042 (forward and backward):

| Impacted Artifact | Reason |
| --- | --- |
| HW-REQ-007 (STO response time) | Firmware may alter STO timing |
| SR-010 (20 ms safe stop) | Depends on HW-REQ-007 |
| TC-031, TC-112 | Verify the safe-stop latency and drive communication |
| Safety case SC-001 | Evidence relies on drive behavior |
| Network configuration CI-NETCFG-0011 | Watchdog fix may change cyclic message behavior |
| Vendor compatibility matrix | Firmware 3.4.x supports rev D natively; rev C support must be confirmed |
| Field inventory | 140 machines rev C, 110 machines rev D (illustrative) |
| Work instructions and maintenance manual | Update procedure changes |

**Emergent/expert-identified concerns:** [Inference] the watchdog behavior change could interact with the PLC's cyclic timing; the firmware's new authentication feature could add processing delay on the safety-related path. Both require measurement rather than assumption.

#### Step 3: CCB Decision

The CCB approves a staged deployment conditioned on: vendor confirmation of rev C support, HIL re-verification of the safe-stop latency, and a rollback plan. Effectivity is limited to validated hardware revisions.

#### Step 4: Implementation and Verification

1. Obtain firmware and vendor release notes; verify signature and record the digest as a new CI version.
2. Update the compatibility matrix and configuration rules.
3. Deploy to the HIL rig; run TC-031 (latency over an enlarged sample) and fault-injection tests (communication loss, corrupted frames).
4. Run regression on drive communication and motion tests.
5. Perform a security scan and confirm the vulnerability is closed.
6. Update the safety case evidence and the SBOM.

#### Step 5: Baseline, Release, and Staged Deployment

| Stage | Scope | Gate |
| --- | --- | --- |
| Lab | HIL rig | All tests pass; latency within budget with margin |
| Pilot | One machine, shadow monitoring | No anomalies over an agreed observation period |
| Canary | A small group of machines across rev C and rev D | Field metrics and alarms nominal |
| Fleet | Remaining machines by effectivity, during maintenance windows | Audit confirms installed version and digest |

The production baseline is updated (for example, BL-PROD-2.7 to BL-PROD-2.8), trace links are re-baselined, and suspect links resolved.

#### Step 6: Post-Change Review

Compare the predicted impact set with the actual one. If, for example, the firmware unexpectedly changed a default parameter that was found only in the canary group, record it as a missed impact and add a "parameter default diff" check to the standard change checklist. A field audit compares installed versions and digests against the baseline (as in the drift-detection example) to confirm complete and correct deployment.

---

### Metrics for CM and Change Management

| Metric | Insight |
| --- | --- |
| Change lead time (request to deployment) | Process efficiency |
| Change failure rate (changes causing incidents or rollbacks) | Quality of impact analysis and verification |
| Emergency change ratio | Process health; high values indicate poor planning |
| Impact analysis recall (missed impacts / actual impacts) | Reliability of analysis |
| Baseline drift findings per audit | Effectiveness of control on the shop floor |
| Percentage of fleet on current baseline | Patch and update currency |
| Unapproved change detections | Control gaps or unauthorized modifications |
| Traceability coverage | Proportion of requirements with tests and evidence |
| Mean time to patch critical vulnerabilities | Security responsiveness |
| Rollback frequency and duration | Deployment robustness |

Metrics are indicators and should be interpreted in context; targets are project-specific.

---

### Best Practices

1. **Write a CM plan** proportional to risk, and define CI selection, naming, versioning, and baselines up front.
2. **Put everything meaningful under control:** software, firmware, parameters, network and security configuration, models, data, and documents, not only source code.
3. **Baseline formally** at lifecycle milestones and reference specific versions in trace links.
4. **Classify changes by risk**, not size; give safety- and security-relevant changes stronger review.
5. **Perform impact analysis before approval**, combining trace-based traversal with discipline expert review, and examine timing, physical, and safety-security interactions.
6. **Define verification scope from the impact set**, with a standing safety net of critical regression tests.
7. **Automate** version checks, trace and coverage gates, SBOM generation, signature verification, and drift detection.
8. **Use reproducible builds and signed releases** to link deployed binaries to reviewed sources.
9. **Control effectivity** and maintain a compatibility matrix per hardware revision and variant.
10. **Stage deployments** with pilot, canary, shadow mode, and a tested rollback path.
11. **Track as-designed, as-built, and as-operated configuration** and reconcile discrepancies through audits.
12. **Restrict and log engineering access** to controllers, safety parameters, and network devices; discourage uncontrolled online changes.
13. **Treat ML model and dataset updates as changes** with their own impact analysis and baselines.
14. **Manage suppliers**: require change notifications, release notes, conformance evidence, and agreed version policies.
15. **Allow emergency changes** through an expedited but recorded path, with mandatory retrospective review and full verification.
16. **Learn from each change**: compare predicted and actual impact and update checklists.

---

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Controlling only source code | Firmware, parameters, and network configs drift unmanaged | Broaden CI scope; inventory all configurable elements |
| Uncontrolled online changes to PLCs | Running program differs from the approved baseline | Compare-and-verify against baseline digests; access control; policy |
| Links to "latest" instead of versions | Silent inconsistency in traceability | Version-specific links and baselines |
| Treating small changes as low risk | Parameter edits defeat safety functions | Risk-based classification |
| Ignoring supplier changes | Unannounced firmware updates break integration | Contractual change notification; compatibility testing |
| No effectivity control | Update applied to unvalidated hardware revisions | Compatibility matrix and effectivity gating |
| Weak rollback planning | Prolonged downtime after a failed update | Tested rollback, dual-bank updates, data compatibility checks |
| Emergency path used as default | Skipped analysis and accumulated risk | Track the emergency ratio; require retrospective review |
| Stale CM database | False confidence in audits | Automated status accounting and periodic field audits |
| Ignoring tools and libraries | Tool version changes invalidate evidence | Include tools in CI scope; tool qualification where required |
| Security patches without safety review | Timing or behavior regressions on safety paths | Joint safety-security impact analysis |
| ML models outside CM | Unverified behavior in production | Version data, code, and model; require change review |
| Overly heavy process | Workarounds and shadow changes | Scale rigor to risk; automate routine steps |
| Missing as-built/as-operated records | Cannot target updates or investigate incidents | Serial-level configuration tracking |

---

### Checklist for CM and Change Management in a CPS Program

- [ ] A CM plan defines CI classes, identification schemes, baselines, roles, tools, and audits.
- [ ] Hardware, software, firmware, parameters, network configuration, models, data, and documents are identified as CIs.
- [ ] Baselines exist for requirements, architecture, design, verification, release, and operational states.
- [ ] Trace links reference versioned items; suspect-link handling is enforced.
- [ ] A change request process with classification, CCB, and recorded rationale is operating.
- [ ] Impact analysis covers functional, timing, safety, security, physical, interface, compliance, and deployed-base dimensions.
- [ ] Verification scope is derived from impact analysis, with regression and safety-net tests.
- [ ] Safety-relevant and security-relevant changes have dedicated approval and evidence update paths.
- [ ] Releases are reproducible, signed, and accompanied by release notes and compatibility information.
- [ ] Deployment is staged with effectivity control, monitoring, and a tested rollback.
- [ ] As-designed, as-built, and as-operated configurations are linked and audited.
- [ ] Automated drift detection and periodic field audits are in place.
- [ ] Supplier change notification and conformance evidence are contractually required.
- [ ] SBOMs and vulnerability tracking support patch management.
- [ ] Emergency change procedures exist with mandatory retrospective review.
- [ ] Metrics and post-change reviews feed continuous improvement.

---

**Key Points**

- Configuration management establishes a known, reproducible, auditable state of every CPS element (hardware, software, firmware, parameters, networks, models, data, documents); change management controls transitions between those states.
- Baselines, versioned trace links, and effectivity records make impact analysis, regression scoping, and certification evidence feasible.
- CPS change impact analysis must consider timing, physical, safety, security, and deployed-base effects, including emergent interactions that no explicit link records.
- Release practices (signed artifacts, staged rollout, shadow mode, rollback, compatibility matrices) protect running plants during updates and OTA deployments.
- As-designed, as-built, and as-operated views must be reconciled through audits and drift detection to detect unrecorded modifications.
- Safety and security governance (modification procedures, parameter protection, patch management, SBOMs) is integral to change control, not a parallel activity.

**Conclusion**

Configuration and change management convert a collection of evolving mechanical, electrical, software, network, and data artifacts into a controllable, auditable cyber-physical system. By identifying configuration items, baselining at lifecycle milestones, classifying changes by risk, analyzing impact across timing, safety, security, and deployed-base dimensions, verifying proportionately, and deploying through staged, reversible, effectivity-controlled releases, organizations preserve assurance arguments and operational reliability across decades of change. Numerical values, standards clauses, and tool capabilities in this material are illustrative and vary by domain, version, and jurisdiction, so confirm them against current publications and project-specific risk assessments.

**Related Topics**

- Requirements Traceability and Change Impact Analysis
- Software Bill of Materials (SBOM) and Supply Chain Security
- IEC 62443 Patch Management and Secure Update Practices
- Over-the-Air Update Architectures and Rollback Strategies
- Product Lifecycle Management (PLM) and Digital Thread
- Asset Administration Shell and As-Operated Configuration
- Variant Management and Product-Line Engineering
- MLOps, Data Versioning, and Model Governance for CPS
- Infrastructure as Code and Drift Detection for Industrial Networks
- Safety Case Maintenance and Modification Procedures