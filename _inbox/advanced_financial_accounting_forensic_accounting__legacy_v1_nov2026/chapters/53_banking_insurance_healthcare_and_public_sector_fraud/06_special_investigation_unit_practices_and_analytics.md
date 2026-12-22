## Special Investigation Unit Practices and Analytics


### Definition, Scope, and Mission

A **Special Investigation Unit (SIU)** is a dedicated function within an insurer, health plan, bank, or public-sector payer. It detects, investigates, and resolves suspected fraud, waste, and abuse. The term is most formalized in insurance, where many US states require insurers to maintain an SIU or an anti-fraud plan. Equivalent functions exist under other names:

| Sector | Typical name | Primary concerns |
| --- | --- | --- |
| Property and casualty, life, workers' compensation insurance | SIU | Claims fraud, premium fraud, application misrepresentation, agent/broker fraud, provider fraud |
| Health payers and managed care | SIU, Program Integrity, Payment Integrity | Upcoding, unbundling, phantom billing, kickbacks, eligibility fraud |
| Banks and lenders | Fraud Investigations, Financial Crimes Unit | Account takeover, check kiting, loan and mortgage fraud, insider abuse, synthetic identity |
| Government programs | Program Integrity, Office of Inspector General, UI/SNAP integrity units | Improper payments, identity fraud, provider fraud, benefit trafficking |

**Core mission statements** for an SIU usually cover six outcomes:

1. **Detect**: identify suspicious activity through referrals, tips, and analytics.
2. **Investigate**: gather and evaluate evidence to a defensible standard.
3. **Mitigate**: stop or adjust improper payments before or after they are made.
4. **Recover**: obtain restitution, subrogation, or offsets.
5. **Report and refer**: meet regulatory reporting duties and support prosecution.
6. **Deter**: feed lessons back into underwriting, claims, controls, and training.

**Key Points**

- Fraud is intentional deception for gain. Errors, waste, and abuse are not necessarily fraud, so an SIU must separate intent from mistake and document the basis for that distinction.
- An SIU is both an investigative function and a control function. Its findings should improve upstream controls such as underwriting rules, claims edits, and onboarding checks.
- Industry loss estimates are widely cited but vary by source and year. For example, the Coalition Against Insurance Fraud's 2022 study estimated roughly $308.6 billion in annual US insurance fraud costs [Unverified for current editions; check the latest study].

### Regulatory and Legal Framework

Requirements differ by jurisdiction and line of business, so confirm current statutory text before relying on any item below.

| Domain | Representative authority | Relevance to SIU practice |
| --- | --- | --- |
| US insurance (state level) | NAIC Insurance Fraud Prevention Model Act; examples include New York 11 NYCRR Part 86 (Regulation 95), California Insurance Code §1872.4 and 10 CCR §2698.30 et seq., Florida Statutes §626.9891 | Anti-fraud plans, SIU staffing or outsourcing, training, mandatory reporting of suspected fraud to state fraud bureaus, good-faith reporting immunity |
| Federal criminal statutes | 18 U.S.C. §§1341, 1343 (mail/wire fraud), 1344 (bank fraud), 1347 (health care fraud), 1033 (insurance business crimes) | Basis for referral and prosecution |
| Banking | Bank Secrecy Act; 31 CFR 1020.320 (SAR rule for banks); FinCEN Section 314(b) voluntary information sharing | SAR filing, generally within 30 calendar days of initial detection of facts (up to 60 if no suspect is identified); dollar thresholds apply, and insider abuse thresholds differ |
| Health care | False Claims Act (31 U.S.C. §§3729–3733); Anti-Kickback Statute (42 U.S.C. §1320a-7b(b)); Stark Law (42 U.S.C. §1395nn); exclusion authorities (42 U.S.C. §1320a-7); 42 CFR Part 455 (Medicaid program integrity), including payment suspension on a credible allegation of fraud (42 CFR 455.23); Medicare Advantage and Part D compliance program rules (42 CFR 422.503, 423.504) | Program integrity obligations, exclusion screening, payment suspension, qui tam exposure |
| Health privacy | HIPAA; fraud and abuse detection falls within "health care operations" under 45 CFR 164.501 | Governs use and disclosure of PHI in investigations |
| Consumer data and privacy | Fair Credit Reporting Act; Gramm-Leach-Bliley Act; Driver's Privacy Protection Act; state privacy and wiretap/recording-consent laws | Limits on data sourcing, pretexting, recorded statements, and background checks |
| Claims conduct | State unfair claims settlement practices acts; common-law bad faith | Investigations must be reasonable, timely, and not a pretext for avoiding valid claims |
| Public sector | Payment Integrity Information Act of 2019; Inspector General Act; Do Not Pay-style data matching | Improper payment measurement, recovery, and data-matching duties |
| Analytics governance | NAIC Model Bulletin on the Use of Artificial Intelligence Systems by Insurers (adopted December 2023); SR 11-7 model risk management guidance for banks; state-specific rules | Model validation, documentation, bias testing, third-party oversight |

**Key Points**

- Good-faith reporting immunity statutes generally protect insurers that report suspected fraud to authorities, but conditions vary by state.
- A suspicion of fraud does not suspend claims-handling obligations. Delay or denial without a reasonable evidentiary basis can create bad-faith liability.
- Legal counsel involvement can bring attorney-client privilege or work-product protection to parts of an investigation. Whether it applies depends on jurisdiction and on how the work is structured.

### Organizational Models and Governance

#### Structural Models

| Model | Description | Advantages | Risks |
| --- | --- | --- | --- |
| In-house SIU | Employees dedicated to fraud investigation | Institutional knowledge, tight integration with claims and legal | Fixed cost, capacity limits during surges |
| Outsourced SIU | Third-party vendor performs investigations | Flexible capacity, specialized skills | Quality variability, data security, regulatory accountability stays with the insurer |
| Hybrid | In-house triage and complex cases, vendors for surveillance, field work, or overflow | Balances cost and expertise | Needs strong vendor management and clear case ownership |
| Centralized analytics hub plus regional investigators | Shared data science team feeds multiple investigative teams | Consistent models and tooling | Needs clear feedback loops between analysts and investigators |

