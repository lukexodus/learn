## Transaction Monitoring and Alert Investigation


### Overview

**Transaction monitoring (TM)** is the set of manual and automated controls a regulated firm uses to detect unusual or potentially suspicious activity by its customers after a relationship has been established. **Alert investigation** is the process of examining the activity that monitoring flags, deciding whether it has a reasonable explanation, and, where it does not, reporting it to the authorities as a suspicious activity report (SAR) or suspicious transaction report (STR).

Monitoring is the point where customer knowledge meets actual behaviour. Customer due diligence (CDD) establishes who the customer is and what activity to expect, and monitoring tests whether the real activity matches that expectation. Findings feed back into customer risk ratings, enhanced due diligence and, where warranted, exit decisions.

| Regime | Source of monitoring and reporting obligations |
| --- | --- |
| FATF | Recommendation 10 (ongoing due diligence, including scrutiny of transactions), Recommendation 20 (reporting of suspicious transactions), Recommendation 21 (tipping-off and confidentiality) |
| United States | Bank Secrecy Act program requirements and SAR regulations (for banks, 31 CFR 1020.320) |
| United Kingdom | Money Laundering Regulations 2017 (SI 2017/692, as amended), including ongoing monitoring under regulation 28, and Proceeds of Crime Act 2002 (POCA) Part 7 disclosure offences (for example section 330 for the regulated sector) |
| European Union | Regulation (EU) 2024/1624 (AML Regulation, "AMLR"), including ongoing monitoring under Article 26, applying from 10 July 2027 |

Regulation numbers and thresholds should be verified against current consolidated text, because several regimes were updated in 2025 and 2026 (see Recent Regulatory Developments).

### Monitoring Architecture and Data Flow

```mermaid
flowchart TD
    A["Source systems: core banking, payments, cards, cash, trade, crypto"] --> B["Ingestion and data quality controls"]
    C["Customer data: KYC, risk rating, expected activity, PEP and sanctions status"] --> D["Enrichment and segmentation"]
    B --> D
    D --> E["Detection layer: rules, behavioural analytics, network analysis, machine learning"]
    E --> F["Alert generation"]
    F --> G["Prioritisation and routing"]
    G --> H["Case management and investigation"]
    H --> I{"Disposition"}
    I -- "No suspicion" --> J["Close with rationale"]
    I -- "Suspicion" --> K["SAR or STR decision and filing"]
    K --> L["Post-filing actions: monitoring, restriction, exit review"]
    J --> M["Feedback: tuning, risk rating, typology refresh"]
    L --> M
    M --> E
```

#### Data Inputs

| Input | Purpose | Quality considerations |
| --- | --- | --- |
| Transactions (accounts, payments, cards, cash, trade finance, virtual assets) | Core detection data | Completeness (every relevant system feeds monitoring), accuracy, timeliness, correct counterparty and country fields |
| Customer and account data | Context for expected behaviour | Current KYC, correct customer type, occupation, expected volumes |
| Risk ratings and flags | Prioritisation and scenario selection | Consistent with the customer risk model |
| Counterparty and payment message data | Network and geography analysis | Rich structured data (for example ISO 20022 payment messages) improves detection, while truncated or unstructured fields limit it |
| Screening and prior case history | Avoid duplicate work, spot repeat concerns | Linking by customer, not just by account |
| External data | Adverse media, registries, blockchain analytics | Provenance and reliability |

Data completeness testing (reconciling source system totals to what monitoring actually received) is one of the most important and most commonly neglected controls. A scenario can be perfectly designed and still miss risk because a product or feed never reached the monitoring engine.

### Detection Approaches

