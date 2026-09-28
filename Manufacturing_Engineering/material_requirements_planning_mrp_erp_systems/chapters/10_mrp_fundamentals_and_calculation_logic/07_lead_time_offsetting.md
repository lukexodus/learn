## Lead Time Offsetting

### Definition

Lead time offsetting is the calculation step in MRP processing that converts a **planned order receipt date** (when material must be available) into a **planned order release date** (when the order must actually be initiated), by subtracting the item's lead time. It is the mechanism through which MRP translates static quantity requirements into an actionable, time-coordinated schedule — without it, MRP would know *what* and *how much* is needed but not *when action must be taken* to make that availability happen.

$$\text{PlannedOrderRelease}_t = \text{PlannedOrderReceipt}_t - \text{LeadTime}_{\text{item}}$$

### Why Lead Time Offsetting Is Necessary

A net requirement calculated for period $t$ tells the system material must be *available* in period $t$. But no supply — whether purchased or manufactured — appears instantaneously. Every item has some elapsed duration between the decision to acquire it and its actual availability. Lead time offsetting is the formal mechanism ensuring that decision (the order release) happens early enough, relative to that elapsed duration, for the requirement to be met on time.

Because lead time is defined at the **item master** level (not the BOM or MPS), each item in a product structure can carry a different lead time, meaning a single top-level due date produces a cascade of different release dates as the requirement propagates down through multiple BOM levels — each level's release becoming, via BOM explosion, the trigger for gross requirements at the next level down, which then undergoes its own independent offset.

### Types of Lead Time

| Lead Time Type | Description |
| --- | --- |
| Purchasing (Procurement) Lead Time | Elapsed time from PO placement to receipt of purchased material |
| Manufacturing (Production) Lead Time | Elapsed time from work order release to completion of a manufactured item |
| Cumulative Lead Time | The longest end-to-end path through the entire product structure, from raw material order to finished item completion |
| Safety Lead Time | An added buffer period, offsetting the release even earlier than the calculated lead time alone would require |

#### Manufacturing Lead Time Components

Manufacturing lead time is frequently itself a composite of several sub-elements, each contributing to the total offset:

$$\text{ManufacturingLeadTime} = \text{QueueTime} + \text{SetupTime} + \text{RunTime} + \text{WaitTime} + \text{MoveTime}$$

| Component | Description |
| --- | --- |
| Queue Time | Time waiting at a work center before processing begins |
| Setup Time | Time to configure equipment/tooling for the specific item |
| Run Time | Actual processing time (often calculated per unit × quantity) |
| Wait Time | Time waiting after operation completion before the next operation or move |
| Move Time | Time to physically transport material between work centers |

In practice, **queue time** frequently constitutes the largest single component of total manufacturing lead time in job-shop environments, often exceeding actual run time by a substantial margin. [Unverified — the relative proportion of queue time to total lead time varies significantly by industry, facility layout, and scheduling discipline, and specific figures should be validated against the target environment.]

### Fixed vs. Variable Lead Time

| Model | Description | Trade-off |
| --- | --- | --- |
| Fixed Lead Time | A single, static lead time value regardless of order quantity | Simple; can be inaccurate for items where processing time scales significantly with quantity |
| Variable (Quantity-Based) Lead Time | Lead time calculated as a function of order quantity (e.g., fixed setup + run time × qty) | More accurate for capacity-sensitive items; requires more detailed routing data |

$$\text{VariableLeadTime} = \text{FixedComponent} + (\text{RunTimePerUnit} \times \text{OrderQty})$$

### The Offsetting Calculation Across a Multi-Level BOM

```mermaid
flowchart TD
    A["Level 0: Finished Good - Receipt Due Wk 10"] --> B["Offset by Assembly Lead Time (2 wks)"]
    B --> C["Level 0: Release Wk 8"]
    C --> D["BOM Explosion Triggers Level 1 Gross Req. at Wk 8"]
    D --> E["Level 1: Sub-Assembly - Receipt Due Wk 8"]
    E --> F["Offset by Sub-Assembly Lead Time (3 wks)"]
    F --> G["Level 1: Release Wk 5"]
    G --> H["BOM Explosion Triggers Level 2 Gross Req. at Wk 5"]
    H --> I["Level 2: Raw Material - Receipt Due Wk 5"]
    I --> J["Offset by Purchasing Lead Time (4 wks)"]
    J --> K["Level 2: Release Wk 1"]
```

This chain illustrates **cumulative lead time** in action: a finished good due in Week 10 requires its raw material to be ordered in Week 1 — a total of 9 weeks of cumulative lead time consumed across three BOM levels, even though no single item's individual lead time exceeds 4 weeks.

$$\text{CumulativeLeadTime} = \sum_{\text{items along the longest path through the BOM}} \text{LeadTime}_i$$

Cumulative lead time is a critical planning metric independent of any single MRP run — it defines the **absolute minimum response time** the entire supply chain requires to react to new or changed demand, and is commonly used to set the outer boundary of the planning time fence.

