## Documentation and Evidence Packages for Certification


### Purpose and Scope

Certification decisions are made on documents and records, not on the product alone. An **evidence package** is the organized, traceable, and reviewable collection of plans, specifications, analyses, test results, reviews, audits, and configuration records that lets an assessor (a regulator, notified body, independent safety assessor, or customer) conclude that a system meets its requirements and that residual risk is acceptable. Verification and Validation (V&V) produces the raw evidence. Documentation engineering turns it into an argument that can be examined.

This item covers the structure of evidence packages, common document sets across domains (aviation, automotive, medical, rail, machinery, space), traceability, safety and assurance cases, configuration control of evidence, automation of evidence generation, review readiness, and typical failure modes.

**Key Points**

- Evidence must be **relevant** (addresses a specific requirement or claim), **sufficient** (enough to support the claim at the required rigor), **traceable** (linked to requirements, configuration, and tools), **reproducible** (rerunnable or independently checkable), and **retrievable** (findable years later).
- Every domain uses different document names, but the underlying content is similar: plans, requirements, design, verification, safety analysis, configuration management, quality assurance, and a summary or accomplishment document.
- Evidence is valid only for the configuration it was generated on. Evidence not linked to a baseline is weak evidence.
- An argument structure (safety case, assurance case, or compliance matrix) explains why the evidence supports the claim. A pile of test reports is not a case.
- Documentation should be produced as a by-product of the engineering workflow. Documents written retrospectively are costly and tend to expose gaps late.
- Document names, required content, retention periods, and submission formats vary by standard edition, authority, and assessor. Confirm them against the current authoritative sources.

### Terminology

| Term | Meaning |
| --- | --- |
| Evidence | Recorded information (results, reviews, analyses, measurements) used to show a requirement or claim is satisfied |
| Evidence package | Organized set of evidence with an index, argument, and configuration identification, prepared for an assessment |
| Compliance matrix | Table mapping each applicable requirement to how and where it is satisfied |
| Traceability matrix | Table of links among artifacts (requirement, design, code, test, result, hazard) |
| Safety case / assurance case | Structured argument, supported by evidence, that a claim (safety, security, performance) holds in a defined context |
| Baseline | Formally reviewed and frozen set of configuration items identified by version |
| Configuration item (CI) | Any artifact placed under configuration control |
| Technical file / technical documentation | Regulatory bundle a manufacturer must maintain (EU term) |
| Design History File (DHF) | Record demonstrating design followed the plan and requirements (FDA term) |
| Accomplishment summary | Document summarizing that plans were followed and objectives met (for example the Software Accomplishment Summary in DO-178C) |
| Objective evidence | Verifiable information, based on observation, measurement, or test, that a statement is true |
| Independence | Separation between the person or organization producing an artifact and the one reviewing or verifying it |
| Certification liaison | Ongoing interaction with the authority or assessor to agree approach and resolve findings |

### Principles of Good Evidence

#### Quality Attributes

| Attribute | Question Asked | Typical Failure |
| --- | --- | --- |
| Relevance | Does this artifact address the requirement or claim in question? | Generic test logs with no requirement link |
| Sufficiency | Is there enough evidence for the required rigor? | One passing test claimed to prove a robustness requirement |
| Traceability | Can requirement, design, test, result, and configuration be followed both ways? | Broken links after requirement changes |
| Reproducibility | Can results be regenerated or independently checked? | Test setup not recorded, tools not pinned |
| Integrity | Has the evidence been altered since creation? | Editable documents with no checksum or version history |
| Independence | Was the evidence reviewed by someone with the required separation? | Developer approves own verification |
| Currency | Does it apply to the released configuration? | Evidence generated on a previous software version |
| Accessibility | Can assessors find and read it? | Scattered across drives, unreadable proprietary formats |

#### Evidence Strength

