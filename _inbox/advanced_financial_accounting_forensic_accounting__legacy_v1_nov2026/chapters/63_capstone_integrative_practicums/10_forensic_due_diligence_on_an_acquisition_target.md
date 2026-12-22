## Forensic Due Diligence on an Acquisition Target


### Scope and Learning Outcomes

This reference covers the planning, execution, analysis, reporting, and deal-protection phases of forensic due diligence (FDD) on an acquisition target. FDD is a targeted investigation, conducted before signing, between signing and closing, and after closing, to detect fraud, financial reporting manipulation, corruption, sanctions and trade violations, related-party abuse, and integrity risks that ordinary financial due diligence and audits are not designed to surface. It combines forensic accounting analytics, integrity research on people and entities, compliance assessment, and legal and accounting consequences for price and contract terms.

After working through this material, a practitioner should be able to:

- Distinguish forensic due diligence from financial due diligence, quality of earnings (QoE) analysis, audit, and compliance due diligence, and design an engagement that fits the deal's risk profile and time constraints.
- Build a risk-based scope and an evidence plan, including access, privilege, data protection, and antitrust constraints.
- Execute the main workstreams: principal and entity integrity, financial statement integrity, revenue and cash testing, journal entry analytics, third-party and anti-corruption review, related-party mapping, working capital and net debt scrutiny, and compliance program assessment.
- Apply quantitative screens (Beneish M-score, days sales outstanding, cash conversion, Benford, discovery sampling) and interpret their limits.
- Translate findings into valuation adjustments, contract protections, and a post-closing remediation plan.
- Report findings with calibrated evidence grading and deal implications.

All monetary amounts in worked examples are in USD millions unless stated otherwise. All names and facts in the worked case are fictional. Regulatory points, enforcement policies, and thresholds vary by jurisdiction and change over time, so verify against current authoritative text before relying on them in a live transaction.

---

### Conceptual Foundation

#### What Forensic Due Diligence Is and Is Not

| Dimension | Financial due diligence and QoE | Forensic due diligence | Statutory audit |
| --- | --- | --- | --- |
| Primary question | What are sustainable earnings, net debt, and working capital? | Are the numbers, people, and practices trustworthy, and is there evidence of fraud, corruption, or concealment? | Are the financial statements free of material misstatement, in all material respects? |
| Posture | Analytical, normalizing | Skeptical, hypothesis-driven | Risk-based assurance within materiality |
| Typical output | Adjusted EBITDA, net debt, NWC peg | Red-flag report, evidence-graded findings, exposure estimates | Opinion on financial statements |
| Assurance | None (agreed-upon or advisory) | None (advisory, limited by access) | Reasonable assurance |
| Scope drivers | Deal valuation | Integrity, compliance, fraud risk, legal exposure | Regulatory and contractual requirements |

An audit opinion is not a substitute. Auditors test materiality-driven assertions on samples, rely on management representations, and are not designed to detect all fraud or illegal acts. Forensic work probes below materiality thresholds on qualitative grounds (for example, illegal payments and management override are significant regardless of size), but it operates with constrained access and time, so it produces indicators and exposure ranges, not verdicts.

#### Why M&A Raises Fraud and Liability Risk

1. **Incentives to inflate.** Sellers are paid on a multiple of earnings, so each dollar of overstated EBITDA multiplies into enterprise value. The seller's incentive during a sale process is to accelerate revenue, defer costs, and add back recurring costs.
2. **Information asymmetry.** The buyer sees what the data room shows, usually in curated form.
3. **Successor liability.** In a stock acquisition or merger, the acquirer inherits the target's legal liabilities, including pre-closing bribery, sanctions, and tax violations. Asset deals can narrow, but do not reliably eliminate, successor liability, particularly where the buyer continues the business.
4. **Integration pressure.** Deal timelines and synergy targets create pressure to accept explanations rather than test them.
5. **Concealment around diligence.** Management may suspend questionable practices or paper over them (backdated contracts, manufactured approvals) before a visit.

#### The Fraud Triangle Applied to Targets

| Element | Target-side indicators |
| --- | --- |
| Pressure | Missed forecasts, covenant stress, earn-out or sale-driven bonuses, private equity exit horizons, personal financial strain among executives |
| Opportunity | Weak segregation of duties, dominant founder or CEO, manual consolidation, override of controls, remote subsidiaries, reliance on intermediaries |
| Rationalization | "Everyone in this market pays," "we will make it up next quarter," "the auditors approved it" |

**Key Points**

- FDD is hypothesis-driven: every red flag is tested against innocent explanations before being escalated.
- FDD findings are decision inputs. They change price, structure, protections, or whether to proceed.
- Limited access means absence of findings is not evidence of absence of fraud.

---

### Engagement Design and Governance

#### Phased Approach

```mermaid
flowchart TD
    A["Phase 0: Deal thesis and risk profiling"] --> B["Phase 1: Pre-LOI desktop review: public records, integrity screens, financial statement analytics"]
    B --> C{"Material red flags?"}
    C -->|"None or explainable"| D["Phase 2: Confirmatory diligence in data room: transaction testing, third parties, related parties"]
    C -->|"Significant"| C1["Escalate: re-scope, price, structure, or stop"]
    C1 --> D
    D --> E["Phase 3: Signing: contract protections, specific indemnities, conditions, covenants"]
    E --> F["Phase 4: Pre-closing: bring-down review, interim compliance covenants, closing balance sheet focus"]
    F --> G["Phase 5: Post-closing 100-day program: targeted forensic review, remediation, disclosure decisions"]
    G --> H["Phase 6: Purchase price allocation, measurement period, claims and adjustment disputes"]
```

| Phase | Typical timing | Key activities | Access level |
| --- | --- | --- | --- |
| 0 and 1 | Before or at letter of intent | Public record and open-source research, integrity screens on principals, analytics on audited statements, customer and market analysis | Public and limited seller information |
| 2 | Exclusivity period | Data room review, transaction testing, third-party review, management interviews, forensic data analytics | Data room, management presentations, selected systems extracts |
| 3 | Signing | Negotiation of protections informed by findings | Same |
| 4 | Signing to closing | Bring-down procedures, monitoring of interim conduct, closing balance sheet preparation | Increased as permitted |
| 5 | First 100 days | Full system access, email review, interviews, controls testing, remediation | Full, as owner |

#### Engagement Letter, Privilege, and Reliance

