## Identifying Conflicting or Counterproductive Metrics

### Overview

Conflicting or counterproductive metrics arise when a performance measurement system rewards local behavior that damages global system performance. In Throughput Accounting, this is a central diagnostic concern because traditional cost-accounting measures — built on the assumption that reducing cost at every point in a system reduces total cost — routinely induce actions that reduce Throughput ($T$), inflate Inventory/Investment ($I$), or increase Operating Expense ($OE$) at the system level, even while every local metric shows improvement.

The core insight is that a system of dependent events and statistical fluctuations (a production line, a supply chain, a project pipeline) does not have its performance determined by the sum of its local optima. Optimizing each resource, department, or work center in isolation ("local optima") does not sum to a global optimum, and frequently works directly against it.

### Key Points

- **Local optimum vs. global optimum**: A local metric (e.g., machine utilization, labor efficiency, purchase price variance) can be maximized by an action that simultaneously worsens the global metric ($T$, $I$, $OE$, Net Profit, ROI).
- **Root cause**: Cost accounting treats every resource as equally important and assumes cost savings anywhere are additive. Throughput Accounting recognizes that only the constraint (bottleneck) governs system throughput, so non-constraint efficiency gains are frequently illusory.
- **Symptom, not cause**: Conflicting metrics are usually a symptom of measuring parts of a system as if they were independent profit centers, rather than measuring the system's Three Questions: has $T$ increased, has $I$/Investment decreased, has $OE$ decreased.
- **Behavioral distortion**: People optimize what they are measured on. If a metric conflicts with the goal, rational local behavior becomes globally irrational.

### Common Conflicting Metrics in Practice

#### 1. Machine/Labor Efficiency vs. Throughput

Traditional efficiency metrics reward keeping every resource — including non-constraints — running at maximum utilization.

- **Conflict**: Running a non-constraint at 100% utilization produces excess Work-In-Process (WIP) inventory that piles up in front of the constraint, increasing $I$ without increasing $T$, since $T$ is capped by the constraint's capacity regardless of upstream output.
- **Counterproductive incentive**: Supervisors keep non-constraint machines running to protect their efficiency scores, even producing parts not currently needed, because idling a resource looks bad on a local efficiency report.

#### 2. Purchase Price Variance (PPV)

- **Conflict**: Buyers are rewarded for negotiating a lower unit price on raw materials, incentivizing large batch purchases from a single low-cost, often distant, supplier.
- **Counterproductive incentive**: Large batches increase $I$ (raw material inventory), lengthen lead times, and increase the risk of expediting costs ($OE$) later — often erasing or reversing the apparent savings. This is a classic case documented in Throughput Accounting literature (Goldratt, Corbett) as directly contradicting the system's need for small, frequent, synchronized replenishment.

#### 3. Labor/Direct Cost Absorption in Standard Costing

- **Conflict**: Standard cost systems allocate fixed overhead based on labor hours or machine hours, making "cost per unit" appear lower when more units are produced and inventoried, regardless of whether those units can be sold.
- **Counterproductive incentive**: Managers overproduce to "absorb" overhead and show favorable variances, inflating $I$ and finished-goods inventory that may become obsolete — a direct conflict with minimizing Investment.

#### 4. Departmental Cost-Center Optimization

- **Conflict**: Each department (purchasing, production, sales, logistics) is measured and rewarded on its own cost or output metric in isolation.
- **Counterproductive incentive**: Sales pushes low-margin, complex-mix orders to hit revenue targets; production batches large runs to minimize changeover cost; each looks good locally while constraint time is consumed by low-Throughput-per-constraint-unit products.

#### 5. Return on Investment (ROI) Measured at Sub-Unit Level

- **Conflict**: A plant or business unit manager rewarded on local ROI may defer or reject capital investment that would relieve the constraint, because it temporarily depresses the local ROI metric, even though it would raise systemwide Net Profit and Return On Investment (ROI) at the company level.

#### 6. Cost-per-Unit / Cost Allocation

- **Conflict**: Allocating fixed $OE$ across units produced makes cost-per-unit appear to fall as volume rises. This creates pressure to run large batch sizes everywhere, including at non-constraints, ignoring that batch-size decisions should be governed by the constraint's needs (small batches at the constraint to protect flow; larger batches elsewhere only when they do not delay the constraint).

### Diagnostic Method: How to Identify a Conflicting Metric

A structured test, consistent with TOC's Thinking Processes (particularly the Negative Branch Reservation and the Evaporating Cloud), can be applied to any candidate metric:

1. **State the local metric and the local action it induces.**

   Example: "Machine utilization %" induces "run machine continuously regardless of downstream need."
2. **Trace the action's effect on the Three Measurements**: does the induced action increase $T$, decrease $I$, decrease $OE$ — or the reverse?
3. **Check constraint dependency**: is the resource being measured the system constraint? If not, local efficiency gains almost never translate into $T$ gains, since $T$ is bounded by the constraint.
4. **Check for hidden Investment/Inventory buildup**: does satisfying the metric require producing, purchasing, or holding more than the constraint can currently sell or consume?
5. **Check for goal congruence**: does maximizing this metric map monotonically onto the company's stated Goal (making more money now and in the future)? If the relationship is not monotonic (there exists some point where more of the local metric produces less of the Goal), the metric is a candidate for counterproductive behavior.

$$\text{Metric is counterproductive if: } \frac{\partial (\text{Goal})}{\partial (\text{Local Metric})} < 0 \text{ over some operating range}$$

This partial-derivative framing is a conceptual heuristic, not a literal calculus derivation applied in practice — it expresses that beyond some point, pushing the local metric higher actively reduces Net Profit, ROI, or cash flow. [Inference: the exact inflection point is context-dependent and typically identified empirically or via Thinking Process mapping, not computed analytically.]

### Illustrative Diagram: Local Metric vs. System Goal Divergence

```mermaid
flowchart TD
    A[Local Metric Improves<br/>e.g., Machine Utilization %] --> B{Is this resource<br/>the Constraint?}
    B -- No --> C[Excess WIP Builds<br/>Upstream of Constraint]
    C --> D[Inventory / Investment I Rises]
    D --> E[Throughput T Unchanged<br/>bounded by Constraint]
    E --> F[Net Profit and ROI<br/>Do Not Improve or Worsen]
    B -- Yes --> G[Output at Constraint<br/>May Raise T]
    G --> H[Check I and OE impact<br/>before confirming Goal alignment]
    F --> I[Conflicting Metric Identified]
    style I fill:#f96,stroke:#333
```

### Example: Purchase Price Variance vs. Total System Cost

**Scenario**: A buyer purchases a 12-month supply of a component at a 15% unit discount from an overseas supplier, generating a favorable PPV report.

**Analysis using the Three Questions**:

| Measure | Effect | Direction |
| --- | --- | --- |
| Throughput ($T$) | Unchanged — same sales, same price to customer | Neutral |
| Investment/Inventory ($I$) | Raw material inventory rises sharply (12 months of stock) | Worsens |
| Operating Expense ($OE$) | Freight, customs, warehousing, obsolescence risk, and capital tied up all rise | Worsens |

**Conclusion**: The local metric (PPV, favorable) moved in the opposite direction of Net Profit and ROI once carrying cost, obsolescence exposure, and flexibility loss are counted. The metric rewarded an action that, on the Three Measurements, made the company worse off. [Inference: the magnitude of the net effect is scenario-dependent; the directional conflict is the well-documented TOC critique of PPV as a performance metric.]

### Resolving Conflicting Metrics: General Principles

- **Replace local cost/efficiency metrics with Throughput-based metrics** wherever feasible: Throughput Dollar-Days, Inventory Dollar-Days, and constraint-hours consumed per unit of Throughput generated.
- **Subordinate non-constraint metrics to the constraint's schedule.** Non-constraint utilization should not be measured as a standalone virtue; "protective capacity" (deliberately idle non-constraint time) is often the correct, goal-aligned outcome.
- **Measure batch and purchasing decisions against total system Investment and OE impact**, not isolated unit price or unit cost.
- **Use the Five Focusing Steps as a governance filter**: any local metric that induces action to Exploit or Elevate a non-constraint, at the expense of the identified constraint, should be flagged as a candidate for removal or redefinition.
- **Apply Negative Branch Reservation**: for any proposed or existing metric, explicitly map the chain of induced local behavior to check for a negative effect on the Goal before adopting or retaining the metric.

### Next Steps

- Throughput Dollar-Days and Inventory Dollar-Days as replacement metrics
- The Five Focusing Steps and their relationship to metric design
- Negative Branch Reservation as a tool for metric validation
- Protective Capacity and why non-constraint idle time is not waste
- Batch sizing policy under drum-buffer-rope scheduling
- Cost accounting vs. Throughput Accounting: a comparative decision framework