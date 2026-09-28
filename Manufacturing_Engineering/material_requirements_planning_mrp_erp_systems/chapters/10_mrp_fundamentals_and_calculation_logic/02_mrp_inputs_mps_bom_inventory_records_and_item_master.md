## MRP Inputs: MPS, BOM, Inventory Records, and Item Master


### Definition

MRP is a calculation engine whose output quality is entirely bounded by the accuracy and completeness of four data sources feeding it: the **Master Production Schedule (MPS)**, the **Bill of Materials (BOM)**, **Inventory Records**, and the **Item Master**. These are not independent, optional data points — each supplies a distinct, mandatory parameter to the netting/explosion/offset calculation, and a deficiency in any one propagates directly into incorrect planned orders across every downstream BOM level.

### Overview of the Four Inputs

```mermaid
flowchart TD
    A["Master Production Schedule (MPS)"] --> E["MRP Calculation Engine"]
    B["Bill of Materials (BOM)"] --> E
    C["Inventory Records"] --> E
    D["Item Master"] --> E
    E --> F["Time-Phased Planned Orders"]
    F --> G["Planned Purchase Requisitions"]
    F --> H["Planned Production Orders"]
```

### 1. Master Production Schedule (MPS)

#### Purpose

The MPS states **what end items will be built, in what quantity, and by when** — it is the top-level demand driver that MRP explodes downward through the BOM. The MPS is derived from a combination of confirmed sales orders, forecasts, and, in some environments, distribution requirements from downstream locations, reconciled against the aggregate plan established during Sales & Operations Planning (S&OP).

#### Key Attributes Consumed by MRP

| Attribute | Role in MRP |
| --- | --- |
| End item / part number | Identifies the top-level BOM to explode |
| Quantity | Drives gross requirement quantity at level 0 |
| Due date / period | Anchors the time-phased bucket for requirement |
| Order status (firm/planned) | Determines whether MRP can reschedule or must respect as fixed |

#### Time Fences

The MPS is typically governed by **time fences** — points in the planning horizon beyond which changes are increasingly restricted:

- **Demand time fence**: within this window, only actual (firm) orders are considered, not forecast.
- **Planning time fence**: within this window, changes to the MPS require manual override due to committed material/capacity; beyond it, the system can freely adjust the plan.

$$\text{GrossRequirement}_{0,t} = \sum_{\text{MPS entries due in period } t} \text{Qty}$$

where $\text{GrossRequirement}_{0,t}$ is the level-0 (top BOM level) gross requirement in period $t$, the starting point of MRP explosion.

### 2. Bill of Materials (BOM)

#### Purpose

The BOM defines the **product structure** — which components, in what quantities, compose each parent item — and is the mechanism by which MRP converts a single top-level requirement into dependent demand at every subordinate level.

$$\text{GrossRequirement}_{c,t} = \sum_{p} \left( \text{QtyPer}_{p,c} \times \text{PlannedOrderRelease}_{p,t} \right)$$

where $c$ is a component, $p$ ranges over parent items using $c$, and $\text{QtyPer}_{p,c}$ is the quantity of $c$ required per unit of $p$.

#### Key Attributes Consumed by MRP

| Attribute | Role in MRP |
| --- | --- |
| Parent-component relationship | Defines explosion path (single-level and multi-level) |
| Quantity per assembly | Scalar multiplier for dependent demand calculation |
| BOM level / low-level code | Determines calculation sequence across the full structure |
| Effectivity dates/serial/lot | Determines which component version applies for a given order |
| Scrap/yield factor | Inflates gross requirement to account for expected loss |

#### Low-Level Coding

MRP does not explode purely top-down in a single pass; it must process every item at its **lowest low-level code** across the entire product structure to correctly net commonality — an item used in multiple parents at different BOM depths is planned only once, after all its parent-level requirements have been aggregated.

$$\text{LowLevelCode}(i) = \max_{\text{all BOMs containing } i} \left( \text{depth of } i \text{ in that BOM} \right)$$

MRP processes items in ascending low-level code order (0, 1, 2, ...), guaranteeing every parent's requirement is fully calculated before its components are netted.

With scrap factor incorporated:

