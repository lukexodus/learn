## Throughput and Capacity Cost Analysis

### Overview

Throughput and Capacity Cost Analysis evaluates the relationship between a manufacturing system's production output rate and the cost structure required to sustain it. Where Overall Equipment Effectiveness (OEE) measures how effectively a single asset converts available time into good output, this analysis operates at the system level — examining how capacity is allocated, constrained, and costed across a production line or facility, and how throughput decisions interact with Total Cost of Ownership (TCO) for the equipment that constitutes that capacity.

### Throughput vs. Capacity Definitions

**Key Points**

- **Capacity**: the maximum sustainable output rate a system can achieve under defined conditions (staffing, shift pattern, equipment configuration).
- **Throughput**: the actual rate of output achieved, which is capacity net of losses (equivalent in concept to OEE-adjusted output at the system level).
- **Theoretical Capacity**: output rate at ideal cycle time with zero losses — the ceiling used as the denominator in utilization and OEE calculations.
- **Rated/Demonstrated Capacity**: the output rate the system has empirically proven capable of sustaining, typically lower than theoretical capacity and used for more conservative planning.
- **Effective Capacity**: rated capacity adjusted for planned downtime, maintenance windows, and product mix changeovers.

### The Theory of Constraints and Bottleneck Costing

A production line's throughput is governed by its slowest constraining resource — the bottleneck — regardless of how much excess capacity exists elsewhere in the line. This is the central principle of the Theory of Constraints (TOC), and it has direct cost implications: an hour of lost capacity at the bottleneck costs the entire system's throughput for that hour, while an hour lost at a non-bottleneck station typically costs nothing if sufficient buffer capacity exists downstream or upstream.

$$Cost\ of\ Bottleneck\ Downtime = Downtime_{hours} \times Throughput_{rate} \times Contribution\ Margin_{unit}$$

This differs fundamentally from costing downtime at a non-bottleneck resource using its own burdened hourly rate, since the non-bottleneck resource's lost time does not necessarily reduce system-level output.

```mermaid
flowchart LR
    A[Station 1: 120 units/hr] --> B[Station 2: 85 units/hr - BOTTLENECK]
    B --> C[Station 3: 140 units/hr]
    C --> D[Station 4: 110 units/hr]
    B -.->|Constrains entire line to 85 units/hr| E[System Throughput]
```

**Example**

A four-station line has individual station capacities of 120, 85, 140, and 110 units/hour. Station 2 is the bottleneck at 85 units/hour, so system throughput is capped at 85 units/hour regardless of the higher capacity available elsewhere. One hour of unplanned downtime at Station 2, with a contribution margin of $4.50/unit, costs:

$$85 \times 4.50 = \$382.50\ \text{in lost throughput value for that hour}$$

The same one-hour downtime event at Station 1, 3, or 4 — assuming adequate buffer inventory between stations — may cost little or nothing in throughput terms, since those stations have slack capacity relative to the bottleneck.

### Capacity Cost Allocation Models

#### Fixed Capacity Cost per Unit

$$C_{capacity/unit} = \frac{Fixed\ Cost_{period}}{Units\ Produced_{period}}$$

This is the simplest allocation, but it obscures the effect of utilization rate: at low output volume, fixed capacity cost per unit rises sharply, which is the same dynamic captured in the Idle Capacity Cost concept from Machine and Equipment Ownership Costs.

#### Marginal Cost of Additional Capacity

When evaluating whether to add capacity (a new line, shift, or machine) versus operating existing capacity more intensively, the relevant comparison is marginal cost per additional unit of throughput against the marginal revenue or contribution margin it enables:

$$\Delta Profit = (Price - Variable\ Cost) \times \Delta Units - \Delta Fixed\ Cost$$

**Example**

Adding a third shift to an existing line requires no new capital equipment but adds $18,000/month in shift premium and staffing cost, while enabling 6,000 additional units/month at a $5.20 contribution margin per unit:

$$\Delta Profit = (5.20 \times 6{,}000) - 18{,}000 = 31{,}200 - 18{,}000 = \$13{,}200/\text{month}$$

