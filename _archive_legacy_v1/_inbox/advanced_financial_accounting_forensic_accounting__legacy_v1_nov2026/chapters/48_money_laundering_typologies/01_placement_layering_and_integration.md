## Placement, Layering, and Integration


### Introduction and Scope

Money laundering is the process of disguising the criminal origin of proceeds so they can be used as if lawfully earned. The classical **three-stage model** divides the process into **placement** (introducing illicit funds into the financial system or economy), **layering** (separating the funds from their origin through transactions and structures) and **integration** (returning the funds as apparently legitimate wealth).

For forensic accountants the model is a practical organising framework. Each stage leaves different evidence in bank records, general ledgers, trade documents, corporate registries and blockchains, and each calls for different analytical techniques.

This reference covers:

- the legal anchors and the limits of the model
- the typologies of each stage and the tests that detect them
- the accounting footprints each stage leaves
- tracing rules for commingled funds
- a worked numerical example
- an engagement workflow, controls and common pitfalls

Statutes, thresholds and regulatory timelines differ by jurisdiction and change over time. This material is educational, not legal advice, and legal citations should be verified against current texts before reliance.

**Key Points**

- The three-stage model is descriptive, not a legal test. Stages overlap, repeat, and are sometimes skipped, for example when proceeds of fraud or cybercrime already sit in bank accounts.
- Placement is the stage most exposed to cash-based controls. Layering is the most analytically complex. Integration is the hardest to see because the funds look legitimate.
- Forensic work follows the stage. Placement calls for threshold, capacity and commingling tests. Layering calls for flow-of-funds, network and tracing analysis. Integration calls for net worth, source-of-wealth and valuation analysis.
- Double-entry records carry the footprints: inflated revenue, fictitious expenses, related-party loans and unexplained assets.
- Findings from analytics are indicators, not proof. Legal conclusions on knowledge, intent and criminality belong to the court.
- Suspicious-activity confidentiality and tipping-off prohibitions constrain how forensic accountants communicate during an engagement.

---

### Conceptual Foundation

#### Definition and Legal Anchors

International instruments define the core conduct:

- **UN Vienna Convention (1988)** and **Palermo Convention (2000)** require criminalising the conversion or transfer of proceeds, concealment or disguise of their nature, source, location or ownership, and acquisition, possession or use.
- **FATF Recommendation 3** requires a money laundering offence covering the widest range of predicate offences. Knowledge and intent may be inferred from objective factual circumstances. Self-laundering is criminalised where domestic principles allow.
- **FATF Recommendations 10, 20, 24 and 25** cover customer due diligence, suspicious transaction reporting, and beneficial ownership transparency for legal persons and arrangements.

The offence in law is therefore defined by conduct (conversion, concealment, acquisition) and mental element, not by the three stages themselves.

#### Stage Overview

| Attribute | Placement | Layering | Integration |
| --- | --- | --- | --- |
| Objective | Introduce illicit funds into the financial system or economy | Obscure origin and ownership through distance and complexity | Reintroduce funds as apparently legitimate wealth |
| Main risk to the launderer | Detection at the cash-to-financial-system boundary | Discovery through pattern, network and tracing analysis | Scrutiny of source of wealth and valuation |
| Typical instruments | Cash, money orders, prepaid cards, casino chips | Wires, shell-company accounts, trade documents, loans, digital assets | Property, luxury goods, equity, loans, dividends |
| Primary records | Deposit logs, cash reports, till rolls, casino and exchange records | Bank statements, payment messages, ledgers, trade documents, blockchain data | Land and company registries, valuations, tax returns, financial statements |
| Analytical emphasis | Threshold, capacity and commingling tests | Flow-of-funds, network and tracing analysis | Net worth, source-of-wealth and valuation tests |
| Typical accounting footprint | Inflated revenue, director-loan or suspense deposits | Fictitious expenses, intercompany balances | Related-party loans, asset acquisitions, unexplained equity |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 330" width="780" height="330" role="img">
<title>Three-Stage Money Laundering Model (svg_diagram)</title>
<rect x="0" y="0" width="780" height="330" fill="#ffffff" />
<text x="390" y="18" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#222222">Three-Stage Money Laundering Model (svg_diagram)</text>
<path d="M 400 68 C 400 28, 235 28, 235 66" fill="none" stroke="#7a5a00" stroke-width="1.5" stroke-dasharray="5,4" marker-end="url(#arrow1)" />
<text x="317" y="34" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#7a5a00">re-placement of funds</text>
<rect x="10" y="70" width="130" height="120" rx="8" fill="#f8d0d0" stroke="#b71c1c" stroke-width="2" />
<text x="75" y="100" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#7f0000">Illicit proceeds</text>
<text x="75" y="124" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">Cash, fraud, bribery,</text>
<text x="75" y="140" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">cyber theft, drugs</text>
<rect x="165" y="70" width="140" height="120" rx="8" fill="#fff3cd" stroke="#b8860b" stroke-width="2" />
<text x="235" y="100" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#7a5a00">1. Placement</text>
<text x="235" y="124" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">Enter the financial</text>
<text x="235" y="140" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">system or economy</text>
<rect x="330" y="70" width="140" height="120" rx="8" fill="#ffd9b3" stroke="#d9622b" stroke-width="2" />
<text x="400" y="100" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#8a3a0a">2. Layering</text>
<text x="400" y="124" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">Obscure origin and</text>
<text x="400" y="140" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">break the audit trail</text>
<rect x="495" y="70" width="140" height="120" rx="8" fill="#d6e9f8" stroke="#1565c0" stroke-width="2" />
<text x="565" y="100" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#0d47a1">3. Integration</text>
<text x="565" y="124" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">Reintroduce funds as</text>
<text x="565" y="140" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">legitimate wealth</text>
<rect x="660" y="70" width="110" height="120" rx="8" fill="#d9f2d9" stroke="#2e7d32" stroke-width="2" />
<text x="715" y="108" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#1b5e20">Apparently</text>
<text x="715" y="124" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#1b5e20">legitimate</text>
<text x="715" y="140" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#1b5e20">wealth</text>
<line x1="140" y1="130" x2="163" y2="130" stroke="#333333" stroke-width="2" marker-end="url(#arrow1)" />
<line x1="305" y1="130" x2="328" y2="130" stroke="#333333" stroke-width="2" marker-end="url(#arrow1)" />
<line x1="470" y1="130" x2="493" y2="130" stroke="#333333" stroke-width="2" marker-end="url(#arrow1)" />
<line x1="635" y1="130" x2="658" y2="130" stroke="#333333" stroke-width="2" marker-end="url(#arrow1)" />
<text x="235" y="215" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">Structuring, smurfing</text>
<text x="235" y="232" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">Cash-intensive fronts</text>
<text x="235" y="249" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">Casinos, exchangers</text>
<text x="235" y="266" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">Bulk cash smuggling</text>
<text x="400" y="215" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">Wire chains, shells</text>
<text x="400" y="232" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">False invoices, loans</text>
<text x="400" y="249" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">Trade mispricing</text>
<text x="400" y="266" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">Mixers, chain-hopping</text>
<text x="565" y="215" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">Real estate, luxury</text>
<text x="565" y="232" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">Loan-back schemes</text>
<text x="565" y="249" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">Business investment</text>
<text x="565" y="266" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">Fictitious fees</text>
<text x="390" y="310" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#333333">Stages overlap, repeat and are sometimes skipped</text>
</svg>

