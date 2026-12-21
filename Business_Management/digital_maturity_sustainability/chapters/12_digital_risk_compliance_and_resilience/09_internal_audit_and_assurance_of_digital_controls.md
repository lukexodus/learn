## Internal Audit and Assurance of Digital Controls


### Definitions and Scope

**Internal audit** is an independent, objective assurance and consulting activity that evaluates and improves governance, risk management, and control processes. **Assurance** is an examination of evidence to give stakeholders a reasoned conclusion on the design and operating effectiveness of a subject matter, such as a control, process, system, or report. **Digital controls** are the policies, procedures, technical mechanisms, and automated rules that manage risks arising from digital technology, data, and digitally enabled processes.

Digital controls fall into three layers:

| Layer | Description | Examples |
| --- | --- | --- |
| Governance-level | Direction, accountability, and oversight of technology | IT strategy alignment, risk appetite, board reporting |
| Management-level | Processes that run technology safely | Change management, incident response, vendor management |
| Technical-level | Mechanisms embedded in systems | MFA enforcement, encryption, automated three-way match, logging |

Internal audit provides assurance (an evaluation against criteria), advisory services (consulting that does not assume management responsibility), and, where mandated, follow-up on remediation. Independence is the defining constraint. Auditors do not design or operate the controls they later opine on.

**Key Points**

- Assurance conclusions require defined criteria, sufficient and reliable evidence, and documented professional judgment.
- Digital controls can be preventive, detective, or corrective, and manual, automated, or hybrid.
- Automated controls tend to operate consistently once configured, so assurance shifts toward configuration, change integrity, and access to the underlying logic.

### Why It Matters for Digital Maturity and Sustainability

Digital maturity increases dependence on systems, data, and third parties. Control failures then propagate faster and wider, so assurance must keep pace with the transformation it oversees.

- **Digital maturity:** Mature organizations embed controls in platforms (policy-as-code, automated approvals, continuous monitoring). Assurance moves from sample-based periodic testing to analytics-driven and continuous approaches.
- **Sustainability reporting:** Sustainability disclosures (for example emissions data, energy use, workforce metrics) are produced by digital systems and spreadsheets. Assurance over sustainability information increasingly depends on the same control concepts used for financial reporting: data lineage, completeness, accuracy, and change control.
- **Sustainable control environments:** Control sprawl creates fatigue, cost, and duplicated testing. Rationalizing controls, automating evidence collection, and combining assurance efforts reduce both cost and environmental footprint (compute, travel, paper).
- **Resilience as sustainability of operations:** Regulators treat operational resilience as a core obligation, so assurance of continuity and recovery capabilities is part of the mandate.

### Governance Models and Standards

An organization rarely audits against a single framework. The audit universe usually maps several frameworks to one control library.

| Framework or Standard | Role in Assurance |
| --- | --- |
| IIA Three Lines Model (2020) | Defines roles: management (first and second lines), internal audit (third line), governing body oversight |
| IIA Global Internal Audit Standards (2024, effective January 2025) | Mandatory practice requirements: five domains and 15 principles covering purpose, ethics, governance, management, and performance of internal audit |
| IIA Topical Requirements | Mandatory minimum criteria for specific risk areas such as cybersecurity [Unverified: confirm current effective dates on the IIA website] |
| COSO Internal Control Integrated Framework (2013) | Five components and 17 principles; baseline for internal control over reporting |
| COBIT 2019 | IT governance and management objectives; the MEA domain covers monitoring, internal control, compliance, and assurance |
| ISO/IEC 27001:2022 and 27002:2022 | Information security management system and control catalog (93 controls in four themes) |
| NIST Cybersecurity Framework 2.0 | Six functions: Govern, Identify, Protect, Detect, Respond, Recover |
| SOC 1, SOC 2, ISAE 3402, ISAE 3000 (Revised) | Independent attestation over service organizations and non-financial subject matter |
| ISAE 3410, ISSA 5000 | Assurance over greenhouse gas statements and sustainability information [Unverified: confirm adoption status by jurisdiction] |
| ISO/IEC 42001:2023, NIST AI RMF 1.0 | AI management system and AI risk management guidance |
| ISO 22301 | Business continuity management systems |
| EU DORA, NIS2, GDPR, CSRD | Regulatory obligations on ICT resilience, network and information security, privacy, and sustainability reporting (applicability depends on entity type and jurisdiction) |