#### Governance Elements

- **Anti-fraud plan**: written policies covering detection, referral, investigation, reporting, and training.
- **Reporting line independence**: the SIU should be able to escalate without interference from claims or sales leadership. Many organizations place it under Compliance, Legal, or a Chief Risk Officer, though practice varies.
- **Oversight**: periodic reporting to an audit or risk committee, with metrics and significant case summaries.
- **Conflict management**: rules for cases involving employees, agents, executives, or major customers.
- **Training**: recurring fraud awareness for adjusters, underwriters, and customer service, plus specialized SIU training (interviewing, evidence handling, legal updates).
- **Third-party risk management**: due diligence and oversight of vendors, including data security and licensing checks for private investigators.

### Roles and Competencies

| Role | Core competencies |
| --- | --- |
| Intake analyst / triage specialist | Red-flag recognition, case scoring, referral quality assessment |
| SIU investigator | Interviewing, evidence gathering, legal and regulatory knowledge, report writing |
| Forensic accountant | Financial statement analysis, net worth and cash flow reconstruction, tracing funds |
| Clinical reviewer / certified coder | Medical necessity review, CPT/ICD/HCPCS coding rules, billing pattern interpretation |
| Data scientist / fraud analyst | Statistical modeling, network analytics, data engineering, model validation |
| Recovery specialist | Restitution, subrogation, offset, and collections |
| Legal liaison | Privilege, referral decisions, litigation support, regulatory interpretation |
| Digital forensics specialist | Device and metadata analysis, image and document authenticity |

Common credentials include the Certified Fraud Examiner (CFE), Accredited Health Care Fraud Investigator (AHFI), Certified Insurance Fraud Investigator or similar designations, CPA with forensic specialization (CFF), and coding certifications such as CPC.

### Fraud Typologies

#### Insurance Fraud Categories

| Category | Description | Examples |
| --- | --- | --- |
| Soft (opportunistic) fraud | Exaggeration or embellishment of a legitimate claim | Inflated contents lists, padded repair bills |
| Hard (planned) fraud | Deliberately fabricated or staged loss | Staged collisions, arson-for-profit, faked theft |
| Application / underwriting fraud | Misrepresentation to obtain coverage or lower premium | Garaging address misrepresentation, undisclosed drivers, health history concealment |
| Premium fraud | Understating exposure | Workers' compensation payroll misclassification, ghost payrolls |
| Provider fraud | Medical, auto repair, or contractor abuse | Billing for services not rendered, unnecessary treatment, kickbacks for referrals |
| Agent/broker fraud | Intermediary misconduct | Premium diversion, fictitious policies, commission fraud |
| Internal fraud | Employee misconduct | Claims payment diversion, collusion with vendors, fictitious claimants |
| Organized rings | Coordinated schemes | Staged-accident rings linking attorneys, clinics, tow operators, and recruiters |

#### Cross-Sector Typologies

- **Banking**: account takeover, synthetic identity, check kiting, first-party fraud, loan application fraud, mortgage and appraisal fraud, insider abuse.
- **Health care**: upcoding, unbundling, phantom billing, duplicate billing, medically unnecessary services, kickbacks, identity theft of beneficiaries or providers, eligibility fraud.
- **Public programs**: identity theft in benefit claims, unreported income or employment, benefit trafficking, shell providers, deceased-beneficiary payments.

### Detection Sources and Red Flags

#### Sources of Referrals

- Claims adjusters and underwriters (the largest source in most programs)
- Hotline, web-form, and whistleblower tips
- Data analytics: rules, anomaly detection, predictive models, network analysis
- Industry databases and bureaus (for example, NICB and ISO ClaimSearch in US property-casualty, exclusion lists in health care)
- Law enforcement and regulator inquiries
- Information sharing between carriers or institutions where legally permitted
- Internal audit, compliance monitoring, and customer complaints

#### Red Flag Examples

A **red flag** is an indicator that warrants closer review. It is not proof of fraud, and legitimate claims often display some of these.

| Line / sector | Illustrative indicators |
| --- | --- |
| Auto | Loss shortly after policy inception or coverage increase; no independent witnesses; claimant eager to settle quickly; vehicle recently purchased with prior damage; repeated use of the same body shop, clinic, or attorney |
| Property / arson | Financial distress; recent coverage increase; inventory removed before loss; no forced entry yet valuable items missing; fire cause inconsistent with origin evidence |
| Workers' compensation | Unwitnessed injury reported Monday; claimant with vague details; treatment inconsistent with documented activity; payroll classification inconsistent with operations |
| Health provider billing | High share of top-level evaluation and management codes versus peers; services billed on dates the provider was out of the office; implausible daily volumes; repeated modifiers used to bypass edits |
| Life insurance | Death shortly after policy issue within the contestability period; misstated medical history; beneficiary with no insurable interest; policy applications bearing signs of third-party origination |
| Banking | Rapid movement of funds after account opening; mismatch between stated income and activity; multiple accounts sharing identifiers; transactions just below reporting thresholds |
| Public benefits | Multiple claims sharing a bank account or address; claims filed from IP addresses with unusual concentration; income inconsistent with wage records |

### Case Lifecycle

```mermaid
flowchart TD
    A["Detection sources: adjuster referrals, tips, analytics, partners"] --> B["Intake and triage"]
    B -->|Accepted| C["Case assignment and investigation plan"]
    B -->|Declined| B2["Return to claims handling with notes"]
    C --> D["Evidence gathering: interviews, records, surveillance, financial analysis"]
    D --> E{"Evidence supports suspected fraud?"}
    E -->|No| F["Close and return to normal claims handling"]
    E -->|Yes| G["Determination and legal review"]
    G --> H["Action: deny or adjust claim, rescind, recover, refer"]
    H --> I["Regulatory and law enforcement reporting"]
    H --> J["Closure and lessons learned"]
    F --> J
    J --> K["Feedback to rules and models"]
    K --> A
```

