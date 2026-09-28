## Lot for Lot

### Definition

Lot-for-Lot (L4L, also written L4L or LFL) is the simplest lot-sizing technique in MRP: the planned order quantity in each period is set **exactly equal** to the net requirement for that period — no more, no less. There is no batching, no rounding to a fixed size, and no attempt to combine multiple periods' requirements into a single larger order.

$$\text{PlannedOrderReceipt}_t = \text{NetRequirement}_t$$

### Purpose and Rationale

Lot-for-Lot directly embodies MRP's core objective of **minimizing inventory investment**: because the order quantity always matches the exact requirement, no residual surplus is ever intentionally carried forward as a result of the ordering decision itself (surplus can still occur from scheduled receipts or timing quirks, but not from the lot-sizing rule). This makes L4L the theoretical baseline against which every other lot-sizing technique is compared — any rule other than L4L introduces some degree of intentional overordering in exchange for a different trade-off (typically reduced ordering/setup frequency).

### When Lot-for-Lot Is Appropriate

| Condition | Why L4L Fits |
| --- | --- |
| High unit cost items | Carrying cost of surplus inventory would be disproportionately expensive |
| Low or no setup cost | No meaningful economic penalty for frequent, small orders |
| Expensive or space-constrained storage | Minimizing on-hand quantity is a priority independent of ordering cost |
| Discrete, lumpy, or unpredictable demand | Batching against a smoothed average would be inaccurate; L4L tracks actual demand precisely |
| Items under strict shelf-life or obsolescence risk | Carrying any surplus beyond immediate need creates waste/write-off exposure |
| Custom or make-to-order components | Building exactly what's needed avoids generating unusable excess for a one-off requirement |

L4L is the standard default choice for **expensive, low-volume, or engineered-to-order items**, and is also the conventional choice for components several levels deep in a product structure where demand is inherently lumpy (driven by discrete parent order releases rather than a smooth, continuous consumption pattern) — smoothing such lumpy demand via a batching rule like EOQ would misrepresent the item's true, irregular requirement pattern.

### Worked Example

Item: Custom-Machined Housing — Lead Time = 2 weeks, Lot Sizing = Lot-for-Lot, Beginning On-Hand = 15, Safety Stock = 0

| Row | Wk 1 | Wk 2 | Wk 3 | Wk 4 | Wk 5 |
| --- | --- | --- | --- | --- | --- |
| Gross Requirements | 10 | 25 | 5 | 40 | 15 |
| Projected Available Balance | 5 | 0 | 0 | 0 | 0 |
| Net Requirements | – | 20 | 5 | 40 | 15 |
| Planned Order Receipts | – | 20 | 5 | 40 | 15 |
| Planned Order Releases | 20 | 5 | 40 | 15 | – |

**Trace**: Every period's net requirement is passed straight through, unchanged, into the planned order receipt row — 20 becomes 20, 5 becomes 5, 40 becomes 40, 15 becomes 15. The projected available balance settles at exactly zero after every order, since no order ever produces surplus. This is the defining visual signature of L4L: the projected available balance line stays flat at zero (or at the safety stock floor, if one is defined) throughout the entire horizon.

### Processing Logic

```mermaid
flowchart TD
    A["Net Requirement Calculated for Period T"] --> B{"Net Requirement > 0?"}
    B -->|No| C["No Planned Order This Period"]
    B -->|Yes| D["Planned Order Receipt = Net Requirement (unchanged)"]
    D --> E["Offset by Lead Time to Determine Planned Order Release"]
    E --> F["No Rounding, No Minimum, No Batching Applied"]
```

### SVG Diagram: L4L Order Pattern vs. Requirement Pattern (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 260" font-family="Helvetica, Arial, sans-serif">
<text x="320" y="22" text-anchor="middle" font-size="15" font-weight="bold">Lot-for-Lot: Order Quantity Mirrors Requirement (svg_diagram)</text>
<line x1="60" y1="220" x2="600" y2="220" stroke="#333" stroke-width="1.5" />
<text x="90" y="238" font-size="10">Wk2</text>
<text x="210" y="238" font-size="10">Wk3</text>
<text x="330" y="238" font-size="10">Wk4</text>
<text x="450" y="238" font-size="10">Wk5</text>
<rect x="70" y="120" width="40" height="100" fill="#a8c5e8" stroke="#2e5c9e" />
<text x="90" y="115" text-anchor="middle" font-size="10">Req: 20</text>
<rect x="120" y="120" width="40" height="100" fill="#f5e6c8" stroke="#b8860b" />
<text x="140" y="240" text-anchor="middle" font-size="9">Order: 20</text>
<rect x="190" y="195" width="40" height="25" fill="#a8c5e8" stroke="#2e5c9e" />
<text x="210" y="190" text-anchor="middle" font-size="10">Req: 5</text>
<rect x="240" y="195" width="40" height="25" fill="#f5e6c8" stroke="#b8860b" />
<text x="260" y="240" text-anchor="middle" font-size="9">Order: 5</text>
<rect x="310" y="60" width="40" height="160" fill="#a8c5e8" stroke="#2e5c9e" />
<text x="330" y="55" text-anchor="middle" font-size="10">Req: 40</text>
<rect x="360" y="60" width="40" height="160" fill="#f5e6c8" stroke="#b8860b" />
<text x="380" y="240" text-anchor="middle" font-size="9">Order: 40</text>
<rect x="430" y="140" width="40" height="80" fill="#a8c5e8" stroke="#2e5c9e" />
<text x="450" y="135" text-anchor="middle" font-size="10">Req: 15</text>
<rect x="480" y="140" width="40" height="80" fill="#f5e6c8" stroke="#b8860b" />
<text x="500" y="240" text-anchor="middle" font-size="9">Order: 15</text>
</svg>

