## Asset Tracing and Net Worth Reconstruction


### Purpose and Scope

**Asset tracing** is the evidence-based process of identifying, following, and attributing assets and the funds that bought them. It establishes where value originated, how it moved, who controls it now, and whether it can be recovered. **Net worth reconstruction** is a family of *indirect methods* that estimate a person's or entity's unexplained funds by comparing what they accumulated and spent with what lawful sources could account for.

Direct tracing follows specific transactions from source to destination. Indirect reconstruction infers that unexplained funds exist when direct evidence of the source is incomplete or the subject has concealed the trail. Mature engagements use both.

This reference covers:

- Legal and professional frameworks, and the uses of tracing (fraud recovery, tax, divorce, insolvency, anti-money laundering, enforcement)
- A nine-phase engagement lifecycle with evidence sources by asset class
- Net worth, expenditures, and bank deposits methods with formulas and code
- Tracing mixed funds (FIFO, lowest intermediate balance, pro rata, own-money-first) and blockchain taint models
- Beneficial ownership, nominee, and offshore structure analysis
- Valuation, recoverability, defenses, sensitivity analysis, and reporting
- A complete hypothetical case with calculations, and capstone practicum exercises

**Key Points**

- Indirect methods yield **circumstantial** evidence that is *consistent with* unexplained funds. They do not identify the source of the funds, and they do not prove intent.
- The **opening position** (beginning net worth, including cash on hand) is the foundation. A weak starting point undermines everything built on it.
- Indirect methods usually value assets at **historical cost**, so unrealized appreciation does not masquerade as income. Recovery analysis uses **fair market value net of encumbrances**.
- Direct tracing and indirect reconstruction answer different questions. Tracing says "this money went there." Reconstruction says "more value exists than lawful sources explain."
- Anticipate and test every innocent explanation (gifts, loans, inheritance, cash hoards, spousal income, appreciation) and document how each was evaluated.
- Tracing rules for mixed funds (FIFO, lowest intermediate balance, pro rata, own-money-first) can produce very different answers on identical facts. Which rule applies is a legal question for counsel and the jurisdiction.
- Obtain records only through lawful channels (consent, discovery, subpoena, court order, authorities). Pretexting and unauthorized account access are unlawful in many jurisdictions.
- Quantification, valuation, and recoverability are separate steps, and a report should keep them separate.

---

### Conceptual Foundations

#### Core Definitions

| Term | Definition |
| --- | --- |
| **Asset tracing** | Following funds and property through transactions, accounts, and entities to link them to a source and a current holder |
| **Net worth** | Total assets minus total liabilities at a point in time, $NW = A - L$ |
| **Net worth method** | Indirect method comparing the change in net worth over a period, plus expenditures, to lawful sources |
| **Expenditures method (sources and applications of funds)** | Indirect method comparing everything the subject spent or accumulated with everything the subject received from known sources |
| **Bank deposits method** | Indirect method that classifies deposits into income and non-income items and adds cash spent outside the bank |
| **Unexplained funds ($U$)** | The amount by which measured accumulation and spending exceed identified lawful sources |
| **Tainted funds / proceeds** | Funds that originate from the alleged wrongful conduct |
| **Commingling (mixing)** | Combining tainted and lawful funds in one account or asset, which complicates attribution |
| **Nominee** | A person or entity that holds title or an account on behalf of the real owner |
| **Beneficial owner** | The natural person who ultimately owns or controls an asset or entity |
| **Dissipation** | Consumption of funds without leaving a recoverable asset (travel, gambling, services) |
| **Constructive trust** | Equitable remedy that treats the holder of wrongfully obtained property as holding it for the victim |

#### Where These Techniques Are Used

| Context | Typical question | Valuation convention | Comparison standard |
| --- | --- | --- | --- |
| **Fraud and embezzlement recovery** | Where did the stolen funds go and what can be reclaimed? | Cost for unexplained funds; fair market value for recovery | Direct tracing evidence plus lifestyle and net worth |
| **Criminal or civil tax matters** | Was income unreported? | Cost basis, with nondeductible expenditures added | Reported income on the return |
| **Divorce and family disputes** | Were assets hidden or dissipated? | Fair market value at the relevant valuation date | Disclosed financial statements |
| **Insolvency and fraudulent transfer** | Were assets moved out of creditors' reach? | Fair value and reasonably equivalent value | Schedules and transfer records |
| **Anti-money laundering and corruption** | Do assets exceed legitimate means? | Cost and fair value | Known lawful income and declared assets |
| **Judgment enforcement** | What can be levied or attached? | Net realizable equity | Debtor disclosures and discovered assets |

#### Money Laundering Stages and Their Tracing Significance

| Stage | Description | Tracing implication |
| --- | --- | --- |
| **Placement** | Introducing illicit cash or value into the system | Cash deposits, structuring, cash-intensive businesses |
| **Layering** | Moving funds through accounts, entities, and jurisdictions to obscure origin | Multi-hop transfers, shell companies, trusts, round trips, crypto chain hopping |
| **Integration** | Converting funds into apparently legitimate holdings | Real estate, businesses, luxury goods, securities, loans to self |

Fraud proceeds often skip placement because they begin in the banking system, but layering and integration apply directly.

#### Authoritative and Professional Framework

| Source | Relevance |
| --- | --- |
| ***Holland v. United States*, 348 U.S. 121 (1954)**; ***Friedberg v. United States*, 348 U.S. 142 (1954)**; ***Smith v. United States*, 348 U.S. 147 (1954)** | US Supreme Court decisions governing net worth proof in tax prosecutions: opening net worth established with reasonable certainty, investigation of leads, a likely source or negation of nontaxable sources. Treat as persuasive guidance in other contexts and confirm with counsel. |
| **Internal Revenue Manual (IRM) 4.10.4 (Examination of Income)** | IRS procedures for indirect methods; verify the current text |
| **18 U.S.C. §§1956, 1957** | US money laundering and monetary transaction offenses |
| **31 U.S.C. §5324** | Structuring transactions to evade reporting requirements |
| **18 U.S.C. §§981, 982** | US civil and criminal forfeiture |
| **11 U.S.C. §548; Uniform Voidable Transactions Act (UVTA)** | Avoidance of fraudulent transfers, including the "badges of fraud" |
| **28 U.S.C. §1782** | US court-assisted discovery for use in foreign proceedings |
| **Right to Financial Privacy Act (12 U.S.C. §3401 et seq.); Gramm-Leach-Bliley Act (15 U.S.C. §6821)** | Limits on government access to financial records; prohibits obtaining customer information by false pretenses |
| **FATF Recommendations (including 4, 24, 25, 30, 31, 38)** | Confiscation, beneficial ownership transparency, financial investigation powers, and international asset freezing cooperation |
| **UN Convention against Corruption (UNCAC), Chapter V** | International framework for asset recovery |
| **UK Proceeds of Crime Act 2002 and Criminal Finances Act 2017** | Civil recovery and Unexplained Wealth Orders requiring a respondent to explain the source of assets |
| **Mutual legal assistance treaties (MLATs), letters rogatory, Hague Evidence Convention** | Cross-border evidence gathering |
| **Re Hallett's Estate (1880); Clayton's Case (1816); Re Oatway (1903); Foskett v McKeown (2001)** | English authorities that shape tracing rules for mixed funds |
| **Restatement (Third) of Restitution and Unjust Enrichment §59** | US treatment of tracing into mixed assets |
| **AICPA SSFS No. 1; ACFE standards** | Forensic engagement standards: objectivity, competence, due care, sufficient relevant data |
| **AICPA SSVS No. 1; USPAP; International Valuation Standards** | Valuation of businesses, securities, intangibles, and real property |
| **FRE 702, 1006, 803(6), 901, 902(13), 902(14); FRCP 26(a)(2)(B)** | Expert testimony, summaries of voluminous records, business records, authentication, expert reports |
| **CJEU Joined Cases C-37/20 and C-601/20 (2022)** | Invalidated unrestricted public access to EU beneficial ownership registers, so registry access varies by member state |

