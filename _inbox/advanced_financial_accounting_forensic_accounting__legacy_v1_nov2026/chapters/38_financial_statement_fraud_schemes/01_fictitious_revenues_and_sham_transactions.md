## Fictitious Revenues and Sham Transactions


### Scope and Definitions

**Fictitious revenue** is revenue recorded for sales that never occurred, were never delivered, were made to nonexistent or non-arm's-length counterparties, or lack the economic substance and enforceable rights required for recognition. **Sham transactions** are arrangements with a documentary form (contracts, invoices, shipping papers, payments) that has no genuine commercial purpose beyond creating the appearance of revenue, cash, or growth.

Three related but distinct categories should be separated:

| Category | Core feature | Example |
| --- | --- | --- |
| **Fictitious revenue** | The sale did not happen, or the customer, product, or delivery is invented | Invoices to a shell customer for goods never shipped |
| **Sham or round-trip transactions** | A real-looking exchange exists, but cash, goods, or obligations circulate back to the reporting entity or its affiliates, so there is no real economic transfer | Company lends money to an intermediary that "buys" the company's products with the same funds |
| **Premature or improper recognition (timing fraud)** | A real sale is recorded in the wrong period or without satisfying recognition criteria | Bill-and-hold without a substantive customer request, holding the books open past period end |

In the Association of Certified Fraud Examiners (ACFE) taxonomy, fictitious revenues sit under financial statement fraud, in the overstatement branch next to timing differences, concealed liabilities, improper asset valuation, and improper disclosures.

**Key Points**

- Revenue is the most frequently manipulated line in fraudulent financial reporting. Studies by the Committee of Sponsoring Organizations of the Treadway Commission (COSO) of SEC enforcement releases found that more than half of the fraud cases involved improper revenue recognition [Inference: the exact percentage varies by study period and sample].
- Auditing standards treat revenue as a presumed fraud risk (for example, ISA 240 and PCAOB AS 2110), so auditors must either address it or document why the presumption does not apply to a particular type of revenue.
- Fictitious revenue creates a visible accounting footprint: receivables grow faster than sales, cash flow from operations lags net income, and collections are weak, late, or oddly sourced. Fraudsters therefore try to conceal the footprint with fake cash receipts, round-tripped funds, side agreements, or aggressive aging manipulation.
- Fictitious revenue typically cannot be hidden permanently, because uncollected receivables accumulate and the scheme must grow each period (the "treadmill effect," quantified below).
- Forensic work follows the transaction chain from customer master data to cash, and tests whether each link has independent, third-party evidence.
- Standards, thresholds, and enforcement policies change. Verify current requirements for each jurisdiction before relying on any statement here.

### Conceptual Foundations

**Fraud triangle (refresher):** fraud occurs when pressure (earnings targets, covenant compliance, stock price, bonus plans), opportunity (weak controls, management override, complex or unusual contracts), and rationalization ("it's just timing," "the sale will close next quarter") converge. Revenue fraud usually involves senior management or sales leadership because they can override controls and influence evidence.

**Revenue recognition model (refresher):** under ASC 606 (US GAAP) and IFRS 15 (adopted in the Philippines as PFRS 15), an entity recognizes revenue when it satisfies a performance obligation by transferring control of a good or service to a customer. The five steps are:

1. Identify the contract with a customer.
2. Identify the performance obligations.
3. Determine the transaction price.
4. Allocate the transaction price to the performance obligations.
5. Recognize revenue when (or as) each performance obligation is satisfied.

A contract exists for accounting purposes only if, among other criteria, the parties have approved it and are committed to perform, rights and payment terms are identifiable, the contract has **commercial substance**, and collection of the consideration is probable (ASC 606-10-25-1; IFRS 15.9). Fictitious and sham transactions usually fail at least one of these: there is no real counterparty commitment, no commercial substance, or no genuine transfer of control.

**Why fictitious revenue is hard to sustain:**

$$F_t = \sum_{i=1}^{t} f_i - W_t$$

where $F_t$ is the cumulative fictitious receivable balance outstanding at the end of period $t$, $f_i$ is fictitious revenue booked in period $i$, and $W_t$ is the cumulative amount written off or "collected" through disguised funds. Unless the fraud is unwound, $F_t$ grows, so the scheme either escalates or needs a concealment mechanism.

**Example**

Fictitious sales grow 50% per year, starting at $2,000,000, with no write-offs:

| Year | New fictitious revenue | Cumulative fictitious receivable |
| --- | --- | --- |
| 1 | $2,000,000 | $2,000,000 |
| 2 | $3,000,000 | $5,000,000 |
| 3 | $4,500,000 | $9,500,000 |
| 4 | $6,750,000 | $16,250,000 |

**Output:** the fictitious receivable balance reaches $16,250,000 by Year 4 if nothing is collected or written off. This growing balance is why receivable-based analytics often flag the scheme before the underlying documents are examined.

### Scheme Taxonomy

#### Fictitious Sales

| Scheme | Mechanism | Typical concealment |
| --- | --- | --- |
| **Sales to nonexistent customers** | Invented customer record, invoice, and shipping documents | Forged confirmations, controlled mailing addresses, fabricated customer contacts |
| **Sales to real customers that never ordered** | Real customer name used without authorization | Intercepting confirmation requests, later "returns" or credit memos after the audit date |
| **Phantom shipments** | Shipping documents or delivery confirmations fabricated; goods never leave | Falsified bills of lading, carrier records, warehouse logs |
| **Empty-box or substituted shipments** | Boxes shipped containing bricks, scrap, or incorrect goods | Real shipping evidence exists but the product is not as invoiced |
| **Fake contracts and cancelled orders** | Contract signed but customer has no obligation (side letter or oral cancellation right) | Side agreements kept from accounting staff and auditors |
| **Fabricated bank or customer evidence** | Fake bank statements, confirmations, or letters supporting receipts | Forged documents, collusive third parties |

#### Sham, Round-Trip, and Related-Party Transactions

| Scheme | Mechanism | Substance test |
| --- | --- | --- |
| **Round-tripping** | Company funds an intermediary or related party, which uses the funds to buy company goods or services | Does cash end where it began? Who bears the risk? |
| **Reciprocal or swap transactions** | Two companies buy from each other at the same time and recognize revenue (for example, capacity or advertising swaps) | Is there a distinct, separately priced exchange of value, or is it a nonmonetary swap that should not create revenue? |
| **Related-party or controlled-entity sales** | Sales to affiliates, nominees, or entities controlled by insiders, presented as arm's length | Is the customer independent, economically capable, and free from side arrangements? |
| **Sales with financing by the seller** | Seller funds the buyer's payments through loans, guarantees, or vendor financing | Is collection truly probable, and who holds the credit risk? |
| **Sham sale-leasebacks or asset sales** | Transfer with an undisclosed repurchase or retained risks | Has control actually transferred? |
| **Gross-versus-net manipulation** | Agent revenue reported as principal revenue | Does the entity control the good or service before transfer? |

#### Timing Schemes Often Combined With Fictitious Entries

| Scheme | Mechanism | Standard that is violated |
| --- | --- | --- |
| **Channel stuffing with side agreements** | Distributor receives extra inventory with unrecorded return rights or no payment obligation | Right-of-return and contract existence criteria |
| **Improper bill-and-hold** | Revenue recognized though goods remain in seller's warehouse | Bill-and-hold criteria in ASC 606-10-55-83 (substantive reason, separately identified, ready for transfer, cannot be used or redirected) |
| **Consignment disguised as sale** | Goods placed with a dealer who has no obligation to pay until resale | Consignment indicators in ASC 606-10-55-79 and 55-80 |
| **Cutoff manipulation (holding the books open)** | Next-period sales booked in the current period | Control transfer must occur within the period |
| **Percentage-of-completion or over-time manipulation** | Inflated progress estimates or understated costs to complete | Measurement of progress and estimate reliability |
| **Bundled software or multiple-element contracts** | Delivered elements overstated, or undelivered elements recognized upfront | Performance obligation identification and allocation |

### Accounting Mechanics and Concealment

The basic entry for a fictitious sale is:

| Account | Debit | Credit |
| --- | --- | --- |
| Accounts receivable | $5,000,000 |  |
| Revenue |  | $5,000,000 |

If the perpetrators also relieve inventory so the margin looks normal, they add:

| Account | Debit | Credit |
| --- | --- | --- |
| Cost of goods sold | $3,000,000 |  |
| Inventory |  | $3,000,000 |

This shifts pre-tax income by $2,000,000. If inventory is not relieved, the entire $5,000,000 flows to pre-tax income, but a physical inventory count would later reveal the shortage.

#### Concealing the Uncollected Receivable

Fictitious receivables never convert to cash, so the aging report deteriorates. Common concealment methods:

1. **Round-trip cash:** the company sends cash (as a loan, deposit, vendor prepayment, or investment) to a related party or intermediary, which then "pays" the receivable.
2. **Lapping or reapplication:** real customer remittances are applied to fictitious invoices, leaving real invoices open.
3. **Credit memos or returns after the audit date:** sales are reversed in the following period, often followed by new fictitious sales.
4. **Reclassification or extended terms:** receivables are reclassified as long-term, or terms are quietly extended to avoid aging flags.
5. **Fabricated collections:** forged bank deposits or confirmations created to show payment.
6. **Rolling the balance forward:** old fictitious invoices are replaced with new ones for a larger amount.

**Example**

A company advances $5,000,000 to an intermediary, which "buys" product and pays the same amount back.

| Step | Entry | Debit | Credit |
| --- | --- | --- | --- |
| 1. Cash advance (labelled as a deposit or loan) | Advance or other receivable | $5,000,000 |  |
|  | Cash |  | $5,000,000 |
| 2. Fictitious sale | Accounts receivable | $5,000,000 |  |
|  | Revenue |  | $5,000,000 |
| 2a. Cost relief | Cost of goods sold | $3,000,000 |  |
|  | Inventory |  | $3,000,000 |
| 3. Intermediary "pays" | Cash | $5,000,000 |  |
|  | Accounts receivable |  | $5,000,000 |

**Output:** the net cash effect is zero ($5,000,000 out and $5,000,000 in). Reported revenue is $5,000,000, cost of sales is $3,000,000, and pre-tax income is overstated by $2,000,000. The balance sheet shows a new $5,000,000 advance asset and $3,000,000 less inventory, so assets rise by $2,000,000, matching the equity overstatement. The advance asset is the footprint that investigators trace, which is why perpetrators may keep rolling it forward, reclassify it, or write it off in a later period.

#### Earnings Effect

If the tax rate is $t$, the earnings per share effect of fictitious net margin is:

$$\Delta EPS = \frac{(\Delta Rev - \Delta COGS)(1 - t)}{S}$$

where $S$ is weighted-average shares outstanding.

**Example**

With $5,000,000 of fictitious revenue, $3,000,000 of relieved cost, a 25% tax rate, and 10,000,000 shares:

$$\Delta EPS = \frac{(5{,}000{,}000 - 3{,}000{,}000)(1 - 0.25)}{10{,}000{,}000} = \frac{1{,}500{,}000}{10{,}000{,}000} = \$0.15$$

**Output:** EPS is overstated by $0.15. If the reported EPS is $1.00, the effect is 15% of earnings, which can be the difference between meeting and missing analyst expectations.

### Round-Trip Flow Illustration

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 300" width="720" height="300" role="img">
<title>Round-Trip Transaction Flow (svg_diagram)</title>
<rect x="0" y="0" width="720" height="300" fill="#ffffff" />
<text x="360" y="24" text-anchor="middle" font-family="sans-serif" font-size="14" fill="#111111">Round-Trip Transaction Flow (svg_diagram)</text>
<rect x="20" y="100" width="180" height="80" rx="6" fill="#e8f0fe" stroke="#333333" />
<text x="110" y="135" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Reporting Company</text>
<text x="110" y="155" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Records revenue</text>
<rect x="520" y="100" width="180" height="80" rx="6" fill="#fde8e8" stroke="#333333" />
<text x="610" y="135" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Intermediary or</text>
<text x="610" y="153" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Related Party</text>
<line x1="200" y1="125" x2="520" y2="125" stroke="#333333" stroke-width="1.5" marker-end="url(#rt)" />
<text x="360" y="112" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">1. Cash out: loan, deposit, prepayment, investment</text>
<line x1="520" y1="160" x2="200" y2="160" stroke="#333333" stroke-width="1.5" marker-end="url(#rt)" />
<text x="360" y="182" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">2. Cash back: "customer payment" for product</text>
<text x="360" y="215" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Net cash effect is approximately zero</text>
<text x="360" y="235" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Reported revenue and profit increase</text>
<text x="360" y="270" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#555555">Forensic trace: bank records, source of funds, ownership links, side agreements</text>
</svg>

### Order-to-Cash Chain and Fraud Entry Points

