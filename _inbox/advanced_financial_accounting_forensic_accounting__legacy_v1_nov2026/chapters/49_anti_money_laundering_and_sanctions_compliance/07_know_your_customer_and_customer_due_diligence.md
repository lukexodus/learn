## Know Your Customer and Customer Due Diligence


### Overview

**Know Your Customer (KYC)** is the process by which a regulated firm establishes who its customer is, who stands behind the customer, what the relationship is for, and what activity to expect. **Customer Due Diligence (CDD)** is the formal legal term for the measures that make up KYC. It is the front-line control of any anti-money laundering (AML) and counter-terrorist financing (CTF) program, because every other control, including monitoring, screening and suspicious activity reporting, depends on the quality of the customer information collected at this stage.

CDD has four core components, set out in FATF Recommendation 10:

1. **Identify** the customer and **verify** identity using reliable, independent source documents, data or information.
2. **Identify the beneficial owner** and take reasonable measures to verify that person's identity, so the firm knows who ultimately owns or controls the customer.
3. **Understand the purpose and intended nature** of the business relationship.
4. Conduct **ongoing due diligence**, scrutinising transactions and keeping information current.

#### Legal Sources

| Regime | Principal CDD requirements |
| --- | --- |
| FATF | R.10 (CDD), R.11 (record-keeping), R.12 (politically exposed persons, PEPs), R.13 (correspondent banking), R.17 (reliance on third parties), R.22 (non-financial businesses and professions), R.24 and R.25 (beneficial ownership transparency) |
| United States | Customer Identification Program (CIP) rules (for banks, 31 CFR 1020.220) and the 2016 CDD Rule on beneficial ownership of legal entity customers (31 CFR 1010.230) under the Bank Secrecy Act |
| United Kingdom | Money Laundering Regulations 2017 (SI 2017/692, as amended): regs 27 and 28 (CDD), 29 (SDD for specific cases), 33 (enhanced due diligence), 35 (PEPs), 37 (simplified due diligence), 39 (reliance), 40 (record-keeping) |
| European Union | Regulation (EU) 2024/1624 (AML Regulation, "AMLR"), applying from 10 July 2027, which standardises CDD across Member States |

Regulation numbers and thresholds should always be verified against the consolidated legal text, because several regimes were amended in 2026 (see Recent Developments).

### The KYC and CDD Lifecycle

```mermaid
flowchart TD
    A["Customer approach or onboarding request"] --> B["Identify customer and any person acting on its behalf"]
    B --> C["Verify identity using reliable independent sources"]
    C --> D["Identify and verify beneficial owners and controllers"]
    D --> E["Screen: sanctions, PEPs, adverse media"]
    E --> F["Understand purpose, nature and expected activity"]
    F --> G["Assign customer risk rating"]
    G --> H{"Risk tier"}
    H -- "Lower" --> I["Simplified measures where law permits"]
    H -- "Standard" --> J["Standard CDD"]
    H -- "Higher" --> K["Enhanced due diligence and senior management approval"]
    I --> L["Approve and open relationship"]
    J --> L
    K --> L
    L --> M["Ongoing monitoring and periodic or event-driven review"]
    M --> N{"Material change or trigger event?"}
    N -- "Yes" --> G
    N -- "No" --> M
```

**Key Points**

- CDD is a **cycle**, not a one-off onboarding event. Risk ratings, ownership information and expected activity profiles must be refreshed.
- The depth of CDD is **risk-based**: simplified where risk is demonstrably lower and the law permits, enhanced where risk is higher.
- Firms must be able to show their reasoning. A file that records what was collected but not why it was sufficient will not satisfy supervisors.

### When CDD Applies

Typical triggers across regimes:

| Trigger | Notes |
| --- | --- |
| Establishing a business relationship | Always |
| Occasional transactions above a threshold | FATF uses USD/EUR 15,000, with lower limits for wire transfers and virtual asset transfers. National thresholds differ and are changing (see UK and EU developments). |
| Suspicion of money laundering or terrorist financing | Regardless of any threshold or exemption |
| Doubts about the veracity or adequacy of previously obtained identification data | Triggers re-verification |
| Existing customers at appropriate times | On the basis of materiality and risk, or upon a trigger event |

