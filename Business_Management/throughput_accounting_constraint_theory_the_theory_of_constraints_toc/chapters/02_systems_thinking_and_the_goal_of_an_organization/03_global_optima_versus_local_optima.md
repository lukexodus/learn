## Global Optima Versus Local Optima


### Overview

This item examines local and global optima specifically through the lens of **goal-relativity** — the principle that "optimal" is not a context-free property of a subsystem's performance, but is only meaningful relative to a defined objective, and that a subsystem metric optimized without reference to the system's actual goal frequently fails to serve that goal. This treatment emphasizes the optimization-theoretic framing and the accounting mechanisms that obscure the divergence in practice, extending beyond the structural (chain/weakest-link) treatment given elsewhere.

### Optimization-Theoretic Framing

In formal optimization terms, a **global optimum** is the best achievable value of an objective function evaluated over the entire feasible solution space of a system, relative to that system's actual goal. A **local optimum**, in the TOC sense (distinct from, though related to, the mathematical sense of a local optimum within a single continuous function), refers to the best achievable value of a *proxy metric* defined over a subsystem in isolation — a metric that is not identical to, and may not even be monotonically related to, the system's actual global objective function.

The core problem TOC identifies is not simply that local and global optima can differ numerically — that would be true of almost any decomposition of a complex optimization problem into subproblems. The specific claim is stronger: **the proxy metrics conventionally used to evaluate subsystem performance (machine utilization, department cost-per-unit, individual labor efficiency) are frequently not even correctly correlated with the actual global objective (Net Profit, ROI)**, such that optimizing the proxy can move the system *away from* the actual goal, not merely fail to move it optimally toward the goal.

```mermaid
flowchart TD
    A["Global Objective Function: maximize Net Profit / ROI"] --> B{Decomposed into subsystem proxy metrics}
    B --> C["Subsystem Proxy: machine utilization %"]
    B --> D["Subsystem Proxy: department cost-per-unit"]
    B --> E["Subsystem Proxy: labor efficiency %"]
    C --> F{Is proxy correctly correlated with global objective?}
    D --> F
    E --> F
    F -->|At non-constraint resources: NO| G[Optimizing proxy moves system AWAY from actual goal]
    F -->|At the constraint: YES| H[Optimizing proxy moves system TOWARD actual goal]
```

### Why the Correlation Breaks Specifically at Non-Constraint Resources

The critical insight distinguishing TOC's treatment from a generic "local metrics can be misleading" observation is that the correlation between a local proxy metric and the global objective is **conditional on whether the resource being measured is the constraint**:

- **At the constraint**: Because the constraint's output directly determines system-level Throughput (per the bottleneck/constraint definitions covered elsewhere), a local metric measuring the constraint's utilization or output rate *is* well-correlated with the global objective — improving the constraint's output genuinely does move the system toward its goal. This is precisely why the "Exploit" and "Elevate" steps of the Five Focusing Steps direct improvement effort specifically toward the constraint.
- **At non-constraint resources**: Because non-constraint resources have spare capacity relative to what the system can actually convert into sold output, a local metric measuring their utilization is *not* well-correlated with the global objective — and can be actively anti-correlated, since driving a non-constraint resource to high utilization produces excess inventory (raising Investment $I$ and Operating Expense $OE$) without raising Throughput $T$, which by the Throughput Accounting formula $NP = T - OE$ can directly *reduce* Net Profit even as the local utilization metric improves.

This conditional correlation is the formal reason TOC does not prescribe a single universal answer to "should local metrics be optimized?" — the answer is resource-dependent, hinging on whether the specific resource being measured is the current constraint.

### The Accounting Mechanism That Masks the Divergence

[Inference] A distinct contribution of this treatment, extending beyond the purely structural chain-analogy explanation, concerns *why* the local/global divergence is not immediately obvious to organizations using conventional cost accounting: certain conventional cost-accounting treatments **capitalize** labor and overhead costs incurred producing unsold inventory into the inventory's balance-sheet value, rather than recognizing them as period expense. This accounting treatment has a specific, concrete effect: producing excess inventory at a non-constraint resource can, under such treatments, cause *reported* profitability to appear to improve in the period the inventory is produced (because a portion of labor and overhead cost is deferred onto the balance sheet as inventory value rather than expensed immediately), even though the excess inventory represents no increase in actual Throughput and no genuine improvement in the business's ability to make money.

