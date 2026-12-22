## Supplier Audits and Process Assessments


### Overview and Scope

A **supplier audit** is a systematic, independent, and documented process for obtaining objective evidence about a supplier and evaluating it against defined criteria (a standard, a contract, a customer requirement, or a specification). A **process assessment** is a structured evaluation of how capable and effective a specific process is (for example welding, software development, or production control), usually scored against a reference model such as VDA 6.3, a CQI special-process guideline, or Automotive SPICE.

In a **tiered supply chain**, an OEM or brand owner buys from Tier 1 suppliers (modules and systems), who buy from Tier 2 suppliers (components and subassemblies), who buy from Tier 3 suppliers (materials and basic parts). The OEM is accountable to regulators and end customers for the whole chain but has a contract only with Tier 1. Audit and assessment programs are the main instrument for gaining confidence in processes the OEM cannot observe directly. They also check that each tier is managing the tier beneath it.

This topic covers:

- Audit types, standards, and terminology
- Risk-based program design and sub-tier coverage
- The audit lifecycle and evidence techniques
- Scored process assessments (VDA 6.3 style)
- Capability and measurement-system verification
- Findings, corrective action, and supplier status management
- Remote audits, audit integrity, and social and cyber assessments
- Metrics, cost, data models, governance, and failure modes

**Key Points**

- An audit samples evidence at a point in time. It gives confidence about system and process effectiveness, not a guarantee about every part shipped.
- Audit frequency and depth should follow risk, meaning criticality, complexity, performance history, and sub-tier dependence, not a uniform calendar.
- Auditing only Tier 1 leaves a blind spot. The stronger approach audits the *supplier's management of its own suppliers* and verifies that process end to end.
- A finding has value only if it ends in verified, effective corrective action and a feedback into supplier status and sourcing decisions.
- Standards, clause numbers, thresholds, and deadlines vary by industry, customer, and edition. Confirm current requirements before applying any summary here.

### Core Terminology

| Term | Definition |
| --- | --- |
| First-party audit | An internal audit of an organization's own system or process. |
| Second-party audit | An audit by a customer of its supplier, typically the main tool for supplier surveillance. |
| Third-party audit | An audit by an independent body, such as a certification body auditing against ISO 9001 or IATF 16949. |
| Audit criteria | The set of requirements an audit is measured against (standard clauses, contract terms, customer-specific requirements, drawings). |
| Audit evidence | Records, statements of fact, or other verifiable information relevant to the criteria. |
| Finding | The result of evaluating evidence against criteria. It can be conformity, nonconformity, observation, or opportunity for improvement. |
| Major nonconformity | A failure that undermines the system's ability to achieve intended results, or a systematic or safety-relevant failure to meet requirements. Definitions vary by program. |
| Minor nonconformity | An isolated or low-impact failure that does not undermine overall system effectiveness. |
| Observation / OFI | A comment or improvement opportunity that is not a nonconformity. |
| System audit | An audit of the management system (for example a quality management system against ISO 9001). |
| Process audit | An audit of a specific process's inputs, controls, outputs, and performance, often following product flow. |
| Product audit | An inspection or test of finished or in-process product against specification, independent of routine inspection. |
| Layered process audit (LPA) | Frequent, short, standardized audits of process controls performed by several management layers. |
| Tracer / trace-through | An audit technique that follows one part, order, or lot through the process and its records. |
| Process element | A group of audit questions covering one process area (for example "supplier management"). |
| Degree of fulfilment | The percentage of available points achieved in a scored assessment. |
| Special process | A process whose output cannot be fully verified by later inspection (heat treatment, plating, welding, NDT, soldering). |
| SCAR | Supplier Corrective Action Request, a formal request that a supplier investigate and correct a nonconformity. |
| 8D | Eight-discipline problem-solving method: team, problem description, containment, root cause, corrective action, implementation, prevention, recognition. |
| CAPA | Corrective and preventive action: action to remove the cause of a nonconformity and prevent recurrence. |
| PPAP / APQP | Production Part Approval Process and Advanced Product Quality Planning, automotive methods for demonstrating that a supplier's process can make conforming parts. |
| FMEA / Control Plan | Failure Mode and Effects Analysis (structured risk analysis of a design or process) and the document that specifies the controls for each process step. |
| Controlled shipping | A containment status in which a supplier adds extra inspection (often by an independent party) on shipments until exit criteria are met. |
| New business hold | A sourcing restriction preventing award of new business to a supplier until performance recovers. |
| Directed-buy | A source specified by the customer for the supplier's own purchases. |
| Right-to-audit clause | A contract term granting the customer (and sometimes regulators) access to the supplier's, and possibly sub-tier suppliers', facilities and records. |

### Audit and Assessment Taxonomy

| Dimension | Types | Typical purpose |
| --- | --- | --- |
| By relationship | First-party, second-party, third-party | Internal control, customer confidence, independent certification |
| By object | System, process, product, special process | Management system effectiveness, process capability, output conformity |
| By purpose | Pre-award qualification, periodic surveillance, for-cause, change-triggered, verification (follow-up), re-qualification | Entry gate, monitoring, escalation response, process or site change, finding closure |
| By domain | Quality, environment and safety, social compliance, information security, financial, business continuity, regulatory (GMP, food safety) | Cover all supplier risk categories |
| By mode | On-site, remote, hybrid, announced, unannounced | Cost, access, and integrity trade-offs |
| By scoring | Pass/fail, scored (percentage), maturity level (capability levels) | Comparability, trend tracking, decision rules |

### Standards and Reference Frameworks

This table is orientation only. Editions, clause numbers, and effective dates change over time.

