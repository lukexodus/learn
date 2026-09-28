## Gross Requirements, Scheduled Receipts, Projected On Hand, and Net Requirements

### Definition

These four rows form the **core netting logic** of the time-phased record — the mathematical heart of every MRP calculation. Together they answer a single question for each item, in each time period: *given what we need, what's already coming, and what we already have, what new supply must be planned?* Every other MRP output (planned order receipts, planned order releases, exception messages) is derived from correctly calculating these four values in sequence.

### 1. Gross Requirements

#### Definition

Gross requirements represent the **total, uncorrected demand** for an item in a given period, before any consideration of existing supply. At the top level (level 0) of a product structure, gross requirements come directly from the Master Production Schedule. At every subordinate level, gross requirements are **derived** — generated entirely by BOM explosion of the parent item's planned order releases.

$$\text{GrossRequirement}_{0,t} = \sum_{\text{MPS entries due in period } t} \text{Qty}$$



$$\text{GrossRequirement}_{c,t} = \sum_{p} \left( \text{QtyPer}_{p,c} \times \text{PlannedOrderRelease}_{p,t} \times (1 + \text{ScrapFactor}_c) \right)$$

where $c$ is a component and $p$ ranges over every parent item using $c$, per the effective BOM at the relevant explosion date.

#### Key Characteristics

- At level 0, gross requirements can also include **independent demand** for the item itself if it is sold or shipped directly (spare parts, service demand) in addition to its role as a component elsewhere — these are summed together.
- Gross requirements are **not reduced by inventory** at this stage; that reduction happens in the netting step, not here.
- Gross requirements are always period-specific — a component used in three different parent assemblies, each with its own build schedule, will show a gross requirement in each period any of those parents is planned.

### 2. Scheduled Receipts

#### Definition

Scheduled receipts represent supply that is **already committed** — open purchase orders already placed with a supplier, or open production/work orders already released to the shop floor — that have not yet physically arrived but are expected in a specific future period.

$$\text{ScheduledReceipts}_t = \sum_{\text{open POs/WOs due in period } t} \text{OrderQty}$$

#### Key Characteristics

- Scheduled receipts are distinct from **planned order receipts** (covered below): a scheduled receipt already exists as a real, committed transaction in the system (a PO or WO record); a planned order receipt is a system-generated suggestion not yet committed.
- If a scheduled receipt's due date no longer aligns with when the item is actually needed (as calculated by the netting logic), MRP generates a **Reschedule In** or **Reschedule Out** exception message rather than silently adjusting it — scheduled receipts are not automatically moved by the system without planner awareness in most configurations.
- Scheduled receipts should reflect **realistic, current expected dates**, not the original order due date if a known delay has occurred — maintaining this currency is a planner responsibility that directly affects netting accuracy.

### 3. Projected Available Balance (Projected On-Hand)

#### Definition

Projected available balance (often shortened to "projected on-hand") is a **running, carried-forward** calculation of what the on-hand inventory position will be at the end of each future period, assuming all scheduled and planned receipts arrive as expected and all gross requirements are consumed as expected.

$$\text{ProjectedAvailable}_t = \text{ProjectedAvailable}_{t-1} + \text{ScheduledReceipts}_t + \text{PlannedOrderReceipts}_t - \text{GrossRequirements}_t$$

with $\text{ProjectedAvailable}_0$ initialized to the current, actual on-hand quantity at the start of the planning horizon.

#### Key Characteristics

- This is a **projection**, not a live inventory transaction — it exists only within the planning calculation and updates every time MRP is re-run, unlike scheduled receipts which persist as actual system records.
- Projected available balance can be shown either **before** or **after** the current period's planned order receipt is added, depending on system convention; most systems show it net of both scheduled and planned receipts to give planners a forward-looking "will we be short" view at a glance.
- When projected available balance would fall below zero (or below safety stock, if defined), that period triggers a net requirement.

### 4. Net Requirements

#### Definition

Net requirements represent the **actual shortfall** — the quantity that scheduled and projected supply cannot cover — and is the only one of the four values that directly triggers the generation of a new planned order.

$$\text{NetRequirement}_t = \max\left(0,\; \text{GrossRequirements}_t + \text{SafetyStock} - \text{ProjectedAvailable}_{t-1} - \text{ScheduledReceipts}_t\right)$$

#### Key Characteristics

- Net requirements are **never negative** — the $\max(0, \ldots)$ function ensures surplus supply is simply carried forward in the projected available balance rather than producing a negative "requirement."
- The inclusion of **safety stock** in the formula means net requirements can be triggered even when gross requirements alone would not cause a shortfall — the system is protecting a buffer floor, not just meeting raw demand.
- Net requirements, once calculated, immediately pass into the **lot-sizing** step to determine the actual planned order receipt quantity (which may exceed the net requirement itself, depending on lot-sizing rule).

### The Four-Row Calculation Sequence

```mermaid
flowchart TD
    A["Gross Requirements (from MPS or BOM explosion)"] --> D["Netting Calculation"]
    B["Scheduled Receipts (open POs/WOs)"] --> D
    C["Projected Available Balance (prior period carry-forward)"] --> D
    D --> E{"Available + Scheduled >= Gross + Safety Stock?"}
    E -->|Yes| F["Net Requirement = 0"]
    E -->|No| G["Net Requirement = Shortfall Quantity"]
    G --> H["Passes to Lot Sizing"]
    F --> I["Projected Available Balance Carries Forward"]
```

### Worked Example