| Approach | How it works | Strengths | Limitations |
| --- | --- | --- | --- |
| Rules and thresholds | Fixed conditions on value, volume, frequency, geography | Transparent, easy to explain and test | Easy to evade, high false positives, needs manual maintenance |
| Peer-group and self-history analytics | Compares behaviour with peers or the customer's own baseline | Adapts to different customer types | Depends on good segmentation and clean history |
| Network and graph analysis | Links accounts, counterparties, devices and addresses | Finds mule networks and layered structures | Requires entity resolution and compute capacity |
| Machine learning (supervised or unsupervised) | Learns patterns or anomalies from data | Can detect complex behaviour, can rank alerts | Needs labelled outcomes, explainability, governance, drift monitoring |
| Pre-transaction checks and real-time monitoring | Evaluates before or as a payment is executed | Prevents loss and blocks high-risk payments | Latency constraints, higher cost of false positives |
| Post-transaction (batch) monitoring | Analyses completed activity over longer windows | Captures patterns across time | Detection after funds have moved |

Most mature programs combine approaches: threshold rules for known typologies and regulatory expectations, behavioural and network analytics for unknown or evolving behaviour, and, where used, machine learning to prioritise or enrich alerts.

### Typologies and the Scenario Catalogue

Scenarios should be traceable to the firm's business-wide risk assessment. Each should map a real typology to specific data and logic.

| Typology | Typical scenario logic (illustrative) | Red flags for investigators |
| --- | --- | --- |
| Structuring | Multiple cash deposits just below a reporting or internal threshold within a short window | Repeated near-threshold deposits at different branches, split deposits by related people |
| Rapid movement of funds (pass-through) | Large inflows followed quickly by outflows with little balance retained | Minimal retention, outflows to different jurisdictions, no commercial purpose |
| Funnel and mule accounts | Many small inflows from unrelated parties (fan-in) followed by consolidated outflow, or the reverse (fan-out) | New accounts, account holder profile inconsistent with volume, shared devices or addresses |
| Cash-intensive business anomalies | Cash deposits inconsistent with the business's size, sector or declared turnover | Round-sum deposits, deposits across many locations, declining declared revenue with rising deposits |
| High-risk geography flows | Payments to or from jurisdictions rated high risk, or unusual corridors for the customer | Transactions with no business link to the location, use of intermediaries |
| Dormant account reactivation | Sudden activity after long inactivity | Immediate high-value movements, new third-party beneficiaries |
| Third-party funding | Deposits or payments by persons with no apparent link to the customer | Frequent third-party payers, inconsistent explanations |
| Trade-based anomalies | Invoice values out of line with market prices, repeated amendments, circular shipments | Over- or under-invoicing, vague goods descriptions, unrelated counterparties |
| Virtual asset exposure | Transfers to and from exchanges, mixers or high-risk wallets, rapid conversion | Frequent cash-out via crypto, chain-hopping, privacy tools |
| Scam and fraud proceeds | Inbound payments from many victims, rapid onward transfers | Newly opened accounts receiving payments with scam-related references |
| Behavioural change | Sudden shift in volume, product usage or counterparties relative to history | Change coincides with adverse media, ownership change or relocation |

#### Scenario Documentation Template

For each scenario, record the objective and typology, the risks it addresses, the data required, the detection logic, the parameters and segments, the expected alert volume, the investigator guidance, the owner, the validation date and status, and the change history. A scenario with no documented rationale cannot be defended to a regulator, and one that nobody owns will decay.

### Segmentation, Thresholds and Calibration

#### Segmentation

Customers behave differently, so a single global threshold is almost always poorly calibrated. Segments are typically defined by customer type (individual, small business, corporate, financial institution), product, risk rating, geography and expected activity. Within each segment, thresholds reflect what is normal for that group.

#### Statistical Threshold Setting

A common starting point is to set a threshold relative to the segment's distribution:

$$T = \mu + k\sigma$$

where $\mu$ is the segment mean of the monitored measure, $\sigma$ its standard deviation, and $k$ a multiplier chosen to give an alert volume the firm can investigate and a risk coverage it can defend. Percentile-based thresholds (for example the 99th percentile) are often more robust because transaction data is skewed.

**Example**

A segment of 20,000 small businesses has mean monthly cash deposits of £12,000 with a standard deviation of £4,000. The firm sets $k = 3$.

