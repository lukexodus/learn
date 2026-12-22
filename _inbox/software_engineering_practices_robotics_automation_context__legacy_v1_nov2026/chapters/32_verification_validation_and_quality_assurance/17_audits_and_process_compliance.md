## Audits and Process Compliance


### Overview

An **audit** is a systematic, independent, documented examination that gathers objective evidence and compares it against defined **audit criteria** (standards, contractual requirements, internal procedures, or regulations). **Process compliance** is the degree to which engineering work is actually performed the way the documented process says it should be performed.

In robotics and automation, software controls motion, perception, safety functions, and often physical interaction with people. Process compliance therefore matters for three reasons:

- **Safety assurance.** Safety standards require evidence that a disciplined lifecycle was followed, not only that the final binary passed tests.
- **Regulatory and commercial access.** Machinery, medical robotics, automotive autonomy, and warehouse automation all require demonstrable conformity to market-entry standards or customer contracts.
- **Repeatability.** A process that is audited tends to be one that can be reproduced across teams, sites, and fleet releases.

**Key Points**

- An audit evaluates *conformance to criteria*; it does not by itself prove the product is correct or safe.
- Process compliance is necessary but not sufficient for product quality. A perfectly followed process can still produce a flawed design if the process itself is weak.
- Audits examine both the **design** of a control (is the procedure adequate?) and its **operating effectiveness** (is it actually followed and enforced?).
- Modern practice favors continuous, automated evidence collection supplemented by periodic independent human audits.

### Core Terminology

| Term | Meaning |
| --- | --- |
| Audit program | The set of audits planned for a period, with objectives, resources, and schedule |
| Audit criteria | The reference requirements against which evidence is judged (e.g., an internal change-control procedure, a clause of a standard) |
| Audit evidence | Records, statements of fact, or other verifiable information relevant to the criteria |
| Audit finding | The result of comparing evidence to criteria: conformity, nonconformity, observation, or good practice |
| Nonconformity (NC) | Failure to fulfill a requirement |
| Auditee | The person, team, or organization being audited |
| Baseline | A formally approved version of a work product (requirements, design, source tree, configuration) that changes only through controlled procedure |
| Traceability | A documented, navigable link between related work products, such as requirement → design → code → test → result |
| Corrective action | Action to eliminate the cause of a detected nonconformity and prevent recurrence |
| Preventive action | Action to eliminate the cause of a potential nonconformity before it occurs |
| CAPA | Corrective and Preventive Action: the managed workflow that tracks both |
| Deviation (waiver) | A documented, approved, time-bound exception to a process requirement |
| Software Quality Assurance (SQA) | The function that assures processes and work products conform to plans and standards (IEEE 730 describes SQA processes) |

### Audits Compared with Related Activities

IEEE 1028 (software reviews and audits) distinguishes several review types. Each answers a different question.

| Activity | Primary question | Typical participants | Typical outcome |
| --- | --- | --- | --- |
| Management review | Is the project on track against plans and resources? | Managers | Decisions, resource changes |
| Technical review | Is the work product suitable for its intended use? | Engineers, domain experts | Technical issues list |
| Inspection | Does this specific artifact contain defects? | Trained peers with defined roles | Defect list, data for process improvement |
| Walkthrough | Can authors gather feedback and educate peers? | Author-led group | Comments, shared understanding |
| **Audit** | Do the process and products conform to the criteria? | Independent auditor(s) | Findings, nonconformities, report |
| Assessment/appraisal | How mature or capable is the process? | Assessors | Capability or maturity rating |

The distinguishing features of an audit are **independence** from the audited work and an **evidence-versus-criteria** judgment.

### Audit Taxonomy

| Dimension | Types | Robotics example |
| --- | --- | --- |
| By relationship | First-party (internal), second-party (customer or supplier), third-party (independent certification body) | A customer audits the vendor of a motion-control firmware library (second-party) |
| By subject | Process audit, product audit, system (management system) audit | A product audit checks that the shipped firmware image matches the approved release baseline |
| By timing | Scheduled, surveillance (periodic after certification), for-cause (triggered by an incident), unannounced | A for-cause audit follows a field incident involving an unexpected protective stop |
| By focus | Configuration audit, safety/functional safety assessment, security audit, license audit, data and ML governance audit | Dataset provenance audit for a perception model |
| By depth | Document audit, sampling-based records audit, observation (walk-the-process) audit | Observing a release engineer perform an OTA (over-the-air) update approval |

#### Configuration Audits

Configuration management traditionally defines two formal audits before releasing a baseline:

- **Functional Configuration Audit (FCA):** verifies that the item has achieved the performance and functional characteristics specified in its requirements, using test results as evidence.
- **Physical Configuration Audit (PCA):** verifies that the as-built item (the actual binaries, documents, and build scripts) matches the as-designed documentation.

#### Functional Safety Assessment

Standards such as IEC 61508 require a **functional safety assessment (FSA)**: an investigation, performed with a prescribed degree of independence, into whether the safety-related system meets its safety requirements. The required independence (an independent person, department, or organization) generally increases with the Safety Integrity Level (SIL) or the severity of potential consequences. The exact requirements depend on the standard and edition, so consult the applicable text.

#### Supplier and Open-Source Audits

Robotics products often embed third-party components: real-time operating systems, fieldbus stacks, perception SDKs, and open-source middleware such as ROS 2. A supplier audit checks the supplier's development process, change control, and defect handling. An open-source license audit checks that every dependency's license obligations are satisfied, using a **Software Bill of Materials (SBOM)**: a machine-readable inventory of components and versions in a software artifact. Common SBOM formats include SPDX and CycloneDX.