| Stage | Key activities | Deliverables |
| --- | --- | --- |
| Intake | Log referral, verify jurisdiction and policy facts, assign case identifier | Intake record, initial risk score |
| Triage | Assess red flags, exposure, and strategic value; accept, decline, or request more information | Accept/decline decision with rationale |
| Planning | Define allegations, hypotheses, scope, evidence needs, legal constraints, timeline | Written investigation plan |
| Investigation | Execute plan, adjust as facts emerge | Contemporaneous notes, evidence log |
| Evaluation | Weigh evidence against policy terms, law, and the organization's evidentiary standard | Findings memo |
| Determination | Substantiated, unsubstantiated, or inconclusive; coordinate with claims and legal | Recommendation |
| Action | Claim adjustment or denial, rescission, restitution demand, referral, SAR where applicable | Action record and notices |
| Closure | Outcome coding, savings classification, lessons learned | Closure report, labeled outcome for analytics |

### Intake, Triage, and Prioritization

SIUs have finite capacity, so triage decides which suspicious cases get investigated first. A common approach combines severity, probability, and strategic value.

**Priority score** (illustrative weighted model):

$$P = w_1 S + w_2 E + w_3 V + w_4 T$$

where $S$ is a normalized suspicion or model score, $E$ is financial exposure, $V$ is strategic value (organized ring, repeat offender, regulatory importance), and $T$ is time sensitivity (statutory deadlines, evidence perishability). The weights $w_i$ are set by management and calibrated against historical outcomes.

**Expected value of investigating a referral:**

$$EV = p \cdot (A + R) - C$$

where $p$ is the probability the case is substantiated, $A$ is the payment avoided or reduced, $R$ is expected recovery, and $C$ is the cost of investigation. A case is economically justified when $EV > 0$, which means:

$$p > \frac{C}{A + R}$$

**Example**

If a typical investigation costs $900 and a substantiated case yields on average $8,000 in avoided payment and recovery, the break-even probability is $\frac{900}{8000} = 0.1125$, or 11.25%. Referrals scoring below that probability are not economically justified on cost alone. Regulatory, deterrence, or ring-disruption value may still justify them.

**Triage Practices**

- Set service-level targets for acknowledgment and for first investigative action.
- Document the reason for each declined referral so that adjusters can improve referral quality.
- Reserve capacity for organized-ring and internal-fraud cases that have low individual dollar value but high strategic impact.
- Provide adjusters with clear referral criteria and feedback on outcomes.

### Investigative Techniques

#### Claim and Policy File Review

Review the underwriting file, application, coverage history, prior claims, notes, payment history, and correspondence. Reconstruct a timeline of events and identify inconsistencies between statements, documents, and physical evidence.

#### Interviews and Examinations Under Oath

- **Recorded statements** are taken with appropriate consent. Recording-consent rules differ by state, and some states require all-party consent.
- **Examination under oath (EUO)** is a formal, transcribed examination that many property and casualty policies require as a condition of coverage. It is typically conducted by counsel.
- **Interview structure**: rapport building, open-ended narrative, follow-up on specifics, confrontation of documented inconsistencies, closing with a summary the interviewee can confirm. Cognitive-interview techniques (context reinstatement, varying recall order) improve recall accuracy in non-adversarial settings.
- Avoid coercion, misrepresenting legal consequences, or contacting represented parties directly without counsel.

#### Surveillance

- Conducted only in places where there is no reasonable expectation of privacy, typically public spaces, by licensed investigators where licensing is required.
- Define the purpose (for example, activity inconsistent with claimed disability), limit duration, and preserve unedited footage with metadata.
- Avoid overreliance. A short clip of activity may not contradict medically documented restrictions, and the footage must be interpreted in context.

#### Open-Source Intelligence and Database Research

- Public records, business filings, court dockets, property records, professional licensing databases
- Industry claim-history databases and consortium data
- Social media review, limited to publicly available content and preserved with capture date, URL, and hash where possible
- Sanctions and exclusion list screening

Observe FCRA, DPPA, GLBA, and state restrictions. Pretexting (obtaining records under false pretenses) is prohibited in many contexts.

#### Scene and Physical Evidence

- Vehicle and property inspections, photograph review, scene documentation
- Fire cause and origin work following recognized standards such as NFPA 921, conducted by qualified examiners
- Engineering and biomechanical experts where mechanism of loss is in question

#### Medical and Billing Review

- Clinical review of records for consistency with the claimed mechanism of injury
- Certified coders verify that billed codes match documentation
- Provider audits, which may be on-site or by records request, subject to contract terms and law

#### Digital Forensics and Document Authentication

- Metadata review (creation dates, device identifiers, editing software) for photographs, PDFs, and invoices
- Detection of duplicated or reused images across claims
- Verification of invoices, receipts, and repair estimates with vendors
- Digitally altered or AI-generated images and documents are a growing concern. Detection tools are probabilistic and should be corroborated by independent evidence.

**Key Points**

- Maintain a documented **chain of custody** for physical and digital evidence.
- Separate facts from opinions in notes. Write as if the file will be read by a regulator, a judge, and the subject of the investigation.
- Keep the investigation proportionate and neutral. The goal is to establish facts, not to confirm an initial suspicion.

### Forensic Accounting Methods in SIU Work

Financial analysis supports three questions: **motive** (financial pressure), **quantum** (is the claimed loss supportable), and **flow** (where did the money go).

#### Financial Motive Indicators

| Indicator | Possible interpretation |
| --- | --- |
| Declining revenue and margins | Pressure to recoup losses through insurance |
| Aging payables, tax liens, or defaults | Liquidity stress |
| Recent increase in coverage limits or business income coverage | Possible pre-planning |
| Owner loans or capital injections to cover expenses | Underlying business distress |
| Inventory levels inconsistent with sales | Possible inflated stock claim |
| Mismatch between tax returns, bank deposits, and POS or sales tax filings | Unreliable books or concealed activity |

Each indicator has legitimate explanations, so they should be combined with other evidence.

#### Net Worth and Source-and-Application-of-Funds Analysis

The net worth method estimates income from changes in assets and liabilities:

$$\text{Estimated income} = (NW_{end} - NW_{begin}) + \text{Expenditures} - \text{Non-income sources}$$

where $NW$ is total assets less liabilities. Comparing estimated income against reported income can reveal unexplained resources or, in motive analysis, financial strain.

#### Proof of Cash

A proof of cash reconciles recorded receipts and disbursements to bank statements across opening balance, receipts, disbursements, and closing balance. Unexplained differences may indicate unrecorded deposits, transfers, or fabricated records.

#### Business Interruption Claim Review

**Example**

An insured restaurant claims a six-month business interruption loss after a fire. The loss is computed as lost revenue less non-continuing expenses.

| Item | Insured's claim | Forensic projection |
| --- | --- | --- |
| Basis for projected revenue | Prior-year level held flat (annualized $2,100,000) | Trailing quarterly trend |
| Projected revenue, 6 months | $1,050,000 | $780,000 |
| Non-continuing expenses (40% of revenue) | $420,000 | $312,000 |
| Business interruption loss | $630,000 | $468,000 |

The forensic projection uses quarterly pre-loss revenue of $480,000, $460,000, $440,000, and $420,000 (a decline of about $20,000 per quarter), extrapolated to $400,000 and $380,000 for the two quarters of the restoration period. The variance is $630,000 - $468,000 = $162,000, or about 25.7% of the claim.

A variance of this kind does not by itself establish fraud. Trend-based adjustments are a normal part of loss adjustment. The SIU question is whether supporting records (tax filings, POS exports, bank deposits, sales tax returns) were altered, withheld, or inconsistent in ways that suggest intentional misstatement.

#### Workers' Compensation Premium Fraud

Premium is generally computed as:

$$\text{Premium} = \frac{\text{Payroll}}{100} \times \text{Rate per \$100 of payroll}$$

**Example**

An employer reports $500,000 of roofing payroll as clerical. Using illustrative rates of $25.00 per $100 for roofing and $0.50 per $100 for clerical work, the premium avoided is:

$$\frac{500{,}000}{100} \times (25.00 - 0.50) = 5{,}000 \times 24.50 = 122{,}500$$

Payroll audits, certificates of insurance, subcontractor records, and employee interviews can verify actual job duties.

#### Provider Financial Pattern Analysis

- Revenue per patient, per day, and per procedure versus peers
- Concentration of billing in a few high-value codes
- Ratio of billed to documented time ("impossible day" analysis, where billed hours exceed a plausible workday)
- Payment flows to related parties, referral sources, or shell entities

### Evidence, Documentation, and Reporting

#### Evidence Standards

- **Substantiated**: evidence supports a finding of intentional misrepresentation or other violation. The evidentiary threshold used internally is set by policy and legal advice. Civil, administrative, and criminal standards differ.
- **Unsubstantiated**: evidence does not support the allegation.
- **Inconclusive**: evidence is insufficient to decide.

#### Investigation Report Structure

1. Executive summary and recommendation
2. Allegations and scope
3. Background and parties
4. Methodology and evidence reviewed
5. Findings of fact, with citations to exhibits
6. Analysis (including alternative explanations considered)
7. Financial quantification (exposure, avoided payment, recovery)
8. Recommendations and required reporting
9. Exhibits and chain-of-custody log

#### Documentation Practices

- Time-stamped, contemporaneous notes
- Consistent file naming and secure, access-controlled storage
- Retention schedules aligned to law and litigation holds
- Redaction protocols for PHI, PII, and privileged content

### Outcomes, Referrals, and Recovery

| Outcome | Description | Considerations |
| --- | --- | --- |
| Claim payment (fraud ruled out) | Legitimate claim paid | Prompt payment and documentation of the resolution |
| Claim adjustment or denial | Reduction or denial supported by evidence and policy terms | Written explanation consistent with law; appeal rights |
| Rescission or cancellation | Policy voided for material misrepresentation | Contestability periods, notice requirements, premium return rules |
| Restitution and recovery | Repayment demands, offsets, civil suits, subrogation | Collectability, cost-benefit |
| Regulatory reporting | Report to state fraud bureau or regulator | Mandatory in many jurisdictions within set deadlines |
| Law enforcement referral | Referral to prosecutors, state bureaus, NICB, or federal agencies | Evidence packaging, cooperation, confidentiality |
| SAR filing (banks and certain other institutions) | Report to FinCEN of suspicious activity | Confidentiality; prohibition on tipping off the subject |
| Exclusion or termination | Removal of providers, vendors, or agents | Contract and statutory processes |
| Control remediation | Changes to rules, edits, underwriting, or onboarding | Closed-loop feedback to prevent recurrence |

### Analytics Foundations

#### Analytics Maturity

| Level | Description | Example |
| --- | --- | --- |
| Descriptive | What happened | Dashboard of referrals and outcomes by line |
| Diagnostic | Why it happened | Drill-down on a spike of claims tied to a repair shop |
| Predictive | What is likely to happen | Claim-level fraud propensity score |
| Prescriptive | What to do | Automatic routing to the right queue with recommended investigation steps |

#### Analytics Architecture

```mermaid
flowchart LR
    S1["Claims, policy, billing, and transaction data"] --> I["Ingestion and entity resolution"]
    S2["External data: claim databases, exclusion lists, public records"] --> I
    S3["Unstructured data: notes, images, documents"] --> F["Feature engineering and text/image processing"]
    I --> F
    F --> R["Business rules"]
    F --> A["Anomaly detection"]
    F --> M["Supervised models"]
    F --> N["Network analytics"]
    R --> C["Score aggregation and calibration"]
    A --> C
    M --> C
    N --> C
    C --> T["Triage queue and case management"]
    T --> V["SIU investigation"]
    V --> L["Outcome labels and savings records"]
    L --> M
    L --> R
```