- Engage the forensic team through outside counsel where possible, so that analysis prepared to give legal advice has a better chance of privilege protection. [Inference] The extent to which privilege applies depends on jurisdiction and facts, so obtain legal advice before structuring communications.
- Define objectives, scope, procedures, deliverables, timelines, access assumptions, limitations, and reliance (who may rely on the report). Reliance by lenders, insurers, or co-investors requires explicit terms.
- State that procedures are not an audit or review and provide no assurance.
- Set protocols for evidence preservation, reporting of urgent findings (for example, an ongoing bribery scheme or imminent harm), and escalation to counsel and the deal sponsor.

#### Legal and Practical Constraints

| Constraint | Practical implication |
| --- | --- |
| Antitrust gun-jumping and information exchange | Competitively sensitive data between competitors should flow through clean teams with controlled access before closing; coordinate with antitrust counsel |
| Data protection and cross-border transfer | Review personal data under applicable law (for example, GDPR), use minimization, anonymization, and transfer mechanisms; some email review is not feasible pre-closing |
| Employment and interview rules | Give appropriate warnings when counsel conducts interviews, avoid retaliation against whistleblowers, and respect works council and labor law requirements |
| Ethical research boundaries | Use lawful sources; do not use pretexting, unauthorized access, or deception to obtain private information |
| Seller confidentiality | Non-disclosure agreements restrict contacting customers, suppliers, or employees; obtain consent before outreach |
| Privilege and work product | Control distribution lists, mark documents, and avoid forwarding reports beyond authorized parties |
| Time pressure | Prioritize by risk, report preliminary red flags early, and disclose limitations explicitly |

---

### Risk-Based Scoping

#### Target Risk Profile

| Factor | Higher-risk characteristics |
| --- | --- |
| Geography | Operations or sales in high corruption-risk, sanctioned, or weak rule-of-law jurisdictions |
| Third parties | Heavy use of agents, distributors, resellers, customs brokers, consultants |
| Government touchpoints | Government customers, licenses, permits, customs clearance, state-owned enterprises |
| Industry | Defense, extractives, healthcare, construction, telecoms, financial services, crypto and payments |
| Financial patterns | Revenue growth outliers versus peers, quarter-end spikes, cash conversion below earnings, aggressive adjusted metrics |
| Governance | Dominant founder, weak board or audit committee, auditor changes, frequent CFO turnover |
| Controls | Manual processes, decentralized subsidiaries, weak vendor master data, no hotline or ignored hotline reports |
| Ownership | Complex or opaque structures, nominee shareholders, offshore holding companies |
| History | Prior investigations, restatements, litigation, regulatory correspondence, whistleblower claims |

#### Scoping Matrix

| Risk area | Inherent risk (H/M/L) | Evidence available | Procedures | Priority |
| --- | --- | --- | --- | --- |
| Revenue recognition |  |  | Cutoff, side letters, returns, cash tracing |  |
| Third-party payments and bribery |  |  | Payment testing, contract review, due diligence files |  |
| Related parties and conflicts |  |  | Vendor master analytics, ownership search |  |
| Management integrity |  |  | Background research, litigation, regulatory |  |
| Sanctions and trade |  |  | Screening, ownership analysis, shipment review |  |
| Working capital and net debt |  |  | Trend and cutoff, supplier terms, factoring |  |

Rate inherent risk first, then map to procedures and available evidence. Where inherent risk is high and evidence thin, plan confirmatory work and contract protections rather than relying on comfort from analytics.

---

### Workstream 1: Integrity Due Diligence on Principals and Entities

#### Subjects

Owners and beneficial owners, directors, senior officers, key sales and procurement leaders, significant intermediaries, major customers and suppliers, and the target's corporate structure.

#### Research Sources and Tests

| Source | Purpose |
| --- | --- |
| Corporate registries, beneficial ownership registers | Verify ownership chain, directors, formation dates, address and registered-agent overlaps |
| Court dockets, regulatory enforcement databases, debarment lists | Litigation history, sanctions, exclusions |
| Sanctions, politically exposed person (PEP), and watchlists | Direct and indirect ownership and control; ownership aggregation rules of applicable sanctions regimes |
| Adverse media in local languages | Allegations, investigations, reputational issues |
| Professional licenses, education, employment history | Credential misrepresentation, prior employers' issues |
| Property, UCC and lien filings, bankruptcy records | Financial stress, undisclosed encumbrances |
| Domain, website, and social media analysis | Operating substance of counterparties |
| Government contract and tender databases | Government-related revenue and awards |

#### Assessment

Grade each subject on evidence quality: **Confirmed** (corroborated by independent documents), **Indicated** (credible, partly corroborated), **Unsubstantiated** (allegation only), or **[Inference]** (analyst judgment). Do not treat adverse media as proof, and document the innocent explanations considered.

---

### Workstream 2: Financial Statement Integrity

#### Where Manipulation Concentrates

| Area | Common manipulation | Forensic tests |
| --- | --- | --- |
| Revenue recognition (ASC 606 or IFRS 15) | Premature recognition, bill-and-hold without meeting criteria, channel stuffing, side letters granting return or cancellation rights, round-trip transactions, fictitious sales, improper principal-versus-agent treatment, percentage-of-completion overstatement | Cutoff testing, subsequent credits and returns, contract and side-agreement search, confirmations, cash tracing, shipping documents versus invoices |
| Receivables | Understated allowances, aged items rolled, fictitious customers | Aging analysis, post-period cash receipts, customer confirmation, credit note analysis |
| Inventory | Overstated quantities or costs, obsolete stock not reserved, consignment treated as sales | Count observation, costing tests, ageing and turnover, tie to purchase and production records |
| Capitalization | Operating costs capitalized to fixed assets, software, or development costs | Sample capitalized projects, test criteria, compare capitalized labor to payroll |
| Accruals and reserves | Cookie-jar reserves released to hit targets, under-accrued warranty or returns | Reserve roll-forwards, claims experience versus accrual rates |
| Expenses | Deferral of expenses, unrecorded liabilities, aggressive prepaid balances | Search for unrecorded liabilities, cutoff, vendor statements |
| Debt and off-balance-sheet | Supplier finance, factoring, sale-leasebacks, structured entities not consolidated | Contract review, confirmation, covenant calculations, structure charts |
| Estimates and valuation | Goodwill and intangible impairments avoided, aggressive fair values | Assumption challenge, back-testing prior estimates |
| Non-GAAP and KPI metrics | Redefined metrics, unaudited run-rate figures, adjusted EBITDA add-backs | Reconcile to GAAP, test recurring versus one-off, prior-period definitions |
| Tax | Aggressive positions, transfer pricing, indirect tax fraud | Review uncertain positions, filings, audits, rulings |