Three Lines Model for digital control assurance:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 390" width="720" role="img" font-family="Arial, Helvetica, sans-serif">
<title>Three Lines Model for Digital Control Assurance (svg_diagram)</title>
<text x="360" y="24" font-size="15" font-weight="bold" text-anchor="middle" fill="#111111">Three Lines Model for Digital Control Assurance (svg_diagram)</text>
<rect x="20" y="40" width="680" height="56" rx="8" fill="#dbeafe" stroke="#1d4ed8" />
<text x="360" y="64" font-size="13" font-weight="bold" text-anchor="middle" fill="#111111">Governing Body (Board / Audit Committee)</text>
<text x="360" y="84" font-size="11" text-anchor="middle" fill="#111111">Accountability, oversight, risk appetite, integrity</text>
<rect x="20" y="124" width="210" height="150" rx="8" fill="#dcfce7" stroke="#15803d" />
<text x="125" y="148" font-size="13" font-weight="bold" text-anchor="middle" fill="#111111">First Line</text>
<text x="125" y="168" font-size="11" text-anchor="middle" fill="#111111">Business and IT operations</text>
<text x="125" y="192" font-size="11" text-anchor="middle" fill="#111111">Own and operate controls</text>
<text x="125" y="210" font-size="11" text-anchor="middle" fill="#111111">Access, change, backup,</text>
<text x="125" y="226" font-size="11" text-anchor="middle" fill="#111111">monitoring, incident handling</text>
<rect x="255" y="124" width="210" height="150" rx="8" fill="#fef9c3" stroke="#a16207" />
<text x="360" y="148" font-size="13" font-weight="bold" text-anchor="middle" fill="#111111">Second Line</text>
<text x="360" y="168" font-size="11" text-anchor="middle" fill="#111111">Risk, compliance, security</text>
<text x="360" y="192" font-size="11" text-anchor="middle" fill="#111111">Set policy, monitor, advise</text>
<text x="360" y="210" font-size="11" text-anchor="middle" fill="#111111">Control frameworks, KRIs,</text>
<text x="360" y="226" font-size="11" text-anchor="middle" fill="#111111">privacy and resilience oversight</text>
<rect x="490" y="124" width="210" height="150" rx="8" fill="#fee2e2" stroke="#b91c1c" />
<text x="595" y="148" font-size="13" font-weight="bold" text-anchor="middle" fill="#111111">Third Line</text>
<text x="595" y="168" font-size="11" text-anchor="middle" fill="#111111">Internal Audit</text>
<text x="595" y="192" font-size="11" text-anchor="middle" fill="#111111">Independent assurance and advice</text>
<text x="595" y="210" font-size="11" text-anchor="middle" fill="#111111">Tests design and operation,</text>
<text x="595" y="226" font-size="11" text-anchor="middle" fill="#111111">reports to governing body</text>
<rect x="20" y="302" width="680" height="56" rx="8" fill="#ede9fe" stroke="#6d28d9" />
<text x="360" y="326" font-size="13" font-weight="bold" text-anchor="middle" fill="#111111">External Assurance Providers</text>
<text x="360" y="346" font-size="11" text-anchor="middle" fill="#111111">External auditors, regulators, certification bodies, SOC report issuers</text>
<line x1="360" y1="96" x2="360" y2="122" stroke="#444444" stroke-width="1.5" />
<line x1="360" y1="274" x2="360" y2="300" stroke="#444444" stroke-width="1.5" stroke-dasharray="5 4" />
</svg>

### Taxonomy of Digital Controls

#### IT General Controls (ITGCs)

ITGCs apply across systems and underpin the reliability of automated and application-level controls.

| Domain | Typical Control Objectives | Typical Test Evidence |
| --- | --- | --- |
| Access management | Joiner-mover-leaver processes, least privilege, privileged access management, periodic access recertification, MFA | User lists, HR termination feeds, recertification records, PAM logs |
| Change management | Authorized, tested, approved, and traceable changes; segregation between developers and deployers | Ticket-to-deployment reconciliations, pipeline approval logs, branch protection settings |
| IT operations | Job scheduling, backup and restore, incident and problem management, capacity | Job failure logs, restore test results, incident tickets |
| Secure development | Secure SDLC, code review, dependency and vulnerability scanning | Pull request history, SAST/SCA reports, threat models |

#### Application and Automated Controls