| Framework | Relevance to supplier audits and assessments |
| --- | --- |
| ISO 19011:2018 | Guidance on auditing management systems: audit principles, program management, audit conduct, auditor competence. |
| ISO 9001:2015, clause 8.4 | Control of externally provided processes, products, and services. The type and extent of control depends on the impact on conformity. It requires criteria for evaluation, selection, monitoring, and re-evaluation. |
| IATF 16949:2016 | Automotive. Includes supplier QMS development, supplier monitoring, second-party audits (clause 8.4.2.4.1), internal QMS, manufacturing process, and product audits (clauses 9.2.2 to 9.2.4), and treatment of customer-directed sources (clause 8.4.1.3) [clause numbering per the 2016 edition]. |
| VDA 6.3 / 6.1 / 6.5 | German automotive process audit, QM system audit, and product audit guidelines. VDA 6.3 is the best-known scored process audit method [Unverified: confirm the current edition]. |
| AIAG CQI-19 | Sub-tier supplier management process guideline: how a supplier should select, develop, and monitor its own suppliers. |
| AIAG CQI-9, 11, 12, 15, 17, 23, 27 | Special-process assessments: heat treat, plating, coating, welding, soldering, molding, casting. |
| AS9100D and AS9101 | Aerospace QMS requirements (including supplier control and flow-down) and the audit rules for certification. Nadcap provides special-process accreditation. The IAQG OASIS database holds certification data. |
| ISO 13485:2016, clause 7.4 | Medical device purchasing and supplier evaluation. The US FDA Quality Management System Regulation (21 CFR Part 820) incorporates ISO 13485 by reference [Unverified: confirm current effective date and requirements]. |
| GMP and pharma (EudraLex Vol. 4 Chapter 7, ICH Q7, ICH Q10) | Supplier qualification and oversight of outsourced activities, including audits of API and excipient suppliers. |
| Food safety (GFSI-benchmarked schemes such as BRCGS, SQF, FSSC 22000; US FSMA Foreign Supplier Verification Programs) | Supplier approval and verification programs, including audits when hazards warrant. |
| Automotive SPICE (based on ISO/IEC 33020 capability levels) | Process assessment of system and software development, scored by capability level 0 to 5. |
| ISO/IEC 27001, TISAX | Information security assessment of suppliers handling sensitive data. |
| SA8000, SMETA (Sedex), RBA VAP, ISO 14001, ISO 45001 | Social, environmental, and occupational health and safety audit frameworks. |
| Supply chain due diligence laws (for example the German Supply Chain Due Diligence Act and the EU Corporate Sustainability Due Diligence Directive) | Obligations to identify and manage human-rights and environmental risk in supply chains. Scope and timelines have been subject to change [Unverified: confirm current status]. |
| ISO/IEC 17021-1 and IAF mandatory documents | Rules for accredited certification bodies. IAF MD 4 covers use of information and communication technology in audits [Unverified: confirm current edition]. |

**Certificates are not a substitute for audits.** A supplier's ISO 9001 or IATF 16949 certificate shows that an accredited body found the system conforming within a defined scope at a point in time. A buyer should still check the certificate's scope, site, validity, and accreditation, and decide whether the buyer's specific risks require an additional second-party audit.

### Risk-Based Audit Program Design

#### Supplier Segmentation

A common approach computes a weighted risk score from factors rated on a 1 to 5 scale:

$$R_s=\sum_{i=1}^{k}w_i\,x_i,\qquad \sum_{i=1}^{k}w_i=1$$

where $x_i$ is the rating of factor $i$ and $w_i$ is its weight. Typical factors:

- Part or material criticality (safety, regulatory, function)
- Process complexity and use of special processes
- Quality performance (PPM, escapes, complaints)
- Delivery and financial stability
- Geographic and geopolitical exposure
- Dependence on critical sub-tier suppliers
- Single-source or tooling-dependent status

**Example**

| Factor | Rating $x_i$ | Weight $w_i$ | Contribution |
| --- | --- | --- | --- |
| Part criticality | 5 | 0.30 | 1.50 |
| Process complexity | 4 | 0.20 | 0.80 |
| Quality performance | 3 | 0.25 | 0.75 |
| Financial / geographic risk | 2 | 0.10 | 0.20 |
| Sub-tier dependence | 4 | 0.15 | 0.60 |
| **Total** |  | 1.00 | **3.85** |

A score of 3.85 falls in the *High* band of the illustrative mapping below. Weights and bands are program choices, not standards.

| Risk band | Score $R_s$ | Illustrative program |
| --- | --- | --- |
| Critical | 4.0 or higher | Annual on-site process audit, product audit, LPA review, sub-tier audit sampling |
| High | 3.0 to below 4.0 | On-site process audit every 12 to 24 months, remote surveillance between |
| Medium | 2.0 to below 3.0 | On-site audit every 24 to 36 months, questionnaire and certificate review between |
| Low | Below 2.0 | Self-assessment questionnaire, certificate verification, for-cause audits only |

**Override rules** should force a minimum band regardless of score. Examples: any supplier of a safety-related characteristic is at least High, and any sole-source special process supplier is at least High.

**Dynamic adjustment**:

- Reduce intensity after consecutive strong audits combined with sustained low PPM.
- Increase intensity after an escape, a major finding, or a change in ownership, site, or key process.

#### Triggers for Out-of-Cycle Audits

- Customer or field quality escape traced to the supplier
- Failure of containment or repeated SCAR failures
- Significant process, site, tooling, or sub-tier change
- Management change, acquisition, or financial distress indicators
- Capacity ramp-up for a new program
- Regulatory notice, safety event, or credible allegation of misconduct
- Certification suspension or withdrawal

#### Who Audits Whom in a Tiered Chain

| Pattern | Description | Strengths | Weaknesses |
| --- | --- | --- | --- |
| Direct audit | The OEM audits critical sub-tier suppliers directly. | Strong visibility, direct leverage | Resource-heavy, needs contractual access, can blur Tier 1 accountability |
| Cascade | The OEM audits Tier 1, and each tier audits the tier below, with the OEM auditing the supplier management process. | Scales across many suppliers, keeps accountability with the contracting party | Quality varies by tier, results may be filtered or delayed |
| Delegated or third-party | An accredited or contracted independent party audits on behalf of the buyer. | Local presence, consistent method, cost reduction | Auditor competence and independence need oversight |
| Collaborative / shared | Multiple customers share one audit through an industry program. | Reduces audit fatigue and cost | Scope may not cover buyer-specific risks, antitrust and confidentiality care is needed |

