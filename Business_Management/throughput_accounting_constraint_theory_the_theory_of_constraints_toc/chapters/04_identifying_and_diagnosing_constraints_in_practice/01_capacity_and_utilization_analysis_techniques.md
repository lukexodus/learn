## Capacity and Utilization Analysis Techniques


### Conceptual Foundation

Capacity and utilization analysis techniques are the practical, data-driven methods used to identify a system's constraint by systematically measuring available capacity against required demand at every resource in the flow. While the Five Focusing Steps' Identify stage establishes *why* this analysis is necessary, this chapter addresses *how* it is actually conducted — the specific metrics, calculations, and data-collection practices that transform capacity-versus-demand comparison from a conceptual principle into an executable diagnostic procedure. Correct application of these techniques is what allows an organization to move beyond heuristic guesses ("it feels like the paint line is the bottleneck") to a defensible, quantitative constraint identification.

**Key Points**

- Capacity analysis measures what a resource is theoretically and practically able to produce in a given time period; utilization analysis measures how much of that capacity is actually consumed by real demand or actual output.
- The distinction between *theoretical capacity*, *effective (or demonstrated) capacity*, and *utilized capacity* is central to avoiding common misdiagnosis errors, since each captures a different, non-interchangeable quantity.
- Utilization percentage alone, without corresponding capacity and demand context, is an unreliable and frequently misleading indicator of constraint location, since it can be inflated by overproduction or depressed by intentional subordination.

### Core Capacity Definitions

| Term | Definition | Formula/Basis |
| --- | --- | --- |
| Theoretical capacity | Maximum possible output assuming zero downtime, zero setup loss, and ideal cycle time | $\text{Theoretical Capacity} = \dfrac{\text{Available Time}}{\text{Ideal Cycle Time}}$ |
| Effective (demonstrated) capacity | Realistic sustainable output accounting for planned downtime, setup/changeover time, and typical minor stoppages | Theoretical Capacity $\times$ (1 − planned loss factors) |
| Utilized capacity | Actual output achieved in a given period | Directly measured from production/output records |
| Required capacity | Capacity needed to meet actual or forecasted demand | Demand (units) $\times$ processing time per unit |
| Utilization rate | Ratio of utilized (or required) capacity to available effective capacity | $\text{Utilization} = \dfrac{\text{Utilized or Required Capacity}}{\text{Effective Capacity}} \times 100\%$ |

Distinguishing these categories matters because a resource can show high *utilization relative to output produced* while still having substantial unused *effective capacity* relative to what demand actually requires — a distinction that directly affects constraint identification accuracy.

### Technique One: Capacity-versus-Demand Tabulation

The most direct and widely used technique compares, for every resource in the flow, the time required to meet current (or forecasted) demand against the time actually available at that resource, expressed in consistent units (typically hours per period).

$$\text{Required Time}_i = \sum_{\text{products}} (\text{Demand Units} \times \text{Processing Time per Unit at Resource } i)$$



$$\text{Load Ratio}_i = \frac{\text{Required Time}_i}{\text{Available Time}_i}$$

Resources are ranked by Load Ratio; the resource with the highest ratio (closest to or exceeding 1.0, i.e., 100%) is the constraint candidate.

**Example**

A four-stage assembly process is analyzed against a weekly demand forecast:

| Stage | Available Hours/Week | Required Hours/Week (given demand) | Load Ratio |
| --- | --- | --- | --- |
| Sub-assembly A | 200 | 140 | 70% |
| Sub-assembly B | 200 | 165 | 83% |
| Final Assembly | 200 | 192 | 96% |
| Packaging | 200 | 110 | 55% |

Final Assembly, at a 96% load ratio, is the constraint candidate — the resource whose required time most closely approaches its available capacity, making it the most likely point where increased demand or minor disruption would first cause the system to fail to keep pace.

### Technique Two: Historical Utilization and Output Trend Analysis

Rather than (or in addition to) calculating theoretical load ratios, this technique examines historical production data — actual output per period, actual downtime logs, and actual queue/WIP levels — to empirically identify which resource most consistently operates at or near its demonstrated capacity ceiling.

**Key Points**

- **Output ceiling detection**: Plotting a resource's output over many periods and observing whether output repeatedly "caps out" at a consistent maximum value (rather than fluctuating freely around a mean) suggests that resource is operating at its capacity limit — a signature of a genuine constraint.
- **Downtime and stoppage logging**: Resources with disproportionately high frequency or duration of unplanned stoppages, changeovers, or waiting-for-input events, relative to other resources, are strong constraint candidates, since their effective capacity is being eroded by factors load-ratio calculations based on nominal rates might miss.
- **Overtime and expediting frequency**: A resource that is disproportionately subject to overtime authorization, weekend scheduling, or expedited handling to meet due dates is empirically demonstrating insufficient capacity relative to demand, even if a static load-ratio calculation using nominal rates suggests otherwise.

