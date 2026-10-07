## Compliance Auditing Across ICS Standards


### Overview

Compliance auditing in industrial environments is the systematic, evidence-based examination of whether an organization's Industrial Control System (ICS) and Operational Technology (OT) security practices satisfy the requirements of applicable standards, regulations, contractual obligations, and internal policies. Because most industrial organizations fall under several overlapping frameworks (for example, IEC 62443 for a manufacturer, NIST SP 800-82 as a guidance baseline, NERC CIP for a bulk electric system asset, and NIS2 for an EU operator), audit programs must manage multiple requirement sets efficiently while respecting safety and availability constraints unique to OT.

**Key Points**

- An audit tests conformance against stated criteria. It differs from a risk assessment (which prioritizes exposure) and a maturity assessment (which rates capability).
- Compliance does not equal security. Passing an audit shows that specific requirements were met at a point in time, not that the environment is resilient against a determined adversary.
- OT audits must avoid disrupting production. Evidence collection should favor documents, interviews, passive observation, and configuration exports over active testing.
- A single control implementation can often satisfy several standards, so mapping requirements to a unified control set reduces duplicated effort.

### Audit Types and Terminology

| Audit Type | Performed By | Purpose | Typical Use |
| --- | --- | --- | --- |
| First-party (internal) | Organization's own staff | Self-check, readiness, continuous improvement | Pre-audit readiness reviews |
| Second-party | Customer or business partner | Supplier assurance | Vendor and integrator qualification |
| Third-party (independent) | Accredited certification body or external auditor | Certification or formal attestation | IEC 62443 certification, ISO/IEC 27001 |
| Regulatory | Regulator or delegated authority | Legal enforcement | NERC CIP audits by Regional Entities, national NIS2 authorities |

| Term | Meaning |
| --- | --- |
| Audit criteria | The requirements against which evidence is judged |
| Audit scope | Boundaries: sites, systems, zones, processes, time period |
| Finding | Documented result of comparing evidence with criteria |
| Nonconformity or violation | Failure to meet a requirement |
| Observation or opportunity for improvement | Weakness that is not (yet) a nonconformity |
| Corrective action plan (CAP) | Committed remediation with owners and dates |
| Technical Feasibility Exception (TFE) | Formal exception recognized in some frameworks (notably NERC CIP) where a requirement cannot be met technically |

### Landscape of Applicable Standards

| Standard or Regulation | Type | Scope | Audit Model |
| --- | --- | --- | --- |
| IEC 62443 series | International standard | Asset owners, system integrators, product suppliers | Certification against parts such as 62443-2-4, 3-3, 4-1, 4-2 through accredited bodies |
| NIST SP 800-82 (Rev. 3) | Guidance | ICS security guidance and control tailoring | Not directly certifiable. Used as an assessment baseline |
| NIST SP 800-53 (Rev. 5) and SP 800-53A | Control catalog and assessment procedures | US federal systems and adopted broadly | Assessment procedures (examine, interview, test) |
| NIST CSF 2.0 | Framework | Voluntary risk-based framework | Self-assessment against profiles |
| NERC CIP standards | Mandatory regulation | North American bulk electric system | Regulatory audits and spot checks by Regional Entities |
| NIS2 Directive | EU legislation | Essential and important entities across sectors | National competent authority supervision |
| ISO/IEC 27001 (with 27019 for energy) | Management system standard | Information security management | Certification audits |
| TSA Security Directives | US regulation | Pipelines, rail, some aviation | Regulator inspections and assessments |
| CFATS and other sector rules | Sector regulation | Chemical and other sectors | Varies. [Unverified] Program status and requirements change over time, so confirm currently applicable rules |
| ISA/IEC 62443-based schemes (for example, ISASecure) | Certification programs | Products and development lifecycles | Third-party lab and process assessment |

**Key Points**

- Applicability depends on sector, geography, and contractual terms. Confirm the current version of each standard before scoping an audit, because requirements and effective dates change.
- Some frameworks are mandatory with penalties (NERC CIP, NIS2, TSA directives), while others are voluntary or contractual (NIST CSF, IEC 62443 unless mandated by customers or regulators).

### Audit Lifecycle

```mermaid
flowchart TD
    A[Define scope and criteria] --> B[Plan audit and schedule with operations]
    B --> C[Request and review documentation]
    C --> D[Fieldwork: interviews, walkdowns, sampling]
    D --> E[Evidence evaluation against criteria]
    E --> F[Draft findings and classify severity]
    F --> G[Management response and factual accuracy review]
    G --> H[Final report]
    H --> I[Corrective action plans]
    I --> J[Verification of remediation]
    J --> K{All findings closed?}
    K -- No --> I
    K -- Yes --> L[Lessons learned and next cycle planning]
```

