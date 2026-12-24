## Skimming, Cash Larceny, and Understated Sales


### Introduction and Scope

Skimming, cash larceny, and understated sales are asset misappropriation schemes that divert incoming cash. They are usually committed by employees, but owners also commit them against tax authorities, lenders, or co-owners. The schemes differ mainly in **when the theft occurs relative to the accounting records**. That timing determines what evidence exists, how the financial statements are distorted, and which detection techniques work.

**Key Points**

- **Skimming** is theft of cash *before* it is entered in the accounting records. It is an "off-book" scheme, so the books balance and there is no direct audit trail.
- **Understated sales** is a skimming variant in which a sale is recorded at less than the amount actually collected. The employee keeps the difference.
- **Cash larceny** is theft of cash *after* it has been recorded. The books show cash that physically does not exist, so a shortage or reconciling difference eventually appears unless it is concealed.
- Skimming is detected by comparing recorded results with an **independent expectation** (inventory, physical capacity, customer or third-party data). Cash larceny is detected by comparing recorded receipts with **custody evidence** (bank deposits, cash counts).
- Receivables skimming is usually concealed with **lapping**, fraudulent write-offs or credits, or not at all.
- Prevention rests on segregation of duties, immediate recording, restrictive endorsement, independent reconciliation, mandatory leave, surveillance, and a credible perception of detection.

### Foundational Concepts

#### Asset Misappropriation and the ACFE Fraud Tree

*Refresher:* Occupational fraud is the use of one's occupation for personal enrichment through the deliberate misuse or misapplication of the employing organization's resources or assets. The Association of Certified Fraud Examiners (ACFE) classifies it into three branches: **asset misappropriation**, **corruption**, and **financial statement fraud**. Within asset misappropriation, the *cash* branch has three groups: theft of cash on hand, theft of cash receipts, and fraudulent disbursements. Skimming and cash larceny are the two schemes under *theft of cash receipts*.

#### Fraud Triangle and Fraud Diamond

*Refresher:* Donald Cressey's **fraud triangle** holds that fraud generally requires three conditions: a perceived non-shareable financial pressure, a perceived opportunity, and a rationalization. The **fraud diamond** adds *capability*, meaning the position, knowledge, and personality to execute and conceal the scheme.

Cash-receipt schemes thrive where one person holds both custody and recordkeeping duties (opportunity). Typical rationalizations are "I'm only borrowing it," "The company owes me," and "Nobody will miss it."

#### The Cash Receipts Cycle and Control Objectives

A cash receipt passes through five stages: **receipt** (counter, mail, remote, delivery), **recording** (POS or ledger entry), **custody** (till, safe, mailroom), **deposit** (slip, bag, bank), and **reconciliation** (bank, register, receivables). Sound control design separates four incompatible functions: authorization, recording, custody, and reconciliation.

Each scheme attacks a different audit assertion:

- **Skimming and understated sales** violate **completeness** of revenue and cash receipts.
- **Cash larceny** violates **existence** of the recorded cash balance and the integrity of the deposit trail.

### Scheme Taxonomy