### Identification and Verification

**Identification** is collecting the customer's identifying information. **Verification** is confirming that information against a reliable, independent source. Firms must do both.

#### Individuals

| Element | Examples of information | Examples of verification sources |
| --- | --- | --- |
| Name, date of birth | Full legal name, other names | Government-issued photo ID (passport, national ID, driving licence), certified digital identity service |
| Address | Residential address | Utility bill, bank statement, government correspondence, electoral or address databases |
| Nationality and tax residence | Where relevant to risk | Passport, tax self-certification |
| Occupation and source of income | For risk assessment and profile | Employer information, payslips (higher risk) |

#### Legal Entities, Trusts and Other Structures

| Customer type | Information to collect | Verification examples |
| --- | --- | --- |
| Company | Name, legal form, registration number, registered office and principal place of business, directors, powers that bind the entity, ownership and control structure | Company register extracts, certificate of incorporation, constitutional documents, audited accounts |
| Partnership | Partners, partnership agreement, ownership and control | Partnership agreement, registration documents |
| Trust | Settlor, trustees, protector, beneficiaries or class of beneficiaries, and any other person exercising ultimate control | Trust deed (or extracts), trust register entry where available |
| Non-profit organisation | Purpose, governance, funding sources, geographies of operation | Charity register, governing documents |
| Person acting on behalf | Identity and authority | Power of attorney, board resolution, authorised signatory list |

#### Timing and Exceptions

Verification is normally completed before the relationship is established or the transaction carried out. Many regimes permit verification to be completed during or after establishing the relationship where this is necessary to avoid interrupting the normal conduct of business, risk is low and verification is completed as soon as practicable afterwards. Some narrow exceptions exist, for example in a 2026 UK amendment concerning accounts opened for customers of an insolvent bank (see Recent Developments).

### Beneficial Ownership

A **beneficial owner** is the natural person who ultimately owns or controls the customer, or on whose behalf a transaction is conducted. Regimes generally use two prongs:

- **Ownership prong:** individuals who own, directly or indirectly, a stated percentage of the entity. The US CDD Rule uses 25 percent or more, and the UK Money Laundering Regulations use more than 25 percent. Verify the exact threshold and wording in the applicable regime.
- **Control prong:** individuals who exercise ultimate effective control by other means (voting rights, right to appoint directors, veto powers, informal influence). If no individual meets the ownership test, firms identify the individuals exercising control, and as a last resort the senior managing official.

#### Calculating Effective Ownership

Indirect ownership is calculated by multiplying percentages along each ownership chain and summing across chains.

$$\text{Effective ownership of } P = \sum_{\text{chains}} \prod_{\text{links}} s_{\text{link}}$$

**Example**

Customer A is owned 60% by Holdco B and 40% by Fund C. Holdco B is owned 50% by X and 50% by Y. Fund C is owned 20% by X and 80% by Z.

```python
from collections import defaultdict

OWNERSHIP = {
    "A": {"B": 0.60, "C": 0.40},
    "B": {"X": 0.50, "Y": 0.50},
    "C": {"X": 0.20, "Z": 0.80},
}
PERSONS = {"X", "Y", "Z"}

def effective_ownership(entity, share=1.0, acc=None):
    acc = acc if acc is not None else defaultdict(float)
    for owner, pct in OWNERSHIP.get(entity, {}).items():
        if owner in PERSONS:
            acc[owner] += share * pct
        else:
            effective_ownership(owner, share * pct, acc)
    return acc

for person, pct in sorted(effective_ownership("A").items()):
    flag = "beneficial owner (>= 25%)" if pct >= 0.25 else "below threshold"
    print(f"{person}: {pct:.0%} {flag}")
```

**Output**



```
X: 38% beneficial owner (>= 25%)
Y: 30% beneficial owner (>= 25%)
Z: 32% beneficial owner (>= 25%)
```