#### Quantitative Screens

**Days sales outstanding (DSO)**

$$DSO = \frac{AR}{Revenue} \times 365$$

Rising DSO alongside rising sales can indicate premature recognition or fictitious receivables. Compare trends to peers and to payment terms.

**Cash conversion**

$$CCR = \frac{CFO}{EBITDA}$$

Persistently low conversion, particularly when earnings grow, signals accrual-based earnings with weak cash realization. Compare to history and peers and explain differences (working capital build, capital intensity, taxes).

**Accrual ratio**

$$Accrual\ ratio = \frac{NI - CFO}{\overline{TA}}$$

where $\overline{TA}$ is average total assets. High positive values suggest earnings are driven by accruals.

**Beneish M-score**

The eight-variable model estimates the probability that earnings are manipulated:

$$M = -4.84 + 0.920\,DSRI + 0.528\,GMI + 0.404\,AQI + 0.892\,SGI + 0.115\,DEPI - 0.172\,SGAI + 4.679\,TATA - 0.327\,LVGI$$

| Index | Definition | Intuition |
| --- | --- | --- |
| DSRI | $\frac{AR_t/Sales_t}{AR_{t-1}/Sales_{t-1}}$ | Receivables growing faster than sales |
| GMI | $\frac{GM_{t-1}}{GM_t}$ | Deteriorating gross margin increases pressure |
| AQI | $\frac{1-(CA_t+PPE_t)/TA_t}{1-(CA_{t-1}+PPE_{t-1})/TA_{t-1}}$ | Growth in non-current, intangible-like assets |
| SGI | $\frac{Sales_t}{Sales_{t-1}}$ | High growth increases pressure to sustain |
| DEPI | $\frac{Dep_{t-1}/(Dep_{t-1}+PPE_{t-1})}{Dep_t/(Dep_t+PPE_t)}$ | Slowing depreciation rate |
| SGAI | $\frac{SGA_t/Sales_t}{SGA_{t-1}/Sales_{t-1}}$ | Declining administrative efficiency |
| TATA | $\frac{\Delta WC\ accruals - Dep}{TA_t}$ | Total accruals scaled by assets |
| LVGI | $\frac{(CL_t+LTD_t)/TA_t}{(CL_{t-1}+LTD_{t-1})/TA_{t-1}}$ | Rising leverage and covenant pressure |

A commonly cited threshold for flagging likely manipulators is an $M$ above approximately $-1.78$ (some practitioners use $-2.22$). The model was calibrated on public US manufacturing company data, so treat it as a screening aid, not a conclusion, and expect false positives for fast-growing, acquisitive, or private targets. [Inference] Thresholds should be adjusted for the target's industry and size.

**Benford's law**

$$P(d) = \log_{10}\left(1 + \frac{1}{d}\right)$$

Test first-digit distributions on large, unconstrained populations such as invoices or journal lines. Do not apply to numbers constrained by design (approval thresholds, fixed prices, small populations). Deviations are prompts for review, not proof.

**Discovery sampling**

To detect at least one instance of an attribute (for example, a fictitious invoice) if its true occurrence rate is at least $p$, with confidence $C$:

$$n \approx \frac{\ln(1 - C)}{\ln(1 - p)}$$

For 95% confidence and a 1% occurrence rate, $n \approx \ln(0.05)/\ln(0.99) \approx 298.1$, so about 299 items. If no exceptions are found, the conclusion is limited to that confidence level and rate.

#### Proof of Cash

A proof of cash reconciles receipts and disbursements to bank statements for a period, exposing unrecorded transactions, transfers between accounts masking shortfalls, kiting, or lapping.

| Column | Opening balance | Receipts | Disbursements | Closing balance |
| --- | --- | --- | --- | --- |
| Per bank |  |  |  |  |
| Deposits in transit, outstanding checks (opening and closing) |  |  |  |  |
| Per books |  |  |  |  |
| Unreconciled difference |  |  |  |  |

Investigate all differences, especially round-sum or recurring items, and match receipts to customer remittances.

#### Journal Entry Testing

Obtain the complete general ledger and journal population, confirm completeness (reconcile to trial balance), then filter on risk criteria.

| Criterion | Rationale |
| --- | --- |
| Manual entries to revenue, receivables, or reserves near period-end | Management override, cutoff manipulation |
| Entries by unusual or privileged users, or users outside normal roles | Override and unauthorized access |
| Weekend, holiday, or after-hours postings | Unusual timing |
| Round amounts or just-below-approval-limit amounts | Fabricated or threshold-avoiding entries |
| Entries to rarely used accounts, suspense, or related-party accounts | Concealment |
| Reversals in the following period | Temporary earnings management |
| Entries lacking descriptions or support | Weak documentation |
| Large entries posted after period close | Late adjustments |

#### Earnings Normalization Scrutiny

Normalization adjustments in a seller's adjusted EBITDA should be tested for recurrence, support, and consistency of treatment. Typical manipulations include labeling recurring costs as one-time, capitalizing operating costs, treating owner or related-party costs inconsistently, and inflating pro forma synergies.

**Valuation sensitivity.** If an adjustment of $\Delta EBITDA$ is invalid and the deal multiple is $M_x$, the enterprise value effect is

$$\Delta EV = \Delta EBITDA \times M_x$$



---

### Workstream 3: Anti-Corruption, Third Parties, Sanctions, and Trade

#### Legal Frameworks (Summary)

| Regime | Core features relevant to M&A |
| --- | --- |
| US Foreign Corrupt Practices Act (FCPA) | Anti-bribery of foreign officials; accounting provisions (books and records, internal accounting controls) applicable to issuers; successor liability principles for acquirers |
| UK Bribery Act 2010 | Bribery of public and private persons; corporate offense of failure to prevent bribery with an adequate procedures defense |
| UK failure to prevent fraud offense (Economic Crime and Corporate Transparency Act 2023) | Corporate liability for fraud by associated persons for in-scope organizations, in effect from September 2025 [verify scope and status] |
| Sanctions (OFAC, EU, UK, UN) | Prohibitions on dealings with listed parties and ownership-based aggregation; strict liability in several regimes |
| Export controls and customs | Classification, licensing, valuation, origin, and tariff evasion |
| Anti-money laundering | Financial institutions, payments, and designated businesses; tipping-off and reporting rules |
| False Claims Act and government contracting rules | Overbilling, defective pricing, cost accounting violations |

