## Shelf Life, Expiration, and FEFO, FIFO, and LIFO Rules


Shelf life is the period during which a material or product remains within its defined quality, safety, and performance specifications when stored under specified conditions. Expiration is the point at which that assurance ends. FEFO (first-expired, first-out), FIFO (first-in, first-out), and LIFO (last-in, first-out) are the rules that determine *which* lot or unit of stock is issued, picked, or consumed first. In an MRP/ERP environment these concepts sit at the intersection of inventory record accuracy, quality management, warehouse execution, costing, and regulatory compliance. The stock rotation rule governs physical flow, which in turn drives waste, freshness at delivery, customer satisfaction, and (depending on the valuation method) the inventory value on the books.

Terminology and system behavior differ by industry and vendor. The definitions below describe widely used conventions; confirm the exact behavior of your ERP, applicable regulations, and product-specific stability data before configuring rules.

### Core Definitions

| Term | Meaning |
| --- | --- |
| Shelf life | Total duration a product remains acceptable from its manufacturing (or other reference) date |
| Total shelf life (TSL) | Full shelf-life duration in days, months, or years |
| Remaining shelf life (RSL) | Time left until expiry at a given moment |
| Expiration date | Date after which the product should not be sold, issued, or used |
| Best-before date | Date until which quality is expected to be optimal; often a quality indicator rather than a safety limit |
| Use-by date | Date after which the product should not be consumed or used for safety reasons |
| Retest date (re-evaluation date) | Date at which a material (common for raw materials and chemicals) must be retested to confirm it still meets specification, potentially extending its usable life |
| Minimum remaining shelf life (MRSL) | Customer- or process-specified minimum RSL required at delivery or at use |
| Date of manufacture (DOM) | Production or filling date, the usual start of the shelf-life clock |
| Goods receipt date (GR date) | Date stock entered the warehouse, the reference for FIFO |
| Sell-by / ship-by date | Internal or retailer-defined date to move product out, earlier than expiry |

**Key Points**

- Which date starts the shelf-life clock (manufacture, packing, or receipt) is defined per item and must be documented; it varies by product and regulation.
- Best-before and use-by carry different regulatory and safety meanings in many jurisdictions, so the difference matters for disposition decisions.
- Expiry is attached to the lot or batch (or sometimes the handling unit or serial), not the item as a whole.

### Shelf Life Mathematics

Let $D_{mfg}$ be the date of manufacture, $D_{exp}$ the expiry date, $TSL$ the total shelf life, and $t$ the current date.

$$TSL = D_{exp} - D_{mfg}$$



$$RSL_t = D_{exp} - t$$



$$RSL\%_t = \frac{D_{exp} - t}{TSL} \times 100\%$$

Age of a lot:

$$Age_t = t - D_{mfg} = TSL - RSL_t$$

**Example**

A product has $TSL = 180$ days. It was made on 2026-07-01, so $D_{exp}$ = 2026-12-28. On 2026-09-21 (82 days after manufacture):

$$RSL_t = 180 - 82 = 98 \text{ days} \qquad RSL\% = \frac{98}{180} \times 100\% \approx 54.4\%$$

**Shelf-Life Acceptance at Delivery**

A lot qualifies for a customer order if its remaining shelf life at the *planned delivery date* $t_{del}$ satisfies:

$$D_{exp} - t_{del} \ge MRSL$$

Note that the test uses the delivery date, not the pick date, so transit time must be included:

$$D_{exp} - (t_{pick} + L_{transit}) \ge MRSL$$

where $L_{transit}$ is transit lead time.

**Example**

A customer requires $MRSL = 60$ days at delivery. Transit takes 5 days. A lot expiring in 62 days from the pick date has 57 days remaining at delivery and is rejected for that customer, even though it looks acceptable at pick time.

### Shelf-Life Stages and Policies

Many organizations define lifecycle thresholds as percentages of $TSL$ so that stock is escalated before it becomes waste. The percentages below are illustrative and must be set from business and regulatory requirements.

| Stage | Illustrative RSL% | Typical action |
| --- | --- | --- |
| Fresh | Above 66% | Available to all customers |
| Standard | 33% to 66% | Available to most customers; prioritized for issue |
| Short-dated | 10% to 33% | Restricted to customers accepting lower MRSL; promotions or discounts |
| Near-expiry | Below 10% | Escalate: markdown, donate (where allowed), rework, or scrap |
| Expired | 0% or below | Block, and dispose per procedure |