Where a customer directs the supplier to a specific source, IATF 16949 treats that source as within the supplier's supplier-control obligations unless the contract states otherwise. Contracts should state which party is responsible.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 470" width="100%" role="img" aria-label="Multi-tier supplier audit cascade">
<title>Multi-Tier Supplier Audit Cascade (svg_diagram)</title>
<rect x="0" y="0" width="820" height="470" fill="#ffffff" />
<text x="410" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Multi-Tier Supplier Audit Cascade (svg_diagram)</text>
<rect x="230" y="50" width="260" height="56" rx="8" fill="#fde8e8" stroke="#8a1f1f" stroke-width="1.5" />
<text x="360" y="73" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">OEM / Brand owner</text>
<text x="360" y="92" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Accountable to customers and regulators</text>
<rect x="230" y="150" width="260" height="56" rx="8" fill="#fff4e0" stroke="#9a5b00" stroke-width="1.5" />
<text x="360" y="173" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Tier 1</text>
<text x="360" y="192" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Modules and systems</text>
<rect x="230" y="250" width="260" height="56" rx="8" fill="#e6f4ea" stroke="#1e6b34" stroke-width="1.5" />
<text x="360" y="273" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Tier 2</text>
<text x="360" y="292" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Components and subassemblies</text>
<rect x="230" y="350" width="260" height="56" rx="8" fill="#e8f0fe" stroke="#1a3d7c" stroke-width="1.5" />
<text x="360" y="373" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Tier 3</text>
<text x="360" y="392" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Materials and basic parts</text>
<line x1="430" y1="108" x2="430" y2="148" stroke="#333333" stroke-width="1.5" marker-end="url(#ah)" />
<line x1="290" y1="148" x2="290" y2="108" stroke="#333333" stroke-width="1.5" marker-end="url(#ah)" />
<text x="442" y="132" text-anchor="start" font-family="Arial, sans-serif" font-size="12" fill="#111111">OEM audits Tier 1</text>
<text x="278" y="132" text-anchor="end" font-family="Arial, sans-serif" font-size="12" fill="#111111">Findings and 8D evidence</text>
<line x1="430" y1="208" x2="430" y2="248" stroke="#333333" stroke-width="1.5" marker-end="url(#ah)" />
<line x1="290" y1="248" x2="290" y2="208" stroke="#333333" stroke-width="1.5" marker-end="url(#ah)" />
<text x="442" y="232" text-anchor="start" font-family="Arial, sans-serif" font-size="12" fill="#111111">Tier 1 audits Tier 2</text>
<text x="278" y="232" text-anchor="end" font-family="Arial, sans-serif" font-size="12" fill="#111111">Findings and 8D evidence</text>
<line x1="430" y1="308" x2="430" y2="348" stroke="#333333" stroke-width="1.5" marker-end="url(#ah)" />
<line x1="290" y1="348" x2="290" y2="308" stroke="#333333" stroke-width="1.5" marker-end="url(#ah)" />
<text x="442" y="332" text-anchor="start" font-family="Arial, sans-serif" font-size="12" fill="#111111">Tier 2 audits Tier 3</text>
<text x="278" y="332" text-anchor="end" font-family="Arial, sans-serif" font-size="12" fill="#111111">Findings and 8D evidence</text>
<rect x="610" y="150" width="190" height="256" rx="8" fill="#f1e8fb" stroke="#58308a" stroke-width="1.5" />
<text x="705" y="240" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Third-party</text>
<text x="705" y="258" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">certification body</text>
<text x="705" y="282" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">ISO 9001, IATF 16949,</text>
<text x="705" y="298" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">AS9100, ISO 13485,</text>
<text x="705" y="314" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">GFSI schemes, etc.</text>
<line x1="490" y1="178" x2="610" y2="178" stroke="#58308a" stroke-width="1.5" stroke-dasharray="6,4" />
<line x1="490" y1="278" x2="610" y2="278" stroke="#58308a" stroke-width="1.5" stroke-dasharray="6,4" />
<line x1="490" y1="378" x2="610" y2="378" stroke="#58308a" stroke-width="1.5" stroke-dasharray="6,4" />
<text x="410" y="440" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Solid arrows: second-party audits and requirement flow-down (down); findings and corrective-action evidence (up).</text>
<text x="410" y="458" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Dashed lines: independent third-party certification of each tier's quality management system.</text>
</svg>

#### Identifying Critical Sub-Tier Suppliers

Sub-tier suppliers deserve direct attention, or verified Tier 1 oversight, when any of these apply:

- They produce or treat a safety-relevant or regulated characteristic.
- They are a sole or single source, or hold unique tooling or qualification.
- They run a special process.
- Their material is subject to restricted-substance or conflict-mineral rules.
- Their lead time or replacement time is long.
- They sit in a region with elevated disruption or compliance risk.

Supplier mapping to the depth of these critical nodes is a prerequisite. A program cannot audit or oversee a supplier it does not know about.

### Audit Lifecycle

The lifecycle below follows the structure of ISO 19011:2018 (initiating, preparing, conducting, reporting, completing, follow-up), extended with corrective-action verification.

```mermaid
flowchart TD
    A["Audit program: risk-based selection and scheduling"] --> B["Initiate: objectives, scope, criteria, audit team"]
    B --> C["Contact supplier: access, dates, confidentiality"]
    C --> D["Prepare: data package review, checklist, audit plan"]
    D --> E["Opening meeting"]
    E --> F["Collect evidence: process walk, tracer, interviews, records"]
    F --> G["Evaluate evidence against criteria and draft findings"]
    G --> H["Closing meeting: present findings and classification"]
    H --> I["Audit report issued"]
    I --> J{"Findings requiring action?"}
    J -- "No" --> K["Update supplier record and close audit"]
    J -- "Yes" --> L["Supplier containment and corrective action plan"]
    L --> M["Review plan and verify implementation"]
    M --> N{"Effective?"}
    N -- "Yes" --> K
    N -- "No" --> O["Escalate: re-audit, status change, or sourcing action"]
    O --> L
    K --> P["Feed results into risk rating, scorecard, and next cycle"]
    P --> A
```

| Phase | Key activities | Outputs |
| --- | --- | --- |
| 1. Program management | Risk segmentation, annual plan, resourcing, auditor pool, program metrics | Audit schedule, budget, competence records |
| 2. Initiation | Define objectives, scope (sites, processes, products), criteria, team, and mode (on-site, remote, hybrid) | Audit mandate |
| 3. Preparation | Review prior reports, open SCARs, PPM and delivery data, change notices, certificates, process flow, control plans, FMEAs. Build the checklist and audit plan. | Audit plan, tailored checklist |
| 4. Conduct | Opening meeting, process walk, tracer, interviews, record sampling, evidence evaluation | Evidence log, draft findings |
| 5. Reporting | Closing meeting, report with classified findings and conclusion | Audit report |
| 6. Corrective action | Containment, root cause, corrective action plan, implementation | Supplier response and evidence |
| 7. Verification | Review evidence, on-site or remote verification, effectiveness check | Closed findings or escalation |
| 8. Learning | Update risk score, scorecard, audit method, and checklists | Program improvement |

#### Audit Principles (ISO 19011)

Integrity, fair presentation, due professional care, confidentiality, independence, an evidence-based approach, and a risk-based approach. In second-party audits, independence is partly achieved by using auditors who are not responsible for the commercial relationship or the audited activity.

### Preparing the Audit

#### Pre-Audit Data Package

| Source | What it reveals |
| --- | --- |
| Supplier scorecard (PPM, delivery, responsiveness) | Performance trends and which processes to probe |
| Open and closed SCARs | Recurring causes, weak corrective-action discipline |
| Prior audit reports | Unresolved findings, areas of weakness |
| Process flow diagram, control plan, FMEA | Where critical characteristics are controlled |
| PPAP or initial sample records | Basis of process approval |
| Change notifications | Recent process, tooling, or sub-tier changes that may be unvalidated |
| Certificates and scope statements | Third-party coverage and gaps |
| Customer complaint and field data | Escapes that internal controls failed to catch |
| Sub-tier list and risk ratings | Dependence on critical lower-tier suppliers |

#### Audit Plan Contents

- Objectives, scope, criteria, and reference documents
- Audit team and roles, including technical experts
- Dates, times, locations, and process sequence
- Sampling approach, such as which parts, orders, or lots to trace
- Confidentiality, safety, and access arrangements
- Logistics for remote components and evidence sharing
- Report format and distribution

#### Illustrative Two-Day Process Audit Agenda

