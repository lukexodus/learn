## Fixed Order Quantity

### Definition

Fixed Order Quantity (FOQ) is a lot-sizing technique in which every planned order is set to a **single, predetermined fixed amount**, regardless of the actual net requirement in the triggering period. When the net requirement exceeds the fixed quantity, multiple lots (whole multiples of the FOQ) are ordered to cover it; when the net requirement is less than the fixed quantity, the full fixed amount is still ordered, producing intentional surplus that carries forward into future periods.

$$\text{PlannedOrderReceipt}_t = \text{FOQ} \times \left\lceil \frac{\text{NetRequirement}_t}{\text{FOQ}} \right\rceil$$

### Purpose and Rationale

FOQ exists to accommodate **externally imposed quantity constraints** that MRP's netting logic alone cannot express — a supplier's standard pack size, a container load quantity, a minimum production batch dictated by tooling or process economics, or a contractual purchase commitment. Rather than forcing every order to match the net requirement exactly (as Lot-for-Lot does), FOQ constrains every order to a size that is operationally or commercially meaningful, accepting the resulting inventory surplus as a necessary trade-off.

### Common Sources of the Fixed Quantity Value

| Source | Example |
| --- | --- |
| Supplier packaging/pallet size | Fasteners sold in boxes of 1,000 |
| Container or truckload quantity | Full container load economics for imported components |
| Minimum production batch size | Chemical batch reactor capacity, injection mold shot size |
| Contractual minimum order quantity | Supplier agreement specifying minimum purchase quantity per order |
| Standard container/tote capacity | Internal kanban or reusable-container-based replenishment |

### Worked Example

Item: Fastener Pack-M6 — Lead Time = 1 week, FOQ = 500, Beginning On-Hand = 200, Safety Stock = 0

| Row | Wk 1 | Wk 2 | Wk 3 | Wk 4 |
| --- | --- | --- | --- | --- |
| Gross Requirements | 150 | 300 | 100 | 400 |
| Projected Available Balance | 50 | 250 | 150 | 250 |
| Net Requirements | – | 250 | – | 250 |
| Planned Order Receipts | – | 500 | – | 500 |
| Planned Order Releases | 500 | – | 500 | – |

**Trace**: Wk 1: $200 - 150 = 50$. Wk 2: without an order, balance would fall to $50 - 300 = -250$; net requirement of 250 is rounded up to a single FOQ lot of 500, producing a large ending surplus of $50 + 500 - 300 = 250$. Wk 3: the Wk 2 surplus of 250 comfortably covers the 100-unit requirement, leaving $250 - 100 = 150$ with no new order needed. Wk 4: $150 - 400 = -250$, again triggering exactly one FOQ lot of 500, producing an ending balance of 250. Note the characteristic FOQ pattern: order quantity is *always* 500 (or a whole multiple of it), never any other value, regardless of how large or small the actual shortfall is in the triggering period.

### FOQ with a Requirement Exceeding a Single Lot

If, in the example above, Week 2's gross requirement had instead been 700 (rather than 300), the net requirement of $50 + 700 - \text{on-hand}$ would exceed a single FOQ lot, and the ceiling function in the governing equation would trigger **two** full lots of 500 (totaling 1,000) rather than a single lot — FOQ always orders in **whole-lot multiples**, never a partial lot, even to cover an unusually large single-period requirement.

### Processing Logic

```mermaid
flowchart TD
    A["Net Requirement Calculated for Period T"] --> B{"Net Requirement > 0?"}
    B -->|No| C["No Planned Order This Period"]
    B -->|Yes| D["Divide Net Requirement by FOQ, Round Up to Next Whole Lot"]
    D --> E["Planned Order Receipt = FOQ x Number of Lots"]
    E --> F["Surplus (Receipt minus Net Requirement) Carries Forward"]
    F --> G["Offset by Lead Time to Determine Planned Order Release"]
```

