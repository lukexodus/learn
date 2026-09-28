## Manual MRP Calculation Exercises


### Purpose

Manual MRP calculation exercises build the practitioner's intuition for the netting, lot-sizing, and offsetting logic that every ERP system automates internally. Working through the time-phased record by hand — rather than trusting system output as a black box — develops the ability to sanity-check system-generated planned orders, diagnose unexpected exception messages, and explain *why* a particular planned order release date or quantity appeared, which is essential troubleshooting capability regardless of which specific ERP platform is in use.

### The Standard Calculation Method

Every manual exercise follows the same repeatable sequence, applied period by period, left to right across the time-phased record:

$$\text{ProjectedAvailable}_t = \text{ProjectedAvailable}_{t-1} + \text{ScheduledReceipts}_t + \text{PlannedOrderReceipts}_t - \text{GrossRequirements}_t$$



$$\text{NetRequirement}_t = \max\left(0,\; \text{GrossRequirements}_t + \text{SafetyStock} - \text{ProjectedAvailable}_{t-1} - \text{ScheduledReceipts}_t\right)$$



$$\text{PlannedOrderReceipt}_t = \text{LotSize}(\text{NetRequirement}_t)$$



$$\text{PlannedOrderRelease}_t = \text{PlannedOrderReceipt}_{t+\text{LeadTime}}$$

```mermaid
flowchart TD
    A["Set Beginning On-Hand for Period 0"] --> B["Period t: Calculate Projected Available (before new orders)"]
    B --> C{"Available < Safety Stock Floor?"}
    C -->|No| D["Net Requirement = 0, Carry Balance Forward"]
    C -->|Yes| E["Calculate Net Requirement (shortfall)"]
    E --> F["Apply Lot Sizing Rule to Get Planned Order Receipt"]
    F --> G["Add Receipt Back into Projected Available"]
    G --> H["Offset Receipt by Lead Time to Get Planned Order Release"]
    D --> I{"More Periods?"}
    H --> I
    I -->|Yes| B
    I -->|No| J["Calculation Complete"]
```

### Exercise 1: Basic Lot-for-Lot Calculation

**Given:**

- Item: Part-100
- Lead Time = 1 week
- Lot Sizing = Lot-for-Lot
- Safety Stock = 0
- Beginning On-Hand = 50

| Row | Wk 1 | Wk 2 | Wk 3 | Wk 4 |
| --- | --- | --- | --- | --- |
| Gross Requirements | 30 | 45 | 20 | 60 |
| Scheduled Receipts | – | – | – | – |

**Task**: Complete the Projected Available Balance, Net Requirements, Planned Order Receipts, and Planned Order Releases rows.

**Solution:**

| Row | Wk 1 | Wk 2 | Wk 3 | Wk 4 |
| --- | --- | --- | --- | --- |
| Gross Requirements | 30 | 45 | 20 | 60 |
| Scheduled Receipts | – | – | – | – |
| Projected Available Balance | 20 | 0 | 0 | 0 |
| Net Requirements | – | 25 | 20 | 60 |
| Planned Order Receipts | – | 25 | 20 | 60 |
| Planned Order Releases | 25 | 20 | 60 | – |

**Trace**: Wk 1: $50 - 30 = 20$, no shortfall. Wk 2: $20 - 45 = -25$, net requirement 25, lot-for-lot receipt of 25 restores balance to 0. Wk 3: $0 - 20 = -20$, net requirement 20. Wk 4: $0 - 60 = -60$, net requirement 60. Each planned order release is offset one week earlier than its corresponding receipt.

### Exercise 2: Incorporating Scheduled Receipts and Safety Stock

**Given:**

- Item: Part-200
- Lead Time = 2 weeks
- Lot Sizing = Lot-for-Lot
- Safety Stock = 15
- Beginning On-Hand = 40

| Row | Wk 1 | Wk 2 | Wk 3 | Wk 4 | Wk 5 |
| --- | --- | --- | --- | --- | --- |
| Gross Requirements | 20 | 35 | 25 | 40 | 30 |
| Scheduled Receipts | – | 30 | – | – | – |

