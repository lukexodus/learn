## Improper Asset Valuation including Inventory, Receivables, and Goodwill


### Overview

**Improper asset valuation** is a category of financial statement fraud in which assets are reported at amounts higher than the applicable accounting framework (US GAAP or IFRS) supports. The assets may be fictitious, may not belong to the entity, or may be real but recorded above their recoverable value. Because every asset overstatement must be balanced by an overstatement of equity or an understatement of liabilities, the scheme inflates net worth and, in most cases, current-period income.

The ACFE fraud taxonomy places this category within **net worth/net income overstatements**. The most common targets are:

- **Inventory**: inflated quantities, inflated unit costs, or missing write-downs for obsolete and slow-moving goods.
- **Accounts receivable**: fictitious balances, understated allowances for credit losses, and delayed write-offs.
- **Goodwill and acquired intangibles**: overstated allocation of purchase price, optimistic impairment testing, and reserves created in acquisition accounting and later released.
- **Other assets**: property, plant, and equipment (PP&E) impairment avoidance, fair-valued investments, deferred tax assets, and cash and related-party balances.

Asset valuation is vulnerable to manipulation because most of the judgment sits in estimates: net realizable value, expected credit losses, discount rates, and cash flow forecasts. Estimates have wide acceptable ranges, and a biased estimate is hard to distinguish from an honest one without evidence of intent.

**Key Points**

- Overstated assets always have a balancing effect: $\Delta E=\Delta A-\Delta L$. With liabilities unchanged, equity rises by the full asset overstatement.
- Misstatements reaching income through an expense (cost of goods sold, bad debt expense, or an impairment charge) behave differently from pure balance sheet overstatements. Inventory overstatements reverse in the following period unless they grow. Goodwill overstatements can persist for years because impairment is tested rather than amortized.
- The classic analytical signature is a divergence: asset balances growing faster than the activity that should drive them (inventory vs. cost of sales, receivables vs. revenue, goodwill vs. earnings power), accompanied by flat or improving margins and reserves that shrink as a share of the asset.
- Forensic detection combines ratio and trend analysis, physical and third-party evidence (counts, confirmations, subsequent cash), independent re-performance of estimates (re-aged receivables, recomputed net realizable value, reperformed discounted cash flow models), and evidence of intent.
- Standards, thresholds, and effective dates change. Verify current text before citing any paragraph reference in a report or testimony.

---

### Conceptual Foundations

#### Measurement Bases

| Asset | US GAAP subsequent measurement | IFRS subsequent measurement | Principal judgment |
| --- | --- | --- | --- |
| Inventory | Lower of cost and net realizable value (NRV) for FIFO and average cost; lower of cost or market for LIFO and the retail method. A write-down creates a new cost basis and is not reversed. | Lower of cost and NRV. Write-downs are reversed (up to the original write-down) when NRV recovers. | NRV estimates, obsolescence, overhead absorption |
| Trade receivables | Amortized cost less an allowance for expected credit losses (ASC 326-20, the current expected credit loss or CECL model) | Amortized cost less expected credit loss allowance (IFRS 9, simplified approach with lifetime losses for trade receivables) | Loss rates, forward-looking adjustments, collectability |
| Goodwill | Cost less impairment. Public entities do not amortize. A private company alternative permits amortization. | Cost less impairment. No amortization. No reversal of goodwill impairment. | Reporting unit or cash-generating unit definition, forecasts, discount rate |
| Long-lived assets | Cost less depreciation, tested for impairment when indicators exist: undiscounted cash flows first, then fair value | Cost less depreciation, tested against recoverable amount when indicators exist | Indicators, useful life, cash flow estimates |
| Fair-valued investments and derivatives | Fair value (ASC 820) | Fair value (IFRS 13) | Level 3 inputs, model choice |
| Deferred tax assets | Valuation allowance if realization is not more likely than not | Recognized only to the extent future taxable profit is probable | Forecast taxable income |

The **fair value hierarchy** classifies inputs: Level 1 uses quoted prices in active markets for identical items, Level 2 uses other observable inputs, and Level 3 uses unobservable inputs from management's own assumptions. Level 3 measurements carry the highest manipulation risk because no market price constrains the amount.

#### Accounting Equation and Income Effects

For any asset overstated by $\Delta A$ with no change in liabilities:

$$\Delta E=\Delta A$$

The income statement effect depends on the asset type:

- **Inventory**: the year-end overstatement reduces cost of goods sold in that year and increases it in the next.
- **Receivables**: an understated allowance understates bad debt expense. The effect accumulates until write-offs force recognition.
- **Goodwill**: avoiding an impairment defers a charge. The reporting unit keeps carrying the asset until a forced write-off.

#### Fraud Triangle Refresher

The **fraud triangle** holds that fraud requires pressure, opportunity, and rationalization.

- **Pressure**: earnings and margin targets, bonus thresholds, debt covenants (contractual limits such as minimum net worth, current ratio, or borrowing base availability), borrowing base eligibility under asset-based lending, pending financing or sale transactions, and fear of a goodwill impairment announcement.
- **Opportunity**: reliance on management estimates, weak physical controls over inventory, decentralized locations, outsourced warehousing, complex acquisition accounting, and valuation models that few reviewers can challenge.
- **Rationalization**: "the inventory will sell next quarter," "the customer will pay eventually," "the acquisition will pay off," or "the downturn is temporary."

**Borrowing base** financing is an especially strong motive because lenders advance cash against eligible inventory and receivables. Inflating those balances directly increases available credit.

#### Error, Aggressive Judgment, and Fraud

| Characteristic | Unintentional error | Aggressive judgment | Fraud |
| --- | --- | --- | --- |
| Intent | None | Biased toward a desired result | Deliberate misstatement |
| Evidence | Process or knowledge gap | Documented but weakly supported assumptions | Concealment, falsified records, collusion, override |
| Pattern | Random | Consistently favorable direction | Systematic, timed to targets and growing |
| Typical response | Correction | Challenge by auditors and regulators | Enforcement, litigation, criminal referral |

---

### Taxonomy of Schemes

Most valuation frauds attack one of six assertions about the asset.

| Assertion attacked | Meaning | Inventory example | Receivables example | Goodwill example |
| --- | --- | --- | --- | --- |
| Existence | The asset is real | Phantom stock, empty cartons, falsified count sheets | Fictitious customer invoices | Sham acquisition of an affiliate |
| Rights and ownership | The entity controls it | Consigned or pledged goods counted as owned | Receivables already sold or factored | Acquired entity not actually controlled |
| Completeness and cutoff | Recorded in the correct period | Goods shipped but still counted | Sales recorded before delivery | Not applicable |
| Valuation | Carrying amount is supportable | No NRV write-down, inflated overhead | Understated allowance | Optimistic impairment model |
| Classification | Reported in the proper account | Obsolete stock kept in current assets | Uncollectible items moved to "other assets" | Intangibles moved to goodwill |
| Presentation and disclosure | Information is complete | Undisclosed pledges and consignments | Undisclosed concentrations and related parties | Undisclosed impairment indicators |