These are controls embedded in business applications. Examples are input validation, three-way match, automated calculations, workflow approvals, interface reconciliations, and system-enforced segregation of duties (SoD). Automated controls tend to be tested through configuration review plus ITGC reliance (the benchmarking approach) rather than large samples, provided ITGCs over the system are effective.

#### Cybersecurity Controls

Examples include asset inventory, vulnerability and patch management, endpoint detection and response, network segmentation, logging and security monitoring, encryption and key management, and incident response and tabletop exercises.

#### Data and Privacy Controls

Examples include data classification, lineage, retention and deletion, data quality rules, records of processing, consent management, and cross-border transfer controls.

#### Third-Party and Cloud Controls

Examples include due diligence, contractual security and audit rights, concentration risk assessment, exit plans, and monitoring of service organization reports. Under the cloud shared responsibility model, the provider secures the underlying infrastructure while the customer is responsible for configuration, identity, data, and usage.

#### Resilience Controls

Examples include business impact analysis, recovery time objective (RTO) and recovery point objective (RPO) definition, tested disaster recovery, backup immutability, and crisis communication.

**Key Points**

- ITGC effectiveness determines whether the auditor can rely on automated controls without extensive substantive testing.
- Each control should have an identified owner, a frequency, a nature (preventive, detective, corrective), and a mapped risk and framework requirement.

### Audit Lifecycle

```mermaid
flowchart TD
    A["Annual Risk Assessment and Audit Universe"] --> B["Audit Plan Approval by Audit Committee"]
    B --> C["Engagement Planning"]
    C --> D["Scoping and Criteria Definition"]
    D --> E["Test Design: Walkthroughs and Control Mapping"]
    E --> F["Fieldwork: Evidence Gathering and Testing"]
    F --> G{"Exceptions Found?"}
    G -- "Yes" --> H["Root Cause Analysis and Finding Drafting"]
    G -- "No" --> I["Conclusion and Rating"]
    H --> I
    I --> J["Management Responses and Action Plans"]
    J --> K["Final Report to Audit Committee"]
    K --> L["Follow-up and Validation of Remediation"]
    L --> A
```

#### Planning

Define objectives, scope, timeline, resources, and the specific risks and controls in scope. Obtain system architecture diagrams, data flow diagrams, prior audit reports, incident history, and regulatory change inventories. Confirm criteria up front (policy, framework, regulation, contract) so conclusions are measurable.

#### Walkthroughs and Design Assessment

A walkthrough follows one transaction or change end to end, from initiation to recording, with the control owner. It confirms understanding of the process and whether the control, as designed, would prevent or detect the identified risk.

#### Fieldwork and Testing

The auditor gathers evidence using the techniques described in the next section, documents work papers in sufficient detail that a reviewer could re-perform the test, and evaluates exceptions for pattern and root cause.

#### Reporting and Follow-up

Reports state scope, criteria, conclusion, findings, ratings, and management actions with owners and dates. Follow-up verifies that remediation is implemented and effective, not merely that a ticket was closed.

### Risk-Based Planning and Scoping

#### Risk Scoring

A common qualitative-to-quantitative approach scores each auditable entity by likelihood and impact:

$$R = L \times I$$

Residual risk after considering control effectiveness can be expressed as:

$$RR = IR \times (1 - CE)$$

where $IR$ is inherent risk (0 to 1) and $CE$ is estimated control effectiveness (0 to 1). These are decision aids, not precise measurements, and the scales should be calibrated and documented.

#### Audit Risk Model

Assurance engagements often use the audit risk model:

$$AR = IR \times CR \times DR$$

where $AR$ is acceptable audit risk, $IR$ is inherent risk, $CR$ is control risk, and $DR$ is detection risk. Rearranged, the detection risk the auditor can accept is:

$$DR = \frac{AR}{IR \times CR}$$

**Example:** With $AR = 0.05$, $IR = 0.8$, and $CR = 0.5$, then $DR = 0.05 / 0.4 = 0.125$. Higher inherent or control risk forces lower acceptable detection risk, meaning more extensive testing.

#### Factors That Raise Digital Audit Priority

- Recent major system implementation, migration, or merger integration
- High reliance on a single cloud or critical vendor (concentration risk)
- Regulatory change or supervisory attention
- Previous incidents, repeat findings, or high staff turnover in key roles
- Use of unmanaged end-user computing (spreadsheets, scripts) for reported figures
- New AI or automated decision-making affecting customers or financial results

