## Information Security Management (ISO/IEC 27001)


### Overview and Purpose

ISO/IEC 27001 is the international standard that specifies requirements for establishing, implementing, maintaining, and continually improving an **Information Security Management System (ISMS)**. An ISMS is a systematic, risk-based management framework that governs how an organization protects the **confidentiality, integrity, and availability** of information. The standard is technology-neutral and applies to organizations of any size, sector, or location.

The current edition is **ISO/IEC 27001:2022**, which replaced the 2013 edition. It was amended by **Amendment 1:2024**, which adds climate change as an issue to consider when determining context and interested-party requirements. The transition period for 2013-based certificates ended on 31 October 2025, so valid certification is now to the 2022 edition.

The standard is **certifiable**: an accredited certification body audits an organization against the requirements and issues a certificate. Its companion, **ISO/IEC 27002:2022**, is not certifiable and provides implementation guidance for the controls.

**Key Points**

- ISO/IEC 27001 specifies *management system* requirements (clauses 4 to 10) plus a reference control set (Annex A). Conformity is judged against the clauses, not against Annex A alone.
- The ISMS is risk-driven: the organization chooses controls based on its own risk assessment, not a fixed checklist.
- Certification demonstrates a managed, auditable process. It is not a guarantee that no incident will occur.
- The standard uses the ISO Harmonized Structure, so it integrates with other management system standards.
- Leadership commitment, defined scope, risk treatment, and the Statement of Applicability are the load-bearing elements.

### The ISO/IEC 27000 Family

| Standard | Role |
| --- | --- |
| ISO/IEC 27000 | Overview and vocabulary |
| ISO/IEC 27001 | ISMS requirements (certifiable) |
| ISO/IEC 27002 | Control guidance (93 controls in the 2022 edition) |
| ISO/IEC 27003 | ISMS implementation guidance |
| ISO/IEC 27004 | Monitoring, measurement, analysis, evaluation |
| ISO/IEC 27005 | Information security risk management guidance |
| ISO/IEC 27006 | Requirements for bodies providing audit and certification |
| ISO/IEC 27007 | Guidelines for ISMS auditing |
| ISO/IEC 27017 / 27018 | Security controls for cloud services / protection of personal data in public clouds |
| ISO/IEC 27701 | Privacy information management extension |
| ISO/IEC 42001 | AI management system (shares the harmonized structure) |
| ISO 22301 | Business continuity management systems |

### ISMS Lifecycle

The ISMS follows a **Plan-Do-Check-Act (PDCA)** improvement cycle, which the 2022 clause structure maps onto: Plan (clauses 4 to 7), Do (clause 8), Check (clause 9), Act (clause 10).