Not all evidence carries equal weight. A common informal ordering, from weaker to stronger for a given claim, is: assertion, review or inspection, analysis, simulation with validated models, test on representative hardware, test in operational conditions, and independent verification of the result. Assessors judge strength in relation to the claim's criticality, and the required strength usually increases with integrity level (for example ASIL, DAL, SIL, or medical software class).

### Anatomy of an Evidence Package

```mermaid
flowchart TD
    A[Scope, Intended Use, and Applicable Requirements] --> B[Plans]
    B --> C[Requirements and Design Artifacts]
    C --> D[Verification and Validation Artifacts]
    C --> E[Safety, Risk, and Security Analyses]
    D --> F[Traceability and Coverage]
    E --> F
    F --> G[Argument: Safety Case or Compliance Matrix]
    H[Configuration Management and Quality Assurance Records] --> G
    I[Tool Qualification and Supplier Evidence] --> G
    G --> J[Summary Document and Index]
    J --> K{Assessment}
    K -->|Findings| L[Corrective Action]
    L --> D
    K -->|Accepted| M[Certificate, Approval, or Declaration]
    M --> N[Sustainment: change control and post-market data]
    N -->|Change or incident| C
```

A well-organized package usually contains the following layers.

| Layer | Content | Purpose |
| --- | --- | --- |
| 1. Overview and scope | System description, intended use, operating environment, configuration identification, list of applicable standards with editions | Sets the frame for every other document |
| 2. Plans | Certification, safety, verification, configuration management, quality assurance, cybersecurity, and tool plans | Shows what was intended and agreed before execution |
| 3. Requirements and design | System, hardware, and software requirements, architecture, and detailed design | Defines what was built and why |
| 4. Analyses | Hazard analysis, FMEA, FTA, fault tolerance, timing, resource, and security analyses | Shows risks were identified and controlled |
| 5. Verification and validation | Test procedures, results, coverage, review records, simulation reports, field or flight test data | Shows requirements and needs are met |
| 6. Traceability | Bidirectional links plus coverage statistics and gap analyses | Shows completeness |
| 7. Argument | Safety or assurance case, compliance matrix, or claims and evidence structure | Explains sufficiency |
| 8. Configuration and quality | Baselines, change records, problem reports, audits, reviews | Shows control and discipline |
| 9. Supplier and tool evidence | Component certificates, safety manuals, tool qualification data, open-source assessments | Shows credit taken for third-party items is justified |
| 10. Summary | Accomplishment summary or declaration, deviations, open items, and limitations | Gives the assessor an entry point and honest status |

### Common Document Sets by Domain

Document names below are typical and vary by edition and authority.

| Domain | Governing Framework | Representative Documents |
| --- | --- | --- |
| Airborne software | DO-178C | Plan for Software Aspects of Certification (PSAC), Software Development Plan, Software Verification Plan, Software Configuration Management Plan, Software Quality Assurance Plan, Software Requirements Data, Design Description, Source Code, Software Verification Cases and Procedures, Software Verification Results, Software Life Cycle Environment Configuration Index, Software Configuration Index, Problem Reports, Software Accomplishment Summary (SAS) |
| Airborne hardware | DO-254 | Plan for Hardware Aspects of Certification (PHAC), requirements, design, verification and validation data, Hardware Accomplishment Summary (HAS) |
| Aircraft and systems | ARP4754A, ARP4761 | Certification plan, Functional Hazard Assessment, System Safety Assessment, Common Cause Analyses, requirements validation and verification records |
| Automotive | ISO 26262 | Safety plan, item definition, hazard analysis and risk assessment, safety concept, technical safety concept, verification reports, safety analyses, confirmation review reports, functional safety audit and assessment reports, safety case, release for production report |
| Medical devices | ISO 13485, ISO 14971, IEC 62304, FDA design controls, EU MDR | Design and development plan, design inputs and outputs, risk management file, software documentation by class, verification and validation reports, usability engineering file, clinical evaluation or investigation report, DHF or technical documentation |
| Rail | EN 50126, 50128/50716, 50129 | Quality management report, safety management report, technical safety report, related safety cases, independent assessor report |
| Machinery and industrial robots | EU Machinery legislation, ISO 12100, ISO 13849-1, ISO 10218 | Technical file, risk assessment report, safety function specifications and PL or SIL calculations, validation records, instructions for use, declaration of conformity or incorporation |
| Space | NASA and ECSS standards | Software management plan, requirements and design specifications, verification and validation plan and reports, software assurance records, review board data packages, IV&V reports |