#### Third-Party Review

Intermediaries are the most common channel for improper payments. Review:

1. **Population.** Obtain the complete list of agents, distributors, resellers, consultants, and customs brokers, with annual payments, countries, and government interactions.
2. **Risk stratification.** Rank by country risk, government touchpoints, compensation structure (success fees, high commissions), and lack of transparency.
3. **Due diligence file.** Check whether the target performed pre-engagement integrity screens, obtained ownership information, and documented the business rationale.
4. **Contract terms.** Confirm written agreements before services start, defined deliverables, anti-corruption clauses, audit rights, and termination rights.
5. **Payment testing.** Sample payments and test for support, deliverables, rates versus market, payment to a third country or third party, round amounts, split invoices below approval thresholds, and cash payments.
6. **Government interaction mapping.** Identify tenders, permits, inspections, and customs events that coincide with payments.
7. **Gifts, hospitality, travel, donations, and sponsorships.** Test against policy and recipient identity.

| Red flag | Possible meaning | Test |
| --- | --- | --- |
| Commission rate above market or success-fee based with no deliverables | Funds for improper payments | Benchmark, request evidence of services |
| Payments to an account in a country unrelated to the work or the agent's residence | Concealment | Bank detail tracing |
| Agent recommended by an official or customer | Conflict or pass-through | Origin of introduction, ownership |
| Invoices just below approval limits | Control avoidance | Frequency distribution of payment sizes |
| Consultant with no staff, website, or experience | Shell or sham | Registry and open-source checks |
| Payment timing correlated with tender awards | Quid pro quo | Chronology of awards and payments |
| Reluctance to provide records or sign anti-corruption terms | Concealment | Escalate to counsel |

#### Sanctions, Export, and Trade Compliance

- Screen customers, suppliers, banks, shipping parties, and ultimate beneficial owners against current lists and apply ownership aggregation rules.
- Test end-use and end-user documentation, shipping routes, transshipment hubs, and unusual payment routes.
- Review customs valuation and classification practices, and tariff and duty exposures.
- Look for evidence of evasion such as altered descriptions, changed routing, or invoicing through intermediaries.

#### Compliance Program Assessment

Evaluate whether the compliance program exists in practice, using the elements prosecutors assess when evaluating corporate compliance programs: risk assessment, policies and procedures, training, reporting channels and investigations, third-party management, M&A integration, monitoring and testing, resources and independence of compliance, incentives and discipline, and data access and controls on communications, including personal and ephemeral messaging. Look for evidence: investigation logs, discipline records, training completion, hotline data, and testing results.

---

### Workstream 4: Related Parties, Vendors, and Customers

#### Related-Party Mapping

Reconstruct the network of owners, directors, officers, their relatives, and affiliated entities. Compare to vendor and customer masters and to payment records.

| Analytic | Method | Indicates |
| --- | --- | --- |
| Vendor-employee match | Compare vendor addresses, phone numbers, bank accounts, and tax IDs to employee data | Ghost vendors, conflicts of interest |
| Duplicate bank accounts across vendors | Group vendors by bank account | Fictitious vendors, split schemes |
| Vendors with PO box or residential addresses | Address classification | Shell vendors |
| Price benchmarking of related vendors | Compare unit prices to arm's-length alternatives | Overcharging |
| Sole-source awards and bid rigging patterns | Procurement records, award frequency | Collusion, kickbacks |
| Customer concentration and affiliation | Ownership tracing | Round-tripping, fictitious revenue |

Quantifying overcharging when a related vendor's prices exceed a benchmark by fraction $h$ on purchases $P$:

$$Overcharge = P \times \frac{h}{1+h}$$

Example: purchases of 7.4 at 14% above benchmark give $7.4 \times 0.14/1.14 \approx 0.91$.

#### Revenue and Customer Review

- Customer calls or confirmations with seller consent, focusing on terms, returns, side arrangements, and balances.
- Contract review for rebates, return rights, extended payment terms, termination rights, and unusual deliverables.
- Post-period review of credit notes, returns, cancellations, and refunds.
- Customer concentration, churn, and unusual new customers near period-end.
- Channel checks with distributors for sell-through versus sell-in.

---

### Workstream 5: Working Capital, Net Debt, and Cash

Price adjustments that hinge on working capital or net debt at closing invite manipulation.

| Manipulation | Forensic test |
| --- | --- |
| Stretching payables or delaying vendor payments before closing | DPO trend and daily payable data, aged payables, vendor statements |
| Accelerating collections via discounts or factoring | Collections timing, factoring agreements, discount patterns |
| Deferring capital expenditure and maintenance | Capex trends versus depreciation and asset age |
| Under-accrual of liabilities (warranty, bonus, legal, tax) | Roll-forwards, claims experience |
| Off-balance-sheet obligations | Supplier finance programs, guarantees, take-or-pay, leases |
| Cut-off errors at the period end | Receiving and shipping logs, invoices posted after close |

Estimate the payables stretch from days payable outstanding:

$$\Delta AP = (DPO_{current} - DPO_{normal}) \times \frac{COGS}{365}$$

Treat unusual stretch as a debt-like item or adjust the working capital peg, and record the analysis.

---

### Workstream 6: Digital Forensics and Data Analytics

| Activity | Pre-signing feasibility | Considerations |
| --- | --- | --- |
| Review of ERP extracts and sub-ledgers | High | Confirm completeness and tie to trial balance |
| Email and chat review | Low to moderate | Access limits, privacy law, narrow keyword scopes, often deferred to post-closing |
| Device imaging and forensic collection | Low | Generally post-closing unless an urgent issue arises |
| Ephemeral and personal messaging | Low | Assess policy and enforcement; request disclosures on practices |
| Access-control and change-log review | Moderate | Identifies override capability and ledger changes |
| Cyber and data privacy | Moderate | Breach history, security posture, regulatory notices (often a separate workstream) |

Keep chain-of-custody records, preserve original data, document extraction queries and parameters, and reconcile extracted data to source system controls before relying on it.