| Time | Day 1 | Day 2 |
| --- | --- | --- |
| Morning | Opening meeting, plant walk, tracer of one critical part from receiving through shipping | Management processes: planning, change management, supplier management, customer feedback |
| Midday | Control plan, FMEA, and measurement system review at selected stations | Record sampling: calibration, training, nonconforming product, maintenance |
| Afternoon | Interviews with operators and supervisors, layered process audit review, product audit | Evaluation, scoring, closing meeting |

Duration depends on site size, number of processes, and audit scope. One to three days per audited process area is a common planning range [Inference: no universal standard for second-party audit duration].

### Conducting the Audit

#### Evidence-Gathering Techniques

| Technique | Use | Notes |
| --- | --- | --- |
| Process walk (*gemba*) | Observe actual practice against documented procedure | Compare what is written, what is said, and what is done |
| Tracer | Follow one part, order, or lot end to end, including records | Reveals broken traceability and undocumented rework |
| Interview | Test understanding of controls, escalation, and authority | Ask open questions and interview more than one layer |
| Record sampling | Verify evidence of control (inspection records, calibration, training, SPC charts) | Use a documented sampling logic |
| Observation of measurement | Watch an inspector perform a check | Reveals technique errors that records hide |
| Product audit | Independently inspect finished or in-process product | Tests whether the process output meets specification |
| Data triangulation | Cross-check records against another source (shipping, complaints, maintenance logs) | Detects inconsistent or fabricated records |
| Horizontal vs. vertical audit | Compare one requirement across several processes, or follow one process in depth | Combine both for coverage |

#### Sampling Limits

Audit sampling is usually small. For a process with nonconformance proportion $p$, the probability that a random sample of $n$ records contains at least one nonconformance is:

$$P_d=1-(1-p)^n$$

The sample size needed for confidence $C$ of seeing at least one nonconformance is:

$$n\ge\frac{\ln(1-C)}{\ln(1-p)}$$

**Example**

If 5% of records are nonconforming ($p=0.05$):

| Sample size $n$ | Probability of at least one hit |
| --- | --- |
| 5 | 22.6% |
| 10 | 40.1% |
| 30 | 78.5% |
| 59 | 95.1% |

At 95% confidence, $n\ge\ln(0.05)/\ln(0.95)\approx58.4$, so 59 records. Typical audit samples of 5 to 10 records have low power to detect a 5% problem. This is why auditors target samples on risk (recent changes, shift boundaries, high-risk characteristics) and why audit conclusions should say "no evidence of nonconformity was found in the sample" rather than "the process is conforming." The formula assumes random, independent sampling. Real audit sampling is often judgment-based.

#### Opening and Closing Meetings

- **Opening:** confirm scope, criteria, plan, confidentiality, safety, escalation contacts, and how findings will be classified.
- **Closing:** present findings with evidence, confirm factual accuracy, explain classification and response expectations. Disagreements about facts should be resolved before the report. Disagreements about interpretation are documented.

### Scored Process Assessment (VDA 6.3 Style)

Scored process audits convert qualitative evidence into a comparable percentage. The VDA 6.3 method is a widely used example. The details below are simplified. Confirm exact rules, scoring, and downgrade thresholds in the current edition [Unverified].

#### Process Elements

| Element | Focus |
| --- | --- |
| P1 | Potential analysis (supplier selection and capability screening) |
| P2 | Project management |
| P3 | Planning of product and process development |
| P4 | Realization of product and process development (including validation and release) |
| P5 | Supplier management |
| P6 | Process analysis and production (the audit of the manufacturing process itself, step by step) |
| P7 | Customer care, customer satisfaction, and service |

Each element contains questions. Each question is scored, typically 10 (fully met), 8 (largely met), 4 (partly met), or 0 (not met).

#### Scoring Formulas

The degree of fulfilment of an element with $m$ scored questions and points $q_j$ is:

$$E_P=\frac{\sum_{j=1}^{m}q_j}{10\,m}\times100\%$$

The overall degree of fulfilment over $N$ audited elements is the average:

$$E_G=\frac{1}{N}\sum_{i=1}^{N}E_{P,i}$$

#### Classification and Downgrade Logic (Illustrative)

| Classification | Typical meaning | Typical $E_G$ range |
| --- | --- | --- |
| A | Quality-capable | 90% or higher |
| B | Conditionally quality-capable | 80% to below 90% |
| C | Not quality-capable | Below 80% |

Downgrade rules prevent a strong average from hiding a weak area. For example, an element below a threshold (often 80%) can cap the overall rating at B, a lower threshold (often 60%) can cap it at C, and a failed knock-out ("star") question can trigger a downgrade [Unverified: confirm thresholds in the applicable edition].

**Example**

```python
scores = {
    "P2 Project management":      [10, 8, 10, 4, 10],
    "P3 Planning":                [10, 10, 8, 8],
    "P4 Realization":             [8, 4, 8, 10, 8, 4],
    "P5 Supplier management":     [10, 8, 10, 10, 8, 10, 8],
    "P6 Production process":      [8, 8, 10, 4, 4, 8, 8, 10, 8],
    "P7 Customer care":           [10, 10, 8, 8, 10],
}

def degree(points):
    return 100 * sum(points) / (10 * len(points))

degrees = {name: degree(pts) for name, pts in scores.items()}
overall = sum(degrees.values()) / len(degrees)

grade = "A" if overall >= 90 else "B" if overall >= 80 else "C"
if any(d < 60 for d in degrees.values()):
    grade = "C"
elif any(d < 80 for d in degrees.values()) and grade == "A":
    grade = "B"

for name, d in degrees.items():
    print(f"{name}: {d:.2f}%")
print(f"Overall degree of fulfilment: {overall:.2f}%")
print("Classification:", grade)
```

**Output**



```
P2 Project management: 84.00%
P3 Planning: 90.00%
P4 Realization: 70.00%
P5 Supplier management: 91.43%
P6 Production process: 75.56%
P7 Customer care: 92.00%
Overall degree of fulfilment: 83.83%
Classification: B
```

The supplier earns B overall. Two elements (P4 at 70% and P6 at 75.56%) fall below 80%, so the supplier needs corrective action in realization and production even though the average looks acceptable. A weak P5 score would signal poor management of the supplier's own suppliers, which is the central concern for tier-to-tier quality.

#### Maturity-Level Assessments

Process assessments for software and system development typically score each process on a capability scale rather than a percentage. Automotive SPICE, based on ISO/IEC 33020, uses levels:

| Level | Name | Meaning |
| --- | --- | --- |
| 0 | Incomplete | Process not implemented or fails to achieve its purpose |
| 1 | Performed | Purpose achieved, but not managed |
| 2 | Managed | Planned, monitored, and work products controlled |
| 3 | Established | Defined standard process, tailored for use |
| 4 | Predictable | Quantitatively managed with measured performance |
| 5 | Innovating | Continuously improved against business goals |