---

### Part 1: Inventory Valuation Fraud

#### Framework and Standards

- **US GAAP (ASC 330)**: inventory is measured at the lower of cost and net realizable value, where **NRV** is estimated selling price in the ordinary course of business less reasonably predictable costs of completion, disposal, and transportation. LIFO and the retail inventory method use the older lower of cost or market rule.
- **IFRS (IAS 2)**: lower of cost and NRV. LIFO is prohibited. Abnormal waste, storage costs not necessary to production, administrative overhead, and selling costs are expensed. Fixed production overhead is allocated based on **normal capacity**, so unabsorbed overhead from idle capacity is expensed, not inventoried.
- A write-down under US GAAP establishes a new cost basis, so recovery in value is not recognized as a reversal. IFRS requires reversal when NRV recovers.

#### Cost of Goods Sold Identity

$$COGS=BI+P-EI$$

where $BI$ is beginning inventory, $P$ is purchases (or production cost), and $EI$ is ending inventory. Overstating $EI$ by $\Delta EI$ understates $COGS$ by the same amount and overstates gross profit and pre-tax income.

Because next year's $BI$ equals this year's $EI$, the overstatement reverses in the following year unless it is increased. The pre-tax income effect in year $t$ is:

$$\Delta PTI_t=\Delta EI_t-\Delta EI_{t-1}$$

The cumulative effect on equity at year $T$ equals only the current ending overstatement:

$$\Delta E_T=\Delta EI_T$$

This is the **treadmill effect**: to keep reporting inflated income, the overstatement must grow every period, which is why inventory frauds typically escalate until they collapse or are detected.

#### Techniques

| Category | Technique | Mechanism |
| --- | --- | --- |
| Quantity | Inflated physical counts | Adding quantities to count sheets after auditors leave, double-counting, inflating tags, counting empty or filled-with-filler containers |
| Quantity | Fictitious inventory records | Entering nonexistent receipts or adjusting perpetual records with unsupported journal entries |
| Quantity | Location games | Counting the same goods at two sites, moving goods between locations during counts, claiming goods at remote or third-party warehouses |
| Ownership and cutoff | Consignment and transit | Counting consigned-in goods, goods held for customers (bill-and-hold), or sold goods still in the warehouse |
| Ownership and cutoff | Purchases cutoff | Recording receipts without recording payables, or the reverse for inventory sold |
| Cost | Overhead capitalization | Absorbing period costs, selling and administrative costs, or idle-capacity costs into inventory |
| Cost | Standard cost manipulation | Setting standards above actual costs, or capitalizing unfavorable variances |
| Cost | Vendor rebate and discount games | Not applying rebates and allowances as a reduction in cost, or timing them to inflate margin |
| Valuation | No obsolescence or NRV write-down | Ignoring aging, expiry, technology change, and selling prices below cost |
| Valuation | Reserve manipulation | Releasing reserves, using unsupported percentage reserves, or shifting reserves between periods |
| Costing method | LIFO layer liquidation | Allowing old low-cost layers to flow through cost of goods sold to raise income [US GAAP only; LIFO is prohibited under IFRS] |
| Intercompany | Unrealized profit | Failing to eliminate intercompany profit in consolidated inventory |

**Concealment tactics**: falsified count sheets, altered tags after observation, empty shelves covered by stacked boxes, fabricated bills of lading and warehouse receipts, false third-party warehouse confirmations, top-side journal entries, "plug" entries to the perpetual ledger, and staging of count locations to match the auditors' visit schedule.

#### Worked Example

**Example**

Consider a distributor where management overstates year-end inventory by 600: 350 from inflated count quantities and 250 from failing to write down obsolete stock. All amounts are in thousands, and taxes are ignored.

| Item | True | Reported |
| --- | --- | --- |
| Revenue | 20,000 | 20,000 |
| Beginning inventory | 3,800 | 3,800 |
| Purchases | 14,200 | 14,200 |
| Ending inventory | 4,000 | 4,600 |
| Cost of goods sold | 14,000 | 13,400 |
| Gross profit | 6,000 | 6,600 |
| Gross margin | 30.0% | 33.0% |
| Operating expenses | 4,500 | 4,500 |
| Pre-tax income | 1,500 | 2,100 (+40%) |
| Inventory turnover (COGS / ending inventory) | 3.50x | 2.91x |
| Days inventory outstanding (DIO) | 104.3 days | 125.3 days |

The fraud produces a distinctive pattern. Gross margin rises by 3 points, but DIO rises by about 21 days. In a healthy business, margin improvement from better sales performance would normally come with faster, not slower, turnover. The two signals contradict each other.

If the true ending inventory in the next year stays unchanged in relation to true cost, income can be kept inflated only by a larger overstatement. The following illustrates the treadmill:

| Year | Ending overstatement $\Delta EI_t$ | Pre-tax income effect $\Delta EI_t-\Delta EI_{t-1}$ | Cumulative equity overstatement |
| --- | --- | --- | --- |
| 1 | 600 | +600 | 600 |
| 2 | 900 | +300 | 900 |
| 3 | 1,300 | +400 | 1,300 |
| 4 | 1,300 (scheme stops growing) | 0 | 1,300 |
| 5 | 0 (write-off forced) | −1,300 | 0 |

The overstatement stays on the balance sheet until a physical count, a lender field exam, a change in management, or a bankruptcy forces recognition.

#### Detection Analytics

Key ratios, each compared over time, against peers, and against operational drivers:

$$\text{DIO}=\frac{\text{Ending Inventory}}{COGS}\times 365$$



$$\text{Gross Margin}=\frac{\text{Revenue}-COGS}{\text{Revenue}}$$



$$\text{Inventory Growth Gap}=\%\Delta\text{Inventory}-\%\Delta\text{Sales}$$



$$\text{Reserve Coverage}=\frac{\text{Inventory Reserve}}{\text{Gross Inventory}}$$

Further checks:

- Inventory by location and category against shipping capacity, warehouse square footage, and purchase volumes (physical plausibility).
- Shrinkage and adjustment history. Fraudulent perpetual records often show unusually low shrinkage.
- Items with quantity on hand but no movement for a long period and no reserve.
- Unit costs that deviate from vendor price lists, or that differ across locations for the same item.
- Negative quantities, unit-of-measure anomalies, and large manual adjustments near period end.
- Benford's Law analysis on unit costs and extended values (screening only).

**Peer-relative screening in Python** (illustrative; adapt to your data):