### Standards and Frameworks Commonly Used as Audit Criteria

| Domain | Standard or framework | Relevance |
| --- | --- | --- |
| General quality management | ISO 9001 (internal audit requirement in clause 9.2; design and development in clause 8.3) | Organization-wide quality system |
| Audit method | ISO 19011 | Guidelines for auditing management systems |
| Software lifecycle | ISO/IEC/IEEE 12207, ISO/IEC/IEEE 90003 | Lifecycle processes; applying ISO 9001 to software |
| SQA | IEEE 730 | SQA process planning and activities |
| Reviews and audits | IEEE 1028 | Review and audit procedures |
| Process capability | CMMI (appraised via SCAMPI), ISO/IEC 33000 series, Automotive SPICE | Maturity and capability ratings |
| Generic functional safety | IEC 61508 (software part: IEC 61508-3) | Safety lifecycle for electrical/electronic/programmable systems |
| Machinery safety | ISO 13849-1, ISO 10218-1/-2 (industrial robots and robot systems), ISO 3691-4 (driverless industrial trucks), ISO 13482 (personal care robots) | Robot and machinery safety |
| Medical | IEC 62304 (medical device software lifecycle), ISO 13485 (medical QMS), IEC 80601-2-77 (robotically assisted surgical equipment) | Surgical and rehabilitation robots |
| Automotive | ISO 26262, ISO 21448 (SOTIF), ISO/SAE 21434 | Road-vehicle functional safety, intended-functionality safety, cybersecurity |
| Avionics and drones | DO-178C | Airborne software assurance |
| Autonomy safety case | UL 4600 | Evaluation of autonomous products |
| Security | IEC 62443, ISO/IEC 27001 | Industrial control system security; information security management |
| Regulation (EU) | Machinery Regulation (EU) 2023/1230, EU AI Act, Cyber Resilience Act | Market access; application dates are phased and subject to amendment, so verify against current official sources |

Which of these apply depends on the product, market, and customer contract. The audit plan must name the exact criteria in scope.

### ISO 19011 Auditing Principles

ISO 19011 describes principles that underpin credible auditing:

1. **Integrity:** the foundation of professionalism.
2. **Fair presentation:** reporting truthfully and accurately.
3. **Due professional care:** applying diligence and judgment.
4. **Confidentiality:** protecting sensitive information.
5. **Independence:** impartiality and objectivity of conclusions.
6. **Evidence-based approach:** reaching reliable, reproducible conclusions from verifiable evidence in a systematic process.
7. **Risk-based approach:** focusing effort on what matters most.

### Audit Lifecycle

ISO 19011 structures an individual audit into six stages. The diagram below shows the cycle.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 220" width="800" height="220" role="img" aria-labelledby="auditTitle">
<title id="auditTitle">Audit Lifecycle (svg_diagram)</title>
<text x="400" y="26" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#35507a">Audit Lifecycle (svg_diagram)</text>
<rect x="20" y="70" width="106" height="60" rx="6" fill="#eef3fb" stroke="#35507a" />
<text x="73" y="95" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#1b2a41">1. Initiate</text>
<text x="73" y="114" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1b2a41">scope, criteria</text>
<rect x="146" y="70" width="106" height="60" rx="6" fill="#eef3fb" stroke="#35507a" />
<text x="199" y="95" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#1b2a41">2. Prepare</text>
<text x="199" y="114" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1b2a41">plan, checklists</text>
<rect x="272" y="70" width="106" height="60" rx="6" fill="#eef3fb" stroke="#35507a" />
<text x="325" y="95" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#1b2a41">3. Conduct</text>
<text x="325" y="114" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1b2a41">collect evidence</text>
<rect x="398" y="70" width="106" height="60" rx="6" fill="#eef3fb" stroke="#35507a" />
<text x="451" y="95" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#1b2a41">4. Report</text>
<text x="451" y="114" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1b2a41">findings, grading</text>
<rect x="524" y="70" width="106" height="60" rx="6" fill="#eef3fb" stroke="#35507a" />
<text x="577" y="95" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#1b2a41">5. Complete</text>
<text x="577" y="114" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1b2a41">retain records</text>
<rect x="650" y="70" width="106" height="60" rx="6" fill="#eef3fb" stroke="#35507a" />
<text x="703" y="95" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#1b2a41">6. Follow-up</text>
<text x="703" y="114" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1b2a41">verify CAPA</text>
<line x1="126" y1="100" x2="144" y2="100" stroke="#35507a" stroke-width="1.5" marker-end="url(#arrow)" />
<line x1="252" y1="100" x2="270" y2="100" stroke="#35507a" stroke-width="1.5" marker-end="url(#arrow)" />
<line x1="378" y1="100" x2="396" y2="100" stroke="#35507a" stroke-width="1.5" marker-end="url(#arrow)" />
<line x1="504" y1="100" x2="522" y2="100" stroke="#35507a" stroke-width="1.5" marker-end="url(#arrow)" />
<line x1="630" y1="100" x2="648" y2="100" stroke="#35507a" stroke-width="1.5" marker-end="url(#arrow)" />
<path d="M 703 130 L 703 175 L 73 175 L 73 132" fill="none" stroke="#35507a" stroke-width="1.5" stroke-dasharray="5 4" marker-end="url(#arrow)" />
<text x="388" y="196" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#35507a">next audit cycle / re-audit of closed findings</text>
</svg>

