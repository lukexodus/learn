## Planned Order Receipts and Planned Order Releases

### Definition

Planned order receipts and planned order releases are the **output rows** of the time-phased record — the final products of the netting, lot-sizing, and offsetting calculations. A **planned order receipt** is the system-generated recommendation of *how much* new supply is needed and *when it must arrive* to cover a net requirement. A **planned order release** is that same recommended order, restated as *when it must actually be initiated* — a purchase order placed or a production order started — to arrive by the planned receipt date, given the item's lead time.

These two rows are the direct answer to MRP's coordinative objective: they tell purchasing and production exactly what to do and when, at every level of every product structure.

### Planned Order Receipts

#### Definition

The planned order receipt quantity is derived by applying the item's **lot-sizing rule** to the net requirement calculated in that period. It is not always numerically identical to the net requirement — the lot-sizing rule may round up, batch, or fix the quantity according to the item master's ordering policy.

$$\text{PlannedOrderReceipt}_t = \text{LotSize}\left(\text{NetRequirement}_t\right)$$

For **Lot-for-Lot (L4L)** sizing specifically:

$$\text{PlannedOrderReceipt}_t = \text{NetRequirement}_t$$

For **Fixed Order Quantity (FOQ)**:

$$\text{PlannedOrderReceipt}_t = \text{FOQ} \times \left\lceil \frac{\text{NetRequirement}_t}{\text{FOQ}} \right\rceil$$

The planned order receipt is added into the **projected available balance** calculation for the period in which it occurs, restoring the running balance to a non-negative (and, if applicable, above-safety-stock) level.

#### Key Characteristics

- The planned order receipt date is the period in which the net requirement occurs — it represents *when the item must be physically available*, not when work on producing/procuring it begins.
- Because lot sizing can produce a quantity greater than the immediate net requirement (e.g., FOQ, EOQ, POQ), a planned order receipt often creates **surplus** that carries forward in the projected available balance, potentially absorbing part of a future period's net requirement without triggering an additional order.
- Every planned order receipt is, by definition, **make or buy** — the item master's order policy code determines whether it becomes a planned production order or a planned purchase requisition once released.

### Planned Order Releases

#### Definition

The planned order release is the planned order receipt, offset backward in time by the item's **lead time**, representing the date by which the order must actually be initiated (PO placed with supplier, or work order released to the shop floor) for the receipt to occur on schedule.

$$\text{PlannedOrderRelease}_t = \text{PlannedOrderReceipt}_{t + \text{LeadTime}}$$

Equivalently, viewed from the release period's perspective:

$$\text{PlannedOrderRelease}_t \text{ corresponds to } \text{PlannedOrderReceipt}_{t + \text{LeadTime}}$$

meaning a planned order release appearing in period $t$ produces a receipt in period $t + \text{LeadTime}$.

#### Key Characteristics

- The planned order release quantity is always **identical** to its corresponding planned order receipt quantity — offsetting changes only the timing, never the quantity.
- The planned order release row is what **drives BOM explosion** to the next lower level: it becomes the multiplier against quantity-per to generate gross requirements for every component of that item.
- If a planned order release falls **before the current date** (i.e., it should already have been placed to meet the schedule), most systems flag this as a **"Past Due" or "Release Past Due"** exception message rather than silently ignoring it.

### The Complete Release-to-Receipt-to-Explosion Chain

```mermaid
flowchart TD
    A["Net Requirement Identified in Period T"] --> B["Apply Lot Sizing Rule"]
    B --> C["Planned Order Receipt: Quantity, Due Period T"]
    C --> D["Offset Backward by Lead Time"]
    D --> E["Planned Order Release: Same Quantity, Period T - Lead Time"]
    E --> F{"Make or Buy? (Item Master Order Policy)"}
    F -->|Make| G["Explode via BOM to Generate Component Gross Requirements"]
    F -->|Buy| H["Route to Purchasing as Planned Purchase Requisition"]
    G --> I["Component-Level Netting Cycle Repeats"]
```

### Worked Example

Item: Sub-Assembly SA-450 — Lead Time = 3 weeks, Lot Sizing = Lot-for-Lot

| Row | Wk 1 | Wk 2 | Wk 3 | Wk 4 | Wk 5 | Wk 6 |
| --- | --- | --- | --- | --- | --- | --- |
| Net Requirements | – | – | – | 120 | – | 90 |
| Planned Order Receipts | – | – | – | 120 | – | 90 |
| Planned Order Releases | 120 | – | 90 | – | – | – |

**Trace:**

- The Week 4 net requirement of 120 produces a planned order receipt of 120 in Week 4 (lot-for-lot, so quantity is unchanged).
- Offsetting 120 back by the 3-week lead time places the planned order release in **Week 1** ($4 - 3 = 1$).
- The Week 6 net requirement of 90 produces a planned order receipt of 90 in Week 6, offset back 3 weeks to a planned order release in **Week 3** ($6 - 3 = 3$).
- If SA-450 is a "Make" item, the Week 1 release of 120 and Week 3 release of 90 each independently trigger BOM explosion, generating gross requirements for every component of SA-450 in Weeks 1 and 3 respectively — component demand is therefore **lumpy**, occurring only in the specific periods parent orders are released, not smoothly distributed.