---

### Industry-Specific Considerations

| Industry | Focus areas |
| --- | --- |
| Software and subscription | Annual recurring revenue definitions, multiple-element arrangements, capitalized software, deferred revenue, churn and customer metrics |
| Healthcare | Billing and coding, referral and kickback laws, reimbursement audits |
| Construction and engineering | Percentage-of-completion estimates, claims and change orders, cost overruns, bid practices |
| Government contractors | Cost accounting rules, defective pricing, overbilling, small business status, debarment |
| Financial services and payments | AML and sanctions programs, regulatory capital, customer complaints, supervisory findings |
| Retail and consumer | Rebates, vendor allowances, inventory shrink and valuation, gift cards, returns |
| Energy and mining | Reserves estimates, concessions and permits, environmental liabilities, community payments |
| Distribution | Channel stuffing, rebate accruals, side agreements, inventory ownership |

---

### Comprehensive Worked Case

#### Facts (fictional)

Meridian Holdings proposes to acquire Calderon Industrial Systems Inc. (CIS), a privately held manufacturer and distributor of industrial automation equipment. The headline price is 480.0 based on management's adjusted EBITDA of 40.0 at 12.0 times. CIS has 14 distributors, sells to government and commercial end customers, and reports audited statements with an unqualified opinion. Forensic due diligence runs through the exclusivity period.

| Metric | FY2024 | FY2025 |
| --- | --- | --- |
| Revenue | 178.0 | 193.0 |
| Gross margin | 32% | 30% |
| Accounts receivable | 38.0 | 62.0 |
| Cost of goods sold | n/a | 135.1 |
| Net cash from operations | n/a | 14.0 |
| Management adjusted EBITDA | n/a | 40.0 |

Quarterly revenue in FY2025: Q1 40.0, Q2 42.0, Q3 43.0, Q4 68.0.

#### Step 1: Analytic Screens

Q4 share of annual revenue is $68/193 \approx 35.2\%$, against 27.4% to 28.0% in each preceding quarter ($40/193 \approx 20.7\%$, $42/193 \approx 21.8\%$, $43/193 \approx 22.3\%$ for Q1 to Q3, so Q4 is the outlier).

DSO:

$$DSO_{FY2025} = \frac{62.0}{193.0} \times 365 \approx 117.3$$



$$DSO_{FY2024} = \frac{38.0}{178.0} \times 365 \approx 77.9$$



$$DSRI = \frac{62.0/193.0}{38.0/178.0} \approx 1.505$$

Cash conversion is $14.0/40.0 = 35\%$, far below typical industrial benchmarks. Sales growth is 8.4% ($193.0/178.0 = 1.084$).

Beneish inputs (illustrative; AQI, DEPI, SGAI, LVGI, and TATA are assumed values for the exercise):

| Index | Value | Source |
| --- | --- | --- |
| DSRI | 1.505 | Computed |
| GMI | 1.07 | $0.32/0.30$, computed |
| AQI | 1.20 | Assumed |
| SGI | 1.084 | Computed |
| DEPI | 1.05 | Assumed |
| SGAI | 0.98 | Assumed |
| LVGI | 1.10 | Assumed |
| TATA | 0.06 | Assumed |

$$M = -4.84 + 0.920(1.505) + 0.528(1.07) + 0.404(1.20) + 0.892(1.084) + 0.115(1.05) - 0.172(0.98) + 4.679(0.06) - 0.327(1.10) \approx -1.57$$

Because $-1.57$ exceeds the screening threshold of $-1.78$, CIS is flagged for deeper testing. This is a screening result, not a finding.

#### Step 2: Journal Entry Testing

The ledger contains 48,200 journal entries for FY2025. Filtering for manual revenue entries in the last five business days of December identifies 37 entries totaling 11.2, all posted by one finance user account. 212 entries were posted on weekends. Of the 11.2, 9.5 relates to a single set of sales invoiced in December.

#### Step 3: Revenue Testing

- **Bill-and-hold.** The 9.5 in December invoices relates to goods still in CIS's warehouse, shipped in January and February. There are no written customer requests for bill-and-hold treatment, and the goods were not segregated. The recognition criteria were not met in FY2025.
- **Side letter.** 6.0 of Q4 sales to one distributor were covered by an email side letter from the VP of Sales granting full return rights. Credit notes of 6.0 were issued in February and March. This is a right of return that was not recorded.

Total overstated revenue is $9.5 + 6.0 = 15.5$. With a 30% margin, the EBITDA effect is $15.5 \times 0.30 = 4.65$.

Restated metrics:

| Metric | Reported | Restated |
| --- | --- | --- |
| FY2025 revenue | 193.0 | 177.5 |
| Q4 revenue | 68.0 | 52.5 |
| Q4 share of revenue | 35.2% | $52.5/177.5 \approx 29.6\%$ |
| Revenue growth versus FY2024 | 8.4% | $(177.5-178.0)/178.0 \approx -0.3\%$ |
| Receivables | 62.0 | 46.5 |
| DSO | 117.3 | $\frac{46.5}{177.5} \times 365 \approx 95.6$ |

After correction, revenue is flat, not growing. DSO remains high versus FY2024, so further receivable testing is warranted.

#### Step 4: Other Earnings Findings

- **Capitalized costs.** 2.8 of field service and maintenance labor was capitalized as product development intangibles with no documented technological feasibility. EBITDA effect is 2.8.
- **Add-back.** Management added back 3.2 of "one-time" consulting fees, but consulting fees of 2.9, 3.1, and 3.4 were recorded in the prior three years. The add-back is not supportable. EBITDA effect is 3.2.
- **Warranty.** Claims over the last twelve months were 3.1% of sales, but the accrual rate has been 2.0% since policy adoption. On restated revenue of 177.5, the shortfall is $177.5 \times 0.011 \approx 1.95$.

#### Step 5: Third-Party and Related-Party Findings

- **Ardent Advisory FZE.** CIS paid 1.6 in 11 payments to Ardent, each between 142,000 and 149,500 (the secondary approval threshold is 150,000 in thousands, that is, 0.150). There is no signed agreement before the first payment, invoices describe "market development services" with no deliverables, and payment instructions point to a bank account in a third country. Seven of the 11 payments came within 15 days after a government tender award to a distributor in a high corruption-risk market, which accounts for 21.0 of CIS revenue (about $21.0/193.0 = 10.9\%$). The Ardent director appears in registry records as a former director of an affiliate of that distributor.
- **Brightline Components.** The company is owned by the spouse of CIS's VP Procurement, not disclosed in conflict-of-interest declarations. FY2025 purchases of 7.4 are 14% above the benchmark of alternative suppliers, so overcharge is about 0.91.