### Evidence and Testing Techniques

#### Test Techniques

| Technique | Description | Strength |
| --- | --- | --- |
| Inquiry | Interviews and questionnaires | Weakest alone; corroborate with other evidence |
| Observation | Watching a control performed | Point-in-time only |
| Inspection | Examining documents, configurations, logs | Strong when evidence is system-generated |
| Re-performance | Independently executing the control | Strong for operating effectiveness |
| Data analytics (CAATs) | Full-population analysis using scripts or tools | Strong; shifts from sampling to complete coverage |

#### Design Effectiveness vs Operating Effectiveness

- **Design effectiveness:** Would the control, if operated as described, address the risk?
- **Operating effectiveness:** Did the control operate as designed, consistently, throughout the period, by a competent person?

A control can be well designed yet fail to operate, or operate consistently but be poorly designed.

#### Information Produced by the Entity (IPE)

Auditors frequently rely on reports and extracts generated by the audited systems. Reliability requires testing the source, the query or report logic, parameters, and completeness and accuracy of the output. Typical steps are to document the extraction method, re-run the query independently, reconcile record counts and control totals, and retain hash values of exported files to demonstrate they were not altered.

#### Sampling

For attribute sampling with a zero-deviation expectation, an approximate sample size for a confidence level $CL$ and tolerable deviation rate $TDR$ is:

$$n = \frac{\ln(1 - CL)}{\ln(1 - TDR)}$$

**Example:** For $CL = 0.95$ and $TDR = 0.05$:

$$n = \frac{\ln(0.05)}{\ln(0.95)} \approx \frac{-2.9957}{-0.0513} \approx 58.4$$

so $n = 59$. If any deviation is found, the sample must be expanded or the control concluded as ineffective. For fully automated populations, data analytics testing 100% of records generally replaces sampling.

### Worked Example: Access Control Testing

**Objective:** Determine whether terminated employees retain active system access (a leaver control) and whether users hold conflicting roles (SoD).

#### Step 1: Obtain and Validate Populations

Obtain the HR termination list and the identity and access management (IAM) account export. Reconcile record counts and record file hashes.

```bash
sha256sum hr_terminations.csv iam_accounts.csv > evidence_hashes.txt
wc -l hr_terminations.csv iam_accounts.csv
```

#### Step 2: Analyze the Full Population

```python
import pandas as pd

hr = pd.read_csv("hr_terminations.csv", parse_dates=["termination_date"])
iam = pd.read_csv("iam_accounts.csv", parse_dates=["last_login"])

# Completeness check: no duplicate employee identifiers in HR source
assert hr["employee_id"].is_unique, "Duplicate employee_id in HR extract"

merged = iam.merge(hr, on="employee_id", how="inner")

# Exception 1: account still active after termination
active_after_term = merged[merged["account_status"] == "ACTIVE"].copy()

# Exception 2: login activity after termination date
login_after_term = merged[merged["last_login"] > merged["termination_date"]].copy()

as_of = pd.Timestamp("2026-09-30")
active_after_term["days_exposed"] = (as_of - active_after_term["termination_date"]).dt.days

print(active_after_term[["employee_id", "system", "termination_date", "days_exposed"]]
      .sort_values("days_exposed", ascending=False)
      .head(10))
print("Logins after termination:", len(login_after_term))
```

#### Step 3: Test for Segregation of Duties Conflicts

```sql
SELECT u.user_id, u.user_name
FROM user_roles ur1
JOIN user_roles ur2 ON ur1.user_id = ur2.user_id
JOIN users u ON u.user_id = ur1.user_id
WHERE ur1.role_name = 'AP_VENDOR_MASTER_MAINTAIN'
  AND ur2.role_name = 'AP_PAYMENT_RELEASE'
  AND u.status = 'ACTIVE';
```

#### Step 4: Cloud Evidence Collection (Illustrative)

```bash
aws iam generate-credential-report
aws iam get-credential-report --query Content --output text | base64 --decode > credential_report.csv
```

Command behavior, output fields, and required permissions may vary by provider version and account configuration.

**Output** (illustrative data only)

| employee_id | system | termination_date | days_exposed |
| --- | --- | --- | --- |
| E10492 | ERP | 2026-03-14 | 200 |
| E20877 | VPN | 2026-06-02 | 120 |
| E31120 | CRM | 2026-08-21 | 40 |

