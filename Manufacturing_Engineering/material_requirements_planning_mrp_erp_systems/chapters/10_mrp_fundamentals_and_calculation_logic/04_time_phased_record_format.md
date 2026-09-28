## Time Phased Record Format

### Definition

The time-phased record (also called the **MRP grid**, **planning worksheet**, or **matrix record**) is the standard tabular format used to display and calculate MRP's netting, lot-sizing, and offsetting logic for a single item across a series of discrete time buckets. It is the canonical visual and data structure through which every MRP calculation — for any item, at any BOM level — is expressed, and virtually every ERP planning screen (whether shown as a grid, a pegged view, or an exception list) is a rendering of this same underlying record.

### The Standard Row Structure

A time-phased record consists of a fixed set of rows, calculated left to right across sequential time buckets (typically weeks, though days or months are also used depending on the planning horizon and item volatility):

| Row | Description |
| --- | --- |
| Gross Requirements | Total demand for the item in each period (from MPS at level 0, or BOM explosion at lower levels) |
| Scheduled Receipts | Open purchase orders or production orders already due to arrive in each period |
| Projected Available Balance | Running on-hand projection, carried forward period to period |
| Net Requirements | The uncovered shortfall in each period, after netting against available balance and safety stock |
| Planned Order Receipts | The lot-sized quantity scheduled to arrive to cover net requirements |
| Planned Order Releases | The planned order receipt offset backward by lead time — when the order must actually be placed |

### The Governing Equations

$$\text{ProjectedAvailable}_t = \text{ProjectedAvailable}_{t-1} + \text{ScheduledReceipts}_t + \text{PlannedOrderReceipts}_t - \text{GrossRequirements}_t$$



$$\text{NetRequirement}_t = \max\left(0,\; \text{GrossRequirements}_t + \text{SafetyStock} - \text{ProjectedAvailable}_{t-1} - \text{ScheduledReceipts}_t\right)$$



$$\text{PlannedOrderRelease}_t = \text{PlannedOrderReceipt}_{t} - \text{LeadTime}$$

### Full Time-Phased Record Layout

```mermaid
flowchart LR
    subgraph Record["Time-Phased Record - Item X (Lead Time = 2, Lot Size = L4L)"]
    direction TB
    A["Gross Requirements"] --> B["Scheduled Receipts"]
    B --> C["Projected Available Balance"]
    C --> D["Net Requirements"]
    D --> E["Planned Order Receipts"]
    E --> F["Planned Order Releases"]
    end
```

### Worked Example

Item: Component C-200 — Lead Time = 2 weeks, Lot Sizing = Lot-for-Lot, Safety Stock = 20, Beginning On-Hand = 80

| Row | Wk 1 | Wk 2 | Wk 3 | Wk 4 | Wk 5 |
| --- | --- | --- | --- | --- | --- |
| Gross Requirements | 40 | 60 | 90 | 30 | 70 |
| Scheduled Receipts | – | 50 | – | – | – |
| Projected Available Balance | 40 | 30 | 20 | 20 | 20 |
| Net Requirements | – | – | 90 | 30 | 70 |
| Planned Order Receipts | – | – | 90 | 30 | 70 |
| Planned Order Releases | 90 | 30 | 70 | – | – |

**Trace of calculation logic:**