The following SVG shows how volumes narrow from screened population to final outcomes. The counts are illustrative only.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 360" width="100%" role="img" aria-labelledby="funnelTitle">
<title id="funnelTitle">SIU Detection-to-Outcome Funnel (svg_diagram)</title>
<rect x="0" y="0" width="720" height="360" fill="#f8fafc" />
<text x="360" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#0f172a">SIU Detection-to-Outcome Funnel, Illustrative Volumes (svg_diagram)</text>
<rect x="60" y="50" width="600" height="44" rx="6" fill="#bfdbfe" stroke="#1e3a8a" />
<text x="360" y="77" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" fill="#0f172a">Claims / transactions screened: 100,000</text>
<rect x="110" y="106" width="500" height="44" rx="6" fill="#bae6fd" stroke="#075985" />
<text x="360" y="133" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" fill="#0f172a">Flagged by rules, models, referrals: 6,000</text>
<rect x="160" y="162" width="400" height="44" rx="6" fill="#a7f3d0" stroke="#065f46" />
<text x="360" y="189" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" fill="#0f172a">Accepted at triage: 1,800</text>
<rect x="210" y="218" width="300" height="44" rx="6" fill="#fde68a" stroke="#92400e" />
<text x="360" y="245" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" fill="#0f172a">Investigated, substantiated: 600</text>
<rect x="250" y="274" width="220" height="44" rx="6" fill="#fecaca" stroke="#991b1b" />
<text x="360" y="301" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" fill="#0f172a">Referred / recovered: 150</text>
<text x="360" y="345" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#334155">Illustrative only; actual conversion rates vary by line, carrier, and detection strategy</text>
</svg>

### Analytics Techniques

#### Business Rules and Red-Flag Engines

- Deterministic logic, for example "loss within 30 days of inception AND prior claims at two carriers."
- Strengths: transparent, easy to explain to regulators and claimants, quick to deploy for newly observed schemes.
- Weaknesses: brittle, easy for adversaries to learn and evade, and high false-positive rates if thresholds are loose.

#### Statistical Anomaly Detection

**Z-score and robust z-score.** For a metric $x$ compared to peers with mean $\mu$ and standard deviation $\sigma$:

$$z = \frac{x - \mu}{\sigma}$$

For skewed distributions, the median absolute deviation (MAD) is more robust:

$$M_i = \frac{0.6745\,(x_i - \tilde{x})}{\text{MAD}}$$

where $\tilde{x}$ is the median. Values with $|M_i| > 3.5$ are commonly flagged as outliers.

**Benford's Law.** For naturally occurring numbers spanning several orders of magnitude, the probability that the first digit is $d$ is:

$$P(d) = \log_{10}\left(1 + \frac{1}{d}\right), \quad d = 1,\dots,9$$

Deviations in invoice, claim, or payment amounts may indicate fabricated figures or threshold manipulation. Benford analysis is not appropriate for data constrained by fee schedules, approval limits, or narrow ranges. Common summary measures are the mean absolute deviation (MAD) from expected proportions and the chi-square statistic.

**Peer-group comparison.** Compare a provider, agent, body shop, or branch against a peer group defined by specialty, geography, size, and case mix. The quality of the peer group matters more than the sophistication of the test.

#### Unsupervised Learning

- **Isolation Forest** isolates observations through random splits. Anomalous points need fewer splits on average. The anomaly score is:

$$s(x,n) = 2^{-\frac{E[h(x)]}{c(n)}}$$

where $E[h(x)]$ is the average path length for $x$ across trees and $c(n) = 2H(n-1) - \frac{2(n-1)}{n}$ is the average path length of an unsuccessful search in a binary search tree, with $H(i)$ the harmonic number.

- **Clustering** (k-means, DBSCAN) can reveal unusual groups of claims or providers that behave alike.
- **Autoencoders** learn typical patterns and flag records that reconstruct poorly.

Unsupervised methods find unusual cases, but unusual does not mean fraudulent. Every flag needs investigative validation.

#### Supervised Learning

- Typical models: logistic regression (interpretable baseline), gradient-boosted trees, random forests, and neural networks.
- **Labels** come from SIU outcomes (substantiated versus unsubstantiated), which creates **selection bias**. Only referred cases receive labels, so the model learns what investigators already look at. Mitigations include random audit samples of non-flagged claims, holdout groups, and reject-inference techniques.
- **Class imbalance** is typical, since fraud prevalence is often low single digits or below. Use precision-recall metrics, cost-sensitive thresholds, and calibrated probabilities. Accuracy is a misleading metric.
- **Cost-sensitive decision rule.** Investigate when $p \cdot B > C$, where $B$ is the benefit of a confirmed case and $C$ is the cost of investigation.

#### Network and Link Analysis

Fraud rings often appear as clusters of seemingly unrelated claims connected through shared attributes: phone numbers, addresses, bank accounts, devices, IP addresses, vehicles, medical providers, attorneys, tow companies, and repair shops.

- **Entity resolution** merges variants of the same person, address, or company (for example, "123 Main St." and "123 Main Street Apt 2").
- **Graph analytics**: connected components, community detection, centrality, and shortest paths highlight rings and brokers.
- **Hub management**: legitimately common nodes (a large hospital, a public address, a widely used shop) create giant, uninformative components. Cap node degree, weight links by rarity, and require multiple distinct shared attribute types before linking.

#### Text, Image, Voice, and Geospatial Analytics

- **Natural language processing** on adjuster notes, medical narratives, and claim descriptions to detect templated or copied language, inconsistent narratives, and sentiment changes. Large language models can summarize long files, but their outputs can be wrong and must be verified, and sending sensitive data to external services requires privacy and security review.
- **Image analytics**: duplicate or near-duplicate photo detection across claims, EXIF metadata review, and manipulation indicators.
- **Voice and call-center analytics**: speaker reuse across claims, scripted behavior, and social-engineering patterns.
- **Geospatial analytics**: loss locations versus claimant residence, clusters of claims in small areas, and travel plausibility.
- **Telematics and IoT data**: speed, impact, and location data to reconstruct accidents and test claimed mechanisms.

#### Provider and Billing Analytics