```mermaid
flowchart TD
    A[Occupational Fraud] --> B[Asset Misappropriation]
    B --> C[Cash]
    C --> D[Theft of Cash on Hand]
    C --> E[Theft of Cash Receipts]
    C --> F[Fraudulent Disbursements]
    E --> G[Skimming]
    E --> H[Cash Larceny]
    G --> G1[Sales]
    G --> G2[Receivables]
    G --> G3[Refunds and Other]
    G1 --> G1a[Unrecorded]
    G1 --> G1b[Understated]
    G2 --> G2a[Write-off Schemes]
    G2 --> G2b[Lapping Schemes]
    G2 --> G2c[Unconcealed]
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 390" width="820" height="390" role="img" aria-labelledby="svgTitle">
<title id="svgTitle">Cash Receipts Flow and Theft Intercept Points (svg_diagram)</title>
<rect x="0" y="0" width="820" height="390" fill="#ffffff" />
<text x="410" y="26" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="16" font-weight="bold" fill="#111111">Cash Receipts Flow and Theft Intercept Points (svg_diagram)</text>
<rect x="25" y="120" width="130" height="70" rx="6" fill="#eef2f7" stroke="#34495e" stroke-width="1.5" />
<text x="90" y="151" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="13" font-weight="bold" fill="#111111">Customer pays</text>
<text x="90" y="170" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111111">(cash or check)</text>
<rect x="185" y="120" width="130" height="70" rx="6" fill="#eef2f7" stroke="#34495e" stroke-width="1.5" />
<text x="250" y="151" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="13" font-weight="bold" fill="#111111">Sale recorded</text>
<text x="250" y="170" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111111">(POS / ledger)</text>
<rect x="345" y="120" width="130" height="70" rx="6" fill="#eef2f7" stroke="#34495e" stroke-width="1.5" />
<text x="410" y="151" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="13" font-weight="bold" fill="#111111">Cash on hand</text>
<text x="410" y="170" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111111">(till/safe/mail)</text>
<rect x="505" y="120" width="130" height="70" rx="6" fill="#eef2f7" stroke="#34495e" stroke-width="1.5" />
<text x="570" y="151" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="13" font-weight="bold" fill="#111111">Deposit prepared</text>
<text x="570" y="170" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111111">(slip + bag)</text>
<rect x="665" y="120" width="130" height="70" rx="6" fill="#eef2f7" stroke="#34495e" stroke-width="1.5" />
<text x="730" y="151" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="13" font-weight="bold" fill="#111111">Bank account</text>
<text x="730" y="170" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111111">(deposit credited)</text>
<line x1="155" y1="155" x2="183" y2="155" stroke="#333333" stroke-width="1.5" marker-end="url(#arrowHead)" />
<line x1="315" y1="155" x2="343" y2="155" stroke="#333333" stroke-width="1.5" marker-end="url(#arrowHead)" />
<line x1="475" y1="155" x2="503" y2="155" stroke="#333333" stroke-width="1.5" marker-end="url(#arrowHead)" />
<line x1="635" y1="155" x2="663" y2="155" stroke="#333333" stroke-width="1.5" marker-end="url(#arrowHead)" />
<rect x="150" y="44" width="200" height="48" rx="6" fill="#fff6e0" stroke="#d68910" stroke-width="1.5" />
<text x="250" y="63" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" font-weight="bold" fill="#111111">UNDERSTATED SALES</text>
<text x="250" y="81" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111111">Recorded amount is less than collected</text>
<line x1="250" y1="92" x2="250" y2="118" stroke="#d68910" stroke-width="1.5" stroke-dasharray="5,4" />
<rect x="40" y="250" width="270" height="64" rx="6" fill="#fdecea" stroke="#c0392b" stroke-width="1.5" />
<text x="175" y="270" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" font-weight="bold" fill="#111111">SKIMMING</text>
<text x="175" y="288" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111111">Cash taken BEFORE it is recorded</text>
<text x="175" y="304" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111111">No book entry (off-book)</text>
<line x1="169" y1="160" x2="169" y2="250" stroke="#c0392b" stroke-width="1.5" stroke-dasharray="5,4" />
<rect x="340" y="250" width="330" height="64" rx="6" fill="#e8f0fe" stroke="#1f4e9c" stroke-width="1.5" />
<text x="505" y="270" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" font-weight="bold" fill="#111111">CASH LARCENY</text>
<text x="505" y="288" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111111">Cash taken AFTER it is recorded</text>
<text x="505" y="304" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111111">Books show cash that is missing</text>
<line x1="490" y1="160" x2="490" y2="250" stroke="#1f4e9c" stroke-width="1.5" stroke-dasharray="5,4" />
<text x="410" y="350" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111111">Anchor tests: recorded receipts vs. bank deposits (larceny signal); expected sales vs. recorded sales (skimming signal)</text>
<text x="410" y="368" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111111">Expected sales must come from independent data: inventory, physical capacity, customer or third-party records</text>
</svg>

#### Comparison of the Three Schemes

| Attribute | Skimming (Unrecorded) | Understated Sales | Cash Larceny |
| --- | --- | --- | --- |
| Timing of theft | Before recording | At recording (partial) | After recording |
| Book record | None | Reduced amount | Full amount |
| Audit trail | Essentially none ("off-book") | Partial: operational or customer records disagree with the books | Present: books show cash that is missing |
| Revenue effect | Understated | Understated | Normally correct (unless later reversed through voids or returns) |
| Cash balance effect | Correct relative to the books, but real cash was never received | Correct relative to the books | Book cash overstated vs. physical or bank cash |
| Primary detection | Independent expectations, shrinkage, surveillance, tips | Price and margin analysis, invoice copy comparison, tips | Reconciliations, deposit tracing, cash counts |

#### Terminology Disambiguation

- **Card skimming** (devices that capture payment-card data) and **digital skimming** (malicious scripts on checkout pages) are external cybercrime and payment-fraud terms. They are distinct from occupational skimming, although insiders may assist.
- **Tax or casino skimming** means an owner removing receipts before they are reported. It follows the same off-book logic as occupational skimming.
- **Larceny vs. embezzlement:** In many legal systems, larceny is taking property of another with intent to permanently deprive. Embezzlement is misappropriating property that was lawfully entrusted. Forensic usage of "cash larceny" is looser than the legal definition, and charges depend on jurisdiction.
- **Lapping** is also called "teeming and lading."

### Skimming

#### Sales Skimming: Unrecorded Sales

In an unrecorded sales scheme, the employee collects cash from a customer and never records the transaction. The business never has a book record of the cash, so nothing is out of balance.

Common mechanics:

- Pocketing the cash and not ringing the sale, often without offering a receipt.
- Using a "no sale" key, training mode, or a separate register or tablet.
- Selling goods or services after hours, at a side location, or through an off-book channel (for example, a manager with keys).
- Selling scrap, by-products, returnable containers, or surplus items for cash.
- Collecting cash for services (repairs, parking, admissions, deliveries) without issuing an invoice or ticket.
- Collusion with a customer who accepts no receipt and pays below list price.

**Forensic footprint:** The organization still incurs costs and still consumes inventory or capacity. The footprint therefore appears in inventory shrinkage, falling gross margin, low revenue per unit of capacity (rooms, seats, labor hours), and cash-sales ratios that decline against comparable periods or locations.

#### Receivables Skimming

Receivables skimming targets payments on account. The employee has access to customer remittances and also to the receivables records, which lets them hide the theft.

**Lapping.** *Refresher:* Lapping is a concealment technique in which a later customer's payment is applied to an earlier customer's account, so the earlier customer does not complain.

- It must continue indefinitely and grows with the amount stolen.
- It needs access to both the remittances and the receivables ledger.
- It collapses when the perpetrator is absent, because the cover payments stop.

**Fraudulent write-offs, discounts, and credit memos.** The employee steals a payment and clears the account with a write-off, discount, return, or credit memo. The posting debits bad debt, sales discounts, or sales returns, and credits receivables.

**Unconcealed skimming.** In weak control environments the employee does not hide the theft. The customer's account stays open and the schemes end when a customer complains or a reconciliation is performed.

**Check handling variants:**

- Altering the payee, or endorsing the check in a name the bank accepts.
- Depositing checks into a lookalike account opened under a similar business name (for example, "ABC Co" for "ABC Company").
- Intercepting and replacing customer statements, or changing the remit-to address.

#### Refunds and Other Skimming

The ACFE tree places non-sales receipts under "refunds and other." These receipts are attractive targets because nobody forecasts them. Examples include vendor rebates and credit refunds, scrap proceeds, rental income, interest, donations, ancillary fees, insurance refunds, and miscellaneous income received by mail.

### Understated Sales

#### Definition and Contexts

**Understated sales** is a skimming scheme in which a sale is recorded for less than the amount actually collected. It appears in two contexts:

1. **Employee level:** A cashier, salesperson, or manager records a lower amount and keeps the difference.
2. **Owner level:** An owner suppresses sales to evade tax or to mislead creditors, lenders, or co-owners. This is called sales suppression. Management could also understate revenue to shift it to a later period, which is a financial reporting issue rather than asset misappropriation.

#### Methods

- **Under-ringing:** Ringing a lower price or quantity than was charged.
- **Unauthorized price overrides or discounts** that are not reflected in what the customer paid.
- **Dual-version invoices:** The customer copy shows the true amount, while the accounting copy is reprinted, re-keyed, or altered to a lower amount.
- **Post-sale editing:** Changing the amount in the system after the customer has left.
- **Partial recording of multi-line sales:** Recording only some of the items sold.
- **Kickback overlap:** A salesperson sells at a discount in exchange for a payment from the customer. This also falls under corruption.
- **Electronic sales suppression tools:** The OECD described two categories in its 2013 report on electronic sales suppression. *Automated sales suppression devices* (often called zappers) are external programs or devices that delete or alter POS transactions. *Phantom-ware* is hidden functionality built into the POS software itself. Digital forensic indicators include gaps in transaction identifiers, timestamp anomalies, deleted or modified transaction records, and unexplained software or USB activity. Behavior varies by system.

**Example: Dual-Version Invoice**

A counter salesperson collects $2,400 in cash for goods. The customer's copy shows $2,400. The accounting copy is re-keyed at $1,900. The salesperson keeps $500.

- Journal entry recorded: Dr Cash 1,900; Cr Sales 1,900.
- A customer confirmation or a comparison of the customer's copy to the ledger reveals the $500 difference.

#### Detection and Quantification: Implied Sales

If the business keeps reliable inventory and cost records, implied sales can be estimated from cost of goods sold (COGS) and a historical cost ratio.

$$\text{COGS} = \text{BI} + \text{P} - \text{EI}$$

where BI is beginning inventory, P is purchases, and EI is ending inventory. With the historical cost ratio $c = \text{COGS}/\text{Sales}$ (equal to $1 - g$ where $g$ is gross margin):

$$\widehat{S} = \frac{\text{COGS}}{c}$$

The unexplained variance is:

$$V = \widehat{S} - S_{\text{recorded}} \qquad\qquad V_{\%} = \frac{V}{\widehat{S}}$$

**Example: Implied Sales Test for a Restaurant**

| Item | Amount |
| --- | --- |
| Beginning food inventory | $18,000 |
| Purchases | $142,000 |
| Ending food inventory | $20,000 |
| COGS = 18,000 + 142,000 − 20,000 | $140,000 |
| Historical food cost ratio $c$ | 35% |
| Implied sales $\widehat{S} = 140{,}000 / 0.35$ | $400,000 |
| Recorded sales | $372,000 |
| Variance $V$ | $28,000 |
| $V_{\%}$ | 7% |

**Output (interpretation):** A $28,000 gap (7% of implied sales) is a red flag, not proof. Alternative explanations include waste, spoilage, comps, portion drift, menu mix and price changes, inventory counting errors, and theft of inventory itself. The test narrows where to look next, such as by shift, location, or cashier.

**Other independent expectations (capacity or throughput analysis):**

$$E[R] = \sum_{j} q_j \, p_j$$

where $q_j$ is an independently counted quantity (parking tickets issued by a mechanical counter, rooms occupied per housekeeping logs, tickets scanned at entry, units shipped per carrier records) and $p_j$ is the applicable price.

### Cash Larceny

#### Definition and Settings

Cash larceny is the theft of cash that has already been recorded. Common settings are:

- **From the register or till** after the sale has been rung.
- **From the deposit,** between the time the receipt is recorded and the time the bank credits it.
- **From the safe, vault, or petty cash fund.** An imprest system sets a fixed fund replenished against vouchers.
- **From the mailroom** after remittances have been logged.
- **From collection boxes, vending, parking, or ATM loading cash.**

#### Common Variants

- **Register theft with concealment:** The employee takes cash and alters the register tape or sign-off, or runs a false void or refund to reduce the recorded receipts.
- **Altered deposit slips:** The slip shows a lower amount than was collected, or the slip is replaced.
- **Check-for-cash substitution:** Currency is removed from a deposit and replaced with a customer check received later. The deposit total stays the same, but the composition (cash vs. checks) no longer matches the receipts journal.
- **Delayed deposits:** The employee holds receipts for days, using them as short-term funds, then deposits later.
- **False deposits in transit:** At a period end, the employee reports a deposit in transit that never reaches the bank. A subsequent bank statement should show it clearing within a few days.
- **Forced cash over/short:** The employee records recurring plug entries that disguise a shortage.

The key diagnostic is that **the book record exists but the cash does not**, so larceny is typically detected by tracing recorded receipts to bank deposits.

### Concealment Techniques

| Technique | Scheme | How It Works | Forensic Indicator |
| --- | --- | --- | --- |
| Not recording the sale | Skimming | No entry is made | Inventory shrinkage; margin decline; low revenue per capacity |
| Under-ringing or price override | Understated sales | Lower amount recorded | Override logs; price realization below list |
| Lapping | Receivables skimming | Later payments applied to earlier accounts | Posting lag; payor and account mismatch; aging deterioration |
| Fraudulent write-off, discount, or credit memo | Receivables skimming | Account cleared without cash | Write-offs on customers who paid; same employee initiating and approving |
| Altering deposit slip or register tape | Cash larceny | Records adjusted to match theft | Slip differs from bank record; tape gaps |
| Check-for-cash substitution | Cash larceny | Cash replaced with checks | Deposit composition differs from receipts journal |
| Forcing cash over/short | Cash larceny | Plug entries absorb shortage | Recurring or patterned over/short entries |
| False voids or refunds after sale | Cash larceny | Recorded receipts reversed | Void clusters; no merchandise returned |
| False deposits in transit | Cash larceny | Fictitious reconciling item | Item not cleared by subsequent bank statement |
| Lookalike bank account | Check skimming | Checks deposited to an unauthorized account | Endorsement anomalies; unrecognized account |
| Destroying or withholding records | All | Evidence removed | Missing sequences, gaps, absent source documents |

### Accounting Effects and Journal Entries

**Example: Journal Entry Comparison**

Assume a $1,000 sale of goods with cost of $600 under a perpetual inventory system. A correct sale increases pre-tax income by $400.

| Scenario | Entries | Pre-Tax Income Effect | Where It Shows |
| --- | --- | --- | --- |
| Correct sale | Dr Cash 1,000; Cr Sales 1,000; Dr COGS 600; Cr Inventory 600 | +400 | n/a |
| Skimmed (unrecorded) | No sale entry. At physical count: Dr Inventory shrinkage (COGS) 600; Cr Inventory 600 | −600 (understated by 1,000) | Inventory shrinkage; lower margin |
| Understated (recorded at 700) | Dr Cash 700; Cr Sales 700; Dr COGS 600; Cr Inventory 600 | +100 (understated by 300) | Price realization; invoice mismatch |
| Cash larceny (recorded, then taken) | Sale entries as correct. At cash count: Dr Cash over/short expense 1,000; Cr Cash 1,000 | −600 (understated by 1,000) | Cash shortage; deposit shortfall |
| Larceny concealed by false void | Sale entries as correct, then Dr Sales returns and allowances 1,000; Cr Cash 1,000 | −600 (understated by 1,000) | Void or return anomalies; no returned goods |

In every scenario the income understatement equals the stolen cash, and the difference between schemes lies in *which account* reveals the loss.

**Statement-level effects:**

- Skimming and understated sales understate revenue, gross profit, and taxable income. Inventory records may overstate quantities until a count corrects them.
- Cash larceny overstates book cash until recognized, then increases expense or contra-revenue.
- Lapping overstates receivables and understates the allowance needed, and it distorts aging analysis.

### Lapping Worked Example

**Example: Lapping Over Three Customer Payments**

Customers A, B, and C owe $1,000, $1,200, and $900 respectively. A clerk handles remittances and posts to the receivables ledger.

| Day | Payor | Amount Received | Posted To | Deposited | Cumulative Stolen | Receivable Accounts Overstated |
| --- | --- | --- | --- | --- | --- | --- |
| 1 | A | $1,000 | none | $0 | $1,000 | A: $1,000 |
| 8 | B | $1,200 | A ($1,000) | $1,000 | $1,200 | B: $1,200 |
| 15 | C | $900 | B ($900) | $900 | $1,200 | B: $300; C: $900 |

**Checks on the numbers:**

- Total received: $1,000 + $1,200 + $900 = $3,100.
- Total deposited: $0 + $1,000 + $900 = $1,900.
- Cumulative theft: $3,100 − $1,900 = $1,200.
- Overstated receivables on Day 15: $300 + $900 = $1,200, which equals the cumulative theft.

**Key insight:** In lapping, the stolen amount equals the overstatement of receivables, and the books balance because cash recorded equals cash deposited.

**Entry on discovery:** Dr Loss from employee theft 1,200; Cr Accounts receivable, B 300; Cr Accounts receivable, C 900.

**Detection signals:** Rising days sales outstanding (DSO), customers disputing statements, payments posted to accounts that do not match the remitter, and posting delays between receipt and application.

$$\text{DSO} = \frac{\text{Average accounts receivable}}{\text{Credit sales}} \times 365$$

### Detection Framework

#### Behavioral and Environmental Red Flags

ACFE research consistently identifies the following behavioral indicators:

- Living beyond one's apparent means (the most commonly observed indicator).
- Financial difficulties, addiction problems, or family and divorce problems.
- Unusually close association with customers or vendors.
- Control issues, such as refusing to delegate, share duties, or take vacations.
- A "wheeler-dealer" attitude, irritability, defensiveness, or suspiciousness.

Environmental red flags include one person controlling receipt, recording, and deposit, no mandatory leave or rotation, no independent reconciliation, frequent cash-versus-check composition changes, and customers complaining about statements.

#### Transactional and Documentary Red Flags

- **Skimming:** Declining cash-sales ratio, missing sequence numbers, shrinkage inconsistent with recorded sales, low revenue per labor hour or per unit of capacity, customers who report not receiving receipts.
- **Understated sales:** Price realization below list, frequent overrides, invoice copies that disagree, unexplained discounts clustered by user.
- **Receivables schemes:** Write-offs followed by customer claims of payment, same-clerk initiation and approval, posting lags, payor and account mismatches, unusual aging patterns.
- **Cash larceny:** Recurring cash shortages, deposits lower than register totals, deposit composition changes, altered or missing tapes, deposits in transit that do not clear.

#### Analytical Procedures

- **Gross margin analysis** by location, period, product line, and cashier or shift.
- **Cash-sales ratio** trends against comparable periods and peer locations.
- **Revenue per unit of capacity or labor hour.**
- **Implied sales and physical-quantity reconciliations** (shown above).
- **DSO and aging analysis** by customer and by clerk.
- **Completeness testing** by matching shipping documents or service records to invoices.

**Example: Completeness Test (Unbilled Shipments)**

```sql
-- PostgreSQL-style syntax; adapt table, column, and function names to your system
SELECT s.shipment_id, s.ship_date, s.customer_id
FROM shipments s
LEFT JOIN sales_invoices i ON i.shipment_id = s.shipment_id
WHERE i.shipment_id IS NULL;
```

#### Proof of Cash

*Refresher:* A **proof of cash** (four-column reconciliation) reconciles opening balance, receipts, disbursements, and closing balance for a period between bank and book records. Unlike a standard bank reconciliation, it tests receipts and disbursements separately.

**Example: Four-Column Proof of Cash (June)**

|  | Balance 5/31 | Receipts | Disbursements | Balance 6/30 |
| --- | --- | --- | --- | --- |
| Per bank statement | $48,000 | $310,000 | $295,000 | $63,000 |
| Deposits in transit, 5/31 | +12,000 | −12,000 |  |  |
| Deposits in transit, 6/30 |  | +9,000 |  | +9,000 |
| Outstanding checks, 5/31 | −20,000 |  | −20,000 |  |
| Outstanding checks, 6/30 |  |  | +15,000 | −15,000 |
| **Adjusted bank** | **$40,000** | **$307,000** | **$290,000** | **$57,000** |
| Per books | $40,000 | $322,000 | $290,000 | $72,000 |
| Difference (books − adjusted bank) | $0 | $15,000 | $0 | $15,000 |

The larceny signal is:

$$L = R_{\text{books}} - R_{\text{adjusted bank}} = 322{,}000 - 307{,}000 = 15{,}000$$

**Output (interpretation):** The books recorded $15,000 more receipts than reached the bank. This is consistent with cash larceny from the deposit, a false deposit in transit, or a lapping-related timing issue, and it requires tracing by deposit and by day. A proof of cash does **not** reveal pure skimming, because skimmed cash appears in neither the books nor the bank.

#### Data Analytics

**Example: Posting Lag by Clerk (Lapping Indicator)**

```sql
-- Illustrative query; date arithmetic and syntax vary by database
SELECT posted_by,
       COUNT(*) AS payments,
       AVG(posted_date - received_date) AS avg_posting_lag_days,
       MAX(posted_date - received_date) AS max_posting_lag_days
