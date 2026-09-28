## Multiple Constraint and Combined Constraint Scenarios


### Overview

The single-constraint Throughput per constraint unit (T/CU) ranking procedure, covered under Ranking and Selecting Product Mix Through a Bottleneck, guarantees an optimal product mix only when exactly one resource binds system output. When two or more resources simultaneously limit production — or when the binding resource shifts depending on which mix is selected — simple greedy ranking by T/CU against a single resource no longer guarantees the profit-maximizing mix. This section covers the analytical extensions required: true multi-constraint optimization via linear programming, and the practical phenomenon of constraint migration ("wandering bottlenecks") under the Theory of Constraints' iterative methodology.

### Why Single-Constraint Ranking Breaks Down

The T/CU method is a greedy allocation algorithm: rank products by Throughput per unit of the *one* scarce resource, then fill demand from the top down. This is provably optimal for a single linear constraint because every unit of that resource has one unambiguous opportunity cost. When a second resource also has insufficient capacity to meet demand for the full product mix, each product now has *two* (or more) opportunity costs — one per constrained resource — and a single T/CU ranking cannot simultaneously respect both scarcity relationships. A product ranked highly against Constraint 1 might be a poor consumer of Constraint 2, and greedily maximizing against one constraint can leave the other severely under- or over-subscribed relative to the true optimum.

**Key Point**: With two or more simultaneously binding constraints, product mix selection becomes a genuine linear programming (LP) problem, not a sortable ranking problem.

### Formal Linear Programming Formulation

For $n$ products and $m$ binding constraints, the problem is:

$$\text{Maximize } T_{total} = \sum_{i=1}^{n} T_i \cdot x_i$$

Subject to:

$$\sum_{i=1}^{n} a_{ij} \cdot x_i \leq C_j \quad \text{for each constraint } j = 1, \dots, m$$



$$0 \leq x_i \leq D_i \quad \text{for each product } i$$

Where:

- $T_i$ = Throughput per unit of product $i$
- $x_i$ = quantity of product $i$ produced
- $a_{ij}$ = units of constraint $j$ consumed per unit of product $i$
- $C_j$ = available capacity of constraint $j$
- $D_i$ = market demand ceiling for product $i$

This is solved using standard LP techniques (the Simplex method or equivalent solvers); T/CU ranking is a special case of this formulation that only applies exactly when $m = 1$.

### Worked Example: Two Simultaneous Constraints

Two products, **P** and **Q**, share two constrained resources, **Machine 1** (2,400 min/week) and **Machine 2** (2,100 min/week):

| Product | Throughput/unit | Machine 1 min/unit | Machine 2 min/unit | Demand |
| --- | --- | --- | --- | --- |
| P | $50 | 10 | 20 | 150 units |
| Q | $40 | 15 | 10 | 150 units |

**T/CU against Machine 1 alone**: P = $50/10 = $5.00/min; Q = $40/15 ≈ $2.67/min → P ranks first.

**T/CU against Machine 2 alone**: P = $50/20 = $2.50/min; Q = $40/10 = $4.00/min → Q ranks first.

The two single-constraint rankings **contradict each other** — P dominates on Machine 1, Q dominates on Machine 2. Naive application of either ranking alone produces a mix that is infeasible or suboptimal with respect to the other resource. This is the definitive signal that the system has genuinely entered multi-constraint territory and requires LP formulation:

$$\text{Maximize } 50x_P + 40x_Q$$



$$\text{subject to: } 10x_P + 15x_Q \leq 2400$$



$$20x_P + 10x_Q \leq 2100$$



$$0 \leq x_P \leq 150, \quad 0 \leq x_Q \leq 150$$

Solving at the binding constraint intersection: from the two capacity constraints,

$$10x_P + 15x_Q = 2400 \quad \text{and} \quad 20x_P + 10x_Q = 2100$$

Multiplying the first equation by 2: $20x_P + 30x_Q = 4800$. Subtracting the second equation: $20x_Q = 2700 \Rightarrow x_Q = 135$. Substituting back: $10x_P + 15(135) = 2400 \Rightarrow 10x_P = 375 \Rightarrow x_P = 37.5$.

This interior intersection point ($x_P = 37.5$, $x_Q = 135$) yields:

$$T_{total} = 50(37.5) + 40(135) = 1{,}875 + 5{,}400 = \$7{,}275/\text{week}$$