| Pattern | Detection approach |
| --- | --- |
| Upcoding | Distribution of evaluation and management levels versus specialty peers |
| Unbundling | Frequency of component codes billed separately where a comprehensive code exists |
| Phantom billing | Services billed with no corresponding records, or for deceased or non-existent patients |
| Impossible days | Billed time exceeds plausible workday |
| Duplicate billing | Same service, patient, date, and provider billed more than once or to multiple payers |
| Excluded providers | Matching billing NPIs and owners to exclusion lists |
| Kickback signals | Referral concentration between a small set of providers with unusual payment flows |

### Hands-On Implementations

#### Hybrid Scoring Pipeline in Python

The following example combines a supervised model, an anomaly detector, and simple rules on synthetic data. The fraud labels are generated artificially for demonstration. Real programs require validated labels, careful feature governance, and holdout testing.

```python
import numpy as np
import pandas as pd
from sklearn.ensemble import GradientBoostingClassifier, IsolationForest
from sklearn.model_selection import train_test_split
from sklearn.metrics import average_precision_score

rng = np.random.default_rng(42)
n = 20_000

df = pd.DataFrame({
    "claim_amount": rng.lognormal(mean=8.0, sigma=0.7, size=n),
    "days_policy_to_loss": rng.integers(1, 1500, size=n),
    "prior_claims_3y": rng.poisson(0.4, size=n),
    "report_lag_days": rng.exponential(5.0, size=n),
    "repair_shop_claim_share": rng.beta(2, 20, size=n),
    "attorney_involved": rng.binomial(1, 0.12, size=n),
})
df["log_amount"] = np.log(df["claim_amount"])
df["early_loss_flag"] = (df["days_policy_to_loss"] < 60).astype(int)

# Synthetic ground truth, for demonstration only
logit = (-4.5
         + 0.9 * df["early_loss_flag"]
         + 0.5 * df["prior_claims_3y"]
         + 0.03 * df["report_lag_days"]
         + 4.0 * df["repair_shop_claim_share"]
         + 1.0 * df["attorney_involved"]
         + 0.35 * (df["log_amount"] - 8.0))
p_true = 1 / (1 + np.exp(-logit))
df["is_fraud"] = rng.binomial(1, p_true)

features = ["log_amount", "days_policy_to_loss", "prior_claims_3y",
            "report_lag_days", "repair_shop_claim_share",
            "attorney_involved", "early_loss_flag"]

X_train, X_test, y_train, y_test = train_test_split(
    df[features], df["is_fraud"], test_size=0.30,
    stratify=df["is_fraud"], random_state=42)

# 1) Supervised model
gbm = GradientBoostingClassifier(
    n_estimators=200, max_depth=3, learning_rate=0.05,
    subsample=0.8, random_state=42)
gbm.fit(X_train, y_train)
model_p = pd.Series(gbm.predict_proba(X_test)[:, 1], index=X_test.index)

# 2) Unsupervised anomaly score (higher = more anomalous)
iso = IsolationForest(n_estimators=300, random_state=42).fit(X_train)
anomaly = pd.Series(-iso.score_samples(X_test), index=X_test.index)

# 3) Simple business rules
rules = (
    (X_test["early_loss_flag"] == 1).astype(int)
    + (X_test["prior_claims_3y"] >= 3).astype(int)
    + (X_test["repair_shop_claim_share"] > 0.30).astype(int)
    + ((X_test["attorney_involved"] == 1)
       & (X_test["report_lag_days"] > 14)).astype(int)
)

# 4) Blend percentile ranks into a single priority score
score = (0.60 * model_p.rank(pct=True)
         + 0.25 * anomaly.rank(pct=True)
         + 0.15 * (rules / 4))

# 5) Evaluate against SIU capacity
k = 250  # cases the SIU can investigate in the period
top_idx = score.sort_values(ascending=False).head(k).index
precision_at_k = y_test.loc[top_idx].mean()
recall_at_k = y_test.loc[top_idx].sum() / y_test.sum()
lift_at_k = precision_at_k / y_test.mean()

print(f"Base fraud rate:     {y_test.mean():.3f}")
print(f"PR-AUC (model only): {average_precision_score(y_test, model_p):.3f}")
print(f"Precision@{k}:       {precision_at_k:.3f}")
print(f"Recall@{k}:          {recall_at_k:.3f}")
print(f"Lift@{k}:            {lift_at_k:.1f}x")

# 6) Cost-based flagging using calibrated-style probabilities
benefit, cost = 8000, 900
flagged_by_cost = model_p > (cost / benefit)
print(f"Claims above break-even probability: {int(flagged_by_cost.sum())}")
```

**Output** (illustrative shape only; exact values depend on library versions, random seeds, and platform)

```text
Base fraud rate:     0.03x
PR-AUC (model only): 0.1x - 0.2x
Precision@250:       0.1x - 0.2x
Recall@250:          0.2x - 0.3x
Lift@250:            5x - 8x
Claims above break-even probability: a few hundred
```

**Key Points**

- Percentile-rank blending is simple and transparent, but weights should be tuned against outcome data, not guessed.
- The probability from an uncalibrated gradient-boosting model is not guaranteed to be well calibrated. Calibrate (for example, with isotonic or Platt scaling) before using it in a cost-based threshold.
- Evaluate at the operating point that matches SIU capacity, not on overall accuracy.

#### SQL Patterns for Detection

The following queries use PostgreSQL-style syntax. Dialect details vary.

**Provider upcoding versus specialty peers**

```sql
WITH provider_mix AS (
  SELECT provider_id,
         specialty,
         COUNT(*) AS em_visits,
         SUM(CASE WHEN cpt_code IN ('99205','99215') THEN 1 ELSE 0 END)::numeric
           / COUNT(*) AS high_level_share
  FROM claim_lines
  WHERE cpt_code IN ('99202','99203','99204','99205',
                     '99212','99213','99214','99215')
    AND service_date >= DATE '2026-01-01'
  GROUP BY provider_id, specialty
  HAVING COUNT(*) >= 100
),
peer_stats AS (
  SELECT specialty,
         AVG(high_level_share)         AS peer_mean,
         STDDEV_SAMP(high_level_share) AS peer_sd
  FROM provider_mix
  GROUP BY specialty
)
SELECT p.provider_id, p.specialty, p.em_visits, p.high_level_share,
       s.peer_mean,
       (p.high_level_share - s.peer_mean) / NULLIF(s.peer_sd, 0) AS z_score
FROM provider_mix p
JOIN peer_stats s USING (specialty)
WHERE (p.high_level_share - s.peer_mean) / NULLIF(s.peer_sd, 0) > 3
ORDER BY z_score DESC;
```