By hand: $X = 0.6 \times 0.5 + 0.4 \times 0.2 = 0.30 + 0.08 = 0.38$; $Y = 0.6 \times 0.5 = 0.30$; $Z = 0.4 \times 0.8 = 0.32$. The three shares sum to 100%. Each exceeds 25%, so all three require identification and verification. This arithmetic covers ownership only. Control rights, nominee arrangements, circular holdings, bearer instruments and side agreements need human judgement, and the threshold test (more than versus at least 25%) changes the outcome at exactly 25%.

#### Good Practice

- Obtain the ownership structure chart from the customer, then corroborate it independently with registers, constitutional documents and other evidence. Do not rely on a public register alone.
- Report or escalate material discrepancies between the customer's information and registers where the law requires it, for example the UK's discrepancy reporting duty to Companies House.
- Treat unnecessarily complex structures, nominee shareholders, bearer shares and layered offshore entities as risk indicators requiring explanation.

### Risk-Based Tiers: Simplified, Standard and Enhanced

| Tier | When it applies | Typical measures |
| --- | --- | --- |
| Simplified due diligence (SDD) | Lower-risk customers, products or geographies, where the law permits and risk has been demonstrated | Reduced verification detail, lower monitoring or review frequency. It is a reduction in measures, not an exemption, and monitoring and suspicion reporting still apply. |
| Standard CDD | Default | Full identification, verification, beneficial ownership, purpose and nature, ongoing monitoring |
| Enhanced due diligence (EDD) | Higher risk: PEPs, complex or unusual structures and transactions, relationships involving high-risk jurisdictions as defined by the applicable law, correspondent relationships, other high-risk factors | Senior management approval, source of wealth and source of funds, more independent evidence, more frequent reviews, closer monitoring |

```mermaid
flowchart TD
    A["CDD information collected"] --> B{"Mandatory EDD trigger?"}
    B -- "Yes: PEP, correspondent, call-for-action jurisdiction, other legal trigger" --> E["Apply EDD"]
    B -- "No" --> C["Calculate risk score"]
    C --> D{"Score band"}
    D -- "High" --> E
    D -- "Medium" --> F["Standard CDD"]
    D -- "Low and SDD permitted" --> G["Simplified measures with documented rationale"]
    E --> H["Senior management approval"]
    H --> I["Source of wealth and source of funds corroborated"]
    I --> J["Enhanced ongoing monitoring and review schedule"]
    F --> K["Standard monitoring and review schedule"]
    G --> L["Reduced-frequency review and trigger-based monitoring"]
```

### Politically Exposed Persons

A PEP is an individual entrusted with a prominent public function (heads of state, ministers, senior politicians, senior judicial and military officials, senior executives of state-owned enterprises, and senior officials of international organisations), together with **family members** and **known close associates**.

Typical measures:

- Determine whether the customer or beneficial owner is a PEP, family member or close associate, using screening and customer declarations.
- Obtain senior management approval to establish or continue the relationship.
- Establish **source of wealth** and **source of funds**.
- Apply enhanced ongoing monitoring.
- Continue to treat the person as a PEP for a period after leaving office, commonly at least 12 months and then on a risk basis. Verify the exact rule in the applicable regime.

Regimes differ in how they treat domestic PEPs versus foreign PEPs, with a growing emphasis on risk-sensitive treatment rather than automatic high-risk classification.

### Source of Wealth and Source of Funds

| Concept | Definition | Evidence examples |
| --- | --- | --- |
| Source of wealth | How the customer accumulated their total net worth | Sale agreements for businesses or property, probate documents, audited accounts, tax returns, employment history |
| Source of funds | The origin of the specific funds in the relationship or transaction | Bank statements showing the originating account, sale proceeds documentation, loan agreements |

**Example**

A prospective private banking customer declares net worth of £4.0 million. The firm corroborates the following.

