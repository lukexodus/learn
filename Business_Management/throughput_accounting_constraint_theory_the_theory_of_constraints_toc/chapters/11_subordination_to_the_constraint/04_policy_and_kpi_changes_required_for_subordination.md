## Policy and KPI Changes Required for Subordination


### Why Subordination Cannot Be Achieved Through Scheduling Alone

Subordinating non-constraint resources to the constraint's pace is a scheduling and behavioral requirement, but scheduling changes alone are structurally insufficient to sustain it. If the organization's policies and Key Performance Indicators (KPIs) continue to reward the behaviors subordination requires resource owners to stop doing — maximizing local utilization, minimizing local idle time, optimizing local batch sizes for setup efficiency — those metrics will continuously pull behavior back toward local optimization regardless of how correctly the Drum-Buffer-Rope schedule is designed. Sustainable subordination therefore requires an explicit audit and revision of the policy and KPI structure governing every non-constraint resource, not merely a one-time scheduling directive.

### Diagnosing Which Existing Policies Undermine Subordination

The starting point is a systematic review of existing performance metrics and management policies against a single test: does this metric reward behavior that increases *this resource's own* local output/efficiency, independent of whether that output can actually be absorbed by the constraint downstream? Metrics that fail this test are policy constraints in their own right (see the general concept of policy constraints raised under hidden-constraint symptom analysis) — they behave exactly like a physical bottleneck in that they constrain correct system behavior, except the constraining mechanism is organizational incentive rather than physical capacity.

**Common metrics requiring revision:**

| Traditional Metric | Why It Undermines Subordination | TOC-Aligned Replacement |
| --- | --- | --- |
| Machine/labor utilization % | Directly rewards overproduction beyond constraint absorption rate | Due-date adherence; buffer-zone contribution |
| Efficiency variance (standard hours earned vs. actual) | Rewards running larger batches to amortize setup, ignoring constraint sequencing needs | On-time delivery to next process step per Drum schedule |
| Cost per unit at each resource (via overhead absorption) | Incentivizes maximizing volume to dilute allocated fixed cost, independent of Throughput | System-level Throughput, Inventory, and Operating Expense (T, I, OE) |
| Individual supervisor/department efficiency ranking | Creates competitive pressure to optimize local output even at system expense | Shared cross-functional metrics tied to constraint protection and order fulfillment |
| Inventory turns calculated per department in isolation | Can reward building ahead locally without regard for where WIP actually needs to sit | System-wide WIP position relative to buffer targets |

### Replacing Cost-Accounting-Driven Overhead Absorption

Standard cost accounting allocates fixed overhead to products based on labor-hours or machine-hours consumed at each resource, producing a per-unit "fully burdened cost" used to evaluate both product profitability and resource performance. This absorption logic directly conflicts with subordination because it implicitly rewards keeping every resource busy — an idle machine "absorbs" less overhead, making its reported unit costs look worse even when that idle time is correct protective capacity. Throughput Accounting's replacement framework evaluates decisions using three system-level measures instead:

$$\text{Net Profit} = T - OE$$



$$\text{Return on Investment} = \frac{T - OE}{I}$$

where $T$ = Throughput (Sales − Totally Variable Cost), $I$ = Investment (money tied up in inventory, equipment, and other assets), and $OE$ = Operating Expense (all money spent converting Investment into Throughput, including labor and overhead treated as largely fixed). Under this framework, a non-constraint resource's idle time affects none of these three measures directly — it does not reduce $T$ (unchanged, since output was never going to exceed constraint absorption anyway), does not necessarily increase $OE$ (if labor is not paid by piece-rate for idle-adjacent time), and does not increase $I$ (since no additional WIP was created). This removes the cost-accounting-driven organizational pressure to eliminate planned idle time that overhead-absorption metrics create.

### KPI Redesign Principles

**Shift measurement granularity from resource-level to system-level or flow-level.** Individual-resource metrics inherently encourage local optimization; metrics computed across a flow segment (from release through the constraint to shipment) or system-wide (aggregate T, I, OE) inherently discourage it, because no single resource can improve a system-level metric through local overproduction alone.