#### Limits of the Three-Stage Model

- **Non-linear in practice**: funds may cycle back to placement, be layered repeatedly, or be reinvested in further crime.
- **Stage skipping**: proceeds of fraud, corruption and cybercrime often arise in electronic form, so placement may be unnecessary and layering can begin immediately.
- **Overlap**: one transaction can serve several purposes. A cash purchase of property is both placement and integration.
- **Laundering as a service**: FATF's 2018 work on professional money laundering describes specialists, organisations and networks that launder for multiple criminal clients and may commingle their funds.
- **Legal elements differ from stages**: prosecutors must prove criminal property or proceeds, and knowledge or suspicion, regardless of which stage a transaction occupied.
- **Scale estimates**: a widely cited estimate puts annual global laundering at roughly 2 to 5 percent of world GDP [Unverified: methodologically uncertain].

```mermaid
flowchart LR
    P["Proceeds of crime"] --> PL["Placement"]
    P -->|"Already in banking system, e.g. fraud or cyber"| LA["Layering"]
    PL --> LA
    LA -->|"Further layering"| LA
    LA -->|"Re-placement into new channels"| PL
    LA --> IN["Integration"]
    IN --> W["Apparently legitimate wealth"]
    IN -->|"Reinvestment or re-use in crime"| P
```

---

### Legal and Regulatory Framework

| Jurisdiction | Core offence and instruments | Reporting and thresholds (illustrative) | Notes for forensic work |
| --- | --- | --- | --- |
| International | UN Vienna (1988), Palermo (2000) and UNCAC (2003) Conventions; FATF Recommendations (R3 offence, R10 CDD, R20 STR, R24/25 beneficial ownership) | FATF sets standards, not fixed thresholds | Knowledge may be inferred from objective circumstances |
| United States | 18 U.S.C. §1956 (laundering of monetary instruments), §1957 (transactions over USD 10,000 in criminally derived property), 31 U.S.C. §5324 (structuring); Bank Secrecy Act | Currency Transaction Report for cash over USD 10,000 per business day (aggregated); bank SARs generally from USD 5,000 where suspicious; Form 8300 for business cash receipts over USD 10,000 | Structuring is an offence even where the funds are lawful. Beneficial-ownership reporting under the Corporate Transparency Act has been narrowed [Unverified: confirm current status] |
| United Kingdom | Proceeds of Crime Act 2002 ss327-329 (concealing, arrangements, acquisition, use and possession), s330 (failure to disclose, regulated sector); Money Laundering Regulations 2017; Criminal Finances Act 2017 (unexplained wealth orders) | Suspicious activity reports to the NCA; no fixed SAR threshold | All-crimes approach; tipping-off offences |
| European Union | Directive (EU) 2015/849 as amended; Directive (EU) 2018/1673 (criminal-law harmonisation); Regulation (EU) 2024/1624 (AMLR, applicable from 10 July 2027); AMLA (Regulation (EU) 2024/1620) | Suspicious transaction reports to national FIUs; cash payment cap of EUR 10,000 under the AMLR | Criminal liability of legal persons |
| Philippines | Anti-Money Laundering Act (RA 9160) as amended by RA 9194, 10167, 10365, 10927 and 11521 | Covered transactions: cash or equivalent exceeding PHP 500,000 within one banking day; suspicious transaction reports regardless of amount; higher cash threshold for casinos (PHP 5,000,000 under RA 10927) | AMLC is the FIU and supervisory authority. Coverage extended to casinos (2017), real estate developers and brokers, and offshore gaming operators (2021) |