#### Stage Details

| Stage | Activities | Outputs |
| --- | --- | --- |
| Initiate | Define objectives, scope, criteria; appoint the lead auditor; confirm feasibility and auditee cooperation | Audit mandate |
| Prepare | Review documentation; assess risk; draft the audit plan; build checklists; plan sampling | Audit plan, checklists |
| Conduct | Opening meeting; collect evidence (records, interviews, observation, tool data); evaluate against criteria; draft findings; closing meeting | Findings with evidence references |
| Report | Prepare and distribute the audit report, including scope, criteria, findings, conclusions, and any limitations | Audit report |
| Complete | Close the audit, retain records per retention policy, and handle confidentiality | Archived audit file |
| Follow-up | Verify corrective actions were implemented *and effective* | Closure records, re-audit plan |

### Roles and Independence

| Role | Responsibility |
| --- | --- |
| Audit program manager | Owns the audit program, resources, and risk-based schedule |
| Lead auditor | Leads the team, owns the plan, report, and conclusions |
| Auditor | Collects and evaluates evidence |
| Technical expert | Provides domain knowledge (e.g., motion control, safety PLCs) without judging conformity alone |
| Process owner | Owns the procedure being audited and approves corrective actions |
| Auditee | Provides access and evidence; responds to findings |

**Independence rules of thumb**

- Auditors must not audit their own work or work reporting to them.
- SQA should have a reporting line separate from the project manager so findings cannot be suppressed by schedule pressure.
- For safety assessments at higher integrity levels, independence typically extends to a separate department or organization. Consult the governing standard for exact requirements.
- Auditor competence includes audit methodology, knowledge of the criteria, and enough domain understanding to recognize meaningful evidence.

### Planning: Scope, Criteria, and Risk-Based Targeting

A defensible audit plan states:

1. **Objectives** (e.g., confirm the release process satisfies the change-control procedure).
2. **Scope** (organizational units, products, time window, locations, including remote or simulation environments).
3. **Criteria** (named documents and clauses).
4. **Sampling strategy** (see below).
5. **Schedule, team, and logistics** (access to repositories, CI systems, ticket trackers, lab and HIL (Hardware-in-the-Loop) facilities).
6. **Confidentiality and safety constraints** (e.g., escorted access near operating robot cells).

#### Risk-Based Prioritization

A common heuristic scores each candidate process or project:

$$R = S \times L$$

where $S$ is the severity of the consequences of nonconformity (e.g., safety-related vs. cosmetic) and $L$ is the likelihood of nonconformity, informed by past findings, process change, staff turnover, or schedule pressure. Higher $R$ implies earlier or more frequent audits. This is a planning heuristic, not a standardized formula; organizations commonly adapt it.

Triggers that raise priority:

- Newly introduced processes or tools (e.g., a new CI pipeline, a new simulator).
- High-severity items such as safety-rated controllers and protective-stop logic.
- Prior major findings or repeat findings.
- Field incidents or customer complaints.
- Major organizational change, such as team mergers or supplier changes.

### Evidence and Sampling

#### Evidence Types

| Evidence type | Examples in a robotics project |
| --- | --- |
| Documented records | Approved requirements specification, hazard log, review minutes, signed release checklist |
| System and tool data | Git history, pull-request review records, CI logs, issue-tracker transitions, artifact registry metadata |
| Test artifacts | Unit test reports, simulation run logs, HIL results, recorded sensor data (e.g., ROS bag files) with provenance |
| Physical or build artifacts | The release image and its checksum, signed firmware, calibration certificates |
| Interviews | Statements from developers, release engineers, safety managers (to be corroborated by records) |
| Observation | Watching the OTA release procedure performed |

Interview statements are the weakest form of evidence on their own. Auditors corroborate them with records or system data.

#### Design Effectiveness vs. Operating Effectiveness

- **Test of design:** Is the control, as written, capable of achieving its objective? (e.g., Does the change-control procedure require independent review of safety-related changes?)
- **Test of operating effectiveness:** Was the control applied consistently during the audit period? (e.g., Do sampled pull requests show independent approval?)

A control that exists only on paper, or can be silently bypassed by administrators, passes the first test but fails the second.

#### Sampling Mathematics

Auditors rarely examine every record. For attribute sampling with random selection from a large population, if **zero** nonconformities are found in a sample of size $n$, then with confidence $C$ the true nonconformity rate is below $p$ when:

$$n \ge \frac{\ln(1 - C)}{\ln(1 - p)}$$

| Confidence $C$ | Tolerable rate $p$ | Required sample size $n$ (zero failures allowed) |
| --- | --- | --- |
| 0.95 | 0.10 | 29 |
| 0.95 | 0.05 | 59 |
| 0.95 | 0.01 | 299 |

A common approximation at 95% confidence is $p \approx 3/n$ (the "rule of three"). For small populations, the hypergeometric distribution gives smaller required sample sizes. If any nonconformity appears, the zero-failure conclusion no longer holds, and the auditor must enlarge the sample or treat the process as systemically deficient.

**Stratification** improves efficiency: sample safety-related changes separately from routine ones so that high-risk items are always covered. Judgmental sampling (choosing suspicious items deliberately) is useful for for-cause audits but does not support statistical conclusions about the whole population.

### Software-Specific Audit Areas

