## Bank Secrecy Act and USA PATRIOT Act


### Scope and Learning Objectives

The Bank Secrecy Act (BSA) is the foundation of the United States anti-money laundering and counter-terrorist financing (AML/CFT) regime. It gives the Treasury Department authority to require financial institutions to keep records, file reports and maintain compliance programs that are useful to law enforcement, tax and regulatory authorities. The USA PATRIOT Act of 2001 (Title III, the International Money Laundering Abatement and Financial Anti-Terrorism Act) amended the BSA after the September 11 attacks, adding customer identification, special measures against foreign threats, due diligence for correspondent and private banking accounts, and information-sharing mechanisms. The Anti-Money Laundering Act of 2020 (AML Act) then modernized the framework again.

After studying this topic you should be able to:

- Trace the legislative architecture, the allocation of authority between FinCEN, banking regulators and other agencies, and the penalties for violations.
- Describe the core obligations: AML/CFT programs, customer identification (CIP), customer due diligence (CDD), currency transaction reports (CTRs), suspicious activity reports (SARs), related reports and recordkeeping.
- Explain the key USA PATRIOT Act provisions (Sections 311, 312, 313, 314, 319, 326, 352) and their operational consequences.
- Apply quantitative and forensic methods: threshold aggregation, structuring detection, SAR timing, alert funnel analysis, discovery sampling for look-backs and risk scoring.
- Identify red flags, design controls, and assess enforcement risk.
- Understand recent reforms (2025 to 2026) and the accounting, audit and reporting implications.

---

### Historical Evolution

| Year | Law or action | Contribution |
| --- | --- | --- |
| 1970 | Bank Secrecy Act (Currency and Foreign Transactions Reporting Act) | Recordkeeping and reporting requirements for financial institutions; CTRs, foreign account and currency transport reports |
| 1986 | Money Laundering Control Act | Criminalized money laundering (18 U.S.C. 1956 and 1957) and made structuring an offence |
| 1988 | Anti-Drug Abuse Act | Geographic Targeting Orders, tighter rules on monetary instrument purchases |
| 1992 | Annunzio-Wylie Anti-Money Laundering Act | Authority to require AML programs and suspicious activity reporting, with a safe harbor and confidentiality for reports |
| 1994 | Money Laundering Suppression Act | Money services business (MSB) registration and exemption process for CTRs |
| 1996 | SAR regulations | Unified suspicious activity reporting for banks |
| 2001 | USA PATRIOT Act, Title III | Expanded AML program mandate to all financial institutions; CIP, special measures, correspondent and private banking due diligence, shell bank ban, information sharing |
| 2004 | Intelligence Reform and Terrorism Prevention Act | Authority to require cross-border funds transfer reporting |
| 2016 (effective 2018) | Customer Due Diligence Rule | Beneficial ownership identification for legal entity customers, and an explicit CDD program element |
| 2020 | Anti-Money Laundering Act of 2020 (within the National Defense Authorization Act for FY2021) | AML/CFT national priorities, whistleblower program, stronger penalties for repeat and egregious violators, Corporate Transparency Act, innovation and feedback requirements |
| 2024 | FEND Off Fentanyl Act | Added Section 2313a, allowing orders against foreign financial institutions facilitating fentanyl-related laundering |
| 2025 to 2026 | Burden-reduction reforms | SAR FAQs, CDD exceptive relief, AML/CFT program proposed rule, delays to certain rules (see "Recent Developments") |

---

### Legal and Institutional Architecture

| Element | Description |
| --- | --- |
| Statutory home | 31 U.S.C. 5311 to 5336 and parts of 12 U.S.C. 1829b and 1951 to 1960 |
| Regulations | 31 CFR Chapter X (FinCEN), plus agency rules (for example 12 CFR 21.11 for national bank SARs) |
| Administrator | Financial Crimes Enforcement Network (FinCEN), a Treasury bureau; also the US financial intelligence unit |
| Examination authority | Delegated to federal banking agencies (OCC, Federal Reserve, FDIC, NCUA) for banks; the IRS for MSBs and casinos; the SEC and FINRA for broker-dealers and funds; the CFTC and NFA for futures firms |
| Information recipients | Law enforcement (FBI, DEA, IRS-CI, Homeland Security Investigations and others), prosecutors, regulators and intelligence authorities, through FinCEN databases |
| Related but separate regimes | Money laundering statutes (18 U.S.C. 1956, 1957), sanctions law administered by the Office of Foreign Assets Control (OFAC), and tax reporting |