$$\text{GrossRequirement}_{c,t} = \sum_{p} \left( \text{QtyPer}_{p,c} \times \text{PlannedOrderRelease}_{p,t} \times (1 + \text{ScrapFactor}_c) \right)$$

### 3. Inventory Records

#### Purpose

Inventory records supply the **current supply position** — what is already on hand or already on order — that MRP nets against gross requirements before generating any new planned order. This is the input most directly tied to day-to-day transactional accuracy (receipts, issues, adjustments, cycle counts).

#### Key Attributes Consumed by MRP

| Attribute | Role in MRP |
| --- | --- |
| On-hand quantity | Reduces net requirement directly |
| Scheduled receipts (open POs/WOs) | Treated as incoming supply, reduces net requirement in the period due |
| Allocated/reserved quantity | Excluded from available on-hand for new demand |
| Safety stock | Establishes a floor below which on-hand should not fall, effectively inflating requirements |
| Lot/serial status (available, QC hold, quarantine) | Determines whether a quantity counts as usable supply |

$$\text{NetRequirement}_t = \max\left(0,\; \text{GrossRequirement}_t + \text{SafetyStock} - \text{ProjectedOnHand}_{t-1} - \text{ScheduledReceipts}_t\right)$$



$$\text{ProjectedOnHand}_t = \text{ProjectedOnHand}_{t-1} + \text{ScheduledReceipts}_t + \text{PlannedOrderReceipts}_t - \text{GrossRequirement}_t$$

Inventory record accuracy directly determines MRP output validity — this is why cycle counting, adjustment controls, and lot/serial tracking (covered under inventory record accuracy topics) are treated as MRP prerequisites, not peripheral warehouse concerns.

### 4. Item Master

#### Purpose

The item master is the central repository of **planning parameters** for every part number — the rules governing *how* MRP should size and time orders for that specific item, independent of any single BOM or MPS entry.

#### Key Attributes Consumed by MRP

| Attribute | Role in MRP |
| --- | --- |
| Lead time (fixed and/or variable) | Determines offset from planned order receipt to planned order release |
| Lot sizing rule | Determines planned order quantity (lot-for-lot, fixed order qty, EOQ, period order quantity, etc.) |
| Order policy (make vs. buy) | Routes planned order to production order or purchase requisition |
| Safety stock / safety lead time | Buffer parameters incorporated into netting |
| Planner code / buyer code | Routes exception messages and planned orders to the responsible planner |
| Unit of measure | Ensures consistent quantity calculation across BOM levels |
| Rounding rules / minimum-maximum order quantity | Constrains final planned order quantity after lot sizing |

#### Lead Time Offsetting

$$\text{PlannedOrderRelease}_t = \text{PlannedOrderReceipt}_t - \text{LeadTime}_{\text{item}}$$

Because lead time is an item master attribute (not a BOM or MPS attribute), it is the item master that ultimately determines *when in the calendar* a planned order must be released to meet a downstream due date — making item master accuracy just as critical to schedule feasibility as BOM accuracy is to quantity correctness.

### SVG Diagram: Attribute Ownership Across the Four Inputs (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 320" font-family="Helvetica, Arial, sans-serif">
<text x="350" y="24" text-anchor="middle" font-size="16" font-weight="bold">Which Input Supplies Which MRP Parameter (svg_diagram)</text>
<rect x="20" y="60" width="160" height="220" fill="#dce8f5" stroke="#2e5c9e" />
<text x="100" y="80" text-anchor="middle" font-size="12" font-weight="bold">MPS</text>
<text x="35" y="105" font-size="11">Qty to build</text>
<text x="35" y="122" font-size="11">Due date</text>
<text x="35" y="139" font-size="11">Firm vs. planned</text>
<rect x="195" y="60" width="160" height="220" fill="#d6ecd6" stroke="#2e7d4f" />
<text x="275" y="80" text-anchor="middle" font-size="12" font-weight="bold">BOM</text>
<text x="210" y="105" font-size="11">Qty per parent</text>
<text x="210" y="122" font-size="11">Low-level code</text>
<text x="210" y="139" font-size="11">Scrap factor</text>
<text x="210" y="156" font-size="11">Effectivity</text>
<rect x="370" y="60" width="160" height="220" fill="#f5e6c8" stroke="#b8860b" />
<text x="450" y="80" text-anchor="middle" font-size="12" font-weight="bold">Inventory Records</text>
<text x="385" y="105" font-size="11">On-hand qty</text>
<text x="385" y="122" font-size="11">Scheduled receipts</text>
<text x="385" y="139" font-size="11">Allocations</text>
<text x="385" y="156" font-size="11">Lot/status</text>
<rect x="545" y="60" width="140" height="220" fill="#e8dcf5" stroke="#7d3c98" />
<text x="615" y="80" text-anchor="middle" font-size="12" font-weight="bold">Item Master</text>
<text x="558" y="105" font-size="11">Lead time</text>
<text x="558" y="122" font-size="11">Lot size rule</text>
<text x="558" y="139" font-size="11">Make/buy</text>
<text x="558" y="156" font-size="11">Safety stock</text>
</svg>

