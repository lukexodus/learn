## Projected On Hand Inventory Calculation

### Definition and Purpose

Projected On Hand (POH) inventory — also referred to as Projected Available Balance (PAB) — is a period-by-period calculation within the Master Production Schedule (and equivalently within MRP time-phased records) that forecasts the expected inventory position of an item at the end of each future time bucket, given known supply (on-hand inventory, scheduled receipts, and the MPS/planned orders) and known or forecast demand. It is the central mechanical output of the master scheduling worksheet, and it is the value that directly determines when and how much new supply (a new MPS quantity or planned order) must be generated to avoid a shortage.

### Core Formula

The standard period-by-period Projected On Hand calculation is:

$$POH_t = POH_{t-1} + S_t - D_t$$

where:

- $POH_t$ = Projected On Hand at the end of period $t$
- $POH_{t-1}$ = Projected On Hand at the end of the prior period (or beginning on-hand inventory for the first period)
- $S_t$ = Total supply available in period $t$ (scheduled receipts + MPS quantity, if any)
- $D_t$ = Total demand in period $t$ (the greater of forecast or actual customer orders, depending on the consumption logic in use, or their sum, depending on company policy)

**Key Points**

- The calculation is performed **sequentially, period by period**, since each period's ending balance becomes the next period's starting balance — an error or manual override in an early period propagates through every subsequent period until corrected.
- $D_t$ in master scheduling is typically **not** simply the forecast; it reflects the **forecast consumption logic** — commonly the greater of the remaining unconsumed forecast or actual customer orders within the period, to avoid double-counting demand that is both forecast and already ordered.
- When $POH_t$ would fall below zero (or below a defined safety stock threshold), this signals the need for the master scheduler (or the system, in automated environments) to generate or move up an MPS quantity in that period or an earlier one, respecting lead time.

### Two Variants: With and Without the MPS in the Calculation

Master scheduling distinguishes two related but distinct rows in the standard MPS worksheet:

**1. Projected Available Balance (Before considering a new MPS decision)**

Used to identify *whether* a new MPS quantity is needed in a given period:

$$PAB_t = PAB_{t-1} + SR_t - D_t$$

where $SR_t$ is only the *already scheduled receipts* (open production/purchase orders), excluding any new, not-yet-decided MPS quantity.

**2. Projected On Hand (After incorporating the MPS decision)**

The final balance once the master scheduler's MPS quantity decision is included:

$$POH_t = POH_{t-1} + SR_t + MPS_t - D_t$$

where $MPS_t$ is the master-scheduled production quantity due to complete in period $t$.

```mermaid
flowchart TD
    A[Beginning On-Hand Inventory] --> B[Period 1: Add Scheduled Receipts]
    B --> C[Period 1: Subtract Demand]
    C --> D{PAB below safety stock or zero?}
    D -->|Yes| E[Generate/Confirm MPS Quantity in this period]
    D -->|No| F[No new MPS needed this period]
    E --> G[Recalculate POH including MPS quantity]
    F --> G
    G --> H[Carry POH forward as next period starting balance]
    H --> B
```

### Worked Example

Assume an item with a beginning on-hand inventory of 150 units, a lot-for-lot MPS policy, no scheduled receipts, and the following forecast/order demand by week. Assume forecast consumption uses "greater of forecast or actual orders" logic per period.

|  | Week 1 | Week 2 | Week 3 | Week 4 |
| --- | --- | --- | --- | --- |
| Forecast | 200 | 200 | 200 | 200 |
| Customer Orders | 230 | 150 | 60 | 20 |
| Demand ($D_t$, greater of) | 230 | 200 | 200 | 200 |
| Scheduled Receipts | 0 | 0 | 0 | 0 |
| **PAB (before new MPS)** | -80 | -280 | -480 | -680 |
| MPS Quantity | 230 | 200 | 200 | 200 |
| **POH (after MPS)** | 150 | 150 | 150 | 150 |

**Step-by-step for Week 1:**

$$PAB_1 = 150 + 0 - 230 = -80$$

Since $PAB_1$ is negative, a new MPS quantity is required in Week 1. Using a lot-for-lot policy (order exactly what's needed to bring the balance back to the target, here 150 for illustration):

$$MPS_1 = 230$$



$$POH_1 = 150 + 0 + 230 - 230 = 150$$

This pattern repeats each week: whenever PAB would dip below the target level, an MPS quantity equal to the shortfall (plus any target/safety stock) is generated.

### Impact of Lot Sizing Policy on the Calculation

**Key Points**

- **Lot-for-lot (L4L)**: The MPS quantity exactly matches the net requirement each period, as shown above, minimizing inventory but maximizing the number of discrete production/setup events.
- **Fixed Order Quantity (FOQ)**: The MPS quantity is a fixed batch size whenever a new order is triggered, which can cause the POH balance to build well above zero in some periods (since the fixed lot may exceed the immediate period's net requirement).
- **Periodic Order Quantity (POQ)**: Aggregates net requirements over a fixed number of future periods into a single order, smoothing the POH trajectory across that window but concentrating supply into fewer, larger MPS quantities.
- Lot sizing policy directly shapes the *pattern* of the projected on-hand curve even though the underlying demand is unchanged — a common point of confusion when comparing schedules across items with different lot sizing rules. [Inference: the "correct" lot sizing policy is context-dependent, balancing setup/ordering cost against holding cost, and is addressed in dedicated lot sizing methodology topics]

### Relationship to Available-to-Promise

**Key Points**

- Projected On Hand and Available-to-Promise (ATP) are related but answer different questions: POH indicates whether there is enough *total* supply to meet forecast and order demand over time, while ATP indicates how much of a specific period's *MPS quantity* remains uncommitted for new customer order promising.
- A period can show a healthy positive POH while still having zero ATP, if the projected balance is fully consumed by cumulative forecast and existing orders — this distinction is a frequent source of confusion for schedulers new to master scheduling mechanics.

### Common Pitfalls

- **Confusing PAB (pre-MPS) with POH (post-MPS)**: Treating the pre-MPS-decision balance as if it already reflects planned replenishment can mask an urgent shortage that a scheduler believes is already covered.
- **Incorrect demand consumption logic**: Using raw forecast without considering actual customer orders (or vice versa) can produce a POH calculation that is disconnected from real demand, especially in periods where orders significantly exceed or lag forecast.
- **Ignoring safety stock in the trigger threshold**: Only triggering replenishment when POH would go strictly negative, rather than when it would fall below an intended safety stock level, erodes the buffer meant to protect against demand or supply variability.
- **Manual overrides breaking sequential integrity**: Because each period's calculation depends on the prior period's ending balance, manually overriding a single period's POH without correspondingly adjusting the compounding effect on all subsequent periods introduces silent errors throughout the remainder of the schedule.

**Conclusion**

The Projected On Hand calculation is the mechanical core of master scheduling: a simple period-by-period balance equation that, applied consistently and combined with correct demand consumption logic and lot sizing policy, determines exactly when and how much new production must be scheduled to maintain inventory availability without triggering unnecessary excess.

### Related Topics

- Purpose and Role of the Master Production Schedule
- Available-to-Promise (ATP) Calculation Methods
- Forecast Consumption Logic and Order Promising
- Lot Sizing Techniques: Lot-for-Lot, FOQ, and POQ
- Safety Stock and Safety Time in Master Scheduling
- Time Fences and Planning Horizons in Master Scheduling