```mermaid
flowchart LR
    A[Fresh<br/>RSL above 66%] --> B[Standard<br/>33-66%]
    B --> C[Short-dated<br/>10-33%]
    C --> D[Near-expiry<br/>below 10%]
    D --> E[Expired<br/>0% or less]
    E --> F[Blocked and dispositioned]
    D --> G[Markdown / donate / rework]
    C --> H[Restricted allocation to tolerant customers]
```

### Stock Rotation Rules

**FIFO: First-In, First-Out**

The lot received earliest (oldest goods receipt date) is issued first.

- **Basis:** Goods receipt date or production date.
- **Best suited for:** Items with no expiry but subject to deterioration, obsolescence, or design revisions; general stock where age correlates with risk.
- **Strength:** Simple to implement and audit; aligns with the natural flow of first-received stock.
- **Weakness:** Ignores expiry. A later-received lot with a shorter shelf life can expire while an older, longer-dated lot is issued first.

**FEFO: First-Expired, First-Out**

The lot with the earliest expiry date is issued first, regardless of when it arrived.

- **Basis:** Expiry (or best-before) date.
- **Best suited for:** Perishables, pharmaceuticals, chemicals, adhesives, food, and any product whose value is limited by expiry.
- **Strength:** Minimizes expiry-related waste.
- **Weakness:** Requires accurate expiry data per lot; can conflict with customer MRSL requirements (the earliest-expiring lot may not qualify for a demanding customer); requires more warehouse discipline and system support.

**LIFO: Last-In, First-Out**

The most recently received lot is issued first.

- **Basis:** Latest goods receipt date.
- **Physical use:** Uncommon for shelf-life-sensitive stock. Some bulk materials, stacked non-perishables, or dead-end storage structures (for example, drive-in racking or bulk piles) naturally behave as LIFO for physical access reasons.
- **Costing use:** LIFO is also a valuation method (inventory costing) distinct from the physical picking rule. Its permissibility depends on the accounting framework: it is allowed under US GAAP (with tax conformity requirements) but is prohibited under IFRS. Verify the current requirements for your jurisdiction and framework.
- **Risk:** Applied physically to dated goods, it maximizes expiry risk for older stock.

**Comparison**

| Attribute | FIFO | FEFO | LIFO |
| --- | --- | --- | --- |
| Sort key | Oldest receipt first | Earliest expiry first | Newest receipt first |
| Needs expiry date per lot | No | Yes | No |
| Expiry waste risk | Medium | Lowest | Highest (for dated goods) |
| Typical industries | General goods, electronics | Food, pharma, chemicals | Bulk storage, some costing methods |
| Physical vs. valuation | Both | Physical (valuation independent) | Both (distinct meanings) |
| Complexity | Low | Medium to high | Low |

**Physical Rule vs. Costing Method**

A frequent source of confusion: FEFO/FIFO/LIFO can describe (1) the *physical flow rule* used to pick stock and (2) the *cost-flow assumption* used to value stock and cost of goods sold. They need not match. A warehouse may physically pick FEFO while the ledger values inventory at standard cost or moving average price. Under FIFO costing, the cost of goods sold uses the oldest layer costs first:

$$COGS = \sum_{i} q_i \, c_i \quad \text{(oldest layers consumed first)}$$

**Example (Costing Layers)**

Receipts: 100 units at $10.00 (layer 1), then 100 units at $12.00 (layer 2). Sale of 150 units.

| Method | COGS | Ending inventory |
| --- | --- | --- |
| FIFO | $100(10) + 50(12) = \$1{,}600$ | $50(12) = \$600$ |
| LIFO | $100(12) + 50(10) = \$1{,}700$ | $50(10) = \$500$ |

In a rising-cost environment LIFO shows higher COGS and lower ending inventory. This valuation outcome is independent of which physical units left the warehouse.

### Decision Logic: Choosing the Rule