#### Step 6: Working Capital

Average DPO in Q4 rose from 48 to 71 days. With COGS of 135.1:

$$\Delta AP = (71 - 48) \times \frac{135.1}{365} \approx 8.5$$

CIS appears to have stretched payables by about 8.5 ahead of the sale, inflating cash.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 840 440" width="100%" role="img" aria-label="CIS EBITDA bridge (svg_diagram)">
<title>CIS Adjusted EBITDA Bridge, USD millions (svg_diagram)</title>
<rect x="0" y="0" width="840" height="440" fill="#ffffff" />
<text x="420" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">CIS Adjusted EBITDA Bridge, USD millions (svg_diagram)</text>
<line x1="40" y1="340" x2="800" y2="340" stroke="#333333" stroke-width="1.5" />
<rect x="60" y="100" width="90" height="240" fill="#1a4fa0" />
<text x="105" y="92" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">40.0</text>
<text x="105" y="362" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Management</text>
<text x="105" y="378" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">EBITDA</text>
<rect x="190" y="100" width="90" height="27.9" fill="#b3261e" />
<text x="235" y="92" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">-4.65</text>
<text x="235" y="362" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Revenue</text>
<text x="235" y="378" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">recognition</text>
<rect x="320" y="127.9" width="90" height="16.8" fill="#b3261e" />
<text x="365" y="120" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">-2.80</text>
<text x="365" y="362" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Capitalized</text>
<text x="365" y="378" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">costs</text>
<rect x="450" y="144.7" width="90" height="19.2" fill="#b3261e" />
<text x="495" y="137" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">-3.20</text>
<text x="495" y="362" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Recurring</text>
<text x="495" y="378" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">add-back</text>
<rect x="580" y="163.9" width="90" height="11.7" fill="#b3261e" />
<text x="625" y="156" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">-1.95</text>
<text x="625" y="362" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Warranty</text>
<text x="625" y="378" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">under-accrual</text>
<rect x="710" y="175.6" width="90" height="164.4" fill="#2e7d32" />
<text x="755" y="168" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">27.4</text>
<text x="755" y="362" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Forensic-adjusted</text>
<text x="755" y="378" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">EBITDA</text>
<text x="40" y="415" font-family="Arial, sans-serif" font-size="12" fill="#111111">Total adjustments 12.6 (31.5% of management EBITDA). Entity and amounts are fictional.</text>
</svg>

#### Step 7: Valuation and Protection Impact

| Item | Amount |
| --- | --- |
| Management adjusted EBITDA | 40.0 |
| Revenue recognition | (4.65) |
| Capitalized costs | (2.80) |
| Recurring add-back | (3.20) |
| Warranty under-accrual | (1.95) |
| Forensic-adjusted EBITDA | 27.4 |
| Headline enterprise value at 12.0x | 480.0 |
| Enterprise value at 12.0x on adjusted EBITDA | $27.4 \times 12.0 = 328.8$ |
| Enterprise value gap | $480.0 - 328.8 = 151.2$ |
| Debt-like item (payables stretch) | 8.5 |
| Total value gap before contingent exposure | $151.2 + 8.5 = 159.7$ |

The Brightline overcharge of 0.91 would, if remediated, increase future EBITDA. The buyer should not credit this upside in price until the conflict is resolved and prices normalize.

Contingent exposure from the Ardent payments is not included in the price adjustment. An illustrative proxy for profits associated with distributor revenue over a three-year period is $21.0 \times 0.30 \times 3 = 18.9$, before penalties, remediation, and monitoring costs, and only if a link to improper payments is substantiated. [Inference] Counsel should size any specific indemnity and escrow from a range of outcomes, not from this single proxy.

#### Step 8: Recommendations

1. Re-price based on forensic-adjusted EBITDA, treat the payables stretch as a debt-like item, and reset the working capital peg.
2. Require a special indemnity and escrow for pre-closing corruption, sanctions, tax, and related-party matters, supported by an uncapped or separately capped indemnity and survival period matched to the limitation periods.
3. Make closing conditional on termination of the Ardent relationship, preservation of records, and a privileged confirmatory review of the distributor and agent relationships.
4. Obtain expanded representations on books and records, anti-corruption, sanctions, side agreements, and related parties, with specific disclosure schedules.
5. Expect representation and warranty insurers to exclude matters identified in diligence, and to request the diligence report. [Inference] Insurer positions vary by underwriter and market conditions.
6. Remove or ring-fence the executives involved (VP Sales, VP Procurement) pending investigation, and require interim covenants on conduct.
7. Prepare a 100-day plan: forensic email and ledger review under privilege, controls remediation, third-party rationalization, compliance program build-out, and a decision framework on self-disclosure.

**Output**

| Result | Value |
| --- | --- |
| Forensic-adjusted EBITDA | 27.4 (versus 40.0 management) |
| Value gap on valuation basis | 151.2 |
| Debt-like item | 8.5 |
| Principal red flags | Revenue recognition, capitalized costs, recurring add-back, possible improper payments, related-party vendor |
| Deal recommendation | Proceed only with re-pricing, specific indemnity and escrow, closing conditions, and post-closing remediation plan |

---

### Deal Protections and Contract Mechanics

| Tool | Purpose | Considerations |
| --- | --- | --- |
| Price reduction or earn-out restructuring | Reflect corrected earnings | Define accounting policies and calculation methods precisely |
| Locked box or completion accounts | Allocate value and cash leakage risk | Locked box requires verified balance sheet and leakage protection; completion accounts need tight accounting principles |
| Working capital peg and debt-like items schedule | Prevent manipulation at closing | Include aged payables, accrued bonus, deferred capex, factoring, customer deposits |
| Specific indemnities | Cover identified risks (corruption, tax, litigation) | Seek first-dollar coverage, long survival, creditworthy backing |
| Escrow or holdback, guarantees | Secure indemnity | Size by exposure range, duration matching limitation periods |
| Representations and warranties | Allocate unknown risk | Tailor anti-corruption, sanctions, financial statements, books and records, undisclosed liabilities |
| Representation and warranty insurance | Transfer residual risk | Typically excludes known issues and often certain categories such as bribery, so confirm exclusions [Inference] |
| Conditions precedent and covenants | Control interim conduct and closing readiness | Terminate suspect relationships, preserve records, no new third-party engagements without approval |
| Termination rights and material adverse change | Exit if adverse findings arise | Define triggers specifically; courts interpret MAC clauses narrowly |
| Structure (stock versus asset) | Allocate liabilities | Asset deals may limit but not guarantee avoidance of successor liability |