#### Phase Details

1. **Scoping**: Identify in-scope sites, zones and conduits, asset classes, business processes, and third parties. Define the audit period (for example, the prior 12 months) and exclusions with justification.
2. **Planning**: Select audit team with OT competence (control engineers alongside security auditors). Align schedule with outages, shift patterns, and safety permit requirements.
3. **Document review**: Policies, procedures, network diagrams, asset inventories, risk assessments, previous audit reports, and exception records.
4. **Fieldwork**: Interviews with operators, engineers, and managers. Physical walkdowns of control rooms, cabinets, and remote sites. Observation of procedures such as media handling. Sampling of records and configurations.
5. **Evaluation**: Compare evidence with each criterion. A requirement is generally judged as met, partially met, not met, or not applicable, with justification.
6. **Reporting**: Findings, severity, root cause where determinable, and recommendations.
7. **Follow-up**: Track corrective actions to closure and verify effectiveness.

### Control Mapping Across Standards

Auditing several frameworks separately duplicates work. A **unified control framework (UCF)** maps overlapping requirements to a common set of organization-defined controls, each tested once and reported against multiple standards.

| Control Theme | IEC 62443 Reference (examples) | NIST SP 800-53 Family | NERC CIP (examples) | NIS2 Theme |
| --- | --- | --- | --- | --- |
| Asset inventory | 62443-2-1 asset management practices | CM-8 | CIP-002 categorization | Asset and risk management |
| Network segmentation | 62443-3-3 SR 5.x (restricted data flow), zones and conduits | SC-7 | CIP-005 electronic security perimeter | Network security measures |
| Access control and authentication | 62443-3-3 FR 1 and FR 2 | AC and IA families | CIP-004, CIP-005, CIP-007 | Access control and MFA |
| Patch and vulnerability management | 62443-2-3 patch management | SI-2, RA-5 | CIP-007 | Vulnerability handling |
| Logging and monitoring | 62443-3-3 FR 6 (timely response to events) | AU, SI-4 | CIP-007, CIP-008 | Incident detection |
| Incident response | 62443-2-1 | IR family | CIP-008 | Incident handling and reporting |
| Backup and recovery | 62443-3-3 FR 7 (resource availability) | CP family | CIP-009 | Business continuity |
| Training and awareness | 62443-2-1 | AT family | CIP-004 | Training and cyber hygiene |
| Supply chain and vendors | 62443-2-4 | SR, SA families | CIP-013 | Supply chain security |
| Physical security | 62443-2-1 physical measures | PE family | CIP-006, CIP-014 | Physical and environmental security |

**Key Points**

- Clause numbers and requirement wording differ by version. Treat the table as a thematic guide and validate exact references against the current published text.
- A crosswalk is an approximation. Similar requirements may differ in depth, so a control that satisfies one standard may only partially satisfy another. [Inference] Document gaps in the mapping explicitly rather than assuming full equivalence.

#### Mapping Approach

1. Extract atomic requirements from each in-scope standard.
2. Group similar requirements into control objectives.
3. Define one organizational control statement per objective, written to satisfy the strictest applicable requirement.
4. Record which standard clauses each control satisfies.
5. Define test procedures and evidence types for each control.
6. Maintain the map under change control as standards are revised.

### Evidence Types and Collection in OT

| Evidence Type | Examples | OT Considerations |
| --- | --- | --- |
| Documentary | Policies, procedures, network diagrams, risk assessments, change records | Verify currency and approval, and confirm they reflect actual practice |
| Records | Access review logs, training rosters, patch tracking, backup logs, incident tickets | Sample across sites and shifts |
| Configuration | Firewall rulesets, switch configurations, user account exports, controller project backups | Collect via read-only exports or vendor-approved tools |
| Observational | Walkdowns, witnessing a restore test, media handling observation | Coordinate with operations and safety |
| Interview | Operators, engineers, security staff, contractors | Interview at multiple levels to compare policy with practice |
| Technical testing | Passive traffic analysis, authenticated configuration review, vulnerability assessment | Active scanning can disrupt fragile devices. Use only with engineering approval, vendor guidance, and tested methods in approved windows |

**Key Points**

- Prefer passive and read-only techniques. Any active test requires a documented safety review and rollback plan.
- Evidence must be sufficient (enough samples), reliable (from an independent or verifiable source), and relevant (tied to the criterion).
- Maintain chain of custody and secure storage for audit evidence, since it can itself contain sensitive architecture information.

### Sampling

