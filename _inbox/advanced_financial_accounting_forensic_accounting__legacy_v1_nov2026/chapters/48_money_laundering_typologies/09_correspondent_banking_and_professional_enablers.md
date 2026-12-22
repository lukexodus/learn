## Correspondent Banking and Professional Enablers


### Scope and Learning Objectives

This topic covers two of the most important structural channels for laundering and sanctions evasion. The first is **correspondent banking**, in which one bank holds accounts for, or processes payments on behalf of, another bank, typically to reach a currency or market where the first bank has no presence. The second is **professional enablers**, the lawyers, accountants, trust and company service providers (TCSPs), real estate professionals, advisers and others whose services give illicit funds structure, credibility or access to the financial system. The two meet in practice. A professional forms the structure, a bank account is opened, and a correspondent chain moves the money across borders.

After studying this topic you should be able to:

- Explain how correspondent relationships work and how nested accounts, payable-through accounts, cover payments and cash services create risk.
- Describe the international standards (FATF Recommendations 13, 16 and 22 to 25), US, EU and UK frameworks, and industry tools.
- Classify the typologies of correspondent banking abuse and professional enabling.
- Apply forensic accounting techniques: flow-through analysis, nested-activity detection, nostro reconciliation, client-account analysis and registry concentration analysis.
- Recognize red flags and design due diligence, monitoring and escalation controls.
- Understand ethics, privilege, audit and reporting considerations, and recent regulatory developments.

---

## Part A: Correspondent Banking

### Definitions and Mechanics

| Term | Meaning |
| --- | --- |
| Correspondent bank | The bank that provides services (clearing, settlement, deposits, foreign exchange, trade finance) to another bank |
| Respondent bank | The bank that uses the correspondent's services, usually through an account with it |
| Nostro / vostro / loro | "Our account with you" (nostro), "your account with us" (vostro), and "their account with another bank" (loro). The same account has different names depending on whose books it sits in |
| Payable-through account (PTA) | A correspondent account that the respondent's own customers can use directly to transact, sometimes with signing authority |
| Nested (downstream) relationship | The respondent uses its correspondent account to serve other financial institutions that the correspondent has not assessed and may not see |
| Shell bank | A bank with no physical presence in the jurisdiction in which it is incorporated and licensed, and not affiliated with a regulated financial group. International standards prohibit relationships with shell banks |
| Cover payment | A payment structure in which the customer instruction travels directly between the originating and beneficiary banks, while a separate bank-to-bank message (historically MT202COV, and pacs.009 COV in ISO 20022) moves the funds through the correspondent |
| Cash letter and pouch services | Physical cash or monetary instruments sent to or from a correspondent for credit |
| Remote deposit capture and trade services | Delivery channels and products that extend correspondent risk, such as letters of credit confirmation |

Correspondent banking is high-risk by design. The correspondent processes transactions for the respondent's customers' customers, so it has limited direct information about the parties. It relies on the respondent's controls and on data within payment messages.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 340" width="800" height="340" role="img">
<title>Correspondent Banking Chain with Nested Relationship (svg_diagram)</title>
<rect x="0" y="0" width="800" height="340" fill="#ffffff" />
<text x="400" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Correspondent Banking Chain with Nested Relationship (svg_diagram)</text>
<rect x="20" y="60" width="130" height="70" rx="8" fill="#dbeafe" stroke="#1e3a8a" stroke-width="2" />
<text x="85" y="90" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Originator</text>
<text x="85" y="108" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">customer or party</text>
<rect x="175" y="60" width="130" height="70" rx="8" fill="#fef3c7" stroke="#92400e" stroke-width="2" />
<text x="240" y="90" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Respondent Bank</text>
<text x="240" y="108" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">originating side</text>
<rect x="330" y="60" width="130" height="70" rx="8" fill="#dcfce7" stroke="#166534" stroke-width="2" />
<text x="395" y="90" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Correspondent</text>
<text x="395" y="108" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">clearing, nostro/vostro</text>
<rect x="485" y="60" width="130" height="70" rx="8" fill="#fef3c7" stroke="#92400e" stroke-width="2" />
<text x="550" y="90" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Beneficiary Bank</text>
<text x="550" y="108" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">receiving side</text>
<rect x="640" y="60" width="130" height="70" rx="8" fill="#dbeafe" stroke="#1e3a8a" stroke-width="2" />
<text x="705" y="90" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Beneficiary</text>
<text x="705" y="108" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">customer or party</text>
<line x1="150" y1="95" x2="173" y2="95" stroke="#333333" stroke-width="2" marker-end="url(#arw)" />
<line x1="305" y1="95" x2="328" y2="95" stroke="#333333" stroke-width="2" marker-end="url(#arw)" />
<line x1="460" y1="95" x2="483" y2="95" stroke="#333333" stroke-width="2" marker-end="url(#arw)" />
<line x1="615" y1="95" x2="638" y2="95" stroke="#333333" stroke-width="2" marker-end="url(#arw)" />
<rect x="175" y="200" width="130" height="80" rx="8" fill="#fee2e2" stroke="#991b1b" stroke-width="2" />
<text x="240" y="228" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Nested Bank</text>
<text x="240" y="246" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">downstream user,</text>
<text x="240" y="262" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">not assessed by correspondent</text>
<line x1="240" y1="200" x2="240" y2="132" stroke="#991b1b" stroke-width="2" stroke-dasharray="5 4" marker-end="url(#arw)" />
<text x="395" y="165" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Correspondent sees the respondent,</text>
<text x="395" y="181" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">often not the nested bank or end customer</text>
<text x="400" y="320" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Risk grows where information about parties is stripped, incomplete or unverified</text>
</svg>