FROM cash_receipts
GROUP BY posted_by
ORDER BY avg_posting_lag_days DESC;
```

**Example: Remitter and Account Mismatch**

```sql
-- Mismatches can be legitimate (affiliates, parent companies); treat as leads, not conclusions
SELECT r.receipt_id, r.remitter_name, c.customer_name, r.amount, r.posted_date
FROM cash_receipts r
JOIN customers c ON c.customer_id = r.applied_customer_id
WHERE UPPER(r.remitter_name) <> UPPER(c.customer_name);
```

**Example: Invoice Sequence Gaps**

```sql
SELECT invoice_no + 1 AS gap_start, next_no - 1 AS gap_end
FROM (
  SELECT invoice_no,
         LEAD(invoice_no) OVER (ORDER BY invoice_no) AS next_no
  FROM sales_invoices
) t
WHERE next_no - invoice_no > 1;
```

**Example: Void Rate Against Peer Median (Python)**

The void rate for cashier $i$ is $v_i = \text{voids}_i / \text{transactions}_i$, and the peer ratio is $\rho_i = v_i / \text{median}(v)$.

```python
import pandas as pd

# Illustrative POS summary: one row per cashier
df = pd.DataFrame({
    "cashier_id":   ["C01", "C02", "C03", "C04", "C05"],
    "transactions": [1000, 1000, 1000, 1000, 1000],
    "voids":        [20, 25, 15, 20, 90],
})

