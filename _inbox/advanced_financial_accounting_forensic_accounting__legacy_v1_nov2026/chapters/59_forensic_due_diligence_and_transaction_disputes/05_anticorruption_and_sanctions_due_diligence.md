## Anticorruption and Sanctions Due Diligence


### Purpose and Scope

**Anticorruption due diligence** is the investigation of whether a target, partner, or intermediary has paid, offered, received, or facilitated improper advantages, and whether its controls would prevent or detect such conduct. **Sanctions due diligence** is the investigation of whether a counterparty, its owners, its jurisdictions, its goods, or its financial flows fall within the scope of economic sanctions, export controls, or trade restrictions.

The two disciplines overlap heavily in transactions and third party engagements. Both rely on beneficial ownership tracing, screening, transaction testing, and assessment of the compliance program. They differ in legal character:

| Dimension | Anticorruption | Sanctions |
| --- | --- | --- |
| Core prohibition | Improper payment or advantage to a public official or private party | Dealings with listed persons, sanctioned jurisdictions, or restricted sectors, goods, and services |
| Typical mental element | Knowledge, intent, or corrupt purpose (varies by statute). Some regimes use strict corporate liability for failure to prevent | Often strict liability in civil enforcement (for example OFAC). Criminal liability generally requires willfulness |
| Evidence pattern | Disguised payments, false books and records, intermediaries, hospitality | Ownership chains, routing through third countries, stripping of identifiers, false end-user statements |
| Key data | Payment and vendor data, contracts, government touchpoints | Ownership data, list screening, shipping and banking data, end-use certificates |
| Reference lists | Corruption perception indices, debarment lists | SDN list, EU consolidated list, UK OFSI list, UN lists, sectoral lists |

**Key Points**

- In forensic due diligence, the objective is to quantify exposure, identify successor liability, and shape deal protections, not only to confirm compliance.
- Sanctions and anticorruption regimes change frequently. Statutory and regulatory references below describe common practice and are not legal advice. Specific provisions, thresholds, and policy terms should be confirmed with counsel against current official sources.
- Findings are rarely binary. They are classified by severity, evidence quality, jurisdiction, time period, and remediation status.

### Legal and Regulatory Landscape

#### Anticorruption Regimes

| Regime | Features Relevant to Diligence |
| --- | --- |
| US Foreign Corrupt Practices Act (FCPA) | Anti-bribery provisions prohibit corrupt payments to foreign officials, directly or through third parties. Accounting provisions require accurate books and records and a system of internal accounting controls, applicable to issuers |
| UK Bribery Act 2010 | Bribing, being bribed, bribing foreign public officials, and the corporate offense of failing to prevent bribery by associated persons, with an adequate procedures defense. Covers private sector bribery |
| UK Economic Crime and Corporate Transparency Act 2023 | Failure to prevent fraud offense for in-scope large organizations, and a reformed identification doctrine for corporate criminal liability. [Unverified] Commencement dates and guidance should be confirmed |
| France Sapin II | Compliance program obligations including third party assessment, code of conduct, and accounting controls for in-scope companies |
| Brazil Clean Company Act | Strict liability for legal entities, with integrity programs as a mitigating factor |
| OECD Anti-Bribery Convention | International baseline criminalizing foreign bribery |
| UN Convention Against Corruption | Broad international framework including asset recovery |
| Local laws | Many jurisdictions criminalize domestic bribery and private commercial bribery |

#### Sanctions and Trade Control Regimes

| Regime | Features Relevant to Diligence |
| --- | --- |
| US OFAC programs | Country-based and list-based programs, SDN list, Sectoral Sanctions Identifications list, secondary sanctions risk in some programs. Reaches US persons, US-origin transactions, and in some programs non-US persons |
| OFAC 50 Percent Rule | Entities owned 50 percent or more, directly or indirectly, in the aggregate by one or more blocked persons are themselves blocked, regardless of whether listed |
| EU restrictive measures | Asset freezes, sectoral restrictions, export bans. Ownership and control tests apply, and a person may be treated as controlled in the absence of majority ownership |
| UK sanctions (OFSI and others) | Financial sanctions, ownership and control tests, strict civil liability for certain breaches |
| UN Security Council sanctions | Basis for many national implementations |
| Export controls (US EAR, ITAR, EU dual-use regulation) | End-user, end-use, and destination controls. Diversion and transshipment risk |
| Anti-boycott and import restrictions | Reporting and prohibition obligations. Forced labor import controls such as the US Uyghur Forced Labor Prevention Act [Unverified: confirm current scope] |