**Output**

$$T = 12{,}000 + 3 \times 4{,}000 = 24{,}000$$

Under a normal distribution, the share of customers above $\mu + 3\sigma$ is about 0.135%, so the expected alert count is $20{,}000 \times 0.00135 \approx 27$ per month. Cash deposit data is typically right-skewed with heavy tails, so the actual number will usually be higher. The firm should compare the modelled figure with the observed one and investigate the difference before relying on the parameter. The multiplier and thresholds are internal calibrations, not regulatory values.

#### Above-the-Line and Below-the-Line Testing

| Test | Question | Method |
| --- | --- | --- |
| Above-the-line (ATL) | Are the alerts being generated productive, and would a higher threshold lose useful alerts? | Review outcomes for alerts above the current threshold, and test thresholds slightly higher |
| Below-the-line (BTL) | Is activity just below the threshold also suspicious, meaning the threshold may be too high? | Sample transactions or customers below the threshold, review them as if alerted, and measure how many would warrant escalation |

**Example**

A team samples 300 customers whose activity fell just below a scenario's threshold. Reviewers find that 9 would have warranted escalation.

**Output**

$$\text{BTL productive rate} = \frac{9}{300} = 3\%$$

If the productive rate for alerts above the threshold is, say, 6%, then a BTL rate of 3% is half of that, which suggests the threshold may be excluding genuinely suspicious activity. There is no universal cut-off. The firm should define a decision rule in advance (for example, investigate lowering the threshold where BTL yield exceeds a stated fraction of ATL yield), apply it consistently, and record the outcome.

#### Tuning Governance

- Every change to a scenario, threshold, segment or model needs a documented rationale, impact analysis, independent review and approval, and a record of the effective date.
- Tuning must not be driven solely by the aim of reducing alert volumes. A reduction in volume should be accompanied by evidence that risk coverage is maintained.
- Test changes in a parallel or simulation environment before production, and monitor after release.
- Re-tune when products, customer mix, typologies or data change.

### Alert Prioritisation

Not all alerts deserve equal attention. Prioritisation combines factors such as:

- Scenario severity and typology risk.
- Customer risk rating and attributes (PEP, high-risk jurisdiction, adverse media).
- Value and velocity of the triggering activity.
- History: prior alerts, prior SARs, repeated patterns.
- Alert age against internal service levels.

Some firms use machine learning to score or rank alerts. Where this is done, the model should rank alerts for human review rather than close them or decide whether activity is suspicious, and low-ranked alerts should still be sampled to test that the ranking does not hide risk.

### Alert Investigation Workflow

```mermaid
flowchart TD
    A["Alert generated"] --> B["Automated enrichment and prioritisation"]
    B --> C["Level 1 review: understand trigger and customer profile"]
    C --> D{"Clearly explained by documented facts?"}
    D -- "Yes" --> E["Close with documented rationale"]
    D -- "No or unclear" --> F["Escalate to case: Level 2 investigation"]
    F --> G["Extended activity analysis, counterparty and external research"]
    G --> H["Request customer information if appropriate, avoiding tipping-off"]
    H --> I{"Reasonable explanation supported by evidence?"}
    I -- "Yes" --> J["Close case, update profile and risk rating"]
    I -- "No" --> K["Refer to MLRO or financial crime unit for reporting decision"]
    K --> L{"Knowledge, suspicion or reason to suspect?"}
    L -- "Yes" --> M["File SAR or STR within required timeline"]
    L -- "No" --> N["Document decision and continue monitoring"]
    M --> O["Post-filing: restrict, monitor, exit review, law enforcement requests"]
    E --> P["Quality assurance sampling"]
    N --> P
    O --> P
```

#### Investigation Steps