```mermaid
flowchart TD
    A[Item and lot-controlled?] -- No --> B[FIFO by receipt date or no rotation rule]
    A -- Yes --> C{Expiry date recorded per lot?}
    C -- No --> B
    C -- Yes --> D{Product perishable or<br/>expiry-limited?}
    D -- Yes --> E[FEFO]
    D -- No --> F{Age-sensitive or<br/>revision-sensitive?}
    F -- Yes --> B
    F -- No --> G[Policy or physical layout decides:<br/>FIFO by default, LIFO only if<br/>layout forces it]
    E --> H{Customer MRSL rules?}
    H -- Yes --> I[FEFO with MRSL filter]
    H -- No --> E
```

### Allocation Algorithm: FEFO with MRSL and Status Filters

A robust picking or allocation routine applies filters first, then sorts, then consumes lots until demand is met:

1. **Filter by status:** Only unrestricted stock (exclude blocked and quality-inspection stock).
2. **Filter by expiry:** Exclude expired lots and lots that will not meet MRSL at delivery.
3. **Filter by customer or lot constraints:** Customer-specific lot exclusions or required attributes.
4. **Sort:** By expiry ascending (FEFO), receipt date ascending (FIFO), or receipt date descending (LIFO). Use a deterministic tie-breaker (for example, by lot number, then location).
5. **Allocate:** Consume from the sorted list until demand is satisfied.
6. **Report shortfall:** If eligible quantity is less than demand, report the shortfall rather than silently violating MRSL.

**Sample Python Implementation**

```python
from dataclasses import dataclass
from datetime import date, timedelta
from enum import Enum

class Rule(Enum):
    FIFO = "FIFO"
    FEFO = "FEFO"
    LIFO = "LIFO"

@dataclass
class Lot:
    lot_no: str
    qty: float
    received: date
    expiry: date | None
    status: str

def allocate(lots, demand, rule, ship_date, transit_days=0, mrsl_days=0):
    delivery = ship_date + timedelta(days=transit_days)

    eligible = []
    for l in lots:
        if l.status != "UNRESTRICTED" or l.qty <= 0:
            continue
        if l.expiry is not None:
            if l.expiry <= ship_date:
                continue  # already expired at pick
            if (l.expiry - delivery).days < mrsl_days:
                continue  # fails MRSL at delivery
        eligible.append(l)

    if rule is Rule.FEFO:
        far_future = date.max
        eligible.sort(key=lambda l: (l.expiry or far_future, l.received, l.lot_no))
    elif rule is Rule.FIFO:
        eligible.sort(key=lambda l: (l.received, l.lot_no))
    else:  # LIFO
        eligible.sort(key=lambda l: (l.received, l.lot_no), reverse=True)

    picks, remaining = [], demand
    for l in eligible:
        take = min(l.qty, remaining)
        picks.append((l.lot_no, take))
        remaining -= take
        if remaining <= 0:
            break
    return picks, max(remaining, 0)

today = date(2026, 9, 21)
lots = [
    Lot("A", 100, date(2026, 8, 1),  date(2026, 11, 20), "UNRESTRICTED"),
    Lot("B", 200, date(2026, 9, 1),  date(2026, 10, 25), "UNRESTRICTED"),
    Lot("C", 150, date(2026, 9, 10), date(2027, 3, 1),   "UNRESTRICTED"),
    Lot("D",  80, date(2026, 7, 15), date(2026, 9, 15),  "UNRESTRICTED"),
]

for rule in (Rule.FIFO, Rule.FEFO, Rule.LIFO):
    picks, short = allocate(lots, 250, rule, today, transit_days=3, mrsl_days=10)
    print(rule.value, picks, "short:", short)
```

**Output**

```plaintext
FIFO [('A', 100), ('B', 150)] short: 0
FEFO [('B', 200), ('A', 50)] short: 0
LIFO [('C', 150), ('B', 100)] short: 0
```

Lot D is excluded because it expired before the ship date. Lot B expires 2026-10-25, which is 33 days after the delivery date of 2026-09-24, so it passes the 10-day MRSL. FEFO consumes B (earliest valid expiry) before A, while FIFO consumes A (earliest receipt) before B.

### Sample SQL: Expiry Risk Report

