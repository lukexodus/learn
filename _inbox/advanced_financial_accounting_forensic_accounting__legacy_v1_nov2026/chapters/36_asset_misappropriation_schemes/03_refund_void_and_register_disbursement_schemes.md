## Refund, Void, and Register Disbursement Schemes


### Overview and Classification

**Register disbursement schemes** are fraudulent disbursements in which an employee with access to a point-of-sale (POS) terminal or cash register removes cash from the till and records a fictitious or altered transaction, such as a refund or void, so the withdrawal looks legitimate.

In the Association of Certified Fraud Examiners (ACFE) Occupational Fraud and Abuse Classification System (the "Fraud Tree"), they sit here:

- Occupational Fraud
  - Asset Misappropriation
    - Cash
      - Fraudulent Disbursements
        - **Register Disbursements**: **False Refunds** and **False Voids**

Two neighboring concepts need a quick definition:

- **Skimming** is the theft of cash before it is recorded in the books. The sale never appears.
- **Cash larceny** is the theft of cash after it has been recorded. It leaves a shortage the thief must hide.

Register disbursements are different from both. The theft is recorded on the register as a disbursement (a refund or void), so the drawer reconciles even though the cash is gone. The scheme is a concealment mechanism built into the transaction itself.

Register disbursement schemes have historically accounted for a small share of occupational fraud cases and usually carry smaller median losses than billing or payroll schemes. Exact percentages vary by edition of the ACFE *Report to the Nations*. They persist because they are easy to execute, require little technical sophistication, and hide in high-volume, low-value transaction streams.

### Point-of-Sale Mechanics Relevant to Fraud

Understanding the register's transaction types and control points is a prerequisite for understanding the fraud.

| POS Function | Legitimate Purpose | Fraud Exposure |
| --- | --- | --- |
| Sale | Record item, price, tender | Underring, non-scan (sweethearting) |
| Refund / Return | Reverse a completed sale; pay customer back | Fictitious refund, inflated refund, refund to accomplice |
| Void (line item) | Remove an item before the transaction closes | Item voided after payment |
| Void (transaction) / Post-void | Cancel an entire transaction | Cancel after customer pays and leaves |
| No-sale | Open drawer without sale (making change) | Access drawer for theft |
| Discount / Price override | Authorized markdowns | Fictitious discounts |
| Paid-out | Pay vendor or petty expense from drawer | Fictitious paid-out vouchers |
| Cash-back / Pickup | Move cash to safe | Understated pickups |
| Z-report / X-report | End-of-day / mid-day totals | Manipulated or withheld reports |
| Electronic journal | Time-sequenced transaction log | Evidence source; may be edited if access is weak |

**Expected drawer cash.** At cash-out, the register computes what the drawer should hold:

$$E = F + S_c - R_c - P_o$$

where $F$ is the opening float, $S_c$ is cash sales (including cash tendered less change), $R_c$ is cash refunds, and $P_o$ is paid-outs. The **variance** is:

$$V = C - E$$