1. **Understand the alert.** Identify the scenario, the triggering transactions, the time window and why the system raised it.
2. **Review the customer profile.** Check KYC information, occupation or business, expected activity, source of funds and wealth, risk rating, PEP and sanctions status, prior alerts and SARs, and relationship history.
3. **Analyse the activity.** Extend the window beyond the alert period (commonly several months) to see whether the activity is new or consistent with history. Examine inflows and outflows, counterparties, geographies, channels, amounts, timing, round numbers and retention of funds. Compare with the expected profile and with peers.
4. **Gather external information.** Adverse media, company and beneficial ownership registries, property records, court records, sanctions and PEP sources, blockchain analytics for virtual assets, and open-source intelligence, within the firm's legal and data protection limits.
5. **Seek explanations where appropriate.** Ask the relationship manager or customer targeted questions and request documents. Do this carefully so that nothing discloses that a report has been made or is being considered, and consult the nominated officer or MLRO first where reporting is likely.
6. **Evaluate.** Weigh the red flags against the evidence for a legitimate explanation. A plausible explanation must be consistent with the customer's known profile and supported by information, not just asserted.
7. **Decide.** Close the alert, escalate to a case, or refer for a reporting decision.
8. **Document.** Record the facts reviewed, analysis, conclusion and reasoning in the case system so that another professional could understand and reproduce the decision.
9. **Take follow-up actions.** Update the customer profile and risk rating, adjust monitoring, restrict or exit where appropriate, and respond to law enforcement requests.

#### Illustrative Pass-Through Detection

The following illustrative script flags accounts that receive large amounts from several sources and retain very little, a common pass-through or funnel pattern. The thresholds are internal analytic parameters, and in production the logic would also apply time windows and link related accounts.

```python
from collections import defaultdict

tx = [  # (account, direction, amount, counterparty)
    ("A", "in", 15000, "P1"), ("A", "in", 12000, "P2"),
    ("A", "in", 14000, "P3"), ("A", "in", 11000, "P4"),
    ("A", "out", 30000, "X1"), ("A", "out", 20000, "X2"),
    ("B", "in", 8000, "Employer"), ("B", "out", 7200, "Shops"),
    ("C", "in", 60000, "P9"), ("C", "out", 10000, "P10"),
]

agg = defaultdict(lambda: {"in": 0, "out": 0, "fan_in": set()})
for acct, direction, amount, cp in tx:
    agg[acct][direction] += amount
    if direction == "in":
        agg[acct]["fan_in"].add(cp)

for acct, a in sorted(agg.items()):
    retention = (a["in"] - a["out"]) / a["in"]
    flag = a["in"] >= 50000 and retention <= 0.10 and len(a["fan_in"]) >= 3
    print(f"{acct}: in={a['in']:>6} out={a['out']:>6} "
          f"retention={retention:.1%} fan_in={len(a['fan_in'])} flag={flag}")
```

**Output**



```
A: in= 52000 out= 50000 retention=3.8% fan_in=4 flag=True
B: in=  8000 out=  7200 retention=10.0% fan_in=1 flag=False
C: in= 60000 out= 10000 retention=83.3% fan_in=1 flag=False
```

Account A received £52,000 from four different sources and passed on £50,000, retaining 3.8%, which fits a funnel pattern. Account B has small, ordinary salary-and-spend activity. Account C received a large single payment and kept most of it, so it does not match this typology. A flag is a lead for investigation and not a conclusion.

#### Tools and Techniques for Investigators

| Technique | Use |
| --- | --- |
| Timeline analysis | Sequence of events, links between inflow and outflow |
| Flow-of-funds mapping | Visualise origin, intermediate accounts and destination |
| Link and network analysis | Shared addresses, devices, directors, counterparties |
| Peer comparison | Test whether volumes are normal for the segment |
| Round-amount, velocity and retention metrics | Quantify patterns that suggest layering |
| Source and application of funds analysis | Compare money in with money spent, saved or transferred, adapting forensic accounting techniques |
| Document and invoice review | Test trade and commercial explanations for substance |

### Suspicion, Reporting and Tipping-Off

