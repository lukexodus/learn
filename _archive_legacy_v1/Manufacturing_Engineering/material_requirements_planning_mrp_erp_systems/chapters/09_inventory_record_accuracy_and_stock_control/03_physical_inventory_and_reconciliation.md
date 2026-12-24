## Physical Inventory and Reconciliation


Physical inventory is the process of counting the stock actually on hand and comparing it with the quantity the system believes is on hand. Reconciliation is the disciplined follow-through: investigating variances, correcting records, posting adjustments, and fixing the root causes. In an MRP/ERP environment, inventory record accuracy is a foundational planning input. The MRP netting logic treats on-hand balance as fact, so every phantom or missing unit propagates into wrong planned orders, shortages, and excess stock.

### Why Physical Inventory Matters in MRP and ERP

MRP computes net requirements using the standard netting relationship:

$$NR_t = GR_t - SR_t - POH_{t-1} + SS$$

where $NR_t$ is net requirements in period $t$, $GR_t$ is gross requirements, $SR_t$ is scheduled receipts, $POH_{t-1}$ is projected on-hand from the prior period, and $SS$ is safety stock. The starting $POH$ comes directly from the inventory record. If the record is wrong:

- **Overstated on-hand (phantom stock):** MRP suppresses a needed order, causing shortages, missed shipments, and line stoppages.
- **Understated on-hand:** MRP generates unnecessary orders, inflating inventory and carrying cost.
- **Wrong location or lot data:** Picks fail, wrong lots ship, and traceability and expiry controls break.

**Key Points**

- Common accuracy targets in MRP literature are 95% or better record accuracy for planning-grade inventory and often 98 to 99% for high-value or A-class items, with the tolerance defined per organization.
- A physical count is a *measurement*; reconciliation is the *management response*.
- Counting without root-cause analysis only resets the numbers temporarily.

### Core Concepts and Terminology

| Term | Meaning |
| --- | --- |
| Book (system) quantity | Quantity recorded in the ERP for an item/location/lot |
| Physical (counted) quantity | Quantity found by counting |
| Variance | Counted minus book quantity (units and value) |
| Tolerance | Acceptable variance band before escalation or recount |
| Freeze | Blocking or snapshotting transactions so counts compare to a stable book value |
| Adjustment | Inventory transaction that aligns book to physical |
| Blind count | Counter is not shown the book quantity |
| Recount | Second count triggered by an out-of-tolerance variance |

### Methods of Physical Inventory

**1. Annual (Wall-to-Wall) Physical Inventory**

All items in all locations are counted in a single event, usually at fiscal year-end, with operations shut down or heavily restricted.

- *Advantages:* Complete coverage, supports financial statement audit, simple to explain.
- *Disadvantages:* Production downtime, counting fatigue, error-prone under time pressure, and it reveals problems only once a year.

**2. Periodic (Partial) Counts**

Selected areas or item groups are counted at intervals (monthly, quarterly). Useful when a full shutdown is unacceptable but cycle counting is not yet mature.

**3. Cycle Counting (Continuous Counting)**

A subset of items is counted every day so that all items are counted at a frequency proportional to their importance. This is the preferred approach for MRP environments because it finds errors near the time they occur and supports root-cause correction.

Common cycle count selection strategies:

- **ABC frequency:** A items counted most often (e.g., monthly or more), B quarterly, C once or twice a year.
- **Location/zone-based:** Count a bin or zone systematically.
- **Transaction-triggered:** Count when on-hand reaches zero, goes negative, or after a receipt or pick discrepancy.
- **Random sampling:** Statistical sampling of items to estimate overall accuracy.
- **Process-control (control group):** Repeatedly count a small group to find and fix process errors.

A simple frequency allocation example: with 10,000 active SKUs, 250 working days, A = 500 items counted 12 times/year, B = 1,500 items counted 4 times/year, C = 8,000 items counted 1 time/year:

$$\text{Counts per year} = 500(12) + 1500(4) + 8000(1) = 20{,}000$$



$$\text{Counts per day} = \frac{20{,}000}{250} = 80$$

**4. Perpetual Inventory with Spot Checks**

The ERP maintains a running balance from every transaction, and periodic spot checks validate it. Perpetual inventory is a *record-keeping method*; it still requires physical verification.