Customers typically specify a minimum level for defined processes (commonly level 2 or 3), and assessors must hold appropriate competence.

### Process Audit Content: What to Verify

| Process area | What the auditor verifies | Typical evidence |
| --- | --- | --- |
| Contract review and requirements flow-down | Customer specifications, special characteristics, and regulatory requirements are captured and passed to production and sub-tiers | Contract review records, drawings, special-characteristic lists |
| Planning and risk analysis | FMEA and control plan are current, linked, and updated after failures | FMEA, control plan, change history |
| Incoming material control | Supplier approval, certificates of conformity, inspection plans, skip-lot rules, quarantine | Receiving records, CoC files, inspection data |
| Process control | Parameters are defined, monitored, and out-of-control actions occur | SPC charts, set-up sheets, parameter logs |
| Measurement systems | Gauges are calibrated, and measurement system analysis is done for critical characteristics | Calibration records, MSA studies |
| Error-proofing | Poka-yoke devices exist for critical failure modes and are verified | Verification logs, challenge-part checks |
| Nonconforming product | Segregation, identification, disposition, rework control | Nonconformance records, red-tag area, rework instructions |
| Traceability | Lot and serial genealogy from sub-tier input to shipped product | Traceability test (tracer) |
| Maintenance and tooling | Preventive maintenance, tooling life tracking, spare parts | Maintenance plans and logs |
| Handling, storage, packaging | Protection from damage, contamination, mix-up, FIFO/FEFO | Warehouse observation, packaging specifications |
| Change management | Process, tool, material, and sub-tier changes are assessed, validated, and notified | Change records, customer notifications |
| Training and competence | Qualified operators, skills matrix, special-process qualifications | Training records, qualification certificates |
| Escalation and problem solving | Defects trigger containment, root cause analysis, and corrective action | 8D reports, countermeasure verification |
| Layered process audits | Frequent audits of high-risk controls with management participation | LPA schedule, findings, closure |
| Contingency planning | Backup capacity, safety stock, disaster recovery | Business continuity plans, tests |
| Supplier management | Sub-tier selection, monitoring, audits, development | Sub-tier list, audit reports, scorecards |

#### Process Capability Verification

Auditors often verify capability studies behind approved or ongoing production. For a characteristic with specification limits LSL and USL, process mean $\mu$, and standard deviation $\sigma$:

$$C_p=\frac{USL-LSL}{6\sigma},\qquad C_{pk}=\min\left(\frac{USL-\mu}{3\sigma},\;\frac{\mu-LSL}{3\sigma}\right)$$

**Example**

With $LSL=9.70$, $USL=10.30$, $\mu=10.05$, and $\sigma=0.06$:

$$C_p=\frac{0.60}{0.36}=1.67,\qquad C_{pk}=\min\left(\frac{0.25}{0.18},\frac{0.35}{0.18}\right)=\min(1.39,\,1.94)=1.39$$

The process is capable but off-center. If the data are stable and normal, the nearest limit sits about 4.17 standard deviations from the mean, which implies roughly 15 to 16 nonconforming parts per million. Many automotive customers require an initial performance index of 1.67 or higher and an ongoing capability index of 1.33 or higher for special characteristics [customer-specific; confirm the applicable requirement]. Auditors should also check whether the data came from a stable process (control chart), a sufficient sample, a validated measurement system, and the right distribution model. A high index from unstable or non-representative data is not meaningful.

#### Measurement System Acceptance

For gauge repeatability and reproducibility (GRR), a common guideline expresses the measurement variation as a percentage of tolerance or total variation. Below 10% is generally acceptable, 10% to 30% may be conditionally acceptable depending on application and cost, and above 30% is generally unacceptable, with a number of distinct categories of at least 5 [AIAG MSA guideline; confirm the applicable edition and customer rule].

### Product Audits and Layered Process Audits

#### Product Audit

A product audit independently checks a sample of finished (or in-process) product against all specified requirements, including functional, dimensional, appearance, labeling, and packaging, using inspection equipment independent of the production line. It provides a view of the *output* that complements the process audit's view of *controls*. Findings feed containment, then process correction.

#### Layered Process Audits (LPA)

An LPA program uses short, frequent audits by multiple management layers to confirm that high-risk process controls are in place and followed.

| Layer | Typical auditor | Typical frequency (illustrative) |
| --- | --- | --- |
| 1 | Line leader or team leader | Daily or every shift |
| 2 | Supervisor or area manager | Weekly |
| 3 | Department manager or quality manager | Monthly |
| 4 | Plant manager or executive | Quarterly |

Checklists focus on controls tied to past failures and critical characteristics. A second-party auditor can evaluate the supplier's LPA program by checking schedules, completion, finding closure, and whether findings drive changes. LPAs lose value when they become a paperwork exercise, so the audit should observe an LPA being performed and check whether the questions are updated after escapes.

### Special-Process and Specialized Assessments

| Assessment | Scope | Notes |
| --- | --- | --- |
| Special-process guidelines (CQI-9, 11, 12, 15, 17, 23, 27) | Heat treat, plating, coating, welding, soldering, molding, casting | Include job audits, system assessments, and process tables, with technical expert auditors |
| Nadcap | Aerospace special processes accreditation | Run by an industry program with defined checklists and auditor qualification |
| NDT and metallurgical labs | Test method validity, personnel qualification, equipment calibration | Verify accreditation scope and test method coverage |
| Software and system development (Automotive SPICE) | Requirements, design, verification, change control | Needs trained assessors and agreed assessment scope |
| Information security (ISO/IEC 27001, TISAX) | Data protection, access control, incident response | Scope should match data classification handled by the supplier |
| Environmental, health, and safety | Permits, waste handling, emissions, worker safety | Usually separate competence from quality auditing |
| Social compliance (SA8000, SMETA, RBA VAP) | Labor rights, working hours, wages, health and safety | See the limitations in the integrity section below |
| Financial and business continuity | Solvency indicators, capacity, disaster recovery | Mostly document-based, with site checks for continuity |
| GMP / food safety | Hygiene, contamination control, allergen control, validated processes | Regulated, and regulators may rely on or require specific audit schemes |

### Auditing the Supplier's Own Supplier Management

In a tiered chain, one of the most valuable audit targets is **how Tier N manages Tier N+1**. A Tier 1 with weak sub-tier control transfers unmanaged risk to the OEM. AIAG CQI-19 is a reference guideline for this process.