**Reporting standard.** Reporting thresholds differ by regime. In the United States, banks must file a SAR for transactions that meet a monetary threshold (USD 5,000 for banks) where they know, suspect or have reason to suspect the activity involves illicit funds, is designed to evade requirements, or has no apparent lawful or business purpose. In the United Kingdom, POCA requires regulated-sector staff to report when they know or suspect, or have reasonable grounds for knowing or suspecting, money laundering. Courts have treated suspicion as a state of mind that is more than a fanciful possibility, so the bar for reporting is deliberately low, and the regulated-sector offence also uses an objective test. In EU practice the equivalent standard is reasonable grounds to suspect. Check the exact wording, thresholds and sector rules that apply.

**Timing.** US SARs are generally due within 30 calendar days of initial detection of facts that may constitute a basis for filing, and the clock does not start merely because a system generated an alert. The review must still be conducted promptly. UK reporting is required as soon as practicable, and where the firm wants to proceed with an act that would otherwise be an offence it seeks a defence against money laundering (consent) and observes the statutory notice and moratorium periods.

**Tipping-off.** Do not disclose to the customer or third parties that a report has been made or is being considered, or that an investigation is under way, where this could prejudice an investigation. Customer-facing staff need scripts and escalation routes for requests for information, delayed payments and account restrictions.

**Confidentiality.** SARs and their existence are confidential. Access should be restricted, and onward sharing (for example within a group) must follow legal gateways.

#### SAR Narrative Structure

A strong narrative lets an analyst at the financial intelligence unit understand the case without reading the file.

| Element | Content |
| --- | --- |
| Summary | One or two sentences: who, what, how much, over what period, why it is suspicious |
| Subjects | Identification of customers, beneficial owners and counterparties, relationships and roles |
| Activity description | Dates, amounts, accounts, channels, counterparties, jurisdictions, in chronological order |
| Basis for suspicion | The red flags, inconsistencies with the customer profile, and the lack of reasonable explanation |
| Investigation steps and information obtained | What was reviewed, what the customer said, what external research found |
| Relevant context | Prior SARs, adverse media, PEP or sanctions information, links to other accounts |
| Actions taken | Restrictions, monitoring, exit, and any related law enforcement contact |

**Example (fictional, abbreviated)**

"Between 2 and 5 March 2026, Account A, a newly opened personal account whose declared occupation is part-time retail worker, received four payments totalling 52,000 from four unrelated individuals, followed within 48 hours by two outbound wires totalling 50,000 to two overseas companies with no apparent connection to the customer. Retention was under 4%. The customer did not provide documents supporting the source of the funds when asked. Adverse media research found no relevant information. The activity is inconsistent with the customer's profile and has no apparent economic purpose, which is consistent with a pass-through or money mule pattern."

### Case Management, Quality Assurance and Management Information

#### Case Management System Capabilities

Alert and case workflow with assignment and escalation, a full audit trail, linked alerts and customers, document attachment, SAR drafting and filing integration, deadline tracking, and reporting.

#### Quality Assurance

Independent reviewers sample closed alerts and cases against standards covering completeness of review, correctness of conclusions, quality of rationale, timeliness and tipping-off compliance. Sampling should be risk-based (more focus on high-risk scenarios and low-yield closures) with enough randomness to avoid bias.

#### Key Metrics

| Metric | Purpose |
| --- | --- |
| Alert volume by scenario and segment | Detect drift, workload and calibration issues |
| Alert age and backlog | Timeliness and capacity |
| Alert-to-case and case-to-SAR conversion | Productivity of scenarios, not a target in itself |
| Average handling time by alert type | Capacity planning |
| SAR timeliness (time from suspicion to filing) | Regulatory compliance |
| QA error rate and recurring findings | Investigation quality |
| Tuning and change log | Governance |
| Coverage matrix of typologies to scenarios | Gaps in risk coverage |

**Example (capacity planning)**

$$\text{FTE required} = \frac{\text{alerts} \times \text{average handling time}}{\text{productive hours per FTE}}$$