For large fleets of devices or many sites, auditors sample rather than test everything. A simple attribute-sampling estimate of the sample size $n$ for a proportion, given confidence and tolerable error, is:

$$n = \frac{z^2 \, p(1-p)}{e^2}$$

where $z$ is the z-score for the desired confidence level (for example, 1.96 for 95%), $p$ is the expected deviation rate, and $e$ is the tolerable margin of error. For a finite population of size $N$, the adjusted sample size is:

$$n_{adj} = \frac{n}{1 + \frac{n-1}{N}}$$

**Example**

An auditor reviews access-removal records for 400 departed contractors across all sites. With $z = 1.96$, expected deviation $p = 0.10$, and margin $e = 0.05$:

$$n = \frac{1.96^2 \times 0.10 \times 0.90}{0.05^2} \approx 138$$



$$n_{adj} = \frac{138}{1 + \frac{137}{400}} \approx 103$$

The auditor samples about 103 records, stratified by site so that each plant is represented.

**Key Points**

- Regulatory audits may prescribe their own sampling rules, and those override generic formulas.
- Risk-based stratification (more samples from high-consequence sites or historically weak areas) is often more valuable than uniform random sampling.
- Sampling conclusions apply to the sampled population only, and results carry statistical uncertainty.

### Auditing by Framework

#### IEC 62443

- **Program level (62443-2-1)**: Audit the security management system: policies, roles, risk management, training, incident handling, and change management.
- **Service provider level (62443-2-4)**: Audit integrators and maintenance providers against capability requirements such as secure remote access and patch handling.
- **System level (62443-3-2 and 3-3)**: Verify zones and conduits are defined, that target security levels (SL-T) were derived from risk assessment, and that achieved security levels (SL-A) meet them through implemented system requirements.
- **Component and lifecycle level (62443-4-1 and 4-2)**: Assess supplier secure development lifecycle practices and product technical capabilities. Typically performed by accredited certification bodies.

Auditors compare three values per zone: target (SL-T), achieved (SL-A), and capability (SL-C) of components. A gap arises where $SL\text{-}A < SL\text{-}T$.

#### NERC CIP

- Mandatory and enforceable, with compliance monitoring by the ERO Enterprise (NERC and Regional Entities) through methods including scheduled audits, spot checks, and self-certifications.
- Evidence-heavy: entities must show that a requirement was performed at the required frequency throughout the audit period (for example, quarterly access reviews). Missing records are treated as noncompliance even if the activity occurred.
- Violations carry potential financial penalties, so entities maintain internal compliance programs and self-report discovered issues.
- [Unverified] Specific standard versions, effective dates, and applicability thresholds change through NERC's standards development process, so confirm the currently enforceable versions.

#### NIST SP 800-82 and 800-53

- SP 800-82 provides ICS-tailored guidance, so audits commonly use it as a benchmark with SP 800-53 controls selected by baseline and overlay.
- SP 800-53A defines assessment methods (examine, interview, test) and objectives for each control, which auditors reuse for non-federal assessments.

#### NIS2 and Regional Regulation

- Supervisory authorities in EU member states oversee compliance. Entities must implement risk-management measures and meet incident reporting timelines.
- Management accountability is a distinct audit theme: evidence that leadership approved measures and received training.
- Transposition into national law varies by member state, so obligations and supervisory practice differ.

#### ISO/IEC 27001 with 27019

- Audit of an information security management system (ISMS) by an accredited certification body in staged audits, followed by periodic surveillance audits and recertification.
- ISO/IEC 27019 provides sector guidance for energy utility process control systems.

### Findings, Severity, and Reporting

#### Finding Structure

```plaintext
Finding ID:         F-2026-014
Criterion:          Remote access to control zones requires MFA (internal control AC-07;
                    mapped to applicable standard clauses)
Condition:          Two of five vendor remote access paths bypass the approved gateway
Evidence:           Firewall ruleset export (dated), interview with network engineer,
                    gateway session logs
Cause:              Legacy vendor VPN retained after gateway deployment
Effect:             Unmonitored, single-factor path into a critical zone
Severity:           High
Recommendation:     Decommission legacy paths, enforce gateway with MFA
Management Response: Accepted. Owner: OT Network Manager. Due: (date)
Status:             Open
```

#### Severity Classification (Illustrative)

| Severity | Description | Typical Response Time |
| --- | --- | --- |
| Critical | Direct, exploitable exposure of safety or critical process, or regulatory breach with major consequence | Immediate containment, executive notification |
| High | Significant control failure with plausible path to impact | Short remediation window (for example, 30 days) |
| Medium | Partial control weakness | Scheduled remediation (for example, 90 days) |
| Low | Documentation or minor process gap | Next planned cycle |
| Observation | Improvement opportunity | Discretionary |

