## MRP Processing Logic Overview


### Definition

MRP processing logic is the sequential calculation algorithm that converts the four core inputs (MPS, BOM, inventory records, item master) into a complete, time-phased set of planned orders across every level of every product structure. At its core, the algorithm performs four repeated operations — **netting, lot sizing, time-phasing (offsetting), and BOM explosion** — applied level by level, in a strict processing sequence governed by low-level coding, until every item in the product structure has been planned.

### The Four Core Processing Steps

```mermaid
flowchart TD
    A["1. Netting: Gross Requirements vs. Available Supply"] --> B["2. Lot Sizing: Determine Planned Order Quantity"]
    B --> C["3. Time-Phasing: Offset by Lead Time"]
    C --> D["4. BOM Explosion: Generate Gross Requirements for Components"]
    D --> E{"More Levels Remain?"}
    E -->|Yes| A
    E -->|No| F["Complete Time-Phased Plan"]
```

#### Step 1: Netting

Netting compares gross requirements against available supply (on-hand plus scheduled receipts) to determine the **net requirement** — the shortfall that must actually be covered by a new planned order.

$$\text{NetRequirement}_t = \max\left(0,\; \text{GrossRequirement}_t + \text{SafetyStock} - \text{ProjectedAvailable}_{t-1} - \text{ScheduledReceipts}_t\right)$$



$$\text{ProjectedAvailable}_t = \text{ProjectedAvailable}_{t-1} + \text{ScheduledReceipts}_t + \text{PlannedOrderReceipts}_t - \text{GrossRequirement}_t$$

Netting is performed period by period (bucket by bucket) across the planning horizon, carrying the projected available balance forward, so that surplus in an early period can offset requirements in later periods before any new order is triggered.

#### Step 2: Lot Sizing

Once a net requirement is identified, lot sizing determines the **actual quantity** of the planned order — which is not necessarily equal to the net requirement itself, depending on the lot-sizing rule assigned in the item master.

| Lot Sizing Rule | Logic | Typical Use Case |
| --- | --- | --- |
| Lot-for-Lot (L4L) | Order exactly the net requirement each period | Expensive items, minimal carrying cost tolerance |
| Fixed Order Quantity (FOQ) | Always order a fixed, predetermined quantity | Standard pack sizes, supplier minimums |
| Economic Order Quantity (EOQ) | Order the quantity minimizing total ordering + carrying cost | Stable, continuous-demand items |
| Period Order Quantity (POQ) | Order enough to cover a fixed number of future periods' demand | Balances setup and carrying cost dynamically |
| Min-Max | Order up to a maximum when below a minimum threshold | Simple replenishment items |

$$\text{EOQ} = \sqrt{\frac{2 \times D \times S}{H}}$$

where $D$ is annual demand, $S$ is fixed ordering/setup cost, and $H$ is annual holding cost per unit.

#### Step 3: Time-Phasing (Lead Time Offsetting)

Once the planned order quantity and required receipt date are known, the order is offset backward by the item's lead time to determine the **planned order release** date — the point at which the order must actually be placed (purchase order issued or production order started) for material to arrive on time.

$$\text{PlannedOrderRelease}_t = \text{PlannedOrderReceipt}_t - \text{LeadTime}_{\text{item}}$$

#### Step 4: BOM Explosion

The planned order release quantity becomes the multiplier for generating gross requirements at the next lower BOM level, for every component of that item.

$$\text{GrossRequirement}_{c,t} = \sum_{p} \left( \text{QtyPer}_{p,c} \times \text{PlannedOrderRelease}_{p,t} \times (1 + \text{ScrapFactor}_c) \right)$$

This new gross requirement then feeds back into Step 1 (netting) for the component item, and the cycle repeats — this is why MRP processing is described as **level-by-level, top-down explosion**.

### Processing Sequence: Low-Level Code Governance