df["void_rate"] = df["voids"] / df["transactions"]
peer_median = df["void_rate"].median()
df["ratio_to_median"] = df["void_rate"] / peer_median
df["flag"] = df["ratio_to_median"] >= 3.0   # illustrative threshold

print(df.round(3).to_string(index=False))
```

**Output (illustrative; pandas formatting may vary):**



```
cashier_id  transactions  voids  void_rate  ratio_to_median   flag
       C01          1000     20      0.020             1.00  False
       C02          1000     25      0.025             1.25  False
       C03          1000     15      0.015             0.75  False
       C04          1000     20      0.020             1.00  False
       C05          1000     90      0.090             4.50   True
```

The 3x threshold is a starting heuristic [Inference]. Calibrate it to the data, business type, and transaction mix. Elevated voids can indicate register disbursement fraud, concealment of cash larceny, or legitimate operational issues. Behavior and syntax of the queries and code above may vary across systems and versions.

#### Observation, Surprise Counts, and Surveillance

- **Surprise cash counts** of tills, safes, and imprest funds, with counts performed by someone independent of custody.
- **Mystery shopping or test purchases** to see whether receipts are issued and sales are rung correctly.
- **CCTV review** compared against POS transaction logs, with timing matched to the register clock.
- **Customer confirmations** (positive confirmations) for receivables, mailed by someone independent of the cash function.
- **Bank-side evidence:** Images of deposited checks (front and back) and endorsements, and a confirmation of *all* accounts held in the entity's name or in similar names.
- **Tips:** Tips are historically the most common initial detection method in ACFE studies, which supports a well-publicized hotline.

### Investigation and Evidence

*Refresher:* **Predication** is the totality of circumstances that would lead a reasonable, professionally trained, and prudent individual to believe that a fraud has occurred, is occurring, or will occur. Investigations should not begin without it.

```mermaid
flowchart TD
    A[Red flag or tip received] --> B{Predication established?}
    B -- No --> C[Document and monitor]
    B -- Yes --> D[Define scope and engage counsel]
    D --> E["Preserve evidence: POS logs, CCTV, bank records"]
    E --> F["Covert analytics: reconciliations, ratios, data tests"]
    F --> G{Pattern supports hypothesis?}
    G -- No --> H[Revise hypothesis or close with documentation]
    G -- Yes --> I[Interview corroborating witnesses]
    I --> J[Interview suspect]
    J --> K[Quantify loss and report]
    K --> L[Remediate controls, recover, refer]