| Audit area | What the auditor checks | Typical evidence |
| --- | --- | --- |
| Requirements management | Requirements are uniquely identified, baselined, and change-controlled | Requirements database, change records |
| Traceability | Every requirement traces to design, code, and at least one verification activity; no orphan tests | Requirements Traceability Matrix (RTM), tool exports |
| Code review compliance | Independent review before merge; reviewers differ from authors; review criteria applied | Pull-request metadata, review checklists |
| Coding standard compliance | Static analysis rules enforced (e.g., MISRA C/C++ in safety firmware) with deviations justified | Analyzer reports, deviation register |
| Verification and validation | Test plans executed, results recorded, regression coverage maintained, simulation fidelity justified | Test reports, coverage reports, HIL logs |
| Configuration management | Controlled baselines, reproducible builds, tagged releases (FCA/PCA) | Tags, build logs, checksums |
| Change control | Impact analysis performed, safety impact assessed, approvals obtained before merge or release | Change requests, impact assessments |
| Defect management | Defects triaged, severity assigned, safety-relevant defects escalated, closure verified | Issue tracker data |
| Safety lifecycle | Hazard analysis current; safety requirements trace to mitigations; safety case reflects the released version | Hazard log, safety case |
| Tool qualification | Tools whose errors could affect safety are classified and qualified as needed (IEC 61508-3 tool classes T1-T3; ISO 26262-8 tool confidence levels) | Qualification reports |
| Security and supply chain | SBOM generated, vulnerabilities triaged, artifacts signed, dependencies pinned | SBOM, vulnerability scan results, signature records |
| Data and ML governance | Training data provenance, dataset versioning, model evaluation records, retraining approvals | Dataset manifests, model cards, evaluation logs |
| Release and deployment | Release criteria met, rollback plan exists, OTA approvals recorded, fleet rollout staged | Release checklist, deployment logs |
| Record retention | Records retained for the required period and retrievable | Archive inventory |

Terms refreshed:

- A **Hazard and Risk Analysis (HARA)** identifies hazardous events, their severity, exposure, and controllability to derive safety goals.
- A **safety case** is a structured argument, supported by evidence, that a system is acceptably safe. It is often drawn in Goal Structuring Notation (GSN).
- **FMEA (Failure Modes and Effects Analysis)** systematically lists how components can fail and what the effects would be.

### Example: Audit Checklist as Structured Data

Machine-readable checklists let audit evidence be linked to specific checks and reused across audit cycles. The criteria shown here are illustrative internal procedure identifiers.

**Example**

```yaml
audit:
  id: AUD-2026-014
  type: internal-process-audit
  scope: "Release process for AMR navigation stack v3.2.0"
  period: "2026-07-01 to 2026-09-15"
  criteria:
    - "SDP-6.1 Change control procedure (internal)"
    - "SQAP-7.2 Verification and traceability (internal)"
    - "ISO 9001:2015 clause 8.3 Design and development"
  sampling:
    population: "42 pull requests merged to main during the period"
    sample_size: 15
    method: "stratified random (safety-related changes sampled separately)"
  checks:
    - id: C-01
      question: "Does each sampled PR have at least one approving review from a non-author?"
      evidence_source: "Git hosting platform review records"
      result: pending
    - id: C-02
      question: "Do safety-related PRs include a documented safety impact assessment?"
      evidence_source: "PR description template, linked impact assessment"
      result: pending
    - id: C-03
      question: "Does the released image checksum match the approved baseline?"
      evidence_source: "Artifact registry, release record"
      result: pending
    - id: C-04
      question: "Are all coding-standard deviations recorded with approval and expiry date?"
      evidence_source: "Deviation register"
      result: pending
```

### Findings: Classification and Reporting

#### Typical Finding Grades

| Grade | Definition | Example | Example response expectation (organization-defined) |
| --- | --- | --- | --- |
| Major nonconformity | Absence or breakdown of a required process, or a systemic lapse that could compromise safety or compliance of delivered products | Safety-related changes merged without independent review across multiple releases | Containment immediately; corrective action plan within a short fixed deadline |
| Minor nonconformity | Isolated lapse that does not indicate a systemic failure | One non-safety PR merged without a linked ticket | Correction and root cause within a standard cycle |
| Observation | Not a nonconformity, but a condition that could become one | Review checklist is outdated but still functional | Tracked and reviewed at management meeting |
| Opportunity for improvement | Suggestion to improve efficiency or robustness | Automate checksum verification | Optional |
| Good practice | Noteworthy strength | Fully automated traceability gate | Shared with other teams |

Response time expectations vary by organization and certification scheme, so define them in the audit procedure.

#### Writing a Good Finding

A finding must be **specific, evidence-backed, and criterion-linked**. A reusable structure is:

1. **Criterion:** the exact requirement (document and clause).
2. **Condition:** what was observed (facts only).
3. **Evidence:** identifiers of records examined (PR numbers, run IDs, file hashes).
4. **Scope of impact:** isolated or systemic; count of instances in the sample.
5. **Grade.**

**Example**

- *Criterion:* SDP-6.1 §4: Safety-related changes require independent approval before merge.
- *Condition:* 3 of 15 sampled safety-related pull requests were merged with no approving review from a person other than the author.
- *Evidence:* PR #2218, #2241, #2260 (review records exported 2026-09-20).
- *Scope:* Recurring across three months; indicates the branch protection rule is not enforced for repository administrators.
- *Grade:* Major.

#### Audit Report Contents