### SVG Diagram: Receipt-to-Release Offset Visualization (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 680 260" font-family="Helvetica, Arial, sans-serif">
<text x="340" y="22" text-anchor="middle" font-size="15" font-weight="bold">Planned Order Receipt vs. Release Timing (svg_diagram)</text>
<line x1="60" y1="220" x2="640" y2="220" stroke="#333" stroke-width="1.5" />
<text x="90" y="238" font-size="11">Wk1</text>
<text x="200" y="238" font-size="11">Wk2</text>
<text x="310" y="238" font-size="11">Wk3</text>
<text x="420" y="238" font-size="11">Wk4</text>
<text x="530" y="238" font-size="11">Wk5</text>
<rect x="70" y="170" width="60" height="40" fill="#f5e6c8" stroke="#b8860b" />
<text x="100" y="194" text-anchor="middle" font-size="11">Release</text>
<text x="100" y="207" text-anchor="middle" font-size="10">120</text>
<rect x="400" y="100" width="60" height="40" fill="#a8d5ba" stroke="#2e7d4f" />
<text x="430" y="124" text-anchor="middle" font-size="11">Receipt</text>
<text x="430" y="137" text-anchor="middle" font-size="10">120</text>
<line x1="130" y1="190" x2="400" y2="120" stroke="#c0392b" stroke-width="1.5" stroke-dasharray="4,3" marker-end="url(#arr4)" />
<text x="220" y="150" font-size="10" fill="#c0392b">3-week lead time offset</text>
</svg>

### Planned Orders vs. Firm/Released Orders

| Attribute | Planned Order | Firm Planned Order | Released Order (PO/WO) |
| --- | --- | --- | --- |
| System-generated or planner-committed | System-generated, fully dynamic | Planner-locked, quantity/date frozen | Actual transaction issued to supplier/shop floor |
| Automatically rescheduled by MRP? | Yes | No (date/qty held unless manually changed) | No — tracked as a scheduled receipt instead |
| Appears as which time-phased row? | Planned Order Receipt/Release | Planned Order Receipt/Release (flagged firm) | Scheduled Receipt |
| Typical horizon | Beyond the action/planning time fence | Within the planning time fence, not yet released | Within the demand time fence, committed |

A planned order's lifecycle typically moves left to right through this table as it approaches its release date: it begins as a fully dynamic planned order, may be manually **firmed** by a planner as it nears the action horizon (locking its quantity/date against further automatic MRP adjustment), and is finally **released** — converting it into an actual purchase order or work order, at which point it leaves the "planned" rows entirely and becomes a scheduled receipt.

### Make vs. Buy Routing

The item master's **order policy code** determines what happens to a planned order once it reaches the release action:

| Order Policy | Planned Order Becomes |
| --- | --- |
| Make (manufactured) | Planned Production/Work Order → triggers BOM explosion to components and routing/capacity requirements |
| Buy (purchased) | Planned Purchase Requisition → routed to purchasing for supplier PO creation |
| Transfer | Planned Transfer Order → triggers inter-location/inter-warehouse movement |

Only **"Make"** items trigger further BOM explosion — a planned order release for a purchased item terminates the explosion chain at that point, since a purchased item, by definition, has no subordinate BOM levels to explode within the buyer's own manufacturing structure.

### Key Points

- **Planned order receipt quantity** comes from applying the lot-sizing rule to the net requirement; **planned order release timing** comes from offsetting that receipt backward by lead time — quantity and timing are calculated in two distinct steps.
- The planned order release quantity is **always equal** to its corresponding receipt quantity; only the period changes.
- **Only the planned order release row drives BOM explosion** to the next lower level — the receipt row does not directly generate component gross requirements.
- **Make vs. Buy** order policy on the item master determines whether a released planned order becomes a production order (triggering further explosion) or a purchase requisition (terminating the explosion chain).
- A planned order release falling before the current date generates a **Past Due exception**, signaling the plan is already infeasible as calculated and requires planner intervention (expediting, alternate sourcing, or schedule renegotiation).

### Common Pitfalls

- Confusing planned order receipt date with planned order release date when communicating requirements to purchasing or production — the release date, not the receipt date, is the actionable "when to start" signal.
- Applying a lot-sizing rule that produces excessive planned order quantities relative to actual net requirements, inflating inventory beyond what MRP's minimum-inventory objective intends.
- Firming planned orders too early or too broadly, reducing the system's ability to dynamically respond to legitimate demand or supply changes within the planning horizon.
- Overlooking that a "Make" item's planned order release is what triggers component-level gross requirements — delaying a release delays the entire downstream explosion chain, not just the parent item's own schedule.
- Treating a planned order as equivalent to a committed order in supplier or production capacity conversations — planned orders remain system suggestions until explicitly released.

### Related Topics

- Gross Requirements, Scheduled Receipts, Projected On-Hand, and Net Requirements
- MRP Processing Logic Overview (Netting, Lot Sizing, Offsetting, Explosion)
- Lot Sizing Techniques (Lot-for-Lot, EOQ, POQ, FOQ)
- Time-Phased Record Format
- Firm Planned Orders and Order Firming Policy
- Make vs. Buy Order Policy Configuration
- Exception Messages: Past Due, Reschedule In/Out, Release
- Low-Level Coding and Multi-Level BOM Explosion