```mermaid
flowchart LR
    A["Customer Master"] --> B["Sales Order and Contract"]
    B --> C["Credit Approval"]
    C --> D["Shipment and Delivery"]
    D --> E["Invoice and Revenue Entry"]
    E --> F["Cash Receipt"]
    F --> G["Collections and Aging"]
    A1["Fake or related-party customer"] -.-> A
    B1["Side letters, cancellation rights, backdating"] -.-> B
    C1["Override of credit limits"] -.-> C
    D1["Forged bills of lading, empty boxes, no shipment"] -.-> D
    E1["Manual top-side entries, cutoff manipulation"] -.-> E
    F1["Round-trip funds, lapping, forged deposits"] -.-> F
    G1["Aging manipulation, post-period credit memos"] -.-> G
```

### Red Flags and Risk Indicators

| Category | Representative indicators |
| --- | --- |
| **Management and pressure** | Compensation tied heavily to revenue or stock price, aggressive earnings guidance, covenant pressure, dominant executive who overrides controls, high turnover in finance, tension with auditors |
| **Customers** | New or unknown customers with large orders, customers lacking a physical presence or independent contact details, shared addresses, phone numbers, or bank accounts with employees or other customers, customers in tax havens |
| **Contract terms** | Unusual payment terms, extended terms, contingent payment, rights of return or cancellation, side letters, nonstandard contracts approved by executives, bundles that bypass normal review |
| **Delivery evidence** | Shipping documents without carrier tracking, deliveries dated after period end but invoiced earlier, missing proof of delivery, inventory that does not decline after "shipment" |
| **Receivables and cash** | Receivables growing faster than revenue, rising days sales outstanding, slow or partial collection, payments from third parties, round amounts, collections arriving just before confirmation dates, disputes about balances |
| **Accounting entries** | Manual debits to receivables and credits to revenue near period end, entries by senior personnel or unusual users, backdated entries, entries lacking support, revenue spikes in the last days of the quarter |
| **Financial profile** | Revenue growth well above industry peers, margins above peers without a clear reason, net income rising while operating cash flow stays flat or declines, high accruals, large growth in "other receivables" or "advances" |
| **Behavior** | Reluctance to provide documents, delays or disorganization when auditors request customer evidence, instructions not to contact customers, pressure on staff to "get the deal booked" |

Red flags are indicators, not proof. Each requires follow-up testing, and many have legitimate explanations.

### Analytical Screening

#### Ratio Tests

$$DSO = \frac{\text{Accounts Receivable}}{\text{Revenue}} \times 365$$



$$\text{Accrual Ratio} = \frac{NI - CFO}{\text{Average Total Assets}}$$

where $NI$ is net income and $CFO$ is cash flow from operations. Persistently high positive accrual ratios suggest earnings not supported by cash.

Other useful comparisons include receivables growth versus revenue growth, revenue per employee, gross margin by product line, sales-return and credit-memo rates in the period after year end, revenue concentration by customer, and the share of revenue recorded in the last week or month of each quarter.

#### Beneish M-Score

The Beneish model uses eight indices computed from two consecutive years of financial statements to estimate the likelihood of earnings manipulation:

$$M = -4.84 + 0.920\,DSRI + 0.528\,GMI + 0.404\,AQI + 0.892\,SGI + 0.115\,DEPI - 0.172\,SGAI + 4.679\,TATA - 0.327\,LVGI$$

| Index | Definition | Relevance to fictitious revenue |
| --- | --- | --- |
| $DSRI$ | $\frac{AR_t / Rev_t}{AR_{t-1} / Rev_{t-1}}$ | Receivables growing faster than sales |
| $GMI$ | $\frac{GM_{t-1}}{GM_t}$ | Deteriorating margins create pressure |
| $AQI$ | $\frac{1 - (CA_t + PPE_t)/TA_t}{1 - (CA_{t-1} + PPE_{t-1})/TA_{t-1}}$ | Growth in non-current, intangible, or "other" assets |
| $SGI$ | $\frac{Rev_t}{Rev_{t-1}}$ | Rapid growth increases pressure to sustain it |
| $DEPI$ | $\frac{Dep_{t-1}/(Dep_{t-1} + PPE_{t-1})}{Dep_t/(Dep_t + PPE_t)}$ | Slower depreciation can inflate income |
| $SGAI$ | $\frac{SGA_t / Rev_t}{SGA_{t-1} / Rev_{t-1}}$ | Declining efficiency |
| $TATA$ | $\frac{\Delta CA - \Delta Cash - \Delta CL - \Delta CPLTD - Dep}{TA_t}$ | Accruals not backed by cash |
| $LVGI$ | $\frac{(CL_t + LTD_t)/TA_t}{(CL_{t-1} + LTD_{t-1})/TA_{t-1}}$ | Leverage and covenant pressure |