```python
import pandas as pd

df = df.sort_values(["firm", "year"])
df["dio"] = df["inventory"] / df["cogs"] * 365
df["gm"] = (df["revenue"] - df["cogs"]) / df["revenue"]
df["inv_growth"] = df.groupby("firm")["inventory"].pct_change()
df["sales_growth"] = df.groupby("firm")["revenue"].pct_change()
df["inv_gap"] = df["inv_growth"] - df["sales_growth"]
df["reserve_cov"] = df["inventory_reserve"] / (df["inventory"] + df["inventory_reserve"])
df["gm_chg"] = df.groupby("firm")["gm"].diff()
df["dio_chg"] = df.groupby("firm")["dio"].diff()

for m in ["dio", "inv_gap", "reserve_cov"]:
    grp = df.groupby(["industry", "year"])[m]
    df[m + "_z"] = (df[m] - grp.transform("mean")) / grp.transform("std")

# Margin rising while days inventory rises is the contradictory signal
flagged = df[(df["gm_chg"] > 0) & (df["dio_chg"] > 0) & (df["inv_gap_z"] > 1.5)]
```

Flags depend on peer set construction and industry structure, so treat them as leads for follow-up.

**SQL: stock with no movement and no reserve** (adapt names and date syntax to the ERP and database dialect):

```sql
SELECT i.item_id, i.description, i.on_hand_qty, i.unit_cost,
       i.on_hand_qty * i.unit_cost AS carrying_value,
       MAX(m.movement_date) AS last_movement,
       COALESCE(r.reserve_amount, 0) AS reserve_amount
FROM inventory_balances i
LEFT JOIN inventory_movements m
       ON m.item_id = i.item_id
      AND m.movement_type IN ('SALE', 'ISSUE')
LEFT JOIN inventory_reserves r ON r.item_id = i.item_id
WHERE i.as_of_date = DATE '2025-12-31'
  AND i.on_hand_qty > 0
GROUP BY i.item_id, i.description, i.on_hand_qty, i.unit_cost, r.reserve_amount
HAVING MAX(m.movement_date) IS NULL
    OR MAX(m.movement_date) < DATE '2025-12-31' - 365
ORDER BY carrying_value DESC;
```

**SQL: NRV screen using post-period selling prices** (a screen only, because true NRV also deducts costs to complete and sell):

```sql
SELECT i.item_id, i.unit_cost, s.avg_price_post_ye,
       (i.unit_cost - s.avg_price_post_ye) * i.on_hand_qty AS indicated_writedown
FROM inventory_balances i
JOIN (SELECT item_id, AVG(unit_price) AS avg_price_post_ye
      FROM sales_lines
      WHERE sale_date BETWEEN DATE '2026-01-01' AND DATE '2026-02-28'
      GROUP BY item_id) s
  ON s.item_id = i.item_id
WHERE i.as_of_date = DATE '2025-12-31'
  AND s.avg_price_post_ye < i.unit_cost
ORDER BY indicated_writedown DESC;
```

#### Inventory Red Flags

- Inventory growing faster than sales while gross margin rises.
- Falling inventory shrinkage or adjustment rates, or perpetual records that match counts too closely.
- Rising inventory held at third-party or remote locations that auditors cannot easily visit.
- Stable or decreasing reserves while product lines age, technology changes, or demand falls.
- High proportion of inventory in raw materials or work in process in a business that normally ships quickly.
- Large manual entries to inventory near period end, or entries by unusual users.
- Management resisting auditor attendance at counts, restricting access to locations, or announcing count dates far in advance.
- Borrowing base certificates showing eligible inventory that exceeds physical capacity.

#### Inventory Forensic Procedures

| Objective | Procedure | Evidence |
| --- | --- | --- |
| Existence and quantity | Observe the physical count, perform independent test counts (floor to sheet and sheet to floor), control count tags, and inspect contents of sealed containers | Count sheets, tag controls, observations |
| Count-to-balance integrity | Roll the count date to the balance sheet date using receipts and shipments around the count | Cutoff documents, shipping logs |
| Third-party locations | Obtain direct confirmations from custodians and, for material amounts, visit and count | Confirmations, site visits |
| Ownership | Review consignment, bill-and-hold, pledge, and title documents | Contracts, shipping terms |
| Cost | Trace unit costs to vendor invoices and recompute standard costs, overhead absorption, and normal capacity | Invoices, costing models |
| Valuation | Test aging, subsequent sales prices, and usage history to determine NRV and obsolescence | Sales data, usage, specialists |
| Cutoff | Test the last receipts and shipments before and the first after period end | Receiving reports, bills of lading |
| Journal entries | Analyze manual, round-amount, late, and unusual-user entries to inventory accounts | General ledger extracts |
| Intent | Review emails and messages for count manipulation, instructions to hold goods, or disagreements with auditors | Forensic images |

---

### Part 2: Accounts Receivable Valuation Fraud

#### Framework and Standards

- **US GAAP**: since the adoption of ASC 326-20 (**CECL**, effective for most SEC filers in 2020 and for smaller reporting companies and private entities in later years), receivables are presented at amortized cost net of an **allowance for expected credit losses** covering the lifetime of the asset, using historical experience, current conditions, and reasonable and supportable forecasts.
- **IFRS 9**: an expected credit loss allowance is required. For trade receivables the **simplified approach** applies, recognizing lifetime expected losses, often via a **provision matrix** (loss rates by aging bucket adjusted for forward-looking information).
- **Derecognition of receivables** (factoring, securitization) follows ASC 860 or IFRS 9 rules on transfers of financial assets. A transfer with continuing involvement or recourse may remain on the balance sheet as secured borrowing.
- Revenue recognition standards (ASC 606 and IFRS 15) govern whether a receivable exists at all. A receivable arises only when the right to consideration is unconditional.

#### Allowance Mechanics

$$\text{Net Receivables}=\text{Gross Receivables}-\text{Allowance}$$



$$\text{Allowance}_{end}=\text{Allowance}_{beg}+\text{Provision}-\text{Write-offs}+\text{Recoveries}$$

Rearranging, bad debt expense (the provision) for the period is:

$$\text{Provision}=\text{Allowance}_{end}-\text{Allowance}_{beg}+\text{Write-offs}-\text{Recoveries}$$

Reducing the target allowance reduces the provision dollar for dollar, so a fraudulent decrease in the ending allowance is a direct increase in pre-tax income.

An aging-based (roll-rate or provision matrix) estimate of the required allowance is:

$$\text{Allowance}_{required}=\sum_{b}\text{Balance}_b\times\text{Loss Rate}_b$$

where $b$ indexes aging buckets.

#### Techniques