- Objectives, scope, criteria, audit dates, team, and auditees.
- Summary conclusions and overall assessment.
- Findings with evidence references.
- Limitations (areas not examined, restricted access, sample size).
- Distribution list and confidentiality statement.

### Corrective and Preventive Action (CAPA)

A finding is not closed when someone promises to fix it. It is closed when an auditor verifies that the cause was eliminated and the fix works.

```mermaid
flowchart TD
    A[Finding raised] --> B{Severity grade}
    B -->|Major| C[Immediate containment]
    B -->|Minor| D[Schedule correction]
    B -->|Observation| E[Track as improvement item]
    C --> F[Root cause analysis]
    D --> F
    F --> G[Corrective action plan]
    G --> H[Implement and record evidence]
    H --> I{Auditor verifies effectiveness}
    I -->|Effective| J[Close finding]
    I -->|Not effective| F
    E --> K[Review at management meeting]
```

#### Root Cause Analysis Techniques

- **5 Whys:** repeatedly ask why until a process or system cause (not a person) emerges.
- **Fishbone (Ishikawa) diagram:** organize causes by category such as people, process, tools, environment, and requirements.
- **Fault tree analysis:** logical decomposition of how a top-level failure can occur.

**Example 5 Whys**

1. Why was an unreviewed safety change merged? The author was an administrator and bypassed branch protection.
2. Why could administrators bypass it? The protection rule allowed administrator bypass.
3. Why was that setting enabled? It was the default and was never reviewed during repository setup.
4. Why was it never reviewed? The repository setup checklist did not include a control-enforcement check.
5. Why not? Setup checklists were never derived from the change-control procedure.

*Corrective action:* disable administrator bypass for protected branches, with emergency-change procedure documented. *Preventive action:* derive repository setup checklist from the change-control procedure and audit all repositories.

### Metrics

Metrics let management see trends, but they should be interpreted alongside qualitative context.

$$CR = \frac{N_{\text{conforming}}}{N_{\text{assessed}}} \times 100\%$$

where $CR$ is the compliance rate, $N_{\text{conforming}}$ is the number of sampled items that satisfy the criterion, and $N_{\text{assessed}}$ is the sample size.

$$\text{MTTC} = \frac{1}{m} \sum_{i=1}^{m} \left( t_{\text{close},i} - t_{\text{open},i} \right)$$

where $\text{MTTC}$ is the mean time to close findings and $m$ is the number of closed findings.

$$\text{RFR} = \frac{N_{\text{repeat}}}{N_{\text{total}}}$$

where $\text{RFR}$ is the repeat finding rate (findings recurring after being closed). A high $\text{RFR}$ signals ineffective root cause analysis.

Other useful measures:

- **Audit coverage:** audited processes divided by total in-scope processes.
- **On-time closure rate:** findings closed by their due date divided by findings due.
- **Finding density:** findings per audited artifact or per audit-hour.
- **Overdue major findings:** count and age.

**Caution:** Targets on metrics create incentives. If teams are rewarded for low finding counts, they may hide problems. Pair metrics with trend review and independent validation.

### Automating Compliance

Manual audits are expensive and sample only a fraction of activity. **Compliance as code** encodes process rules as automated checks so that evidence is produced as a byproduct of normal work and violations are blocked or flagged immediately. Automated gates *reduce* the audit sampling burden but do not eliminate independent audits, because an auditor must still verify that the automation itself is correct and cannot be bypassed.

```mermaid
flowchart LR
    DEV[Commit or pull request] --> CI[CI compliance gates]
    CI -->|pass| MERGE[Merge to protected branch]
    CI -->|fail| BLOCK[Blocked and finding logged]
    MERGE --> REL[Signed release and SBOM]
    CI --> EV[Evidence store]
    REL --> EV
    EV --> AUD[Auditor read-only access]
```

#### Example 1: Requirement-to-Test Traceability Audit Script

This script reads a requirements file and scans test files for requirement identifiers, then reports uncovered requirements and orphan references, grading uncovered safety-related requirements as major.

**Example**

```python
#!/usr/bin/env python3
"""trace_audit.py - requirement-to-test traceability audit (illustrative)."""
from __future__ import annotations

import argparse
import csv
import json
import re
import sys
from pathlib import Path

REQ_PATTERN = re.compile(r"\bREQ-[A-Z]{2,5}-\d{3}\b")


def load_requirements(path: Path) -> dict[str, dict[str, str]]:
    with path.open(newline="", encoding="utf-8") as fh:
        return {row["id"]: row for row in csv.DictReader(fh)}


def scan_tests(test_dir: Path) -> dict[str, list[str]]:
    coverage: dict[str, list[str]] = {}
    for file in sorted(test_dir.rglob("test_*.py")):
        text = file.read_text(encoding="utf-8", errors="replace")
        for req_id in sorted(set(REQ_PATTERN.findall(text))):
            coverage.setdefault(req_id, []).append(str(file))
    return coverage


def audit(reqs: dict[str, dict[str, str]],
          coverage: dict[str, list[str]]) -> list[dict[str, str]]:
    findings: list[dict[str, str]] = []
    for req_id, req in sorted(reqs.items()):
        if req_id not in coverage:
            safety = req.get("safety_related", "no").strip().lower() == "yes"
            findings.append({
                "finding": f"NC-{req_id}",
                "grade": "major" if safety else "minor",
                "criterion": "SQAP-7.2: every requirement is verified by at least one test",
                "evidence": f"No test file references {req_id} ({req.get('title', '')})",
            })
    for req_id in sorted(set(coverage) - set(reqs)):
        findings.append({
            "finding": f"OBS-{req_id}",
            "grade": "observation",
            "criterion": "SQAP-7.3: tests reference only baselined requirements",
            "evidence": f"{req_id} referenced in {', '.join(coverage[req_id])} but absent from baseline",
        })
    return findings


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--requirements", type=Path, required=True)
    parser.add_argument("--tests", type=Path, required=True)
    parser.add_argument("--out", type=Path, required=True)
    args = parser.parse_args()

    reqs = load_requirements(args.requirements)
    coverage = scan_tests(args.tests)
    findings = audit(reqs, coverage)

    covered = sum(1 for r in reqs if r in coverage)
    report = {
        "requirements_total": len(reqs),
        "requirements_covered": covered,
        "coverage_percent": round(100 * covered / len(reqs), 1) if reqs else 0.0,
        "findings": findings,
    }
    args.out.parent.mkdir(parents=True, exist_ok=True)
    args.out.write_text(json.dumps(report, indent=2), encoding="utf-8")
    print(json.dumps(report, indent=2))
    return 1 if any(f["grade"] == "major" for f in findings) else 0


if __name__ == "__main__":
    sys.exit(main())
```