**Key Points**

- Sanctions jurisdictional reach turns on nexus: nationality of persons, US dollar clearing, US-origin goods or technology, and facilitation. A non-US target may still create exposure for a US or EU acquirer.
- Regulators in several jurisdictions encourage voluntary self-disclosure and cooperation, and credit remediation. Policy details differ and change, so confirm current guidance.

### Diligence Objectives in a Transaction

```mermaid
flowchart TD
    A[Deal rationale and risk profile] --> B[Jurisdiction and sector risk assessment]
    B --> C[Screening of target, owners, directors, key counterparties]
    C --> D[Compliance program assessment]
    D --> E[Transaction and books and records testing]
    E --> F[Third party and government touchpoint review]
    F --> G[Findings classification and exposure quantification]
    G --> H{Material issues?}
    H -- No --> I[Standard protections and post-closing integration]
    H -- Yes --> J[Price adjustment, specific indemnity, escrow, conditions precedent]
    J --> K{Self-disclosure or remediation required?}
    K -- Yes --> L[Counsel-led disclosure strategy and remediation plan]
    K -- No --> I
    L --> I
```

The core questions are:

1. **Historical conduct.** Has the target paid or received improper advantages, or breached sanctions, within the limitation period?
2. **Revenue dependency.** How much revenue or profit derives from contracts won or maintained through suspect means, or from sanctioned parties and territories?
3. **Control environment.** Would the controls prevent or detect misconduct, and do they work in practice?
4. **Ownership and control.** Who ultimately owns and controls the target, its joint venture partners, and key counterparties?
5. **Liability transfer.** What liabilities does the acquirer inherit, given deal structure?
6. **Remediation need.** What must be fixed before or after closing, and at what cost?

### Risk Assessment

#### Inherent Risk Drivers

| Driver | Anticorruption Relevance | Sanctions Relevance |
| --- | --- | --- |
| Geography | High-corruption jurisdictions, conflict areas | Comprehensively sanctioned territories, transshipment hubs, regions with listed counterparties |
| Sector | Extractives, defense, construction, healthcare, telecoms, infrastructure | Energy, finance, defense, shipping, dual-use technology |
| Customer type | State-owned enterprises, public tenders, licenses and permits | Government-linked entities, state-owned banks, military end-users |
| Business model | Reliance on agents, distributors, and consultants | Complex distribution chains, free trade zones, sales through intermediaries |
| Payment flows | Cash, offshore accounts, commissions | Third-country payers, non-bank channels, barter, crypto-assets |
| Products and technology | Licenses and approvals | Dual-use items, controlled software and technology, encryption |

#### Quantitative Risk Scoring

A weighted score supports prioritization of workstreams and sample sizing.

$$R = \sum_{i=1}^{n} w_i s_i, \qquad \sum_{i=1}^{n} w_i = 1$$

