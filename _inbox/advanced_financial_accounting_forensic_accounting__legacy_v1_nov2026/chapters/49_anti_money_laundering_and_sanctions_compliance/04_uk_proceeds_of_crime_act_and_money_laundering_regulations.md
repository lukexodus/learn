## UK Proceeds of Crime Act and Money Laundering Regulations


### Overview and Legislative Architecture

The UK anti-money laundering (AML) framework has two layers:

- **Criminal law layer:** the Proceeds of Crime Act 2002 (POCA) and the Terrorism Act 2000 (TACT) create offences. They also provide powers to confiscate, seize and civilly recover criminal property.
- **Regulatory layer:** the Money Laundering, Terrorist Financing and Transfer of Funds (Information on the Payer) Regulations 2017 (SI 2017/692), usually called the **MLRs 2017**, impose preventive duties on firms in scope. These include risk assessment, customer due diligence (CDD), monitoring, record-keeping and training, enforced by supervisors.

The criminal and regulatory layers interlock. A firm that fails to build adequate controls breaches the MLRs. An individual or firm that handles criminal property, or fails to report suspicion, risks POCA offences.

| Instrument | Role in the framework |
| --- | --- |
| POCA 2002, Part 7 | Money laundering offences, reporting obligations, tipping off, authorised disclosures (SARs) |
| POCA 2002, Parts 2, 5, 6, 8 | Confiscation, civil recovery and cash forfeiture, tax powers, investigation powers |
| Terrorism Act 2000, ss.15–18, 21A–21ZC | Terrorist financing offences and parallel disclosure duties |
| MLRs 2017 (as amended) | Preventive obligations, supervision, civil penalties and criminal offences for non-compliance |
| Sanctions and Anti-Money Laundering Act 2018 (SAMLA) | Enabling powers for AML regulations and financial sanctions |
| Criminal Finances Act 2017 | Unexplained wealth orders, account freezing orders, extended moratorium, information-sharing gateways, corporate offences for failure to prevent facilitation of tax evasion |
| Economic Crime (Transparency and Enforcement) Act 2022 | Register of overseas entities, adjusted unexplained wealth order costs protection, sanctions enforcement |
| Economic Crime and Corporate Transparency Act 2023 (ECCTA) | Companies House reform, wider corporate criminal liability (senior manager attribution), failure to prevent fraud offence, further information-sharing provisions |
| Crime and Policing Act 2026 | Major overhaul of POCA confiscation (see Recent Developments) |
| JMLSG, CCAB and Legal Sector Affinity Group guidance | Sector guidance approved by HM Treasury, which courts and supervisors take into account |

### Money Laundering Offences under POCA Part 7

**Criminal property (s.340).** Property is criminal property if it constitutes or represents a person's benefit from criminal conduct, in whole or part and directly or indirectly, and the alleged offender knows or suspects that it does. The "criminal conduct" can be any offence in the UK, or conduct overseas that would be an offence if committed in the UK.

**Three principal offences:**

| Section | Offence | Core conduct | Mental element |
| --- | --- | --- | --- |
| s.327 | Concealing | Concealing, disguising, converting, transferring criminal property or removing it from the UK | Knows or suspects the property is criminal property |
| s.328 | Arrangements | Entering into or becoming concerned in an arrangement that facilitates acquisition, retention, use or control of criminal property | Knows or suspects the arrangement does so |
| s.329 | Acquisition, use, possession | Acquiring, using or possessing criminal property | Knows or suspects the property is criminal property |

The maximum penalty for each is 14 years' imprisonment on indictment, an unlimited fine, or both.

**Statutory defences:**