where $C$ is the counted cash. A false refund or false void reduces $E$ by exactly the amount stolen, so $V = 0$ and no shortage appears. This is the central reason these schemes survive routine over/short monitoring.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 330" width="760" height="330" role="img" aria-label="False refund drawer reconciliation (svg_diagram)">
<title>False Refund Drawer Reconciliation (svg_diagram)</title>
<rect x="0" y="0" width="760" height="330" fill="#ffffff" stroke="#cccccc" />
<text x="380" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">False Refund Drawer Reconciliation (svg_diagram)</text>
<rect x="20" y="55" width="220" height="125" rx="8" fill="#e8f1fb" stroke="#2b6cb0" stroke-width="2" />
<text x="130" y="80" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Register Z-Report</text>
<text x="35" y="105" font-family="Arial, sans-serif" font-size="13" fill="#111111">Opening float: USD 200</text>
<text x="35" y="125" font-family="Arial, sans-serif" font-size="13" fill="#111111">+ Cash sales: USD 1,000</text>
<text x="35" y="145" font-family="Arial, sans-serif" font-size="13" fill="#111111">- Cash refunds (false): USD 120</text>
<text x="35" y="168" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">= Expected cash: USD 1,080</text>
<rect x="270" y="55" width="220" height="125" rx="8" fill="#eef7ee" stroke="#2f855a" stroke-width="2" />
<text x="380" y="80" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Physical Drawer Count</text>
<text x="285" y="110" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Cash counted: USD 1,080</text>
<text x="285" y="135" font-family="Arial, sans-serif" font-size="13" fill="#111111">Cashier removed USD 120 and</text>
<text x="285" y="153" font-family="Arial, sans-serif" font-size="13" fill="#111111">logged it as a customer refund</text>
<rect x="520" y="55" width="220" height="125" rx="8" fill="#fff8e1" stroke="#b7791f" stroke-width="2" />
<text x="630" y="80" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Reconciliation Result</text>
<text x="535" y="110" font-family="Arial, sans-serif" font-size="13" fill="#111111">Counted - Expected = 0</text>
<text x="535" y="132" font-family="Arial, sans-serif" font-size="13" fill="#111111">No overage or shortage</text>
<text x="535" y="154" font-family="Arial, sans-serif" font-size="13" fill="#111111">No exception triggered</text>
<line x1="240" y1="117" x2="268" y2="117" stroke="#444444" stroke-width="2" marker-end="url(#arr)" />
<line x1="490" y1="117" x2="518" y2="117" stroke="#444444" stroke-width="2" marker-end="url(#arr)" />
<rect x="20" y="205" width="720" height="105" rx="8" fill="#fdecea" stroke="#c53030" stroke-width="2" />
<text x="380" y="230" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Concealed Loss</text>
<text x="40" y="255" font-family="Arial, sans-serif" font-size="13" fill="#111111">True economic loss: USD 120 of cash. No customer received it.</text>
<text x="40" y="275" font-family="Arial, sans-serif" font-size="13" fill="#111111">Discoverable only through transaction-level tests: refund with no original sale,</text>
<text x="40" y="293" font-family="Arial, sans-serif" font-size="13" fill="#111111">refund rate outliers by cashier, phantom inventory returns, and video review.</text>
</svg>

### Scheme Taxonomy

#### False Refunds

A **false refund** is a refund transaction recorded for a return that did not occur, or that occurred under false pretenses. The perpetrator keeps the cash paid out.

Common variants:

1. **Fictitious refund with no customer.** The cashier rings a return for merchandise no one brought back and takes the refund amount from the drawer.
2. **Refund against a real receipt.** The cashier uses a genuine receipt left behind by a customer, found in the trash, or kept from an earlier sale, and refunds an item that was never returned.
3. **Overstated refund.** The customer returns an item, but the cashier records a higher amount or an additional item and pockets the difference.
4. **Refund to the perpetrator's or an accomplice's payment card.** The refund is credited to a card the employee controls instead of paying cash. This leaves a payment-processor trail that is often the key forensic artifact.
5. **Store credit or gift card conversion.** The refund is issued as store credit or a gift card, which is later used or sold. This avoids a drawer shortage entirely.
6. **Return of stolen or non-purchased merchandise.** An accomplice or the employee returns goods that were stolen, taken from shelves, or bought elsewhere, and receives cash or credit. Here the merchandise physically exists, but the "sale" being reversed never happened.
7. **Threshold avoidance.** The employee splits refunds into amounts below the manager-approval limit.
8. **Return-to-stock manipulation.** The system restocks the phantom return, so the inventory record is overstated until a physical count exposes it.

#### False Voids

A **false void** cancels a legitimate sale after the customer has paid, and the cashier keeps the cash. Because the sale is voided, the register's expected cash falls by the same amount as the cash taken, so the drawer reconciles.

The typical sequence:

1. The cashier rings the sale and collects cash from the customer.
2. The customer leaves with the merchandise, with or without a receipt.
3. The cashier voids the sale (or specific line items) and removes the cash.
4. Void paperwork is attached to the customer's receipt, if the process requires it.

Void procedures often require the customer's copy of the receipt as support. Perpetrators therefore either keep receipts that customers abandoned or decline, or ring sales without printing a receipt for the customer.

Variants include:

- **Line-item voids** after tender, which reduce the total by smaller, less conspicuous amounts.
- **Post-void abuse**, where a closed transaction is cancelled using a manager code that was observed, shared, or left logged in.
- **Void to conceal skimming.** The cashier rings and voids a transaction so the receipt numbering sequence stays intact, then keeps the cash from an earlier unrecorded sale.
- **Training-mode or test-mode transactions.** Sales are rung where the system does not post revenue to the ledger. This depends on the POS configuration.

#### Related Register Manipulations

| Manipulation | Mechanism | Relationship to Register Disbursements |
| --- | --- | --- |
| No-sale abuse | Drawer opened with no transaction | Enables cash removal; usually paired with skimming |
| Fictitious paid-outs | False vouchers for petty cash or vendor payments | Disbursement recorded on register; supported by fake documents |
| Fraudulent discounts / coupons | Discount keyed for non-existent coupon, with cash removed | Reduces cash sale value while the thief keeps the difference |
| Sweethearting | Cashier gives goods to a friend without scanning or at reduced price | Loss of merchandise rather than cash; same POS exposure |
| Underringing | Item rung at lower price, difference pocketed | Shifts toward skimming |
| Cash-back / pickup manipulation | Understated drawer pickups | Cash larceny with register concealment |

### Accounting Mechanics and Financial Statement Effects

**Normal sale** (cash, with perpetual inventory):

- Dr Cash; Cr Sales Revenue
- Dr Cost of Goods Sold (COGS); Cr Inventory

**Legitimate refund** of a resalable item:

- Dr Sales Returns and Allowances (contra-revenue); Cr Cash
- Dr Inventory; Cr COGS

**Void:** a transaction cancelled before completion nets to zero. A post-void after tender reverses the sale entries and, in many systems, the inventory movement.

**Effects of the fraud on the records:**

| Scheme | Cash | Revenue / Contra-Revenue | Inventory Record | Observable Symptom |
| --- | --- | --- | --- | --- |
| False refund (restocked) | Reduced by refund; drawer balances | Sales Returns and Allowances inflated | Overstated vs. physical (phantom stock) | Return rate spike; shrink at count |
| False refund (card or store credit) | No drawer effect | Returns inflated | Overstated | Payment-processor or gift-card trail |
| False void | Reduced by voided amount; drawer balances | Net revenue understated | Goods gone but record shows on hand | Void rate spike; shrink at count |

**Example**

A cashier fabricates a refund of $120 for an item with cost $78 that never came back.

- Entry 1: Dr Sales Returns and Allowances $120; Cr Cash $120
- Entry 2: Dr Inventory $78; Cr COGS $78 (phantom restock)
- At the next physical count: Dr Inventory Shrinkage $78; Cr Inventory $78

Net expense across the entries is $120 + (−$78) + $78 = $120, which equals the cash stolen. The fraud first appears as inflated contra-revenue, and the inventory discrepancy surfaces later.

**Loss quantification** for a suspected cashier $i$ can be estimated against peer behavior:

$$\hat{L}_i = \max\left(0,\; n_i^{ref} - \tilde{\rho}\, n_i^{txn}\right)\times \bar{a}_i$$

where $n_i^{ref}$ is the cashier's refund count, $\tilde{\rho}$ is the peer median refund rate, $n_i^{txn}$ is the cashier's transaction count, and $\bar{a}_i$ is the cashier's average refund amount. [Inference] This is an *excess-over-baseline* estimate, not proof of loss. Each flagged transaction still needs individual verification.

### Process Flow with Fraud Points and Controls

```mermaid
flowchart TD
    A["Refund or void request at POS"] --> B{"Original transaction located in system?"}
    B -- "No" --> C["Receipt-less return policy applies"]
    B -- "Yes" --> D{"Merchandise physically presented?"}
    C --> E{"Amount above approval threshold?"}
    D -- "No" --> F["FRAUD POINT: refund with no returned item"]
    D -- "Yes" --> E
    E -- "Yes" --> G["Supervisor approval with separate credentials"]
    E -- "No" --> H["Cashier completes transaction"]
    G --> H
    H --> I{"Refund tender matches original tender?"}
    I -- "No: cash or alternate" --> J["FRAUD POINT: cash or card diversion"]
    I -- "Yes" --> K["Return to stock or damage queue"]
    J --> K
    K --> L["End-of-shift Z-report and drawer count"]
    L --> M{"Exception report reviewed independently?"}
    M -- "No" --> N["Scheme goes undetected"]
    M -- "Yes" --> O["Investigate outliers and match to video"]
```