Legal rules for tracing, privilege, privacy, and remedies differ materially by jurisdiction. Confirm with counsel before collecting evidence or asserting a tracing rule.

---

### Engagement Lifecycle

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 300" width="900" height="300" role="img" aria-labelledby="atCycleTitle">
<title id="atCycleTitle">Asset Tracing and Net Worth Reconstruction Lifecycle (svg_diagram)</title>
<rect x="0" y="0" width="900" height="300" fill="#ffffff" />
<text x="450" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111827">Asset Tracing and Net Worth Reconstruction Lifecycle (svg_diagram)</text>
<rect x="72" y="50" width="170" height="80" rx="8" fill="#dbeafe" stroke="#1d4ed8" />
<text x="157" y="85" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111827">1. Mandate and</text>
<text x="157" y="105" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111827">Legal Scoping</text>
<rect x="267" y="50" width="170" height="80" rx="8" fill="#dbeafe" stroke="#1d4ed8" />
<text x="352" y="85" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111827">2. Subject Profile</text>
<text x="352" y="105" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111827">and Hypotheses</text>
<rect x="462" y="50" width="170" height="80" rx="8" fill="#dbeafe" stroke="#1d4ed8" />
<text x="547" y="85" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111827">3. Records and</text>
<text x="547" y="105" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111827">Data Collection</text>
<rect x="657" y="50" width="170" height="80" rx="8" fill="#fef3c7" stroke="#b45309" />
<text x="742" y="85" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111827">4. Asset and Liability</text>
<text x="742" y="105" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111827">Identification</text>
<rect x="72" y="170" width="170" height="80" rx="8" fill="#fef3c7" stroke="#b45309" />
<text x="157" y="205" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111827">5. Indirect</text>
<text x="157" y="225" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111827">Reconstruction</text>
<rect x="267" y="170" width="170" height="80" rx="8" fill="#fef3c7" stroke="#b45309" />
<text x="352" y="205" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111827">6. Direct Flow</text>
<text x="352" y="225" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111827">Tracing</text>
<rect x="462" y="170" width="170" height="80" rx="8" fill="#dcfce7" stroke="#15803d" />
<text x="547" y="205" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111827">7. Valuation and</text>
<text x="547" y="225" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111827">Recoverability</text>
<rect x="657" y="170" width="170" height="80" rx="8" fill="#dcfce7" stroke="#15803d" />
<text x="742" y="205" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111827">8. Reporting and</text>
<text x="742" y="225" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111827">Recovery Support</text>
<line x1="242" y1="90" x2="265" y2="90" stroke="#374151" stroke-width="2" marker-end="url(#atArrow)" />
<line x1="437" y1="90" x2="460" y2="90" stroke="#374151" stroke-width="2" marker-end="url(#atArrow)" />
<line x1="632" y1="90" x2="655" y2="90" stroke="#374151" stroke-width="2" marker-end="url(#atArrow)" />
<path d="M 742 130 L 742 150 L 157 150 L 157 168" fill="none" stroke="#374151" stroke-width="2" marker-end="url(#atArrow)" />
<line x1="242" y1="210" x2="265" y2="210" stroke="#374151" stroke-width="2" marker-end="url(#atArrow)" />
<line x1="437" y1="210" x2="460" y2="210" stroke="#374151" stroke-width="2" marker-end="url(#atArrow)" />
<line x1="632" y1="210" x2="655" y2="210" stroke="#374151" stroke-width="2" marker-end="url(#atArrow)" />
<text x="450" y="282" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#374151">Newly found assets, nominees, and accounts feed back into collection and identification</text>
</svg>

| Phase | Primary output | Key decision |
| --- | --- | --- |
| 1. Mandate and legal scoping | Engagement letter, authority to obtain records, privilege structure | What legal process is available, and what is the purpose (recovery, tax, divorce, enforcement)? |
| 2. Subject profile and hypotheses | Subject, family, and entity map; timeline; hypotheses | Which methods fit the available records? |
| 3. Records and data collection | Records inventory, requests, subpoenas, chain-of-custody log | Which sources are lawful, available, and time-critical? |
| 4. Asset and liability identification | Asset register and liability schedule by date | What is owned, controlled, or encumbered, directly or through others? |
| 5. Indirect reconstruction | Net worth schedule, expenditures analysis, deposits analysis | Which method gives the most reliable estimate? |
| 6. Direct flow tracing | Funds-flow schedule linking source to assets | Which assets link to proceeds and how strongly? |
| 7. Valuation and recoverability | Fair value, encumbrances, net equity, recovery routes | What is realistically recoverable and how fast? |
| 8. Reporting and recovery support | Report, exhibits, testimony support, recovery filings | What do the facts support, with what limitations? |

---

### Phase 1 to 3: Mandate, Profiling, and Collection

#### Legal Scoping and Urgency

- Define the purpose first, because it determines the valuation basis, comparison standard, burden of proof, and available remedies.
- Engage forensic accountants under counsel direction where privilege matters (a *Kovel*-type arrangement in US practice).
- Consider time-critical remedies before the subject learns of the work: pre-judgment attachment, asset-freezing orders (including worldwide freezing orders in some jurisdictions), preservation orders, lis pendens on real property, and bank notices. Counsel decides timing and availability.
- Issue preservation demands for third-party records with short retention periods (bank records, CCTV, exchange logs, telecom data).

#### Subject Profile and Timeline

Build a profile that supports both reconstruction and tracing:

- **Identity and relationships**: names and variants, addresses, spouse, dependents, relatives, close associates, advisors, and employers.
- **Lawful financial history**: employment and compensation history, known business interests, inheritances, divorces, bankruptcies, lawsuits.
- **Entity map**: companies, trusts, partnerships, and foundations in which the subject is an owner, director, signatory, or beneficiary.
- **Event timeline**: dates of the alleged conduct, major purchases, account openings, entity formations, address changes, and travel.
- **Hypotheses**: for example, "proceeds funded real estate purchases," "proceeds were routed through a family member's account," or "lifestyle exceeds lawful income."

#### Records by Asset and Liability Class

| Class | Primary sources | Key attributes captured |
| --- | --- | --- |
| **Bank accounts and cash** | Statements, signature cards, account opening files, wire records, safe deposit rental records | Balances, counterparties, signatories, opening dates |
| **Securities and investment accounts** | Brokerage statements, trade confirmations, transfer-agent records, SEC filings for insiders (such as Forms 3, 4, and 5) | Cost basis, positions, deposits and withdrawals |
| **Real property** | Land registry or county recorder, assessor, deeds, mortgage and lien filings, title insurance, closing statements | Purchase price, title holder, encumbrances, funding source at closing |
| **Vehicles, vessels, aircraft** | Motor vehicle records, vessel and aircraft registries, insurance schedules, dealer files | Titleholder, purchase price, lienholder |
| **Business interests** | Corporate registry, annual filings, operating agreements, capital contribution records, UCC filings, tax returns of the entity | Ownership percentages, capital contributions, distributions, loans |
| **Retirement and insurance** | Plan statements, insurer statements, cash surrender values | Contributions, loans, beneficiaries |
| **Trusts and foundations** | Trust instruments (through discovery), registry data where available, trustee and protector records | Settlor, trustee, beneficiaries, distributions |
| **Digital assets** | Exchange records (KYC and transaction history), wallet backups, blockchain data | Wallet addresses, deposits, withdrawals, counterparties |
| **Art, jewelry, collectibles** | Dealer and auction records, appraisals, shipping and insurance schedules, customs records | Purchase price, provenance, location |
| **Receivables and loans receivable** | Notes, agreements, repayment records | Counterparty, balance, collectibility |
| **Credit and liabilities** | Credit reports (with legal authority), loan files, mortgage applications, judgment and lien searches | Balances, terms, collateral, stated income and asset declarations |
| **Personal financial statements** | Statements given to lenders, landlords, courts, or insurers; bankruptcy schedules; divorce disclosures | Sworn or certified claims of net worth and income |
| **Expenditures** | Credit card statements, payment apps, travel records, tuition, club dues, utilities, insurance | Lifestyle spending, cash use, payments for assets titled elsewhere |

Personal financial statements prepared for lenders and courts are especially valuable, because they are contemporaneous, signed representations of the subject's own position.

#### Lawful Open-Source Research

Use public registries, litigation dockets, property and tax records, professional license databases, and public social media content. Preserve captured pages with the date, URL, and a cryptographic hash. Sources include state and national corporate registries, SEC EDGAR, the UK Companies House register (including persons with significant control), and the ICIJ Offshore Leaks database. Access to beneficial ownership registers varies widely by country and has been restricted in parts of the EU.

#### Evidence Handling

- Maintain **chain of custody**: a record of who held each item, when, and what was done to it.
- Hash electronic records at acquisition (for example, SHA-256) so integrity can be verified later and, in US federal practice, certified under FRE 902(13) and 902(14).
- Record how every extract was produced and validated. Reconcile bank statements to running balances to confirm completeness before analysis.

**Constraints**

- Do not obtain financial or telephone records by pretext. Do not access accounts, devices, or email without authority.
- Observe data protection, banking secrecy, and employment law in each jurisdiction. Consider proportionality and minimization before collecting personal data.
- Do not tip off the subject if doing so would risk dissipation or destruction of evidence, and follow counsel's guidance on timing.

---

### Phase 4: Asset and Liability Identification

#### Control Versus Title

Legal title does not reveal who controls or benefits from an asset. Look for indicators that an asset titled to another person belongs to the subject:

| Indicator | Example |
| --- | --- |
| Subject pays carrying costs | Property taxes, insurance, or mortgage on a relative's home paid from the subject's account |
| Subject uses the asset | Exclusive use of a vehicle or vacation property titled to another |
| Funding from the subject | Purchase funds originated in the subject's accounts |
| Close relationship and no payment capacity | Nominee has no income to support the holdings |
| Signing authority held by the subject | Subject signs for the nominee's accounts or entity |
| Inconsistent statements | Subject describes the asset as "mine" in emails or lender applications |
| Timing | Title transferred shortly before or after litigation or investigation |

#### Badges of Fraud in Transfers

When assets are moved to impair creditors or hide them, courts examining voidable transfers look for recurring "badges of fraud." Under the Uniform Voidable Transactions Act, relevant factors include:

- The transfer was to an insider (family member or affiliate)
- The debtor retained possession or control after the transfer
- The transfer was disclosed or concealed
- The debtor had been sued or threatened with suit before the transfer
- The transfer was of substantially all of the debtor's assets
- The debtor absconded
- The debtor removed or concealed assets
- The consideration was not reasonably equivalent to the value of the asset
- The debtor was insolvent, or became insolvent shortly after the transfer
- The transfer occurred shortly before or after a substantial debt was incurred
- The debtor transferred essential business assets to a lienor who then transferred them to an insider

Evaluate each factor against the evidence rather than counting badges mechanically, and apply the law of the relevant jurisdiction.

#### Net Worth Statement Template

For each date (beginning of period, each year end, end of period), build a schedule:

| Section | Items |
| --- | --- |
| **Assets** | Cash and bank accounts; brokerage and investment accounts (at cost); real property (at cost, including capitalized closing costs and improvements); vehicles, vessels, and aircraft (at cost); business interests (at capital invested); art, jewelry, and collectibles (at cost); loans receivable; other |
| **Liabilities** | Mortgages; auto and personal loans; credit cards; taxes owed; judgments; other payables |
| **Net worth** | Assets minus liabilities |
| **Sources and notes** | Document reference for each line, level of certainty, and treatment of unknowns |

---

### Phase 5: Indirect Reconstruction Methods

#### Choosing a Method

```mermaid
flowchart TD
    A["Define purpose, period, and valuation basis"] --> B{"Reliable beginning and ending asset and liability records?"}
    B -- "Yes" --> C["Net worth method"]
    B -- "Partly" --> D{"Can purchases, debt changes, and spending be documented?"}
    D -- "Yes" --> E["Expenditures method: sources and applications of funds"]
    D -- "No" --> F{"Are bank accounts the main channel for receipts?"}
    B -- "No" --> F
    F -- "Yes" --> G["Bank deposits method with cash expenditures added"]
    F -- "No" --> H["Rely on direct tracing and lifestyle indicators; document limits"]
    C --> I["Cross-check with at least one other method"]
    E --> I
    G --> I
    H --> I
    I --> J["Run sensitivity analysis and test innocent explanations"]
```