A commonly cited cutoff is $M > -1.78$ (a more conservative cutoff of $-2.22$ is also used). The model produces false positives and false negatives, is calibrated on historical US manufacturing samples, and should be treated as a screening aid only [Inference: performance varies by industry, period, and country].

**Example**

Prior-year revenue is $80,000,000 with receivables of $10,000,000. Current-year revenue is $120,000,000 with receivables of $28,000,000. The remaining indices are assumed for illustration.

```python
def dso(ar, revenue, days=365):
    return ar / revenue * days

prior = {"revenue": 80_000_000, "ar": 10_000_000}
current = {"revenue": 120_000_000, "ar": 28_000_000}

dso_prior = dso(**prior)
dso_current = dso(**current)
dsri = (current["ar"] / current["revenue"]) / (prior["ar"] / prior["revenue"])
sgi = current["revenue"] / prior["revenue"]

# remaining indices supplied directly for illustration
gmi, aqi, depi, sgai, tata, lvgi = 1.11, 1.20, 0.95, 0.90, 0.08, 1.05

m = (-4.84 + 0.920 * dsri + 0.528 * gmi + 0.404 * aqi + 0.892 * sgi
     + 0.115 * depi - 0.172 * sgai + 4.679 * tata - 0.327 * lvgi)

print(f"DSO prior: {dso_prior:.1f} days")
print(f"DSO current: {dso_current:.1f} days")
print(f"DSRI: {dsri:.2f}")
print(f"SGI: {sgi:.2f}")
print(f"M-Score: {m:.2f}")
print("Flag (M > -1.78):", m > -1.78)
```

**Output:**



```
DSO prior: 45.6 days
DSO current: 85.2 days
DSRI: 1.87
SGI: 1.50
M-Score: -0.73
Flag (M > -1.78): True
```

Receivables grew 180% while revenue grew 50%, and DSO nearly doubled. The M-Score of $-0.73$ is above the cutoff, so the company is flagged for further review. The flag is a trigger for document-level testing, not evidence of fraud.

### Forensic Investigation Methodology

#### Phase Model

1. **Predication:** document the specific facts or anomalies (analytics flag, whistleblower tip, audit exception, short-seller report, restatement) that justify an inquiry.
2. **Planning and legal structure:** define the scope (periods, customers, products, individuals) and involve counsel early to manage privilege, regulatory reporting duties, and employment and data-protection rules.
3. **Evidence preservation:** issue legal holds, image devices and mailboxes, preserve ERP and system logs, and secure physical files with chain of custody.
4. **Data acquisition:** collect general ledger, sales subledger, customer master, shipping, inventory, and bank data in native format with metadata.
5. **Analysis:** transaction testing, document authentication, analytics, link analysis, and cash tracing.
6. **Interviews:** sequence from peripheral staff (warehouse, logistics, accounts receivable) to sales leadership and finance management, following local legal requirements.
7. **Quantification and reporting:** reconstruct the effect on revenue, receivables, income, and equity by period, with documented assumptions and limitations.
8. **Remediation and referral:** control redesign, personnel actions, recovery, restatement support, and disclosure or referral decisions with counsel.

#### Tracing Each Link of the Chain

| Link | Evidence to test | Independent corroboration |
| --- | --- | --- |
| **Customer existence** | Customer master record, onboarding documents, tax and registration IDs | Corporate registry, beneficial ownership records, site visit, independently sourced contact details (not those provided by the company) |
| **Contract and approval** | Signed contract, purchase order, amendments, side agreements | Direct confirmation of terms from the customer, email searches for undisclosed terms, legal and contract management system history |
| **Credit and capability** | Credit approval, customer financials | Credit bureau, bank references, comparison of order size to customer scale |
| **Shipment and delivery** | Bills of lading, delivery receipts, warehouse pick records, inventory movements | Carrier records and tracking, customs and port records, gate logs, GPS or telematics, customer receiving records |
| **Revenue entry** | Journal entry detail, user ID, timestamp, approver, support attached | ERP audit logs, comparison of entry date to delivery date |
| **Invoice and tax filings** | Invoice numbering sequence, tax invoices | VAT or GST filings, e-invoicing data, customer tax records |
| **Cash receipt** | Bank statements, remittance advice, lockbox data | Bank-direct confirmation, payer identity versus customer, source-of-funds tracing |
| **Post-period activity** | Credit memos, returns, write-offs, unapplied cash | Sales-return rates and timing, customer disputes, collection correspondence |

