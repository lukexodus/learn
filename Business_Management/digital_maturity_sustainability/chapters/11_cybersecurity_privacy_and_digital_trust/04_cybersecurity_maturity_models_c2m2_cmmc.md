## Cybersecurity Maturity Models (C2M2, CMMC)


### Overview and Purpose

A **cybersecurity maturity model** describes a progression of defined levels at which an organization performs security practices, so that it can assess its current state, set a justified target state, and plan improvement in a structured way. Maturity models descend from the process-maturity tradition of the Capability Maturity Model (developed at the Software Engineering Institute in the late 1980s and 1990s) and its successors, which rate how repeatable, managed, and optimized a set of practices is.

Two models dominate US-centered practice, and they serve different purposes:

- **C2M2 (Cybersecurity Capability Maturity Model)** is a voluntary self-evaluation tool from the US Department of Energy. It scores capability by domain on Maturity Indicator Levels and is designed to guide investment.
- **CMMC (Cybersecurity Maturity Model Certification)** is a US Department of Defense (referred to in current official usage as the Department of War) assurance program. It verifies that defense contractors protect Federal Contract Information (FCI) and Controlled Unclassified Information (CUI), and it is applied through contract requirements.

**Key Points**

- C2M2 measures *capability and management maturity per domain*, is voluntary, and has no pass or fail outcome.
- CMMC is a *compliance and assurance regime* with defined levels, requirement sets, assessment types, and contractual consequences. Despite its name, CMMC 2.0 levels function mainly as control-set tiers rather than process-maturity stages.
- Neither model proves an organization is secure. Both measure defined practices, and both can be gamed if evidence is weak.
- A target level should be justified by risk, mission, and obligations, not by a desire to reach the highest rating everywhere.

### Foundations of Maturity Modeling

| Concept | Meaning |
| --- | --- |
| Capability | Ability to perform a practice or process effectively |
| Maturity | Degree to which practices are defined, managed, measured, and improved |
| Staged representation | One overall level for the organization (all prerequisites at lower levels first) |
| Continuous representation | Separate levels per domain, allowing uneven progress |
| Target profile | The levels an organization decides it needs, per domain or requirement |
| Gap | Difference between target and current levels |
| Evidence | Artifacts and observations that substantiate a rating |

**Benefits:** common vocabulary, repeatable self-assessment, a basis for prioritizing spend, progress tracking, and communication with executives.

**Limitations:** ratings can reflect documentation rather than operating effectiveness; level definitions are coarse; higher maturity does not guarantee fewer incidents; scores can be inflated under pressure, in line with the general principle that a measure used as a target tends to lose reliability [Inference: observed widely in measurement practice, with limited cybersecurity-specific evidence].

### Landscape of Related Models

| Model | Origin | Notes |
| --- | --- | --- |
| NIST CSF Implementation Tiers | NIST | Describe rigor of governance and risk management (Partial to Adaptive), not a maturity ladder |
| C2M2 | US DOE | Domain-based capability maturity (MIL0 to MIL3) |
| CMMC | US DoD | Contractual assurance levels (Levels 1 to 3 in version 2.0) |
| ISO/IEC 21827 (SSE-CMM) | ISO | Systems security engineering process maturity |
| CMMI | CMMI Institute (ISACA) | General process maturity (levels 1 to 5), with cybersecurity-oriented offerings |
| OWASP SAMM | OWASP | Software assurance maturity across business functions |
| BSIMM | Industry consortium | Descriptive measurement of software security initiatives across firms |
| ISA/IEC 62443-4-1 | ISA/IEC | Maturity levels for secure product development lifecycle (ML1 to ML4) |
| Capability maturity models for national cybersecurity | Academic and policy bodies | Country-level capacity assessment |

### C2M2

#### Origins and Versions