| Method | Best when | Main weakness |
| --- | --- | --- |
| **Net worth** | Assets and liabilities can be documented at the start and end of the period | Opening position and valuation uncertainty; undetected assets understate accumulation |
| **Expenditures** | Purchases and debt changes are well documented but start-of-period holdings are uncertain | Cash spending not captured; requires a complete picture of living costs |
| **Bank deposits** | Most receipts pass through the bank and records are complete | Misses cash and unbanked assets; classification of deposits is judgmental |
| **Direct tracing** | Specific proceeds can be followed | Fragmented records, mixing, and cross-border steps |

#### Net Worth Method

Net worth at date $t$ is assets minus liabilities, and unexplained funds over the period are:

$$NW_t = A_t - L_t$$



$$U = (NW_{end} - NW_{begin}) + X - I_{lawful} = \sum_{t=1}^{T}\left(\Delta NW_t + X_t - I_t\right)$$

where $\Delta NW_t$ is the change in net worth during year $t$, $X_t$ is personal expenditures that did not create an asset or reduce a liability (living costs, interest, insurance, taxes paid), and $I_t$ is identified lawful after-tax sources received in year $t$ (take-home pay, documented gifts and inheritances, realized gains after tax). Loan proceeds are already reflected through the liability and asset balances, so adding them again would double count.

In tax-evasion applications, the schedule is arranged to estimate **taxable income** by adding nondeductible expenditures and subtracting nontaxable receipts, and the result is compared with income reported on the return. The structure of the schedule and the required proofs are specific to that context (see the Holland line of cases and IRM 4.10.4).

**Key requirements for a defensible net worth reconstruction**

1. **Establish the opening position with reasonable certainty**, including cash on hand, and test the subject's likely explanations (cash hoard, prior savings).
2. **Use consistent valuation** (generally cost) at every date, and record the basis for each asset.
3. **Investigate leads** the subject provides and document the results.
4. **Separate lawful sources** (documented) from unexplained funds, and explain why each source was accepted or rejected.
5. **Test sensitivity** of the result to each uncertain assumption.

#### Expenditures Method (Sources and Applications of Funds)

This method measures what was *used* and what was *available*:

$$U = \left(\Delta A^{+} + \Delta L^{-} + X\right) - \left(\Delta A^{-} + \Delta L^{+} + I_{lawful}\right)$$

where $\Delta A^{+}$ is asset increases (purchases, deposits), $\Delta L^{-}$ is liability decreases (principal repaid), $\Delta A^{-}$ is asset decreases (sales, withdrawals), $\Delta L^{+}$ is liability increases (new borrowing), $X$ is living expenditures, and $I_{lawful}$ is lawful receipts. Because $\Delta NW = (\Delta A^{+} - \Delta A^{-}) - (\Delta L^{+} - \Delta L^{-})$, this equals the net worth result when both use the same cost data. Its value is presentation: it shows which assets were purchased with which sources, year by year, and it reduces dependence on a documented opening balance sheet.

#### Bank Deposits Method

$$U = D_{total} - D_{nonincome} + E_{cash} - I_{lawful}$$