### Traceability

Traceability is the backbone that makes an evidence package auditable. Bidirectional links are expected across the lifecycle.

| Link | What It Shows |
| --- | --- |
| Regulatory or standard requirement → system requirement | Each obligation is addressed |
| System requirement → software or hardware requirement | Allocation and completeness |
| Requirement → design element → code or implementation | No missing or unexplained implementation |
| Requirement → test case → result | Each requirement is verified, and each test has a purpose |
| Hazard → risk control → verification | Each risk control is implemented and checked |
| Result → configuration and tool versions | Evidence is tied to what produced it |
| Change request → impact analysis → re-verification | Changes do not silently invalidate evidence |

Two coverage measures are commonly reported:

$$C_{\text{forward}} = \frac{|\text{requirements with at least one linked verification}|}{|\text{requirements}|}, \qquad C_{\text{backward}} = \frac{|\text{tests linked to at least one requirement}|}{|\text{tests}|}$$

A forward coverage below 1 indicates unverified requirements. A backward coverage below 1 indicates tests with no stated purpose or possible unintended functionality. A value of 1 for both is necessary but not sufficient: it says nothing about the quality of the tests.

**Example: Traceability Gap Check**

```python
import csv
from collections import defaultdict

def load_links(path):
    """CSV with columns: requirement_id, test_id (one row per link)."""
    req_to_tests = defaultdict(set)
    test_to_reqs = defaultdict(set)
    with open(path, newline="") as f:
        for row in csv.DictReader(f):
            r, t = row["requirement_id"].strip(), row["test_id"].strip()
            if r:
                req_to_tests[r].add(t)
            if t:
                test_to_reqs[t].add(r)
    return req_to_tests, test_to_reqs

def gaps(all_requirements, all_tests, req_to_tests, test_to_reqs):
    unverified = sorted(r for r in all_requirements if not req_to_tests.get(r))
    orphan_tests = sorted(t for t in all_tests if not test_to_reqs.get(t))
    fwd = 1 - len(unverified) / len(all_requirements)
    bwd = 1 - len(orphan_tests) / len(all_tests)
    return unverified, orphan_tests, fwd, bwd

requirements = {"REQ-001", "REQ-002", "REQ-003", "REQ-004"}
tests = {"T-101", "T-102", "T-103", "T-104", "T-105"}
req_to_tests = {"REQ-001": {"T-101"}, "REQ-002": {"T-102", "T-103"}, "REQ-003": {"T-104"}}
test_to_reqs = {"T-101": {"REQ-001"}, "T-102": {"REQ-002"}, "T-103": {"REQ-002"}, "T-104": {"REQ-003"}}

u, o, f, b = gaps(requirements, tests, req_to_tests, test_to_reqs)
print("Unverified requirements:", u)
print("Orphan tests:", o)
print(f"Forward coverage: {f:.2f}, backward coverage: {b:.2f}")
```

**Output**

```text
Unverified requirements: ['REQ-004']
Orphan tests: ['T-105']
Forward coverage: 0.75, backward coverage: 0.80
```

### Safety and Assurance Cases

A safety case presents **claims**, the **arguments** that connect sub-claims to the top-level claim, and the **evidence** supporting the leaf claims, along with the **context** and **assumptions** in which the argument holds. Common notations are Goal Structuring Notation (GSN) and Claims-Arguments-Evidence (CAE). Guidance appears in ISO/IEC/IEEE 15026-2 (assurance case), UL 4600 (autonomous products), the EN 50129 safety case, the ISO 26262 safety case requirement, and the FDA and MDR risk-benefit frameworks, though each sets its own expectations.