#### Journal Entry and Data Analytics

- **Manual revenue entries:** manual debits to receivables and credits to revenue, particularly near period end, by users who do not normally post revenue.
- **Entry timing:** entries posted after the period close and dated back, or entries on weekends and holidays.
- **Gaps and sequences:** missing invoice numbers, duplicated invoice or shipping document numbers, backdated documents.
- **Customer patterns:** new customers accounting for large share of quarter-end sales, customers sharing addresses, bank accounts, directors, or IP addresses with each other or with employees.
- **Cash source analysis:** payments from third parties or from accounts not owned by the customer, round-dollar payments, payments clustering around confirmation dates.
- **Document metadata:** creation dates, authors, and editing history for contracts, invoices, and shipping documents; identical fonts, formats, or templates across supposedly independent customers' documents.
- **Communications review:** keyword and concept searches for terms associated with side agreements, cancellation rights, "pull-in" of sales, avoiding auditor contact, or customers denying orders.

**Benford's Law caution:** first-digit tests on invoice amounts can occasionally highlight fabricated figures, but many legitimate populations (fixed prices, contract values near thresholds) do not conform, so results should be treated only as a screen.

#### Third-Party Confirmation

Confirmations are among the strongest evidence against fictitious receivables, but fraudsters target them. Controls include:

- Using confirmation addresses and contacts obtained independently of management.
- Maintaining auditor or investigator control over the sending and receiving of requests.
- Treating email or phone responses from unverified sources with skepticism, and following up on non-responses with alternative procedures such as examining subsequent cash receipts, shipping documents, and customer correspondence.
- Asking confirmation recipients about side agreements, return rights, and cancellation terms in addition to balance and amount.

### Quantification and Damages

#### Restatement Effect

For each period $p$, the revenue overstatement is the sum of revenues that lack valid contracts, delivery, or substance, adjusted for any related cost relief and reserves:

$$O_p = \sum_{i \in \text{invalid}} Rev_{i,p}$$



$$\Delta NI_p = (O_p - \Delta COGS_p - \Delta Reserve_p)(1 - t)$$

Restatement analysis should roll the correction through receivables, inventory, advances or other assets, deferred taxes, equity, and cash flow classification, and should identify the cumulative effect on opening balances for each restated period.

For population testing, forensic engagements often examine 100% of high-risk transactions (for example, all new customers above a threshold). When sampling is used, extrapolation is valid only for statistical samples. For a simple mean-per-unit estimate, $\hat{O} = N\bar{o}$, where $N$ is the population size and $\bar{o}$ is the mean overstatement in the sample.

#### Securities Litigation Context

In securities class actions, plaintiffs typically allege artificial price inflation caused by the misstatement and measure damages using event studies of price declines on corrective disclosure dates. Forensic accountants support these analyses by establishing what was misstated, when it was corrected, and how much each correction affected reported results. Legal causation and damages methodology are matters for counsel and economists.

### Standards, Regulation, and Enforcement

| Framework | Relevance |
| --- | --- |
| **ASC 606 / IFRS 15 / PFRS 15** | Contract existence, performance obligations, control transfer, principal versus agent, bill-and-hold, consignment, repurchase agreements, rights of return |
| **ASC 845 (Nonmonetary Transactions) and related guidance** | Barter and swap transactions generally require evidence of commercial substance and fair-value measurability before revenue is recognized |
| **ASC 850 / IAS 24** | Related-party disclosure requirements |
| **ASC 250 / IAS 8** | Error corrections and restatements |
| **SEC Securities Exchange Act Section 10(b) and Rule 10b-5** | Antifraud provisions applied to false financial statements |
| **Exchange Act Section 13(b)(2)(A)-(B) and Rule 13b2-1** | Books-and-records and internal accounting control requirements, which apply to issuers |
| **Sarbanes-Oxley Act (SOX)** | Section 302 and 906 officer certifications, Section 304 clawback of bonuses after restatements due to misconduct, Section 404 internal control over financial reporting, criminal penalties |
| **Dodd-Frank Section 954 and Exchange Act Rule 10D-1** | Listing-standard clawback of incentive compensation after restatements (the stock exchange rules took effect in late 2023; verify current details) |
| **Auditing standards (ISA 240, ISA 330, ISA 505, ISA 550; PCAOB AS 2110, AS 2301, AS 2310, AS 2401, AS 2410)** | Fraud risk assessment with presumed revenue risk, responses to assessed risk, external confirmations, related parties |
| **US criminal statutes (for example, 18 U.S.C. §§ 1343, 1348, 1350, 371)** | Wire fraud, securities fraud, false certification, conspiracy |
| **Philippines (jurisdictional example)** | The Securities Regulation Code (RA 8799), the Revised Corporation Code, and Securities and Exchange Commission rules govern issuer disclosure and manipulation, and the Revised Penal Code covers falsification [Inference: verify current provisions, as enforcement practice and amendments change] |