Professional context for accountants:

- **FATF R22/R23** extend due diligence and reporting duties to accountants and other designated non-financial businesses and professions when they perform specified activities, such as managing client money, forming or operating legal persons, and real estate transactions. National coverage varies, so verify it locally.
- **IESBA Code Section 260/360** (responding to non-compliance with laws and regulations) and **ISA 250 (Revised)** and **ISA 240** frame responsibilities in audit and professional-accountant contexts.
- **Tipping-off and SAR confidentiality** rules apply (for example, 31 U.S.C. §5318(g)(2) in the US and POCA s333A in the UK). Forensic teams should take legal advice before communicating suspicions to the client or the subject.

---

### Stage 1: Placement

#### Definition and Objectives

Placement is the initial introduction of illicit funds, most often cash, into the financial system, a business or the retail economy. The launderer's problems are bulk, anonymity and cash-reporting controls. The objectives are to convert physical cash into bank balances, instruments or assets, to avoid reports triggered by thresholds, and to create a plausible explanation for the funds.

#### Placement Typologies

| Typology | Mechanism | Typical red flags | Forensic procedures |
| --- | --- | --- | --- |
| Structuring (smurfing) | Splitting cash into amounts below reporting thresholds across days, branches, accounts or depositors | Repeated deposits just below threshold; many depositors to one account; same-day multi-branch deposits | Aggregate by account, beneficial owner and day; threshold-proximity analysis; branch and teller logs |
| Cash-intensive front or commingling business | Illicit cash blended with genuine takings (car washes, restaurants, laundromats, parking, vending) | Deposits above physical capacity; margins out of line with peers; unusually high cash ratio | Capacity analysis; inputs-to-revenue tests; till-roll and POS reconciliation; bank deposits method |
| Bulk cash smuggling and couriers | Physical movement of currency across borders | Declarations inconsistent with business; large foreign-currency purchases | Customs declarations, travel records, exchange logs |
| Casinos and gaming | Cash buys chips, minimal play, cash-out as cheque or transfer; online gaming accounts | Low play relative to buy-in; chip transfers between players | Player-rating data, cage records, win/loss versus buy-in |
| Currency exchange and money service businesses | Conversion into other currencies, money orders or remittances | Frequent exchanges just under thresholds; structured money-order purchases | MSB logs, KYC files, remittance counterparties |
| Stored-value, prepaid and crypto ATMs | Cash converted to portable value or virtual assets | Many card purchases; ATM-to-wallet flows to fresh wallets | Issuer and operator data; wallet clustering |
| High-value cash purchases | Real estate, vehicles, jewellery, precious metals, art | Cash buyers with undocumented means; no mortgage | Registry searches, dealer records, closing funds flow |
| Mule and funnel accounts | Many depositors in different geographies feed a few accounts, then rapid withdrawal | Deposits in many cities followed by quick cash-out | Account-network mapping; geographic analysis |
| Cuckoo smurfing | Launderer's agents deposit cash into an unwitting customer's account against an expected overseas remittance | Unexpected third-party cash deposits matching a remittance | Correlate remittance advice with deposit depositor identity |
| Insurance and investment products | Single-premium policies or investments followed by early surrender | Large premiums paid in cash; early cancellations | Policy files, surrender values, premium source |

#### Quantitative and Accounting Tests

**Threshold proximity share.** For deposits $d_i$ over a period, threshold $T$ and proximity factor $\alpha$ (commonly 0.9):

