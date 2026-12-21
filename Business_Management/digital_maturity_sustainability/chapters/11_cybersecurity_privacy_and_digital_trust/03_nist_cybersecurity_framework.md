## NIST Cybersecurity Framework


### Overview and Purpose

The **NIST Cybersecurity Framework (CSF)** is a voluntary framework from the US National Institute of Standards and Technology that gives organizations a common language and a structured set of outcomes for understanding, assessing, prioritizing, and communicating cybersecurity risk management. It does not prescribe specific technologies. Instead it describes *what* outcomes an organization should achieve and points to catalogs such as NIST SP 800-53 and ISO/IEC 27001 for *how*.

The framework originated from US Executive Order 13636 (2013) and was first published in 2014 (version 1.0) for critical infrastructure, then revised as version 1.1 in 2018. **CSF 2.0**, published in February 2024 (NIST CSWP 29), broadened the scope to organizations of all sizes and sectors and added a sixth function, **Govern**. It is used internationally and is frequently referenced in regulation, procurement, insurance underwriting, and board reporting.

**Key Points**

- CSF 2.0 has three main components: the **Core** (outcomes), **Organizational Profiles** (current and target states), and **Tiers** (rigor of governance and risk management practices).
- The Core contains 6 Functions, 22 Categories, and 106 Subcategories.
- Subcategories are *outcomes*, not controls. Implementation is organization-specific and mapped through Informative References.
- The framework is risk-based, technology-neutral, and designed to complement, not replace, an organization's risk management process.
- Tiers are not maturity levels, and a higher tier is not automatically the right target.

### Evolution of the Framework

| Aspect | CSF 1.1 (2018) | CSF 2.0 (2024) |
| --- | --- | --- |
| Functions | Identify, Protect, Detect, Respond, Recover (5) | Govern added (6) |
| Scope | Critical infrastructure focus, widely adopted beyond | All organizations, any size or sector |
| Governance | Distributed across Identify | Dedicated Govern function, including supply chain risk management |
| Supply chain | Category within Identify | Category within Govern (GV.SC) |
| Improvement | Embedded in several places | Dedicated Improvement category within Identify (ID.IM) |
| Supporting resources | Primarily the core document | Quick Start Guides, Implementation Examples, searchable Informative References, a Reference Tool, Community Profiles |
| Core size | 5 functions, 23 categories, 108 subcategories | 6 functions, 22 categories, 106 subcategories |

### Architecture of the Framework