```mermaid
flowchart TD
    G0["G0: System is acceptably safe in its operating context"]
    C0["C0: Context: intended use, environment, configuration baseline"]
    A0["A0: Assumptions: operator training, maintenance intervals"]
    S1["S1: Argument over identified hazards"]
    G1["G1: Hazard H1 mitigated to acceptable risk"]
    G2["G2: Hazard H2 mitigated to acceptable risk"]
    G3["G3: Development process is adequate for integrity level"]
    E1["E1: Safety analysis and residual risk record"]
    E2["E2: Verification results and coverage"]
    E3["E3: Fault injection test report"]
    E4["E4: Audit and assessment reports"]
    C0 --> G0
    A0 --> G0
    G0 --> S1
    S1 --> G1
    S1 --> G2
    S1 --> G3
    G1 --> E1
    G1 --> E2
    G2 --> E3
    G3 --> E4
```

**Argument quality checks**

- Every leaf claim is supported by identifiable evidence with a configuration reference.
- Assumptions are explicit, and each is verified or handed to an operational control.
- **Defeaters** (reasons the argument could be wrong, such as an unverified model, an untested condition, or an unqualified tool) are listed and addressed. A confidence argument, separate from the safety argument, records why the evidence is trusted.
- Open items, deviations, and known limitations are stated plainly. An assessor is more likely to trust a case that acknowledges its limits than one that claims completeness without support.

**Example: Structured Claim Record**

```yaml
claim:
  id: CL-042
  statement: "Loss of primary position sensor is detected and the system enters the safe state within the fault tolerant time."
  context: "Item definition rev C, operating modes M1 to M3"
  assumptions:
    - id: AS-07
      text: "Watchdog supply is independent of the main supply."
      status: verified
      evidence: [EV-310]
  argument: "Detection by plausibility check (design), reaction by safe-state logic (design), timing measured on target (verification)."
  evidence:
    - id: EV-221
      type: analysis
      title: "FMEA row 88 and diagnostic coverage rationale"
      configuration: "baseline BL-2026-09-A"
    - id: EV-233
      type: test
      title: "Fault injection: sensor stuck-at and open-circuit, 300 injections"
      configuration: "sw-4.2.1, hw-rev-D, tool-suite-1.9"
      result_summary: "Detection times: max 14 ms; reaction times: max 21 ms; limit 50 ms"
  defeaters_considered:
    - "Fault injection covers modeled faults only. Field-observed failure modes reviewed in EV-241."
  confidence: "Independent review completed (REV-118)"
  open_items: []
```

Identifiers and values are illustrative.

### Configuration Management of Evidence

Evidence is only meaningful in relation to the configuration it describes. Effective practice includes:

1. **Baselines.** Freeze a named baseline (source, requirements, tests, tools, environment, documents) before final verification, and record its identifier in every report.
2. **Configuration index.** List every configuration item with version and hash. DO-178C calls this the Software Configuration Index and the Software Life Cycle Environment Configuration Index. Other domains use equivalent bills of materials.
3. **Environment capture.** Record tool versions, container image digests or environment lockfiles, compiler flags, host operating system, and hardware identifiers for the test rig or vehicle.
4. **Immutability and integrity.** Store released evidence in write-once or versioned storage, and record checksums so tampering or corruption can be detected.
5. **Change control.** Every change to a baselined item goes through a request, impact analysis, approval, implementation, and re-verification. Evidence generated before the change is reassessed for validity.
6. **Problem reporting.** Track defects found during verification with disposition and closure evidence. Open problem reports are listed in the summary document.
7. **Retention and retrieval.** Retain evidence for the required period (often the life of the product plus a legal tail, depending on domain and jurisdiction) in readable formats, with a plan for format migration and tool availability.

**Example: Evidence Manifest with Integrity Hashes**