**Task**: Complete the full record, including the effect of the 15-unit safety stock floor.

**Solution:**

| Row | Wk 1 | Wk 2 | Wk 3 | Wk 4 | Wk 5 |
| --- | --- | --- | --- | --- | --- |
| Gross Requirements | 20 | 35 | 25 | 40 | 30 |
| Scheduled Receipts | – | 30 | – | – | – |
| Projected Available Balance | 20 | 15 | 15 | 15 | 15 |
| Net Requirements | – | – | 25 | 40 | 30 |
| Planned Order Receipts | – | – | 25 | 40 | 30 |
| Planned Order Releases | 25 | 40 | 30 | – | – |

**Trace**: Wk 1: $40 - 20 = 20$, above safety stock (15). Wk 2: $20 + 30 - 35 = 15$, exactly at the safety stock floor — no net requirement triggered. Wk 3: without a new order, balance would fall to $15 - 25 = -10$; net requirement calculated to restore balance to the 15-unit floor after covering the 25-unit gross requirement, producing a planned order receipt of 25. Wk 4 and Wk 5 follow identically, each restoring the ending balance to exactly 15. Note the 2-week offset: the Wk 3 receipt of 25 is released in Wk 1.

### Exercise 3: Fixed Order Quantity (FOQ) Lot Sizing

**Given:**

- Item: Part-300
- Lead Time = 1 week
- Lot Sizing = FOQ of 100
- Safety Stock = 0
- Beginning On-Hand = 60

| Row | Wk 1 | Wk 2 | Wk 3 | Wk 4 |
| --- | --- | --- | --- | --- |
| Gross Requirements | 40 | 50 | 30 | 45 |
| Scheduled Receipts | – | – | – | – |

**Task**: Complete the record, showing how FOQ produces surplus carrying forward compared to Exercise 1's lot-for-lot behavior.

**Solution:**

| Row | Wk 1 | Wk 2 | Wk 3 | Wk 4 |
| --- | --- | --- | --- | --- |
| Gross Requirements | 40 | 50 | 30 | 45 |
| Scheduled Receipts | – | – | – | – |
| Projected Available Balance | 20 | 70 | 40 | 95 |
| Net Requirements | – | 30 | – | 5 |
| Planned Order Receipts | – | 100 | – | 100 |
| Planned Order Releases | 100 | – | 100 | – |

**Trace**: Wk 1: $60 - 40 = 20$. Wk 2: without an order, $20 - 50 = -30$, net requirement 30; FOQ rounds this up to a full lot of 100, so the receipt is 100, not 30 — projected available becomes $20 + 100 - 50 = 70$. Wk 3: $70 - 30 = 40$, surplus from the oversized Wk 2 order absorbs this period entirely — no net requirement. Wk 4: $40 - 45 = -5$, net requirement 5, again rounded up to a full FOQ lot of 100, producing a large ending surplus of 95. This demonstrates FOQ's characteristic pattern: infrequent but oversized orders, with surplus inventory carried between order events — contrasted directly against Exercise 1's lot-for-lot pattern of frequent, exactly-sized orders with zero residual balance.

### SVG Diagram: Comparing Lot-for-Lot vs. FOQ Inventory Profile (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 680 260" font-family="Helvetica, Arial, sans-serif">
<text x="340" y="22" text-anchor="middle" font-size="15" font-weight="bold">L4L vs. FOQ Projected Balance Comparison (svg_diagram)</text>
<line x1="60" y1="220" x2="620" y2="220" stroke="#333" stroke-width="1.5" />
<text x="90" y="238" font-size="10">Wk1</text>
<text x="220" y="238" font-size="10">Wk2</text>
<text x="350" y="238" font-size="10">Wk3</text>
<text x="480" y="238" font-size="10">Wk4</text>
<polyline points="90,200 220,220 350,220 480,220" fill="none" stroke="#2e5c9e" stroke-width="2" />
<text x="500" y="200" font-size="10" fill="#2e5c9e">L4L: flat at zero</text>
<polyline points="90,190 220,60 350,150 480,20" fill="none" stroke="#c0392b" stroke-width="2" />
<text x="500" y="50" font-size="10" fill="#c0392b">FOQ: oscillating surplus</text>
</svg>

