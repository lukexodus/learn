## Capacity Planning for In House Production

### Definition and Purpose

Capacity planning for in-house production is the analytical and operational process of determining the production resources — labor, equipment, facility space, and technology — required to meet forecasted demand when an organization has decided, via make-or-buy analysis, to produce a good or deliver a service internally rather than procure it externally. It translates a "make" decision into an executable resource plan, ensuring the organization can deliver the required volume, quality, and timing without either underutilizing costly assets or facing capacity shortfalls that force reactive outsourcing.

Within Total Cost of Ownership (TCO) analysis, capacity planning is the mechanism that determines whether the theoretical unit-cost advantage of insourcing (often the basis for the make decision) is actually realized in practice, since fixed capacity investments only achieve favorable unit economics at sufficient utilization.

### Relationship to the Make-or-Buy Decision

A make-or-buy decision is typically made using estimated volumes and cost assumptions. Capacity planning is the follow-on discipline that validates and operationalizes those assumptions:

$$TCO_{make} = C_{fixed} + (C_{variable} \times Volume)$$

Because $C_{fixed}$ (facility, equipment, base staffing) is largely sunk once committed, the realized unit cost is highly sensitive to actual utilization relative to planned capacity:

$$Unit Cost_{actual} = \frac{C_{fixed}}{Volume_{actual}} + C_{variable}$$

If actual volume falls materially short of the volume assumed in the make-or-buy business case, the per-unit cost advantage that justified insourcing can erode or invert — meaning capacity planning accuracy is directly linked to whether the make decision remains economically sound over time.

### The Capacity Planning Process

```mermaid
flowchart TD
    A[Demand Forecasting] --> B[Current Capacity Assessment]
    B --> C[Capacity Gap Analysis]
    C --> D[Capacity Strategy Selection]
    D --> E[Resource Acquisition Planning]
    E --> F[Capacity Modeling and Simulation]
    F --> G[Investment Business Case]
    G --> H[Implementation and Ramp-Up]
    H --> I[Monitoring and Adjustment]
    I --> C
```

#### 1. Demand Forecasting

Establishes the volume, timing, and variability of demand the in-house function must satisfy. Forecasts typically combine historical demand data, sales/business pipeline inputs, and seasonality patterns. Forecast uncertainty should be explicitly modeled (e.g., as a range or confidence interval) rather than treated as a single point estimate, since capacity decisions are asymmetric in risk — underbuilding causes service failures while overbuilding causes stranded fixed cost.

#### 2. Current Capacity Assessment

Quantifies existing available capacity across the relevant resource types:

$$Capacity_{available} = \sum (Units_{resource} \times Rate_{resource} \times Utilization_{target})$$

For labor-intensive processes, this is typically expressed in terms of available labor hours adjusted for planned absenteeism, training time, and non-productive activities. For equipment/facility-intensive processes, it is expressed in machine-hours or throughput capacity adjusted for planned maintenance downtime.

#### 3. Capacity Gap Analysis

Compares forecasted demand against available capacity across the planning horizon to identify shortfalls or surpluses:

$$Gap_t = Demand_t - Capacity_{available,t}$$

Gap analysis is typically performed at multiple time horizons — short-term (weeks/months, addressed via scheduling and overtime), medium-term (quarters, addressed via hiring or shift changes), and long-term (years, addressed via facility or major equipment investment).

#### 4. Capacity Strategy Selection

Three general strategies are commonly used to align capacity with demand:

| Strategy | Description | Trade-off |
| --- | --- | --- |
| Lead strategy | Build capacity ahead of demand | Higher fixed-cost risk if demand underdelivers; better service continuity |
| Lag strategy | Build capacity after demand is confirmed | Lower fixed-cost risk; risk of service shortfalls/lost business during ramp |
| Match strategy | Incrementally adjust capacity close to demand signals | Balances risk but requires highly responsive planning and flexible resources |

The choice interacts directly with the original make-or-buy rationale: if the make decision was justified partly by long-term cost control, a lag strategy that delays capacity investment may undermine the service-level assumptions in that business case.

#### 5. Resource Acquisition Planning

Determines how gaps will be closed: hiring and training staff, procuring or leasing equipment, adding shifts, cross-training existing staff, or expanding facility footprint. Lead times vary significantly by resource type (e.g., specialized equipment procurement may take months; hiring skilled labor may take weeks to months including training ramp-up), and these lead times must be sequenced against the demand forecast horizon.

#### 6. Capacity Modeling and Simulation

Quantitative modeling techniques commonly used include:

- **Deterministic capacity/load models**: Straightforward calculations of required resources against forecasted demand under fixed assumptions.
- **Queuing theory models**: Applied where variability in arrival rates and service times materially affects required capacity buffers (e.g., call centers, service operations).
- **Discrete-event simulation**: Used for complex production environments with multiple interacting constraints (e.g., multi-stage manufacturing lines), allowing "what-if" testing of capacity scenarios before committing capital.
- **Little's Law** (for flow-based systems): Relates work-in-process, throughput, and cycle time —

$$L = \lambda \times W$$

Where $L$ is the average number of units in the system, $\lambda$ is the throughput rate, and $W$ is the average time a unit spends in the system. This is commonly used to validate whether planned capacity supports target cycle times.

#### 7. Investment Business Case

For capacity requiring capital investment (equipment, facility expansion), a formal business case is typically developed, evaluating options against metrics such as payback period, net present value (NPV), and internal rate of return (IRR), and stress-tested against demand scenarios (base, upside, downside).

#### 8. Implementation and Ramp-Up

Execution of the capacity plan — hiring and training, equipment installation and commissioning, facility build-out — typically follows a ramp-up curve rather than achieving full productive capacity immediately, and this ramp period should be explicitly reflected in near-term capacity availability projections.

#### 9. Monitoring and Adjustment

Ongoing tracking of actual utilization against plan, feeding back into the gap analysis on a recurring cycle (commonly monthly or quarterly, aligned to sales and operations planning cycles).

### Key Capacity Metrics

| Metric | Formula/Definition | Purpose |
| --- | --- | --- |
| Utilization rate | $\frac{Actual Output}{Available Capacity}$ | Measures how fully capacity is being used |
| Overall Equipment Effectiveness (OEE) | $Availability \times Performance \times Quality$ | Composite equipment efficiency metric in manufacturing |
| Throughput | Units produced per unit time | Direct measure of production output rate |
| Cycle time | Time from start to completion of one unit | Indicates process speed and flow efficiency |
| Capacity cushion | $Capacity_{available} - Demand_{forecast}$ | Buffer available to absorb demand variability |

### Example

A company decides, based on TCO analysis, to insource a component currently purchased from an external supplier at $42/unit, projecting an internal cost of $31/unit at a planned annual volume of 200,000 units, justifying a $3.2M equipment and facility investment.

**Capacity planning validation**:

- Demand forecasting reveals more volume uncertainty than the original business case assumed: a realistic range of 140,000–220,000 units annually depending on a key customer contract renewal.
- Capacity gap analysis at 140,000 units (downside case) shows fixed costs are spread over fewer units:

$$Unit Cost_{140K} = \frac{\$1.8M_{fixed,annual}}{140,000} + \$18_{variable} = \$30.86$$



$$Unit Cost_{220K} = \frac{\$1.8M_{fixed,annual}}{220,000} + \$18_{variable} = \$26.18$$

- Even in the downside scenario, insourcing remains marginally favorable versus the $42/unit external price, but the cost advantage is significantly narrower than the base case assumed ($31 planned vs. $30.86 actual-downside vs. $26.18 actual-upside).
- A match strategy is selected: initial equipment sized for 150,000 units with a modular expansion path to 220,000 units, avoiding full upfront capital commitment to the upside scenario before the customer contract is confirmed.

This illustrates why capacity planning is not a one-time follow-on task but an integral validation step for the ongoing economic soundness of a make decision.

### Common Pitfalls

- **Treating the make-or-buy business case volume as fixed** rather than re-validating demand forecasts as capacity plans are developed, carrying forward optimistic assumptions uncritically.
- **Ignoring ramp-up curves**, assuming newly acquired capacity is immediately available at full productive rate.
- **Underestimating non-productive time** (maintenance, training, absenteeism) when calculating available capacity, resulting in overstated effective capacity.
- **Sizing capacity to average demand rather than peak or variable demand**, causing service failures during demand spikes even though average utilization appears reasonable.
- **Insufficient capacity flexibility**, committing entirely to a lead strategy with fixed, non-scalable equipment when demand uncertainty would favor a more modular, match-strategy approach.
- **Siloed planning between finance (business case) and operations (execution)**, resulting in capacity plans that do not reflect the same assumptions used to justify the original insourcing investment.

**Related Topics**

- Make-or-Buy Decision Frameworks and TCO Modeling
- Demand Forecasting Methods and Techniques
- Sales and Operations Planning (S&OP)
- Facility and Equipment Investment Business Cases
- Workforce Planning and Hiring Lead-Time Management
- Overall Equipment Effectiveness (OEE) and Manufacturing KPIs
- Queuing Theory and Discrete-Event Simulation in Operations