```python
import hashlib, json, pathlib, datetime

def sha256(path, chunk=1 << 20):
    h = hashlib.sha256()
    with open(path, "rb") as f:
        while block := f.read(chunk):
            h.update(block)
    return h.hexdigest()

def build_manifest(package_dir, baseline_id, tool_versions):
    root = pathlib.Path(package_dir)
    items = []
    for p in sorted(root.rglob("*")):
        if p.is_file() and p.name != "manifest.json":
            items.append({
                "path": str(p.relative_to(root)),
                "sha256": sha256(p),
                "bytes": p.stat().st_size,
            })
    manifest = {
        "baseline_id": baseline_id,
        "generated_utc": datetime.datetime.now(datetime.timezone.utc).isoformat(),
        "tool_versions": tool_versions,
        "item_count": len(items),
        "items": items,
    }
    (root / "manifest.json").write_text(json.dumps(manifest, indent=2))
    return manifest

def verify_manifest(package_dir):
    root = pathlib.Path(package_dir)
    manifest = json.loads((root / "manifest.json").read_text())
    return [
        item["path"] for item in manifest["items"]
        if not (root / item["path"]).is_file()
        or sha256(root / item["path"]) != item["sha256"]
    ]
```

`verify_manifest` returns the list of files that are missing or altered, and an empty list indicates the package matches the manifest. A manifest protects against accidental change, and stronger integrity claims need digital signatures or a trusted timestamping mechanism.

### Verification and Test Documentation

Test documentation typically has three layers, and assessors expect all three.

| Artifact | Content |
| --- | --- |
| Test plan / strategy | Objectives, levels (unit, integration, system, field), environments, entry and exit criteria, independence, tool use, regression policy |
| Test cases and procedures | Inputs, preconditions, steps, expected results, pass and fail criteria, linked requirements |
| Test results and reports | Executed configuration, actual results, deviations, anomalies, coverage data, reviewer and approver, date |

**Coverage evidence** depends on the domain. For airborne software, structural coverage (statement, decision, or modified condition/decision coverage by level) supplements requirements-based testing. For automotive software, unit-level coverage recommendations follow ISO 26262-6 tables by ASIL. For medical software, IEC 62304 requires verification proportionate to the safety class. Coverage measured on a configuration different from the delivered one is weak evidence, so state the coverage tool, its qualification or verification status, and the instrumentation approach.

**Simulation, digital twin, and model-based evidence** requires additional documentation: the intended use of the model, validation against physical data, domain of validity, known limitations, and tool confidence. Without model validation evidence, assessors may discount simulation results.

**Field and operational test evidence** requires test article conformity (the test article matches the definition under assessment), instrumentation calibration, environmental conditions, operator qualifications, safety procedures, and data retention with the same integrity practices as laboratory evidence.

**Example: Test Result Record**

```yaml
test_result:
  test_id: T-2231
  procedure_ref: "TP-NAV-044 rev C"
  requirements: [REQ-NAV-118, REQ-NAV-121]
  configuration:
    baseline: "BL-2026-09-A"
    software: "nav-sw-5.1.0"
    hardware: "ctrl-rev-F, sensor-rev-B"
    test_environment: "hil-rig-02, image sha256:7c1a...e92b"
  executed_by: "test engineer (name and date recorded)"
  reviewed_by: "independent reviewer (name and date recorded)"
  result: pass
  measured:
    localization_error_p95_m: 0.31
    acceptance_limit_m: 0.50
  anomalies: []
  raw_data: "s3://vv-evidence/2026/09/T-2231/"
  raw_data_sha256_manifest: "manifest.json"
```

Values are illustrative.

### Reviews, Audits, and Independence

Assessors expect evidence that the artifacts themselves were reviewed and that the process was audited.