- **Authorised disclosure:** the person makes a disclosure to a constable, customs officer or nominated officer before the act, or after it if there was a good reason for the delay and the disclosure was made on the person's own initiative. In practice the disclosure goes to the National Crime Agency (NCA), usually as a SAR seeking a Defence Against Money Laundering (DAML).
- **Reasonable excuse for not disclosing.**
- **Adequate consideration (s.329 only):** the person acquired, used or possessed the property for adequate consideration.
- **Overseas conduct:** the person knew or believed, on reasonable grounds, that the conduct occurred overseas and was lawful there, subject to exceptions for serious offences.
- **Threshold amount:** deposit-taking bodies dealing with amounts at or below £250 (the ss.327(2C), 328(5), 329(2C) defences, defined in s.339A), subject to conditions.

**Reporting and related offences:**

| Section | Offence | Notes |
| --- | --- | --- |
| s.330 | Failure to disclose (regulated sector) | Objective test: "reasonable grounds for knowing or suspecting". Maximum 5 years. |
| s.331 | Failure to disclose by nominated officer (regulated sector) | MLRO must report as soon as practicable |
| s.332 | Failure to disclose by other nominated officers | Subjective test (actual knowledge or suspicion) |
| s.333A | Tipping off (regulated sector) | Disclosing that a SAR was made, or that an investigation is contemplated or under way, where this is likely to prejudice an investigation |
| s.342 | Prejudicing an investigation | Falsifying, concealing or destroying documents, or making prejudicial disclosures |

Defences to s.330 include reasonable excuse, **privileged circumstances** for legal professional privilege (which does not protect communications made to further a criminal purpose), and, for individual employees, a defence where the firm failed to provide the training required by the MLRs.

### The Meaning of Suspicion and Key Case Law

| Case | Principle |
| --- | --- |
| *R v Da Silva* [2006] EWCA Crim 1654 | Suspicion is a state of mind that need not be based on reasonable grounds. It requires a possibility, more than fanciful, that the relevant facts exist. |
| *K Ltd v National Westminster Bank* [2006] EWCA Civ 1039 | A bank that suspects a transaction must seek consent and may refuse to proceed. Civil court relief is limited, and tipping off constraints apply. |
| *Shah v HSBC* [2010] EWCA Civ 31 | A bank's duty to a customer coexists with POCA obligations. Delay caused by a good-faith consent request may not give rise to liability. |
| *R v Montila* [2004] UKHL 50 | The criminal property element can attach to proceeds of any crime, and the property must be criminal at the time of the laundering act. |
| *Bowman v Fels* [2005] EWCA Civ 226 | Section 328 does not catch ordinary conduct of litigation by lawyers. |

**Practical consequence:** the threshold for a SAR is low, and the regulated sector's objective test means "I did not think it was suspicious" is not a defence if a reasonable person in the same position, with the same training and information, would have been.

### The SAR and DAML Process

A SAR (authorised disclosure or required disclosure) is submitted to the NCA's UK Financial Intelligence Unit (UKFIU). Where the reporter wants to proceed with the activity, it requests a DAML.

```mermaid
flowchart TD
    A["Employee identifies unusual activity"] --> B["Internal report to MLRO / nominated officer"]
    B --> C{"MLRO assessment: knowledge, suspicion, or reasonable grounds?"}
    C -- "No" --> D["Document rationale and retain record"]
    C -- "Yes" --> E["Submit SAR to NCA UKFIU"]
    E --> F{"DAML requested to proceed?"}
    F -- "No" --> G["Continue monitoring; avoid tipping off"]
    F -- "Yes" --> H["Notice period: 7 working days from the day after submission"]
    H --> I{"NCA response within notice period?"}
    I -- "Consent or no refusal" --> J["Deemed consent: act is protected"]
    I -- "Refusal" --> K["Moratorium period: 31 days from refusal"]
    K --> L{"Court extension under ss.336A-336D?"}
    L -- "Granted" --> M["Extensions in 31-day increments, up to 186 days beyond the initial 31"]
    L -- "No" --> N["Moratorium ends: act protected unless restraint or other order obtained"]
```

**Key Points**