**Impossible-day billing**

```sql
SELECT provider_id,
       service_date,
       SUM(billed_minutes) / 60.0 AS billed_hours
FROM claim_lines
GROUP BY provider_id, service_date
HAVING SUM(billed_minutes) / 60.0 > 16   -- review threshold; 24 is physically impossible
ORDER BY billed_hours DESC;
```

**Repeat claims on the same vehicle and damage area**

```sql
SELECT a.claim_id AS claim_a, b.claim_id AS claim_b,
       a.vin, a.loss_date AS loss_date_a, b.loss_date AS loss_date_b,
       a.damage_area
FROM claims a
JOIN claims b
  ON a.vin = b.vin
 AND a.claim_id < b.claim_id
 AND ABS(a.loss_date - b.loss_date) <= 30
WHERE a.damage_area = b.damage_area;
```

**Shared payment destination**

```sql
SELECT bank_account_hash,
       COUNT(DISTINCT claimant_id) AS distinct_claimants,
       COUNT(DISTINCT claim_id)    AS claims,
       SUM(payment_amount)         AS total_paid
FROM claim_payments
GROUP BY bank_account_hash
HAVING COUNT(DISTINCT claimant_id) >= 3
ORDER BY total_paid DESC;
```

#### Ring Detection with Shared-Attribute Graphs

This example links two claims only if they share at least two distinct attribute types, which reduces false links from common nodes such as a busy clinic. It also skips attribute values shared by an excessive number of claims.

```python
from itertools import combinations
import networkx as nx
import pandas as pd

links = pd.DataFrame({
    "claim_id":  ["C1", "C2", "C3", "C4", "C5", "C6", "C7"],
    "phone":     ["555-0101", "555-0101", "555-0199", "555-0150",
                  "555-0150", "555-0150", "555-0777"],
    "clinic":    ["CL-9", "CL-9", "CL-9", "CL-9", "CL-2", "CL-9", "CL-4"],
    "bank_acct": ["B-1", "B-2", "B-2", "B-3", "B-9", "B-3", "B-8"],
})

attrs = ["phone", "clinic", "bank_acct"]
HUB_LIMIT = 25  # ignore attribute values shared by too many claims
pair_shared = {}

for attr in attrs:
    for value, grp in links.groupby(attr)["claim_id"]:
        ids = sorted(set(grp))
        if len(ids) > HUB_LIMIT:
            continue
        for u, v in combinations(ids, 2):
            pair_shared.setdefault((u, v), set()).add(attr)

G = nx.Graph()
for (u, v), kinds in pair_shared.items():
    if len(kinds) >= 2:
        G.add_edge(u, v, shared=sorted(kinds), weight=len(kinds))

for comp in nx.connected_components(G):
    if len(comp) >= 3:
        print("Candidate ring:", sorted(comp))
```

**Output**

```text
Candidate ring: ['C1', 'C2', 'C3']
```

C4 and C6 are linked by three shared attributes, but they form a component of only two claims, so they fall below the three-claim threshold. Pairwise expansion grows quadratically with the number of claims per attribute value, so large production graphs need blocking, sampling, or a dedicated graph database.

#### Benford First-Digit Test

```python
import numpy as np
import pandas as pd

def benford_first_digit(amounts):
    s = pd.Series(amounts, dtype=float)
    s = s[s > 0]
    first = (s / 10 ** np.floor(np.log10(s))).astype(int)
    obs = first.value_counts(normalize=True).reindex(range(1, 10), fill_value=0.0)
    exp = pd.Series({d: np.log10(1 + 1 / d) for d in range(1, 10)})
    mad = (obs - exp).abs().mean()
    chi2 = len(first) * (((obs - exp) ** 2) / exp).sum()
    return obs, exp, mad, chi2
```

Commonly used first-digit MAD guidelines (attributed to Nigrini) are: 0.000–0.006 close conformity, 0.006–0.012 acceptable, 0.012–0.015 marginal, above 0.015 nonconformity. The chi-square critical value with 8 degrees of freedom at the 5% level is about 15.51. Large samples will flag even trivial deviations, so MAD and practical review are usually better guides than significance alone.

### Analytics Governance and Ethics

#### Model Risk and Validation

- Document purpose, data sources, features, training approach, and limitations.
- Independent validation covering conceptual soundness, data quality, performance testing, and ongoing monitoring.
- Challenger models and periodic recalibration.

#### Drift Monitoring

The **Population Stability Index** compares the distribution of a variable or score between a baseline and current population across bins:

$$PSI = \sum_{i} (a_i - e_i)\,\ln\left(\frac{a_i}{e_i}\right)$$

where $a_i$ is the actual share in bin $i$ and $e_i$ is the expected share. Rules of thumb often treat values below 0.1 as stable, 0.1 to 0.25 as moderate shift, and above 0.25 as significant shift. These thresholds are conventions, not statistical laws.

Fraudsters adapt, so models decay faster than in many other domains. Monitor precision, referral conversion, and score distributions on a regular schedule.

#### Fairness, Transparency, and Consumer Impact

- Fraud scores should trigger **review**, not automatic denial, and humans should make final adverse determinations.
- Avoid features that proxy for protected characteristics. Geography, name patterns, and language can encode bias.
- Test outcomes across relevant groups, for example whether referral or substantiation rates differ in ways that cannot be justified by legitimate risk factors.
- Maintain explanation capability (reason codes, feature attributions) so that investigators and regulators can understand why a case was flagged.
- Insurers and banks generally need to comply with requirements on third-party data and models, which may include vendor testing and audit rights.

#### Feedback Loop Hazards