| Activity | Purpose | Records |
| --- | --- | --- |
| Technical review / inspection | Detect defects in requirements, design, code, and test artifacts | Review checklist, participants, findings, closure |
| Independent verification | Provide a second view from a party not involved in production | Independent review report with scope and conclusions |
| Quality assurance audit | Confirm processes and plans are followed | Audit plan, findings, corrective actions |
| Management review | Confirm resources, status, and risk decisions | Minutes, decisions, action tracking |
| Authority or assessor review | Formal assessment for the certification decision | Findings, issue papers, or deficiency notices, with responses |

Independence requirements scale with integrity level in most standards (for example ASIL, DAL, SIL, and software class), and reviewers' independence should be justified in the plan and demonstrated by role and reporting-line records.

**Review readiness checklist**

- The package index, scope statement, and configuration identification are current.
- Every applicable requirement in the compliance matrix has a status and a pointer.
- Traceability gap reports are clean or every gap has a documented disposition.
- Open problem reports and deviations are listed with risk assessment.
- Tools used to produce evidence are identified with confidence or qualification status.
- Supplier and component evidence is included or referenced, with applicability checked against the actual use.
- Assumptions and conditions of use appear in user-facing documentation.

### Tool and Supplier Evidence

Evidence generated by tools and supplied by third parties needs its own supporting documentation.

- **Tool qualification or confidence records** for tools that generate product artifacts or that automate verification (see DO-330, ISO 26262-8, IEC 61508-3, and analogous guidance).
- **Component certificates and safety manuals** for certified operating systems, safety controllers, sensors, and other elements, with the conditions of use, assumptions, and validity dates.
- **Open-source and commercial off-the-shelf (COTS) assessments**, including version, purpose, known anomalies, additional testing, and isolation or monitoring measures where the component sits in a safety-relevant path.
- **Software bills of materials (SBOM)** and vulnerability monitoring records, which cybersecurity regulations increasingly require.
- **Interface agreements** (for example the Development Interface Agreement in automotive functional safety) defining who produces which work products.

A certificate is credible evidence only within its scope: model, version, configuration, standard edition, and conditions of use must match the delivered product.

### Automating Evidence Generation

Manual document assembly is slow and error-prone. A common approach is to treat evidence as build artifacts.

```mermaid
flowchart LR
    A[Version Control: requirements, code, tests] --> B[CI Build with pinned environment]
    B --> C[Automated Verification: unit, integration, static analysis, coverage]
    C --> D[Simulation and HIL Campaigns]
    D --> E[Result Collection with metadata and hashes]
    E --> F[Traceability Engine: link requirements, tests, results]
    F --> G[Report Generation: compliance matrix, coverage, gap analysis]
    G --> H[Review and Approval Workflow with independence checks]
    H --> I[Signed Evidence Baseline in Immutable Store]
    I --> J[Assessor Portal or Package Export]
```

Elements of a robust pipeline:

- **Requirements as data.** Store requirements in a tool or plain-text format with stable identifiers, so links can be checked mechanically.
- **Docs-as-code.** Keep plans and specifications in version-controlled text formats that render to review-ready documents, with the review and approval captured in the change history or a separate signed record.
- **Automatic metadata capture.** Each run records commit, environment digest, tool versions, parameters, seeds, and hardware identifiers.
- **Gates.** The pipeline fails when required links are missing, when coverage falls below target, when an unapproved tool version is used, or when a review record lacks the required independent approver.
- **Signed baselines.** Release the evidence package with a manifest and a digital signature, and store it in immutable storage.
- **Human judgment stays.** Automation collects and checks evidence, but sufficiency judgments, deviation dispositions, and safety-relevant approvals still need qualified people and, where required, independent review. Automated checks cover only the properties they encode, so they do not replace reasoning about whether the evidence supports the claim.

**Example: Compliance Matrix Generation from Structured Data**

