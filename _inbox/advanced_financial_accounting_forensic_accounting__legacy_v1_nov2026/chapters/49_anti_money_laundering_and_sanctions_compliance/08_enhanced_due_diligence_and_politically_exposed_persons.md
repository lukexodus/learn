## Enhanced Due Diligence and Politically Exposed Persons


### Overview

**Enhanced Due Diligence (EDD)** is the additional set of measures a regulated firm applies when a customer, relationship or transaction presents a higher risk of money laundering, terrorist financing, corruption or sanctions evasion than standard Customer Due Diligence (CDD) can manage. CDD is the baseline of identifying and verifying the customer and beneficial owners, understanding the purpose of the relationship, and monitoring on an ongoing basis. EDD builds on that baseline with deeper inquiry, independent corroboration, senior approval and closer monitoring.

A **Politically Exposed Person (PEP)** is an individual who holds, or has held, a prominent public function. PEPs are not criminals, but their position gives them access to public funds, influence over procurement and licensing, and the ability to receive bribes or divert state assets. That is why financial crime standards single them out as a category requiring EDD, and why their family members and close associates are caught as well.

| Regime | Source of EDD and PEP requirements |
| --- | --- |
| FATF | Recommendation 10 (CDD, including enhanced measures), Recommendation 12 (PEPs), Recommendation 13 (correspondent banking), Recommendation 19 (higher-risk countries), and FATF guidance on PEPs |
| United Kingdom | Money Laundering Regulations 2017 (SI 2017/692, as amended): regulation 33 (EDD), regulation 35 (PEPs), and FCA guidance on the treatment of PEPs |
| European Union | Regulation (EU) 2024/1624 (AML Regulation, "AMLR"), applying from 10 July 2027: Article 34 (EDD) and Articles 42 to 46 (PEPs) |
| United States | USA PATRIOT Act section 312 and 31 CFR 1010.620 (enhanced due diligence for private banking accounts, including those of senior foreign political figures, and for certain correspondent accounts), supervisory guidance on senior foreign political figures; no general statutory PEP regime for domestic officials |

Regulation numbers and thresholds should always be verified against current consolidated text, because the UK and EU regimes changed in 2025 and 2026 (see Recent Developments).

### When EDD Applies

EDD is triggered in two ways: by **legal mandates** and by the firm's **own risk assessment**.

| Category | Typical triggers |
| --- | --- |
| Legally mandated | PEP relationships (subject to risk-based treatment in some regimes); correspondent relationships with respondents in specified circumstances; business relationships or transactions linked to jurisdictions the applicable law designates; unusually complex or unusually large transactions with no apparent economic or lawful purpose; certain private banking and high-net-worth situations in some regimes |
| Risk-based | Complex or opaque ownership (nominee shareholders, bearer instruments, multi-layered offshore structures); cash-intensive businesses; high-value or anonymous products; links to corruption-prone sectors (extractives, defence, infrastructure, state-owned enterprises); adverse media indicating financial crime; sanctions-adjacent exposure; trade finance with pricing anomalies; virtual asset exposure; unexplained wealth; unwillingness or delay in providing information |

EDD is not a tickbox applied to every customer who happens to share a characteristic. A firm is expected to assess individual risk and apply measures proportionate to it.

```mermaid
flowchart TD
    A["Onboarding or periodic review"] --> B{"Legal mandatory EDD trigger?"}
    B -- "Yes: PEP, correspondent, designated jurisdiction, unusually complex or large transaction" --> F["Apply EDD"]
    B -- "No" --> C{"Higher-risk factors from the risk assessment?"}
    C -- "Yes" --> F
    C -- "No" --> D["Standard or simplified CDD"]
    F --> G["Gather additional information and independent evidence"]
    G --> H["Establish source of wealth and source of funds"]
    H --> I["Adverse media, sanctions and network checks"]
    I --> J{"Risk explained and acceptable?"}
    J -- "Yes" --> K["Senior approval and enhanced monitoring plan"]
    J -- "No" --> L["Decline, exit or escalate; consider SAR"]
    K --> M["Scheduled and event-driven review"]
```

### The EDD Measures Menu

EDD is a toolkit. The firm selects measures to address the specific risk identified, rather than applying the same package to everyone.

