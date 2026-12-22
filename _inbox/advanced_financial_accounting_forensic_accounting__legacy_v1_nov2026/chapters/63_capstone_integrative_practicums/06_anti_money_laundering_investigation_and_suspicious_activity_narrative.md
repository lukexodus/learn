## Anti Money Laundering Investigation and Suspicious Activity Narrative


### Scope and Learning Outcomes

This reference covers the end-to-end process by which a financial institution, a forensic accountant, or a financial intelligence analyst investigates potential money laundering and documents the result in a suspicious activity report (SAR) narrative. It combines the regulatory framework, investigative methodology, quantitative forensic techniques, decision-making standards, and narrative writing craft. A fully worked case ties these together.

After working through this material, a practitioner should be able to:

- Explain the legal standard for suspicion and the SAR filing obligations that follow from it, with comparative references to other jurisdictions.
- Run a structured AML investigation from alert triage to filing decision, and document it so it withstands supervisory and law enforcement review.
- Apply forensic accounting techniques (deposit analysis, source-and-application of funds, net worth analysis, pass-through measurement, link analysis, tracing) to reconstruct fund flows.
- Recognize and test the major laundering typologies.
- Write a complete, precise, chronological SAR narrative using the who/what/when/where/why/how structure.
- Evaluate narrative quality and identify common deficiencies.
- Recognize how recent regulatory developments change workflow expectations.

Amounts in worked examples are in US dollars ($). All names, entities, and account numbers in examples are fictional. Regulatory thresholds, deadlines, and form mechanics vary by jurisdiction, institution type, and date, so verify against the current authoritative text before applying any figure in a live matter.

---

### Conceptual Foundation

#### Money Laundering Defined

Money laundering is the process of disguising the origin, ownership, or control of proceeds of crime so they can be used as apparently legitimate funds. The classical three-stage model is a useful analytical lens, though real schemes blur the stages.

| Stage | Purpose | Typical techniques | Where it surfaces |
| --- | --- | --- | --- |
| Placement | Move illicit cash or value into the financial system | Structured cash deposits, cash-intensive business commingling, currency exchange, prepaid instruments, casino chips | Branch deposits, ATM deposits, money service business (MSB) activity |
| Layering | Obscure the trail through complexity and distance | Rapid wires, shell company chains, trade-based invoicing, loan-back schemes, virtual asset hopping | Wire activity, intermediary accounts, cross-border flows |
| Integration | Return funds to the criminal as apparently legitimate wealth | Real estate, luxury goods, business investment, fictitious consulting income, dividends | Large asset purchases, loans repaid early, investment accounts |

Related risks that use the same investigative tools include terrorist financing (often low-value, legitimately sourced funds), sanctions evasion, proliferation financing, and the laundering of fraud, corruption, tax crime, human trafficking, and cybercrime proceeds.

#### Unusual Versus Suspicious

| Concept | Description | Typical outcome |
| --- | --- | --- |
| Unusual activity | Deviates from the customer's profile or peer norms; may have a legitimate explanation | Alert, inquiry, enhanced due diligence |
| Suspicious activity | After review, the institution knows, suspects, or has reason to suspect the activity meets a defined suspicion category and has no reasonable explanation | SAR (or suspicious transaction report) |
| Reportable but not suspicious | Objective threshold events such as currency transactions over a set amount | Currency transaction report (CTR) or equivalent |

An alert is a hypothesis, not a conclusion. The investigation tests the hypothesis against the customer's documented profile and all available facts.

#### The Four-Prong US Suspicion Standard

Under the US bank SAR rule (31 CFR 1020.320 and parallel rules for other sectors), a transaction conducted or attempted by, at, or through the institution that meets the dollar threshold is reportable if the institution knows, suspects, or has reason to suspect that it:

1. Involves funds derived from illegal activity, or is intended to disguise such funds.
2. Is designed to evade Bank Secrecy Act (BSA) requirements, including reporting or recordkeeping requirements (for example, structuring).
3. Has no business or apparent lawful purpose, or is not the sort of transaction the particular customer would normally be expected to engage in, and the institution knows of no reasonable explanation after examining the available facts.
4. Involves use of the institution to facilitate criminal activity.

**Key Points**

- The standard is suspicion, not proof. The institution is not required to determine the predicate offense or prove intent.
- The institution must examine available facts, including the background and possible purpose of the transaction, before concluding there is no reasonable explanation.
- Reasonable investigators can reach different conclusions on close facts. Documented, reasoned decisions are the protection, not unanimity of outcome.

---

### Legal and Regulatory Framework

#### United States

| Element | Detail |
| --- | --- |
| Core statute | Bank Secrecy Act (31 U.S.C. 5311 et seq.) as amended, including the Anti-Money Laundering Act of 2020 |
| Regulator and FIU | Financial Crimes Enforcement Network (FinCEN); banks are also supervised by the federal banking agencies |
| SAR rules by sector | Banks 31 CFR 1020.320; casinos 1021.320; MSBs 1022.320; broker-dealers 1023.320; mutual funds 1024.320; insurance 1025.320; futures 1026.320; loan or finance companies 1029.320 |
| Typical dollar thresholds | Banks $5,000 under FinCEN's rule (the banking agencies' own rules retain tiered thresholds, including $25,000 regardless of suspect and any amount for insider abuse); MSBs $2,000; broker-dealers, casinos, insurers $5,000 |
| Filing deadline | 30 calendar days after the date of initial detection of facts that may constitute a basis for filing; up to 60 calendar days if no suspect has been identified on the detection date |
| Urgent situations | Ongoing laundering schemes requiring immediate attention: notify law enforcement by telephone in addition to filing timely |
| Retention | SAR and supporting documentation retained five years from filing |
| Confidentiality | A SAR and information revealing its existence are confidential (31 U.S.C. 5318(g)(2)); disclosure to the subject is prohibited |
| Safe harbor | Protection from civil liability for filing and for voluntary disclosure of suspicious activity (31 U.S.C. 5318(g)(3)) |
| Related obligations | CTR (over $10,000 in currency in a business day, aggregated by or on behalf of the same person), Section 314(a) requests from FinCEN, voluntary Section 314(b) information sharing, OFAC blocking and rejected transaction reporting |
| Criminal statutes | Money laundering 18 U.S.C. 1956 and 1957; structuring 31 U.S.C. 5324 |

The BSA/AML program has traditionally rested on four pillars (internal controls, independent testing, a designated BSA officer, and training), with customer due diligence (CDD) including beneficial ownership identification added as a fifth requirement for covered institutions.

#### Comparative Reporting Regimes