Compare this against the alternative of adding a parallel machine (new capital investment, evaluated via standard Capital Equipment Selection Analysis and annualized ownership cost) to determine which capacity-expansion path has the more favorable return.

### Capacity Utilization and Cost Curves

$$Utilization\ Rate = \frac{Actual\ Output}{Rated\ or\ Effective\ Capacity}$$

Average total cost per unit typically follows a declining curve as utilization increases from zero toward rated capacity, since fixed costs spread across a growing output base, then may rise again as utilization approaches theoretical capacity due to overtime premiums, expedited maintenance, and increased defect rates from running equipment at its limits.

[Inference] This U-shaped or asymmetric cost curve implies that a facility's lowest-cost operating point is often below 100% utilization, though the exact optimal utilization percentage is specific to each system's cost structure, maintenance sensitivity, and labor cost profile at high-utilization conditions such as overtime.

### Buffer Sizing and Capacity Cost Trade-offs

Buffer inventory (work-in-process held between stations) protects bottleneck throughput from upstream variability but carries its own holding cost, creating a direct trade-off:

$$Total\ Buffer\ Cost = (Holding\ Cost_{unit} \times Buffer\ Size) + Expected\ Bottleneck\ Starvation\ Cost$$

Increasing buffer size reduces the risk and cost of bottleneck starvation (idle time at the constraint due to upstream shortfall) but increases carrying cost; this mirrors the batch-size trade-off addressed by the Economic Order Quantity model in Tooling, Fixtures, and Setup Costs, applied here to inter-station buffering rather than setup/holding cost.

### Capacity Planning Decision Flow

```mermaid
flowchart TD
    A[Forecast Demand] --> B[Identify Current Bottleneck via Line Balance Analysis]
    B --> C{Bottleneck Capacity vs Forecast Demand}
    C -->|Sufficient| D[Optimize Utilization of Existing Capacity]
    C -->|Insufficient| E[Evaluate Capacity Expansion Options]
    E --> F[Additional Shift]
    E --> G[Debottleneck Existing Line]
    E --> H[New Capital Equipment]
    F --> I[Compare Marginal Cost vs Contribution Margin]
    G --> I
    H --> I
    I --> J[Select Option with Best Risk-Adjusted Return]
    J --> K[Re-Identify New System Bottleneck]
    K --> B
```

### Throughput Cost in TCO and Selection Context

**Key Points**

- In Capital Equipment Selection Analysis, an alternative's rated throughput should be evaluated in the context of whether it addresses the system bottleneck; adding capacity at a non-bottleneck station yields little or no system-level throughput gain despite the capital expenditure.
- In Automation and Robotics Economics, automating a non-bottleneck process can improve local OEE without materially improving system throughput or financial return, making bottleneck identification a prerequisite step before automation investment prioritization.
- Debottlenecking (small, targeted investments to raise a bottleneck's capacity) frequently offers a lower-cost path to increased throughput than large-scale new equipment purchases, and should typically be evaluated as an alternative within the same capital decision process.

### Common Pitfalls

**Key Points**

- Costing downtime uniformly across all stations using a flat burdened machine rate, rather than distinguishing bottleneck downtime (system-throughput-costing) from non-bottleneck downtime (largely absorbed by buffer capacity).
- Investing capital in capacity expansion at a non-bottleneck resource, which increases fixed cost without increasing system throughput.
- Sizing buffers based on average variability rather than the variability distribution's tail risk, understating the probability and cost of bottleneck starvation events.
- Treating utilization maximization as an unconditional goal, ignoring the point at which further utilization increases begin raising per-unit cost through overtime, expedited maintenance, or quality degradation.

**Related Topics**

- Overall Equipment Effectiveness and Cost Impact
- Capital Equipment Selection Analysis
- Machine and Equipment Ownership Costs
- Automation and Robotics Economics
- Theory of Constraints and Bottleneck Management
- Economic Order Quantity (EOQ) and Buffer Inventory Sizing
- Make-or-Buy Analysis Framework