```sql
SELECT
    b.item_id,
    b.lot_no,
    b.location,
    b.qty_on_hand,
    l.expiry_date,
    (l.expiry_date - CURRENT_DATE) AS days_to_expiry,
    ROUND(100.0 * (l.expiry_date - CURRENT_DATE)
          / NULLIF((l.expiry_date - l.mfg_date), 0), 1) AS rsl_pct,
    b.qty_on_hand * i.std_cost AS value_at_risk,
    CASE
        WHEN l.expiry_date <= CURRENT_DATE THEN 'EXPIRED'
        WHEN (l.expiry_date - CURRENT_DATE) * 1.0 / NULLIF((l.expiry_date - l.mfg_date), 0) < 0.10 THEN 'NEAR_EXPIRY'
        WHEN (l.expiry_date - CURRENT_DATE) * 1.0 / NULLIF((l.expiry_date - l.mfg_date), 0) < 0.33 THEN 'SHORT_DATED'
        ELSE 'OK'
    END AS shelf_stage
FROM stock_balance b
JOIN lot_master l  ON l.item_id = b.item_id AND l.lot_no = b.lot_no
JOIN item_master i ON i.item_id = b.item_id
WHERE b.qty_on_hand > 0
  AND b.status <> 'BLOCKED'
ORDER BY l.expiry_date;
```

Date arithmetic syntax differs by database engine (for example, some return an interval rather than an integer), so adapt for your platform.

### ERP Configuration Concepts

The configuration objects below appear under different names in different systems (a strategy or rule set for picking, an item-level shelf-life setting, and a customer-level MRSL setting).

| Configuration | Purpose |
| --- | --- |
| Item shelf-life flag and total shelf life | Enables expiry tracking; system calculates expiry from the reference date |
| Shelf-life reference date | Manufacture date, receipt date, or manually entered |
| Minimum remaining shelf life (item, customer, or order level) | Prevents receiving or shipping stock that is too close to expiry |
| Rounding rule for expiry | Round to day, week-end, or month-end, depending on labeling policy |
| Stock removal / picking strategy | FEFO, FIFO, LIFO, or location-based (for example, nearest bin), selected by item, warehouse, or storage type |
| Lot selection at goods issue | Automatic determination vs. manual selection with validation against the rule |
| Expiry blocking | Automatic transfer of expired stock to blocked status (system job or batch process) |
| Receipt validation | Reject receipts whose RSL is below the minimum threshold |
| Dated-stock alerts | Notifications by threshold (days or percent of TSL) |

**Key Points**

- Where the system allows manual lot override at pick, log the override with a reason code and review override rates.
- Automatic expiry blocking should run on a schedule and post a status change transaction with an audit trail, since expired stock left in unrestricted status is both a compliance risk and a source of phantom availability.
- Expiry data must be captured at goods receipt, and validated (expiry after manufacture, within plausible TSL) to prevent data-entry errors from corrupting FEFO decisions.

### Impact on MRP and Planning

- **Available supply:** Expired or soon-to-expire stock should not count as plannable availability. If MRP counts expired stock as on-hand, it under-orders and creates shortages.
- **Shelf-life-aware planning:** Planned receipts should consider that material received with less than required MRSL is unusable. Some systems support shelf-life-aware availability checks (for example, counting only stock that will satisfy MRSL at the required date).
- **Lot sizing and safety stock:** Short shelf life pushes toward smaller, more frequent lots. The effective maximum useful cover in days is bounded by shelf life:

$$Cover_{max} \le TSL - MRSL_{customer} - L_{transit} - L_{handling}$$

- **Demand smoothing and shelf-life risk:** Excess stock beyond the consumption possible before expiry is expected waste. For an item with average daily demand $d$ and usable window $W$ days (usable shelf life at receipt), the maximum useful lot size is approximately:

$$Q_{max} \approx d \times W$$

**Example**

Demand is 40 units/day; usable window after receipt is 25 days. Ordering more than $40 \times 25 = 1{,}000$ units per lot risks expiry before consumption (assuming steady demand; real demand variability requires a more conservative figure).

- **Rework and re-dating:** Some materials can be retested or relabeled with an extended retest date, subject to quality approval and regulation. Re-dating without validated authority is a compliance violation, so restrict this capability.

### Warehouse Execution and Physical Controls