| Measure | Purpose | Examples |
| --- | --- | --- |
| Additional identity and ownership information | Resolve opacity | Full ownership chart, identification of all controllers, additional verification sources |
| Understanding the relationship in depth | Test plausibility | Detailed business rationale, expected volumes, counterparties, geographies, products |
| Source of wealth | How total net worth was accumulated | Sale agreements, audited accounts, probate, tax filings, employment history |
| Source of funds | Origin of the specific funds | Bank statements from the originating account, contracts, sale proceeds documentation |
| Senior management approval | Accountability | Documented sign-off by an approver with sufficient knowledge and authority |
| Enhanced ongoing monitoring | Detect deviations | Lower alert thresholds, shorter review cycles, manual review of large transactions |
| Independent verification | Reduce reliance on customer statements | Registry searches, independent reference checks, third-party intelligence reports, site visits |
| Adverse media and open-source research | Detect reputational and criminality signals | Multilingual searches, court records, regulator publications, local press |
| Transaction controls | Limit exposure until comfort is reached | First payment from a verified account in the customer's own name, limits, restrictions on third-party payments |

**Key Points**

- The measures should be **specific to the risk**. A PEP with an inherited fortune requires different evidence from a PEP who is a procurement official with an unexplained offshore property portfolio.
- Every EDD file should record **what the risk was, what was done about it, and why the residual risk is acceptable**. A bare collection of documents is not evidence of analysis.
- If EDD cannot be completed satisfactorily, the firm should not establish or continue the relationship and should consider whether a suspicious activity report is required, taking care to avoid tipping off.

### Source of Wealth and Source of Funds: Forensic Techniques

For forensic accountants, source of wealth work is a reconstruction exercise. The goal is to test whether the customer's declared wealth is explained by identifiable, lawful and documented sources.

| Technique | How it is applied |
| --- | --- |
| Documentary corroboration | Match each claimed source (business sale, inheritance, salary, investment gains) to primary evidence and bank records |
| Timeline reconstruction | Compare timing of wealth accumulation with career, public office, and company events |
| Net worth analysis | Compare change in net worth, plus spending, against known lawful income |
| Lifestyle analysis | Compare observable assets (property, vehicles, schooling, travel) with known income |
| Structure analysis | Trace funds through companies, trusts and nominee arrangements to identify who benefits |
| Counterparty analysis | Identify payers and payees, test links to state bodies, contractors or intermediaries |
| Public record triangulation | Asset declarations (where public), land registries, company registries, court records, leaked-document databases where legitimately usable |

#### Net Worth Method

$$\text{Unexplained funds} = (NW_{\text{end}} - NW_{\text{begin}}) + \text{Expenditure} - \text{Known lawful income}$$

**Example**

A senior official's net worth rose from £1.2 million to £3.0 million over six years. Estimated living expenditure over the period was £0.4 million. Documented lawful after-tax income (salary and declared investments) was £0.9 million.

**Output**

$$\text{Unexplained funds} = (3.0 - 1.2) + 0.4 - 0.9 = 1.3 \text{ (£ million)}$$

Funds applied over the period were $1.8 + 0.4 = 2.2$ million, so the unexplained share is $\frac{1.3}{2.2} \approx 59\%$. This does not prove wrongdoing. Gifts, inheritances, spouse's income, asset revaluation or undisclosed lawful business may explain it. It does establish that significant wealth lacks explanation, so the firm should ask targeted questions, request evidence, and escalate if the explanation is insufficient. Estimates of expenditure and net worth carry uncertainty that should be documented.

#### Evidence Quality

| Stronger | Weaker |
| --- | --- |
| Third-party documents (bank statements, audited accounts, tax assessments, registry extracts) | Customer-prepared summaries |
| Evidence from the originating institution | Screenshots without provenance |
| Multiple independent sources agreeing | A single uncorroborated source |
| Contemporaneous records | Documents created after the event for the purpose of explaining it |

### Politically Exposed Persons

#### Categories

| Category | Description |
| --- | --- |
| Foreign PEP | Holds or has held a prominent public function in a country other than the one where the firm operates or the customer is resident |
| Domestic PEP | Holds or has held a prominent public function in the firm's own jurisdiction |
| International organisation PEP | Holds or has held a prominent function in an international organisation (for example senior officials of the United Nations or multilateral development banks) |

Typical prominent functions include heads of state and government, ministers and deputy ministers, members of parliament, senior members of political party governing bodies, members of supreme and constitutional courts, senior military officers, members of central bank boards and courts of auditors, ambassadors, and senior executives of state-owned enterprises. Middle-ranking and junior officials are generally outside the definition.

#### Family Members and Close Associates

PEP rules extend to connected persons:

| Group | Typical coverage |
| --- | --- |
| Family members | Spouse or civil partner, children and their spouses or partners, parents. Some regimes add siblings in limited cases. |
| Known close associates | Individuals with joint beneficial ownership of legal entities or arrangements with the PEP, or other close business relations; sole beneficial owners of an entity set up for the PEP's benefit |

Definitions vary by regime, so check the applicable legal text and sector guidance.

#### How Regimes Treat PEPs Differently

| Dimension | FATF | United Kingdom | European Union | United States |
| --- | --- | --- | --- | --- |
| Foreign PEPs | Always treated as requiring EDD | EDD required | EDD required | Enhanced scrutiny for senior foreign political figures in private banking and certain correspondent accounts |
| Domestic PEPs | Reasonable measures to determine PEP status, EDD where the relationship is higher risk | Starting point is lower risk than foreign PEPs unless other risk factors exist | Treated like other PEPs under the Regulation (see below) | No dedicated statutory regime; treated through risk-based BSA/AML program |
| Duration after leaving office | Risk-based, no fixed minimum in the Recommendations | At least 12 months, then continue as long as the firm judges risk to persist | At least 12 months, longer where risk persists | No fixed statutory period |
| Senior approval | Required for foreign PEPs and higher-risk relationships | Required, with flexibility on who qualifies as sufficiently senior | Required | Expected under supervisory guidance for covered accounts |

### PEP Risk Assessment

A PEP designation is a **risk indicator, not a risk rating**. The firm should assess each PEP relationship on its facts.

| Factor | Higher risk indicators | Lower risk indicators |
| --- | --- | --- |
| Position and influence | Control over budgets, procurement, licensing, customs, state-owned enterprises | Limited executive authority, short or ceremonial tenure |
| Jurisdiction | High corruption perception, weak governance, secrecy, weak AML supervision, sanctions exposure | Strong governance and transparency, public asset declarations, robust AML regime |
| Customer wealth and funds | Wealth inconsistent with official income, complex offshore structures, unexplained transfers | Wealth clearly explained and corroborated |
| Product and use | Private banking, correspondent access, high-value cross-border payments, trade finance, real estate | Retail products with limited value and transparent usage |
| Adverse information | Credible reports of corruption, financial crime, regulatory or criminal investigations | None identified |
| Time since leaving office | Recently left, or influence retained through party, family or business | Left office long ago with no continuing influence |

**Example**

A firm uses an illustrative scoring approach, with a base score by PEP type (foreign 3, international organisation 2, domestic 1) plus points for specific risk factors, and tiers of Lower (up to 2), Enhanced (3 to 5) and Higher (6 or more).

```python
BASE = {"foreign": 3, "international_org": 2, "domestic": 1}

FACTORS = {
    "high_corruption_jurisdiction": 2,
    "controls_procurement_or_soe": 2,
    "adverse_media_financial_crime": 3,
    "wealth_inconsistent_with_income": 3,
    "complex_offshore_structure": 2,
    "high_risk_product": 1,
}

def tier(score):
    if score <= 2:
        return "Lower"
    if score <= 5:
        return "Enhanced"
    return "Higher"

cases = [
    ("P1", "domestic", []),
    ("P2", "domestic", ["complex_offshore_structure", "wealth_inconsistent_with_income"]),
    ("P3", "foreign", ["high_corruption_jurisdiction", "controls_procurement_or_soe"]),
    ("P4", "foreign", []),
    ("P5", "international_org", ["high_risk_product"]),
]

for cid, ptype, factors in cases:
    score = BASE[ptype] + sum(FACTORS[f] for f in factors)
    print(f"{cid}: {ptype:<17} score={score} -> {tier(score)}")
```

**Output**



```
P1: domestic          score=1 -> Lower
P2: domestic          score=6 -> Higher
P3: foreign           score=7 -> Higher
P4: foreign           score=3 -> Enhanced
P5: international_org score=3 -> Enhanced
```

P1 and P2 are both domestic PEPs but land in different tiers because P2 has risk factors unrelated to the PEP status itself, which is the point of case-by-case assessment. The weights and bands are illustrative internal calibrations, not regulatory figures. A firm must validate and document its own, including any presumptions the law requires (for example a lower-risk starting point for domestic PEPs where applicable).

### The PEP Lifecycle