Sample `docs/requirements.csv`:

```csv
id,title,safety_related
REQ-NAV-001,Stop within 1.2 m when obstacle detected at 1.0 m/s,yes
REQ-NAV-002,Replan route within 500 ms of blocked path,no
REQ-SAF-001,Protective stop on lidar timeout,yes
REQ-LOG-004,Log pose at 10 Hz,no
```

Assume `tests/test_navigation.py` references `REQ-NAV-001`, `REQ-NAV-002`, and `REQ-NAV-009`.

**Output**

```json
{
  "requirements_total": 4,
  "requirements_covered": 2,
  "coverage_percent": 50.0,
  "findings": [
    {
      "finding": "NC-REQ-LOG-004",
      "grade": "minor",
      "criterion": "SQAP-7.2: every requirement is verified by at least one test",
      "evidence": "No test file references REQ-LOG-004 (Log pose at 10 Hz)"
    },
    {
      "finding": "NC-REQ-SAF-001",
      "grade": "major",
      "criterion": "SQAP-7.2: every requirement is verified by at least one test",
      "evidence": "No test file references REQ-SAF-001 (Protective stop on lidar timeout)"
    },
    {
      "finding": "OBS-REQ-NAV-009",
      "grade": "observation",
      "criterion": "SQAP-7.3: tests reference only baselined requirements",
      "evidence": "REQ-NAV-009 referenced in tests/test_navigation.py but absent from baseline"
    }
  ]
}
```

The process exits with status 1 because a safety-related requirement has no verification. A CI system treats the nonzero exit as a failed gate.

A reference in a test file shows that a link exists, not that the test is adequate. Traceability audits must still sample test content for sufficiency.

#### Example 2: CI Workflow That Produces Audit Evidence

**Example**

```yaml
name: compliance-gate
on:
  pull_request:
    branches: [main]

permissions:
  contents: read

jobs:
  compliance:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
        with:
          fetch-depth: 0

      - uses: actions/setup-python@v5
        with:
          python-version: "3.12"

      - name: Traceability audit
        run: >
          python tools/trace_audit.py
          --requirements docs/requirements.csv
          --tests tests/
          --out audit/trace_report.json

      - name: Static analysis
        run: ./tools/run_static_analysis.sh audit/static_analysis.sarif

      - name: Generate SBOM
        uses: anchore/sbom-action@v0
        with:
          format: cyclonedx-json
          output-file: audit/sbom.cdx.json

      - name: Upload evidence
        if: always()
        uses: actions/upload-artifact@v4
        with:
          name: compliance-evidence-${{ github.sha }}
          path: audit/
          retention-days: 365
```

Notes:

- `if: always()` uploads evidence even when a gate fails, so failures leave records.
- Action versions, input names, and retention limits vary by platform and plan; verify against current platform documentation.
- Evidence retention in the CI platform may be shorter than regulatory retention requirements. Copy final release evidence to a controlled archive.

#### Example 3: Policy as Code with Open Policy Agent (Rego)

Open Policy Agent (OPA) evaluates policies written in Rego against structured input. Here the input is a release manifest.

**Example**

Input `release_manifest.json`:

```json
{
  "release": "3.2.0",
  "author": "alice",
  "reviewers": ["bob"],
  "safety_review": { "approved": true },
  "test_results": { "coverage_percent": 82.5, "failed": 0 },
  "hazard_log": [
    { "id": "H-07", "severity": "critical", "status": "closed" },
    { "id": "H-12", "severity": "catastrophic", "status": "open" }
  ]
}
```

Policy `release_policy.rego`:

```rego
package release.compliance

import rego.v1

default allow := false

allow if count(violations) == 0

violations contains msg if {
    not input.safety_review.approved
    msg := "Safety review is not approved"
}

violations contains msg if {
    count(input.reviewers) < 1
    msg := "At least one independent reviewer is required"
}

violations contains msg if {
    some r in input.reviewers
    r == input.author
    msg := "Author cannot act as their own reviewer"
}

violations contains msg if {
    input.test_results.failed > 0
    msg := sprintf("%d failing tests in release candidate", [input.test_results.failed])
}

violations contains msg if {
    input.test_results.coverage_percent < 80
    msg := sprintf("Coverage %v is below the 80 percent threshold", [input.test_results.coverage_percent])
}

violations contains msg if {
    some h in input.hazard_log
    h.status == "open"
    h.severity in {"critical", "catastrophic"}
    msg := sprintf("Open %s hazard %s blocks release", [h.severity, h.id])
}
```