### Advantages

| Advantage | Explanation |
| --- | --- |
| Zero intentional excess inventory | Order quantity exactly matches requirement, eliminating surplus carrying cost from the lot-sizing decision itself |
| Full demand traceability | Every planned order corresponds directly and exclusively to a specific period's requirement, simplifying pegging |
| No lot-sizing parameter maintenance | No EOQ inputs, FOQ values, or POQ period counts to define, calculate, or periodically update |
| Naturally handles lumpy/discontinuous demand | Accurately reflects genuinely irregular dependent-demand patterns without artificial smoothing |

### Disadvantages

| Disadvantage | Explanation |
| --- | --- |
| Higher ordering/setup frequency | Every period with a net requirement generates a separate order, potentially increasing transaction volume and setup cost exposure |
| No economy-of-scale benefit | Ignores fixed ordering or setup costs entirely; a system using L4L for items with genuinely significant per-order costs may incur unnecessarily high total ordering expense |
| Can produce highly variable order sizes | Small, irregular net requirements each period translate into equally small, irregular orders — potentially inefficient for suppliers or production scheduling if minimum practical run sizes exist |
| Not suited to items with meaningful setup/changeover cost | Frequent small orders for items with substantial machine changeover time can erode available capacity |

### Comparison with Other Lot-Sizing Techniques

| Technique | Order Quantity Logic | Best Fit |
| --- | --- | --- |
| Lot-for-Lot | Exactly the net requirement | High-cost, low-volume, lumpy-demand, or custom items |
| Fixed Order Quantity (FOQ) | Always a fixed, predetermined amount | Standard pack sizes, supplier minimums |
| Economic Order Quantity (EOQ) | Minimizes combined ordering + carrying cost via formula | Stable, continuous-demand items with meaningful setup cost |
| Period Order Quantity (POQ) | Covers a fixed number of future periods' aggregated demand | Balances setup and carrying cost dynamically for variable-demand items |

L4L sits at one extreme of this spectrum — **minimum inventory, maximum ordering frequency** — while FOQ, EOQ, and POQ each trade some inventory efficiency for reduced ordering/setup frequency to varying degrees.

### Interaction with Minimum Order Quantities and Rounding

Some ERP implementations allow a **minimum order quantity** or **rounding value** to be layered on top of a base lot-for-lot rule — technically modifying pure L4L behavior slightly (the resulting order may exceed the exact net requirement if it falls below the minimum or requires rounding) while retaining L4L's core characteristic of order-by-order tracking rather than time-period batching. [Inference — whether such an overlay is still classified as "lot-for-lot" or reclassified as a distinct hybrid rule varies by ERP platform terminology and configuration.]

### Key Points

- Lot-for-Lot sets the planned order receipt **exactly equal** to the net requirement in every period — no batching, rounding, or fixed sizing.
- It is the **theoretical minimum-inventory baseline** among lot-sizing techniques, making it the natural default for expensive, low-volume, or highly lumpy-demand items.
- L4L's defining visual signature in a time-phased record is a **projected available balance that returns to exactly zero (or the safety stock floor)** after every planned order.
- The primary trade-off is **increased ordering/setup frequency** in exchange for eliminated intentional surplus — appropriate when carrying cost or obsolescence risk outweighs ordering cost.
- L4L is commonly the default lot-sizing rule for lower-level, dependent-demand components with inherently discontinuous requirement patterns, where smoothing via batch-oriented rules would misrepresent true demand timing.

### Common Pitfalls

- Applying L4L indiscriminately to items with significant setup/changeover cost, unnecessarily fragmenting production into many small, inefficient runs.
- Assuming L4L eliminates all inventory — surplus can still arise from scheduled receipts, minimum order quantity overlays, or timing mismatches, even though the lot-sizing rule itself introduces none.
- Failing to reconsider lot-sizing choice as an item's cost or demand volatility profile changes over its lifecycle — an item initially suited to L4L during low-volume introduction may warrant a different rule once demand stabilizes at higher volume.
- Overlooking supplier or shop-floor practical constraints (minimum practical batch sizes, changeover economics) that pure L4L, applied mechanically, may conflict with in actual execution.

### Related Topics

- Fixed Order Quantity (FOQ) Lot Sizing
- Economic Order Quantity (EOQ) Lot Sizing
- Period Order Quantity (POQ) Lot Sizing
- Gross Requirements, Scheduled Receipts, Projected On-Hand, and Net Requirements
- Planned Order Receipts and Planned Order Releases
- Time-Phased Record Format
- Safety Stock vs. Safety Lead Time
- Minimum/Maximum Order Quantity and Rounding Rules