| Source | Amount | Evidence |
| --- | --- | --- |
| Sale of a business | £2.2m | Share purchase agreement, bank statements showing receipt |
| Inheritance | £0.6m | Grant of probate |
| Employment savings | £0.5m | Payslips, tax returns |
| Property equity | £0.4m | Land registry title, mortgage statement |
| Unexplained | £0.3m | None provided |

**Output**

$$\text{Corroboration coverage} = \frac{2.2 + 0.6 + 0.5 + 0.4}{4.0} = \frac{3.7}{4.0} = 92.5\%$$

£0.3 million (7.5%) is unexplained. The firm requests further evidence, records the explanation and escalates to senior management if it remains unexplained. Materiality thresholds for acceptable gaps are a matter of firm policy and risk, not a regulatory number.

### Higher-Risk Scenarios

| Scenario | Additional considerations |
| --- | --- |
| Correspondent banking | Understand the respondent's business, supervision, reputation, AML controls and ownership. Obtain senior management approval. Document responsibilities. Avoid relationships with shell banks. |
| High-risk jurisdictions | Apply the measures the applicable law requires for jurisdictions subject to FATF calls for action, and consider FATF increased monitoring status, sanctions exposure and corruption indicators as risk factors. |
| Complex ownership or unusual transactions | Obtain the commercial rationale, evidence of economic substance, and independent confirmation of structure. |
| Cash-intensive businesses | Understand expected cash volumes, bank deposits relative to turnover, and the plausibility of declared revenue. |
| Virtual asset and cryptoasset businesses | Understand licensing and registration, controls, travel rule compliance and wallet exposure. |
| Non-face-to-face and remote onboarding | Stronger identity assurance (see below). |

### Remote Onboarding and Digital Identity

Remote onboarding increases exposure to impersonation, forged documents, synthetic identities and deepfakes. Controls include:

- Document authenticity checks (security features, machine-readable zone and chip reading where available).
- Liveness detection and biometric face matching, with attention to spoofing and presentation attacks.
- Corroboration against independent data (credit bureau, electoral, telecom, government databases).
- Device, behavioural and network signals for fraud detection.
- Use of **certified digital identity services** where a regime recognises them. FATF has published guidance on digital identity and the application of a risk-based approach to it.

Digital identity strengthens identity verification but does not replace the other CDD duties. The firm must still assess customer risk, understand the purpose of the relationship and apply enhanced measures where appropriate.

### Ongoing Due Diligence

Ongoing due diligence has two elements:

1. **Transaction scrutiny:** activity is compared with the firm's knowledge of the customer, their business and risk profile, and where necessary source of funds.
2. **Keeping information current:** documents, data and information are reviewed and updated.

| Review type | Trigger | Typical frequency |
| --- | --- | --- |
| Periodic review | Calendar | Scaled to risk (for example annually for high risk, every two to three years for medium, longer or trigger-only for low) |
| Event-driven review | Change of ownership, new product, adverse media, sanctions or PEP match, unusual activity, SAR filed, change of address to a high-risk jurisdiction | When the event occurs |

**Example**

A customer's onboarding profile states expected monthly turnover of £20,000. Actual turnover in the latest month is £85,000.

$$\text{Deviation ratio} = \frac{85{,}000}{20{,}000} = 4.25$$

A 4.25 times deviation from the expected profile triggers a review. The analyst checks whether there is a documented business reason (a large contract, seasonal peak), obtains evidence if needed, updates the profile and, if the explanation is unsatisfactory, escalates for suspicion assessment. Any deviation ratio used to trigger alerts is an internal parameter that should be calibrated by segment.

### Reliance, Outsourcing and Third Parties

- **Reliance** on another regulated firm's CDD is allowed in many regimes under written arrangements. The relying firm remains liable for compliance and should obtain the CDD information promptly and be able to obtain copies of the underlying documents on request.
- **Outsourcing** KYC tasks to service providers, shared utilities or offshore centres is permitted, but ultimate responsibility stays with the regulated firm, which must assess quality, data protection, access to records and regulator access.
- **Group-wide** application of CDD standards requires policies suited to the highest applicable standard, with local data protection constraints addressed in documented solutions.