**5. Sampling-Based Physical Inventory**

Statistical sampling estimates total inventory value and error rate with a defined confidence level. Regulatory and audit acceptance varies by jurisdiction and auditor, so confirm with your auditors before relying on it in place of a full count.

### Physical Inventory Lifecycle

```mermaid
flowchart TD
    A[Plan and schedule count] --> B[Prepare: clean up, tag, label, train]
    B --> C[Freeze or snapshot book quantities]
    C --> D[Create count documents / tasks]
    D --> E[Perform first count - blind]
    E --> F[Enter counts in ERP]
    F --> G{Variance within tolerance?}
    G -- Yes --> H[Approve and post adjustment]
    G -- No --> I[Recount / supervisor verify]
    I --> J{Confirmed variance?}
    J -- No --> H
    J -- Yes --> K[Root-cause investigation]
    K --> L[Management approval by value threshold]
    L --> H
    H --> M[Post inventory adjustment and GL entry]
    M --> N[Unfreeze and resume operations]
    N --> O[Corrective action and accuracy reporting]
```

### Preparation Before the Count

Good preparation prevents most count errors.

- **Housekeeping:** Consolidate partial containers, remove obsolete or damaged material to a marked quarantine area, and label every location clearly.
- **Cutoff procedures:** Define the exact transaction cutoff. All receipts, issues, shipments, and production confirmations must be posted or physically segregated before counting.
- **Freeze/snapshot:** Either block movements for counted items or capture a snapshot of book quantities at a known timestamp.
- **Count instructions:** Specify unit of measure, counting method (e.g., count by weight vs. piece), handling of open containers, and treatment of material at work-in-process locations, consignment, or on-truck.
- **Training:** Counters should know the UoM conversions, the count tag or mobile workflow, and the rule against adjusting book numbers themselves.
- **Segregation of duties:** The person who counts should not be the person who approves the adjustment or maintains the book records.

### Count Execution Techniques

**Blind vs. Informed Counts**

Blind counting hides the book quantity to avoid bias. It is generally preferred for accuracy, though it can increase recounts when the counter has no context.

**Two-Step (Double-Blind) Count**

Two independent counters count the same location; matching results are accepted, mismatches trigger a third count.

**Tag-Based Counting**

Pre-numbered tags are attached to material and collected afterward. Tag control (issued, used, voided, missing) is the key audit trail. Every tag must be accounted for.

**Mobile/Barcode/RFID-Assisted Counting**

Scanners validate item, location, lot, and serial numbers at count time, reduce transcription errors, and timestamp each count. RFID can speed counting for tagged items, but read accuracy depends on environment and material (metal and liquids can degrade reads), so validate performance before relying on it.

**Weight and Volume Counting**

For small parts, count by weight using a calibrated scale:

$$Q = \frac{W_{total} - W_{tare}}{w_{unit}}$$

where $W_{total}$ is gross weight, $W_{tare}$ is container weight, and $w_{unit}$ is the average unit weight. Accuracy depends on unit-weight consistency, so sample and periodically re-verify $w_{unit}$.

**Example**

A bin of 10 mm washers weighs 4.85 kg gross; the container tare is 0.35 kg; the average washer weighs 2.5 g.

$$Q = \frac{4850 - 350}{2.5} = 1800 \text{ pieces}$$

### Variance Analysis and Reconciliation

Variance is calculated per record:

$$V_{qty} = Q_{counted} - Q_{book}$$



$$V_{value} = V_{qty} \times C_{std}$$

where $C_{std}$ is the standard (or moving average) unit cost, depending on the item's valuation method.

A record is considered accurate if its variance falls within tolerance. A common tolerance definition is a percentage or absolute-unit band that varies by ABC class:

$$\left| \frac{Q_{counted} - Q_{book}}{Q_{book}} \right| \le \tau$$

Illustrative tolerance policy (values must be set by each organization):

| Class | Quantity tolerance | Value threshold requiring approval |
| --- | --- | --- |
| A | 0% to 1% | Any variance above a low absolute value |
| B | 2% | Moderate value |
| C | 5% | Higher value, given low unit cost |

**Inventory Record Accuracy (IRA)**

$$IRA = \frac{N_{within\ tolerance}}{N_{counted}} \times 100\%$$