MRP cannot process items in arbitrary order. Every item is assigned a **low-level code (LLC)** equal to the lowest (deepest) level at which it appears across *all* BOMs in which it is used. MRP processes items strictly in ascending LLC order — all level-0 items first, then all level-1 items, and so on — guaranteeing that by the time any item is netted, every one of its possible parent-level demands has already been fully calculated and aggregated.

$$\text{LowLevelCode}(i) = \max_{\text{all BOMs containing } i} \left(\text{depth of } i \text{ in that BOM} \right)$$

**Example**: If Component X appears at level 1 in Product A's BOM but at level 3 in Product B's BOM, X is assigned low-level code 3 and is not netted until *all* level-0, 1, and 2 items across the entire item master have completed their explosion — ensuring X's total gross requirement (from both A and B) is captured in a single netting pass rather than split across multiple, inconsistent runs.

### Full Processing Flow Across Multiple BOM Levels

```mermaid
flowchart TD
    A["Level 0: Finished Goods - Net, Lot-Size, Offset"] --> B["Explode to Level 1 Components"]
    B --> C["Level 1: Aggregate Gross Req from ALL Level-0 Parents"]
    C --> D["Level 1: Net, Lot-Size, Offset"]
    D --> E["Explode to Level 2 Components"]
    E --> F["Level 2: Aggregate Gross Req from ALL Level-1 Parents"]
    F --> G["Level 2: Net, Lot-Size, Offset"]
    G --> H["Continue Until Lowest Level Reached"]
    H --> I["Complete Multi-Level Planned Order Set"]
```

### Regenerative vs. Net Change Processing

MRP systems implement the processing logic above using one of two operational modes:

| Mode | Description | Trade-off |
| --- | --- | --- |
| Regenerative MRP | Recalculates the entire plan from scratch for every item, every run | Computationally heavy; typically run in batch (e.g., overnight/weekly) |
| Net Change MRP | Recalculates only items affected by a transaction since the last run | Faster, more responsive; risk of accumulated inconsistency if not periodically reconciled with a full regeneration |

Most modern ERP systems default to a hybrid approach — frequent net-change updates for responsiveness, with periodic full regeneration to guard against drift or missed dependency updates. [Inference — the specific default cadence and hybrid balance is vendor- and configuration-dependent, and varies significantly across ERP platforms.]

### Pegging: Tracing Requirements to Source

A processing feature closely tied to the netting/explosion logic is **pegging** — the ability to trace any given requirement or planned order back to its originating parent demand (single-level pegging) or all the way to the top-level MPS/sales order (full pegging). This is essential for exception management: when a shortage occurs, pegging tells the planner *which* end-item orders are at risk.

$$\text{Peg}(c, p) : \quad \text{GrossRequirement}_{c,t} \; \text{traces to} \; \text{PlannedOrderRelease}_{p,t}$$

### Exception Messages

As part of processing, MRP generates **exception messages** (also called action messages) flagging situations requiring planner attention:

| Exception Message | Meaning |
| --- | --- |
| Reschedule In | Move an existing open order earlier |
| Reschedule Out | Move an existing open order later (requirement pushed out) |
| Cancel | An open order is no longer needed |
| Release | A planned order has entered the action horizon and should be firmed/released |
| Past Due | A scheduled receipt or requirement date has already passed uncovered |

These messages are the primary output planners act on daily — MRP does not typically auto-release orders across the entire horizon; it recommends, and the planner (or, within a defined **planning time fence** and threshold, an automated firming rule) converts planned orders to firm orders.