### Inability to Complete CDD

```mermaid
flowchart TD
    A["CDD cannot be completed or satisfactorily verified"] --> B["Do not open account or carry out transaction"]
    B --> C{"Existing relationship?"}
    C -- "Yes" --> D["Consider restricting or terminating; manage tipping-off risk"]
    C -- "No" --> E["Decline onboarding"]
    D --> F{"Knowledge or suspicion of ML or TF?"}
    E --> F
    F -- "Yes" --> G["Internal report to MLRO or nominated officer; consider SAR"]
    F -- "No" --> H["Document decision and retain records"]
    G --> H
```

Failure to complete CDD is itself a risk indicator. The decision to decline or exit, any customer communication and any suspicious activity report must be coordinated so as to avoid tipping off.

### Record-Keeping and Data Protection

- Retain CDD records (identity evidence, beneficial ownership information, risk assessments, decisions) and transaction records for the legally required period, commonly at least five years after the end of the relationship or completion of the transaction.
- Records must be retrievable promptly for supervisors, the financial intelligence unit and law enforcement.
- Apply data protection principles (lawful basis, minimisation, purpose limitation, security, deletion at the end of retention periods) within the AML legal framework.

### KYC for Accounting and Professional Services Firms

Accountants, auditors, tax advisers, trust and company service providers and legal professionals are obliged entities in many jurisdictions.

| Topic | Adaptation |
| --- | --- |
| Client and engagement acceptance | Combine CDD with engagement risk assessment (service type, sector, geography, delivery channel, urgency, unusual instructions) |
| Understanding the purpose | Establish the commercial rationale for the engagement and for any complex structure the client asks the firm to set up or advise on |
| Beneficial ownership | Particularly important for company formation, trust and nominee services, and transactions involving opaque structures |
| Client money and pooled accounts | Apply the pooled account requirements of the applicable regime and keep structured risk assessments and records |
| Ongoing monitoring | Review changes in scope, instructions, funding source and third-party payments throughout the engagement |
| Privilege and confidentiality | Train staff on the limits of professional privilege and reporting obligations |

### Quality Assurance and Metrics

| Metric | Purpose |
| --- | --- |
| Percentage of files with CDD deficiencies in QA sampling | Control effectiveness |
| Overdue periodic reviews | Backlog and control decay |
| Onboarding exceptions and overrides approved | Pressure on the control environment |
| Time to onboard (by risk tier) | Operational efficiency, without compromising quality |
| Documented rationale present for risk ratings and SDD decisions | Defensibility |
| Re-verification failures and remediation time | Data quality |

**Example**

A QA team wants 95% confidence that the true rate of material CDD deficiencies does not exceed 5%. Using discovery (zero-deviation) attribute sampling, the required sample size is:

$$n = \frac{\ln(1 - C)}{\ln(1 - p)} = \frac{\ln(0.05)}{\ln(0.95)} \approx \frac{-2.996}{-0.0513} \approx 58.4$$

**Output**

Sample 59 files. If none contains a material deficiency, the team can state with 95% confidence that the true deficiency rate is no more than 5%. If any are found, expand the sample or conclude the control is not operating effectively. The confidence level and tolerable rate are policy choices, and the sample must be randomly drawn or otherwise representative.

### Recent Regulatory Developments

CDD requirements changed significantly in 2026 across the US, UK and EU. Check the current consolidated legal text before relying on any detail.

**United States**

- On 13 February 2026 FinCEN issued exceptive relief (order FIN-2026-R001) from the CDD Rule requirement to identify and verify the beneficial owners of a legal entity customer at every new account opening. Covered institutions are now required to do so only at the customer's first account opening, when they have knowledge of facts that reasonably call into question previously obtained ownership information, and where risk-based triggers arise from ongoing monitoring. The relief is discretionary, so an institution may continue to collect ownership information at each new account, and FinCEN retains authority to revoke it. FinCEN indicated the relief supports revision of the CDD Rule under the Corporate Transparency Act.
- On 11 August 2026 FinCEN announced a final rule, effective on publication on 14 August 2026, that permanently exempts domestic reporting companies and US persons from beneficial ownership information reporting under the Corporate Transparency Act, largely adopting the March 2025 interim final rule. Reporting obligations remain primarily for certain foreign entities registered to do business in the United States. Firms should therefore not assume a government beneficial ownership database exists for US entities, and must continue to collect and verify ownership information themselves.
- A joint customer identification program rule was proposed on 18 June 2026, with comments closing on 21 August 2026, and a final rule is expected after that.