Enforcement consequences can include restatements, delisting, civil penalties, officer and director bars, disgorgement, criminal prosecution, auditor sanctions, and private litigation. Cooperation, self-reporting, and remediation often influence outcomes, but practices differ by authority and change over time.

### Case Illustrations

- **MiniScribe (US, 1980s):** a disk drive manufacturer reportedly inflated sales and inventory through techniques that included shipping bricks packaged as product and recording them as sales. It became a standard teaching case on management-driven revenue fraud and inventory manipulation.
- **Sunbeam (US, 1996 to 1998):** an enforcement action alleged improper bill-and-hold transactions, accelerated sales, and aggressive reserve practices to portray a turnaround. It is cited as an example where genuine product existed but revenue was recognized without satisfying criteria for transfer of control.
- **Qwest and Global Crossing (US, around 2000 to 2002):** the SEC and other authorities examined reciprocal transactions in which telecom capacity and related services were swapped and revenue recognized on both sides without sufficient evidence of independent commercial purpose. They illustrate substance-over-form analysis for swaps.
- **Satyam Computer Services (India, 2009):** the founder-chairman publicly admitted that cash balances and revenues had been overstated over years through fabricated records. The case is widely cited for falsified bank balances, fabricated invoices, and a failure of external confirmation controls.
- **Luckin Coffee (China, 2020):** an internal investigation reported that a substantial portion of 2019 sales was fabricated through coordinated false transactions, and the company later settled with the SEC. It is often cited as an example of sales fabrication using related parties and false customer records at a high-growth issuer.
- **Wirecard (Germany, 2020):** auditors were unable to confirm that cash balances of roughly €1.9 billion existed, which were linked to revenue from third-party acquiring arrangements. Investigations and proceedings are discussed widely in the literature as an example of reliance on third-party intermediaries and weak independent verification [Unverified: details and legal findings should be confirmed against court and regulatory records].

These summaries are high level. Consult official findings, court records, and regulatory releases for precise facts, amounts, and outcomes.

### Integrated Worked Example

**Fact pattern:** A listed distributor reports Q4 revenue of $18,000,000, which is 45\% above Q3. Analytics show that $6,500,000 of Q4 revenue came from four customers first created in the system in November, and 70% of that revenue was booked in the last five days of December. Receivables rose from $12,000,000 to $24,000,000. The company's operating cash flow was negative for the quarter.

**Analysis steps:**

1. **Isolate the population:** identify the four new customers and all their transactions (sales orders, invoices, shipments, cash receipts, credit memos).
2. **Customer validation:** check registry data, tax IDs, physical premises, beneficial owners, and contact details sourced independently. Compare addresses, phone numbers, bank accounts, and directors against employees, vendors, and other customers.
3. **Contract review:** obtain the full contract files and search email for side agreements, return or cancellation rights, and communications showing the customer did not intend to take the goods.
4. **Delivery verification:** trace shipments to carrier records, warehouse pick tickets, gate logs, and customs data. Compare the shipping dates to invoice dates, and confirm inventory relief.
5. **Cash trace:** examine whether any receipts exist. If payments came in during January, identify the payer and trace the source of funds to determine whether the company or related parties provided them.
6. **Journal entry testing:** review the revenue entries by user, timestamp, approval, and support, and identify manual or backdated entries.
7. **Subsequent events:** review January and February credit memos, returns, and write-offs relating to the four customers.
8. **Interviews:** speak with warehouse and logistics staff, accounts receivable staff, and finance managers, then the sales executives involved, with counsel present.
9. **Quantify:** determine the revenue, cost, and income that should be reversed, the related balance sheet effects, and the control failures that enabled the transactions.

