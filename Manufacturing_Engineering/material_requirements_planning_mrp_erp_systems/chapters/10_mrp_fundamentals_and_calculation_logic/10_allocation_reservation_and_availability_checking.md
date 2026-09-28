## Allocation, Reservation, and Availability Checking


### Definition

Allocation, reservation, and availability checking are the mechanisms by which an MRP/ERP system earmarks specific on-hand or incoming inventory for a specific demand source — an open work order, a sales order, or a transfer — and determines what quantity remains genuinely free for new commitments. These mechanisms sit at the intersection of MRP's netting logic and day-to-day order fulfillment: they answer the question "of what we have, how much is actually *available*, versus already spoken for?" — a distinction the raw on-hand quantity alone cannot express.

### Why On-Hand Alone Is Insufficient

A simple on-hand balance tells the system *how much physically exists* in a location, but says nothing about whether that quantity is free to commit to a new order. Without allocation and reservation, two different demands (say, two work orders both needing the same component) could each believe the full on-hand quantity is available to them, resulting in an overcommitment that only surfaces as a physical shortage at the point of actual material pull — precisely the failure mode these mechanisms exist to prevent.

$$\text{AvailableToPromise} = \text{OnHand} - \text{Allocated} - \text{Reserved} + \text{ScheduledReceipts (within horizon)}$$

### Allocation

#### Definition

Allocation is the **soft or hard earmarking of inventory against a specific open order** — typically a released work order that has begun pulling components, or a firmly committed sales order — reducing the quantity considered available for any other demand, without yet physically moving or issuing the material.

#### Types of Allocation

| Type | Description |
| --- | --- |
| Soft Allocation | System-level earmark only; inventory remains physically in its normal location, but is excluded from available-to-promise calculations |
| Hard Allocation | Inventory is physically segregated (moved to a staging location or pick area) in addition to being system-earmarked |

$$\text{Allocated}_{i} = \sum_{\text{open orders requiring item } i} \text{RequiredQty} - \text{AlreadyIssuedQty}$$

Allocation typically occurs automatically when a work order is **released** (not merely planned) — at that point, the system commits the required component quantities against that specific order, distinguishing genuinely committed demand from the still-fluid planned orders that MRP continuously recalculates.

### Reservation

#### Definition

Reservation is closely related to allocation but is more commonly associated with **sales order fulfillment** — setting aside specific finished goods or component inventory (potentially down to a specific lot or serial number) against a confirmed customer order, ensuring that inventory is not consumed by any other order, work order pull, or transfer before that customer's order ships.

#### Reservation Granularity

| Level | Description |
| --- | --- |
| Item-level | Any unit of the item can fulfill the reservation |
| Lot-level | A specific lot number is earmarked, relevant for lot-controlled or expiration-sensitive items |
| Serial-level | A specific serialized unit is earmarked, common in high-value or regulated goods |

Reservations are often time-bound or priority-ranked — a system may release an expired or lower-priority reservation automatically if the reserving order is cancelled or its ship date passes without fulfillment, returning that quantity to the available pool.

### Availability Checking (ATP / CTP)

#### Definition

Availability checking is the real-time (or near-real-time) process of determining whether a requested quantity, by a requested date, can genuinely be fulfilled — accounting for on-hand, allocations, reservations, and (in more sophisticated implementations) scheduled receipts and remaining production/procurement capacity.

#### Available-to-Promise (ATP)

$$\text{ATP}_t = \text{OnHand} + \sum_{k=1}^{t} \text{ScheduledReceipts}_k - \sum_{k=1}^{t} \text{CommittedDemand}_k$$

ATP answers: "given what we currently have and expect to receive, how much can I promise to a new order without impacting already-committed orders?" It is distinct from raw MRP net requirement logic in that it is typically calculated **on demand**, at the moment of order entry, rather than as part of the periodic (nightly/weekly) MRP batch run.

#### Capable-to-Promise (CTP)

CTP extends ATP by also checking whether **capacity** (machine, labor, or supplier capacity) exists to produce additional quantity beyond current on-hand and scheduled supply, within the requested timeframe — effectively simulating a new planned order and its capacity impact before committing to a delivery date. [Inference — CTP implementation sophistication varies substantially across ERP platforms; not all systems offer true finite-capacity CTP simulation, with some approximating it via simplified lead-time-based promising instead.]

### The Allocation-Reservation-ATP Flow

```mermaid
flowchart TD
    A["New Order Request (Sales or Work Order)"] --> B["Check Available-to-Promise (ATP)"]
    B --> C{"Sufficient ATP Within Requested Date?"}
    C -->|Yes| D["Commit Order - Create Reservation/Allocation"]
    C -->|No| E{"Capable-to-Promise (CTP) Check?"}
    E -->|Capacity Available| F["Promise Later Date - Trigger New Planned Order"]
    E -->|No Capacity| G["Reject or Renegotiate Date/Quantity"]
    D --> H["Reduce Available Pool for Future Orders"]
    H --> I["Order Ships/Consumes - Reservation Released"]
```