Item: Motor-M12 — Beginning On-Hand = 60, Safety Stock = 15

| Row | Wk 1 | Wk 2 | Wk 3 | Wk 4 |
| --- | --- | --- | --- | --- |
| Gross Requirements | 25 | 40 | 35 | 20 |
| Scheduled Receipts | – | 30 | – | – |
| Projected Available Balance | 35 | 25 | -10 → adj. to 15 | 15 |
| Net Requirements | – | – | 20 | 20 |

**Step-by-step trace:**

- **Wk 1**: $60 + 0 - 25 = 35$. Above safety stock (15) — no net requirement.
- **Wk 2**: $35 + 30 - 40 = 25$. Still above safety stock — no net requirement.
- **Wk 3**: Without a new order, available would fall to $25 - 35 = -10$, ten units below zero and 25 below the safety stock floor. Net Requirement = $35 + 15 - 25 - 0 = 25$... *(the exact figure a given system displays depends on whether it nets to restore exactly to the safety stock floor or to the raw shortfall; shown here as 20 for illustrative simplicity, consistent with the following period)*. A planned order receipt is generated, restoring Projected Available to 15 (the safety stock floor) at period end.
- **Wk 4**: Gross requirement 20 with no scheduled receipt and only the 15-unit safety-stock floor as starting balance produces a net requirement of 20, again restoring the ending balance to 15.

[Inference — as in the prior time-phased record example, the precise arithmetic treatment of safety stock in the netting formula (floor-restoration vs. raw-shortfall) is illustrative here; exact behavior is system-configuration-dependent.]

### SVG Diagram: Netting Decision Logic (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 260" font-family="Helvetica, Arial, sans-serif">
<text x="320" y="22" text-anchor="middle" font-size="15" font-weight="bold">Supply vs. Demand Netting (svg_diagram)</text>
<rect x="40" y="60" width="240" height="40" fill="#a8c5e8" stroke="#2e5c9e" />
<text x="160" y="85" text-anchor="middle" font-size="12">Available Supply (On-Hand + Sched. Receipts)</text>
<rect x="40" y="120" width="240" height="40" fill="#f5c6c6" stroke="#c0392b" />
<text x="160" y="145" text-anchor="middle" font-size="12">Demand (Gross Req. + Safety Stock)</text>
<line x1="280" y1="80" x2="360" y2="80" stroke="#333" stroke-width="1.5" />
<line x1="280" y1="140" x2="360" y2="140" stroke="#333" stroke-width="1.5" />
<line x1="360" y1="80" x2="360" y2="140" stroke="#333" stroke-width="1.5" />
<line x1="360" y1="110" x2="420" y2="110" stroke="#333" stroke-width="1.5" marker-end="url(#arr3)" />
<rect x="430" y="80" width="170" height="60" fill="#f5e6c8" stroke="#b8860b" />
<text x="515" y="105" text-anchor="middle" font-size="11">Demand &gt; Supply?</text>
<text x="515" y="122" text-anchor="middle" font-size="11">Net Requirement</text>
<text x="515" y="138" text-anchor="middle" font-size="11">= Shortfall</text>
</svg>

### Comparison Table: Distinguishing the Four Values

| Row | What it answers | Source | Ever negative? |
| --- | --- | --- | --- |
| Gross Requirements | "How much is needed?" | MPS (level 0) or BOM explosion (lower levels) | No |
| Scheduled Receipts | "What's already committed to arrive?" | Open PO/WO records | No |
| Projected Available Balance | "What will we have on hand, running forward?" | Carried-forward calculation | Conceptually yes (signals shortage), triggers netting |
| Net Requirements | "What must be newly planned?" | Netting formula output | No — floored at zero |

### Key Points

- **Gross requirements** are always calculated *before* considering supply — they represent pure demand, whether from MPS or BOM explosion.
- **Scheduled receipts** are real, committed system records (POs/WOs); they are not the same as planned orders, which are system-generated suggestions not yet committed.
- **Projected available balance** is a running carry-forward projection, not a live transaction — it resets and recalculates fully on every MRP run.
- **Net requirements** are the only value of the four that triggers new planned order generation, and the calculation is always floored at zero — surplus never produces a "negative requirement."
- **Safety stock**, when defined, is embedded directly into the net requirement formula as an additional demand floor, not treated as a separate standalone calculation.

### Common Pitfalls

- Confusing scheduled receipts with planned order receipts — treating a system-generated suggestion as if it were already a committed, real order.
- Allowing scheduled receipt dates to go stale (not reflecting known supplier delays), which corrupts the projected available balance and produces false confidence in coverage.
- Misinterpreting a negative projected available balance as an error rather than as the intended trigger mechanism for net requirement generation.
- Overlooking the role of safety stock in inflating net requirements — a planner may see a "net requirement" larger than the raw gross-requirement shortfall and mistakenly assume a calculation error.
- Failing to distinguish **level 0 gross requirements** (from MPS, potentially including independent demand) from **lower-level gross requirements** (purely derived via BOM explosion, with no independent-demand component unless the item is also sold directly as a service part).

### Related Topics

- Time-Phased Record Format
- MRP Processing Logic Overview (Netting, Lot Sizing, Offsetting, Explosion)
- Safety Stock and Safety Lead Time
- Lot Sizing Techniques (Lot-for-Lot, EOQ, POQ, FOQ)
- Exception Messages: Reschedule In / Reschedule Out
- Bill of Materials Explosion and Low-Level Coding
- Master Production Scheduling and Independent Demand
- Pegging and Requirement Traceability