| Category | Technique | Mechanism |
| --- | --- | --- |
| Existence | Fictitious receivables | Invoices to nonexistent or controlled customers, often paired with fictitious revenue |
| Existence | Bill-and-hold and sham shipments | Revenue and receivables recorded before delivery or acceptance |
| Existence | Side agreements | Undisclosed right of return, cancellation, or contingent payment that undermines collectability |
| Valuation | Understated allowance | Lowering loss rates without evidence, ignoring forward-looking information, using stale experience |
| Valuation | Delayed write-offs | Leaving uncollectible balances in the aging, or deferring write-offs to the next period |
| Valuation | Re-aging and rollover | Altering invoice dates, applying new invoices against old balances, or "rolling" past-due items into new contracts |
| Valuation | Reserve manipulation | Over-reserving in good years and releasing in weak years |
| Valuation | Contractual adjustment manipulation | In industries with contractual allowances (healthcare), understating the adjustment that reduces gross charges to expected collections |
| Classification | Reclassification | Moving doubtful balances to "other receivables," "notes receivable," or long-term assets where they escape aging analysis |
| Classification | Related-party balances | Treating loans to officers or affiliates as trade receivables |
| Ownership | Factoring and securitization | Recording sales with recourse as true sales, or counting factored receivables as still owned |
| Cutoff | Timing manipulation | Delaying credit memos, returns, or discounts until after period end |
| Cash application | Masking | Applying cash from one customer to another's account to hide delinquency |

#### Worked Example

**Example**

A company has year-end gross receivables of 5,000 (in thousands) and revenue of 30,000. Management reports an allowance of 150, which is 3.0% of gross receivables. The prior-year rate was 4.5%. The aging and historical loss rates support a different amount:

| Aging bucket | Balance | Loss rate | Required allowance |
| --- | --- | --- | --- |
| Current | 3,200 | 1.0% | 32 |
| 1–30 days past due | 900 | 3.0% | 27 |
| 31–60 days | 500 | 8.0% | 40 |
| 61–90 days | 200 | 20.0% | 40 |
| Over 90 days | 200 | 50.0% | 100 |
| Total | 5,000 | 4.78% | 239 |

The shortfall is 239 − 150 = 89. Pre-tax income is overstated by 89, and net receivables and equity are overstated by 89. Days sales outstanding (DSO) is $5{,}000/30{,}000\times365\approx60.8$ days, and the allowance fell from 4.5% to 3.0% of gross receivables while the over-60-day buckets hold 8.0% of the portfolio.

```python
buckets = {
    "current": (3200, 0.010),
    "1-30":    (900,  0.030),
    "31-60":   (500,  0.080),
    "61-90":   (200,  0.200),
    "90+":     (200,  0.500),
}
gross = sum(bal for bal, _ in buckets.values())
expected = sum(bal * rate for bal, rate in buckets.values())
reported_allowance = 150
print(f"gross={gross}, expected_allowance={expected:.0f}, "
      f"shortfall={expected - reported_allowance:.0f}, "
      f"expected_rate={expected / gross:.2%}")
```

**Output**

```text
gross=5000, expected_allowance=239, shortfall=89, expected_rate=4.78%
```

#### Detection Analytics

$$\text{DSO}=\frac{\text{Accounts Receivable}}{\text{Revenue}}\times 365$$



$$\text{Allowance Ratio}=\frac{\text{Allowance}}{\text{Gross Receivables}}$$



$$\text{Allowance to Write-offs}=\frac{\text{Allowance}}{\text{Write-offs}}$$



$$\text{Receivables Growth Gap}=\%\Delta\text{Receivables}-\%\Delta\text{Revenue}$$

Additional tests:

- Quarter-end revenue spikes followed by returns, credit memos, or price concessions in the next period.
- Aging migration (roll-rate) analysis: the proportion of each bucket that rolls to the next bucket and eventually defaults, compared with the loss rates used in the allowance.
- Concentration analysis: customers with large balances and little payment history, new customers with immediate large invoices, or customers sharing addresses, bank accounts, or officers with the company.
- Cash application analysis: payments applied to older invoices than the remitter specified, or unexplained unapplied cash.
- Revenue recognized in the final days of the period relative to shipping documentation.
- Back-testing: compare last year's allowance to actual write-offs over the following twelve months.

**SQL: post-period credit memos against period-end sales**:

```sql
SELECT c.credit_memo_id, c.customer_id, c.credit_date, c.amount,
       i.invoice_id, i.invoice_date, i.amount AS invoice_amount
FROM credit_memos c
JOIN ar_invoices i ON i.invoice_id = c.original_invoice_id
WHERE c.credit_date BETWEEN DATE '2026-01-01' AND DATE '2026-02-28'
  AND i.invoice_date BETWEEN DATE '2025-12-01' AND DATE '2025-12-31'
ORDER BY c.amount DESC;
```

**SQL: year-end open items with no subsequent cash receipt**:

```sql
SELECT o.customer_id, o.invoice_id, o.invoice_date, o.amount_open
FROM ar_open_items_ye o
LEFT JOIN cash_receipts r
       ON r.invoice_id = o.invoice_id
      AND r.receipt_date > DATE '2025-12-31'
WHERE r.invoice_id IS NULL
  AND o.amount_open > 0
ORDER BY o.amount_open DESC;
```

#### Receivables Red Flags

- Receivables growing faster than revenue, and DSO rising.
- Allowance falling as a percentage of receivables while aging worsens.
- Write-offs persistently below the allowance, or large write-offs just after a favorable period ends.
- Large period-end sales to new or unusual customers, or to related parties.
- Receivables with weak documentation, no purchase orders, or missing proof of delivery.
- Increase in "other receivables," notes receivable, or long-term receivables not matched by business activity.
- Customer confirmation responses that disagree with the ledger, or management discouraging confirmation.
- Frequent credit memos, rebates, or returns after period end.

#### Receivables Forensic Procedures

| Objective | Procedure | Evidence |
| --- | --- | --- |
| Existence | Positive confirmations to customers, with control over addresses and response channels, and alternative procedures for non-responses | Confirmations, shipping documents, subsequent cash |
| Delivery and enforceability | Vouch to contracts, purchase orders, delivery or acceptance evidence, and side letter inquiries | Contract files, customer correspondence |
| Valuation | Recompute the allowance from aging and loss history, evaluate forward-looking adjustments, and back-test prior estimates | Aging reports, write-off history |
| Subsequent collection | Trace year-end balances to cash received after the period | Bank statements, remittance advices |
| Cutoff | Test sales and returns around period end | Shipping documents, credit memos |
| Classification and related parties | Analyze customers by ownership registries, addresses, bank accounts, and officer links | Registries, payment data |
| Transfers | Review factoring, securitization, and recourse arrangements and test derecognition conclusions | Agreements, legal opinions |
| Intent | Search email and messages for instructions to delay credit memos, alter aging, or avoid reserves | Forensic images |