Timelines are examples. Regulators such as NERC and national authorities may impose their own rating and timeline frameworks.

**Key Points**

- Findings must be factual, traceable to evidence, and free of blame.
- Provide the audited party a factual accuracy review before finalizing, which reduces disputes.
- Rate severity using consequence to safety and process availability, not only data confidentiality.

### Handling Exceptions and Compensating Controls

OT environments often contain assets that cannot meet a requirement (unsupported operating systems, controllers without authentication, devices that cannot be patched during operation).

| Mechanism | Description | Audit Expectation |
| --- | --- | --- |
| Formal exception or waiver | Documented, approved deviation with justification | Approval by appropriate authority, time-limited, periodically reviewed |
| Compensating control | Alternative measure achieving equivalent risk reduction | Evidence that the alternative is implemented and effective |
| Technical Feasibility Exception | Recognized formal process in certain regulations | Follows the specific regulatory procedure and documentation |
| Risk acceptance | Management accepts residual risk | Recorded with owner, rationale, and review date |

**Example**

A legacy PLC programming station runs an unsupported operating system and cannot be patched without vendor recertification. The compensating controls are:

1. Place the station in a dedicated zone behind a firewall with an allow-list.
2. Disable unused services and removable media ports.
3. Enable application allow-listing where vendor-supported.
4. Monitor traffic passively and retain logs.
5. Record the exception with an owner and annual review.

The auditor verifies that each control is implemented, then confirms that the exception is approved and current.

### Third-Party and Supply Chain Auditing

- Suppliers, integrators, and managed service providers often hold privileged access and must be assessed against contract clauses and standards such as IEC 62443-2-4.
- Methods include questionnaires, evidence review, remote assessments, and on-site audits for high-criticality vendors.
- Verify contractual rights to audit, incident notification timelines, and secure remote access terms.
- Assess subcontractor flow-down of requirements.

**Key Points**