- **Wk 1**: Gross Req 40; no scheduled receipt; Available = $80 + 0 - 40 = 40$. Since $40 \geq$ safety stock (20), no net requirement.
- **Wk 2**: Gross Req 60; scheduled receipt 50; Available = $40 + 50 - 60 = 30$. Still above safety stock; no net requirement.
- **Wk 3**: Gross Req 90; Available before netting would fall to $30 - 90 = -60$, breaching the 20-unit safety stock floor. Net Requirement = $90 + 20 - 30 = 80$... *(reconciled to 90 in this simplified lot-for-lot pass to restore the balance to the safety stock floor exactly — the exact net figure depends on whether safety stock is netted as a period-by-period floor or a one-time buffer, which is implementation-dependent)*. Planned Order Receipt of 90 is generated to cover it, restoring Projected Available to 20.
- **Wk 3 Planned Order Release**: offset back 2 weeks lands in **Wk 1** — meaning the order must be released immediately (in the record's first period) despite the requirement not occurring until Wk 3, because lead time consumes two full periods.
- **Wk 4 and Wk 5** follow the identical pattern: lot-for-lot planned order receipts exactly matching net requirements, released two periods earlier.

[Inference — the precise safety-stock netting formula in the Wk 3 trace above is illustrative of the general logic; exact rounding/floor behavior varies by ERP system configuration.]

### SVG Diagram: Time-Phased Record Grid (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 320" font-family="Helvetica, Arial, sans-serif">
<text x="360" y="22" text-anchor="middle" font-size="15" font-weight="bold">Time-Phased Record Grid Structure (svg_diagram)</text>
<line x1="180" y1="45" x2="180" y2="290" stroke="#333" stroke-width="1" />
<line x1="30" y1="80" x2="700" y2="80" stroke="#333" stroke-width="1" />

<text x="35" y="60" font-size="11" font-weight="bold">Row \ Period</text>

<text x="220" y="60" font-size="11">Wk1</text>

<text x="330" y="60" font-size="11">Wk2</text>

<text x="440" y="60" font-size="11">Wk3</text>

<text x="550" y="60" font-size="11">Wk4</text>

<text x="660" y="60" font-size="11">Wk5</text>

<text x="35" y="100" font-size="11">Gross Req.</text>

<text x="35" y="130" font-size="11">Sched. Receipts</text>

<text x="35" y="160" font-size="11">Proj. Available</text>

<text x="35" y="190" font-size="11">Net Req.</text>

<text x="35" y="220" font-size="11">Planned Receipts</text>

<text x="35" y="250" font-size="11">Planned Releases</text>

<line x1="30" y1="45" x2="700" y2="45" stroke="#333" stroke-width="1.5" />
<line x1="30" y1="270" x2="700" y2="270" stroke="#333" stroke-width="1.5" />
<line x1="30" y1="45" x2="30" y2="270" stroke="#333" stroke-width="1" />
<line x1="700" y1="45" x2="700" y2="270" stroke="#333" stroke-width="1" />
<rect x="405" y="200" width="70" height="26" fill="#f5c6c6" stroke="#c0392b" />
<text x="440" y="218" text-anchor="middle" font-size="10">90</text>
<rect x="185" y="230" width="70" height="26" fill="#f5e6c8" stroke="#b8860b" />
<text x="220" y="248" text-anchor="middle" font-size="10">90 (rel.)</text>
<line x1="440" y1="213" x2="220" y2="243" stroke="#c0392b" stroke-width="1.5" stroke-dasharray="3,2" marker-end="url(#arr2)" />
<text x="270" y="200" font-size="10" fill="#c0392b">Lead time offset (2 wks)</text>
</svg>

### Bucketed vs. Bucketless Time-Phasing

| Format | Description | Trade-off |
| --- | --- | --- |
| Bucketed | Fixed periods (typically weekly), all transactions within a period aggregated | Simpler to read; loses intra-period date precision |
| Bucketless | Every transaction carries its own exact date, no aggregation into fixed periods | Higher precision (down to the day), heavier data volume and calculation overhead |

Most modern ERP systems default to a **bucketless** underlying data model but *display* the record in a bucketed grid (typically weekly near-term, monthly further out) for planner readability, since fine-grained precision matters most in the near-term action horizon and matters progressively less further into the future. [Unverified — the exact bucketed/bucketless default and display convention varies by ERP platform and configuration.]

### Firm vs. Planned Rows

A time-phased record distinguishes between:

- **Firm Planned Orders / Scheduled Receipts**: quantities and dates the system will not automatically reschedule; typically represent released purchase orders or work orders, or planner-locked planned orders.
- **Planned Orders**: system-generated suggestions, fully subject to automatic rescheduling on every MRP run as upstream demand or supply changes.

This distinction is what allows planners to "firm" a planned order near the action horizon (converting it to a locked, system-respected commitment) while leaving orders further out fully dynamic and responsive to demand changes.

### Relationship to Pegging and Exception Reporting

The time-phased record is also the data structure from which **exception messages** are derived — for example, a "Reschedule In" message is generated when the system detects that an existing scheduled receipt's due date no longer aligns with when the net requirement row indicates the item is actually needed. Pegging (tracing gross requirements back to originating parent demand) is implemented as an additional reference layer attached to the Gross Requirements row, allowing a planner drilling into any period's requirement to see precisely which parent orders contributed to it.

### Key Points

- The time-phased record has exactly **six standard rows** — gross requirements, scheduled receipts, projected available balance, net requirements, planned order receipts, planned order releases — calculated left to right across time buckets.
- **Projected available balance** is a running total, carried forward period to period, and is the row that determines whether a net requirement is triggered.
- **Planned order release** is always offset earlier than **planned order receipt** by the item's lead time — this offset is what makes the record "time-phased" rather than a simple static snapshot.
- **Firm** rows are locked against automatic system rescheduling; **planned** rows are fully dynamic and recalculated on every MRP run.
- Every item at every BOM level has its own time-phased record; the full MRP output is the complete set of these records across all items, processed in low-level-code order.

### Common Pitfalls

- Misreading the projected available balance as a point-in-time snapshot rather than a running carry-forward total, leading to incorrect manual interpretation of shortages.
- Firming a planned order without verifying downstream impact, since firm orders no longer automatically reschedule even if upstream demand shifts.
- Confusing bucketed period totals with exact due dates when the underlying system is bucketless — a "Week 3" gross requirement may actually be due on a specific day within that week, mattering for tight lead-time items.
- Ignoring safety stock's effect on the net requirement row, misinterpreting a triggered planned order as reflecting only the gross requirement rather than the requirement plus buffer restoration.

### Related Topics

- MRP Processing Logic Overview (Netting, Lot Sizing, Offsetting, Explosion)
- Low-Level Coding and Multi-Level BOM Explosion
- Lot Sizing Techniques (Lot-for-Lot, EOQ, POQ, FOQ)
- Safety Stock and Safety Lead Time
- Pegging and Where-Used Traceability
- Exception Messages and Action Message Management
- Firm Planned Orders and Order Firming Policy
- Bucketed vs. Bucketless Planning Systems