```mermaid
flowchart TD
    A["Congress: BSA, USA PATRIOT Act, AML Act"] --> B["Treasury / FinCEN: administers BSA, issues rules"]
    B --> C["Delegated examiners: OCC, Fed, FDIC, NCUA, IRS, SEC, CFTC"]
    C --> D["Financial institutions: banks, MSBs, broker-dealers, casinos and others"]
    D -->|"CTRs, SARs, FBARs, CMIRs, 8300s"| E["FinCEN BSA database"]
    E --> F["Law enforcement, regulators, intelligence users"]
    B -->|"314(a) requests, 311 and 2313a measures"| D
    F -->|"Investigations, prosecutions, forfeiture"| G["Enforcement outcomes"]
```

#### Covered Financial Institutions (Illustrative Summary)

| Sector | AML/CFT program | SAR | CTR | CIP | CDD rule (beneficial ownership) |
| --- | --- | --- | --- | --- | --- |
| Banks, savings associations, credit unions | Yes | Yes | Yes | Yes | Yes |
| Broker-dealers | Yes | Yes | Yes | Yes | Yes |
| Mutual funds | Yes | Yes | Not generally (cash is rare) | Yes | Yes |
| Futures commission merchants and introducing brokers | Yes | Yes | Not generally | Yes | Yes |
| Money services businesses | Yes | Yes (lower threshold) | Yes | No general CIP rule (recordkeeping rules apply) | No |
| Casinos and card clubs | Yes | Yes | Yes (casino-specific rule) | No | No |
| Insurance companies (covered products) | Yes | Yes | No | No | No |
| Loan or finance companies (residential mortgage lenders and originators) | Yes | Yes | No | No | No |
| Dealers in precious metals, stones and jewels | Yes | No general SAR rule | No (Form 8300 for cash) | No | No |
| Investment advisers | Final rule defines certain advisers as financial institutions, with effectiveness delayed to 1 January 2028 | Delayed with the rule | Not generally | Separate rulemaking pending | Not applicable until effective [frtracker](https://frtracker.app/fr/2025-24184) |

Sector rules, thresholds and exceptions are detailed and change over time, so confirm the applicable part of 31 CFR Chapter X.

**Penalties**

| Violation | Typical exposure (verify current inflation-adjusted amounts) |
| --- | --- |
| Civil penalties for BSA violations (31 U.S.C. 5321) | Statutory per-violation amounts and, for certain violations, amounts tied to the sum involved; adjusted for inflation annually |
| Criminal willful violation (31 U.S.C. 5322) | Fines up to $250,000 and imprisonment up to 5 years; up to $500,000 and 10 years where another law is violated or as part of a pattern involving more than $100,000 in 12 months |
| Structuring (31 U.S.C. 5324) | Imprisonment up to 5 years (10 in aggravated cases) and forfeiture |
| Bulk cash smuggling (31 U.S.C. 5332) | Imprisonment up to 5 years and forfeiture |
| Money laundering (18 U.S.C. 1956 and 1957) | Up to 20 years and fines for 1956; up to 10 years for 1957 |
| AML Act enhancements | Additional penalties for repeat violators, bars on board service for egregious violators and a whistleblower award program |

Individuals, including compliance officers, can face civil money penalties and, where willful, criminal liability.

---

### The AML/CFT Program

31 U.S.C. 5318(h) requires institutions to maintain a program that, at a minimum, includes:

1. **Internal policies, procedures and controls** (including risk assessment, monitoring and reporting).
2. **Independent testing** by qualified personnel or an outside party.
3. **A designated compliance officer** (BSA/AML officer) with authority and resources.
4. **Ongoing employee training.**
5. For banks, broker-dealers, mutual funds and futures firms, **appropriate risk-based procedures for ongoing customer due diligence**, often described as the fifth pillar after the CDD Rule.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 330" width="800" height="330" role="img">
<title>BSA AML/CFT Program Pillars (svg_diagram)</title>
<rect x="0" y="0" width="800" height="330" fill="#ffffff" />
<text x="400" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">BSA AML/CFT Program Pillars (svg_diagram)</text>
<polygon points="40,95 400,48 760,95" fill="#dbeafe" stroke="#1e3a8a" stroke-width="2" />
<text x="400" y="86" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Risk-Based AML/CFT Program</text>
<rect x="40" y="105" width="136" height="150" rx="6" fill="#fef3c7" stroke="#92400e" stroke-width="2" />
<text x="108" y="140" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Internal</text>
<text x="108" y="156" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Controls</text>
<text x="108" y="186" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Policies, monitoring,</text>
<text x="108" y="202" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">reporting, records</text>
<rect x="186" y="105" width="136" height="150" rx="6" fill="#dcfce7" stroke="#166534" stroke-width="2" />
<text x="254" y="140" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Independent</text>
<text x="254" y="156" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Testing</text>
<text x="254" y="186" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Periodic, risk-based,</text>
<text x="254" y="202" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">qualified reviewer</text>
<rect x="332" y="105" width="136" height="150" rx="6" fill="#fee2e2" stroke="#991b1b" stroke-width="2" />
<text x="400" y="140" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">BSA/AML</text>
<text x="400" y="156" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Officer</text>
<text x="400" y="186" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Designated, qualified,</text>
<text x="400" y="202" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">empowered</text>
<rect x="478" y="105" width="136" height="150" rx="6" fill="#ede9fe" stroke="#5b21b6" stroke-width="2" />
<text x="546" y="148" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Training</text>
<text x="546" y="186" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Ongoing, role-based,</text>
<text x="546" y="202" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">staff and board</text>
<rect x="624" y="105" width="136" height="150" rx="6" fill="#e0f2fe" stroke="#075985" stroke-width="2" />
<text x="692" y="140" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Customer Due</text>
<text x="692" y="156" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Diligence</text>
<text x="692" y="186" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">CIP, beneficial owners,</text>
<text x="692" y="202" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">risk profile, monitoring</text>
<rect x="40" y="262" width="720" height="34" rx="6" fill="#f3f4f6" stroke="#374151" stroke-width="2" />
<text x="400" y="284" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Foundation: board oversight, enterprise risk assessment, AML/CFT priorities, resources</text>
</svg>

#### Risk Assessment

An enterprise risk assessment evaluates products, services, customers, geographies and delivery channels. A common structure combines inherent risk with control effectiveness:

$$R_{res}=R_{inh}\times(1-E_c)$$

where $E_c\in[0,1]$ is the assessed effectiveness of controls.

**Example (illustrative):** A bank's cash-intensive business banking line has inherent risk $R_{inh}=3.8$ on a 1 to 5 scale and control effectiveness $E_c=0.55$.

$$R_{res}=3.8\times(1-0.55)=1.71$$

The residual score is compared with risk appetite and drives resourcing, monitoring intensity and testing. Scales, weights and validation approaches are institution-specific and are subject to model governance.

#### AML/CFT National Priorities

Under the AML Act, FinCEN issued government-wide priorities in 2021: corruption, cybercrime (including relevant cybersecurity and virtual currency considerations), foreign and domestic terrorist financing, fraud, transnational criminal organization activity, drug trafficking organization activity, human trafficking and human smuggling, and proliferation financing. The AML Act directed that these priorities be incorporated into program requirements, and that programs be risk-based so that more attention and resources go to higher-risk activity. [mayerbrown](https://www.mayerbrown.com/de/insights/publications/2026/04/out-with-the-old-in-with-the-risk-based-fincen-proposes-fundamental-reform-of-aml-cft-program-requirements)

---

### Customer Identification Program (CIP) and Section 326

Section 326 of the USA PATRIOT Act requires CIP rules for banks, broker-dealers, mutual funds and futures firms (for banks, 31 CFR 1020.220).

| Component | Requirement |
| --- | --- |
| Information to collect | Name, date of birth (individuals), address, and identification number (taxpayer identification number for US persons; for non-US persons, one or more government-issued identification numbers such as a passport number) |
| Verification | Risk-based procedures to verify identity within a reasonable time, using documents, non-documentary methods or both; procedures for when identity cannot be verified |
| Government list check | Check customers against lists designated by the government (as designated) |
| Customer notice | Notice that information is being requested to verify identity |
| Recordkeeping | Retain identifying information for 5 years after the account is closed, and verification records for 5 years after the record is made |
| Reliance | Reliance on another regulated institution is permitted under specified conditions |

---

### Customer Due Diligence (CDD) Rule

The CDD Rule (31 CFR 1010.230 and program rules) has four core elements for covered financial institutions:

1. Identify and verify the identity of customers.
2. Identify and verify the beneficial owners of legal entity customers: each individual who owns 25% or more (ownership prong), and one individual with significant responsibility to control the entity (control prong).
3. Understand the nature and purpose of customer relationships to develop a customer risk profile.
4. Conduct ongoing monitoring to identify and report suspicious transactions and, on a risk basis, maintain and update customer information (including beneficial ownership).

**Recent relief.** On 13 February 2026 FinCEN issued order FIN-2026-R001, which relieves covered institutions of the requirement to identify and verify beneficial owners every time a legal entity customer opens a new account, limiting it to three specific circumstances. Those circumstances include the initial account opening by a legal entity customer and situations where new facts call previously obtained information into question. The order eases repetition at onboarding and does not remove the ongoing monitoring duty or the need to keep customer information current on a risk basis. FinCEN has not yet amended the CDD Rule itself, which the Corporate Transparency Act requires it to conform. [fincens new exceptive relief order a welcome change but not a green light to relax your bsaaml vigilance +2](https://www.mondaq.com/unitedstates/money-laundering/1747866/fincens-new-exceptive-relief-order-a-welcome-change-but-not-a-green-light-to-relax-your-bsaaml-vigilance)

---

### Currency Transaction Reports (CTRs)

A financial institution must file a CTR for each transaction in currency of more than $10,000 (31 CFR 1010.311). Multiple transactions in one business day are treated as a single transaction if the institution knows they are by or on behalf of the same person and total more than $10,000. A CTR is generally filed within 15 calendar days. Certain customers can be exempted (for example other banks, government entities, listed companies and qualifying businesses), subject to documentation and periodic review.

**Example (aggregation):** A customer deposits $6,000 at a branch teller and $5,500 through an ATM on the same business day.

$$6{,}000+5{,}500=11{,}500>10{,}000$$

A CTR is required for the aggregate, even though each deposit alone is under the threshold. Aggregating is a reporting rule, not an indication of wrongdoing. Structuring is a separate offence that involves breaking up transactions to evade the report.

#### Structuring and the Interaction with SARs

Structuring (31 U.S.C. 5324) is unlawful regardless of whether the funds are legitimate. FinCEN's October 2025 FAQs clarified the SAR obligation: financial institutions are not required to file a SAR solely because transactions are at or near the $10,000 CTR threshold; a SAR is required only if the institution knows, suspects or has reason to suspect the activity is structured to evade CTR reporting. Institutions must still maintain programs designed to detect structuring. [orrick](https://www.orrick.com/fr-FR/Insights/2025/10/FinCEN-Issues-FAQs-Clarifying-SAR-Reporting-Requirements)

**Example (detection analytic):** The script aggregates cash deposits by customer and business day, identifies CTR events, and flags customers with repeated daily totals just under the threshold. Parameters are illustrative and must be calibrated; library behavior and output may vary.

```python
from collections import defaultdict

# (customer, business_day, amount_usd)
deposits = [
    ("C1", 1, 9500), ("C1", 2, 9200), ("C1", 3, 9800), ("C1", 5, 9400),
    ("C2", 1, 9000), ("C2", 8, 2000),
    ("C3", 1, 5000), ("C3", 1, 6000),
]

daily = defaultdict(int)
for cust, day, amt in deposits:
    daily[(cust, day)] += amt

for (c, d), t in sorted(daily.items()):
    if t > 10000:
        print(f"CTR required: {c} day {d} total {t}")

WINDOW, LOW, HIGH, MIN_N, MIN_TOTAL = 10, 8000, 10000, 3, 25000
by_cust = defaultdict(list)
for (c, d), t in sorted(daily.items()):
    if LOW <= t < HIGH:
        by_cust[c].append((d, t))

for c, items in sorted(by_cust.items()):
    for d0, _ in items:
        window = [t for d, t in items if d0 <= d < d0 + WINDOW]
        if len(window) >= MIN_N and sum(window) >= MIN_TOTAL:
            print(f"Structuring alert: {c} n={len(window)} total={sum(window)}")
            break
```

**Output**

```plaintext
CTR required: C3 day 1 total 11000
Structuring alert: C1 n=4 total=37900
```

C3 triggers a CTR through same-day aggregation. C1 is flagged for four sub-threshold daily deposits in ten days totaling $37,900, which warrants investigation and, if suspicion is established, a SAR. C2 shows a single near-threshold day and does not alert. Alert logic must account for business explanations (for example cash-intensive retailers) and should be tested through above-the-line and below-the-line sampling.

---

### Suspicious Activity Reports (SARs)

| Element | Rule (summary; confirm per sector) |
| --- | --- |
| Standard | Report transactions conducted or attempted by, at or through the institution that involve or aggregate funds or assets, where the institution knows, suspects or has reason to suspect the transaction involves illicit funds, is designed to evade BSA requirements, has no apparent lawful or business purpose, or involves use of the institution to facilitate criminal activity |
| Dollar thresholds | Banks: $5,000 or more when a suspect can be identified, $25,000 or more regardless of suspect, and insider abuse in any amount; MSBs: $2,000; casinos, broker-dealers, insurers: generally $5,000 |
| Timing | Within 30 calendar days of initial detection of facts that may constitute a basis for filing; up to 60 days if no suspect has been identified; immediate telephone notification for ongoing violations requiring urgent attention |
| Confidentiality | A SAR and any information revealing its existence must not be disclosed to the subject or others (31 U.S.C. 5318(g)(2)); sharing is permitted within defined limits (for example with FinCEN, law enforcement, supervisors, and in some cases within an organization) |
| Safe harbor | Protection from civil liability for filing a SAR and for related disclosures (31 U.S.C. 5318(g)(3)) |
| Retention | Five years from filing, with supporting documentation |

#### Continuing Activity and Decision Documentation

Prior guidance suggested continuing-activity SARs at 90-day intervals with filing within 120 days of the previous SAR, and the October 2025 FAQs state this is not a requirement. They also confirm that institutions need not run separate manual reviews after each SAR to see whether suspicious activity has continued, and that the level of documentation of no-SAR decisions should be consistent with risk-based policies. For institutions that elect to file continuing-activity SARs, the FAQs extend the timeline to 150 days after detection. [www.davispolk.com +2](https://www.davispolk.com/index%2Ephp/print/pdf/node/115097)

**Example (timeline):** Suspicious activity is first detected on day 0.

- Initial SAR due by day 30.
- If the institution files continuing-activity SARs on the FinCEN suggested cycle, the 90-day review period runs from day 31 to day 120, and the filing can be made by day 150.

```mermaid
flowchart TD
    A["Alert or referral: monitoring, employee, law enforcement, 314(a)"] --> B["Triage and case opening"]
    B --> C["Investigation: KYC, transactions, open sources"]
    C --> D{"Known, suspected or reason to suspect?"}
    D -->|"Yes"| E["File SAR within 30 days of initial detection"]
    D -->|"No"| F["Document decision per risk-based policy and close"]
    E --> G["Retain SAR and support for 5 years; keep confidential"]
    E --> H["Consider continuing-activity SAR, restrictions or exit"]
    H --> C
```

#### Alert Funnel Metrics

**Example:** A monitoring program generates 4,800 alerts, 360 become cases and 90 result in SARs.

$$\text{Alert-to-case}=\frac{360}{4{,}800}=7.5\%,\quad \text{Case-to-SAR}=\frac{90}{360}=25\%,\quad \text{Alert-to-SAR}=\frac{90}{4{,}800}=1.875\%$$

Low alert-to-SAR conversion is common in transaction monitoring and is not by itself a failure. It should be assessed alongside coverage, scenario performance and below-the-line testing, and used to tune thresholds, segmentation and data quality.

---

### Other Reports and Records

| Requirement | Summary |
| --- | --- |
| Form 8300 (31 U.S.C. 5331; IRC 6050I) | Non-financial trades or businesses report receipt of more than $10,000 in cash in one transaction or related transactions, generally within 15 days |
| FBAR (FinCEN Form 114) | US persons report foreign financial accounts when aggregate value exceeds $10,000 at any time during the calendar year |
| CMIR (FinCEN Form 105) | Report physical transport of currency or monetary instruments of more than $10,000 into or out of the United States |
| Funds transfer recordkeeping and Travel Rule | For transmittals of $3,000 or more, institutions must retain specified information and pass certain information to the next institution (31 CFR 1010.410(e) and (f)) |
| Monetary instruments | Records for purchases of bank checks, drafts, cashier's checks and money orders in currency between $3,000 and $10,000 (31 CFR 1010.415) |
| MSB registration | Registration with FinCEN and list of agents, renewed every two years |
| Geographic Targeting Orders | Temporary orders that lower reporting thresholds or add requirements in defined areas or sectors. Their scope and status change frequently, so verify current orders |
| General recordkeeping | Most BSA records must be retained for 5 years and be accessible to examiners and law enforcement |

---

### USA PATRIOT Act Title III: Key Provisions

| Section | Subject | Operational effect |
| --- | --- | --- |
| 311 | Special measures against jurisdictions, institutions, classes of transactions or types of accounts of primary money laundering concern | Five measures, ranging from enhanced recordkeeping and reporting, to collecting beneficial ownership information, to payable-through and correspondent account information, to prohibiting or conditioning the opening or maintenance of correspondent or payable-through accounts for a foreign institution. Used by FinCEN against foreign banks and jurisdictions |
| 312 | Due diligence for correspondent accounts and private banking accounts for non-US persons | Due diligence for all foreign correspondent accounts; enhanced due diligence for correspondent accounts of foreign banks operating under an offshore license, a license from a jurisdiction designated as non-cooperative, or a jurisdiction designated under Section 311. Private banking accounts (minimum aggregate deposits of $1 million) require identification of owners, source of funds, and enhanced scrutiny for senior foreign political figures to detect foreign corruption proceeds |
| 313 | Prohibition on correspondent accounts for foreign shell banks | Banks and broker-dealers may not maintain correspondent accounts for shell banks and must take reasonable steps to ensure respondents do not allow shell bank use |
| 314(a) | Information sharing between law enforcement and financial institutions | FinCEN transmits requests from law enforcement. Institutions search for accounts maintained in the preceding 12 months and transactions in the preceding six months, and report matches within 14 days. Confidentiality applies |
| 314(b) | Voluntary information sharing among financial institutions | Participating institutions file a notice with FinCEN and may share information to identify and report money laundering or terrorist activities, with safe harbor from liability and confidentiality duties. A SAR itself, or its existence, cannot be shared |
| 315 | Foreign corruption offences as money laundering predicates | Expanded the list of foreign offences |
| 317, 318 | Long-arm jurisdiction over foreign money launderers; laundering through foreign banks | Extended US reach |
| 319(a), 319(b) | Forfeiture of funds in interbank accounts; records of foreign banks | US interbank account funds can be treated as the property of the foreign bank's depositor for forfeiture; foreign banks with correspondent accounts must designate a US agent for service of process; banks must produce AML records within 120 hours on request of a federal banking agency; correspondent accounts may be terminated within 10 business days after notice where a foreign bank fails to comply with a US summons or subpoena |
| 326 | Customer Identification Programs | See above |
| 352 | AML programs for all financial institutions | Extended the program requirement to all institutions defined as financial institutions |
| 356 | SAR rules for broker-dealers | Extended suspicious activity reporting to securities |
| 359 | Informal value transfer systems | Confirmed that hawala and similar services are money transmitters |
| 365 | Reports of cash received by businesses | Statutory basis of the 8300 reporting |
| 371 | Bulk cash smuggling | Created 31 U.S.C. 5332 offence and forfeiture |
| 373 | Illegal money transmitting businesses | Strengthened 18 U.S.C. 1960 |

Title III was enacted without a sunset provision for its AML provisions.

#### Section 314(a) in Practice

An institution receives a request listing subjects (names, dates of birth, identifiers). It searches customer and transaction records within the lookback windows, reports positive matches to FinCEN within the deadline and keeps the request confidential. A match does not by itself imply a SAR obligation, but the institution should consider whether the underlying activity requires one.

#### Section 311 and Section 2313a Orders

FinCEN publishes findings and rules that can sever a target's access to the US financial system through correspondent relationships. The 2018 action against a Latvian bank that led to its wind-down is a widely cited example. [Verify current and recent actions in FinCEN publications.] Section 2313a of the FEND Off Fentanyl Act gives a similar tool aimed at institutions facilitating fentanyl-related laundering, and recent orders have prompted institutions to review direct and indirect exposure, including nested relationships.

---

### Red Flag Indicators

| Category | Indicator |
| --- | --- |
| Cash | Repeated cash deposits just below reporting thresholds; use of multiple branches or ATMs on the same day; cash volumes inconsistent with business type |
| Account behavior | Rapid movement of funds in and out with low balances; dormant accounts suddenly active; many unrelated third-party deposits |
| Customer conduct | Reluctance to provide identification or beneficial ownership; inconsistent or forged documents; reluctance to proceed when reporting is mentioned |
| Entities | Shell or front companies with no operations; shared addresses and nominees; complex ownership with no business rationale |
| Wires | Frequent transfers to or from high-risk jurisdictions with no clear purpose; incomplete or inconsistent payment data |
| Trade | Invoices, shipments and payments inconsistent; third-party payers; unusual routing |
| Insider | Employees circumventing controls, avoiding vacations, overriding alerts, or having undisclosed relationships with customers |
| Virtual assets | Funds moved rapidly to unhosted wallets or high-risk platforms; conversion without clear purpose |
| Corruption and PEPs | Source of wealth inconsistent with official salary; payments tied to public contracts |

Red flags are indicators, not proof. Alternative explanations should be investigated and documented.

---

### Forensic Accounting Applications

#### Discovery Sampling for Look-Backs

Under consent orders or internal reviews, institutions often perform look-back reviews of transactions or accounts to determine whether suspicious activity went unreported. Discovery sampling gives the sample size needed to detect at least one exception with a stated confidence if the exception rate is at least $p$:

$$n=\frac{\ln(1-C)}{\ln(1-p)}$$

**Example:** For $C=0.95$ confidence and an assumed minimum exception rate $p=0.01$:

$$n=\frac{\ln(0.05)}{\ln(0.99)}=\frac{-2.9957}{-0.01005}\approx 298.1$$

Rounding up gives a sample of 299. If no exceptions are found in 299 randomly selected items, there is 95% confidence that the exception rate is below 1%. Discovery sampling is not appropriate when the population is not random, when exceptions are expected, or when a full review is mandated by a regulator.

#### Net Worth and Source-of-Funds Reconstruction

When BSA data suggests unexplained wealth, forensic accountants compare reported income with expenditures and asset accumulation. A basic net worth identity:

$$\text{Unexplained income}=\Delta\text{Net worth}+\text{Expenditures}-\text{Known legitimate income}$$

**Example:** Over a year, a subject's net worth rises by $180,000, expenditures are $95,000 and documented legitimate income is $120,000.

$$180{,}000+95{,}000-120{,}000=\$155{,}000$$

The $155,000 is unexplained and should be tested against loans, gifts, asset sales and cash on hand at the start. Courts require careful documentation of starting net worth and negative leads.

#### Use and Limits of BSA Data

- Law enforcement can search CTR, SAR and related data through FinCEN systems, so BSA filings are often the starting point for investigations.
- Private forensic accountants generally cannot obtain SARs and must not disclose their existence. Confidentiality applies to institutions and their employees and agents.
- Underlying account records, KYC files, wire details and alerts (not the SAR) can be obtained through legal process or consent in litigation and investigations.
- Records are subject to five-year retention, so older data may require backups or other sources.

#### Program Effectiveness Testing

Independent testing should include:

- transaction testing of CTR accuracy, timeliness and exemptions;
- SAR sampling for quality, narrative completeness, timeliness and decision records;
- model validation of monitoring systems, including data completeness, scenario coverage and threshold tuning;
- CIP and CDD file reviews, including beneficial ownership accuracy;
- 314(a) and OFAC search process testing;
- governance review (board reporting, resources, escalation).

---

### Controls and Governance

| Component | Practices |
| --- | --- |
| Governance | Board and senior management oversight, defined roles for BSA officer, adequate independence and resources, regular reporting on risks and issues |
| Three lines of defense | Business owns risk, compliance oversees, internal audit tests |
| Data and technology | Data lineage, completeness checks, model risk management (validation, change control), documented tuning, case management |
| Staffing and training | Role-specific training for investigators, front line, relationship managers, and board members |
| Policies | Customer acceptance, high-risk customer standards (for example cash-intensive businesses, PEPs, MSBs, virtual asset providers), exit procedures, whistleblower channels |
| Third parties | Oversight of vendors, agents and introduced business |
| Information sharing | Active use of 314(b) where appropriate, feedback loops from law enforcement |
| Incident response | Escalation paths, root cause analysis, remediation tracking |

---

### Enforcement Illustrations (Public Record)

| Matter | Theme |
| --- | --- |
| Riggs Bank (2004 to 2005) | Weak monitoring of embassy and politically exposed accounts; civil penalty and regulatory actions |
| HSBC (2012) | Large deferred prosecution agreement for AML failures, including correspondent and cash activity, and sanctions issues |
| MoneyGram compliance officer (2014 to 2017) | FinCEN assessed a civil penalty against an individual compliance officer, later resolved by settlement |
| Binance (2023) | Major resolution covering BSA and sanctions failures at a virtual asset platform |
| TD Bank (2024) | Large coordinated resolution for long-running monitoring failures, with a guilty plea, a monitor and restrictions on growth |

Amounts and legal characterizations should be verified in primary agency and court documents before citation in formal work.

---

### Recent Developments (2025 to 2026)

Regulatory details here change quickly, so confirm against Federal Register notices and FinCEN publications.

- **AML/CFT program proposed rule.** On 7 April 2026 FinCEN issued a notice of proposed rulemaking to modernize AML/CFT program requirements under the BSA. It supersedes and withdraws the July 2024 proposal, would introduce a formal definition of an "effective" program, and proposes a 12-month implementation period after a final rule, with comments due 9 June 2026. It frames the requirement in two parts, establishing and maintaining a program. Once a bank has properly established its program, supervisory or enforcement action based on the program rule would be limited to significant or systemic failures to maintain it, but this would not limit actions for failure to establish a program or for other BSA violations such as SAR filing failures. The FDIC, OCC and NCUA issued a conforming joint proposal, with no equivalent from the Federal Reserve at that time. [FinCEN Proposes Rule to Modernize AML/CFT Program Requirements +4](https://www.orrick.com/zh-TW/Insights/2026/04/FinCEN-Proposes-Rule-to-Modernize-AML-CFT-Program-Requirements)
- **SAR guidance.** The October 2025 FAQs (above) reduce expectations on structuring SARs, continuing activity reviews and documentation of no-SAR decisions. The FFIEC BSA/AML Examination Manual will need revising to match. [davispolk](https://www.davispolk.com/index%2Ephp/print/pdf/node/115097)
- **CDD.** The February 2026 exceptive relief order (above).
- **Corporate Transparency Act.** As of an August 2026 tracker, a final rule permanently exempts US entities and persons from beneficial ownership information reporting under the CTA. Financial institutions therefore cannot assume a federal registry will supply beneficial ownership data for domestic entities. [bdo](https://www.bdo.com/insights/advisory/2026-u-s-aml-cft-regulatory-developments-tracker)
- **Investment advisers and real estate.** The investment adviser AML rule is postponed to 1 January 2028, and the residential real estate reporting rule was vacated by a court on 19 March 2026 and is on appeal. [bdo](https://www.bdo.com/insights/advisory/2026-u-s-aml-cft-regulatory-developments-tracker)
- **Payment stablecoins.** The GENIUS Act, enacted in July 2025, led to a proposed FinCEN and OFAC AML and sanctions rule for permitted payment stablecoin issuers in April 2026, with a final rule expected to be effective by 18 January 2027. [bdo](https://www.bdo.com/insights/advisory/2026-u-s-aml-cft-regulatory-developments-tracker)
- **Tradeoff.** Burden reduction is intended to focus resources on higher-risk activity, but institutions remain responsible for detecting and reporting illicit finance under unchanged statutory duties, and enforcement for willful and systemic failures continues.

---

### Accounting, Audit and Reporting Implications

- **Loss contingencies.** Probable and estimable penalties, remediation and look-back costs are recognized under ASC 450-20 (US GAAP) or IAS 37 (IFRS); reasonably possible losses require disclosure.
- **Consent orders and monitors.** Material enforcement actions, restrictions on growth, and monitor costs affect disclosures, capital planning and risk factor discussions.
- **Internal control over financial reporting.** AML failures do not themselves imply control deficiencies in financial reporting, but they can bear on legal compliance, reputational risk and estimates, and may interact with SOX and bank-specific internal control reporting.
- **Auditor responsibilities.** Auditors consider laws and regulations with a direct and indirect effect on the financial statements (PCAOB AS 2405 or AICPA AU-C 250 for illegal acts; ISA 250 and ISA 240 internationally). They are not responsible for detecting all BSA violations, but they must respond to identified or suspected non-compliance.
- **Confidentiality.** Auditors, consultants and counsel working with SAR information must observe confidentiality restrictions.
- **Record retention.** Five-year BSA retention interacts with litigation holds and audit evidence requirements.
- **Forensic engagement controls.** Preserve chain of custody, document assumptions, separate facts from inference, and state limitations in reports.

---

### Case Scenarios

#### Scenario 1: Cash-Intensive Business with Near-Threshold Deposits

A restaurant owner deposits $9,400 to $9,900 in cash on most business days across three branches. Reported sales are lower than deposits, and a related shell company wires funds abroad.

**Forensic approach:** Aggregate deposits by customer and day across branches and channels, reconcile deposits with point-of-sale and tax records, review wire counterparties, and determine whether the pattern suggests structuring or an unreported cash source. A SAR is warranted if the institution knows, suspects or has reason to suspect evasion of reporting or illicit funds. CTR obligations continue for days where aggregated cash exceeds $10,000.

#### Scenario 2: Section 314(a) Match

A 314(a) request lists an individual who matches the name and date of birth of a customer whose account shows large inbound wires from third parties.

**Forensic approach:** Confirm the match with secondary identifiers, report the positive match to FinCEN within the deadline, keep the request confidential, review the account for suspicious activity, consider a SAR and 314(b) sharing with other institutions (without disclosing the request or a SAR), and apply enhanced monitoring according to policy.

#### Scenario 3: Correspondent Account with Undisclosed Downstream Banks

A foreign respondent bank's volumes triple and messages show ordering institutions the correspondent has not assessed. The respondent holds an offshore license.

**Forensic approach:** Apply Section 312 enhanced due diligence: verify ownership and license, request information on downstream relationships, review AML controls, analyze payment messages for nested activity, consider restrictions or termination, and file a SAR where suspicion exists. Test whether the Section 313 shell bank prohibition and Section 319(b) records requirements are satisfied.

---

**Key Points**

- The BSA creates a reporting and recordkeeping framework, and the USA PATRIOT Act adds identity verification, special measures, enhanced due diligence for foreign correspondent and private banking accounts, a shell bank ban and information sharing.
- CTRs are objective (aggregated currency over $10,000 in a business day). SARs are judgment-based (knowledge, suspicion or reason to suspect) and are confidential.
- Structuring is a crime even with lawful funds. Recent SAR guidance clarifies that proximity to the threshold alone does not require a SAR, but programs must still detect structuring.
- The AML/CFT program has internal controls, independent testing, a BSA officer, training and CDD. The April 2026 proposal would redefine effectiveness and the enforcement approach.
- Quantitative tools, such as aggregation, structuring windows, alert funnel analysis and discovery sampling, support program testing and investigations but do not replace judgment.
- Rules and thresholds are sector-specific and change over time, so confirm current regulations, FAQs and orders.

**Conclusion**

The BSA and USA PATRIOT Act create a layered system in which institutions act as the front-line detectors and reporters of illicit finance, supported by identity verification, due diligence, targeted government measures and information sharing. Effective compliance combines legal knowledge of reporting rules, risk-based program design, data and analytics, and disciplined documentation. Recent reforms emphasize effectiveness and burden reduction while keeping core duties, so professionals must follow the evolving rules closely and keep evidence-based records that show how risk-based decisions were made.

**Related Topics**

- AML Act of 2020 and FinCEN national priorities
- FFIEC BSA/AML Examination Manual and supervisory expectations
- Suspicious activity report narrative writing and quality assurance
- Customer due diligence, beneficial ownership and the Corporate Transparency Act
- OFAC sanctions compliance and its relationship to BSA obligations
- Section 311 and 2313a special measures
- Transaction monitoring model validation and tuning
- Money services business compliance and agent oversight
- Virtual asset service provider obligations under the BSA
- Money laundering offences under 18 U.S.C. 1956 and 1957
- Whistleblower programs and enforcement trends
- Look-back reviews and remediation program management