- Questionnaires alone provide weak assurance. Sample and verify claims for critical suppliers.
- Certificates (for example, of a supplier's development process) attest to defined scope only. Confirm the certificate scope covers the specific product and version in use.

### Continuous Compliance and Automation

Point-in-time audits miss drift between assessments. Continuous compliance monitoring keeps evidence current.

- **Automated evidence collection**: scheduled exports of firewall rules, account lists, backup status, and inventory records.
- **Configuration baseline comparison**: alerts on deviation from approved baselines.
- **GRC platforms**: central register of controls, standards mappings, evidence, findings, and corrective actions.
- **Key control indicators**: measurable signals tied to specific controls, such as percentage of accounts reviewed on schedule.
- **Audit calendar**: aligns recurring obligations (quarterly reviews, annual exercises) with reminders and evidence capture.

**Key Points**

- Automation should use read-only, passive integrations in OT. Validate tools on non-production equipment first.
- Automated evidence still needs periodic human validation for accuracy and coverage.
- Behavior of integrations varies by vendor, firmware, and network architecture.

### Auditor Competence and Independence

| Requirement | Description |
| --- | --- |
| Technical competence | Understanding of industrial protocols, control architectures, and safety systems |
| Standards knowledge | Current versions of applicable frameworks |
| Independence | Auditors do not audit their own work or systems they designed or operate |
| Safety awareness | Site safety induction, permit procedures, and protective equipment rules |
| Confidentiality | Handling of sensitive architecture data under non-disclosure terms |
| Accreditation | Third-party certification bodies operate under recognized accreditation for the relevant scheme |

**Key Points**

- Pair IT-oriented auditors with OT engineers. Findings from auditors unfamiliar with process constraints risk unsafe or impractical recommendations.
- Internal audit teams should maintain independence from the operational teams they assess.

### Coverage Overview

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 680 250" role="img" aria-label="Unified control framework mapping">
<title>Unified Control Framework Mapping (svg_diagram)</title>
<rect width="680" height="250" fill="#ffffff" />
<text x="340" y="22" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#1a1a1a">Unified Control Framework Mapping (svg_diagram)</text>
<g font-family="sans-serif" font-size="12" text-anchor="middle" fill="#1a1a1a">
<rect x="20" y="50" width="130" height="36" rx="6" fill="#dbeafe" stroke="#1d4ed8" />
<text x="85" y="73">IEC 62443</text>
<rect x="20" y="96" width="130" height="36" rx="6" fill="#dbeafe" stroke="#1d4ed8" />
<text x="85" y="119">NIST SP 800-82/53</text>
<rect x="20" y="142" width="130" height="36" rx="6" fill="#dbeafe" stroke="#1d4ed8" />
<text x="85" y="165">NERC CIP</text>
<rect x="20" y="188" width="130" height="36" rx="6" fill="#dbeafe" stroke="#1d4ed8" />
<text x="85" y="211">NIS2 / ISO 27001</text>



```
<rect x="270" y="80" width="140" height="90" rx="10" fill="#fef9c3" stroke="#a16207" />
<text x="340" y="118">Unified Control</text>
<text x="340" y="136">Set (tested once)</text>

<rect x="530" y="50" width="130" height="36" rx="6" fill="#dcfce7" stroke="#15803d" />
<text x="595" y="73">Audit Report A</text>
<rect x="530" y="96" width="130" height="36" rx="6" fill="#dcfce7" stroke="#15803d" />
<text x="595" y="119">Audit Report B</text>
<rect x="530" y="142" width="130" height="36" rx="6" fill="#dcfce7" stroke="#15803d" />
<text x="595" y="165">Audit Report C</text>
<rect x="530" y="188" width="130" height="36" rx="6" fill="#dcfce7" stroke="#15803d" />
<text x="595" y="211">Audit Report D</text>
```

</g>
<g stroke="#1a1a1a" stroke-width="1.5" fill="none">
<line x1="150" y1="68" x2="270" y2="110" />
<line x1="150" y1="114" x2="270" y2="120" />
<line x1="150" y1="160" x2="270" y2="135" />
<line x1="150" y1="206" x2="270" y2="150" />
<line x1="410" y1="110" x2="530" y2="68" />
<line x1="410" y1="120" x2="530" y2="114" />
<line x1="410" y1="135" x2="530" y2="160" />
<line x1="410" y1="150" x2="530" y2="206" />
</g>
</svg>

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Audit-driven "paper compliance" | Documents exist but practice differs | Verify with interviews, walkdowns, and record sampling |
| Scoping too narrowly | Gaps outside the boundary remain unassessed | Base scope on risk and asset criticality, and justify exclusions |
| Active testing without safety review | Process disturbance or outage | Passive methods first, and engineering approval for anything active |
| Redundant separate audits | Audit fatigue, inconsistent findings | Unified control framework and coordinated audit schedules |
| Stale standard versions | Assessment against outdated criteria | Track revisions and re-map controls when standards change |
| Weak follow-up | Findings recur | Track corrective actions with owners, dates, and verification |
| Missing records | Noncompliance despite performed activity | Capture evidence at the time of activity |
| Ignoring exceptions | Unmanaged residual risk | Central exception register with expiry and review |
| Compliance as the end goal | Residual risk from threats not covered by standards | Complement audits with risk assessments and threat-informed testing |

### Implementation Roadmap

1. **Inventory obligations**: list every applicable regulation, standard, and contractual requirement per site.
2. **Build the unified control framework** and map each standard to it.
3. **Define audit scope and cadence**: annual plan combining internal, second-party, and third-party audits.
4. **Establish evidence repositories** with defined owners, retention periods, and access controls.
5. **Train auditors and control owners** on OT constraints and the standards in scope.
6. **Run a readiness assessment** before formal external audits.
7. **Execute audits** with safety-integrated planning and passive-first techniques.
8. **Manage findings** through a central register, with escalation for overdue items.
9. **Automate recurring evidence** where safe and feasible.
10. **Review and improve**: analyze findings for root-cause trends and feed them into risk and maturity programs.

### Conclusion

Compliance auditing across ICS standards succeeds when an organization treats overlapping requirements as a single managed control set, gathers evidence in ways compatible with safety and availability, and closes findings through disciplined corrective action. Mapping controls across IEC 62443, NIST, NERC CIP, NIS2, and ISO/IEC 27001 reduces duplicated effort, while OT-competent auditors, passive-first evidence collection, and clearly governed exceptions keep the process both rigorous and safe. Because standards evolve and compliance reflects a point in time, audits are most valuable when paired with continuous monitoring, risk assessment, and maturity measurement.

**Related Topics**

- IEC 62443 certification schemes and conformity assessment
- NERC CIP requirement-by-requirement compliance evidence
- Unified control frameworks and GRC platform design
- Technical Feasibility Exceptions and compensating control governance
- NIS2 supervision, incident reporting, and management accountability
- Supplier assurance and IEC 62443-2-4 service provider assessments
- Audit sampling and statistical evidence methods
- Continuous controls monitoring for OT environments
- Corrective action tracking and audit finding root-cause analysis
- Safety-integrated planning for OT security assessments