### Technique Three: Queue and WIP Accumulation Analysis

Because dependent-event chains cause work-in-process to accumulate immediately upstream of the constraint (per chain logic and the Herbie/dice-game demonstrations), measuring where WIP consistently and persistently accumulates in the physical or digital flow provides a strong empirical signal of constraint location.

$$\text{Persistent WIP accumulation before Resource } i \implies \text{Resource } i \text{ is likely capacity-limited relative to its upstream feeders}$$

This technique requires distinguishing **persistent, growing** queues (indicative of a genuine capacity shortfall) from **transient** queues caused by normal scheduling variation or batch-release timing, which do not indicate a true constraint. A queue that grows steadily over multiple periods without ever fully clearing is the stronger signal.

### Diagram: Capacity Analysis Workflow

```mermaid
flowchart TD
    A[Map the full process flow: every resource, every routing] --> B[Collect available time per resource: shifts, planned downtime, changeover time]
    B --> C[Collect demand data: current orders and/or forecast, by product]
    C --> D[Calculate processing time per unit at each resource, per product]
    D --> E[Compute Required Time and Load Ratio for every resource]
    E --> F[Cross-check against historical output ceilings and downtime logs]
    F --> G[Cross-check against observed WIP/queue accumulation patterns]
    G --> H{Do all three techniques point to the same resource?}
    H -->|Yes| I[High-confidence constraint identification]
    H -->|No - conflicting signals| J[Investigate discrepancy: possible policy constraint, data quality issue, or shifting/multiple near-constraints]
```

### Common Data Quality and Interpretation Pitfalls

**Key Points**

- **Using theoretical capacity instead of effective capacity**: Calculating load ratios against theoretical (ideal, zero-loss) capacity rather than effective (realistic, loss-adjusted) capacity systematically understates true utilization and can mask a genuine constraint by making its load ratio appear artificially low.
- **Inflated utilization from overproduction**: A non-constraint resource that has not yet been subordinated (per Step Three) may show high utilization simply because it is producing ahead of what the true constraint can absorb — this reflects a subordination failure, not evidence that the resource itself is the constraint.
- **Aggregated or averaged demand data obscuring product-mix effects**: If different products require substantially different processing times at a given resource, calculating Required Time using an average processing time across all products (rather than product-specific times weighted by actual demand mix) can produce a materially inaccurate Load Ratio, particularly when product mix shifts over time.
- **Ignoring changeover/setup time in capacity calculations**: Omitting setup and changeover time from Available Time or Effective Capacity calculations, especially for resources handling frequent small-batch changeovers, understates the true capacity consumption and can mask a policy-driven (batch-size-related) constraint.

### Reconciling Conflicting Signals Across Techniques

When capacity-versus-demand tabulation, historical utilization trends, and WIP accumulation analysis do not all point to the same resource, this discrepancy itself carries diagnostic value rather than indicating analytical failure:

1. **Tabulation points to Resource X, but WIP accumulates before Resource Y**: May indicate a policy constraint (e.g., a batch-release rule) is creating an artificial capacity restriction at Y that is not captured by X's theoretical load ratio.
2. **Historical output ceiling suggests Resource X, but load ratio calculation shows spare capacity**: May indicate the load ratio calculation used incorrect (theoretical rather than effective) capacity figures, or that unplanned downtime/quality losses not captured in the nominal processing-time assumptions are eroding X's real capacity.
3. **Multiple resources show similarly high load ratios (e.g., 90%+) simultaneously**: May indicate the presence of several Capacity-Constrained Resources (CCRs) operating close to the primary constraint's capacity, requiring more careful analysis (and potentially simulation) to determine the true primary constraint versus near-constraints.

### Boundary Conditions

- These techniques are best suited to relatively stable, repetitive production or process environments where historical data and consistent processing times are available; highly variable, project-based, or make-to-order environments with significant product customization may require adapted techniques (such as Critical Chain analysis for project environments) rather than direct application of standard load-ratio tabulation. [Inference: the applicability of specific techniques scales with the repeatability and data availability of the environment being analyzed, and is not uniform across all system types.]
- In complex, multi-path production networks (V-A-T-I plant classifications) where multiple products share overlapping but non-identical routings, simple resource-by-resource load ratio tabulation may be insufficient to capture true capacity interactions, often requiring simulation-based analysis to accurately identify the constraint under realistic product-mix variation. [Unverified: the specific point at which network complexity requires simulation rather than tabulation is not defined by a fixed threshold in TOC literature.]

### Related Topics

- Step One: Identifying the system constraint
- Dependent events in a production or process chain
- Policy constraints versus physical constraints
- V-A-T-I plant classification and constraint mapping in complex networks
- Buffer management and buffer penetration monitoring
- Capacity-Constrained Resources (CCRs) and near-bottlenecks