This is a specific, identifiable channel by which local optimization at non-constraint resources can appear numerically beneficial under conventional accounting even while it is neutral or harmful under Throughput Accounting's stricter definitions ($T$ counts only *sold* output; $OE$ counts the full period's operating spending regardless of how much labor is embodied in unsold inventory). [Unverified] The specific accounting standards and their treatment of overhead absorption into inventory vary by jurisdiction and accounting framework, and precise technical claims about any specific accounting standard's treatment should be verified against current authoritative accounting guidance rather than assumed from this general description.

```mermaid
flowchart LR
    A[Non-constraint resource driven to high utilization] --> B[Produces excess unsold inventory]
    B --> C{Conventional cost accounting treatment}
    C -->|Capitalizes labor/overhead into inventory value| D[Reported period profit appears to IMPROVE]
    C -->|Throughput Accounting treatment| E["T unchanged - only sold output counts; OE unchanged - full period spend counted"]
    D --> F[Local optimization APPEARS globally beneficial - masking illusion]
    E --> G[No improvement in NP = T minus OE - true global effect exposed]
```

### Global Optimum as a Moving Target

A further dimension specific to the goal-relativity framing: because the global goal itself (as established elsewhere) is time-inclusive ("now and in the future," for a for-profit business), the global optimum is not a static point but must account for the system's performance trajectory over time. An action that improves a subsystem's local metric and even genuinely improves the current period's Net Profit could still represent a move away from the true global optimum if it degrades the system's future capacity to make money — for example, deferring equipment maintenance improves current-period Operating Expense (a local, period-specific metric) while potentially reducing future constraint capacity, a genuinely global-optimum-reducing action despite appearing locally and even globally beneficial in the current period alone.

### Practical Diagnostic Implication

[Inference] The goal-relativity framing yields a specific diagnostic question, distinct from (though complementary to) the structural chain-analogy question ("is this the weakest link?"): before evaluating whether a proposed action improves a local metric, ask whether that local metric is currently, conditionally, correlated with the global objective — which requires first knowing whether the resource in question is the system's constraint. A metric that is a valid decision criterion at the constraint may be actively misleading at a non-constraint resource, meaning the same metric cannot be applied uniformly across an organization as a universal indicator of "good performance" without first establishing each resource's relationship to the current constraint.

### Key Points

- Local and global optima are goal-relative concepts: "optimal" only has meaning with reference to a defined objective function, and TOC's claim is that conventional local proxy metrics are frequently not correctly correlated with the actual global objective (Net Profit, ROI).
- The correlation between a local metric and the global objective is conditional on whether the measured resource is the constraint: it holds at the constraint (where output directly drives Throughput) but breaks down at non-constraint resources (where excess output raises Investment and Operating Expense without raising Throughput).
- Certain conventional cost-accounting treatments that capitalize labor and overhead into inventory value can cause local optimization at non-constraint resources to appear to improve reported profitability, masking the true global effect that Throughput Accounting's stricter definitions expose.
- Because the global goal is time-inclusive, the global optimum is a moving target over time — an action can appear to improve the current period's local and even global metrics while degrading future goal-achieving capacity.
- The practical diagnostic implication is that no local metric can be treated as a universal indicator of good performance across an organization without first establishing whether the measured resource is the current constraint.

### Next Steps

- Throughput Accounting's Net Profit and ROI formulas as the formal global objective function
- Conventional cost-accounting overhead absorption and its masking effect on local/global divergence
- The time-inclusive nature of the global goal and its implication for capital and maintenance decisions
- Conditional correlation between local metrics and global objectives, applied to specific metric types
- The chain/weakest-link structural analogy as a complementary explanation of the same divergence