**Tie non-constraint resource evaluation to constraint-protection reliability**, not to output volume — specifically, whether the resource delivered the correct item, in the correct sequence, within its buffer window, to protect the constraint's supply. This directly operationalizes the priority logic established under aligning non-constraint resources to constraint pace.

**Explicitly credit planned idle time as expected performance** in supervisor and resource-owner evaluation criteria, removing the implicit penalty that utilization-based scorecards impose, and distinguishing it clearly from disruptive idle time (which remains a legitimate performance concern) per the planned-idle-capacity distinction established previously.

**Align incentive compensation structures**, where they exist, with the same system-level measures — a bonus structure tied to individual department efficiency will actively work against any KPI redesign communicated only through policy memos, since compensation incentives typically dominate stated policy in practice when the two conflict.

### Diagram: Policy Audit and Revision Process

```mermaid
flowchart TD
    A[Inventory all existing KPIs<br/>and policies governing non-constraint resources] --> B{Does metric reward local output/efficiency<br/>independent of constraint absorption?}
    B -->|Yes| C[Flag as subordination-undermining<br/>policy constraint]
    B -->|No| D[Metric is compatible;<br/>retain]
    C --> E[Identify system-level or<br/>flow-level replacement metric]
    E --> F[Revise policy: replace metric,<br/>update evaluation criteria]
    F --> G[Align compensation/incentive structures<br/>to match revised metric]
    G --> H[Communicate rationale explicitly<br/>to resource owners and supervisors]
    H --> I[Monitor for reversion to<br/>local-optimization behavior]
    I --> A
```

### Sequencing and Batch-Size Policy Changes

Beyond performance metrics, specific operating policies frequently require direct revision to support subordination:

- **Batch-sizing policy at non-constraint resources** should shift from a rule that minimizes that resource's own setup-to-run-time ratio toward a rule that matches the Rope's release pace — potentially requiring smaller, more frequent batches than local setup-efficiency logic alone would recommend, since a non-constraint resource has capacity cushion available to absorb the added setup frequency without threatening its own throughput
- **Sequencing policy** should be formally changed from "minimize local changeover cost" to "follow Drum-derived priority" or, under Simplified DBR, "prioritize by buffer-zone status" — this often requires an explicit, written scheduling rule change rather than relying on informal supervisor discretion, since discretion tends to default back toward locally efficient sequencing under schedule pressure
- **Overtime authorization policy** should be reviewed so that overtime approval criteria reflect constraint-protection need (a red-zone order feeding the constraint) rather than clearing a non-constraint resource's own backlog, which may not affect system Throughput at all

### Organizational Change Management Considerations

[Inference] Because KPI and policy revision touches how individuals are formally evaluated and compensated, this step typically generates more organizational resistance than the scheduling mechanics of subordination itself, since it directly affects how supervisors and resource owners are judged and rewarded — successful implementations generally involve transparent communication of the underlying Throughput logic (why local efficiency can harm the system, as established previously) rather than presenting the KPI changes as an unexplained top-down mandate, since resource owners who understand the causal chain from local optimization to system harm are less likely to informally revert to prior behavior once the formal metric changes.

### Sustaining the Change: Ongoing Governance

KPI and policy changes made once at initial DBR implementation are subject to the same drift risk as any other organizational metric — new managers, new reporting tools, or renewed cost-cutting pressure can reintroduce local-efficiency-oriented metrics over time if no governance mechanism actively monitors for this. Periodically re-auditing active KPIs against the same subordination-compatibility test used in initial implementation, particularly after leadership changes or major reporting-system updates, helps ensure subordination-supporting policy does not silently erode back toward pre-TOC local optimization practice.

### Related Topics

- Aligning non constraint resources to the constraint pace
- Why local efficiency maximization harms the system
- Deliberately planned idle capacity at non constraints
- Symptoms and signals that reveal hidden constraints
- The Throughput per unit of constraint ranking method