### Red Flags

**Transaction and data red flags**

- Refund or void counts, amounts, or rates for one cashier far above peers on the same shifts or at the same store
- Refunds with no linked original sale, or matched to a sale from another store or another cashier
- Refunds immediately followed by a cash-out, drawer pickup, or the cashier's departure
- Refund amounts clustered just below the approval threshold
- Repeated refunds to the same card, to cards matching employee names or addresses, or to the same gift card
- Voids processed after tender finalization, especially cash tender
- High ratio of cash-tender voids to card-tender voids
- Gaps or reordering in transaction sequence numbers, or missing journal tape sections
- Frequent no-sale drawer openings
- Refunds on items with low stock counts that then appear in the inventory record as returned
- Voided-transaction receipts without customer signature, or with missing supervisor approval

**Behavioral red flags**

- Cashier reluctant to take vacation or rotate registers
- Cashier prefers closing shifts or working when management is absent
- Cashier insists on handling returns or voids personally
- Cashier keeps receipts or void slips that customers left behind
- Lifestyle inconsistent with pay, or financial pressure

### Detection: Data Analytics

**Core metrics**

- Refund rate: $\rho_i = \dfrac{n_i^{ref}}{n_i^{txn}}$
- Void rate: $\nu_i = \dfrac{n_i^{void}}{n_i^{txn}}$
- Cash-void exposure: voided cash tender amount divided by total cash tender

**Outlier scoring.** Small peer groups and a single large outlier distort the mean and standard deviation, so a standard z-score can mask the very cashier being tested. A robust alternative is the modified z-score using the median and the median absolute deviation (MAD):

$$M_i = \frac{0.6745\,(x_i - \tilde{x})}{\mathrm{MAD}}$$

where $\mathrm{MAD} = \mathrm{median}(|x_i - \tilde{x}|)$. A common screening rule flags $|M_i| > 3.5$. [Inference] That cutoff is a convention for screening, not a statistical proof of wrongdoing, and it behaves poorly with very small peer groups or when MAD is near zero.

**Analytic tests**

| Test | Logic | Indicator |
| --- | --- | --- |
| Refund rate by cashier | Compare refund counts and amounts to peers | Statistical outlier |
| Orphan refunds | Refund lines with no original transaction ID | Receipt-less abuse |
| Tender mismatch | Cash refund on a card-tendered original sale | Diversion |
| Threshold clustering | Histogram of refund amounts near limit | Approval avoidance |
| Post-tender voids | Voids occurring after tender and print | False void |
| Time-gap analysis | Interval between sale and void | Very short gaps are routine, but gaps after the customer would have left are suspicious |
| Void-before-cash-out | Voids in the last N minutes of a shift | Cleanup before reconciliation |
| Same-card refunds | Repeated credits to one PAN token | Accomplice or employee card |
| Supervisor concentration | Same approver for one cashier's exceptions | Collusion or shared credentials |
| Sequence integrity | Missing or duplicate transaction numbers | Deleted or hidden records |
| Phantom inventory | Refund restock units vs. physical count | Fictitious returns |
| Video matching | Link POS exception to CCTV timestamp (exception-based reporting) | Customer absent or no merchandise |

**Example**

SQL for per-cashier exception ratios (PostgreSQL syntax; table and column names are illustrative and will differ by POS system):

```sql
SELECT
    cashier_id,
    COUNT(*)                                        AS txn_cnt,
    COUNT(*) FILTER (WHERE txn_type = 'REFUND')     AS refund_cnt,
    COUNT(*) FILTER (WHERE txn_type = 'VOID')       AS void_cnt,
    COALESCE(SUM(amount) FILTER (WHERE txn_type = 'REFUND'), 0) AS refund_amt,
    ROUND(100.0 * COUNT(*) FILTER (WHERE txn_type = 'REFUND') / COUNT(*), 2) AS refund_rate_pct
FROM pos_transactions
WHERE txn_date >= DATE '2026-01-01'
  AND txn_date <  DATE '2026-07-01'
  AND store_id = 'S014'
GROUP BY cashier_id
ORDER BY refund_rate_pct DESC;
```