```mermaid
flowchart LR
    A["Customer A"] -->|"Customer credit transfer: MT103 or pacs.008"| B["Bank A (Respondent)"]
    B -->|"Direct message with full originator data"| E["Bank B (Beneficiary Bank)"]
    B -->|"Cover payment: MT202COV or pacs.009 COV"| C["Correspondent Bank"]
    C -->|"Settlement of funds"| E
    E --> D["Customer B"]
    N["Nested Bank"] -.->|"Uses Bank A account"| B
```

**Key Points**

- The correspondent usually has a contractual relationship with the respondent only, so visibility into the end parties depends on payment data quality and on the respondent's controls.
- The cover payment structure makes it important that the bank-to-bank leg carries full originator and beneficiary details. Otherwise intermediary banks screen blind.
- Nostro and vostro accounts are also accounting records. Reconciliation discipline is both a finance control and a forensic detection tool.

---

### Standards and Legal Framework

| Instrument | Core requirements or relevance |
| --- | --- |
| FATF Recommendation 13 | For cross-border correspondent relationships: collect enough information on the respondent to understand its business and the quality of supervision; assess its AML and counter-terrorist financing (CFT) controls; obtain senior management approval; clarify each party's responsibilities; for payable-through accounts, be satisfied the respondent has performed customer due diligence (CDD) on customers with direct access and can provide it on request; never enter relationships with shell banks |
| FATF Recommendation 16 | Payment transparency: originator and beneficiary information must accompany transfers through the payment chain |
| FATF Recommendation 10 and 12 | CDD generally and enhanced measures for politically exposed persons |
| FATF Recommendation 17 | Conditions for reliance on third parties for CDD |
| Basel Committee guidance on sound management of ML/TF risks | Includes expectations on correspondent banking due diligence |
| Wolfsberg Group standards | Correspondent Banking Due Diligence Questionnaire (CBDDQ) and payment transparency standards, widely used by banks as a common request format |
| US Bank Secrecy Act and USA PATRIOT Act | Section 312 (enhanced due diligence for certain foreign correspondent accounts), Section 313 (prohibition on correspondent accounts for foreign shell banks), Section 319(b) (records of ownership and agent for service of process; production of AML records within 120 hours on request), Section 311 (special measures against jurisdictions, institutions or transaction classes of primary money laundering concern); further tools include orders under Section 2313a of the FEND Off Fentanyl Act |
| EU framework | Directive and Regulation requirements for enhanced due diligence for cross-border correspondent relationships and a prohibition on shell bank relationships; Regulation (EU) 2024/1624 introduces explicit enhanced due diligence duties for correspondent relationships, notably where respondents operate in higher-risk jurisdictions. The EU framework also bars entering or continuing relationships with shell banks and with respondents known to let shell banks use their accounts. |
| UK | Money Laundering Regulations 2017 (as amended) require enhanced due diligence for respondent relationships outside the UK [thepaymentsassociation](https://thepaymentsassociation.org/article/beyond-de-risking-designing-trust-for-cross-border-payments/)[zyphe](https://www.zyphe.com/resources/blog/correspondent-banking-due-diligence-2026) |

**Reach of US enforcement.** A foreign bank can face US exposure without a US presence. Dollar transactions, a correspondent account or customer activity that briefly touches the US financial system can be enough to attract American enforcement attention. [lawyer-monthly](https://www.lawyer-monthly.com/2026/05/us-aml-enforcement-risks-foreign-banks/)

**Recent payment transparency developments [verify against FATF publications]:**

- In June 2025 the FATF adopted amendments to Recommendation 16 and its Interpretive Note. The revisions aim to improve the information that accompanies cross-border payments and add measures to help prevent fraud and error. [regulationtomorrow](https://www.regulationtomorrow.com/2026/06/fatf-consults-on-guidance-to-increase-payment-transparency/)[fiaumalta](https://fiaumalta.org/?p=16770)
- On 24 June 2026 the FATF opened a consultation on draft implementation guidance, closing on 21 August 2026. [didit](https://didit.me/pt-PT/blog/fatf-recommendation-16-payment-transparency-2026-ptpt/)
- Commentary indicates that full adoption of the revised standard across jurisdictions is expected around 2030. [Unverified: national implementation dates vary and the final guidance may differ from the draft.] [cregis](https://www.cregis.com/blog/fatf-revised-recommendation-16)
- ISO 20022 migration provides structured fields (including structured addresses and, where used, legal entity identifiers) that improve screening and analytics. [Unverified: the end of the cross-border coexistence period with legacy MT messages in late 2025 should be confirmed for your payment infrastructure.]

---

### Correspondent Banking Typologies

| Typology | Description | Key forensic signal |
| --- | --- | --- |
| Nested accounts | Respondent provides downstream banks, exchange houses or payment firms with access through its account | Payment messages show ordering institutions that the correspondent has not assessed |
| Payable-through accounts | Respondent's customers have direct transaction authority on the account | Large numbers of signatories unrelated to the respondent; account behaves like a retail bank |
| Cover payment opacity | Customer details omitted or altered on the bank-to-bank leg | Mismatch between direct message and cover message; generic or missing party fields |
| Wire stripping | Originator names or addresses removed to defeat screening | Missing, truncated or nonsensical party data; repeated patterns by one respondent |
| Shell bank access | Shell bank obtains access through a legitimate respondent | Respondent's customers include institutions with no physical presence |
| Pass-through and flow-through activity | Funds enter and leave the account quickly with little net change | High flow-through ratio and low balances |
| Bulk cash repatriation and cash letters | Physical cash from high-risk markets deposited via the respondent | Cash volumes unsupported by the respondent's retail base |
| Trade finance misuse | Letters of credit, documentary collections and guarantees used for false or over-invoiced trade | Documents inconsistent with payments; third-party payers |
| Sanctions evasion routing | Third-country banks used to reach restricted parties or markets | Unusual counterparties, new corridors, repeated requests for information (RFIs) unanswered |
| Fraud and mule account flows | Authorized push payment fraud, business email compromise and mule networks | Rapid onward transfers, new beneficiaries, many unrelated originators |
| Exchange house and money service business (MSB) clearing | Respondents or nested firms with weak controls clear customer funds via the correspondent | Aggregated "settlement" payments with minimal detail |
| Virtual asset linked flows | Fiat on- and off-ramps for crypto platforms accessed through a respondent | Large volumes with limited identifiable end parties; rapid conversion |

---

### Respondent Risk Assessment

A common approach scores respondent institutions across weighted factors:

$$R_{\text{resp}}=\sum_{i=1}^{n} w_i s_i,\qquad \sum_i w_i=1,\ s_i\in[1,5]$$

**Example**

| Factor | Weight | Score |
| --- | --- | --- |
| Geography and supervision quality | 0.25 | 4 |
| Ownership and governance (including PEPs) | 0.15 | 2 |
| Customer base (MSBs, exchange houses, crypto) | 0.20 | 4 |
| Products and delivery (cash, trade, PTAs, nested) | 0.15 | 3 |
| AML/CFT controls and transparency in responses | 0.25 | 3 |

$$R_{\text{resp}}=0.25(4)+0.15(2)+0.20(4)+0.15(3)+0.25(3)=3.30$$

With bands of low (below 2.5), medium (2.5 to 3.5) and high (above 3.5), the respondent rates medium. Override rules should still apply. A very high geographic score, shell bank indicators, PTAs without CDD evidence, or sanctions exposure can force enhanced due diligence, senior approval or rejection regardless of the arithmetic. Weights are institution-specific and must be validated.

---

### Detection Analytics

#### Flow-Through Ratio

$$F=\frac{\text{Outflows within window }T}{\text{Inflows}}$$

**Example:** A respondent account receives $50.0 million in a month and sends out $48.5 million within 48 hours of receipt.

$$F=\frac{48.5}{50.0}=0.97\ (97\%)$$

A ratio near 1 with very low balances suggests the account is acting as a conduit. It may be legitimate for a pure clearing relationship, so compare with the declared business model.

#### Volume Versus Expectation

$$V=\frac{\text{Actual annual USD flows}}{\text{Expected annual USD flows from onboarding}}$$

**Example:** The respondent declared expected activity of $200 million per year, and actual activity is $1.2 billion.

$$V=\frac{1{,}200}{200}=6.0$$

A sixfold excess warrants an RFI and a review of whether nested users, new customer segments or a change of business model explain it.

#### Nested Activity Detection

The script flags respondents whose messages involve ordering institutions that differ from the respondent and are not on the declared list of downstream institutions. Behavior of the libraries and output formatting may vary by version; the thresholds are illustrative.

```python
import pandas as pd

msgs = pd.DataFrame(
    [
        ("M1", "RB1", "RB1", 500000),
        ("M2", "RB1", "XB4", 750000),
        ("M3", "RB1", "XB5", 900000),
        ("M4", "RB1", "XB4", 400000),
        ("M5", "RB2", "RB2", 300000),
        ("M6", "RB2", "NB9", 200000),
        ("M7", "RB2", "XB7", 150000),
    ],
    columns=["msg_id", "respondent", "ordering_bank", "amount_usd"],
)

declared = {"RB1": set(), "RB2": {"NB9"}}  # downstream banks disclosed by each respondent

msgs["nested"] = msgs["ordering_bank"] != msgs["respondent"]
msgs["undeclared"] = msgs.apply(
    lambda r: r["nested"] and r["ordering_bank"] not in declared.get(r["respondent"], set()),
    axis=1,
)
msgs["undeclared_amt"] = msgs["amount_usd"].where(msgs["undeclared"], 0)

summary = msgs.groupby("respondent").agg(
    total_usd=("amount_usd", "sum"),
    undeclared_usd=("undeclared_amt", "sum"),
    n_undeclared_banks=(
        "ordering_bank",
        lambda s: s[msgs.loc[s.index, "undeclared"]].nunique(),
    ),
)
summary["undeclared_share"] = (summary["undeclared_usd"] / summary["total_usd"]).round(2)
summary["flagged"] = summary["undeclared_share"] >= 0.25
print(summary)
```

**Output**

```plaintext
            total_usd  undeclared_usd  n_undeclared_banks  undeclared_share  flagged
respondent
RB1           2550000         2050000                   2              0.80     True
RB2            650000          150000                   1              0.23    False
```

Respondent RB1 routes 80% of its value on behalf of two undisclosed ordering banks and is flagged for RFI and a nested-relationship review. RB2 has a smaller undeclared share, but the single undeclared bank (XB7) should still be queried. In production, ordering institutions are resolved from payment message fields (BICs, names, clearing codes), tuned per corridor and reviewed with sampling.

#### Nostro Reconciliation as a Forensic Control

Nostro accounts must be reconciled to correspondent statements. Aged or unexplained breaks can indicate error, fraud, sanctions processing problems or hidden activity.

**Example**

| Item | Amount (USD) |
| --- | --- |
| Statement balance | $5,540,000 |
| Book balance | $5,200,000 |
| Credits on statement not yet booked | +$410,000 |
| Debits on statement not yet booked | -$150,000 |
| Adjusted book balance: 5,200,000 + 410,000 - 150,000 | $5,460,000 |
| Unexplained residual: 5,540,000 - 5,460,000 | $80,000 |

The residual is $80{,}000/5{,}540{,}000\approx 1.4\%$ of the statement balance. Investigate by item date, counterparty and message reference, escalate items aged beyond policy thresholds (for example 30 days), and trace any manual postings to suspense accounts.

#### Other Analytics

- **Peer-group analysis:** compare a respondent's volumes, average ticket size and corridor mix with peers of similar size and geography.
- **Corridor drift detection:** new destination countries or currencies not in the onboarding profile.
- **Originator concentration:** many unrelated originators routed through one respondent (fan-in) or one beneficiary receiving funds from many respondents.
- **Message integrity checks:** compare direct and cover messages, check for blank or placeholder fields, and measure the rate of RFIs unanswered or answered inconsistently.
- **Screening quality metrics:** alert volumes, precision ($TP/(TP+FP)$), time to disposition, and sample-based testing of payments that did not alert.

---

### Red Flag Indicators

| Category | Indicator |
| --- | --- |
| Respondent profile | Opaque ownership; recent change of control; licensing or supervision weaknesses; regulatory sanctions or adverse media; refusal to complete CBDDQ or to allow site visits |
| Customer base | Large share of exchange houses, MSBs, crypto platforms, casinos or shell companies; undisclosed downstream banks |
| Activity | Volume far above expectation; high flow-through; frequent round-dollar payments; payments for unrelated third parties |
| Messages | Missing or generic originator or beneficiary data; unusual use of cover messages; repeated amendments after screening hits |
| Geography | Payments with sanctioned or high-risk jurisdictions inconsistent with the respondent's profile |
| Cooperation | Slow, incomplete or inconsistent answers to RFIs; reluctance to provide customer information |
| Cash | Bulk cash or cash letters inconsistent with local economy or customer base |

---

### Correspondent Due Diligence and Control Lifecycle

| Stage | Key activities |
| --- | --- |
| Onboarding | Verify licence, ownership and beneficial owners; obtain CBDDQ and AML policies; assess supervision and enforcement history; screen the institution, owners and directors; understand products, customer base, nested activity and expected flows; senior management approval |
| Risk rating | Documented scoring with overrides; define monitoring intensity and review cycle |
| Monitoring | Message-level screening and monitoring; respondent-level behavioral analytics; periodic RFIs; sampling of underlying customer information |
| Periodic and event-driven review | Annual or risk-based refresh; trigger events include enforcement actions, ownership changes, sanctions designations, unusual activity |
| Escalation and exit | Documented escalation, remediation plans, restrictions (product limits, volume caps) before termination; regulatory reporting; managed exit |
| Governance | Board reporting, independent testing, training, alignment between commercial and compliance teams |

**Enforcement context.** In August 2024 the New York Department of Financial Services fined Nordea Bank $35 million for correspondent-banking AML failures that surfaced through the Panama Papers, including weak diligence over high-risk relationships, and nested relationships are described as a leading focus of regulators. Details and amounts should be checked against the primary order. [zyphe](https://www.zyphe.com/resources/blog/correspondent-banking-due-diligence-2026)

---

### De-risking and Financial Inclusion

De-risking means ending or restricting relationships to avoid risk rather than managing it. It can push activity toward informal channels with less oversight, which undercuts the intended protection. Responsible practice includes: [thepaypers](https://thepaypers.com/fraud-and-fincrime/expert-views/how-aml-de-risking-is-reshaping-correspondent-banking-evolution-risk-and-the-road-ahead)

- documented, risk-based decisions with remediation opportunities before exit;
- use of standardized questionnaires and information sharing to lower cost per relationship;
- tiered service models (for example limited-product relationships) rather than binary yes or no;
- monitoring for displacement to higher-risk channels.

---

## Part B: Professional Enablers

### Definitions and Spectrum of Involvement

Professional enablers (also called gatekeepers) are individuals or firms whose services facilitate illicit finance. The UK's Economic Crime Plan describes them as individuals or organisations providing professional services that enable criminality. The label describes how a service is used, not a profession as a whole. Casinos, real estate agents, dealers in precious metals and stones, lawyers, notaries, other independent legal professionals, accountants and TCSPs are all designated non-financial businesses and professions (DNFBPs), but being in one of those groups does not make a person an enabler. The high-risk services they provide are what trigger AML obligations. The Law Society of England and Wales has also cautioned that loose rhetoric equating lawyers with enablers can undermine confidence in the independence of the legal profession. [Professional Enablers of Financial System Abuses +2](https://rusi.org/explore-our-research/projects/professional-enablers-financial-system-abuses)

**Spectrum of culpability**

| Level | Description |
| --- | --- |
| Complicit | Knowingly designs or operates structures to conceal criminal proceeds or evade sanctions |
| Willfully blind | Deliberately avoids learning facts that would reveal illicit activity |
| Negligent | Fails to apply reasonable due diligence, ignores red flags, or relies on inadequate controls |
| Unwitting | Deceived despite reasonable procedures |

Legal consequences differ across these levels, and the standard (knowledge, recklessness, strict failure to prevent) depends on the jurisdiction and statute.

**Professional money laundering.** FATF and Egmont Group work distinguishes individual specialists, professional money laundering organizations and professional money laundering networks that sell laundering as a service to multiple criminal clients, often using money transport, brokerage and controller roles. [Verify the current typology descriptions in primary FATF sources.]

---

### Professions and Services Misused

| Professional or provider | Services commonly misused | Typical enabling effect |
| --- | --- | --- |
| Lawyers and notaries | Company and trust formation, property conveyancing, client (pooled) accounts, escrow, litigation settlements, opinion letters | Legitimacy, privilege, movement of funds through client accounts |
| Accountants, auditors, tax advisers | Structuring, bookkeeping, invoices, financial statements, audit and assurance letters, tax schemes | Credible financial records and apparent business activity |
| TCSPs | Incorporation, registered office, nominee directors and shareholders, bank account introductions | Anonymity, volume of shell vehicles, distance between owner and entity |
| Real estate professionals | Property purchases, cash-funded deals, third-party payers, rapid resale | Integration of funds into assets |
| Dealers in precious metals, stones, art and luxury goods | Cash purchases, undervaluation or overvaluation, portable value | Layering and store of value |
| Bankers, relationship managers and wealth managers | Account opening, introductions, exceptions to controls, private banking structures | Access to the financial system |
| Investment advisers, fund managers, family offices | Opaque investment vehicles, pooled structures | Integration and concealment of source of wealth |
| Citizenship and residency by investment agents | Passport and visa programs | Altered identity, jurisdiction shopping, sanctions evasion |
| Shipping agents, trade facilitators, customs brokers | Documentation, routing, vessel management | Trade-based laundering and sanctions evasion |
| Payment processors, virtual asset OTC desks, MSB operators | Settlement, conversion, remittance | Movement without clear counterparty visibility |

---

### Enabler Typologies

1. **Layered corporate structures:** a chain of companies, trusts and foundations across jurisdictions, with nominees concealing beneficial owners.
2. **Client account misuse:** funds with no underlying legal or accounting work are routed through a professional firm's pooled client account to exploit its perceived legitimacy.
3. **Property and asset purchases:** purchases through companies or professionals, using third-party funds, followed by sale or loan-based refinancing.
4. **Loan-back and false debt:** a "loan" from an offshore entity controlled by the same person is used to repatriate funds with a documentary trail.
5. **Fabricated or inflated invoices and service fees:** consulting, advisory or management fees invoiced by shell entities to move value.
6. **Trusts and foundations:** separating legal and beneficial ownership, sometimes with protector or settlor powers retained.
7. **Introducer networks:** professionals who introduce clients to banks and certify identities without effective verification.
8. **Sanctions asset concealment:** transferring or restructuring assets before or after designations, with continued control by the listed person.
9. **Tax and regulatory evasion schemes:** aggressive structuring with artificial arrangements.
10. **Professional laundering networks:** specialist organizations (including those described in public advisories as Chinese money laundering organizations) that offer account access, couriers, offsets and documents to many criminal clients. [Verify against current public advisories.]

---

### Regulatory and Supervisory Landscape

| Jurisdiction or standard | Position (verify against current texts) |
| --- | --- |
| FATF | Recommendations 22 and 23 apply CDD, record-keeping and reporting to DNFBPs; Recommendations 24 and 25 require transparency of beneficial ownership of legal persons and arrangements; Recommendation 28 requires supervision. International standards have historically emphasized knowing the customer over understanding the entire structure, so a TCSP might meet its obligations while unknowingly forming part of a laundering scheme. |
| UK | A professional enablers strategy covering 2024 to 2026, developed by the National Economic Crime Centre and the Office for Professional Body Anti-Money Laundering Supervision with government, supervisors and the private sector, is a commitment under the second Economic Crime Plan. Reforms to professional services supervision are heading in a clear direction, though final rules were not yet known at the time of the commentary. |
| Australia | Legislation passed in December 2024 extends AML/CTF obligations to lawyers, accountants, real estate agents and TCSPs, more than 18 years after the government stated its intention to do so. [Unverified: commencement dates and scope of obligations should be confirmed.] |
| United States | As of an August 2026 tracker, a final rule permanently exempts US entities and persons from beneficial ownership information reporting under the Corporate Transparency Act; the investment adviser AML rule is postponed to 1 January 2028; and the residential real estate reporting rule was vacated by a court on 19 March 2026 and is on appeal. The investment adviser rule defines certain advisers as financial institutions under the Bank Secrecy Act. Lawyers and accountants generally do not have comprehensive BSA program obligations, although other laws, ethics rules and sanctions law apply |
| EU | Regulation (EU) 2024/1624 extends and harmonizes obligations to categories including lawyers, notaries, accountants, auditors and TCSPs, and the new Anti-Money Laundering Authority coordinates supervision. [Unverified: application dates and scope should be confirmed; many provisions apply from 2027.] The Court of Justice's 2022 decision limiting public access to beneficial ownership registers changed how registry data is accessed [Whose Job is it to Protect the International Financial System? +5](https://www.rusi.org/explore-our-research/publications/commentary/whose-job-it-protect-international-financial-system) |

**Legal professional privilege.** Privilege protects confidential legal advice but is generally not available to communications made to further a crime or fraud, and the scope varies widely. Lawyers' AML duties, reporting rules and the treatment of client account activity differ by country. Investigators should not assume that privilege prevents scrutiny of financial transactions through a law firm's accounts.

---

### Red Flag Indicators

#### Client and Structure

- Complex structure with no clear commercial purpose; multiple jurisdictions and tiers of entities.
- Nominee directors or shareholders; owners unwilling to be identified.
- Entities with no staff, premises or website that share addresses, phone numbers or directors.
- Frequent changes of ownership, name or directors, especially around legal or regulatory events.
- Source of wealth explained only by vague terms ("investments", "consulting").

#### Funds and Transactions

- Client funds received and returned with no underlying legal or accounting matter.
- Payments from or to third parties with no connection to the transaction.
- Cash used for property or large professional fees.
- Loans from offshore entities with no repayment, or payments on non-commercial terms.
- Urgent requests to move funds quickly, with unusual instructions on routing or banks.
- Valuations or prices far from market.

#### Professional Behavior

- Fees disproportionate to the work or paid by unrelated parties.
- Large numbers of high-risk clients with the same advisers, addresses or introducers.
- Reluctance to provide CDD records, or reliance on certifications from unknown introducers.
- Personal wealth or lifestyle inconsistent with practice income.
- Previous regulatory findings, disciplinary action or adverse media.

---

### Forensic Accounting Techniques

#### Client Account Analysis

Test whether a pooled client account is being used as a conduit rather than for genuine matters. Useful ratios:

$$\text{Fee ratio}=\frac{\text{Fees billed}}{\text{Total receipts}},\qquad \text{Rapid-exit ratio}=\frac{\text{Receipts paid out within }T\text{ days}}{\text{Total receipts}}$$

**Example**

| Item | Amount (USD) |
| --- | --- |
| Total receipts in client account | $24.0 million |
| Fees billed | $0.6 million |
| Paid to third parties within 10 days | $22.8 million |
| Retained | $0.6 million |

$$\text{Fee ratio}=\frac{0.6}{24.0}=2.5\%$$



$$\text{Rapid-exit ratio}=\frac{22.8}{24.0}=95\%$$

A very low fee ratio combined with 95% rapid exits is consistent with pass-through activity. The next step is to test whether each receipt and payment is supported by a client matter, engagement letter, completion statement or court order, and to examine the counterparties and jurisdictions. These ratios are indicators, not proof. Property completions, escrow and settlements can legitimately move large sums quickly.

#### Registry and Address Concentration Analysis

Identify directors and addresses linked to unusually many entities. The thresholds are illustrative.

```python
from collections import defaultdict

rows = [
    ("C1", "D1", "A1"),
    ("C2", "D1", "A1"),
    ("C3", "D1", "A1"),
    ("C4", "D2", "A1"),
    ("C5", "D1", "A2"),
    ("C6", "D3", "A3"),
]

by_director = defaultdict(set)
by_address = defaultdict(set)
for company, director, address in rows:
    by_director[director].add(company)
    by_address[address].add(company)

THRESHOLD = 3
for d, cos in sorted(by_director.items()):
    if len(cos) >= THRESHOLD:
        print(f"Director {d}: {len(cos)} companies")
for a, cos in sorted(by_address.items()):
    if len(cos) >= THRESHOLD:
        print(f"Address {a}: {len(cos)} companies")
```

**Output**

```plaintext
Director D1: 4 companies
Address A1: 4 companies
```

Director D1 appears on four entities and address A1 hosts four entities. This pattern is typical of a nominee or a formation agent, but also of legitimate corporate service providers, so the finding should lead to examination of the actual services, clients and flows rather than to conclusions.

#### Other Techniques

- **Beneficial ownership reconstruction:** use registries, filings, bank records and open-source data to trace ultimate owners, then compare to what was disclosed to banks.
- **Flow tracing across entities:** map receipts, loans, fees and transfers between linked entities and compare with contracts.
- **Source-of-wealth testing:** compare declared wealth with verifiable income, asset sales and inheritance records.
- **Network analysis:** connect professionals, entities, addresses and banks. An adviser linked to many high-risk or sanctioned structures has high betweenness centrality.
- **Timeline analysis:** compare structure changes with legal triggers (investigations, designations, divorce, litigation).
- **Price and valuation testing:** benchmark property, art, service fees and loans against market data.

---

### Controls

#### For Banks and Financial Institutions Dealing with Professionals

- Treat accounts held by lawyers, accountants, TCSPs and other intermediaries as higher-risk where they hold pooled client funds, and understand the underlying client types and geographies.
- Obtain information on the professional's supervisor, licensing, regulatory history and AML program.
- Look through pooled accounts as far as legally permitted and obtain CDD on underlying clients where required or risk-justified.
- Monitor for rapid pass-through, third-party payments and activity inconsistent with the practice's profile.
- Apply scrutiny to introducers and reliance arrangements, and retain responsibility for CDD outcomes.
- Review professionals' role in high-risk structures during customer and enterprise risk assessment.

#### For Professional Firms

- Firm-wide risk assessment covering clients, services, geographies and delivery channels.
- Engagement acceptance procedures with CDD, beneficial ownership verification, and source-of-funds and wealth checks proportionate to risk.
- Clear refusal and escalation triggers, an accountable compliance officer and independent review.
- Client account rules: only receive funds related to an underlying matter, and prohibit use as a banking facility.
- Sanctions screening and ongoing monitoring of clients and structures.
- Training, whistleblowing, record-keeping and cooperation with supervisors and financial intelligence units (FIUs), while respecting applicable privilege rules.
- Governance of nominee services and formation work, including limits on nominee volumes.

---

### Ethics, Audit and Forensic Engagement Considerations

- **Professional ethics:** accounting and legal codes require integrity and objectivity, and in many jurisdictions require responding to non-compliance with laws and regulations. The IESBA Code's non-compliance provisions guide professional accountants on reporting and escalation. [Verify local application.]
- **Audit standards:** ISA 250 (Revised) covers laws and regulations and ISA 240 covers fraud. Auditors are not responsible for preventing all violations but must respond to identified or suspected non-compliance.
- **Independence and conflicts:** forensic accountants must manage conflicts if they or their firm have advised on the structures under review.
- **Evidence handling:** preserve chain of custody, document assumptions, separate facts from inferences, and respect confidentiality and privilege limits. State limitations in expert reports.
- **Financial reporting:** banks and firms facing enforcement exposure should assess provisions and contingent liabilities (IAS 37 or local equivalents), and disclosures about material uncertainties. Credit exposure to high-risk respondents or structures may require expected credit loss reassessment (IFRS 9).

---

### Case Scenarios

#### Scenario 1: Nested Exchange House Through a Regional Respondent

A regional respondent's USD account shows volume six times its onboarding expectation. Message analysis reveals many ordering institutions that are small exchange houses not disclosed to the correspondent. Cover messages carry generic originator fields.

**Forensic approach:** compute volume ratio and undeclared nested share, send an RFI for downstream relationships and sample customer information, compare direct and cover messages, screen all newly revealed institutions and their owners, restrict product use pending remediation, and escalate for suspicious activity reporting and a decision on continuing the relationship.

#### Scenario 2: Law Firm Client Account as Conduit

A mid-sized firm's pooled account receives $24 million in six months with 95% paid to third-party companies within ten days and minimal fees. The payers and payees are shell companies in several jurisdictions.

**Forensic approach:** obtain matter lists, engagement letters and completion statements, reconcile each receipt and payment to a matter, identify beneficial owners of the counterparties, check source of funds statements, assess whether the firm applied its own CDD, and consider the role of the individual lawyers and any privilege issues. Escalate for reporting where grounds exist.

#### Scenario 3: Company Formation Agent Supplying Shells

A TCSP supports hundreds of entities that share a few nominee directors and addresses. Several entities appear in sanctions evasion and trade finance cases, and the TCSP introduced them to banks using generic reference letters.

**Forensic approach:** run registry concentration analysis, map entities to bank accounts and flows, review introducer certifications and CDD files, test whether the TCSP's controls matched its risk assessment, evaluate whether conduct is complicit, willfully blind or negligent, and report to the supervisor and FIU as required.

---

### Enforcement Illustrations (Public Record)

| Matter | Theme |
| --- | --- |
| Riggs Bank (2004 to 2005) | Weak controls over politically exposed and embassy accounts; regulatory penalties and eventual sale of the bank |
| HSBC (2012, multi-billion resolution) | AML failures including correspondent and cash services, plus sanctions-related issues |
| Wachovia (2010) | Failures in monitoring cash and exchange house (casa de cambio) relationships |
| Danske Bank Estonian branch (2018 to 2022) | Large volumes from non-resident customers, including through correspondent banks; major global resolution in 2022 |
| ABLV Bank (2018) | US Section 311 finding leading to loss of correspondent access and wind-down |
| 1MDB (2015 onward) | Involvement of banks, bankers and intermediaries in misappropriation of public funds; large corporate resolutions and individual prosecutions |
| Mossack Fonseca and the Panama Papers (2016) | Mass formation of offshore entities and nominee arrangements; leak led to investigations and closure of the firm |
| Nordea (2024) | NYDFS penalty for correspondent banking AML failures |

All amounts, dates and legal characterizations should be verified in primary court, regulator or agency documents before citation in formal work.

---

### Emerging Challenges and Trends

- **Payment transparency reform:** the revised FATF Recommendation 16 and structured ISO 20022 data should improve screening and analytics, but implementation will be uneven across jurisdictions and payment types.
- **Beneficial ownership transparency divergence:** US domestic reporting has been narrowed while other jurisdictions maintain or limit registries in different ways. Investigators will face differing data access and quality.
- **Expansion of gatekeeper regulation:** moves to extend AML regulation to lawyers, accountants, real estate and TCSPs (for example in Australia and through EU harmonization) sit alongside delays or retrenchment elsewhere, such as the postponed US investment adviser rule.
- **Digital assets and stablecoins:** virtual asset service providers increasingly appear as respondents or as customers of respondents, so correspondent due diligence must cover them.
- **Real-time payments and shortened investigation windows:** speed reduces the time for intervention, increasing the importance of pre-transaction data quality and behavioral models.
- **AI and entity resolution:** machine learning can improve nested relationship detection and network analysis, but requires model governance, explainability and bias testing.
- **De-risking and displacement:** over-restriction pushes flows to less transparent channels, so risk-based, graduated approaches matter.
- **Sanctions and enabler overlap:** designations of third-country banks and enablers expand secondary exposure for correspondents and for professional firms.

---

**Key Points**

- Correspondent banking risk arises from limited visibility into the respondent's customers and from nested, cover-payment and cash-based structures. Strong due diligence, message-level data quality and respondent-level analytics are the primary controls.
- Reliable quantitative indicators include flow-through ratios, volume-versus-expectation ratios, undeclared nested activity shares and nostro reconciliation residuals.
- Professional enablers range from complicit to unwitting. The risk lies in specific services (formation, nominee arrangements, client accounts, property, structuring), not in professions as a whole.
- Client account analysis and registry concentration analysis help distinguish genuine practice activity from conduit behavior.
- Regulatory regimes are evolving and diverging, so confirm applicable law and dates for each engagement.
- Red flags are indicators, not proof. Document alternative explanations and keep facts separate from inference.

**Conclusion**

Correspondent banking and professional enablers are linked layers of the same infrastructure: professionals create and legitimize structures, and correspondent chains move value across borders. Effective detection requires understanding who is behind each leg, whether the information carried in payments is complete and reliable, and whether the services supplied by intermediaries match a genuine commercial or legal purpose. Forensic accountants should combine regulatory knowledge, quantitative testing (flow ratios, reconciliation, concentration and network analysis) and disciplined evidence handling, while recognizing the legal limits of privilege, the effects of de-risking and the fast pace of regulatory change.

**Related Topics**

- FATF Recommendations 13, 16, 22 to 25 and mutual evaluation methodology
- Payment message standards: MT103, MT202COV, pacs.008 and pacs.009 COV
- Wolfsberg CBDDQ and correspondent banking due diligence design
- Beneficial ownership transparency and shell company analysis
- Trust and company service provider regulation and supervision
- Legal professional privilege and the crime-fraud exception
- Trade-based money laundering and trade finance controls
- Sanctions evasion typologies and enabler designations
- Professional money laundering organizations and underground banking
- Nostro and vostro reconciliation and suspense account forensics
- De-risking, financial inclusion and cross-border payment access
- Information-sharing frameworks and public-private partnerships