### SVG Diagram: Multi-Level Lead Time Offset Cascade (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 300" font-family="Helvetica, Arial, sans-serif">
<text x="350" y="22" text-anchor="middle" font-size="15" font-weight="bold">Cumulative Lead Time Cascade (svg_diagram)</text>
<line x1="40" y1="260" x2="660" y2="260" stroke="#333" stroke-width="1.5" />
<text x="60" y="278" font-size="10">Wk1</text>
<text x="220" y="278" font-size="10">Wk5</text>
<text x="380" y="278" font-size="10">Wk8</text>
<text x="540" y="278" font-size="10">Wk10</text>
<rect x="530" y="60" width="100" height="35" fill="#a8c5e8" stroke="#2e5c9e" />
<text x="580" y="82" text-anchor="middle" font-size="10">FG Receipt Wk10</text>
<line x1="580" y1="95" x2="580" y2="120" stroke="#333" stroke-width="1" />
<rect x="370" y="120" width="100" height="35" fill="#a8c5e8" stroke="#2e5c9e" />
<text x="420" y="142" text-anchor="middle" font-size="10">FG Release / SA Receipt Wk8</text>
<line x1="420" y1="60" x2="580" y2="60" stroke="#c0392b" stroke-width="1.5" stroke-dasharray="3,2" marker-end="url(#arr5)" />
<text x="450" y="50" font-size="9" fill="#c0392b">2wk offset</text>
<rect x="210" y="180" width="100" height="35" fill="#d6ecd6" stroke="#2e7d4f" />
<text x="260" y="202" text-anchor="middle" font-size="10">SA Release / RM Receipt Wk5</text>
<line x1="260" y1="120" x2="420" y2="120" stroke="#c0392b" stroke-width="1.5" stroke-dasharray="3,2" marker-end="url(#arr5)" />
<text x="300" y="110" font-size="9" fill="#c0392b">3wk offset</text>
<rect x="50" y="220" width="100" height="35" fill="#f5e6c8" stroke="#b8860b" />
<text x="100" y="242" text-anchor="middle" font-size="10">RM Release Wk1</text>
<line x1="100" y1="180" x2="260" y2="180" stroke="#c0392b" stroke-width="1.5" stroke-dasharray="3,2" marker-end="url(#arr5)" />
<text x="140" y="170" font-size="9" fill="#c0392b">4wk offset</text>
</svg>

### Safety Lead Time

Safety lead time is a deliberate, additional offset applied **on top of** the calculated lead time, releasing (and/or scheduling receipt of) an order earlier than strictly necessary, as a buffer against lead time variability rather than quantity variability (which safety stock addresses instead).

$$\text{PlannedOrderRelease}_t = \text{PlannedOrderReceipt}_t - \text{LeadTime} - \text{SafetyLeadTime}$$

| Buffer Type | Protects Against | Mechanism |
| --- | --- | --- |
| Safety Stock | Demand/quantity variability | Additional quantity held in inventory |
| Safety Lead Time | Timing/delivery variability | Earlier release/receipt date, same quantity |

Safety lead time is typically applied selectively — to items with historically unreliable supplier delivery performance or volatile internal process durations — rather than universally, since applying it broadly inflates work-in-process and pulls material into the facility earlier than operationally necessary across the board. [Inference — the specific criteria for selective application are a planning-policy decision, not a fixed system rule, and vary by organization.]

### Working Calendar Considerations

Lead time offsetting does not simply subtract calendar days — mature MRP systems offset against a **manufacturing/working calendar** that excludes weekends, holidays, and planned facility shutdowns, ensuring the calculated release date is an actual working day and that the elapsed duration reflects genuine available working time rather than raw calendar time.

$$\text{PlannedOrderRelease} = \text{WorkingDayOffset}(\text{PlannedOrderReceipt}, -\text{LeadTime}, \text{Calendar})$$

### Key Points

- Lead time offsetting subtracts the item master's lead time from the planned order receipt date to produce the planned order release date — quantity is unaffected; only timing shifts.
- **Cumulative lead time** — the sum of lead times along the longest path through the product structure — represents the true minimum end-to-end response time of the supply chain and commonly anchors the planning time fence.
- **Manufacturing lead time** is often a composite of queue, setup, run, wait, and move time; **queue time** is frequently the largest single contributor in job-shop settings.
- **Safety lead time** buffers against timing/delivery variability by shifting the release date earlier; **safety stock** buffers against quantity/demand variability by holding extra inventory — the two address different risk types and are not interchangeable.
- Offsetting should be performed against a **working calendar**, not raw calendar days, to avoid releasing orders on non-working days or understating true elapsed lead time.

### Common Pitfalls

- Using stale, historically-average lead times in the item master that no longer reflect current supplier or process performance, producing systematically early or late planned order releases.
- Applying a single fixed lead time to items whose actual duration scales meaningfully with order quantity, causing under- or over-estimation of the true release date for large or small orders.
- Ignoring cumulative lead time when quoting customer delivery dates, resulting in commitments the supply chain cannot structurally meet within the stated timeframe.
- Applying safety lead time indiscriminately across all items rather than selectively to genuinely variable-lead-time items, inflating work-in-process and carrying cost without proportional risk reduction.
- Offsetting against calendar days rather than a working calendar, causing planned release dates to land on weekends or holidays and silently understating true elapsed working time.

### Related Topics

- Planned Order Receipts and Planned Order Releases
- Cumulative Lead Time and Planning Time Fence
- Safety Stock vs. Safety Lead Time
- Routing and Operation Time Standards (Queue, Setup, Run, Move)
- Manufacturing/Working Calendar Configuration
- MRP Processing Logic Overview (Netting, Lot Sizing, Offsetting, Explosion)
- Item Master Planning Parameters
- Capacity Requirements Planning (CRP)