Python (pandas) for robust outlier scoring:

```python
import pandas as pd

df = pd.DataFrame({
    "cashier": ["A", "B", "C", "D", "E"],
    "txns":    [1200, 1150, 1300, 1100, 1250],
    "refunds": [18, 16, 20, 15, 75],
})

df["refund_rate_pct"] = 100 * df["refunds"] / df["txns"]

median = df["refund_rate_pct"].median()
mad = (df["refund_rate_pct"] - median).abs().median()

df["modified_z"] = 0.6745 * (df["refund_rate_pct"] - median) / mad
df["flag"] = df["modified_z"].abs() > 3.5

print(df.round(2))
```

**Output**

| cashier | txns | refunds | refund_rate_pct | modified_z | flag |
| --- | --- | --- | --- | --- | --- |
| A | 1200 | 18 | 1.50 | 0.00 | False |
| B | 1150 | 16 | 1.39 | -0.67 | False |
| C | 1300 | 20 | 1.54 | 0.24 | False |
| D | 1100 | 15 | 1.36 | -0.85 | False |
| E | 1250 | 75 | 6.00 | 27.92 | True |

Cashier E's rate is four times the peer median. If E's average refund is $68, the excess over the 1.50\% baseline is about $75 - 0.015 \times 1250 \approx 56$ refunds, or roughly $3,800. [Inference] This is a lead for targeted transaction review, not a finding of fraud. Legitimate explanations include assignment to a returns desk, store policy differences, or a defective product batch.

### Investigation Procedures

1. **Preserve data first.** POS electronic journals, audit logs, and CCTV footage often have short retention periods. Issue a preservation request or legal hold immediately. Export and hash source data, and document chain of custody.
2. **Define scope and hypotheses.** Identify suspect cashiers, registers, stores, and date ranges, and state which scheme variant is suspected.
3. **Run population-level analytics** (see the test table above) to build a prioritized transaction list.
4. **Examine source documents.** Collect void slips, refund vouchers, customer signatures, supervisor approvals, and the physical receipts attached to voids.
5. **Corroborate with independent evidence.**
   - Match flagged transactions to CCTV for customer presence and merchandise.
   - Contact refund recipients or verify card ownership through the processor.
   - Count physical inventory for restocked "returns."
   - Trace gift cards or store credits to redemption.
6. **Quantify the loss** transaction by transaction, and separate verified items from statistical estimates.
7. **Interview.** Interview witnesses and supervisors first and the subject last. Use open questions, avoid accusation until the evidence is assembled, and document statements. Consult legal counsel on local labor, privacy, and union requirements. Rules on recording, video use, and employee representation vary by jurisdiction.
8. **Report and remediate.** Prepare a findings report that distinguishes facts from inferences. Evaluate referral to law enforcement, civil recovery, and notice under any fidelity bond or crime insurance policy within its stated time limits.

### Controls

| Control | Type | Addresses |
| --- | --- | --- |
| Unique individual POS credentials; no shared logins | Preventive | Accountability for every transaction |
| System-enforced supervisor approval for refunds above a threshold and for post-tender voids | Preventive | Unilateral false refunds and voids |
| Refund must link to original transaction and original tender | Preventive | Orphan refunds, cash diversion |
| Physical inspection of returned merchandise before refund | Preventive | Fictitious returns |
| Supervisors cannot approve their own transactions | Preventive | Collusion and self-approval |
| Restrict no-sale, price override, and training-mode functions by role | Preventive | Drawer access abuse |
| Customer-facing display and receipt-on-every-sale policy | Preventive | Underrings and void abuse |
| Independent daily reconciliation by someone other than the cashier | Detective | Concealment in drawer |
| Exception reports on refund, void, no-sale, and discount rates | Detective | Outliers |
| POS-to-CCTV exception-based review | Detective | Refund without customer, void after departure |
| Periodic inventory counts with shrink analysis by SKU and store | Detective | Phantom stock, unrecorded goods loss |
| Mandatory vacation and register rotation | Detective | Schemes that depend on continuous presence |
| Anonymous reporting hotline | Detective | Tips (historically the most common detection method for occupational fraud) |

