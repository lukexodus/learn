## ISO Standards for Supply Chain Security, Risk and Continuity


### Learning Path and Prerequisites

This reference works from a concrete scenario, to shared vocabulary, to the individual standards, to integration across tiers, to certification and career use. Each stage depends on the one before it. The standards use precise terms such as *risk*, *security*, *resilience* and *continuity*. If those blur together, the standards look like overlapping paperwork instead of a layered toolkit.

| Prerequisite | Why it is needed first |
| --- | --- |
| What a standard is, and "shall" versus "should" | Requirements standards can be audited. Guidance standards cannot, and they serve as reference models. |
| Management system and the plan-do-check-act cycle | Three of the core standards (ISO 28000, ISO 22301, ISO/IEC 27001) are management systems built on the same skeleton. |
| Risk, threat, vulnerability, consequence | Every standard here is a different way of discovering, ranking and treating these. |
| Tiered supply chain | The standards apply to an organization's own scope. Reaching suppliers in Tier 2, Tier 3 and beyond takes deliberate design. |
| Security versus resilience versus continuity | Each answers a different question (see the vocabulary table). |

#### Running Scenario

Aster Devices is a fictional manufacturer of industrial sensors. This reference uses it throughout.

- **Tier 1:** a circuit board assembler.
- **Tier 2:** a specialty resin molder and a semiconductor packaging house.
- **Tier 3:** a chemical plant making the resin precursor, and a wafer supplier.
- **Logistics:** containers move through two ports and one rail corridor.

Three events illustrate the three themes of this topic:

1. **Security event:** a container of finished goods is tampered with at a transshipment port.
2. **Continuity event:** a fire shuts the Tier 3 chemical plant for three weeks.
3. **Risk question:** which of the many possible disruptions deserves money and attention first?

### Foundational Concepts

| Term | Plain meaning | Aster example |
| --- | --- | --- |
| Standard | A document of agreed practice from a recognized body | ISO 28000:2022 |
| Requirement ("shall") | Something an auditor can test for conformity | "The organization shall define the scope of its security management system" |
| Guidance ("should") | Recommended practice, not auditable on its own | ISO 31000, ISO/TS 22318 |
| Management system | Policies, roles, processes and records that deliver objectives and improve over time | Aster's security management system |
| Certification | Independent confirmation that a defined scope of the system conforms to a standard at audit time | A certificate covering the Aster assembly plant |
| Accreditation | Formal recognition that a certification body is competent | National accreditation body oversight of auditors |
| Risk | The effect of uncertainty on objectives | Possible loss of resin supply |
| Threat | A potential source of harm | Cargo theft, a plant fire, a cyberattack |
| Vulnerability | A weakness a threat can exploit | Unmonitored container yard |
| Consequence | The outcome if the threat succeeds | Production stoppage |
| Security | Protection against intentional or malicious harm | Seals, access control, screening |
| Business continuity | Capability to keep delivering products and services at acceptable levels during disruption | Alternate resin source |
| Resilience | Ability to absorb and adapt to change and disruption | Flexible sourcing and recovery capability |
| Tier N visibility | Knowing who supplies your suppliers, N levels deep | Knowing that Tier 3 is a single plant |

**Key Points**

- Certification attests that a *management system within a stated scope* conforms to a standard. It does not guarantee that no incident will occur, and it does not certify products.
- Security addresses deliberate threats. Continuity addresses disruption from any cause, including accidents and natural events. Risk management is the discipline that ranks both.

#### The Harmonized Structure

ISO management system standards share a common ten-clause skeleton. Once you know it, ISO 28000, ISO 22301, ISO/IEC 27001, ISO 9001 and ISO 14001 look familiar.

| Clause | Title | Plan-do-check-act role |
| --- | --- | --- |
| 1–3 | Scope, normative references, terms | Preliminary |
| 4 | Context of the organization | Plan |
| 5 | Leadership | Plan |
| 6 | Planning | Plan |
| 7 | Support | Plan |
| 8 | Operation | Do |
| 9 | Performance evaluation | Check |
| 10 | Improvement | Act |

### The Standards Landscape