### Worked Example

Item: Circuit Board CB-500 — On-Hand = 500, Scheduled Receipt of 200 due Week 3

|  | Current | Wk 1 | Wk 2 | Wk 3 |
| --- | --- | --- | --- | --- |
| On-Hand + Scheduled Receipts (cumulative) | 500 | 500 | 500 | 700 |
| Already Committed (allocated/reserved) | 350 | 350 | 450 | 450 |
| ATP | 150 | 150 | 50 | 250 |

**Scenario**: A new sales order for 100 units requests delivery in Week 2.

- ATP at Week 2 = 50. The requested 100 exceeds available ATP.
- System either: (a) offers partial fulfillment of 50 now with 50 backordered to Week 3 (when ATP rises to 250 due to the scheduled receipt), or (b) triggers a CTP check to determine whether an expedited planned order could close the gap sooner.

### SVG Diagram: On-Hand vs. Allocated vs. Available (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 260" font-family="Helvetica, Arial, sans-serif">
<text x="320" y="22" text-anchor="middle" font-size="15" font-weight="bold">Decomposing On-Hand into Committed vs. Available (svg_diagram)</text>
<rect x="60" y="60" width="500" height="60" fill="#dce8f5" stroke="#2e5c9e" />
<text x="310" y="95" text-anchor="middle" font-size="12">Total On-Hand: 500 units</text>
<rect x="60" y="150" width="350" height="50" fill="#f5c6c6" stroke="#c0392b" />
<text x="235" y="180" text-anchor="middle" font-size="11">Allocated + Reserved (350)</text>
<rect x="410" y="150" width="150" height="50" fill="#a8d5ba" stroke="#2e7d4f" />
<text x="485" y="180" text-anchor="middle" font-size="11">Available (150)</text>
<line x1="235" y1="120" x2="235" y2="150" stroke="#333" stroke-width="1" />
<line x1="485" y1="120" x2="485" y2="150" stroke="#333" stroke-width="1" />
</svg>

### Interaction with MRP Netting

Allocated and reserved quantities directly affect the **projected available balance** used in MRP netting — an item's true available supply for netting purposes should reflect only the genuinely free portion, not the full on-hand quantity, since already-committed inventory cannot be double-counted against new gross requirements.

$$\text{ProjectedAvailable}_0 = \text{OnHand} - \text{Allocated} - \text{Reserved}$$

Systems vary in whether allocation/reservation reductions are applied **before** MRP netting begins (treating committed inventory as effectively unavailable from the start of the calculation) or handled as a separate, parallel ATP layer that does not directly feed the MRP netting formula. [Unverified — this architectural choice differs across ERP platforms and significantly affects how planners interpret projected available balance versus ATP figures; consult target system documentation.]

### Allocation Release and Reconciliation

Allocations and reservations are not permanent — they must be **released** when:

- The originating order is completed (material issued/shipped)
- The order is cancelled
- The order's required date passes without fulfillment and reservation policy dictates automatic release

Failure to properly release stale allocations is a common source of **phantom unavailability** — inventory that is physically present and genuinely free, but still shown as committed in the system due to an orphaned allocation record from a completed or cancelled order that was never properly closed out.

### Key Points

- **Allocation** typically ties inventory to a released work order; **reservation** typically ties inventory to a confirmed sales order, sometimes down to lot/serial granularity.
- **Available-to-Promise (ATP)** is usually calculated on demand at order entry, distinct from the periodic MRP netting calculation, though both draw from the same underlying supply/demand data.
- **Capable-to-Promise (CTP)** extends ATP by simulating whether additional capacity could be mobilized to meet a request beyond current supply — a more advanced, capacity-aware promising capability not uniformly available across all systems.
- Allocated and reserved quantities must be **excluded from available supply** in both order-promising and MRP netting calculations to avoid overcommitment.
- **Stale, unreleased allocations** are a common data-integrity issue, causing inventory to appear unavailable when it is, in fact, physically free.

### Common Pitfalls

- Failing to release allocations when an order is cancelled or closed, leaving inventory falsely shown as committed and unavailable for new demand.
- Confusing soft allocation (system earmark only) with hard allocation (physical segregation), leading to warehouse staff picking material that is system-reserved for a different order.
- Running ATP checks without accounting for scheduled receipts within the relevant horizon, producing overly conservative promise dates.
- Treating ATP and MRP net requirement calculations as interchangeable when they may draw on different timing, aggregation, or committed-quantity assumptions depending on system architecture.
- Over-relying on CTP promising without validating the underlying capacity assumption is current, especially in environments with volatile machine/labor availability.

### Related Topics

- Gross Requirements, Scheduled Receipts, Projected On-Hand, and Net Requirements
- Capacity Requirements Planning (CRP)
- Order Promising: ATP and CTP Methodologies
- Effectivity Control by Date, Serial Number, and Lot
- Work Order Release and Material Issue Processes
- Sales Order Fulfillment and Backorder Management
- Inventory Record Accuracy and Cycle Counting
- Safety Stock and Available Supply Calculations