Evaluating this input returns `allow = false` with the violation "Open catastrophic hazard H-12 blocks release". The threshold of 80 percent is an arbitrary illustration; real thresholds come from the project's verification plan. The `import rego.v1` syntax requires a reasonably recent OPA version.

#### Example 4: Local Commit-Message Hook, and Why It Is Not Enough

```bash
#!/usr/bin/env bash
# .git/hooks/commit-msg  (or managed through a hook framework)
msg_file="$1"
if ! grep -Eq '^(feat|fix|docs|test|refactor|chore)\([A-Z]+-[0-9]+\): ' "$msg_file"; then
  echo "ERROR: commit message must match type(TICKET-123): summary" >&2
  exit 1
fi
```

Local hooks can be skipped (for example with `git commit --no-verify`) or never installed. An auditor treating a local hook as an enforced control would be mistaken. **Enforcement must be server-side** (protected branches, required status checks, required reviews, push rules), and the audit must verify the server-side configuration, including who can bypass it. Platform behavior and available settings vary by hosting provider and plan.

### Audit Trails and Evidence Integrity

Evidence is only useful if it is trustworthy. Properties auditors look for:

- **Completeness:** records exist for the whole period.
- **Authenticity:** records can be attributed to a real person or system.
- **Integrity:** records have not been altered after the fact.
- **Retrievability:** records can be found within the time an auditor reasonably needs.
- **Retention:** records are kept for the period required by contract or regulation.

#### Hash-Chained Evidence Manifest

A manifest listing each evidence file with a cryptographic hash, linked to the previous manifest's hash, makes tampering detectable.

**Example**

```python
import hashlib
import json
from datetime import datetime, timezone
from pathlib import Path


def sha256_file(path: Path) -> str:
    digest = hashlib.sha256()
    with path.open("rb") as fh:
        for chunk in iter(lambda: fh.read(1 << 20), b""):
            digest.update(chunk)
    return digest.hexdigest()


def build_manifest(evidence_dir: Path, previous_hash: str | None) -> dict:
    entries = []
    for p in sorted(evidence_dir.rglob("*")):
        if p.is_file():
            entries.append({
                "path": str(p.relative_to(evidence_dir)),
                "sha256": sha256_file(p),
                "bytes": p.stat().st_size,
            })
    body = {
        "created_utc": datetime.now(timezone.utc).isoformat(),
        "previous_manifest_sha256": previous_hash,
        "entries": entries,
    }
    canonical = json.dumps(body, sort_keys=True, separators=(",", ":")).encode("utf-8")
    body["manifest_sha256"] = hashlib.sha256(canonical).hexdigest()
    return body
```

A hash chain provides **tamper evidence**, not **tamper prevention**. For stronger assurance combine it with digital signatures (e.g., Sigstore/cosign signing, in-toto attestations), write-once storage, restricted write access, and off-system copies. **SLSA** (Supply-chain Levels for Software Artifacts) is a framework describing progressively stronger guarantees about how an artifact was built; many teams use it to define build-provenance requirements.

### Robotics-Specific Considerations

| Concern | What an auditor looks for |
| --- | --- |
| Simulation as evidence | Simulator version pinned; model fidelity and validity argued; scenarios traceable to requirements and hazards; results reproducible |
| HIL and field testing | Test bench configuration recorded; calibration current; test logs retained with provenance |
| Recorded data (e.g., ROS bags) | Dataset versioned, labeled with software version and hardware configuration, stored immutably |
| Safety-rated functions | Safety requirements allocated to safety-rated hardware or software; separation from non-safety code demonstrated; change impact analysis for any modification |
| Real-time behavior | Timing analysis evidence (worst-case execution time, jitter measurements) attached to timing-critical requirements |
| Hardware/software coupling | Compatibility matrix between firmware, middleware, and hardware revisions maintained and enforced at deployment |
| OTA updates | Update approvals, staged rollout records, rollback tests, signed update packages, version inventory of the fleet |
| Perception and ML | Dataset provenance, labeling quality records, evaluation on held-out scenarios, documented operational design domain (ODD), retraining approvals |
| Incident management | Field incidents logged, analyzed, linked to hazards and changes, with CAPA where warranted |
| Calibration and configuration data | Parameter files (e.g., robot kinematic calibration, safety zone definitions) are baselined and change-controlled |

### Worked Scenario: Release Audit of a Mobile Robot Navigation Stack

**Context.** A company releases version 3.2.0 of the navigation software for an autonomous mobile robot (AMR) that operates near people in a warehouse. An internal audit is scheduled before the customer rollout.

**Step 1: Scope and criteria.** The audit covers the release process from the freeze of requirements to OTA deployment approval. Criteria are the internal change-control and verification procedures and the customer's contractual quality clauses.

**Step 2: Sampling.** Of 42 merged pull requests, 15 are sampled with stratification: all 6 safety-related changes plus 9 randomly drawn others.

**Step 3: Evidence collection.**

- Export review records from the Git hosting platform.
- Run the traceability audit script and archive the report.
- Retrieve the HIL test report and verify its linked software version matches the release tag.
- Compare the SHA-256 of the artifact in the registry with the checksum in the release record.
- Inspect the hazard log for open high-severity hazards.
- Review the SBOM for vulnerable or unapproved-license components.