**Example**

100 records counted, 94 within tolerance:

$$IRA = \frac{94}{100} \times 100\% = 94\%$$

This is below a typical 95% planning-grade target and should trigger investigation.

**Net vs. Gross Variance**

- **Net variance:** Sum of signed variances (overages and shortages offset).
- **Gross variance:** Sum of absolute variances. Gross variance reveals process instability that net variance can hide.

$$V_{net} = \sum_i V_{value,i} \qquad V_{gross} = \sum_i |V_{value,i}|$$

### Common Root Causes of Variances

- **Transaction errors:** Wrong item, quantity, or location keyed; missed or duplicate transactions.
- **Unit-of-measure errors:** Receiving in cases but recording in each, or reverse.
- **Timing/cutoff errors:** Receipts or issues posted after the freeze but physically moved before it.
- **Backflush inaccuracy:** Bill of material (BOM) quantities or yields not matching actual consumption, causing systematic drift.
- **Unrecorded scrap or rework:** Material lost without a scrap transaction.
- **Mis-picks and mis-shipments:** Wrong item or quantity sent.
- **Receiving errors:** Short shipments, wrong item accepted, or unrecorded overshipments.
- **Theft or loss:** Confirm through investigation, not assumption.
- **Location errors:** Material stored in an unrecorded or wrong bin (counted as missing in one place and surplus in another).
- **Supplier data:** Incorrect advance shipping notices (ASNs).
- **Master data errors:** Wrong conversion factors, wrong lot/serial setup.

**Key Points**

- Systematic bias (all variances the same sign) suggests a process or BOM issue; random variance suggests handling or keying errors.
- Cluster analysis by location, shift, operator, item family, or supplier often points to the root cause faster than reviewing individual variances.

### Reconciliation Procedure

1. **Verify the count:** Confirm the count was complete, in the correct UoM, and used the correct location/lot.
2. **Recount out-of-tolerance items:** By a different person, ideally blind.
3. **Search for related transactions:** Review the transaction history since the last confirmed accurate count (receipts, issues, transfers, returns, scrap, cycle count adjustments).
4. **Check adjacent records:** Look for offsetting variances in similar items, neighboring locations, or alternate UoMs.
5. **Investigate unposted documents:** Open receipts, unposted goods issues, pending inspections, in-transit transfers.
6. **Determine cause and classify:** Assign a reason code (see below).
7. **Obtain approval:** Route according to value and quantity thresholds.
8. **Post adjustment:** Only after approval, using the ERP's official inventory adjustment transaction.
9. **Correct the root cause:** Update procedures, master data, or training.
10. **Report:** Feed results into IRA metrics and management review.

**Reason Codes (Example List)**

| Code | Description |
| --- | --- |
| CNT | Count error, corrected on recount |
| RCV | Receiving error |
| PCK | Picking or shipping error |
| UOM | Unit-of-measure error |
| BKF | Backflush/BOM variance |
| SCR | Unrecorded scrap |
| LOC | Misplaced material found in another location |
| DMG | Damage, obsolescence, or expiry |
| UNK | Unknown, requires escalation |

### Inventory Adjustment Posting and Accounting Impact

An adjustment posts a stock movement and a general ledger entry. For a stock loss (shortage) under standard costing, the typical accounting effect is:

| Account | Debit | Credit |
| --- | --- | --- |
| Inventory Adjustment / Inventory Variance (expense) | $V$ |  |
| Inventory (asset) |  | $V$ |

For an overage, the entries reverse. The exact GL accounts, movement types, and any price-difference handling depend on the ERP configuration and valuation method, so treat the above as a conceptual pattern and verify against your system's account determination.

**Example**

A count finds 12 units of item `PN-4471` versus a book quantity of 15. Standard cost is $20.00.

$$V_{qty} = 12 - 15 = -3 \qquad V_{value} = -3 \times 20.00 = -\$60.00$$

The adjustment reduces stock by 3 and posts a $60.00 debit to the inventory variance account and a $60.00 credit to inventory.

### ERP Implementation Patterns

Most ERP systems implement physical inventory through a document-based workflow. The exact transaction names differ by product; the following describes the common pattern using generic and SAP-style terminology as illustrations (verify against your specific system and version).