- The notice period is 7 working days. If the NCA refuses within it, a 31-day moratorium follows, which a court can extend up to a further 186 days.
- Consent protects the person from the principal offences for the specific act disclosed only. It does not clean the property.
- Tipping off risk is highest during the notice and moratorium periods. Firms use pre-agreed holding statements and escalate to the MLRO before any customer communication.
- Retain the MLRO's decision log, including decisions not to report, because supervisors and prosecutors test those reasons later.

### Asset Recovery under POCA

#### Confiscation (Part 2, England and Wales)

After conviction, the Crown Court determines whether the defendant has a criminal lifestyle (s.75), calculates the benefit, and orders payment of the recoverable amount.

$$\text{Recoverable amount} = \min(\text{Benefit},\ \text{Available amount})$$

**Criminal lifestyle** exists if the offence is a Schedule 2 "lifestyle" offence, forms part of a course of criminal conduct, or was committed over at least six months, and in each case the defendant benefited by at least £5,000. Where criminal lifestyle is found, the court historically had to make statutory assumptions that assets held in the preceding six years derived from crime.

**Example**

A defendant convicted of fraud is found to have a criminal lifestyle. The court calculates the benefit at £500,000 after applying the statutory assumptions. The defendant's available assets (property equity, cash, a vehicle, and gifts caught by the "tainted gifts" provisions) total £120,000.

**Output**

$$\min(500{,}000,\ 120{,}000) = 120{,}000$$

The confiscation order is for £120,000. A default term of imprisonment applies if it is unpaid. The unpaid balance of the benefit remains and, under the reconsideration provisions, can be revisited if new assets emerge.

#### Restraint Orders (Part 2)

The Crown Court can freeze assets before or during proceedings to prevent dissipation. Banks receiving a restraint order must freeze the relevant accounts, and a restraint order can itself create a s.328 awareness for the bank.

#### Civil Recovery and Cash Forfeiture (Part 5)

| Tool | Standard | Summary |
| --- | --- | --- |
| Civil recovery (High Court) | Balance of probabilities | Enforcement authorities such as the NCA and CPS recover property obtained through unlawful conduct without a criminal conviction |
| Property freezing and interim receiving orders | Good arguable case | Preserve assets pending a civil recovery claim |
| Cash seizure and forfeiture | Balance of probabilities | Cash of at least £1,000 suspected of being recoverable property or intended for use in unlawful conduct |
| Account freezing orders and forfeiture | Reasonable grounds to suspect | Freeze and forfeit funds in bank and building society accounts of at least £1,000, with a lighter process than the full civil recovery claim |

#### Unexplained Wealth Orders (Part 8, ss.362A–362T)

A High Court order requiring a respondent to explain how they obtained property. Conditions:

- The property is worth over £50,000.
- There are reasonable grounds to suspect the respondent's known lawful income was insufficient to obtain it.
- The respondent is a politically exposed person (PEP) from outside the UK or EEA, or there are reasonable grounds to suspect involvement in serious crime.

Failure to respond gives rise to a presumption that the property is recoverable in later civil recovery proceedings.

#### Investigation Powers (Part 8)

Production orders, search and seizure warrants, customer information orders, and account monitoring orders. Financial institutions must comply with customer information orders and account monitoring orders. Forensic accountants regularly support these investigations through tracing and benefit analysis.

### The Money Laundering Regulations 2017

#### Scope: Relevant Persons

The MLRs apply to "relevant persons", including:

- Credit and financial institutions
- Auditors, external accountants, insolvency practitioners and tax advisers
- Independent legal professionals
- Trust or company service providers (TCSPs)
- Estate agents and letting agents (above a rent threshold)
- High value dealers (cash payments above a threshold) and art market participants
- Casinos
- Cryptoasset exchange providers and custodian wallet providers (added in 2020)

**Note:** Many MLRs thresholds were originally expressed in euros. The 2026 amendments reportedly revised some monetary thresholds, so verify the current figures in the consolidated text on legislation.gov.uk before relying on any number. [Unverified]

#### Core Obligations