| Jurisdiction | Report | Receiving authority | Trigger and timing (summary) |
| --- | --- | --- | --- |
| United States | SAR | FinCEN | Knows, suspects, or has reason to suspect, above threshold; 30 days (60 if no suspect) |
| United Kingdom | SAR (and DAML requests for consent to proceed) | National Crime Agency, UK Financial Intelligence Unit | Knowledge, suspicion, or reasonable grounds for suspicion; as soon as practicable; tipping-off offense applies in the regulated sector |
| European Union | Suspicious transaction report | National financial intelligence units | Under the Fourth/Fifth AML Directives, reported promptly; a directly applicable AML Regulation (EU 2024/1624) with an EU-level AML Authority is phasing in, with most obligations applying from 2027 [verify dates] |
| Canada | Suspicious transaction report | FINTRAC | Reasonable grounds to suspect; as soon as practicable after the measures that establish those grounds |
| Australia | Suspicious matter report | AUSTRAC | Within 3 business days of forming the suspicion, 24 hours for terrorism financing |
| Singapore | Suspicious transaction report | Suspicious Transaction Reporting Office | As soon as reasonably practicable |
| Global standard | Recommendation 20 | FATF | Report promptly to the FIU where there are reasonable grounds to suspect proceeds of crime or terrorist financing |

Because timing, tipping-off rules, and consent regimes differ, a multinational institution needs a jurisdiction matrix tied to each booking location and customer relationship.

#### Recent Regulatory Developments

The following developments change workflow design in the US. Confirm current status against primary sources, since the rulemaking items were proposals at the time of the sources reviewed.