Controls shift behavior. When refunds are forced back to the original card, perpetrators move toward cash, store credit, and receipt-less returns. Controls should be reviewed as fraud patterns shift.

### Sector Variations

| Setting | Typical Variant |
| --- | --- |
| Retail | Receipt-less returns, restocked phantom returns, post-void after customer leaves |
| Restaurants and hospitality | Voided or comped checks after payment, open-check manipulation, void of paid items |
| Convenience / fuel | Pump prepay refunds, no-sale drawer access, lottery or cigarette voids |
| Banking | Teller reversals and fee-waiver abuse [Inference: control structures differ from retail registers] |
| Healthcare and utilities | Fictitious patient or customer credit balance refunds |
| E-commerce / call center | Employee-issued refunds to personal cards through customer-service portals |
| Ticketing, parking, transit | Voided tickets and receipts, cash retained |

### Accounting and Audit Considerations

- **Revenue recognition.** Under ASC 606 (US GAAP) and IFRS 15, entities recognize a refund liability for consideration expected to be returned. Fraudulent returns can distort the historical return rates used to estimate that liability, so auditors should consider whether return-rate data has been contaminated.
- **Analytical procedures.** Compare returns and allowances as a percentage of sales by store, period, and register. Investigate departures from trend and from comparable stores.
- **Internal control over financial reporting.** In an integrated audit, refund and void authorization controls over cash receipts can be tested as part of the revenue and cash cycles. Deficiencies in approval or reconciliation controls may be significant depending on magnitude and likelihood.
- **Manipulation versus misappropriation.** The same account (returns and allowances) can also be affected by management-level earnings manipulation, such as post-period return reversals. Direction of cash flow, who benefits, and the level of the actor help distinguish theft from financial reporting fraud.

### Distinguishing Related Schemes

| Feature | Skimming | False Refund | False Void | Cash Larceny |
| --- | --- | --- | --- | --- |
| Sale recorded? | No | Yes (and reversed) | Yes (then cancelled) | Yes |
| Disbursement recorded on register? | No | Yes | Yes (as void) | No |
| Drawer shortage? | No | No | No | Yes, unless concealed |
| Primary forensic evidence | Reconciliation of inventory to sales | Refund outliers, orphan refunds | Post-tender voids, sequence gaps | Over/short, count differences |

**Key Points**

- Register disbursement schemes are recorded as disbursements, so the register total and the drawer balance agree. Over/short monitoring alone will not detect them.
- False refunds extract cash, card credit, or store credit for returns that never happened. False voids cancel a paid sale and keep the cash.
- The detection signal is at the transaction and cashier level: refund and void rates, orphan refunds, post-tender voids, tender mismatches, and approver patterns.
- Inventory records can reveal these schemes. Phantom restocks and unrecorded merchandise departures create shrink that does not reconcile to sales.
- Controls reduce exposure by requiring independent approval, linking refunds to original sales and tenders, and enforcing separate credentials. Reviewing exception data independently of the cashier closes the loop.
- Statistical outliers are leads, not proof. Confirm each flagged transaction with documents, video, and third-party evidence before drawing conclusions.
- System behavior and reporting vary by POS platform and configuration, so verify how a specific system records voids, refunds, and training-mode activity.

**Conclusion**

Refund, void, and register disbursement schemes exploit the trust placed in routine point-of-sale exceptions. Because each theft is recorded as a normal-looking disbursement, detection depends on analyzing exception transactions by cashier, linking them to original sales and tenders, and corroborating with inventory counts and video. Preventive controls that enforce independent approval and original-tender refunds raise the cost of the scheme, while continuous exception analytics supply the detective layer.

**Related Topics**

- Skimming schemes (sales and receivables)
- Cash larceny and cash-on-hand theft
- Sweethearting and underringing
- Gift card and store credit fraud
- Return fraud and organized retail crime
- Inventory shrinkage analysis and phantom inventory
- Exception-based reporting and POS-to-video analytics
- Robust statistical outlier methods for fraud screening
- Segregation of duties in cash handling
- ASC 606 refund liabilities and returns reserves
- Interviewing techniques and evidence handling in fraud examinations