- **Storage layout supports the rule:** FEFO/FIFO is easiest with flow-through racking (gravity flow), where stock loaded at the back exits from the front, and hardest in drive-in or bulk stacking, which behaves LIFO. Layout must match the chosen rule.
- **Lot segregation:** Avoid mixing lots with different expiry dates in one bin; if mixing is unavoidable, the system should track lots in the bin and enforce pick order.
- **Labeling:** Expiry date and lot number on every unit, case, and pallet in readable and scannable form (for example, GS1 barcode with application identifiers for lot and expiry).
- **Scan validation at pick:** The mobile workflow should validate that the scanned lot matches the system-directed lot, or, if substituting, that the substituted lot's expiry is not later than the directed lot's (for FEFO).
- **Putaway rules:** Newer, longer-dated stock is placed behind older stock, or in reserve locations feeding forward pick faces.
- **Cold chain and environmental controls:** Shelf life is valid only under specified storage conditions. Temperature excursions can shorten effective shelf life, so excursion records should trigger a quality hold and re-evaluation, not an automatic continuation of the original expiry.
- **Physical counting:** Counts must verify lot and expiry, not just quantity, to detect misfiled lots and mis-dated labels.

### Impact on Inventory Record Accuracy

Shelf-life and rotation problems create a distinctive class of record errors:

- **Wrong-lot picks:** The system relieves lot A while the operator takes lot B, leaving both lots wrong and breaking FEFO order (a lot-level variance with zero item-level variance).
- **Incorrect expiry at receipt:** A mistyped date corrupts FEFO ordering and expiry alerts until detected.
- **Expired stock in unrestricted status:** System shows availability that cannot legally or safely be shipped.
- **Rotation failures:** Older stock buried behind newer stock, discovered only when it expires.
- **Unrecorded write-offs:** Expired stock discarded without a scrap transaction, leaving phantom inventory.

**Count Verification for Dated Goods**

A count should record item, location, lot, expiry (verify against label), status, and quantity. Expiry mismatches between label and record are variances requiring investigation even when the quantity matches.

**Rotation Compliance Measure**

$$\text{FEFO compliance} = \frac{\text{picks following the directed lot order}}{\text{total picks}} \times 100\%$$

**Expiry Write-Off Rate**

$$\text{Expiry loss rate} = \frac{\text{value written off for expiry}}{\text{average inventory value}} \times 100\%$$

### Accounting Treatment of Expired Stock

Expired stock is typically written off (or written down to net realizable value if it retains salvage value). A conceptual posting under standard costing:

| Account | Debit | Credit |
| --- | --- | --- |
| Inventory Write-off / Scrap Expense | $V$ |  |
| Inventory (asset) |  | $V$ |

where $V = Q_{expired} \times C_{std}$. Some organizations maintain a provision for expected expiry losses on short-dated stock in advance of the actual write-off. The correct treatment depends on the accounting framework and company policy, so confirm with your finance team and auditors.

**Example**

A blocked lot of 300 units (standard cost $5.00) is confirmed expired:

$$V = 300 \times 5.00 = \$1{,}500$$

The scrap posting removes 300 units from inventory and records a $1,500 expense.

### Industry and Regulatory Considerations

- **Food and beverage:** Date-marking rules (best-before vs. use-by) and legal restrictions on selling past use-by dates vary by jurisdiction. Donation of near-expiry goods may be governed by food-safety and liability rules.
- **Pharmaceutical and medical devices:** Expiry dates are validated by stability studies; selling or using expired product is generally prohibited. Extension of expiry or retest dates requires documented justification and regulatory compliance. Good manufacturing and distribution practice guidelines often mandate FEFO-style rotation and quarantine of expired stock.
- **Chemicals and coatings:** Retest dates and potency degradation determine usability; safety data may require special disposal of expired hazardous material.
- **Automotive and aerospace:** Shelf-life-limited items (sealants, adhesives, elastomers, rubber components) often have cure-life or age-life limits with documented storage and thaw/exposure tracking.
- **Retail and customer requirements:** Large retailers commonly specify MRSL at delivery (often as a percentage of TSL), with penalties or rejection for non-conforming deliveries.

Requirements differ by region and product class, so verify the applicable regulations and customer agreements.

### Exceptions and Special Cases