**United Kingdom**

- The Money Laundering and Terrorist Financing (Amendment) Regulations 2026 (SI 2026/621), in force from 30 June 2026, refined CDD and enhanced due diligence requirements, including for unusually complex or unusually large transactions, high-risk jurisdictions and pooled client accounts. They narrowed mandatory jurisdiction-based EDD to "FATF call for action" countries.
- Pooled client accounts are now dealt with through a more risk-based statutory framework, with new additional CDD measures for firms providing pooled accounts to understand the purpose of the account and its intended use. The framework applies to accounts opened from the commencement date.
- Euro-denominated thresholds in the Regulations were converted to sterling, generally on a one-to-one basis except where that would risk misalignment with FATF standards. [Unverified: specific converted figures, such as reported values for occasional transactions and casinos, should be confirmed against the consolidated Regulations.]
- Further changes include provision allowing a credit institution to open an account for a customer of an insolvent bank before CDD is completed (subject to conditions and completion as soon as practicable), enhanced CDD for cryptoasset businesses in correspondent relationships (new regulation 34A), and commentary indicating that sales of off-the-shelf companies are brought explicitly within CDD scope.
- February 2026 HM Treasury and Department for Science, Innovation and Technology guidance confirms that certified digital identity services can be used as a reliable and independent source of identity information for regulation 28 purposes, without replacing wider due diligence obligations.

**European Union**

- The AML Regulation (Regulation (EU) 2024/1624) applies generally from 10 July 2027 and standardises CDD across Member States with less national discretion. The European Anti-Money Laundering Authority is preparing guidelines and technical standards, including on CDD and ongoing monitoring. Until the application date, national transpositions of the existing directive framework continue to apply.

### Common Pitfalls

- **Collecting without verifying.** Records show a passport copy but no check that the document is genuine or that the person is the document holder.
- **Accepting ownership charts at face value** without independent corroboration or testing of the control prong.
- **Treating SDD as no due diligence.** Simplified measures still require a documented risk basis, monitoring and suspicion reporting.
- **Static risk ratings** not refreshed after changes in ownership, activity or geography.
- **Poor source of wealth work for PEPs,** relying on self-declaration without corroboration.
- **Over-reliance on digital identity vendors** without understanding coverage, failure rates and fraud typologies.
- **Backlogs of overdue reviews** and unresolved screening alerts.
- **Inconsistent treatment across jurisdictions in a group,** or unnoticed changes in local law.
- **Blanket de-risking** of customer segments rather than risk-based assessment of individual customers.

### Implementation Checklist

1. Document the CDD policy with defined standards for each customer type and risk tier.
2. Calibrate and validate the customer risk rating model, including mandatory EDD triggers and override controls.
3. Define identity verification standards for in-person, remote and digital channels, including document authenticity and liveness controls.
4. Build beneficial ownership procedures (ownership prong, control prong, corroboration, discrepancy handling).
5. Set EDD procedures for PEPs, correspondent relationships, complex structures and high-risk jurisdictions, with senior management approval.
6. Establish periodic and event-driven review schedules, with workflow, backlog metrics and escalation.
7. Specify how to handle incomplete CDD, including exit, tipping-off and suspicion reporting.
8. Set retention, retrieval and data protection controls for CDD records.
9. Train staff by role and test understanding.
10. Run QA sampling and independent testing, and track findings to closure.
11. Monitor legal change (US, UK and EU developments) and update procedures, systems and training.

**Conclusion**