```

**Evidence priorities:**

- Preserve time-sensitive evidence immediately. CCTV is often overwritten within weeks, and POS or system logs may be purged on a schedule.
- Maintain chain of custody for physical documents and for forensic images of POS terminals and workstations.
- Collect register tapes, Z-reports, deposit slips, mail logs, bank statements and check images, receipts journals, customer correspondence, and approval records.
- Obtain third-party bank records through proper legal process.

**Interview sequence:** Interview neutral third parties and corroborating witnesses first, then possible co-conspirators, and the primary suspect last. An admission-seeking interview should occur only after the evidence has been analyzed.

**Legal and procedural considerations:**

- Engage legal counsel before significant steps. Counsel can structure the work to preserve privilege.
- In some jurisdictions, corporate counsel gives an **Upjohn warning**, which clarifies that counsel represents the company and that the privilege belongs to the company.
- Unionized employees may have representation rights in investigatory interviews (for example, *Weingarten* rights in the United States).
- Monitoring, CCTV, and data review may be restricted by privacy law (for example, GDPR). Requirements vary by jurisdiction.
- Avoid accusations that could create defamation or wrongful termination exposure.

### Loss Quantification, Reporting, and Remediation

#### Quantification Methods

| Method | Basis | Typical Use |
| --- | --- | --- |
| Direct document tracing | Receipts vs. deposits vs. ledger | Cash larceny, lapping |
| Implied sales or capacity analysis | Independent physical or cost data | Unrecorded or understated sales |
| Comparison to prior periods or peer locations | Historical or benchmark ratios | Skimming when direct evidence is lacking |
| Net worth method (indirect) | Unexplained increase in the suspect's wealth | Corroborating unexplained income |
| Customer confirmation and reconstruction | Customer-side payment records | Receivables skimming |

The net worth method estimates unexplained income:

$$\text{Unexplained income} = \Delta\text{Net worth} + \text{Living expenses} - \text{Known legitimate income}$$

This is circumstantial and generally used to corroborate other evidence rather than stand alone.

#### Financial Reporting and Compliance

- **Error correction:** If prior-period statements are materially misstated, US GAAP (ASC 250) and IFRS (IAS 8) require correction of the error. Immaterial errors are corrected in the current period.
- **Materiality:** SEC Staff Accounting Bulletin 99 notes that qualitative factors can make small misstatements material, including those that involve concealment or management involvement.
- **Loss recognition:** Record the theft loss when identified. Under US GAAP an insurance recovery is generally recognized when realization is probable, limited to the loss recognized. IFRS (IAS 37) requires a reimbursement to be virtually certain. Facts and policy terms matter.
- **Internal control reporting:** For public companies, Sarbanes-Oxley Section 302 requires certifying officers to disclose to the auditors and the audit committee any fraud, material or not, that involves management or employees with a significant role in internal control over financial reporting. Section 404 addresses management's assessment of that control.
- **Tax:** Unreported revenue creates an underpayment. Theft losses are generally deductible in the period discovered, reduced by any reasonable prospect of recovery. Rules vary by jurisdiction, and tax advice should be obtained.
- **Insurance:** Crime or fidelity coverage typically requires timely notice and a documented proof of loss. Policy terms vary.

### Prevention and Control Design

| Control | Primary Target | Type |
| --- | --- | --- |
| Segregation of custody, recording, authorization, and reconciliation | All schemes | Preventive |
| Pre-numbered receipts and tickets, with sequence accounting | Skimming | Preventive and detective |
| POS configuration: itemized entry, override approval, locked clock, receipt prompts | Understated sales | Preventive |
| Dual-custody mail opening and an independent mail log | Receivables skimming | Preventive |
| Immediate restrictive endorsement ("for deposit only") or lockbox | Check skimming | Preventive |
| Daily, intact deposits verified to bank | Cash larceny | Preventive and detective |
| Independent bank reconciliation and periodic proof of cash by someone without cash access | Larceny, lapping | Detective |
| Mandatory vacation and job rotation | Lapping | Detective |
| Independent statement mailing and customer confirmations | Receivables schemes | Detective |
| Write-off and credit memo approval by someone independent of cash handling | Fraudulent write-offs | Preventive |
| Surprise counts and mystery shopping | Skimming, larceny | Detective |
| CCTV with POS integration | All register schemes | Preventive and detective |
| Exception reporting and continuous analytics | All schemes | Detective |
| Whistleblower hotline | All schemes | Detective |
| Fidelity bond or crime insurance | All schemes | Risk transfer (not a control) |
| Visible "receipt policy" signage and customer-facing displays | Skimming | Deterrent |

*Refresher:* The **COSO Internal Control—Integrated Framework (2013)** has five components (control environment, risk assessment, control activities, information and communication, monitoring) and 17 principles. Principle 8 addresses assessing fraud risk. COSO and the ACFE also jointly published a Fraud Risk Management Guide (2016). Cash receipt controls belong in control activities, and the perception of detection strengthens the control environment.

### Audit and Assurance Perspective

- Standards on auditor responsibilities for fraud (AICPA AU-C 240, PCAOB AS 2401, and ISA 240) require professional skepticism and a presumed risk of fraud in revenue recognition, which is rebuttable. The presumption is framed around improper revenue recognition, and the direction of the misstatement depends on incentives.
- Financial statement audits are not designed to detect immaterial fraud. Small, recurring skimming schemes may be below the materiality threshold and are hard for auditors to detect.
- Useful audit responses include revenue completeness analytics, shipping-to-invoice matching, cutoff tests, subsequent cash receipts testing, deposit-in-transit clearing, confirmations, and unpredictability in procedures.

### Industry Patterns

- **Retail and restaurants:** Register-based skimming, voids, under-ringing, and tip handling. Key tests include implied sales, void and discount analytics, and CCTV.
- **Healthcare:** Co-pays and patient overpayments collected at the front desk, and payments on account.
- **Nonprofits and religious organizations:** Collections counted by one or two people with no independent verification.
- **Government and public agencies:** Utility, fee, parking, and permit payments, often with legacy cash controls.
- **Distribution and services:** Counter sales and on-account remittances, dual-version invoices, and cash collected by field staff.
- **Small businesses:** One or two people hold all duties, so compensating controls such as owner review of bank activity matter.

### Common Pitfalls and Misconceptions

- **"The books balance, so nothing is wrong."** Skimming leaves books in balance by design.
- **"Bank reconciliation will catch it."** A reconciliation performed by someone with cash access, or one that compares only recorded cash to the bank, will not detect skimming and may not detect lapping.
- **"Cash over/short is small, so it is immaterial."** Recurring patterns in one person's till are an indicator regardless of size.
- **Treating analytics as proof.** Variances show where to look, not who did it or whether it was intentional.
- **Interviewing too early.** An early interview alerts the suspect and can result in destroyed evidence.
- **Ignoring non-sales receipts.** Vendor refunds, rebates, and scrap proceeds often have no expectation and no control.
- **Assuming electronic payment eliminates the risk.** Electronic channels shift the risk (refunds to personal cards, redirected remittances, suppression software) rather than removing it.

**Conclusion**

Skimming, cash larceny, and understated sales share one objective, diverting incoming cash, but they differ in what the accounting records reveal. Skimming and understated sales are off-book or partially recorded, so detection depends on independent expectations such as inventory, capacity, third-party data, and customer evidence. Cash larceny is recorded, so detection depends on tracing custody through deposits, counts, and reconciliations. Lapping, fraudulent write-offs, false voids, and forced over/short entries are the main concealment techniques to test for. An effective program combines segregation of duties, independent reconciliation, mandatory leave, surveillance, analytics, and a credible hotline. It also combines disciplined investigation, quantification methods suited to the scheme, and accurate financial reporting, tax, and insurance treatment once a loss is identified.

**Related Topics**

- Billing schemes (shell companies, pass-through, personal purchases)
- Check tampering and forged endorsements
- Register disbursement schemes (false refunds and false voids)
- Payroll and expense reimbursement schemes
- Inventory and non-cash asset misappropriation
- Revenue recognition fraud (premature and fictitious revenue)
- Bank reconciliation and proof of cash techniques
- Digital analysis and Benford's Law
- Indirect methods of proving income (net worth, expenditure, bank deposit)
- Fraud risk assessment and the COSO Fraud Risk Management Guide
- Whistleblower programs and hotlines
- Fidelity bonds and crime insurance claims
- Loss quantification and litigation support
- Fraud interview and admission-seeking techniques
- Electronic sales suppression and forensic analysis of POS systems