```mermaid
flowchart LR
    P["PLAN<br/>4 Context<br/>5 Leadership<br/>6 Planning<br/>7 Support"] --> D["DO<br/>8 Operation<br/>Risk assessment<br/>Risk treatment<br/>Control operation"]
    D --> C["CHECK<br/>9 Performance evaluation<br/>Monitoring and measurement<br/>Internal audit<br/>Management review"]
    C --> A["ACT<br/>10 Improvement<br/>Nonconformity<br/>Corrective action<br/>Continual improvement"]
    A --> P
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 300" width="720" height="300" role="img" aria-label="ISO/IEC 27001:2022 Annex A control themes">
<title>ISO/IEC 27001:2022 Annex A Control Themes (svg_diagram)</title>
<rect x="0" y="0" width="720" height="300" fill="#ffffff" />
<text x="360" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#1f2937">ISO/IEC 27001:2022 Annex A Control Themes (svg_diagram)</text>
<rect x="40" y="50" width="150" height="190" rx="6" fill="#dbeafe" stroke="#1d4ed8" />
<text x="115" y="80" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#1e3a8a">Organizational</text>
<text x="115" y="130" text-anchor="middle" font-family="Arial, sans-serif" font-size="34" font-weight="bold" fill="#1e3a8a">37</text>
<text x="115" y="160" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1e3a8a">Clauses 5.1 to 5.37</text>
<text x="115" y="200" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1e3a8a">Policies, roles, assets,</text>
<text x="115" y="216" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1e3a8a">suppliers, incidents</text>
<rect x="200" y="50" width="150" height="190" rx="6" fill="#dcfce7" stroke="#15803d" />
<text x="275" y="80" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#14532d">People</text>
<text x="275" y="130" text-anchor="middle" font-family="Arial, sans-serif" font-size="34" font-weight="bold" fill="#14532d">8</text>
<text x="275" y="160" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#14532d">Clauses 6.1 to 6.8</text>
<text x="275" y="200" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#14532d">Screening, awareness,</text>
<text x="275" y="216" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#14532d">remote work, reporting</text>
<rect x="360" y="50" width="150" height="190" rx="6" fill="#fef9c3" stroke="#a16207" />
<text x="435" y="80" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#713f12">Physical</text>
<text x="435" y="130" text-anchor="middle" font-family="Arial, sans-serif" font-size="34" font-weight="bold" fill="#713f12">14</text>
<text x="435" y="160" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#713f12">Clauses 7.1 to 7.14</text>
<text x="435" y="200" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#713f12">Perimeters, monitoring,</text>
<text x="435" y="216" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#713f12">equipment, disposal</text>
<rect x="520" y="50" width="160" height="190" rx="6" fill="#fee2e2" stroke="#b91c1c" />
<text x="600" y="80" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#7f1d1d">Technological</text>
<text x="600" y="130" text-anchor="middle" font-family="Arial, sans-serif" font-size="34" font-weight="bold" fill="#7f1d1d">34</text>
<text x="600" y="160" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#7f1d1d">Clauses 8.1 to 8.34</text>
<text x="600" y="200" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#7f1d1d">Access, crypto, logging,</text>
<text x="600" y="216" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#7f1d1d">secure development</text>
<text x="360" y="274" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#374151">Total: 93 controls (reduced from 114 controls in 4 domains in the 2013 edition)</text>
</svg>

### Management System Requirements (Clauses 4 to 10)

#### Clause 4: Context of the Organization

- **4.1 Understanding the organization and its context**: determine external and internal issues relevant to the ISMS purpose. Under Amendment 1:2024, determine whether climate change is a relevant issue.
- **4.2 Interested parties**: identify them (customers, regulators, employees, suppliers, insurers) and their relevant requirements, including legal, regulatory, and contractual ones. Under the amendment, these may include climate change-related requirements.
- **4.3 Scope**: define boundaries and applicability, considering the issues in 4.1, requirements in 4.2, and interfaces and dependencies with activities performed by other organizations. Scope is documented information.
- **4.4 ISMS**: establish, implement, maintain, and continually improve the ISMS, including needed processes and their interactions.

#### Clause 5: Leadership

- **5.1** Top management demonstrates leadership and commitment: ensuring policy and objectives align with strategy, integrating requirements into business processes, providing resources, communicating importance, directing and supporting people, promoting continual improvement.
- **5.2 Information security policy**: appropriate to purpose, includes objectives or a framework for setting them, commits to satisfying applicable requirements and to continual improvement; documented, communicated, and available to interested parties as appropriate.
- **5.3 Roles, responsibilities, and authorities**: assigned and communicated, including responsibility for conformance and for reporting ISMS performance to top management.

#### Clause 6: Planning

- **6.1.1** Address risks and opportunities.
- **6.1.2 Information security risk assessment**: define and apply a process with risk acceptance criteria and criteria for performing assessments; ensure repeated assessments yield consistent, valid, comparable results; identify risks to confidentiality, integrity, and availability; identify risk owners; analyze and evaluate risks.
- **6.1.3 Information security risk treatment**: select treatment options; determine all controls necessary; compare them with Annex A to confirm no necessary control was omitted; produce a **Statement of Applicability (SoA)**; formulate a risk treatment plan; obtain risk owner approval of the plan and acceptance of residual risk.
- **6.2 Information security objectives**: measurable where practicable, consistent with the policy, monitored, communicated, updated; plans state what, who, resources, deadline, and how results are evaluated.
- **6.3 Planning of changes** (added in 2022): changes to the ISMS are carried out in a planned manner.

#### Clause 7: Support

Resources (7.1), competence (7.2), awareness (7.3), communication (7.4: what, when, with whom, how), and documented information (7.5: creation, updating, control of distribution, access, retention, and change).

#### Clause 8: Operation

- **8.1** Plan, implement, and control processes; define process criteria and control against them; keep documented information to the extent needed for confidence that processes were carried out as planned; control planned changes and review unintended ones; control outsourced processes.
- **8.2** Perform risk assessments at planned intervals or when significant changes occur.
- **8.3** Implement the risk treatment plan and retain results.

#### Clause 9: Performance Evaluation

- **9.1** Determine what to monitor and measure, methods, timing, who evaluates; evaluate ISMS performance and effectiveness.
- **9.2 Internal audit** at planned intervals against the organization's own requirements and the standard; audit programme with criteria, scope, objective impartiality, and reporting to management.
- **9.3 Management review** at planned intervals. Inputs include status of previous actions, changes in external and internal issues, changes in needs and expectations of interested parties, nonconformities, monitoring results, audit results, objective fulfilment, feedback, risk assessment and treatment results, and improvement opportunities. Outputs are decisions on improvement and changes.

#### Clause 10: Improvement

- **10.1 Continual improvement** of suitability, adequacy, and effectiveness.
- **10.2 Nonconformity and corrective action**: react, evaluate the need to eliminate causes, implement action, review effectiveness, and change the ISMS if necessary.

#### Mandatory Documented Information

| Requirement | Clause |
| --- | --- |
| Scope of the ISMS | 4.3 |
| Information security policy | 5.2 |
| Risk assessment process | 6.1.2 |
| Risk treatment process | 6.1.3 |
| Statement of Applicability | 6.1.3 |
| Information security objectives | 6.2 |
| Evidence of competence | 7.2 |
| Operational planning and control (to the extent needed) | 8.1 |
| Results of risk assessments | 8.2 |
| Results of risk treatment | 8.3 |
| Evidence of monitoring and measurement | 9.1 |
| Internal audit programme and results | 9.2 |
| Management review results | 9.3 |
| Nonconformities and corrective actions | 10.2 |

### Annex A Controls (ISO/IEC 27001:2022)

Annex A lists 93 controls in four themes. ISO/IEC 27002:2022 adds a purpose, guidance, and **attributes** for each control: control type (preventive, detective, corrective), information security properties, cybersecurity concepts (aligned to NIST CSF functions), operational capabilities, and security domains. The attributes allow organizations to filter and view controls from different perspectives.

#### Eleven New Controls in the 2022 Edition

| Control | Title |
| --- | --- |
| 5.7 | Threat intelligence |
| 5.23 | Information security for use of cloud services |
| 5.30 | ICT readiness for business continuity |
| 7.4 | Physical security monitoring |
| 8.9 | Configuration management |
| 8.10 | Information deletion |
| 8.11 | Data masking |
| 8.12 | Data leakage prevention |
| 8.16 | Monitoring activities |
| 8.23 | Web filtering |
| 8.28 | Secure coding |

#### Selected Controls and Typical Evidence

| Control | Typical implementation | Typical audit evidence |
| --- | --- | --- |
| 5.15 Access control | Role-based access, joiner-mover-leaver process | Access policy, access review records |
| 5.19 to 5.22 Supplier relationships | Supplier tiering, security clauses, monitoring | Supplier register, contracts, assessments |
| 5.24 to 5.28 Incident management | Incident process, event assessment, evidence collection | Incident log, post-incident reviews |
| 6.3 Awareness, education, training | Role-based training and phishing exercises | Training records, completion rates |
| 7.14 Secure disposal or re-use of equipment | Sanitization before re-use or recycling | Disposal certificates, wipe logs |
| 8.5 Secure authentication | MFA, password policy enforcement | Configuration screenshots, policy |
| 8.8 Technical vulnerability management | Scanning and patch SLAs | Scan reports, patch metrics |
| 8.13 Information backup | Tested, protected backups | Restore test records |
| 8.15 Logging | Centralized logs with protection and review | Log source inventory, retention settings |
| 8.24 Use of cryptography | Key management, approved algorithms | Cryptography standard, key inventory |

### Risk Assessment and Treatment

ISO/IEC 27001 does not prescribe a methodology. ISO/IEC 27005 provides guidance. Two common approaches are:

- **Asset-based**: identify assets, threats, vulnerabilities, then assess risk per asset. The 2013 edition referenced assets explicitly. The 2022 edition does not mandate it.
- **Event- or scenario-based**: define risk scenarios (for example, ransomware encrypts the order platform) and assess likelihood and consequence.

A simple qualitative score multiplies likelihood and impact on ordinal scales:

$$R = L \times I$$

where $L$ and $I$ are each rated 1 to 5. A residual risk is accepted if it is at or below the documented acceptance threshold $T$. Ordinal multiplication is a convenience, not a measurement, and it can misrank risks [Inference: quantitative methods or defined ranges reduce this distortion].

**Example**

A scenario has $L=4$ and $I=5$, so $R=20$. The acceptance threshold is $T=12$. A control package (immutable backups, privileged access management, network segmentation) is planned and expected to reduce $L$ to 2, giving a residual $R=10$, which is below $T$. The risk owner approves the treatment plan and formally accepts the residual risk, and both decisions are retained as documented information.

**Treatment options**

| Option | Meaning | Example |
| --- | --- | --- |
| Modify | Apply controls to change likelihood or impact | Deploy MFA |
| Retain | Accept the risk within criteria | Accept low-impact legacy tool risk |
| Avoid | Cease the activity or remove the source | Retire an unsupported system |
| Share | Transfer or share with another party | Insurance, outsourcing with contractual obligations |

**Sample risk register entry**

```yaml
risk_id: R-027
scenario: Ransomware encrypts order platform and backups
risk_owner: Head of Commerce Operations
likelihood: 4
impact: 5
inherent_score: 20
treatment: Modify
controls: [A.8.13, A.8.7, A.8.2, A.8.22, A.5.30]
residual: {likelihood: 2, impact: 5, score: 10}
acceptance_threshold: 12
residual_accepted_by: Head of Commerce Operations
accepted_on: 2026-09-30
next_review: 2027-03-31
```

### Statement of Applicability

The SoA is a mandatory document that lists every Annex A control (or each necessary control from other sources) with: whether it is **applicable**, justification for inclusion, whether it is **implemented**, and justification for excluding any Annex A control. Control justifications may reference risk treatment, legal requirements, or contracts.

| Control | Applicable | Justification | Status | Reference |
| --- | --- | --- | --- | --- |
| 5.1 Policies for information security | Yes | Policy requirement (5.2), risk treatment | Implemented | POL-001 |
| 5.7 Threat intelligence | Yes | R-027, R-031 treatment | Partially implemented | Plan T-12 |
| 7.4 Physical security monitoring | Yes | Data centre and offices | Implemented | PRO-044 |
| 8.28 Secure coding | Yes | In-house development | Implemented | STD-019 |
| 7.12 Cabling security | No | Fully hosted in colocation; provider controls cabling (assessed) | Excluded | SUP-009 |

### Defining the Scope

Scope drives certification credibility. A strong scope statement defines organizational units, locations, systems, processes, data, and explicit interfaces and dependencies.

```text
Scope of the ISMS
The ISMS covers the design, development, hosting, operation, and support of the
Acme Orders SaaS platform, performed by the Engineering, Platform Operations,
Customer Support, and Security functions at the Manila and Singapore offices,
including cloud infrastructure in two regions of the primary cloud provider.
Exclusions: Corporate Finance systems and the retail subsidiary, which operate
separately. Interfaces: cloud provider, payment processor, identity provider
(controls are governed through supplier management).
```

An overly narrow scope can be challenged as not meaningful to stakeholders, while an overly broad one raises cost and nonconformity risk.

### Implementation Roadmap

Timelines vary by size, maturity, and scope; many organizations report roughly 6 to 12 months to certification readiness [Unverified: depends strongly on starting maturity].

| Phase | Activities | Outputs |
| --- | --- | --- |
| 1. Initiate | Secure top-management commitment, assign ISMS lead, set objectives, define project plan | Charter, resourcing |
| 2. Context and scope | Issues, interested parties, legal and contractual register, scope | 4.1 to 4.3 records |
| 3. Policy and governance | Policy, roles, committees, document control | POL, RACI |
| 4. Risk assessment | Method, criteria, asset or scenario identification, analysis | Risk register |
| 5. Treatment and SoA | Select controls, plan, approvals | SoA, treatment plan |
| 6. Implement controls | Technical and organizational controls, supplier requirements | Procedures, configurations, evidence |
| 7. Awareness | Training, communication | Training records |
| 8. Operate and measure | Run processes, collect metrics | Measurement records |
| 9. Internal audit | Audit against 27001 and own requirements | Audit report |
| 10. Management review | Review inputs, decisions | Minutes, actions |
| 11. Certification | Stage 1 and Stage 2 audits | Certificate |

### Certification Process

An accredited certification body (assessed against ISO/IEC 17021-1 and ISO/IEC 27006) conducts:

1. **Stage 1**: documentation and readiness review (scope, SoA, risk process, internal audit and management review done).
2. **Stage 2**: on-site or remote verification of implementation and effectiveness.
3. **Certification decision** and a certificate valid for three years.
4. **Surveillance audits** annually.
5. **Recertification audit** before the three-year expiry.

Findings are classified as **major nonconformity** (absence or total breakdown of a required element, or a situation raising significant doubt that the ISMS can achieve its outcomes), **minor nonconformity**, or **observation/opportunity for improvement**. Major nonconformities must be resolved before certification or continuation. Certification applies to the defined scope only.

**Example finding**

*Evidence*: the SoA excludes control 8.28 (secure coding) as "not applicable", but the scope includes in-house software development.

*Classification*: nonconformity against clause 6.1.3 (unjustified exclusion of a necessary control).

*Corrective action*: perform root cause analysis, include the control, implement the secure development standard and code review, update the SoA, verify effectiveness at the next audit.

### Metrics and Performance Evaluation

ISO/IEC 27004 guides the selection and evaluation of measures. Each measure should have a purpose, data source, method, frequency, target, and owner.

| Measure | Formula or definition | Target example |
| --- | --- | --- |
| Control implementation rate | $\frac{N_{implemented}}{N_{applicable}} \times 100$ | At least 95% |
| Critical vulnerabilities remediated within SLA | Remediated on time divided by total critical | At least 98% |
| Training completion | Completed divided by assigned | 100% within 30 days of assignment |
| Mean time to contain incidents | Average hours from detection to containment | Below 4 hours for high severity |
| Backup restore success | Successful tests divided by tests performed | 100% |
| Open audit actions overdue | Count past due date | Zero overdue major |

### Internal Audit and Management Review

**Internal audit** must be impartial (auditors do not audit their own work), follow a programme considering importance of processes and previous results, and report to relevant management. ISO 19011 provides general audit guidance. A typical audit tests each clause requirement plus a sample of Annex A controls through documentation review, interviews, observation, and technical sampling.

**Management review** should be a decision forum, not a status presentation. Agenda structure follows clause 9.3 inputs; outputs record decisions on resources, objectives, risk acceptance, and improvements.

### Integration with Other Management Systems

ISO/IEC 27001 follows the ISO Harmonized Structure (the same ten-clause skeleton and core terms used by ISO 9001, ISO 14001, ISO 22301, ISO/IEC 27701, and ISO/IEC 42001). Organizations can share document control, internal audit, management review, and corrective action processes across standards, reducing duplication. Common mappings include:

- **Privacy**: ISO/IEC 27701 extends the ISMS with privacy-specific requirements and controls and supports GDPR compliance programs, though certification does not itself demonstrate legal compliance.
- **Business continuity**: ISO 22301 and control 5.30 (ICT readiness).
- **AI**: ISO/IEC 42001 for AI governance, reusing risk and audit processes.
- **Frameworks**: crosswalks exist between ISO/IEC 27001 and NIST CSF, NIST SP 800-53, SOC 2 trust services criteria, and CIS Controls. Mappings are approximate and should be validated for each use.

### Digital Maturity and Sustainability Linkages

- **Climate considerations (Amendment 1:2024)**: organizations decide whether climate change is relevant to the ISMS context and stakeholder requirements, for example physical risk to data centres, regulatory or investor expectations, and resilience planning.
- **Resilience**: ICT readiness for business continuity (5.30), backup (8.13), and redundancy (8.14) support continuity of digital services.
- **Resource efficiency**: logging and monitoring (8.15, 8.16) generate large data volumes. Tiered retention, filtering, and efficient storage reduce energy and cost while preserving detection capability.
- **Circular practices**: secure disposal or re-use of equipment (7.14), management of storage media (7.10), and information deletion (8.10) enable hardware reuse and recycling without data exposure.
- **Supply chain assurance**: ISO/IEC 27001 certificates are widely used as supplier due diligence evidence, but buyers should verify scope, SoA, and validity.
- **Maturity**: the ISMS provides a repeatable management backbone that supports adoption of cloud, automation, and AI with controlled risk.

### Common Pitfalls

- Treating the certificate as the goal rather than operating the system.
- Scope that omits the systems that matter, or ambiguous boundaries.
- Copying template policies without tailoring.
- Risk assessments that are not repeatable or not reviewed after major change.
- SoA exclusions without justification, or a SoA that does not match reality.
- Internal audits that lack independence or depth.
- Management review as a formality without decisions.
- No evidence of control operation (backups assumed rather than restored).
- Weak supplier governance for critical outsourced processes.
- Documentation burden exceeding value. The standard requires documented information to the extent needed, not maximal paperwork.

**Conclusion**

ISO/IEC 27001 provides a structured, auditable, risk-based management system for information security. Its clauses define the governance and improvement mechanics, its risk process drives control selection, Annex A offers a reference set of 93 controls, and the Statement of Applicability connects them to organizational reality. Certification offers independent assurance of a managed system within a defined scope, while sustained value comes from honest risk assessment, evidence-based operation, effective audits, and leadership engagement. Edition details, transition rules, and certification body practices evolve, so verify current requirements with the standard and your certification body.

**Related Topics**

- ISO/IEC 27002 Control Guidance and Attributes
- ISO/IEC 27005 Information Security Risk Management
- ISMS Internal Auditing with ISO 19011 and ISO/IEC 27007
- Privacy Information Management with ISO/IEC 27701
- SOC 2 and Attestation Reports
- NIST CSF 2.0 and ISO/IEC 27001 Crosswalks
- Business Continuity Management with ISO 22301
- AI Management Systems with ISO/IEC 42001
- Supplier and Third-Party Security Assurance
- Security Metrics and ISMS Performance Measurement
- Integrated Management Systems and the Harmonized Structure