```mermaid
flowchart TD
    GV["GOVERN<br/>Context, strategy, roles, policy, oversight, supply chain"]
    GV --> ID["IDENTIFY<br/>Assets, risk assessment, improvement"]
    GV --> PR["PROTECT<br/>Access, training, data, platform, resilience"]
    GV --> DE["DETECT<br/>Monitoring, adverse event analysis"]
    GV --> RS["RESPOND<br/>Management, analysis, reporting, mitigation"]
    GV --> RC["RECOVER<br/>Plan execution, communication"]
    ID --> PR
    PR --> DE
    DE --> RS
    RS --> RC
    RC -.lessons learned.-> ID
    CP["Current Profile"] --> GAP["Gap analysis and action plan"]
    TP["Target Profile"] --> GAP
    GAP --> GV
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 300" width="760" height="300" role="img" aria-label="NIST CSF 2.0 core functions">
<title>NIST CSF 2.0 Core Functions (svg_diagram)</title>
<rect x="0" y="0" width="760" height="300" fill="#ffffff" />
<text x="380" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#1f2937">NIST CSF 2.0 Core Functions (svg_diagram)</text>
<rect x="30" y="45" width="700" height="62" rx="8" fill="#e0e7ff" stroke="#4338ca" />
<text x="380" y="72" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#312e81">GOVERN (GV)</text>
<text x="380" y="94" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#312e81">6 categories: Organizational Context, Risk Management Strategy, Roles, Policy, Oversight, Supply Chain</text>
<rect x="30" y="130" width="130" height="110" rx="6" fill="#dbeafe" stroke="#1d4ed8" />
<text x="95" y="160" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#1e3a8a">IDENTIFY</text>
<text x="95" y="182" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1e3a8a">ID - 3 categories</text>
<text x="95" y="204" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1e3a8a">Know assets and risk</text>
<rect x="170" y="130" width="130" height="110" rx="6" fill="#dcfce7" stroke="#15803d" />
<text x="235" y="160" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#14532d">PROTECT</text>
<text x="235" y="182" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#14532d">PR - 5 categories</text>
<text x="235" y="204" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#14532d">Safeguard and harden</text>
<rect x="310" y="130" width="130" height="110" rx="6" fill="#fef9c3" stroke="#a16207" />
<text x="375" y="160" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#713f12">DETECT</text>
<text x="375" y="182" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#713f12">DE - 2 categories</text>
<text x="375" y="204" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#713f12">Find adverse events</text>
<rect x="450" y="130" width="130" height="110" rx="6" fill="#fee2e2" stroke="#b91c1c" />
<text x="515" y="160" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#7f1d1d">RESPOND</text>
<text x="515" y="182" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#7f1d1d">RS - 4 categories</text>
<text x="515" y="204" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#7f1d1d">Contain and manage</text>
<rect x="590" y="130" width="140" height="110" rx="6" fill="#f3e8ff" stroke="#7e22ce" />
<text x="660" y="160" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#581c87">RECOVER</text>
<text x="660" y="182" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#581c87">RC - 2 categories</text>
<text x="660" y="204" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#581c87">Restore operations</text>
<text x="380" y="272" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#374151">Total: 6 Functions, 22 Categories, 106 Subcategories</text>
</svg>

### The CSF Core

The Core is a hierarchy of **Functions** (highest-level outcomes), **Categories** (groups of related outcomes), and **Subcategories** (specific outcomes). Subcategory identifiers follow the pattern `FUNCTION.CATEGORY-NN`, for example `PR.AA-05`.

#### GOVERN (GV)

Establishes and monitors the organization's cybersecurity risk management strategy, expectations, and policy. It informs the other five functions and covers outcomes that previously sat across Identify.

| Category | Focus |
| --- | --- |
| GV.OC Organizational Context | Mission, stakeholder expectations, legal and regulatory requirements, critical dependencies |
| GV.RM Risk Management Strategy | Risk objectives, appetite and tolerance, risk communication, strategic direction |
| GV.RR Roles, Responsibilities, and Authorities | Leadership accountability, resourcing, human resources practices |
| GV.PO Policy | Establishing, communicating, and reviewing cybersecurity policy |
| GV.OV Oversight | Review of strategy results, performance measurement, adjustment |
| GV.SC Cybersecurity Supply Chain Risk Management | Supplier criticality, contractual requirements, monitoring, incident planning with suppliers |

#### IDENTIFY (ID)

Helps the organization understand its current cybersecurity risks.

| Category | Focus |
| --- | --- |
| ID.AM Asset Management | Inventories of hardware, software, services, data flows, and asset lifecycle management |
| ID.RA Risk Assessment | Vulnerabilities, threat intelligence, impact and likelihood, risk response prioritization |
| ID.IM Improvement | Improvement from evaluations, tests, exercises, and operational lessons |

#### PROTECT (PR)

Uses safeguards to prevent or reduce cybersecurity risk.

| Category | Focus |
| --- | --- |
| PR.AA Identity Management, Authentication, and Access Control | Identities, credentials, least privilege, physical access |
| PR.AT Awareness and Training | General and specialized training |
| PR.DS Data Security | Data at rest, in transit, in use; backups; integrity |
| PR.PS Platform Security | Configuration, software maintenance, logging, secure development |
| PR.IR Technology Infrastructure Resilience | Network protection, environmental protection, resilience and capacity |

#### DETECT (DE)

Finds and analyzes possible attacks and compromises.

| Category | Focus |
| --- | --- |
| DE.CM Continuous Monitoring | Monitoring networks, physical environment, personnel activity, services, and computing hardware and software |
| DE.AE Adverse Event Analysis | Correlating events, understanding impact, declaring incidents, using threat information |

#### RESPOND (RS)

Takes action regarding a detected cybersecurity incident.

| Category | Focus |
| --- | --- |
| RS.MA Incident Management | Executing the response plan, triage, categorization, escalation |
| RS.AN Incident Analysis | Investigation, evidence preservation, scope and impact |
| RS.CO Incident Response Reporting and Communication | Internal and external notification and information sharing |
| RS.MI Incident Mitigation | Containment and eradication |

#### RECOVER (RC)

Restores assets and operations affected by an incident.

| Category | Focus |
| --- | --- |
| RC.RP Incident Recovery Plan Execution | Executing recovery, prioritization, integrity verification, declaring end of recovery |
| RC.CO Incident Recovery Communication | Public updates and stakeholder communication during recovery |

#### Representative Subcategories

| Subcategory | Outcome (paraphrased) |
| --- | --- |
| GV.OC-01 | The mission is understood and informs how cyber risk is managed |
| GV.SC-04 | Suppliers are known and prioritized by criticality |
| ID.AM-01 | Inventories of organization-managed hardware are maintained |
| ID.AM-08 | Systems, hardware, software, services, and data are managed throughout their life cycles |
| PR.AA-05 | Access permissions and authorizations are defined, managed, enforced, and reviewed, applying least privilege and separation of duties |
| PR.DS-11 | Backups of data are created, protected, maintained, and tested |
| DE.CM-01 | Networks and network services are monitored to find potentially adverse events |
| RS.MA-01 | The incident response plan is executed with relevant third parties once an incident is declared |
| RC.RP-01 | The recovery portion of the incident response plan is executed once initiated |

### Implementation Tiers

Tiers characterize the **rigor of an organization's cybersecurity governance and risk management practices**. They describe how well practices are formalized and integrated, not how secure the organization is.

| Tier | Name | Characteristics |
| --- | --- | --- |
| 1 | Partial | Ad hoc, limited awareness of risk, little formal governance, limited external coordination |
| 2 | Risk Informed | Risk management practices are approved by management but may not be organization-wide policy; awareness exists but processes are inconsistent |
| 3 | Repeatable | Formal policy, consistent organization-wide practice, regularly updated based on changes, defined coordination with partners |
| 4 | Adaptive | Continuous improvement based on lessons and predictive indicators, cybersecurity risk integrated with enterprise risk culture, active information sharing |

The appropriate tier depends on risk, regulatory requirements, resources, and mission. Tier 4 for every function is rarely cost-justified. Tiers may be assessed per function or category.

### Organizational Profiles

A **Profile** describes the organization's cybersecurity posture using Core outcomes.

- **Current Profile**: outcomes the organization is achieving now, and to what extent.
- **Target Profile**: outcomes needed to meet risk management objectives, legal requirements, and stakeholder expectations.
- **Community Profile**: a baseline created for a shared use case, such as a sector, technology, or threat type (for example, ransomware risk management or a manufacturing context), which organizations can adapt.

Comparing Current and Target Profiles yields a prioritized **gap analysis** and action plan.

#### Process for Creating and Using Profiles

1. **Scope** the profile (business unit, system, service, or entire organization), and identify mission priorities, requirements, and risk appetite.
2. **Gather** information: policies, architectures, existing assessments, prior frameworks, threat information.
3. **Create** the Current and Target Profiles, selecting relevant outcomes, assigning achievement levels, and recording supporting evidence.
4. **Analyze gaps** and create a prioritized action plan with owners, resources, and timelines.
5. **Implement** the plan, then measure and update the profiles on a regular cycle and when risk context changes.

#### Gap Scoring Model

NIST does not mandate a scoring formula. The following is a commonly used organization-defined approach. For each subcategory $i$, rate the current level $c_i$ and target level $t_i$ on a defined scale (here 0 to 4), assign a business-risk weight $w_i$, and compute the gap and priority:

$$g_i = \max(0, t_i - c_i)$$



$$P_i = w_i \times g_i$$

A weighted average gap for a set of subcategories is:

$$G = \frac{\sum_i w_i g_i}{\sum_i w_i}$$

**Example**

A regional logistics company assesses six subcategories (weights 1 to 5, higher means higher business risk):

| Subcategory | $c_i$ | $t_i$ | $w_i$ | $g_i$ | $P_i$ |
| --- | --- | --- | --- | --- | --- |
| ID.AM-01 Hardware inventory | 2 | 4 | 5 | 2 | 10 |
| PR.AA-05 Access permissions | 2 | 4 | 5 | 2 | 10 |
| PR.DS-11 Backups tested | 2 | 4 | 5 | 2 | 10 |
| RC.RP-01 Recovery plan execution | 1 | 3 | 5 | 2 | 10 |
| GV.SC-04 Supplier criticality | 1 | 3 | 4 | 2 | 8 |
| DE.CM-01 Network monitoring | 3 | 4 | 4 | 1 | 4 |

$$G = \frac{10+10+10+10+8+4}{5+5+5+5+4+4} = \frac{52}{28} \approx 1.86$$

Four subcategories tie at priority 10, so dependencies break the tie: asset inventory (ID.AM-01) comes first because access reviews, monitoring, and recovery scoping rely on knowing the assets. Ordinal ratings carry subjectivity, so ratings should be backed by evidence and calibrated across assessors [Inference: inter-rater variance is common without calibration].

#### Sample Target Profile Fragment

```yaml
profile:
  name: Logistics-Platform-Target-2027
  scope: Order management platform and supporting infrastructure
  owner: CISO
  review_cycle: semiannual
  tier_goal:
    GOVERN: 3
    IDENTIFY: 3
    PROTECT: 3
    DETECT: 3
    RESPOND: 3
    RECOVER: 3
  outcomes:
    - id: ID.AM-01
      target_level: 4
      rationale: Foundation for access, monitoring, and recovery scoping
      actions: [Automated discovery, CMDB reconciliation monthly]
      informative_refs: [NIST SP 800-53 CM-8, ISO/IEC 27001 A.5.9]
    - id: PR.DS-11
      target_level: 4
      rationale: Ransomware resilience requirement from risk register
      actions: [Immutable backups, quarterly restore tests]
    - id: GV.SC-04
      target_level: 3
      rationale: Critical SaaS and logistics partners
      actions: [Supplier tiering, contract security addendum]
