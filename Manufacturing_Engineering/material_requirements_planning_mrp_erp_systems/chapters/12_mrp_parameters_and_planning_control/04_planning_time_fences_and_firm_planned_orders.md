## Planning Time Fences and Firm Planned Orders


### Definition and Purpose

Planning Time Fences and Firm Planned Orders are complementary control mechanisms used in MRP systems to manage the trade-off between planning flexibility and operational stability. As net requirements and planned orders are recalculated with each MRP run (see Regenerative vs Net Change MRP), the system's normal logic would allow planned orders to shift in timing and quantity in response to any change in demand, supply, or inventory data — including changes occurring very close to the current date, where such shifts are most disruptive to execution. Time fences establish designated zones within the planning horizon where this automatic flexibility is progressively restricted, while firm planned orders give planners a direct mechanism to lock a specific order in place regardless of what the underlying MRP logic would otherwise recalculate.

### Planning Time Fences

**Definition**

A planning time fence is a designated point (or points) in the planning horizon, measured forward from the current date, that divides the horizon into zones with differing degrees of permitted planning system flexibility. The general principle is that the automatic system's freedom to change plans should decrease as the horizon approaches the current date, since changes near-term are far more disruptive and costly to execute than changes far in the future, where plans are naturally less committed and less operationally binding.

**Common Time Fence Zones**

Most MRP systems structure the horizon into some variation of the following zones, ordered from nearest to farthest from the current date:

| Zone | Typical Flexibility | Description |
| --- | --- | --- |
| Frozen Zone | Little to none | Planned orders within this zone cannot be automatically changed by the MRP system; any changes require explicit manual planner intervention, reflecting the high cost and disruption of last-minute changes to orders already in or near execution |
| Firm/Slushy Zone | Limited | The system may suggest changes, but existing planned orders are treated with elevated caution — often requiring planner review or approval before automatic changes are committed, sometimes described as a "trading zone" where changes are possible but discouraged without review |
| Flexible/Liquid Zone | Full | The MRP system freely recalculates and adjusts planned orders in response to changing demand, supply, and inventory data, since orders this far out are not yet committed to actual execution |

**Example**

Suppose an item has the following time fence configuration:

- Frozen zone: Periods 1–2 (no automatic changes)
- Firm/Slushy zone: Periods 3–6 (changes flagged for planner review)
- Flexible zone: Periods 7 onward (full automatic recalculation)

If a new customer order arrives that would, under pure MRP logic, require shifting a planned order from Period 8 to Period 4, the system would flag this change for planner review (since Period 4 falls in the firm/slushy zone) rather than silently executing the shift. If the same triggering change would instead require altering an order already scheduled in Period 1, the system would not automatically make that change at all — it would require explicit manual intervention, reflecting the elevated cost of disrupting an order that close to execution.

### Firm Planned Orders

**Definition**

A Firm Planned Order (FPO) is a planned order that a planner has manually "locked" — fixing its quantity, timing, or both — so that the MRP system's normal recalculation logic will not automatically alter it, even if the underlying net requirements calculation would otherwise suggest a different quantity or timing. Unlike time fences, which apply broadly across a zone of the horizon for all items (or a class of items), a firm planned order is a **specific, individual override** applied by a planner to a single planned order.

**Mechanism**

When a planner firms a planned order:

- The system treats that specific order's quantity and/or date as fixed input, similar to how it treats a released, in-process order or a scheduled receipt.
- Net requirements calculations downstream of that order (both for the item itself in subsequent periods, and for its BOM-exploded components) use the firmed values rather than recalculating them from scratch.
- Subsequent MRP runs will not automatically move or resize a firm planned order in response to new demand or supply information — the planner must manually unfirm or adjust it if a change is genuinely warranted.

**Example**

Suppose a planned order for 200 units in Period 5 is firmed by a planner (perhaps because a supplier has already confirmed the order verbally, or because production capacity has already been reserved). If a subsequent MRP run — reflecting an updated forecast — would normally recalculate this order to 150 units, the firm planned order status prevents that automatic reduction. The order remains at 200 units in Period 5 until the planner explicitly reviews and modifies or unfirm's it.

### Time Fences vs. Firm Planned Orders — Comparative Analysis

| Aspect | Planning Time Fences | Firm Planned Orders |
| --- | --- | --- |
| Scope of control | Zone-based — applies broadly to a range of periods, typically for an item or item category | Order-specific — applies to one individual planned order at a time |
| Mechanism | Restricts the *degree of automatic system flexibility* within a defined time zone | Directly *locks* the quantity and/or timing of a specific order, overriding recalculation |
| Who initiates | System configuration (set by planners/administrators as a policy parameter) | Individual planner action, typically on a case-by-case basis |
| Typical use case | Structural protection against near-term plan instability across the board | Tactical response to a specific situation (confirmed supplier commitment, capacity already reserved, known upcoming change not yet reflected in raw MRP inputs) |
| Reversibility | Configuration-level; zones can be adjusted, but doing so affects all planned orders within the item's or category's horizon | Order-level; a specific firm planned order can be un-firmed individually without affecting other orders |

