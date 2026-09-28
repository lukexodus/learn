## Capacity Leveling and Smoothing

### Definition and Purpose

**Key Points**

- Capacity leveling (also called load leveling or capacity smoothing) is the process of adjusting planned order timing, resource assignment, or workload distribution so that required capacity across periods approximates available capacity, avoiding sharp peaks and troughs.
- Unlike bottleneck elevation (adding capacity) or SMED (reducing setup time), leveling primarily redistributes existing demand across time and/or resources rather than changing the resource's fundamental capacity.
- Leveling operates within the CRP (Capacity Requirements Planning) feedback loop: MRP generates planned order releases based on infinite capacity assumptions, CRP reveals period-by-period overloads/underloads, and leveling techniques adjust the plan to smooth the resulting load profile.

### Distinction from Related Concepts

| Concept | Primary Lever | Time Horizon |
| --- | --- | --- |
| Capacity Leveling/Smoothing | Redistribute load across periods/resources | Tactical (weeks/months) |
| Bottleneck Management (TOC) | Elevate or exploit a specific constraint | Tactical/strategic |
| SMED | Reduce setup time to increase effective capacity | Operational |
| Heijunka (production leveling) | Level product *mix and volume* at the scheduling level, typically in JIT/lean contexts | Operational/daily |

[Inference] Heijunka is frequently treated as a specialized, lean-manufacturing variant of capacity leveling focused on daily mix/volume sequencing rather than the broader MRP-period leveling discussed here, though the terms overlap significantly in practitioner usage.

### Sources of Load Imbalance

- **Lumpy demand**: MRP's lot-for-lot or discrete order policies can concentrate required capacity into specific periods, especially for low-volume, high-mix items.
- **Lead time offsetting artifacts**: Planned order due dates offset backward from independent demand dates can cluster unrelated orders into the same period purely by coincidence of the offsetting math.
- **Batch/lot-sizing policies**: Large fixed order quantities create infrequent but large capacity spikes rather than steady, smaller draws.
- **Order due-date clustering**: Customer-requested dates naturally cluster around common business dates (month-end, quarter-end), creating demand spikes independent of production logic.

### Leveling Techniques

#### 1. Order/Operation Shifting Within Slack

If a planned order has slack (its required date is earlier than its actual need date, e.g., due to safety lead time buffers), CRP-identified overloads can be resolved by shifting the operation earlier or later within that slack window without violating the master schedule.

#### 2. Alternate Routing / Resource Reassignment

Route a portion of the overloaded work center's load to an alternate, underutilized work center or machine capable of the same operation, even if less efficient — trading unit cost for schedule feasibility.

#### 3. Overtime and Shift Adjustment

Temporarily increase available capacity in peak periods (overtime, added shifts, temporary labor) rather than shifting the work itself — a capacity-side rather than load-side lever.

#### 4. Lot-Splitting

Split a large planned order into smaller sub-lots that can be processed across multiple periods or in parallel on multiple resources, smoothing what would otherwise be a single large capacity spike.

#### 5. Demand-Side Leveling

Negotiate customer due dates, apply order promising (ATP/CTP — Available-to-Promise/Capable-to-Promise) logic during order entry to steer new orders into underloaded periods, or use pricing/incentives to shift discretionary demand.

```mermaid
flowchart TD
    A[MRP Planned Orders - Infinite Capacity Assumption] --> B[CRP: Required vs Available Capacity by Period]
    B --> C{Overload Detected?}
    C -->|Yes| D[Apply Leveling Technique]
    D --> D1[Shift Within Slack]
    D --> D2[Alternate Routing]
    D --> D3[Lot-Splitting]
    D --> D4[Overtime/Shift Adjustment]
    D --> D5[Demand-Side ATP/CTP Steering]
    D1 --> E[Revised Load Profile]
    D2 --> E
    D3 --> E
    D4 --> E
    D5 --> E
    C -->|No| E
    E --> F[Re-run CRP to Validate]
```

### Quantitative Example

**Example**

A work center has available capacity of 100 hours/week. The unleveled CRP load profile from MRP planned orders:

| Week | Required Hours | Available Hours | Variance |
| --- | --- | --- | --- |
| 1 | 60 | 100 | -40 (under) |
| 2 | 145 | 100 | +45 (over) |
| 3 | 55 | 100 | -45 (under) |
| 4 | 140 | 100 | +40 (over) |

Two of the Week 2 orders have safety lead time slack allowing them to run in Week 1, and one Week 4 order can shift to Week 3 without violating its need date:

| Week | Leveled Required Hours | Available Hours | Variance |
| --- | --- | --- | --- |
| 1 | 100 | 100 | 0 |
| 2 | 105 | 100 | +5 (minor overtime) |
| 3 | 95 | 100 | -5 |
| 4 | 100 | 100 | 0 |

The leveled profile requires only 5 hours of overtime in Week 2 versus the original 85 total hours of combined overload across Weeks 2 and 4, substantially improving schedule feasibility.

### ERP System Support

- **Finite scheduling/APS modules** often include automated leveling algorithms that iteratively shift operations within available slack to minimize peak overload, subject to precedence and material availability constraints.
- **What-if simulation**: ERP capacity planning workbenches typically allow planners to simulate the effect of a leveling action (a shift, a routing change) before committing it, re-running CRP against the hypothetical scenario.
- **Manual planner override**: Most ERP systems still rely on planner judgment for final leveling decisions, since fully automated leveling can violate soft constraints (customer priority, changeover sequencing efficiency) that the algorithm does not fully capture.

### Trade-offs and Limitations

- Leveling within slack has a hard ceiling: once all available slack windows are exhausted, further smoothing requires either capacity-side actions (overtime, elevation) or demand-side actions (due date renegotiation).
- Aggressive alternate routing to smooth load can increase unit cost or reduce quality consistency if the alternate resource is less capable or less experienced with the operation.
- Excessive lot-splitting to smooth load increases the number of setups, directly working against SMED-driven batch efficiency gains — the two techniques must be balanced jointly, not optimized independently.

### Related Topics

- Bottleneck Identification and Management
- Rough-Cut Capacity Planning (RCCP) vs. Capacity Requirements Planning (CRP)
- Heijunka and Production Leveling in Lean/JIT Systems
- Available-to-Promise (ATP) and Capable-to-Promise (CTP) Logic
- Finite vs. Infinite Capacity Scheduling
- Safety Lead Time and Order Slack Management