**Key Points**

- Knowledge matters. Findings known to the buyer before signing can limit indemnity claims depending on the contract's knowledge and sandbagging terms and applicable law. Align findings with specific indemnities rather than relying on general representations.
- Price adjustments and indemnities address different risks: price addresses what will persist in earnings, and indemnities address contingent liabilities.

---

### Regulatory Developments Affecting M&A Diligence

The following US enforcement points directly shape diligence strategy and post-closing timelines. Confirm current policy text and any later changes before relying on them.

- The DOJ M&A Safe Harbor Policy gives acquirers protection from criminal charges for a target's misconduct if the acquirer reports it within six months of closing, and the protection can be revoked if misconduct is not remediated within a year, subject to discretionary extensions. The deadlines apply to misconduct found before or after closing, and DOJ may extend them in light of the deal's circumstances. [lexblog](https://www.lexblog.com/?p=2627092)[conventuslaw](https://conventuslaw.com/?p=107133)
- The safe harbor gives a presumption of declination but is not a guarantee of immunity and does not shield the acquirer from other enforcers. It is limited to criminal misconduct identified in a bona fide, arm's-length transaction, and misconduct that presents a national security threat or ongoing or imminent harm should not wait for the deadline. [corporatecomplianceinsights](https://www.corporatecomplianceinsights.com/doj-safe-harbor-raises-stakes/)[conventuslaw](https://conventuslaw.com/?p=107133)
- On March 10, 2026, DOJ released a department-wide Corporate Enforcement and Voluntary Self-Disclosure Policy. It supersedes component-specific and US Attorney's Office corporate enforcement policies, except the Antitrust Division's leniency program. The M&A safe harbor continues to apply to misconduct uncovered in pre- or post-acquisition diligence, and the new policy expressly cross-references it. It also requires controls on personal communications and ephemeral messaging. [März 12. 2026 +2](https://www.mayerbrown.com/de/insights/publications/2026/03/doj-releases-first-ever-department-wide-corporate-enforcement-policy-for-all-criminal-matters)
- A February 10, 2025 executive order paused FCPA enforcement for 180 days. Enforcement has continued under that order and the June 2025 guidelines, and limitation periods outlast any administration, so significant compliance rollbacks remain risky. The guidelines create no enforceable rights, and the statute retains a minimum five-year limitation period. [light rails on modern city background +2](https://www.dlapiper.com/en-la/insights/publications/global-anti-corruption-perspective/fcpa-year-in-review-enforcement-trends-and-whats-ahead-in-2026)

**Key Points**

- Build the safe harbor clock into the deal plan: with a closing on 15 January 2027, the six-month disclosure marker is 15 July 2027 and the one-year remediation marker is 15 January 2028, absent extension.
- Diligence design should assume that findings discovered before closing become knowledge for disclosure decisions, so involve counsel early in deciding whether and when to self-report.

---

### Accounting for the Acquisition and Post-Closing Discoveries

| Topic | US GAAP (ASC 805) | IFRS (IFRS 3) |
| --- | --- | --- |
| Measurement period | Up to one year from the acquisition date to finalize provisional amounts for facts that existed at the acquisition date | Same, up to one year |
| Contingent liabilities | Contractual contingencies at fair value; non-contractual if more likely than not to be liabilities, otherwise follow ASC 450 | Recognized at fair value if a present obligation arises from past events and fair value can be measured reliably |
| Indemnification assets | Recognized and measured on the same basis as the indemnified item | Same principle |
| Income taxes | Deferred taxes recognized under ASC 740, including uncertain tax positions of the target | IAS 12 |
| Subsequent discoveries | New information about conditions at the acquisition date adjusts goodwill within the measurement period; later corrections of errors follow error rules | Similar |
| Goodwill | Residual, tested for impairment | Residual, tested for impairment |

Post-closing fraud discoveries must be assessed as either measurement period adjustments (facts existing at the acquisition date, found within the period) or errors or subsequent events, depending on the information and timing. Consult the applicable standards and auditors, because judgments here affect reported earnings and goodwill.

---

### Reporting Findings

#### Report Structure

1. Executive summary: scope, key conclusions, deal implications, recommended actions.
2. Background, objectives, scope, approach, and limitations.
3. Information reviewed and procedures performed.
4. Findings, each with description, evidence, grading, quantification, innocent explanations considered, and implication.
5. Cumulative valuation, working capital, and contingent exposure analysis.
6. Recommendations: price, structure, protections, conditions, covenants, post-closing actions.
7. Open items and further procedures.
8. Appendices: schedules, data extracts, source lists.

#### Finding Template

| Field | Content |
| --- | --- |
| Reference and title |  |
| Category | Financial reporting, corruption, related party, sanctions, working capital, governance |
| Severity | Critical, high, medium, low (define criteria in advance) |
| Facts | Dates, amounts, parties, documents |
| Evidence grade | Confirmed, indicated, unsubstantiated, or [Inference] |
| Quantification | Earnings, net debt, and contingent exposure ranges, with method |
| Alternative explanations | Considered and outcome |
| Deal implication | Price, protection, condition, or stop |
| Management response | Received or pending |
| Recommended next step |  |

Maintain neutral, factual language. Avoid legal conclusions such as "bribery occurred" without counsel's direction. Describe what was observed, what is indicated, and what remains unverified.

---

### Common Errors Checklist

- Treating a clean audit opinion or QoE report as evidence of absence of fraud.
- Scoping uniformly rather than by risk, leaving high-risk areas thinly tested.
- Accepting management's explanation without corroborating documents.
- Relying on analytic scores such as the M-score without testing transactions.
- Testing populations that are incomplete or not reconciled to the ledger.
- Ignoring the third-party channel, particularly agents, distributors, and consultants.
- Failing to preserve privilege or mixing legal advice and business communications.
- Overlooking antitrust and data protection limits on information flows.
- Not tying findings to price, structure, and protections in the contract.
- Giving credit in price for upside from remediating wrongdoing before it is remediated.
- Missing post-closing timelines for self-disclosure and remediation.
- Reporting suspicion as fact, or burying critical findings in long appendices.
- Leaving working capital manipulation unaddressed until closing accounts.
- Overlooking ephemeral messaging and personal device use in compliance assessment.

---

### Capstone Practicum Deliverables

A complete capstone submission on this topic typically contains:

1. **Risk profile and scoping memo** with a risk matrix and procedure plan.
2. **Engagement structure memo** covering privilege, access, data protection, and antitrust constraints.
3. **Integrity research file** on principals and entities with evidence grading.
4. **Financial analytics workbook** with trend analysis, DSO, cash conversion, accrual measures, and M-score calculation.
5. **Journal entry and revenue testing schedules** with population reconciliation and exception follow-up.
6. **Third-party and related-party schedules** with payment testing and ownership mapping.
7. **Working capital and net debt analysis** with debt-like items.
8. **EBITDA and valuation bridge** from management to forensic-adjusted figures.
9. **Red-flag report** with graded findings and deal implications.
10. **Contract protection term sheet** (price mechanics, indemnities, escrow, conditions, covenants).
11. **Post-closing 100-day forensic and remediation plan** including self-disclosure timeline.

---

### Practice Problems and Solutions

**Problem 1: DSRI.** A target's receivables are 45.0 on sales of 150.0 this year, and 30.0 on sales of 140.0 last year. Compute DSRI and interpret.

*Solution.* $DSRI = (45/150)/(30/140) = 0.30/0.2143 = 1.40$. Receivables are growing 40% faster relative to sales than last year, which can indicate premature revenue recognition, collection problems, or fictitious receivables, and calls for cutoff, aging, and subsequent receipt testing.

**Problem 2: Valuation effect.** A seller's adjusted EBITDA is 30.0, and the deal multiple is 10.0. Diligence invalidates 6.0 of add-backs. What is the enterprise value reduction?

*Solution.* $\Delta EV = 6.0 \times 10.0 = 60.0$. Adjusted EBITDA is 24.0, so enterprise value falls from 300.0 to 240.0.

**Problem 3: Discovery sampling.** What sample size gives 90% confidence of detecting at least one exception if the true occurrence rate is 2% or more?

*Solution.* $n \approx \ln(0.10)/\ln(0.98) \approx 2.3026/0.0202 \approx 114$. If no exceptions appear in 114 items, you can state 90% confidence that the rate is below 2%, within the stated population and assumptions.

**Problem 4: Related-vendor overcharge.** Purchases from a related vendor are 5.0 at 20% above benchmark. Estimate the overcharge.

*Solution.* $5.0 \times 0.20/1.20 \approx 0.83$. This is a cost leakage estimate, and the buyer should not treat it as a price credit until the conflict is resolved and prices normalized.

**Problem 5: Quarter-end concentration.** Quarterly revenues are Q1 30.0, Q2 31.0, Q3 32.0, Q4 52.0. Post-period credit notes against Q4 sales are 9.0. Compute Q4 share, Q4 relative to the average of the first three quarters, and the share of the Q4 increase later reversed.

*Solution.* Annual revenue is 145.0, so Q4 share is $52/145 \approx 35.9\%$. The average of Q1 to Q3 is 31.0, so Q4 is $52/31 \approx 1.68$ times that average (about 67.7% higher). The Q4 excess over average is 21.0, and 9.0 of credits equals $9/21 \approx 42.9\%$ of the excess (and $9/52 \approx 17.3\%$ of Q4 revenue). These are indicators of channel stuffing or premature recognition and require contract and customer testing.

**Problem 6: Safe harbor timeline.** An acquirer closes on 15 January 2027 and finds potential criminal misconduct at the target during integration. Identify the disclosure and remediation markers under the DOJ M&A Safe Harbor Policy framework, absent extension.

*Solution.* The six-month disclosure marker is 15 July 2027, and the one-year remediation marker is 15 January 2028. The acquirer should engage counsel immediately, because the policy offers a presumption of declination (not immunity), applies to criminal misconduct, and does not bind other enforcers. Misconduct presenting ongoing or imminent harm should be handled without waiting for the deadline.

**Problem 7: Payables stretch.** DPO rose from 45 to 62 days, and COGS is 146.0. Estimate the payables stretch.

*Solution.* $\Delta AP = (62 - 45) \times 146.0/365 = 17 \times 0.40 = 6.8$. Treat 6.8 as a debt-like item or adjust the working capital peg.

---

### Conclusion

Forensic due diligence on an acquisition target succeeds when it is risk-based, hypothesis-driven, and tied to deal economics. It tests the integrity of people, the reliability of earnings, the substance of third-party relationships, and the exposure that transfers with the target, then converts findings into price adjustments, contract protections, closing conditions, and a post-closing plan with defined clocks for disclosure and remediation. Its limits, namely constrained access, short timelines, and absence of subpoena power, mean that the report is an evidence-graded set of indicators and exposure ranges, which is why protective contract terms and a disciplined post-closing program are integral to the engagement, not optional extras.

**Related Topics**

- Quality of earnings analysis and net debt and working capital peg negotiation
- Revenue recognition fraud schemes and detection (ASC 606 and IFRS 15)
- Anti-corruption compliance programs and third-party risk management
- Sanctions, export controls, and trade-based compliance diligence
- Forensic data analytics and journal entry testing
- Representation and warranty insurance and indemnity structuring
- Purchase price allocation, measurement period adjustments, and goodwill impairment
- Internal investigations, privilege, and self-disclosure decisions
- Post-merger integration of compliance and controls
- Valuation impacts of fraud and litigation exposure

**Next Steps**

- Rebuild the worked case under IFRS and compare the treatment of contingent liabilities and indemnification assets.
- Extend the case with a second target in a different industry (for example, a software company) and develop industry-specific tests for annual recurring revenue and capitalized software.
- Build a spreadsheet or script that computes DSO, cash conversion, the M-score, Benford statistics, and discovery sample sizes from a financial data extract, with reconciliation checks.
- Draft a privileged 100-day post-closing investigation plan covering email review protocols, interviews, controls testing, and disclosure decision points.
- Prepare a term sheet marking up specific indemnities, escrow sizing methods, and closing conditions for the findings in the worked case.