A firm expects 10,000 alerts per month with an average handling time of 20 minutes, and each investigator has about 120 productive hours per month after training, leave and administration.

**Output**

$$\frac{10{,}000 \times \tfrac{20}{60}}{120} = \frac{3{,}333}{120} \approx 27.8$$

About 28 full-time equivalents are needed, before allowing for complex cases, QA and management. This is an illustrative estimate, and handling times should be measured by alert type.

**Conversion rates need careful interpretation.** Suppose 400 of 10,000 alerts become cases and 120 cases lead to SARs. The alert-to-case rate is 4%, the case-to-SAR rate is 30% and the alert-to-SAR rate is 1.2%. A low rate does not by itself prove poor tuning, and a high rate may mean thresholds are too high. Judge scenarios by below-the-line testing, QA, the intelligence value of SARs and typology coverage, not by volume or conversion alone.

### Model Risk, Validation and Artificial Intelligence

Monitoring systems and any models inside them require independent validation and ongoing performance monitoring.

| Validation area | Questions |
| --- | --- |
| Data integrity | Is all relevant data complete, accurate and timely in the monitoring system? |
| Conceptual soundness | Do the scenarios and models reflect real typologies and the firm's risks? |
| Threshold and parameter analysis | Are parameters supported by data, including ATL and BTL testing and sensitivity analysis? |
| Outcomes analysis | Do alerts, cases and SARs show the system detects what it should? |
| Implementation | Does the production logic match the documented design? |
| Ongoing monitoring | Are volumes, yields and drift tracked, with triggers for re-validation? |
| Vendor models | Is there sufficient transparency, documentation and ability to test, with the firm retaining responsibility? |

For AI and machine learning components, add documented purpose, training data governance, explainability suitable to the use, bias and drift monitoring, human oversight of dispositions, and change control. Generative AI tools used to summarise cases or draft narratives need controls over accuracy, confidentiality and human review before anything is filed or relied upon.

### Special Contexts

- **Correspondent and nested relationships.** Monitor for payment patterns inconsistent with the respondent's profile, and obtain information on underlying customers where risk justifies it.
- **Trade finance.** Review documents, pricing and shipments, and combine transaction data with trade intelligence.
- **Virtual assets.** Use blockchain analytics for exposure to sanctioned, illicit or high-risk wallets and services, and apply the travel rule data received with transfers.
- **Fraud and AML convergence.** Scam proceeds and mule networks appear in both. Sharing data and typologies between fraud and AML teams improves detection, while preserving legal separation of reporting duties.
- **Cash-intensive and NPO customers.** Compare activity with declared turnover, geography of operations and funding.
- **Accountants, lawyers and trust and company service providers.** Automated transaction monitoring is rare, but obligations to scrutinise client activity and funds, including client money flows and changes in instructions, still apply. Document engagement-level monitoring and escalation to the nominated officer.

### Recent Regulatory Developments

Monitoring and reporting expectations are shifting toward effectiveness and proportionality. Verify the current position before relying on any detail.

**United States: SAR guidance (October 2025).** On 9 October 2025 FinCEN, with the federal banking agencies, published four FAQs. They state that:

- There is no requirement or expectation under the Bank Secrecy Act or its regulations to document a decision not to file a SAR. If an institution chooses to do so, a short and concise statement consistent with internal policy will usually suffice.
- A SAR filing does not by itself require a separate, dedicated review every 90 days to see whether suspicious activity has continued. Earlier guidance suggesting filings at 90-day intervals had come to be treated as a requirement, and the continuing-activity timeline (an illustrative day-150 filing for institutions that choose to follow it) is optional.
- For potential structuring, a SAR is required where the institution knows, suspects or has reason to suspect that transactions are designed to evade currency transaction reporting requirements. Structuring remains unlawful, and institutions must still maintain controls to detect it.

Firms may still choose to keep documentation of no-SAR decisions for audit and defensibility, and should consider the consequences of not doing so.