### SVG Diagram: FOQ Order Pattern with Carried Surplus (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 260" font-family="Helvetica, Arial, sans-serif">
<text x="320" y="22" text-anchor="middle" font-size="15" font-weight="bold">FOQ: Constant Lot Size, Variable Surplus (svg_diagram)</text>
<line x1="60" y1="220" x2="600" y2="220" stroke="#333" stroke-width="1.5" />
<text x="100" y="238" font-size="10">Wk1</text>
<text x="240" y="238" font-size="10">Wk2</text>
<text x="380" y="238" font-size="10">Wk3</text>
<text x="520" y="238" font-size="10">Wk4</text>
<rect x="80" y="90" width="50" height="130" fill="#f5e6c8" stroke="#b8860b" />
<text x="105" y="85" text-anchor="middle" font-size="10">500</text>
<rect x="220" y="90" width="50" height="130" fill="#f5e6c8" stroke="#b8860b" />
<text x="245" y="85" text-anchor="middle" font-size="10">500</text>
<rect x="360" y="90" width="50" height="130" fill="#f5e6c8" stroke="#b8860b" />
<text x="385" y="85" text-anchor="middle" font-size="10">500</text>
<polyline points="80,190 130,60 220,150 270,60 360,150 410,60" fill="none" stroke="#2e5c9e" stroke-width="2" />
<text x="470" y="70" font-size="10" fill="#2e5c9e">Projected Available (oscillating)</text>
</svg>

### Comparison: FOQ vs. Lot-for-Lot

| Aspect | Lot-for-Lot | Fixed Order Quantity |
| --- | --- | --- |
| Order size | Exactly the net requirement | Always a fixed amount (or whole multiple) |
| Resulting surplus | None from the lot-sizing rule itself | Frequently significant, varies period to period |
| Ordering frequency | Every period with a net requirement | Potentially less frequent, since surplus absorbs future periods |
| Best suited for | High-cost, low-volume, lumpy-demand items | Items with externally fixed pack/batch/container constraints |
| Sensitivity to demand pattern | Tracks demand precisely | Can produce erratic surplus if demand is highly variable relative to FOQ size |

### Selecting an Appropriate FOQ Value

Setting the fixed quantity too small relative to typical demand causes **frequent lot triggering** (multiple lots ordered often, eroding the intended batching benefit); setting it too large relative to typical demand causes **excessive, prolonged surplus** (large balances sitting idle for many periods, increasing carrying cost). A well-chosen FOQ typically reflects a genuine external constraint (an actual pack size, container quantity, or minimum batch) rather than an arbitrarily chosen round number — using FOQ as a substitute for EOQ-style cost optimization, when no genuine external constraint exists, generally produces a worse inventory outcome than either a properly calculated EOQ or a straightforward lot-for-lot approach. [Inference — the specific inventory-cost impact of a poorly sized FOQ depends on the item's individual demand variability and holding cost, and is not universally quantifiable without item-specific data.]

### Key Points

- FOQ sets every planned order to a **fixed, predetermined quantity**, ordering whole multiples of that quantity as needed to cover the net requirement, never a partial lot.
- The primary driver for choosing FOQ is an **external constraint** — supplier pack size, container quantity, or minimum production batch — not a cost-optimization calculation (that role belongs to EOQ).
- FOQ characteristically produces **variable surplus** that carries forward between order events, in contrast to Lot-for-Lot's characteristic zero-surplus pattern.
- If a triggering period's net requirement exceeds a single FOQ lot, the system orders **multiple whole lots**, never a fractional or partial lot.
- FOQ is well suited to items with genuine external batching constraints; using it as a generic default without such a constraint tends to produce excess or insufficiently optimized inventory compared to EOQ or lot-for-lot.

### Common Pitfalls

- Selecting an arbitrary round-number FOQ value with no genuine underlying pack, container, or batch constraint, missing the actual economic optimization that EOQ would provide instead.
- Setting FOQ too small relative to typical period demand, causing the system to trigger multiple lots frequently and eroding the intended reduction in ordering frequency.
- Setting FOQ too large relative to typical demand, resulting in chronic, prolonged surplus and elevated carrying cost.
- Failing to periodically review and update the FOQ value as supplier packaging, container economics, or production batch sizes change over time.
- Applying FOQ uniformly across an entire item category without considering each item's individual demand volatility relative to the chosen fixed quantity.

### Related Topics

- Lot for Lot Lot Sizing
- Economic Order Quantity (EOQ) Lot Sizing
- Period Order Quantity (POQ) Lot Sizing
- Gross Requirements, Scheduled Receipts, Projected On-Hand, and Net Requirements
- Planned Order Receipts and Planned Order Releases
- Minimum/Maximum Order Quantity and Rounding Rules
- Consignment Stock and Vendor Managed Inventory
- Supplier Packaging and Container Load Economics