**Key Points**

- Time fences and firm planned orders are complementary, not competing, mechanisms — many MRP implementations use both simultaneously: time fences provide broad structural protection against near-term instability, while firm planned orders give planners a precise tool for handling specific exceptions or known upcoming situations not yet reflected in the system's raw data.
- A planned order can be both firmed *and* fall within a frozen or firm/slushy time fence zone — the two controls can reinforce each other, or a firm planned order might occasionally be placed *within* the otherwise-flexible zone if a planner has specific advance knowledge justifying an early lock.
- Both mechanisms exist specifically to counteract "MRP nervousness" — the tendency of frequent replanning (particularly under net change MRP) to produce disruptive shifts in near-term planned orders that are costly or infeasible to actually execute against.

### Time Fence and Firm Order Interaction Flow

```mermaid
flowchart TD
    A[MRP Run Recalculates Net Requirements] --> B{Is Planned Order Within Frozen Zone?}
    B -- Yes --> C[Block Automatic Change; Require Manual Planner Review]
    B -- No --> D{Is Planned Order Within Firm/Slushy Zone?}
    D -- Yes --> E[Flag Suggested Change for Planner Review Before Committing]
    D -- No --> F{Is Planned Order Marked as Firm Planned Order?}
    F -- Yes --> G[Retain Firmed Quantity and Timing Regardless of Recalculation]
    F -- No --> H[Allow Full Automatic Recalculation of Quantity and Timing]
    C --> I[Planner Manually Adjusts if Genuinely Warranted]
    E --> I
    G --> J[Downstream BOM Explosion Uses Firmed Values]
    H --> K[Downstream BOM Explosion Uses Recalculated Values]
    I --> J
```

### Advantages and Limitations

**Key Points**

Advantages:

- Directly mitigates MRP nervousness by preventing disruptive, last-minute changes to orders that are already committed, in process, or too close to execution to realistically accommodate a shift.
- Provides planners with graduated control — broad structural protection via time fences, plus precise tactical intervention via firm planned orders — rather than an all-or-nothing choice between full automation and full manual control.
- Supports better coordination with suppliers and production schedules, since near-term commitments are protected from silent, automatic revision that could catch external parties off guard.
- Firm planned orders allow planners to incorporate real-world knowledge (a verbal supplier commitment, a known upcoming change) that has not yet been formally entered into the system's demand or supply data.

Limitations:

- Time fences and firm planned orders both trade responsiveness for stability — a planned order protected within a frozen zone or firmed by a planner will not automatically reflect genuinely new, valid information (a legitimate demand change, a corrected forecast) until a planner manually intervenes, which introduces a dependency on planner attention and judgment [Inference — this follows directly from the mechanical purpose of both controls, which is specifically to override automatic recalculation].
- Overuse of firm planned orders — firming too many orders too far in advance — can effectively defeat the adaptive benefit of MRP's dynamic recalculation, resulting in a plan that is more rigid and less responsive to actual conditions than intended [Unverified — the specific threshold at which firm planned order usage becomes counterproductive is a matter of planning discipline and organizational practice rather than a defined system limit].
- Time fence zone boundaries require careful calibration: fences set too far out from the current date unnecessarily restrict legitimate, beneficial plan adjustments; fences set too close to the current date fail to adequately protect near-term execution stability.
- Firm planned orders that are forgotten or not periodically reviewed can become stale — locking in a quantity or timing that is no longer appropriate — since the entire point of firming is to prevent the system from automatically flagging or correcting them.

### Practical Implementation Notes

- **ERP Configuration:** Time fence zone boundaries are typically configured at the item-master or planning-policy level (sometimes tied to an item's cumulative lead time or replenishment lead time), while firm planned order status is typically a flag or attribute set directly on an individual planned order record within the MRP output.
- **Governance of Firm Planned Order Usage:** Because excessive or stale firm planned orders can undermine planning agility, some organizations establish review cadences (e.g., a regular planner review of all currently firmed orders) to ensure firm status remains justified and is released once no longer needed.
- **Alignment with Lead Time Structure:** Time fence zones are often set in relation to an item's own lead time or the cumulative lead time of its BOM structure (see Planning Horizon and Time Bucket Selection) — for example, a frozen zone commonly extends at least through the item's own manufacturing or procurement lead time, reflecting the period during which an order is realistically already committed to execution.
- **Interaction with Net Change MRP:** Time fences and firm planned orders are particularly important complements to net change MRP (see Regenerative vs Net Change MRP), since net change processing's frequent, incremental updates are a common driver of the near-term instability these controls are designed to prevent.

### Related Topics

- Regenerative vs Net Change MRP
- Planning Horizon and Time Bucket Selection
- Lot Sizing Effects on Lower Level Demand
- Safety Stock vs Safety Lead Time
- MRP System Nervousness and Root Causes
- Master Production Schedule (MPS) Stability and Time Fences
- Rolling Horizon Planning and Re-Planning Cadence
- Pegging and Where-Used Analysis in MRP