| Obligation | Reg. | Substance |
| --- | --- | --- |
| Risk assessments | 16–18 | Government and supervisors assess sector risk. Each firm carries out a documented **business-wide risk assessment** covering customers, countries, products, services, transactions and delivery channels. |
| Policies, controls and procedures | 19–21 | Proportionate to size and nature. They include an appointed board-level officer, a nominated officer (MLRO), screening of relevant employees, and an independent audit function where appropriate. |
| Group-wide policies | 20 | Firms with branches or subsidiaries apply group policies, including those outside the UK. |
| Training | 24 | Relevant employees must be made aware of the law and trained to recognise and handle suspicious activity. |
| Customer due diligence | 27, 28 | Identify and verify the customer, identify beneficial owners and take reasonable measures to verify them, and understand the purpose and intended nature of the relationship. Apply on establishing a relationship, on certain occasional transactions, and where there is suspicion or doubt about documents. |
| Ongoing monitoring | 28(11) | Scrutinise transactions and keep CDD information up to date. |
| Discrepancy reporting | 30A | Report material discrepancies between beneficial ownership information obtained and the Companies House register. |
| Inability to complete CDD | 31 | Do not carry out transactions, terminate the relationship, and consider a SAR. |
| Enhanced due diligence (EDD) | 33 | Required in high-risk situations: high-risk third countries, correspondent relationships, PEPs, complex or unusually large transactions, and other high-risk factors. |
| PEPs | 35 | Senior management approval, source of wealth and funds establishment, and enhanced ongoing monitoring. |
| Simplified due diligence (SDD) | 37 | Permitted where a lower risk is demonstrated. It is a reduced measure, not an exemption. |
| Reliance | 39 | Reliance on another regulated firm's CDD is allowed under written arrangements, but the relying firm stays liable. |
| Record-keeping | 40 | Keep CDD records and transaction records for five years after the end of the relationship or completion of the transaction, then delete personal data unless an exception applies. |

#### Risk-Based Approach: Worked Scoring Example

Firms commonly convert qualitative factors into a weighted score:

$$R = \sum_{i} w_i x_i$$

where $x_i$ is the score of each risk factor (1 = low, 5 = high) and $w_i$ is its weight.

**Example**

A prospective customer is a company with a layered offshore ownership structure that wishes to use trade finance products.

| Factor | Weight $w_i$ | Score $x_i$ | Contribution |
| --- | --- | --- | --- |
| Customer type and ownership | 0.30 | 4 | 1.20 |
| Geography | 0.30 | 5 | 1.50 |
| Product and service | 0.25 | 2 | 0.50 |
| Delivery channel | 0.15 | 3 | 0.45 |

**Output**

$$R = 1.20 + 1.50 + 0.50 + 0.45 = 3.65$$

If the firm's internal bands are low below 2.5, medium from 2.5 to 3.5, and high above 3.5, then $R = 3.65$ is **high risk** and triggers EDD. The weights and bands are illustrative internal calibrations, not statutory figures. Supervisors expect the firm to justify its own calibration in the business-wide risk assessment.

#### Beneficial Ownership and Transparency

- Beneficial owner definitions for corporate bodies and trusts are in regs 5 and 6.
- Firms must not rely only on registers. They need to take reasonable steps to verify beneficial ownership independently.
- The Trust Registration Service, the Companies House PSC register and the Register of Overseas Entities support, but do not replace, the firm's own checks.
- ECCTA reforms to Companies House (identity verification for directors and persons with significant control, expanded registrar powers, and AML-supervised registration agents) are being phased in. [Unverified: confirm the current commencement status of each element.]

#### Cryptoassets

Cryptoasset businesses are relevant persons and must register with the FCA. Since 2023 the MLRs have included a "travel rule" requiring originator and beneficiary information to accompany cryptoasset transfers between cryptoasset businesses.

#### Supervision and Enforcement