---

### Part 3: Goodwill and Acquired Intangibles Valuation Fraud

#### Goodwill Mechanics

**Goodwill** is the residual excess of the consideration transferred in a business combination (plus any noncontrolling interest and previously held equity interest) over the fair value of the identifiable net assets acquired (ASC 805, IFRS 3):

$$GW=CT+NCI+FV_{PHI}-FV_{NA}$$

where $CT$ is consideration transferred, $NCI$ is the noncontrolling interest, $FV_{PHI}$ is the fair value of any previously held equity interest, and $FV_{NA}$ is the fair value of identifiable net assets acquired.

The **purchase price allocation (PPA)** assigns fair value to identifiable assets and liabilities: inventory, receivables, PP&E, customer relationships, technology, trade names, and assumed liabilities. Whatever is not assigned becomes goodwill. Goodwill is not amortized by public entities (US GAAP) or under IFRS, but definite-lived intangibles are, so the allocation directly affects future earnings.

If an amount $\Delta$ is moved from a definite-lived intangible with life $L$ to goodwill, future annual pre-tax income rises by:

$$\Delta PTI=\frac{\Delta}{L}$$

For example, shifting 100 from a 10-year customer relationship to goodwill raises pre-tax income by 10 per year, with no cash effect.

#### Impairment Testing Framework

**US GAAP (ASC 350-20)**:

- Goodwill is tested at the **reporting unit** level (an operating segment or one level below it) at least annually and when a triggering event occurs.
- The entity may begin with a qualitative assessment. If it is more likely than not that fair value is below carrying amount, or the assessment is skipped, a quantitative test follows.
- Under the current model (ASU 2017-04), the impairment loss is the excess of the reporting unit's carrying amount over its fair value, limited to the goodwill allocated to it.

$$\text{Impairment}=\min\left(\text{Carrying Amount}-\text{Fair Value},\ \text{Goodwill}\right)$$

**IFRS (IAS 36)**:

- Goodwill is tested annually, and more often when indicators exist, at the level of a **cash-generating unit (CGU)** or group of CGUs.
- The **recoverable amount** is the higher of fair value less costs of disposal and value in use. Value in use discounts cash flows from approved budgets and forecasts (generally covering five years at most unless a longer period is justified), with growth beyond that period not exceeding the long-term average for the market.
- Impairment is allocated first to goodwill, and **an impairment loss on goodwill is never reversed**.

**Private company alternative (US GAAP)**: eligible private companies may amortize goodwill (generally over up to ten years) and test only on triggering events. Verify current text and eligibility.

**Indefinite-lived intangibles** (some trade names and licenses) follow separate impairment rules (ASC 350-30; IAS 36) and are another repository for allocation shifts.

```mermaid
flowchart TD
    A["Annual date or triggering event"] --> B{"Qualitative assessment: more likely than not impaired?"}
    B -- "No (manipulation point: adverse indicators ignored)" --> C["No quantitative test, goodwill carried forward"]
    B -- "Yes or assessment skipped" --> D["Estimate fair value of reporting unit"]
    D --> E["Manipulation points: optimistic forecasts, low discount rate, high terminal growth, aggregated reporting units"]
    E --> F{"Carrying amount greater than fair value?"}
    F -- No --> G["No impairment, headroom reported"]
    F -- Yes --> H["Impairment equals excess, capped at goodwill"]
    H --> I["Recognize non-cash charge in income"]
    D --> J["Reconcile to market capitalization and control premium"]
    J --> F
```

#### Techniques

| Category | Technique | Mechanism |
| --- | --- | --- |
| Purchase price allocation | Over-allocation to goodwill | Assigning too little value to amortizable intangibles, inventory, or PP&E so future amortization and cost of sales fall |
| Purchase price allocation | Allocation to indefinite-lived intangibles | Avoiding amortization through trade name or license labels |
| Purchase price allocation | Understating acquired inventory or receivables | Reducing the fair value of acquired inventory and receivables so subsequent margin and collections look strong |
| Purchase price allocation | Excess liabilities and reserves ("cookie jar") | Recording inflated assumed liabilities, restructuring accruals, or contingent consideration, then releasing them into income later |
| Purchase price allocation | Deferred tax valuation allowance games | Overstating allowances in the acquisition, then reversing them through earnings |
| Existence and price | Sham or inflated acquisitions | Buying affiliates or related entities at inflated prices, often with round-trip funding, to record goodwill rather than expenses |
| Impairment avoidance | Optimistic forecasts | "Hockey stick" cash flows inconsistent with budgets, history, or market conditions |
| Impairment avoidance | Aggressive discount rate and terminal growth | Using a WACC below peers or a terminal growth rate above long-term economic growth |
| Impairment avoidance | Reporting unit manipulation | Aggregating weak and strong units, or reallocating goodwill after segment changes |
| Impairment avoidance | Ignoring triggering events | Skipping tests despite falling market capitalization, lost customers, regulatory changes, or missed forecasts |
| Impairment avoidance | Qualitative-only assessments | Relying on qualitative conclusions when adverse evidence exists |
| Impairment avoidance | Double-counting synergies | Including synergies in cash flows for the reporting unit that are not available to a market participant |
| Timing | "Big bath" | Recording an excessive write-down in a bad year to lower future charges and boost later earnings |

#### Worked Example

**Example**

A reporting unit has a carrying amount of 1,100 (in thousands), including goodwill of 400. Management projects free cash flows of 60, 66, 72, 78, and 84 over five years, and uses a discount rate of 9% and terminal growth of 3%. The enterprise value is the discounted five-year cash flows plus the discounted terminal value:

$$EV=\sum_{t=1}^{5}\frac{FCF_t}{(1+r)^t}+\frac{FCF_5(1+g)}{(r-g)(1+r)^5}$$

Management's case:

- Present value of the five years of cash flows ≈ 276.0.
- Terminal value = $84\times1.03/(0.09-0.03)=1{,}442.0$, discounted ≈ 937.2.
- $EV\approx1{,}213.2$, giving headroom of +113.2 (10.3% above carrying amount) and no impairment.
- The terminal value is about 77% of the total, and the implied terminal multiple on year-5 cash flow is $(1+g)/(r-g)\approx17.2\times$.

A more supportable view uses a discount rate of 10.5% (supported by peer and market data), terminal growth of 2%, and cash flows growing at roughly 3% per year (60, 62, 64, 66, 68), consistent with history:

- Present value of the five years ≈ 238.1.
- Terminal value = $68\times1.02/(0.105-0.02)=816.0$, discounted ≈ 495.3.
- $EV\approx733.4$, so the impairment is $1{,}100-733.4=366.6$, within the 400 of goodwill. Goodwill falls from 400 to about 33.4.