| Area | What to verify | Evidence |
| --- | --- | --- |
| Sub-tier inventory and criticality | All sub-tier suppliers of critical items are known, classified, and risk-rated | Supplier list, risk assessment method and results |
| Selection and approval | Defined criteria, qualification audits, approved supplier list controlled | Approval records, audit reports |
| Requirement flow-down | Drawings, specifications, special characteristics, quality agreement, regulatory and material restrictions are passed on | Purchase order terms, quality agreements |
| Incoming controls | Inspection rules proportional to risk, certificates validated | Inspection plans, incoming data |
| Sub-tier performance monitoring | PPM, delivery, responsiveness, and SCAR closure tracked and acted on | Scorecards, review minutes |
| Sub-tier audit program | Plan versus actual, competence of auditors, finding closure | Audit schedule, sample reports |
| Change control | Sub-tier changes require notification and re-approval | Change notices, requalification records |
| Traceability | Lot genealogy extends to sub-tier lot codes | Traceability test |
| Contingency | Second sources, safety stock, tooling ownership and access | Contingency plans |
| Sub-tier development | Support toward ISO 9001 or equivalent, and development plans where gaps exist | Development plans, certification progress |
| Escalation and status management | Defined rules for conditional status, controlled shipping, and disqualification | Procedures, examples |

**Techniques that test the quality of oversight**

- **Audit the audit:** select two or three sub-tier audit reports from the supplier. Check that findings are specific and evidence-based, corrective actions were verified, and repeat issues triggered escalation.
- **Trace backward:** start from a recent incoming or field defect and follow how the supplier traced it to the sub-tier, contained it, and obtained corrective action.
- **Joint or witnessed audit:** observe the supplier auditing a sub-tier to evaluate auditor competence and method.
- **Compare the supplier's sub-tier list to the customer's own mapping** to find undisclosed or changed sources.

#### Contractual Flow-Down for Audit Access

| Clause | Purpose |
| --- | --- |
| Right of access to the supplier's facilities and records, with notice terms | Enables second-party audit |
| Extension of access to sub-tier suppliers, directly or through the supplier | Enables sub-tier audit when risk warrants |
| Requirement to flow down quality, regulatory, and audit access terms to sub-tiers | Prevents a break in the chain |
| Notification of sub-tier changes (source, site, process) | Keeps risk mapping current |
| Regulator access clauses | Needed in regulated industries |
| Response times for corrective action and audit follow-up | Sets enforceable expectations |
| Confidentiality and data-use rules for audit evidence | Protects intellectual property and supplier trade secrets |
| Cost allocation for for-cause audits and re-audits | Reduces dispute |

**Confidentiality-preserving sharing:** suppliers may not want to reveal their own sub-tier names, formulations, or pricing. Workable approaches include need-to-know access, redaction of commercially sensitive fields, neutral third-party auditors bound by NDA, and summary-level reports that confirm conformity without exposing proprietary details. Information sharing among competing customers, as in shared audit programs, raises antitrust and data-protection questions that should be reviewed by counsel.

### Findings, Corrective Action, and Escalation

#### Writing a Finding

A well-formed finding has three parts: the requirement, the evidence, and the gap. It is factual and verifiable, and it does not assign blame or prescribe the solution.

**Example**

- **Requirement:** The customer control plan CP-2210 (revision C) requires 100% torque verification at station 40 with recorded results.
- **Evidence:** In the shift B torque log reviewed on 12 October, 14 of 212 units (6.6%) had no recorded verification. The operator stated that verification is skipped when the line is behind schedule.
- **Nonconformity:** The mandated 100% verification was not performed on all units.
- **Classification:** Major, because a control for a special characteristic is not consistently applied.

#### Classification and Response Expectations (Illustrative)

| Classification | Definition | Typical response (set by contract) |
| --- | --- | --- |
| Major | System or process failure affecting product conformity, a safety or regulatory characteristic, or a systematic or repeated lapse | Containment within about 24 hours, root cause and plan within about 10 to 15 working days, implementation verified within about 30 to 60 days |
| Minor | Isolated or lower-impact lapse | Plan within about 30 days, closure within about 60 to 90 days |
| Observation / OFI | Improvement opportunity or potential risk | No mandatory response, tracked for next audit |

#### Corrective Action Quality

Assess supplier responses for:

- **Containment:** have suspect product and the potentially affected lots been identified and controlled? The affected scope often includes shipped product and work in progress.
- **Root cause:** does the analysis reach a systemic cause (why the process allowed the failure, and why detection failed) rather than stopping at operator error?
- **Corrective action:** does the action eliminate the cause, and is it supported by evidence?
- **Systemic extension:** are similar processes, lines, and sites checked for the same weakness?
- **Verification of effectiveness:** is there a defined measure and observation period, for example no recurrence over a defined volume or time?

#### Supplier Status Model

```mermaid
stateDiagram-v2
    [*] --> PreAward
    PreAward --> Approved: Assessment passed
    PreAward --> Rejected: Assessment failed
    Approved --> Conditional: Major findings or declining performance
    Conditional --> Approved: Corrective action verified effective
    Conditional --> ControlledShipping: Containment failure or escapes
    ControlledShipping --> Conditional: Exit criteria met
    ControlledShipping --> NewBusinessHold: Persistent failure
    NewBusinessHold --> Conditional: Recovery plan verified
    NewBusinessHold --> Disqualified: No credible recovery
    Disqualified --> [*]
    Rejected --> [*]
```

Each status needs documented entry and exit criteria, an owner, and a review date. Status decisions should be made by a cross-functional body, not by the auditor alone.

### Audit Integrity, Remote Audits, and Limitations

#### Remote and Hybrid Audits

Remote audits use video, document sharing, and sometimes live camera walk-throughs. They reduce cost and travel and allow more frequent contact. They also limit the auditor's ability to observe the actual environment, detect informal practices, and interview staff candidly. Practical rules:

- Use remote mode for document review, management interviews, and low-risk follow-up verification.
- Use on-site mode for process observation, new programs, special processes, serious escapes, and integrity concerns.
- Agree on technology, connectivity, data security, and live-camera protocols in advance.
- Record any limitations in the report so conclusions are not overstated.

#### Audit Integrity Risks

| Risk | Example | Mitigation |
| --- | --- | --- |
| Staged readiness | Process is corrected only for the visit | Unannounced or short-notice audits for high-risk suppliers, review of data from other days |
| Falsified or back-filled records | Inspection logs completed after the fact | Cross-check timestamps against machine data, shipments, and maintenance logs |
| Coached interviewees | Staff give scripted answers | Interview operators separately, ask scenario-based questions |
| Conflict of interest | Auditor has commercial ties or pressure | Independence rules, rotation, review of reports |
| Auditor shortcuts | Checklist-only auditing without observation | Auditor supervision, report review, calibration sessions |
| Scope gaming | Audit limited to a showcase line | Select lines and parts by risk using the buyer's own data |

#### Social and Environmental Audits

Social-compliance audits provide useful evidence but have well-known limits. They are point-in-time and sampled, may be announced, and rely on interviews that can be affected by fear of retaliation. Many programs therefore combine audits with grievance channels, worker voice tools, remediation plans, and supplier capability building rather than treating the audit as the whole control [Inference: general sector observation, not a quantified claim]. Due-diligence laws and standards generally expect risk identification, prevention, and remediation, not just audit completion.

### Metrics and KPIs