**United States: model risk (April 2026).** The Federal Reserve, OCC and FDIC issued SR 26-2 (OCC Bulletin 2026-13) on 17 April 2026, replacing the SR 11-7 framework and the prior interagency statement on model risk for BSA/AML systems (SR 21-8). The new guidance applies a materiality-based approach and covers traditional statistical models and non-generative machine learning, including those used in transaction monitoring, customer risk scoring and sanctions screening. It explicitly excludes generative and agentic AI as novel and rapidly evolving. Commentary notes that simple rules-based alert thresholds may no longer qualify as models under the revised definition, so firms should re-scope their BSA/AML system inventory and decide which tools sit in the model risk framework and which are governed more tailor-made. The agencies also signalled a forthcoming request for information on model risk and AI. Firms remain responsible for governing generative and agentic AI and for third-party risk, even if outside this guidance.

**United States: program reform.** FinCEN's April 2026 proposal to reform AML/CFT program rules would require programs to demonstrate effectiveness and not only documented process. It remains a proposal, and a final rule is expected after the comment period closed in June 2026.

**European Union: ongoing monitoring guidelines.** On 3 June 2026 the European Anti-Money Laundering Authority (AMLA) published draft guidelines under Article 26(5) of the AMLR on ongoing monitoring of business relationships. The consultation closed on 3 September 2026 and final guidelines are expected in the fourth quarter of 2026, ahead of the AMLR applying from 10 July 2027.

- The drafts have three parts: general principles, a guideline on keeping customer information up to date, and a guideline on the transaction and activity monitoring framework.
- Monitoring may include pre-transaction checks, real-time monitoring and post-transaction review, depending on the business model, and high-risk relationships and transactions must receive monitoring and scrutiny proportionate to their risk.
- Article 26(2) sets maximum intervals for updating customer information: one year for higher-risk customers subject to enhanced due diligence, and five years for others, with event-driven reviews also required.
- A system may be manual, automated or semi-automated if it effectively identifies and escalates risks. Firms using AI or advanced analytics should expect more demanding governance and explainability expectations.

### Common Pitfalls

- **Incomplete data feeds.** Products, channels or systems missing from monitoring.
- **Global thresholds** that ignore segment differences, producing noise in one segment and blind spots in another.
- **Tuning for volume reduction** without risk coverage evidence.
- **Scenario inventory without typology mapping,** so that real risks have no coverage.
- **Shallow investigations** that close alerts on assertions rather than evidence, or that only look at the alert window.
- **Alert backlogs** that push investigations beyond acceptable timeframes.
- **Weak rationale documentation,** making decisions impossible to review or defend.
- **Tipping-off through careless customer contact.**
- **Over-reliance on SAR conversion** as a performance measure.
- **Unvalidated or opaque models and vendor tools** with no ability to test.
- **No feedback loop** from investigation outcomes to scenarios, customer risk ratings and training.

### Implementation Checklist

1. Define the monitoring strategy from the business-wide risk assessment, covering products, customers, channels and geographies.
2. Map typologies to scenarios and maintain a coverage matrix with owners and documentation.
3. Establish data requirements, lineage and completeness reconciliation for every source feeding monitoring.
4. Segment customers and calibrate thresholds using data, with ATL and BTL testing.
5. Define alert prioritisation, workflow, service levels and escalation paths.
6. Write investigation standards, evidence requirements, tipping-off controls and a SAR narrative template.
7. Implement case management with audit trails, deadline tracking and SAR filing integration.
8. Run quality assurance sampling and track findings to closure.
9. Validate models and scenarios independently, and set re-validation triggers.
10. Build management information and report to senior management and the board.
11. Feed outcomes back into tuning, customer risk ratings, training and typology refresh.
12. Track legal change in each jurisdiction and update systems, procedures and training.

**Conclusion**