**Sensitivity of enterprise value to discount rate and terminal growth** (management cash flows, carrying amount 1,100):

| Discount rate | g = 2% | g = 3% |
| --- | --- | --- |
| 9% | 1,071.6 (−28.4) | 1,213.2 (+113.2) |
| 10% | 933.6 (−166.4) | 1,036.1 (−63.9) |
| 11% | 826.5 (−273.5) | 903.3 (−196.7) |

The conclusion flips with a one-point change in the discount rate, which is why impairment testing is among the most manipulable estimates. Taxes and the capital structure basis are simplified here.

```python
def dcf_ev(fcf, r, g):
    pv = sum(cf / (1 + r) ** t for t, cf in enumerate(fcf, start=1))
    tv = fcf[-1] * (1 + g) / (r - g)
    return pv + tv / (1 + r) ** len(fcf)

mgmt_fcf = [60, 66, 72, 78, 84]
carrying = 1100
for r in (0.09, 0.10, 0.11):
    for g in (0.02, 0.03):
        ev = dcf_ev(mgmt_fcf, r, g)
        print(f"{r:.1%}\t{g:.1%}\t{ev:,.1f}\t{ev - carrying:+,.1f}")
```

**Output**

```text
9.0%	2.0%	1,071.6	-28.4
9.0%	3.0%	1,213.2	+113.2
10.0%	2.0%	933.6	-166.4
10.0%	3.0%	1,036.1	-63.9
11.0%	2.0%	826.5	-273.5
11.0%	3.0%	903.3	-196.7
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 340" width="720" height="340" role="img" aria-label="Enterprise value by discount rate versus carrying amount">
<title>Goodwill Test Headroom by Discount Rate (svg_diagram)</title>
<text x="360" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">Goodwill Test Headroom by Discount Rate (svg_diagram)</text>
<text x="360" y="44" text-anchor="middle" font-size="12" fill="currentColor">Enterprise value in thousands; bar height proportional to value</text>
<line x1="30" y1="270" x2="690" y2="270" stroke="currentColor" stroke-width="1" />
<rect x="100" y="76" width="90" height="194" fill="#9bbb59" fill-opacity="0.55" stroke="currentColor" />
<text x="145" y="150" text-anchor="middle" font-size="12" fill="currentColor">1,213</text>
<text x="145" y="168" text-anchor="middle" font-size="12" fill="currentColor">+113</text>
<rect x="260" y="104" width="90" height="166" fill="#c0504d" fill-opacity="0.55" stroke="currentColor" />
<text x="305" y="150" text-anchor="middle" font-size="12" fill="currentColor">1,036</text>
<text x="305" y="168" text-anchor="middle" font-size="12" fill="currentColor">-64</text>
<rect x="420" y="126" width="90" height="144" fill="#c0504d" fill-opacity="0.55" stroke="currentColor" />
<text x="465" y="170" text-anchor="middle" font-size="12" fill="currentColor">903</text>
<text x="465" y="188" text-anchor="middle" font-size="12" fill="currentColor">-197</text>
<line x1="60" y1="94" x2="540" y2="94" stroke="currentColor" stroke-width="1.5" stroke-dasharray="6 4" />
<text x="548" y="90" font-size="12" fill="currentColor">Carrying</text>
<text x="548" y="106" font-size="12" fill="currentColor">amount 1,100</text>
<text x="145" y="292" text-anchor="middle" font-size="13" font-weight="bold" fill="currentColor">WACC 9% (management)</text>
<text x="305" y="292" text-anchor="middle" font-size="13" font-weight="bold" fill="currentColor">WACC 10%</text>
<text x="465" y="292" text-anchor="middle" font-size="13" font-weight="bold" fill="currentColor">WACC 11%</text>
<text x="360" y="318" text-anchor="middle" font-size="12" fill="currentColor">Terminal growth 3% and management cash flows held constant; only the discount rate changes</text>
</svg>

#### Goodwill Red Flags

- Market capitalization below book value of equity for an extended period with no impairment recorded.
- Little or no headroom in the impairment test, or headroom that disappears under modest sensitivity.
- Forecasts that differ from board-approved budgets, analyst expectations, or the company's recent performance, or that assume a sharp turnaround.
- Discount rates below peer or industry benchmarks, or terminal growth exceeding long-term economic growth, or terminal value making up an unusually high share of enterprise value.
- Reporting units defined broadly, changed after the test date, or recombined after poor results.
- Goodwill and indefinite-lived intangibles representing a large and rising share of total assets, particularly after serial acquisitions.
- Acquisition reserves that are large relative to the deal and then released in later periods.
- Repeated missed acquisition targets paired with no impairment.
- Acquisition of related or affiliated entities, with valuation reports lacking independence.
- Qualitative-only assessments in the presence of adverse indicators.

#### Goodwill Forensic Procedures

| Objective | Procedure | Evidence |
| --- | --- | --- |
| Existence and price | Confirm the transaction, funding, counterparties, and independence of the target and seller | Agreements, bank records, registry data |
| Purchase price allocation | Review the valuation report, assumptions, and comparability with similar transactions | PPA report, specialists |
| Reporting unit definition | Compare the units to segment reporting, management structure, and discrete financial information | Organization charts, segment reports |
| Forecast reasonableness | Compare projected cash flows to budgets, historical results, board materials, and analyst forecasts | Budgets, minutes, models |
| Discount rate and terminal value | Rebuild the weighted average cost of capital (WACC) from market data and peers, and test the terminal growth and implied multiples | Market data, specialists |
| Market reconciliation | Reconcile the sum of reporting unit values to market capitalization plus an observable control premium | Market data |
| Sensitivity | Quantify the effect of reasonable changes in discount rate, growth, and margins on headroom | Re-performed model |
| Triggering events | Review customer losses, regulatory changes, litigation, restructuring, leadership changes, and missed budgets | Minutes, press, correspondence |
| Reserve releases | Roll forward acquisition reserves and test releases against actual costs | Reserve schedules |
| Intent | Review communications about targets, model assumptions, and requests to adjust inputs to avoid a charge | Forensic images |

---

### Other Asset Classes

| Asset | Typical manipulation | Detection focus |
| --- | --- | --- |
| PP&E and long-lived assets | Avoiding impairment after abandonment, idle capacity, or poor results; extended useful lives; ignoring indicators | Impairment indicators, utilization, capital plans, undiscounted cash flow support |
| Cash and bank balances | Fictitious balances, restricted cash presented as available, confirmations intercepted | Direct bank confirmations, bank statements obtained from the bank, trust and escrow arrangements |
| Investments and Level 3 fair values | Aggressive models, stale prices, undisclosed illiquidity, related-party valuations | Independent pricing, model re-performance, input observability |
| Loans and finance receivables | Underreserving, delayed charge-offs, extending loans to hide delinquency (evergreening) | Roll-rate analysis, restructured loan testing, collateral review |
| Deferred tax assets | Understated valuation allowance, aggressive forecasts of taxable income | Forecast support, history of losses, tax planning feasibility |
| Capitalized costs and contract assets | Costs deferred without future benefit, unbilled amounts without right to payment | Contract files, billing records |
| Equity-method investments and related parties | Overstated carrying amounts, related-party transactions at non-market prices | Investee financials, ownership registries |
| Extractive reserves and biological assets | Optimistic reserve or fair value estimates | Reserve reports, specialist review |

---

### Authoritative Guidance

Paragraph references and effective dates change, so verify the current text before relying on any of them.

| Area | US GAAP | IFRS |
| --- | --- | --- |
| Inventory | ASC 330 (ASU 2015-11 for NRV) | IAS 2 |
| Receivables credit losses | ASC 326-20 (CECL), ASC 310 | IFRS 9 (expected credit losses, simplified approach) |
| Revenue and contract assets | ASC 606 | IFRS 15 |
| Transfers of receivables | ASC 860 | IFRS 9 derecognition rules |
| Business combinations | ASC 805 | IFRS 3 |
| Goodwill and intangibles | ASC 350-20, 350-30 (ASU 2017-04, ASU 2014-02 and ASU 2021-03 for private companies) | IAS 36, IAS 38 |
| Long-lived asset impairment | ASC 360-10 | IAS 36 |
| Fair value measurement | ASC 820 | IFRS 13 |
| Deferred tax valuation allowance | ASC 740-10 | IAS 12 |
| Error correction | ASC 250 | IAS 8 |
| Materiality | SEC Staff Accounting Bulletin No. 99 | IAS 1, IFRS Practice Statement 2 |
| Restructuring and acquisition reserves | SEC Staff Accounting Bulletin No. 100 (codified in Staff Accounting Bulletin Topic 5.P) | IAS 37 |

**Auditing and regulatory references (verify current numbering)**:

- PCAOB AS 2510 (inventories), AS 2310 (confirmation), AS 2501 (estimates and fair value), AS 1210 (using the work of a specialist), AS 2401 (consideration of fraud). ISA 501 (inventory attendance), ISA 505 (external confirmations), ISA 540 (estimates), ISA 620 (auditor's expert), ISA 240.
- Sarbanes-Oxley Act Sections 302, 404, 906, and 304.
- SEC Securities Exchange Act Sections 10(b), 13(a), and 13(b)(2), and Rule 10b-5.

---

### Notable Cases

Figures are approximate and differ by source and stage of the investigation.

| Entity (year exposed) | Mechanism | Approximate magnitude |
| --- | --- | --- |
| McKesson & Robbins (1938) | Fictitious inventory and receivables supported by false documents and forged records | About $19 million of fictitious assets out of about $87 million total. The case led to inventory observation and receivables confirmation becoming standard audit procedures. |
| Crazy Eddie (1987) | Falsified inventory counts and records to inflate reported inventory and earnings | Not quantified here |
| MiniScribe (1989) | Inflated inventory and sales, including shipping bricks recorded as product, and alleged alteration of count records | Not quantified here |
| Phar-Mor (1992) | Hidden operating losses through inflated inventory and fictitious entries; counts were manipulated across stores | Hundreds of millions of dollars [approximate] |
| Leslie Fay (1993) | Inventory overstatement and false entries at a subsidiary division | Not quantified here |
| Cendant/CUC (1998) | Merger reserves created in acquisition accounting and later released to inflate income | On the order of $500 million of overstated pre-tax operating income [approximate] |
| HealthSouth (2003) | Manipulation of the contractual adjustment account that reduces gross receivables and revenue to expected collections | SEC alleged overstated earnings of at least $1.4 billion [approximate] |
| Satyam (2009) | Fictitious cash and bank balances, nonexistent accrued interest, and overstated debtors, according to the chairman's confession | Fictitious cash on the order of INR 50 billion and overstated debtors on the order of INR 4.9 billion [approximate] |
| HP and Autonomy (2012) | HP recorded an impairment of Autonomy-related goodwill and intangibles after alleging accounting improprieties at the target | $8.8 billion charge, of which HP attributed more than $5 billion to alleged improprieties. Litigation outcomes: verify. |
| Rio Tinto (SEC action, 2023) | Alleged failure to timely recognize impairment of Mozambique coal assets acquired in an earlier deal | [Unverified details; verify the SEC order and any later case history] |

The McKesson & Robbins case is the historical foundation for the physical and third-party verification procedures now required in audits of inventory and receivables. The Phar-Mor and MiniScribe cases show that count observation can be defeated when management controls what the auditor sees and when.

---

### Cross-Cutting Detection Analytics

#### Beneish M-Score Components

The **Beneish M-score** (Beneish, 1999) is a probabilistic model that combines eight indices to flag likely earnings manipulation. It is a screening heuristic calibrated on a historical sample. A commonly cited cutoff for the eight-variable model is $-1.78$, and accuracy and cutoffs vary by sample, industry, and period.

$$M=-4.84+0.920\,DSRI+0.528\,GMI+0.404\,AQI+0.892\,SGI+0.115\,DEPI-0.172\,SGAI+4.679\,TATA-0.327\,LVGI$$

The components most relevant to this topic:

$$DSRI=\frac{Rec_t/Sales_t}{Rec_{t-1}/Sales_{t-1}}$$

The **days' sales in receivables index (DSRI)** exceeds 1 when receivables grow faster than sales, which is consistent with fictitious or uncollectible receivables.

$$GMI=\frac{GM_{t-1}}{GM_t}$$

The **gross margin index (GMI)** exceeds 1 when gross margin deteriorates, indicating pressure to manipulate.

$$AQI=\frac{1-\dfrac{CA_t+PPE_t+Sec_t}{TA_t}}{1-\dfrac{CA_{t-1}+PPE_{t-1}+Sec_{t-1}}{TA_{t-1}}}$$

The **asset quality index (AQI)** rises when non-current assets other than PP&E (goodwill, intangibles, deferred costs) grow faster than total assets, consistent with cost deferral or acquisition-driven asset growth.

Limitations: the model flags aggregate patterns, not specific entries, and it is not designed to detect an unrecorded goodwill impairment or an understated allowance directly. Use it alongside the asset-specific ratios above.

#### Fundamental Signals

The **Lev and Thiagarajan (1993)** fundamental signals include inventory growth in excess of sales growth, receivables growth in excess of sales growth, and gross margin change. Each is a simple screen that can be computed from public financial statements. A rising inventory gap, a rising receivables gap, and an unusual gross margin improvement together are stronger evidence of a valuation problem than any one alone.

#### Detection Workflow

```mermaid
flowchart TD
    A["Analytical screening: DIO, DSO, allowance ratio, growth gaps, goodwill headroom, M-score indices"] --> B{"Unexplained divergence between asset balances and activity?"}
    B -- No --> C["Document and continue standard procedures"]
    B -- Yes --> D["Asset-specific testing"]
    D --> D1["Inventory: attend counts, test cost, NRV, cutoff"]
    D --> D2["Receivables: confirm, subsequent cash, aging re-performance"]
    D --> D3["Goodwill: rebuild model, market reconciliation, sensitivity"]
    D1 --> E["Corroborate with third parties and specialists"]
    D2 --> E
    D3 --> E
    E --> F{"Carrying amounts supportable?"}
    F -- Yes --> G["Document support and conclude"]
    F -- No --> H["Quantify misstatement by period, account, and statement line"]
    H --> I["Assess materiality, intent, covenants, and compensation effects"]
    I --> J["Report, correct or restate, strengthen controls"]