[Inference: this is the LP optimum only if this vertex dominates the other candidate vertices of the feasible region — a full solution requires evaluating all vertices (including the axis intercepts and demand-ceiling corners) and selecting the maximum, which a solver performs automatically. The calculation above illustrates the mechanism; production use requires solver verification rather than manual vertex enumeration.]

### Constraint Migration ("Wandering Bottleneck")

A distinct and more common practical scenario is not simultaneous binding, but a bottleneck that **shifts location** once the current constraint is exploited, per the Five Focusing Steps referenced under the single-constraint ranking topic.

```mermaid
flowchart TD
    A[Identify current constraint] --> B[Apply T/CU ranking, select optimal mix]
    B --> C[Implement mix; measure resulting utilization across all resources]
    C --> D{Is a different resource now more heavily loaded than the original constraint?}
    D -- No --> E[Original constraint remains binding; mix is stable]
    D -- Yes --> F[Constraint has migrated to the new resource]
    F --> G[Recompute constraint time consumption using new constraint]
    G --> H[Re-rank products by T/CU against new constraint]
    H --> B
```

**Mechanism**: Exploiting Constraint A (running it at maximum effective utilization on the optimal mix) changes the volume and mix of work flowing to every downstream and upstream resource. If Resource B was operating close to its own capacity ceiling before the mix change, the new mix may push B's required capacity above 100%, making B the new binding constraint — even though B had slack under the previous mix.

**Practical implication**: Product mix optimization under Throughput Accounting and the Theory of Constraints is not a one-time calculation but an **iterative control loop**. Each pass through the Five Focusing Steps (Identify, Exploit, Subordinate, Elevate, and then return to Identify) must re-verify which resource is currently binding before the T/CU ranking is trusted, since a stale constraint identification silently invalidates the entire ranking.

### Near-Simultaneous and "Interactive" Constraints

A related edge case is two resources whose utilization levels are close enough (e.g., both above 90–95% of capacity) that small demand fluctuations or product-mix shifts cause the binding constraint to alternate between them period to period. [Inference: the exact utilization threshold at which a resource should be treated as a second binding constraint rather than as slack capacity is a matter of practitioner judgment and risk tolerance, not a fixed rule in the Throughput Accounting literature.] In this situation, treating the system as genuinely multi-constrained (via LP) from the outset, rather than repeatedly re-ranking against whichever single resource happens to bind this period, typically produces more stable and robust mix decisions.

### Comparison: Single-Constraint Heuristic vs. Multi-Constraint LP

| Aspect | Single-Constraint T/CU Ranking | Multi-Constraint Linear Programming |
| --- | --- | --- |
| Method | Sort by T/CU, greedy fill by demand | Simplex or equivalent LP solve |
| Optimality guarantee | Exact optimum, when truly one constraint | Exact optimum for the stated linear model |
| Computational effort | Trivial (manual/spreadsheet) | Requires LP solver for non-trivial product counts |
| Signal that method is inadequate | Rankings against different resources disagree | N/A — LP inherently handles any number of constraints |
| Sensitivity to constraint migration | High — invalidated if bottleneck shifts | Requires re-solving if capacities or the binding set changes |

### Practical Guidance

- **Detection**: Compute T/CU rankings independently against every resource operating near full utilization. If the rankings agree, single-constraint logic remains valid. If they disagree, as in the worked example, the system requires LP treatment.
- **Tooling**: Small problems (a handful of products and constraints) can be solved manually via vertex enumeration as shown above; realistic problems with many products and resources require LP solver software (e.g., spreadsheet Solver add-ins, or dedicated optimization libraries), since manual enumeration of feasible-region vertices becomes impractical as dimensionality grows.
- **Re-verification cadence**: Because exploiting one constraint can migrate the bottleneck elsewhere, constraint identification should be re-checked whenever a new mix is implemented or when demand patterns shift materially, not treated as a permanent, one-time determination.
- **Do not default to LP for every scenario**: When only one resource is genuinely near capacity and all others carry comfortable slack, the simpler T/CU ranking remains fully valid and preferable for its transparency and ease of communication to operations staff; LP formulation should be reserved for cases where the disagreement test above actually signals a true multi-constraint condition.

**Next Steps**

- Sensitivity analysis and shadow prices in constrained product-mix LP models
- Capacity Constrained Resources (CCR) versus true system bottlenecks
- Drum-Buffer-Rope scheduling adaptations for multiple constraints
- Elevating a constraint: capacity investment decisions under the Five Focusing Steps
- Integrating market demand as a soft constraint alongside physical resource constraints