**Step 4: Findings.**

| Finding | Grade | Rationale |
| --- | --- | --- |
| Three safety-related PRs merged without independent review | Major | Systemic control failure affecting safety-related changes |
| Requirement REQ-LOG-004 has no test | Minor | Isolated, not safety-related |
| HIL report references simulator build number not recorded in baseline | Minor | Weakens reproducibility |
| Fully automated checksum verification in the release job | Good practice | Candidate for adoption by other teams |

**Step 5: Reporting and CAPA.** The release is placed on hold for the safety-related changes until independent reviews are performed retroactively. The root cause (administrator bypass on branch protection) is corrected, and a preventive action audits all repositories.

**Step 6: Follow-up.** After two weeks the auditor samples new merges to confirm the control operates effectively and then closes the major finding.

### Handling Deviations and Process Tailoring

Real projects need exceptions. Audited organizations manage them through a **deviation (waiver) process** with these properties:

- Written justification and risk assessment.
- Approval by an authorized role (and by safety management where safety is affected).
- Defined scope and expiry date.
- Recorded in a register the auditor can inspect.

**Tailoring** adapts a standard process to a project (for example, omitting a review type for a trivial change class). It should be documented in the project plan and approved up front. Auditors judge tailoring against its documented rationale; undocumented tailoring is a nonconformity.

### Compliance in Agile and DevOps Environments

Compliance does not require a waterfall process. Practices that reconcile iteration with auditability:

- Put compliance items into the **Definition of Done** (traceability link present, independent review recorded, tests linked, impact analysis completed for safety-related changes).
- Classify changes by risk and define **standard (pre-approved) change** categories for low-risk work, while retaining stricter paths for safety-related changes.
- Generate evidence automatically in pipelines rather than assembling it before the audit.
- Use **continuous auditing**: dashboards and automated checks monitor controls throughout the period, with periodic independent audits sampling and testing the automation.
- Hold a **release readiness audit** at each externally released baseline, covering a checklist of safety, security, and configuration criteria.
- Keep process documentation lean and executable (templates, checklists, pipeline definitions) so that documentation stays aligned with practice.

### Common Pitfalls and Anti-Patterns

| Anti-pattern | Why it harms | Remedy |
| --- | --- | --- |
| Audit theater: preparing a special "audit version" of the evidence | Hides real practice, creates false assurance | Audit live systems and tool data; use unannounced samples |
| Paper compliance: documented process not matching real work | Procedures are ignored; failures surface late | Test operating effectiveness; simplify procedures |
| Retroactive evidence: signatures or records created after the fact | Destroys the integrity of the audit trail | Timestamped, system-generated records; immutable storage |
| Checkbox culture | Teams optimize for passing, not for safety | Focus on risk and outcomes; auditors ask "why" |
| Blaming individuals | Suppresses reporting | Root cause analysis at process level; just-culture policy |
| Metric gaming | Distorts behavior | Combine metrics with qualitative review |
| Unverified automation | A gate that silently fails open gives false confidence | Test the gates themselves (negative tests); audit bypass paths and exception logs |
| Closing findings without effectiveness checks | Repeat findings | Require auditor verification before closure |
| No independence | Findings are softened or ignored | Separate reporting lines; external or cross-team auditors |
| Audit fatigue and overload | Auditees treat audits as obstruction | Risk-based scheduling; combine audits; reuse automated evidence |

### Audit Readiness Checklist

- Process documents are current, approved, and accessible.
- Roles and responsibilities are defined and known to staff.
- Baselines and change records are retrievable for the audit period.
- Traceability data are complete and tool-exportable.
- Hazard log and safety case reflect the released version.
- Open nonconformities from earlier audits have owners and due dates.
- Tool configurations (branch protection, required checks, access rights) match the documented controls.
- Deviation register is current.
- SBOM and vulnerability triage records exist for each release.
- Evidence retention and archive procedures are tested.

### Conclusion

Audits and process compliance convert engineering claims ("we review all safety changes," "every requirement is tested") into evidence-backed assurance. Effective practice combines a risk-based audit program run to a recognized method (ISO 19011), clear and graded findings, rigorous CAPA with effectiveness checks, and automated controls whose enforcement is itself audited. In robotics, where software failures can cause physical harm, auditors must pay particular attention to safety lifecycle evidence, simulation and HIL validity, change impact on safety-related functions, and the integrity of release and OTA mechanisms. Compliance is a means to a safe, reliable product, not a substitute for sound engineering.

**Related Topics**

- Functional Safety Lifecycle and Safety Cases (IEC 61508, ISO 13849, ISO 26262)
- Requirements Traceability Matrices and Tooling
- Configuration Management, Baselines, and Release Engineering
- Formal Technical Reviews and Code Inspections
- Root Cause Analysis Methods (5 Whys, Fishbone, Fault Tree Analysis)
- Software Bill of Materials, Supply Chain Security, and SLSA
- Tool Qualification for Safety-Critical Development
- Process Maturity Models (CMMI, Automotive SPICE, ISO/IEC 33000)
- Verification of Simulation Fidelity and Test Evidence Credibility
- Data and ML Governance for Perception Systems
- Continuous Compliance and Policy as Code (OPA, Conftest)
- Regulatory Frameworks for Robotics (EU Machinery Regulation, EU AI Act, Cyber Resilience Act)