```

---

### Investigation and Quantification

1. **Scope and preserve**: define periods, locations, accounts, individuals, and acquisitions, and preserve ERP data, inventory systems, models, and communications using forensically sound methods.
2. **Reconstruct supportable balances**:
   - Inventory: rebuild quantities from count evidence and receipts and shipments, recompute cost, and measure NRV.
   - Receivables: re-age the ledger, confirm, and recompute the allowance using documented loss experience.
   - Goodwill: reperform the impairment test with supportable inputs, and revisit the PPA.
3. **Extend sample results**: when testing a sample, project the misstatement to the population. A simple ratio estimate is:

$$\hat{M}=\frac{m}{b}\times B$$

where $m$ is the misstatement found in the sample, $b$ is the book value of the sample, and $B$ is the book value of the population. Add known misstatements from items tested individually, and consider the precision of the estimate.

4. **Quantify effects** by period and statement line: asset overstatement, equity overstatement, income effect, cash flow effects, ratios, covenants, and borrowing base availability.

5. **Evaluate materiality** quantitatively and qualitatively (SAB 99 considerations): whether the misstatement masks a missed target, turns a loss into profit, hides a covenant breach, or affects compensation.

6. **Establish intent and responsibility**: identify who directed or knew of the entries and records, using approval trails, communications, and interviews.

7. **Remediate and report**: correct errors through restatement or revision (ASC 250 or IAS 8), inform the audit committee, auditors, lenders, and regulators as required, and recommend control improvements.

8. **Damages analysis** where litigation is involved, such as lender losses from an inflated borrowing base or investor losses from an undisclosed impairment.

**Interview considerations**: begin with open questions about process (who performs the count, how reserves are set, who prepares the impairment model, how assumptions are approved), then move to specific transactions and documents. Show contradictory evidence only after obtaining initial explanations. Follow local law and counsel's direction, and document contemporaneously.

---

### Prevention and Controls

- **Inventory**: independent perpetual record controls, segregation of count and custody duties, rotating cycle counts supervised by someone independent of the warehouse, tag controls, direct confirmation and periodic physical verification of third-party stock, and a documented NRV and obsolescence policy with aging-based minimum reserves.
- **Costing**: reviewed standard costs, objective normal-capacity calculations, and approval of overhead rates and variance capitalization.
- **Receivables**: credit approval independent of sales, controlled customer master data, periodic internal confirmations, independent collections reporting, a documented allowance methodology with back-testing, and review of credit memos and write-offs.
- **Goodwill and acquisitions**: independent valuation specialists, board review of the purchase price allocation, consistency of impairment forecasts with approved budgets, documented discount rate benchmarking, market capitalization reconciliation, and quarterly review of triggering events.
- **Journal entry controls**: restricted manual posting to inventory, receivable, reserve, and goodwill accounts, approval workflows, and analytics on late, round, and unusual entries.
- **Governance**: an active audit committee that challenges estimates, internal audit testing of inventory and receivables, direct communication between auditors and the committee, and compensation designed to avoid excessive reliance on single metrics, with clawback provisions.
- **Culture**: independent whistleblower channels, with documented follow-up of complaints about counts, aging, or valuation assumptions.

---

### Legal and Regulatory Consequences

Exposure depends on jurisdiction and facts, and professional legal advice is required for any specific matter. Typical consequences include:

- **Securities enforcement** (in the US, the SEC under Securities Exchange Act Section 10(b), Rule 10b-5, and Sections 13(a) and 13(b)(2) books-and-records and internal control provisions): disgorgement, civil penalties, officer and director bars, and compensation clawbacks under SOX Section 304 or exchange listing standards implementing Rule 10D-1.
- **Criminal liability**: securities fraud, false certifications under SOX Section 906, bank fraud where a borrowing base was inflated, and obstruction.
- **Private litigation**: shareholder class actions, lender claims on false borrowing base and covenant certificates, and claims against auditors.
- **Auditor consequences**: PCAOB or other regulatory sanctions and civil liability for failure to detect or to perform required procedures.
- **Contractual consequences**: covenant default, borrowing base reduction, cross-default, acceleration, and loss of financing.

---

**Conclusion**

Improper asset valuation inflates reported net worth by carrying inventory, receivables, goodwill, and other assets at amounts the evidence does not support. The schemes exploit estimates, physical and geographic dispersion of assets, and the reliance of auditors and users on management's judgments. Because inventory and receivables manipulations tend to grow until they are forced into the open, and goodwill manipulation can persist until market events overtake it, effective detection layers three approaches. The first is analytical screening of turnover, aging, allowance coverage, growth gaps, margin behavior, and impairment headroom. The second is substantive testing grounded in independent evidence: physical counts, third-party confirmations, subsequent cash, vendor and customer records, and re-performed valuation models with market-based inputs. The third is evidence of intent from communications, approvals, incentives, and overrides. A forensic accountant should quantify the effects on earnings, equity, cash flow, covenants, and borrowing capacity, and assess materiality both quantitatively and qualitatively before concluding.

**Related Topics**

- Fictitious Revenues and Premature Revenue Recognition
- Concealed Liabilities and Expenses
- Improper Capitalization of Costs
- Improper Disclosures and Footnote Manipulation
- Inventory Observation and Count Procedures
- Confirmation of Receivables and Alternative Procedures
- Expected Credit Loss Models (CECL and IFRS 9) and Reserve Manipulation
- Business Combination Accounting and Purchase Price Allocation Analysis
- Goodwill Impairment Testing and Valuation Model Review
- Fair Value Measurement and Level 3 Valuation Risk
- Borrowing Base Fraud and Asset-Based Lending
- Beneish M-Score and Other Fraud Prediction Models
- Journal Entry Testing and Data Analytics in Fraud Examination
- SEC Enforcement Actions and Restatement Analysis
- Fraud Risk Assessment and Internal Control Design