where $D_{total}$ is all deposits to the identified accounts, $D_{nonincome}$ is deposits that are not new receipts (transfers between the subject's own accounts, loan proceeds, refunds, redeposits of withdrawn cash, returned items), $E_{cash}$ is expenditures paid in cash outside the banking records, and $I_{lawful}$ is lawful income that was deposited. Adjust for changes in cash on hand when the evidence supports them.

**Example (SQL, PostgreSQL syntax; table and column names vary by data source)**

```sql
SELECT date_trunc('year', t.txn_date)::date                         AS year_start,
       SUM(t.amount)                                                 AS total_deposits,
       SUM(t.amount) FILTER (WHERE c.category = 'OWN_TRANSFER')      AS own_transfers,
       SUM(t.amount) FILTER (WHERE c.category = 'LOAN_PROCEEDS')     AS loan_proceeds,
       SUM(t.amount) FILTER (WHERE c.category = 'REFUND')            AS refunds,
       SUM(t.amount) FILTER (WHERE c.category = 'LAWFUL_PAYROLL')    AS payroll,
       SUM(t.amount) FILTER (WHERE c.category IS NULL
                              OR c.category = 'UNCLASSIFIED')        AS unclassified
FROM bank_transactions t
LEFT JOIN deposit_classification c ON c.txn_id = t.txn_id
WHERE t.direction = 'CREDIT'
GROUP BY 1
ORDER BY 1;
```

Every deposit should be classified from source documents (deposit slips, remittance data, counterparties) and not from assumption. Unclassified deposits are reported as such and are not automatically treated as income.

#### Cost Versus Fair Market Value

Indirect methods that estimate unexplained funds use **cost** because unrealized appreciation is not a receipt of cash. Using fair market value would make a rising property market look like income. Recovery analysis uses **fair market value net of encumbrances** because the question is what can be realized.

#### Valuation Basis Illustration

At December 31, 2025 in the case below (USD thousands), the same holdings measure differently under each basis:

| Basis | Net worth |
| --- | --- |
| Cost basis (used for unexplained funds) | 1,758 |
| Fair market value (used for recovery analysis) | 2,087 |
| Difference (unrealized appreciation net of depreciation) | 329 |

---

### Phase 6: Direct Flow Tracing

#### Tracing Principles

1. **Start from the known**: the fraudulent payment, the account that received it, or the asset acquired.
2. **Move forward** (where did it go?) and **backward** (where did the money for this asset come from?).
3. **Document each hop** with a primary record (bank statement, wire confirmation, closing statement).
4. **Identify mixing** and apply a stated allocation rule, with alternatives shown.
5. **Test links** that depend on timing alone. Timing and amount coincidences support leads but are weaker than documented transfers.

#### Allocation Rules for Mixed Funds

When tainted and lawful money share an account, the choice of rule determines how much of the balance is attributed to the wrongdoing. Four conventions are common in the literature and case law.

| Rule | Principle | Effect |
| --- | --- | --- |
| **First in, first out (FIFO)** (*Clayton's Case*) | Withdrawals are drawn from the earliest deposits | Can exhaust tainted funds if they were deposited early and lawful funds arrived later |
| **Lowest intermediate balance (LIBR)** | The tainted claim cannot exceed the lowest balance between the tainted deposit and the date of tracing; later lawful deposits do not replenish it | Protects the claim against dissipation but caps it |
| **Pro rata (proportionate)** | Tainted and lawful funds share withdrawals and remaining balance in proportion to their contributions | Shares losses fairly among contributors; typical where innocent contributors are mixed |
| **Own-money-first** (*Re Hallett's Estate*) | The wrongdoer is presumed to spend their own money before the victim's money | Most favorable to the claimant against a wrongdoer; separate rules may let the claimant elect to claim assets bought with withdrawn funds (*Re Oatway*) |

Which rule a court applies depends on jurisdiction and on whether the contest is between the claimant and the wrongdoer, or among innocent contributors (*Foskett v McKeown* is an example of proportionate treatment in a mixed purchase). Present results under the plausible rules and let counsel select.

**Worked mixed-account example**

An account opens with $20,000 of lawful funds. The following occurs:

1. Mar 1: deposit of $50,000 of tainted funds (balance $70,000)
2. Apr 1: withdrawal of $60,000 that is dissipated (balance $10,000)
3. May 1: deposit of $30,000 of lawful funds (balance $40,000)
4. Jun 1: withdrawal of $15,000 (balance $25,000)

**Example (Python implementation)**

```python
from collections import deque


def trace(opening_lawful, events):
    """events: ('dep', amount, 'T' or 'L') or ('wd', amount, None). Returns tainted balance by rule."""
    fifo = deque([[float(opening_lawful), "L"]])
    pr_t, pr_l = 0.0, float(opening_lawful)      # pro rata
    hl_t, hl_l = 0.0, float(opening_lawful)      # own money first
    libr, bal = 0.0, float(opening_lawful)
    for kind, amt, tag in events:
        if kind == "dep":
            bal += amt
            fifo.append([float(amt), tag])
            if tag == "T":
                pr_t += amt; hl_t += amt; libr += amt
            else:
                pr_l += amt; hl_l += amt
        else:
            need = float(amt)
            while need > 1e-9:
                head = fifo[0]
                take = min(head[0], need)
                head[0] -= take
                need -= take
                if head[0] <= 1e-9:
                    fifo.popleft()
            share = pr_t / (pr_t + pr_l)
            pr_t -= amt * share
            pr_l -= amt * (1 - share)
            from_l = min(hl_l, amt)
            hl_l -= from_l
            hl_t -= (amt - from_l)
            bal -= amt
            libr = min(libr, bal)
    return {"balance": bal,
            "FIFO": sum(a for a, t in fifo if t == "T"),
            "LIBR": libr,
            "ProRata": pr_t,
            "OwnFirst": hl_t}


events = [("dep", 50000, "T"), ("wd", 60000, None),
          ("dep", 30000, "L"), ("wd", 15000, None)]
for k, v in trace(20000, events).items():
    print(f"{k:>9}: {v:>10,.2f}")
```

**Output**



```
  balance:  25,000.00
     FIFO:       0.00
     LIBR:  10,000.00
  ProRata:   4,464.29
 OwnFirst:  10,000.00
```

The same account yields a tainted balance of $0 under FIFO, $10,000 under LIBR and own-money-first, and $4,464.29 under pro rata. This spread is why a report must state the rule applied, show alternatives, and leave the legal selection to counsel. If the $60,000 withdrawal had bought an identifiable asset (instead of being dissipated), a claimant may be able to trace into that asset, often a stronger position than claiming the diminished account balance.

#### Blockchain Tracing

Public ledgers record every transfer, but they do not name the owners. Tracing involves linking addresses to real-world identities and following funds across wallets and services.

- **Address clustering heuristics** (for example, inputs spent together in one transaction are likely controlled by one party) group addresses. Error rates exist and vary by chain and behavior [Inference].
- **Attribution** links clusters to exchanges, services, or individuals through exchange KYC records (obtained by legal process), tags from analytics providers, and off-chain evidence.
- **Obfuscation** (mixers, privacy coins, chain hopping, peel chains, cross-chain bridges) reduces certainty, and conclusions should state confidence levels.
- **Taint propagation** models parallel the mixed-fund rules. Let a transaction have inputs $v_i$ with taint fractions $\tau_i$.

$$\tau_{haircut} = \frac{\sum_i v_i\,\tau_i}{\sum_i v_i}$$

The haircut model assigns each output the weighted-average taint, which parallels the pro rata rule. The *poison* model marks every output tainted if any input is tainted (maximum reach, many false links), and a FIFO model applies chronological ordering. Document the model chosen. Commercial blockchain analytics platforms are widely used for clustering and attribution, and their methods should be disclosed and tested before reliance in testimony.

#### Beneficial Ownership and Structure Analysis

| Structure | Typical purpose | What to examine |
| --- | --- | --- |
| **Shell company** | Hold accounts and assets with no operations | Formation date, registered agent, directors, bank account opening file, no employees or revenue |
| **Trust** | Separate legal title from control | Settlor, trustee, protector, letter of wishes, distributions, who pays expenses |
| **Foundation or similar** | Hold assets in some civil-law jurisdictions | Founder, council, beneficiaries |
| **Layered holding chain** | Obscure ownership across jurisdictions | Each level's ownership, nominee directors, powers of attorney |
| **Family accounts** | Hold assets informally | Source of funds, signatories, who benefits |
| **Loan-back arrangements** | Return proceeds as "loans" to the subject | Loan agreements, interest, repayments, whether the lender is controlled by the subject |

Counterparty records often reveal the real controller even when registers do not, for example account opening forms, IP addresses used for online banking, the email address on invoices, and the signatory on closing documents.

#### Direct Tracing Evidence Matrix

| Link | Strongest evidence | Weaker evidence |
| --- | --- | --- |
| Payment from victim to wrongdoer's account | Bank statements from both banks, wire confirmations | Ledger entries only |
| Transfer to subject's personal account | Statements showing matching amounts and dates with source account identified | Round-number coincidence |
| Funding of an asset purchase | Closing statement, wire to escrow with account identification | Timing proximity |
| Control of an entity | Account opening file, signatory records, email or device linkage | Registry listing of a nominee |
| Dissipation | Merchant records, travel and gambling records | Inference from missing funds |

---

### Phase 7: Valuation and Recoverability

#### Distinguish Three Numbers

| Concept | Question | Measure |
| --- | --- | --- |
| **Unexplained funds** | How much value exceeds lawful explanation? | Net worth, expenditures, or deposits calculation at cost |
| **Traced proceeds** | How much of the identified wrongdoing proceeds can be linked to specific assets? | Direct tracing schedule |
| **Recoverable value** | What can be collected after valuation, liens, taxes, costs, and enforcement limits? | Fair value less encumbrances and realization costs |

Reporting only one of these, or treating them as interchangeable, is a common error.

#### Valuation Considerations

- **Real property**: appraisal as of the valuation date under USPAP or equivalent standards, net of mortgages and liens, with realistic transaction costs.
- **Marketable securities**: market value at the date, with attention to restrictions, concentration, and tax on realization.
- **Private business interests**: income, market, or asset approaches (see AICPA SSVS No. 1), discounts for lack of control or marketability where appropriate to the purpose, and recognition that a business capitalized with proceeds may have little realizable value.
- **Art and collectibles**: independent appraisal, provenance review, and an auction-realization estimate.
- **Vehicles, vessels, aircraft**: valuation guides adjusted for condition and encumbrances.
- **Digital assets**: price at the measurement date and an assessment of liquidity and custody.

#### Recoverability Schedule (Case Illustration Format)

| Factor | Treatment |
| --- | --- |
| Fair market value | Appraisal or market quote |
| Less: secured debt and liens | Payoff statements and lien searches |
| Less: exemptions | Homestead and retirement protections that vary by jurisdiction |
| Less: costs of realization | Sale costs, taxes on gain, legal fees |
| Competing claims | Other creditors, spouse, victims, taxing authorities |
| Tracing strength | High, medium, or low based on the evidence matrix |
| Enforcement route | Constructive trust, attachment, forfeiture, judgment lien, voidable transfer action |

---

### Defenses and How to Address Them

| Subject's explanation | Investigative response |
| --- | --- |
| **Cash hoard** | Document opening cash from lender statements, prior asset declarations, and spending history. Test plausibility against income and absence of earlier large cash deposits or purchases. |
| **Gifts or inheritances** | Obtain probate files, donor records, gift tax filings, and bank records of receipt, and confirm the donor's capacity. |
| **Loans from relatives or friends** | Request signed notes and repayment history, confirm lender capacity, and check whether the lender is a nominee. |
| **Spouse or family income** | Identify the person's actual earnings from records and consider community property or separate property rules. |
| **Gambling winnings** | Obtain casino player records and tax forms, and account for losses. |
| **Asset appreciation** | Under a cost-basis method, unrealized gains are not receipts. For realized gains, include them as lawful sources if documented. |
| **Understated personal expenses** | Rebuild spending from card, bank, and payment records. Where data is incomplete, estimate transparently and show sensitivity. |
| **Business losses or distributions** | Reconcile entity records to personal receipts and confirm which flows were the subject's. |
| **Records are incomplete** | Document search efforts, expand through subpoenas, and state limitations explicitly. |

---

### Worked Case: Dana Reyes and Tidewater Components

**Example**

All entities, individuals, accounts, and figures are hypothetical. Amounts are in **thousands of USD** unless stated otherwise. Tidewater Components Inc. discovers that its Director of Operations, Dana Reyes, approved payments to a shell vendor, Brightwater Facility Partners LLC, and the company has sued. Bank records for the shell vendor's account (ending 5532) and Reyes's personal accounts were obtained through subpoena. A payments analysis identifies **1,350** of diverted payments: 640 in 2023, 460 in 2024, and 250 in 2025.

The task is to determine whether Reyes's accumulation is consistent with the diverted funds, trace the assets, and prepare a recovery analysis.

#### Funds Flow Overview

```mermaid
flowchart LR
    A["Tidewater accounts payable"] -->|"1,350 paid to shell vendor 2023 to 2025"| B["Brightwater Facility Partners LLC account ending 5532"]
    B -->|"Transfers to subject"| C["Reyes personal checking ending 8810"]
    C --> D["Brokerage account: 490 net cost additions 2023 to 2025"]
    C --> E["Vacation property: 240 cash down payment, 240 mortgage"]
    C --> F["Luxury vehicle: 118"]
    C --> G["Art purchases: 95"]
    C --> H["Harborline Ventures LLC capital contribution: 150"]
    C --> I["Unmeasured cash spending and dissipation"]
```

#### Step 1: Net Worth Schedule at Cost (Year-End Balances)

| Item | 2021 | 2022 | 2023 | 2024 | 2025 |
| --- | --- | --- | --- | --- | --- |
| Cash and bank accounts | 85 | 92 | 140 | 175 | 210 |
| Brokerage (cost) | 120 | 150 | 310 | 460 | 640 |
| Primary residence (cost) | 520 | 520 | 520 | 520 | 520 |
| Vacation property (cost) | 0 | 0 | 480 | 480 | 480 |
| Vehicles (cost) | 45 | 45 | 163 | 163 | 163 |
| Jewelry and art (cost) | 10 | 10 | 10 | 105 | 105 |
| Harborline Ventures LLC (capital invested) | 0 | 0 | 0 | 150 | 150 |
| **Total assets** | **780** | **817** | **1,623** | **2,053** | **2,268** |
| Primary mortgage | 310 | 302 | 294 | 286 | 277 |
| Vacation mortgage | 0 | 0 | 240 | 234 | 228 |
| Auto loan | 12 | 4 | 0 | 0 | 0 |
| Credit cards | 8 | 9 | 6 | 7 | 5 |
| **Total liabilities** | **330** | **315** | **540** | **527** | **510** |
| **Net worth** | **450** | **502** | **1,083** | **1,526** | **1,758** |
| **Change in net worth** | n/a | 52 | 581 | 443 | 232 |

Retirement accounts are excluded from net worth, and lawful income is measured as take-home pay after taxes and retirement deferrals, so the treatment is consistent on both sides. The opening position at December 31, 2021 is supported by a mortgage refinancing application with statements for each account.

#### Step 2: Lawful Sources and Living Expenditures

| Item | 2022 | 2023 | 2024 | 2025 |
| --- | --- | --- | --- | --- |
| After-tax, after-deferral take-home pay (payroll records) | 118 | 124 | 128 | 131 |
| Documented inheritance (probate file) | 40 | 0 | 0 | 0 |
| **Lawful sources ($I_t$)** | **158** | **124** | **128** | **131** |
| Living expenditures ($X_t$), including interest, insurance, property taxes, and carrying costs, rebuilt from card and bank records | 96 | 112 | 118 | 121 |

#### Step 3: Net Worth Method Calculation

**Example (Python implementation)**

```python
import pandas as pd

years = [2021, 2022, 2023, 2024, 2025]            # year-end balances, USD thousands, cost basis

assets = pd.DataFrame({
    "cash":      [85, 92, 140, 175, 210],
    "brokerage": [120, 150, 310, 460, 640],
    "residence": [520, 520, 520, 520, 520],
    "vacation":  [0, 0, 480, 480, 480],
    "vehicles":  [45, 45, 163, 163, 163],
    "personal":  [10, 10, 10, 105, 105],
    "llc":       [0, 0, 0, 150, 150],
}, index=years)

liabilities = pd.DataFrame({
    "mortgage_primary":  [310, 302, 294, 286, 277],
    "mortgage_vacation": [0, 0, 240, 234, 228],
    "auto_loan":         [12, 4, 0, 0, 0],
    "credit_cards":      [8, 9, 6, 7, 5],
}, index=years)

living = pd.Series([0, 96, 112, 118, 121], index=years)     # X_t
lawful = pd.Series([0, 158, 124, 128, 131], index=years)    # I_t

nw = assets.sum(axis=1) - liabilities.sum(axis=1)
d_nw = nw.diff()
u = d_nw + living - lawful

for y in years[1:]:
    print(f"{y}: NW={nw[y]:>5} dNW={d_nw[y]:>4.0f} X={living[y]:>4} I={lawful[y]:>4} U={u[y]:>5.0f}")
print(f"Cumulative unexplained funds, 2022 to 2025: {u.iloc[1:].sum():,.0f}")
```

**Output**



```
2022: NW=  502 dNW=  52 X=  96 I= 158 U=  -10
2023: NW= 1083 dNW= 581 X= 112 I= 124 U=  569
2024: NW= 1526 dNW= 443 X= 118 I= 128 U=  433
2025: NW= 1758 dNW= 232 X= 121 I= 131 U=  222
Cumulative unexplained funds, 2022 to 2025: 1,214
```

| Year | $\Delta NW$ | $X$ | $I$ | Unexplained ($U$) |
| --- | --- | --- | --- | --- |
| 2022 | 52 | 96 | 158 | (10) |
| 2023 | 581 | 112 | 124 | 569 |
| 2024 | 443 | 118 | 128 | 433 |
| 2025 | 232 | 121 | 131 | 222 |
| **Cumulative** | **1,308** | **447** | **541** | **1,214** |

The 2022 result is slightly negative, meaning identified lawful sources exceeded measured accumulation and spending. That is consistent with normal measurement noise or small unrecorded outflows in a year before the scheme began. Netting the negative year gives 1,214 for 2022 to 2025. Excluding it and measuring only the scheme period of 2023 to 2025 gives **1,224**. The netted figure is the more conservative presentation.

#### Step 4: Expenditures Method Cross-Check for 2023

| Applications of funds (2023) | Amount |
| --- | --- |
| Increase in cash | 48 |
| Brokerage additions | 160 |
| Vacation property purchase (at cost) | 480 |
| Luxury vehicle purchase | 118 |
| Reduction of liabilities (primary mortgage 8, auto loan 4, cards 3) | 15 |
| Living expenditures | 112 |
| **Total applications** | **933** |

| Sources of funds (2023) | Amount |
| --- | --- |
| New vacation mortgage | 240 |
| Lawful take-home pay | 124 |
| **Total identified sources** | **364** |
| **Unexplained (applications minus sources)** | **569** |

The result equals the net worth method figure for 2023, as expected when both rely on the same cost data. The presentation shows that 2023 purchases were financed mostly by funds with no identified lawful source.

#### Step 5: Gap Analysis Against Identified Diversions

| Year | Identified diverted payments ($D_t$) | Unexplained funds ($U_t$) | Difference ($D_t - U_t$) | Coverage ($U_t / D_t$) |
| --- | --- | --- | --- | --- |
| 2023 | 640 | 569 | 71 | 88.9% |
| 2024 | 460 | 433 | 27 | 94.1% |
| 2025 | 250 | 222 | 28 | 88.8% |
| **2023 to 2025** | **1,350** | **1,224** | **126** | **90.7%** |

Unexplained funds are close to, but below, the identified diversions each year. The remainder is consistent with unmeasured spending (cash, travel, tips and fees), unidentified holdings, or measurement error. The pattern is *consistent with* the diverted payments funding the accumulation. It is not independent proof that they did.

#### Step 6: Sensitivity Analysis (2023 to 2025 Unexplained Funds)

| Scenario | Adjustment | Resulting $U$ |
| --- | --- | --- |
| Base case | None | 1,224 |
| A. Living expenditures understated by 10% | +35.1 (10% of 351) | 1,259.1 |
| B. Undisclosed lawful income of 20 per year | −60 | 1,164 |
| C. Undisclosed lawful gift of 100 in 2024 | −100 | 1,124 |
| D. Opening cash hoard of 50 spent during the period | −50 | 1,174 |
| E. Combined subject-favorable (B + C + D) | −210 | 1,014 |

Even under the combined subject-favorable scenario, 1,014 of funds remains unexplained, which is about 75.1% of the identified diversions (1,014 / 1,350). Scenario A runs in the other direction, because understated expenditures increase unexplained funds.

#### Step 7: Valuation Basis Reconciliation at December 31, 2025

| Item | Cost | Fair value estimate | Difference |
| --- | --- | --- | --- |
| Cash and bank accounts | 210 | 210 | 0 |
| Brokerage | 640 | 735 | 95 |
| Primary residence | 520 | 690 | 170 |
| Vacation property | 480 | 560 | 80 |
| Vehicles | 163 | 104 | (59) |
| Jewelry and art | 105 | 148 | 43 |
| Harborline Ventures LLC | 150 | 150 (carried at cost, unvalued) | 0 |
| **Total assets** | **2,268** | **2,597** | **329** |
| Liabilities | 510 | 510 | 0 |
| **Net worth** | **1,758** | **2,087** | **329** |

Using fair values to measure the unexplained increase would add 329 of unrealized appreciation net of depreciation to apparent accumulation, which is why the reconstruction uses cost.

#### Step 8: Recovery Analysis

| Asset | Fair value | Encumbrance | Net equity | Tracing basis | Interim remedy and route |
| --- | --- | --- | --- | --- | --- |
| Vacation property | 560 | 228 | 332 | Closing statement shows 240 cash wired from the personal account that received transfers from the shell account | Lis pendens, constructive trust or equitable lien claim |
| Brokerage account | 735 | 0 | 735 | New cost-basis deposits of 490 since 2022; mixed with 150 of earlier lawful holdings, so the claim depends on the allocation rule | Account freeze, tracing into traced deposits and gains |
| Luxury vehicle (2023 purchase) | 92 | 0 | 92 | Purchase funded by a check from the personal account | Attachment or turnover |
| Art purchased in 2024 | 140 (appraised) | 0 | 140 | Dealer invoice and payment from the personal account | Attachment, storage and insurance preservation |
| Harborline Ventures LLC interest | Not yet valued | Unknown | Unknown | Capital contribution of 150 traced to the personal account | Valuation, charging order, discovery into the entity |
| **Identified equity (excluding LLC)** |  |  | **1,299** |  |  |

Identified net equity of 1,299 compares with 1,350 of diverted payments. This is **not** a recovery forecast, because the brokerage figure includes lawful prior holdings, the claim depends on the tracing rule selected, secured creditors and costs reduce realizable value, and the LLC is unvalued. The tracing analysis for the brokerage account would apply the allocation rules above and present the range.

#### Findings Statement (Report Style)

> **Finding 6 (Consistent with the evidence).** Between January 1, 2023 and December 31, 2025, the net worth reconstruction at cost shows unexplained funds of 1,224 (thousands of USD) after accounting for payroll records, a documented inheritance, and expenditures reconstructed from bank and card records (Exhibits 31 to 38). Identified diversions to Brightwater Facility Partners LLC totaled 1,350 for the same period (Exhibit 12). Transfers of funds from account ending 5532 to personal checking ending 8810, followed by payments for the vacation property, vehicle, art, and the Harborline capital contribution, are documented in Exhibits 41 to 49. This analysis does not establish intent, and the difference between diversions and unexplained funds may reflect unmeasured spending, unidentified assets, or measurement error.

#### Timeline

| Weeks | Activity |
| --- | --- |
| 1 | Mandate, counsel direction, preservation notices, freezing application |
| 2 to 4 | Subpoenas to banks, brokerage, title company, dealers; subject profile and entity map |
| 5 to 7 | Records validation, opening position, asset and liability schedules |
| 8 to 9 | Net worth, expenditures, and deposits analyses; direct tracing |
| 10 | Sensitivity analysis, valuation, recovery schedule |
| 11 to 12 | Report, counsel review, fact-check, delivery |

Durations vary with data availability, cross-border steps, and cooperation [Inference].

---

### Phase 8: Reporting and Recovery Support

#### Report Structure

| Section | Content |
| --- | --- |
| **Executive summary** | Mandate, methods, principal results, limitations, in one to two pages |
| **Scope and limitations** | Period, data sources, unavailable records, assumptions, uncooperative parties |
| **Methodology** | Methods used and why, valuation basis, treatment of mixing, standards followed |
| **Opening position** | Evidence and certainty supporting the beginning balance sheet |
| **Reconstruction results** | Net worth, expenditures, and deposits schedules, with source references |
| **Lawful sources and explanations tested** | Each claimed explanation and its evaluation |
| **Direct tracing results** | Funds-flow schedule, allocation rules and alternatives |
| **Sensitivity analysis** | Effect of key assumptions on the result |
| **Valuation and recoverability** | Fair value, encumbrances, tracing strength, remedies |
| **Conclusions** | What the evidence supports and what it does not |
| **Appendices** | Exhibit index, data lineage, hash log, glossary, qualifications |

#### Writing Standards

- State facts, methods, assumptions, and limitations separately. Reference an exhibit for each fact.
- Use language such as "consistent with" and "the records show" instead of conclusory statements such as "the subject stole." Leave legal characterizations to counsel.
- Present negative evidence and innocent explanations alongside incriminating evidence.
- Use summary schedules supported by underlying records that are available to the other side (see FRE 1006 for summaries of voluminous records in US federal courts).
- For litigation experts, comply with FRCP 26(a)(2)(B) and FRE 702, including a complete statement of opinions, their bases, the facts and data considered, and the reliability of the methods applied. Expect challenges on the opening position, valuation, classification of deposits, and the tracing rule.

---

### Common Pitfalls

| Pitfall | Consequence |
| --- | --- |
| Starting without an established opening position | Unreliable baseline; vulnerability to cash-hoard defense |
| Using fair market value in an unexplained-funds calculation | Overstated unexplained funds due to unrealized gains |
| Counting loan proceeds as income | Double counting, because liabilities are already in the balance sheet |
| Ignoring nominee and family-held assets | Understated accumulation and missed recovery targets |
| Treating timing coincidences as tracing links | Overreaching conclusions |
| Applying one tracing rule without showing alternatives | Credibility loss when the court chooses another rule |
| Not testing innocent explanations | Confirmation bias, easy impeachment |
| Reporting unexplained funds as proven proceeds | Mischaracterization of what the method shows |
| Overlooking encumbrances, exemptions, and competing claims | Overstated recoverable value |
| Failing to preserve evidence and chain of custody | Admissibility challenges |
| Using unlawful or pretextual means to obtain records | Exclusion of evidence and legal exposure |
| Ignoring cross-border timing and legal process | Missed freezing windows and unusable foreign evidence |

---

### Capstone Practicum Exercises

**Exercise 1: Opening Position and Method Selection.** Given partial records for a subject (mortgage application, two bank statement sets, and a card statement), decide which indirect method or combination applies, build the opening balance sheet with source references, and document unresolved uncertainties.

*Deliverable*: Method memorandum and opening net worth schedule.

**Exercise 2: Net Worth Reconstruction.** Using supplied year-end schedules, lawful income, and expenditure data, compute annual and cumulative unexplained funds, cross-check with the expenditures method, and produce a sensitivity table with at least five scenarios.

*Deliverable*: Spreadsheet or notebook, results table, interpretation.

**Exercise 3: Mixed-Funds Tracing.** For a provided account ledger with tainted and lawful deposits and withdrawals, compute the tainted balance under FIFO, LIBR, pro rata, and own-money-first rules, and write a summary for counsel on how each result changes the recovery position.

*Deliverable*: Allocation workpaper and counsel memorandum.

**Exercise 4: Structure and Nominee Analysis.** Using a corporate registry extract, property records, and bank signatory data, build an ownership and control map, identify nominee indicators, and apply the badges-of-fraud factors to three transfers.

*Deliverable*: Entity map, nominee indicator matrix, transfer assessment.

**Exercise 5: Valuation, Recovery, and Report.** Prepare a recoverability schedule for five asset types (fair value, liens, exemptions, tracing strength), then write a report section with findings language that distinguishes unexplained funds, traced proceeds, and recoverable value.

*Deliverable*: Recovery schedule and report section.

**Suggested evaluation rubric**

| Dimension | Weight |
| --- | --- |
| Legal scoping, evidence handling, and lawful collection | 15% |
| Opening position and data validation | 15% |
| Method selection and calculation accuracy | 20% |
| Direct tracing and treatment of mixed funds | 15% |
| Valuation, recoverability, and sensitivity analysis | 15% |
| Report quality, objectivity, and defensibility | 20% |

**Conclusion**

Asset tracing and net worth reconstruction combine two complementary disciplines. Direct tracing follows documented movements of value from source to destination. Indirect reconstruction shows when accumulation and spending exceed lawful explanation. Reliable work rests on an established opening position, consistent valuation (cost for unexplained funds, fair value net of encumbrances for recovery), explicit treatment of mixed funds with alternative rules shown, relentless testing of innocent explanations, and sensitivity analysis. The reports that hold up keep unexplained funds, traced proceeds, and recoverable value separate, state their limitations, and avoid conclusions about intent. Legal tests, tracing rules, privacy and banking secrecy laws, registry access, and enforcement remedies vary by jurisdiction and change over time, so confirm them with counsel and current authoritative sources before applying them to a live matter.

**Related Topics**

- Full cycle fraud investigation from allegation to report
- Lifestyle analysis and conflict-of-interest indicators
- Beneficial ownership transparency and offshore structure analysis
- Cryptocurrency forensics and blockchain analytics
- Money laundering typologies and suspicious activity analysis
- Fraudulent transfer, alter ego, and veil-piercing litigation support
- Divorce forensics and valuation of closely held businesses
- Cross-border asset recovery: MLATs, letters rogatory, freezing orders, and UNCAC
- Expert witness practice, Rule 702, and damages quantification
- Procure to pay forensic data analytics