| Standard | Primary focus | Nature | Third-party certifiable |
| --- | --- | --- | --- |
| ISO 28000:2022 (+ Amd 1:2024) | Security management system, including supply chain aspects | Requirements | Yes |
| ISO 28001:2007 | Best practice for supply chain security processes, assessments and plans | Requirements and guidance | Scheme availability varies [Unverified] |
| ISO 28004 series | Guidance for implementing the ISO 28000 family | Guidance | No |
| ISO 31000:2018 | Risk management principles, framework, process | Guidelines | No |
| ISO/IEC 31010:2019 | Risk assessment techniques | Guidance | No |
| ISO 31073:2022 | Risk management vocabulary | Vocabulary | No |
| ISO 22301:2019 (+ Amd 1:2024) | Business continuity management system | Requirements | Yes |
| ISO 22313:2020 | Guidance on implementing ISO 22301 | Guidance | No |
| ISO/TS 22317:2021 | Business impact analysis | Technical specification | No |
| ISO/TS 22318:2021 | Supply chain continuity management | Technical specification (guidelines) | No |
| ISO 22361:2022 | Crisis management | Guidelines | No |
| ISO 22316 | Organizational resilience principles and attributes | Guidance | No (verify current edition) |
| ISO 22300:2025 | Security and resilience vocabulary | Vocabulary | No |
| ISO/IEC 27001:2022 | Information security management system | Requirements | Yes |
| ISO/IEC 27002:2022 | Information security controls (includes supplier controls) | Guidance | No |
| ISO/IEC 27036 (Parts 1–4) | Information security in supplier relationships | Mixed | Not a certification scheme by itself [Inference] |
| ISO 17712:2013 | Mechanical seals for freight containers | Specification | Product conformity |
| ISO 20858:2007 | Port facility security assessment and plan development | Guidance | No |
| ISO 20400:2017 | Sustainable procurement | Guidance | No |

#### Status Snapshot (catalog listings, November 2026)

Editions and project stages change. Confirm against the ISO catalog before citing in contracts or audits.