- **Confirmation bias**: investigators who see a high score may investigate with a presumption of guilt. Present scores as risk indicators and require independent corroboration.
- **Self-reinforcing labels**: models retrained only on investigated cases learn existing referral habits. Use randomized audits.
- **Metric gaming**: pressure to show savings can distort investigation priorities and outcome coding.

### Performance Measurement

| Metric | Definition | Interpretation |
| --- | --- | --- |
| Referral rate | Referrals per 1,000 claims | Sensitivity of front-line detection |
| Acceptance rate | Accepted referrals / total referrals | Referral quality |
| Substantiation rate | Substantiated cases / closed cases | Investigative yield |
| Hit rate at capacity (precision@k) | Substantiated among top-$k$ scored | Model operating performance |
| Cycle time | Days from intake to closure | Timeliness and capacity |
| Hard savings | Payments avoided, recoveries received | Auditable financial benefit |
| Soft savings | Estimated future losses avoided, deterrence | Useful but less certain; handle with explicit methodology |
| Referral-to-prosecution rate | Law enforcement referrals accepted | Case quality and external impact |
| False-positive burden | Time and cost spent on unsubstantiated cases | Efficiency |
| Customer impact | Complaints, delays on legitimate claims | Fairness and service quality |

**Return on investment:**

$$ROI = \frac{S_{hard} + S_{soft,validated} - C_{SIU}}{C_{SIU}}$$

where $S_{hard}$ is hard savings, $S_{soft,validated}$ is soft savings counted under a documented and reviewed methodology, and $C_{SIU}$ is total SIU cost (people, vendors, technology, legal).

**Example**

If an SIU records $6.0 million in hard savings, $1.5 million in validated soft savings, and has $2.5 million in total costs:

$$ROI = \frac{6.0 + 1.5 - 2.5}{2.5} = 2.0$$

That is a 200% return, or $2 net benefit for every $1 spent. Counting rules for savings differ across organizations and auditors, so definitions should be written down and applied consistently.

**Key Points**

- Use holdout or control groups where possible to estimate savings attributable to analytics rather than to activity that would have occurred anyway.
- Pair efficiency metrics with fairness and service metrics so that the SIU is not rewarded for aggressive but unsupported denials.

### Sector-Specific Practice Notes

#### Property and Casualty Insurance

- Heavy use of claim consortium databases, telematics, photo analytics, and repair-network data.
- Typical high-value targets: staged-accident rings, contractor fraud after catastrophe events, arson, and premium fraud in commercial lines.
- Post-catastrophe surges require surge-capacity planning and pre-built triage rules.

#### Life and Disability Insurance

- Contestability and misrepresentation analysis on the application.
- Verification of death and beneficiary legitimacy, stranger-originated life insurance concerns, and long-term disability activity monitoring.
- Medical record retrieval and clinical review are central.

#### Health Payers and Government Health Programs

- Payment integrity analytics are often layered: prepayment edits, pre-payment review for high-risk providers, post-payment audit, and SIU investigation of suspected fraud.
- Exclusion screening against federal and state lists is a recurring control.
- Payment suspension and referral to Medicaid Fraud Control Units or federal agencies follow program-specific rules.

#### Banking

- Fraud units focus on account takeover, authorized push payment scams, card and check fraud, and lending fraud.
- Case outcomes may trigger Suspicious Activity Reports. SAR confidentiality rules prohibit disclosing the filing to the subject.
- Real-time scoring at the transaction level is more common than in claims, which shifts emphasis to latency, streaming features, and customer friction.

#### Public Sector Programs

- Identity verification, cross-agency data matching, and eligibility checks at enrollment.
- Distinguishing improper payments caused by administrative error from fraud is essential for accurate reporting and appropriate remedies.

### Common Pitfalls and Best Practices

| Pitfall | Better practice |
| --- | --- |
| Treating a score as proof | Use scores to prioritize, and base determinations on evidence |
| Delaying legitimate claims during investigation | Track statutory deadlines, communicate status, and pay undisputed amounts where required |
| Overreliance on surveillance or social media | Corroborate with medical, financial, and documentary evidence |
| Ignoring base rates | Evaluate precision and recall at operating capacity, not accuracy |
| Hub nodes polluting link analysis | Cap degrees, weight by rarity, require multiple shared attributes |
| Labels from investigated cases only | Add random audits and holdouts |
| Inconsistent documentation | Use templates, evidence logs, and chain-of-custody records |
| Weak referral feedback | Give adjusters outcomes and coaching to improve future referrals |
| Rules that never retire | Review rule performance regularly and retire low-yield rules |
| Siloed data | Integrate claims, underwriting, billing, payments, and external data with strong entity resolution |
| Unreviewed vendor models | Require documentation, testing access, and ongoing performance reporting |

**Conclusion**

An effective SIU combines disciplined investigative practice, forensic accounting skill, legal awareness, and well-governed analytics. Detection draws on adjuster judgment, tips, and data-driven scoring. Triage allocates scarce capacity by expected value and strategic importance. Investigations rest on documented evidence, proportionate methods, and fair treatment of claimants and providers. Analytics deliver the most value when they are transparent, validated against outcome data, monitored for drift, and paired with feedback loops. The SIU should also feed upstream controls so that detected schemes are prevented rather than only investigated after the fact. Jurisdictional requirements, available data, and regulatory expectations change over time, so verify the current rules that apply to your organization and line of business.

**Related Topics**

- Insurance claims fraud schemes and red-flag typologies (staged accidents, arson-for-profit, contractor fraud)
- Health care billing fraud, False Claims Act exposure, and Anti-Kickback Statute analysis
- Suspicious Activity Report preparation and BSA/AML investigative workflows
- Net worth, source-and-application-of-funds, and proof-of-cash methods
- Benford's Law and digital analysis for forensic accounting
- Graph analytics and entity resolution for fraud ring detection
- Imbalanced-class modeling, calibration, and cost-sensitive decision thresholds
- Model risk management and AI governance for fraud scoring
- Evidence handling, chain of custody, and expert witness testimony
- Payment integrity and improper payment measurement in government programs