Transaction monitoring works when it is a system and not a software installation. Reliable data, risk-based scenarios, calibrated thresholds, disciplined investigation, defensible reporting decisions, independent validation and a feedback loop to tuning all have to operate together. Regulators in the United States and the European Union are moving toward effectiveness and proportionality, reducing some prescriptive documentation and review expectations while raising expectations for governance of models and the quality of monitoring design. Investigators and forensic accountants add the most value when they analyse the economic substance of the activity, test explanations against evidence, and document conclusions clearly enough that another professional can follow and challenge them.

**Sources**

- [FinCEN Publishes FAQs to Reduce Certain Compliance Burdens Associated with SAR Filings (Mayer Brown)](https://www.mayerbrown.com/en/insights/publications/2025/11/fincen-publishes-faqs-to-reduce-certain-compliance-burdens-associated-with-sar-filings)
- [FinCEN Relaxes Suspicious Activity Reporting Requirements Via Four New FAQs (King & Spalding)](https://www.kslaw.com/insights/articles/fincen-relaxes-suspicious-activity-reporting-requirements-via-four-new-faqs)
- [FinCEN Streamlines SAR Guidance (Morrison Foerster)](https://www.mofo.com/resources/insights/251014-fincen-streamlines-sar-guidance-new-faqs)
- [FinCEN, banking agencies clarify FAQs on suspicious activity reporting (Norton Rose Fulbright)](https://www.nortonrosefulbright.com/en/knowledge/publications/e8c1dfb5/fincen-and-federal-banking-agencies-issue-clarifying-faqs-on-suspicious-activity)
- [FinCEN: FAQs on Suspicious Activity Reporting (KPMG)](https://kpmg.com/us/en/articles/2025/fincen-faqs-on-suspicious-activity-reporting-reg-alert.html)
- [Modernizing AML Transaction Monitoring Model Risk Management (Stout)](https://www.stout.com/en/insights/article/modernizing-aml-transaction-monitoring-model-risk-management)
- [Model risk guidance update, April 2026 (PwC)](https://www.pwc.com/us/en/industries/financial-services/library/our-take/model-risk-guidance-private-fund-reporting-apr-24-2026.html)
- [SR 11-7 rescinded: model risk guidance and the AI gap (Elevate)](https://elevateconsult.com/insights/sr-11-7-rescinded-model-risk-guidance-ai-gap)
- [Model risk management: What SR 26-2 means for financial institutions (Abrigo)](https://www.abrigo.com/blog/model-risk-management-what-sr-26-2-means-for-financial-institutions/)
- [FinCEN's 2026 AML/CFT Program Reform and Section 314(b) Update (Symphony AI)](https://www.symphonyai.com/resources/fincen-aml-cft-program-nprm-section-314b-2026-guide)
- [AMLA publishes draft guidelines on ongoing monitoring under Article 26(5) AMLR (CMS)](https://cms.law/en/gbr/legal-updates/amla-publishes-draft-guidelines-on-ongoing-monitoring-under-article-26-5-amlr)
- [AMLA consults on draft guidelines on ongoing monitoring of business relationships (AMLA)](https://www.amla.europa.eu/amla-consults-draft-guidelines-ongoing-monitoring-business-relationships_de)
- [Deep Dive into Ongoing Monitoring Under AMLR (Vestlane)](https://vestlane.com/blog/amla-ongoing-monitoring-guidelines/)
- [AMLA Ongoing Monitoring: What KYC Systems Must Do (Joinble)](https://joinble.io/en/blog/amla-ongoing-monitoring-guidelines-2026)

**Related Topics**

- Suspicious activity report narrative writing and quality assurance
- Scenario design, tuning and below-the-line testing
- Customer risk rating and expected activity profiling
- Network analysis and mule account detection
- Trade-based money laundering detection
- Virtual asset transaction monitoring and blockchain analytics
- Model risk management for AML systems and AI governance
- Real-time payment monitoring and fraud-AML convergence
- Case management design and investigator productivity
- Sanctions screening alert handling
- Defence against money laundering requests and tipping-off controls
- AMLA ongoing monitoring guidelines and AMLR implementation