- On October 9, 2025, FinCEN and the federal banking agencies issued four FAQs addressing structuring-related SARs, continuing activity reviews, continuing activity filing timelines, and documentation of decisions not to file. [mondaq](https://www.mondaq.com/unitedstates/financial-services/1705418/fincen-publishes-faqs-to-reduce-certain-compliance-burdens-associated-with-sar-filings)[kslaw](https://www.kslaw.com/Insights/Articles/fincen-relaxes-suspicious-activity-reporting-requirements-via-four-new-faqs)
- A structuring SAR is called for where the institution knows, suspects, or has reason to suspect activity is designed to evade CTR reporting, and nearness to the $10,000 threshold alone is not sufficient. [kslaw](https://www.kslaw.com/Insights/Articles/fincen-relaxes-suspicious-activity-reporting-requirements-via-four-new-faqs)[vixio](https://www.vixio.com/insights/pc-fincens-sar-streamlining-boosts-international-alignment-and-reduces)
- Institutions are not expected to run a post-SAR review of every customer, and should maintain risk-based procedures capable of detecting continuing suspicious activity. [kslaw](https://www.kslaw.com/Insights/Articles/fincen-relaxes-suspicious-activity-reporting-requirements-via-four-new-faqs)[vixio](https://www.vixio.com/insights/pc-fincens-sar-streamlining-boosts-international-alignment-and-reduces)
- The prior 90-day cadence and 120-day deadline are not mandatory; institutions that choose the traditional cadence receive an extra 30 days, so an initial SAR at day 30, a review period ending at day 120, and a continuing SAR by day 150 is the illustrated timeline. [davispolk](https://www.davispolk.com/index%2Ephp/print/pdf/node/115097)[orrick](https://www.orrick.com/fr-FR/Insights/2025/10/FinCEN-Issues-FAQs-Clarifying-SAR-Reporting-Requirements)
- For decisions not to file, a short, concise statement documenting the decision will in most cases suffice. [mondaq](https://www.mondaq.com/unitedstates/financial-services/1705418/fincen-publishes-faqs-to-reduce-certain-compliance-burdens-associated-with-sar-filings)
- On April 7, 2026, FinCEN and the FDIC, OCC, and NCUA proposed a fundamental reform of AML/CFT program requirements, with comments due June 9, 2026 and a proposed 12-month implementation period after a final rule. The proposal would define an effective program as one that is both established and maintained. [Unverified] whether a final rule has been issued as of this writing. [fincen proposes rule to overhaul aml 4447573 +2](https://www.jdsupra.com/legalnews/fincen-proposes-rule-to-overhaul-aml-4447573/)
- A separate April 2026 FinCEN and OFAC proposal would extend AML/CFT and SAR obligations to payment stablecoin issuers under the GENIUS Act, including a $5,000 SAR threshold. [natlawreview](https://natlawreview.com/article/fincen-and-ofac-propose-amlcft-sanctions-framework-payment-stablecoin-issuers-under)

**Key Points**

- Narrative and decision documentation standards remain risk-based; reduced mechanical obligations do not reduce the expectation of well-reasoned, supportable decisions.
- Policies that hard-code a 90-day recurring SAR cycle or require written rationale for every sub-threshold review should be reassessed against current guidance, then formally changed and approved rather than informally relaxed.

---

### Investigation Lifecycle

```mermaid
flowchart TD
    A["Alert or referral received"] --> B["Triage: duplicate, false positive, or escalate"]
    B -->|"False positive"| B1["Close with short documented rationale"]
    B -->|"Escalate"| C["Open case and assign investigator"]
    C --> D["Gather data: KYC, CDD profile, transactions, wires, cash slips, prior alerts, prior SARs"]
    D --> E["Analyze: profile deviation, flow tracing, counterparty and network review, open-source research"]
    E --> F["Customer inquiry or enhanced due diligence if appropriate"]
    F --> G["Decision: file, do not file, or escalate to committee"]
    G -->|"Do not file"| G1["Document concise rationale and monitoring plan"]
    G -->|"File"| H["Draft narrative and populate SAR fields"]
    H --> I["Quality review and approval"]
    I --> J["File within regulatory deadline and retain supporting documentation"]
    J --> K["Post-filing: risk-based monitoring, account action decision, law enforcement requests"]
    K --> L["Feedback loop: tune scenarios, update typologies, training"]
```

#### Stage 1: Alert Intake and Triage

Alert sources include transaction monitoring scenarios, employee or branch referrals, CTR aggregation reviews, law enforcement subpoenas and 314(a) matches, adverse media, sanctions or politically exposed person (PEP) screening hits, fraud team referrals, and customer complaints.

Triage questions:

1. Is this a duplicate of an open case or recently closed case on the same subject?
2. Does the alert logic apply correctly to the data (for example, a data error or mis-mapped transaction code)?
3. Is there an immediate-attention indicator such as a possible terrorist financing link, ongoing violent crime, or fraud in progress with recoverable funds?
4. What is the review period and lookback required to evaluate the pattern?

#### Stage 2: Data Collection

| Data set | Purpose |
| --- | --- |
| Account opening documents, KYC and CDD profile, expected activity declaration | Baseline for what is normal for this customer |
| Beneficial ownership certification and control persons | Who ultimately owns and directs the account |
| 12 or more months of transactions across all related accounts and products | Pattern, trend, and change point |
| Wire messages (originator, beneficiary, intermediary banks, remittance information) | Counterparties, geography, stated purpose |
| Cash deposit slips, teller notes, ATM and branch metadata, video availability | Who deposited, where, and how |
| Check images, front and back, and endorsements | Third-party negotiation and layering |
| Loan, credit card, safe deposit, trust, and investment relationships | Full relationship view |
| Prior alerts, prior SARs, prior law enforcement inquiries | Continuity and escalation |
| Open-source intelligence: corporate registries, sanctions and PEP lists, adverse media, domain registrations, property records | Substance of the customer and counterparties |
| Section 314(b) sharing with other institutions where eligible | Counterparty-side visibility |

#### Stage 3: Analysis

Analysis moves from description to explanation: what happened, how it deviates from the baseline, whether a legitimate explanation fits all the facts, and which laundering typology the pattern resembles.

#### Stage 4: Decision and Documentation

Possible outcomes are file a SAR, do not file with a documented rationale, escalate to a senior review committee, or take a customer action such as restriction or exit in parallel. Filing a SAR does not itself require closing an account, and closing an account does not substitute for filing.

#### Stage 5: Post-Filing

- Apply risk-based monitoring to determine whether the activity continues.
- Respond to law enforcement requests; supporting documentation is generally provided on request without a subpoena.
- Maintain confidentiality, including in customer-facing communications and internal need-to-know controls.
- Retain the SAR and supporting documentation for five years in the US regime.

---

### Forensic Analytical Techniques

#### Profile Deviation

Compare observed activity to the customer's declared profile and to peers. A standardized deviation helps rank anomalies:

$$z = \frac{x - \mu}{\sigma}$$

where $x$ is the observed value (for example, monthly cash deposits), $\mu$ is the customer's historical mean, and $\sigma$ is its standard deviation. Large $z$ values flag change; they do not by themselves establish suspicion. Historical windows polluted by earlier suspicious activity understate $\sigma$ distortions, so check window selection.

#### Pass-Through and Velocity

Pass-through behavior suggests the account is a conduit rather than a place where business value is created.

$$PTR = \frac{\sum Out_{[t,\,t+k]}}{\sum In_{[t,\,t+k]}}$$

where $Out$ and $In$ are matched debit and credit totals and $k$ is the lag window (for example, 1 to 5 business days). A $PTR$ near 1 with short balance-holding time, combined with an unexplained business rationale, is a core layering indicator. Also measure the balance retention ratio $1 - PTR$ and the average days-to-exit of each credit.

#### Structuring Indicators

Let $T = 10{,}000$ be the currency reporting threshold. Measure the share of cash deposits falling just below the threshold:

$$S_{band} = \frac{n_{[0.8T,\,T)}}{n_{total}}$$

Genuine businesses produce a spread of deposit sizes with natural clustering driven by operations. A very high $S_{band}$, repeated across branches and days, with amounts that avoid aggregation, points to structuring intent. Always aggregate across branches, accounts, and related persons by business day, because the reporting obligation aggregates by or on behalf of a person.

#### Digit-Based Tests

Benford's law states the expected frequency of leading digit $d$ in many naturally occurring datasets:

$$P(d) = \log_{10}\left(1 + \frac{1}{d}\right)$$

A goodness-of-fit statistic is

$$\chi^2 = \sum_{d=1}^{9}\frac{(O_d - E_d)^2}{E_d}$$

with 8 degrees of freedom (5% critical value approximately 15.51). Benford testing is unreliable on data constrained by design, such as amounts capped below a threshold, fixed fees, or small samples. Use it for broad screening of invoices or journal-like populations, and treat a failure as a prompt for review, not evidence of laundering.

#### Source and Application of Funds, Deposit and Net Worth Methods

These indirect methods, adapted from financial crime and tax investigations, estimate unexplained funds when direct tracing is incomplete.

Bank deposits method:

$$UD = TC - (NI + KR)$$

where $TC$ is total credits, $NI$ is non-income items (transfers between the subject's own accounts, documented loan proceeds, refunds), and $KR$ is receipts verified to legitimate sources. $UD$ is unexplained deposits.

Net worth method:

$$UI = (NW_{end} - NW_{beg}) + E - KI$$

where $NW$ is net worth at the start and end of the period, $E$ is expenditures, and $KI$ is known legitimate income. $UI$ is unexplained income.

Both require a defensible opening position, complete account and asset identification, and consideration of cash hoards or gifts as alternative explanations.

#### Tracing Commingled Funds

When illicit and legitimate funds mix in one account, tracing rules matter for asset recovery. Common approaches include FIFO, LIFO, proportionate (pro rata) tracing, and the lowest intermediate balance rule, which treats the tracing as limited to the lowest balance held between deposit and withdrawal. The method must be chosen to fit the legal context and stated in workpapers. [Inference] Courts and jurisdictions vary in the method accepted, so consult counsel before relying on one.

#### Network and Link Analysis

Model customers, accounts, counterparties, devices, addresses, and phone numbers as nodes, with transactions and shared attributes as edges. Useful patterns:

| Pattern | Network signature | Typology |
| --- | --- | --- |
| Fan-in | Many small sources to one account | Funnel account, mule collection |
| Fan-out | One account to many recipients | Distribution, layering |
| Cycle | Funds return to origin through intermediaries | Round-tripping |
| Shared attribute clusters | Multiple customers share an address, phone, device, or registered agent | Nominee or straw structures |
| Short-path chains | Rapid sequential transfers through several accounts | Layering |

Useful measures include degree centrality, betweenness, community detection, and the elapsed time along paths.

#### Trade-Based Analysis

Compare invoiced unit prices to independent reference prices:

$$\delta = \frac{P_{inv} - P_{ref}}{P_{ref}}$$

Persistently positive $\delta$ on imports suggests over-invoicing (value moved out), while negative $\delta$ on exports suggests under-invoicing. Corroborate with shipping documents, customs data, freight and insurance records, and consistency between goods described and the business's stated line of activity.

#### Virtual Asset Tracing

Blockchain analytics tools cluster addresses by heuristics (such as common input ownership), follow peel chains, and flag exposure to mixers, sanctioned addresses, darknet markets, and high-risk exchanges. Record wallet addresses, transaction hashes, timestamps, asset types, and the tool and version used, because heuristics are probabilistic and tool output should be treated as investigative leads supported by corroboration.

#### Risk Scoring

A composite score can prioritize cases:

$$R = \sum_{i=1}^{n} w_i f_i, \quad \sum_{i=1}^{n} w_i = 1$$

where $f_i$ are normalized factor scores (customer risk, geography, product, channel, behavior) and $w_i$ are weights. Weights and thresholds are model assumptions that require validation, documentation, and periodic tuning.

#### Monitoring Effectiveness Metrics

$$Precision = \frac{TP}{TP + FP}$$

Track alert-to-case rate, case-to-SAR rate, time to disposition, aging, backlog, and below-the-line testing results (sampling alerts below thresholds to test whether the thresholds miss genuine risk). Models used for monitoring fall under model risk management expectations (for example, the US interagency supervisory guidance on model risk management), so validation and documentation are required.

---

### Typology Library and Investigative Tests

| Typology | Common red flags | Investigative tests |
| --- | --- | --- |
| Structuring and smurfing | Deposits just under thresholds; multiple branches and days; multiple depositors for one account; unwillingness to proceed when informed of reporting | Aggregate by business day and person; compute $S_{band}$; compare to expected cash profile; review branch video and teller notes |
| Funnel accounts | Many geographically dispersed cash deposits followed by quick withdrawals far from deposit locations | Map deposit and withdrawal geography; fan-in analysis; compare account holder residence |
| Rapid pass-through | High $PTR$ with short holding time; no operating expenses; round amounts | Lagged flow matching; balance retention; business model reasonableness |
| Shell and front companies | Little or no operating footprint, shared addresses or registered agents, nominee directors, mismatched business descriptions | Registry and domain research; payroll and tax evidence; site verification; beneficial ownership tracing |
| Trade-based laundering | Price and quantity mismatches, vague goods descriptions, third-party payers, transshipment through high-risk locations | $\delta$ analysis; shipping document review; payment-to-shipment matching |
| Cash-intensive business abuse | Reported revenue far above peers or capacity; cash deposits inconsistent with point-of-sale data | Peer benchmarking; reconciliation of deposits to sales records and inventory purchases |
| Real estate | All-cash purchases through entities, rapid resale, loan-back arrangements, third-party funding | Source of funds documentation; ownership chain; mortgage and escrow flows |
| Professional enablers | Pooled client accounts used for non-legal purposes; unexplained transfers through attorney, accountant, or notary accounts | Client matter documentation; reasonableness of fees; pooled account flows |
| Money mule and fraud proceeds | New accounts receiving funds from many victims, quick onward transfers, victim complaints | Complaint matching; device and IP linkage; recall actions; onward counterparties |
| Informal value transfer and MSB layering | Settlement through offsetting, high volumes with limited documentation, structured agent activity | Agent activity analysis; settlement patterns; licensing status |
| Virtual asset laundering | Rapid conversion across assets and chains, mixers, privacy coins, unregistered exchanges | On-chain tracing; exposure scoring; fiat on-ramp and off-ramp analysis |
| Corruption and PEPs | Payments from or to officials, relatives, and close associates; consulting fees with no deliverables | PEP screening; contract and deliverable review; source of wealth analysis |
| Sanctions evasion | Transshipment, front companies with sanctioned ownership links, altered or omitted wire details | Ownership and control analysis; vessel, shipping, and routing review; screening of all parties |
| Elder and vulnerable person exploitation | Sudden uncharacteristic transfers, new beneficiaries, caregiver involvement | Customer contact outside the influencer, account change history, pattern against prior behavior |

#### Selected Enforcement Lessons

| Matter (public record) | Lesson for investigators |
| --- | --- |
| Danske Bank Estonian branch non-resident portfolio (reported flows of roughly 200 billion euros over about 2007 to 2015) | Customer-by-customer assessments missed portfolio-level patterns; network and geographic analytics matter |
| TD Bank global resolutions (2024, total reported above $3 billion) | Monitoring gaps and unreviewed transaction types create liability, and program failures can matter more than individual SAR quality |
| Wachovia Mexican exchange house and cash shipments (2010) | Bulk cash, correspondent flows, and ignored internal warnings are enduring red flags |

Figures are drawn from public settlement announcements and should be verified before citing.

---

### Decision Framework

#### Filing Decision Criteria

Apply the suspicion standard to the full file, not to any single indicator:

1. Is the activity unusual against the documented profile and peers?
2. Can the customer's explanation, if obtained, be verified, and does it fit all the facts?
3. Does the pattern resemble a known typology or evade a reporting requirement?
4. Is there an apparent business or lawful purpose?
5. Does the aggregate of facts rise above coincidence?

```mermaid
flowchart TD
    A["Case review complete"] --> B{"Activity unusual versus profile and peers?"}
    B -->|"No"| X["Close: concise documented rationale"]
    B -->|"Yes"| C{"Reasonable explanation supported by verified facts?"}
    C -->|"Yes"| D["Close or monitor: document explanation and evidence"]
    C -->|"No or unverified"| E{"Meets suspicion standard: illicit funds, evasion, no apparent lawful purpose, or facilitation?"}
    E -->|"No"| F["Monitor with risk-based controls; consider EDD"]
    E -->|"Yes"| G{"Meets dollar threshold and sector rule?"}
    G -->|"Yes"| H["File SAR within deadline; consider immediate law enforcement contact"]
    G -->|"No, but voluntary reporting appropriate"| I["Consider voluntary SAR per policy and legal advice"]
```

#### Documentation of Decisions

Every closed case should include the alert reason, the data reviewed, the conclusion, and the reasoning. For no-SAR decisions on lower-risk alerts, a short, concise statement usually suffices under current US guidance, while higher-risk or complex cases warrant fuller documentation.

#### Account Actions

Options include continued monitoring, enhanced due diligence, restrictions on specific channels (for example, outgoing international wires), exit, or maintaining the relationship at law enforcement's request through a keep-open letter. [Inference] Institutions typically treat a law enforcement keep-open request as a business decision rather than a legal obligation; document the request and the decision. Never inform the customer that a SAR was filed.

---

### SAR Mechanics (United States)

#### Form Structure

The electronic FinCEN SAR is organized in parts: subject information; suspicious activity information (date range, amounts, activity category checkboxes, and a filing institution note to FinCEN for advisory key terms); information about the institution where the activity occurred; filing institution contact information; and the narrative.

| Field group | Practitioner guidance |
| --- | --- |
| Subject information | Complete every available identifier (name, date of birth, taxpayer ID, addresses, occupation, identification documents, phone, email, account numbers, relationship to institution). Unknown values should be flagged as unknown rather than left ambiguous. |
| Activity categories | Select every category that applies (for example, structuring, money laundering, fraud, other). Use "other" only when no listed category fits. |
| Date range and amount | Use the full date range of the suspicious activity. State the methodology for the aggregate amount (gross or net, whether pass-through funds are counted once or twice) and apply it consistently. |
| Advisory key terms | If a FinCEN advisory applies, enter its key term in the filing institution note to FinCEN and mention it in the narrative. |
| Narrative | Limited to 17,000 characters in the e-filing form; a supplementary file such as a comma-separated transaction listing can be attached subject to size limits [verify current limits]. |

#### Timing

| Scenario | Deadline |
| --- | --- |
| Suspect identified at detection | 30 calendar days from the date of initial detection of facts that may constitute a basis for filing |
| No suspect identified at detection | Up to 60 calendar days from detection, with the filing made as soon as a suspect is identified where possible |
| Ongoing scheme needing immediate attention | Telephone law enforcement promptly and still file timely |
| Continuing activity | See current guidance above; the filing should cover the activity period since the previous related report |

The "initial detection" clock runs from when the institution, during its review or by other means, knows or has reason to suspect the activity meets a suspicion definition. A reasonable period for the review itself is allowed, but the review must be conducted promptly.

#### Confidentiality, Sharing, and Safe Harbor

- Disclosure of a SAR or information revealing its existence is prohibited, with narrow exceptions (for example, to FinCEN, law enforcement, supervisory agencies, and certain permitted sharing with parent or affiliate entities under regulatory guidance).
- The safe harbor protects filing in good faith; it does not protect fabricated or malicious reports.
- Internal need-to-know controls, restricted case management permissions, and logging reduce leakage risk.

---

### Writing the SAR Narrative

#### Purpose and Audience

The narrative is typically the most valuable part of the filing for analysts and investigators. Readers are FIU analysts, federal and local law enforcement, regulators, and later, possibly a prosecutor or court. They are busy, often not specialists in the institution's products, and they search and link reports across institutions. The narrative should therefore be self-contained, precise, chronological, and factual.

#### The Six Questions

| Question | Narrative content |
| --- | --- |
| Who | Subjects, their roles and relationships, accounts, beneficial owners, counterparties, and the institution personnel who observed activity |
| What | The suspicious activity, instruments, amounts, and typology |
| When | Specific dates and date range, plus pattern timing (for example, within two business days of each deposit) |
| Where | Branches, channels, geographies, counterparty institutions and countries |
| Why | Why the activity is suspicious: deviation from profile, absence of apparent lawful purpose, resemblance to a typology |
| How | The mechanics: sequence of transactions, instruments, intermediaries, and how the activity was detected |

These are checks on completeness, not literal headings.

#### Three-Part Structure

1. **Introduction.** Purpose of the filing, subject names and identifiers, accounts, date range, total amount and method, activity type, and any advisory key term, and a brief statement of why it is suspicious.
2. **Body.** Detailed, chronological description of the facts: customer profile, observed activity with specific dates and amounts, counterparties, analysis performed, customer contact and explanations, open-source findings, and relevant prior reports (with filing identifiers).
3. **Conclusion.** Actions taken (monitoring, restriction, exit), law enforcement contacts, location and availability of supporting documentation, and contact information for follow-up.

#### Writing Principles

| Principle | Guidance |
| --- | --- |
| Fact first | State observed facts, then analysis. Separate what the institution observed from what it infers. |
| Quantify | Use amounts, counts, dates, ratios, and comparisons to profile, not words like "large" or "frequent" alone. |
| Chronology | Present events in time order, or group by activity type and keep time order inside each group. |
| Precise terminology | Use plain language, spell out acronyms on first use, and avoid internal system jargon. |
| Calibrated language | Use "appears to," "is consistent with," and "the institution suspects" where inference is involved. Avoid asserting guilt or legal conclusions such as "the customer is laundering money." |
| Identifiers | Include account numbers, wire reference numbers, check numbers, counterparty names and addresses, IP addresses, device IDs, phone numbers, emails, wallet addresses, transaction hashes, and related CTR or SAR identifiers. |
| Completeness without padding | Include everything necessary to understand the activity, omit repetition, and use attached listings for long transaction lists. |
| Neutrality and respect | Avoid speculation about motive or character, and avoid protected-class references unless directly material to the facts. |

#### Common Deficiencies

| Deficiency | Why it fails | Remedy |
| --- | --- | --- |
| "Customer made multiple cash deposits that were unusual." | No amounts, dates, locations, or baseline | State count, amounts, date range, and baseline |
| Conclusory labels without facts | Analysts cannot verify or link | Describe the facts that support the label |
| Missing counterparties | Prevents network linkage | List counterparties, institutions, countries |
| Unexplained total amount | Aggregate cannot be reconciled | State the calculation method |
| Copied boilerplate across cases | Hides case-specific facts | Tailor every narrative; use templates only as scaffolding |
| Speculation about crimes the facts do not support | Reduces credibility | Limit to well-grounded suspicion and state its basis |
| No actions taken | Leaves readers unsure whether the account is still open | State account status and controls |
| Missing prior-report references | Breaks continuity | Cite prior SAR identifiers and what changed |

#### Narrative Template

```text
INTRODUCTION
[Institution] is filing this SAR to report suspected [activity type(s)] by
[subject name(s)] ([identifier]), the holder of [account type] ending [xxxx],
for the period [start date] to [end date]. The total reported is USD [amount],
calculated as [method]. [One or two sentences stating why the activity is suspicious.]
[Advisory key term, if applicable.]

CUSTOMER PROFILE
[Date account opened; business or occupation as declared; ownership and signers;
expected activity declared at onboarding; relationship products; length of history.]

ACTIVITY DESCRIPTION
[Chronological or typology-grouped facts: instruments, dates, amounts, locations,
counterparties, intermediaries, wire references. Comparison to baseline (counts, averages,
standard deviations, peer data). Pass-through measures. Structuring measures.]

ADDITIONAL INFORMATION
[Customer contact and responses; documents requested and received; open-source
and registry findings; negative news; network links to other customers;
related CTRs and prior SARs with identifiers.]

CONCLUSION
[Why the activity has no apparent business or lawful purpose or evades reporting;
actions taken; law enforcement contacts; location of supporting documentation;
contact name and telephone number.]
```

#### Narrative Quality Rubric

| Criterion | Weight | Evaluation questions |
| --- | --- | --- |
| Completeness | 25 | Are all six questions answered, with all identifiers and amounts? |
| Accuracy | 20 | Do figures reconcile to the case file and the SAR fields? |
| Clarity and structure | 20 | Is it chronological, readable without internal knowledge, and free of jargon? |
| Analytical value | 20 | Does it explain why the activity is suspicious and how it connects to a typology? |
| Actionability | 15 | Can an investigator identify subjects, accounts, counterparties, and next steps from it? |

---

### Comprehensive Worked Case

#### Facts (fictional)

Harborline Import Group LLC holds a business checking account (ending 4417) opened on 12 May 2025. At onboarding it described itself as a wholesale importer of kitchenware with three employees, sole owner and signer R. Delgado, expected monthly cash deposits up to $15,000, and expected monthly incoming wires up to $40,000. In the 12 months before July 2026, monthly cash deposits had a mean of $11,800 and a standard deviation of $2,100.

The transaction monitoring system alerted on 7 October 2026 for cash deposits near the reporting threshold followed by international wires. The review window was 1 July 2026 to 30 September 2026.

| Observation | Amount or count |
| --- | --- |
| Cash deposits | 40 deposits, $368,400 total, range $8,400 to $9,900, average $9,210, across six branches |
| Deposit days | 36 days: 32 days with a single deposit; 4 days with deposits at two branches aggregating over $10,000 (CTRs filed) |
| Incoming wires | 3 wires totaling $92,500 from Delmar Consulting Group LLC, described as consulting services ($30,000, $32,500, $30,000) |
| Total credits | $460,900 |
| Outgoing international wires | 23 wires totaling $429,000: $262,000 to Pearl Meridian Trading Ltd (Hong Kong) and $167,000 to Gulfstream Wares FZE (UAE), described as payment for goods |
| Other debits | $21,600 (payroll, rent, utilities) |
| Opening and closing balance | $14,200 to $24,500 |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 440" width="100%" role="img" aria-label="Harborline fund flow (svg_diagram)">
<title>Harborline Fund Flow, July to September 2026 (svg_diagram)</title>
<rect x="0" y="0" width="820" height="440" fill="#ffffff" />
<text x="410" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Harborline Fund Flow, July to September 2026 (svg_diagram)</text>
<rect x="20" y="70" width="220" height="70" rx="6" fill="#fff4e5" stroke="#b36b00" stroke-width="2" />
<text x="130" y="97" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Cash deposits (40 items)</text>
<text x="130" y="117" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">6 branches, USD 368,400</text>
<rect x="20" y="230" width="220" height="70" rx="6" fill="#fff4e5" stroke="#b36b00" stroke-width="2" />
<text x="130" y="257" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Incoming wires (3)</text>
<text x="130" y="277" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Delmar Consulting, USD 92,500</text>
<rect x="310" y="130" width="200" height="110" rx="6" fill="#e8f0fe" stroke="#1a4fa0" stroke-width="2" />
<text x="410" y="165" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Harborline Import Group LLC</text>
<text x="410" y="185" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Account ending 4417</text>
<text x="410" y="205" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Credits USD 460,900</text>
<rect x="590" y="70" width="210" height="70" rx="6" fill="#fde8e8" stroke="#b3261e" stroke-width="2" />
<text x="695" y="97" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Pearl Meridian Trading Ltd</text>
<text x="695" y="117" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Hong Kong, USD 262,000</text>
<rect x="590" y="230" width="210" height="70" rx="6" fill="#fde8e8" stroke="#b3261e" stroke-width="2" />
<text x="695" y="257" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Gulfstream Wares FZE</text>
<text x="695" y="277" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">UAE, USD 167,000</text>
<rect x="310" y="320" width="200" height="50" rx="6" fill="#eef7ee" stroke="#2e7d32" stroke-width="2" />
<text x="410" y="342" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Operating debits</text>
<text x="410" y="360" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">USD 21,600</text>
<line x1="240" y1="105" x2="310" y2="160" stroke="#333333" stroke-width="2" marker-end="url(#arrK)" />
<line x1="240" y1="265" x2="310" y2="210" stroke="#333333" stroke-width="2" marker-end="url(#arrK)" />
<line x1="510" y1="160" x2="590" y2="105" stroke="#333333" stroke-width="2" marker-end="url(#arrK)" />
<line x1="510" y1="210" x2="590" y2="265" stroke="#333333" stroke-width="2" marker-end="url(#arrK)" />
<line x1="410" y1="240" x2="410" y2="320" stroke="#333333" stroke-width="2" marker-end="url(#arrK)" />
<text x="30" y="405" font-family="Arial, sans-serif" font-size="12" fill="#111111">Pass-through ratio: 429,000 / 460,900 = 93.1% Opening balance 14,200, closing balance 24,500</text>
<text x="30" y="425" font-family="Arial, sans-serif" font-size="12" fill="#111111">All entities and amounts are fictional.</text>
</svg>

#### Step 1: Profile Deviation

Quarterly cash deposits of $368,400 average $122,800 per month.

$$z = \frac{122{,}800 - 11{,}800}{2{,}100} = \frac{111{,}000}{2{,}100} \approx 52.9$$

Monthly cash is about 10.4 times the prior mean and about 8.2 times the declared maximum of $15,000 per month ($122{,}800 / 15{,}000 \approx 8.19$).

#### Step 2: Structuring Measures

$$S_{band} = \frac{40}{40} = 100\%$$

All 40 deposits fall between $8,400 and $9,900, within the band of $8,000 to $9,999. On 32 of 36 deposit days a single deposit stayed below $10,000. On the 4 aggregated days, CTRs were filed, so the CTR obligation was met even though the sizing pattern persists. The average deposit of $9,210 sits tightly below the threshold, which is atypical for an importer whose sales would be expected to produce irregular amounts.

#### Step 3: Pass-Through Analysis

$$PTR = \frac{429{,}000}{460{,}900} \approx 0.931$$

Lag analysis showed the outgoing wires followed deposits within one to three business days. Operating debits of $21,600 represent 4.7\% of credits, and the account shows no payments to freight forwarders, customs brokers, U.S. suppliers, or insurers, and no customer receipts through ACH, check, or card consistent with wholesale activity. Balance check: $14{,}200 + 460{,}900 - 429{,}000 - 21{,}600 = 24{,}500$, which reconciles to the closing balance.

#### Step 4: Counterparty and Open-Source Review

- Pearl Meridian Trading Ltd and Gulfstream Wares FZE list the same registered agent address in public registry results, and no verifiable operating presence was found for Pearl Meridian.
- Delmar Consulting Group LLC was formed in a U.S. state registry four months before its first wire, and its stated services do not match the customer's kitchenware import business.
- Incoming wires are round amounts described as consulting, which is inconsistent with the customer's profile.

#### Step 5: Customer Inquiry

On 14 October 2026 the relationship manager asked about the source of the cash. The customer said it came from walk-in wholesale customers, but as of the filing date had not supplied invoices, a customer list, or point-of-sale records.

#### Step 6: Typology Assessment

The pattern fits structured placement through cash deposits, followed by rapid layering through international wires to loosely linked entities, with possible trade-based laundering or fictitious invoicing. The pattern meets prongs 2 and 3 of the suspicion standard (evasion and no apparent lawful purpose after examination) and is consistent with prong 1.

#### Step 7: Decision and Timing

The investigator concludes on 28 October 2026 that the suspicion standard is met. The SAR is due within 30 calendar days of that determination, by 27 November 2026, since the subject is identified. The institution restricts outgoing international wires from the account pending further review, and refers the matter for consideration of an exit decision after consultation with legal and the BSA officer.

#### Step 8: Aggregate Amount

Suspicious activity total, counted gross: cash $368,400 + incoming wires $92,500 + outgoing wires $429,000 = $889,900. Institutions differ in how they treat pass-through funds, so the narrative states the method.

#### Step 9: SAR Narrative (fictional)

```text
INTRODUCTION
[Bank Name] is filing this SAR to report suspected structuring of cash deposits and rapid
movement of funds through international wires by Harborline Import Group LLC (EIN
[xx-xxxxxxx]), holder of business checking account ending 4417, for the period 07/01/2026
through 09/30/2026. The total reported is USD 889,900, calculated by adding gross suspicious
credits (cash USD 368,400; incoming wires USD 92,500) and gross suspicious debits (outgoing
wires USD 429,000); funds were not netted. The activity is inconsistent with the customer's
declared business and appears designed to avoid currency reporting requirements.

CUSTOMER PROFILE
The account was opened 05/12/2025. The customer described itself as a wholesale importer of
kitchenware with three employees and sole owner and signer R. Delgado (identifiers in subject
fields). Expected activity at onboarding was monthly cash deposits up to USD 15,000 and
monthly incoming wires up to USD 40,000. From 07/2025 to 06/2026, monthly cash deposits
averaged USD 11,800 (standard deviation USD 2,100).

ACTIVITY DESCRIPTION
Cash: Between 07/01/2026 and 09/30/2026 the account received 40 cash deposits totaling
USD 368,400 at six branches [branch names]. Each deposit was between USD 8,400 and
USD 9,900 (average USD 9,210). Deposits occurred on 36 days; on 32 days a single deposit was
made and on 4 days deposits at two branches aggregated above USD 10,000 (CTR BSA IDs
[listed]). Average monthly cash was USD 122,800, about 8.2 times the declared maximum and
52.9 standard deviations above the customer's prior 12-month mean.
Outgoing wires: Within one to three business days of the deposits, the customer sent 23
international wires totaling USD 429,000: 14 wires totaling USD 262,000 to Pearl Meridian
Trading Ltd, Hong Kong, and 9 wires totaling USD 167,000 to Gulfstream Wares FZE, United Arab
Emirates. Wire references and dates are in the attached listing. Remittance information stated
"payment for goods."
Incoming wires: On [dates] the account received three round-amount wires (USD 30,000,
USD 32,500, USD 30,000; total USD 92,500) from Delmar Consulting Group LLC, described as
consulting services, which does not fit the customer's declared business.
Account behavior: Outgoing wires equaled 93.1% of total credits of USD 460,900. The account
shows no payments to freight forwarders, customs brokers, U.S. suppliers, or insurers, and no
customer receipts by ACH, check, or card. Other debits were USD 21,600 (payroll, rent,
utilities). The balance moved from USD 14,200 to USD 24,500.

ADDITIONAL INFORMATION
Public registry research shows Pearl Meridian Trading Ltd and Gulfstream Wares FZE list the
same registered agent address, and no operating presence was found for Pearl Meridian.
Delmar Consulting Group LLC was registered four months before its first wire. On 10/14/2026
the relationship manager asked about the source of cash; the customer said it came from
walk-in wholesale customers but had not provided invoices, a customer list, or sales records
as of the filing date. No prior SARs on this subject were identified.

CONCLUSION
The institution suspects the cash deposits were sized to avoid currency reporting and that the
account was used to move funds to offshore entities with no apparent business or lawful
purpose, consistent with structuring and layering. The institution has restricted outgoing
international wires and is evaluating the relationship. No law enforcement inquiry related to
this subject has been received. Supporting documentation (statements, wire records, deposit
slips, CTR records, case file) is retained and available on request. Contact: [BSA Officer,
telephone].
```

**Output**

| Result | Value |
| --- | --- |
| Decision | File SAR |
| Activity category | Structuring and money laundering (rapid movement of funds, no apparent business purpose) |
| Total reported | $889,900 gross |
| Deadline | 27 November 2026 (30 days from the 28 October determination) |
| Account action | Outgoing international wire restriction; exit under evaluation |
| Parallel obligations | CTRs already filed for four aggregated days; review for any CTR gaps |

---

### Evidence Handling and the Forensic Accountant's Role

Forensic accountants may support the investigation inside an institution, work for regulators or law enforcement, or serve as consultants and expert witnesses in civil recovery and criminal matters.

| Practice area | Requirement |
| --- | --- |
| Chain of custody | Log the source, date, handler, and storage for every document and data extract; preserve originals |
| Reproducibility | Record queries, filters, software versions, and parameters so another analyst can reproduce each schedule |
| Data integrity | Reconcile extracts to source system control totals before analysis |
| Workpaper standards | Link each conclusion to supporting evidence; separate facts, inferences, and assumptions |
| Independence and objectivity | Document alternative explanations considered and why they were rejected |
| Privilege and confidentiality | Understand SAR confidentiality and attorney-client privilege boundaries before sharing work product |
| Expert reporting | State methodology, limitations, and basis for opinions; avoid opining on guilt or intent |

---

### Governance, Quality Assurance, and Technology

#### Controls

1. Four-eyes review: investigator and reviewer sign-off on narratives and decisions.
2. Escalation to a SAR committee or senior approver for complex, high-profile, insider, PEP, or law enforcement-related cases.
3. Timeliness monitoring with aged-case reporting and regulatory deadline tracking.
4. Periodic quality assurance sampling against the narrative rubric, with defect root-cause analysis.
5. Training, including typology updates and narrative writing workshops.
6. Independent testing of case management, decision documentation, and monitoring scenarios.
7. Model validation, data lineage, and change control for monitoring systems.

#### AI-Assisted Investigation and Drafting

Tools that summarize case data or draft narratives can improve consistency and speed, but outputs require human verification against source records. Control considerations include confirming every figure and identifier, preventing unsupported statements (fabricated facts), protecting SAR confidentiality and personal data in tool inputs, maintaining an audit trail of prompts and outputs, and validating that tools do not introduce bias. Behavior varies by tool and configuration, so test and approve each use case before production.

---

### Common Errors Checklist

- Treating an alert as a conclusion, or closing it without testing the customer's explanation against all facts.
- Failing to aggregate cash across branches, accounts, and related persons by business day.
- Reporting amounts without stating the aggregation method, or with figures that do not reconcile to the case file.
- Writing conclusory narratives with no dates, amounts, counterparties, or identifiers.
- Omitting the customer's profile, so readers cannot see the deviation.
- Using speculative or accusatory language beyond what the facts support.
- Missing prior SAR identifiers and CTR references.
- Letting the filing clock slip by delaying the review decision, or counting from the wrong detection date.
- Disclosing or hinting at a SAR to the customer or unauthorized staff.
- Closing an account instead of filing, or filing without considering account controls.
- Relying on automated tool output without independent corroboration.
- Ignoring portfolio-level and network patterns by examining customers in isolation.

---

### Capstone Practicum Deliverables

A complete capstone submission typically contains:

1. **Case file** with alert, data requests, evidence index, and chain-of-custody log.
2. **Customer profile and baseline analysis** with expected activity and peer comparisons.
3. **Quantitative schedules** (profile deviation, pass-through, structuring, deposit or net worth analysis, tracing).
4. **Network diagram** of subjects, accounts, and counterparties.
5. **Typology assessment** mapped to red flags and evidence.
6. **Decision memo** applying the suspicion standard with alternatives considered.
7. **SAR form field completion sheet** and **narrative** meeting the quality rubric.
8. **Timeline and deadline calculation**.
9. **Post-filing plan** covering monitoring, account action, law enforcement liaison, and retention.
10. **Quality review** scoring the narrative and listing improvements.

---

### Practice Problems and Solutions

**Problem 1: Pass-through ratio.** A business account receives $250,000 in wires over five days and sends out $236,000 in wires within the following five days. Operating debits were $6,000, and the account opened and closed the period with the same balance. Compute $PTR$ and check the balance.

*Solution.* $PTR = 236{,}000 / 250{,}000 = 0.944$. Balance check: $250{,}000 - 236{,}000 - 6{,}000 = 8{,}000$, so the closing balance exceeds the opening balance by $8,000. The stated "same balance" assumption is inconsistent with the figures, and the investigator should reconcile the missing $8,000 (for example, other debits not captured) before relying on the analysis.

**Problem 2: Profile deviation.** A customer's historical monthly cash deposits have a mean of $20,000 and a standard deviation of $4,000. This month's deposits were $64,000. Compute $z$ and state what it does and does not prove.

*Solution.* $z = (64{,}000 - 20{,}000) / 4{,}000 = 11$. It shows a very large deviation from history. It does not establish suspicion, because a legitimate explanation (such as a seasonal sale or asset disposal) must be examined and documented.

**Problem 3: Net worth method.** A subject's net worth rose from $180,000 to $520,000 during the period. Living expenditures were $95,000 and verified legitimate income was $140,000. Compute unexplained income.

*Solution.* $UI = (520{,}000 - 180{,}000) + 95{,}000 - 140{,}000 = 340{,}000 + 95{,}000 - 140{,}000 = 295{,}000$. The $295,000 is unexplained income to be tested against alternative explanations such as gifts, inheritance, or unreported legitimate sources.

**Problem 4: SAR deadline.** A bank reviewer concludes on 12 March 2026 that facts support a SAR and the suspect is identified. What is the latest filing date? What if no suspect had been identified?

*Solution.* 30 calendar days from 12 March 2026 is 11 April 2026. If no suspect was identified, the outer limit is 60 calendar days, which is 11 May 2026, though the filing should still be made as soon as practicable.

**Problem 5: Continuing activity timeline.** An institution that follows the traditional continuing activity cadence files its initial SAR on day 30 after detection. Using the current illustrated timeline, when does the 90-day review period end, and what is the latest date for the continuing SAR?

*Solution.* The review period ends at day 120 after detection (30 + 90). The continuing SAR is due by day 150 after detection, which is 120 days after the initial filing. Institutions may choose a different risk-based schedule, so confirm the applicable guidance and internal policy.

**Problem 6: Narrative critique.** Identify the deficiencies in this narrative: "The customer made many large cash deposits and wired money overseas. This looks like money laundering."

*Solution.* It lacks subject and account identifiers, date range, deposit counts and amounts, counterparty names and countries, baseline comparison, total amount and method, customer inquiry, actions taken, and supporting documentation location. It also asserts a legal conclusion ("this looks like money laundering") without facts, and does not explain why the activity lacks an apparent lawful purpose.

---

### Conclusion

A strong AML investigation reconstructs what actually happened to the money, tests the customer's explanation against verified facts, and applies the suspicion standard transparently. A strong SAR narrative turns that work into a precise, chronological, self-contained account that an analyst can use without further explanation. Quantitative forensic techniques, including profile deviation, pass-through ratios, structuring measures, deposit and net worth methods, tracing, and network analysis, provide the evidence base. Recent regulatory developments emphasize risk-based programs and effective outcomes, but the core expectations of timely, well-supported, and well-documented decisions remain.

**Related Topics**

- Customer due diligence, beneficial ownership, and enhanced due diligence
- Transaction monitoring scenario design, tuning, and model validation
- Sanctions screening, OFAC reporting, and sanctions evasion typologies
- Trade-based money laundering and trade finance red flags
- Virtual asset investigations and blockchain analytics
- Asset tracing, recovery, and civil forfeiture
- Expert witness reporting and testimony in financial crime matters
- Information sharing under Section 314 and public-private partnerships
- Fraud investigation and fraud-to-laundering linkages
- AML program governance, independent testing, and regulatory examinations

**Next Steps**

- Rebuild the worked case with a different typology (for example, a funnel account network) and prepare the full case file and narrative.
- Draft a jurisdiction matrix comparing reporting thresholds, deadlines, tipping-off rules, and consent regimes for a multinational institution.
- Create a spreadsheet or script that computes $z$, $PTR$, $S_{band}$, and lagged flow matching from a transaction extract, with tie-out checks.
- Score three sample narratives using the quality rubric and write remediation guidance for each.
- Review internal policies against the current FinCEN FAQs and track the status of the proposed AML/CFT program rule.