### SVG Diagram: The Netting Waterfall (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 680 280" font-family="Helvetica, Arial, sans-serif">
<text x="340" y="24" text-anchor="middle" font-size="16" font-weight="bold">Time-Phased Netting Waterfall (svg_diagram)</text>
<line x1="60" y1="240" x2="640" y2="240" stroke="#333" stroke-width="1.5" />
<text x="90" y="258" font-size="11">Wk 1</text>
<text x="230" y="258" font-size="11">Wk 2</text>
<text x="370" y="258" font-size="11">Wk 3</text>
<text x="510" y="258" font-size="11">Wk 4</text>
<rect x="70" y="180" width="60" height="60" fill="#a8c5e8" stroke="#2e5c9e" />
<text x="100" y="215" text-anchor="middle" font-size="11">On-Hand</text>
<rect x="210" y="150" width="60" height="90" fill="#a8d5ba" stroke="#2e7d4f" />
<text x="240" y="190" text-anchor="middle" font-size="10">Sched.</text>
<text x="240" y="203" text-anchor="middle" font-size="10">Receipt</text>
<rect x="350" y="60" width="60" height="180" fill="#f5c6c6" stroke="#c0392b" />
<text x="380" y="150" text-anchor="middle" font-size="10">Gross</text>
<text x="380" y="163" text-anchor="middle" font-size="10">Req.</text>
<rect x="490" y="100" width="60" height="140" fill="#f5e6c8" stroke="#b8860b" />
<text x="520" y="165" text-anchor="middle" font-size="10">Planned</text>
<text x="520" y="178" text-anchor="middle" font-size="10">Order</text>
<text x="520" y="191" text-anchor="middle" font-size="10">Receipt</text>
</svg>

### Consolidated Numeric Example

Item: Widget-Z, Lead Time = 1 week, Lot Sizing = FOQ 500

|  | Wk 1 | Wk 2 | Wk 3 |
| --- | --- | --- | --- |
| Gross Requirement | – | 300 | 450 |
| Scheduled Receipts | – | – | – |
| Projected On-Hand (start = 200) | 200 | 200 | -100 → covered |
| Net Requirement | – | 100 | 450 |
| Planned Order Receipt (FOQ 500) | – | 500 | 500 |
| Planned Order Release (offset 1 wk) | 500 | 500 | – |

Note how FOQ lot sizing produces a planned order of 500 even though the net requirement in Week 2 is only 100 — the surplus (400) carries forward and absorbs part of Week 3's requirement, illustrating how lot-sizing choice directly affects the resulting inventory profile independent of the underlying net requirement calculation itself.

### Key Points

- The four processing steps — **netting, lot sizing, time-phasing, explosion** — repeat at every BOM level until the entire structure is planned.
- **Low-level coding** is what makes multi-parent commonality correct; without strict LLC-ordered processing, a shared component could be netted prematurely against incomplete demand.
- **Regenerative** processing recalculates everything; **net change** processing recalculates only what's affected by new transactions — most production systems use a hybrid of both.
- **Pegging** connects any component-level requirement back to its originating demand, which is essential for shortage impact analysis.
- MRP output is fundamentally **advisory** — exception messages and planned orders require planner review and firming, not fully automatic execution, except within tightly defined automated firming rules.

### Common Pitfalls

- Running net-change MRP indefinitely without periodic full regeneration, allowing subtle calculation drift to accumulate undetected.
- Misconfiguring low-level codes after a BOM restructuring, causing components to be netted before all parent demand has been aggregated.
- Selecting a lot-sizing rule mismatched to item cost/demand characteristics (e.g., using FOQ for an expensive, sporadically-demanded item), inflating inventory unnecessarily.
- Ignoring exception messages in the planner's queue, allowing past-due or reschedule signals to accumulate and undermine schedule feasibility.
- Assuming MRP automatically considers capacity during processing — classical MRP netting/explosion logic is capacity-blind; feasibility must be validated separately via CRP.

### Related Topics

- Low-Level Coding and Multi-Level BOM Explosion
- Lot Sizing Techniques (Lot-for-Lot, EOQ, POQ, FOQ)
- Pegging and Where-Used Traceability
- Exception Messages and Action Message Management
- Regenerative vs. Net Change MRP Processing
- Planning Time Fence and Order Firming Rules
- Capacity Requirements Planning (CRP)
- Safety Stock and Safety Lead Time in Netting Logic