### Exercise 4: Multi-Level BOM Explosion Combined with Netting

**Given:** Finished Good FG-9 has MPS demand of 80 units due Week 4 (Lead Time = 1 week). Its single component, Part-400, has a quantity-per of 3, Lead Time = 2 weeks, Lot-for-Lot, Beginning On-Hand = 50, no scheduled receipts.

**Task**: Calculate FG-9's planned order release, then explode to determine Part-400's gross requirement, and complete Part-400's netting.

**Solution — FG-9 (Level 0):**

| Row | Wk 3 | Wk 4 |
| --- | --- | --- |
| Gross Requirements | – | 80 |
| Planned Order Receipts | – | 80 |
| Planned Order Releases | 80 | – |

**Solution — Part-400 (Level 1, exploded from FG-9's Wk 3 release × qty-per 3):**

| Row | Wk 1 | Wk 2 | Wk 3 |
| --- | --- | --- | --- |
| Gross Requirements | – | – | 240 |
| Projected Available Balance | 50 | 50 | -190 → 0 |
| Net Requirements | – | – | 190 |
| Planned Order Receipts | – | – | 190 |
| Planned Order Releases | 190 | – | – |

**Trace**: FG-9's planned order release of 80 in Week 3 explodes to a gross requirement of $80 \times 3 = 240$ for Part-400, also in Week 3 (explosion does not shift timing — only the parent's own lead time offset does that). Part-400's net requirement is $240 - 50 = 190$, and offsetting this 190-unit receipt by Part-400's own 2-week lead time places its planned order release in Week 1 ($3 - 2 = 1$) — two full weeks before FG-9's own release, illustrating how lead times compound as a requirement cascades down through BOM levels.

### Key Points

- Every manual exercise follows the identical four-step sequence: **net → lot-size → offset → (if applicable) explode** — mastering this sequence transfers directly to interpreting any ERP system's planning output.
- **Safety stock** acts as a floor the projected available balance must not fall below, not merely a simple subtraction from gross requirements — net requirements restore the balance to the floor, not to zero.
- **Lot-sizing rule choice** dramatically changes the resulting order pattern and inventory profile even when the underlying net requirements are identical, as demonstrated by comparing lot-for-lot (frequent, exact orders) against FOQ (infrequent, oversized orders with carried surplus).
- **BOM explosion does not shift timing** — a component's gross requirement occurs in the same period as its parent's planned order release; only the component's own subsequent lead time offset shifts its release earlier.
- Working exercises **multi-level**, not just single-item, builds the intuition needed to understand how lead times compound cumulatively down a product structure.

### Common Pitfalls in Manual Calculation

- Forgetting that net requirement calculations restore the balance to the **safety stock floor**, not to zero, when safety stock is defined.
- Applying lot-sizing rounding to the wrong row — lot sizing determines the **planned order receipt** quantity from the net requirement; it does not alter the net requirement figure itself.
- Misaligning the lead time offset direction — planned order release is always **earlier** than (subtracted from) the corresponding receipt period, never later.
- In multi-level exercises, applying the child's lead time offset to the wrong period — explosion generates the gross requirement in the *same* period as the parent's release, and only then does the child's own lead time shift its release earlier still.
- Skipping the carry-forward step in the projected available balance calculation, incorrectly treating each period as an isolated calculation rather than a running total.

### Related Topics

- Time-Phased Record Format
- Gross Requirements, Scheduled Receipts, Projected On-Hand, and Net Requirements
- Lot Sizing Techniques (Lot-for-Lot, EOQ, POQ, FOQ)
- Lead Time Offsetting
- BOM Explosion and Requirements Netting
- Planned Order Receipts and Planned Order Releases
- Low-Level Codes and Processing Sequence
- Safety Stock vs. Safety Lead Time