Suppose the findings are that $6,500,000 of Q4 revenue lacks delivery evidence, $3,900,000 of cost of goods sold was relieved from inventory, and the tax rate is 25%.

- Pre-tax income overstated: $6,500,000 − $3,900,000 = $2,600,000
- After-tax income overstated: $2,600,000 × 0.75 = $1,950,000

**Output:** the restatement reduces Q4 revenue by $6,500,000 (to $11,500,000), reduces after-tax income by $1,950,000, and reduces receivables or other assets by the uncollectible balance, with inventory restored by $3,900,000 if goods were never shipped. The matter would normally be escalated to the audit committee, with legal counsel evaluating disclosure, restatement, and regulatory reporting obligations.

### Prevention and Control Design

| Control | Purpose |
| --- | --- |
| **Customer master data governance** | Independent verification before activation, segregation between sales and master data maintenance, periodic review for duplicates and shared attributes |
| **Contract review and approval** | Central legal and finance review of nonstandard terms, prohibition on side letters, and standardized terms with approval authority matrices |
| **Sub-certifications** | Sales and regional managers certify that no undisclosed agreements, return rights, or cancellation rights exist |
| **Delivery evidence controls** | Revenue recognized only with independently generated proof of delivery, reconciliation between shipping, inventory, and billing systems |
| **Cutoff controls** | System-enforced period closing, review of shipments and returns around period end |
| **Journal entry controls** | Restrict manual revenue entries, require approval and support, and monitor high-risk entries with analytics |
| **Cash application controls** | Match payers to customers, investigate third-party payments, segregate duties among billing, cash application, and collections |
| **Independent confirmation program** | Internal audit confirmations to independently sourced contacts, with follow-up on all exceptions |
| **Related-party identification** | Process for identifying related parties and testing transactions with them |
| **Analytics and revenue review** | Regular review of DSO, aging, margins, returns, and customer concentration against peers and history |
| **Whistleblower channel and non-retaliation** | Safe reporting for staff who observe questionable bookings or pressure |
| **Board and audit committee oversight** | Skeptical challenge of management's revenue judgments, direct communication with internal and external auditors |
| **Compensation design** | Limit incentives that reward short-term revenue without quality controls, include clawback provisions |

### Limitations and Professional Judgment

- Ratio and score-based screens (such as DSO changes and the Beneish M-Score) produce false positives and false negatives. They should direct testing, not conclude it.
- Legal conclusions such as intent, materiality, scienter, and liability belong to counsel and the courts. Forensic accountants establish facts and quantify effects.
- Accounting guidance, regulatory requirements, and enforcement practice evolve, and paragraph references and thresholds here should be verified against current authoritative sources.
- Behavior of systems, processes, and fraud patterns may vary by industry, geography, and company size. Treat the illustrative numbers in this material as teaching examples rather than benchmarks.
- Investigations involving suspected management fraud carry legal, privilege, employment, data privacy, and personal safety risks, which require legal guidance and careful planning.

**Conclusion**

Fictitious revenues and sham transactions range from invented customers and phantom shipments to round-trip cash and side agreements that strip a contract of substance. Recognition standards ask whether a genuine contract exists, whether control transferred, and whether the transaction has commercial substance, and fraud schemes defeat one or more of those tests. The footprints are consistent: receivables outpace revenue, cash lags income, delivery evidence is thin or internally generated, customers are unfamiliar or connected, and period-end entries cluster. Effective forensic work follows the order-to-cash chain with independent evidence at each link, traces cash to its true source, tests concealment techniques, and quantifies the restatement effect on every affected account. Sound prevention depends on customer master governance, contract controls, independent delivery and cash evidence, constrained journal entries, empowered oversight, and a culture where staff can challenge improper bookings safely.

**Related Topics**

- Premature Revenue Recognition and Cutoff Manipulation
- Channel Stuffing and Side Agreements
- Bill-and-Hold and Consignment Arrangements
- Round-Tripping and Reciprocal Transaction Analysis
- Related-Party Transactions and Special-Purpose Entities
- Beneish M-Score and Financial Statement Fraud Prediction Models
- Journal Entry Testing and Management Override of Controls
- External Confirmations and Alternative Audit Procedures
- Cash Tracing and Source-and-Application-of-Funds Analysis
- Percentage-of-Completion and Over-Time Revenue Manipulation
- Restatement Accounting and Error Correction
- Securities Fraud Damages and Event Study Analysis