```

### Informative References and Related NIST Publications

Informative References map CSF outcomes to standards, guidelines, and practices. Common sources include NIST SP 800-53 Rev. 5, ISO/IEC 27001 and 27002, CIS Critical Security Controls, and COBIT. Mappings are many-to-many and approximate, so they indicate relationship rather than equivalence and should be validated for each use.

| Publication | Relationship |
| --- | --- |
| NIST SP 800-53 Rev. 5 | Security and privacy control catalog; primary control mapping |
| NIST SP 800-37 | Risk Management Framework for system authorization |
| NIST SP 800-30 / 800-39 | Risk assessment and organization-wide risk management |
| NIST SP 800-61 | Incident handling guidance |
| NIST SP 800-161 | Cybersecurity supply chain risk management |
| NIST SP 800-171 | Protecting controlled unclassified information in non-federal systems |
| NIST SP 800-207 | Zero Trust Architecture |
| NIST SP 800-218 | Secure Software Development Framework |
| NIST Privacy Framework | Companion for privacy risk management |
| NIST AI Risk Management Framework | Companion for AI risk |
| NIST IR 8286 series | Integrating cybersecurity risk into enterprise risk management |

### Using the CSF Within Governance and Risk Management

- **Enterprise risk integration**: translate profile gaps into risk register entries, quantify where possible, and report against risk appetite. The Govern function explicitly ties cybersecurity risk to enterprise risk management.
- **Board and executive reporting**: tiers and profile gaps provide a concise, outcome-based view of posture, trend, and investment needs.
- **Regulatory alignment**: a profile can be cross-walked to multiple obligations (for example, sector regulations and contractual requirements) so one assessment supports several reporting needs. Whether CSF use satisfies a specific legal requirement depends on the regulator.
- **Supply chain**: GV.SC outcomes guide supplier criticality tiering, contractual security requirements, and monitoring.
- **Procurement and insurance**: customers and insurers increasingly request CSF-aligned assessments, though the evidence expected varies.
- **Small organizations**: NIST provides Quick Start Guides and Implementation Examples to adopt a lightweight subset without a full assessment.

### Practical Implementation Sequence

| Phase | Actions | Output |
| --- | --- | --- |
| 1. Scope and governance | Define scope, sponsor, risk appetite, roles | Charter, GV outcomes |
| 2. Current Profile | Assess outcomes with evidence | Current Profile |
| 3. Target Profile | Set targets by risk and requirements | Target Profile |
| 4. Gap analysis | Score, prioritize, sequence by dependency | Action plan |
| 5. Execute | Implement controls and process changes | Updated controls |
| 6. Measure | Track metrics linked to outcomes | Dashboard |
| 7. Review | Reassess on schedule and after incidents or change | Updated profiles |

**Typical metrics linked to Core outcomes**

| Function | Example metric |
| --- | --- |
| Govern | Percent of critical suppliers with completed risk assessment |
| Identify | Percent of assets in inventory with an assigned owner |
| Protect | Percent of privileged accounts with phishing-resistant MFA; percent of backups restore-tested |
| Detect | Mean time to detect; percent of critical assets with logging coverage |
| Respond | Mean time to contain; percent of incidents with completed post-incident review |
| Recover | Percent of critical services meeting recovery time objectives in exercises |

### Digital Maturity and Sustainability Linkages

- **Resilience**: PR.IR (Technology Infrastructure Resilience) addresses protection of assets from environmental threats, resilience requirements, and capacity. Together with recovery outcomes in RC, it supports continuity of digital services under climate-related and infrastructure disruption.
- **Lifecycle management**: ID.AM-08 treats assets as managed through their full life cycle, including secure decommissioning. This supports hardware reuse and circular practices when combined with verified data sanitization.
- **Data minimization and retention**: reducing unnecessary data and logs lowers risk and storage energy, while detection coverage (DE.CM) must remain adequate.
- **Governance and disclosure**: the Govern function aligns cybersecurity oversight with enterprise risk and stakeholder reporting, including investor and regulator expectations.
- **Digital maturity**: profiles and tiers give a repeatable way to align security capability with the pace of cloud, automation, and AI adoption.

### Common Pitfalls

- Treating the Core as a checklist where every subcategory must be implemented, rather than selecting outcomes by risk.
- Reading tiers as a maturity ladder and chasing Tier 4 everywhere.
- Self-assessments without evidence or calibration, inflating scores.
- Skipping the Govern function and focusing only on technical controls.
- Producing profiles that never lead to funded, owned actions.
- Assuming Informative Reference mappings imply compliance equivalence.
- Ignoring supply chain outcomes while reliance on third parties grows.
- Not refreshing profiles after significant change or incidents.

**Conclusion**

The NIST Cybersecurity Framework gives organizations a flexible, outcome-oriented structure for managing cyber risk. The Core defines what good looks like across Govern, Identify, Protect, Detect, Respond, and Recover. Profiles turn that into a tailored current-to-target roadmap, and Tiers describe how rigorous the supporting governance and risk practices are. Its value depends on evidence-based assessment, risk-based prioritization, and integration with enterprise risk management, rather than on adopting it as a compliance checklist. Check NIST's current publications for updates, as supporting resources and mappings are revised periodically.

**Related Topics**

- NIST SP 800-53 Control Catalog and Control Baselines
- NIST Risk Management Framework (SP 800-37)
- Cybersecurity Supply Chain Risk Management (NIST SP 800-161)
- NIST Privacy Framework
- NIST AI Risk Management Framework
- CSF Crosswalks with ISO/IEC 27001, CIS Controls, and SOC 2
- Integrating Cyber Risk into Enterprise Risk Management (NIST IR 8286)
- Incident Response Lifecycle (NIST SP 800-61)
- Zero Trust Architecture (NIST SP 800-207)
- Cyber Risk Quantification and Board Reporting
- Sector and Community Profiles