[Inference] Weights and anchors are judgmental and should be calibrated to the deal. Country indices (for example Transparency International's Corruption Perceptions Index) are useful inputs but are imperfect proxies and should not be the sole driver.

**Example**

| Factor | Weight | Score (1 to 5) | Weighted |
| --- | --- | --- | --- |
| Country risk | 0.25 | 5 | 1.25 |
| Government customers | 0.20 | 5 | 1.00 |
| Use of agents | 0.15 | 4 | 0.60 |
| Sanctions nexus (ownership, geography, goods) | 0.20 | 3 | 0.60 |
| Prior allegations | 0.10 | 2 | 0.20 |
| Compliance program maturity (inverse) | 0.10 | 4 | 0.40 |
| **Total** | **1.00** |  | **4.05** |

A score above an agreed threshold (for example 3.5) triggers extended diligence with forensic testing. The threshold is a program design choice.

### Sanctions Due Diligence Techniques

#### Screening Scope

Screen the following parties and attributes:

- The target entity and all subsidiaries and branches.
- Directors, officers, and beneficial owners, plus relatives and close associates where relevant to politically exposed person risk.
- Joint venture partners, major customers, major suppliers, agents, banks, shipping agents, and vessels.
- Addresses, ports, IP addresses, and countries of operation or transit.
- Products against export control classifications and restricted-party lists.

#### Ownership Aggregation

Effective ownership through a chain multiplies the percentages at each link, and stakes held through separate chains are summed.

$$O_{eff} = \sum_{c=1}^{C} \prod_{k=1}^{m_c} p_{c,k}$$

where $C$ is the number of ownership chains from the owner to the entity, $m_c$ is the number of links in chain $c$, and $p_{c,k}$ is the ownership percentage at link $k$ of chain $c$.

**Example**

Two blocked persons, Person P and Person Q, hold interests in Target T:

| Owner | Chain | Link Percentages | Effective Stake |
| --- | --- | --- | --- |
| Person P | P to Holdco 1 to T | 70%, 40% | 28% |
| Person P | P to T directly | 10% | 10% |
| Person Q | Q to Holdco 2 to T | 50%, 30% | 15% |

$$O_P = 0.70 \times 0.40 + 0.10 = 0.38$$



$$O_Q = 0.50 \times 0.30 = 0.15$$

Aggregate blocked ownership is $0.38 + 0.15 = 0.53$, or 53 percent. Under an aggregation rule of the OFAC type, Target T would be treated as blocked even though neither individual holds 50 percent and T is not itself listed. [Unverified] Confirm the current rule and applicable guidance, because other regimes apply control tests that can capture entities below 50 percent ownership.

```mermaid
flowchart TD
    P[Person P - blocked]
    Q[Person Q - blocked]
    H1[Holdco 1]
    H2[Holdco 2]
    T[Target T - not listed]
    P -->|70%| H1
    H1 -->|40%| T
    P -->|10% direct| T
    Q -->|50%| H2
    H2 -->|30%| T
```

#### Name Matching

Screening engines use fuzzy matching and transliteration handling. A common similarity measure based on Levenshtein distance $d_L$ is:

$$\text{Sim}(a,b) = 1 - \frac{d_L(a,b)}{\max(|a|,|b|)}$$

Matches above a threshold are adjudicated using secondary identifiers such as date of birth, nationality, passport or registration number, and address. Each dismissal of a potential match should be documented with reasoning.

#### Evasion Typologies

| Typology | Description | Detection Approach |
| --- | --- | --- |
| Ownership restructuring | Transfer of shares to relatives, nominees, or newly formed entities just before or after designation | Review historical ownership changes against designation dates |
| Transshipment and diversion | Goods routed via intermediate countries to conceal final destination | Compare shipping records, customs data, and end-user certificates. Look for unusual volume growth in hub jurisdictions |
| Front and shell companies | Entities lacking operations used to contract and pay | Registry age, staff and premises checks, bank account history |
| Payment routing | Third-country payers, netting, use of intermediaries to obscure origin | Payment tracing, SWIFT message review, payer-payee mismatch analysis |
| Document manipulation | Altered invoices, bills of lading, or origin certificates | Cross-check documents with independent shipping and customs data |
| Stripping | Removal of identifiers from payment messages | Review message formats and internal payment instructions |
| Vessel behavior | AIS disabling, ship-to-ship transfers, flag changes | Maritime tracking analysis |
| Virtual assets | Use of cryptoassets for settlement | Blockchain analytics, wallet screening |

#### Sanctions Exposure Quantification

For a target with revenue linked to potentially prohibited activity:

$$X = \sum_{j} \left( Rev_j \times m_j \times \phi_j \right) + F + C_{rem}$$

where $Rev_j$ is revenue from stream $j$, $m_j$ is its margin, $\phi_j$ is the probability or proportion that the stream is prohibited or must be wound down, $F$ is expected penalties, and $C_{rem}$ is remediation cost. [Inference] The framework is a simplification. Penalty ranges depend on regulator guidelines, voluntary self-disclosure credit, egregiousness, and cooperation, and should be modeled with counsel.

**Example**

| Stream | Revenue (USD m) | Margin | Prohibited Proportion | Exposure |
| --- | --- | --- | --- | --- |
| Distributor A, sanctioned region | 18.0 | 0.25 | 1.00 | 4.50 |
| Distributor B, possible diversion | 10.0 | 0.30 | 0.40 | 1.20 |
| Direct sales | 72.0 | 0.28 | 0.00 | 0.00 |

Annual lost profit exposure is $4.50 + 1.20 + 0 = 5.70$. With expected penalties $F = 6.0$ and remediation $C_{rem} = 1.5$:

$$X = 5.70 + 6.0 + 1.5 = 13.2$$

The 13.2 million estimate separates recurring profit at risk (5.70 per year) from one-off items (7.50). For valuation, the recurring portion should be capitalized using the deal multiple, not simply added once.

### Anticorruption Due Diligence Techniques

#### Government Touchpoint Mapping

Identify every interaction with public officials or state-owned entities:

| Touchpoint | Examples | Risk Indicator |
| --- | --- | --- |
| Licenses and permits | Operating licenses, environmental approvals, import permits | Use of expediters, unexplained fast approvals |
| Customs and logistics | Clearance, inspections | Facilitation payments, high freight forwarder fees |
| Public procurement | Tenders, framework contracts | Single-bidder awards, post-award amendments, unusual margins |
| Tax and regulatory | Audits, inspections, disputes | Settlements without clear basis |
| State-owned customers | National oil companies, public utilities, hospitals | Intermediary involvement, side agreements |
| Employment of officials | Hiring relatives, advisory roles | Appointments coinciding with favorable decisions |

#### Payment and Books and Records Testing

Corruption is usually hidden in accounting through mislabeling, false invoices, off-book funds, or inflated payments to intermediaries. Forensic testing targets these patterns.

| Test | Objective |
| --- | --- |
| Vendor master analytics | Detect vendors sharing addresses or bank accounts with employees or officials, recently created vendors, missing tax IDs, PO boxes |
| Commission analysis | Compare commission rates, success fees, and total payments to benchmarks and contract terms |
| Round-sum and threshold analysis | Payments just below approval limits, round amounts, split invoices |
| Jurisdiction mismatch | Payments to accounts in countries unrelated to the service location |
| Journal entry testing | Manual entries to consulting, marketing, commissions, or miscellaneous accounts, especially near period end |
| Gifts, travel, hospitality, and entertainment | Spend on officials, tested against policy and local law |
| Donations and sponsorships | Links to officials, recipients proposed by officials |
| Petty cash and cash disbursements | Unusual cash withdrawals, missing support |
| Reconciliation of contract to payment | Payments without milestone evidence |
| Revenue concentration around awards | Spikes in payments or margin shortly before or after government awards |

**Example (illustrative SQL for intermediary payments tied to government awards)**

Table and column names are hypothetical and must be adapted to the actual ERP schema.

```sql
-- Intermediary payments within 90 days before or after a public tender award,
-- flagging commission rates above a benchmark of 12 percent.
SELECT a.agent_id,
       v.vendor_name,
       t.tender_id,
       t.award_date,
       p.payment_date,
       p.amount                         AS payment_amount,
       t.contract_value,
       ROUND(p.amount / t.contract_value * 100, 2) AS commission_pct
FROM agent_payments p
JOIN agents a        ON a.agent_id = p.agent_id
JOIN vendor_master v ON v.vendor_id = a.vendor_id
JOIN tenders t       ON t.tender_id = p.tender_id
WHERE t.buyer_type = 'PUBLIC'
  AND p.payment_date BETWEEN t.award_date - INTERVAL '90' DAY
                         AND t.award_date + INTERVAL '90' DAY
  AND (p.amount / t.contract_value) > 0.12
ORDER BY commission_pct DESC;
```

#### Commission Reasonableness

$$E_{c} = \left(r_{actual} - r_{bench}\right) \times V$$

where $r_{actual}$ is the actual commission rate, $r_{bench}$ is the benchmark rate, and $V$ is the contract value. An excess is not proof of corruption, but unexplained excess without documented services is a recognized red flag.

**Example**

| Agent | Contract Value (USD m) | Actual Rate | Benchmark | Excess (USD m) |
| --- | --- | --- | --- | --- |
| Agent 1 | 40.0 | 15% | 8% | 2.80 |
| Agent 2 | 25.0 | 9% | 8% | 0.25 |
| Agent 3 | 60.0 | 8% | 8% | 0.00 |

Agent 1's excess of $0.07 \times 40.0 = 2.80$ million is prioritized for transaction-level testing and interviews.

#### Statistical Screening

Benford's Law can support initial screening of large populations of payment amounts. The expected frequency of leading digit $d$ is:

$$P(d) = \log_{10}\left(1 + \frac{1}{d}\right)$$

with the chi-square goodness-of-fit statistic:

$$\chi^2 = \sum_{d=1}^{9} \frac{(O_d - E_d)^2}{E_d}$$

Deviation is a prompt for further review, not evidence of fraud, because fixed fees, approval thresholds, and narrow ranges naturally depart from the expected distribution.

#### Review of Counterparties and Intermediaries

For each material agent, distributor, or consultant, test:

- Documented business rationale and selection process.
- Ownership and relationships to officials.
- Evidence of services performed (reports, communications, deliverables).
- Payment mechanics (account location, entity name, currency, timing).
- Contract terms (compliance clauses, audit rights, termination).
- Historical diligence quality and whether red flags were resolved independently.

### Compliance Program Assessment

Assessments follow frameworks such as the US DOJ Evaluation of Corporate Compliance Programs, the DOJ and SEC FCPA Resource Guide, the UK Ministry of Justice Bribery Act guidance (six principles), and OFAC's Framework for Compliance Commitments. [Unverified] Confirm current versions of these documents.

| Element | Assessment Questions | Evidence |
| --- | --- | --- |
| Risk assessment | Is it current, documented, and used to allocate resources? | Risk assessment documents, update history |
| Policies and procedures | Do they cover gifts, hospitality, facilitation payments, donations, third parties, sanctions screening, and export controls? | Policy set, version control |
| Management commitment | Do leaders model compliance and resist pressure for revenue over integrity? | Board minutes, communications, decisions on declined deals |
| Autonomy and resources | Does compliance have authority, seniority, budget, and data access? | Organization chart, headcount, budget |
| Training and communication | Is training risk-based and effective? | Completion rates, testing, content |
| Incentives and discipline | Are violations disciplined consistently, and are incentives aligned with compliance? | Disciplinary records, bonus criteria |
| Third party management | Is diligence risk-based and does approval gate payment? | Sample files, payment linkage |
| Monitoring and testing | Are controls tested and findings remediated? | Audit reports, remediation tracking |
| Investigation and reporting | Are allegations investigated independently and root causes addressed? | Case logs, hotline data |
| Sanctions controls | Is screening automated, calibrated, and covering ownership and geolocation? | Screening configuration, alert dispositions |
| Data and technology | Are data sources reliable and integrated into ERP and banking? | System documentation |

#### Control Effectiveness Scale

| Rating | Meaning |
| --- | --- |
| 1 Absent | No documented control |
| 2 Designed only | Documented but not operating |
| 3 Partially effective | Operating inconsistently or with exceptions |
| 4 Effective | Operating consistently with minor exceptions |
| 5 Strong | Operating consistently, tested, and continuously improved |

Where the program is rated 1 to 2 in a high-risk operation, the diligence team typically expands transaction testing and proposes enhanced post-closing remediation.

### Investigative Procedures

1. **Document and data collection.** Obtain contracts, ledgers, payment files, vendor master data, expense records, board and committee minutes, compliance files, hotline logs, internal audit reports, and prior investigation reports.
2. **Management and key personnel interviews.** Sales, finance, procurement, and compliance leaders. Interview protocols should respect local employment and privacy law.
3. **Data analytics.** Full-population testing where data permits.
4. **Email and communications review.** Targeted keyword and network analysis, subject to legal and data protection constraints. Terms commonly examined include references to facilitation, "success fee," cash, and requests to avoid documentation.
5. **Public source and adverse media research.** Multilingual searches, court records, procurement databases, and leaked-data repositories (treated as leads).
6. **Third party verification.** Registry confirmation, bank confirmations, site visits, and reference checks.
7. **Sanctions-specific testing.** Customer and order screening, shipping document review, bank statement review for sanctioned nexus, and review of license applications.
8. **Findings synthesis.** Classify by severity, time period, quantification, evidence reliability, and remediation status.

**Key Points**

- In pre-signing diligence, access is often limited. Teams use red-flag reviews, management presentations, sampling, and public data. In such cases, findings should state the limits of work performed.
- Where credible evidence of past misconduct appears, escalate to legal counsel quickly for decisions on privilege, investigation, disclosure, and the effect on the transaction.

### Findings Classification and Exposure

| Severity | Description | Typical Response |
| --- | --- | --- |
| Critical | Evidence of ongoing or recent bribery or sanctions breach with senior involvement, or material revenue tainted | Pause or renegotiate. Specific indemnity, escrow, condition precedent, or walk away. Counsel-led disclosure analysis |
| High | Credible indicators with incomplete evidence, or confirmed isolated breaches with remediation needed | Extended review, price adjustment or indemnity, remediation plan |
| Medium | Control weaknesses or historical incidents with limited impact | Warranties, post-closing remediation, monitoring |
| Low | Documentation gaps or minor policy deviations | Standard integration actions |

#### Expected Loss Framework

$$\Delta V = \sum_{k} p_k \times \left(F_k + D_k + L_k\right) + C_{rem}$$

where for each finding $k$, $p_k$ is the probability that the matter is established and results in enforcement or loss, $F_k$ is expected fines and penalties, $D_k$ is expected disgorgement, $L_k$ is lost value (revenue or contracts), and $C_{rem}$ is remediation cost. [Inference] Parameters are judgmental, ranges should be tested through sensitivity analysis, and the results are inputs to negotiation, not predictions.

**Example**

| Finding | $p_k$ | $F_k$ | $D_k$ | $L_k$ | Expected Loss |
| --- | --- | --- | --- | --- | --- |
| Agent 1 payments linked to tender awards | 0.35 | 10.0 | 6.0 | 12.0 | 9.80 |
| Sanctioned-region distributor | 0.60 | 4.0 | 2.0 | 8.0 | 8.40 |
| Weak gifts and hospitality controls | 0.10 | 1.0 | 0.0 | 0.0 | 0.10 |

Subtotal: $9.80 + 8.40 + 0.10 = 18.30$. With remediation cost $C_{rem} = 4.0$:

$$\Delta V = 18.30 + 4.0 = 22.30$$

The expected adjustment of 22.30 million supports negotiation of a price reduction, a specific indemnity with escrow, or conditions precedent requiring termination of identified relationships before closing.

### Transaction Structuring and Deal Protections

| Protection | Application |
| --- | --- |
| Representations and warranties | Compliance with anticorruption, sanctions, export, and AML laws. No government officials as owners. No prior violations. Accuracy of books and records |
| Specific indemnity | For identified matters, with survival beyond general warranty periods |
| Escrow or holdback | Funds retained against indemnified matters |
| Price adjustment | Reflecting expected loss and recurring profit at risk |
| Conditions precedent | Termination of specific third parties, remediation steps, regulatory clearances, or sanctions licenses |
| Interim covenants | Prohibition on new government-sensitive engagements between signing and closing |
| Termination rights | Triggered by discovery of material violations |
| Warranty and indemnity insurance | Typically excludes known matters and may exclude bribery and sanctions or require specific underwriting. [Unverified] Market practice varies by insurer and period |
| Asset versus share deal | Asset purchases may limit inherited liability. Share purchases generally carry historical liabilities. Successor liability doctrines vary by jurisdiction |
| Sanctions clauses | Compliance covenants, termination rights, and allocation of risk if a counterparty is later designated |

### Post-Closing Integration and Remediation

```mermaid
flowchart LR
    A[Day 1: policy adoption and communications] --> B[First 30 days: risk assessment and third party inventory]
    B --> C[First 90 days: rescreening and high-risk third party review]
    C --> D[First 180 days: training, controls implementation, system integration]
    D --> E[First 12 months: audit and testing of high-risk areas]
    E --> F[Ongoing: monitoring and periodic reassessment]
```

- Apply the acquirer's code of conduct and policies on a defined timeline.
- Rescreen all third parties, customers, and ownership structures against current lists.
- Terminate, restructure, or place conditions on relationships that fail diligence.
- Wind down prohibited activity in accordance with applicable licenses and wind-down authorizations.
- Evaluate with counsel whether to self-disclose to authorities. Regulators generally weigh timeliness, cooperation, and remediation, and policies, including those for M&A, change over time. [Unverified] Confirm current self-disclosure policies and any timing safe harbors.
- Conduct a post-closing audit of high-risk areas and document the remediation record.

### Worked Example: Acquisition of a Regional Equipment Manufacturer

**Example**

An acquirer plans to purchase 100 percent of Lakeshore Industrial Ltd. for an enterprise value of USD 200 million. Lakeshore sells heavy equipment through distributors in several high-risk jurisdictions and bids on public infrastructure tenders.

**Step 1. Risk assessment.** The weighted risk score is 4.1, so extended diligence is applied. Workstreams cover ownership and sanctions screening, agent payments, public tenders, and compliance program assessment.

**Step 2. Sanctions screening results.**

| Finding | Detail | Assessment |
| --- | --- | --- |
| Minority shareholder | 15 percent holder is a company whose indirect owner was designated after the investment | Aggregate blocked ownership below 50 percent, so no blocking under an ownership-only test. Requires counsel review under control-based regimes and for reputational and financing implications |
| Distributor in a neighboring country | Sales volume grew 340 percent in 18 months after sanctions on a nearby territory | Possible diversion. Enhanced review of end-user certificates and shipping records |
| End-user certificates | Sample of 40. In 9, the stated end user could not be verified | 22.5 percent exception rate, so extend testing |

$$\text{Exception rate} = \frac{9}{40} = 22.5\%$$

**Step 3. Anticorruption results.**

| Finding | Detail | Assessment |
| --- | --- | --- |
| Agent commissions | Two agents paid 14 to 16 percent against a benchmark of 8 percent on public tenders | Excess requires explanation |
| Payments to third-country accounts | 11 payments totaling USD 3.1 million to accounts outside the service country | Red flag. Requires contract and deliverable review |
| Missing deliverables | For one agent, no reports or communications supporting USD 1.4 million of fees | Possible sham services |
| Journal entries | Quarter-end manual entries to "consulting" with limited support | Further testing and interviews |

**Step 4. Revenue at risk.**

| Stream | Revenue (USD m) | Margin | Proportion at Risk | Annual Profit at Risk |
| --- | --- | --- | --- | --- |
| Public tenders won with Agents 1 and 2 | 45.0 | 0.30 | 0.50 | 6.75 |
| Neighboring-country distributor | 20.0 | 0.25 | 0.40 | 2.00 |

Annual profit at risk is $6.75 + 2.00 = 8.75$ million. If the deal multiple is 8 times EBITDA, and the profit at risk is assumed to equate to EBITDA, the capitalized value at risk is:

$$8.75 \times 8 = 70.0$$

[Inference] This upper-bound view assumes the entire at-risk profit is lost permanently, which is unlikely. Scenario analysis with partial retention, replacement business, and wind-down timing should refine the estimate.

**Step 5. Expected loss and deal response.** Counsel and the forensic team assess probabilities and penalty ranges and arrive at an expected loss of 22.3 million (using the framework above). The recommended response is a combination of:

- Specific indemnity capped at USD 40 million with a USD 15 million escrow for 36 months.
- Condition precedent requiring termination of the two agents and suspension of the neighboring-country distributor pending review.
- Price reduction of USD 10 million reflecting recurring profit uncertainty.
- Pre-closing sanctions review of the minority shareholder with counsel.
- Post-closing remediation plan with 12-month audit.

**Output**

| Item | Result |
| --- | --- |
| Risk tier | Extended diligence |
| Critical findings | 0 |
| High findings | 2 (agent payments, distributor diversion) |
| Medium findings | 2 (compliance controls, journal entries) |
| Expected loss estimate | USD 22.3 million (judgmental) |
| Deal response | Indemnity, escrow, conditions precedent, price adjustment, remediation |

The figures are illustrative and the capitalization and probability assumptions are for demonstration only.

### Reporting and Documentation

A diligence report generally includes:

1. **Scope and limitations.** Work performed, sources, access constraints, reliance, and privilege arrangements.
2. **Executive summary.** Key findings by severity and recommended actions.
3. **Methodology.** Risk assessment, screening, testing, and sampling approach.
4. **Findings.** Facts, evidence, quantification, and cross-references to source documents.
5. **Exposure analysis.** Scenario and sensitivity ranges.
6. **Compliance program assessment.** Ratings against framework elements.
7. **Recommendations.** Deal protections, remediation steps, and timelines.
8. **Appendices.** Screening hit dispositions, data analytics outputs, interview summaries, and document indexes.

Distinguish facts (documented evidence), inferences (analysis), and unverified allegations, and avoid conclusions of legal liability, which are for counsel and authorities.

### Ethical, Legal, and Practical Constraints

- Comply with data protection, labor, banking secrecy, state secrets, and blocking statute restrictions, which can limit data transfers and disclosures. Some jurisdictions have blocking or anti-compliance rules that conflict with sanctions requirements.
- Do not use unlawful investigative methods, including through investigative vendors. Contractually require lawful methods.
- Structure investigations under legal privilege where appropriate, recognizing privilege differs by jurisdiction and that business-purpose diligence may not be privileged.
- Treat adverse media and leaked data as leads, not conclusions. Corroborate before reporting.
- Maintain independence from deal sponsors, and manage conflicts.
- Preserve evidence and avoid actions, such as tipping off or deleting data, that could prejudice investigations.
- Consider whistleblower protections and anti-retaliation obligations when conducting interviews.

### Common Pitfalls

- Screening only the target entity and not owners, directors, and counterparties.
- Treating ownership under 50 percent as safe without evaluating control tests, aggregation, and reputational risk.
- Relying on self-certifications and questionnaires without verification.
- Accepting commission rates or intermediary use without business rationale.
- Ignoring shipping, customs, and end-user data in sanctions testing.
- Using sampling methods that do not target high-risk transactions.
- Failing to rescreen between signing and closing, when new designations may occur.
- Overreliance on country indices as proxies for transaction-level risk.
- Quantifying exposure using only fines while ignoring lost revenue, remediation cost, and management distraction.
- Failing to match diligence findings to contract protections.
- Delaying remediation after closing and losing the benefit of prompt-action credit.
- Treating the compliance policy set as evidence of effectiveness without testing operation.

**Conclusion**

Anticorruption and sanctions due diligence integrates legal analysis, ownership and screening work, forensic testing of payments and records, and assessment of the compliance program. The central deliverables are an evidence-based view of historical conduct and control quality, a quantified exposure range tied to revenue dependency and penalties, and deal protections and remediation steps proportional to the risk. Because both legal regimes and enforcement policies evolve, findings should be framed with explicit limits, escalated promptly to counsel when credible misconduct appears, and documented so that decisions can be defended to regulators, counterparties, and courts.

**Related Topics**

- Foreign Corrupt Practices Act: Anti-Bribery and Accounting Provisions
- UK Bribery Act and Adequate Procedures
- OFAC Sanctions Programs and the 50 Percent Rule
- EU and UK Sanctions Ownership and Control Tests
- Export Controls and End-Use Diversion Risk
- Beneficial Ownership Tracing and Transparency Registers
- Politically Exposed Persons and Government Touchpoint Mapping
- Trade-Based Money Laundering and Transshipment Typologies
- Forensic Data Analytics for Procure-to-Pay and Commission Testing
- Voluntary Self-Disclosure and Cooperation Credit
- Deal Protections: Indemnities, Escrow, and W&I Insurance
- Post-Acquisition Compliance Integration and Remediation Monitoring