- ISO 28000:2022 is the second edition, published in 2022 by ISO/TC 292, with an Amendment 1:2024 covering climate action changes. It replaced ISO 28000:2007. [iso](https://www.iso.org/standard/79612.html?browse=tc)[afnor](https://www.boutique.afnor.org/en-gb/standard/iso-280002022/security-and-resilience-security-management-systems-requirements/xs138920/321772)
- After its revision, ISO 28000:2022 can be applied beyond the supply chain to every aspect of an organization, and responsibility for the series moved to ISO/TC 292 in 2015. [Wikipedia](https://en.wikipedia.org/wiki/ISO_28000)
- ISO 28001:2007 gives requirements and guidance for organizations in international supply chains to develop security processes, conduct assessments, write a security plan and train security personnel. One ISO catalog view lists it as published in 2007 and under systematic review. Another catalog shows it as confirmed in February 2021. Listings vary by date [Unverified]. [ISO 28001:2007 +2](https://shop.standards.ie/en-ie/standards/iso-28001-2007-576493_saig_iso_iso_1319163)
- ISO 28004-4:2014 gives extra guidance for organizations that adopt ISO 28000 and also want ISO 28001 best practices as an objective, which helps validation in national Authorized Economic Operator programmes. [genorma](https://genorma.com/en/standards/iso-28004-4-2014)
- A national standards-body committee record indicates that the ISO 28002 standard on supply chain resilience has been withdrawn at ISO. [bis](https://services.bis.gov.in/tmp/14631_08102024145821_0.doc)
- ISO 22301:2019 was amended by Amendment 1:2024 on climate action changes, published 23 February 2024. One catalog lists a revision project, ISO/CD 22301, as in development. The publication timeline is [Unverified]. [genorma](https://genorma.com/en/standards/iso-22301-2019-amd-1-2024/amp)[dps](https://dps.gov.al/en/project/show/iso:proj:88412)
- ISO/TS 22318:2021 is a second edition that was reviewed and confirmed in 2025. It extends the business continuity principles of ISO 22301 and ISO 22313 to the management of supplier relationships. [iso](https://committee.iso.org/standard/79001.html)[standards](https://shop.standards.ie/en-ie/standards/iso-ts-22318-2021-605502_saig_iso_iso_3075793)
- ISO 31000:2018 remains the current edition, and a revision has been reported at committee draft stage. An ISO catalog listing shows the stage as "to be revised," with a project start in October 2024. The publication date is [Unverified]. [novelvista](https://www.novelvista.com/blogs/quality-management/iso-31000-latest-version-updates)[iteh](https://standards.iteh.ai/catalog/standards/iso/aac269d2-3e9b-4fd1-b678-1df56c39129d/iso-31000-2018)
- ISO/TC 292's list of published documents includes ISO 22300:2025, the security and resilience vocabulary. [iso](https://committee.iso.org/sites/tc292/home/projects/published/ongoing-1.html)
- ISO/IEC 27036 is a multi-part series: Part 1 (2021) gives the overview, Part 2 (2022) the requirements, and Parts 3 and 4 the hardware, software and services supply chain and cloud services. Part 3 was reissued in 2023 as guidelines for hardware, software and services supply chain security. It includes an annex on the essential elements of a software bill of materials. [Supply Chain Security +2](https://www.smartsuite.com/frameworks/iso-iec-27036-cybersecurity-supplier-relationships)
- Climate action amendments were also issued for other management system standards, such as ISO 9001:2015 (Amd 1:2024). [evs](https://www.evs.ee/en/evs-en-iso-22301-2019-a1-2024)

#### Related Frameworks Outside ISO

These are not ISO standards. They are commonly aligned with the ISO set.

| Framework | Relevance |
| --- | --- |
| WCO SAFE Framework and Authorized Economic Operator (AEO) programmes | Customs-led trusted-trader security criteria |
| C-TPAT (United States) | Customs partnership programme with minimum security criteria |
| ISPS Code (IMO) | Mandatory ship and port facility security regime |
| NIST SP 800-161 Rev. 1 | Cybersecurity supply chain risk management practices |
| EU NIS2 Directive (Directive (EU) 2022/2555) | Includes supply chain security among required risk-management measures for covered entities |
| TAPA Facility Security Requirements | Industry standard for warehouse and transport security |

#### How the Standards Relate

```mermaid
flowchart TD
    A["ISO 31000 Risk management guidelines"] -->|informs| B["ISO 28000 Security management system"]
    A -->|informs| C["ISO 22301 Business continuity management system"]
    A -->|informs| D["ISO/IEC 27001 Information security management system"]
    C -->|supply chain extension| E["ISO/TS 22318 Supply chain continuity guidelines"]
    B -->|implementation practices| F["ISO 28001 Supply chain security best practices"]
    D -->|supplier extension| G["ISO/IEC 27036 Supplier relationship security"]
    F -->|supports| H["AEO and customs programme validation"]
    B --> I["Integrated management system"]
    C --> I
    D --> I
```

The SVG below overlays the same standards on a tiered supply chain.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 400" width="800" height="400" role="img" aria-label="Tiered Supply Chain with Standards Overlay (svg_diagram)">
<title>Tiered Supply Chain with Standards Overlay (svg_diagram)</title>
<rect width="800" height="400" fill="#ffffff" />
<text x="400" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Tiered Supply Chain with Standards Overlay (svg_diagram)</text>
<rect x="20" y="55" width="140" height="55" rx="6" fill="#f3f3f3" stroke="#555555" />
<text x="90" y="88" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Tier 3</text>
<rect x="175" y="55" width="140" height="55" rx="6" fill="#f3f3f3" stroke="#555555" />
<text x="245" y="88" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Tier 2</text>
<rect x="330" y="55" width="140" height="55" rx="6" fill="#f3f3f3" stroke="#555555" />
<text x="400" y="88" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Tier 1</text>
<rect x="485" y="55" width="140" height="55" rx="6" fill="#fff4d6" stroke="#b58900" />
<text x="555" y="88" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Focal organization</text>
<rect x="640" y="55" width="140" height="55" rx="6" fill="#f3f3f3" stroke="#555555" />
<text x="710" y="88" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Customers</text>
<line x1="160" y1="82" x2="173" y2="82" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<line x1="315" y1="82" x2="328" y2="82" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<line x1="470" y1="82" x2="483" y2="82" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<line x1="625" y1="82" x2="638" y2="82" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<rect x="20" y="135" width="760" height="42" rx="6" fill="#e8f0fe" stroke="#3b6fd4" />
<text x="400" y="161" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">ISO 31000 + ISO/IEC 31010: risk management across all tiers (guidance)</text>
<rect x="20" y="192" width="605" height="42" rx="6" fill="#e6f4ea" stroke="#2e7d32" />
<text x="322" y="218" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">ISO/TS 22318: supply chain continuity, dependency mapping, supplier continuity</text>
<rect x="330" y="249" width="295" height="62" rx="6" fill="#fde7e7" stroke="#c62828" />
<text x="477" y="270" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">ISO 28000 / ISO 22301 / ISO/IEC 27001</text>
<text x="477" y="287" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">certifiable management systems</text>
<text x="477" y="303" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">+ ISO/IEC 27036 for supplier ICT security</text>
<rect x="20" y="326" width="760" height="42" rx="6" fill="#f3e8fd" stroke="#6a1b9a" />
<text x="400" y="352" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">ISO 28001 + ISO 17712 seals + ISO 20858 ports: logistics lane and facility security</text>
</svg>

### ISO 28000:2022 Security Management Systems

#### Purpose and Scope

ISO 28000:2022 specifies requirements for a security management system (SeMS) and explicitly covers aspects relevant to the supply chain. The 2007 edition was written specifically for supply chains. The 2022 edition is generic and built on the Harmonized Structure, so one organization can scope it to a plant, a logistics network or the whole enterprise.

**Key Points**

- It is a requirements standard and can be certified.
- It is risk-based. The organization decides which security risks matter through its own assessment, and the standard does not prescribe specific physical controls.
- Its ISO 28000:2007 predecessor was cancelled. Guidance documents tied to the 2007 wording, such as parts of the ISO 28004 series, may not line up clause by clause with the 2022 text [Inference].

#### Clause Walkthrough

Clause titles are paraphrased. Use the licensed text for normative wording.

| Clause | Theme | What it demands | Aster application |
| --- | --- | --- | --- |
| 4 | Context | Understand internal and external issues and interested parties, define the scope, establish the SeMS | Decide that Tier 1 assembly, two ports and the rail corridor are in scope. List customs, customer and insurer requirements. |
| 5 | Leadership | Top-management commitment, security policy, roles and authorities | An accountable executive owns supply chain security. |
| 6 | Planning | Address risks and opportunities, set security objectives, plan changes | Objective: seal-integrity exceptions below a set threshold. Change control for new lanes or suppliers. |
| 7 | Support | Resources, competence, awareness, communication, documented information | Security training for dock staff and drivers. Supplier contact protocols. |
| 8 | Operation | Operational planning and control, identification of processes and activities, risk assessment and treatment, controls, security strategies and treatments, security plans | Lane assessments, access control, personnel screening, incident response plans |
| 9 | Performance evaluation | Monitoring and measurement, internal audit, management review | Quarterly security KPIs and supplier audits |
| 10 | Improvement | Nonconformity, corrective action, continual improvement | Post-incident root-cause review feeds back into controls |

#### Amendment 1:2024 (Climate Action)

The amendment is a single page and is distributed free. Across ISO management system standards, the 2024 climate amendments ask organizations to consider whether climate change is a relevant issue and whether interested parties have climate-related requirements. The same wording pattern was applied to several standards [Inference]. Confirm the exact text in the amendment itself. [moic](https://bsmd.moic.gov.bh/store/standards/iso:pub:std:IS:88412/ISO%2022301:2019-Amd%201:2024)

**Example: Scope Statement**

> The SeMS covers inbound logistics, warehousing and outbound shipment of finished sensors at the Aster assembly plant and distribution hub, including ocean freight through Port A and Port B and the rail corridor to the inland depot. Tier 2 and Tier 3 suppliers are addressed through supplier requirements and risk monitoring, and are outside the audited scope.

An explicit exclusion is better than silent overreach. A certificate covers only what the scope statement says.

#### Certification Flow

| Stage | Activity | Typical output |
| --- | --- | --- |
| Gap analysis | Compare current practice to the clauses | Gap register |
| Implementation | Build policy, risk assessment, controls, records | Operating SeMS |
| Internal audit and management review | Self-verification | Audit report, review minutes |
| Stage 1 audit | Documentation and readiness review by the certification body | Readiness findings |
| Stage 2 audit | On-site or remote implementation audit | Certification decision |
| Surveillance and recertification | Periodic audits over the certificate cycle | Maintained certificate |

Three-year certificate cycles with surveillance audits are the usual pattern for management system certification. Scheme details vary by certification body.

### ISO 28001 and the Security Assessment Method

#### What It Adds

ISO 28001 targets organizations in international supply chains. It covers defining the portion of the chain being secured, assessing that portion, building countermeasures, producing a security plan, and training security staff. Its practices are designed to help validation in national AEO programmes.

#### Assessment Steps

1. Define the supply chain segment (for example, factory gate to destination port).
2. Identify threat scenarios (theft, tampering, smuggling, unauthorized access, infiltration).
3. Evaluate vulnerabilities in each process and location.
4. Estimate consequences.
5. Select countermeasures and record residual risk.
6. Document the plan, train staff and verify.

#### Worked Example: Lane Risk Scoring

A common teaching simplification scores each lane as follows. ISO 28001's own method is described qualitatively, so treat this numeric scale as illustrative [Unverified].

$$R = T \times V \times C$$

Here $T$ is threat likelihood, $V$ is vulnerability and $C$ is consequence, each scored 1 to 5. The maximum score is 125.

| Lane | $T$ | $V$ | $C$ | $R$ | Rating (organization-defined: ≥50 high, 20–49 medium, <20 low) |
| --- | --- | --- | --- | --- | --- |
| Port A transshipment | 4 | 4 | 4 | 64 | High |
| Direct sailing to Port B | 2 | 2 | 4 | 16 | Low |
| Rail corridor | 3 | 3 | 3 | 27 | Medium |

**Output**

Port A transshipment is the priority lane. Candidate countermeasures:

- High-security container seals conforming to ISO 17712, plus documented seal-verification at each handover.
- Container inspection checklists. The "view, verify, tug, twist" seal check comes from customs trusted-trader practice and is not an ISO method.
- Preference for a direct sailing where cost allows.
- Tracking and tamper-alert devices for high-value loads.

After treatment, $V$ might fall from 4 to 2 and $R$ from 64 to 32, which moves the lane from high to medium. The residual risk is recorded and accepted by management.

### ISO 31000:2018 Risk Management

#### Why It Matters Here

ISO 31000 is the shared risk language the other standards draw on. It is a guideline and is not intended for certification, so organizations use it to design risk processes that ISO 28000, ISO 22301 and ISO/IEC 27001 then call on.

#### Three Components

| Component | Content |
| --- | --- |
| Principles | Integrated, structured and comprehensive, customized, inclusive, dynamic, based on best available information, considers human and cultural factors, continually improved |
| Framework | Leadership and commitment, integration, design, implementation, evaluation, improvement |
| Process | Scope, context and criteria; risk assessment (identification, analysis, evaluation); risk treatment; monitoring and review; communication and consultation; recording and reporting |

```mermaid
flowchart LR
    S["Scope, context, criteria"] --> I["Risk identification"]
    I --> A["Risk analysis"]
    A --> E["Risk evaluation"]
    E --> T["Risk treatment"]
    T --> M["Monitoring and review"]
    M --> S
    C["Communication and consultation"] -.-> I
    C -.-> T
    R["Recording and reporting"] -.-> M
```

#### Treatment Options

| Option | Supply chain example |
| --- | --- |
| Avoid the risk | Exit a sole-source relationship in a high-risk region |
| Take or increase risk for opportunity | Accept a new supplier in a volatile market for cost advantage |
| Remove the risk source | Redesign the product to eliminate a scarce material |
| Change the likelihood | Supplier fire-protection upgrades funded jointly |
| Change the consequences | Buffer inventory, qualified alternate source |
| Share the risk | Contingent business interruption insurance, contract terms |
| Retain by informed decision | Accept a low-impact delay risk |

#### Worked Example: Expected Loss

Aster estimates that a Tier 3 plant outage causes a stock-out costing $12 million with a 4% annual probability.

$$EAL = P \times L = 0.04 \times 12{,}000{,}000 = 480{,}000$$

Dual-sourcing resin reduces the consequence to $3 million at a cost of $150,000 per year.

$$EAL_{after} = 0.04 \times 3{,}000{,}000 = 120{,}000$$



$$\text{Net benefit} = 480{,}000 - 120{,}000 - 150{,}000 = 210{,}000 \text{ per year}$$

**Conclusion:** the treatment is justified on a pure expected-loss basis. Probabilities for rare supply chain events are uncertain, so run sensitivity analysis rather than treating the point estimate as fact.

#### Techniques from ISO/IEC 31010

| Technique | Supply chain use |
| --- | --- |
| FMEA (failure mode and effects analysis) | Rank supplier and process failure modes by severity, occurrence, detection |
| Bow-tie analysis | Show causes, preventive controls, consequences and recovery controls around a top event |
| Scenario analysis | Explore port closure, regional conflict, climate events |
| Fault tree analysis | Trace combinations of failures leading to a stock-out |
| Delphi or structured expert judgment | Estimate probabilities where data is thin |
| Monte Carlo simulation | Model lead-time and disruption duration distributions |

FMEA ranks by the risk priority number:

$$RPN = S \times O \times D$$

where $S$ is severity, $O$ is occurrence and $D$ is detection difficulty, each scored 1 to 10.

### ISO 22301 and Supply Chain Continuity

#### Key Terms

| Term | Meaning |
| --- | --- |
| Business impact analysis (BIA) | Analysis of how disruption affects products, services and activities over time |
| MTPD (maximum tolerable period of disruption) | Time after which impacts become unacceptable |
| MBCO (minimum business continuity objective) | Minimum service or output level acceptable during disruption |
| RTO (recovery time objective) | Target time to resume an activity at the acceptable level |
| RPO (recovery point objective) | Maximum tolerable data loss measured in time |
| WRT (work recovery time) | Time needed to verify and catch up after resumption |

A common practice relationship is:

$$RTO + WRT \le MTPD$$

Terminology differs slightly between documents, so use the definitions in ISO 22300 when drafting contracts.

#### ISO 22301 Structure

ISO 22301:2019 follows the Harmonized Structure. Its distinctive operational content (clause 8) includes the BIA and risk assessment, business continuity strategies and solutions, business continuity plans and procedures, and an exercise programme. ISO 22313:2020 gives implementation guidance, and ISO/TS 22317:2021 gives BIA guidance.

#### ISO/TS 22318 Supply Chain Continuity Management

SCCM aims to protect the organization's activities from supply chain disruption. It assumes the reader already understands business continuity principles. Core ideas:

- Model the supply chain, upstream and downstream, as dependencies of the organization's prioritized products and services.
- Use the BIA to identify which resources and suppliers support those priorities.
- Promulgate business continuity principles to suppliers through requirements, contracts and engagement.
- Verify supplier arrangements and exercise them together where appropriate.

Detailed clause content should be confirmed in the technical specification text.

#### Worked Example: Coverage and Shortfall

Aster holds 96,000 kg of resin and consumes 12,000 kg per day.

$$C = \frac{I}{d} = \frac{96{,}000}{12{,}000} = 8 \text{ days}$$

Let $R$ be the time until supply is restored and $C$ the coverage in days. The shortfall is:

$$S = \max(0, R - C)$$

| Option | Time to restore $R$ (days) | Coverage $C$ (days) | Shortfall $S$ (days) |
| --- | --- | --- | --- |
| Wait for the Tier 3 plant | 21 | 8 | 13 |
| Spot-buy from alternate source (10-day ramp) | 10 | 8 | 2 |
| Alternate source plus 12-day buffer (144,000 kg) | 10 | 12 | 0 |

**Conclusion:** recovery of a Tier 3 plant is outside Aster's control. The levers Aster does control are buffer size and alternate qualification time.

A parallel academic framing (not an ISO method) compares *time to recover* (TTR) with *time to survive* (TTS). Resilience requires $TTS \ge TTR$ for each critical node.

#### Related Resilience Standards

- ISO 22361:2022 covers crisis management guidance for decision-making when disruption escalates.
- ISO 22320:2018 covers emergency and incident management.
- ISO 22316 covers principles and attributes of organizational resilience.

### Information Security in Supplier Relationships

Modern supply chains also fail through compromised software, firmware and services. Three ISO sources cover this.

| Source | Content |
| --- | --- |
| ISO/IEC 27001:2022 | Certifiable ISMS requirements. Supplier risk is part of its risk treatment. |
| ISO/IEC 27002:2022 | Controls including 5.19 (supplier relationships), 5.20 (supplier agreements), 5.21 (ICT supply chain), 5.22 (monitoring and change management of supplier services), 5.23 (cloud services) |
| ISO/IEC 27036 | Acquirer and supplier relationship security: overview, requirements, hardware/software/services supply chain, cloud |

**Practical controls**

- Contractual security requirements flowed down to suppliers.
- Supplier security assessments sized to criticality.
- Software bills of materials for delivered software.
- Provenance and integrity verification for hardware and firmware.
- Exit plans for critical cloud and service providers.

Practitioner commentary reports that audits have found cyber risk poorly integrated into supply chain security programmes (a QMII article noted that supply chain security management systems were often compliant in form but brittle in practice, with cyber risks poorly integrated). Treat this as one practitioner's observation. [qmii](https://www.qmii.com/tag/iso-28000/)

### Applying the Standards Across Tiers

A standard applies to its adopter's scope. Reaching deeper tiers happens through contracts, supplier programmes and monitoring, not through the certificate.

| Tier | Typical approach | Typical evidence |
| --- | --- | --- |
| Focal organization | Full management systems (ISO 28000, ISO 22301, ISO/IEC 27001) | Certificates, internal audits, management reviews |
| Critical Tier 1 | Require or encourage certification, audit rights, BIA sharing | Certificates, audit reports, continuity plan summaries |
| Tier 2 | Risk-based questionnaires, targeted audits, joint exercises for critical items | Assessment scores, corrective action logs |
| Tier 3 and beyond | Mapping, concentration analysis, commodity and geographic risk monitoring | Supply maps, alerts, scenario results |

**Key Points**

- Segment suppliers by criticality (impact if lost and difficulty of substitution) so assessment effort goes where risk concentrates.
- Seek visibility into sole-source and single-site dependencies, even in deep tiers.
- Treat certificates as one input among several. A supplier's certificate scope may exclude the site that makes your part.
- Require suppliers to notify you of material incidents and changes in their own critical sub-suppliers.

#### Harmonized Structure and Integration

Because ISO 28000, ISO 22301 and ISO/IEC 27001 share the same ten-clause skeleton, an organization can run one integrated system:

| Shared element | Integration benefit |
| --- | --- |
| Context and interested parties | One register of requirements (legal, customer, customs, insurer) |
| Policy and leadership | One governance forum and management review |
| Risk and opportunity process | One method based on ISO 31000, with security, continuity and information views |
| Document control | One records system |
| Internal audit | Combined audit programme |
| Corrective action | One nonconformity process |

### Implementation Roadmap

| Phase | Activities | Checkpoint before advancing |
| --- | --- | --- |
| 1. Foundations | Learn vocabulary, confirm legal and customer requirements, secure sponsorship | Team can explain security, continuity and risk in its own words |
| 2. Scope and context | Map tiers, lanes and sites, define scope and exclusions | Scope statement agreed by leadership |
| 3. Risk assessment | Apply ISO 31000 process to supply chain threats, build the risk register | Top risks ranked and owners named |
| 4. BIA and dependencies | Identify critical products, services, resources and suppliers | Critical supplier list with RTO and coverage figures |
| 5. Treatment and controls | Select controls, build security plans, continuity strategies and supplier requirements | Treatment plan funded and scheduled |
| 6. Exercise and train | Run tabletop and live exercises, including key suppliers | Exercise findings logged with actions |
| 7. Evaluate | Internal audit, management review, KPI baseline | Audit findings closed or tracked |
| 8. Certify (optional) | Certification audit for chosen standards | Certificate scope matches business scope |

#### Suggested KPIs

| KPI | Definition |
| --- | --- |
| Critical supplier BIA coverage | Share of critical suppliers with a documented dependency analysis |
| Tier 2+ visibility | Share of critical items with mapped sub-tier sources |
| Security exception rate | Seal or access exceptions per 1,000 shipments |
| Exercise completion | Planned exercises completed on schedule |
| Corrective action closure time | Average days to close nonconformities |
| Coverage versus recovery gap | Shortfall days $S$ for top critical materials |

### Common Pitfalls

- Treating a certificate as proof of security or resilience instead of evidence of a functioning management system within a defined scope.
- Scoping only the focal organization while the largest risk sits in Tier 3.
- Running a BIA that ignores suppliers and logistics providers.
- Relying on guidance written for ISO 28000:2007 without checking it against the 2022 requirements [Inference].
- Writing continuity plans that are never exercised.
- Keeping security, continuity and cyber programmes in separate silos with different risk scales.
- Ignoring climate-related disruption, which the 2024 amendments now prompt organizations to consider.

### Professional Certifications and Career Pathways

Credential offerings and prerequisites change. Confirm details with each issuing body [Unverified].

| Pathway | Typical roles | Example credentials | Standards used |
| --- | --- | --- | --- |
| Supply chain risk and resilience | Supply chain risk manager, resilience lead | ASCM CSCP, CLTD; PECB ISO 31000 Risk Manager; IRM enterprise risk certificates | ISO 31000, ISO/IEC 31010, ISO/TS 22318 |
| Business continuity | BCM manager, continuity planner | BCI (CBCI, MBCI); DRI (CBCP); ISO 22301 Lead Implementer or Lead Auditor courses | ISO 22301, ISO 22313, ISO/TS 22317 |
| Supply chain security | Security and compliance manager, trusted-trader specialist | ASIS CPP; ISO 28000 implementer or auditor courses (offerings vary) | ISO 28000, ISO 28001, AEO or C-TPAT criteria |
| Information and third-party security | ISMS manager, third-party risk analyst | ISO/IEC 27001 Lead Implementer or Lead Auditor; CISSP, CISM, CISA; Shared Assessments CTPRP | ISO/IEC 27001, 27002, 27036 |
| Management system auditing | Internal auditor, certification body auditor | IRCA or Exemplar Global registered auditor grades | ISO/IEC 17021-1 competence expectations plus the audited standard |

**Typical progression**

1. Learn the vocabulary and the Harmonized Structure.
2. Complete an implementer or internal auditor course for one standard.
3. Gain practical experience running a risk assessment, BIA or supplier audit.
4. Move to lead auditor or senior practitioner and combine two or more standards (for example, ISO 28000 with ISO 22301).
5. Specialize in tier-wide programme design, supplier assurance or regulatory alignment.

### Checkpoints

**Checkpoint 1:** Which of these can be third-party certified: ISO 31000, ISO 28000:2022, ISO/TS 22318, ISO 22301:2019?

*Answer:* ISO 28000:2022 and ISO 22301:2019. ISO 31000 and ISO/TS 22318 are guidance documents.

**Checkpoint 2:** Aster holds 6 days of coverage and the best-case supplier recovery is 14 days. What is the shortfall, and name two levers that could remove it?

*Answer:* $S = \max(0, 14 - 6) = 8$ days. Levers include increasing buffer stock, qualifying an alternate source with a shorter ramp-up, or financing recovery at the supplier.

**Checkpoint 3:** Why can a Tier 1 supplier's ISO 28000 certificate still leave Aster exposed?

*Answer:* The certificate covers only the stated scope and does not cover the supplier's own sub-tiers or excluded sites. It also attests to a management system, not to the absence of incidents.

**Conclusion**

The ISO standards for supply chain security, risk and continuity form a layered system. ISO 31000 provides the common risk process. ISO 28000 and ISO 28001 address deliberate threats. ISO 22301 and ISO/TS 22318 address continuity of supply and service. ISO/IEC 27001 and 27036 address information and ICT supply chain security. Certification applies to defined scopes, so reaching deep tiers depends on supplier requirements, visibility and monitoring.

**Related Topics**

- ISO 31000 revision tracking and implications for supply chain risk registers
- ISO 22301 revision project and transition planning
- Business impact analysis for supplier and logistics dependencies
- Authorized Economic Operator and C-TPAT programme criteria
- Supplier risk segmentation and tier mapping methods
- ISO/IEC 27036 and software bill of materials practice
- Crisis management and incident command in disrupted supply chains
- Integrated management system audits across ISO 28000, ISO 22301 and ISO/IEC 27001
- Supplier contracts: flow-down clauses, audit rights and exit plans
- Climate risk integration in supply chain continuity planning