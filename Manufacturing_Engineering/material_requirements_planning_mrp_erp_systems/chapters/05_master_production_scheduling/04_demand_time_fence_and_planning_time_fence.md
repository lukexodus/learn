## Demand Time Fence and Planning Time Fence

### Definition and Purpose

Time fences are defined points along the master scheduling horizon that establish rules for how and whether the Master Production Schedule can be changed, and how demand is treated within different zones of the schedule. They exist to balance two competing needs: the stability required for Purchasing and Production to execute reliably against committed plans, and the flexibility required to respond to genuine changes in customer demand. Without time fences, an MPS is either too rigid (ignoring legitimate new information) or too volatile (creating "nervousness" that disrupts execution) — time fences formalize where on that spectrum different parts of the horizon should sit.

The two most fundamental time fences are the **Demand Time Fence (DTF)** and the **Planning Time Fence (PTF)**, which together divide the master scheduling horizon into three distinct zones.

### The Three Zones of the Master Scheduling Horizon

```mermaid
flowchart LR
    A[Today] --> B[Zone 1: Firm/Frozen<br/>Inside Demand Time Fence]
    B --> C[Zone 2: Trading/Slushy<br/>Between DTF and PTF]
    C --> D[Zone 3: Liquid/Flexible<br/>Beyond Planning Time Fence]
```

**Key Points**

- **Zone 1 (Frozen/Firm Zone)**: Inside the Demand Time Fence. The MPS is effectively locked; only actual customer orders drive demand (forecast is ignored/fully consumed), and changes require executive-level exception approval due to the high cost of disruption this close to execution.
- **Zone 2 (Trading/Slushy Zone)**: Between the Demand Time Fence and the Planning Time Fence. Both forecast and actual orders are considered (via consumption logic), and changes to the MPS are permitted but require review by the master scheduler, since materials and capacity may already be partially committed.
- **Zone 3 (Liquid/Flexible Zone)**: Beyond the Planning Time Fence. The MPS is driven primarily by forecast and can be changed relatively freely by the planning system's normal logic (e.g., automatic MRP/MPS regeneration) without special approval, since little or no material/capacity commitment has yet been made.

### Demand Time Fence (DTF)

**Key Points**

- The Demand Time Fence marks the point inside which the system stops considering the sales forecast and relies solely on actual customer orders (or firm demand) to drive the schedule — the forecast within this zone is considered "consumed" or irrelevant, since real orders are assumed to have superseded it.
- The DTF is typically set based on the **cumulative lead time** for the item — the time required to acquire materials and produce the item from scratch — since inside this window, there generally isn't enough time to react to a forecast that hasn't yet materialized as a real order.
- Within the DTF, the MPS is considered **firm/frozen**: changes are strongly discouraged and typically require formal exception handling, since components and capacity are often already committed or in production.
- The DTF directly affects **Available-to-Promise** calculations: inside this zone, ATP is typically calculated against actual orders only (since forecast is no longer a relevant supply claim), often using a **discrete/period-by-period ATP** rather than a **cumulative ATP** to avoid overstating availability.

### Planning Time Fence (PTF)

**Key Points**

- The Planning Time Fence marks the point beyond which the master scheduling system (or master scheduler) has full freedom to change the MPS quantity and timing in response to new forecast information, without requiring special approval.
- The PTF is typically set further out than the DTF, often aligned to the **longest cumulative lead time** across the item's full product structure (including the longest-lead-time purchased component), since this represents the point beyond which no material commitments have yet been triggered.
- Between the DTF and PTF (Zone 2), changes are possible but are flagged for **master scheduler review** — this "trading zone" is where the scheduler exercises judgment, weighing the cost of disruption (already-committed materials) against the value of responding to updated demand information.
- Beyond the PTF, automatic system-generated MPS changes (from standard MRP/MPS regeneration logic) are generally allowed to flow through without manual intervention, since the flexible zone assumes low disruption cost.

### Time Fence Placement Logic

```mermaid
flowchart TD
    A[Item Cumulative Lead Time] -->|Typically sets| B[Demand Time Fence]
    C[Longest Component Lead Time in BOM] -->|Typically sets| D[Planning Time Fence]
    B --> E[Zone 1: Frozen - orders only, no forecast]
    B --> F[Zone 2: Trading - forecast and orders, scheduler review]
    D --> F
    D --> G[Zone 3: Liquid - forecast-driven, system auto-changes allowed]
```