The US Department of Energy first released the model in 2012 (initially as an electricity subsector model) with energy-sector and cybersecurity experts. Version 1.1 followed in 2014, Version 2.0 in 2021, and Version 2.1 in June 2022, which remains the latest version at the time of this writing. The model was built for the energy industry but any entity, regardless of size, type, or industry, can use it. It is free and voluntary. [doe](https://c2m2.doe.gov/)[energy](https://www.energy.gov/ceser/articles/department-energy-releases-updated-cybersecurity-capability-maturity-model)

#### Structure

C2M2 is organized into **10 domains**. Each domain contains **objectives** (themes of practice), and each objective contains **practices** assigned to a **Maturity Indicator Level**. Domains include both *approach* objectives (what is done) and a *management* objective (how institutionalized it is).

| Domain (ID) | Focus |
| --- | --- |
| Asset, Change, and Configuration Management (ASSET) | Inventories, change control, configuration baselines for IT and OT |
| Threat and Vulnerability Management (THREAT) | Threat information, vulnerability identification and remediation |
| Risk Management (RISK) | Risk criteria, analysis, response, integration with enterprise risk |
| Identity and Access Management (ACCESS) | Identities, credentials, access control, privileged access |
| Situational Awareness (SITUATION) | Logging, monitoring, common operating picture, information sharing |
| Event and Incident Response, Continuity of Operations (RESPONSE) | Detection and response, continuity and recovery planning |
| Third-Party Risk Management (THIRD-PARTIES) | Supplier and dependency risk |
| Workforce Management (WORKFORCE) | Personnel vetting, training, awareness, role changes |
| Cybersecurity Architecture (ARCHITECTURE) | Secure architecture, segmentation, protection of data and systems (added in Version 2.0) |
| Cybersecurity Program Management (PROGRAM) | Strategy, sponsorship, resourcing, program governance |

#### Maturity Indicator Levels

| Level | Name | Meaning (summary) |
| --- | --- | --- |
| MIL0 | Not performed | Practices at MIL1 are not all performed |
| MIL1 | Initial | Initial practices are performed, possibly ad hoc |
| MIL2 | Performed | Practices are more complete and are documented and resourced, with stakeholders involved |
| MIL3 | Managed | Practices are guided by policy, responsibility and accountability are assigned, personnel have needed skills, and goals are tracked |

MILs are assessed **independently for each domain**, and the organization chooses which function (for example, a business unit, a facility, or an enterprise IT and OT scope) is evaluated. Not every domain needs MIL3.

#### Evaluating Practices and Deriving a MIL

Each practice is rated on an implementation scale: Fully Implemented, Largely Implemented, Partially Implemented, or Not Implemented. A domain achieves a given MIL when all practices at that level and all lower levels are Fully or Largely Implemented. Formally:

$$MIL_d = \max\{m \in \{0,1,2,3\} : \text{every practice } p \text{ with } level(p) \le m \text{ is Fully or Largely Implemented}\}$$

The gap for a domain with target $T_d$ is:

$$\Delta_d = \max(0, T_d - MIL_d)$$

and the mean gap across $n$ domains is:

$$\bar{\Delta} = \frac{1}{n}\sum_{d=1}^{n}\Delta_d$$

**Example**

An energy distributor evaluates its OT-connected operations. Results for the ten domains:

| Domain | Current $MIL_d$ | Target $T_d$ | $\Delta_d$ |
| --- | --- | --- | --- |
| ASSET | 1 | 2 | 1 |
| THREAT | 2 | 3 | 1 |
| RISK | 1 | 2 | 1 |
| ACCESS | 2 | 3 | 1 |
| SITUATION | 1 | 2 | 1 |
| RESPONSE | 1 | 3 | 2 |
| THIRD-PARTIES | 0 | 2 | 2 |
| WORKFORCE | 1 | 2 | 1 |
| ARCHITECTURE | 1 | 2 | 1 |
| PROGRAM | 2 | 3 | 1 |

$$\bar{\Delta} = \frac{1+1+1+1+1+2+2+1+1+1}{10} = 1.2$$

RESPONSE and THIRD-PARTIES have the largest gaps ($\Delta_d = 2$) and, for a utility with critical vendor dependencies and continuity obligations, are plausible first priorities. Because a MIL requires *all* lower-level practices, a single unmet MIL1 practice holds a domain at MIL0, so closing foundational gaps often produces larger apparent progress than adding sophisticated capabilities.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 400" width="640" height="400" role="img" aria-label="C2M2 current and target MIL by domain">
<title>C2M2 Current vs Target MIL by Domain (svg_diagram)</title>
<rect x="0" y="0" width="640" height="400" fill="#ffffff" />
<text x="320" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#1f2937">C2M2 Current vs Target MIL by Domain (svg_diagram)</text>
<line x1="190" y1="46" x2="190" y2="330" stroke="#6b7280" />
<line x1="290" y1="46" x2="290" y2="330" stroke="#e5e7eb" />
<line x1="390" y1="46" x2="390" y2="330" stroke="#e5e7eb" />
<line x1="490" y1="46" x2="490" y2="330" stroke="#e5e7eb" />
<text x="190" y="344" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#374151">MIL0</text>
<text x="290" y="344" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#374151">MIL1</text>
<text x="390" y="344" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#374151">MIL2</text>
<text x="490" y="344" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#374151">MIL3</text>
<text x="180" y="62" text-anchor="end" font-family="Arial, sans-serif" font-size="11" fill="#1f2937">ASSET</text>
<rect x="190" y="50" width="100" height="9" fill="#2563eb" />
<rect x="190" y="60" width="200" height="9" fill="#f59e0b" />
<text x="180" y="90" text-anchor="end" font-family="Arial, sans-serif" font-size="11" fill="#1f2937">THREAT</text>
<rect x="190" y="78" width="200" height="9" fill="#2563eb" />
<rect x="190" y="88" width="300" height="9" fill="#f59e0b" />
<text x="180" y="118" text-anchor="end" font-family="Arial, sans-serif" font-size="11" fill="#1f2937">RISK</text>
<rect x="190" y="106" width="100" height="9" fill="#2563eb" />
<rect x="190" y="116" width="200" height="9" fill="#f59e0b" />
<text x="180" y="146" text-anchor="end" font-family="Arial, sans-serif" font-size="11" fill="#1f2937">ACCESS</text>
<rect x="190" y="134" width="200" height="9" fill="#2563eb" />
<rect x="190" y="144" width="300" height="9" fill="#f59e0b" />
<text x="180" y="174" text-anchor="end" font-family="Arial, sans-serif" font-size="11" fill="#1f2937">SITUATION</text>
<rect x="190" y="162" width="100" height="9" fill="#2563eb" />
<rect x="190" y="172" width="200" height="9" fill="#f59e0b" />
<text x="180" y="202" text-anchor="end" font-family="Arial, sans-serif" font-size="11" fill="#1f2937">RESPONSE</text>
<rect x="190" y="190" width="100" height="9" fill="#2563eb" />
<rect x="190" y="200" width="300" height="9" fill="#f59e0b" />
<text x="180" y="230" text-anchor="end" font-family="Arial, sans-serif" font-size="11" fill="#1f2937">THIRD-PARTIES</text>
<rect x="190" y="218" width="2" height="9" fill="#2563eb" />
<rect x="190" y="228" width="200" height="9" fill="#f59e0b" />
<text x="180" y="258" text-anchor="end" font-family="Arial, sans-serif" font-size="11" fill="#1f2937">WORKFORCE</text>
<rect x="190" y="246" width="100" height="9" fill="#2563eb" />
<rect x="190" y="256" width="200" height="9" fill="#f59e0b" />
<text x="180" y="286" text-anchor="end" font-family="Arial, sans-serif" font-size="11" fill="#1f2937">ARCHITECTURE</text>
<rect x="190" y="274" width="100" height="9" fill="#2563eb" />
<rect x="190" y="284" width="200" height="9" fill="#f59e0b" />
<text x="180" y="314" text-anchor="end" font-family="Arial, sans-serif" font-size="11" fill="#1f2937">PROGRAM</text>
<rect x="190" y="302" width="200" height="9" fill="#2563eb" />
<rect x="190" y="312" width="300" height="9" fill="#f59e0b" />
<rect x="200" y="366" width="14" height="10" fill="#2563eb" />
<text x="220" y="375" font-family="Arial, sans-serif" font-size="12" fill="#374151">Current MIL</text>
<rect x="320" y="366" width="14" height="10" fill="#f59e0b" />
<text x="340" y="375" font-family="Arial, sans-serif" font-size="12" fill="#374151">Target MIL</text>
</svg>

#### Conducting a C2M2 Self-Evaluation

1. **Sponsor and scope**: appoint an executive sponsor and define the function being evaluated (enterprise, business unit, OT environment).
2. **Assemble participants**: cross-functional staff from IT, OT or engineering, risk, security, operations, and procurement.
3. **Evaluate practices**: use the DOE self-evaluation tool and guide, rating each practice with supporting evidence. DOE can facilitate a free self-evaluation on request for US organizations, according to its program page.
4. **Analyze gaps**: compare against target MILs per domain, considering risk, regulation, and dependencies.
5. **Plan and fund**: convert gaps to initiatives with owners, costs, and dates.
6. **Re-evaluate** periodically (commonly annually or after major change).

```yaml
c2m2_target_profile:
  scope: Distribution operations (IT and OT)
  version: "2.1"
  review_cycle: annual
  domains:
    RESPONSE:
      current_mil: 1
      target_mil: 3
      rationale: Regulatory continuity expectations; incident exercises not yet performed
      initiatives:
        - Integrated IT/OT incident response plan with annual tabletop
        - Documented recovery objectives for control-system functions
    THIRD-PARTIES:
      current_mil: 0
      target_mil: 2
      rationale: Remote-access vendors with privileged OT connectivity
      initiatives:
        - Vendor inventory and criticality tiering
        - Security requirements in contracts; monitored remote access
```

C2M2 aligns with and cross-references NIST CSF and other standards, and DOE publishes supplemental guidance for C2M2 users subject to CMMC.

### CMMC

#### Purpose and Legal Basis

CMMC protects FCI and CUI processed by the Defense Industrial Base. It builds on existing contractual obligations (FAR 52.204-21 for basic safeguarding of FCI, and DFARS 252.204-7012 for CUI protection and incident reporting) and adds **verification**. CMMC 1.0 (2020) used five levels with process-maturity attributes; the 2021 restructuring (CMMC 2.0) reduced this to three levels aligned to existing NIST requirements and removed the process-maturity layer.

The CMMC Program rule, 32 CFR Part 170, took effect on December 16, 2024, and defines Level 1 (self-assessment with annual affirmation), Level 2 (self-assessment or C3PAO certification depending on the information involved), and Level 3 (a government-led DIBCAC assessment). The related acquisition rule (48 CFR, DFARS) governs contract clauses and began taking effect in November 2025. [govconfeed](https://govconfeed.com/article/cmmc-phase-2-deadline-guide-july-2026)

#### The Three Levels

| Level | Name | Information protected | Requirements | Assessment |
| --- | --- | --- | --- | --- |
| 1 | Foundational | FCI | 15 basic safeguarding requirements (aligned to FAR 52.204-21) | Annual self-assessment and annual affirmation |
| 2 | Advanced | CUI | 110 requirements aligned to NIST SP 800-171 Revision 2 | Self-assessment or third-party (C3PAO) certification per solicitation, every 3 years, with annual affirmation |
| 3 | Expert | CUI in the most critical programs | Level 2 requirements plus a selected subset of 24 requirements from NIST SP 800-172 | Government-led assessment by DIBCAC, every 3 years, with annual affirmation |

The 110 Level 2 requirements are organized in **14 families**: Access Control (AC), Awareness and Training (AT), Audit and Accountability (AU), Configuration Management (CM), Identification and Authentication (IA), Incident Response (IR), Maintenance (MA), Media Protection (MP), Personnel Security (PS), Physical Protection (PE), Risk Assessment (RA), Security Assessment (CA), System and Communications Protection (SC), and System and Information Integrity (SI).

```mermaid
flowchart TD
    S["Contract and data scoping"] --> Q1{"Handles CUI?"}
    Q1 -- No --> Q2{"Handles FCI?"}
    Q2 -- Yes --> L1["Level 1<br/>15 requirements<br/>Annual self-assessment + affirmation"]
    Q2 -- No --> N["No CMMC level required"]
    Q1 -- Yes --> Q3{"Critical program<br/>requiring enhanced protection?"}
    Q3 -- No --> Q4{"Solicitation specifies<br/>self or third-party?"}
    Q4 -- Self --> L2S["Level 2 Self<br/>110 requirements<br/>Result in SPRS"]
    Q4 -- Third-party --> L2C["Level 2 C3PAO<br/>110 requirements<br/>Certification, 3-year validity"]
    Q3 -- Yes --> L3["Level 3<br/>Level 2 C3PAO + 24 NIST SP 800-172 requirements<br/>DIBCAC assessment"]
    L2S --> A["Annual affirmation by senior official"]
    L2C --> A
    L3 --> A
    L1 --> A
```

#### Scoping and Assessment Mechanics

- **Assets**: the assessment scope is defined by asset categories, including CUI Assets, Security Protection Assets, Contractor Risk Managed Assets, Specialized Assets (such as OT and IoT), and Out-of-Scope Assets. Narrow, well-justified scoping (for example, an enclave) reduces cost and risk.
- **External service providers**: cloud service providers that process, store, or transmit CUI are expected to meet FedRAMP Moderate or an equivalent baseline, and other external service providers fall within assessment scope depending on their role.
- **Artifacts**: a System Security Plan (SSP), policies and procedures, network and data flow diagrams, configuration evidence, and interviews and demonstrations. Assessors use objectives drawn from NIST SP 800-171A.
- **Ecosystem**: the Cyber AB is the accreditation body for C3PAOs (Certified Third-Party Assessment Organizations), which use certified assessors. DIBCAC performs government-led assessments. Scores and affirmations flow into the Supplier Performance Risk System (SPRS) and the CMMC enterprise tracking system.
- **Flow-down**: prime contractors flow the appropriate level down to subcontractors that handle the same information.

#### Scoring and Conditional Status

Under the DoD scoring methodology, a Level 2 self-assessment starts from 110 points and deducts a weight of 1, 3, or 5 for each unimplemented requirement $r$:

$$S = 110 - \sum_{r \in U} w_r, \qquad w_r \in \{1, 3, 5\}$$

where $U$ is the set of unimplemented requirements. The score ranges from 110 down to -203. A **Conditional** Level 2 status is available when $S \ge 88$ (80% of 110) and the remaining gaps are limited to those that may be placed on a **Plan of Action and Milestones (POA&M)**, which must be closed within 180 days. Generally only requirements weighted 1 may be on a POA&M, with a limited exception for a specific cryptography requirement. POA&M rules and status details are set in the regulation, so verify the current text before relying on them.

**Example**

| Scenario | Unimplemented requirements | Score $S$ | Conditional status? |
| --- | --- | --- | --- |
| A | 12 requirements, all weight 1 | $110-12=98$ | Yes: above 88 and all gaps eligible for POA&M |
| B | 1 requirement weight 5, 2 requirements weight 1 | $110-5-2=103$ | No: the weight-5 gap is not POA&M-eligible, despite a high score |
| C | 2 requirements weight 5, 3 weight 3, 6 weight 1 | $110-10-9-6=85$ | No: below 88 and includes ineligible gaps |

Scenario B shows why the score alone is insufficient: eligibility depends on both the threshold and *which* requirements are open.

**Sample POA&M Entry**

```text
POA&M-007
Requirement: 03.04.xx style item (example: baseline configuration documentation)
Weight: 1
Status: Open
Owner: Director of IT Operations
Gap: Baseline configurations not documented for 3 legacy servers
Milestones: Document baselines (30 days); validate (60 days); close (90 days)
Evidence of closure: Approved configuration baselines, validation scan
Due: within 180 days of Conditional status date
```

#### Current Status and Implementation Timeline

The phased plan originally ran as follows. Phase 1 began on November 10, 2025, with Level 1 and Level 2 self-assessment requirements appearing in applicable solicitations, Phase 2 was scheduled to begin on November 10, 2026 with mandatory third-party Level 2 certification, and full coverage of applicable contracts was planned by November 10, 2028. Phase 3 (November 2027) was to add Level 3 and option-period conditions. [elevateconsult](https://elevateconsult.com/insights/cmmc-2-0-certification-for-dod-contractors-what-you-need-to-know-before-2026-deadlines/)

The schedule has since changed materially. On July 13, 2026, the Department of War suspended the transition to Phase 2 and opened a 60-day review through a CMMC Reform Task Force, and CMMC was not cancelled. That action also directed that contracts already carrying Level 2 (C3PAO) and Level 3 requirements be amended to remove them, and a class deviation signed on September 3, 2026 made the suspension binding on contracting officers. Reporting on the announcement described the stated goal as reducing compliance costs and barriers for small and non-traditional businesses rather than lowering the security bar, with Phase 1 self-assessment requirements remaining in place. DFARS 252.204-7012 and NIST SP 800-171 Revision 2 obligations also remain in force. [CMMC Phase 2 Paused: What Still Applies & What the DoW, Primes & RFI Responses Signal About Potential Reform +3](https://secureframe.com/blog/cmmc-news-2026-phase-2-pause)

As of a status check dated September 25, 2026, Phase 2 remained suspended, the Task Force report was not public, and no replacement Phase 2 date had been found. The outcome of the review (for example, changes to assessment structure, scope, cost-reduction measures, or a revised rollout) is not established [Speculation: any prediction about the final shape of the program]. Treat this section as a snapshot and check the DoD CIO's CMMC page, the Federal Register, and solicitation language for current requirements. [thedefensecompliancereport](https://thedefensecompliancereport.com/cmmc-deadlines/)

**Practical implications while the rollout is uncertain**

- The underlying security obligations (NIST SP 800-171 implementation under DFARS 252.204-7012, incident reporting, accurate SPRS scores) continue to apply under existing contracts.
- Inaccurate cybersecurity representations can create False Claims Act exposure under the DOJ Civil Cyber-Fraud Initiative, independent of CMMC milestones.
- Preparing for a third-party assessment remains a defensible investment, because customers, primes, and future rule changes may still require independent validation.

### C2M2 and CMMC Compared

| Dimension | C2M2 | CMMC |
| --- | --- | --- |
| Sponsor | US Department of Energy | US Department of Defense (Department of War) |
| Nature | Voluntary self-evaluation | Contractual assurance requirement under federal regulation |
| Scale | MIL0 to MIL3 per domain | Levels 1 to 3 with defined requirement sets |
| Unit of rating | Domain maturity | Pass or fail of each requirement, level status overall |
| Basis | Energy-sector practices, aligned with NIST CSF and NIST SP 800-53 | FAR 52.204-21, NIST SP 800-171 Rev. 2, subset of NIST SP 800-172 |
| Maturity emphasis | Explicit (approach and management practices) | Limited; compliance with a fixed requirement set |
| Assessor | Organization itself (optionally DOE-facilitated) | Self, C3PAO, or government depending on level and contract |
| Consequence | Insight and planning | Contract eligibility and legal exposure |
| Typical use | Prioritize security investment, communicate maturity | Prove eligibility to handle FCI/CUI |

A defense supplier in the energy sector might use C2M2 to build a broad, risk-based improvement roadmap while using CMMC (or its underlying NIST SP 800-171 requirements) to evidence the specific controls its contracts require.

### Metrics and Using Maturity Results

| Metric | Definition | Use |
| --- | --- | --- |
| Domain MIL attainment | $MIL_d$ vs $T_d$ | Progress to target |
| Mean gap | $\bar{\Delta}$ | Program-level trend |
| SPRS score | $S$ | Level 2 self-assessment position |
| Open POA&M items and age | Count and days open | Remediation discipline |
| Evidence freshness | % of artifacts reviewed within policy period | Assessment readiness |
| Practice effectiveness tests | Exercise or test pass rate | Check that implemented practices work |

Complement maturity ratings with outcome measures such as detection and recovery times, because maturity describes practice, not results.

### Digital Maturity and Sustainability Linkages

- **Energy transition**: decarbonization increases digital and OT connectivity (distributed energy resources, inverters, smart meters, EV charging). C2M2 was designed for IT and OT in energy, so it helps utilities and equipment makers raise security capability as the grid digitalizes.
- **Investment optimization**: maturity targets by domain allow proportionate spending, and avoid uniformly maximal controls that add cost and operational complexity.
- **Supply chain resilience**: CMMC flow-down and C2M2's third-party domain make supplier security a measurable obligation rather than an assumption, which supports continuity of critical supply chains.
- **Small business inclusion**: compliance burden for small suppliers is a recognized sustainability issue for industrial ecosystems. Scoped enclaves, shared services, and managed providers can reduce cost, while the current CMMC review is explicitly motivated by cost and barrier concerns.
- **Resilience**: both models emphasize incident response, recovery, and continuity, which underpin service reliability under cyber and physical disruption.

### Common Pitfalls

- Reporting a maturity level without verifiable evidence.
- Setting uniform MIL3 or highest-level targets without risk justification.
- Scoping too broadly (high cost) or too narrowly (unsupportable boundary).
- Treating a score as a security guarantee, or a certification as a one-time event rather than an ongoing obligation with annual affirmation.
- Neglecting the management practices (documentation, resourcing, accountability) that distinguish MIL2 and MIL3 from MIL1.
- Overlooking external service providers and flow-down obligations.
- Assuming regulatory dates are fixed. CMMC timing has changed and may change again.
- Using POA&Ms as a long-term deferral mechanism instead of time-bound remediation.

**Conclusion**

Maturity models translate security practice into comparable, improvable levels. C2M2 offers a flexible, domain-based self-evaluation that supports risk-justified investment across IT and OT, while CMMC applies fixed requirement sets and independent verification as a condition of defense contracting. Their value rests on honest evidence, appropriate scoping, and targets tied to risk and obligations. The CMMC rollout is in flux, with the third-party assessment phase suspended pending program review, so organizations should keep implementing the underlying NIST SP 800-171 practices and verify current regulatory status before committing to dates.

**Related Topics**

- NIST SP 800-171 and SP 800-172 Requirements
- Controlled Unclassified Information Handling and Scoping
- System Security Plans and POA&M Management
- DFARS 252.204-7012 Incident Reporting and Cloud Requirements
- FedRAMP Moderate Equivalency for Cloud Providers
- Cybersecurity Capability Assessment Frameworks (NCSC CAF, ISA/IEC 62443)
- OT and Industrial Control System Security Programs
- Software Assurance Maturity (OWASP SAMM, BSIMM)
- Supplier Cybersecurity Assurance and Flow-Down
- False Claims Act and Civil Cyber-Fraud Enforcement
- Cybersecurity Investment Prioritization and Roadmapping