## Resource and Rough Capacity Requirements at the Aggregate Level

### Definition and Purpose

Rough Capacity Requirements Planning at the aggregate level is the process of validating whether an aggregate demand or production plan (expressed at the product family level) is feasible against key resources, without the detailed, item-by-item calculations performed later at the MPS/MRP level. It is the aggregate-level counterpart to Rough-Cut Capacity Planning (RCCP), applied during S&OP/IBP to test the volumetric plan for gross feasibility before it is approved and disaggregated.

The purpose is to catch capacity infeasibility early — at a stage where corrective options (overtime, subcontracting, shift changes, capital investment, demand shaping) are still cheap and flexible — rather than discovering a bottleneck at the MPS or shop-floor level, where lead times for corrective action have already collapsed.

### Position in the Planning Hierarchy

```mermaid
flowchart TD
    A[Aggregate Production Plan by Family] --> B[Resource/Rough Capacity Check]
    B -->|Feasible| C[Approved SOP Plan]
    B -->|Infeasible| D[Rebalance: Demand or Supply Adjustment]
    D --> A
    C --> E[Disaggregation to SKU Level]
    E --> F[Master Production Schedule]
    F --> G[Detailed CRP at Work Center Level]
```

Aggregate-level capacity checks use **critical resources** only (bottlenecks, key labor pools, key equipment, or aggregate facility throughput) — not the full routing/work-center detail used in Capacity Requirements Planning (CRP) at the MRP level. This is the defining distinction: RCCP/aggregate capacity checks a handful of critical resources; CRP checks every work center against every open and planned order.

### Key Concepts

**Key Points**

- **Resource Profile / Bill of Resources**: A simplified list of critical resources and the time required per unit of the product family (analogous to a Bill of Materials, but for capacity rather than materials).
- **Critical/Bottleneck Resources**: Only resources likely to constrain the plan are modeled (per the Theory of Constraints principle that only the bottleneck determines system throughput); non-critical resources are typically assumed to have adequate capacity.
- **Time Fence Alignment**: Rough capacity checks are typically performed over the same rolling horizon as the S&OP plan (often 3–18 months), using time buckets of weeks or months, which is coarser than the daily/shift-level buckets used in detailed CRP.
- **Load vs. Capacity**: The core comparison is planned load (demand converted into required resource-hours) against available capacity (rated capacity adjusted for planned efficiency, utilization, and shrinkage).

### Aggregate Capacity Calculation Methodology

**Step 1 — Convert aggregate volume to required resource hours**

$$H_{required} = \sum_{i=1}^{n} V_i \times t_i$$

where $V_i$ is the planned volume of family $i$ in the period and $t_i$ is the standard time (hours) per unit of family $i$ on the resource being checked.

**Step 2 — Determine available capacity**

$$H_{available} = N_{units} \times H_{shift} \times N_{shifts} \times U \times E$$

where $N_{units}$ is the number of resource units (machines, lines, or workers), $H_{shift}$ is hours per shift, $N_{shifts}$ is shifts per period, $U$ is utilization factor, and $E$ is efficiency factor.

**Step 3 — Compute the capacity gap**

$$Gap = H_{available} - H_{required}$$

A negative gap indicates an infeasible plan requiring rebalancing.

**Example**

| Resource | Family A Load (hrs) | Family B Load (hrs) | Total Required | Available Capacity | Gap |
| --- | --- | --- | --- | --- | --- |
| Extrusion Line 1 | 1,800 | 900 | 2,700 | 2,400 | -300 |
| Assembly Cell | 1,200 | 1,500 | 2,700 | 3,000 | +300 |
| Packaging | 800 | 700 | 1,500 | 1,600 | +100 |

In this example, Extrusion Line 1 is the constraining resource with a 300-hour shortfall, while Assembly Cell and Packaging have slack. The 300-hour gap must be resolved (overtime, outsourcing part of Family A production, or shifting the demand timing) before the plan can be approved in the Pre-SOP or Executive S&OP meeting.

### Resolution Options When a Gap Exists

**Key Points**

- **Supply-side levers**: overtime, additional shifts, temporary labor, subcontracting/outsourcing, alternate routings, capital investment (longer lead time, considered only for sustained gaps).
- **Demand-side levers**: order promising adjustments, demand shaping via pricing/promotions, deliberate backlog acceptance, or negotiated delivery date changes with key customers.
- **Inventory-side levers**: building inventory ahead of a known future peak (level production strategy) versus chasing demand exactly (chase strategy) — a classic aggregate planning trade-off.
- Selection among these levers involves cost trade-offs formally evaluated in aggregate planning models (e.g., linear programming formulations minimizing total cost of production, overtime, inventory holding, and backorder penalties across the planning horizon).

### Aggregate Planning Strategies (Context for Capacity Decisions)

| Strategy | Description | Capacity Implication |
| --- | --- | --- |
| Level Strategy | Constant production rate; inventory absorbs demand variability | Stable resource requirement; capacity sized to average demand |
| Chase Strategy | Production rate matches demand each period | Capacity/workforce must flex significantly (hire/layoff, overtime) |
| Hybrid Strategy | Combination, often with limited overtime and modest inventory buffer | Moderate capacity flexing; most commonly used in practice |

[Inference: the optimal strategy choice depends on the relative cost structure of holding inventory versus adjusting workforce/capacity, which varies significantly by industry — labor-intensive service-adjacent operations tend toward chase, capital-intensive continuous-process industries tend toward level.]

### ERP/APS System Support

**Key Points**

- SAP IBP for Supply Chain and SAP APO both support **Resource-Based RCCP** at the aggregate level using simplified "Bill of Resources" or "Rate-Based Planning" objects distinct from full CRP.
- Oracle Fusion Supply Planning provides **Rough-Cut Capacity Plans** as a checkpoint before detailed Supply Planning runs, using key resource definitions attached to planning bills.
- Kinaxis RapidResponse performs aggregate capacity checks dynamically within its concurrent planning engine, allowing simultaneous what-if analysis on demand, supply, and capacity together rather than sequential batch runs. [Inference: specific module names may differ across RapidResponse versions]
- Legacy/standalone MRP systems without a dedicated S&OP layer typically require aggregate capacity checks to be performed outside the system (spreadsheet or dedicated APS tool) using exported standard-hour data, since traditional MRP logic operates at the detailed order level only.

### Common Pitfalls

- **Modeling too many resources**: Including every work center in the aggregate check defeats the purpose — it should focus only on genuine bottlenecks; over-inclusion adds noise and slows the S&OP cycle without improving decision quality.
- **Stale standard times or resource profiles**: If per-unit resource consumption rates are not updated as processes or product mix change, the load calculation silently diverges from reality.
- **Ignoring changeover/setup time**: For resources with significant changeover time between product variants, ignoring setup time in the aggregate calculation can understate required capacity, especially as SKU proliferation increases changeover frequency.
- **Treating rough-cut as sufficient for execution**: A feasible aggregate/rough-cut result does not guarantee feasibility at the detailed CRP/work-center level after disaggregation; it only confirms gross feasibility of the plan's overall magnitude.

### Related Topics

- Rough-Cut Capacity Planning (RCCP) at the MPS Level
- Capacity Requirements Planning (CRP) at the Detailed/MRP Level
- Bill of Resources and Planning Bills
- Theory of Constraints and Bottleneck Management
- Level, Chase, and Hybrid Aggregate Planning Strategies
- Product Family Definition and Aggregation
- Monthly S&OP Cycle: Data, Demand, Supply, Pre-Meeting, and Executive Meeting