| KPI | Definition | Use |
| --- | --- | --- |
| Audit plan adherence | $N_{\text{done}}/N_{\text{planned}}$ | Program discipline |
| Critical supplier coverage | Critical suppliers audited in cycle divided by critical suppliers | Risk coverage, including sub-tier critical nodes |
| Findings per audit | Findings (by severity) divided by audits | Trend of supplier system health |
| Repeat finding rate | $N_{\text{repeat}}/N_{\text{findings}}$ | Effectiveness of corrective actions |
| On-time closure rate | $N_{\text{on-time}}/N_{\text{due}}$ | Supplier responsiveness |
| Effectiveness verification rate | Findings closed with verified effectiveness divided by findings closed | Quality of closure |
| Average audit score and trend | Mean $E_G$ by supplier, commodity, tier | Maturity tracking |
| Post-audit PPM change | PPM before versus after corrective action completion | Audit value |
| Escape rate at audited suppliers | Field or customer escapes per unit shipped from audited suppliers | Program effectiveness |
| Sub-tier visibility | Share of critical items with known, risk-rated sub-tier sources | Chain transparency |
| Audit cycle time | Days from audit to closed report | Process efficiency |
| Audit cost per supplier | Total program cost divided by suppliers covered | Resource planning |

#### Validating Whether Audits Predict Performance

To test whether audit scores relate to field outcomes, compute the correlation between audit score $x_i$ and the logarithm of subsequent PPM $y_i$ across suppliers:

$$r=\frac{\sum_i(x_i-\bar{x})(y_i-\bar{y})}{\sqrt{\sum_i(x_i-\bar{x})^2\,\sum_i(y_i-\bar{y})^2}}$$

A strongly negative $r$ suggests higher scores accompany lower PPM. A weak correlation suggests the checklist, scoring, or sampling is not capturing the true drivers, and should be reviewed. Results depend on data quality and confounders, so interpret them cautiously.

#### Cost-Benefit of an Audit

$$C_{\text{audit}}=d\,n_a\,r+c_{\text{travel}}+c_{\text{follow}}$$

where $d$ is audit days, $n_a$ is the number of auditors, $r$ is the loaded cost per auditor-day, $c_{\text{travel}}$ is travel cost, and $c_{\text{follow}}$ is follow-up and verification cost.

**Example**

With 3 days, 2 auditors, $1,200 per auditor-day, $3,500 travel, and $4,000 follow-up:

$$C_{\text{audit}}=3\times2\times1200+3500+4000=14{,}700$$

If the supplier's annual cost of poor quality attributable to the audited processes is $400,000, the break-even reduction is $14700/400000=0.03675$, about 3.7%. The benefit is the reduction in expected cost of poor quality, plus avoided disruption and recall exposure. These benefits are uncertain and partly inferential, so program owners usually test them with before-and-after data.

### Data Model and Queries

An illustrative relational model for audit, finding, and sub-tier tracking:

```sql
CREATE TABLE supplier (
  supplier_id  TEXT PRIMARY KEY,
  name         TEXT NOT NULL,
  risk_band    TEXT CHECK (risk_band IN ('CRITICAL','HIGH','MEDIUM','LOW')),
  status       TEXT CHECK (status IN ('APPROVED','CONDITIONAL','CONTROLLED_SHIPPING',
                                      'NEW_BUSINESS_HOLD','DISQUALIFIED'))
);

CREATE TABLE supplier_link (
  buyer_id     TEXT REFERENCES supplier(supplier_id),
  seller_id    TEXT REFERENCES supplier(supplier_id),
  part_family  TEXT,
  PRIMARY KEY (buyer_id, seller_id, part_family)
);

CREATE TABLE audit (
  audit_id       TEXT PRIMARY KEY,
  supplier_id    TEXT REFERENCES supplier(supplier_id),
  audit_type     TEXT CHECK (audit_type IN ('SYSTEM','PROCESS','PRODUCT',
                                            'SPECIAL_PROCESS','FOR_CAUSE','PRE_AWARD')),
  auditor_party  TEXT CHECK (auditor_party IN ('FIRST','SECOND','THIRD')),
  audit_date     DATE NOT NULL,
  score_pct      NUMERIC(5,2),
  classification TEXT
);

CREATE TABLE finding (
  finding_id             TEXT PRIMARY KEY,
  audit_id               TEXT REFERENCES audit(audit_id),
  requirement_ref        TEXT NOT NULL,
  severity               TEXT CHECK (severity IN ('MAJOR','MINOR','OBSERVATION')),
  statement              TEXT NOT NULL,
  due_date               DATE,
  closed_date            DATE,
  effectiveness_verified BOOLEAN DEFAULT FALSE
);
```

Overdue findings by supplier:

```sql
SELECT s.name,
       f.finding_id,
       f.severity,
       f.due_date,
       CURRENT_DATE - f.due_date AS days_overdue
FROM finding f
JOIN audit a    ON a.audit_id = f.audit_id
JOIN supplier s ON s.supplier_id = a.supplier_id
WHERE f.closed_date IS NULL
  AND f.due_date < CURRENT_DATE
ORDER BY f.severity, days_overdue DESC;
```

Critical or high-risk sub-tier suppliers beneath a Tier 1 that have no audit in the last 24 months (PostgreSQL syntax, dialects vary):

```sql
WITH RECURSIVE chain AS (
  SELECT seller_id AS supplier_id,
         1 AS depth,
         ARRAY[buyer_id, seller_id] AS path
  FROM supplier_link
  WHERE buyer_id = 'T1-ACME'
  UNION ALL
  SELECT l.seller_id,
         c.depth + 1,
         c.path || l.seller_id
  FROM supplier_link l
  JOIN chain c ON l.buyer_id = c.supplier_id
  WHERE l.seller_id <> ALL (c.path)      -- cycle guard
)
SELECT s.supplier_id,
       s.name,
       MIN(c.depth)      AS tiers_below,
       s.risk_band,
       MAX(a.audit_date) AS last_audit
FROM chain c
JOIN supplier s ON s.supplier_id = c.supplier_id
LEFT JOIN audit a ON a.supplier_id = s.supplier_id
WHERE s.risk_band IN ('CRITICAL','HIGH')
GROUP BY s.supplier_id, s.name, s.risk_band
HAVING MAX(a.audit_date) IS NULL
    OR MAX(a.audit_date) < CURRENT_DATE - INTERVAL '24 months'
ORDER BY tiers_below, s.name;
```

The query exposes coverage gaps only for sub-tier relationships that have been recorded. Unmapped suppliers do not appear, which is why mapping completeness is itself a metric.

### Technology Stack