$$S_\alpha = \frac{\#\{d_i : \alpha T \le d_i < T\}}{n}$$

A high $S_\alpha$ across an account, depositor or related group is a structuring indicator. Always aggregate across accounts, branches and related persons before testing.

**Capacity plausibility.** For a physical business with $N$ service stations, throughput $q$ per station-hour, $h$ operating hours per day, average ticket $P$ and $D$ operating days:

$$R_{max} = N \cdot q \cdot h \cdot P \cdot D, \qquad CPR = \frac{R_{dep}}{R_{max}}$$

$CPR > 1$ means deposited receipts exceed the physical ceiling. A conservative minimum for commingled cash is:

$$L_{min} = \max\left(0,\; R_{dep} - R_{max}\right)$$

Because $R_{max}$ assumes perfect utilisation, $L_{min}$ understates the likely amount.

**Benford's Law screening.** The expected first-digit frequency is:

$$P(d) = \log_{10}\left(1 + \frac{1}{d}\right), \qquad \chi^2 = \sum_{d=1}^{9} \frac{(O_d - E_d)^2}{E_d}$$

Expected frequencies run from 30.1% for digit 1 to 4.6% for digit 9, and the 5% critical value for 8 degrees of freedom is about 15.51. Deposits clustered below a threshold produce excess leading 9s and 8s. Benford testing is a screening aid only. It is unreliable for small samples and for amounts bounded by thresholds or fixed prices.

**Bank deposits method (indirect proof of income).** For a period:

$$I_{receipts} = D_{total} - D_{non\text{-}income} + E_{cash} + \Delta C$$

Here $D_{total}$ is all deposits, $D_{non\text{-}income}$ is transfers between own accounts, loan proceeds and refunds, $E_{cash}$ is cash expenditures not deposited, and $\Delta C$ is the change in cash on hand. Unreported income is $I_{receipts}$ minus reported income, subject to deductible expense adjustments.

#### Placement Forensic Workflow

1. Obtain account opening files, signatories, and beneficial owner data for the business and related persons.
2. Aggregate deposits by day, branch, account and related party. Build the distribution of amounts and flag threshold clustering.
3. Compare revenue to capacity, inputs (utilities, supplies, payroll, rent) and peer benchmarks.
4. Reconcile the point-of-sale or till data to deposits, and identify non-sales cash deposits recorded as revenue.
5. Test for third-party depositors, geographic dispersion and withdrawals that closely follow deposits.

---

### Stage 2: Layering

#### Definition and Objectives

Layering separates funds from their origin through a sequence of transactions, entities and jurisdictions. The aims are to break the audit trail, create plausible commercial explanations, exploit jurisdictional and information gaps, and exhaust or frustrate investigators. The stage is often the most documentary, so it is where forensic accountants frequently find the strongest evidence.

#### Layering Typologies

| Typology | Mechanism | Typical red flags | Forensic procedures |
| --- | --- | --- | --- |
| Wire chains and pass-through accounts | Rapid movement of funds through sequences of accounts, often across borders | Funds out within days of receipt; round amounts; no business purpose | Pass-through ratio, dwell time, flow-of-funds reconstruction |
| Shell and nominee structures | Companies without operations; nominee directors and shareholders; trusts; layered ownership across jurisdictions | Shared addresses or formation agents; no employees; mismatched activity and size | Registry and beneficial-ownership research; entity resolution; look-through analysis |
| Round-tripping and loan-back | Funds sent offshore and returned as loans, investments or sales revenue | Loans from related offshore entities; no interest or repayment schedule | Trace funds in and out; test loan terms against arm's-length benchmarks |
| Fictitious invoicing and services | Payments for consulting, marketing or goods with no or minimal delivery | New vendors, vague descriptions, round sums, no deliverables | Vendor master analytics; three-way match testing; deliverable verification |
| Intercompany manipulation and transfer pricing | Management fees, royalties and intercompany loans shifting value | Charges not matching services; circular balances; unusual netting | Intercompany reconciliation; comparable-price and cost-allocation analysis |
| Trade-based money laundering | Mispricing, multiple invoicing, phantom shipments or misdescribed goods | Unit prices outside market range; shipping and documentation inconsistencies | Unit-price benchmarking; customs and shipping data; delivery evidence |
| Informal value transfer systems | Hawala-type networks settle through offsetting balances and trade | Unexplained settlements; payments to unrelated traders | Counterparty analysis; ledgers of operators; settlement-pattern review |
| Securities, insurance and derivatives | Mirror trades, offsetting positions, policy surrender | Trades with no economic substance; paired buy-sell in related markets | Trade-record matching; beneficial ownership of counterparties |
| Digital assets | Mixers, chain-hopping across assets and chains, peel chains, privacy coins, cross-chain bridges, NFT wash trading | Fresh wallets, rapid conversions, interaction with high-risk services | Blockchain analytics, wallet clustering, exchange records, travel-rule data |
| Professional money laundering | Specialists and networks run structures, invoices and accounts for multiple clients | Repeated use of the same intermediaries across unrelated clients | Intermediary network analysis; common-agent identification |

#### Accounting Footprints by Stage

| Stage | Activity | Typical entries | Forensic signal |
| --- | --- | --- | --- |
| Placement | Illicit cash recorded as sales | Dr Cash/Bank; Cr Sales revenue | Revenue beyond capacity; no matching purchases or inputs |
| Placement | Cash injected as a director loan | Dr Bank; Cr Director loan | Cash "loans" with undocumented source |
| Layering | Payment on a fictitious invoice (payer) | Dr Consulting or purchases expense; Cr Bank | New vendor, round amounts, no deliverable |
| Layering | Receipt and onward transfer (intermediary) | Dr Bank; Cr Service revenue, then Dr Cost or loan receivable; Cr Bank | Thin margin; revenue and outflow within days |
| Layering | Intercompany loans and netting | Dr Intercompany receivable; Cr Bank | Circular balances; no interest; no repayment |
| Integration | Loan-back from offshore entity | Dr Bank; Cr Related-party loan payable | Nil interest; no repayment schedule; unverified lender |
| Integration | Asset purchase | Dr Property or investment; Cr Bank, mortgage or loan | Price versus valuation; nominee ownership |
| Integration | Dividends or fees to launderer | Dr Retained earnings or expense; Cr Bank | Dividends exceeding profit or distributable reserves |

#### Layering Analytics

**Pass-through ratio.** For account or entity $a$ and window $k$ days:

$$PTR_a(k) = \frac{\text{outflows from } a \text{ within } k \text{ days of receipt}}{\text{inflows to } a}$$

Values near 1 with short **dwell time** $\tau_a$ (median days between receipt and onward transfer) indicate pass-through behaviour. Legitimate intermediaries such as payment processors also score high, so apply business-context filters.

**Layering leakage.** Intermediaries typically retain a fee or spread:

$$\lambda = \frac{\text{fees and costs retained by intermediaries}}{\text{funds moved}}$$

Typology studies report widely varying commission levels [Unverified]. A consistent, small $\lambda$ on large flows through unrelated parties is itself an indicator.

**Network measures.** Represent accounts, entities, persons and addresses as nodes and payments as directed edges, then compute:

- **Fan-in and fan-out** degree to spot funnel and distribution patterns.
- **Cycles** (strongly connected components) to detect circular flows.
- **Betweenness centrality**, which highlights intermediaries lying on many paths:

$$C_B(v) = \sum_{s \ne v \ne t} \frac{\sigma_{st}(v)}{\sigma_{st}}$$

where $\sigma_{st}$ is the number of shortest paths from $s$ to $t$ and $\sigma_{st}(v)$ is the number passing through $v$.

**Entity resolution.** Link nodes by shared addresses, telephone numbers, email domains, device or IP identifiers, directors, formation agents, signatories and bank account numbers.

**Trade price screening.** For quantity $Q$, invoiced unit price $P_{inv}$ and reference price $P_{ref}$:

$$PV = \frac{P_{inv} - P_{ref}}{P_{ref}}, \qquad VT = Q \cdot \left(P_{inv} - P_{ref}\right)$$

Using a payer-to-payee sign convention, $VT > 0$ means value shifted from the paying party to the receiving party (over-invoicing), and $VT < 0$ means the reverse (under-invoicing). Reference prices should come from comparable transactions (same commodity code, route, terms and period). Flag prices outside Tukey fences $[Q_1 - 1.5\,IQR,\; Q_3 + 1.5\,IQR]$ of the reference distribution. A price outlier is an indicator, not proof, because quality, branding, terms and shipping can explain variances.

#### Tracing Commingled Funds

Once illicit funds are mixed with clean funds in one account, the analyst must decide which withdrawals and remaining balances carry the taint. Courts and tribunals apply different rules, and the choice is a legal question. Present results under each plausible rule.

| Rule | Principle | Notes |
| --- | --- | --- |
| FIFO ("Clayton's Case") | Earliest deposits are treated as withdrawn first | Displaceable where unfair or impractical; rejected in some commingling contexts |
| LIFO | Latest deposits treated as withdrawn first | Rarely adopted as a default |
| Pro rata (proportionate) | Withdrawals and balances reflect each contributor's share | Applied between innocent contributors in appropriate cases (for example Barlow Clowes v Vaughan; Foskett v McKeown on proportionate shares) |
| Lowest intermediate balance rule (LIBR) | Tainted funds traceable only up to the lowest balance after the tainted deposit | Common in civil tracing; later clean deposits do not dilute the traced amount |

In England, the wrongdoer is presumed to spend their own money first (Re Hallett's Estate), and the victim may elect to claim assets bought with their money (Re Oatway). In some US money-laundering prosecutions, courts have treated a withdrawal exceeding the clean balance as necessarily including proceeds [circuit-dependent].

**Example: one account, four rules**

Day 1: tainted deposit of 100,000. Day 2: clean deposit of 100,000 (balance 200,000). Day 3: withdrawal of 150,000 (balance 50,000). Day 4: clean deposit of 100,000 (balance 150,000).

| Rule | Tainted funds withdrawn on Day 3 | Tainted funds remaining after Day 4 |
| --- | --- | --- |
| FIFO | 100,000 | 0 |
| LIFO | 50,000 | 50,000 |
| Pro rata | 75,000 | 25,000 |
| LIBR | 50,000 | 50,000 |

The remaining tainted balance ranges from 0 to 50,000 depending on the rule. That is why the rule must be stated explicitly in any expert report.

---

### Stage 3: Integration

#### Definition and Objectives

Integration returns laundered funds to the launderer in a form that appears legitimate: property, businesses, investments, loans, dividends, salary or capital gains. The funds have usually passed through several layers, so detection relies on source-of-wealth analysis, valuation tests and beneficial-ownership look-through rather than on transaction timing.

#### Integration Typologies

| Typology | Mechanism | Typical red flags | Forensic procedures |
| --- | --- | --- | --- |
| Real estate | Cash or shell-funded purchases; undervalued purchase then resale; early mortgage repayment | Buyer without documented means; price inconsistent with valuation; nominee or corporate buyer | Registry and closing-statement review; independent valuation; source-of-funds tracing |
| Luxury goods and art | Purchase and resale of high-value, portable or subjectively valued items | Cash purchases; round-trip sales between related parties; unsupported valuations | Dealer and auction records; provenance and valuation review |
| Business investment | Acquiring or capitalising operating or failing businesses | Capital contributions of unclear source; sudden profit improvement | Review of share-capital movements; funds flow behind the acquisition |
| Loan-back | Launderer borrows from a shell they control, so the funds return as debt | Nil or low interest; no repayment schedule; offshore lender with unknown owner | Test loan terms against arm's-length benchmarks; beneficial-ownership look-through |
| Fictitious income | Fake consulting fees, dividends, royalties or salary | Income inconsistent with role or profits; dividends exceeding distributable reserves | Compare to profit, reserves and market pay; verify services |
| Gains from gambling or securities | Winning tickets, wagers or trades presented as source of wealth | Frequent wins; ticket purchases from winners | Operator records; trading statements; funds-in versus funds-out |
| Insurance and annuities | Policy surrender or claims as a clean source | Early surrender of premium-paid policies | Premium source and surrender records |
| Sport, entertainment and philanthropy | Investment in clubs, events or charities | Funding without commercial logic; opaque donors | Funding-source and governance review |
| Residency or citizenship by investment | Qualifying investments funded by undisclosed sources | Limited source-of-wealth documentation | Source-of-wealth substantiation; programme records |
| Crypto off-ramp | Conversion of layered digital assets into fiat via exchanges or OTC desks | Large conversions from newly seen wallets; use of intermediaries | Exchange KYC records; wallet attribution; bank inflow matching |

#### Integration Tests

**Net worth method.** Over a period, unexplained income is:

$$U = \left(NW_{close} - NW_{open}\right) + E_{personal} - I_{legit}$$

Here $NW = A - L$ at fair value, $E_{personal}$ is personal expenditure, and $I_{legit}$ is documented legitimate after-tax income. The method is long recognised in US tax and criminal practice (for example *Holland v. United States*, 1954). It requires an opening net worth that is credible and a thorough search for other sources, because unrecorded cash hoards or gifts are the usual defences.

**Look-through ownership.** If a lender, investor or seller is beneficially owned by the subject, a loan-back is effectively a liability owed to oneself. The net worth schedule should then be restated on a consolidated basis. The consolidated result increases unexplained wealth by the loan-back amount plus any cash remaining in the lender.

**Peer-relative financial statement tests.** For a ratio $x$ such as gross margin or cash-to-revenue:

$$z = \frac{x - \mu_{peer}}{\sigma_{peer}}$$

Large positive or negative $z$-values are screening signals. Other indicators include sudden growth in non-operating assets, spikes in other income, large shareholder loans with no terms, goodwill on distressed acquisitions, and related-party sales at unusual prices.

**Lifestyle and valuation analysis.** Compare asset purchase prices to independent valuations, compare declared income and tax returns to spending, and document discrepancies with dates and sources.

**Recovery and enforcement tools (overview).** Examples include unexplained wealth orders in the UK under the Criminal Finances Act 2017, civil forfeiture in the US, and freeze orders and civil forfeiture procedures under the Philippine AMLA through the AMLC and the courts [procedures change; verify current rules]. Forensic accountants support these processes through tracing and valuation evidence.

---

### Cross-Stage Analytics

**Integrated flow-of-funds schedule.** Reconstruct a source-and-application-of-funds statement for the subject and related entities, then map each flow to its stage. Reconcile totals to bank, ledger, registry and tax data, and report unreconciled amounts openly.

**Composite risk scoring.** A transparent score combines indicators:

$$RS_e = \sum_{k} w_k \, f_{k,e}$$

where $f_{k,e}$ is the value of indicator $k$ for entity $e$ (for example $S_\alpha$, $CPR$, $PTR$, price variance, peer $z$-score) and $w_k$ is a weight calibrated from typologies. Weights are judgement-based unless calibrated on labelled cases. Regulators and courts expect explainability.

**Machine learning.** Unsupervised methods (isolation forests, clustering, graph embeddings) and supervised models can prioritise cases. Limits include scarce confirmed labels, concept drift as typologies change, and high false-positive rates in rule-based monitoring [Unverified: specific percentages vary by institution and source]. Models support triage and do not establish criminality.

**Indicators by data source**

| Data source | Key indicators |
| --- | --- |
| Bank statements | Threshold clustering; rapid in-out flows; third-party cash deposits; round amounts |
| General ledger and sub-ledgers | Revenue beyond capacity; new vendors with generic descriptions; suspense, director-loan and intercompany anomalies |
| Vendor and customer master | Shared bank accounts or addresses; PO box addresses; recently formed counterparties |
| Trade documents | Unit-price outliers; mismatched descriptions, weights and shipping routes; missing delivery evidence |
| Corporate registries | Nominee directors; shared formation agents; recent dissolutions and re-formations |
| Blockchain data | Fresh wallets; mixer or high-risk service exposure; chain-hopping patterns |
| Tax and financial statements | Margins far from peers; dividends above reserves; unexplained capital contributions |

---

### Worked Example

**Example**

Harbourview Car Wash LLC (hypothetical) is owned by R. Vale and operates two bays, 12 hours a day, 30 days a month. The forensic accountant assumes capacity of 4 vehicles per bay per hour and an average ticket of USD 12. The bank's cash-reporting threshold is USD 10,000. All amounts are in USD.

#### Facts for the sample month

- Ten cash deposits were made at several branches over 12 days: 9,500; 9,200; 9,800; 9,400; 9,900; 9,600; 9,300; 9,700; 9,100; 9,450.
- Within three days, Harbourview wired 45,000 to Pinecrest Consulting LLC (invoice: marketing consulting, no deliverables identified) and 40,000 to Orchid Trading Ltd (invoice: 800 units of detailing chemicals at 50 per unit; comparable market price 12.50 per unit).
- Pinecrest kept 3,000 and forwarded 42,000 to Lantern Holdings (offshore). Orchid paid a supplier 10,000 for goods, kept 2,000, and forwarded 28,000 to Lantern Holdings.
- Lantern's beneficial owner is unresolved. It has a nominee director and a formation-agent address shared with Pinecrest.
- Over the year, Lantern advanced Vale 150,000 as a loan with no interest and no repayment schedule. Vale bought a property for 700,000, funded by a 250,000 mortgage, the 150,000 Lantern loan, and 300,000 of own funds with undocumented source.
- Vale's declared legitimate after-tax income was 110,000, personal expenditure was 96,000, and net worth schedules are below.

| Item | Opening | Closing |
| --- | --- | --- |
| Real property | 0 | 700,000 |
| Vehicles | 60,000 | 120,000 |
| Cash | 40,000 | 80,000 |
| Business equity | 80,000 | 250,000 |
| **Total assets** | **180,000** | **1,150,000** |
| Mortgage | 0 | 250,000 |
| Lantern loan | 0 | 150,000 |
| Other liabilities | 60,000 | 0 |
| **Total liabilities** | **60,000** | **400,000** |

```python
THRESHOLD = 10_000
deposits = [9500, 9200, 9800, 9400, 9900, 9600, 9300, 9700, 9100, 9450]

# Placement: threshold proximity
alpha = 0.9
near = [d for d in deposits if alpha * THRESHOLD <= d < THRESHOLD]
print("Deposits just below threshold:", len(near), "of", len(deposits))
total = sum(deposits)
print("Total deposited:", total)
print("Mean deposit:", total / len(deposits))

# Placement: capacity plausibility
bays, per_bay_per_hour, hours, price, days = 2, 4, 12, 12, 30
ceiling = bays * per_bay_per_hour * hours * price * days
print("Capacity ceiling:", ceiling)
print("Deposits / ceiling:", round(total / ceiling, 3))
print("Excess over ceiling:", total - ceiling)

# Layering: pass-through ratios
flows = {"Harbourview": (94950, 85000), "Pinecrest": (45000, 42000), "Orchid": (40000, 28000)}
for name, (inflow, onward) in flows.items():
    print(name, "pass-through:", round(onward / inflow, 3))

# Layering: price variance and value transfer (Orchid invoice)
qty, invoiced, reference = 800, 50.0, 12.5
print("Price variance:", (invoiced - reference) / reference)
print("Value transfer:", (invoiced - reference) * qty)

# Integration: net worth method
open_nw = 180_000 - 60_000
close_nw = 1_150_000 - 400_000
unexplained = (close_nw - open_nw) + 96_000 - 110_000
print("Change in net worth:", close_nw - open_nw)
print("Unexplained income:", unexplained)
```

**Output**



```
Deposits just below threshold: 10 of 10
Total deposited: 94950
Mean deposit: 9495.0
Capacity ceiling: 34560
Deposits / ceiling: 2.747
Excess over ceiling: 60390
Harbourview pass-through: 0.895
Pinecrest pass-through: 0.933
Orchid pass-through: 0.7
Price variance: 3.0
Value transfer: 30000.0
Change in net worth: 630000
Unexplained income: 616000
```

```mermaid
flowchart TD
    A["Harbourview Car Wash: 10 structured cash deposits totalling 94950"] --> B["Pinecrest Consulting LLC: 45000 received, 42000 forwarded"]
    A --> C["Orchid Trading Ltd: 40000 received, 28000 forwarded"]
    B --> D["Lantern Holdings offshore: 70000 received"]
    C --> D
    D --> E["Loan-back to R. Vale: 150000 cumulative over the year"]
    E --> F["Property purchase: 700000"]
    G["Mortgage: 250000"] --> F
    H["Own funds, source undocumented: 300000"] --> F
```

#### Interpretation by stage

**Placement.** All 10 deposits fall in the 9,000 to 9,999 band (a proximity share of 100%). Deposits are 2.747 times the capacity ceiling, and the excess of 60,390 is a conservative minimum of commingled cash for the month. The pattern is consistent with structuring into a front business.

**Layering.** 89.5% of the month's deposits moved onward within three days. Pinecrest passed through 93.3% and Orchid 70.0%, with Orchid's remainder explained by 10,000 of real goods cost. The Orchid invoice price is 300% above the comparable price, a value transfer of 30,000 if the goods were genuinely delivered. Intermediary fees were 5,000, about 5.9% of the 85,000 moved. Both intermediaries' funds converged on the same offshore entity.

**Integration.** The loan-back has no interest or repayment terms, and its lender's ownership is unresolved. Change in net worth is 630,000, so unexplained income is 616,000.

#### Cross-check and reconciliation

| Measure | Amount |
| --- | --- |
| Excess over capacity, sample month | 60,390 |
| Assumed months with a similar pattern | 8 [assumption] |
| Implied commingled illicit cash | 483,120 |
| Unexplained income (net worth method) | 616,000 |
| Unreconciled difference | 132,880 |

The 132,880 difference is not an error to be forced to zero. It indicates additional sources or accounts, months not sampled, or differences between the two methods that require further investigation. If Lantern is shown to be beneficially owned by Vale, the net worth schedule must be restated on a look-through basis, which would increase unexplained wealth by the 150,000 loan-back plus any cash remaining in Lantern.

**Conclusion**

The analysis supports indicators of structuring, pass-through layering with a priced-up trade invoice, and loan-back integration, quantified at a minimum of 60,390 of commingled cash in the sample month and 616,000 of unexplained income for the year. These are analytical findings and assumptions for counsel and the court to evaluate, not conclusions on knowledge, intent or criminality.

---

### Forensic Engagement Workflow

1. **Scope and legal framing**: confirm the jurisdiction, the predicate or civil claim, the period, privilege arrangements, and SAR and tipping-off constraints.
2. **Evidence preservation**: image accounting systems and email, secure bank and registry records, and document chain of custody.
3. **Entity and ownership mapping**: identify subjects, related parties, beneficial owners and nominee arrangements.
4. **Stage-specific analytics**: apply placement (threshold, capacity, deposits), layering (flow-of-funds, network, tracing) and integration (net worth, valuation, look-through) tests.
5. **Tracing under alternative rules**: report results under FIFO, pro rata and LIBR where commingling exists.
6. **Quantification**: state minimum, central and maximum estimates, with assumptions and sensitivities.
7. **Alternative explanations**: test legitimate explanations such as seasonality, gifts, inheritance, genuine trade and different cash practices.
8. **Reporting**: distinguish facts, estimates, assumptions and opinions, and restrict legal conclusions to counsel and the court.

**Expert and evidence standards.** Reports should meet the applicable expert-evidence regime, for example CPR Part 35 in England and Wales, Federal Rule of Evidence 702 and the Daubert standard in the US, and professional standards such as the AICPA's SSFS No. 1 for forensic services. Respect privilege and data-protection restrictions when handling email, personal and customer data.

---

### Controls and Countermeasures

| Control | Purpose | Stage most addressed |
| --- | --- | --- |
| Customer due diligence and enhanced due diligence | Establish identity, ownership, purpose and expected activity | All |
| Beneficial ownership verification | Pierce nominee and shell structures | Layering, integration |
| Cash-aggregation and structuring monitoring | Detect threshold avoidance across accounts and related parties | Placement |
| Transaction monitoring and network analytics | Detect pass-through, circular and funnel flows | Layering |
| Trade-finance and price screening | Detect mispricing and phantom shipments | Layering |
| Source-of-funds and source-of-wealth verification | Challenge plausibility of wealth and funding | Integration |
| Travel rule and virtual-asset service provider controls (FATF R15/R16) | Transparency of virtual-asset and wire transfers | Layering |
| Suspicious activity reporting and escalation | Notify the FIU and preserve evidence | All |
| Independent testing and governance | Verify effectiveness of the programme | All |

---

### Common Pitfalls

- Treating the three stages as a rigid sequence or as a legal test.
- Testing deposits per account without aggregating across related accounts, branches and persons.
- Treating a pass-through ratio, Benford deviation or price outlier as proof rather than an indicator.
- Using a single tracing rule without stating it, or without presenting alternative results.
- Ignoring legitimate explanations such as seasonality, genuine suppliers, gifts, inheritance and cash-heavy business norms.
- Using unreliable opening net worth or ignoring other cash and asset holdings in net worth analysis.
- Failing to restate on a look-through basis when the lender, investor or seller is beneficially owned by the subject.
- Using unsuitable comparators for price and margin benchmarks.
- Tipping off a subject or breaching privilege and data-protection rules during an engagement.
- Presenting legal conclusions on knowledge or criminality as expert findings.

**Conclusion**

Placement, layering and integration give forensic accountants a structured way to follow illicit value from its entry point to its apparently legitimate use. Placement is tested with threshold, capacity and commingling analysis. Layering is tested with flow-of-funds, network, price and tracing analysis. Integration is tested with net worth, valuation and look-through ownership analysis. Reliable work depends on consistent definitions, transparent assumptions, alternative tracing rules, stated limitations, and a clear separation between analytical findings and legal conclusions.

**Related Topics**

- Trade-based money laundering and customs-data analytics
- Shell companies, nominee structures and beneficial ownership investigation
- Virtual asset laundering and blockchain tracing
- Net worth, bank deposits and expenditure methods of indirect proof
- Asset tracing, freezing and civil forfeiture mechanics
- Customer due diligence, suspicious transaction reporting and tipping-off rules
- Transaction monitoring, network analytics and model validation
- Professional money laundering networks and informal value transfer systems
- Expert witness reporting in financial crime litigation