- **Extended-life and re-tested material:** After a successful retest, the lot's retest date is updated under quality authorization, with a record of the test and approval.
- **Products with dual dates:** Some items have both a use-by date after opening and an unopened expiry; the system may need to track open-date and derived expiry for opened containers.
- **Cure-life and thaw-life materials:** Total life may be limited by cumulative exposure time outside controlled storage, not only the calendar date.
- **Consignment and vendor-managed inventory:** Rotation responsibility and expiry-loss liability should be defined contractually and reflected in status handling.
- **Returns:** Returned goods usually cannot be restocked with their original expiry unless integrity is verified, and many organizations require the remaining shelf life to exceed a threshold before returned goods re-enter sellable stock.
- **Kitting and assemblies:** The finished item's expiry is typically driven by the *shortest* component expiry:

$$D_{exp,\,assembly} = \min_{i}\left( D_{exp,\,i} \right)$$

- **Blended or repacked lots:** The new lot's expiry is normally derived from the earliest expiry of the source lots (or per regulatory rules for the product), and genealogy must link parent lots.

### Metrics and Monitoring

| Metric | Purpose |
| --- | --- |
| Expired stock value and quantity | Direct waste and compliance exposure |
| Expiry loss rate | Waste as a share of average inventory value |
| Near-expiry stock value (by stage) | Early warning for markdown or redistribution |
| Average RSL% at receipt | Supplier freshness performance |
| Average RSL% at delivery | Customer freshness performance and MRSL compliance |
| FEFO/FIFO compliance rate | Physical adherence to the rotation rule |
| Lot override rate at pick | Process discipline and system trust |
| Days of expiry-limited cover | Comparison of on-hand cover vs. remaining shelf life |
| Expiry data error rate | Data quality at receipt |

### Best Practices

- Choose the rotation rule per item class from expiry sensitivity, not as a single company-wide default; use FEFO for dated goods, FIFO for age-sensitive undated goods, and permit LIFO only where physical layout forces it or where a specific business case justifies it.
- Capture and validate expiry at receipt, preferably by scanning GS1 barcodes, and reject or hold receipts with insufficient remaining shelf life.
- Enforce lot scanning at pick and issue, and log every override with a reason code.
- Run scheduled jobs to block expired stock and to alert on shelf-life thresholds, and route exceptions to an accountable owner.
- Align warehouse layout, putaway, and replenishment with the rotation rule.
- Apply customer MRSL and transit time in allocation logic so shipments are not rejected at the dock.
- Keep MRP availability consistent with shelf-life status so expired or unusable stock does not suppress planned orders.
- Include lot, expiry, and status in every physical and cycle count.
- Restrict expiry-date and retest-date changes to authorized roles, with documentation and an audit trail.
- Report and act on near-expiry stock early, when disposition options (markdown, transfer, donation, rework) still exist.
- Validate the behavior of shelf-life, availability-check, and picking-strategy features in a test environment, since capabilities differ across ERP products and versions.

### Conclusion

Shelf life defines how long stock remains usable, and FEFO, FIFO, and LIFO define which stock is used first. FEFO minimizes expiry waste for dated goods, FIFO preserves age-based rotation for general stock, and LIFO is confined to niche physical or costing contexts, with an important distinction between physical picking rules and inventory cost-flow assumptions. Reliable execution depends on accurate expiry data captured at receipt, lot-level status control, allocation logic that applies MRSL and transit time, warehouse layouts and scanning workflows that physically enforce rotation, and MRP logic that excludes unusable stock. Combined with lot-level counting, timely expiry blocking, and disciplined write-off accounting, these practices protect customers, reduce waste, and keep inventory records aligned with the reality on the shelf.

### Related Topics

- Lot, Batch, and Serial Number Tracking and Genealogy
- Stock Status Categories and Expiry-Driven Blocking
- Available-to-Promise with Shelf-Life Constraints
- Inventory Valuation Methods (Standard, FIFO, Moving Average, LIFO under US GAAP)
- Cold Chain Management and Temperature Excursion Handling
- Warehouse Slotting, Flow Racking, and Putaway Strategies
- Retest, Re-dating, and Stability Programs
- Recall Management and Mock Recalls
- Markdown, Donation, and Redistribution of Near-Expiry Stock
- GS1 Barcode Standards for Lot and Expiry Data Capture