### Consolidated Example: One Full MRP Netting Cycle

Item: Sub-assembly SA-100, single component of Finished Good FG-10 (qty per = 2)

**Item Master for SA-100**: Lead time = 2 weeks, lot sizing = Lot-for-Lot, safety stock = 10

**Inventory Records for SA-100**: On-hand = 30, scheduled receipt of 20 due Week 2

**MPS for FG-10**: 100 units due Week 4

|  | Wk 1 | Wk 2 | Wk 3 | Wk 4 |
| --- | --- | --- | --- | --- |
| FG-10 MPS (Gross Req, level 0) | – | – | – | 100 |
| SA-100 Gross Requirement (BOM explosion, qty/2) | – | – | 200 | – |
| SA-100 Scheduled Receipts | – | 20 | – | – |
| SA-100 Projected On-Hand (before netting) | 30 | 50 | -150 | -150 |
| SA-100 Net Requirement (incl. 10 safety stock) | – | – | 160 | – |
| SA-100 Planned Order Receipt | – | – | 160 | – |
| SA-100 Planned Order Release (offset 2 wks) | 160 | – | – | – |

This single table demonstrates all four inputs acting together: MPS provides the level-0 trigger, BOM provides the qty-per-2 explosion into Week 3, inventory records provide the 30 on-hand and 20 scheduled receipt, and the item master provides the 2-week lead time offset (pushing the planned release back to Week 1) and the 10-unit safety stock buffer.

### Key Points

- The MPS answers **"what and when at the top level"**; the BOM answers **"what components and how many"**; inventory records answer **"what do we already have or expect"**; the item master answers **"how should this specific item be ordered and how long does it take."**
- **Low-level coding** ensures items used in multiple BOM positions are netted exactly once, using the item's deepest occurrence across all product structures.
- Lead time and lot sizing are **item master parameters**, not BOM parameters — the same component can have different lead times depending on sourcing strategy, but the BOM only defines the quantity relationship.
- Safety stock can be defined at the inventory-record/item-master level and functions as a **floor requirement** that inflates net requirements, distinct from safety lead time, which shifts timing rather than quantity.
- MRP's accuracy is bounded by the **weakest of the four inputs** — a perfect BOM cannot compensate for inaccurate on-hand inventory, and vice versa.

### Common Pitfalls

- Maintaining lead times in the item master that reflect historical averages rather than current supplier/process performance, causing systematic early or late planned order releases.
- Allowing BOM low-level codes to become stale after structural changes, causing components to be netted before all their parent requirements have been calculated.
- Treating MPS entries beyond the planning time fence as fixed when they should remain forecast-driven and freely adjustable by the system.
- Omitting scrap/yield factors from BOM lines for processes with known, predictable loss rates, causing chronic component shortages.
- Failing to synchronize unit of measure conversions between the item master and BOM quantity-per, producing silently incorrect gross requirement calculations.

### Related Topics

- Bill of Materials Structure and Low-Level Coding
- Master Production Scheduling and Time Fences
- Lot Sizing Techniques (Lot-for-Lot, EOQ, Period Order Quantity, Fixed Order Quantity)
- Safety Stock vs. Safety Lead Time
- Inventory Record Accuracy and Cycle Counting
- Effectivity Control by Date, Serial Number, and Lot
- Planning Time Fence and Demand Time Fence Management
- Make vs. Buy Order Policy Configuration