| Layer | Capabilities | Examples of components |
| --- | --- | --- |
| Audit management | Scheduling, checklists, evidence capture, scoring, reports, finding workflow | QMS audit modules, dedicated audit platforms |
| Supplier relationship and risk | Segmentation, risk scoring, status management, sourcing integration | SRM or procurement platforms |
| Mobile capture | Offline checklists, photo and document evidence, geotagging, signatures | Tablet apps integrated with the audit system |
| Corrective-action management | SCAR and 8D workflow, deadlines, effectiveness checks, escalation | QMS or supplier portal |
| Performance data | PPM, delivery, complaint, and field-failure data feeding risk scores | ERP, warranty, incoming inspection systems |
| Collaboration | Secure evidence exchange, remote audit tools, supplier portals | Portals, video conferencing, secure file sharing |
| Analytics | Trend analysis, correlation of scores and outcomes, audit sampling selection | BI tools, statistical packages |
| Document and record control | Versioned procedures, audit evidence retention, access control | Document management, e-records with audit trails |

AI-assisted document review and finding classification can speed preparation, but any model should be validated against expert-labeled samples before it influences supplier status or sourcing decisions. Performance varies by data and domain.

### Governance and Roles

| Function | Typical responsibilities |
| --- | --- |
| Supplier quality engineering | Audit planning and conduct, finding classification, corrective-action verification |
| Lead auditor | Audit leadership, method consistency, report quality |
| Technical experts | Special-process, software, or domain evaluation |
| Procurement and commodity management | Sourcing decisions, contract terms, commercial escalation, status enforcement |
| Engineering and quality planning | Requirements flow-down, FMEA and control plan review, validation |
| Supply chain risk management | Mapping, risk scoring, continuity |
| Legal and compliance | Right-to-audit clauses, confidentiality, antitrust, privacy, regulatory duties |
| Regulatory affairs | Regulator communication, inspection readiness |
| Supplier management | Own the response, containment, root cause, and corrective action |
| Cross-functional supplier review board | Status decisions, escalation, program governance |

**Auditor competence (ISO 19011 and customer rules):**

| Competence area | Examples |
| --- | --- |
| Knowledge | Applicable standards and customer-specific requirements, process methods (APQP, FMEA, MSA, SPC, PPAP), product and process technology, relevant regulations |
| Skills | Interviewing, evidence evaluation, report writing, time management, conflict handling |
| Behavior | Ethical conduct, objectivity, diplomacy, persistence |
| Evaluation | Witnessed audits, report review, periodic calibration and re-qualification |

### Common Failure Modes

| Failure mode | Impact | Mitigation |
| --- | --- | --- |
| Uniform audit frequency | Resources wasted on low-risk suppliers, critical ones under-covered | Risk-based segmentation with override rules |
| Auditing only Tier 1 | Sub-tier risk goes unseen | Audit supplier management, map critical sub-tiers, extend access clauses |
| Checklist-only auditing | Paper conformity without process reality | Tracer and process-walk techniques, interviews, observation |
| Findings with no verification | Recurrence | Effectiveness criteria, mandatory verification before closure |
| Audit as punishment | Concealment, staged readiness | Balanced tone, development support, clear escalation logic |
| Weak auditor competence | Missed or invalid findings | Competence criteria, supervision, calibration |
| Over-reliance on certificates | Gaps in scope or relevance | Verify certificate scope, add second-party audit where risk warrants |
| Announced-only audits | Showcase behavior | Unannounced or short-notice audits for higher-risk suppliers |
| Audit fatigue and duplication | Supplier resistance, low engagement | Shared programs, recognition of equivalent audits |
| Results not linked to sourcing | No consequence for poor performance | Status model tied to business awards |
| Unknown or changed sub-tiers | Hidden risk | Change notification clauses, periodic mapping refresh |
| Inconsistent scoring between auditors | Unfair or unreliable ratings | Scoring guides, calibration, second review |
| Remote audit overuse | Missed observable problems | Mode selection rules by risk and audit objective |
| Stale checklists | Controls do not reflect recent escapes | Update checklists from field and complaint data |

### Maturity Model

| Level | Description | Characteristics |
| --- | --- | --- |
| 1. Ad hoc | Audits occur after problems | No schedule, inconsistent method, little follow-up |
| 2. Scheduled | Regular second-party audits using standard checklists | Uniform frequency, limited risk logic, findings tracked |
| 3. Risk-based | Segmentation drives frequency and depth, scored process assessments, structured corrective-action verification | Auditor competence criteria, supplier status model |
| 4. Multi-tier | Sub-tier critical nodes mapped, supplier-management processes audited, flow-down contractually enforced | Audit-the-audit, shared data across tiers, collaborative audit programs |
| 5. Predictive and integrated | Audit data combined with performance, field, and risk data to predict problems and tune program | Analytics validated against outcomes, continuous method improvement |

### Implementation Steps

1. **Define the audit policy:** purpose, criteria hierarchy, audit types, classification rules, and decision authorities.
2. **Map the supply base:** identify suppliers, sub-tier critical nodes, and relationships.
3. **Segment by risk:** set factors, weights, bands, and override rules, then plan frequencies.
4. **Build methods:** choose scoring models (for example VDA 6.3 or CQI guidelines), checklists, sampling rules, and report templates.
5. **Qualify auditors:** set competence criteria, training, witnessed audits, and calibration.
6. **Embed contract terms:** audit access, sub-tier flow-down, notification of changes, response timelines.
7. **Run the program:** schedule, conduct, report, and track corrective actions to verified closure.
8. **Link to status and sourcing:** define entry and exit criteria for conditional, controlled shipping, and hold statuses.
9. **Measure and validate:** track KPIs and test whether audit results predict performance.
10. **Improve:** update checklists from escapes, share lessons, and adjust frequency by outcomes.

**Conclusion**

Supplier audits and process assessments work when four conditions hold:

1. Risk-based selection that concentrates effort on critical suppliers and critical sub-tier nodes.
2. Competent auditors using evidence-based methods, including process observation, tracers, and scored assessments, with sampling limits understood.
3. Rigorous findings management that requires root cause, verified effectiveness, and consequences through supplier status.
4. Tier-to-tier oversight in which each supplier is audited on how it manages its own suppliers, supported by contractual flow-down and confidentiality-aware information sharing.

Programs built this way provide earlier warning, narrower and faster containment, and measurable improvement in supplier performance. Programs that rely on uniform calendars, checklist ticking, and unverified corrective actions tend to produce reports without risk reduction.

**Related Topics**

- Supplier Qualification and Approval
- Supplier Quality Agreements and Flow-Down Requirements
- Supplier Corrective Action Requests and 8D Problem Solving
- Advanced Product Quality Planning and Production Part Approval
- FMEA and Control Plan Development
- Measurement System Analysis and Statistical Process Control
- Sub-Tier Supplier Mapping and Visibility
- Layered Process Audits
- Special-Process Assessments and Accreditation
- Supplier Performance Scorecards and Status Management
- Lot Traceability and Recall Management
- Warranty and Field Failure Management
- Social Compliance and Responsible Sourcing Audits
- Information Security Assessments of Suppliers
- Supplier Development and Capability Building