```python
import yaml

def build_matrix(requirements_yaml, evidence_yaml):
    reqs = yaml.safe_load(open(requirements_yaml))["requirements"]
    ev = yaml.safe_load(open(evidence_yaml))["evidence"]
    by_req = {}
    for e in ev:
        for r in e["requirements"]:
            by_req.setdefault(r, []).append(e)
    rows = []
    for r in reqs:
        items = by_req.get(r["id"], [])
        passed = [e for e in items if e["result"] == "pass"]
        if not items:
            status = "no evidence"
        elif len(passed) == len(items):
            status = "verified"
        else:
            status = "failing evidence"
        rows.append({
            "requirement": r["id"],
            "source": r["source"],
            "evidence_ids": [e["id"] for e in items],
            "status": status,
        })
    return rows
```

The function reports mechanical status only. A row marked `verified` still requires review that the linked evidence is appropriate and sufficient.

### Submission Formats and Assessor Interaction

- **Early engagement.** Agree document structure, means of compliance, and review milestones with the assessor before generating evidence. Record agreements (meeting minutes, issue papers, certification review items, pre-submission feedback, or equivalents).
- **Staged reviews.** Many regimes review planning documents first, then mid-development data, then final evidence (for example, stages of involvement in aviation, or confirmation reviews and audits in automotive).
- **Formats.** Regulators may specify electronic submission formats and portals (for example the FDA electronic submission templates, EU EUDAMED or notified body portals). Otherwise, agree on formats and provide an index or map that lets reviewers find evidence quickly.
- **Handling findings.** Track each finding to closure with a documented response, corrective action, and evidence of effectiveness, and resubmit only the affected items with updated configuration references.
- **Confidentiality and export control.** Evidence can contain proprietary or controlled information, so agree handling, storage location, and access control with the assessor and legal counsel.

### Document Quality and Style

| Practice | Rationale |
| --- | --- |
| One purpose per document with a clear scope statement | Easier review and change control |
| Unique identifiers and version histories | Traceability and unambiguous reference |
| Stable requirement wording using "shall" for mandatory statements | Testable, unambiguous requirements |
| Measurable acceptance criteria stated before testing | Prevents post-hoc rationalization |
| Explicit assumptions, limitations, and conditions of use | Honest scope for the claim |
| Consistent terminology and glossary | Avoids conflicting interpretations |
| Cross-references by identifier, not by page or section number | Survives reformatting |
| Reviewer and approver records with roles | Demonstrates independence and accountability |
| Summary sections that state conclusions and open items | Gives assessors an entry point |

### Maintaining the Package After Certification

Certification is a statement about a specific configuration at a specific time. Sustainment needs:

- **Change impact analysis** for each change, deciding which evidence remains valid and which must be regenerated.
- **Delta evidence.** For a change, produce evidence only for the affected portion plus regression evidence for interfaces and shared functions, with justification for what was not re-run.
- **Post-market and in-service data** feeding back into hazard analyses and risk files (incident reports, complaints, field failures, telemetry).
- **Periodic review** of standards editions, regulatory changes, and component certificate validity.
- **Long-term retrieval** planning covering media, formats, tool availability, and access control.

The confidence in a changed system can be tracked as a simple validity ledger:

$$V(e, b') = \begin{cases} 1 & \text{if } \text{Impact}(b \to b') \cap \text{Scope}(e) = \varnothing \text{ (with justification)} \\ 0 & \text{otherwise, re-verify} \end{cases}$$

where $e$ is an evidence item, $b$ and $b'$ are the old and new baselines, and $\text{Scope}(e)$ is the set of configuration items and behaviors the evidence covers. This is a bookkeeping model for decision recording. It does not replace engineering judgment about whether a change can affect a claim through indirect paths.

### Planning an Evidence Package