```mermaid
flowchart TD
    A["Screen customer, beneficial owners, controllers and connected parties"] --> B{"PEP, family member or close associate?"}
    B -- "Possible match" --> D["Resolve alert: confirm or discount with evidence"]
    D --> B
    B -- "No" --> C["Proceed under standard risk process"]
    B -- "Yes" --> E["Classify type: foreign, domestic, international organisation"]
    E --> F["Case-by-case risk assessment"]
    F --> G["Approval by designated senior approver"]
    G --> H["Establish source of wealth and source of funds"]
    H --> I["Enhanced ongoing monitoring"]
    I --> J{"Still in office or within the post-office period?"}
    J -- "Yes" --> I
    J -- "No" --> K["Assess residual risk; remove PEP status when no longer justified"]
```

#### Identification

- **Customer declarations** at onboarding, with clear, neutral wording that explains why the question is asked.
- **Screening** against commercial PEP databases, covering the customer, beneficial owners, directors, controllers and, where relevant, counterparties.
- **Ongoing detection** for existing customers, because people become PEPs after onboarding. Screening frequency is risk-based, with event-driven re-screening when lists or customer information change.
- **Limits of databases.** Coverage of family members and close associates, sub-national officials and state-owned enterprise executives is incomplete, and name matching generates false positives. Combine screening with customer declarations, adverse media and analyst judgement.

#### Approval