KYC and CDD turn an anonymous counterparty into a known, risk-rated customer whose activity can be meaningfully monitored. The fundamentals are stable: identify, verify, find the real owners, understand the purpose, and keep the picture current. What changes is how much work is required for each customer and how evidence is gathered. In 2026, the United States reduced repeated beneficial ownership verification and ended domestic ownership reporting, the United Kingdom narrowed mandatory enhanced due diligence while recognising certified digital identity, and the European Union prepared a single CDD rulebook for 2027. In each case, the burden of showing that the customer is genuinely understood stays with the regulated firm.

**Sources**

- [FinCEN Streamlines Beneficial Ownership Requirements (BRG)](https://www.thinkbrg.com/insights/publications/fincen-streamlines-beneficial-ownership-requirements/)
- [FinCEN issues exceptive relief from beneficial ownership identification and verification requirements at each account opening (DLA Piper)](https://www.dlapiper.com/en/insights/publications/2026/03/fincen-issues-exceptive-relief-from-cdd-rule-requirements)
- [FinCEN Limits Beneficial Ownership Review for Subsequent Account Openings (King & Spalding)](https://www.kslaw.com/insights/articles/fincen-limits-beneficial-ownership-review-for-subsequent-account-openings)
- [FinCEN Issues Exceptive Relief to Streamline Beneficial Ownership Requirements (Cleary Gottlieb)](https://www.clearygottlieb.com/news-and-insights/publication-listing/fincen-issues-exceptive-relief-to-streamline-beneficial-ownership-requirements)
- [Information on Complying with the CDD Final Rule (FinCEN)](https://stg2.fincen.gov/resources/statutes-and-regulations/cdd-final-rule)
- [FinCEN Ends Beneficial Ownership Reporting Requirements for U.S. Companies (Morrison Foerster)](https://www.mofo.com/resources/insights/260820-fincen-ends-beneficial-ownership-reporting)
- [FinCEN finalizes CTA rule exempting domestic entities and US persons (Ashurst Perkins Coie)](https://www.ashurstperkinscoie.com/en/insights/fincen-finalizes-cta-rule-exempting-domestic-entities-and-us-persons/)
- [2026 U.S. AML/CFT Regulatory Developments Tracker (Lexology)](https://www.lexology.com/library/detail.aspx?g=94b3d1c5-9ec2-4f4c-939e-df33bd628457)
- [Explanatory Memorandum to the Money Laundering and Terrorist Financing (Amendment) Regulations 2026 (legislation.gov.uk)](https://www.legislation.gov.uk/uksi/2026/621/pdfs/uksiem_20260621_en_001.pdf)
- [Explanatory Note to SI 2026/621 (legislation.gov.uk)](https://www.legislation.gov.uk/uksi/2026/621/note/made)
- [Money Laundering Regulations review (The Law Society)](https://www.lawsociety.org.uk/topics/anti-money-laundering/money-laundering-regulations-review)
- [Money Laundering Regulations 2026: What accountants need to know (ICAS)](https://icas.com/news-insights-events/news/practice/money-laundering-regulations-2026-what-accountants-need-to-know/)
- [What the February 2026 update means for your AML processes (TrustID)](https://www.trustid.co.uk/?p=7876)
- [UK MLR Amendments 2026 (Vestlane)](https://vestlane.com/blog/uk-mlr-amendments-2026/)
- [EU AML regulation AMLR (Signzy)](https://www.signzy.com/regulation-glossary/EU-AML-regulation-AMLR)

**Related Topics**

- Enhanced due diligence and source of wealth investigations
- Beneficial ownership registers and verification techniques
- Politically exposed person identification and screening
- Digital identity, biometric verification and deepfake risk
- Perpetual KYC and event-driven review automation
- Correspondent banking due diligence
- Customer risk rating model design and validation
- Trust and company service provider due diligence
- Transaction monitoring and expected activity profiling
- Sanctions screening at onboarding and ongoing
- KYC quality assurance and sampling methods
- FinCEN CDD Rule revision and EU AMLR implementation planning