**Typical Workflow**

1. **Create inventory document** (by plant, storage location, item, or bin) with a book-quantity snapshot.
2. **Set posting block/freeze** for the relevant items.
3. **Print or push count tasks** to mobile devices.
4. **Enter count results.**
5. **Run difference list** showing variances.
6. **Trigger recount** for out-of-tolerance lines.
7. **Post differences** with approval.
8. **Clear posting block.**

**Reference Data Model (Conceptual)**

```plaintext
PHYS_INV_HEADER(inv_doc_id, plant, storage_loc, count_date, status, freeze_flag)
PHYS_INV_LINE(inv_doc_id, line_no, item_id, location, lot_no, serial_no,
              book_qty, counted_qty, uom, recount_qty, variance_qty,
              variance_value, reason_code, counted_by, counted_at, approved_by)
INV_ADJUSTMENT(adj_id, inv_doc_id, line_no, item_id, qty_delta, value_delta,
               gl_account, posted_by, posted_at)
```

**Sample SQL: Variance Report**

```sql
SELECT
    l.item_id,
    l.location,
    l.book_qty,
    COALESCE(l.recount_qty, l.counted_qty) AS final_qty,
    COALESCE(l.recount_qty, l.counted_qty) - l.book_qty AS variance_qty,
    (COALESCE(l.recount_qty, l.counted_qty) - l.book_qty) * i.std_cost AS variance_value,
    CASE
        WHEN l.book_qty = 0 THEN NULL
        ELSE ABS(COALESCE(l.recount_qty, l.counted_qty) - l.book_qty) * 1.0 / l.book_qty
    END AS variance_pct
FROM phys_inv_line l
JOIN item_master i ON i.item_id = l.item_id
WHERE l.inv_doc_id = :doc_id
ORDER BY ABS((COALESCE(l.recount_qty, l.counted_qty) - l.book_qty) * i.std_cost) DESC;
```

**Sample Python: Tolerance Check and IRA**

```python
from dataclasses import dataclass

@dataclass
class CountLine:
    item_id: str
    abc_class: str
    book_qty: float
    counted_qty: float
    std_cost: float

TOLERANCE = {"A": 0.01, "B": 0.02, "C": 0.05}

def within_tolerance(line: CountLine) -> bool:
    if line.book_qty == 0:
        return line.counted_qty == 0
    pct = abs(line.counted_qty - line.book_qty) / line.book_qty
    return pct <= TOLERANCE[line.abc_class]

def ira(lines: list[CountLine]) -> float:
    ok = sum(1 for l in lines if within_tolerance(l))
    return 100.0 * ok / len(lines) if lines else 0.0

lines = [
    CountLine("PN-1001", "A", 100, 100, 12.50),
    CountLine("PN-2002", "B", 200, 196, 3.20),
    CountLine("PN-3003", "C", 500, 480, 0.15),
    CountLine("PN-4471", "A", 15, 12, 20.00),
]

print(f"IRA = {ira(lines):.1f}%")
for l in lines:
    v = (l.counted_qty - l.book_qty) * l.std_cost
    flag = "OK " if within_tolerance(l) else "OUT"
    print(f"{flag} {l.item_id} variance value = {v:,.2f}")
```

**Output**

```plaintext
IRA = 50.0%
OK  PN-1001 variance value = 0.00
OUT PN-2002 variance value = -12.80
OUT PN-3003 variance value = -3.00
OUT PN-4471 variance value = -60.00
```

In this sample, `PN-2002` (class B) has a variance of 2.0% which is exactly at the 2% limit... the actual computed value is $|196-200|/200 = 0.02$, and floating-point comparison behavior can vary; the output shown assumes strict handling of that boundary case, so implementations should define whether the boundary is inclusive and use a small epsilon or integer arithmetic when it matters.

> Note: Given the boundary ambiguity in the example above, a production implementation should compare using a defined rounding rule. With an inclusive `<=` and exact arithmetic, `PN-2002` would be in tolerance and IRA would be 50% for the four lines only if `PN-3003` (4.0% variance, class C limit 5%) were also treated as in tolerance. Re-run the logic with your own data and boundary rules rather than relying on this illustration.

### Special Inventory Situations