Senior management approval is generally required to establish or continue a PEP relationship. Good practice is to document who may approve (individuals with enough knowledge of the firm's risk exposure and enough authority to decide), train them, and escalate higher-risk cases to more senior levels such as the money laundering reporting officer or a risk committee. The approver must receive a proper summary of the risk assessment and evidence, not just a request to sign.

#### Ongoing Monitoring and Review

- Lower alert thresholds and manual review for large or unusual activity.
- Review at least annually for higher-risk PEP relationships, with event-driven reviews upon adverse media, changes in position, or unusual activity.
- Monitoring of payments to and from state bodies, contractors, officials or intermediaries, and of use of lawyers' and agents' accounts.

#### Ceasing to Be a PEP

When the person leaves office, firms should not drop controls automatically on day one and should not keep the label indefinitely without justification. Most regimes require a minimum period of continued enhanced treatment, commonly at least 12 months, and thereafter a risk-based assessment of whether continuing influence or risk justifies keeping measures in place. Systems should record the date the function ended and the reasoned residual-risk assessment, not just an active or inactive flag. When status ends, remove it promptly, including for family members and close associates where the rules allow.

### Typologies and Red Flags

| Typology | Indicators |
| --- | --- |
| Bribery and kickbacks | Payments from contractors or suppliers to PEP-linked companies or family members, consulting fees with no deliverables, success fees linked to government awards |
| Embezzlement and diversion of state funds | Transfers from government or state-owned enterprise accounts to personal or related-party accounts |
| Procurement fraud | Inflated invoices, single-source awards, intermediaries added to supply chains |
| Use of proxies and nominees | Relatives, employees or associates holding assets, nominee directors, trusts with the PEP as hidden beneficiary |
| Layering through corporate structures | Shell companies, back-to-back loans, round-tripping, offshore holding companies, rapid movement through multiple jurisdictions |
| Integration | Purchase of real estate, art, jewellery, yachts or luxury goods, investments in the firm's own jurisdiction, education and lifestyle costs paid by third parties |
| Abuse of professional intermediaries | Use of lawyers', accountants' and corporate service providers' client accounts to obscure the principal |

Specific red flags include wealth that rises sharply after taking office, reluctance to explain sources, requests to conceal PEP involvement, transactions routed through jurisdictions with no clear rationale, and reliance on documents of uncertain provenance.

### Other Contexts

- **Correspondent banking.** Understand the respondent's ownership (including PEP involvement), supervision, reputation, AML controls and the nature of the services provided, obtain senior approval, and do not deal with shell banks.
- **Insurance and investment products.** Determine whether a beneficiary or the beneficial owner of a beneficiary is a PEP before payout, and take enhanced measures where higher risk is identified.
- **Corporate customers.** A PEP may be a beneficial owner or controller of an otherwise ordinary company. Screen beneficial owners and controllers, not just the contracting party.
- **Accountants, lawyers and trust and company service providers.** Apply PEP and EDD measures at client and engagement acceptance, particularly for company formation, trust arrangements, property transactions and holding of client money, and be careful about professional privilege and reporting boundaries.
- **Fair treatment.** PEP status should not by itself lead to refusal of service. Customer communications should be clear and neutral, should explain why information is requested and should not imply wrongdoing.

### Governance, Documentation and Quality

| Area | Good practice |
| --- | --- |
| Policy | Defined PEP categories, risk assessment method, approval authorities, evidence standards, review frequencies, de-classification rules |
| Documentation | Rationale for the risk rating, the measures chosen, evidence reviewed, discrepancies resolved and the approver's decision |
| Training | PEP identification, source of wealth analysis, adverse media assessment, proportionate treatment, tipping-off |
| Management information | Number of PEP relationships by type and tier, overdue reviews, approvals, exits, SARs from PEP relationships |
| Quality assurance | Sampling of PEP files for evidence quality, consistency of risk ratings, timeliness of approvals and reviews |
| Data protection | Lawful basis, minimisation, retention limits and secure handling of sensitive information |

### Recent Regulatory Developments

EDD and PEP rules changed materially in the UK and EU. Verify current text before relying on any detail.

**United Kingdom**

- The Financial Conduct Authority published final guidance on the treatment of PEPs on 7 July 2025, with minor revisions on 15 July 2025, replacing its 2017 guidance. It requires a case-by-case approach to risk assessment, and says the starting point for a domestic PEP, their family members and known close associates is a lower level of risk than for a foreign PEP, while noting that a foreign PEP is not automatically higher risk.
- The guidance gives firms more flexibility over who signs off PEP relationships: any person with sufficient knowledge of the firm's money laundering, terrorist financing and proliferation financing risk exposure and enough authority to make decisions, which does not need to be a C-suite role. Firms should document who these people are and train them.
- Once a person stops meeting the PEP definition, firms are expected to remove PEP status promptly, including for family members and close associates. The guidance also links customer communications to the Consumer Duty, so that requests for information about PEP status are clear, fair and not misleading.
- The Money Laundering and Terrorist Financing (Amendment) Regulations 2026 (SI 2026/621), in force from 30 June 2026, changed the EDD trigger for transactions from those that are "complex or unusually large" to those that are "unusually complex or unusually large, in each case given the nature of the transaction". They also narrowed mandatory jurisdiction-based EDD to the FATF "call for action" jurisdictions. FATF grey-listed countries remain a risk factor to consider in the firm's own risk assessment, and the amendments are about proportionality and not a general relaxation of vigilance.

**European Union**

- The AMLR applies generally from 10 July 2027. Article 42 requires obliged entities, on top of standard CDD, to obtain senior management approval for establishing or continuing relationships with PEPs, to take adequate measures to establish source of wealth and source of funds, and to conduct enhanced ongoing monitoring.
- Article 45 requires measures to continue for persons who cease to be PEPs until the risks no longer exist and in any case for at least 12 months after they cease to hold the function. Article 46 extends the PEP measures to family members and known close associates, and Article 43 provides for a list of prominent public functions.
- The AMLR introduces an EU-wide PEP definition covering domestic, foreign and international organisation PEPs. Commentary reports that the EU treats domestic and foreign PEPs alike for EDD purposes, in contrast with the UK presumption. The European Anti-Money Laundering Authority is due to issue guidelines by 10 July 2027 on criteria for identifying close associates and on the risk level of different categories of PEP, including former PEPs.

**FATF and United States**

- FATF Recommendation 12 and FATF guidance on PEPs remain the international reference. The United States continues to apply enhanced scrutiny to senior foreign political figures through section 312 of the USA PATRIOT Act and supervisory guidance, with no general domestic PEP regime.

### Common Pitfalls

- **Treating PEP status as an automatic high-risk rating,** or conversely applying minimal measures to domestic PEPs without checking other risk factors.
- **Relying on a screening hit or miss** without resolving alerts properly or considering connected persons.
- **Source of wealth by self-declaration only,** with no corroboration.
- **Missing PEP beneficial owners** behind corporate or trust customers.
- **Rubber-stamp approvals** where the approver lacks knowledge or receives no real analysis.
- **Stopping controls on exit from office** without a residual-risk assessment, or retaining PEP status indefinitely without justification.
- **Poor customer communication** that implies suspicion simply because someone is a PEP.
- **Static EDD files** that are not refreshed when activity, ownership or public information changes.
- **Treating EDD as documentation volume** rather than as analysis of whether the wealth and activity make sense.

### Implementation Checklist

1. Define PEP categories, family member and close associate scope, and the rules for former PEPs in each jurisdiction of operation.
2. Set EDD triggers, distinguishing legal mandates from risk-based triggers, and document the rationale.
3. Design the PEP and EDD risk assessment method, including factors, weights, presumptions required by law and override controls.
4. Specify source of wealth and source of funds evidence standards, with a graded list of acceptable documents.
5. Designate approvers, train them and require a documented summary of the risk and evidence for each approval.
6. Configure screening for customers, beneficial owners, controllers and connected parties, with alert resolution procedures and event-driven re-screening.
7. Set enhanced monitoring parameters and review cycles by tier.
8. Establish procedures for incomplete EDD (decline, exit, SAR consideration, tipping-off controls).
9. Build MI, quality assurance and independent testing of PEP and EDD files.
10. Track legal and guidance changes in each jurisdiction and update policies, systems and training.

**Conclusion**

EDD and PEP controls exist to address the combination of high exposure and potentially high impact: relationships where the money may be large, the structures complex, and the consequences of facilitating corruption severe. Effective programs do three things well. They identify relevant individuals, including connected persons and beneficial owners. They investigate wealth and funds with forensic discipline instead of collecting paperwork. They apply proportionate, documented judgement, so that genuine risk is escalated and low-risk individuals are not unfairly excluded. The 2025 and 2026 changes in the UK, and the AMLR coming into application in the EU in 2027, make it essential for firms to keep their definitions, presumptions and evidence standards aligned with the law in each jurisdiction where they operate.

**Sources**

- [PEP talk: The UK FCA issues final guidance on the treatment of politically exposed persons (Lexology)](https://www.lexology.com/library/detail.aspx?g=997569c7-42b0-43eb-9e52-7287b678bc21)
- [UK FCA issues final guidance on PEPs (STEP)](https://www.step.org/industry-news/uk-fca-issues-final-guidance-peps)
- [Politically Exposed Persons: FCA publishes Finalised Guidance (Wiggin)](https://www.wiggin.co.uk/insight/politically-exposed-persons-fca-publishes-finalised-guidance/)
- [FCA Guidance on PEPs: Finalised Guidance Summary (Lexology)](https://www.lexology.com/library/detail.aspx?g=dc747aaa-82e9-42ef-ae93-210a0f5136cf)
- [Explanatory Memorandum to the Money Laundering and Terrorist Financing (Amendment) Regulations 2026 (legislation.gov.uk)](https://www.legislation.gov.uk/uksi/2026/621/pdfs/uksiem_20260621_en_001.pdf)
- [The Money Laundering (Amendment) Regulations 2026: Key Changes and Implications (Stephenson Harwood)](https://www.stephensonharwood.com/post/102mqfv/the-money-laundering-amendment-regulations-2026-key-changes-and-implications/)
- [What the MLR 2026 Amendments Mean for Law Firms and Conveyancers (Credas)](https://credas.com/?p=42890)
- [MUST READ: AML Evolution, Improving Effectiveness (AAT)](https://www.aatcomment.org.uk/aatpowerup/anti-money-laundering/must-read-aml-evolution-improving-effectiveness/)
- [AMLR Article 42: Specific provisions regarding politically exposed persons (Springlex)](https://www.springlex.eu/en/packages/aml/amlr-regulation/article-42/)
- [AMLR Article 45: Measures for persons who cease to be politically exposed persons (Springlex)](https://www.springlex.eu/en/packages/aml/amlr-regulation/article-45/)
- [AMLR Article 46: Family members and persons known to be close associates (Springlex)](https://www.springlex.eu/en/packages/aml/amlr-regulation/article-46/)
- [AMLR Article 43: List of prominent public functions (Springlex)](https://www.springlex.eu/en/packages/aml/amlr-regulation/article-43/)
- [Risk-based approach: key updates (CMS)](https://cms.law/en/lux/publication/risk-based-approach-key-updates)
- [PEPs under AMLR vs UK MLR2017 (FirstAML)](https://stagingwww.firstaml.com/eu-anti-money-laundering-regulations-amlr/politically-exposed-persons-peps/)

**Related Topics**

- Source of wealth investigation and net worth analysis
- Adverse media screening methodology and multilingual research
- Beneficial ownership tracing through trusts, nominees and offshore structures
- Kleptocracy and grand corruption typologies
- Correspondent banking due diligence
- Customer risk rating model design and calibration
- PEP screening list quality, name matching and false positive management
- Trade-based money laundering and EDD for trade finance
- Real estate and luxury asset laundering typologies
- Senior management approval frameworks and governance
- FATF guidance on PEPs and Recommendation 12 assessments
- EU AMLR implementation: AMLA guidelines on PEPs and close associates