1. **Define the certification objective and applicable frameworks**, including edition numbers, jurisdictions, and customer requirements.
2. **Agree the document set and structure** with the assessor, and fix naming, identifier, and versioning conventions.
3. **Establish configuration management and traceability tooling** before generating evidence.
4. **Write plans first** (certification, safety, verification, configuration management, quality assurance, tool plans) and review them with the assessor where the regime allows.
5. **Design verification to produce evidence**, defining acceptance criteria, environments, and required records up front.
6. **Build the argument incrementally**, updating the safety or assurance case and compliance matrix at each milestone.
7. **Capture tool and supplier evidence** as items are selected, not at the end.
8. **Automate metadata capture and gap checks** in the pipeline.
9. **Schedule independent reviews and audits** consistent with required independence levels.
10. **Run an internal pre-assessment** using the review readiness checklist before formal submission.
11. **Freeze and sign a baseline** for submission, and maintain it under change control afterwards.
12. **Plan sustainment**: impact analysis procedure, delta evidence approach, and retention.

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Producing documents retrospectively | Gaps discovered late, inconsistent records | Generate evidence as part of the workflow, and review plans early |
| Evidence not tied to a baseline | Results cannot be applied to the released product | Record baseline, tool, and environment identifiers in every report |
| Test reports without requirement links | Reviewers cannot judge coverage | Enforce traceability gates in the pipeline |
| Traceability that is complete but shallow | False confidence: every requirement linked to a weak test | Review test adequacy, and include robustness, negative, and boundary cases |
| Safety case that lists evidence without argument | Assessor cannot see why the evidence suffices | Structure claims, arguments, and evidence, and address defeaters |
| Hidden assumptions | Claims fail outside unstated conditions | State assumptions and assign each a verification or operational control |
| Unvalidated simulation or model evidence | Evidence discounted or rejected | Document the model's intended use, validation data, and limits |
| Reusing certificates without checking scope | Certificate invalid for the actual configuration | Compare model, version, standard edition, and conditions of use |
| Insufficient independence in reviews | Findings on process compliance | Plan reviewer roles and reporting lines early |
| Uncontrolled edits to released documents | Integrity questions, disputes over what was submitted | Use versioned, immutable storage, checksums, and signatures |
| Undocumented tool changes | Evidence credibility questioned | Pin tool versions and run impact analysis on tool updates |
| Open problem reports omitted from the summary | Loss of assessor trust | List open items with risk assessment and disposition |
| Late assessor engagement | Rejected structure or rework | Agree the document set and means of compliance early |
| Ignoring retention and format obsolescence | Evidence unreadable when needed | Use open formats, plan migration, and test retrieval periodically |
| Over-automation without judgment | Automated "verified" statuses accepted without review | Keep qualified human review for sufficiency and deviation decisions |

### Best Practices Summary

**Conclusion**

A certification evidence package is an engineered artifact: a structured, traceable, integrity-protected body of plans, specifications, analyses, verification results, and reviews, tied to a specific configuration and organized around an argument that explains why the evidence supports the claim. Names and required contents differ among aviation, automotive, medical, rail, machinery, and space frameworks, but the underlying qualities are shared: relevance, sufficiency, traceability, reproducibility, integrity, independence, and currency. Strong programs agree structure and means of compliance with the assessor early, capture metadata and links automatically, baseline and sign the evidence, state assumptions and limits candidly, and maintain the package through disciplined change impact analysis after release. Standards editions, regulatory expectations, and submission formats change, so specific document requirements, retention periods, and formats should be confirmed against current authoritative sources and the assessor concerned.

### Related Topics

**Related Topics**

- Requirements management and bidirectional traceability tooling
- Goal Structuring Notation, Claims-Arguments-Evidence, and assurance case tooling
- Configuration management, baselining, and change impact analysis
- Tool qualification and confidence (DO-330, ISO 26262-8, IEC 61508-3)
- Software Accomplishment Summary, PSAC, and DO-178C data items
- ISO 26262 safety case, confirmation measures, and Development Interface Agreements
- Medical device Design History File, technical documentation, and FDA electronic submissions
- Technical file and declaration of conformity for machinery
- Simulation credibility and model validation evidence
- Evidence integrity: hashing, digital signatures, and immutable storage
- Docs-as-code and continuous compliance pipelines
- Audit and inspection readiness, and handling assessor findings