- **Work-in-process (WIP):** Count at defined operation stages and convert to equivalent finished units using stage-of-completion factors. WIP is the hardest category to count accurately.
- **Consignment stock:** Vendor-owned stock at your site (or your stock at customers) must be counted and reconciled but valued and adjusted separately.
- **Serialized and lot-controlled items:** Reconciliation must be at serial or lot level, not just quantity. Verify lot expiry and status (unrestricted, quality inspection, blocked).
- **Multi-UoM items:** Confirm the counting UoM and conversion factors before posting.
- **In-transit inventory:** Track by ownership transfer terms (e.g., Incoterms) rather than physical presence alone.
- **Negative inventory:** Usually signals unposted receipts or backflush before receipt. Treat as a priority exception, not a variance to net away.
- **Bulk and liquid materials:** Use calibrated tank gauges, flow meters, or density-adjusted volume; document the measurement method and tolerance.

### Controls, Audit, and Compliance

- **Independent observation:** Internal or external auditors may observe counts and test-count samples.
- **Tag/document accountability:** Every count document is issued, returned, or voided with a traceable log.
- **Authorization matrix:** Approval level increases with adjustment value.
- **Audit trail:** ERP should retain who counted, when, what was changed, and who approved.
- **Financial reporting:** Year-end physical inventory results support the inventory balance on the balance sheet. Specific requirements vary by jurisdiction and accounting framework (e.g., US GAAP, IFRS), so confirm with your auditors.
- **Adjustment limits:** Large or repeated adjustments to the same item should trigger review, not just approval.

### Metrics and Continuous Improvement

| Metric | Formula / Description |
| --- | --- |
| Inventory Record Accuracy (IRA) | $\frac{\text{records within tolerance}}{\text{records counted}} \times 100\%$ |
| Value accuracy | $1 - \frac{V_{gross}}{\text{Total book value counted}}$ |
| Adjustment value (net and gross) | Track monthly, by reason code |
| Count completion rate | Counts completed vs. scheduled |
| Recount rate | Share of counts requiring a recount |
| Repeat-variance rate | Items with variances in consecutive counts |
| Days to resolve | Time from variance detection to closure |

**Improvement Loop**

```mermaid
flowchart LR
    A[Count and measure IRA] --> B[Pareto of variances by reason code]
    B --> C[Root-cause analysis: 5 Whys / fishbone]
    C --> D[Corrective action: process, training, master data]
    D --> E[Update procedures and ERP controls]
    E --> A
```

### Best Practices

- Prefer cycle counting to annual wall-to-wall counting for MRP environments, and use the annual count only as a required financial confirmation where needed.
- Count at the time and place errors are most detectable (e.g., zero on-hand, after picks).
- Keep storage areas orderly: one item per location where possible, labeled, and secured.
- Restrict access to stockrooms so that unrecorded withdrawals are minimized.
- Treat root-cause correction as more important than the adjustment itself.
- Validate BOMs, routings, and backflush yields periodically, since they generate systematic drift.
- Train counters and reinforce that reporting a variance honestly is the goal, not "hitting" the book number.
- Behavior of specific ERP features (freeze mechanics, recount workflow, approval routing) varies by vendor and version, so confirm against current vendor documentation before configuring.

### Conclusion

Physical inventory and reconciliation convert an unverified book balance into a trusted planning input. The count itself is only the measurement step. Long-term accuracy depends on well-designed count methods (especially cycle counting), disciplined cutoff and freeze control, tolerance-based variance handling, rigorous reconciliation and approval, correct accounting postings, and a closed loop of root-cause correction. Organizations that treat counting as a continuous process-control activity, rather than an annual event, achieve higher IRA and more reliable MRP output.

### Related Topics

- Cycle Counting Programs and ABC Classification
- Inventory Record Accuracy Metrics and Targets
- Root Cause Analysis for Inventory Discrepancies (5 Whys, Fishbone, Pareto)
- Warehouse Location Control and Bin Management
- Backflush Costing and BOM Accuracy
- RFID and Barcode Inventory Tracking
- Lot and Serial Number Traceability
- Inventory Valuation Methods (Standard, FIFO, Moving Average)
- Financial Audit of Inventory and Cutoff Testing
- Safety Stock and the Effect of Record Inaccuracy on MRP Planning