**Conclusion (illustrative):** Three terminated users retained active accounts, and one logged in after termination. The finding would be rated by data sensitivity and system criticality, with root cause analysis on whether the HR-to-IAM feed failed, the process was manual, or deprovisioning tickets were closed without action.

### Auditing Specific Domains

#### Cloud and Service Providers

- Review the provider's attestation reports (SOC 2 Type II, ISO 27001 certificate) for scope, period, exceptions, and qualified opinions.
- Map complementary user entity controls (CUECs) listed in the report to the customer's own controls. A clean report does not cover controls the customer was expected to implement.
- Test configuration baselines (storage exposure, identity policies, logging, encryption, key rotation) through infrastructure-as-code review and configuration compliance tooling.
- Assess exit strategy, data portability, and concentration risk.

#### Cybersecurity

Assess governance (roles, risk appetite, board reporting), asset visibility, vulnerability remediation timeliness, detection coverage, incident response testing, and metrics integrity. Evaluate whether reported metrics (for example mean time to detect, patch compliance) are derived from complete and reliable data.

#### Data Governance and Privacy

Verify data inventories and lineage for critical data elements, data quality rule execution, retention enforcement, access to personal data, and handling of data subject requests within required timeframes.

#### Artificial Intelligence and Algorithmic Systems

- Confirm a model inventory exists with owners, purpose, risk tier, and data sources.
- Review validation: training data representativeness, performance metrics, bias and fairness testing, explainability, and documentation.
- Test ongoing monitoring: drift detection, retraining triggers, human-in-the-loop controls, and incident handling.
- Assess alignment with applicable regulation, such as the risk-based obligations of the EU AI Act. [Unverified: application timelines for some obligations have been subject to proposed changes; confirm the current schedule.]

#### Operational Resilience

- Review business impact analyses, mapping of critical services to supporting systems and third parties, and defined RTO and RPO values.
- Observe or review disaster recovery and failover tests, and confirm results met the defined objectives.
- Under regimes such as the EU DORA, assess ICT incident classification and reporting, third-party register completeness, and resilience testing programs, including threat-led penetration testing where applicable.
- Confirm backups are tested through actual restores, not only through successful backup job completion.

#### Sustainability Data and Green IT

- **Data lineage:** Trace reported metrics (energy, emissions, waste, workforce) from source system through transformation to disclosure.
- **Calculation logic:** Review emission factor sources, version control, and approval; test formulas in spreadsheets and carbon accounting platforms.
- **Boundary and completeness:** Confirm organizational and value chain boundaries are consistently applied and changes are documented.
- **End-user computing controls:** Review access, change tracking, and peer review of spreadsheets that feed disclosures.
- **Green IT governance:** Examine hardware lifecycle and e-waste handling, cloud workload efficiency reporting, and data center energy sourcing claims against supporting evidence.

**Key Points**

- Domain audits reuse the same fundamentals: criteria, risk, evidence reliability, and root cause.
- Third-party attestation reduces but does not remove the need for customer-side testing.

### Continuous Auditing and Continuous Controls Monitoring

**Continuous controls monitoring (CCM)** is management's automated, ongoing testing of control operation. **Continuous auditing** is the independent auditor's use of automated, frequent testing to provide assurance closer to real time. Internal audit can rely on CCM only after assessing the reliability of the monitoring logic, its data feeds, and its governance. The auditor does not take its output at face value.

```mermaid
flowchart LR
    A["Source Systems: ERP, IAM, Cloud, HRIS"] --> B["Data Ingestion and Validation"]
    B --> C["Control Rule Engine"]
    C --> D{"Exception Detected?"}
    D -- "No" --> E["Evidence Repository"]
    D -- "Yes" --> F["Case Management and Alerting"]
    F --> G["Control Owner Remediation"]
    G --> E
    E --> H["Assurance Dashboard"]
    H --> I["Internal Audit Reliance Assessment"]
    I --> J["Audit Plan Adjustment"]
```

#### Design Requirements

- Complete and accurate data ingestion with reconciliation to source totals
- Version-controlled monitoring rules with change approval
- Defined thresholds, false-positive handling, and escalation paths
- Immutable or tamper-evident evidence storage
- Segregation between those who maintain rules and those who monitor results

#### Benefits and Limitations