**Example** — Time fence placement for an item with a 2-week final assembly lead time and an 8-week longest purchased-component lead time:

| Time Fence | Typical Basis | Example Placement |
| --- | --- | --- |
| Demand Time Fence | Final assembly / short-term cumulative lead time | Week 2 |
| Planning Time Fence | Longest component/material lead time | Week 8 |

| Week | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Zone | Frozen | Frozen | Trading | Trading | Trading | Trading | Trading | Trading | Liquid | Liquid |
| Demand Driver | Orders only | Orders only | Orders + Forecast | Orders + Forecast | Orders + Forecast | Orders + Forecast | Orders + Forecast | Orders + Forecast | Forecast | Forecast |
| Change Authority | Executive exception only | Executive exception only | Scheduler review | Scheduler review | Scheduler review | Scheduler review | Scheduler review | Scheduler review | System automatic | System automatic |

### Rationale: Why Time Fences Exist

**Key Points**

- **Nervousness control**: Without a frozen zone, minor forecast fluctuations near the execution horizon would trigger frequent MPS regeneration, cascading disruptive changes through MRP to already-placed supplier orders and in-process production — a core manifestation of system nervousness.
- **Cost-of-change asymmetry**: The cost of changing a schedule increases sharply the closer the change is to the execution date (materials already purchased, production already started, capacity already committed) — time fences encode this asymmetry directly into the planning system's change rules.
- **Balancing responsiveness and stability**: The trading zone exists specifically because a purely frozen-or-liquid binary would either be too rigid (missing real demand shifts) or too chaotic (constant regeneration) — the middle zone allows human judgment to weigh both factors on a case-by-case basis.
- **Alignment with commitment reality**: Because the fences are typically anchored to cumulative and component lead times, they reflect the actual point at which resources have been genuinely committed, rather than an arbitrary calendar cutoff.

### Exception Handling Within the Frozen Zone

**Key Points**

- Legitimate business needs (a major new customer order, a critical quality issue requiring a schedule change, an urgent capacity failure) sometimes require breaching the Demand Time Fence despite its general "frozen" rule.
- Mature master scheduling processes define a formal **exception approval process** (often requiring sign-off from the master scheduler, plant manager, or in significant cases, the S&OP/IBP executive sponsor) rather than allowing ad hoc frozen-zone changes at the working level.
- Frequent breaches of the Demand Time Fence are a diagnostic signal of either poor forecast quality (forecasts consistently wrong close to execution) or poor discipline in respecting the planning process, and should be investigated via the S&OP metrics/process health review rather than simply accommodated repeatedly. [Inference: the appropriate threshold for what constitutes "frequent" breaches sufficient to warrant investigation is context- and industry-dependent]

### Common Pitfalls

- **Setting time fences arbitrarily rather than by lead time**: Time fences not grounded in actual cumulative and component lead times either freeze the schedule longer than necessary (sacrificing responsiveness) or leave it too flexible (reintroducing the disruption the fences are meant to prevent).
- **Ignoring the trading zone's review requirement**: Allowing changes within Zone 2 to pass through automatically, without scheduler review, defeats the purpose of having a distinct trading zone rather than simply extending the liquid zone inward.
- **Uniform time fences across dissimilar items**: Applying a single company-wide time fence setting without accounting for items with substantially different lead times can freeze fast-moving items unnecessarily or leave long-lead-time items dangerously flexible too close to execution.
- **Not revisiting time fence settings as lead times change**: Supplier lead time changes, process improvements, or new sourcing arrangements that shorten or lengthen cumulative lead time should trigger a corresponding review of time fence placement, which is often neglected once initially configured.

**Conclusion**

The Demand Time Fence and Planning Time Fence together create a structured, lead-time-grounded framework for managing the trade-off between schedule stability and demand responsiveness — protecting near-term execution from disruptive nervousness while still allowing the schedule to adapt to genuine new information as the horizon extends beyond actual resource commitment points.

### Related Topics

- Purpose and Role of the Master Production Schedule
- Projected On Hand Inventory Calculation
- Available-to-Promise (ATP) Calculation Methods
- System Nervousness and Schedule Stability Techniques
- Cumulative Lead Time and Product Structure Analysis
- Forecast Consumption Logic and Order Promising