| Supervisor | Population |
| --- | --- |
| FCA | Banks, financial institutions, cryptoasset businesses |
| HMRC | Estate agents, high value dealers, art market participants, accountancy service providers and TCSPs not supervised elsewhere, money service businesses |
| Gambling Commission | Casinos |
| Professional body supervisors (overseen by OPBAS) | Legal and accountancy sectors |

**Enforcement outcomes:**

- **Civil penalties** and public statements (reg 76).
- **Criminal liability** under reg 86 for contravening specified requirements, with a maximum of two years' imprisonment, a fine, or both. Courts consider whether the person followed HM Treasury-approved guidance.
- **Notable example:** National Westminster Bank pleaded guilty in 2021 to MLRs failures connected to a gold-dealing customer and was fined about £264.8 million. The FCA also publishes substantial civil penalties against banks and fintech firms for financial crime control failings.

### Recent Developments

Because this area changed substantially in 2025–2026, practitioners should work from consolidated legislation and current supervisor guidance.

**Money Laundering and Terrorist Financing (Amendment) Regulations 2026 (SI 2026/621)**

- The amendments were made on 9 June and update the UK AML framework with revised enhanced due diligence requirements, a more proportionate approach to high-risk third countries, new pooled client account provisions, and a requirement to notify the FCA of certain material breaches within 30 days, with most provisions effective from 30 June 2026. [lawsociety](https://www.lawsociety.org.uk/topics/anti-money-laundering/money-laundering-regulations-review)
- They are targeted technical amendments rather than wholesale reform, and a further technical consultation is expected later in 2026. [lawsociety](https://www.lawsociety.org.uk/topics/anti-money-laundering/money-laundering-regulations-review)
- HM Treasury's explanatory memorandum indicates the next comprehensive review of the MLRs is due in 2027. [cryptoslate](https://cryptoslate.com/crypto-laws/uk-money-laundering-terrorist-financing-amendment-regulations-2026/)

**Crime and Policing Act 2026 (POCA reform)**

- The Act received Royal Assent on 29 April 2026 and substantially overhauls the POCA confiscation regime. [mishcon](https://www.mishcon.com/news/the-crime-and-policing-act-2026-widening-the-net-on-corporate-criminal-liability?publication=7658)
- Amendments to Part 2 of POCA came into force on 29 June 2026 through Schedule 21, while some enforcement changes remain pending. Commencement is staggered, so check the commencement regulations for each provision. [7br](https://www.7br.co.uk/2026/07/key-amendments-to-poca-2002-by-kat-shields-and-kate-temple-mabe/)
- A statutory principal objective, to deprive a defendant of the benefit of crime, now guides the exercise of confiscation powers. [gov.uk](https://www.gov.uk/government/publications/crime-and-policing-act-2026-factsheets/crime-and-policing-act-2026-proceeds-of-crime-factsheet)
- Section 7(2) is amended so that a defendant must prove, or the court must otherwise be satisfied of, the facts that reduce the recoverable amount. [legislation](https://www.legislation.gov.uk/ukpga/2026/20/schedule/21)
- Sections 14 and 15, which governed postponement of confiscation and the two-year permitted period, are repealed. [st-philips](https://st-philips.com/news-events/change-to-the-proceeds-of-crime-act-2002-the-permitted-period/)
- The Act formally recognises hidden asset determinations and updates valuation rules for property, cryptocurrency and foreign currency. [farleys](https://www.farleys.com/?p=58569)
- Other reported changes include a prosecutor-led approach to criminal lifestyle and a "serious risk of injustice" limit on the statutory assumptions. Confirm the exact drafting in Schedule 21.

**Reform of AML supervision**

- The government chose a Single Professional Services Supervisor model, with the FCA taking over AML supervision of accountancy service providers, trust and company service providers, and legal services from professional bodies and HMRC. [learnsignal](https://www.learnsignal.com/blog/fca-single-aml-supervisor-accountants-what-changes/)
- Legislation is needed, the transfer has not yet commenced, and OPBAS continues during the transition. [solicitornews](https://solicitornews.co.uk/?p=23308)

**Corporate liability (ECCTA)**

- Senior manager attribution for specified economic crimes and the "failure to prevent fraud" offence (in force from September 2025) increase the corporate exposure relevant to forensic and compliance functions. [Unverified: confirm in-force dates.]

### Forensic Accounting Application

#### Money Laundering Stages and Indicators

| Stage | Typical techniques | Forensic indicators |
| --- | --- | --- |
| Placement | Cash deposits below internal reporting thresholds, use of cash-intensive businesses, money service businesses | Repeated deposits just under thresholds, deposits inconsistent with business profile |
| Layering | Round-tripping, shell companies, trade-based laundering, rapid cross-border transfers, cryptoasset mixing | Pass-through accounts, circular flows, invoices without economic substance |
| Integration | Property purchases, loans from controlled entities, fake investment returns | Source of wealth unexplained, loans from offshore entities with no repayments |

Structuring (splitting transactions to avoid thresholds) is not a standalone UK offence, but it is a strong suspicion indicator. If the funds are criminal property, the deposits may amount to s.327 or s.328 conduct.

#### Trade-Based Money Laundering: Worked Example

Over- and under-invoicing transfers value across borders. The value transferred is:

$$\text{Value transferred} = (P_{\text{invoice}} - P_{\text{benchmark}}) \times Q$$

**Example**

A UK importer pays an overseas affiliate £15 per unit for 80,000 units. Independent benchmarks show a market price of £10 per unit.

**Output**

$$(15 - 10) \times 80{,}000 = 400{,}000$$

Invoice total: £1,200,000. Benchmark value: £800,000. Excess value transferred: **£400,000**, which is 33.3% of the invoice. This supports a suspicion assessment and, where the importer is a regulated entity's customer, a SAR.

#### Screening for Structuring: Python Illustration

The thresholds in this script are internal analytic parameters, not legal requirements. Behaviour may vary by data quality and pandas version.

```python
import pandas as pd

tx = pd.DataFrame({
    "acct": ["A1"] * 5 + ["B2"] * 2,
    "date": pd.to_datetime([
        "2026-03-02", "2026-03-03", "2026-03-04", "2026-03-05",
        "2026-03-09", "2026-03-02", "2026-03-20",
    ]),
    "cash_in": [9500, 9400, 9800, 9600, 2000, 3000, 4000],
})

# Deposits just under an internal review threshold of 10,000
near = tx[(tx.cash_in >= 9000) & (tx.cash_in < 10000)]

flags = near.groupby("acct").agg(
    n=("cash_in", "size"),
    total=("cash_in", "sum"),
    first=("date", "min"),
    last=("date", "max"),
)

# At least 3 near-threshold deposits within 7 days
flags = flags[(flags.n >= 3) & ((flags["last"] - flags["first"]).dt.days <= 7)]
print(flags)
```

**Output** (illustrative)



```
      n  total      first       last
acct
A1    4  38300 2026-03-02 2026-03-05
```

Account A1 shows four near-threshold cash deposits totalling £38,300 within three days, so it is escalated for MLRO review. The script only generates leads. Whether the activity meets the suspicion threshold is a human judgement.

#### Tracing Proceeds

Forensic accountants trace funds through mixed accounts using accepted equitable and statutory approaches, for example the lowest intermediate balance rule for mixed funds, and apply POCA's statutory rules on benefit, tainted gifts and property valuation in confiscation and civil recovery.

### Implementation Checklist for a Regulated Firm

1. Document a business-wide risk assessment and refresh it on material change.
2. Appoint the board-level officer and the nominated officer (MLRO), with deputies and clear authority.
3. Write risk-sensitive CDD, EDD, PEP, sanctions-screening and monitoring procedures.
4. Define internal SAR escalation, DAML handling, tipping off protocols and decision logging.
5. Train all relevant staff on joining and periodically, with role-specific content for front-office, operations and MLRO teams.
6. Test controls through independent audit or compliance monitoring, and record remediation.
7. Retain records for the required period and delete personal data afterwards.
8. Track legislative change (MLRs amendments, POCA reforms) and supervisor notifications, including the new material breach notification duty for FCA-supervised firms.

### Common Pitfalls

- **Treating SAR volume as a metric of compliance.** Defensive over-reporting without analysis weakens intelligence value and does not protect against the objective test.
- **Treating consent as a clean bill of health.** A DAML protects only the disclosed act.
- **Customer-facing tipping off.** Staff explaining "we reported you" or delay reasons carelessly can commit an offence.
- **Relying on registers alone for beneficial ownership.**
- **Static risk scoring.** Scores that are never recalibrated against actual typologies and supervisory findings will not satisfy supervisors.
- **Applying outdated MLRs or POCA text.** Both were amended in 2026.

**Conclusion**

POCA defines what money laundering is, creates the reporting and disclosure mechanics, and provides the recovery tools that strip criminal benefit. The MLRs impose the systems and controls that make a firm able to spot, report and refuse suspicious activity. Forensic accountants work at the intersection, quantifying benefit, tracing flows, assessing suspicion and testing control effectiveness. With the 2026 amendments to both the MLRs and POCA confiscation, and the pending shift of professional services supervision to the FCA, practitioners need to anchor their work in the current consolidated legislation and in guidance approved by HM Treasury.

**Sources**

- [Changes to the Money Laundering Regulations (The Law Society)](https://www.lawsociety.org.uk/topics/anti-money-laundering/money-laundering-regulations-review)
- [UK Money Laundering Amendment Regulations 2026 (CryptoSlate)](https://cryptoslate.com/crypto-laws/uk-money-laundering-terrorist-financing-amendment-regulations-2026/)
- [Crime and Policing Act 2026, Schedule 21 (legislation.gov.uk)](https://www.legislation.gov.uk/ukpga/2026/20/schedule/21)
- [The Crime & Policing Act 2026: Key Amendments to POCA 2002 (7BR)](https://www.7br.co.uk/2026/07/key-amendments-to-poca-2002-by-kat-shields-and-kate-temple-mabe/)
- [Change to the Proceeds of Crime Act 2002: the permitted period (St Philips)](https://st-philips.com/news-events/change-to-the-proceeds-of-crime-act-2002-the-permitted-period/)
- [Crime and Policing Act 2026: proceeds of crime factsheet (GOV.UK)](https://www.gov.uk/government/publications/crime-and-policing-act-2026-factsheets/crime-and-policing-act-2026-proceeds-of-crime-factsheet)
- [The Crime and Policing Act 2026: Widening the net on corporate criminal liability (Mishcon de Reya)](https://www.mishcon.com/news/the-crime-and-policing-act-2026-widening-the-net-on-corporate-criminal-liability?publication=7658)
- [Crime and Policing Act 2026: what do the new POCA reforms mean (Farleys)](https://www.farleys.com/crime-and-policing-act-2026-what-do-the-new-poca-reforms-mean/)
- [FCA as Single AML Supervisor for Accountants (Learnsignal)](https://www.learnsignal.com/blog/fca-single-aml-supervisor-accountants-what-changes/)
- [FCA to take over AML supervision of lawyers (Solicitor News)](https://solicitornews.co.uk/?p=23308)

**Related Topics**

- Suspicious activity reporting: typologies, narrative writing and NCA feedback
- Customer due diligence and beneficial ownership verification techniques
- Politically exposed persons and source of wealth analysis
- UK financial sanctions (OFSI) and SAMLA enforcement
- Terrorism Act 2000 financing offences and disclosure duties
- Unexplained wealth orders and civil recovery case studies
- Trade-based money laundering detection
- Cryptoasset tracing and the travel rule
- Corporate criminal liability: senior manager attribution and failure to prevent fraud
- FATF Recommendations and the UK mutual evaluation process
- Transaction monitoring model validation and tuning
- Asset tracing and confiscation benefit calculation in forensic engagements