Benefits include full-population coverage, earlier detection, lower manual testing cost, and reusable evidence. Limitations include dependence on data quality, risk of monitoring only what is easy to automate, rule drift, and the temptation to treat green dashboards as assurance. [Inference] Organizations with immature data governance often find that CCM initiatives stall on data quality before they reach analytics value.

### Findings, Ratings, and Reporting

#### Finding Structure

A well-formed finding states five elements:

| Element | Question Answered |
| --- | --- |
| Condition | What did we observe? |
| Criteria | What should have been true (policy, standard, regulation)? |
| Cause | Why did it happen (root cause, not symptom)? |
| Consequence | What is the risk or impact? |
| Corrective action | What will be done, by whom, by when? |

#### Illustrative Rating Scale

| Rating | Meaning | Typical Response |
| --- | --- | --- |
| Critical | Control failure with potential for severe loss, regulatory breach, or systemic impact | Immediate escalation; short remediation deadline |
| High | Significant weakness in a key control | Remediation plan within a defined short period |
| Medium | Weakness with limited or compensated impact | Planned remediation within normal cycle |
| Low | Minor improvement opportunity | Track; may be advisory |

#### Overall Opinion

Opinions are commonly expressed as effective, partially effective, or ineffective, or on a graded scale. The scale definitions must be documented and consistently applied across engagements.

#### Audit Function Metrics

- Digital and technology risk coverage of the audit plan
- Percentage of tests performed through full-population analytics
- Mean time to remediate by rating
- Repeat finding rate:

$$\text{Repeat Finding Rate} = \frac{N_{repeat}}{N_{total}}$$

- Issue aging and overdue action rate
- Stakeholder satisfaction and report timeliness

### Audit Function Maturity

An illustrative maturity progression (a synthesized model, not a formal standard):

| Level | Characteristics |
| --- | --- |
| 1. Manual | Periodic, sample-based, spreadsheet work papers, limited technical skills |
| 2. Standardized | Common methodology, reusable test scripts, basic CAATs |
| 3. Analytics-enabled | Routine full-population testing, integrated risk assessment, data access agreements |
| 4. Continuous | Automated recurring tests, reliance on management CCM, dynamic audit planning |
| 5. Predictive and adaptive | Risk-sensing analytics, AI-assisted procedures with human oversight, near-real-time reporting |

#### Competencies and Quality Assurance

- Auditors need technical literacy in cloud, identity, data, and AI, supported by specialists where depth is required.
- Use of generative AI in audit work requires governance: data confidentiality, validation of outputs, documentation of prompts and review, and a prohibition on relying on unverified outputs as evidence.
- A quality assurance and improvement program, including periodic external assessment, supports conformance with professional standards.

### Common Pitfalls

- Testing control existence without testing operation across the full period
- Relying on IPE without validating completeness and accuracy
- Treating a service provider's SOC report as full coverage and ignoring CUECs and exceptions
- Reporting symptoms (an unrevoked account) instead of root cause (a broken HR-to-IAM feed)
- Over-scoping on technology detail and missing governance, accountability, or ownership gaps
- Closing findings on management assertion without validating effectiveness
- Impairing independence by designing or operating controls later audited
- Ignoring end-user computing and shadow IT in reporting chains

### Limitations and Caveats

Audit conclusions are based on evidence available at a point in time and carry inherent limitations, including sampling risk, collusion, management override, and evolving threats. Regulatory dates, standard versions, and framework requirements change, so verify current text and applicability for the relevant jurisdiction and entity type. Tool behavior and command output vary by platform and version.

**Conclusion**

Effective assurance of digital controls combines a risk-based plan, reliable evidence, domain expertise, and clear root-cause reporting. As digital maturity grows, assurance shifts toward analytics, continuous monitoring, and coverage of emerging risk areas such as AI, third-party concentration, operational resilience, and sustainability data integrity, while keeping independence and professional skepticism as non-negotiable foundations.

**Related Topics**

- IT General Controls testing methodologies
- Continuous controls monitoring architecture and tooling
- Third-party and fourth-party risk assurance
- Cloud security posture management and control validation
- AI governance, model risk management, and algorithmic audit
- Operational resilience testing and DORA readiness
- Assurance of ESG data and sustainability reporting controls
- Data analytics and audit automation (Python, SQL, process mining)
- Combined assurance and assurance mapping
- Control rationalization and integrated GRC platforms